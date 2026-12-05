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
	self.menus.onUiSound = function(____, kind) -- 131
		self:playMenuUiSound(kind) -- 132
	end -- 131
	self.menus.onAudioSettingsChanged = function(____, inp) -- 134
		self.audio:applyUserVolumes(inp.settings) -- 135
	end -- 134
	self.menus.onAssistSettingsChanged = function(____, inp) -- 137
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 138
	end -- 137
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 140
		if rowId == "modeLock" then -- 141
			if inp:isModeLocked() then -- 142
				self:showToast( -- 143
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 143
					2.2 -- 143
				) -- 143
			else -- 143
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 145
			end -- 145
		elseif rowId == "modeSelect" then -- 147
			self:showToast( -- 148
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 148
				2.4 -- 148
			) -- 148
		end -- 148
	end -- 140
	local additive = BlendFunc("SrcAlpha", "One") -- 152
	self.bgDraw = DrawNode() -- 154
	self.bgDraw.order = 10 -- 155
	self.bgDraw:addTo(self.layerRoot) -- 156
	self.escortTowerDraw = DrawNode() -- 159
	self.escortTowerDraw.order = 13 -- 160
	self.escortTowerDraw:addTo(self.layerRoot) -- 161
	self.bgGlow = DrawNode() -- 163
	self.bgGlow.order = 15 -- 164
	self.bgGlow.blendFunc = additive -- 165
	self.bgGlow:addTo(self.layerRoot) -- 166
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 168
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 169
	self.groundDraw = DrawNode() -- 171
	self.groundDraw.order = 20 -- 172
	self.groundDraw:addTo(self.layerRoot) -- 173
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 174
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 175
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 176
	self.worldOverlayDraw = DrawNode() -- 177
	self.worldOverlayDraw.order = 33 -- 178
	self.worldOverlayDraw:addTo(self.layerRoot) -- 179
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 180
	self.fgDraw = DrawNode() -- 182
	self.fgDraw.order = 30 -- 183
	self.fgDraw:addTo(self.layerRoot) -- 184
	self.fgGlow = DrawNode() -- 186
	self.fgGlow.order = 35 -- 187
	self.fgGlow.blendFunc = additive -- 188
	self.fgGlow:addTo(self.layerRoot) -- 189
	self.uiLayer = Node() -- 191
	self.uiLayer.order = 40 -- 192
	self.uiLayer:addTo(self.layerRoot) -- 193
	self.uiDraw = DrawNode() -- 195
	self.uiDraw.order = 0 -- 196
	self.uiDraw:addTo(self.uiLayer) -- 197
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 199
	self.uiInkDraw = DrawNode() -- 201
	self.uiInkDraw.order = 4 -- 202
	self.uiInkDraw:addTo(self.uiLayer) -- 203
	self.uiGlow = DrawNode() -- 205
	self.uiGlow.order = 6 -- 206
	self.uiGlow.blendFunc = additive -- 207
	self.uiGlow:addTo(self.uiLayer) -- 208
	self.uiMask = DrawNode() -- 210
	self.uiMask.order = 8 -- 211
	self.uiMask:addTo(self.uiLayer) -- 212
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 214
	self.roguelikeUi = __TS__New( -- 218
		RoguelikeUiPlugin, -- 218
		self.contract, -- 219
		function() return self.hud.talentSelected end, -- 220
		function(idx) -- 221
			self.hud.talentSelected = idx -- 222
		end -- 221
	) -- 221
	self.hud.roguelikeUiHandled = true -- 225
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 226
		w, -- 227
		h, -- 227
		count, -- 227
		touchMode, -- 227
		safeTop -- 227
	) end -- 226
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 241
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 242
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 243
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 244
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 245
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 246
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 247
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 248
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 249
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 250
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 251
end -- 116
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 255
	local i = 0 -- 256
	do -- 256
		i = 0 -- 257
		while i < #self.plugins do -- 257
			if self.plugins[i + 1].id == plugin.id then -- 258
				self.plugins[i + 1] = plugin -- 259
				self:syncRuntimeHooks() -- 260
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 261
					plugin:onBindPlay( -- 262
						self.boundPlay, -- 262
						self.contract:peekSnapshot(self.boundPlay) -- 262
					) -- 262
				end -- 262
				return -- 264
			end -- 264
			i = i + 1 -- 257
		end -- 257
	end -- 257
	local ____self_plugins_0 = self.plugins -- 267
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 267
	self:syncRuntimeHooks() -- 268
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 269
		plugin:onBindPlay( -- 270
			self.boundPlay, -- 270
			self.contract:peekSnapshot(self.boundPlay) -- 270
		) -- 270
	end -- 270
end -- 255
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 275
	local w = 0 -- 276
	local i = 0 -- 277
	do -- 277
		i = 0 -- 278
		while i < #self.plugins do -- 278
			if self.plugins[i + 1].id ~= id then -- 279
				self.plugins[w + 1] = self.plugins[i + 1] -- 280
				w = w + 1 -- 281
			end -- 281
			i = i + 1 -- 278
		end -- 278
	end -- 278
	__TS__ArraySetLength(self.plugins, w) -- 284
	self:syncRuntimeHooks() -- 285
end -- 275
function WatchFrontend.prototype.getPlugin(self, id) -- 289
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 290
		return self.roguelikeUi -- 291
	end -- 291
	local i = 0 -- 293
	do -- 293
		i = 0 -- 294
		while i < #self.plugins do -- 294
			if self.plugins[i + 1].id == id then -- 295
				return self.plugins[i + 1] -- 296
			end -- 296
			i = i + 1 -- 294
		end -- 294
	end -- 294
	return nil -- 299
end -- 289
function WatchFrontend.prototype.getPlugins(self) -- 302
	return self.plugins -- 303
end -- 302
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 307
	local pl = self:getPlugin("fe-02-reload-wheel") -- 308
	if pl == nil or pl.getState == nil then -- 309
		return nil -- 310
	end -- 310
	local st = pl:getState() -- 312
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 313
end -- 307
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 316
	local pl = self:getPlugin("fe-02-craft-bench") -- 317
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 318
end -- 316
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 321
	local pl = self:getPlugin("fe-02-craft-bench") -- 322
	local ____temp_1 -- 323
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 323
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 323
	else -- 323
		____temp_1 = false -- 323
	end -- 323
	return ____temp_1 -- 323
end -- 321
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 326
	local pl = self:getPlugin("fe-02-craft-bench") -- 327
	local ____temp_2 -- 328
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 328
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 328
	else -- 328
		____temp_2 = false -- 328
	end -- 328
	return ____temp_2 -- 328
