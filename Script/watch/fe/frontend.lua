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
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 641
	elseif kind == "confirm" then -- 642
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 643
	elseif kind == "back" then -- 644
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 645
	elseif kind == "start" then -- 646
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 647
	elseif kind == "pauseOpen" then -- 648
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 649
	elseif kind == "pauseClose" then -- 650
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 651
	elseif kind == "toggle" then -- 652
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 653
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
	self.xiaoman3d:hide() -- 670
	self.atmosphereGrade:clearPostEffect() -- 671
	self.cam.projection = nil -- 672
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 673
	self:setVisible(true) -- 674
	self:clearAll() -- 675
	local uiScale = self:resizeInterface(w, h) -- 676
	local act = self.menus:updateAndDrawScreen( -- 677
		dt, -- 678
		self.screen, -- 679
		input, -- 680
		self.stage, -- 681
		self.bgDraw, -- 682
		self.bgGlow, -- 683
		self.backdropArt, -- 684
		self.uiArt, -- 685
		self.uiDraw, -- 686
		self.uiInkDraw, -- 687
		self.uiGlow, -- 688
		self.texts, -- 689
		w, -- 690
		h, -- 691
		uiScale, -- 692
		self.stageVp.safeUi -- 693
	) -- 693
	if self.screen == "title" then -- 695
		self.sceneFx:drawTitleAtmosphere( -- 696
			self.bgGlow, -- 696
			self.fgGlow, -- 696
			self.backdropArt, -- 696
			self.worldArt, -- 696
			w, -- 696
			h, -- 696
			self.time -- 696
		) -- 696
	end -- 696
	self:drawToast(w / uiScale) -- 698
	self:finishFrame() -- 699
	return act -- 700
