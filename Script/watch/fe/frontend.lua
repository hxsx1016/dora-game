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
	self.audio:prewarmUiAudio() -- 133
	self.menus.onUiSound = function(____, kind) -- 134
		self:playMenuUiSound(kind) -- 135
	end -- 134
	self.menus.onAudioSettingsChanged = function(____, inp) -- 137
		self.audio:applyUserVolumes(inp.settings) -- 138
	end -- 137
	self.menus.onAssistSettingsChanged = function(____, inp) -- 140
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 141
	end -- 140
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 143
		if rowId == "modeLock" then -- 144
			if inp:isModeLocked() then -- 145
				self:showToast( -- 146
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 146
					2.2 -- 146
				) -- 146
			else -- 146
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 148
			end -- 148
		elseif rowId == "modeSelect" then -- 150
			self:showToast( -- 151
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 151
				2.4 -- 151
			) -- 151
		end -- 151
	end -- 143
	local additive = BlendFunc("SrcAlpha", "One") -- 155
	self.bgDraw = DrawNode() -- 157
	self.bgDraw.order = 10 -- 158
	self.bgDraw:addTo(self.layerRoot) -- 159
	self.escortTowerDraw = DrawNode() -- 162
	self.escortTowerDraw.order = 13 -- 163
	self.escortTowerDraw:addTo(self.layerRoot) -- 164
	self.bgGlow = DrawNode() -- 166
	self.bgGlow.order = 15 -- 167
	self.bgGlow.blendFunc = additive -- 168
	self.bgGlow:addTo(self.layerRoot) -- 169
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 171
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 172
	self.groundDraw = DrawNode() -- 174
	self.groundDraw.order = 20 -- 175
	self.groundDraw:addTo(self.layerRoot) -- 176
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 177
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 178
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 179
	self.worldOverlayDraw = DrawNode() -- 180
	self.worldOverlayDraw.order = 33 -- 181
	self.worldOverlayDraw:addTo(self.layerRoot) -- 182
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 183
	self.fgDraw = DrawNode() -- 185
	self.fgDraw.order = 30 -- 186
	self.fgDraw:addTo(self.layerRoot) -- 187
	self.fgGlow = DrawNode() -- 189
	self.fgGlow.order = 35 -- 190
	self.fgGlow.blendFunc = additive -- 191
	self.fgGlow:addTo(self.layerRoot) -- 192
	self.uiLayer = Node() -- 194
	self.uiLayer.order = 40 -- 195
	self.uiLayer:addTo(self.layerRoot) -- 196
	self.uiDraw = DrawNode() -- 198
	self.uiDraw.order = 0 -- 199
	self.uiDraw:addTo(self.uiLayer) -- 200
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 202
	self.uiInkDraw = DrawNode() -- 204
	self.uiInkDraw.order = 4 -- 205
	self.uiInkDraw:addTo(self.uiLayer) -- 206
	self.uiGlow = DrawNode() -- 208
	self.uiGlow.order = 6 -- 209
	self.uiGlow.blendFunc = additive -- 210
	self.uiGlow:addTo(self.uiLayer) -- 211
	self.uiMask = DrawNode() -- 213
	self.uiMask.order = 8 -- 214
	self.uiMask:addTo(self.uiLayer) -- 215
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 217
	self.roguelikeUi = __TS__New( -- 221
		RoguelikeUiPlugin, -- 221
		self.contract, -- 222
		function() return self.hud.talentSelected end, -- 223
		function(idx) -- 224
			self.hud.talentSelected = idx -- 225
		end -- 224
	) -- 224
	self.hud.roguelikeUiHandled = true -- 228
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 229
		w, -- 230
		h, -- 230
		count, -- 230
		touchMode, -- 230
		safeTop -- 230
	) end -- 229
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 244
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 245
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 246
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 247
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 248
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 249
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 250
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 251
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 252
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 253
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 254
end -- 118
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 258
	local i = 0 -- 259
	do -- 259
		i = 0 -- 260
		while i < #self.plugins do -- 260
			if self.plugins[i + 1].id == plugin.id then -- 261
				self.plugins[i + 1] = plugin -- 262
				self:syncRuntimeHooks() -- 263
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 264
					plugin:onBindPlay( -- 265
						self.boundPlay, -- 265
						self.contract:peekSnapshot(self.boundPlay) -- 265
					) -- 265
				end -- 265
				return -- 267
			end -- 267
			i = i + 1 -- 260
		end -- 260
	end -- 260
	local ____self_plugins_0 = self.plugins -- 270
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 270
	self:syncRuntimeHooks() -- 271
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 272
		plugin:onBindPlay( -- 273
			self.boundPlay, -- 273
			self.contract:peekSnapshot(self.boundPlay) -- 273
		) -- 273
	end -- 273
end -- 258
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 278
	local w = 0 -- 279
	local i = 0 -- 280
	do -- 280
		i = 0 -- 281
		while i < #self.plugins do -- 281
			if self.plugins[i + 1].id ~= id then -- 282
				self.plugins[w + 1] = self.plugins[i + 1] -- 283
				w = w + 1 -- 284
			end -- 284
			i = i + 1 -- 281
		end -- 281
	end -- 281
	__TS__ArraySetLength(self.plugins, w) -- 287
	self:syncRuntimeHooks() -- 288
end -- 278
function WatchFrontend.prototype.getPlugin(self, id) -- 292
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 293
		return self.roguelikeUi -- 294
	end -- 294
	local i = 0 -- 296
	do -- 296
		i = 0 -- 297
		while i < #self.plugins do -- 297
			if self.plugins[i + 1].id == id then -- 298
				return self.plugins[i + 1] -- 299
			end -- 299
			i = i + 1 -- 297
		end -- 297
	end -- 297
	return nil -- 302
end -- 292
function WatchFrontend.prototype.getPlugins(self) -- 305
	return self.plugins -- 306
end -- 305
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 310
	local pl = self:getPlugin("fe-02-reload-wheel") -- 311
	if pl == nil or pl.getState == nil then -- 312
		return nil -- 313
	end -- 313
	local st = pl:getState() -- 315
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 316
end -- 310
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 319
	local pl = self:getPlugin("fe-02-craft-bench") -- 320
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 321
end -- 319
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 324
	local pl = self:getPlugin("fe-02-craft-bench") -- 325
	local ____temp_1 -- 326
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 326
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 326
	else -- 326
		____temp_1 = false -- 326
	end -- 326
	return ____temp_1 -- 326
end -- 324
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 329
	local pl = self:getPlugin("fe-02-craft-bench") -- 330
	local ____temp_2 -- 331
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 331
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 331
	else -- 331
		____temp_2 = false -- 331
	end -- 331
	return ____temp_2 -- 331
end -- 329
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 339
	local g = _G -- 340
	local ____temp_3 -- 341
	if g.package ~= nil then -- 341
		____temp_3 = g.package.loaded -- 341
	else -- 341
		____temp_3 = nil -- 341
	end -- 341
	local loaded = ____temp_3 -- 341
	if loaded == nil then -- 342
		return -- 343
	end -- 343
	local rawFe = loaded["watch.fe"] -- 345
	if rawFe ~= nil and type(rawFe) == "table" then -- 346
		local watchFe = rawFe -- 347
		if watchFe.contract ~= self.contract then -- 348
			watchFe.contract = self.contract -- 349
			watchFe.audio = self.audio -- 350
			watchFe.soundscape = self.soundscape -- 351
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 352
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 353
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 354
		end -- 354
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 356
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 357
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 358
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 359
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 360
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 361
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 362
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 363
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 364
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 365
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 366
		watchFe.roguelikeUi = self.roguelikeUi -- 367
	end -- 367
