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
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 664
	elseif kind == "confirm" then -- 664
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 666
	elseif kind == "back" then -- 666
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 668
	elseif kind == "start" then -- 668
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 670
	elseif kind == "pauseOpen" then -- 670
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 672
	elseif kind == "pauseClose" then -- 672
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 674
	elseif kind == "toggle" then -- 674
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 676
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
	self.xiaoman3d:hide() -- 693
	self.atmosphereGrade:clearPostEffect() -- 694
	self.cam.projection = nil -- 695
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 696
	self:setVisible(true) -- 697
	self:clearAll() -- 698
	local uiScale = self:resizeInterface(w, h) -- 699
	local act = self.menus:updateAndDrawScreen( -- 700
		dt, -- 701
		self.screen, -- 702
		input, -- 703
		self.stage, -- 704
		self.bgDraw, -- 705
		self.bgGlow, -- 706
		self.backdropArt, -- 707
		self.uiArt, -- 708
		self.uiDraw, -- 709
		self.uiInkDraw, -- 710
		self.uiGlow, -- 711
		self.texts, -- 712
		w, -- 713
		h, -- 714
		uiScale, -- 715
		self.stageVp.safeUi -- 716
	) -- 716
	if self.screen == "title" then -- 716
		self.sceneFx:drawTitleAtmosphere( -- 719
			self.bgGlow, -- 719
			self.fgGlow, -- 719
			self.backdropArt, -- 719
			self.worldArt, -- 719
			w, -- 719
			h, -- 719
			self.time -- 719
		) -- 719
	end -- 719
	self:drawToast(w / uiScale) -- 721
	self:finishFrame() -- 722
	return act -- 723
