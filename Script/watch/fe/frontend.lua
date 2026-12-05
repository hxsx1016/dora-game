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
local ____props = require("Script.watch.fe.renderer.props") -- 26
local PropsRenderer = ____props.PropsRenderer -- 26
local ____actors = require("Script.watch.fe.renderer.actors") -- 27
local ActorsRenderer = ____actors.ActorsRenderer -- 27
local ____diorama_grid = require("Script.watch.fe.renderer.diorama_grid") -- 28
local DioramaLayerHost = ____diorama_grid.DioramaLayerHost -- 28
local ____scene_fx = require("Script.watch.fe.renderer.scene_fx") -- 29
local SceneFxSystem = ____scene_fx.SceneFxSystem -- 29
local ____atmosphere_grade = require("Script.watch.fe.renderer.atmosphere_grade") -- 30
local AtmosphereGradeSystem = ____atmosphere_grade.AtmosphereGradeSystem -- 30
local ____vfx = require("Script.watch.fe.renderer.vfx") -- 31
local VfxSystem = ____vfx.VfxSystem -- 31
local ____escort_world = require("Script.watch.fe.scenes.escort_world") -- 32
local EscortWorldRenderer = ____escort_world.EscortWorldRenderer -- 32
local ____second_half_assets = require("Script.watch.fe.scenes.second_half_assets") -- 33
local ensureSecondHalfAssetsRegistered = ____second_half_assets.ensureSecondHalfAssetsRegistered -- 33
local ____dark_pixel_assets = require("Script.watch.fe.scenes.dark_pixel_assets") -- 34
local ensureDarkPixelAssetsRegistered = ____dark_pixel_assets.ensureDarkPixelAssetsRegistered -- 34
local ____textpool = require("Script.watch.fe.ui.textpool") -- 35
local TextPool = ____textpool.TextPool -- 35
local ____hud = require("Script.watch.fe.ui.hud") -- 36
local HudRenderer = ____hud.HudRenderer -- 36
local ____narrative = require("Script.watch.fe.ui.narrative") -- 37
local NarrativeRenderer = ____narrative.NarrativeRenderer -- 37
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 38
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 38
local ____waypoint_overlay = require("Script.watch.fe.ui.waypoint_overlay") -- 39
local WaypointOverlay = ____waypoint_overlay.WaypointOverlay -- 39
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book") -- 40
local JitTipCardRenderer = ____tutorial_book.JitTipCardRenderer -- 40
local ____menus = require("Script.watch.fe.ui.menus") -- 41
local MenuRenderer = ____menus.MenuRenderer -- 41
local ____theme = require("Script.watch.fe.theme") -- 42
local PALETTE = ____theme.PALETTE -- 42
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 42
local drawHairline = ____theme.drawHairline -- 42
local drawSilkVeil = ____theme.drawSilkVeil -- 42
local fillRadialGlow = ____theme.fillRadialGlow -- 42
local themeOf = ____theme.themeOf -- 42
local toColor = ____theme.toColor -- 42
local visualTextWidth = ____theme.visualTextWidth -- 42
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit") -- 43
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin -- 43
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 44
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin -- 44
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d") -- 45
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene -- 45
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 47
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 47
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 48
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 48
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 49
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 49
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 50
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 50
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 51
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 51
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 52
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 52
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 53
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 53
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 54
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 54
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 55
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 55
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 56
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 56
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 56
____exports.WatchFrontend = __TS__Class() -- 58
local WatchFrontend = ____exports.WatchFrontend -- 58
WatchFrontend.name = "WatchFrontend" -- 58
function WatchFrontend.prototype.____constructor(self, parent) -- 116
	self.occlusion = __TS__New(DepthOcclusion) -- 59
	self.cam = __TS__New(CameraDirector) -- 83
	self.adapter = __TS__New(PlayAdapter) -- 84
	self.contract = __TS__New( -- 85
		DualRouteContract, -- 85
		function(p) return self:canPickStoryTalent(p) end -- 85
	) -- 85
	self.audio = __TS__New(AudioDirector) -- 86
	self.soundscape = __TS__New(SoundscapeDirector) -- 87
	self.stage = __TS__New(StageRenderer) -- 88
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 89
	self.props = __TS__New(PropsRenderer) -- 90
	self.actors = __TS__New(ActorsRenderer) -- 91
	self.sceneFx = __TS__New(SceneFxSystem) -- 92
	self.atmosphereGrade = __TS__New(AtmosphereGradeSystem) -- 93
	self.vfx = __TS__New(VfxSystem) -- 94
	self.hud = __TS__New(HudRenderer) -- 95
	self.narrative = __TS__New(NarrativeRenderer) -- 96
	self.waypoints = __TS__New(WaypointOverlay) -- 97
	self.jitTip = __TS__New(JitTipCardRenderer) -- 98
	self.menus = __TS__New(MenuRenderer) -- 99
	self.plugins = {} -- 102
	self.screen = "title" -- 105
	self.time = 0 -- 106
	self.stageVp = computeStageViewport(1280, 720) -- 108
	self.toastText = "" -- 109
	self.toastTimer = 0 -- 110
	self.tutorialDoneSel = 0 -- 111
	self.outsideMemory3dTimer = -1 -- 113
	self.outsideMemory3dDone = false -- 114
	self.layerRoot = Node() -- 117
	self.layerRoot.order = 5 -- 118
	self.layerRoot:addTo(parent) -- 119
	self.stageMatte = DrawNode() -- 120
	self.stageMatte.order = 50 -- 121
	self.stageMatte:addTo(parent) -- 122
	ensureSecondHalfAssetsRegistered() -- 123
	ensureDarkPixelAssetsRegistered() -- 124
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 125
	self.layerRoot:onCleanup(function() -- 126
		self.atmosphereGrade:clearPostEffect() -- 127
	end) -- 126
	self.audio:attachHost(self.layerRoot) -- 130
	self.audio:prewarmUiAudio() -- 131
	self.menus.onUiSound = function(____, kind) -- 132
		self:playMenuUiSound(kind) -- 133
	end -- 132
	self.menus.onAudioSettingsChanged = function(____, inp) -- 135
		self.audio:applyUserVolumes(inp.settings) -- 136
	end -- 135
	self.menus.onAssistSettingsChanged = function(____, inp) -- 138
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 139
	end -- 138
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 141
		if rowId == "modeLock" then -- 142
			if inp:isModeLocked() then -- 143
				self:showToast( -- 144
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 144
					2.2 -- 144
				) -- 144
			else -- 144
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 146
			end -- 146
		elseif rowId == "modeSelect" then -- 148
			self:showToast( -- 149
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 149
				2.4 -- 149
			) -- 149
		end -- 149
	end -- 141
	local additive = BlendFunc("SrcAlpha", "One") -- 153
	self.bgDraw = DrawNode() -- 155
	self.bgDraw.order = 10 -- 156
	self.bgDraw:addTo(self.layerRoot) -- 157
	self.escortTowerDraw = DrawNode() -- 160
	self.escortTowerDraw.order = 13 -- 161
	self.escortTowerDraw:addTo(self.layerRoot) -- 162
	self.bgGlow = DrawNode() -- 164
	self.bgGlow.order = 15 -- 165
	self.bgGlow.blendFunc = additive -- 166
	self.bgGlow:addTo(self.layerRoot) -- 167
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 169
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 170
	self.groundDraw = DrawNode() -- 172
	self.groundDraw.order = 20 -- 173
	self.groundDraw:addTo(self.layerRoot) -- 174
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 175
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 176
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 177
	self.worldOverlayDraw = DrawNode() -- 178
	self.worldOverlayDraw.order = 33 -- 179
	self.worldOverlayDraw:addTo(self.layerRoot) -- 180
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 181
	self.fgDraw = DrawNode() -- 183
	self.fgDraw.order = 30 -- 184
	self.fgDraw:addTo(self.layerRoot) -- 185
	self.fgGlow = DrawNode() -- 187
	self.fgGlow.order = 35 -- 188
	self.fgGlow.blendFunc = additive -- 189
	self.fgGlow:addTo(self.layerRoot) -- 190
	self.uiLayer = Node() -- 192
	self.uiLayer.order = 40 -- 193
	self.uiLayer:addTo(self.layerRoot) -- 194
	self.uiDraw = DrawNode() -- 196
	self.uiDraw.order = 0 -- 197
	self.uiDraw:addTo(self.uiLayer) -- 198
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 200
	self.uiInkDraw = DrawNode() -- 202
	self.uiInkDraw.order = 4 -- 203
	self.uiInkDraw:addTo(self.uiLayer) -- 204
	self.uiGlow = DrawNode() -- 206
	self.uiGlow.order = 6 -- 207
	self.uiGlow.blendFunc = additive -- 208
	self.uiGlow:addTo(self.uiLayer) -- 209
	self.uiMask = DrawNode() -- 211
	self.uiMask.order = 8 -- 212
	self.uiMask:addTo(self.uiLayer) -- 213
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 215
	self.roguelikeUi = __TS__New( -- 219
		RoguelikeUiPlugin, -- 219
		self.contract, -- 220
		function() return self.hud.talentSelected end, -- 221
		function(idx) -- 222
			self.hud.talentSelected = idx -- 223
		end -- 222
	) -- 222
	self.hud.roguelikeUiHandled = true -- 226
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 227
		w, -- 228
		h, -- 228
		count, -- 228
		touchMode, -- 228
		safeTop -- 228
	) end -- 227
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 242
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 243
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 244
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 245
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 246
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 247
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 248
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 249
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 250
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 251
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 252
end -- 116
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 256
	local i = 0 -- 257
	do -- 257
		i = 0 -- 258
		while i < #self.plugins do -- 258
			if self.plugins[i + 1].id == plugin.id then -- 259
				self.plugins[i + 1] = plugin -- 260
				self:syncRuntimeHooks() -- 261
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 262
					plugin:onBindPlay( -- 263
						self.boundPlay, -- 263
						self.contract:peekSnapshot(self.boundPlay) -- 263
					) -- 263
				end -- 263
				return -- 265
			end -- 265
			i = i + 1 -- 258
		end -- 258
	end -- 258
	local ____self_plugins_0 = self.plugins -- 268
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 268
	self:syncRuntimeHooks() -- 269
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 270
		plugin:onBindPlay( -- 271
			self.boundPlay, -- 271
			self.contract:peekSnapshot(self.boundPlay) -- 271
		) -- 271
	end -- 271