end -- 339
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 371
	local scale = math.max( -- 372
		0.25, -- 372
		math.min(w / 1280, h / 720) -- 372
	) -- 372
	self.uiLayer.scaleX = scale -- 373
	self.uiLayer.scaleY = scale -- 374
	return scale -- 375
end -- 371
function WatchFrontend.prototype.setVisible(self, v) -- 379
	self.layerRoot.visible = v -- 380
	self.stageMatte.visible = v -- 381
	if not v then -- 382
		self.xiaoman3d:hide() -- 383
		self.cam.projection = nil -- 384
		self.texts:hideAll() -- 385
	end -- 385
end -- 379
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 390
	self:syncRuntimeHooks() -- 391
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 392
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 393
	self.boundPlay = p -- 394
	p.useEscortDeathSummary = true -- 395
	p:openTalentDraft() -- 396
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 397
	self.xiaoman3d:hide() -- 398
	self.cam.projection = nil -- 399
	self.cam:snap(p, w, h) -- 400
	self.adapter:reset(p) -- 401
	self.contract:resetForRoom(p) -- 402
	self.audio:stopRoomTransient() -- 403
	self.soundscape:resetForRoom(p) -- 404
	self.actors:reset(p) -- 405
	self.sceneFx:reset(p.room.key) -- 406
	self.atmosphereGrade:reset() -- 407
	self.outsideMemory3dTimer = -1 -- 408
	self.outsideMemory3dDone = false -- 409
	self.occlusion:reset() -- 410
	self.vfx:reset() -- 411
	self.hud:reset(p) -- 412
	self.waypoints:reset() -- 413
	self.jitTip:dismiss() -- 414
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 415
	local initView = self.contract:peekSnapshot(p) -- 417
	if #self.plugins > 0 then -- 418
		local i = 0 -- 419
		do -- 419
			i = 0 -- 420
			while i < #self.plugins do -- 420
				local pl = self.plugins[i + 1] -- 421
				if pl.onBindPlay ~= nil then -- 422
					pl:onBindPlay(p, initView) -- 423
				end -- 423
				i = i + 1 -- 420
			end -- 420
		end -- 420
	end -- 420
	self.roguelikeUi:onBindPlay(p, initView) -- 427
end -- 390
function WatchFrontend.prototype.clearAll(self) -- 430
	self.bgDraw:clear() -- 431
	self.escortTowerDraw:clear() -- 432
	self.bgGlow:clear() -- 433
	self.groundDraw:clear() -- 434
	self.fgDraw:clear() -- 435
	self.worldOverlayDraw:clear() -- 436
	self.fgGlow:clear() -- 437
	self.uiDraw:clear() -- 438
	self.uiInkDraw:clear() -- 439
	self.uiGlow:clear() -- 440
	self.uiMask:clear() -- 441
	self.backdropArt:beginFrame() -- 442
	self.groundArt:beginFrame() -- 443
	self.dioramaBg:beginFrame() -- 444
	self.dioramaWorld:beginFrame() -- 445
	self.dioramaFg:beginFrame() -- 446
	self.worldArt:beginFrame() -- 447
	self.uiArt:beginFrame() -- 448
	self.texts:beginFrame() -- 449
end -- 430
function WatchFrontend.prototype.finishFrame(self) -- 452
	self.backdropArt:endFrame() -- 453
	self.groundArt:endFrame() -- 454
	self.dioramaBg:endFrame() -- 455
	self.dioramaWorld:endFrame() -- 456
	self.dioramaFg:endFrame() -- 457
	self.worldArt:endFrame() -- 458
	self.uiArt:endFrame() -- 459
	self.texts:endFrame() -- 460
end -- 452
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 464
	self.stageVp = vp -- 465
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 466
	self:drawStageMatte(vp) -- 467
end -- 464
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 471
	self.stageMatte:clear() -- 472
	local sx = vp.stageX -- 473
	local sy = vp.stageY -- 474
	local sw = vp.stageW -- 475
	local sh = vp.stageH -- 476
	local rightX = sx + sw -- 477
	local topY = sy + sh -- 478
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 479
		return -- 480
	end -- 480
	local ink = toColor(PALETTE.inkVoid, 255) -- 482
	local line = toColor(PALETTE.silkDim, 92) -- 483
	if sx > 0 then -- 484
		self.stageMatte:drawRect( -- 485
			Rect(0, 0, sx, vp.fullH), -- 485
			ink -- 485
		) -- 485
	end -- 485
	if rightX < vp.fullW then -- 487
		self.stageMatte:drawRect( -- 488
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 488
			ink -- 488
		) -- 488
	end -- 488
	if sy > 0 then -- 490
		self.stageMatte:drawRect( -- 491
			Rect(sx, 0, sw, sy), -- 491
			ink -- 491
		) -- 491
	end -- 491
	if topY < vp.fullH then -- 493
		self.stageMatte:drawRect( -- 494
			Rect(sx, topY, sw, vp.fullH - topY), -- 494
			ink -- 494
		) -- 494
	end -- 494
	if not vp.isPortrait then -- 496
		if sx > 0 or rightX < vp.fullW then -- 497
			self.stageMatte:drawSegment( -- 498
				Vec2(sx, sy), -- 498
				Vec2(sx, topY), -- 498
				1, -- 498
				line -- 498
			) -- 498
			self.stageMatte:drawSegment( -- 499
				Vec2(rightX, sy), -- 499
				Vec2(rightX, topY), -- 499
				1, -- 499
				line -- 499
			) -- 499
		end -- 499
		if sy > 0 or topY < vp.fullH then -- 501
			self.stageMatte:drawSegment( -- 502
				Vec2(sx, sy), -- 502
				Vec2(rightX, sy), -- 502
				1, -- 502
				line -- 502
			) -- 502
			self.stageMatte:drawSegment( -- 503
				Vec2(sx, topY), -- 503
				Vec2(rightX, topY), -- 503
				1, -- 503
				line -- 503
			) -- 503
		end -- 503
	end -- 503
end -- 471
function WatchFrontend.prototype.showToast(self, text, duration) -- 509
	if duration == nil then -- 509
		duration = 1.8 -- 509
	end -- 509
	self.toastText = text -- 510
	self.toastTimer = duration -- 511
end -- 509
function WatchFrontend.prototype.getToastText(self) -- 514
	return self.toastTimer > 0 and self.toastText or "" -- 515
end -- 514
function WatchFrontend.prototype.drawToast(self, uiW) -- 518
	if self.toastTimer <= 0 or self.toastText == "" then -- 519
		return -- 520
	end -- 520
	local alpha = math.min(1, self.toastTimer * 2.4) -- 522
	local cx = uiW * 0.5 -- 523
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 524
	local veilW = math.max( -- 525
		340, -- 525
		math.min( -- 525
			uiW - 80, -- 525
			visualTextWidth(self.toastText, 18) + 84 -- 525
		) -- 525
	) -- 525
	drawSilkVeil( -- 526
		self.uiDraw, -- 526
		self.uiArt, -- 526
		"fe_toast_veil", -- 526
		cx, -- 526
		cy, -- 526
		veilW, -- 526
		40, -- 526
		PALETTE.inkWarm, -- 526
		0.88 * alpha, -- 526
		9 -- 526
	) -- 526
	self.texts:put( -- 527
		"sm", -- 527
		self.toastText, -- 527
		cx, -- 527
		cy, -- 527
		toColor(PALETTE.amberCore), -- 527
		0.5, -- 527
		0.5, -- 527
		"Center", -- 527
		1.4, -- 527
		0.96 * alpha, -- 527
		0.08 -- 527
	) -- 527
