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
function WatchFrontend.prototype.____constructor(self, parent) -- 120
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
	self.saveWarningText = "" -- 114
	self.tutorialDoneSel = 0 -- 115
	self.outsideMemory3dTimer = -1 -- 117
	self.outsideMemory3dDone = false -- 118
	self.layerRoot = Node() -- 121
	self.layerRoot.order = 5 -- 122
	self.layerRoot:addTo(parent) -- 123
	self.stageMatte = DrawNode() -- 124
	self.stageMatte.order = 50 -- 125
	self.stageMatte:addTo(parent) -- 126
	ensureSecondHalfAssetsRegistered() -- 127
	ensureDarkPixelAssetsRegistered() -- 128
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 129
	self.layerRoot:onCleanup(function() -- 130
		self.atmosphereGrade:clearPostEffect() -- 131
	end) -- 130
	self.audio:attachHost(self.layerRoot) -- 134
	self.audio:prewarmUiAudio() -- 135
	self.menus.onUiSound = function(____, kind) -- 136
		self:playMenuUiSound(kind) -- 137
	end -- 136
	self.menus.onAudioSettingsChanged = function(____, inp) -- 139
		self.audio:applyUserVolumes(inp.settings) -- 140
	end -- 139
	self.menus.onAssistSettingsChanged = function(____, inp) -- 142
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 143
	end -- 142
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 145
		if rowId == "modeLock" then -- 145
			if inp:isModeLocked() then -- 145
				self:showToast( -- 148
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 148
					2.2 -- 148
				) -- 148
			else -- 148
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 150
			end -- 150
		elseif rowId == "modeSelect" then -- 150
			self:showToast( -- 153
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 153
				2.4 -- 153
			) -- 153
		end -- 153
	end -- 145
	local additive = BlendFunc("SrcAlpha", "One") -- 157
	self.bgDraw = DrawNode() -- 159
	self.bgDraw.order = 10 -- 160
	self.bgDraw:addTo(self.layerRoot) -- 161
	self.escortTowerDraw = DrawNode() -- 164
	self.escortTowerDraw.order = 13 -- 165
	self.escortTowerDraw:addTo(self.layerRoot) -- 166
	self.bgGlow = DrawNode() -- 168
	self.bgGlow.order = 15 -- 169
	self.bgGlow.blendFunc = additive -- 170
	self.bgGlow:addTo(self.layerRoot) -- 171
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 173
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 174
	self.groundDraw = DrawNode() -- 176
	self.groundDraw.order = 20 -- 177
	self.groundDraw:addTo(self.layerRoot) -- 178
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 179
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 180
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 181
	self.worldOverlayDraw = DrawNode() -- 182
	self.worldOverlayDraw.order = 33 -- 183
	self.worldOverlayDraw:addTo(self.layerRoot) -- 184
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 185
	self.fgDraw = DrawNode() -- 187
	self.fgDraw.order = 30 -- 188
	self.fgDraw:addTo(self.layerRoot) -- 189
	self.fgGlow = DrawNode() -- 191
	self.fgGlow.order = 35 -- 192
	self.fgGlow.blendFunc = additive -- 193
	self.fgGlow:addTo(self.layerRoot) -- 194
	self.uiLayer = Node() -- 196
	self.uiLayer.order = 40 -- 197
	self.uiLayer:addTo(self.layerRoot) -- 198
	self.uiDraw = DrawNode() -- 200
	self.uiDraw.order = 0 -- 201
	self.uiDraw:addTo(self.uiLayer) -- 202
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 204
	self.uiInkDraw = DrawNode() -- 206
	self.uiInkDraw.order = 4 -- 207
	self.uiInkDraw:addTo(self.uiLayer) -- 208
	self.uiGlow = DrawNode() -- 210
	self.uiGlow.order = 6 -- 211
	self.uiGlow.blendFunc = additive -- 212
	self.uiGlow:addTo(self.uiLayer) -- 213
	self.uiMask = DrawNode() -- 215
	self.uiMask.order = 8 -- 216
	self.uiMask:addTo(self.uiLayer) -- 217
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 219
	self.roguelikeUi = __TS__New( -- 223
		RoguelikeUiPlugin, -- 223
		self.contract, -- 224
		function() return self.hud.talentSelected end, -- 225
		function(idx) -- 226
			self.hud.talentSelected = idx -- 227
		end -- 226
	) -- 226
	self.hud.roguelikeUiHandled = true -- 230
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 231
		w, -- 232
		h, -- 232
		count, -- 232
		touchMode, -- 232
		safeTop -- 232
	) end -- 232
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 246
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 247
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 248
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 249
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 250
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 251
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 252
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 253
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 254
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 255
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 256
end -- 120
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 260
	local i = 0 -- 261
	do -- 261
		i = 0 -- 262
		while i < #self.plugins do -- 262
			if self.plugins[i + 1].id == plugin.id then -- 262
				self.plugins[i + 1] = plugin -- 264
				self:syncRuntimeHooks() -- 265
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 265
					plugin:onBindPlay( -- 267
						self.boundPlay, -- 267
						self.contract:peekSnapshot(self.boundPlay) -- 267
					) -- 267
				end -- 267
				return -- 269
			end -- 269
			i = i + 1 -- 262
		end -- 262
	end -- 262
	local ____self_plugins_0 = self.plugins -- 262
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 272
	self:syncRuntimeHooks() -- 273
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 273
		plugin:onBindPlay( -- 275
			self.boundPlay, -- 275
			self.contract:peekSnapshot(self.boundPlay) -- 275
		) -- 275
	end -- 275
end -- 260
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 280
	local w = 0 -- 281
	local i = 0 -- 282
	do -- 282
		i = 0 -- 283
		while i < #self.plugins do -- 283
			if self.plugins[i + 1].id ~= id then -- 283
				self.plugins[w + 1] = self.plugins[i + 1] -- 285
				w = w + 1 -- 286
			end -- 286
			i = i + 1 -- 283
		end -- 283
	end -- 283
	__TS__ArraySetLength(self.plugins, w) -- 283
	self:syncRuntimeHooks() -- 290
end -- 280
function WatchFrontend.prototype.getPlugin(self, id) -- 294
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 294
		return self.roguelikeUi -- 296
	end -- 296
	local i = 0 -- 298
	do -- 298
		i = 0 -- 299
		while i < #self.plugins do -- 299
			if self.plugins[i + 1].id == id then -- 299
				return self.plugins[i + 1] -- 301
			end -- 301
			i = i + 1 -- 299
		end -- 299
	end -- 299
	return nil -- 304
end -- 294
function WatchFrontend.prototype.getPlugins(self) -- 307
	return self.plugins -- 308
end -- 307
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 312
	local pl = self:getPlugin("fe-02-reload-wheel") -- 313
	if pl == nil or pl.getState == nil then -- 313
		return nil -- 315
	end -- 315
	local st = pl:getState() -- 317
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 318
end -- 312
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 321
	local pl = self:getPlugin("fe-02-craft-bench") -- 322
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 323
end -- 321
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 326
	local pl = self:getPlugin("fe-02-craft-bench") -- 327
	local ____temp_1 -- 328
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 328
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 328
	else -- 328
		____temp_1 = false -- 328
	end -- 328
	return ____temp_1 -- 328
end -- 326
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 331
	local pl = self:getPlugin("fe-02-craft-bench") -- 332
	local ____temp_2 -- 333
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 333
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 333
	else -- 333
		____temp_2 = false -- 333
	end -- 333
	return ____temp_2 -- 333
