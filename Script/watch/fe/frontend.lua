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
function WatchFrontend.prototype.____constructor(self, parent) -- 118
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
	self.toastText = "" -- 111
	self.toastTimer = 0 -- 112
	self.tutorialDoneSel = 0 -- 113
	self.outsideMemory3dTimer = -1 -- 115
	self.outsideMemory3dDone = false -- 116
	self.layerRoot = Node() -- 119
	self.layerRoot.order = 5 -- 120
	self.layerRoot:addTo(parent) -- 121
	self.stageMatte = DrawNode() -- 122
	self.stageMatte.order = 50 -- 123
	self.stageMatte:addTo(parent) -- 124
	ensureSecondHalfAssetsRegistered() -- 125
	ensureDarkPixelAssetsRegistered() -- 126
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 127
	self.layerRoot:onCleanup(function() -- 128
		self.atmosphereGrade:clearPostEffect() -- 129
	end) -- 128
	self.audio:attachHost(self.layerRoot) -- 132
	self.menus.onUiSound = function(____, kind) -- 133
		self:playMenuUiSound(kind) -- 134
	end -- 133
	self.menus.onAudioSettingsChanged = function(____, inp) -- 136
		self.audio:applyUserVolumes(inp.settings) -- 137
	end -- 136
	self.menus.onAssistSettingsChanged = function(____, inp) -- 139
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 140
	end -- 139
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 142
		if rowId == "modeLock" then -- 143
			if inp:isModeLocked() then -- 144
				self:showToast( -- 145
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 145
					2.2 -- 145
				) -- 145
			else -- 145
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 147
			end -- 147
		elseif rowId == "modeSelect" then -- 149
			self:showToast( -- 150
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 150
				2.4 -- 150
			) -- 150
		end -- 150
	end -- 142
	local additive = BlendFunc("SrcAlpha", "One") -- 154
	self.bgDraw = DrawNode() -- 156
	self.bgDraw.order = 10 -- 157
	self.bgDraw:addTo(self.layerRoot) -- 158
	self.escortTowerDraw = DrawNode() -- 161
	self.escortTowerDraw.order = 13 -- 162
	self.escortTowerDraw:addTo(self.layerRoot) -- 163
	self.bgGlow = DrawNode() -- 165
	self.bgGlow.order = 15 -- 166
	self.bgGlow.blendFunc = additive -- 167
	self.bgGlow:addTo(self.layerRoot) -- 168
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 170
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 171
	self.groundDraw = DrawNode() -- 173
	self.groundDraw.order = 20 -- 174
	self.groundDraw:addTo(self.layerRoot) -- 175
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 176
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 177
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 178
	self.worldOverlayDraw = DrawNode() -- 179
	self.worldOverlayDraw.order = 33 -- 180
	self.worldOverlayDraw:addTo(self.layerRoot) -- 181
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 182
	self.fgDraw = DrawNode() -- 184
	self.fgDraw.order = 30 -- 185
	self.fgDraw:addTo(self.layerRoot) -- 186
	self.fgGlow = DrawNode() -- 188
	self.fgGlow.order = 35 -- 189
	self.fgGlow.blendFunc = additive -- 190
	self.fgGlow:addTo(self.layerRoot) -- 191
	self.uiLayer = Node() -- 193
	self.uiLayer.order = 40 -- 194
	self.uiLayer:addTo(self.layerRoot) -- 195
	self.uiDraw = DrawNode() -- 197
	self.uiDraw.order = 0 -- 198
	self.uiDraw:addTo(self.uiLayer) -- 199
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 201
	self.uiInkDraw = DrawNode() -- 203
	self.uiInkDraw.order = 4 -- 204
	self.uiInkDraw:addTo(self.uiLayer) -- 205
	self.uiGlow = DrawNode() -- 207
	self.uiGlow.order = 6 -- 208
	self.uiGlow.blendFunc = additive -- 209
	self.uiGlow:addTo(self.uiLayer) -- 210
	self.uiMask = DrawNode() -- 212
	self.uiMask.order = 8 -- 213
	self.uiMask:addTo(self.uiLayer) -- 214
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 216
	self.roguelikeUi = __TS__New( -- 220
		RoguelikeUiPlugin, -- 220
		self.contract, -- 221
		function() return self.hud.talentSelected end, -- 222
		function(idx) -- 223
			self.hud.talentSelected = idx -- 224
		end -- 223
	) -- 223
	self.hud.roguelikeUiHandled = true -- 227
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 228
		w, -- 229
		h, -- 229
		count, -- 229
		touchMode, -- 229
		safeTop -- 229
	) end -- 228
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 243
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 244
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 245
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 246
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 247
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 248
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 249
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 250
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 251
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 252
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 253
end -- 118
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 257
	local i = 0 -- 258
	do -- 258
		i = 0 -- 259
		while i < #self.plugins do -- 259
			if self.plugins[i + 1].id == plugin.id then -- 260
				self.plugins[i + 1] = plugin -- 261
				self:syncRuntimeHooks() -- 262
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 263
					plugin:onBindPlay( -- 264
						self.boundPlay, -- 264
						self.contract:peekSnapshot(self.boundPlay) -- 264
					) -- 264
				end -- 264
				return -- 266
			end -- 266
			i = i + 1 -- 259
		end -- 259
	end -- 259
	local ____self_plugins_0 = self.plugins -- 269
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 269
	self:syncRuntimeHooks() -- 270
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 271
		plugin:onBindPlay( -- 272
			self.boundPlay, -- 272
			self.contract:peekSnapshot(self.boundPlay) -- 272
		) -- 272
	end -- 272
end -- 257
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 277
	local w = 0 -- 278
	local i = 0 -- 279
	do -- 279
		i = 0 -- 280
		while i < #self.plugins do -- 280
			if self.plugins[i + 1].id ~= id then -- 281
				self.plugins[w + 1] = self.plugins[i + 1] -- 282
				w = w + 1 -- 283
			end -- 283
			i = i + 1 -- 280
		end -- 280
	end -- 280
	__TS__ArraySetLength(self.plugins, w) -- 286
	self:syncRuntimeHooks() -- 287
end -- 277
function WatchFrontend.prototype.getPlugin(self, id) -- 291
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 292
		return self.roguelikeUi -- 293
	end -- 293
	local i = 0 -- 295
	do -- 295
		i = 0 -- 296
		while i < #self.plugins do -- 296
			if self.plugins[i + 1].id == id then -- 297
				return self.plugins[i + 1] -- 298
			end -- 298
			i = i + 1 -- 296
		end -- 296
	end -- 296
	return nil -- 301
end -- 291
function WatchFrontend.prototype.getPlugins(self) -- 304
	return self.plugins -- 305
end -- 304
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 309
	local pl = self:getPlugin("fe-02-reload-wheel") -- 310
	if pl == nil or pl.getState == nil then -- 311
		return nil -- 312
	end -- 312
	local st = pl:getState() -- 314
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 315
end -- 309
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 318
	local pl = self:getPlugin("fe-02-craft-bench") -- 319
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 320
end -- 318
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 323
	local pl = self:getPlugin("fe-02-craft-bench") -- 324
	local ____temp_1 -- 325
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 325
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 325
	else -- 325
		____temp_1 = false -- 325
	end -- 325
	return ____temp_1 -- 325