end -- 256
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 276
	local w = 0 -- 277
	local i = 0 -- 278
	do -- 278
		i = 0 -- 279
		while i < #self.plugins do -- 279
			if self.plugins[i + 1].id ~= id then -- 280
				self.plugins[w + 1] = self.plugins[i + 1] -- 281
				w = w + 1 -- 282
			end -- 282
			i = i + 1 -- 279
		end -- 279
	end -- 279
	__TS__ArraySetLength(self.plugins, w) -- 285
	self:syncRuntimeHooks() -- 286
end -- 276
function WatchFrontend.prototype.getPlugin(self, id) -- 290
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 291
		return self.roguelikeUi -- 292
	end -- 292
	local i = 0 -- 294
	do -- 294
		i = 0 -- 295
		while i < #self.plugins do -- 295
			if self.plugins[i + 1].id == id then -- 296
				return self.plugins[i + 1] -- 297
			end -- 297
			i = i + 1 -- 295
		end -- 295
	end -- 295
	return nil -- 300
end -- 290
function WatchFrontend.prototype.getPlugins(self) -- 303
	return self.plugins -- 304
end -- 303
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 308
	local pl = self:getPlugin("fe-02-reload-wheel") -- 309
	if pl == nil or pl.getState == nil then -- 310
		return nil -- 311
	end -- 311
	local st = pl:getState() -- 313
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 314
end -- 308
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 317
	local pl = self:getPlugin("fe-02-craft-bench") -- 318
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 319
end -- 317
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 322
	local pl = self:getPlugin("fe-02-craft-bench") -- 323
	local ____temp_1 -- 324
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 324
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 324
	else -- 324
		____temp_1 = false -- 324
	end -- 324
	return ____temp_1 -- 324
end -- 322
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 327
	local pl = self:getPlugin("fe-02-craft-bench") -- 328
	local ____temp_2 -- 329
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 329
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 329
	else -- 329
		____temp_2 = false -- 329
	end -- 329
	return ____temp_2 -- 329
end -- 327
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 337
	local g = _G -- 338
	local ____temp_3 -- 339
	if g.package ~= nil then -- 339
		____temp_3 = g.package.loaded -- 339
	else -- 339
		____temp_3 = nil -- 339
	end -- 339
	local loaded = ____temp_3 -- 339
	if loaded == nil then -- 340
		return -- 341
	end -- 341
	local rawFe = loaded["watch.fe"] -- 343
	if rawFe ~= nil and type(rawFe) == "table" then -- 344
		local watchFe = rawFe -- 345
		if watchFe.contract ~= self.contract then -- 346
			watchFe.contract = self.contract -- 347
			watchFe.audio = self.audio -- 348
			watchFe.soundscape = self.soundscape -- 349
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 350
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 351
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 352
		end -- 352
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 354
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 355
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 356
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 357
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 358
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 359
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 360
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 361
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 362
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 363
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 364
		watchFe.roguelikeUi = self.roguelikeUi -- 365
	end -- 365
end -- 337
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 369
	local scale = math.max( -- 370
		0.25, -- 370
		math.min(w / 1280, h / 720) -- 370
	) -- 370
	self.uiLayer.scaleX = scale -- 371
	self.uiLayer.scaleY = scale -- 372
	return scale -- 373
end -- 369
function WatchFrontend.prototype.setVisible(self, v) -- 377
	self.layerRoot.visible = v -- 378
	self.stageMatte.visible = v -- 379
	if not v then -- 380
		self.xiaoman3d:hide() -- 381
		self.cam.projection = nil -- 382
		self.texts:hideAll() -- 383
	end -- 383
end -- 377
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 388
	self:syncRuntimeHooks() -- 389
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 390
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 391
	self.boundPlay = p -- 392
	p.useEscortDeathSummary = true -- 393
	p:openTalentDraft() -- 394
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 395
	self.xiaoman3d:hide() -- 396
	self.cam.projection = nil -- 397
	self.cam:snap(p, w, h) -- 398
	self.adapter:reset(p) -- 399
	self.contract:resetForRoom(p) -- 400
	self.audio:stopRoomTransient() -- 401
	self.soundscape:resetForRoom(p) -- 402
	self.actors:reset(p) -- 403
	self.sceneFx:reset(p.room.key) -- 404
	self.atmosphereGrade:reset() -- 405
	self.outsideMemory3dTimer = -1 -- 406
	self.outsideMemory3dDone = false -- 407
	self.occlusion:reset() -- 408
	self.vfx:reset() -- 409
	self.hud:reset(p) -- 410
	self.waypoints:reset() -- 411
	self.jitTip:dismiss() -- 412
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 413
	local initView = self.contract:peekSnapshot(p) -- 415
	if #self.plugins > 0 then -- 416
		local i = 0 -- 417
		do -- 417
			i = 0 -- 418
			while i < #self.plugins do -- 418
				local pl = self.plugins[i + 1] -- 419
				if pl.onBindPlay ~= nil then -- 420
					pl:onBindPlay(p, initView) -- 421
				end -- 421
				i = i + 1 -- 418
			end -- 418
		end -- 418
	end -- 418
	self.roguelikeUi:onBindPlay(p, initView) -- 425