end -- 331
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 341
	local g = _G -- 342
	local ____temp_3 -- 343
	if g.package ~= nil then -- 343
		____temp_3 = g.package.loaded -- 343
	else -- 343
		____temp_3 = nil -- 343
	end -- 343
	local loaded = ____temp_3 -- 343
	if loaded == nil then -- 343
		return -- 345
	end -- 345
	local rawFe = loaded["watch.fe"] -- 347
	if rawFe ~= nil and type(rawFe) == "table" then -- 347
		local watchFe = rawFe -- 349
		if watchFe.contract ~= self.contract then -- 349
			watchFe.contract = self.contract -- 351
			watchFe.audio = self.audio -- 352
			watchFe.soundscape = self.soundscape -- 353
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 354
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 355
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 356
		end -- 356
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 358
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 359
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 360
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 361
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 362
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 363
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 364
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 365
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 366
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 367
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 368
		watchFe.roguelikeUi = self.roguelikeUi -- 369
	end -- 369
end -- 341
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 373
	local scale = math.max( -- 374
		0.25, -- 374
		math.min(w / 1280, h / 720) -- 374
	) -- 374
	self.uiLayer.scaleX = scale -- 375
	self.uiLayer.scaleY = scale -- 376
	return scale -- 377
end -- 373
function WatchFrontend.prototype.setVisible(self, v) -- 381
	self.layerRoot.visible = v -- 382
	self.stageMatte.visible = v -- 383
	if not v then -- 383
		self.xiaoman3d:hide() -- 385
		self.cam.projection = nil -- 386
		self.texts:hideAll() -- 387
	end -- 387
end -- 381
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 392
	self:syncRuntimeHooks() -- 393
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 394
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 395
	self.boundPlay = p -- 396
	p.useEscortDeathSummary = true -- 397
	p:openTalentDraft() -- 398
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 399
	self.xiaoman3d:hide() -- 400
	self.cam.projection = nil -- 401
	self.cam:snap(p, w, h) -- 402
	self.adapter:reset(p) -- 403
	self.contract:resetForRoom(p) -- 404
	self.audio:stopRoomTransient() -- 405
	self.soundscape:resetForRoom(p) -- 406
	self.actors:reset(p) -- 407
	self.sceneFx:reset(p.room.key) -- 408
	self.atmosphereGrade:reset() -- 409
	self.outsideMemory3dTimer = -1 -- 410
	self.outsideMemory3dDone = false -- 411
	self.occlusion:reset() -- 412
	self.vfx:reset() -- 413
	self.hud:reset(p) -- 414
	self.waypoints:reset() -- 415
	self.jitTip:dismiss() -- 416
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 417
	local initView = self.contract:peekSnapshot(p) -- 419
	if #self.plugins > 0 then -- 419
		local i = 0 -- 421
		do -- 421
			i = 0 -- 422
			while i < #self.plugins do -- 422
				local pl = self.plugins[i + 1] -- 423
				if pl.onBindPlay ~= nil then -- 423
					pl:onBindPlay(p, initView) -- 425
				end -- 425
				i = i + 1 -- 422
			end -- 422
		end -- 422
	end -- 422
	self.roguelikeUi:onBindPlay(p, initView) -- 429
end -- 392
function WatchFrontend.prototype.clearAll(self) -- 432
	self.bgDraw:clear() -- 433
	self.escortTowerDraw:clear() -- 434
	self.bgGlow:clear() -- 435
	self.groundDraw:clear() -- 436
	self.fgDraw:clear() -- 437
	self.worldOverlayDraw:clear() -- 438
	self.fgGlow:clear() -- 439
	self.uiDraw:clear() -- 440
	self.uiInkDraw:clear() -- 441
	self.uiGlow:clear() -- 442
	self.uiMask:clear() -- 443
	self.backdropArt:beginFrame() -- 444
	self.groundArt:beginFrame() -- 445
	self.dioramaBg:beginFrame() -- 446
	self.dioramaWorld:beginFrame() -- 447
	self.dioramaFg:beginFrame() -- 448
	self.worldArt:beginFrame() -- 449
	self.uiArt:beginFrame() -- 450
	self.texts:beginFrame() -- 451
end -- 432
function WatchFrontend.prototype.finishFrame(self) -- 454
	self.backdropArt:endFrame() -- 455
	self.groundArt:endFrame() -- 456
	self.dioramaBg:endFrame() -- 457
	self.dioramaWorld:endFrame() -- 458
	self.dioramaFg:endFrame() -- 459
	self.worldArt:endFrame() -- 460
	self.uiArt:endFrame() -- 461
	self.texts:endFrame() -- 462
end -- 454
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 466
	self.stageVp = vp -- 467
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 468
	self:drawStageMatte(vp) -- 469
end -- 466
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 473
	self.stageMatte:clear() -- 474
	local sx = vp.stageX -- 475
	local sy = vp.stageY -- 476
	local sw = vp.stageW -- 477
	local sh = vp.stageH -- 478
	local rightX = sx + sw -- 479
	local topY = sy + sh -- 480
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 480
		return -- 482
	end -- 482
	local ink = toColor(PALETTE.inkVoid, 255) -- 484
	local line = toColor(PALETTE.silkDim, 92) -- 485
	if sx > 0 then -- 485
		self.stageMatte:drawRect( -- 487
			Rect(0, 0, sx, vp.fullH), -- 487
			ink -- 487
		) -- 487
	end -- 487
	if rightX < vp.fullW then -- 487
		self.stageMatte:drawRect( -- 490
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 490
			ink -- 490
		) -- 490
	end -- 490
	if sy > 0 then -- 490
		self.stageMatte:drawRect( -- 493
			Rect(sx, 0, sw, sy), -- 493
			ink -- 493
		) -- 493
	end -- 493
	if topY < vp.fullH then -- 493
		self.stageMatte:drawRect( -- 496
			Rect(sx, topY, sw, vp.fullH - topY), -- 496
			ink -- 496
		) -- 496
	end -- 496
	if not vp.isPortrait then -- 496
		if sx > 0 or rightX < vp.fullW then -- 496
			self.stageMatte:drawSegment( -- 500
				Vec2(sx, sy), -- 500
				Vec2(sx, topY), -- 500
				1, -- 500
				line -- 500
			) -- 500
			self.stageMatte:drawSegment( -- 501
				Vec2(rightX, sy), -- 501
				Vec2(rightX, topY), -- 501
				1, -- 501
				line -- 501
			) -- 501
		end -- 501
		if sy > 0 or topY < vp.fullH then -- 501
			self.stageMatte:drawSegment( -- 504
				Vec2(sx, sy), -- 504
				Vec2(rightX, sy), -- 504
				1, -- 504
				line -- 504
			) -- 504
			self.stageMatte:drawSegment( -- 505
				Vec2(sx, topY), -- 505
				Vec2(rightX, topY), -- 505
				1, -- 505
				line -- 505
			) -- 505
		end -- 505
	end -- 505
end -- 473
function WatchFrontend.prototype.showToast(self, text, duration) -- 511
	if duration == nil then -- 511
		duration = 1.8 -- 511
	end -- 511
	self.toastText = text -- 512
	self.toastTimer = duration -- 513
end -- 511
function WatchFrontend.prototype.getToastText(self) -- 516
	return self.toastTimer > 0 and self.toastText or "" -- 517
end -- 516
function WatchFrontend.prototype.setSaveWarning(self, text) -- 521
	self.saveWarningText = text -- 522
end -- 521
function WatchFrontend.prototype.getSaveWarning(self) -- 525
	return self.saveWarningText -- 526