end -- 323
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 328
	local pl = self:getPlugin("fe-02-craft-bench") -- 329
	local ____temp_2 -- 330
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 330
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 330
	else -- 330
		____temp_2 = false -- 330
	end -- 330
	return ____temp_2 -- 330
end -- 328
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 338
	local g = _G -- 339
	local ____temp_3 -- 340
	if g.package ~= nil then -- 340
		____temp_3 = g.package.loaded -- 340
	else -- 340
		____temp_3 = nil -- 340
	end -- 340
	local loaded = ____temp_3 -- 340
	if loaded == nil then -- 341
		return -- 342
	end -- 342
	local rawFe = loaded["watch.fe"] -- 344
	if rawFe ~= nil and type(rawFe) == "table" then -- 345
		local watchFe = rawFe -- 346
		if watchFe.contract ~= self.contract then -- 347
			watchFe.contract = self.contract -- 348
			watchFe.audio = self.audio -- 349
			watchFe.soundscape = self.soundscape -- 350
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 351
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 352
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 353
		end -- 353
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 355
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 356
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 357
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 358
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 359
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 360
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 361
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 362
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 363
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 364
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 365
		watchFe.roguelikeUi = self.roguelikeUi -- 366
	end -- 366
end -- 338
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 370
	local scale = math.max( -- 371
		0.25, -- 371
		math.min(w / 1280, h / 720) -- 371
	) -- 371
	self.uiLayer.scaleX = scale -- 372
	self.uiLayer.scaleY = scale -- 373
	return scale -- 374
end -- 370
function WatchFrontend.prototype.setVisible(self, v) -- 378
	self.layerRoot.visible = v -- 379
	self.stageMatte.visible = v -- 380
	if not v then -- 381
		self.xiaoman3d:hide() -- 382
		self.cam.projection = nil -- 383
		self.texts:hideAll() -- 384
	end -- 384
end -- 378
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 389
	self:syncRuntimeHooks() -- 390
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 391
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 392
	self.boundPlay = p -- 393
	p.useEscortDeathSummary = true -- 394
	p:openTalentDraft() -- 395
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 396
	self.xiaoman3d:hide() -- 397
	self.cam.projection = nil -- 398
	self.cam:snap(p, w, h) -- 399
	self.adapter:reset(p) -- 400
	self.contract:resetForRoom(p) -- 401
	self.audio:stopRoomTransient() -- 402
	self.soundscape:resetForRoom(p) -- 403
	self.actors:reset(p) -- 404
	self.sceneFx:reset(p.room.key) -- 405
	self.atmosphereGrade:reset() -- 406
	self.outsideMemory3dTimer = -1 -- 407
	self.outsideMemory3dDone = false -- 408
	self.occlusion:reset() -- 409
	self.vfx:reset() -- 410
	self.hud:reset(p) -- 411
	self.waypoints:reset() -- 412
	self.jitTip:dismiss() -- 413
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 414
	local initView = self.contract:peekSnapshot(p) -- 416
	if #self.plugins > 0 then -- 417
		local i = 0 -- 418
		do -- 418
			i = 0 -- 419
			while i < #self.plugins do -- 419
				local pl = self.plugins[i + 1] -- 420
				if pl.onBindPlay ~= nil then -- 421
					pl:onBindPlay(p, initView) -- 422
				end -- 422
				i = i + 1 -- 419
			end -- 419
		end -- 419
	end -- 419
	self.roguelikeUi:onBindPlay(p, initView) -- 426
end -- 389
function WatchFrontend.prototype.clearAll(self) -- 429
	self.bgDraw:clear() -- 430
	self.escortTowerDraw:clear() -- 431
	self.bgGlow:clear() -- 432
	self.groundDraw:clear() -- 433
	self.fgDraw:clear() -- 434
	self.worldOverlayDraw:clear() -- 435
	self.fgGlow:clear() -- 436
	self.uiDraw:clear() -- 437
	self.uiInkDraw:clear() -- 438
	self.uiGlow:clear() -- 439
	self.uiMask:clear() -- 440
	self.backdropArt:beginFrame() -- 441
	self.groundArt:beginFrame() -- 442
	self.dioramaBg:beginFrame() -- 443
	self.dioramaWorld:beginFrame() -- 444
	self.dioramaFg:beginFrame() -- 445
	self.worldArt:beginFrame() -- 446
	self.uiArt:beginFrame() -- 447
	self.texts:beginFrame() -- 448
end -- 429
function WatchFrontend.prototype.finishFrame(self) -- 451
	self.backdropArt:endFrame() -- 452
	self.groundArt:endFrame() -- 453
	self.dioramaBg:endFrame() -- 454
	self.dioramaWorld:endFrame() -- 455
	self.dioramaFg:endFrame() -- 456
	self.worldArt:endFrame() -- 457
	self.uiArt:endFrame() -- 458
	self.texts:endFrame() -- 459
end -- 451
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 463
	self.stageVp = vp -- 464
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 465
	self:drawStageMatte(vp) -- 466
end -- 463
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 470
	self.stageMatte:clear() -- 471
	local sx = vp.stageX -- 472
	local sy = vp.stageY -- 473
	local sw = vp.stageW -- 474
	local sh = vp.stageH -- 475
	local rightX = sx + sw -- 476
	local topY = sy + sh -- 477
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 478
		return -- 479
	end -- 479
	local ink = toColor(PALETTE.inkVoid, 255) -- 481
	local line = toColor(PALETTE.silkDim, 92) -- 482
	if sx > 0 then -- 483
		self.stageMatte:drawRect( -- 484
			Rect(0, 0, sx, vp.fullH), -- 484
			ink -- 484
		) -- 484
	end -- 484
	if rightX < vp.fullW then -- 486
		self.stageMatte:drawRect( -- 487
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 487
			ink -- 487
		) -- 487
	end -- 487
	if sy > 0 then -- 489
		self.stageMatte:drawRect( -- 490
			Rect(sx, 0, sw, sy), -- 490
			ink -- 490
		) -- 490
	end -- 490
	if topY < vp.fullH then -- 492
		self.stageMatte:drawRect( -- 493
			Rect(sx, topY, sw, vp.fullH - topY), -- 493
			ink -- 493
		) -- 493
	end -- 493
	if not vp.isPortrait then -- 495
		if sx > 0 or rightX < vp.fullW then -- 496
			self.stageMatte:drawSegment( -- 497
				Vec2(sx, sy), -- 497
				Vec2(sx, topY), -- 497
				1, -- 497
				line -- 497
			) -- 497
			self.stageMatte:drawSegment( -- 498
				Vec2(rightX, sy), -- 498
				Vec2(rightX, topY), -- 498
				1, -- 498
				line -- 498
			) -- 498
		end -- 498
		if sy > 0 or topY < vp.fullH then -- 500
			self.stageMatte:drawSegment( -- 501
				Vec2(sx, sy), -- 501
				Vec2(rightX, sy), -- 501
				1, -- 501
				line -- 501
			) -- 501
			self.stageMatte:drawSegment( -- 502
				Vec2(sx, topY), -- 502
				Vec2(rightX, topY), -- 502
				1, -- 502
				line -- 502
			) -- 502
		end -- 502
	end -- 502