end -- 681
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 727
	local offers = p:getStoryTalentOffers() -- 728
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 728
		return false -- 730
	end -- 730
	if input.inputMode == "gamepad" and not input.uiPressed then -- 730
		return false -- 733
	end -- 733
	local useUiPtr = input.uiInside or input.uiPressed -- 735
	local ____useUiPtr_10 -- 736
	if useUiPtr then -- 736
		____useUiPtr_10 = input.uiInside -- 736
	else -- 736
		____useUiPtr_10 = input.inside -- 736
	end -- 736
	local inside = ____useUiPtr_10 -- 736
	if not inside then -- 736
		return false -- 738
	end -- 738
	local uiScale = math.max( -- 740
		0.25, -- 740
		math.min(w / 1280, h / 720) -- 740
	) -- 740
	local uiW = w / uiScale -- 741
	local uiH = h / uiScale -- 742
	local rawX = useUiPtr and input.uiX or input.mx -- 743
	local rawY = useUiPtr and input.uiY or input.my -- 744
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 745
	local boxes = self.hud:talentCardRects( -- 746
		uiW, -- 746
		uiH, -- 746
		#offers, -- 746
		input:isTouchMode(), -- 746
		self.stageVp.safeUi.top -- 746
	) -- 746
	local i = 0 -- 747
	do -- 747
		i = 0 -- 748
		while i < #boxes do -- 748
			if boxes[i + 1]:containsPoint(pointer) then -- 748
				return p:chooseTalent(i) -- 750
			end -- 750
			i = i + 1 -- 748
		end -- 748
	end -- 748
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 754
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 755
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 756
end -- 727
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 761
	self:syncRuntimeHooks() -- 762
	self:setVisible(true) -- 763
	if self.boundPlay ~= p then -- 763
		self:bindPlay(p, w, h) -- 765
	end -- 765
	local safeDt = math.min( -- 767
		0.05, -- 767
		math.max(0.001, dt) -- 767
	) -- 767
	if self.toastTimer > 0 then -- 767
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 769
	end -- 769
	self.audio:setPaused(p.paused) -- 771
	self.audio:setCameraRef( -- 772
		self.cam.x, -- 772
		w / math.max(0.25, self.cam.ppu) -- 772
	) -- 772
	self.audio:update(safeDt) -- 773
	local ev -- 775
	local worldDt = 0 -- 776
	local uiDt = 0 -- 777
	if not p.paused then -- 777
		ev = self.adapter:sample(p) -- 781
		local ____ev_shotFired_11 -- 782
		if ev.shotFired then -- 782
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 782
		else -- 782
			____ev_shotFired_11 = nil -- 782
		end -- 782
		local shotMuzzle = ____ev_shotFired_11 -- 782
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 783
		self.audio:ingestEvents(ev, p) -- 784
		if ev.playerHit then -- 784
			input:vibrate(0.036) -- 786
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 786
			input:vibrate(0.024) -- 788
		elseif ev.coverDeflect then -- 788
			input:vibrate(0.018) -- 790
		elseif ev.knockPulse then -- 790
			input:vibrate(0.014) -- 792
		end -- 792
	else -- 792
		ev = self.adapter:emptyFrame(p) -- 796
		self.narrative.wipeT = 0 -- 797
	end -- 797
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 800
	if not p.paused then -- 800
		local clampedScale = math.max( -- 802
			0, -- 802
			math.min(2, view.timeScale) -- 802
		) -- 802
		uiDt = safeDt -- 803
		worldDt = safeDt * clampedScale -- 804
	end -- 804
	local uiScale = self:resizeInterface(w, h) -- 807
	local uiW = w / uiScale -- 808
	local uiH = h / uiScale -- 809
	local ctx = { -- 811
		p = p, -- 812
		view = view, -- 813
		events = ev, -- 814
		input = input, -- 815
		cam = self.cam, -- 816
		audio = self.audio, -- 817
		assets = self.worldArt, -- 818
		backdropArt = self.backdropArt, -- 819
		worldArt = self.worldArt, -- 820
		uiArt = self.uiArt, -- 821
		uiMask = self.uiMask, -- 822
		dioramaBg = self.dioramaBg, -- 823
		dioramaWorld = self.dioramaWorld, -- 824
		dioramaFg = self.dioramaFg, -- 825
		texts = self.texts, -- 826
		worldDt = worldDt, -- 827
		uiDt = uiDt, -- 828
		w = w, -- 829
		h = h, -- 830
		uiW = uiW, -- 831
		uiH = uiH, -- 832
		uiScale = uiScale, -- 833
		safeUi = self.stageVp.safeUi, -- 834
		paused = p.paused -- 835
	} -- 835
	local i = 0 -- 839
	do -- 839
		i = 0 -- 840
		while i < #self.plugins do -- 840
			local pl = self.plugins[i + 1] -- 841
			if pl.update ~= nil then -- 841
				pl:update(ctx) -- 843
			end -- 843
			i = i + 1 -- 840
		end -- 840
	end -- 840
	self.roguelikeUi:update(ctx) -- 846
	if not p.paused then -- 846
		self.time = self.time + worldDt -- 849
		self.cam:update(worldDt, p, w, h) -- 850
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 851
		self.audio:setCameraRef( -- 852
			self.cam.x, -- 852
			w / math.max(0.25, self.cam.ppu) -- 852
		) -- 852
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 853
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 854
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 855
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 856
		if view.visualMode == "pixel" then -- 856
			self.sceneFx:update(worldDt, p, self.cam) -- 858
		end -- 858
		self.vfx:update( -- 860
			worldDt, -- 860
			themeOf(p.room.key).ambient -- 860
		) -- 860
		self.hud:update(safeDt, p) -- 861
		self.narrative:update( -- 862
			safeDt, -- 862
			p, -- 862
			ev, -- 862
			input.frameInteractPressed, -- 862
			self.audio -- 862
		) -- 862
	else -- 862
		self.cam:update(0, p, w, h) -- 864
	end -- 864
	self:clearAll() -- 867
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 869
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 870
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 871
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 872
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 873
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 875
	if p.room.key == "outside" then -- 875
		local beatTriggered = __TS__ArraySome( -- 877
			ev.storyBeats, -- 877
			function(____, b) return b.beat == "red_cart_memory" end -- 877
		) -- 877
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 877
			self.outsideMemory3dDone = true -- 879
			self.outsideMemory3dTimer = 0 -- 880
		end -- 880
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 880
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 883
			if self.outsideMemory3dTimer >= 1.85 then -- 883
				self.outsideMemory3dTimer = -1 -- 885
			end -- 885
		end -- 885
	else -- 885
		self.outsideMemory3dTimer = -1 -- 889
		self.outsideMemory3dDone = false -- 890
	end -- 890
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 892
		0, -- 893
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 893
	) or rawClothMem -- 893
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 896
	local ____temp_12 -- 904
	if towerLive ~= nil then -- 904
		____temp_12 = towerLive.active -- 904
	else -- 904
		____temp_12 = false -- 904
	end -- 904
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 903
	local ____temp_13 -- 910
	if gateDbg ~= nil then -- 910
		____temp_13 = gateDbg.active -- 910
	else -- 910
		____temp_13 = false -- 910
	end -- 910
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 911
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 912
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 913
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 914
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 915
	local ____temp_14 -- 916
	if gateDbg ~= nil then -- 916
		____temp_14 = gateDbg.behindGateSilent -- 916
	else -- 916
		____temp_14 = false -- 916
	end -- 916
	local camCue = {tower = ____temp_20, gate = { -- 902
		active = ____temp_13, -- 910
		morph = ____temp_15, -- 911
		effectiveMorph = ____temp_16, -- 912
		countTick = ____temp_17, -- 913
		reunionPixelReturn = ____temp_18, -- 914
		behindGateImpulse = ____temp_19, -- 915
		behindGateSilent = ____temp_14 -- 916
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 916
	if use3D then -- 916
		self.xiaoman3d:render( -- 924
			p, -- 924
			self.cam, -- 924
			self.actors, -- 924
			worldDt, -- 924
			w, -- 924
			h, -- 924
			self.stageVp, -- 924
			self.worldOverlayDraw, -- 924
			camCue -- 924
		) -- 924
	else -- 924
		self.xiaoman3d:hide() -- 926
		self.cam.projection = nil -- 927
		local backdropHandled = false -- 930
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 930
			backdropHandled = self.worldFacade:drawBackdrop( -- 932
				self.bgDraw, -- 932
				self.bgGlow, -- 932
				self.backdropArt, -- 932
				p, -- 932
				self.cam, -- 932
				self.time -- 932
			) -- 932
		end -- 932
		if not backdropHandled then -- 932
			do -- 932
				i = 0 -- 935
				while i < #self.plugins do -- 935
					local pl = self.plugins[i + 1] -- 936
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 936
						backdropHandled = true -- 938
					end -- 938
					i = i + 1 -- 935
				end -- 935
			end -- 935
		end -- 935
		if not backdropHandled then -- 935
			self.stage:drawBackdrop( -- 943
				self.bgDraw, -- 943
				self.bgGlow, -- 943
				self.backdropArt, -- 943
				p, -- 943
				self.cam, -- 943
				self.time -- 943
			) -- 943
		end -- 943
		if view.visualMode == "pixel" then -- 943
			self.escortWorld:drawBackdropOverlay( -- 946
				self.bgDraw, -- 946
				self.bgGlow, -- 946
				self.backdropArt, -- 946
				p, -- 946
				self.cam, -- 946
				self.time, -- 946
				self.escortTowerDraw -- 946
			) -- 946
			self.sceneFx:drawBackdropFx( -- 947
				self.bgDraw, -- 947
				self.bgGlow, -- 947
				self.backdropArt, -- 947
				p, -- 947
				self.cam -- 947
			) -- 947
		end -- 947
		local worldHandled = false -- 951
		do -- 951
			i = 0 -- 952
			while i < #self.plugins do -- 952
				local pl = self.plugins[i + 1] -- 953
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 953
					worldHandled = true -- 955
				end -- 955
				i = i + 1 -- 952
			end -- 952
		end -- 952
		if not worldHandled then -- 952
			self.stage:drawPlayableWorld( -- 959
				self.groundDraw, -- 960
				self.fgGlow, -- 961
				self.worldArt, -- 962
				p, -- 963
				self.cam, -- 964
				self.time, -- 965
				self.occlusion, -- 966
				worldDt, -- 967
				self.groundArt, -- 968
				self.fgDraw, -- 969
				self.worldOverlayDraw -- 970
			) -- 970
		end -- 970
		local propsHandled = false -- 975
		do -- 975
			i = 0 -- 976
			while i < #self.plugins do -- 976
				local pl = self.plugins[i + 1] -- 977
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 977
					propsHandled = true -- 979
				end -- 979
				i = i + 1 -- 976
			end -- 976
		end -- 976
		if not propsHandled then -- 976
			self.props:drawAll( -- 983
				self.fgDraw, -- 983
				self.fgGlow, -- 983
				self.worldArt, -- 983
				p, -- 983
				self.cam, -- 983
				self.time, -- 983
				self.occlusion, -- 983
				worldDt, -- 983
				self.groundArt -- 983
			) -- 983
		end -- 983
		if view.visualMode == "pixel" then -- 983
			self.escortWorld:drawWorldSetpieces( -- 986
				self.fgDraw, -- 986
				self.fgGlow, -- 986
				self.worldArt, -- 986
				p, -- 986
				view, -- 986
				self.cam, -- 986
				self.time -- 986
			) -- 986
			self.sceneFx:drawWorldFx( -- 987
				self.fgDraw, -- 987
				self.fgGlow, -- 987
				self.worldArt, -- 987
				p, -- 987
				self.cam -- 987
			) -- 987
		end -- 987
		if view.visualMode ~= "museum" then -- 987
			local pose -- 992
			for ____, pl in ipairs(self.plugins) do -- 993
				if pl.drawPartyPose ~= nil then -- 993
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 995
					if pose ~= nil then -- 995
						break -- 996
					end -- 996
				end -- 996
			end -- 996
			self.actors:drawAll( -- 999
				self.worldOverlayDraw, -- 999
				self.fgGlow, -- 999
				self.worldArt, -- 999
				p, -- 999
				self.cam, -- 999
				pose -- 999
			) -- 999
		end -- 999
		do -- 999
			i = 0 -- 1001
			while i < #self.plugins do -- 1001
				local pl = self.plugins[i + 1] -- 1002
				if pl.drawActorsOverlay ~= nil then -- 1002
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1004
				end -- 1004
				i = i + 1 -- 1001
			end -- 1001
		end -- 1001
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1007
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1010
		if view.visualMode == "pixel" then -- 1010
			self.worldFacade:drawInteriorCutaways( -- 1014
				self.worldOverlayDraw, -- 1014
				self.worldArt, -- 1014
				p, -- 1014
				self.cam, -- 1014
				worldDt -- 1014
			) -- 1014
			self.stage:drawForegroundFraming( -- 1015
				self.worldOverlayDraw, -- 1015
				w, -- 1015
				h, -- 1015
				p, -- 1015
				self.cam -- 1015
			) -- 1015
			self.escortWorld:drawForegroundFraming( -- 1016
				self.worldOverlayDraw, -- 1016
				self.fgGlow, -- 1016
				self.worldArt, -- 1016
				p, -- 1016
				self.cam, -- 1016
				self.time -- 1016
			) -- 1016
			self.sceneFx:drawForegroundWeather( -- 1017
				self.fgGlow, -- 1017
				p, -- 1017
				self.cam, -- 1017
				w, -- 1017
				h -- 1017
			) -- 1017
		end -- 1017
	end -- 1017
	self.atmosphereGrade:update( -- 1020
		worldDt, -- 1020
		p, -- 1020
		view, -- 1020
		use3D, -- 1020
		camCue -- 1020
	) -- 1020
	self.atmosphereGrade:drawOverlay( -- 1021
		self.worldOverlayDraw, -- 1021
		self.fgGlow, -- 1021
		p, -- 1021
		view, -- 1021
		w, -- 1021
		h, -- 1021
		use3D, -- 1021
		camCue -- 1021
	) -- 1021
	self.vfx:drawScreenVfx( -- 1022
		self.fgGlow, -- 1022
		w, -- 1022
		h, -- 1022
		p.room.key, -- 1022
		not use3D and view.visualMode ~= "pixel" -- 1022
	) -- 1022
	local action = {type = "none"} -- 1025
	if p.paused then -- 1025
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1027
		action = self.menus:updateAndDrawPause( -- 1031
			safeDt, -- 1032
			input, -- 1033
			self.uiDraw, -- 1034
			self.uiInkDraw, -- 1035
			self.uiArt, -- 1036
			self.uiGlow, -- 1037
			self.texts, -- 1038
			uiW, -- 1039
			uiH, -- 1040
			uiScale, -- 1041
			view.assistHintsEnabled, -- 1042
			function() -- 1043
				local next = self.contract:toggleAssistHints() -- 1044
				input.settings.assistHints = next -- 1045
				saveControlSettings(input.settings) -- 1046
			end, -- 1043
			self.stageVp.safeUi, -- 1048
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1049
			view.roguelike.active, -- 1050
			function() -- 1051
				self.roguelikeUi:openLedger() -- 1052
			end, -- 1051
			canSaveCurrent, -- 1054
			p.room.key == "tutorial" -- 1055
		) -- 1055
	else -- 1055
		local cutsceneHandled = false -- 1059
		do -- 1059
			i = 0 -- 1060
			while i < #self.plugins do -- 1060
				local pl = self.plugins[i + 1] -- 1061
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1061
					self.uiDraw, -- 1063
					self.uiInkDraw, -- 1063
					self.uiArt, -- 1063
					self.uiGlow, -- 1063
					ctx -- 1063
				) then -- 1063
					cutsceneHandled = true -- 1064
				end -- 1064
				i = i + 1 -- 1060
			end -- 1060
		end -- 1060
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1068
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1069
		if storyDlgActive and input.uiPressed then -- 1069
			p:advanceStoryDialog() -- 1071
			input.uiPressed = false -- 1072
			input.fire.pressed = false -- 1073
		end -- 1073
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1075
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1076
		if not cutsceneHandled and not roguelikeModal then -- 1076
			local ____touchOverlayVisible_21 -- 1078
			if touchOverlayVisible then -- 1078
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1078
			else -- 1078
				____touchOverlayVisible_21 = 0 -- 1078
			end -- 1078
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1078
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1079
			local ____useHudPtr_22 -- 1080
			if useHudPtr then -- 1080
				____useHudPtr_22 = input.uiInside -- 1080
			else -- 1080
				____useHudPtr_22 = input.inside -- 1080
			end -- 1080
			local hudPtrInside = ____useHudPtr_22 -- 1080
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1081
			if not storyDlgActive then -- 1081
				self.hud:draw( -- 1083
					self.uiDraw, -- 1084
					self.uiInkDraw, -- 1085
					self.uiArt, -- 1086
					self.uiGlow, -- 1087
					self.texts, -- 1088
					p, -- 1089
					self.cam, -- 1090
					self.vfx, -- 1091
					self.narrative.letterbox, -- 1092
					uiScale, -- 1093
					view.assistHintsEnabled, -- 1094
					true, -- 1095
					input.inputMode, -- 1096
					input.gamepadLayout, -- 1097
					self.stageVp.safeUi, -- 1098
					input.retryHoldProgress, -- 1099
					touchOverlayVisible, -- 1100
					hudPtr, -- 1101
					hudPtrInside, -- 1102
					touchPauseAvoidUi -- 1103
				) -- 1103
			end -- 1103
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1103
				local wpAlpha = math.max( -- 1112
					0, -- 1112
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1112
				) -- 1112
				self.waypoints:draw( -- 1113
					safeDt, -- 1114
					self.uiDraw, -- 1115
					self.uiInkDraw, -- 1116
					self.uiArt, -- 1117
					self.uiGlow, -- 1118
					self.texts, -- 1119
					p, -- 1120
					self.cam, -- 1121
					guideState.waypoints, -- 1122
					uiW, -- 1123
					uiH, -- 1124
					uiScale, -- 1125
					input.inputMode, -- 1126
					self.stageVp.safeUi, -- 1127
					touchOverlayVisible, -- 1128
					self.hud:hasActiveWorldPrompt(), -- 1129
					wpAlpha -- 1130
				) -- 1130
			end -- 1130
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1133
			local savedBannerT = self.narrative.bannerT -- 1134
			if suppressBanner then -- 1134
				self.narrative.bannerT = 0 -- 1136
			end -- 1136
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1138
			self.narrative:draw( -- 1139
				self.uiDraw, -- 1140
				self.uiInkDraw, -- 1141
				self.uiGlow, -- 1142
				self.uiArt, -- 1143
				self.texts, -- 1144
				p, -- 1145
				uiW, -- 1146
				uiH, -- 1147
				view.assistHintsEnabled, -- 1148
				input.inputMode, -- 1149
				input.gamepadLayout, -- 1150
				self.stageVp.safeUi, -- 1151
				self.cam, -- 1152
				uiScale, -- 1153
				self.hud:getInteractPromptHit() ~= nil, -- 1154
				use3D, -- 1155
				hasRouteTrackTop, -- 1156
				guideState -- 1157
			) -- 1157
			if suppressBanner then -- 1157
				self.narrative.bannerT = savedBannerT -- 1160
			end -- 1160
		elseif cutsceneHandled then -- 1160
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1160
				self.waypoints:draw( -- 1165
					safeDt, -- 1166
					self.uiDraw, -- 1167
					self.uiInkDraw, -- 1168
					self.uiArt, -- 1169
					self.uiGlow, -- 1170
					self.texts, -- 1171
					p, -- 1172
					self.cam, -- 1173
					guideState.waypoints, -- 1174
					uiW, -- 1175
					uiH, -- 1176
					uiScale, -- 1177
					input.inputMode, -- 1178
					self.stageVp.safeUi, -- 1179
					touchOverlayVisible, -- 1180
					false, -- 1181
					0.96 -- 1182
				) -- 1182
				self.narrative:drawPrologueEscapeGuide( -- 1184
					self.uiDraw, -- 1185
					self.uiInkDraw, -- 1186
					self.uiGlow, -- 1187
					self.uiArt, -- 1188
					self.texts, -- 1189
					p, -- 1190
					uiW, -- 1191
					uiH, -- 1192
					input.inputMode, -- 1193
					input.gamepadLayout, -- 1194
					self.stageVp.safeUi, -- 1195
					guideState -- 1196
				) -- 1196
			end -- 1196
			self.narrative:drawCutsceneDialogue( -- 1200
				self.uiDraw, -- 1201
				self.uiInkDraw, -- 1202
				self.uiArt, -- 1203
				self.texts, -- 1204
				p, -- 1205
				uiW, -- 1206
				uiH, -- 1207
				self.stageVp.safeUi, -- 1208
				self.uiGlow -- 1209
			) -- 1209
		end -- 1209
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1213
		do -- 1213
			i = 0 -- 1214
			while i < #self.plugins do -- 1214
				local pl = self.plugins[i + 1] -- 1215
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1215
					self.uiDraw, -- 1217
					self.uiInkDraw, -- 1217
					self.uiArt, -- 1217
					self.uiGlow, -- 1217
					ctx -- 1217
				) then -- 1217
					suppressReticle = true -- 1218
				end -- 1218
				i = i + 1 -- 1214
			end -- 1214
		end -- 1214
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1214
			self.uiDraw, -- 1222
			self.uiInkDraw, -- 1222
			self.uiArt, -- 1222
			self.uiGlow, -- 1222
			ctx -- 1222
		) then -- 1222
			suppressReticle = true -- 1223
		end -- 1223
		local ____temp_26 = not suppressReticle -- 1225
		if ____temp_26 then -- 1225
			local ____temp_25 = p.room.key == "tutorial" -- 1225
			if ____temp_25 then -- 1225
				local ____opt_23 = p.tutorialGuide -- 1225
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1225
			end -- 1225
			____temp_26 = not ____temp_25 -- 1225
		end -- 1225
		if ____temp_26 then -- 1225
			self.hud:drawReticleOverlay( -- 1226
				self.uiInkDraw, -- 1227
				self.uiArt, -- 1228
				self.uiGlow, -- 1229
				p, -- 1230
				self.cam, -- 1231
				self.vfx, -- 1232
				self.narrative.letterbox, -- 1233
				uiScale, -- 1234
				input:isTouchMode() -- 1235
			) -- 1235
		end -- 1235
		if p.room.key == "tutorial" then -- 1235
			action = self:drawTutorialStageUi( -- 1241
				p, -- 1241
				input, -- 1241
				uiW, -- 1241
				uiH, -- 1241
				uiScale, -- 1241
				touchOverlayVisible -- 1241
			) -- 1241
		else -- 1241
			self:updateAndDrawJitTip( -- 1244
				p, -- 1245
				input, -- 1246
				uiDt, -- 1247
				uiW, -- 1248
				uiH, -- 1249
				uiScale, -- 1250
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1251
			) -- 1251
		end -- 1251
		if view.isRehearsal then -- 1251
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1257
			drawSilkVeil( -- 1258
				self.uiDraw, -- 1258
				self.uiArt, -- 1258
				"rehearsal_tag_veil", -- 1258
				uiW * 0.5, -- 1258
				uiH - 22 - self.stageVp.safeUi.top, -- 1258
				168, -- 1258
				26, -- 1258
				PALETTE.inkWarm, -- 1258
				0.74, -- 1258
				8 -- 1258
			) -- 1258
			self.texts:put( -- 1259
				"xs", -- 1259
				badgeText, -- 1259
				uiW * 0.5, -- 1259
				uiH - 22 - self.stageVp.safeUi.top, -- 1259
				toColor(PALETTE.amberCore), -- 1259
				0.5, -- 1259
				0.5, -- 1259
				"Center", -- 1259
				1.2, -- 1259
				0.92, -- 1259
				0.08 -- 1259
			) -- 1259
		end -- 1259
	end -- 1259
	self:drawToast(uiW) -- 1263
	self:finishFrame() -- 1264
	return action -- 1265