end -- 525
function WatchFrontend.prototype.drawSaveWarning(self, uiW) -- 529
	if self.saveWarningText == "" then -- 529
		return -- 531
	end -- 531
	local cx = uiW * 0.5 -- 533
	local cy = 128 + self.stageVp.safeUi.bottom * 0.6 -- 534
	local veilW = math.max( -- 535
		360, -- 535
		math.min( -- 535
			uiW - 80, -- 535
			visualTextWidth(self.saveWarningText, 16) + 88 -- 535
		) -- 535
	) -- 535
	drawSilkVeil( -- 536
		self.uiDraw, -- 536
		self.uiArt, -- 536
		"fe_save_warn_veil", -- 536
		cx, -- 536
		cy, -- 536
		veilW, -- 536
		34, -- 536
		PALETTE.inkWarm, -- 536
		0.88, -- 536
		8 -- 536
	) -- 536
	self.texts:put( -- 537
		"xs", -- 537
		self.saveWarningText, -- 537
		cx, -- 537
		cy, -- 537
		toColor(PALETTE.rouge), -- 537
		0.5, -- 537
		0.5, -- 537
		"Center", -- 537
		1.2, -- 537
		0.96, -- 537
		0.08 -- 537
	) -- 537
end -- 529
function WatchFrontend.prototype.drawToast(self, uiW) -- 540
	self:drawSaveWarning(uiW) -- 541
	if self.toastTimer <= 0 or self.toastText == "" then -- 541
		return -- 543
	end -- 543
	local alpha = math.min(1, self.toastTimer * 2.4) -- 545
	local cx = uiW * 0.5 -- 546
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 547
	local veilW = math.max( -- 548
		340, -- 548
		math.min( -- 548
			uiW - 80, -- 548
			visualTextWidth(self.toastText, 18) + 84 -- 548
		) -- 548
	) -- 548
	drawSilkVeil( -- 549
		self.uiDraw, -- 549
		self.uiArt, -- 549
		"fe_toast_veil", -- 549
		cx, -- 549
		cy, -- 549
		veilW, -- 549
		40, -- 549
		PALETTE.inkWarm, -- 549
		0.88 * alpha, -- 549
		9 -- 549
	) -- 549
	self.texts:put( -- 550
		"sm", -- 550
		self.toastText, -- 550
		cx, -- 550
		cy, -- 550
		toColor(PALETTE.amberCore), -- 550
		0.5, -- 550
		0.5, -- 550
		"Center", -- 550
		1.4, -- 550
		0.96 * alpha, -- 550
		0.08 -- 550
	) -- 550
end -- 540
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 554
	local uiScale = math.max( -- 555
		0.25, -- 555
		math.min(w / 1280, h / 720) -- 555
	) -- 555
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 556
end -- 554
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 560
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 560
		return false -- 563
	end -- 563
	local useUiPtr = input.uiInside or input.uiPressed -- 565
	local ____useUiPtr_4 -- 566
	if useUiPtr then -- 566
		____useUiPtr_4 = input.uiInside -- 566
	else -- 566
		____useUiPtr_4 = input.inside -- 566
	end -- 566
	local inside = ____useUiPtr_4 -- 566
	local ____useUiPtr_5 -- 567
	if useUiPtr then -- 567
		____useUiPtr_5 = input.uiPressed -- 567
	else -- 567
		____useUiPtr_5 = input.fire.pressed -- 567
	end -- 567
	local pressed = ____useUiPtr_5 -- 567
	if not inside or not pressed then -- 567
		return false -- 569
	end -- 569
	local uiScale = math.max( -- 571
		0.25, -- 571
		math.min(w / 1280, h / 720) -- 571
	) -- 571
	local rawX = useUiPtr and input.uiX or input.mx -- 572
	local rawY = useUiPtr and input.uiY or input.my -- 573
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 574
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 575
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 576
	return rect.width > 0 and rect:containsPoint(pointer) -- 577
end -- 560
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 581
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 581
		return "none" -- 584
	end -- 584
	local hit = self.hud:getInteractPromptHit() -- 586
	if hit == nil then -- 586
		return "none" -- 588
	end -- 588
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 590
	local ____useUiPtr_6 -- 591
	if useUiPtr then -- 591
		____useUiPtr_6 = input.uiInside -- 591
	else -- 591
		____useUiPtr_6 = input.inside -- 591
	end -- 591
	local inside = ____useUiPtr_6 -- 591
	local ____useUiPtr_7 -- 592
	if useUiPtr then -- 592
		____useUiPtr_7 = input.uiPressed -- 592
	else -- 592
		____useUiPtr_7 = input.fire.pressed -- 592
	end -- 592
	local pressed = ____useUiPtr_7 -- 592
	local ____useUiPtr_8 -- 593
	if useUiPtr then -- 593
		____useUiPtr_8 = input.uiHeld -- 593
	else -- 593
		____useUiPtr_8 = input.fire.held -- 593
	end -- 593
	local held = ____useUiPtr_8 -- 593
	if not inside then -- 593
		return "none" -- 595
	end -- 595
	if hit.mode == "tap" and not pressed then -- 595
		return "none" -- 598
	end -- 598
	if hit.mode == "hold" and not held and not pressed then -- 598
		return "none" -- 601
	end -- 601
	local uiScale = math.max( -- 603
		0.25, -- 603
		math.min(w / 1280, h / 720) -- 603
	) -- 603
	local rawX = useUiPtr and input.uiX or input.mx -- 604
	local rawY = useUiPtr and input.uiY or input.my -- 605
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 606
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 607
end -- 581
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 610
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 611
end -- 610
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 615
	local offers = p:getStoryTalentOffers() -- 616
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 616
		return {} -- 618
	end -- 618
	local uiScale = math.max( -- 620
		0.25, -- 620
		math.min(w / 1280, h / 720) -- 620
	) -- 620
	return self.hud:talentCardRects( -- 621
		w / uiScale, -- 621
		h / uiScale, -- 621
		#offers, -- 621
		touchMode, -- 621
		self.stageVp.safeUi.top -- 621
	) -- 621
end -- 615
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 625
	if not p.escortFailed then -- 625
		return nil -- 627
	end -- 627
	local uiScale = math.max( -- 629
		0.25, -- 629
		math.min(w / 1280, h / 720) -- 629
	) -- 629
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 630
end -- 625
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 634
	if not p.escortFailed then -- 634
		return "" -- 636
	end -- 636
	if input.inputMode == "gamepad" and not input.uiPressed then -- 636
		return "" -- 639
	end -- 639
	local useUiPtr = input.uiInside or input.uiPressed -- 641
	local ____useUiPtr_9 -- 642
	if useUiPtr then -- 642
		____useUiPtr_9 = input.uiInside -- 642
	else -- 642
		____useUiPtr_9 = input.inside -- 642
	end -- 642
	local inside = ____useUiPtr_9 -- 642
	if not inside then -- 642
		return "" -- 644
	end -- 644
	local uiScale = math.max( -- 646
		0.25, -- 646
		math.min(w / 1280, h / 720) -- 646
	) -- 646
	local rawX = useUiPtr and input.uiX or input.mx -- 647
	local rawY = useUiPtr and input.uiY or input.my -- 648
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 649
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 650
	if btns.retry:containsPoint(pointer) then -- 650
		self.roguelikeUi.deathSelected = 0 -- 652
		return "retry" -- 653
	end -- 653
	if btns.title:containsPoint(pointer) then -- 653
		self.roguelikeUi.deathSelected = 1 -- 656
		return "title" -- 657
	end -- 657
	return "" -- 659
end -- 634
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 662
	if kind == "hover" then -- 662
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 664
	elseif kind == "confirm" then -- 664
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 666
	elseif kind == "back" then -- 666
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 668
	elseif kind == "start" then -- 668
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 670
	elseif kind == "pauseOpen" then -- 670
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 672
	elseif kind == "pauseClose" then -- 672
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 674
	elseif kind == "toggle" then -- 674
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 676
	end -- 676