end -- 470
function WatchFrontend.prototype.showToast(self, text, duration) -- 508
	if duration == nil then -- 508
		duration = 1.8 -- 508
	end -- 508
	self.toastText = text -- 509
	self.toastTimer = duration -- 510
end -- 508
function WatchFrontend.prototype.getToastText(self) -- 513
	return self.toastTimer > 0 and self.toastText or "" -- 514
end -- 513
function WatchFrontend.prototype.drawToast(self, uiW) -- 517
	if self.toastTimer <= 0 or self.toastText == "" then -- 518
		return -- 519
	end -- 519
	local alpha = math.min(1, self.toastTimer * 2.4) -- 521
	local cx = uiW * 0.5 -- 522
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 523
	local veilW = math.max( -- 524
		340, -- 524
		math.min( -- 524
			uiW - 80, -- 524
			visualTextWidth(self.toastText, 18) + 84 -- 524
		) -- 524
	) -- 524
	drawSilkVeil( -- 525
		self.uiDraw, -- 525
		self.uiArt, -- 525
		"fe_toast_veil", -- 525
		cx, -- 525
		cy, -- 525
		veilW, -- 525
		40, -- 525
		PALETTE.inkWarm, -- 525
		0.88 * alpha, -- 525
		9 -- 525
	) -- 525
	self.texts:put( -- 526
		"sm", -- 526
		self.toastText, -- 526
		cx, -- 526
		cy, -- 526
		toColor(PALETTE.amberCore), -- 526
		0.5, -- 526
		0.5, -- 526
		"Center", -- 526
		1.4, -- 526
		0.96 * alpha, -- 526
		0.08 -- 526
	) -- 526
end -- 517
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 530
	local uiScale = math.max( -- 531
		0.25, -- 531
		math.min(w / 1280, h / 720) -- 531
	) -- 531
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 532
end -- 530
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 536
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 537
		return false -- 539
	end -- 539
	local useUiPtr = input.uiInside or input.uiPressed -- 541
	local ____useUiPtr_4 -- 542
	if useUiPtr then -- 542
		____useUiPtr_4 = input.uiInside -- 542
	else -- 542
		____useUiPtr_4 = input.inside -- 542
	end -- 542
	local inside = ____useUiPtr_4 -- 542
	local ____useUiPtr_5 -- 543
	if useUiPtr then -- 543
		____useUiPtr_5 = input.uiPressed -- 543
	else -- 543
		____useUiPtr_5 = input.fire.pressed -- 543
	end -- 543
	local pressed = ____useUiPtr_5 -- 543
	if not inside or not pressed then -- 544
		return false -- 545
	end -- 545
	local uiScale = math.max( -- 547
		0.25, -- 547
		math.min(w / 1280, h / 720) -- 547
	) -- 547
	local rawX = useUiPtr and input.uiX or input.mx -- 548
	local rawY = useUiPtr and input.uiY or input.my -- 549
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 550
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 551
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 552
	return rect.width > 0 and rect:containsPoint(pointer) -- 553
end -- 536
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 557
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 558
		return "none" -- 560
	end -- 560
	local hit = self.hud:getInteractPromptHit() -- 562
	if hit == nil then -- 563
		return "none" -- 564
	end -- 564
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 566
	local ____useUiPtr_6 -- 567
	if useUiPtr then -- 567
		____useUiPtr_6 = input.uiInside -- 567
	else -- 567
		____useUiPtr_6 = input.inside -- 567
	end -- 567
	local inside = ____useUiPtr_6 -- 567
	local ____useUiPtr_7 -- 568
	if useUiPtr then -- 568
		____useUiPtr_7 = input.uiPressed -- 568
	else -- 568
		____useUiPtr_7 = input.fire.pressed -- 568
	end -- 568
	local pressed = ____useUiPtr_7 -- 568
	local ____useUiPtr_8 -- 569
	if useUiPtr then -- 569
		____useUiPtr_8 = input.uiHeld -- 569
	else -- 569
		____useUiPtr_8 = input.fire.held -- 569
	end -- 569
	local held = ____useUiPtr_8 -- 569
	if not inside then -- 570
		return "none" -- 571
	end -- 571
	if hit.mode == "tap" and not pressed then -- 573
		return "none" -- 574
	end -- 574
	if hit.mode == "hold" and not held and not pressed then -- 576
		return "none" -- 577
	end -- 577
	local uiScale = math.max( -- 579
		0.25, -- 579
		math.min(w / 1280, h / 720) -- 579
	) -- 579
	local rawX = useUiPtr and input.uiX or input.mx -- 580
	local rawY = useUiPtr and input.uiY or input.my -- 581
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 582
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 583
end -- 557
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 586
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 587
end -- 586
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 591
	local offers = p:getStoryTalentOffers() -- 592
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 593
		return {} -- 594
	end -- 594
	local uiScale = math.max( -- 596
		0.25, -- 596
		math.min(w / 1280, h / 720) -- 596
	) -- 596
	return self.hud:talentCardRects( -- 597
		w / uiScale, -- 597
		h / uiScale, -- 597
		#offers, -- 597
		touchMode, -- 597
		self.stageVp.safeUi.top -- 597
	) -- 597
end -- 591
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 601
	if not p.escortFailed then -- 602
		return nil -- 603
	end -- 603
	local uiScale = math.max( -- 605
		0.25, -- 605
		math.min(w / 1280, h / 720) -- 605
	) -- 605
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 606
end -- 601
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 610
	if not p.escortFailed then -- 611
		return "" -- 612
	end -- 612
	if input.inputMode == "gamepad" and not input.uiPressed then -- 614
		return "" -- 615
	end -- 615
	local useUiPtr = input.uiInside or input.uiPressed -- 617
	local ____useUiPtr_9 -- 618
	if useUiPtr then -- 618
		____useUiPtr_9 = input.uiInside -- 618
	else -- 618
		____useUiPtr_9 = input.inside -- 618
	end -- 618
	local inside = ____useUiPtr_9 -- 618
	if not inside then -- 619
		return "" -- 620
	end -- 620
	local uiScale = math.max( -- 622
		0.25, -- 622
		math.min(w / 1280, h / 720) -- 622
	) -- 622
	local rawX = useUiPtr and input.uiX or input.mx -- 623
	local rawY = useUiPtr and input.uiY or input.my -- 624
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 625
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 626
	if btns.retry:containsPoint(pointer) then -- 627
		self.roguelikeUi.deathSelected = 0 -- 628
		return "retry" -- 629
	end -- 629
	if btns.title:containsPoint(pointer) then -- 631
		self.roguelikeUi.deathSelected = 1 -- 632
		return "title" -- 633
	end -- 633
	return "" -- 635
end -- 610
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 638
	if kind == "hover" then -- 639
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 640
	elseif kind == "confirm" then -- 641
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 642
	elseif kind == "back" then -- 643
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 644
	elseif kind == "start" then -- 645
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 646
	elseif kind == "pauseOpen" then -- 647
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 648
	elseif kind == "pauseClose" then -- 649
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 650
	elseif kind == "toggle" then -- 651
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 652
	end -- 652