end -- 518
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 531
	local uiScale = math.max( -- 532
		0.25, -- 532
		math.min(w / 1280, h / 720) -- 532
	) -- 532
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 533
end -- 531
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 537
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 538
		return false -- 540
	end -- 540
	local useUiPtr = input.uiInside or input.uiPressed -- 542
	local ____useUiPtr_4 -- 543
	if useUiPtr then -- 543
		____useUiPtr_4 = input.uiInside -- 543
	else -- 543
		____useUiPtr_4 = input.inside -- 543
	end -- 543
	local inside = ____useUiPtr_4 -- 543
	local ____useUiPtr_5 -- 544
	if useUiPtr then -- 544
		____useUiPtr_5 = input.uiPressed -- 544
	else -- 544
		____useUiPtr_5 = input.fire.pressed -- 544
	end -- 544
	local pressed = ____useUiPtr_5 -- 544
	if not inside or not pressed then -- 545
		return false -- 546
	end -- 546
	local uiScale = math.max( -- 548
		0.25, -- 548
		math.min(w / 1280, h / 720) -- 548
	) -- 548
	local rawX = useUiPtr and input.uiX or input.mx -- 549
	local rawY = useUiPtr and input.uiY or input.my -- 550
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 551
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 552
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 553
	return rect.width > 0 and rect:containsPoint(pointer) -- 554
end -- 537
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 558
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 559
		return "none" -- 561
	end -- 561
	local hit = self.hud:getInteractPromptHit() -- 563
	if hit == nil then -- 564
		return "none" -- 565
	end -- 565
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 567
	local ____useUiPtr_6 -- 568
	if useUiPtr then -- 568
		____useUiPtr_6 = input.uiInside -- 568
	else -- 568
		____useUiPtr_6 = input.inside -- 568
	end -- 568
	local inside = ____useUiPtr_6 -- 568
	local ____useUiPtr_7 -- 569
	if useUiPtr then -- 569
		____useUiPtr_7 = input.uiPressed -- 569
	else -- 569
		____useUiPtr_7 = input.fire.pressed -- 569
	end -- 569
	local pressed = ____useUiPtr_7 -- 569
	local ____useUiPtr_8 -- 570
	if useUiPtr then -- 570
		____useUiPtr_8 = input.uiHeld -- 570
	else -- 570
		____useUiPtr_8 = input.fire.held -- 570
	end -- 570
	local held = ____useUiPtr_8 -- 570
	if not inside then -- 571
		return "none" -- 572
	end -- 572
	if hit.mode == "tap" and not pressed then -- 574
		return "none" -- 575
	end -- 575
	if hit.mode == "hold" and not held and not pressed then -- 577
		return "none" -- 578
	end -- 578
	local uiScale = math.max( -- 580
		0.25, -- 580
		math.min(w / 1280, h / 720) -- 580
	) -- 580
	local rawX = useUiPtr and input.uiX or input.mx -- 581
	local rawY = useUiPtr and input.uiY or input.my -- 582
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 583
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 584
end -- 558
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 587
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 588
end -- 587
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 592
	local offers = p:getStoryTalentOffers() -- 593
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 594
		return {} -- 595
	end -- 595
	local uiScale = math.max( -- 597
		0.25, -- 597
		math.min(w / 1280, h / 720) -- 597
	) -- 597
	return self.hud:talentCardRects( -- 598
		w / uiScale, -- 598
		h / uiScale, -- 598
		#offers, -- 598
		touchMode, -- 598
		self.stageVp.safeUi.top -- 598
	) -- 598
end -- 592
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 602
	if not p.escortFailed then -- 603
		return nil -- 604
	end -- 604
	local uiScale = math.max( -- 606
		0.25, -- 606
		math.min(w / 1280, h / 720) -- 606
	) -- 606
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 607
end -- 602
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 611
	if not p.escortFailed then -- 612
		return "" -- 613
	end -- 613
	if input.inputMode == "gamepad" and not input.uiPressed then -- 615
		return "" -- 616
	end -- 616
	local useUiPtr = input.uiInside or input.uiPressed -- 618
	local ____useUiPtr_9 -- 619
	if useUiPtr then -- 619
		____useUiPtr_9 = input.uiInside -- 619
	else -- 619
		____useUiPtr_9 = input.inside -- 619
	end -- 619
	local inside = ____useUiPtr_9 -- 619
	if not inside then -- 620
		return "" -- 621
	end -- 621
	local uiScale = math.max( -- 623
		0.25, -- 623
		math.min(w / 1280, h / 720) -- 623
	) -- 623
	local rawX = useUiPtr and input.uiX or input.mx -- 624
	local rawY = useUiPtr and input.uiY or input.my -- 625
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 626
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 627
	if btns.retry:containsPoint(pointer) then -- 628
		self.roguelikeUi.deathSelected = 0 -- 629
		return "retry" -- 630
	end -- 630
	if btns.title:containsPoint(pointer) then -- 632
		self.roguelikeUi.deathSelected = 1 -- 633
		return "title" -- 634
	end -- 634
	return "" -- 636
end -- 611
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 639
	if kind == "hover" then -- 640
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 641
	elseif kind == "confirm" then -- 642
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 643
	elseif kind == "back" then -- 644
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 645
	elseif kind == "start" then -- 646
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 647
	elseif kind == "pauseOpen" then -- 648
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 649
	elseif kind == "pauseClose" then -- 650
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 651
	elseif kind == "toggle" then -- 652
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 653
	end -- 653
end -- 639
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 658
	self:syncRuntimeHooks() -- 659
	local safeDt = math.min( -- 660
		0.05, -- 660
		math.max(0, dt) -- 660
	) -- 660
	self.time = self.time + safeDt -- 661
	if self.toastTimer > 0 then -- 662
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 663
	end -- 663
	if self.screen == "title" and self.boundPlay ~= nil then -- 665
		self.audio:stopRoomTransient() -- 666
		self.boundPlay = nil -- 667
	end -- 667
	self.audio:update(safeDt) -- 669
	self.audio:noteFrameHealth(false) -- 670
	self.xiaoman3d:hide() -- 671
	self.atmosphereGrade:clearPostEffect() -- 672
	self.cam.projection = nil -- 673
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 674
	self:setVisible(true) -- 675
	self:clearAll() -- 676
	local uiScale = self:resizeInterface(w, h) -- 677
	local act = self.menus:updateAndDrawScreen( -- 678
		dt, -- 679
		self.screen, -- 680
		input, -- 681
		self.stage, -- 682
		self.bgDraw, -- 683
		self.bgGlow, -- 684
		self.backdropArt, -- 685
		self.uiArt, -- 686
		self.uiDraw, -- 687
		self.uiInkDraw, -- 688
		self.uiGlow, -- 689
		self.texts, -- 690
		w, -- 691
		h, -- 692
		uiScale, -- 693
		self.stageVp.safeUi -- 694
	) -- 694
	if self.screen == "title" then -- 696
		self.sceneFx:drawTitleAtmosphere( -- 697
			self.bgGlow, -- 697
			self.fgGlow, -- 697
			self.backdropArt, -- 697
			self.worldArt, -- 697
			w, -- 697
			h, -- 697
			self.time -- 697
		) -- 697
	end -- 697
	self:drawToast(w / uiScale) -- 699
	self:finishFrame() -- 700
	return act -- 701