end -- 326
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 336
	local g = _G -- 337
	local ____temp_3 -- 338
	if g.package ~= nil then -- 338
		____temp_3 = g.package.loaded -- 338
	else -- 338
		____temp_3 = nil -- 338
	end -- 338
	local loaded = ____temp_3 -- 338
	if loaded == nil then -- 339
		return -- 340
	end -- 340
	local rawFe = loaded["watch.fe"] -- 342
	if rawFe ~= nil and type(rawFe) == "table" then -- 343
		local watchFe = rawFe -- 344
		if watchFe.contract ~= self.contract then -- 345
			watchFe.contract = self.contract -- 346
			watchFe.audio = self.audio -- 347
			watchFe.soundscape = self.soundscape -- 348
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 349
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 350
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 351
		end -- 351
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 353
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 354
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 355
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 356
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 357
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 358
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 359
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 360
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 361
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 362
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 363
		watchFe.roguelikeUi = self.roguelikeUi -- 364
	end -- 364
end -- 336
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 368
	local scale = math.max( -- 369
		0.25, -- 369
		math.min(w / 1280, h / 720) -- 369
	) -- 369
	self.uiLayer.scaleX = scale -- 370
	self.uiLayer.scaleY = scale -- 371
	return scale -- 372
end -- 368
function WatchFrontend.prototype.setVisible(self, v) -- 376
	self.layerRoot.visible = v -- 377
	self.stageMatte.visible = v -- 378
	if not v then -- 379
		self.xiaoman3d:hide() -- 380
		self.cam.projection = nil -- 381
		self.texts:hideAll() -- 382
	end -- 382
end -- 376
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 387
	self:syncRuntimeHooks() -- 388
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 389
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 390
	self.boundPlay = p -- 391
	p.useEscortDeathSummary = true -- 392
	p:openTalentDraft() -- 393
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 394
	self.xiaoman3d:hide() -- 395
	self.cam.projection = nil -- 396
	self.cam:snap(p, w, h) -- 397
	self.adapter:reset(p) -- 398
	self.contract:resetForRoom(p) -- 399
	self.audio:stopRoomTransient() -- 400
	self.soundscape:resetForRoom(p) -- 401
	self.actors:reset(p) -- 402
	self.sceneFx:reset(p.room.key) -- 403
	self.atmosphereGrade:reset() -- 404
	self.outsideMemory3dTimer = -1 -- 405
	self.outsideMemory3dDone = false -- 406
	self.occlusion:reset() -- 407
	self.vfx:reset() -- 408
	self.hud:reset(p) -- 409
	self.waypoints:reset() -- 410
	self.jitTip:dismiss() -- 411
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 412
	local initView = self.contract:peekSnapshot(p) -- 414
	if #self.plugins > 0 then -- 415
		local i = 0 -- 416
		do -- 416
			i = 0 -- 417
			while i < #self.plugins do -- 417
				local pl = self.plugins[i + 1] -- 418
				if pl.onBindPlay ~= nil then -- 419
					pl:onBindPlay(p, initView) -- 420
				end -- 420
				i = i + 1 -- 417
			end -- 417
		end -- 417
	end -- 417
	self.roguelikeUi:onBindPlay(p, initView) -- 424
end -- 387
function WatchFrontend.prototype.clearAll(self) -- 427
	self.bgDraw:clear() -- 428
	self.escortTowerDraw:clear() -- 429
	self.bgGlow:clear() -- 430
	self.groundDraw:clear() -- 431
	self.fgDraw:clear() -- 432
	self.worldOverlayDraw:clear() -- 433
	self.fgGlow:clear() -- 434
	self.uiDraw:clear() -- 435
	self.uiInkDraw:clear() -- 436
	self.uiGlow:clear() -- 437
	self.uiMask:clear() -- 438
	self.backdropArt:beginFrame() -- 439
	self.groundArt:beginFrame() -- 440
	self.dioramaBg:beginFrame() -- 441
	self.dioramaWorld:beginFrame() -- 442
	self.dioramaFg:beginFrame() -- 443
	self.worldArt:beginFrame() -- 444
	self.uiArt:beginFrame() -- 445
	self.texts:beginFrame() -- 446
end -- 427
function WatchFrontend.prototype.finishFrame(self) -- 449
	self.backdropArt:endFrame() -- 450
	self.groundArt:endFrame() -- 451
	self.dioramaBg:endFrame() -- 452
	self.dioramaWorld:endFrame() -- 453
	self.dioramaFg:endFrame() -- 454
	self.worldArt:endFrame() -- 455
	self.uiArt:endFrame() -- 456
	self.texts:endFrame() -- 457
end -- 449
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 461
	self.stageVp = vp -- 462
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 463
	self:drawStageMatte(vp) -- 464
end -- 461
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 468
	self.stageMatte:clear() -- 469
	local sx = vp.stageX -- 470
	local sy = vp.stageY -- 471
	local sw = vp.stageW -- 472
	local sh = vp.stageH -- 473
	local rightX = sx + sw -- 474
	local topY = sy + sh -- 475
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 476
		return -- 477
	end -- 477
	local ink = toColor(PALETTE.inkVoid, 255) -- 479
	local line = toColor(PALETTE.silkDim, 92) -- 480
	if sx > 0 then -- 481
		self.stageMatte:drawRect( -- 482
			Rect(0, 0, sx, vp.fullH), -- 482
			ink -- 482
		) -- 482
	end -- 482
	if rightX < vp.fullW then -- 484
		self.stageMatte:drawRect( -- 485
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 485
			ink -- 485
		) -- 485
	end -- 485
	if sy > 0 then -- 487
		self.stageMatte:drawRect( -- 488
			Rect(sx, 0, sw, sy), -- 488
			ink -- 488
		) -- 488
	end -- 488
	if topY < vp.fullH then -- 490
		self.stageMatte:drawRect( -- 491
			Rect(sx, topY, sw, vp.fullH - topY), -- 491
			ink -- 491
		) -- 491
	end -- 491
	if not vp.isPortrait then -- 493
		if sx > 0 or rightX < vp.fullW then -- 494
			self.stageMatte:drawSegment( -- 495
				Vec2(sx, sy), -- 495
				Vec2(sx, topY), -- 495
				1, -- 495
				line -- 495
			) -- 495
			self.stageMatte:drawSegment( -- 496
				Vec2(rightX, sy), -- 496
				Vec2(rightX, topY), -- 496
				1, -- 496
				line -- 496
			) -- 496
		end -- 496
		if sy > 0 or topY < vp.fullH then -- 498
			self.stageMatte:drawSegment( -- 499
				Vec2(sx, sy), -- 499
				Vec2(rightX, sy), -- 499
				1, -- 499
				line -- 499
			) -- 499
			self.stageMatte:drawSegment( -- 500
				Vec2(sx, topY), -- 500
				Vec2(rightX, topY), -- 500
				1, -- 500
				line -- 500
			) -- 500
		end -- 500
	end -- 500
end -- 468
function WatchFrontend.prototype.showToast(self, text, duration) -- 506
	if duration == nil then -- 506
		duration = 1.8 -- 506
	end -- 506
	self.toastText = text -- 507
	self.toastTimer = duration -- 508
end -- 506
function WatchFrontend.prototype.getToastText(self) -- 511
	return self.toastTimer > 0 and self.toastText or "" -- 512