end -- 638
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 657
	self:syncRuntimeHooks() -- 658
	local safeDt = math.min( -- 659
		0.05, -- 659
		math.max(0, dt) -- 659
	) -- 659
	self.time = self.time + safeDt -- 660
	if self.toastTimer > 0 then -- 661
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 662
	end -- 662
	if self.screen == "title" and self.boundPlay ~= nil then -- 664
		self.audio:stopRoomTransient() -- 665
		self.boundPlay = nil -- 666
	end -- 666
	self.audio:update(safeDt) -- 668
	self.xiaoman3d:hide() -- 669
	self.atmosphereGrade:clearPostEffect() -- 670
	self.cam.projection = nil -- 671
	self.soundscape:updateMenu(self.screen, self.audio) -- 672
	self:setVisible(true) -- 673
	self:clearAll() -- 674
	local uiScale = self:resizeInterface(w, h) -- 675
	local act = self.menus:updateAndDrawScreen( -- 676
		dt, -- 677
		self.screen, -- 678
		input, -- 679
		self.stage, -- 680
		self.bgDraw, -- 681
		self.bgGlow, -- 682
		self.backdropArt, -- 683
		self.uiArt, -- 684
		self.uiDraw, -- 685
		self.uiInkDraw, -- 686
		self.uiGlow, -- 687
		self.texts, -- 688
		w, -- 689
		h, -- 690
		uiScale, -- 691
		self.stageVp.safeUi -- 692
	) -- 692
	if self.screen == "title" then -- 694
		self.sceneFx:drawTitleAtmosphere( -- 695
			self.bgGlow, -- 695
			self.fgGlow, -- 695
			self.backdropArt, -- 695
			self.worldArt, -- 695
			w, -- 695
			h, -- 695
			self.time -- 695
		) -- 695
	end -- 695
	self:drawToast(w / uiScale) -- 697
	self:finishFrame() -- 698
	return act -- 699