end -- 388
function WatchFrontend.prototype.clearAll(self) -- 428
	self.bgDraw:clear() -- 429
	self.escortTowerDraw:clear() -- 430
	self.bgGlow:clear() -- 431
	self.groundDraw:clear() -- 432
	self.fgDraw:clear() -- 433
	self.worldOverlayDraw:clear() -- 434
	self.fgGlow:clear() -- 435
	self.uiDraw:clear() -- 436
	self.uiInkDraw:clear() -- 437
	self.uiGlow:clear() -- 438
	self.uiMask:clear() -- 439
	self.backdropArt:beginFrame() -- 440
	self.groundArt:beginFrame() -- 441
	self.dioramaBg:beginFrame() -- 442
	self.dioramaWorld:beginFrame() -- 443
	self.dioramaFg:beginFrame() -- 444
	self.worldArt:beginFrame() -- 445
	self.uiArt:beginFrame() -- 446
	self.texts:beginFrame() -- 447
end -- 428
function WatchFrontend.prototype.finishFrame(self) -- 450
	self.backdropArt:endFrame() -- 451
	self.groundArt:endFrame() -- 452
	self.dioramaBg:endFrame() -- 453
	self.dioramaWorld:endFrame() -- 454
	self.dioramaFg:endFrame() -- 455
	self.worldArt:endFrame() -- 456
	self.uiArt:endFrame() -- 457
	self.texts:endFrame() -- 458
end -- 450
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 462
	self.stageVp = vp -- 463
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 464
	self:drawStageMatte(vp) -- 465
end -- 462
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 469
	self.stageMatte:clear() -- 470
	local sx = vp.stageX -- 471
	local sy = vp.stageY -- 472
	local sw = vp.stageW -- 473
	local sh = vp.stageH -- 474
	local rightX = sx + sw -- 475
	local topY = sy + sh -- 476
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 477
		return -- 478
	end -- 478
	local ink = toColor(PALETTE.inkVoid, 255) -- 480
	local line = toColor(PALETTE.silkDim, 92) -- 481
	if sx > 0 then -- 482
		self.stageMatte:drawRect( -- 483
			Rect(0, 0, sx, vp.fullH), -- 483
			ink -- 483
		) -- 483
	end -- 483
	if rightX < vp.fullW then -- 485
		self.stageMatte:drawRect( -- 486
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 486
			ink -- 486
		) -- 486
	end -- 486
	if sy > 0 then -- 488
		self.stageMatte:drawRect( -- 489
			Rect(sx, 0, sw, sy), -- 489
			ink -- 489
		) -- 489
	end -- 489
	if topY < vp.fullH then -- 491
		self.stageMatte:drawRect( -- 492
			Rect(sx, topY, sw, vp.fullH - topY), -- 492
			ink -- 492
		) -- 492
	end -- 492
	if not vp.isPortrait then -- 494
		if sx > 0 or rightX < vp.fullW then -- 495
			self.stageMatte:drawSegment( -- 496
				Vec2(sx, sy), -- 496
				Vec2(sx, topY), -- 496
				1, -- 496
				line -- 496
			) -- 496
			self.stageMatte:drawSegment( -- 497
				Vec2(rightX, sy), -- 497
				Vec2(rightX, topY), -- 497
				1, -- 497
				line -- 497
			) -- 497
		end -- 497
		if sy > 0 or topY < vp.fullH then -- 499
			self.stageMatte:drawSegment( -- 500
				Vec2(sx, sy), -- 500
				Vec2(rightX, sy), -- 500
				1, -- 500
				line -- 500
			) -- 500
			self.stageMatte:drawSegment( -- 501
				Vec2(sx, topY), -- 501
				Vec2(rightX, topY), -- 501
				1, -- 501
				line -- 501
			) -- 501
		end -- 501
	end -- 501
end -- 469
function WatchFrontend.prototype.showToast(self, text, duration) -- 507
	if duration == nil then -- 507
		duration = 1.8 -- 507
	end -- 507
	self.toastText = text -- 508
	self.toastTimer = duration -- 509
end -- 507
function WatchFrontend.prototype.getToastText(self) -- 512
	return self.toastTimer > 0 and self.toastText or "" -- 513
end -- 512
function WatchFrontend.prototype.drawToast(self, uiW) -- 516
	if self.toastTimer <= 0 or self.toastText == "" then -- 517
		return -- 518
	end -- 518
	local alpha = math.min(1, self.toastTimer * 2.4) -- 520
	local cx = uiW * 0.5 -- 521
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 522
	local veilW = math.max( -- 523
		340, -- 523
		math.min( -- 523
			uiW - 80, -- 523
			visualTextWidth(self.toastText, 18) + 84 -- 523
		) -- 523
	) -- 523
	drawSilkVeil( -- 524
		self.uiDraw, -- 524
		self.uiArt, -- 524
		"fe_toast_veil", -- 524
		cx, -- 524
		cy, -- 524
		veilW, -- 524
		40, -- 524
		PALETTE.inkWarm, -- 524
		0.88 * alpha, -- 524
		9 -- 524
	) -- 524
	self.texts:put( -- 525
		"sm", -- 525
		self.toastText, -- 525
		cx, -- 525
		cy, -- 525
		toColor(PALETTE.amberCore), -- 525
		0.5, -- 525
		0.5, -- 525
		"Center", -- 525
		1.4, -- 525
		0.96 * alpha, -- 525
		0.08 -- 525
	) -- 525
end -- 516
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 529
	local uiScale = math.max( -- 530
		0.25, -- 530
		math.min(w / 1280, h / 720) -- 530
	) -- 530
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 531
end -- 529
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 535
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 536
		return false -- 538
	end -- 538
	local useUiPtr = input.uiInside or input.uiPressed -- 540
	local ____useUiPtr_4 -- 541
	if useUiPtr then -- 541
		____useUiPtr_4 = input.uiInside -- 541
	else -- 541
		____useUiPtr_4 = input.inside -- 541
	end -- 541
	local inside = ____useUiPtr_4 -- 541
	local ____useUiPtr_5 -- 542
	if useUiPtr then -- 542
		____useUiPtr_5 = input.uiPressed -- 542
	else -- 542
		____useUiPtr_5 = input.fire.pressed -- 542
	end -- 542
	local pressed = ____useUiPtr_5 -- 542
	if not inside or not pressed then -- 543
		return false -- 544
	end -- 544
	local uiScale = math.max( -- 546
		0.25, -- 546
		math.min(w / 1280, h / 720) -- 546
	) -- 546
	local rawX = useUiPtr and input.uiX or input.mx -- 547
	local rawY = useUiPtr and input.uiY or input.my -- 548
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 549
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 550
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 551
	return rect.width > 0 and rect:containsPoint(pointer) -- 552