end -- 658
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 705
	local offers = p:getStoryTalentOffers() -- 706
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 707
		return false -- 708
	end -- 708
	if input.inputMode == "gamepad" and not input.uiPressed then -- 710
		return false -- 711
	end -- 711
	local useUiPtr = input.uiInside or input.uiPressed -- 713
	local ____useUiPtr_10 -- 714
	if useUiPtr then -- 714
		____useUiPtr_10 = input.uiInside -- 714
	else -- 714
		____useUiPtr_10 = input.inside -- 714
	end -- 714
	local inside = ____useUiPtr_10 -- 714
	if not inside then -- 715
		return false -- 716
	end -- 716
	local uiScale = math.max( -- 718
		0.25, -- 718
		math.min(w / 1280, h / 720) -- 718
	) -- 718
	local uiW = w / uiScale -- 719
	local uiH = h / uiScale -- 720
	local rawX = useUiPtr and input.uiX or input.mx -- 721
	local rawY = useUiPtr and input.uiY or input.my -- 722
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 723
	local boxes = self.hud:talentCardRects( -- 724
		uiW, -- 724
		uiH, -- 724
		#offers, -- 724
		input:isTouchMode(), -- 724
		self.stageVp.safeUi.top -- 724
	) -- 724
	local i = 0 -- 725
	do -- 725
		i = 0 -- 726
		while i < #boxes do -- 726
			if boxes[i + 1]:containsPoint(pointer) then -- 727
				return p:chooseTalent(i) -- 728
			end -- 728
			i = i + 1 -- 726
		end -- 726
	end -- 726
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 732
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 733
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 734
end -- 705
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 739
	self:syncRuntimeHooks() -- 740
	self:setVisible(true) -- 741
	if self.boundPlay ~= p then -- 742
		self:bindPlay(p, w, h) -- 743
	end -- 743
	local safeDt = math.min( -- 745
		0.05, -- 745
		math.max(0.001, dt) -- 745
	) -- 745
	if self.toastTimer > 0 then -- 746
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 747
	end -- 747
	self.audio:setPaused(p.paused) -- 749
	self.audio:setCameraRef( -- 750
		self.cam.x, -- 750
		w / math.max(0.25, self.cam.ppu) -- 750
	) -- 750
	self.audio:update(safeDt) -- 751
	self.audio:noteFrameHealth(p.paused) -- 752
	local ev -- 754
	local worldDt = 0 -- 755
	local uiDt = 0 -- 756
	if not p.paused then -- 758
		ev = self.adapter:sample(p) -- 760
		local ____ev_shotFired_11 -- 761
		if ev.shotFired then -- 761
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 761
		else -- 761
			____ev_shotFired_11 = nil -- 761
		end -- 761
		local shotMuzzle = ____ev_shotFired_11 -- 761
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 762
		self.audio:ingestEvents(ev, p) -- 763
		if ev.playerHit then -- 764
			input:vibrate(0.036) -- 765
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 766
			input:vibrate(0.024) -- 767
		elseif ev.coverDeflect then -- 768
			input:vibrate(0.018) -- 769
		elseif ev.knockPulse then -- 770
			input:vibrate(0.014) -- 771
		end -- 771
	else -- 771
		ev = self.adapter:emptyFrame(p) -- 775
		self.narrative.wipeT = 0 -- 776
	end -- 776
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 779
	if not p.paused then -- 780
		local clampedScale = math.max( -- 781
			0, -- 781
			math.min(2, view.timeScale) -- 781
		) -- 781
		uiDt = safeDt -- 782
		worldDt = safeDt * clampedScale -- 783
	end -- 783
	local uiScale = self:resizeInterface(w, h) -- 786
	local uiW = w / uiScale -- 787
	local uiH = h / uiScale -- 788
	local ctx = { -- 790
		p = p, -- 791
		view = view, -- 792
		events = ev, -- 793
		input = input, -- 794
		cam = self.cam, -- 795
		audio = self.audio, -- 796
		assets = self.worldArt, -- 797
		backdropArt = self.backdropArt, -- 798
		worldArt = self.worldArt, -- 799
		uiArt = self.uiArt, -- 800
		uiMask = self.uiMask, -- 801
		dioramaBg = self.dioramaBg, -- 802
		dioramaWorld = self.dioramaWorld, -- 803
		dioramaFg = self.dioramaFg, -- 804
		texts = self.texts, -- 805
		worldDt = worldDt, -- 806
		uiDt = uiDt, -- 807
		w = w, -- 808
		h = h, -- 809
		uiW = uiW, -- 810
		uiH = uiH, -- 811
		uiScale = uiScale, -- 812
		safeUi = self.stageVp.safeUi, -- 813
		paused = p.paused -- 814
	} -- 814
	local i = 0 -- 818
	do -- 818
		i = 0 -- 819
		while i < #self.plugins do -- 819
			local pl = self.plugins[i + 1] -- 820
			if pl.update ~= nil then -- 821
				pl:update(ctx) -- 822
			end -- 822
			i = i + 1 -- 819
		end -- 819
	end -- 819
	self.roguelikeUi:update(ctx) -- 825
	if not p.paused then -- 827
		self.time = self.time + worldDt -- 828
		self.cam:update(worldDt, p, w, h) -- 829
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 830
		self.audio:setCameraRef( -- 831
			self.cam.x, -- 831
			w / math.max(0.25, self.cam.ppu) -- 831
		) -- 831
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 832
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 833
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 834
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 835
		if view.visualMode == "pixel" then -- 836
			self.sceneFx:update(worldDt, p, self.cam) -- 837
		end -- 837
		self.vfx:update( -- 839
			worldDt, -- 839
			themeOf(p.room.key).ambient -- 839
		) -- 839
		self.hud:update(safeDt, p) -- 840
		self.narrative:update( -- 841
			safeDt, -- 841
			p, -- 841
			ev, -- 841
			input.frameInteractPressed, -- 841
			self.audio -- 841
		) -- 841
	else -- 841
		self.cam:update(0, p, w, h) -- 843
	end -- 843
	self:clearAll() -- 846
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 848
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 849
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 850
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 851
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 852
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 854
	if p.room.key == "outside" then -- 855
		local beatTriggered = __TS__ArraySome( -- 856
			ev.storyBeats, -- 856
			function(____, b) return b.beat == "red_cart_memory" end -- 856
		) -- 856
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 857
			self.outsideMemory3dDone = true -- 858
			self.outsideMemory3dTimer = 0 -- 859
		end -- 859
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 861
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 862
			if self.outsideMemory3dTimer >= 1.85 then -- 863
				self.outsideMemory3dTimer = -1 -- 864
			end -- 864
		end -- 864
	else -- 864
		self.outsideMemory3dTimer = -1 -- 868
		self.outsideMemory3dDone = false -- 869
	end -- 869
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 871
		0, -- 872
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 872
	) or rawClothMem -- 873
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 875
	local ____temp_12 -- 883
	if towerLive ~= nil then -- 883
		____temp_12 = towerLive.active -- 883
	else -- 883
		____temp_12 = false -- 883
	end -- 883
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 882
	local ____temp_13 -- 889
	if gateDbg ~= nil then -- 889
		____temp_13 = gateDbg.active -- 889
	else -- 889
		____temp_13 = false -- 889
	end -- 889
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 890
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 891
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 892
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 893
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 894
	local ____temp_14 -- 895
	if gateDbg ~= nil then -- 895
		____temp_14 = gateDbg.behindGateSilent -- 895
	else -- 895
		____temp_14 = false -- 895
	end -- 895
	local camCue = {tower = ____temp_20, gate = { -- 881
		active = ____temp_13, -- 889
		morph = ____temp_15, -- 890
		effectiveMorph = ____temp_16, -- 891
		countTick = ____temp_17, -- 892
		reunionPixelReturn = ____temp_18, -- 893
		behindGateImpulse = ____temp_19, -- 894
		behindGateSilent = ____temp_14 -- 895
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 897
	if use3D then -- 902
		self.xiaoman3d:render( -- 903
			p, -- 903
			self.cam, -- 903
			self.actors, -- 903
			worldDt, -- 903
			w, -- 903
			h, -- 903
			self.stageVp, -- 903
			self.worldOverlayDraw, -- 903
			camCue -- 903
		) -- 903
	else -- 903
		self.xiaoman3d:hide() -- 905
		self.cam.projection = nil -- 906
		local backdropHandled = false -- 909
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 910
			backdropHandled = self.worldFacade:drawBackdrop( -- 911
				self.bgDraw, -- 911
				self.bgGlow, -- 911
				self.backdropArt, -- 911
				p, -- 911
				self.cam, -- 911
				self.time -- 911
			) -- 911
		end -- 911
		if not backdropHandled then -- 913
			do -- 913
				i = 0 -- 914
				while i < #self.plugins do -- 914
					local pl = self.plugins[i + 1] -- 915
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 916
						backdropHandled = true -- 917
					end -- 917
					i = i + 1 -- 914
				end -- 914
			end -- 914
		end -- 914
		if not backdropHandled then -- 921
			self.stage:drawBackdrop( -- 922
				self.bgDraw, -- 922
				self.bgGlow, -- 922
				self.backdropArt, -- 922
				p, -- 922
				self.cam, -- 922
				self.time -- 922
			) -- 922
		end -- 922
		if view.visualMode == "pixel" then -- 924
			self.escortWorld:drawBackdropOverlay( -- 925
				self.bgDraw, -- 925
				self.bgGlow, -- 925
				self.backdropArt, -- 925
				p, -- 925
				self.cam, -- 925
				self.time, -- 925
				self.escortTowerDraw -- 925
			) -- 925
			self.sceneFx:drawBackdropFx( -- 926
				self.bgDraw, -- 926
				self.bgGlow, -- 926
				self.backdropArt, -- 926
				p, -- 926
				self.cam -- 926
			) -- 926
		end -- 926
		local worldHandled = false -- 930
		do -- 930
			i = 0 -- 931
			while i < #self.plugins do -- 931
				local pl = self.plugins[i + 1] -- 932
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 933
					worldHandled = true -- 934
				end -- 934
				i = i + 1 -- 931
			end -- 931
		end -- 931
		if not worldHandled then -- 937
			self.stage:drawPlayableWorld( -- 938
				self.groundDraw, -- 939
				self.fgGlow, -- 940
				self.worldArt, -- 941
				p, -- 942
				self.cam, -- 943
				self.time, -- 944
				self.occlusion, -- 945
				worldDt, -- 946
				self.groundArt, -- 947
				self.fgDraw, -- 948
				self.worldOverlayDraw -- 949
			) -- 949
		end -- 949
		local propsHandled = false -- 954
		do -- 954
			i = 0 -- 955
			while i < #self.plugins do -- 955
				local pl = self.plugins[i + 1] -- 956
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 957
					propsHandled = true -- 958
				end -- 958
				i = i + 1 -- 955
			end -- 955
		end -- 955
		if not propsHandled then -- 961
			self.props:drawAll( -- 962
				self.fgDraw, -- 962
				self.fgGlow, -- 962
				self.worldArt, -- 962
				p, -- 962
				self.cam, -- 962
				self.time, -- 962
				self.occlusion, -- 962
				worldDt, -- 962
				self.groundArt -- 962
			) -- 962
		end -- 962
		if view.visualMode == "pixel" then -- 964
			self.escortWorld:drawWorldSetpieces( -- 965
				self.fgDraw, -- 965
				self.fgGlow, -- 965
				self.worldArt, -- 965
				p, -- 965
				view, -- 965
				self.cam, -- 965
				self.time -- 965
			) -- 965
			self.sceneFx:drawWorldFx( -- 966
				self.fgDraw, -- 966
				self.fgGlow, -- 966
				self.worldArt, -- 966
				p, -- 966
				self.cam -- 966
			) -- 966
		end -- 966
		if view.visualMode ~= "museum" then -- 970
			local pose -- 971
			for ____, pl in ipairs(self.plugins) do -- 972
				if pl.drawPartyPose ~= nil then -- 973
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 974
					if pose ~= nil then -- 975
						break -- 975
					end -- 975
				end -- 975
			end -- 975
			self.actors:drawAll( -- 978
				self.worldOverlayDraw, -- 978
				self.fgGlow, -- 978
				self.worldArt, -- 978
				p, -- 978
				self.cam, -- 978
				pose -- 978
			) -- 978
		end -- 978
		do -- 978
			i = 0 -- 980
			while i < #self.plugins do -- 980
				local pl = self.plugins[i + 1] -- 981
				if pl.drawActorsOverlay ~= nil then -- 982
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 983
				end -- 983
				i = i + 1 -- 980
			end -- 980
		end -- 980
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 986
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 989
		if view.visualMode == "pixel" then -- 992
			self.worldFacade:drawInteriorCutaways( -- 993
				self.worldOverlayDraw, -- 993
				self.worldArt, -- 993
				p, -- 993
				self.cam, -- 993
				worldDt -- 993
			) -- 993
			self.stage:drawForegroundFraming( -- 994
				self.worldOverlayDraw, -- 994
				w, -- 994
				h, -- 994
				p, -- 994
				self.cam -- 994
			) -- 994
			self.escortWorld:drawForegroundFraming( -- 995
				self.worldOverlayDraw, -- 995
				self.fgGlow, -- 995
				self.worldArt, -- 995
				p, -- 995
				self.cam, -- 995
				self.time -- 995
			) -- 995
			self.sceneFx:drawForegroundWeather( -- 996
				self.fgGlow, -- 996
				p, -- 996
				self.cam, -- 996
				w, -- 996
				h -- 996
			) -- 996
		end -- 996
	end -- 996
	self.atmosphereGrade:update( -- 999
		worldDt, -- 999
		p, -- 999
		view, -- 999
		use3D, -- 999
		camCue -- 999
	) -- 999
	self.atmosphereGrade:drawOverlay( -- 1000
		self.worldOverlayDraw, -- 1000
		self.fgGlow, -- 1000
		p, -- 1000
		view, -- 1000
		w, -- 1000
		h, -- 1000
		use3D, -- 1000
		camCue -- 1000
	) -- 1000
	self.vfx:drawScreenVfx( -- 1001
		self.fgGlow, -- 1001
		w, -- 1001
		h, -- 1001
		p.room.key, -- 1001
		not use3D and view.visualMode ~= "pixel" -- 1001
	) -- 1001
	local action = {type = "none"} -- 1004
	if p.paused then -- 1005
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1006
		action = self.menus:updateAndDrawPause( -- 1010
			safeDt, -- 1011
			input, -- 1012
			self.uiDraw, -- 1013
			self.uiInkDraw, -- 1014
			self.uiArt, -- 1015
			self.uiGlow, -- 1016
			self.texts, -- 1017
			uiW, -- 1018
			uiH, -- 1019
			uiScale, -- 1020
			view.assistHintsEnabled, -- 1021
			function() -- 1022
				local next = self.contract:toggleAssistHints() -- 1023
				input.settings.assistHints = next -- 1024
				saveControlSettings(input.settings) -- 1025
			end, -- 1022
			self.stageVp.safeUi, -- 1027
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1028
			view.roguelike.active, -- 1029
			function() -- 1030
				self.roguelikeUi:openLedger() -- 1031
			end, -- 1030
			canSaveCurrent, -- 1033
			p.room.key == "tutorial" -- 1034
		) -- 1034
	else -- 1034
		local cutsceneHandled = false -- 1038
		do -- 1038
			i = 0 -- 1039
			while i < #self.plugins do -- 1039
				local pl = self.plugins[i + 1] -- 1040
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1041
					self.uiDraw, -- 1042
					self.uiInkDraw, -- 1042
					self.uiArt, -- 1042
					self.uiGlow, -- 1042
					ctx -- 1042
				) then -- 1042
					cutsceneHandled = true -- 1043
				end -- 1043
				i = i + 1 -- 1039
			end -- 1039
		end -- 1039
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1047
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1048
		if storyDlgActive and input.uiPressed then -- 1049
			p:advanceStoryDialog() -- 1050
			input.uiPressed = false -- 1051
			input.fire.pressed = false -- 1052
		end -- 1052
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1054
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1055
		if not cutsceneHandled and not roguelikeModal then -- 1056
			local ____touchOverlayVisible_21 -- 1057
			if touchOverlayVisible then -- 1057
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1057
			else -- 1057
				____touchOverlayVisible_21 = 0 -- 1057
			end -- 1057
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1057
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1058
			local ____useHudPtr_22 -- 1059
			if useHudPtr then -- 1059
				____useHudPtr_22 = input.uiInside -- 1059
			else -- 1059
				____useHudPtr_22 = input.inside -- 1059
			end -- 1059
			local hudPtrInside = ____useHudPtr_22 -- 1059
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1060
			if not storyDlgActive then -- 1061
				self.hud:draw( -- 1062
					self.uiDraw, -- 1063
					self.uiInkDraw, -- 1064
					self.uiArt, -- 1065
					self.uiGlow, -- 1066
					self.texts, -- 1067
					p, -- 1068
					self.cam, -- 1069
					self.vfx, -- 1070
					self.narrative.letterbox, -- 1071
					uiScale, -- 1072
					view.assistHintsEnabled, -- 1073
					true, -- 1074
					input.inputMode, -- 1075
					input.gamepadLayout, -- 1076
					self.stageVp.safeUi, -- 1077
					input.retryHoldProgress, -- 1078
					touchOverlayVisible, -- 1079
					hudPtr, -- 1080
					hudPtrInside, -- 1081
					touchPauseAvoidUi -- 1082
				) -- 1082
			end -- 1082
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1085
				local wpAlpha = math.max( -- 1091
					0, -- 1091
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1091
				) -- 1091
				self.waypoints:draw( -- 1092
					safeDt, -- 1093
					self.uiDraw, -- 1094
					self.uiInkDraw, -- 1095
					self.uiArt, -- 1096
					self.uiGlow, -- 1097
					self.texts, -- 1098
					p, -- 1099
					self.cam, -- 1100
					guideState.waypoints, -- 1101
					uiW, -- 1102
					uiH, -- 1103
					uiScale, -- 1104
					input.inputMode, -- 1105
					self.stageVp.safeUi, -- 1106
					touchOverlayVisible, -- 1107
					self.hud:hasActiveWorldPrompt(), -- 1108
					wpAlpha -- 1109
				) -- 1109
			end -- 1109
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1112
			local savedBannerT = self.narrative.bannerT -- 1113
			if suppressBanner then -- 1114
				self.narrative.bannerT = 0 -- 1115
			end -- 1115
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1117
			self.narrative:draw( -- 1118
				self.uiDraw, -- 1119
				self.uiInkDraw, -- 1120
				self.uiGlow, -- 1121
				self.uiArt, -- 1122
				self.texts, -- 1123
				p, -- 1124
				uiW, -- 1125
				uiH, -- 1126
				view.assistHintsEnabled, -- 1127
				input.inputMode, -- 1128
				input.gamepadLayout, -- 1129
				self.stageVp.safeUi, -- 1130
				self.cam, -- 1131
				uiScale, -- 1132
				self.hud:getInteractPromptHit() ~= nil, -- 1133
				use3D, -- 1134
				hasRouteTrackTop, -- 1135
				guideState -- 1136
			) -- 1136
			if suppressBanner then -- 1138
				self.narrative.bannerT = savedBannerT -- 1139
			end -- 1139
		elseif cutsceneHandled then -- 1141
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1143
				self.waypoints:draw( -- 1144
					safeDt, -- 1145
					self.uiDraw, -- 1146
					self.uiInkDraw, -- 1147
					self.uiArt, -- 1148
					self.uiGlow, -- 1149
					self.texts, -- 1150
					p, -- 1151
					self.cam, -- 1152
					guideState.waypoints, -- 1153
					uiW, -- 1154
					uiH, -- 1155
					uiScale, -- 1156
					input.inputMode, -- 1157
					self.stageVp.safeUi, -- 1158
					touchOverlayVisible, -- 1159
					false, -- 1160
					0.96 -- 1161
				) -- 1161
				self.narrative:drawPrologueEscapeGuide( -- 1163
					self.uiDraw, -- 1164
					self.uiInkDraw, -- 1165
					self.uiGlow, -- 1166
					self.uiArt, -- 1167
					self.texts, -- 1168
					p, -- 1169
					uiW, -- 1170
					uiH, -- 1171
					input.inputMode, -- 1172
					input.gamepadLayout, -- 1173
					self.stageVp.safeUi, -- 1174
					guideState -- 1175
				) -- 1175
			end -- 1175
			self.narrative:drawCutsceneDialogue( -- 1179
				self.uiDraw, -- 1180
				self.uiInkDraw, -- 1181
				self.uiArt, -- 1182
				self.texts, -- 1183
				p, -- 1184
				uiW, -- 1185
				uiH, -- 1186
				self.stageVp.safeUi, -- 1187
				self.uiGlow -- 1188
			) -- 1188
		end -- 1188
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1192
		do -- 1192
			i = 0 -- 1193
			while i < #self.plugins do -- 1193
				local pl = self.plugins[i + 1] -- 1194
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1195
					self.uiDraw, -- 1196
					self.uiInkDraw, -- 1196
					self.uiArt, -- 1196
					self.uiGlow, -- 1196
					ctx -- 1196
				) then -- 1196
					suppressReticle = true -- 1197
				end -- 1197
				i = i + 1 -- 1193
			end -- 1193
		end -- 1193
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1200
			self.uiDraw, -- 1201
			self.uiInkDraw, -- 1201
			self.uiArt, -- 1201
			self.uiGlow, -- 1201
			ctx -- 1201
		) then -- 1201
			suppressReticle = true -- 1202
		end -- 1202
		local ____temp_26 = not suppressReticle -- 1204
		if ____temp_26 then -- 1204
			local ____temp_25 = p.room.key == "tutorial" -- 1204
			if ____temp_25 then -- 1204
				local ____opt_23 = p.tutorialGuide -- 1204
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1204
			end -- 1204
			____temp_26 = not ____temp_25 -- 1204
		end -- 1204
		if ____temp_26 then -- 1204
			self.hud:drawReticleOverlay( -- 1205
				self.uiInkDraw, -- 1206
				self.uiArt, -- 1207
				self.uiGlow, -- 1208
				p, -- 1209
				self.cam, -- 1210
				self.vfx, -- 1211
				self.narrative.letterbox, -- 1212
				uiScale, -- 1213
				input:isTouchMode() -- 1214
			) -- 1214
		end -- 1214
		if p.room.key == "tutorial" then -- 1219
			action = self:drawTutorialStageUi( -- 1220
				p, -- 1220
				input, -- 1220
				uiW, -- 1220
				uiH, -- 1220
				uiScale, -- 1220
				touchOverlayVisible -- 1220
			) -- 1220
		else -- 1220
			self:updateAndDrawJitTip( -- 1223
				p, -- 1224
				input, -- 1225
				uiDt, -- 1226
				uiW, -- 1227
				uiH, -- 1228
				uiScale, -- 1229
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1230
			) -- 1230
		end -- 1230
		if view.isRehearsal then -- 1235
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1236
			drawSilkVeil( -- 1237
				self.uiDraw, -- 1237
				self.uiArt, -- 1237
				"rehearsal_tag_veil", -- 1237
				uiW * 0.5, -- 1237
				uiH - 22 - self.stageVp.safeUi.top, -- 1237
				168, -- 1237
				26, -- 1237
				PALETTE.inkWarm, -- 1237
				0.74, -- 1237
				8 -- 1237
			) -- 1237
			self.texts:put( -- 1238
				"xs", -- 1238
				badgeText, -- 1238
				uiW * 0.5, -- 1238
				uiH - 22 - self.stageVp.safeUi.top, -- 1238
				toColor(PALETTE.amberCore), -- 1238
				0.5, -- 1238
				0.5, -- 1238
				"Center", -- 1238
				1.2, -- 1238
				0.92, -- 1238
				0.08 -- 1238
			) -- 1238
		end -- 1238
	end -- 1238
	self:drawToast(uiW) -- 1242
	self:finishFrame() -- 1243
	return action -- 1244