end -- 657
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 703
	local offers = p:getStoryTalentOffers() -- 704
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 705
		return false -- 706
	end -- 706
	if input.inputMode == "gamepad" and not input.uiPressed then -- 708
		return false -- 709
	end -- 709
	local useUiPtr = input.uiInside or input.uiPressed -- 711
	local ____useUiPtr_10 -- 712
	if useUiPtr then -- 712
		____useUiPtr_10 = input.uiInside -- 712
	else -- 712
		____useUiPtr_10 = input.inside -- 712
	end -- 712
	local inside = ____useUiPtr_10 -- 712
	if not inside then -- 713
		return false -- 714
	end -- 714
	local uiScale = math.max( -- 716
		0.25, -- 716
		math.min(w / 1280, h / 720) -- 716
	) -- 716
	local uiW = w / uiScale -- 717
	local uiH = h / uiScale -- 718
	local rawX = useUiPtr and input.uiX or input.mx -- 719
	local rawY = useUiPtr and input.uiY or input.my -- 720
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 721
	local boxes = self.hud:talentCardRects( -- 722
		uiW, -- 722
		uiH, -- 722
		#offers, -- 722
		input:isTouchMode(), -- 722
		self.stageVp.safeUi.top -- 722
	) -- 722
	local i = 0 -- 723
	do -- 723
		i = 0 -- 724
		while i < #boxes do -- 724
			if boxes[i + 1]:containsPoint(pointer) then -- 725
				return p:chooseTalent(i) -- 726
			end -- 726
			i = i + 1 -- 724
		end -- 724
	end -- 724
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 730
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 731
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 732
end -- 703
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 737
	self:syncRuntimeHooks() -- 738
	self:setVisible(true) -- 739
	if self.boundPlay ~= p then -- 740
		self:bindPlay(p, w, h) -- 741
	end -- 741
	local safeDt = math.min( -- 743
		0.05, -- 743
		math.max(0.001, dt) -- 743
	) -- 743
	if self.toastTimer > 0 then -- 744
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 745
	end -- 745
	self.audio:setPaused(p.paused) -- 747
	self.audio:setCameraRef( -- 748
		self.cam.x, -- 748
		w / math.max(0.25, self.cam.ppu) -- 748
	) -- 748
	self.audio:update(safeDt) -- 749
	local ev -- 751
	local worldDt = 0 -- 752
	local uiDt = 0 -- 753
	if not p.paused then -- 755
		ev = self.adapter:sample(p) -- 757
		local ____ev_shotFired_11 -- 758
		if ev.shotFired then -- 758
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 758
		else -- 758
			____ev_shotFired_11 = nil -- 758
		end -- 758
		local shotMuzzle = ____ev_shotFired_11 -- 758
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 759
		self.audio:ingestEvents(ev, p) -- 760
		if ev.playerHit then -- 761
			input:vibrate(0.036) -- 762
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 763
			input:vibrate(0.024) -- 764
		elseif ev.coverDeflect then -- 765
			input:vibrate(0.018) -- 766
		elseif ev.knockPulse then -- 767
			input:vibrate(0.014) -- 768
		end -- 768
	else -- 768
		ev = self.adapter:emptyFrame(p) -- 772
		self.narrative.wipeT = 0 -- 773
	end -- 773
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 776
	if not p.paused then -- 777
		local clampedScale = math.max( -- 778
			0, -- 778
			math.min(2, view.timeScale) -- 778
		) -- 778
		uiDt = safeDt -- 779
		worldDt = safeDt * clampedScale -- 780
	end -- 780
	local uiScale = self:resizeInterface(w, h) -- 783
	local uiW = w / uiScale -- 784
	local uiH = h / uiScale -- 785
	local ctx = { -- 787
		p = p, -- 788
		view = view, -- 789
		events = ev, -- 790
		input = input, -- 791
		cam = self.cam, -- 792
		audio = self.audio, -- 793
		assets = self.worldArt, -- 794
		backdropArt = self.backdropArt, -- 795
		worldArt = self.worldArt, -- 796
		uiArt = self.uiArt, -- 797
		uiMask = self.uiMask, -- 798
		dioramaBg = self.dioramaBg, -- 799
		dioramaWorld = self.dioramaWorld, -- 800
		dioramaFg = self.dioramaFg, -- 801
		texts = self.texts, -- 802
		worldDt = worldDt, -- 803
		uiDt = uiDt, -- 804
		w = w, -- 805
		h = h, -- 806
		uiW = uiW, -- 807
		uiH = uiH, -- 808
		uiScale = uiScale, -- 809
		safeUi = self.stageVp.safeUi, -- 810
		paused = p.paused -- 811
	} -- 811
	local i = 0 -- 815
	do -- 815
		i = 0 -- 816
		while i < #self.plugins do -- 816
			local pl = self.plugins[i + 1] -- 817
			if pl.update ~= nil then -- 818
				pl:update(ctx) -- 819
			end -- 819
			i = i + 1 -- 816
		end -- 816
	end -- 816
	self.roguelikeUi:update(ctx) -- 822
	if not p.paused then -- 824
		self.time = self.time + worldDt -- 825
		self.cam:update(worldDt, p, w, h) -- 826
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 827
		self.audio:setCameraRef( -- 828
			self.cam.x, -- 828
			w / math.max(0.25, self.cam.ppu) -- 828
		) -- 828
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 829
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 830
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 831
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 832
		if view.visualMode == "pixel" then -- 833
			self.sceneFx:update(worldDt, p, self.cam) -- 834
		end -- 834
		self.vfx:update( -- 836
			worldDt, -- 836
			themeOf(p.room.key).ambient -- 836
		) -- 836
		self.hud:update(safeDt, p) -- 837
		self.narrative:update( -- 838
			safeDt, -- 838
			p, -- 838
			ev, -- 838
			input.frameInteractPressed, -- 838
			self.audio -- 838
		) -- 838
	else -- 838
		self.cam:update(0, p, w, h) -- 840
	end -- 840
	self:clearAll() -- 843
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 845
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 846
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 847
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 848
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 849
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 851
	if p.room.key == "outside" then -- 852
		local beatTriggered = __TS__ArraySome( -- 853
			ev.storyBeats, -- 853
			function(____, b) return b.beat == "red_cart_memory" end -- 853
		) -- 853
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 854
			self.outsideMemory3dDone = true -- 855
			self.outsideMemory3dTimer = 0 -- 856
		end -- 856
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 858
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 859
			if self.outsideMemory3dTimer >= 1.85 then -- 860
				self.outsideMemory3dTimer = -1 -- 861
			end -- 861
		end -- 861
	else -- 861
		self.outsideMemory3dTimer = -1 -- 865
		self.outsideMemory3dDone = false -- 866
	end -- 866
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 868
		0, -- 869
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 869
	) or rawClothMem -- 870
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 872
	local ____temp_12 -- 880
	if towerLive ~= nil then -- 880
		____temp_12 = towerLive.active -- 880
	else -- 880
		____temp_12 = false -- 880
	end -- 880
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 879
	local ____temp_13 -- 886
	if gateDbg ~= nil then -- 886
		____temp_13 = gateDbg.active -- 886
	else -- 886
		____temp_13 = false -- 886
	end -- 886
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 887
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 888
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 889
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 890
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 891
	local ____temp_14 -- 892
	if gateDbg ~= nil then -- 892
		____temp_14 = gateDbg.behindGateSilent -- 892
	else -- 892
		____temp_14 = false -- 892
	end -- 892
	local camCue = {tower = ____temp_20, gate = { -- 878
		active = ____temp_13, -- 886
		morph = ____temp_15, -- 887
		effectiveMorph = ____temp_16, -- 888
		countTick = ____temp_17, -- 889
		reunionPixelReturn = ____temp_18, -- 890
		behindGateImpulse = ____temp_19, -- 891
		behindGateSilent = ____temp_14 -- 892
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 894
	if use3D then -- 899
		self.xiaoman3d:render( -- 900
			p, -- 900
			self.cam, -- 900
			self.actors, -- 900
			worldDt, -- 900
			w, -- 900
			h, -- 900
			self.stageVp, -- 900
			self.worldOverlayDraw, -- 900
			camCue -- 900
		) -- 900
	else -- 900
		self.xiaoman3d:hide() -- 902
		self.cam.projection = nil -- 903
		local backdropHandled = false -- 906
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 907
			backdropHandled = self.worldFacade:drawBackdrop( -- 908
				self.bgDraw, -- 908
				self.bgGlow, -- 908
				self.backdropArt, -- 908
				p, -- 908
				self.cam, -- 908
				self.time -- 908
			) -- 908
		end -- 908
		if not backdropHandled then -- 910
			do -- 910
				i = 0 -- 911
				while i < #self.plugins do -- 911
					local pl = self.plugins[i + 1] -- 912
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 913
						backdropHandled = true -- 914
					end -- 914
					i = i + 1 -- 911
				end -- 911
			end -- 911
		end -- 911
		if not backdropHandled then -- 918
			self.stage:drawBackdrop( -- 919
				self.bgDraw, -- 919
				self.bgGlow, -- 919
				self.backdropArt, -- 919
				p, -- 919
				self.cam, -- 919
				self.time -- 919
			) -- 919
		end -- 919
		if view.visualMode == "pixel" then -- 921
			self.escortWorld:drawBackdropOverlay( -- 922
				self.bgDraw, -- 922
				self.bgGlow, -- 922
				self.backdropArt, -- 922
				p, -- 922
				self.cam, -- 922
				self.time, -- 922
				self.escortTowerDraw -- 922
			) -- 922
			self.sceneFx:drawBackdropFx( -- 923
				self.bgDraw, -- 923
				self.bgGlow, -- 923
				self.backdropArt, -- 923
				p, -- 923
				self.cam -- 923
			) -- 923
		end -- 923
		local worldHandled = false -- 927
		do -- 927
			i = 0 -- 928
			while i < #self.plugins do -- 928
				local pl = self.plugins[i + 1] -- 929
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 930
					worldHandled = true -- 931
				end -- 931
				i = i + 1 -- 928
			end -- 928
		end -- 928
		if not worldHandled then -- 934
			self.stage:drawPlayableWorld( -- 935
				self.groundDraw, -- 936
				self.fgGlow, -- 937
				self.worldArt, -- 938
				p, -- 939
				self.cam, -- 940
				self.time, -- 941
				self.occlusion, -- 942
				worldDt, -- 943
				self.groundArt, -- 944
				self.fgDraw, -- 945
				self.worldOverlayDraw -- 946
			) -- 946
		end -- 946
		local propsHandled = false -- 951
		do -- 951
			i = 0 -- 952
			while i < #self.plugins do -- 952
				local pl = self.plugins[i + 1] -- 953
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 954
					propsHandled = true -- 955
				end -- 955
				i = i + 1 -- 952
			end -- 952
		end -- 952
		if not propsHandled then -- 958
			self.props:drawAll( -- 959
				self.fgDraw, -- 959
				self.fgGlow, -- 959
				self.worldArt, -- 959
				p, -- 959
				self.cam, -- 959
				self.time, -- 959
				self.occlusion, -- 959
				worldDt, -- 959
				self.groundArt -- 959
			) -- 959
		end -- 959
		if view.visualMode == "pixel" then -- 961
			self.escortWorld:drawWorldSetpieces( -- 962
				self.fgDraw, -- 962
				self.fgGlow, -- 962
				self.worldArt, -- 962
				p, -- 962
				view, -- 962
				self.cam, -- 962
				self.time -- 962
			) -- 962
			self.sceneFx:drawWorldFx( -- 963
				self.fgDraw, -- 963
				self.fgGlow, -- 963
				self.worldArt, -- 963
				p, -- 963
				self.cam -- 963
			) -- 963
		end -- 963
		if view.visualMode ~= "museum" then -- 967
			local pose -- 968
			for ____, pl in ipairs(self.plugins) do -- 969
				if pl.drawPartyPose ~= nil then -- 970
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 971
					if pose ~= nil then -- 972
						break -- 972
					end -- 972
				end -- 972
			end -- 972
			self.actors:drawAll( -- 975
				self.worldOverlayDraw, -- 975
				self.fgGlow, -- 975
				self.worldArt, -- 975
				p, -- 975
				self.cam, -- 975
				pose -- 975
			) -- 975
		end -- 975
		do -- 975
			i = 0 -- 977
			while i < #self.plugins do -- 977
				local pl = self.plugins[i + 1] -- 978
				if pl.drawActorsOverlay ~= nil then -- 979
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 980
				end -- 980
				i = i + 1 -- 977
			end -- 977
		end -- 977
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 983
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 986
		if view.visualMode == "pixel" then -- 989
			self.worldFacade:drawInteriorCutaways( -- 990
				self.worldOverlayDraw, -- 990
				self.worldArt, -- 990
				p, -- 990
				self.cam, -- 990
				worldDt -- 990
			) -- 990
			self.stage:drawForegroundFraming( -- 991
				self.worldOverlayDraw, -- 991
				w, -- 991
				h, -- 991
				p, -- 991
				self.cam -- 991
			) -- 991
			self.escortWorld:drawForegroundFraming( -- 992
				self.worldOverlayDraw, -- 992
				self.fgGlow, -- 992
				self.worldArt, -- 992
				p, -- 992
				self.cam, -- 992
				self.time -- 992
			) -- 992
			self.sceneFx:drawForegroundWeather( -- 993
				self.fgGlow, -- 993
				p, -- 993
				self.cam, -- 993
				w, -- 993
				h -- 993
			) -- 993
		end -- 993
	end -- 993
	self.atmosphereGrade:update( -- 996
		worldDt, -- 996
		p, -- 996
		view, -- 996
		use3D, -- 996
		camCue -- 996
	) -- 996
	self.atmosphereGrade:drawOverlay( -- 997
		self.worldOverlayDraw, -- 997
		self.fgGlow, -- 997
		p, -- 997
		view, -- 997
		w, -- 997
		h, -- 997
		use3D, -- 997
		camCue -- 997
	) -- 997
	self.vfx:drawScreenVfx( -- 998
		self.fgGlow, -- 998
		w, -- 998
		h, -- 998
		p.room.key, -- 998
		not use3D and view.visualMode ~= "pixel" -- 998
	) -- 998
	local action = {type = "none"} -- 1001
	if p.paused then -- 1002
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1003
		action = self.menus:updateAndDrawPause( -- 1007
			safeDt, -- 1008
			input, -- 1009
			self.uiDraw, -- 1010
			self.uiInkDraw, -- 1011
			self.uiArt, -- 1012
			self.uiGlow, -- 1013
			self.texts, -- 1014
			uiW, -- 1015
			uiH, -- 1016
			uiScale, -- 1017
			view.assistHintsEnabled, -- 1018
			function() -- 1019
				local next = self.contract:toggleAssistHints() -- 1020
				input.settings.assistHints = next -- 1021
				saveControlSettings(input.settings) -- 1022
			end, -- 1019
			self.stageVp.safeUi, -- 1024
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1025
			view.roguelike.active, -- 1026
			function() -- 1027
				self.roguelikeUi:openLedger() -- 1028
			end, -- 1027
			canSaveCurrent, -- 1030
			p.room.key == "tutorial" -- 1031
		) -- 1031
	else -- 1031
		local cutsceneHandled = false -- 1035
		do -- 1035
			i = 0 -- 1036
			while i < #self.plugins do -- 1036
				local pl = self.plugins[i + 1] -- 1037
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1038
					self.uiDraw, -- 1039
					self.uiInkDraw, -- 1039
					self.uiArt, -- 1039
					self.uiGlow, -- 1039
					ctx -- 1039
				) then -- 1039
					cutsceneHandled = true -- 1040
				end -- 1040
				i = i + 1 -- 1036
			end -- 1036
		end -- 1036
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1044
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1045
		if storyDlgActive and input.uiPressed then -- 1046
			p:advanceStoryDialog() -- 1047
			input.uiPressed = false -- 1048
			input.fire.pressed = false -- 1049
		end -- 1049
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1051
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1052
		if not cutsceneHandled and not roguelikeModal then -- 1053
			local ____touchOverlayVisible_21 -- 1054
			if touchOverlayVisible then -- 1054
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1054
			else -- 1054
				____touchOverlayVisible_21 = 0 -- 1054
			end -- 1054
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1054
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1055
			local ____useHudPtr_22 -- 1056
			if useHudPtr then -- 1056
				____useHudPtr_22 = input.uiInside -- 1056
			else -- 1056
				____useHudPtr_22 = input.inside -- 1056
			end -- 1056
			local hudPtrInside = ____useHudPtr_22 -- 1056
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1057
			if not storyDlgActive then -- 1058
				self.hud:draw( -- 1059
					self.uiDraw, -- 1060
					self.uiInkDraw, -- 1061
					self.uiArt, -- 1062
					self.uiGlow, -- 1063
					self.texts, -- 1064
					p, -- 1065
					self.cam, -- 1066
					self.vfx, -- 1067
					self.narrative.letterbox, -- 1068
					uiScale, -- 1069
					view.assistHintsEnabled, -- 1070
					true, -- 1071
					input.inputMode, -- 1072
					input.gamepadLayout, -- 1073
					self.stageVp.safeUi, -- 1074
					input.retryHoldProgress, -- 1075
					touchOverlayVisible, -- 1076
					hudPtr, -- 1077
					hudPtrInside, -- 1078
					touchPauseAvoidUi -- 1079
				) -- 1079
			end -- 1079
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1082
				local wpAlpha = math.max( -- 1088
					0, -- 1088
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1088
				) -- 1088
				self.waypoints:draw( -- 1089
					safeDt, -- 1090
					self.uiDraw, -- 1091
					self.uiInkDraw, -- 1092
					self.uiArt, -- 1093
					self.uiGlow, -- 1094
					self.texts, -- 1095
					p, -- 1096
					self.cam, -- 1097
					guideState.waypoints, -- 1098
					uiW, -- 1099
					uiH, -- 1100
					uiScale, -- 1101
					input.inputMode, -- 1102
					self.stageVp.safeUi, -- 1103
					touchOverlayVisible, -- 1104
					self.hud:hasActiveWorldPrompt(), -- 1105
					wpAlpha -- 1106
				) -- 1106
			end -- 1106
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1109
			local savedBannerT = self.narrative.bannerT -- 1110
			if suppressBanner then -- 1111
				self.narrative.bannerT = 0 -- 1112
			end -- 1112
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1114
			self.narrative:draw( -- 1115
				self.uiDraw, -- 1116
				self.uiInkDraw, -- 1117
				self.uiGlow, -- 1118
				self.uiArt, -- 1119
				self.texts, -- 1120
				p, -- 1121
				uiW, -- 1122
				uiH, -- 1123
				view.assistHintsEnabled, -- 1124
				input.inputMode, -- 1125
				input.gamepadLayout, -- 1126
				self.stageVp.safeUi, -- 1127
				self.cam, -- 1128
				uiScale, -- 1129
				self.hud:getInteractPromptHit() ~= nil, -- 1130
				use3D, -- 1131
				hasRouteTrackTop, -- 1132
				guideState -- 1133
			) -- 1133
			if suppressBanner then -- 1135
				self.narrative.bannerT = savedBannerT -- 1136
			end -- 1136
		elseif cutsceneHandled then -- 1138
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1140
				self.waypoints:draw( -- 1141
					safeDt, -- 1142
					self.uiDraw, -- 1143
					self.uiInkDraw, -- 1144
					self.uiArt, -- 1145
					self.uiGlow, -- 1146
					self.texts, -- 1147
					p, -- 1148
					self.cam, -- 1149
					guideState.waypoints, -- 1150
					uiW, -- 1151
					uiH, -- 1152
					uiScale, -- 1153
					input.inputMode, -- 1154
					self.stageVp.safeUi, -- 1155
					touchOverlayVisible, -- 1156
					false, -- 1157
					0.96 -- 1158
				) -- 1158
				self.narrative:drawPrologueEscapeGuide( -- 1160
					self.uiDraw, -- 1161
					self.uiInkDraw, -- 1162
					self.uiGlow, -- 1163
					self.uiArt, -- 1164
					self.texts, -- 1165
					p, -- 1166
					uiW, -- 1167
					uiH, -- 1168
					input.inputMode, -- 1169
					input.gamepadLayout, -- 1170
					self.stageVp.safeUi, -- 1171
					guideState -- 1172
				) -- 1172
			end -- 1172
			self.narrative:drawCutsceneDialogue( -- 1176
				self.uiDraw, -- 1177
				self.uiInkDraw, -- 1178
				self.uiArt, -- 1179
				self.texts, -- 1180
				p, -- 1181
				uiW, -- 1182
				uiH, -- 1183
				self.stageVp.safeUi, -- 1184
				self.uiGlow -- 1185
			) -- 1185
		end -- 1185
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1189
		do -- 1189
			i = 0 -- 1190
			while i < #self.plugins do -- 1190
				local pl = self.plugins[i + 1] -- 1191
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1192
					self.uiDraw, -- 1193
					self.uiInkDraw, -- 1193
					self.uiArt, -- 1193
					self.uiGlow, -- 1193
					ctx -- 1193
				) then -- 1193
					suppressReticle = true -- 1194
				end -- 1194
				i = i + 1 -- 1190
			end -- 1190
		end -- 1190
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1197
			self.uiDraw, -- 1198
			self.uiInkDraw, -- 1198
			self.uiArt, -- 1198
			self.uiGlow, -- 1198
			ctx -- 1198
		) then -- 1198
			suppressReticle = true -- 1199
		end -- 1199
		local ____temp_26 = not suppressReticle -- 1201
		if ____temp_26 then -- 1201
			local ____temp_25 = p.room.key == "tutorial" -- 1201
			if ____temp_25 then -- 1201
				local ____opt_23 = p.tutorialGuide -- 1201
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1201
			end -- 1201
			____temp_26 = not ____temp_25 -- 1201
		end -- 1201
		if ____temp_26 then -- 1201
			self.hud:drawReticleOverlay( -- 1202
				self.uiInkDraw, -- 1203
				self.uiArt, -- 1204
				self.uiGlow, -- 1205
				p, -- 1206
				self.cam, -- 1207
				self.vfx, -- 1208
				self.narrative.letterbox, -- 1209
				uiScale, -- 1210
				input:isTouchMode() -- 1211
			) -- 1211
		end -- 1211
		if p.room.key == "tutorial" then -- 1216
			action = self:drawTutorialStageUi( -- 1217
				p, -- 1217
				input, -- 1217
				uiW, -- 1217
				uiH, -- 1217
				uiScale, -- 1217
				touchOverlayVisible -- 1217
			) -- 1217
		else -- 1217
			self:updateAndDrawJitTip( -- 1220
				p, -- 1221
				input, -- 1222
				uiDt, -- 1223
				uiW, -- 1224
				uiH, -- 1225
				uiScale, -- 1226
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1227
			) -- 1227
		end -- 1227
		if view.isRehearsal then -- 1232
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1233
			drawSilkVeil( -- 1234
				self.uiDraw, -- 1234
				self.uiArt, -- 1234
				"rehearsal_tag_veil", -- 1234
				uiW * 0.5, -- 1234
				uiH - 22 - self.stageVp.safeUi.top, -- 1234
				168, -- 1234
				26, -- 1234
				PALETTE.inkWarm, -- 1234
				0.74, -- 1234
				8 -- 1234
			) -- 1234
			self.texts:put( -- 1235
				"xs", -- 1235
				badgeText, -- 1235
				uiW * 0.5, -- 1235
				uiH - 22 - self.stageVp.safeUi.top, -- 1235
				toColor(PALETTE.amberCore), -- 1235
				0.5, -- 1235
				0.5, -- 1235
				"Center", -- 1235
				1.2, -- 1235
				0.92, -- 1235
				0.08 -- 1235
			) -- 1235
		end -- 1235
	end -- 1235
	self:drawToast(uiW) -- 1239
	self:finishFrame() -- 1240
	return action -- 1241