end -- 511
function WatchFrontend.prototype.drawToast(self, uiW) -- 515
	if self.toastTimer <= 0 or self.toastText == "" then -- 516
		return -- 517
	end -- 517
	local alpha = math.min(1, self.toastTimer * 2.4) -- 519
	local cx = uiW * 0.5 -- 520
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 521
	local veilW = math.max( -- 522
		340, -- 522
		math.min( -- 522
			uiW - 80, -- 522
			visualTextWidth(self.toastText, 18) + 84 -- 522
		) -- 522
	) -- 522
	drawSilkVeil( -- 523
		self.uiDraw, -- 523
		self.uiArt, -- 523
		"fe_toast_veil", -- 523
		cx, -- 523
		cy, -- 523
		veilW, -- 523
		40, -- 523
		PALETTE.inkWarm, -- 523
		0.88 * alpha, -- 523
		9 -- 523
	) -- 523
	self.texts:put( -- 524
		"sm", -- 524
		self.toastText, -- 524
		cx, -- 524
		cy, -- 524
		toColor(PALETTE.amberCore), -- 524
		0.5, -- 524
		0.5, -- 524
		"Center", -- 524
		1.4, -- 524
		0.96 * alpha, -- 524
		0.08 -- 524
	) -- 524
end -- 515
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 528
	local uiScale = math.max( -- 529
		0.25, -- 529
		math.min(w / 1280, h / 720) -- 529
	) -- 529
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 530
end -- 528
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 534
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 535
		return false -- 537
	end -- 537
	local useUiPtr = input.uiInside or input.uiPressed -- 539
	local ____useUiPtr_4 -- 540
	if useUiPtr then -- 540
		____useUiPtr_4 = input.uiInside -- 540
	else -- 540
		____useUiPtr_4 = input.inside -- 540
	end -- 540
	local inside = ____useUiPtr_4 -- 540
	local ____useUiPtr_5 -- 541
	if useUiPtr then -- 541
		____useUiPtr_5 = input.uiPressed -- 541
	else -- 541
		____useUiPtr_5 = input.fire.pressed -- 541
	end -- 541
	local pressed = ____useUiPtr_5 -- 541
	if not inside or not pressed then -- 542
		return false -- 543
	end -- 543
	local uiScale = math.max( -- 545
		0.25, -- 545
		math.min(w / 1280, h / 720) -- 545
	) -- 545
	local rawX = useUiPtr and input.uiX or input.mx -- 546
	local rawY = useUiPtr and input.uiY or input.my -- 547
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 548
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 549
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 550
	return rect.width > 0 and rect:containsPoint(pointer) -- 551
end -- 534
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 555
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 556
		return "none" -- 558
	end -- 558
	local hit = self.hud:getInteractPromptHit() -- 560
	if hit == nil then -- 561
		return "none" -- 562
	end -- 562
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 564
	local ____useUiPtr_6 -- 565
	if useUiPtr then -- 565
		____useUiPtr_6 = input.uiInside -- 565
	else -- 565
		____useUiPtr_6 = input.inside -- 565
	end -- 565
	local inside = ____useUiPtr_6 -- 565
	local ____useUiPtr_7 -- 566
	if useUiPtr then -- 566
		____useUiPtr_7 = input.uiPressed -- 566
	else -- 566
		____useUiPtr_7 = input.fire.pressed -- 566
	end -- 566
	local pressed = ____useUiPtr_7 -- 566
	local ____useUiPtr_8 -- 567
	if useUiPtr then -- 567
		____useUiPtr_8 = input.uiHeld -- 567
	else -- 567
		____useUiPtr_8 = input.fire.held -- 567
	end -- 567
	local held = ____useUiPtr_8 -- 567
	if not inside then -- 568
		return "none" -- 569
	end -- 569
	if hit.mode == "tap" and not pressed then -- 571
		return "none" -- 572
	end -- 572
	if hit.mode == "hold" and not held and not pressed then -- 574
		return "none" -- 575
	end -- 575
	local uiScale = math.max( -- 577
		0.25, -- 577
		math.min(w / 1280, h / 720) -- 577
	) -- 577
	local rawX = useUiPtr and input.uiX or input.mx -- 578
	local rawY = useUiPtr and input.uiY or input.my -- 579
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 580
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 581
end -- 555
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 584
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 585
end -- 584
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 589
	local offers = p:getStoryTalentOffers() -- 590
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 591
		return {} -- 592
	end -- 592
	local uiScale = math.max( -- 594
		0.25, -- 594
		math.min(w / 1280, h / 720) -- 594
	) -- 594
	return self.hud:talentCardRects( -- 595
		w / uiScale, -- 595
		h / uiScale, -- 595
		#offers, -- 595
		touchMode, -- 595
		self.stageVp.safeUi.top -- 595
	) -- 595
end -- 589
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 599
	if not p.escortFailed then -- 600
		return nil -- 601
	end -- 601
	local uiScale = math.max( -- 603
		0.25, -- 603
		math.min(w / 1280, h / 720) -- 603
	) -- 603
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 604
end -- 599
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 608
	if not p.escortFailed then -- 609
		return "" -- 610
	end -- 610
	if input.inputMode == "gamepad" and not input.uiPressed then -- 612
		return "" -- 613
	end -- 613
	local useUiPtr = input.uiInside or input.uiPressed -- 615
	local ____useUiPtr_9 -- 616
	if useUiPtr then -- 616
		____useUiPtr_9 = input.uiInside -- 616
	else -- 616
		____useUiPtr_9 = input.inside -- 616
	end -- 616
	local inside = ____useUiPtr_9 -- 616
	if not inside then -- 617
		return "" -- 618
	end -- 618
	local uiScale = math.max( -- 620
		0.25, -- 620
		math.min(w / 1280, h / 720) -- 620
	) -- 620
	local rawX = useUiPtr and input.uiX or input.mx -- 621
	local rawY = useUiPtr and input.uiY or input.my -- 622
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 623
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 624
	if btns.retry:containsPoint(pointer) then -- 625
		self.roguelikeUi.deathSelected = 0 -- 626
		return "retry" -- 627
	end -- 627
	if btns.title:containsPoint(pointer) then -- 629
		self.roguelikeUi.deathSelected = 1 -- 630
		return "title" -- 631
	end -- 631
	return "" -- 633
end -- 608
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 636
	if kind == "hover" then -- 637
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 638
	elseif kind == "confirm" then -- 639
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 640
	elseif kind == "back" then -- 641
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 642
	elseif kind == "start" then -- 643
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 644
	elseif kind == "pauseOpen" then -- 645
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 646
	elseif kind == "pauseClose" then -- 647
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 648
	elseif kind == "toggle" then -- 649
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 650
	end -- 650