end -- 535
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 556
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 557
		return "none" -- 559
	end -- 559
	local hit = self.hud:getInteractPromptHit() -- 561
	if hit == nil then -- 562
		return "none" -- 563
	end -- 563
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 565
	local ____useUiPtr_6 -- 566
	if useUiPtr then -- 566
		____useUiPtr_6 = input.uiInside -- 566
	else -- 566
		____useUiPtr_6 = input.inside -- 566
	end -- 566
	local inside = ____useUiPtr_6 -- 566
	local ____useUiPtr_7 -- 567
	if useUiPtr then -- 567
		____useUiPtr_7 = input.uiPressed -- 567
	else -- 567
		____useUiPtr_7 = input.fire.pressed -- 567
	end -- 567
	local pressed = ____useUiPtr_7 -- 567
	local ____useUiPtr_8 -- 568
	if useUiPtr then -- 568
		____useUiPtr_8 = input.uiHeld -- 568
	else -- 568
		____useUiPtr_8 = input.fire.held -- 568
	end -- 568
	local held = ____useUiPtr_8 -- 568
	if not inside then -- 569
		return "none" -- 570
	end -- 570
	if hit.mode == "tap" and not pressed then -- 572
		return "none" -- 573
	end -- 573
	if hit.mode == "hold" and not held and not pressed then -- 575
		return "none" -- 576
	end -- 576
	local uiScale = math.max( -- 578
		0.25, -- 578
		math.min(w / 1280, h / 720) -- 578
	) -- 578
	local rawX = useUiPtr and input.uiX or input.mx -- 579
	local rawY = useUiPtr and input.uiY or input.my -- 580
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 581
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 582
end -- 556
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 585
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 586
end -- 585
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 590
	local offers = p:getStoryTalentOffers() -- 591
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 592
		return {} -- 593
	end -- 593
	local uiScale = math.max( -- 595
		0.25, -- 595
		math.min(w / 1280, h / 720) -- 595
	) -- 595
	return self.hud:talentCardRects( -- 596
		w / uiScale, -- 596
		h / uiScale, -- 596
		#offers, -- 596
		touchMode, -- 596
		self.stageVp.safeUi.top -- 596
	) -- 596
end -- 590
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 600
	if not p.escortFailed then -- 601
		return nil -- 602
	end -- 602
	local uiScale = math.max( -- 604
		0.25, -- 604
		math.min(w / 1280, h / 720) -- 604
	) -- 604
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 605
end -- 600
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 609
	if not p.escortFailed then -- 610
		return "" -- 611
	end -- 611
	if input.inputMode == "gamepad" and not input.uiPressed then -- 613
		return "" -- 614
	end -- 614
	local useUiPtr = input.uiInside or input.uiPressed -- 616
	local ____useUiPtr_9 -- 617
	if useUiPtr then -- 617
		____useUiPtr_9 = input.uiInside -- 617
	else -- 617
		____useUiPtr_9 = input.inside -- 617
	end -- 617
	local inside = ____useUiPtr_9 -- 617
	if not inside then -- 618
		return "" -- 619
	end -- 619
	local uiScale = math.max( -- 621
		0.25, -- 621
		math.min(w / 1280, h / 720) -- 621
	) -- 621
	local rawX = useUiPtr and input.uiX or input.mx -- 622
	local rawY = useUiPtr and input.uiY or input.my -- 623
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 624
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 625
	if btns.retry:containsPoint(pointer) then -- 626
		self.roguelikeUi.deathSelected = 0 -- 627
		return "retry" -- 628
	end -- 628
	if btns.title:containsPoint(pointer) then -- 630
		self.roguelikeUi.deathSelected = 1 -- 631
		return "title" -- 632
	end -- 632
	return "" -- 634
end -- 609
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 637
	if kind == "hover" then -- 638
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 639
	elseif kind == "confirm" then -- 640
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 641
	elseif kind == "back" then -- 642
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 643
	elseif kind == "start" then -- 644
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 645
	elseif kind == "pauseOpen" then -- 646
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 647
	elseif kind == "pauseClose" then -- 648
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 649
	elseif kind == "toggle" then -- 650
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 651
	end -- 651
end -- 637
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 656
	self:syncRuntimeHooks() -- 657
	local safeDt = math.min( -- 658
		0.05, -- 658
		math.max(0, dt) -- 658
	) -- 658
	self.time = self.time + safeDt -- 659
	if self.toastTimer > 0 then -- 660
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 661
	end -- 661
	if self.screen == "title" and self.boundPlay ~= nil then -- 663
		self.audio:stopRoomTransient() -- 664
		self.boundPlay = nil -- 665
	end -- 665
	self.audio:update(safeDt) -- 667
	self.xiaoman3d:hide() -- 668
	self.atmosphereGrade:clearPostEffect() -- 669
	self.cam.projection = nil -- 670
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 671
	self:setVisible(true) -- 672
	self:clearAll() -- 673
	local uiScale = self:resizeInterface(w, h) -- 674
	local act = self.menus:updateAndDrawScreen( -- 675
		dt, -- 676
		self.screen, -- 677
		input, -- 678
		self.stage, -- 679
		self.bgDraw, -- 680
		self.bgGlow, -- 681
		self.backdropArt, -- 682
		self.uiArt, -- 683
		self.uiDraw, -- 684
		self.uiInkDraw, -- 685
		self.uiGlow, -- 686
		self.texts, -- 687
		w, -- 688
		h, -- 689
		uiScale, -- 690
		self.stageVp.safeUi -- 691
	) -- 691
	if self.screen == "title" then -- 693
		self.sceneFx:drawTitleAtmosphere( -- 694
			self.bgGlow, -- 694
			self.fgGlow, -- 694
			self.backdropArt, -- 694
			self.worldArt, -- 694
			w, -- 694
			h, -- 694
			self.time -- 694
		) -- 694
	end -- 694
	self:drawToast(w / uiScale) -- 696
	self:finishFrame() -- 697
	return act -- 698