end -- 739
function WatchFrontend.prototype.getTutorialQuickBoxes(self, uiW, uiH, touchOverlayVisible) -- 1249
	local safe = self.stageVp.safeUi -- 1250
	local btnW = 78 -- 1251
	local btnH = 26 -- 1252
	local gap = 8 -- 1253
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1254
	local rightEdge = uiW - 32 - safe.right -- 1255
	return { -- 1256
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1257
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1258
	} -- 1258
end -- 1249
function WatchFrontend.prototype.getJitTipCloseRect(self, uiW, uiH) -- 1263
	local kind = self.jitTip.activeKind -- 1264
	if kind == nil then -- 1265
		return nil -- 1266
	end -- 1266
	return computeJitTipCloseRect(uiW, uiH, self.stageVp.safeUi, kind) -- 1268
end -- 1263
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1271
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1279
	local ____useUiPtr_27 -- 1280
	if useUiPtr then -- 1280
		____useUiPtr_27 = input.uiInside -- 1280
	else -- 1280
		____useUiPtr_27 = input.inside -- 1280
	end -- 1280
	local ptrInside = ____useUiPtr_27 -- 1280
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1281
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1282
	local ____opt_28 = p.tutorialGuide -- 1285
	if (____opt_28 and ____opt_28.completed) == true then -- 1285
		local dlgW = math.min(580, uiW - 96) -- 1286
		local dlgH = 264 -- 1287
		local dlgX = (uiW - dlgW) * 0.5 -- 1288
		local dlgY = (uiH - dlgH) * 0.5 -- 1289
		local btnW = 204 -- 1290
		local btnH = 42 -- 1291
		local btnGap = 28 -- 1292
		local btnY = dlgY + 34 -- 1293
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1294
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1295
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1296
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1297
		if input.navLeft or input.navPrevTab then -- 1299
			self.tutorialDoneSel = 0 -- 1300
		elseif input.navRight or input.navNextTab then -- 1301
			self.tutorialDoneSel = 1 -- 1302
		elseif hit0 then -- 1303
			self.tutorialDoneSel = 0 -- 1304
		elseif hit1 then -- 1305
			self.tutorialDoneSel = 1 -- 1306
		end -- 1306
		self.uiDraw:drawRect( -- 1309
			Rect(0, 0, uiW, uiH), -- 1309
			Color(7, 10, 16, 178) -- 1309
		) -- 1309
		self.uiDraw:drawRect( -- 1310
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1310
			Color(14, 18, 28, 246) -- 1310
		) -- 1310
		drawFiligreeCorners( -- 1311
			self.uiInkDraw, -- 1311
			self.uiArt, -- 1311
			"tut_done_frame", -- 1311
			dlgX, -- 1311
			dlgY, -- 1311
			dlgW, -- 1311
			dlgH, -- 1311
			PALETTE.amberCore, -- 1311
			0.88, -- 1311
			28, -- 1311
			true, -- 1311
			5 -- 1311
		) -- 1311
		self.texts:put( -- 1312
			"lg", -- 1312
			"初演成器 · 准备启程", -- 1312
			uiW * 0.5, -- 1312
			dlgY + dlgH - 42, -- 1312
			toColor(PALETTE.textBright), -- 1312
			0.5, -- 1312
			0.5, -- 1312
			"Center", -- 1312
			3, -- 1312
			0.98, -- 1312
			0.1 -- 1312
		) -- 1312
		drawHairline( -- 1313
			self.uiInkDraw, -- 1313
			self.uiArt, -- 1313
			"tut_done_div", -- 1313
			uiW * 0.5, -- 1313
			dlgY + dlgH - 70, -- 1313
			dlgW - 88, -- 1313
			PALETTE.silkDim, -- 1313
			0.58, -- 1313
			true, -- 1313
			4 -- 1313
		) -- 1313
		self.texts:put( -- 1314
			"sm", -- 1314
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1314
			uiW * 0.5, -- 1314
			dlgY + dlgH - 106, -- 1314
			toColor(PALETTE.amberCore), -- 1314
			0.5, -- 1314
			0.5, -- 1314
			"Center", -- 1314
			0.8, -- 1314
			0.96, -- 1314
			0.08 -- 1314
		) -- 1314
		self.texts:put( -- 1315
			"xs", -- 1315
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1315
			uiW * 0.5, -- 1315
			dlgY + dlgH - 134, -- 1315
			toColor(PALETTE.textMid), -- 1315
			0.5, -- 1315
			0.5, -- 1315
			"Center", -- 1315
			0.4, -- 1315
			0.9, -- 1315
			0.08 -- 1315
		) -- 1315
		local function drawBtn(box, label, selected, primary) -- 1317
			if selected and primary then -- 1318
				fillRadialGlow( -- 1319
					self.uiGlow, -- 1319
					box.x + box.width * 0.5, -- 1319
					box.y + box.height * 0.5, -- 1319
					box.width * 0.55, -- 1319
					28, -- 1319
					toColor(PALETTE.rouge, 54), -- 1319
					Color(182, 58, 56, 0), -- 1319
					12 -- 1319
				) -- 1319
			end -- 1319
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1321
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1324
			self.uiInkDraw:drawRect( -- 1325
				box, -- 1325
				fill, -- 1325
				selected and 1.3 or 0.9, -- 1325
				toColor(bd, selected and 238 or 145) -- 1325
			) -- 1325
			self.texts:put( -- 1326
				"sm", -- 1326
				label, -- 1326
				box.x + box.width * 0.5, -- 1326
				box.y + box.height * 0.5, -- 1326
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1326
				0.5, -- 1326
				0.5, -- 1326
				"Center", -- 1326
				1.4, -- 1326
				selected and 1 or 0.86, -- 1326
				0.08 -- 1326
			) -- 1326
		end -- 1317
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1328
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1329
		if input.navBack or input.uiRightPressed then -- 1331
			self:playMenuUiSound("back") -- 1332
			return {type = "toTitle"} -- 1333
		end -- 1333
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1335
			input.fire.pressed = false -- 1336
			input.uiPressed = false -- 1337
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1338
			self:playMenuUiSound(goStart and "start" or "back") -- 1339
			return {type = goStart and "start" or "toTitle"} -- 1340
		end -- 1340
		return {type = "none"} -- 1342
	end -- 1342
	local quickBoxes = self:getTutorialQuickBoxes(uiW, uiH, touchOverlayVisible) -- 1346
	local skipBox = quickBoxes.skip -- 1347
	local resetBox = quickBoxes.reset -- 1348
	local topY = skipBox.y + skipBox.height * 0.5 -- 1349
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1350
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1351
	self.uiDraw:drawRect( -- 1353
		resetBox, -- 1353
		Color(14, 18, 28, resetHover and 228 or 178), -- 1353
		0.9, -- 1353
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1353
	) -- 1353
	self.texts:put( -- 1354
		"xs", -- 1354
		"重练本节", -- 1354
		resetBox.x + resetBox.width * 0.5, -- 1354
		topY, -- 1354
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1354
		0.5, -- 1354
		0.5, -- 1354
		"Center", -- 1354
		0.4, -- 1354
		0.94, -- 1354
		0.08 -- 1354
	) -- 1354
	self.uiDraw:drawRect( -- 1356
		skipBox, -- 1356
		Color(24, 18, 22, skipHover and 232 or 184), -- 1356
		0.9, -- 1356
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1356
	) -- 1356
	self.texts:put( -- 1357
		"xs", -- 1357
		"跳过本节", -- 1357
		skipBox.x + skipBox.width * 0.5, -- 1357
		topY, -- 1357
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1357
		0.5, -- 1357
		0.5, -- 1357
		"Center", -- 1357
		0.4, -- 1357
		0.96, -- 1357
		0.08 -- 1357
	) -- 1357
	if input.inputMode == "gamepad" then -- 1358
		self.texts:put( -- 1359
			"xs", -- 1359
			"START 暂歇可重练 / 跳过", -- 1359
			resetBox.x - 12, -- 1359
			topY, -- 1359
			toColor(PALETTE.textDim), -- 1359
			1, -- 1359
			0.5, -- 1359
			"Right", -- 1359
			0.3, -- 1359
			0.84, -- 1359
			0.06 -- 1359
		) -- 1359
	end -- 1359
	if clicked and resetHover then -- 1362
		input.fire.pressed = false -- 1363
		input.fire.held = false -- 1364
		input.uiPressed = false -- 1365
		self:playMenuUiSound("toggle") -- 1366
		return {type = "tutorialResetStep"} -- 1367
	end -- 1367
	if clicked and skipHover then -- 1369
		input.fire.pressed = false -- 1370
		input.fire.held = false -- 1371
		input.uiPressed = false -- 1372
		self:playMenuUiSound("confirm") -- 1373
		return {type = "tutorialSkipStep"} -- 1374
	end -- 1374
	return {type = "none"} -- 1376