end -- 658
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 704
	local offers = p:getStoryTalentOffers() -- 705
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 706
		return false -- 707
	end -- 707
	if input.inputMode == "gamepad" and not input.uiPressed then -- 709
		return false -- 710
	end -- 710
	local useUiPtr = input.uiInside or input.uiPressed -- 712
	local ____useUiPtr_10 -- 713
	if useUiPtr then -- 713
		____useUiPtr_10 = input.uiInside -- 713
	else -- 713
		____useUiPtr_10 = input.inside -- 713
	end -- 713
	local inside = ____useUiPtr_10 -- 713
	if not inside then -- 714
		return false -- 715
	end -- 715
	local uiScale = math.max( -- 717
		0.25, -- 717
		math.min(w / 1280, h / 720) -- 717
	) -- 717
	local uiW = w / uiScale -- 718
	local uiH = h / uiScale -- 719
	local rawX = useUiPtr and input.uiX or input.mx -- 720
	local rawY = useUiPtr and input.uiY or input.my -- 721
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 722
	local boxes = self.hud:talentCardRects( -- 723
		uiW, -- 723
		uiH, -- 723
		#offers, -- 723
		input:isTouchMode(), -- 723
		self.stageVp.safeUi.top -- 723
	) -- 723
	local i = 0 -- 724
	do -- 724
		i = 0 -- 725
		while i < #boxes do -- 725
			if boxes[i + 1]:containsPoint(pointer) then -- 726
				return p:chooseTalent(i) -- 727
			end -- 727
			i = i + 1 -- 725
		end -- 725
	end -- 725
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 731
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 732
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 733
end -- 704
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 738
	self:syncRuntimeHooks() -- 739
	self:setVisible(true) -- 740
	if self.boundPlay ~= p then -- 741
		self:bindPlay(p, w, h) -- 742
	end -- 742
	local safeDt = math.min( -- 744
		0.05, -- 744
		math.max(0.001, dt) -- 744
	) -- 744
	if self.toastTimer > 0 then -- 745
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 746
	end -- 746
	self.audio:setPaused(p.paused) -- 748
	self.audio:setCameraRef( -- 749
		self.cam.x, -- 749
		w / math.max(0.25, self.cam.ppu) -- 749
	) -- 749
	self.audio:update(safeDt) -- 750
	local ev -- 752
	local worldDt = 0 -- 753
	local uiDt = 0 -- 754
	if not p.paused then -- 756
		ev = self.adapter:sample(p) -- 758
		local ____ev_shotFired_11 -- 759
		if ev.shotFired then -- 759
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 759
		else -- 759
			____ev_shotFired_11 = nil -- 759
		end -- 759
		local shotMuzzle = ____ev_shotFired_11 -- 759
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 760
		self.audio:ingestEvents(ev, p) -- 761
		if ev.playerHit then -- 762
			input:vibrate(0.036) -- 763
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 764
			input:vibrate(0.024) -- 765
		elseif ev.coverDeflect then -- 766
			input:vibrate(0.018) -- 767
		elseif ev.knockPulse then -- 768
			input:vibrate(0.014) -- 769
		end -- 769
	else -- 769
		ev = self.adapter:emptyFrame(p) -- 773
		self.narrative.wipeT = 0 -- 774
	end -- 774
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 777
	if not p.paused then -- 778
		local clampedScale = math.max( -- 779
			0, -- 779
			math.min(2, view.timeScale) -- 779
		) -- 779
		uiDt = safeDt -- 780
		worldDt = safeDt * clampedScale -- 781
	end -- 781
	local uiScale = self:resizeInterface(w, h) -- 784
	local uiW = w / uiScale -- 785
	local uiH = h / uiScale -- 786
	local ctx = { -- 788
		p = p, -- 789
		view = view, -- 790
		events = ev, -- 791
		input = input, -- 792
		cam = self.cam, -- 793
		audio = self.audio, -- 794
		assets = self.worldArt, -- 795
		backdropArt = self.backdropArt, -- 796
		worldArt = self.worldArt, -- 797
		uiArt = self.uiArt, -- 798
		uiMask = self.uiMask, -- 799
		dioramaBg = self.dioramaBg, -- 800
		dioramaWorld = self.dioramaWorld, -- 801
		dioramaFg = self.dioramaFg, -- 802
		texts = self.texts, -- 803
		worldDt = worldDt, -- 804
		uiDt = uiDt, -- 805
		w = w, -- 806
		h = h, -- 807
		uiW = uiW, -- 808
		uiH = uiH, -- 809
		uiScale = uiScale, -- 810
		safeUi = self.stageVp.safeUi, -- 811
		paused = p.paused -- 812
	} -- 812
	local i = 0 -- 816
	do -- 816
		i = 0 -- 817
		while i < #self.plugins do -- 817
			local pl = self.plugins[i + 1] -- 818
			if pl.update ~= nil then -- 819
				pl:update(ctx) -- 820
			end -- 820
			i = i + 1 -- 817
		end -- 817
	end -- 817
	self.roguelikeUi:update(ctx) -- 823
	if not p.paused then -- 825
		self.time = self.time + worldDt -- 826
		self.cam:update(worldDt, p, w, h) -- 827
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 828
		self.audio:setCameraRef( -- 829
			self.cam.x, -- 829
			w / math.max(0.25, self.cam.ppu) -- 829
		) -- 829
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 830
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 831
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 832
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 833
		if view.visualMode == "pixel" then -- 834
			self.sceneFx:update(worldDt, p, self.cam) -- 835
		end -- 835
		self.vfx:update( -- 837
			worldDt, -- 837
			themeOf(p.room.key).ambient -- 837
		) -- 837
		self.hud:update(safeDt, p) -- 838
		self.narrative:update( -- 839
			safeDt, -- 839
			p, -- 839
			ev, -- 839
			input.frameInteractPressed, -- 839
			self.audio -- 839
		) -- 839
	else -- 839
		self.cam:update(0, p, w, h) -- 841
	end -- 841
	self:clearAll() -- 844
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 846
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 847
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 848
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 849
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 850
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 852
	if p.room.key == "outside" then -- 853
		local beatTriggered = __TS__ArraySome( -- 854
			ev.storyBeats, -- 854
			function(____, b) return b.beat == "red_cart_memory" end -- 854
		) -- 854
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 855
			self.outsideMemory3dDone = true -- 856
			self.outsideMemory3dTimer = 0 -- 857
		end -- 857
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 859
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 860
			if self.outsideMemory3dTimer >= 1.85 then -- 861
				self.outsideMemory3dTimer = -1 -- 862
			end -- 862
		end -- 862
	else -- 862
		self.outsideMemory3dTimer = -1 -- 866
		self.outsideMemory3dDone = false -- 867
	end -- 867
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 869
		0, -- 870
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 870
	) or rawClothMem -- 871
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 873
	local ____temp_12 -- 881
	if towerLive ~= nil then -- 881
		____temp_12 = towerLive.active -- 881
	else -- 881
		____temp_12 = false -- 881
	end -- 881
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 880
	local ____temp_13 -- 887
	if gateDbg ~= nil then -- 887
		____temp_13 = gateDbg.active -- 887
	else -- 887
		____temp_13 = false -- 887
	end -- 887
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 888
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 889
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 890
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 891
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 892
	local ____temp_14 -- 893
	if gateDbg ~= nil then -- 893
		____temp_14 = gateDbg.behindGateSilent -- 893
	else -- 893
		____temp_14 = false -- 893
	end -- 893
	local camCue = {tower = ____temp_20, gate = { -- 879
		active = ____temp_13, -- 887
		morph = ____temp_15, -- 888
		effectiveMorph = ____temp_16, -- 889
		countTick = ____temp_17, -- 890
		reunionPixelReturn = ____temp_18, -- 891
		behindGateImpulse = ____temp_19, -- 892
		behindGateSilent = ____temp_14 -- 893
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 895
	if use3D then -- 900
		self.xiaoman3d:render( -- 901
			p, -- 901
			self.cam, -- 901
			self.actors, -- 901
			worldDt, -- 901
			w, -- 901
			h, -- 901
			self.stageVp, -- 901
			self.worldOverlayDraw, -- 901
			camCue -- 901
		) -- 901
	else -- 901
		self.xiaoman3d:hide() -- 903
		self.cam.projection = nil -- 904
		local backdropHandled = false -- 907
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 908
			backdropHandled = self.worldFacade:drawBackdrop( -- 909
				self.bgDraw, -- 909
				self.bgGlow, -- 909
				self.backdropArt, -- 909
				p, -- 909
				self.cam, -- 909
				self.time -- 909
			) -- 909
		end -- 909
		if not backdropHandled then -- 911
			do -- 911
				i = 0 -- 912
				while i < #self.plugins do -- 912
					local pl = self.plugins[i + 1] -- 913
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 914
						backdropHandled = true -- 915
					end -- 915
					i = i + 1 -- 912
				end -- 912
			end -- 912
		end -- 912
		if not backdropHandled then -- 919
			self.stage:drawBackdrop( -- 920
				self.bgDraw, -- 920
				self.bgGlow, -- 920
				self.backdropArt, -- 920
				p, -- 920
				self.cam, -- 920
				self.time -- 920
			) -- 920
		end -- 920
		if view.visualMode == "pixel" then -- 922
			self.escortWorld:drawBackdropOverlay( -- 923
				self.bgDraw, -- 923
				self.bgGlow, -- 923
				self.backdropArt, -- 923
				p, -- 923
				self.cam, -- 923
				self.time, -- 923
				self.escortTowerDraw -- 923
			) -- 923
			self.sceneFx:drawBackdropFx( -- 924
				self.bgDraw, -- 924
				self.bgGlow, -- 924
				self.backdropArt, -- 924
				p, -- 924
				self.cam -- 924
			) -- 924
		end -- 924
		local worldHandled = false -- 928
		do -- 928
			i = 0 -- 929
			while i < #self.plugins do -- 929
				local pl = self.plugins[i + 1] -- 930
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 931
					worldHandled = true -- 932
				end -- 932
				i = i + 1 -- 929
			end -- 929
		end -- 929
		if not worldHandled then -- 935
			self.stage:drawPlayableWorld( -- 936
				self.groundDraw, -- 937
				self.fgGlow, -- 938
				self.worldArt, -- 939
				p, -- 940
				self.cam, -- 941
				self.time, -- 942
				self.occlusion, -- 943
				worldDt, -- 944
				self.groundArt, -- 945
				self.fgDraw, -- 946
				self.worldOverlayDraw -- 947
			) -- 947
		end -- 947
		local propsHandled = false -- 952
		do -- 952
			i = 0 -- 953
			while i < #self.plugins do -- 953
				local pl = self.plugins[i + 1] -- 954
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 955
					propsHandled = true -- 956
				end -- 956
				i = i + 1 -- 953
			end -- 953
		end -- 953
		if not propsHandled then -- 959
			self.props:drawAll( -- 960
				self.fgDraw, -- 960
				self.fgGlow, -- 960
				self.worldArt, -- 960
				p, -- 960
				self.cam, -- 960
				self.time, -- 960
				self.occlusion, -- 960
				worldDt, -- 960
				self.groundArt -- 960
			) -- 960
		end -- 960
		if view.visualMode == "pixel" then -- 962
			self.escortWorld:drawWorldSetpieces( -- 963
				self.fgDraw, -- 963
				self.fgGlow, -- 963
				self.worldArt, -- 963
				p, -- 963
				view, -- 963
				self.cam, -- 963
				self.time -- 963
			) -- 963
			self.sceneFx:drawWorldFx( -- 964
				self.fgDraw, -- 964
				self.fgGlow, -- 964
				self.worldArt, -- 964
				p, -- 964
				self.cam -- 964
			) -- 964
		end -- 964
		if view.visualMode ~= "museum" then -- 968
			local pose -- 969
			for ____, pl in ipairs(self.plugins) do -- 970
				if pl.drawPartyPose ~= nil then -- 971
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 972
					if pose ~= nil then -- 973
						break -- 973
					end -- 973
				end -- 973
			end -- 973
			self.actors:drawAll( -- 976
				self.worldOverlayDraw, -- 976
				self.fgGlow, -- 976
				self.worldArt, -- 976
				p, -- 976
				self.cam, -- 976
				pose -- 976
			) -- 976
		end -- 976
		do -- 976
			i = 0 -- 978
			while i < #self.plugins do -- 978
				local pl = self.plugins[i + 1] -- 979
				if pl.drawActorsOverlay ~= nil then -- 980
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 981
				end -- 981
				i = i + 1 -- 978
			end -- 978
		end -- 978
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 984
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 987
		if view.visualMode == "pixel" then -- 990
			self.worldFacade:drawInteriorCutaways( -- 991
				self.worldOverlayDraw, -- 991
				self.worldArt, -- 991
				p, -- 991
				self.cam, -- 991
				worldDt -- 991
			) -- 991
			self.stage:drawForegroundFraming( -- 992
				self.worldOverlayDraw, -- 992
				w, -- 992
				h, -- 992
				p, -- 992
				self.cam -- 992
			) -- 992
			self.escortWorld:drawForegroundFraming( -- 993
				self.worldOverlayDraw, -- 993
				self.fgGlow, -- 993
				self.worldArt, -- 993
				p, -- 993
				self.cam, -- 993
				self.time -- 993
			) -- 993
			self.sceneFx:drawForegroundWeather( -- 994
				self.fgGlow, -- 994
				p, -- 994
				self.cam, -- 994
				w, -- 994
				h -- 994
			) -- 994
		end -- 994
	end -- 994
	self.atmosphereGrade:update( -- 997
		worldDt, -- 997
		p, -- 997
		view, -- 997
		use3D, -- 997
		camCue -- 997
	) -- 997
	self.atmosphereGrade:drawOverlay( -- 998
		self.worldOverlayDraw, -- 998
		self.fgGlow, -- 998
		p, -- 998
		view, -- 998
		w, -- 998
		h, -- 998
		use3D, -- 998
		camCue -- 998
	) -- 998
	self.vfx:drawScreenVfx( -- 999
		self.fgGlow, -- 999
		w, -- 999
		h, -- 999
		p.room.key, -- 999
		not use3D and view.visualMode ~= "pixel" -- 999
	) -- 999
	local action = {type = "none"} -- 1002
	if p.paused then -- 1003
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1004
		action = self.menus:updateAndDrawPause( -- 1008
			safeDt, -- 1009
			input, -- 1010
			self.uiDraw, -- 1011
			self.uiInkDraw, -- 1012
			self.uiArt, -- 1013
			self.uiGlow, -- 1014
			self.texts, -- 1015
			uiW, -- 1016
			uiH, -- 1017
			uiScale, -- 1018
			view.assistHintsEnabled, -- 1019
			function() -- 1020
				local next = self.contract:toggleAssistHints() -- 1021
				input.settings.assistHints = next -- 1022
				saveControlSettings(input.settings) -- 1023
			end, -- 1020
			self.stageVp.safeUi, -- 1025
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1026
			view.roguelike.active, -- 1027
			function() -- 1028
				self.roguelikeUi:openLedger() -- 1029
			end, -- 1028
			canSaveCurrent, -- 1031
			p.room.key == "tutorial" -- 1032
		) -- 1032
	else -- 1032
		local cutsceneHandled = false -- 1036
		do -- 1036
			i = 0 -- 1037
			while i < #self.plugins do -- 1037
				local pl = self.plugins[i + 1] -- 1038
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1039
					self.uiDraw, -- 1040
					self.uiInkDraw, -- 1040
					self.uiArt, -- 1040
					self.uiGlow, -- 1040
					ctx -- 1040
				) then -- 1040
					cutsceneHandled = true -- 1041
				end -- 1041
				i = i + 1 -- 1037
			end -- 1037
		end -- 1037
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1045
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1046
		if storyDlgActive and input.uiPressed then -- 1047
			p:advanceStoryDialog() -- 1048
			input.uiPressed = false -- 1049
			input.fire.pressed = false -- 1050
		end -- 1050
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1052
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1053
		if not cutsceneHandled and not roguelikeModal then -- 1054
			local ____touchOverlayVisible_21 -- 1055
			if touchOverlayVisible then -- 1055
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1055
			else -- 1055
				____touchOverlayVisible_21 = 0 -- 1055
			end -- 1055
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1055
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1056
			local ____useHudPtr_22 -- 1057
			if useHudPtr then -- 1057
				____useHudPtr_22 = input.uiInside -- 1057
			else -- 1057
				____useHudPtr_22 = input.inside -- 1057
			end -- 1057
			local hudPtrInside = ____useHudPtr_22 -- 1057
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1058
			if not storyDlgActive then -- 1059
				self.hud:draw( -- 1060
					self.uiDraw, -- 1061
					self.uiInkDraw, -- 1062
					self.uiArt, -- 1063
					self.uiGlow, -- 1064
					self.texts, -- 1065
					p, -- 1066
					self.cam, -- 1067
					self.vfx, -- 1068
					self.narrative.letterbox, -- 1069
					uiScale, -- 1070
					view.assistHintsEnabled, -- 1071
					true, -- 1072
					input.inputMode, -- 1073
					input.gamepadLayout, -- 1074
					self.stageVp.safeUi, -- 1075
					input.retryHoldProgress, -- 1076
					touchOverlayVisible, -- 1077
					hudPtr, -- 1078
					hudPtrInside, -- 1079
					touchPauseAvoidUi -- 1080
				) -- 1080
			end -- 1080
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1083
				local wpAlpha = math.max( -- 1089
					0, -- 1089
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1089
				) -- 1089
				self.waypoints:draw( -- 1090
					safeDt, -- 1091
					self.uiDraw, -- 1092
					self.uiInkDraw, -- 1093
					self.uiArt, -- 1094
					self.uiGlow, -- 1095
					self.texts, -- 1096
					p, -- 1097
					self.cam, -- 1098
					guideState.waypoints, -- 1099
					uiW, -- 1100
					uiH, -- 1101
					uiScale, -- 1102
					input.inputMode, -- 1103
					self.stageVp.safeUi, -- 1104
					touchOverlayVisible, -- 1105
					self.hud:hasActiveWorldPrompt(), -- 1106
					wpAlpha -- 1107
				) -- 1107
			end -- 1107
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1110
			local savedBannerT = self.narrative.bannerT -- 1111
			if suppressBanner then -- 1112
				self.narrative.bannerT = 0 -- 1113
			end -- 1113
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1115
			self.narrative:draw( -- 1116
				self.uiDraw, -- 1117
				self.uiInkDraw, -- 1118
				self.uiGlow, -- 1119
				self.uiArt, -- 1120
				self.texts, -- 1121
				p, -- 1122
				uiW, -- 1123
				uiH, -- 1124
				view.assistHintsEnabled, -- 1125
				input.inputMode, -- 1126
				input.gamepadLayout, -- 1127
				self.stageVp.safeUi, -- 1128
				self.cam, -- 1129
				uiScale, -- 1130
				self.hud:getInteractPromptHit() ~= nil, -- 1131
				use3D, -- 1132
				hasRouteTrackTop, -- 1133
				guideState -- 1134
			) -- 1134
			if suppressBanner then -- 1136
				self.narrative.bannerT = savedBannerT -- 1137
			end -- 1137
		elseif cutsceneHandled then -- 1139
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1141
				self.waypoints:draw( -- 1142
					safeDt, -- 1143
					self.uiDraw, -- 1144
					self.uiInkDraw, -- 1145
					self.uiArt, -- 1146
					self.uiGlow, -- 1147
					self.texts, -- 1148
					p, -- 1149
					self.cam, -- 1150
					guideState.waypoints, -- 1151
					uiW, -- 1152
					uiH, -- 1153
					uiScale, -- 1154
					input.inputMode, -- 1155
					self.stageVp.safeUi, -- 1156
					touchOverlayVisible, -- 1157
					false, -- 1158
					0.96 -- 1159
				) -- 1159
				self.narrative:drawPrologueEscapeGuide( -- 1161
					self.uiDraw, -- 1162
					self.uiInkDraw, -- 1163
					self.uiGlow, -- 1164
					self.uiArt, -- 1165
					self.texts, -- 1166
					p, -- 1167
					uiW, -- 1168
					uiH, -- 1169
					input.inputMode, -- 1170
					input.gamepadLayout, -- 1171
					self.stageVp.safeUi, -- 1172
					guideState -- 1173
				) -- 1173
			end -- 1173
			self.narrative:drawCutsceneDialogue( -- 1177
				self.uiDraw, -- 1178
				self.uiInkDraw, -- 1179
				self.uiArt, -- 1180
				self.texts, -- 1181
				p, -- 1182
				uiW, -- 1183
				uiH, -- 1184
				self.stageVp.safeUi, -- 1185
				self.uiGlow -- 1186
			) -- 1186
		end -- 1186
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1190
		do -- 1190
			i = 0 -- 1191
			while i < #self.plugins do -- 1191
				local pl = self.plugins[i + 1] -- 1192
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1193
					self.uiDraw, -- 1194
					self.uiInkDraw, -- 1194
					self.uiArt, -- 1194
					self.uiGlow, -- 1194
					ctx -- 1194
				) then -- 1194
					suppressReticle = true -- 1195
				end -- 1195
				i = i + 1 -- 1191
			end -- 1191
		end -- 1191
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1198
			self.uiDraw, -- 1199
			self.uiInkDraw, -- 1199
			self.uiArt, -- 1199
			self.uiGlow, -- 1199
			ctx -- 1199
		) then -- 1199
			suppressReticle = true -- 1200
		end -- 1200
		local ____temp_26 = not suppressReticle -- 1202
		if ____temp_26 then -- 1202
			local ____temp_25 = p.room.key == "tutorial" -- 1202
			if ____temp_25 then -- 1202
				local ____opt_23 = p.tutorialGuide -- 1202
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1202
			end -- 1202
			____temp_26 = not ____temp_25 -- 1202
		end -- 1202
		if ____temp_26 then -- 1202
			self.hud:drawReticleOverlay( -- 1203
				self.uiInkDraw, -- 1204
				self.uiArt, -- 1205
				self.uiGlow, -- 1206
				p, -- 1207
				self.cam, -- 1208
				self.vfx, -- 1209
				self.narrative.letterbox, -- 1210
				uiScale, -- 1211
				input:isTouchMode() -- 1212
			) -- 1212
		end -- 1212
		if p.room.key == "tutorial" then -- 1217
			action = self:drawTutorialStageUi( -- 1218
				p, -- 1218
				input, -- 1218
				uiW, -- 1218
				uiH, -- 1218
				uiScale, -- 1218
				touchOverlayVisible -- 1218
			) -- 1218
		else -- 1218
			self:updateAndDrawJitTip( -- 1221
				p, -- 1222
				input, -- 1223
				uiDt, -- 1224
				uiW, -- 1225
				uiH, -- 1226
				uiScale, -- 1227
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1228
			) -- 1228
		end -- 1228
		if view.isRehearsal then -- 1233
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1234
			drawSilkVeil( -- 1235
				self.uiDraw, -- 1235
				self.uiArt, -- 1235
				"rehearsal_tag_veil", -- 1235
				uiW * 0.5, -- 1235
				uiH - 22 - self.stageVp.safeUi.top, -- 1235
				168, -- 1235
				26, -- 1235
				PALETTE.inkWarm, -- 1235
				0.74, -- 1235
				8 -- 1235
			) -- 1235
			self.texts:put( -- 1236
				"xs", -- 1236
				badgeText, -- 1236
				uiW * 0.5, -- 1236
				uiH - 22 - self.stageVp.safeUi.top, -- 1236
				toColor(PALETTE.amberCore), -- 1236
				0.5, -- 1236
				0.5, -- 1236
				"Center", -- 1236
				1.2, -- 1236
				0.92, -- 1236
				0.08 -- 1236
			) -- 1236
		end -- 1236
	end -- 1236
	self:drawToast(uiW) -- 1240
	self:finishFrame() -- 1241
	return action -- 1242