end -- 662
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 681
	self:syncRuntimeHooks() -- 682
	local safeDt = math.min( -- 683
		0.05, -- 683
		math.max(0, dt) -- 683
	) -- 683
	self.time = self.time + safeDt -- 684
	if self.toastTimer > 0 then -- 684
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 686
	end -- 686
	if self.screen == "title" and self.boundPlay ~= nil then -- 686
		self.audio:stopRoomTransient() -- 689
		self.boundPlay = nil -- 690
	end -- 690
	self.audio:update(safeDt) -- 692
	self.audio:noteFrameHealth(false) -- 693
	self.xiaoman3d:hide() -- 694
	self.atmosphereGrade:clearPostEffect() -- 695
	self.cam.projection = nil -- 696
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 697
	self:setVisible(true) -- 698
	self:clearAll() -- 699
	local uiScale = self:resizeInterface(w, h) -- 700
	local act = self.menus:updateAndDrawScreen( -- 701
		dt, -- 702
		self.screen, -- 703
		input, -- 704
		self.stage, -- 705
		self.bgDraw, -- 706
		self.bgGlow, -- 707
		self.backdropArt, -- 708
		self.uiArt, -- 709
		self.uiDraw, -- 710
		self.uiInkDraw, -- 711
		self.uiGlow, -- 712
		self.texts, -- 713
		w, -- 714
		h, -- 715
		uiScale, -- 716
		self.stageVp.safeUi -- 717
	) -- 717
	if self.screen == "title" then -- 717
		self.sceneFx:drawTitleAtmosphere( -- 720
			self.bgGlow, -- 720
			self.fgGlow, -- 720
			self.backdropArt, -- 720
			self.worldArt, -- 720
			w, -- 720
			h, -- 720
			self.time -- 720
		) -- 720
	end -- 720
	self:drawToast(w / uiScale) -- 722
	self:finishFrame() -- 723
	return act -- 724