end -- 737
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1245
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1253
	local ____useUiPtr_27 -- 1254
	if useUiPtr then -- 1254
		____useUiPtr_27 = input.uiInside -- 1254
	else -- 1254
		____useUiPtr_27 = input.inside -- 1254
	end -- 1254
	local ptrInside = ____useUiPtr_27 -- 1254
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1255
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1256
	local ____opt_28 = p.tutorialGuide -- 1259
	if (____opt_28 and ____opt_28.completed) == true then -- 1259
		local dlgW = math.min(580, uiW - 96) -- 1260
		local dlgH = 264 -- 1261
		local dlgX = (uiW - dlgW) * 0.5 -- 1262
		local dlgY = (uiH - dlgH) * 0.5 -- 1263
		local btnW = 204 -- 1264
		local btnH = 42 -- 1265
		local btnGap = 28 -- 1266
		local btnY = dlgY + 34 -- 1267
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1268
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1269
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1270
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1271
		if input.navLeft or input.navPrevTab then -- 1273
			self.tutorialDoneSel = 0 -- 1274
		elseif input.navRight or input.navNextTab then -- 1275
			self.tutorialDoneSel = 1 -- 1276
		elseif hit0 then -- 1277
			self.tutorialDoneSel = 0 -- 1278
		elseif hit1 then -- 1279
			self.tutorialDoneSel = 1 -- 1280
		end -- 1280
		self.uiDraw:drawRect( -- 1283
			Rect(0, 0, uiW, uiH), -- 1283
			Color(7, 10, 16, 178) -- 1283
		) -- 1283
		self.uiDraw:drawRect( -- 1284
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1284
			Color(14, 18, 28, 246) -- 1284
		) -- 1284
		drawFiligreeCorners( -- 1285
			self.uiInkDraw, -- 1285
			self.uiArt, -- 1285
			"tut_done_frame", -- 1285
			dlgX, -- 1285
			dlgY, -- 1285
			dlgW, -- 1285
			dlgH, -- 1285
			PALETTE.amberCore, -- 1285
			0.88, -- 1285
			28, -- 1285
			true, -- 1285
			5 -- 1285
		) -- 1285
		self.texts:put( -- 1286
			"lg", -- 1286
			"初演成器 · 准备启程", -- 1286
			uiW * 0.5, -- 1286
			dlgY + dlgH - 42, -- 1286
			toColor(PALETTE.textBright), -- 1286
			0.5, -- 1286
			0.5, -- 1286
			"Center", -- 1286
			3, -- 1286
			0.98, -- 1286
			0.1 -- 1286
		) -- 1286
		drawHairline( -- 1287
			self.uiInkDraw, -- 1287
			self.uiArt, -- 1287
			"tut_done_div", -- 1287
			uiW * 0.5, -- 1287
			dlgY + dlgH - 70, -- 1287
			dlgW - 88, -- 1287
			PALETTE.silkDim, -- 1287
			0.58, -- 1287
			true, -- 1287
			4 -- 1287
		) -- 1287
		self.texts:put( -- 1288
			"sm", -- 1288
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1288
			uiW * 0.5, -- 1288
			dlgY + dlgH - 106, -- 1288
			toColor(PALETTE.amberCore), -- 1288
			0.5, -- 1288
			0.5, -- 1288
			"Center", -- 1288
			0.8, -- 1288
			0.96, -- 1288
			0.08 -- 1288
		) -- 1288
		self.texts:put( -- 1289
			"xs", -- 1289
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1289
			uiW * 0.5, -- 1289
			dlgY + dlgH - 134, -- 1289
			toColor(PALETTE.textMid), -- 1289
			0.5, -- 1289
			0.5, -- 1289
			"Center", -- 1289
			0.4, -- 1289
			0.9, -- 1289
			0.08 -- 1289
		) -- 1289
		local function drawBtn(box, label, selected, primary) -- 1291
			if selected and primary then -- 1292
				fillRadialGlow( -- 1293
					self.uiGlow, -- 1293
					box.x + box.width * 0.5, -- 1293
					box.y + box.height * 0.5, -- 1293
					box.width * 0.55, -- 1293
					28, -- 1293
					toColor(PALETTE.rouge, 54), -- 1293
					Color(182, 58, 56, 0), -- 1293
					12 -- 1293
				) -- 1293
			end -- 1293
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1295
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1298
			self.uiInkDraw:drawRect( -- 1299
				box, -- 1299
				fill, -- 1299
				selected and 1.3 or 0.9, -- 1299
				toColor(bd, selected and 238 or 145) -- 1299
			) -- 1299
			self.texts:put( -- 1300
				"sm", -- 1300
				label, -- 1300
				box.x + box.width * 0.5, -- 1300
				box.y + box.height * 0.5, -- 1300
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1300
				0.5, -- 1300
				0.5, -- 1300
				"Center", -- 1300
				1.4, -- 1300
				selected and 1 or 0.86, -- 1300
				0.08 -- 1300
			) -- 1300
		end -- 1291
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1302
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1303
		if input.navBack or input.uiRightPressed then -- 1305
			self:playMenuUiSound("back") -- 1306
			return {type = "toTitle"} -- 1307
		end -- 1307
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1309
			input.fire.pressed = false -- 1310
			input.uiPressed = false -- 1311
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1312
			self:playMenuUiSound(goStart and "start" or "back") -- 1313
			return {type = goStart and "start" or "toTitle"} -- 1314
		end -- 1314
		return {type = "none"} -- 1316
	end -- 1316
	local safe = self.stageVp.safeUi -- 1320
	local btnW = 78 -- 1321
	local btnH = 26 -- 1322
	local gap = 8 -- 1323
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1324
	local rightEdge = uiW - 32 - safe.right -- 1325
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1326
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1327
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1328
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1329
	self.uiDraw:drawRect( -- 1331
		resetBox, -- 1331
		Color(14, 18, 28, resetHover and 228 or 178), -- 1331
		0.9, -- 1331
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1331
	) -- 1331
	self.texts:put( -- 1332
		"xs", -- 1332
		"重练本节", -- 1332
		resetBox.x + btnW * 0.5, -- 1332
		topY, -- 1332
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1332
		0.5, -- 1332
		0.5, -- 1332
		"Center", -- 1332
		0.4, -- 1332
		0.94, -- 1332
		0.08 -- 1332
	) -- 1332
	self.uiDraw:drawRect( -- 1334
		skipBox, -- 1334
		Color(24, 18, 22, skipHover and 232 or 184), -- 1334
		0.9, -- 1334
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1334
	) -- 1334
	self.texts:put( -- 1335
		"xs", -- 1335
		"跳过本节", -- 1335
		skipBox.x + btnW * 0.5, -- 1335
		topY, -- 1335
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1335
		0.5, -- 1335
		0.5, -- 1335
		"Center", -- 1335
		0.4, -- 1335
		0.96, -- 1335
		0.08 -- 1335
	) -- 1335
	if clicked and resetHover then -- 1337
		input.fire.pressed = false -- 1338
		input.fire.held = false -- 1339
		input.uiPressed = false -- 1340
		self:playMenuUiSound("toggle") -- 1341
		return {type = "tutorialResetStep"} -- 1342
	end -- 1342
	if clicked and skipHover then -- 1344
		input.fire.pressed = false -- 1345
		input.fire.held = false -- 1346
		input.uiPressed = false -- 1347
		self:playMenuUiSound("confirm") -- 1348
		return {type = "tutorialSkipStep"} -- 1349
	end -- 1349
	return {type = "none"} -- 1351