end -- 656
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 702
	local offers = p:getStoryTalentOffers() -- 703
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 704
		return false -- 705
	end -- 705
	if input.inputMode == "gamepad" and not input.uiPressed then -- 707
		return false -- 708
	end -- 708
	local useUiPtr = input.uiInside or input.uiPressed -- 710
	local ____useUiPtr_10 -- 711
	if useUiPtr then -- 711
		____useUiPtr_10 = input.uiInside -- 711
	else -- 711
		____useUiPtr_10 = input.inside -- 711
	end -- 711
	local inside = ____useUiPtr_10 -- 711
	if not inside then -- 712
		return false -- 713
	end -- 713
	local uiScale = math.max( -- 715
		0.25, -- 715
		math.min(w / 1280, h / 720) -- 715
	) -- 715
	local uiW = w / uiScale -- 716
	local uiH = h / uiScale -- 717
	local rawX = useUiPtr and input.uiX or input.mx -- 718
	local rawY = useUiPtr and input.uiY or input.my -- 719
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 720
	local boxes = self.hud:talentCardRects( -- 721
		uiW, -- 721
		uiH, -- 721
		#offers, -- 721
		input:isTouchMode(), -- 721
		self.stageVp.safeUi.top -- 721
	) -- 721
	local i = 0 -- 722
	do -- 722
		i = 0 -- 723
		while i < #boxes do -- 723
			if boxes[i + 1]:containsPoint(pointer) then -- 724
				return p:chooseTalent(i) -- 725
			end -- 725
			i = i + 1 -- 723
		end -- 723
	end -- 723
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 729
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 730
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 731
end -- 702
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 736
	self:syncRuntimeHooks() -- 737
	self:setVisible(true) -- 738
	if self.boundPlay ~= p then -- 739
		self:bindPlay(p, w, h) -- 740
	end -- 740
	local safeDt = math.min( -- 742
		0.05, -- 742
		math.max(0.001, dt) -- 742
	) -- 742
	if self.toastTimer > 0 then -- 743
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 744
	end -- 744
	self.audio:setPaused(p.paused) -- 746
	self.audio:setCameraRef( -- 747
		self.cam.x, -- 747
		w / math.max(0.25, self.cam.ppu) -- 747
	) -- 747
	self.audio:update(safeDt) -- 748
	local ev -- 750
	local worldDt = 0 -- 751
	local uiDt = 0 -- 752
	if not p.paused then -- 754
		ev = self.adapter:sample(p) -- 756
		local ____ev_shotFired_11 -- 757
		if ev.shotFired then -- 757
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 757
		else -- 757
			____ev_shotFired_11 = nil -- 757
		end -- 757
		local shotMuzzle = ____ev_shotFired_11 -- 757
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 758
		self.audio:ingestEvents(ev, p) -- 759
		if ev.playerHit then -- 760
			input:vibrate(0.036) -- 761
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 762
			input:vibrate(0.024) -- 763
		elseif ev.coverDeflect then -- 764
			input:vibrate(0.018) -- 765
		elseif ev.knockPulse then -- 766
			input:vibrate(0.014) -- 767
		end -- 767
	else -- 767
		ev = self.adapter:emptyFrame(p) -- 771
		self.narrative.wipeT = 0 -- 772
	end -- 772
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 775
	if not p.paused then -- 776
		local clampedScale = math.max( -- 777
			0, -- 777
			math.min(2, view.timeScale) -- 777
		) -- 777
		uiDt = safeDt -- 778
		worldDt = safeDt * clampedScale -- 779
	end -- 779
	local uiScale = self:resizeInterface(w, h) -- 782
	local uiW = w / uiScale -- 783
	local uiH = h / uiScale -- 784
	local ctx = { -- 786
		p = p, -- 787
		view = view, -- 788
		events = ev, -- 789
		input = input, -- 790
		cam = self.cam, -- 791
		audio = self.audio, -- 792
		assets = self.worldArt, -- 793
		backdropArt = self.backdropArt, -- 794
		worldArt = self.worldArt, -- 795
		uiArt = self.uiArt, -- 796
		uiMask = self.uiMask, -- 797
		dioramaBg = self.dioramaBg, -- 798
		dioramaWorld = self.dioramaWorld, -- 799
		dioramaFg = self.dioramaFg, -- 800
		texts = self.texts, -- 801
		worldDt = worldDt, -- 802
		uiDt = uiDt, -- 803
		w = w, -- 804
		h = h, -- 805
		uiW = uiW, -- 806
		uiH = uiH, -- 807
		uiScale = uiScale, -- 808
		safeUi = self.stageVp.safeUi, -- 809
		paused = p.paused -- 810
	} -- 810
	local i = 0 -- 814
	do -- 814
		i = 0 -- 815
		while i < #self.plugins do -- 815
			local pl = self.plugins[i + 1] -- 816
			if pl.update ~= nil then -- 817
				pl:update(ctx) -- 818
			end -- 818
			i = i + 1 -- 815
		end -- 815
	end -- 815
	self.roguelikeUi:update(ctx) -- 821
	if not p.paused then -- 823
		self.time = self.time + worldDt -- 824
		self.cam:update(worldDt, p, w, h) -- 825
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 826
		self.audio:setCameraRef( -- 827
			self.cam.x, -- 827
			w / math.max(0.25, self.cam.ppu) -- 827
		) -- 827
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 828
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 829
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 830
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 831
		if view.visualMode == "pixel" then -- 832
			self.sceneFx:update(worldDt, p, self.cam) -- 833
		end -- 833
		self.vfx:update( -- 835
			worldDt, -- 835
			themeOf(p.room.key).ambient -- 835
		) -- 835
		self.hud:update(safeDt, p) -- 836
		self.narrative:update( -- 837
			safeDt, -- 837
			p, -- 837
			ev, -- 837
			input.frameInteractPressed, -- 837
			self.audio -- 837
		) -- 837
	else -- 837
		self.cam:update(0, p, w, h) -- 839
	end -- 839
	self:clearAll() -- 842
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 844
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 845
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 846
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 847
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 848
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 850
	if p.room.key == "outside" then -- 851
		local beatTriggered = __TS__ArraySome( -- 852
			ev.storyBeats, -- 852
			function(____, b) return b.beat == "red_cart_memory" end -- 852
		) -- 852
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 853
			self.outsideMemory3dDone = true -- 854
			self.outsideMemory3dTimer = 0 -- 855
		end -- 855
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 857
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 858
			if self.outsideMemory3dTimer >= 1.85 then -- 859
				self.outsideMemory3dTimer = -1 -- 860
			end -- 860
		end -- 860
	else -- 860
		self.outsideMemory3dTimer = -1 -- 864
		self.outsideMemory3dDone = false -- 865
	end -- 865
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 867
		0, -- 868
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 868
	) or rawClothMem -- 869
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 871
	local ____temp_12 -- 879
	if towerLive ~= nil then -- 879
		____temp_12 = towerLive.active -- 879
	else -- 879
		____temp_12 = false -- 879
	end -- 879
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 878
	local ____temp_13 -- 885
	if gateDbg ~= nil then -- 885
		____temp_13 = gateDbg.active -- 885
	else -- 885
		____temp_13 = false -- 885
	end -- 885
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 886
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 887
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 888
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 889
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 890
	local ____temp_14 -- 891
	if gateDbg ~= nil then -- 891
		____temp_14 = gateDbg.behindGateSilent -- 891
	else -- 891
		____temp_14 = false -- 891
	end -- 891
	local camCue = {tower = ____temp_20, gate = { -- 877
		active = ____temp_13, -- 885
		morph = ____temp_15, -- 886
		effectiveMorph = ____temp_16, -- 887
		countTick = ____temp_17, -- 888
		reunionPixelReturn = ____temp_18, -- 889
		behindGateImpulse = ____temp_19, -- 890
		behindGateSilent = ____temp_14 -- 891
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 893
	if use3D then -- 898
		self.xiaoman3d:render( -- 899
			p, -- 899
			self.cam, -- 899
			self.actors, -- 899
			worldDt, -- 899
			w, -- 899
			h, -- 899
			self.stageVp, -- 899
			self.worldOverlayDraw, -- 899
			camCue -- 899
		) -- 899
	else -- 899
		self.xiaoman3d:hide() -- 901
		self.cam.projection = nil -- 902
		local backdropHandled = false -- 905
		do -- 905
			i = 0 -- 906
			while i < #self.plugins do -- 906
				local pl = self.plugins[i + 1] -- 907
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 908
					backdropHandled = true -- 909
				end -- 909
				i = i + 1 -- 906
			end -- 906
		end -- 906
		if not backdropHandled then -- 912
			self.stage:drawBackdrop( -- 913
				self.bgDraw, -- 913
				self.bgGlow, -- 913
				self.backdropArt, -- 913
				p, -- 913
				self.cam, -- 913
				self.time -- 913
			) -- 913
		end -- 913
		if view.visualMode == "pixel" then -- 915
			self.escortWorld:drawBackdropOverlay( -- 916
				self.bgDraw, -- 916
				self.bgGlow, -- 916
				self.backdropArt, -- 916
				p, -- 916
				self.cam, -- 916
				self.time, -- 916
				self.escortTowerDraw -- 916
			) -- 916
			self.sceneFx:drawBackdropFx( -- 917
				self.bgDraw, -- 917
				self.bgGlow, -- 917
				self.backdropArt, -- 917
				p, -- 917
				self.cam -- 917
			) -- 917
		end -- 917
		local worldHandled = false -- 921
		do -- 921
			i = 0 -- 922
			while i < #self.plugins do -- 922
				local pl = self.plugins[i + 1] -- 923
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 924
					worldHandled = true -- 925
				end -- 925
				i = i + 1 -- 922
			end -- 922
		end -- 922
		if not worldHandled then -- 928
			self.stage:drawPlayableWorld( -- 929
				self.groundDraw, -- 930
				self.fgGlow, -- 931
				self.worldArt, -- 932
				p, -- 933
				self.cam, -- 934
				self.time, -- 935
				self.occlusion, -- 936
				worldDt, -- 937
				self.groundArt, -- 938
				self.fgDraw, -- 939
				self.worldOverlayDraw -- 940
			) -- 940
		end -- 940
		local propsHandled = false -- 945
		do -- 945
			i = 0 -- 946
			while i < #self.plugins do -- 946
				local pl = self.plugins[i + 1] -- 947
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 948
					propsHandled = true -- 949
				end -- 949
				i = i + 1 -- 946
			end -- 946
		end -- 946
		if not propsHandled then -- 952
			self.props:drawAll( -- 953
				self.fgDraw, -- 953
				self.fgGlow, -- 953
				self.worldArt, -- 953
				p, -- 953
				self.cam, -- 953
				self.time, -- 953
				self.occlusion, -- 953
				worldDt, -- 953
				self.groundArt -- 953
			) -- 953
		end -- 953
		if view.visualMode == "pixel" then -- 955
			self.escortWorld:drawWorldSetpieces( -- 956
				self.fgDraw, -- 956
				self.fgGlow, -- 956
				self.worldArt, -- 956
				p, -- 956
				view, -- 956
				self.cam, -- 956
				self.time -- 956
			) -- 956
			self.sceneFx:drawWorldFx( -- 957
				self.fgDraw, -- 957
				self.fgGlow, -- 957
				self.worldArt, -- 957
				p, -- 957
				self.cam -- 957
			) -- 957
		end -- 957
		if view.visualMode ~= "museum" then -- 961
			local pose -- 962
			for ____, pl in ipairs(self.plugins) do -- 963
				if pl.drawPartyPose ~= nil then -- 964
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 965
					if pose ~= nil then -- 966
						break -- 966
					end -- 966
				end -- 966
			end -- 966
			self.actors:drawAll( -- 969
				self.worldOverlayDraw, -- 969
				self.fgGlow, -- 969
				self.worldArt, -- 969
				p, -- 969
				self.cam, -- 969
				pose -- 969
			) -- 969
		end -- 969
		do -- 969
			i = 0 -- 971
			while i < #self.plugins do -- 971
				local pl = self.plugins[i + 1] -- 972
				if pl.drawActorsOverlay ~= nil then -- 973
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 974
				end -- 974
				i = i + 1 -- 971
			end -- 971
		end -- 971
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 977
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 980
		if view.visualMode == "pixel" then -- 983
			self.stage:drawForegroundFraming( -- 984
				self.worldOverlayDraw, -- 984
				w, -- 984
				h, -- 984
				p, -- 984
				self.cam -- 984
			) -- 984
			self.escortWorld:drawForegroundFraming( -- 985
				self.worldOverlayDraw, -- 985
				self.fgGlow, -- 985
				self.worldArt, -- 985
				p, -- 985
				self.cam, -- 985
				self.time -- 985
			) -- 985
			self.sceneFx:drawForegroundWeather( -- 986
				self.fgGlow, -- 986
				p, -- 986
				self.cam, -- 986
				w, -- 986
				h -- 986
			) -- 986
		end -- 986
	end -- 986
	self.atmosphereGrade:update( -- 989
		worldDt, -- 989
		p, -- 989
		view, -- 989
		use3D, -- 989
		camCue -- 989
	) -- 989
	self.atmosphereGrade:drawOverlay( -- 990
		self.worldOverlayDraw, -- 990
		self.fgGlow, -- 990
		p, -- 990
		view, -- 990
		w, -- 990
		h, -- 990
		use3D, -- 990
		camCue -- 990
	) -- 990
	self.vfx:drawScreenVfx( -- 991
		self.fgGlow, -- 991
		w, -- 991
		h, -- 991
		p.room.key, -- 991
		not use3D and view.visualMode ~= "pixel" -- 991
	) -- 991
	local action = {type = "none"} -- 994
	if p.paused then -- 995
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 996
		action = self.menus:updateAndDrawPause( -- 1000
			safeDt, -- 1001
			input, -- 1002
			self.uiDraw, -- 1003
			self.uiInkDraw, -- 1004
			self.uiArt, -- 1005
			self.uiGlow, -- 1006
			self.texts, -- 1007
			uiW, -- 1008
			uiH, -- 1009
			uiScale, -- 1010
			view.assistHintsEnabled, -- 1011
			function() -- 1012
				local next = self.contract:toggleAssistHints() -- 1013
				input.settings.assistHints = next -- 1014
				saveControlSettings(input.settings) -- 1015
			end, -- 1012
			self.stageVp.safeUi, -- 1017
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1018
			view.roguelike.active, -- 1019
			function() -- 1020
				self.roguelikeUi:openLedger() -- 1021
			end, -- 1020
			canSaveCurrent, -- 1023
			p.room.key == "tutorial" -- 1024
		) -- 1024
	else -- 1024
		local cutsceneHandled = false -- 1028
		do -- 1028
			i = 0 -- 1029
			while i < #self.plugins do -- 1029
				local pl = self.plugins[i + 1] -- 1030
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1031
					self.uiDraw, -- 1032
					self.uiInkDraw, -- 1032
					self.uiArt, -- 1032
					self.uiGlow, -- 1032
					ctx -- 1032
				) then -- 1032
					cutsceneHandled = true -- 1033
				end -- 1033
				i = i + 1 -- 1029
			end -- 1029
		end -- 1029
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1037
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1038
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1039
		if not cutsceneHandled and not roguelikeModal then -- 1040
			local ____touchOverlayVisible_21 -- 1041
			if touchOverlayVisible then -- 1041
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1041
			else -- 1041
				____touchOverlayVisible_21 = 0 -- 1041
			end -- 1041
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1041
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1042
			local ____useHudPtr_22 -- 1043
			if useHudPtr then -- 1043
				____useHudPtr_22 = input.uiInside -- 1043
			else -- 1043
				____useHudPtr_22 = input.inside -- 1043
			end -- 1043
			local hudPtrInside = ____useHudPtr_22 -- 1043
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1044
			self.hud:draw( -- 1045
				self.uiDraw, -- 1046
				self.uiInkDraw, -- 1047
				self.uiArt, -- 1048
				self.uiGlow, -- 1049
				self.texts, -- 1050
				p, -- 1051
				self.cam, -- 1052
				self.vfx, -- 1053
				self.narrative.letterbox, -- 1054
				uiScale, -- 1055
				view.assistHintsEnabled, -- 1056
				true, -- 1057
				input.inputMode, -- 1058
				input.gamepadLayout, -- 1059
				self.stageVp.safeUi, -- 1060
				input.retryHoldProgress, -- 1061
				touchOverlayVisible, -- 1062
				hudPtr, -- 1063
				hudPtrInside, -- 1064
				touchPauseAvoidUi -- 1065
			) -- 1065
			if view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1067
				local wpAlpha = math.max( -- 1072
					0, -- 1072
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1072
				) -- 1072
				self.waypoints:draw( -- 1073
					safeDt, -- 1074
					self.uiDraw, -- 1075
					self.uiInkDraw, -- 1076
					self.uiArt, -- 1077
					self.uiGlow, -- 1078
					self.texts, -- 1079
					p, -- 1080
					self.cam, -- 1081
					guideState.waypoints, -- 1082
					uiW, -- 1083
					uiH, -- 1084
					uiScale, -- 1085
					input.inputMode, -- 1086
					self.stageVp.safeUi, -- 1087
					touchOverlayVisible, -- 1088
					self.hud:hasActiveWorldPrompt(), -- 1089
					wpAlpha -- 1090
				) -- 1090
			end -- 1090
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1093
			local savedBannerT = self.narrative.bannerT -- 1094
			if suppressBanner then -- 1095
				self.narrative.bannerT = 0 -- 1096
			end -- 1096
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1098
			self.narrative:draw( -- 1099
				self.uiDraw, -- 1100
				self.uiInkDraw, -- 1101
				self.uiGlow, -- 1102
				self.uiArt, -- 1103
				self.texts, -- 1104
				p, -- 1105
				uiW, -- 1106
				uiH, -- 1107
				view.assistHintsEnabled, -- 1108
				input.inputMode, -- 1109
				input.gamepadLayout, -- 1110
				self.stageVp.safeUi, -- 1111
				self.cam, -- 1112
				uiScale, -- 1113
				self.hud:getInteractPromptHit() ~= nil, -- 1114
				use3D, -- 1115
				hasRouteTrackTop, -- 1116
				guideState -- 1117
			) -- 1117
			if suppressBanner then -- 1119
				self.narrative.bannerT = savedBannerT -- 1120
			end -- 1120
		elseif cutsceneHandled then -- 1122
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1124
				self.waypoints:draw( -- 1125
					safeDt, -- 1126
					self.uiDraw, -- 1127
					self.uiInkDraw, -- 1128
					self.uiArt, -- 1129
					self.uiGlow, -- 1130
					self.texts, -- 1131
					p, -- 1132
					self.cam, -- 1133
					guideState.waypoints, -- 1134
					uiW, -- 1135
					uiH, -- 1136
					uiScale, -- 1137
					input.inputMode, -- 1138
					self.stageVp.safeUi, -- 1139
					touchOverlayVisible, -- 1140
					false, -- 1141
					0.96 -- 1142
				) -- 1142
				self.narrative:drawPrologueEscapeGuide( -- 1144
					self.uiDraw, -- 1145
					self.uiInkDraw, -- 1146
					self.uiGlow, -- 1147
					self.uiArt, -- 1148
					self.texts, -- 1149
					p, -- 1150
					uiW, -- 1151
					uiH, -- 1152
					input.inputMode, -- 1153
					input.gamepadLayout, -- 1154
					self.stageVp.safeUi, -- 1155
					guideState -- 1156
				) -- 1156
			end -- 1156
			self.narrative:drawCutsceneDialogue( -- 1160
				self.uiDraw, -- 1161
				self.uiInkDraw, -- 1162
				self.uiArt, -- 1163
				self.texts, -- 1164
				p, -- 1165
				uiW, -- 1166
				uiH, -- 1167
				self.stageVp.safeUi, -- 1168
				self.uiGlow -- 1169
			) -- 1169
		end -- 1169
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1173
		do -- 1173
			i = 0 -- 1174
			while i < #self.plugins do -- 1174
				local pl = self.plugins[i + 1] -- 1175
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1176
					self.uiDraw, -- 1177
					self.uiInkDraw, -- 1177
					self.uiArt, -- 1177
					self.uiGlow, -- 1177
					ctx -- 1177
				) then -- 1177
					suppressReticle = true -- 1178
				end -- 1178
				i = i + 1 -- 1174
			end -- 1174
		end -- 1174
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1181
			self.uiDraw, -- 1182
			self.uiInkDraw, -- 1182
			self.uiArt, -- 1182
			self.uiGlow, -- 1182
			ctx -- 1182
		) then -- 1182
			suppressReticle = true -- 1183
		end -- 1183
		local ____temp_26 = not suppressReticle -- 1185
		if ____temp_26 then -- 1185
			local ____temp_25 = p.room.key == "tutorial" -- 1185
			if ____temp_25 then -- 1185
				local ____opt_23 = p.tutorialGuide -- 1185
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1185
			end -- 1185
			____temp_26 = not ____temp_25 -- 1185
		end -- 1185
		if ____temp_26 then -- 1185
			self.hud:drawReticleOverlay( -- 1186
				self.uiInkDraw, -- 1187
				self.uiArt, -- 1188
				self.uiGlow, -- 1189
				p, -- 1190
				self.cam, -- 1191
				self.vfx, -- 1192
				self.narrative.letterbox, -- 1193
				uiScale, -- 1194
				input:isTouchMode() -- 1195
			) -- 1195
		end -- 1195
		if p.room.key == "tutorial" then -- 1200
			action = self:drawTutorialStageUi( -- 1201
				p, -- 1201
				input, -- 1201
				uiW, -- 1201
				uiH, -- 1201
				uiScale, -- 1201
				touchOverlayVisible -- 1201
			) -- 1201
		else -- 1201
			self:updateAndDrawJitTip( -- 1204
				p, -- 1205
				input, -- 1206
				uiDt, -- 1207
				uiW, -- 1208
				uiH, -- 1209
				uiScale, -- 1210
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1211
			) -- 1211
		end -- 1211
		if view.isRehearsal then -- 1216
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1217
			drawSilkVeil( -- 1218
				self.uiDraw, -- 1218
				self.uiArt, -- 1218
				"rehearsal_tag_veil", -- 1218
				uiW * 0.5, -- 1218
				uiH - 22 - self.stageVp.safeUi.top, -- 1218
				168, -- 1218
				26, -- 1218
				PALETTE.inkWarm, -- 1218
				0.74, -- 1218
				8 -- 1218
			) -- 1218
			self.texts:put( -- 1219
				"xs", -- 1219
				badgeText, -- 1219
				uiW * 0.5, -- 1219
				uiH - 22 - self.stageVp.safeUi.top, -- 1219
				toColor(PALETTE.amberCore), -- 1219
				0.5, -- 1219
				0.5, -- 1219
				"Center", -- 1219
				1.2, -- 1219
				0.92, -- 1219
				0.08 -- 1219
			) -- 1219
		end -- 1219
	end -- 1219
	self:drawToast(uiW) -- 1223
	self:finishFrame() -- 1224
	return action -- 1225