end -- 636
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 655
	self:syncRuntimeHooks() -- 656
	local safeDt = math.min( -- 657
		0.05, -- 657
		math.max(0, dt) -- 657
	) -- 657
	self.time = self.time + safeDt -- 658
	if self.toastTimer > 0 then -- 659
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 660
	end -- 660
	if self.screen == "title" and self.boundPlay ~= nil then -- 662
		self.audio:stopRoomTransient() -- 663
		self.boundPlay = nil -- 664
	end -- 664
	self.audio:update(safeDt) -- 666
	self.xiaoman3d:hide() -- 667
	self.atmosphereGrade:clearPostEffect() -- 668
	self.cam.projection = nil -- 669
	self.soundscape:updateMenu(self.screen, self.audio) -- 670
	self:setVisible(true) -- 671
	self:clearAll() -- 672
	local uiScale = self:resizeInterface(w, h) -- 673
	local act = self.menus:updateAndDrawScreen( -- 674
		dt, -- 675
		self.screen, -- 676
		input, -- 677
		self.stage, -- 678
		self.bgDraw, -- 679
		self.bgGlow, -- 680
		self.backdropArt, -- 681
		self.uiArt, -- 682
		self.uiDraw, -- 683
		self.uiInkDraw, -- 684
		self.uiGlow, -- 685
		self.texts, -- 686
		w, -- 687
		h, -- 688
		uiScale, -- 689
		self.stageVp.safeUi -- 690
	) -- 690
	if self.screen == "title" then -- 692
		self.sceneFx:drawTitleAtmosphere( -- 693
			self.bgGlow, -- 693
			self.fgGlow, -- 693
			self.backdropArt, -- 693
			self.worldArt, -- 693
			w, -- 693
			h, -- 693
			self.time -- 693
		) -- 693
	end -- 693
	self:drawToast(w / uiScale) -- 695
	self:finishFrame() -- 696
	return act -- 697