end -- 681
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 728
	local offers = p:getStoryTalentOffers() -- 729
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 729
		return false -- 731
	end -- 731
	if input.inputMode == "gamepad" and not input.uiPressed then -- 731
		return false -- 734
	end -- 734
	local useUiPtr = input.uiInside or input.uiPressed -- 736
	local ____useUiPtr_10 -- 737
	if useUiPtr then -- 737
		____useUiPtr_10 = input.uiInside -- 737
	else -- 737
		____useUiPtr_10 = input.inside -- 737
	end -- 737
	local inside = ____useUiPtr_10 -- 737
	if not inside then -- 737
		return false -- 739
	end -- 739
	local uiScale = math.max( -- 741
		0.25, -- 741
		math.min(w / 1280, h / 720) -- 741
	) -- 741
	local uiW = w / uiScale -- 742
	local uiH = h / uiScale -- 743
	local rawX = useUiPtr and input.uiX or input.mx -- 744
	local rawY = useUiPtr and input.uiY or input.my -- 745
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 746
	local boxes = self.hud:talentCardRects( -- 747
		uiW, -- 747
		uiH, -- 747
		#offers, -- 747
		input:isTouchMode(), -- 747
		self.stageVp.safeUi.top -- 747
	) -- 747
	local i = 0 -- 748
	do -- 748
		i = 0 -- 749
		while i < #boxes do -- 749
			if boxes[i + 1]:containsPoint(pointer) then -- 749
				return p:chooseTalent(i) -- 751
			end -- 751
			i = i + 1 -- 749
		end -- 749
	end -- 749
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 755
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 756
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 757
end -- 728
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 762
	self:syncRuntimeHooks() -- 763
	self:setVisible(true) -- 764
	if self.boundPlay ~= p then -- 764
		self:bindPlay(p, w, h) -- 766
	end -- 766
	local safeDt = math.min( -- 768
		0.05, -- 768
		math.max(0.001, dt) -- 768
	) -- 768
	if self.toastTimer > 0 then -- 768
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 770
	end -- 770
	self.audio:setPaused(p.paused) -- 772
	self.audio:setCameraRef( -- 773
		self.cam.x, -- 773
		w / math.max(0.25, self.cam.ppu) -- 773
	) -- 773
	self.audio:update(safeDt) -- 774
	self.audio:noteFrameHealth(p.paused) -- 775
	local ev -- 777
	local worldDt = 0 -- 778
	local uiDt = 0 -- 779
	if not p.paused then -- 779
		ev = self.adapter:sample(p) -- 783
		local ____ev_shotFired_11 -- 784
		if ev.shotFired then -- 784
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 784
		else -- 784
			____ev_shotFired_11 = nil -- 784
		end -- 784
		local shotMuzzle = ____ev_shotFired_11 -- 784
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 785
		self.audio:ingestEvents(ev, p) -- 786
		if ev.playerHit then -- 786
			input:vibrate(0.036) -- 788
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 788
			input:vibrate(0.024) -- 790
		elseif ev.coverDeflect then -- 790
			input:vibrate(0.018) -- 792
		elseif ev.knockPulse then -- 792
			input:vibrate(0.014) -- 794
		end -- 794
	else -- 794
		ev = self.adapter:emptyFrame(p) -- 798
		self.narrative.wipeT = 0 -- 799
	end -- 799
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 802
	if not p.paused then -- 802
		local clampedScale = math.max( -- 804
			0, -- 804
			math.min(2, view.timeScale) -- 804
		) -- 804
		uiDt = safeDt -- 805
		worldDt = safeDt * clampedScale -- 806
	end -- 806
	local uiScale = self:resizeInterface(w, h) -- 809
	local uiW = w / uiScale -- 810
	local uiH = h / uiScale -- 811
	local ctx = { -- 813
		p = p, -- 814
		view = view, -- 815
		events = ev, -- 816
		input = input, -- 817
		cam = self.cam, -- 818
		audio = self.audio, -- 819
		assets = self.worldArt, -- 820
		backdropArt = self.backdropArt, -- 821
		worldArt = self.worldArt, -- 822
		uiArt = self.uiArt, -- 823
		uiMask = self.uiMask, -- 824
		dioramaBg = self.dioramaBg, -- 825
		dioramaWorld = self.dioramaWorld, -- 826
		dioramaFg = self.dioramaFg, -- 827
		texts = self.texts, -- 828
		worldDt = worldDt, -- 829
		uiDt = uiDt, -- 830
		w = w, -- 831
		h = h, -- 832
		uiW = uiW, -- 833
		uiH = uiH, -- 834
		uiScale = uiScale, -- 835
		safeUi = self.stageVp.safeUi, -- 836
		paused = p.paused -- 837
	} -- 837
	local i = 0 -- 841
	do -- 841
		i = 0 -- 842
		while i < #self.plugins do -- 842
			local pl = self.plugins[i + 1] -- 843
			if pl.update ~= nil then -- 843
				pl:update(ctx) -- 845
			end -- 845
			i = i + 1 -- 842
		end -- 842
	end -- 842
	self.roguelikeUi:update(ctx) -- 848
	if not p.paused then -- 848
		self.time = self.time + worldDt -- 851
		self.cam:update(worldDt, p, w, h) -- 852
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 853
		self.audio:setCameraRef( -- 854
			self.cam.x, -- 854
			w / math.max(0.25, self.cam.ppu) -- 854
		) -- 854
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 855
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 856
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 857
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 858
		if view.visualMode == "pixel" then -- 858
			self.sceneFx:update(worldDt, p, self.cam) -- 860
		end -- 860
		self.vfx:update( -- 862
			worldDt, -- 862
			themeOf(p.room.key).ambient -- 862
		) -- 862
		self.hud:update(safeDt, p) -- 863
		self.narrative:update( -- 864
			safeDt, -- 864
			p, -- 864
			ev, -- 864
			input.frameInteractPressed, -- 864
			self.audio -- 864
		) -- 864
	else -- 864
		self.cam:update(0, p, w, h) -- 866
	end -- 866
	self:clearAll() -- 869
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 871
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 872
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 873
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 874
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 875
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 877
	if p.room.key == "outside" then -- 877
		local beatTriggered = __TS__ArraySome( -- 879
			ev.storyBeats, -- 879
			function(____, b) return b.beat == "red_cart_memory" end -- 879
		) -- 879
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 879
			self.outsideMemory3dDone = true -- 881
			self.outsideMemory3dTimer = 0 -- 882
		end -- 882
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 882
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 885
			if self.outsideMemory3dTimer >= 1.85 then -- 885
				self.outsideMemory3dTimer = -1 -- 887
			end -- 887
		end -- 887
	else -- 887
		self.outsideMemory3dTimer = -1 -- 891
		self.outsideMemory3dDone = false -- 892
	end -- 892
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 894
		0, -- 895
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 895
	) or rawClothMem -- 895
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 898
	local ____temp_12 -- 906
	if towerLive ~= nil then -- 906
		____temp_12 = towerLive.active -- 906
	else -- 906
		____temp_12 = false -- 906
	end -- 906
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 905
	local ____temp_13 -- 912
	if gateDbg ~= nil then -- 912
		____temp_13 = gateDbg.active -- 912
	else -- 912
		____temp_13 = false -- 912
	end -- 912
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 913
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 914
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 915
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 916
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 917
	local ____temp_14 -- 918
	if gateDbg ~= nil then -- 918
		____temp_14 = gateDbg.behindGateSilent -- 918
	else -- 918
		____temp_14 = false -- 918
	end -- 918
	local camCue = {tower = ____temp_20, gate = { -- 904
		active = ____temp_13, -- 912
		morph = ____temp_15, -- 913
		effectiveMorph = ____temp_16, -- 914
		countTick = ____temp_17, -- 915
		reunionPixelReturn = ____temp_18, -- 916
		behindGateImpulse = ____temp_19, -- 917
		behindGateSilent = ____temp_14 -- 918
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 918
	if use3D then -- 918
		self.xiaoman3d:render( -- 926
			p, -- 926
			self.cam, -- 926
			self.actors, -- 926
			worldDt, -- 926
			w, -- 926
			h, -- 926
			self.stageVp, -- 926
			self.worldOverlayDraw, -- 926
			camCue -- 926
		) -- 926
	else -- 926
		self.xiaoman3d:hide() -- 928
		self.cam.projection = nil -- 929
		local backdropHandled = false -- 932
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 932
			backdropHandled = self.worldFacade:drawBackdrop( -- 934
				self.bgDraw, -- 934
				self.bgGlow, -- 934
				self.backdropArt, -- 934
				p, -- 934
				self.cam, -- 934
				self.time -- 934
			) -- 934
		end -- 934
		if not backdropHandled then -- 934
			do -- 934
				i = 0 -- 937
				while i < #self.plugins do -- 937
					local pl = self.plugins[i + 1] -- 938
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 938
						backdropHandled = true -- 940
					end -- 940
					i = i + 1 -- 937
				end -- 937
			end -- 937
		end -- 937
		if not backdropHandled then -- 937
			self.stage:drawBackdrop( -- 945
				self.bgDraw, -- 945
				self.bgGlow, -- 945
				self.backdropArt, -- 945
				p, -- 945
				self.cam, -- 945
				self.time -- 945
			) -- 945
		end -- 945
		if view.visualMode == "pixel" then -- 945
			self.escortWorld:drawBackdropOverlay( -- 948
				self.bgDraw, -- 948
				self.bgGlow, -- 948
				self.backdropArt, -- 948
				p, -- 948
				self.cam, -- 948
				self.time, -- 948
				self.escortTowerDraw -- 948
			) -- 948
			self.sceneFx:drawBackdropFx( -- 949
				self.bgDraw, -- 949
				self.bgGlow, -- 949
				self.backdropArt, -- 949
				p, -- 949
				self.cam -- 949
			) -- 949
		end -- 949
		local worldHandled = false -- 953
		do -- 953
			i = 0 -- 954
			while i < #self.plugins do -- 954
				local pl = self.plugins[i + 1] -- 955
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 955
					worldHandled = true -- 957
				end -- 957
				i = i + 1 -- 954
			end -- 954
		end -- 954
		if not worldHandled then -- 954
			self.stage:drawPlayableWorld( -- 961
				self.groundDraw, -- 962
				self.fgGlow, -- 963
				self.worldArt, -- 964
				p, -- 965
				self.cam, -- 966
				self.time, -- 967
				self.occlusion, -- 968
				worldDt, -- 969
				self.groundArt, -- 970
				self.fgDraw, -- 971
				self.worldOverlayDraw -- 972
			) -- 972
		end -- 972
		local propsHandled = false -- 977
		do -- 977
			i = 0 -- 978
			while i < #self.plugins do -- 978
				local pl = self.plugins[i + 1] -- 979
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 979
					propsHandled = true -- 981
				end -- 981
				i = i + 1 -- 978
			end -- 978
		end -- 978
		if not propsHandled then -- 978
			self.props:drawAll( -- 985
				self.fgDraw, -- 985
				self.fgGlow, -- 985
				self.worldArt, -- 985
				p, -- 985
				self.cam, -- 985
				self.time, -- 985
				self.occlusion, -- 985
				worldDt, -- 985
				self.groundArt -- 985
			) -- 985
		end -- 985
		if view.visualMode == "pixel" then -- 985
			self.escortWorld:drawWorldSetpieces( -- 988
				self.fgDraw, -- 988
				self.fgGlow, -- 988
				self.worldArt, -- 988
				p, -- 988
				view, -- 988
				self.cam, -- 988
				self.time -- 988
			) -- 988
			self.sceneFx:drawWorldFx( -- 989
				self.fgDraw, -- 989
				self.fgGlow, -- 989
				self.worldArt, -- 989
				p, -- 989
				self.cam -- 989
			) -- 989
		end -- 989
		if view.visualMode ~= "museum" then -- 989
			local pose -- 994
			for ____, pl in ipairs(self.plugins) do -- 995
				if pl.drawPartyPose ~= nil then -- 995
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 997
					if pose ~= nil then -- 997
						break -- 998
					end -- 998
				end -- 998
			end -- 998
			self.actors:drawAll( -- 1001
				self.worldOverlayDraw, -- 1001
				self.fgGlow, -- 1001
				self.worldArt, -- 1001
				p, -- 1001
				self.cam, -- 1001
				pose -- 1001
			) -- 1001
		end -- 1001
		do -- 1001
			i = 0 -- 1003
			while i < #self.plugins do -- 1003
				local pl = self.plugins[i + 1] -- 1004
				if pl.drawActorsOverlay ~= nil then -- 1004
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1006
				end -- 1006
				i = i + 1 -- 1003
			end -- 1003
		end -- 1003
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1009
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1012
		if view.visualMode == "pixel" then -- 1012
			self.worldFacade:drawInteriorCutaways( -- 1016
				self.worldOverlayDraw, -- 1016
				self.worldArt, -- 1016
				p, -- 1016
				self.cam, -- 1016
				worldDt -- 1016
			) -- 1016
			self.stage:drawForegroundFraming( -- 1017
				self.worldOverlayDraw, -- 1017
				w, -- 1017
				h, -- 1017
				p, -- 1017
				self.cam -- 1017
			) -- 1017
			self.escortWorld:drawForegroundFraming( -- 1018
				self.worldOverlayDraw, -- 1018
				self.fgGlow, -- 1018
				self.worldArt, -- 1018
				p, -- 1018
				self.cam, -- 1018
				self.time -- 1018
			) -- 1018
			self.sceneFx:drawForegroundWeather( -- 1019
				self.fgGlow, -- 1019
				p, -- 1019
				self.cam, -- 1019
				w, -- 1019
				h -- 1019
			) -- 1019
		end -- 1019
	end -- 1019
	self.atmosphereGrade:update( -- 1022
		worldDt, -- 1022
		p, -- 1022
		view, -- 1022
		use3D, -- 1022
		camCue -- 1022
	) -- 1022
	self.atmosphereGrade:drawOverlay( -- 1023
		self.worldOverlayDraw, -- 1023
		self.fgGlow, -- 1023
		p, -- 1023
		view, -- 1023
		w, -- 1023
		h, -- 1023
		use3D, -- 1023
		camCue -- 1023
	) -- 1023
	self.vfx:drawScreenVfx( -- 1024
		self.fgGlow, -- 1024
		w, -- 1024
		h, -- 1024
		p.room.key, -- 1024
		not use3D and view.visualMode ~= "pixel" -- 1024
	) -- 1024
	local action = {type = "none"} -- 1027
	if p.paused then -- 1027
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1029
		action = self.menus:updateAndDrawPause( -- 1033
			safeDt, -- 1034
			input, -- 1035
			self.uiDraw, -- 1036
			self.uiInkDraw, -- 1037
			self.uiArt, -- 1038
			self.uiGlow, -- 1039
			self.texts, -- 1040
			uiW, -- 1041
			uiH, -- 1042
			uiScale, -- 1043
			view.assistHintsEnabled, -- 1044
			function() -- 1045
				local next = self.contract:toggleAssistHints() -- 1046
				input.settings.assistHints = next -- 1047
				saveControlSettings(input.settings) -- 1048
			end, -- 1045
			self.stageVp.safeUi, -- 1050
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1051
			view.roguelike.active, -- 1052
			function() -- 1053
				self.roguelikeUi:openLedger() -- 1054
			end, -- 1053
			canSaveCurrent, -- 1056
			p.room.key == "tutorial" -- 1057
		) -- 1057
	else -- 1057
		local cutsceneHandled = false -- 1061
		do -- 1061
			i = 0 -- 1062
			while i < #self.plugins do -- 1062
				local pl = self.plugins[i + 1] -- 1063
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1063
					self.uiDraw, -- 1065
					self.uiInkDraw, -- 1065
					self.uiArt, -- 1065
					self.uiGlow, -- 1065
					ctx -- 1065
				) then -- 1065
					cutsceneHandled = true -- 1066
				end -- 1066
				i = i + 1 -- 1062
			end -- 1062
		end -- 1062
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1070
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1071
		if storyDlgActive and input.uiPressed then -- 1071
			p:advanceStoryDialog() -- 1073
			input.uiPressed = false -- 1074
			input.fire.pressed = false -- 1075
		end -- 1075
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1077
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1078
		if not cutsceneHandled and not roguelikeModal then -- 1078
			local ____touchOverlayVisible_21 -- 1080
			if touchOverlayVisible then -- 1080
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1080
			else -- 1080
				____touchOverlayVisible_21 = 0 -- 1080
			end -- 1080
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1080
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1081
			local ____useHudPtr_22 -- 1082
			if useHudPtr then -- 1082
				____useHudPtr_22 = input.uiInside -- 1082
			else -- 1082
				____useHudPtr_22 = input.inside -- 1082
			end -- 1082
			local hudPtrInside = ____useHudPtr_22 -- 1082
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1083
			if not storyDlgActive then -- 1083
				self.hud:draw( -- 1085
					self.uiDraw, -- 1086
					self.uiInkDraw, -- 1087
					self.uiArt, -- 1088
					self.uiGlow, -- 1089
					self.texts, -- 1090
					p, -- 1091
					self.cam, -- 1092
					self.vfx, -- 1093
					self.narrative.letterbox, -- 1094
					uiScale, -- 1095
					view.assistHintsEnabled, -- 1096
					true, -- 1097
					input.inputMode, -- 1098
					input.gamepadLayout, -- 1099
					self.stageVp.safeUi, -- 1100
					input.retryHoldProgress, -- 1101
					touchOverlayVisible, -- 1102
					hudPtr, -- 1103
					hudPtrInside, -- 1104
					touchPauseAvoidUi -- 1105
				) -- 1105
			end -- 1105
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1105
				local wpAlpha = math.max( -- 1114
					0, -- 1114
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1114
				) -- 1114
				self.waypoints:draw( -- 1115
					safeDt, -- 1116
					self.uiDraw, -- 1117
					self.uiInkDraw, -- 1118
					self.uiArt, -- 1119
					self.uiGlow, -- 1120
					self.texts, -- 1121
					p, -- 1122
					self.cam, -- 1123
					guideState.waypoints, -- 1124
					uiW, -- 1125
					uiH, -- 1126
					uiScale, -- 1127
					input.inputMode, -- 1128
					self.stageVp.safeUi, -- 1129
					touchOverlayVisible, -- 1130
					self.hud:hasActiveWorldPrompt(), -- 1131
					wpAlpha -- 1132
				) -- 1132
			end -- 1132
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1135
			local savedBannerT = self.narrative.bannerT -- 1136
			if suppressBanner then -- 1136
				self.narrative.bannerT = 0 -- 1138
			end -- 1138
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1140
			self.narrative:draw( -- 1141
				self.uiDraw, -- 1142
				self.uiInkDraw, -- 1143
				self.uiGlow, -- 1144
				self.uiArt, -- 1145
				self.texts, -- 1146
				p, -- 1147
				uiW, -- 1148
				uiH, -- 1149
				view.assistHintsEnabled, -- 1150
				input.inputMode, -- 1151
				input.gamepadLayout, -- 1152
				self.stageVp.safeUi, -- 1153
				self.cam, -- 1154
				uiScale, -- 1155
				self.hud:getInteractPromptHit() ~= nil, -- 1156
				use3D, -- 1157
				hasRouteTrackTop, -- 1158
				guideState -- 1159
			) -- 1159
			if suppressBanner then -- 1159
				self.narrative.bannerT = savedBannerT -- 1162
			end -- 1162
		elseif cutsceneHandled then -- 1162
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1162
				self.waypoints:draw( -- 1167
					safeDt, -- 1168
					self.uiDraw, -- 1169
					self.uiInkDraw, -- 1170
					self.uiArt, -- 1171
					self.uiGlow, -- 1172
					self.texts, -- 1173
					p, -- 1174
					self.cam, -- 1175
					guideState.waypoints, -- 1176
					uiW, -- 1177
					uiH, -- 1178
					uiScale, -- 1179
					input.inputMode, -- 1180
					self.stageVp.safeUi, -- 1181
					touchOverlayVisible, -- 1182
					false, -- 1183
					0.96 -- 1184
				) -- 1184
				self.narrative:drawPrologueEscapeGuide( -- 1186
					self.uiDraw, -- 1187
					self.uiInkDraw, -- 1188
					self.uiGlow, -- 1189
					self.uiArt, -- 1190
					self.texts, -- 1191
					p, -- 1192
					uiW, -- 1193
					uiH, -- 1194
					input.inputMode, -- 1195
					input.gamepadLayout, -- 1196
					self.stageVp.safeUi, -- 1197
					guideState -- 1198
				) -- 1198
			end -- 1198
			self.narrative:drawCutsceneDialogue( -- 1202
				self.uiDraw, -- 1203
				self.uiInkDraw, -- 1204
				self.uiArt, -- 1205
				self.texts, -- 1206
				p, -- 1207
				uiW, -- 1208
				uiH, -- 1209
				self.stageVp.safeUi, -- 1210
				self.uiGlow -- 1211
			) -- 1211
		end -- 1211
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1215
		do -- 1215
			i = 0 -- 1216
			while i < #self.plugins do -- 1216
				local pl = self.plugins[i + 1] -- 1217
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1217
					self.uiDraw, -- 1219
					self.uiInkDraw, -- 1219
					self.uiArt, -- 1219
					self.uiGlow, -- 1219
					ctx -- 1219
				) then -- 1219
					suppressReticle = true -- 1220
				end -- 1220
				i = i + 1 -- 1216
			end -- 1216
		end -- 1216
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1216
			self.uiDraw, -- 1224
			self.uiInkDraw, -- 1224
			self.uiArt, -- 1224
			self.uiGlow, -- 1224
			ctx -- 1224
		) then -- 1224
			suppressReticle = true -- 1225
		end -- 1225
		local ____temp_26 = not suppressReticle -- 1227
		if ____temp_26 then -- 1227
			local ____temp_25 = p.room.key == "tutorial" -- 1227
			if ____temp_25 then -- 1227
				local ____opt_23 = p.tutorialGuide -- 1227
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1227
			end -- 1227
			____temp_26 = not ____temp_25 -- 1227
		end -- 1227
		if ____temp_26 then -- 1227
			self.hud:drawReticleOverlay( -- 1228
				self.uiInkDraw, -- 1229
				self.uiArt, -- 1230
				self.uiGlow, -- 1231
				p, -- 1232
				self.cam, -- 1233
				self.vfx, -- 1234
				self.narrative.letterbox, -- 1235
				uiScale, -- 1236
				input:isTouchMode() -- 1237
			) -- 1237
		end -- 1237
		if p.room.key == "tutorial" then -- 1237
			action = self:drawTutorialStageUi( -- 1243
				p, -- 1243
				input, -- 1243
				uiW, -- 1243
				uiH, -- 1243
				uiScale, -- 1243
				touchOverlayVisible -- 1243
			) -- 1243
		else -- 1243
			self:updateAndDrawJitTip( -- 1246
				p, -- 1247
				input, -- 1248
				uiDt, -- 1249
				uiW, -- 1250
				uiH, -- 1251
				uiScale, -- 1252
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1253
			) -- 1253
		end -- 1253
		if view.isRehearsal then -- 1253
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1259
			drawSilkVeil( -- 1260
				self.uiDraw, -- 1260
				self.uiArt, -- 1260
				"rehearsal_tag_veil", -- 1260
				uiW * 0.5, -- 1260
				uiH - 22 - self.stageVp.safeUi.top, -- 1260
				168, -- 1260
				26, -- 1260
				PALETTE.inkWarm, -- 1260
				0.74, -- 1260
				8 -- 1260
			) -- 1260
			self.texts:put( -- 1261
				"xs", -- 1261
				badgeText, -- 1261
				uiW * 0.5, -- 1261
				uiH - 22 - self.stageVp.safeUi.top, -- 1261
				toColor(PALETTE.amberCore), -- 1261
				0.5, -- 1261
				0.5, -- 1261
				"Center", -- 1261
				1.2, -- 1261
				0.92, -- 1261
				0.08 -- 1261
			) -- 1261
		end -- 1261
	end -- 1261
	self:drawToast(uiW) -- 1265
	self:finishFrame() -- 1266
	return action -- 1267