end -- 738
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1246
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1254
	local ____useUiPtr_27 -- 1255
	if useUiPtr then -- 1255
		____useUiPtr_27 = input.uiInside -- 1255
	else -- 1255
		____useUiPtr_27 = input.inside -- 1255
	end -- 1255
	local ptrInside = ____useUiPtr_27 -- 1255
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1256
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1257
	local ____opt_28 = p.tutorialGuide -- 1260
	if (____opt_28 and ____opt_28.completed) == true then -- 1260
		local dlgW = math.min(580, uiW - 96) -- 1261
		local dlgH = 264 -- 1262
		local dlgX = (uiW - dlgW) * 0.5 -- 1263
		local dlgY = (uiH - dlgH) * 0.5 -- 1264
		local btnW = 204 -- 1265
		local btnH = 42 -- 1266
		local btnGap = 28 -- 1267
		local btnY = dlgY + 34 -- 1268
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1269
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1270
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1271
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1272
		if input.navLeft or input.navPrevTab then -- 1274
			self.tutorialDoneSel = 0 -- 1275
		elseif input.navRight or input.navNextTab then -- 1276
			self.tutorialDoneSel = 1 -- 1277
		elseif hit0 then -- 1278
			self.tutorialDoneSel = 0 -- 1279
		elseif hit1 then -- 1280
			self.tutorialDoneSel = 1 -- 1281
		end -- 1281
		self.uiDraw:drawRect( -- 1284
			Rect(0, 0, uiW, uiH), -- 1284
			Color(7, 10, 16, 178) -- 1284
		) -- 1284
		self.uiDraw:drawRect( -- 1285
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1285
			Color(14, 18, 28, 246) -- 1285
		) -- 1285
		drawFiligreeCorners( -- 1286
			self.uiInkDraw, -- 1286
			self.uiArt, -- 1286
			"tut_done_frame", -- 1286
			dlgX, -- 1286
			dlgY, -- 1286
			dlgW, -- 1286
			dlgH, -- 1286
			PALETTE.amberCore, -- 1286
			0.88, -- 1286
			28, -- 1286
			true, -- 1286
			5 -- 1286
		) -- 1286
		self.texts:put( -- 1287
			"lg", -- 1287
			"初演成器 · 准备启程", -- 1287
			uiW * 0.5, -- 1287
			dlgY + dlgH - 42, -- 1287
			toColor(PALETTE.textBright), -- 1287
			0.5, -- 1287
			0.5, -- 1287
			"Center", -- 1287
			3, -- 1287
			0.98, -- 1287
			0.1 -- 1287
		) -- 1287
		drawHairline( -- 1288
			self.uiInkDraw, -- 1288
			self.uiArt, -- 1288
			"tut_done_div", -- 1288
			uiW * 0.5, -- 1288
			dlgY + dlgH - 70, -- 1288
			dlgW - 88, -- 1288
			PALETTE.silkDim, -- 1288
			0.58, -- 1288
			true, -- 1288
			4 -- 1288
		) -- 1288
		self.texts:put( -- 1289
			"sm", -- 1289
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1289
			uiW * 0.5, -- 1289
			dlgY + dlgH - 106, -- 1289
			toColor(PALETTE.amberCore), -- 1289
			0.5, -- 1289
			0.5, -- 1289
			"Center", -- 1289
			0.8, -- 1289
			0.96, -- 1289
			0.08 -- 1289
		) -- 1289
		self.texts:put( -- 1290
			"xs", -- 1290
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1290
			uiW * 0.5, -- 1290
			dlgY + dlgH - 134, -- 1290
			toColor(PALETTE.textMid), -- 1290
			0.5, -- 1290
			0.5, -- 1290
			"Center", -- 1290
			0.4, -- 1290
			0.9, -- 1290
			0.08 -- 1290
		) -- 1290
		local function drawBtn(box, label, selected, primary) -- 1292
			if selected and primary then -- 1293
				fillRadialGlow( -- 1294
					self.uiGlow, -- 1294
					box.x + box.width * 0.5, -- 1294
					box.y + box.height * 0.5, -- 1294
					box.width * 0.55, -- 1294
					28, -- 1294
					toColor(PALETTE.rouge, 54), -- 1294
					Color(182, 58, 56, 0), -- 1294
					12 -- 1294
				) -- 1294
			end -- 1294
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1296
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1299
			self.uiInkDraw:drawRect( -- 1300
				box, -- 1300
				fill, -- 1300
				selected and 1.3 or 0.9, -- 1300
				toColor(bd, selected and 238 or 145) -- 1300
			) -- 1300
			self.texts:put( -- 1301
				"sm", -- 1301
				label, -- 1301
				box.x + box.width * 0.5, -- 1301
				box.y + box.height * 0.5, -- 1301
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1301
				0.5, -- 1301
				0.5, -- 1301
				"Center", -- 1301
				1.4, -- 1301
				selected and 1 or 0.86, -- 1301
				0.08 -- 1301
			) -- 1301
		end -- 1292
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1303
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1304
		if input.navBack or input.uiRightPressed then -- 1306
			self:playMenuUiSound("back") -- 1307
			return {type = "toTitle"} -- 1308
		end -- 1308
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1310
			input.fire.pressed = false -- 1311
			input.uiPressed = false -- 1312
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1313
			self:playMenuUiSound(goStart and "start" or "back") -- 1314
			return {type = goStart and "start" or "toTitle"} -- 1315
		end -- 1315
		return {type = "none"} -- 1317
	end -- 1317
	local safe = self.stageVp.safeUi -- 1321
	local btnW = 78 -- 1322
	local btnH = 26 -- 1323
	local gap = 8 -- 1324
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1325
	local rightEdge = uiW - 32 - safe.right -- 1326
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1327
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1328
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1329
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1330
	self.uiDraw:drawRect( -- 1332
		resetBox, -- 1332
		Color(14, 18, 28, resetHover and 228 or 178), -- 1332
		0.9, -- 1332
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1332
	) -- 1332
	self.texts:put( -- 1333
		"xs", -- 1333
		"重练本节", -- 1333
		resetBox.x + btnW * 0.5, -- 1333
		topY, -- 1333
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1333
		0.5, -- 1333
		0.5, -- 1333
		"Center", -- 1333
		0.4, -- 1333
		0.94, -- 1333
		0.08 -- 1333
	) -- 1333
	self.uiDraw:drawRect( -- 1335
		skipBox, -- 1335
		Color(24, 18, 22, skipHover and 232 or 184), -- 1335
		0.9, -- 1335
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1335
	) -- 1335
	self.texts:put( -- 1336
		"xs", -- 1336
		"跳过本节", -- 1336
		skipBox.x + btnW * 0.5, -- 1336
		topY, -- 1336
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1336
		0.5, -- 1336
		0.5, -- 1336
		"Center", -- 1336
		0.4, -- 1336
		0.96, -- 1336
		0.08 -- 1336
	) -- 1336
	if clicked and resetHover then -- 1338
		input.fire.pressed = false -- 1339
		input.fire.held = false -- 1340
		input.uiPressed = false -- 1341
		self:playMenuUiSound("toggle") -- 1342
		return {type = "tutorialResetStep"} -- 1343
	end -- 1343
	if clicked and skipHover then -- 1345
		input.fire.pressed = false -- 1346
		input.fire.held = false -- 1347
		input.uiPressed = false -- 1348
		self:playMenuUiSound("confirm") -- 1349
		return {type = "tutorialSkipStep"} -- 1350
	end -- 1350
	return {type = "none"} -- 1352