end -- 655
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 701
	local offers = p:getStoryTalentOffers() -- 702
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 703
		return false -- 704
	end -- 704
	if input.inputMode == "gamepad" and not input.uiPressed then -- 706
		return false -- 707
	end -- 707
	local useUiPtr = input.uiInside or input.uiPressed -- 709
	local ____useUiPtr_10 -- 710
	if useUiPtr then -- 710
		____useUiPtr_10 = input.uiInside -- 710
	else -- 710
		____useUiPtr_10 = input.inside -- 710
	end -- 710
	local inside = ____useUiPtr_10 -- 710
	if not inside then -- 711
		return false -- 712
	end -- 712
	local uiScale = math.max( -- 714
		0.25, -- 714
		math.min(w / 1280, h / 720) -- 714
	) -- 714
	local uiW = w / uiScale -- 715
	local uiH = h / uiScale -- 716
	local rawX = useUiPtr and input.uiX or input.mx -- 717
	local rawY = useUiPtr and input.uiY or input.my -- 718
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 719
	local boxes = self.hud:talentCardRects( -- 720
		uiW, -- 720
		uiH, -- 720
		#offers, -- 720
		input:isTouchMode(), -- 720
		self.stageVp.safeUi.top -- 720
	) -- 720
	local i = 0 -- 721
	do -- 721
		i = 0 -- 722
		while i < #boxes do -- 722
			if boxes[i + 1]:containsPoint(pointer) then -- 723
				return p:chooseTalent(i) -- 724
			end -- 724
			i = i + 1 -- 722
		end -- 722
	end -- 722
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 728
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 729
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 730
end -- 701
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 735
	self:syncRuntimeHooks() -- 736
	self:setVisible(true) -- 737
	if self.boundPlay ~= p then -- 738
		self:bindPlay(p, w, h) -- 739
	end -- 739
	local safeDt = math.min( -- 741
		0.05, -- 741
		math.max(0.001, dt) -- 741
	) -- 741
	if self.toastTimer > 0 then -- 742
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 743
	end -- 743
	self.audio:setPaused(p.paused) -- 745
	self.audio:setCameraRef( -- 746
		self.cam.x, -- 746
		w / math.max(0.25, self.cam.ppu) -- 746
	) -- 746
	self.audio:update(safeDt) -- 747
	local ev -- 749
	local worldDt = 0 -- 750
	local uiDt = 0 -- 751
	if not p.paused then -- 753
		ev = self.adapter:sample(p) -- 755
		local ____ev_shotFired_11 -- 756
		if ev.shotFired then -- 756
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 756
		else -- 756
			____ev_shotFired_11 = nil -- 756
		end -- 756
		local shotMuzzle = ____ev_shotFired_11 -- 756
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 757
		self.audio:ingestEvents(ev, p) -- 758
		if ev.playerHit then -- 759
			input:vibrate(0.036) -- 760
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 761
			input:vibrate(0.024) -- 762
		elseif ev.coverDeflect then -- 763
			input:vibrate(0.018) -- 764
		elseif ev.knockPulse then -- 765
			input:vibrate(0.014) -- 766
		end -- 766
	else -- 766
		ev = self.adapter:emptyFrame(p) -- 770
		self.narrative.wipeT = 0 -- 771
	end -- 771
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 774
	if not p.paused then -- 775
		local clampedScale = math.max( -- 776
			0, -- 776
			math.min(2, view.timeScale) -- 776
		) -- 776
		uiDt = safeDt -- 777
		worldDt = safeDt * clampedScale -- 778
	end -- 778
	local uiScale = self:resizeInterface(w, h) -- 781
	local uiW = w / uiScale -- 782
	local uiH = h / uiScale -- 783
	local ctx = { -- 785
		p = p, -- 786
		view = view, -- 787
		events = ev, -- 788
		input = input, -- 789
		cam = self.cam, -- 790
		audio = self.audio, -- 791
		assets = self.worldArt, -- 792
		backdropArt = self.backdropArt, -- 793
		worldArt = self.worldArt, -- 794
		uiArt = self.uiArt, -- 795
		uiMask = self.uiMask, -- 796
		dioramaBg = self.dioramaBg, -- 797
		dioramaWorld = self.dioramaWorld, -- 798
		dioramaFg = self.dioramaFg, -- 799
		texts = self.texts, -- 800
		worldDt = worldDt, -- 801
		uiDt = uiDt, -- 802
		w = w, -- 803
		h = h, -- 804
		uiW = uiW, -- 805
		uiH = uiH, -- 806
		uiScale = uiScale, -- 807
		safeUi = self.stageVp.safeUi, -- 808
		paused = p.paused -- 809
	} -- 809
	local i = 0 -- 813
	do -- 813
		i = 0 -- 814
		while i < #self.plugins do -- 814
			local pl = self.plugins[i + 1] -- 815
			if pl.update ~= nil then -- 816
				pl:update(ctx) -- 817
			end -- 817
			i = i + 1 -- 814
		end -- 814
	end -- 814
	self.roguelikeUi:update(ctx) -- 820
	if not p.paused then -- 822
		self.time = self.time + worldDt -- 823
		self.cam:update(worldDt, p, w, h) -- 824
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 825
		self.audio:setCameraRef( -- 826
			self.cam.x, -- 826
			w / math.max(0.25, self.cam.ppu) -- 826
		) -- 826
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 827
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 828
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 829
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 830
		if view.visualMode == "pixel" then -- 831
			self.sceneFx:update(worldDt, p, self.cam) -- 832
		end -- 832
		self.vfx:update( -- 834
			worldDt, -- 834
			themeOf(p.room.key).ambient -- 834
		) -- 834
		self.hud:update(safeDt, p) -- 835
		self.narrative:update( -- 836
			safeDt, -- 836
			p, -- 836
			ev, -- 836
			input.frameInteractPressed, -- 836
			self.audio -- 836
		) -- 836
	else -- 836
		self.cam:update(0, p, w, h) -- 838
	end -- 838
	self:clearAll() -- 841
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 843
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 844
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 845
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 846
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 847
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 849
	if p.room.key == "outside" then -- 850
		local beatTriggered = __TS__ArraySome( -- 851
			ev.storyBeats, -- 851
			function(____, b) return b.beat == "red_cart_memory" end -- 851
		) -- 851
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 852
			self.outsideMemory3dDone = true -- 853
			self.outsideMemory3dTimer = 0 -- 854
		end -- 854
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 856
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 857
			if self.outsideMemory3dTimer >= 1.85 then -- 858
				self.outsideMemory3dTimer = -1 -- 859
			end -- 859
		end -- 859
	else -- 859
		self.outsideMemory3dTimer = -1 -- 863
		self.outsideMemory3dDone = false -- 864
	end -- 864
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 866
		0, -- 867
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 867
	) or rawClothMem -- 868
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 870
	local ____temp_12 -- 878
	if towerLive ~= nil then -- 878
		____temp_12 = towerLive.active -- 878
	else -- 878
		____temp_12 = false -- 878
	end -- 878
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 877
	local ____temp_13 -- 884
	if gateDbg ~= nil then -- 884
		____temp_13 = gateDbg.active -- 884
	else -- 884
		____temp_13 = false -- 884
	end -- 884
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 885
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 886
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 887
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 888
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 889
	local ____temp_14 -- 890
	if gateDbg ~= nil then -- 890
		____temp_14 = gateDbg.behindGateSilent -- 890
	else -- 890
		____temp_14 = false -- 890
	end -- 890
	local camCue = {tower = ____temp_20, gate = { -- 876
		active = ____temp_13, -- 884
		morph = ____temp_15, -- 885
		effectiveMorph = ____temp_16, -- 886
		countTick = ____temp_17, -- 887
		reunionPixelReturn = ____temp_18, -- 888
		behindGateImpulse = ____temp_19, -- 889
		behindGateSilent = ____temp_14 -- 890
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 892
	if use3D then -- 897
		self.xiaoman3d:render( -- 898
			p, -- 898
			self.cam, -- 898
			self.actors, -- 898
			worldDt, -- 898
			w, -- 898
			h, -- 898
			self.stageVp, -- 898
			self.worldOverlayDraw, -- 898
			camCue -- 898
		) -- 898
	else -- 898
		self.xiaoman3d:hide() -- 900
		self.cam.projection = nil -- 901
		local backdropHandled = false -- 904
		do -- 904
			i = 0 -- 905
			while i < #self.plugins do -- 905
				local pl = self.plugins[i + 1] -- 906
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 907
					backdropHandled = true -- 908
				end -- 908
				i = i + 1 -- 905
			end -- 905
		end -- 905
		if not backdropHandled then -- 911
			self.stage:drawBackdrop( -- 912
				self.bgDraw, -- 912
				self.bgGlow, -- 912
				self.backdropArt, -- 912
				p, -- 912
				self.cam, -- 912
				self.time -- 912
			) -- 912
		end -- 912
		if view.visualMode == "pixel" then -- 914
			self.escortWorld:drawBackdropOverlay( -- 915
				self.bgDraw, -- 915
				self.bgGlow, -- 915
				self.backdropArt, -- 915
				p, -- 915
				self.cam, -- 915
				self.time, -- 915
				self.escortTowerDraw -- 915
			) -- 915
			self.sceneFx:drawBackdropFx( -- 916
				self.bgDraw, -- 916
				self.bgGlow, -- 916
				self.backdropArt, -- 916
				p, -- 916
				self.cam -- 916
			) -- 916
		end -- 916
		local worldHandled = false -- 920
		do -- 920
			i = 0 -- 921
			while i < #self.plugins do -- 921
				local pl = self.plugins[i + 1] -- 922
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 923
					worldHandled = true -- 924
				end -- 924
				i = i + 1 -- 921
			end -- 921
		end -- 921
		if not worldHandled then -- 927
			self.stage:drawPlayableWorld( -- 928
				self.groundDraw, -- 929
				self.fgGlow, -- 930
				self.worldArt, -- 931
				p, -- 932
				self.cam, -- 933
				self.time, -- 934
				self.occlusion, -- 935
				worldDt, -- 936
				self.groundArt, -- 937
				self.fgDraw, -- 938
				self.worldOverlayDraw -- 939
			) -- 939
		end -- 939
		local propsHandled = false -- 944
		do -- 944
			i = 0 -- 945
			while i < #self.plugins do -- 945
				local pl = self.plugins[i + 1] -- 946
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 947
					propsHandled = true -- 948
				end -- 948
				i = i + 1 -- 945
			end -- 945
		end -- 945
		if not propsHandled then -- 951
			self.props:drawAll( -- 952
				self.fgDraw, -- 952
				self.fgGlow, -- 952
				self.worldArt, -- 952
				p, -- 952
				self.cam, -- 952
				self.time, -- 952
				self.occlusion, -- 952
				worldDt, -- 952
				self.groundArt -- 952
			) -- 952
		end -- 952
		if view.visualMode == "pixel" then -- 954
			self.escortWorld:drawWorldSetpieces( -- 955
				self.fgDraw, -- 955
				self.fgGlow, -- 955
				self.worldArt, -- 955
				p, -- 955
				view, -- 955
				self.cam, -- 955
				self.time -- 955
			) -- 955
			self.sceneFx:drawWorldFx( -- 956
				self.fgDraw, -- 956
				self.fgGlow, -- 956
				self.worldArt, -- 956
				p, -- 956
				self.cam -- 956
			) -- 956
		end -- 956
		if view.visualMode ~= "museum" then -- 960
			local pose -- 961
			for ____, pl in ipairs(self.plugins) do -- 962
				if pl.drawPartyPose ~= nil then -- 963
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 964
					if pose ~= nil then -- 965
						break -- 965
					end -- 965
				end -- 965
			end -- 965
			self.actors:drawAll( -- 968
				self.worldOverlayDraw, -- 968
				self.fgGlow, -- 968
				self.worldArt, -- 968
				p, -- 968
				self.cam, -- 968
				pose -- 968
			) -- 968
		end -- 968
		do -- 968
			i = 0 -- 970
			while i < #self.plugins do -- 970
				local pl = self.plugins[i + 1] -- 971
				if pl.drawActorsOverlay ~= nil then -- 972
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 973
				end -- 973
				i = i + 1 -- 970
			end -- 970
		end -- 970
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 976
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 979
		if view.visualMode == "pixel" then -- 982
			self.stage:drawForegroundFraming( -- 983
				self.worldOverlayDraw, -- 983
				w, -- 983
				h, -- 983
				p, -- 983
				self.cam -- 983
			) -- 983
			self.escortWorld:drawForegroundFraming( -- 984
				self.worldOverlayDraw, -- 984
				self.fgGlow, -- 984
				self.worldArt, -- 984
				p, -- 984
				self.cam, -- 984
				self.time -- 984
			) -- 984
			self.sceneFx:drawForegroundWeather( -- 985
				self.fgGlow, -- 985
				p, -- 985
				self.cam, -- 985
				w, -- 985
				h -- 985
			) -- 985
		end -- 985
	end -- 985
	self.atmosphereGrade:update( -- 988
		worldDt, -- 988
		p, -- 988
		view, -- 988
		use3D, -- 988
		camCue -- 988
	) -- 988
	self.atmosphereGrade:drawOverlay( -- 989
		self.worldOverlayDraw, -- 989
		self.fgGlow, -- 989
		p, -- 989
		view, -- 989
		w, -- 989
		h, -- 989
		use3D, -- 989
		camCue -- 989
	) -- 989
	self.vfx:drawScreenVfx( -- 990
		self.fgGlow, -- 990
		w, -- 990
		h, -- 990
		p.room.key, -- 990
		not use3D and view.visualMode ~= "pixel" -- 990
	) -- 990
	local action = {type = "none"} -- 993
	if p.paused then -- 994
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 995
		action = self.menus:updateAndDrawPause( -- 999
			safeDt, -- 1000
			input, -- 1001
			self.uiDraw, -- 1002
			self.uiInkDraw, -- 1003
			self.uiArt, -- 1004
			self.uiGlow, -- 1005
			self.texts, -- 1006
			uiW, -- 1007
			uiH, -- 1008
			uiScale, -- 1009
			view.assistHintsEnabled, -- 1010
			function() -- 1011
				local next = self.contract:toggleAssistHints() -- 1012
				input.settings.assistHints = next -- 1013
				saveControlSettings(input.settings) -- 1014
			end, -- 1011
			self.stageVp.safeUi, -- 1016
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1017
			view.roguelike.active, -- 1018
			function() -- 1019
				self.roguelikeUi:openLedger() -- 1020
			end, -- 1019
			canSaveCurrent, -- 1022
			p.room.key == "tutorial" -- 1023
		) -- 1023
	else -- 1023
		local cutsceneHandled = false -- 1027
		do -- 1027
			i = 0 -- 1028
			while i < #self.plugins do -- 1028
				local pl = self.plugins[i + 1] -- 1029
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1030
					self.uiDraw, -- 1031
					self.uiInkDraw, -- 1031
					self.uiArt, -- 1031
					self.uiGlow, -- 1031
					ctx -- 1031
				) then -- 1031
					cutsceneHandled = true -- 1032
				end -- 1032
				i = i + 1 -- 1028
			end -- 1028
		end -- 1028
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1036
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1037
		if storyDlgActive and input.uiPressed then -- 1038
			p:advanceStoryDialog() -- 1039
			input.uiPressed = false -- 1040
			input.fire.pressed = false -- 1041
		end -- 1041
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1043
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1044
		if not cutsceneHandled and not roguelikeModal then -- 1045
			local ____touchOverlayVisible_21 -- 1046
			if touchOverlayVisible then -- 1046
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1046
			else -- 1046
				____touchOverlayVisible_21 = 0 -- 1046
			end -- 1046
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1046
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1047
			local ____useHudPtr_22 -- 1048
			if useHudPtr then -- 1048
				____useHudPtr_22 = input.uiInside -- 1048
			else -- 1048
				____useHudPtr_22 = input.inside -- 1048
			end -- 1048
			local hudPtrInside = ____useHudPtr_22 -- 1048
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1049
			if not storyDlgActive then -- 1050
				self.hud:draw( -- 1051
					self.uiDraw, -- 1052
					self.uiInkDraw, -- 1053
					self.uiArt, -- 1054
					self.uiGlow, -- 1055
					self.texts, -- 1056
					p, -- 1057
					self.cam, -- 1058
					self.vfx, -- 1059
					self.narrative.letterbox, -- 1060
					uiScale, -- 1061
					view.assistHintsEnabled, -- 1062
					true, -- 1063
					input.inputMode, -- 1064
					input.gamepadLayout, -- 1065
					self.stageVp.safeUi, -- 1066
					input.retryHoldProgress, -- 1067
					touchOverlayVisible, -- 1068
					hudPtr, -- 1069
					hudPtrInside, -- 1070
					touchPauseAvoidUi -- 1071
				) -- 1071
			end -- 1071
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1074
				local wpAlpha = math.max( -- 1080
					0, -- 1080
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1080
				) -- 1080
				self.waypoints:draw( -- 1081
					safeDt, -- 1082
					self.uiDraw, -- 1083
					self.uiInkDraw, -- 1084
					self.uiArt, -- 1085
					self.uiGlow, -- 1086
					self.texts, -- 1087
					p, -- 1088
					self.cam, -- 1089
					guideState.waypoints, -- 1090
					uiW, -- 1091
					uiH, -- 1092
					uiScale, -- 1093
					input.inputMode, -- 1094
					self.stageVp.safeUi, -- 1095
					touchOverlayVisible, -- 1096
					self.hud:hasActiveWorldPrompt(), -- 1097
					wpAlpha -- 1098
				) -- 1098
			end -- 1098
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1101
			local savedBannerT = self.narrative.bannerT -- 1102
			if suppressBanner then -- 1103
				self.narrative.bannerT = 0 -- 1104
			end -- 1104
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1106
			self.narrative:draw( -- 1107
				self.uiDraw, -- 1108
				self.uiInkDraw, -- 1109
				self.uiGlow, -- 1110
				self.uiArt, -- 1111
				self.texts, -- 1112
				p, -- 1113
				uiW, -- 1114
				uiH, -- 1115
				view.assistHintsEnabled, -- 1116
				input.inputMode, -- 1117
				input.gamepadLayout, -- 1118
				self.stageVp.safeUi, -- 1119
				self.cam, -- 1120
				uiScale, -- 1121
				self.hud:getInteractPromptHit() ~= nil, -- 1122
				use3D, -- 1123
				hasRouteTrackTop, -- 1124
				guideState -- 1125
			) -- 1125
			if suppressBanner then -- 1127
				self.narrative.bannerT = savedBannerT -- 1128
			end -- 1128
		elseif cutsceneHandled then -- 1130
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1132
				self.waypoints:draw( -- 1133
					safeDt, -- 1134
					self.uiDraw, -- 1135
					self.uiInkDraw, -- 1136
					self.uiArt, -- 1137
					self.uiGlow, -- 1138
					self.texts, -- 1139
					p, -- 1140
					self.cam, -- 1141
					guideState.waypoints, -- 1142
					uiW, -- 1143
					uiH, -- 1144
					uiScale, -- 1145
					input.inputMode, -- 1146
					self.stageVp.safeUi, -- 1147
					touchOverlayVisible, -- 1148
					false, -- 1149
					0.96 -- 1150
				) -- 1150
				self.narrative:drawPrologueEscapeGuide( -- 1152
					self.uiDraw, -- 1153
					self.uiInkDraw, -- 1154
					self.uiGlow, -- 1155
					self.uiArt, -- 1156
					self.texts, -- 1157
					p, -- 1158
					uiW, -- 1159
					uiH, -- 1160
					input.inputMode, -- 1161
					input.gamepadLayout, -- 1162
					self.stageVp.safeUi, -- 1163
					guideState -- 1164
				) -- 1164
			end -- 1164
			self.narrative:drawCutsceneDialogue( -- 1168
				self.uiDraw, -- 1169
				self.uiInkDraw, -- 1170
				self.uiArt, -- 1171
				self.texts, -- 1172
				p, -- 1173
				uiW, -- 1174
				uiH, -- 1175
				self.stageVp.safeUi, -- 1176
				self.uiGlow -- 1177
			) -- 1177
		end -- 1177
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1181
		do -- 1181
			i = 0 -- 1182
			while i < #self.plugins do -- 1182
				local pl = self.plugins[i + 1] -- 1183
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1184
					self.uiDraw, -- 1185
					self.uiInkDraw, -- 1185
					self.uiArt, -- 1185
					self.uiGlow, -- 1185
					ctx -- 1185
				) then -- 1185
					suppressReticle = true -- 1186
				end -- 1186
				i = i + 1 -- 1182
			end -- 1182
		end -- 1182
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1189
			self.uiDraw, -- 1190
			self.uiInkDraw, -- 1190
			self.uiArt, -- 1190
			self.uiGlow, -- 1190
			ctx -- 1190
		) then -- 1190
			suppressReticle = true -- 1191
		end -- 1191
		local ____temp_26 = not suppressReticle -- 1193
		if ____temp_26 then -- 1193
			local ____temp_25 = p.room.key == "tutorial" -- 1193
			if ____temp_25 then -- 1193
				local ____opt_23 = p.tutorialGuide -- 1193
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1193
			end -- 1193
			____temp_26 = not ____temp_25 -- 1193
		end -- 1193
		if ____temp_26 then -- 1193
			self.hud:drawReticleOverlay( -- 1194
				self.uiInkDraw, -- 1195
				self.uiArt, -- 1196
				self.uiGlow, -- 1197
				p, -- 1198
				self.cam, -- 1199
				self.vfx, -- 1200
				self.narrative.letterbox, -- 1201
				uiScale, -- 1202
				input:isTouchMode() -- 1203
			) -- 1203
		end -- 1203
		if p.room.key == "tutorial" then -- 1208
			action = self:drawTutorialStageUi( -- 1209
				p, -- 1209
				input, -- 1209
				uiW, -- 1209
				uiH, -- 1209
				uiScale, -- 1209
				touchOverlayVisible -- 1209
			) -- 1209
		else -- 1209
			self:updateAndDrawJitTip( -- 1212
				p, -- 1213
				input, -- 1214
				uiDt, -- 1215
				uiW, -- 1216
				uiH, -- 1217
				uiScale, -- 1218
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1219
			) -- 1219
		end -- 1219
		if view.isRehearsal then -- 1224
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1225
			drawSilkVeil( -- 1226
				self.uiDraw, -- 1226
				self.uiArt, -- 1226
				"rehearsal_tag_veil", -- 1226
				uiW * 0.5, -- 1226
				uiH - 22 - self.stageVp.safeUi.top, -- 1226
				168, -- 1226
				26, -- 1226
				PALETTE.inkWarm, -- 1226
				0.74, -- 1226
				8 -- 1226
			) -- 1226
			self.texts:put( -- 1227
				"xs", -- 1227
				badgeText, -- 1227
				uiW * 0.5, -- 1227
				uiH - 22 - self.stageVp.safeUi.top, -- 1227
				toColor(PALETTE.amberCore), -- 1227
				0.5, -- 1227
				0.5, -- 1227
				"Center", -- 1227
				1.2, -- 1227
				0.92, -- 1227
				0.08 -- 1227
			) -- 1227
		end -- 1227
	end -- 1227
	self:drawToast(uiW) -- 1231
	self:finishFrame() -- 1232
	return action -- 1233