end -- 762
function WatchFrontend.prototype.getTutorialQuickBoxes(self, uiW, uiH, touchOverlayVisible) -- 1272
	local safe = self.stageVp.safeUi -- 1273
	local btnW = 78 -- 1274
	local btnH = 26 -- 1275
	local gap = 8 -- 1276
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1277
	local rightEdge = uiW - 32 - safe.right -- 1278
	return { -- 1279
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1280
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1281
	} -- 1281
end -- 1272
function WatchFrontend.prototype.getJitTipCloseRect(self, uiW, uiH) -- 1286
	local kind = self.jitTip.activeKind -- 1287
	if kind == nil then -- 1287
		return nil -- 1289
	end -- 1289
	return computeJitTipCloseRect(uiW, uiH, self.stageVp.safeUi, kind) -- 1291
end -- 1286
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1294
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1302
	local ____useUiPtr_27 -- 1303
	if useUiPtr then -- 1303
		____useUiPtr_27 = input.uiInside -- 1303
	else -- 1303
		____useUiPtr_27 = input.inside -- 1303
	end -- 1303
	local ptrInside = ____useUiPtr_27 -- 1303
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1304
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1305
	local ____opt_28 = p.tutorialGuide -- 1305
	if (____opt_28 and ____opt_28.completed) == true then -- 1305
		local dlgW = math.min(580, uiW - 96) -- 1309
		local dlgH = 264 -- 1310
		local dlgX = (uiW - dlgW) * 0.5 -- 1311
		local dlgY = (uiH - dlgH) * 0.5 -- 1312
		local btnW = 204 -- 1313
		local btnH = 42 -- 1314
		local btnGap = 28 -- 1315
		local btnY = dlgY + 34 -- 1316
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1317
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1318
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1319
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1320
		if input.navLeft or input.navPrevTab then -- 1320
			self.tutorialDoneSel = 0 -- 1323
		elseif input.navRight or input.navNextTab then -- 1323
			self.tutorialDoneSel = 1 -- 1325
		elseif hit0 then -- 1325
			self.tutorialDoneSel = 0 -- 1327
		elseif hit1 then -- 1327
			self.tutorialDoneSel = 1 -- 1329
		end -- 1329
		self.uiDraw:drawRect( -- 1332
			Rect(0, 0, uiW, uiH), -- 1332
			Color(7, 10, 16, 178) -- 1332
		) -- 1332
		self.uiDraw:drawRect( -- 1333
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1333
			Color(14, 18, 28, 246) -- 1333
		) -- 1333
		drawFiligreeCorners( -- 1334
			self.uiInkDraw, -- 1334
			self.uiArt, -- 1334
			"tut_done_frame", -- 1334
			dlgX, -- 1334
			dlgY, -- 1334
			dlgW, -- 1334
			dlgH, -- 1334
			PALETTE.amberCore, -- 1334
			0.88, -- 1334
			28, -- 1334
			true, -- 1334
			5 -- 1334
		) -- 1334
		self.texts:put( -- 1335
			"lg", -- 1335
			"初演成器 · 准备启程", -- 1335
			uiW * 0.5, -- 1335
			dlgY + dlgH - 42, -- 1335
			toColor(PALETTE.textBright), -- 1335
			0.5, -- 1335
			0.5, -- 1335
			"Center", -- 1335
			3, -- 1335
			0.98, -- 1335
			0.1 -- 1335
		) -- 1335
		drawHairline( -- 1336
			self.uiInkDraw, -- 1336
			self.uiArt, -- 1336
			"tut_done_div", -- 1336
			uiW * 0.5, -- 1336
			dlgY + dlgH - 70, -- 1336
			dlgW - 88, -- 1336
			PALETTE.silkDim, -- 1336
			0.58, -- 1336
			true, -- 1336
			4 -- 1336
		) -- 1336
		self.texts:put( -- 1337
			"sm", -- 1337
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1337
			uiW * 0.5, -- 1337
			dlgY + dlgH - 106, -- 1337
			toColor(PALETTE.amberCore), -- 1337
			0.5, -- 1337
			0.5, -- 1337
			"Center", -- 1337
			0.8, -- 1337
			0.96, -- 1337
			0.08 -- 1337
		) -- 1337
		self.texts:put( -- 1338
			"xs", -- 1338
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1338
			uiW * 0.5, -- 1338
			dlgY + dlgH - 134, -- 1338
			toColor(PALETTE.textMid), -- 1338
			0.5, -- 1338
			0.5, -- 1338
			"Center", -- 1338
			0.4, -- 1338
			0.9, -- 1338
			0.08 -- 1338
		) -- 1338
		local function drawBtn(box, label, selected, primary) -- 1340
			if selected and primary then -- 1340
				fillRadialGlow( -- 1342
					self.uiGlow, -- 1342
					box.x + box.width * 0.5, -- 1342
					box.y + box.height * 0.5, -- 1342
					box.width * 0.55, -- 1342
					28, -- 1342
					toColor(PALETTE.rouge, 54), -- 1342
					Color(182, 58, 56, 0), -- 1342
					12 -- 1342
				) -- 1342
			end -- 1342
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1344
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1347
			self.uiInkDraw:drawRect( -- 1348
				box, -- 1348
				fill, -- 1348
				selected and 1.3 or 0.9, -- 1348
				toColor(bd, selected and 238 or 145) -- 1348
			) -- 1348
			self.texts:put( -- 1349
				"sm", -- 1349
				label, -- 1349
				box.x + box.width * 0.5, -- 1349
				box.y + box.height * 0.5, -- 1349
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1349
				0.5, -- 1349
				0.5, -- 1349
				"Center", -- 1349
				1.4, -- 1349
				selected and 1 or 0.86, -- 1349
				0.08 -- 1349
			) -- 1349
		end -- 1340
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1351
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1352
		if input.navBack or input.uiRightPressed then -- 1352
			self:playMenuUiSound("back") -- 1355
			return {type = "toTitle"} -- 1356
		end -- 1356
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1356
			input.fire.pressed = false -- 1359
			input.uiPressed = false -- 1360
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1361
			self:playMenuUiSound(goStart and "start" or "back") -- 1362
			return {type = goStart and "start" or "toTitle"} -- 1363
		end -- 1363
		return {type = "none"} -- 1365
	end -- 1365
	local quickBoxes = self:getTutorialQuickBoxes(uiW, uiH, touchOverlayVisible) -- 1369
	local skipBox = quickBoxes.skip -- 1370
	local resetBox = quickBoxes.reset -- 1371
	local topY = skipBox.y + skipBox.height * 0.5 -- 1372
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1373
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1374
	self.uiDraw:drawRect( -- 1376
		resetBox, -- 1376
		Color(14, 18, 28, resetHover and 228 or 178), -- 1376
		0.9, -- 1376
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1376
	) -- 1376
	self.texts:put( -- 1377
		"xs", -- 1377
		"重练本节", -- 1377
		resetBox.x + resetBox.width * 0.5, -- 1377
		topY, -- 1377
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1377
		0.5, -- 1377
		0.5, -- 1377
		"Center", -- 1377
		0.4, -- 1377
		0.94, -- 1377
		0.08 -- 1377
	) -- 1377
	self.uiDraw:drawRect( -- 1379
		skipBox, -- 1379
		Color(24, 18, 22, skipHover and 232 or 184), -- 1379
		0.9, -- 1379
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1379
	) -- 1379
	self.texts:put( -- 1380
		"xs", -- 1380
		"跳过本节", -- 1380
		skipBox.x + skipBox.width * 0.5, -- 1380
		topY, -- 1380
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1380
		0.5, -- 1380
		0.5, -- 1380
		"Center", -- 1380
		0.4, -- 1380
		0.96, -- 1380
		0.08 -- 1380
	) -- 1380
	if input.inputMode == "gamepad" then -- 1380
		self.texts:put( -- 1382
			"xs", -- 1382
			"START 暂歇可重练 / 跳过", -- 1382
			resetBox.x - 12, -- 1382
			topY, -- 1382
			toColor(PALETTE.textDim), -- 1382
			1, -- 1382
			0.5, -- 1382
			"Right", -- 1382
			0.3, -- 1382
			0.84, -- 1382
			0.06 -- 1382
		) -- 1382
	end -- 1382
	if clicked and resetHover then -- 1382
		input.fire.pressed = false -- 1386
		input.fire.held = false -- 1387
		input.uiPressed = false -- 1388
		self:playMenuUiSound("toggle") -- 1389
		return {type = "tutorialResetStep"} -- 1390
	end -- 1390
	if clicked and skipHover then -- 1390
		input.fire.pressed = false -- 1393
		input.fire.held = false -- 1394
		input.uiPressed = false -- 1395
		self:playMenuUiSound("confirm") -- 1396
		return {type = "tutorialSkipStep"} -- 1397
	end -- 1397
	return {type = "none"} -- 1399