end -- 761
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1269
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1277
	local ____useUiPtr_27 -- 1278
	if useUiPtr then -- 1278
		____useUiPtr_27 = input.uiInside -- 1278
	else -- 1278
		____useUiPtr_27 = input.inside -- 1278
	end -- 1278
	local ptrInside = ____useUiPtr_27 -- 1278
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1279
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1280
	local ____opt_28 = p.tutorialGuide -- 1280
	if (____opt_28 and ____opt_28.completed) == true then -- 1280
		local dlgW = math.min(580, uiW - 96) -- 1284
		local dlgH = 264 -- 1285
		local dlgX = (uiW - dlgW) * 0.5 -- 1286
		local dlgY = (uiH - dlgH) * 0.5 -- 1287
		local btnW = 204 -- 1288
		local btnH = 42 -- 1289
		local btnGap = 28 -- 1290
		local btnY = dlgY + 34 -- 1291
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1292
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1293
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1294
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1295
		if input.navLeft or input.navPrevTab then -- 1295
			self.tutorialDoneSel = 0 -- 1298
		elseif input.navRight or input.navNextTab then -- 1298
			self.tutorialDoneSel = 1 -- 1300
		elseif hit0 then -- 1300
			self.tutorialDoneSel = 0 -- 1302
		elseif hit1 then -- 1302
			self.tutorialDoneSel = 1 -- 1304
		end -- 1304
		self.uiDraw:drawRect( -- 1307
			Rect(0, 0, uiW, uiH), -- 1307
			Color(7, 10, 16, 178) -- 1307
		) -- 1307
		self.uiDraw:drawRect( -- 1308
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1308
			Color(14, 18, 28, 246) -- 1308
		) -- 1308
		drawFiligreeCorners( -- 1309
			self.uiInkDraw, -- 1309
			self.uiArt, -- 1309
			"tut_done_frame", -- 1309
			dlgX, -- 1309
			dlgY, -- 1309
			dlgW, -- 1309
			dlgH, -- 1309
			PALETTE.amberCore, -- 1309
			0.88, -- 1309
			28, -- 1309
			true, -- 1309
			5 -- 1309
		) -- 1309
		self.texts:put( -- 1310
			"lg", -- 1310
			"初演成器 · 准备启程", -- 1310
			uiW * 0.5, -- 1310
			dlgY + dlgH - 42, -- 1310
			toColor(PALETTE.textBright), -- 1310
			0.5, -- 1310
			0.5, -- 1310
			"Center", -- 1310
			3, -- 1310
			0.98, -- 1310
			0.1 -- 1310
		) -- 1310
		drawHairline( -- 1311
			self.uiInkDraw, -- 1311
			self.uiArt, -- 1311
			"tut_done_div", -- 1311
			uiW * 0.5, -- 1311
			dlgY + dlgH - 70, -- 1311
			dlgW - 88, -- 1311
			PALETTE.silkDim, -- 1311
			0.58, -- 1311
			true, -- 1311
			4 -- 1311
		) -- 1311
		self.texts:put( -- 1312
			"sm", -- 1312
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1312
			uiW * 0.5, -- 1312
			dlgY + dlgH - 106, -- 1312
			toColor(PALETTE.amberCore), -- 1312
			0.5, -- 1312
			0.5, -- 1312
			"Center", -- 1312
			0.8, -- 1312
			0.96, -- 1312
			0.08 -- 1312
		) -- 1312
		self.texts:put( -- 1313
			"xs", -- 1313
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1313
			uiW * 0.5, -- 1313
			dlgY + dlgH - 134, -- 1313
			toColor(PALETTE.textMid), -- 1313
			0.5, -- 1313
			0.5, -- 1313
			"Center", -- 1313
			0.4, -- 1313
			0.9, -- 1313
			0.08 -- 1313
		) -- 1313
		local function drawBtn(box, label, selected, primary) -- 1315
			if selected and primary then -- 1315
				fillRadialGlow( -- 1317
					self.uiGlow, -- 1317
					box.x + box.width * 0.5, -- 1317
					box.y + box.height * 0.5, -- 1317
					box.width * 0.55, -- 1317
					28, -- 1317
					toColor(PALETTE.rouge, 54), -- 1317
					Color(182, 58, 56, 0), -- 1317
					12 -- 1317
				) -- 1317
			end -- 1317
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1319
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1322
			self.uiInkDraw:drawRect( -- 1323
				box, -- 1323
				fill, -- 1323
				selected and 1.3 or 0.9, -- 1323
				toColor(bd, selected and 238 or 145) -- 1323
			) -- 1323
			self.texts:put( -- 1324
				"sm", -- 1324
				label, -- 1324
				box.x + box.width * 0.5, -- 1324
				box.y + box.height * 0.5, -- 1324
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1324
				0.5, -- 1324
				0.5, -- 1324
				"Center", -- 1324
				1.4, -- 1324
				selected and 1 or 0.86, -- 1324
				0.08 -- 1324
			) -- 1324
		end -- 1315
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1326
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1327
		if input.navBack or input.uiRightPressed then -- 1327
			self:playMenuUiSound("back") -- 1330
			return {type = "toTitle"} -- 1331
		end -- 1331
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1331
			input.fire.pressed = false -- 1334
			input.uiPressed = false -- 1335
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1336
			self:playMenuUiSound(goStart and "start" or "back") -- 1337
			return {type = goStart and "start" or "toTitle"} -- 1338
		end -- 1338
		return {type = "none"} -- 1340
	end -- 1340
	local safe = self.stageVp.safeUi -- 1344
	local btnW = 78 -- 1345
	local btnH = 26 -- 1346
	local gap = 8 -- 1347
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1348
	local rightEdge = uiW - 32 - safe.right -- 1349
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1350
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1351
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1352
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1353
	self.uiDraw:drawRect( -- 1355
		resetBox, -- 1355
		Color(14, 18, 28, resetHover and 228 or 178), -- 1355
		0.9, -- 1355
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1355
	) -- 1355
	self.texts:put( -- 1356
		"xs", -- 1356
		"重练本节", -- 1356
		resetBox.x + btnW * 0.5, -- 1356
		topY, -- 1356
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1356
		0.5, -- 1356
		0.5, -- 1356
		"Center", -- 1356
		0.4, -- 1356
		0.94, -- 1356
		0.08 -- 1356
	) -- 1356
	self.uiDraw:drawRect( -- 1358
		skipBox, -- 1358
		Color(24, 18, 22, skipHover and 232 or 184), -- 1358
		0.9, -- 1358
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1358
	) -- 1358
	self.texts:put( -- 1359
		"xs", -- 1359
		"跳过本节", -- 1359
		skipBox.x + btnW * 0.5, -- 1359
		topY, -- 1359
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1359
		0.5, -- 1359
		0.5, -- 1359
		"Center", -- 1359
		0.4, -- 1359
		0.96, -- 1359
		0.08 -- 1359
	) -- 1359
	if clicked and resetHover then -- 1359
		input.fire.pressed = false -- 1362
		input.fire.held = false -- 1363
		input.uiPressed = false -- 1364
		self:playMenuUiSound("toggle") -- 1365
		return {type = "tutorialResetStep"} -- 1366
	end -- 1366
	if clicked and skipHover then -- 1366
		input.fire.pressed = false -- 1369
		input.fire.held = false -- 1370
		input.uiPressed = false -- 1371
		self:playMenuUiSound("confirm") -- 1372
		return {type = "tutorialSkipStep"} -- 1373
	end -- 1373
	return {type = "none"} -- 1375