end -- 735
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1237
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1245
	local ____useUiPtr_27 -- 1246
	if useUiPtr then -- 1246
		____useUiPtr_27 = input.uiInside -- 1246
	else -- 1246
		____useUiPtr_27 = input.inside -- 1246
	end -- 1246
	local ptrInside = ____useUiPtr_27 -- 1246
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1247
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1248
	local ____opt_28 = p.tutorialGuide -- 1251
	if (____opt_28 and ____opt_28.completed) == true then -- 1251
		local dlgW = math.min(580, uiW - 96) -- 1252
		local dlgH = 264 -- 1253
		local dlgX = (uiW - dlgW) * 0.5 -- 1254
		local dlgY = (uiH - dlgH) * 0.5 -- 1255
		local btnW = 204 -- 1256
		local btnH = 42 -- 1257
		local btnGap = 28 -- 1258
		local btnY = dlgY + 34 -- 1259
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1260
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1261
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1262
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1263
		if input.navLeft or input.navPrevTab then -- 1265
			self.tutorialDoneSel = 0 -- 1266
		elseif input.navRight or input.navNextTab then -- 1267
			self.tutorialDoneSel = 1 -- 1268
		elseif hit0 then -- 1269
			self.tutorialDoneSel = 0 -- 1270
		elseif hit1 then -- 1271
			self.tutorialDoneSel = 1 -- 1272
		end -- 1272
		self.uiDraw:drawRect( -- 1275
			Rect(0, 0, uiW, uiH), -- 1275
			Color(7, 10, 16, 178) -- 1275
		) -- 1275
		self.uiDraw:drawRect( -- 1276
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1276
			Color(14, 18, 28, 246) -- 1276
		) -- 1276
		drawFiligreeCorners( -- 1277
			self.uiInkDraw, -- 1277
			self.uiArt, -- 1277
			"tut_done_frame", -- 1277
			dlgX, -- 1277
			dlgY, -- 1277
			dlgW, -- 1277
			dlgH, -- 1277
			PALETTE.amberCore, -- 1277
			0.88, -- 1277
			28, -- 1277
			true, -- 1277
			5 -- 1277
		) -- 1277
		self.texts:put( -- 1278
			"lg", -- 1278
			"初演成器 · 准备启程", -- 1278
			uiW * 0.5, -- 1278
			dlgY + dlgH - 42, -- 1278
			toColor(PALETTE.textBright), -- 1278
			0.5, -- 1278
			0.5, -- 1278
			"Center", -- 1278
			3, -- 1278
			0.98, -- 1278
			0.1 -- 1278
		) -- 1278
		drawHairline( -- 1279
			self.uiInkDraw, -- 1279
			self.uiArt, -- 1279
			"tut_done_div", -- 1279
			uiW * 0.5, -- 1279
			dlgY + dlgH - 70, -- 1279
			dlgW - 88, -- 1279
			PALETTE.silkDim, -- 1279
			0.58, -- 1279
			true, -- 1279
			4 -- 1279
		) -- 1279
		self.texts:put( -- 1280
			"sm", -- 1280
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1280
			uiW * 0.5, -- 1280
			dlgY + dlgH - 106, -- 1280
			toColor(PALETTE.amberCore), -- 1280
			0.5, -- 1280
			0.5, -- 1280
			"Center", -- 1280
			0.8, -- 1280
			0.96, -- 1280
			0.08 -- 1280
		) -- 1280
		self.texts:put( -- 1281
			"xs", -- 1281
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1281
			uiW * 0.5, -- 1281
			dlgY + dlgH - 134, -- 1281
			toColor(PALETTE.textMid), -- 1281
			0.5, -- 1281
			0.5, -- 1281
			"Center", -- 1281
			0.4, -- 1281
			0.9, -- 1281
			0.08 -- 1281
		) -- 1281
		local function drawBtn(box, label, selected, primary) -- 1283
			if selected and primary then -- 1284
				fillRadialGlow( -- 1285
					self.uiGlow, -- 1285
					box.x + box.width * 0.5, -- 1285
					box.y + box.height * 0.5, -- 1285
					box.width * 0.55, -- 1285
					28, -- 1285
					toColor(PALETTE.rouge, 54), -- 1285
					Color(182, 58, 56, 0), -- 1285
					12 -- 1285
				) -- 1285
			end -- 1285
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1287
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1290
			self.uiInkDraw:drawRect( -- 1291
				box, -- 1291
				fill, -- 1291
				selected and 1.3 or 0.9, -- 1291
				toColor(bd, selected and 238 or 145) -- 1291
			) -- 1291
			self.texts:put( -- 1292
				"sm", -- 1292
				label, -- 1292
				box.x + box.width * 0.5, -- 1292
				box.y + box.height * 0.5, -- 1292
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1292
				0.5, -- 1292
				0.5, -- 1292
				"Center", -- 1292
				1.4, -- 1292
				selected and 1 or 0.86, -- 1292
				0.08 -- 1292
			) -- 1292
		end -- 1283
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1294
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1295
		if input.navBack or input.uiRightPressed then -- 1297
			self:playMenuUiSound("back") -- 1298
			return {type = "toTitle"} -- 1299
		end -- 1299
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1301
			input.fire.pressed = false -- 1302
			input.uiPressed = false -- 1303
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1304
			self:playMenuUiSound(goStart and "start" or "back") -- 1305
			return {type = goStart and "start" or "toTitle"} -- 1306
		end -- 1306
		return {type = "none"} -- 1308
	end -- 1308
	local safe = self.stageVp.safeUi -- 1312
	local btnW = 78 -- 1313
	local btnH = 26 -- 1314
	local gap = 8 -- 1315
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1316
	local rightEdge = uiW - 32 - safe.right -- 1317
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1318
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1319
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1320
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1321
	self.uiDraw:drawRect( -- 1323
		resetBox, -- 1323
		Color(14, 18, 28, resetHover and 228 or 178), -- 1323
		0.9, -- 1323
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1323
	) -- 1323
	self.texts:put( -- 1324
		"xs", -- 1324
		"重练本节", -- 1324
		resetBox.x + btnW * 0.5, -- 1324
		topY, -- 1324
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1324
		0.5, -- 1324
		0.5, -- 1324
		"Center", -- 1324
		0.4, -- 1324
		0.94, -- 1324
		0.08 -- 1324
	) -- 1324
	self.uiDraw:drawRect( -- 1326
		skipBox, -- 1326
		Color(24, 18, 22, skipHover and 232 or 184), -- 1326
		0.9, -- 1326
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1326
	) -- 1326
	self.texts:put( -- 1327
		"xs", -- 1327
		"跳过本节", -- 1327
		skipBox.x + btnW * 0.5, -- 1327
		topY, -- 1327
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1327
		0.5, -- 1327
		0.5, -- 1327
		"Center", -- 1327
		0.4, -- 1327
		0.96, -- 1327
		0.08 -- 1327
	) -- 1327
	if clicked and resetHover then -- 1329
		input.fire.pressed = false -- 1330
		input.fire.held = false -- 1331
		input.uiPressed = false -- 1332
		self:playMenuUiSound("toggle") -- 1333
		return {type = "tutorialResetStep"} -- 1334
	end -- 1334
	if clicked and skipHover then -- 1336
		input.fire.pressed = false -- 1337
		input.fire.held = false -- 1338
		input.uiPressed = false -- 1339
		self:playMenuUiSound("confirm") -- 1340
		return {type = "tutorialSkipStep"} -- 1341
	end -- 1341
	return {type = "none"} -- 1343