end -- 1294
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1403
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1403
		input.settings.reloadTipSeen = true -- 1414
		saveControlSettings(input.settings) -- 1415
		if self.jitTip.activeKind == "reload" then -- 1415
			self.jitTip:dismiss() -- 1417
		end -- 1417
	end -- 1417
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1417
		input.settings.craftTipSeen = true -- 1421
		saveControlSettings(input.settings) -- 1422
		if self.jitTip.activeKind == "craft" then -- 1422
			self.jitTip:dismiss() -- 1424
		end -- 1424
	end -- 1424
	if not input.settings.assistHints then -- 1424
		self.jitTip:dismiss() -- 1429
		return -- 1430
	end -- 1430
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1430
		return -- 1434
	end -- 1434
	if self.jitTip.activeKind == nil then -- 1434
		local ____opt_30 = p.room.campaign -- 1434
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1434
			self.jitTip:show("reload") -- 1439
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1439
			self.jitTip:show("craft") -- 1441
		end -- 1441
	end -- 1441
	local kind = self.jitTip.activeKind -- 1445
	if kind == nil then -- 1445
		return -- 1446
	end -- 1446
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1448
	local ____useUiPtr_32 -- 1449
	if useUiPtr then -- 1449
		____useUiPtr_32 = input.uiInside -- 1449
	else -- 1449
		____useUiPtr_32 = input.inside -- 1449
	end -- 1449
	local ptrInside = ____useUiPtr_32 -- 1449
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1450
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1451
	local res = self.jitTip:updateAndDraw( -- 1453
		{ -- 1454
			dt = uiDt, -- 1455
			inside = ptrInside, -- 1456
			pointer = ptr, -- 1457
			click = clicked, -- 1458
			mode = input.inputMode, -- 1459
			layout = input.settings.gamepadLayout, -- 1460
			safe = self.stageVp.safeUi -- 1461
		}, -- 1461
		self.uiDraw, -- 1463
		self.uiInkDraw, -- 1464
		self.uiArt, -- 1465
		self.uiGlow, -- 1466
		self.texts, -- 1467
		uiW, -- 1468
		uiH, -- 1469
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1470
	) -- 1470
	if res == "dismissed" then -- 1470
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1470
			input.settings.reloadTipSeen = true -- 1475
			saveControlSettings(input.settings) -- 1476
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1476
			input.settings.craftTipSeen = true -- 1478
			saveControlSettings(input.settings) -- 1479
		end -- 1479
		if clicked then -- 1479
			input.fire.pressed = false -- 1482
			input.uiPressed = false -- 1483
		end -- 1483
	elseif res == "consumed" and clicked then -- 1483
		input.fire.pressed = false -- 1486
		input.uiPressed = false -- 1487
	end -- 1487
end -- 1403
return ____exports -- 1403