end -- 1269
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1379
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1379
		input.settings.reloadTipSeen = true -- 1390
		saveControlSettings(input.settings) -- 1391
		if self.jitTip.activeKind == "reload" then -- 1391
			self.jitTip:dismiss() -- 1393
		end -- 1393
	end -- 1393
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1393
		input.settings.craftTipSeen = true -- 1397
		saveControlSettings(input.settings) -- 1398
		if self.jitTip.activeKind == "craft" then -- 1398
			self.jitTip:dismiss() -- 1400
		end -- 1400
	end -- 1400
	if not input.settings.assistHints then -- 1400
		self.jitTip:dismiss() -- 1405
		return -- 1406
	end -- 1406
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1406
		return -- 1410
	end -- 1410
	if self.jitTip.activeKind == nil then -- 1410
		local ____opt_30 = p.room.campaign -- 1410
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1410
			self.jitTip:show("reload") -- 1415
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1415
			self.jitTip:show("craft") -- 1417
		end -- 1417
	end -- 1417
	local kind = self.jitTip.activeKind -- 1421
	if kind == nil then -- 1421
		return -- 1422
	end -- 1422
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1424
	local ____useUiPtr_32 -- 1425
	if useUiPtr then -- 1425
		____useUiPtr_32 = input.uiInside -- 1425
	else -- 1425
		____useUiPtr_32 = input.inside -- 1425
	end -- 1425
	local ptrInside = ____useUiPtr_32 -- 1425
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1426
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1427
	local res = self.jitTip:updateAndDraw( -- 1429
		{ -- 1430
			dt = uiDt, -- 1431
			inside = ptrInside, -- 1432
			pointer = ptr, -- 1433
			click = clicked, -- 1434
			mode = input.inputMode, -- 1435
			layout = input.settings.gamepadLayout, -- 1436
			safe = self.stageVp.safeUi -- 1437
		}, -- 1437
		self.uiDraw, -- 1439
		self.uiInkDraw, -- 1440
		self.uiArt, -- 1441
		self.uiGlow, -- 1442
		self.texts, -- 1443
		uiW, -- 1444
		uiH, -- 1445
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1446
	) -- 1446
	if res == "dismissed" then -- 1446
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1446
			input.settings.reloadTipSeen = true -- 1451
			saveControlSettings(input.settings) -- 1452
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1452
			input.settings.craftTipSeen = true -- 1454
			saveControlSettings(input.settings) -- 1455
		end -- 1455
		if clicked then -- 1455
			input.fire.pressed = false -- 1458
			input.uiPressed = false -- 1459
		end -- 1459
	elseif res == "consumed" and clicked then -- 1459
		input.fire.pressed = false -- 1462
		input.uiPressed = false -- 1463
	end -- 1463
end -- 1379
return ____exports -- 1379