end -- 1271
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1380
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1390
		input.settings.reloadTipSeen = true -- 1391
		saveControlSettings(input.settings) -- 1392
		if self.jitTip.activeKind == "reload" then -- 1393
			self.jitTip:dismiss() -- 1394
		end -- 1394
	end -- 1394
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1397
		input.settings.craftTipSeen = true -- 1398
		saveControlSettings(input.settings) -- 1399
		if self.jitTip.activeKind == "craft" then -- 1400
			self.jitTip:dismiss() -- 1401
		end -- 1401
	end -- 1401
	if not input.settings.assistHints then -- 1405
		self.jitTip:dismiss() -- 1406
		return -- 1407
	end -- 1407
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1409
		return -- 1411
	end -- 1411
	if self.jitTip.activeKind == nil then -- 1414
		local ____opt_30 = p.room.campaign -- 1415
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1415
			self.jitTip:show("reload") -- 1416
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1417
			self.jitTip:show("craft") -- 1418
		end -- 1418
	end -- 1418
	local kind = self.jitTip.activeKind -- 1422
	if kind == nil then -- 1423
		return -- 1423
	end -- 1423
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1425
	local ____useUiPtr_32 -- 1426
	if useUiPtr then -- 1426
		____useUiPtr_32 = input.uiInside -- 1426
	else -- 1426
		____useUiPtr_32 = input.inside -- 1426
	end -- 1426
	local ptrInside = ____useUiPtr_32 -- 1426
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1427
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1428
	local res = self.jitTip:updateAndDraw( -- 1430
		{ -- 1431
			dt = uiDt, -- 1432
			inside = ptrInside, -- 1433
			pointer = ptr, -- 1434
			click = clicked, -- 1435
			mode = input.inputMode, -- 1436
			layout = input.settings.gamepadLayout, -- 1437
			safe = self.stageVp.safeUi -- 1438
		}, -- 1438
		self.uiDraw, -- 1440
		self.uiInkDraw, -- 1441
		self.uiArt, -- 1442
		self.uiGlow, -- 1443
		self.texts, -- 1444
		uiW, -- 1445
		uiH, -- 1446
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1447
	) -- 1447
	if res == "dismissed" then -- 1450
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1451
			input.settings.reloadTipSeen = true -- 1452
			saveControlSettings(input.settings) -- 1453
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1454
			input.settings.craftTipSeen = true -- 1455
			saveControlSettings(input.settings) -- 1456
		end -- 1456
		if clicked then -- 1458
			input.fire.pressed = false -- 1459
			input.uiPressed = false -- 1460
		end -- 1460
	elseif res == "consumed" and clicked then -- 1462
		input.fire.pressed = false -- 1463
		input.uiPressed = false -- 1464
	end -- 1464
end -- 1380
return ____exports -- 1380