end -- 736
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1229
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1237
	local ____useUiPtr_27 -- 1238
	if useUiPtr then -- 1238
		____useUiPtr_27 = input.uiInside -- 1238
	else -- 1238
		____useUiPtr_27 = input.inside -- 1238
	end -- 1238
	local ptrInside = ____useUiPtr_27 -- 1238
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1239
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1240
	local ____opt_28 = p.tutorialGuide -- 1243
	if (____opt_28 and ____opt_28.completed) == true then -- 1243
		local dlgW = math.min(580, uiW - 96) -- 1244
		local dlgH = 264 -- 1245
		local dlgX = (uiW - dlgW) * 0.5 -- 1246
		local dlgY = (uiH - dlgH) * 0.5 -- 1247
		local btnW = 204 -- 1248
		local btnH = 42 -- 1249
		local btnGap = 28 -- 1250
		local btnY = dlgY + 34 -- 1251
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1252
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1253
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1254
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1255
		if input.navLeft or input.navPrevTab then -- 1257
			self.tutorialDoneSel = 0 -- 1258
		elseif input.navRight or input.navNextTab then -- 1259
			self.tutorialDoneSel = 1 -- 1260
		elseif hit0 then -- 1261
			self.tutorialDoneSel = 0 -- 1262
		elseif hit1 then -- 1263
			self.tutorialDoneSel = 1 -- 1264
		end -- 1264
		self.uiDraw:drawRect( -- 1267
			Rect(0, 0, uiW, uiH), -- 1267
			Color(7, 10, 16, 178) -- 1267
		) -- 1267
		self.uiDraw:drawRect( -- 1268
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1268
			Color(14, 18, 28, 246) -- 1268
		) -- 1268
		drawFiligreeCorners( -- 1269
			self.uiInkDraw, -- 1269
			self.uiArt, -- 1269
			"tut_done_frame", -- 1269
			dlgX, -- 1269
			dlgY, -- 1269
			dlgW, -- 1269
			dlgH, -- 1269
			PALETTE.amberCore, -- 1269
			0.88, -- 1269
			28, -- 1269
			true, -- 1269
			5 -- 1269
		) -- 1269
		self.texts:put( -- 1270
			"lg", -- 1270
			"初演成器 · 准备启程", -- 1270
			uiW * 0.5, -- 1270
			dlgY + dlgH - 42, -- 1270
			toColor(PALETTE.textBright), -- 1270
			0.5, -- 1270
			0.5, -- 1270
			"Center", -- 1270
			3, -- 1270
			0.98, -- 1270
			0.1 -- 1270
		) -- 1270
		drawHairline( -- 1271
			self.uiInkDraw, -- 1271
			self.uiArt, -- 1271
			"tut_done_div", -- 1271
			uiW * 0.5, -- 1271
			dlgY + dlgH - 70, -- 1271
			dlgW - 88, -- 1271
			PALETTE.silkDim, -- 1271
			0.58, -- 1271
			true, -- 1271
			4 -- 1271
		) -- 1271
		self.texts:put( -- 1272
			"sm", -- 1272
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1272
			uiW * 0.5, -- 1272
			dlgY + dlgH - 106, -- 1272
			toColor(PALETTE.amberCore), -- 1272
			0.5, -- 1272
			0.5, -- 1272
			"Center", -- 1272
			0.8, -- 1272
			0.96, -- 1272
			0.08 -- 1272
		) -- 1272
		self.texts:put( -- 1273
			"xs", -- 1273
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1273
			uiW * 0.5, -- 1273
			dlgY + dlgH - 134, -- 1273
			toColor(PALETTE.textMid), -- 1273
			0.5, -- 1273
			0.5, -- 1273
			"Center", -- 1273
			0.4, -- 1273
			0.9, -- 1273
			0.08 -- 1273
		) -- 1273
		local function drawBtn(box, label, selected, primary) -- 1275
			if selected and primary then -- 1276
				fillRadialGlow( -- 1277
					self.uiGlow, -- 1277
					box.x + box.width * 0.5, -- 1277
					box.y + box.height * 0.5, -- 1277
					box.width * 0.55, -- 1277
					28, -- 1277
					toColor(PALETTE.rouge, 54), -- 1277
					Color(182, 58, 56, 0), -- 1277
					12 -- 1277
				) -- 1277
			end -- 1277
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1279
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1282
			self.uiInkDraw:drawRect( -- 1283
				box, -- 1283
				fill, -- 1283
				selected and 1.3 or 0.9, -- 1283
				toColor(bd, selected and 238 or 145) -- 1283
			) -- 1283
			self.texts:put( -- 1284
				"sm", -- 1284
				label, -- 1284
				box.x + box.width * 0.5, -- 1284
				box.y + box.height * 0.5, -- 1284
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1284
				0.5, -- 1284
				0.5, -- 1284
				"Center", -- 1284
				1.4, -- 1284
				selected and 1 or 0.86, -- 1284
				0.08 -- 1284
			) -- 1284
		end -- 1275
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1286
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1287
		if input.navBack or input.uiRightPressed then -- 1289
			self:playMenuUiSound("back") -- 1290
			return {type = "toTitle"} -- 1291
		end -- 1291
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1293
			input.fire.pressed = false -- 1294
			input.uiPressed = false -- 1295
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1296
			self:playMenuUiSound(goStart and "start" or "back") -- 1297
			return {type = goStart and "start" or "toTitle"} -- 1298
		end -- 1298
		return {type = "none"} -- 1300
	end -- 1300
	local safe = self.stageVp.safeUi -- 1304
	local btnW = 78 -- 1305
	local btnH = 26 -- 1306
	local gap = 8 -- 1307
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1308
	local rightEdge = uiW - 32 - safe.right -- 1309
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1310
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1311
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1312
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1313
	self.uiDraw:drawRect( -- 1315
		resetBox, -- 1315
		Color(14, 18, 28, resetHover and 228 or 178), -- 1315
		0.9, -- 1315
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1315
	) -- 1315
	self.texts:put( -- 1316
		"xs", -- 1316
		"重练本节", -- 1316
		resetBox.x + btnW * 0.5, -- 1316
		topY, -- 1316
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1316
		0.5, -- 1316
		0.5, -- 1316
		"Center", -- 1316
		0.4, -- 1316
		0.94, -- 1316
		0.08 -- 1316
	) -- 1316
	self.uiDraw:drawRect( -- 1318
		skipBox, -- 1318
		Color(24, 18, 22, skipHover and 232 or 184), -- 1318
		0.9, -- 1318
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1318
	) -- 1318
	self.texts:put( -- 1319
		"xs", -- 1319
		"跳过本节", -- 1319
		skipBox.x + btnW * 0.5, -- 1319
		topY, -- 1319
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1319
		0.5, -- 1319
		0.5, -- 1319
		"Center", -- 1319
		0.4, -- 1319
		0.96, -- 1319
		0.08 -- 1319
	) -- 1319
	if clicked and resetHover then -- 1321
		input.fire.pressed = false -- 1322
		input.fire.held = false -- 1323
		input.uiPressed = false -- 1324
		self:playMenuUiSound("toggle") -- 1325
		return {type = "tutorialResetStep"} -- 1326
	end -- 1326
	if clicked and skipHover then -- 1328
		input.fire.pressed = false -- 1329
		input.fire.held = false -- 1330
		input.uiPressed = false -- 1331
		self:playMenuUiSound("confirm") -- 1332
		return {type = "tutorialSkipStep"} -- 1333
	end -- 1333
	return {type = "none"} -- 1335