end -- 1246
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1356
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1366
		input.settings.reloadTipSeen = true -- 1367
		saveControlSettings(input.settings) -- 1368
		if self.jitTip.activeKind == "reload" then -- 1369
			self.jitTip:dismiss() -- 1370
		end -- 1370
	end -- 1370
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1373
		input.settings.craftTipSeen = true -- 1374
		saveControlSettings(input.settings) -- 1375
		if self.jitTip.activeKind == "craft" then -- 1376
			self.jitTip:dismiss() -- 1377
		end -- 1377
	end -- 1377
	if not input.settings.assistHints then -- 1381
		self.jitTip:dismiss() -- 1382
		return -- 1383
	end -- 1383
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1385
		return -- 1387
	end -- 1387
	if self.jitTip.activeKind == nil then -- 1390
		local ____opt_30 = p.room.campaign -- 1391
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1391
			self.jitTip:show("reload") -- 1392
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1393
			self.jitTip:show("craft") -- 1394
		end -- 1394
	end -- 1394
	local kind = self.jitTip.activeKind -- 1398
	if kind == nil then -- 1399
		return -- 1399
	end -- 1399
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1401
	local ____useUiPtr_32 -- 1402
	if useUiPtr then -- 1402
		____useUiPtr_32 = input.uiInside -- 1402
	else -- 1402
		____useUiPtr_32 = input.inside -- 1402
	end -- 1402
	local ptrInside = ____useUiPtr_32 -- 1402
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1403
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1404
	local res = self.jitTip:updateAndDraw( -- 1406
		{ -- 1407
			dt = uiDt, -- 1408
			inside = ptrInside, -- 1409
			pointer = ptr, -- 1410
			click = clicked, -- 1411
			mode = input.inputMode, -- 1412
			layout = input.settings.gamepadLayout, -- 1413
			safe = self.stageVp.safeUi -- 1414
		}, -- 1414
		self.uiDraw, -- 1416
		self.uiInkDraw, -- 1417
		self.uiArt, -- 1418
		self.uiGlow, -- 1419
		self.texts, -- 1420
		uiW, -- 1421
		uiH, -- 1422
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1423
	) -- 1423
	if res == "dismissed" then -- 1426
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1427
			input.settings.reloadTipSeen = true -- 1428
			saveControlSettings(input.settings) -- 1429
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1430
			input.settings.craftTipSeen = true -- 1431
			saveControlSettings(input.settings) -- 1432
		end -- 1432
		if clicked then -- 1434
			input.fire.pressed = false -- 1435
			input.uiPressed = false -- 1436
		end -- 1436
	elseif res == "consumed" and clicked then -- 1438
		input.fire.pressed = false -- 1439
		input.uiPressed = false -- 1440
	end -- 1440
end -- 1356
return ____exports -- 1356