end -- 1245
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1355
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1365
		input.settings.reloadTipSeen = true -- 1366
		saveControlSettings(input.settings) -- 1367
		if self.jitTip.activeKind == "reload" then -- 1368
			self.jitTip:dismiss() -- 1369
		end -- 1369
	end -- 1369
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1372
		input.settings.craftTipSeen = true -- 1373
		saveControlSettings(input.settings) -- 1374
		if self.jitTip.activeKind == "craft" then -- 1375
			self.jitTip:dismiss() -- 1376
		end -- 1376
	end -- 1376
	if not input.settings.assistHints then -- 1380
		self.jitTip:dismiss() -- 1381
		return -- 1382
	end -- 1382
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1384
		return -- 1386
	end -- 1386
	if self.jitTip.activeKind == nil then -- 1389
		local ____opt_30 = p.room.campaign -- 1390
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1390
			self.jitTip:show("reload") -- 1391
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1392
			self.jitTip:show("craft") -- 1393
		end -- 1393
	end -- 1393
	local kind = self.jitTip.activeKind -- 1397
	if kind == nil then -- 1398
		return -- 1398
	end -- 1398
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1400
	local ____useUiPtr_32 -- 1401
	if useUiPtr then -- 1401
		____useUiPtr_32 = input.uiInside -- 1401
	else -- 1401
		____useUiPtr_32 = input.inside -- 1401
	end -- 1401
	local ptrInside = ____useUiPtr_32 -- 1401
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1402
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1403
	local res = self.jitTip:updateAndDraw( -- 1405
		{ -- 1406
			dt = uiDt, -- 1407
			inside = ptrInside, -- 1408
			pointer = ptr, -- 1409
			click = clicked, -- 1410
			mode = input.inputMode, -- 1411
			layout = input.settings.gamepadLayout, -- 1412
			safe = self.stageVp.safeUi -- 1413
		}, -- 1413
		self.uiDraw, -- 1415
		self.uiInkDraw, -- 1416
		self.uiArt, -- 1417
		self.uiGlow, -- 1418
		self.texts, -- 1419
		uiW, -- 1420
		uiH, -- 1421
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1422
	) -- 1422
	if res == "dismissed" then -- 1425
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1426
			input.settings.reloadTipSeen = true -- 1427
			saveControlSettings(input.settings) -- 1428
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1429
			input.settings.craftTipSeen = true -- 1430
			saveControlSettings(input.settings) -- 1431
		end -- 1431
		if clicked then -- 1433
			input.fire.pressed = false -- 1434
			input.uiPressed = false -- 1435
		end -- 1435
	elseif res == "consumed" and clicked then -- 1437
		input.fire.pressed = false -- 1438
		input.uiPressed = false -- 1439
	end -- 1439
end -- 1355
return ____exports -- 1355