end -- 1229
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1339
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1349
		input.settings.reloadTipSeen = true -- 1350
		saveControlSettings(input.settings) -- 1351
		if self.jitTip.activeKind == "reload" then -- 1352
			self.jitTip:dismiss() -- 1353
		end -- 1353
	end -- 1353
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1356
		input.settings.craftTipSeen = true -- 1357
		saveControlSettings(input.settings) -- 1358
		if self.jitTip.activeKind == "craft" then -- 1359
			self.jitTip:dismiss() -- 1360
		end -- 1360
	end -- 1360
	if not input.settings.assistHints then -- 1364
		self.jitTip:dismiss() -- 1365
		return -- 1366
	end -- 1366
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1368
		return -- 1370
	end -- 1370
	if self.jitTip.activeKind == nil then -- 1373
		local ____opt_30 = p.room.campaign -- 1374
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1374
			self.jitTip:show("reload") -- 1375
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1376
			self.jitTip:show("craft") -- 1377
		end -- 1377
	end -- 1377
	local kind = self.jitTip.activeKind -- 1381
	if kind == nil then -- 1382
		return -- 1382
	end -- 1382
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1384
	local ____useUiPtr_32 -- 1385
	if useUiPtr then -- 1385
		____useUiPtr_32 = input.uiInside -- 1385
	else -- 1385
		____useUiPtr_32 = input.inside -- 1385
	end -- 1385
	local ptrInside = ____useUiPtr_32 -- 1385
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1386
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1387
	local res = self.jitTip:updateAndDraw( -- 1389
		{ -- 1390
			dt = uiDt, -- 1391
			inside = ptrInside, -- 1392
			pointer = ptr, -- 1393
			click = clicked, -- 1394
			mode = input.inputMode, -- 1395
			layout = input.settings.gamepadLayout, -- 1396
			safe = self.stageVp.safeUi -- 1397
		}, -- 1397
		self.uiDraw, -- 1399
		self.uiInkDraw, -- 1400
		self.uiArt, -- 1401
		self.uiGlow, -- 1402
		self.texts, -- 1403
		uiW, -- 1404
		uiH, -- 1405
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1406
	) -- 1406
	if res == "dismissed" then -- 1409
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1410
			input.settings.reloadTipSeen = true -- 1411
			saveControlSettings(input.settings) -- 1412
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1413
			input.settings.craftTipSeen = true -- 1414
			saveControlSettings(input.settings) -- 1415
		end -- 1415
		if clicked then -- 1417
			input.fire.pressed = false -- 1418
			input.uiPressed = false -- 1419
		end -- 1419
	elseif res == "consumed" and clicked then -- 1421
		input.fire.pressed = false -- 1422
		input.uiPressed = false -- 1423
	end -- 1423
end -- 1339
return ____exports -- 1339