end -- 1237
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1347
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1357
		input.settings.reloadTipSeen = true -- 1358
		saveControlSettings(input.settings) -- 1359
		if self.jitTip.activeKind == "reload" then -- 1360
			self.jitTip:dismiss() -- 1361
		end -- 1361
	end -- 1361
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1364
		input.settings.craftTipSeen = true -- 1365
		saveControlSettings(input.settings) -- 1366
		if self.jitTip.activeKind == "craft" then -- 1367
			self.jitTip:dismiss() -- 1368
		end -- 1368
	end -- 1368
	if not input.settings.assistHints then -- 1372
		self.jitTip:dismiss() -- 1373
		return -- 1374
	end -- 1374
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1376
		return -- 1378
	end -- 1378
	if self.jitTip.activeKind == nil then -- 1381
		local ____opt_30 = p.room.campaign -- 1382
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1382
			self.jitTip:show("reload") -- 1383
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1384
			self.jitTip:show("craft") -- 1385
		end -- 1385
	end -- 1385
	local kind = self.jitTip.activeKind -- 1389
	if kind == nil then -- 1390
		return -- 1390
	end -- 1390
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1392
	local ____useUiPtr_32 -- 1393
	if useUiPtr then -- 1393
		____useUiPtr_32 = input.uiInside -- 1393
	else -- 1393
		____useUiPtr_32 = input.inside -- 1393
	end -- 1393
	local ptrInside = ____useUiPtr_32 -- 1393
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1394
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1395
	local res = self.jitTip:updateAndDraw( -- 1397
		{ -- 1398
			dt = uiDt, -- 1399
			inside = ptrInside, -- 1400
			pointer = ptr, -- 1401
			click = clicked, -- 1402
			mode = input.inputMode, -- 1403
			layout = input.settings.gamepadLayout, -- 1404
			safe = self.stageVp.safeUi -- 1405
		}, -- 1405
		self.uiDraw, -- 1407
		self.uiInkDraw, -- 1408
		self.uiArt, -- 1409
		self.uiGlow, -- 1410
		self.texts, -- 1411
		uiW, -- 1412
		uiH, -- 1413
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1414
	) -- 1414
	if res == "dismissed" then -- 1417
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1418
			input.settings.reloadTipSeen = true -- 1419
			saveControlSettings(input.settings) -- 1420
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1421
			input.settings.craftTipSeen = true -- 1422
			saveControlSettings(input.settings) -- 1423
		end -- 1423
		if clicked then -- 1425
			input.fire.pressed = false -- 1426
			input.uiPressed = false -- 1427
		end -- 1427
	elseif res == "consumed" and clicked then -- 1429
		input.fire.pressed = false -- 1430
		input.uiPressed = false -- 1431
	end -- 1431
end -- 1347
return ____exports -- 1347
