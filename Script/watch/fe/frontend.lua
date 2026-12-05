-- [ts]: frontend.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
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
local ____vfx = require("Script.watch.fe.renderer.vfx") -- 30
local VfxSystem = ____vfx.VfxSystem -- 30
local ____escort_world = require("Script.watch.fe.scenes.escort_world") -- 31
local EscortWorldRenderer = ____escort_world.EscortWorldRenderer -- 31
local ____second_half_assets = require("Script.watch.fe.scenes.second_half_assets") -- 32
local ensureSecondHalfAssetsRegistered = ____second_half_assets.ensureSecondHalfAssetsRegistered -- 32
local ____dark_pixel_assets = require("Script.watch.fe.scenes.dark_pixel_assets") -- 33
local ensureDarkPixelAssetsRegistered = ____dark_pixel_assets.ensureDarkPixelAssetsRegistered -- 33
local ____textpool = require("Script.watch.fe.ui.textpool") -- 34
local TextPool = ____textpool.TextPool -- 34
local ____hud = require("Script.watch.fe.ui.hud") -- 35
local HudRenderer = ____hud.HudRenderer -- 35
local ____narrative = require("Script.watch.fe.ui.narrative") -- 36
local NarrativeRenderer = ____narrative.NarrativeRenderer -- 36
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 37
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 37
local ____waypoint_overlay = require("Script.watch.fe.ui.waypoint_overlay") -- 38
local WaypointOverlay = ____waypoint_overlay.WaypointOverlay -- 38
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book") -- 39
local JitTipCardRenderer = ____tutorial_book.JitTipCardRenderer -- 39
local ____menus = require("Script.watch.fe.ui.menus") -- 40
local MenuRenderer = ____menus.MenuRenderer -- 40
local ____theme = require("Script.watch.fe.theme") -- 41
local PALETTE = ____theme.PALETTE -- 41
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 41
local drawHairline = ____theme.drawHairline -- 41
local drawSilkVeil = ____theme.drawSilkVeil -- 41
local fillRadialGlow = ____theme.fillRadialGlow -- 41
local themeOf = ____theme.themeOf -- 41
local toColor = ____theme.toColor -- 41
local visualTextWidth = ____theme.visualTextWidth -- 41
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit") -- 42
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin -- 42
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 43
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin -- 43
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d") -- 44
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene -- 44
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 46
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 46
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 47
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 47
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 48
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 48
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 49
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 49
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 50
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 50
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 51
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 51
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 52
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 52
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 53
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 53
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 54
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 54
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 55
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 55
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 55
____exports.WatchFrontend = __TS__Class() -- 57
local WatchFrontend = ____exports.WatchFrontend -- 57
WatchFrontend.name = "WatchFrontend" -- 57
function WatchFrontend.prototype.____constructor(self, parent) -- 111
	self.occlusion = __TS__New(DepthOcclusion) -- 58
	self.cam = __TS__New(CameraDirector) -- 82
	self.adapter = __TS__New(PlayAdapter) -- 83
	self.contract = __TS__New( -- 84
		DualRouteContract, -- 84
		function(p) return self:canPickStoryTalent(p) end -- 84
	) -- 84
	self.audio = __TS__New(AudioDirector) -- 85
	self.soundscape = __TS__New(SoundscapeDirector) -- 86
	self.stage = __TS__New(StageRenderer) -- 87
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 88
	self.props = __TS__New(PropsRenderer) -- 89
	self.actors = __TS__New(ActorsRenderer) -- 90
	self.sceneFx = __TS__New(SceneFxSystem) -- 91
	self.vfx = __TS__New(VfxSystem) -- 92
	self.hud = __TS__New(HudRenderer) -- 93
	self.narrative = __TS__New(NarrativeRenderer) -- 94
	self.waypoints = __TS__New(WaypointOverlay) -- 95
	self.jitTip = __TS__New(JitTipCardRenderer) -- 96
	self.menus = __TS__New(MenuRenderer) -- 97
	self.plugins = {} -- 100
	self.screen = "title" -- 103
	self.time = 0 -- 104
	self.stageVp = computeStageViewport(1280, 720) -- 106
	self.toastText = "" -- 107
	self.toastTimer = 0 -- 108
	self.tutorialDoneSel = 0 -- 109
	self.layerRoot = Node() -- 112
	self.layerRoot.order = 5 -- 113
	self.layerRoot:addTo(parent) -- 114
	self.stageMatte = DrawNode() -- 115
	self.stageMatte.order = 50 -- 116
	self.stageMatte:addTo(parent) -- 117
	ensureSecondHalfAssetsRegistered() -- 118
	ensureDarkPixelAssetsRegistered() -- 119
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 120
	self.audio:attachHost(self.layerRoot) -- 122
	self.menus.onUiSound = function(____, kind) -- 123
		self:playMenuUiSound(kind) -- 124
	end -- 123
	self.menus.onAudioSettingsChanged = function(____, inp) -- 126
		self.audio:applyUserVolumes(inp.settings) -- 127
	end -- 126
	self.menus.onAssistSettingsChanged = function(____, inp) -- 129
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 130
	end -- 129
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 132
		if rowId == "modeLock" then -- 133
			if inp:isModeLocked() then -- 134
				self:showToast( -- 135
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 135
					2.2 -- 135
				) -- 135
			else -- 135
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 137
			end -- 137
		elseif rowId == "modeSelect" then -- 139
			self:showToast( -- 140
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 140
				2.4 -- 140
			) -- 140
		end -- 140
	end -- 132
	local additive = BlendFunc("SrcAlpha", "One") -- 144
	self.bgDraw = DrawNode() -- 146
	self.bgDraw.order = 10 -- 147
	self.bgDraw:addTo(self.layerRoot) -- 148
	self.escortTowerDraw = DrawNode() -- 151
	self.escortTowerDraw.order = 13 -- 152
	self.escortTowerDraw:addTo(self.layerRoot) -- 153
	self.bgGlow = DrawNode() -- 155
	self.bgGlow.order = 15 -- 156
	self.bgGlow.blendFunc = additive -- 157
	self.bgGlow:addTo(self.layerRoot) -- 158
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 160
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 161
	self.groundDraw = DrawNode() -- 163
	self.groundDraw.order = 20 -- 164
	self.groundDraw:addTo(self.layerRoot) -- 165
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 166
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 167
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 168
	self.worldOverlayDraw = DrawNode() -- 169
	self.worldOverlayDraw.order = 33 -- 170
	self.worldOverlayDraw:addTo(self.layerRoot) -- 171
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 172
	self.fgDraw = DrawNode() -- 174
	self.fgDraw.order = 30 -- 175
	self.fgDraw:addTo(self.layerRoot) -- 176
	self.fgGlow = DrawNode() -- 178
	self.fgGlow.order = 35 -- 179
	self.fgGlow.blendFunc = additive -- 180
	self.fgGlow:addTo(self.layerRoot) -- 181
	self.uiLayer = Node() -- 183
	self.uiLayer.order = 40 -- 184
	self.uiLayer:addTo(self.layerRoot) -- 185
	self.uiDraw = DrawNode() -- 187
	self.uiDraw.order = 0 -- 188
	self.uiDraw:addTo(self.uiLayer) -- 189
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 191
	self.uiInkDraw = DrawNode() -- 193
	self.uiInkDraw.order = 4 -- 194
	self.uiInkDraw:addTo(self.uiLayer) -- 195
	self.uiGlow = DrawNode() -- 197
	self.uiGlow.order = 6 -- 198
	self.uiGlow.blendFunc = additive -- 199
	self.uiGlow:addTo(self.uiLayer) -- 200
	self.uiMask = DrawNode() -- 202
	self.uiMask.order = 8 -- 203
	self.uiMask:addTo(self.uiLayer) -- 204
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 206
	self.roguelikeUi = __TS__New( -- 210
		RoguelikeUiPlugin, -- 210
		self.contract, -- 211
		function() return self.hud.talentSelected end, -- 212
		function(idx) -- 213
			self.hud.talentSelected = idx -- 214
		end -- 213
	) -- 213
	self.hud.roguelikeUiHandled = true -- 217
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 218
		w, -- 219
		h, -- 219
		count, -- 219
		touchMode, -- 219
		safeTop -- 219
	) end -- 218
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 233
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 234
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 235
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 236
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 237
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 238
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 239
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 240
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 241
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 242
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 243
end -- 111
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 247
	local i = 0 -- 248
	do -- 248
		i = 0 -- 249
		while i < #self.plugins do -- 249
			if self.plugins[i + 1].id == plugin.id then -- 250
				self.plugins[i + 1] = plugin -- 251
				self:syncRuntimeHooks() -- 252
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 253
					plugin:onBindPlay( -- 254
						self.boundPlay, -- 254
						self.contract:peekSnapshot(self.boundPlay) -- 254
					) -- 254
				end -- 254
				return -- 256
			end -- 256
			i = i + 1 -- 249
		end -- 249
	end -- 249
	local ____self_plugins_0 = self.plugins -- 259
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 259
	self:syncRuntimeHooks() -- 260
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 261
		plugin:onBindPlay( -- 262
			self.boundPlay, -- 262
			self.contract:peekSnapshot(self.boundPlay) -- 262
		) -- 262
	end -- 262
end -- 247
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 267
	local w = 0 -- 268
	local i = 0 -- 269
	do -- 269
		i = 0 -- 270
		while i < #self.plugins do -- 270
			if self.plugins[i + 1].id ~= id then -- 271
				self.plugins[w + 1] = self.plugins[i + 1] -- 272
				w = w + 1 -- 273
			end -- 273
			i = i + 1 -- 270
		end -- 270
	end -- 270
	__TS__ArraySetLength(self.plugins, w) -- 276
	self:syncRuntimeHooks() -- 277
end -- 267
function WatchFrontend.prototype.getPlugin(self, id) -- 281
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 282
		return self.roguelikeUi -- 283
	end -- 283
	local i = 0 -- 285
	do -- 285
		i = 0 -- 286
		while i < #self.plugins do -- 286
			if self.plugins[i + 1].id == id then -- 287
				return self.plugins[i + 1] -- 288
			end -- 288
			i = i + 1 -- 286
		end -- 286
	end -- 286
	return nil -- 291
end -- 281
function WatchFrontend.prototype.getPlugins(self) -- 294
	return self.plugins -- 295
end -- 294
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 299
	local pl = self:getPlugin("fe-02-reload-wheel") -- 300
	if pl == nil or pl.getState == nil then -- 301
		return nil -- 302
	end -- 302
	local st = pl:getState() -- 304
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 305
end -- 299
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 308
	local pl = self:getPlugin("fe-02-craft-bench") -- 309
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 310
end -- 308
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 313
	local pl = self:getPlugin("fe-02-craft-bench") -- 314
	local ____temp_1 -- 315
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 315
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 315
	else -- 315
		____temp_1 = false -- 315
	end -- 315
	return ____temp_1 -- 315
end -- 313
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 318
	local pl = self:getPlugin("fe-02-craft-bench") -- 319
	local ____temp_2 -- 320
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 320
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 320
	else -- 320
		____temp_2 = false -- 320
	end -- 320
	return ____temp_2 -- 320
end -- 318
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 328
	local g = _G -- 329
	local ____temp_3 -- 330
	if g.package ~= nil then -- 330
		____temp_3 = g.package.loaded -- 330
	else -- 330
		____temp_3 = nil -- 330
	end -- 330
	local loaded = ____temp_3 -- 330
	if loaded == nil then -- 331
		return -- 332
	end -- 332
	local rawFe = loaded["watch.fe"] -- 334
	if rawFe ~= nil and type(rawFe) == "table" then -- 335
		local watchFe = rawFe -- 336
		if watchFe.contract ~= self.contract then -- 337
			watchFe.contract = self.contract -- 338
			watchFe.audio = self.audio -- 339
			watchFe.soundscape = self.soundscape -- 340
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 341
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 342
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 343
		end -- 343
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 345
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 346
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 347
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 348
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 349
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 350
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 351
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 352
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 353
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 354
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 355
		watchFe.roguelikeUi = self.roguelikeUi -- 356
	end -- 356
end -- 328
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 360
	local scale = math.max( -- 361
		0.25, -- 361
		math.min(w / 1280, h / 720) -- 361
	) -- 361
	self.uiLayer.scaleX = scale -- 362
	self.uiLayer.scaleY = scale -- 363
	return scale -- 364
end -- 360
function WatchFrontend.prototype.setVisible(self, v) -- 368
	self.layerRoot.visible = v -- 369
	self.stageMatte.visible = v -- 370
	if not v then -- 371
		self.xiaoman3d:hide() -- 372
		self.cam.projection = nil -- 373
		self.texts:hideAll() -- 374
	end -- 374
end -- 368
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 379
	self:syncRuntimeHooks() -- 380
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 381
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 382
	self.boundPlay = p -- 383
	p.useEscortDeathSummary = true -- 384
	p:openTalentDraft() -- 385
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 386
	self.xiaoman3d:hide() -- 387
	self.cam.projection = nil -- 388
	self.cam:snap(p, w, h) -- 389
	self.adapter:reset(p) -- 390
	self.contract:resetForRoom(p) -- 391
	self.audio:stopRoomTransient() -- 392
	self.soundscape:resetForRoom(p) -- 393
	self.actors:reset(p) -- 394
	self.sceneFx:reset(p.room.key) -- 395
	self.occlusion:reset() -- 396
	self.vfx:reset() -- 397
	self.hud:reset(p) -- 398
	self.waypoints:reset() -- 399
	self.jitTip:dismiss() -- 400
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 401
	local initView = self.contract:peekSnapshot(p) -- 403
	if #self.plugins > 0 then -- 404
		local i = 0 -- 405
		do -- 405
			i = 0 -- 406
			while i < #self.plugins do -- 406
				local pl = self.plugins[i + 1] -- 407
				if pl.onBindPlay ~= nil then -- 408
					pl:onBindPlay(p, initView) -- 409
				end -- 409
				i = i + 1 -- 406
			end -- 406
		end -- 406
	end -- 406
	self.roguelikeUi:onBindPlay(p, initView) -- 413
end -- 379
function WatchFrontend.prototype.clearAll(self) -- 416
	self.bgDraw:clear() -- 417
	self.escortTowerDraw:clear() -- 418
	self.bgGlow:clear() -- 419
	self.groundDraw:clear() -- 420
	self.fgDraw:clear() -- 421
	self.worldOverlayDraw:clear() -- 422
	self.fgGlow:clear() -- 423
	self.uiDraw:clear() -- 424
	self.uiInkDraw:clear() -- 425
	self.uiGlow:clear() -- 426
	self.uiMask:clear() -- 427
	self.backdropArt:beginFrame() -- 428
	self.groundArt:beginFrame() -- 429
	self.dioramaBg:beginFrame() -- 430
	self.dioramaWorld:beginFrame() -- 431
	self.dioramaFg:beginFrame() -- 432
	self.worldArt:beginFrame() -- 433
	self.uiArt:beginFrame() -- 434
	self.texts:beginFrame() -- 435
end -- 416
function WatchFrontend.prototype.finishFrame(self) -- 438
	self.backdropArt:endFrame() -- 439
	self.groundArt:endFrame() -- 440
	self.dioramaBg:endFrame() -- 441
	self.dioramaWorld:endFrame() -- 442
	self.dioramaFg:endFrame() -- 443
	self.worldArt:endFrame() -- 444
	self.uiArt:endFrame() -- 445
	self.texts:endFrame() -- 446
end -- 438
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 450
	self.stageVp = vp -- 451
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 452
	self:drawStageMatte(vp) -- 453
end -- 450
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 457
	self.stageMatte:clear() -- 458
	local sx = vp.stageX -- 459
	local sy = vp.stageY -- 460
	local sw = vp.stageW -- 461
	local sh = vp.stageH -- 462
	local rightX = sx + sw -- 463
	local topY = sy + sh -- 464
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 465
		return -- 466
	end -- 466
	local ink = toColor(PALETTE.inkVoid, 255) -- 468
	local line = toColor(PALETTE.silkDim, 92) -- 469
	if sx > 0 then -- 470
		self.stageMatte:drawRect( -- 471
			Rect(0, 0, sx, vp.fullH), -- 471
			ink -- 471
		) -- 471
	end -- 471
	if rightX < vp.fullW then -- 473
		self.stageMatte:drawRect( -- 474
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 474
			ink -- 474
		) -- 474
	end -- 474
	if sy > 0 then -- 476
		self.stageMatte:drawRect( -- 477
			Rect(sx, 0, sw, sy), -- 477
			ink -- 477
		) -- 477
	end -- 477
	if topY < vp.fullH then -- 479
		self.stageMatte:drawRect( -- 480
			Rect(sx, topY, sw, vp.fullH - topY), -- 480
			ink -- 480
		) -- 480
	end -- 480
	if not vp.isPortrait then -- 482
		if sx > 0 or rightX < vp.fullW then -- 483
			self.stageMatte:drawSegment( -- 484
				Vec2(sx, sy), -- 484
				Vec2(sx, topY), -- 484
				1, -- 484
				line -- 484
			) -- 484
			self.stageMatte:drawSegment( -- 485
				Vec2(rightX, sy), -- 485
				Vec2(rightX, topY), -- 485
				1, -- 485
				line -- 485
			) -- 485
		end -- 485
		if sy > 0 or topY < vp.fullH then -- 487
			self.stageMatte:drawSegment( -- 488
				Vec2(sx, sy), -- 488
				Vec2(rightX, sy), -- 488
				1, -- 488
				line -- 488
			) -- 488
			self.stageMatte:drawSegment( -- 489
				Vec2(sx, topY), -- 489
				Vec2(rightX, topY), -- 489
				1, -- 489
				line -- 489
			) -- 489
		end -- 489
	end -- 489
end -- 457
function WatchFrontend.prototype.showToast(self, text, duration) -- 495
	if duration == nil then -- 495
		duration = 1.8 -- 495
	end -- 495
	self.toastText = text -- 496
	self.toastTimer = duration -- 497
end -- 495
function WatchFrontend.prototype.getToastText(self) -- 500
	return self.toastTimer > 0 and self.toastText or "" -- 501
end -- 500
function WatchFrontend.prototype.drawToast(self, uiW) -- 504
	if self.toastTimer <= 0 or self.toastText == "" then -- 505
		return -- 506
	end -- 506
	local alpha = math.min(1, self.toastTimer * 2.4) -- 508
	local cx = uiW * 0.5 -- 509
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 510
	local veilW = math.max( -- 511
		340, -- 511
		math.min( -- 511
			uiW - 80, -- 511
			visualTextWidth(self.toastText, 18) + 84 -- 511
		) -- 511
	) -- 511
	drawSilkVeil( -- 512
		self.uiDraw, -- 512
		self.uiArt, -- 512
		"fe_toast_veil", -- 512
		cx, -- 512
		cy, -- 512
		veilW, -- 512
		40, -- 512
		PALETTE.inkWarm, -- 512
		0.88 * alpha, -- 512
		9 -- 512
	) -- 512
	self.texts:put( -- 513
		"sm", -- 513
		self.toastText, -- 513
		cx, -- 513
		cy, -- 513
		toColor(PALETTE.amberCore), -- 513
		0.5, -- 513
		0.5, -- 513
		"Center", -- 513
		1.4, -- 513
		0.96 * alpha, -- 513
		0.08 -- 513
	) -- 513
end -- 504
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 517
	local uiScale = math.max( -- 518
		0.25, -- 518
		math.min(w / 1280, h / 720) -- 518
	) -- 518
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 519
end -- 517
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 523
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 524
		return false -- 526
	end -- 526
	local useUiPtr = input.uiInside or input.uiPressed -- 528
	local ____useUiPtr_4 -- 529
	if useUiPtr then -- 529
		____useUiPtr_4 = input.uiInside -- 529
	else -- 529
		____useUiPtr_4 = input.inside -- 529
	end -- 529
	local inside = ____useUiPtr_4 -- 529
	local ____useUiPtr_5 -- 530
	if useUiPtr then -- 530
		____useUiPtr_5 = input.uiPressed -- 530
	else -- 530
		____useUiPtr_5 = input.fire.pressed -- 530
	end -- 530
	local pressed = ____useUiPtr_5 -- 530
	if not inside or not pressed then -- 531
		return false -- 532
	end -- 532
	local uiScale = math.max( -- 534
		0.25, -- 534
		math.min(w / 1280, h / 720) -- 534
	) -- 534
	local rawX = useUiPtr and input.uiX or input.mx -- 535
	local rawY = useUiPtr and input.uiY or input.my -- 536
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 537
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 538
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 539
	return rect.width > 0 and rect:containsPoint(pointer) -- 540
end -- 523
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 544
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 545
		return "none" -- 547
	end -- 547
	local hit = self.hud:getInteractPromptHit() -- 549
	if hit == nil then -- 550
		return "none" -- 551
	end -- 551
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 553
	local ____useUiPtr_6 -- 554
	if useUiPtr then -- 554
		____useUiPtr_6 = input.uiInside -- 554
	else -- 554
		____useUiPtr_6 = input.inside -- 554
	end -- 554
	local inside = ____useUiPtr_6 -- 554
	local ____useUiPtr_7 -- 555
	if useUiPtr then -- 555
		____useUiPtr_7 = input.uiPressed -- 555
	else -- 555
		____useUiPtr_7 = input.fire.pressed -- 555
	end -- 555
	local pressed = ____useUiPtr_7 -- 555
	local ____useUiPtr_8 -- 556
	if useUiPtr then -- 556
		____useUiPtr_8 = input.uiHeld -- 556
	else -- 556
		____useUiPtr_8 = input.fire.held -- 556
	end -- 556
	local held = ____useUiPtr_8 -- 556
	if not inside then -- 557
		return "none" -- 558
	end -- 558
	if hit.mode == "tap" and not pressed then -- 560
		return "none" -- 561
	end -- 561
	if hit.mode == "hold" and not held and not pressed then -- 563
		return "none" -- 564
	end -- 564
	local uiScale = math.max( -- 566
		0.25, -- 566
		math.min(w / 1280, h / 720) -- 566
	) -- 566
	local rawX = useUiPtr and input.uiX or input.mx -- 567
	local rawY = useUiPtr and input.uiY or input.my -- 568
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 569
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 570
end -- 544
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 573
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 574
end -- 573
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 578
	local offers = p:getStoryTalentOffers() -- 579
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 580
		return {} -- 581
	end -- 581
	local uiScale = math.max( -- 583
		0.25, -- 583
		math.min(w / 1280, h / 720) -- 583
	) -- 583
	return self.hud:talentCardRects( -- 584
		w / uiScale, -- 584
		h / uiScale, -- 584
		#offers, -- 584
		touchMode, -- 584
		self.stageVp.safeUi.top -- 584
	) -- 584
end -- 578
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 588
	if not p.escortFailed then -- 589
		return nil -- 590
	end -- 590
	local uiScale = math.max( -- 592
		0.25, -- 592
		math.min(w / 1280, h / 720) -- 592
	) -- 592
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 593
end -- 588
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 597
	if not p.escortFailed then -- 598
		return "" -- 599
	end -- 599
	if input.inputMode == "gamepad" and not input.uiPressed then -- 601
		return "" -- 602
	end -- 602
	local useUiPtr = input.uiInside or input.uiPressed -- 604
	local ____useUiPtr_9 -- 605
	if useUiPtr then -- 605
		____useUiPtr_9 = input.uiInside -- 605
	else -- 605
		____useUiPtr_9 = input.inside -- 605
	end -- 605
	local inside = ____useUiPtr_9 -- 605
	if not inside then -- 606
		return "" -- 607
	end -- 607
	local uiScale = math.max( -- 609
		0.25, -- 609
		math.min(w / 1280, h / 720) -- 609
	) -- 609
	local rawX = useUiPtr and input.uiX or input.mx -- 610
	local rawY = useUiPtr and input.uiY or input.my -- 611
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 612
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 613
	if btns.retry:containsPoint(pointer) then -- 614
		self.roguelikeUi.deathSelected = 0 -- 615
		return "retry" -- 616
	end -- 616
	if btns.title:containsPoint(pointer) then -- 618
		self.roguelikeUi.deathSelected = 1 -- 619
		return "title" -- 620
	end -- 620
	return "" -- 622
end -- 597
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 625
	if kind == "hover" then -- 626
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 627
	elseif kind == "confirm" then -- 628
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 629
	elseif kind == "back" then -- 630
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 631
	elseif kind == "start" then -- 632
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 633
	elseif kind == "pauseOpen" then -- 634
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 635
	elseif kind == "pauseClose" then -- 636
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 637
	elseif kind == "toggle" then -- 638
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 639
	end -- 639
end -- 625
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 644
	self:syncRuntimeHooks() -- 645
	local safeDt = math.min( -- 646
		0.05, -- 646
		math.max(0, dt) -- 646
	) -- 646
	self.time = self.time + safeDt -- 647
	if self.toastTimer > 0 then -- 648
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 649
	end -- 649
	if self.screen == "title" and self.boundPlay ~= nil then -- 651
		self.audio:stopRoomTransient() -- 652
		self.boundPlay = nil -- 653
	end -- 653
	self.audio:update(safeDt) -- 655
	self.xiaoman3d:hide() -- 656
	self.cam.projection = nil -- 657
	self.soundscape:updateMenu(self.screen, self.audio) -- 658
	self:setVisible(true) -- 659
	self:clearAll() -- 660
	local uiScale = self:resizeInterface(w, h) -- 661
	local act = self.menus:updateAndDrawScreen( -- 662
		dt, -- 663
		self.screen, -- 664
		input, -- 665
		self.stage, -- 666
		self.bgDraw, -- 667
		self.bgGlow, -- 668
		self.backdropArt, -- 669
		self.uiArt, -- 670
		self.uiDraw, -- 671
		self.uiInkDraw, -- 672
		self.uiGlow, -- 673
		self.texts, -- 674
		w, -- 675
		h, -- 676
		uiScale, -- 677
		self.stageVp.safeUi -- 678
	) -- 678
	if self.screen == "title" then -- 680
		self.sceneFx:drawTitleAtmosphere( -- 681
			self.bgGlow, -- 681
			self.fgGlow, -- 681
			self.backdropArt, -- 681
			self.worldArt, -- 681
			w, -- 681
			h, -- 681
			self.time -- 681
		) -- 681
	end -- 681
	self:drawToast(w / uiScale) -- 683
	self:finishFrame() -- 684
	return act -- 685
end -- 644
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 689
	local offers = p:getStoryTalentOffers() -- 690
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 691
		return false -- 692
	end -- 692
	if input.inputMode == "gamepad" and not input.uiPressed then -- 694
		return false -- 695
	end -- 695
	local useUiPtr = input.uiInside or input.uiPressed -- 697
	local ____useUiPtr_10 -- 698
	if useUiPtr then -- 698
		____useUiPtr_10 = input.uiInside -- 698
	else -- 698
		____useUiPtr_10 = input.inside -- 698
	end -- 698
	local inside = ____useUiPtr_10 -- 698
	if not inside then -- 699
		return false -- 700
	end -- 700
	local uiScale = math.max( -- 702
		0.25, -- 702
		math.min(w / 1280, h / 720) -- 702
	) -- 702
	local uiW = w / uiScale -- 703
	local uiH = h / uiScale -- 704
	local rawX = useUiPtr and input.uiX or input.mx -- 705
	local rawY = useUiPtr and input.uiY or input.my -- 706
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 707
	local boxes = self.hud:talentCardRects( -- 708
		uiW, -- 708
		uiH, -- 708
		#offers, -- 708
		input:isTouchMode(), -- 708
		self.stageVp.safeUi.top -- 708
	) -- 708
	local i = 0 -- 709
	do -- 709
		i = 0 -- 710
		while i < #boxes do -- 710
			if boxes[i + 1]:containsPoint(pointer) then -- 711
				return p:chooseTalent(i) -- 712
			end -- 712
			i = i + 1 -- 710
		end -- 710
	end -- 710
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 716
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 717
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 718
end -- 689
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 723
	self:syncRuntimeHooks() -- 724
	self:setVisible(true) -- 725
	if self.boundPlay ~= p then -- 726
		self:bindPlay(p, w, h) -- 727
	end -- 727
	local safeDt = math.min( -- 729
		0.05, -- 729
		math.max(0.001, dt) -- 729
	) -- 729
	if self.toastTimer > 0 then -- 730
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 731
	end -- 731
	self.audio:setPaused(p.paused) -- 733
	self.audio:setCameraRef( -- 734
		self.cam.x, -- 734
		w / math.max(0.25, self.cam.ppu) -- 734
	) -- 734
	self.audio:update(safeDt) -- 735
	local ev -- 737
	local worldDt = 0 -- 738
	local uiDt = 0 -- 739
	if not p.paused then -- 741
		ev = self.adapter:sample(p) -- 743
		local ____ev_shotFired_11 -- 744
		if ev.shotFired then -- 744
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 744
		else -- 744
			____ev_shotFired_11 = nil -- 744
		end -- 744
		local shotMuzzle = ____ev_shotFired_11 -- 744
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 745
		self.audio:ingestEvents(ev, p) -- 746
		if ev.playerHit then -- 747
			input:vibrate(0.036) -- 748
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 749
			input:vibrate(0.024) -- 750
		elseif ev.coverDeflect then -- 751
			input:vibrate(0.018) -- 752
		elseif ev.knockPulse then -- 753
			input:vibrate(0.014) -- 754
		end -- 754
	else -- 754
		ev = self.adapter:emptyFrame(p) -- 758
		self.narrative.wipeT = 0 -- 759
	end -- 759
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 762
	if not p.paused then -- 763
		local clampedScale = math.max( -- 764
			0, -- 764
			math.min(2, view.timeScale) -- 764
		) -- 764
		uiDt = safeDt -- 765
		worldDt = safeDt * clampedScale -- 766
	end -- 766
	local uiScale = self:resizeInterface(w, h) -- 769
	local uiW = w / uiScale -- 770
	local uiH = h / uiScale -- 771
	local ctx = { -- 773
		p = p, -- 774
		view = view, -- 775
		events = ev, -- 776
		input = input, -- 777
		cam = self.cam, -- 778
		audio = self.audio, -- 779
		assets = self.worldArt, -- 780
		backdropArt = self.backdropArt, -- 781
		worldArt = self.worldArt, -- 782
		uiArt = self.uiArt, -- 783
		uiMask = self.uiMask, -- 784
		dioramaBg = self.dioramaBg, -- 785
		dioramaWorld = self.dioramaWorld, -- 786
		dioramaFg = self.dioramaFg, -- 787
		texts = self.texts, -- 788
		worldDt = worldDt, -- 789
		uiDt = uiDt, -- 790
		w = w, -- 791
		h = h, -- 792
		uiW = uiW, -- 793
		uiH = uiH, -- 794
		uiScale = uiScale, -- 795
		safeUi = self.stageVp.safeUi, -- 796
		paused = p.paused -- 797
	} -- 797
	local i = 0 -- 801
	do -- 801
		i = 0 -- 802
		while i < #self.plugins do -- 802
			local pl = self.plugins[i + 1] -- 803
			if pl.update ~= nil then -- 804
				pl:update(ctx) -- 805
			end -- 805
			i = i + 1 -- 802
		end -- 802
	end -- 802
	self.roguelikeUi:update(ctx) -- 808
	if not p.paused then -- 810
		self.time = self.time + worldDt -- 811
		self.cam:update(worldDt, p, w, h) -- 812
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 813
		self.audio:setCameraRef( -- 814
			self.cam.x, -- 814
			w / math.max(0.25, self.cam.ppu) -- 814
		) -- 814
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 815
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 816
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 817
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 818
		if view.visualMode == "pixel" then -- 819
			self.sceneFx:update(worldDt, p, self.cam) -- 820
		end -- 820
		self.vfx:update( -- 822
			worldDt, -- 822
			themeOf(p.room.key).ambient -- 822
		) -- 822
		self.hud:update(safeDt, p) -- 823
		self.narrative:update( -- 824
			safeDt, -- 824
			p, -- 824
			ev, -- 824
			input.frameInteractPressed, -- 824
			self.audio -- 824
		) -- 824
	else -- 824
		self.cam:update(0, p, w, h) -- 826
	end -- 826
	self:clearAll() -- 829
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 831
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 832
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 833
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 834
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 835
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 837
	if use3D then -- 843
		local ____temp_12 -- 846
		if towerLive ~= nil then -- 846
			____temp_12 = towerLive.active -- 846
		else -- 846
			____temp_12 = false -- 846
		end -- 846
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 845
		local ____temp_13 -- 852
		if gateDbg ~= nil then -- 852
			____temp_13 = gateDbg.active -- 852
		else -- 852
			____temp_13 = false -- 852
		end -- 852
		local camCue = { -- 844
			tower = ____temp_14, -- 845
			gate = { -- 851
				active = ____temp_13, -- 852
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 853
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 854
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 855
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 856
			}, -- 856
			outside = { -- 858
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 859
				latchOpenT = 0 -- 860
			} -- 860
		} -- 860
		self.xiaoman3d:render( -- 863
			p, -- 863
			self.cam, -- 863
			self.actors, -- 863
			worldDt, -- 863
			w, -- 863
			h, -- 863
			self.stageVp, -- 863
			self.worldOverlayDraw, -- 863
			camCue -- 863
		) -- 863
	else -- 863
		self.xiaoman3d:hide() -- 865
		self.cam.projection = nil -- 866
		local backdropHandled = false -- 869
		do -- 869
			i = 0 -- 870
			while i < #self.plugins do -- 870
				local pl = self.plugins[i + 1] -- 871
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 872
					backdropHandled = true -- 873
				end -- 873
				i = i + 1 -- 870
			end -- 870
		end -- 870
		if not backdropHandled then -- 876
			self.stage:drawBackdrop( -- 877
				self.bgDraw, -- 877
				self.bgGlow, -- 877
				self.backdropArt, -- 877
				p, -- 877
				self.cam, -- 877
				self.time -- 877
			) -- 877
		end -- 877
		if view.visualMode == "pixel" then -- 879
			self.escortWorld:drawBackdropOverlay( -- 880
				self.bgDraw, -- 880
				self.bgGlow, -- 880
				self.backdropArt, -- 880
				p, -- 880
				self.cam, -- 880
				self.time, -- 880
				self.escortTowerDraw -- 880
			) -- 880
			self.sceneFx:drawBackdropFx( -- 881
				self.bgDraw, -- 881
				self.bgGlow, -- 881
				self.backdropArt, -- 881
				p, -- 881
				self.cam -- 881
			) -- 881
		end -- 881
		local worldHandled = false -- 885
		do -- 885
			i = 0 -- 886
			while i < #self.plugins do -- 886
				local pl = self.plugins[i + 1] -- 887
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 888
					worldHandled = true -- 889
				end -- 889
				i = i + 1 -- 886
			end -- 886
		end -- 886
		if not worldHandled then -- 892
			self.stage:drawPlayableWorld( -- 893
				self.groundDraw, -- 894
				self.fgGlow, -- 895
				self.worldArt, -- 896
				p, -- 897
				self.cam, -- 898
				self.time, -- 899
				self.occlusion, -- 900
				worldDt, -- 901
				self.groundArt, -- 902
				self.fgDraw, -- 903
				self.worldOverlayDraw -- 904
			) -- 904
		end -- 904
		local propsHandled = false -- 909
		do -- 909
			i = 0 -- 910
			while i < #self.plugins do -- 910
				local pl = self.plugins[i + 1] -- 911
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 912
					propsHandled = true -- 913
				end -- 913
				i = i + 1 -- 910
			end -- 910
		end -- 910
		if not propsHandled then -- 916
			self.props:drawAll( -- 917
				self.fgDraw, -- 917
				self.fgGlow, -- 917
				self.worldArt, -- 917
				p, -- 917
				self.cam, -- 917
				self.time, -- 917
				self.occlusion, -- 917
				worldDt, -- 917
				self.groundArt -- 917
			) -- 917
		end -- 917
		if view.visualMode == "pixel" then -- 919
			self.escortWorld:drawWorldSetpieces( -- 920
				self.fgDraw, -- 920
				self.fgGlow, -- 920
				self.worldArt, -- 920
				p, -- 920
				view, -- 920
				self.cam, -- 920
				self.time -- 920
			) -- 920
			self.sceneFx:drawWorldFx( -- 921
				self.fgDraw, -- 921
				self.fgGlow, -- 921
				self.worldArt, -- 921
				p, -- 921
				self.cam -- 921
			) -- 921
		end -- 921
		if view.visualMode ~= "museum" then -- 925
			local pose -- 926
			for ____, pl in ipairs(self.plugins) do -- 927
				if pl.drawPartyPose ~= nil then -- 928
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 929
					if pose ~= nil then -- 930
						break -- 930
					end -- 930
				end -- 930
			end -- 930
			self.actors:drawAll( -- 933
				self.worldOverlayDraw, -- 933
				self.fgGlow, -- 933
				self.worldArt, -- 933
				p, -- 933
				self.cam, -- 933
				pose -- 933
			) -- 933
		end -- 933
		do -- 933
			i = 0 -- 935
			while i < #self.plugins do -- 935
				local pl = self.plugins[i + 1] -- 936
				if pl.drawActorsOverlay ~= nil then -- 937
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 938
				end -- 938
				i = i + 1 -- 935
			end -- 935
		end -- 935
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 941
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 944
		if view.visualMode == "pixel" then -- 947
			self.stage:drawForegroundFraming( -- 948
				self.worldOverlayDraw, -- 948
				w, -- 948
				h, -- 948
				p, -- 948
				self.cam -- 948
			) -- 948
			self.escortWorld:drawForegroundFraming( -- 949
				self.worldOverlayDraw, -- 949
				self.fgGlow, -- 949
				self.worldArt, -- 949
				p, -- 949
				self.cam, -- 949
				self.time -- 949
			) -- 949
			self.sceneFx:drawForegroundWeather( -- 950
				self.fgGlow, -- 950
				p, -- 950
				self.cam, -- 950
				w, -- 950
				h -- 950
			) -- 950
		end -- 950
	end -- 950
	self.vfx:drawScreenVfx( -- 953
		self.fgGlow, -- 953
		w, -- 953
		h, -- 953
		p.room.key, -- 953
		not use3D and view.visualMode ~= "pixel" -- 953
	) -- 953
	local action = {type = "none"} -- 956
	if p.paused then -- 957
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 958
		action = self.menus:updateAndDrawPause( -- 962
			safeDt, -- 963
			input, -- 964
			self.uiDraw, -- 965
			self.uiInkDraw, -- 966
			self.uiArt, -- 967
			self.uiGlow, -- 968
			self.texts, -- 969
			uiW, -- 970
			uiH, -- 971
			uiScale, -- 972
			view.assistHintsEnabled, -- 973
			function() -- 974
				local next = self.contract:toggleAssistHints() -- 975
				input.settings.assistHints = next -- 976
				saveControlSettings(input.settings) -- 977
			end, -- 974
			self.stageVp.safeUi, -- 979
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 980
			view.roguelike.active, -- 981
			function() -- 982
				self.roguelikeUi:openLedger() -- 983
			end, -- 982
			canSaveCurrent, -- 985
			p.room.key == "tutorial" -- 986
		) -- 986
	else -- 986
		local cutsceneHandled = false -- 990
		do -- 990
			i = 0 -- 991
			while i < #self.plugins do -- 991
				local pl = self.plugins[i + 1] -- 992
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 993
					self.uiDraw, -- 994
					self.uiInkDraw, -- 994
					self.uiArt, -- 994
					self.uiGlow, -- 994
					ctx -- 994
				) then -- 994
					cutsceneHandled = true -- 995
				end -- 995
				i = i + 1 -- 991
			end -- 991
		end -- 991
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 999
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1000
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1001
		if not cutsceneHandled and not roguelikeModal then -- 1002
			local ____touchOverlayVisible_15 -- 1003
			if touchOverlayVisible then -- 1003
				____touchOverlayVisible_15 = input:getTouchPauseAvoidUi() -- 1003
			else -- 1003
				____touchOverlayVisible_15 = 0 -- 1003
			end -- 1003
			local touchPauseAvoidUi = ____touchOverlayVisible_15 -- 1003
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1004
			local ____useHudPtr_16 -- 1005
			if useHudPtr then -- 1005
				____useHudPtr_16 = input.uiInside -- 1005
			else -- 1005
				____useHudPtr_16 = input.inside -- 1005
			end -- 1005
			local hudPtrInside = ____useHudPtr_16 -- 1005
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1006
			self.hud:draw( -- 1007
				self.uiDraw, -- 1008
				self.uiInkDraw, -- 1009
				self.uiArt, -- 1010
				self.uiGlow, -- 1011
				self.texts, -- 1012
				p, -- 1013
				self.cam, -- 1014
				self.vfx, -- 1015
				self.narrative.letterbox, -- 1016
				uiScale, -- 1017
				view.assistHintsEnabled, -- 1018
				true, -- 1019
				input.inputMode, -- 1020
				input.gamepadLayout, -- 1021
				self.stageVp.safeUi, -- 1022
				input.retryHoldProgress, -- 1023
				touchOverlayVisible, -- 1024
				hudPtr, -- 1025
				hudPtrInside, -- 1026
				touchPauseAvoidUi -- 1027
			) -- 1027
			if view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1029
				local wpAlpha = math.max( -- 1034
					0, -- 1034
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1034
				) -- 1034
				self.waypoints:draw( -- 1035
					safeDt, -- 1036
					self.uiDraw, -- 1037
					self.uiInkDraw, -- 1038
					self.uiArt, -- 1039
					self.uiGlow, -- 1040
					self.texts, -- 1041
					p, -- 1042
					self.cam, -- 1043
					guideState.waypoints, -- 1044
					uiW, -- 1045
					uiH, -- 1046
					uiScale, -- 1047
					input.inputMode, -- 1048
					self.stageVp.safeUi, -- 1049
					touchOverlayVisible, -- 1050
					self.hud:hasActiveWorldPrompt(), -- 1051
					wpAlpha -- 1052
				) -- 1052
			end -- 1052
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1055
			local savedBannerT = self.narrative.bannerT -- 1056
			if suppressBanner then -- 1057
				self.narrative.bannerT = 0 -- 1058
			end -- 1058
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1060
			self.narrative:draw( -- 1061
				self.uiDraw, -- 1062
				self.uiInkDraw, -- 1063
				self.uiGlow, -- 1064
				self.uiArt, -- 1065
				self.texts, -- 1066
				p, -- 1067
				uiW, -- 1068
				uiH, -- 1069
				view.assistHintsEnabled, -- 1070
				input.inputMode, -- 1071
				input.gamepadLayout, -- 1072
				self.stageVp.safeUi, -- 1073
				self.cam, -- 1074
				uiScale, -- 1075
				self.hud:getInteractPromptHit() ~= nil, -- 1076
				use3D, -- 1077
				hasRouteTrackTop, -- 1078
				guideState -- 1079
			) -- 1079
			if suppressBanner then -- 1081
				self.narrative.bannerT = savedBannerT -- 1082
			end -- 1082
		elseif cutsceneHandled then -- 1084
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1086
				self.waypoints:draw( -- 1087
					safeDt, -- 1088
					self.uiDraw, -- 1089
					self.uiInkDraw, -- 1090
					self.uiArt, -- 1091
					self.uiGlow, -- 1092
					self.texts, -- 1093
					p, -- 1094
					self.cam, -- 1095
					guideState.waypoints, -- 1096
					uiW, -- 1097
					uiH, -- 1098
					uiScale, -- 1099
					input.inputMode, -- 1100
					self.stageVp.safeUi, -- 1101
					touchOverlayVisible, -- 1102
					false, -- 1103
					0.96 -- 1104
				) -- 1104
				self.narrative:drawPrologueEscapeGuide( -- 1106
					self.uiDraw, -- 1107
					self.uiInkDraw, -- 1108
					self.uiGlow, -- 1109
					self.uiArt, -- 1110
					self.texts, -- 1111
					p, -- 1112
					uiW, -- 1113
					uiH, -- 1114
					input.inputMode, -- 1115
					input.gamepadLayout, -- 1116
					self.stageVp.safeUi, -- 1117
					guideState -- 1118
				) -- 1118
			end -- 1118
			self.narrative:drawCutsceneDialogue( -- 1122
				self.uiDraw, -- 1123
				self.uiInkDraw, -- 1124
				self.uiArt, -- 1125
				self.texts, -- 1126
				p, -- 1127
				uiW, -- 1128
				uiH, -- 1129
				self.stageVp.safeUi, -- 1130
				self.uiGlow -- 1131
			) -- 1131
		end -- 1131
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1135
		do -- 1135
			i = 0 -- 1136
			while i < #self.plugins do -- 1136
				local pl = self.plugins[i + 1] -- 1137
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1138
					self.uiDraw, -- 1139
					self.uiInkDraw, -- 1139
					self.uiArt, -- 1139
					self.uiGlow, -- 1139
					ctx -- 1139
				) then -- 1139
					suppressReticle = true -- 1140
				end -- 1140
				i = i + 1 -- 1136
			end -- 1136
		end -- 1136
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1143
			self.uiDraw, -- 1144
			self.uiInkDraw, -- 1144
			self.uiArt, -- 1144
			self.uiGlow, -- 1144
			ctx -- 1144
		) then -- 1144
			suppressReticle = true -- 1145
		end -- 1145
		local ____temp_20 = not suppressReticle -- 1147
		if ____temp_20 then -- 1147
			local ____temp_19 = p.room.key == "tutorial" -- 1147
			if ____temp_19 then -- 1147
				local ____opt_17 = p.tutorialGuide -- 1147
				____temp_19 = (____opt_17 and ____opt_17.completed) == true -- 1147
			end -- 1147
			____temp_20 = not ____temp_19 -- 1147
		end -- 1147
		if ____temp_20 then -- 1147
			self.hud:drawReticleOverlay( -- 1148
				self.uiInkDraw, -- 1149
				self.uiArt, -- 1150
				self.uiGlow, -- 1151
				p, -- 1152
				self.cam, -- 1153
				self.vfx, -- 1154
				self.narrative.letterbox, -- 1155
				uiScale, -- 1156
				input:isTouchMode() -- 1157
			) -- 1157
		end -- 1157
		if p.room.key == "tutorial" then -- 1162
			action = self:drawTutorialStageUi( -- 1163
				p, -- 1163
				input, -- 1163
				uiW, -- 1163
				uiH, -- 1163
				uiScale, -- 1163
				touchOverlayVisible -- 1163
			) -- 1163
		else -- 1163
			self:updateAndDrawJitTip( -- 1166
				p, -- 1167
				input, -- 1168
				uiDt, -- 1169
				uiW, -- 1170
				uiH, -- 1171
				uiScale, -- 1172
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1173
			) -- 1173
		end -- 1173
		if view.isRehearsal then -- 1178
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1179
			drawSilkVeil( -- 1180
				self.uiDraw, -- 1180
				self.uiArt, -- 1180
				"rehearsal_tag_veil", -- 1180
				uiW * 0.5, -- 1180
				uiH - 22 - self.stageVp.safeUi.top, -- 1180
				168, -- 1180
				26, -- 1180
				PALETTE.inkWarm, -- 1180
				0.74, -- 1180
				8 -- 1180
			) -- 1180
			self.texts:put( -- 1181
				"xs", -- 1181
				badgeText, -- 1181
				uiW * 0.5, -- 1181
				uiH - 22 - self.stageVp.safeUi.top, -- 1181
				toColor(PALETTE.amberCore), -- 1181
				0.5, -- 1181
				0.5, -- 1181
				"Center", -- 1181
				1.2, -- 1181
				0.92, -- 1181
				0.08 -- 1181
			) -- 1181
		end -- 1181
	end -- 1181
	self:drawToast(uiW) -- 1185
	self:finishFrame() -- 1186
	return action -- 1187
end -- 723
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1191
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1199
	local ____useUiPtr_21 -- 1200
	if useUiPtr then -- 1200
		____useUiPtr_21 = input.uiInside -- 1200
	else -- 1200
		____useUiPtr_21 = input.inside -- 1200
	end -- 1200
	local ptrInside = ____useUiPtr_21 -- 1200
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1201
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1202
	local ____opt_22 = p.tutorialGuide -- 1205
	if (____opt_22 and ____opt_22.completed) == true then -- 1205
		local dlgW = math.min(580, uiW - 96) -- 1206
		local dlgH = 264 -- 1207
		local dlgX = (uiW - dlgW) * 0.5 -- 1208
		local dlgY = (uiH - dlgH) * 0.5 -- 1209
		local btnW = 204 -- 1210
		local btnH = 42 -- 1211
		local btnGap = 28 -- 1212
		local btnY = dlgY + 34 -- 1213
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1214
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1215
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1216
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1217
		if input.navLeft or input.navPrevTab then -- 1219
			self.tutorialDoneSel = 0 -- 1220
		elseif input.navRight or input.navNextTab then -- 1221
			self.tutorialDoneSel = 1 -- 1222
		elseif hit0 then -- 1223
			self.tutorialDoneSel = 0 -- 1224
		elseif hit1 then -- 1225
			self.tutorialDoneSel = 1 -- 1226
		end -- 1226
		self.uiDraw:drawRect( -- 1229
			Rect(0, 0, uiW, uiH), -- 1229
			Color(7, 10, 16, 178) -- 1229
		) -- 1229
		self.uiDraw:drawRect( -- 1230
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1230
			Color(14, 18, 28, 246) -- 1230
		) -- 1230
		drawFiligreeCorners( -- 1231
			self.uiInkDraw, -- 1231
			self.uiArt, -- 1231
			"tut_done_frame", -- 1231
			dlgX, -- 1231
			dlgY, -- 1231
			dlgW, -- 1231
			dlgH, -- 1231
			PALETTE.amberCore, -- 1231
			0.88, -- 1231
			28, -- 1231
			true, -- 1231
			5 -- 1231
		) -- 1231
		self.texts:put( -- 1232
			"lg", -- 1232
			"初演成器 · 准备启程", -- 1232
			uiW * 0.5, -- 1232
			dlgY + dlgH - 42, -- 1232
			toColor(PALETTE.textBright), -- 1232
			0.5, -- 1232
			0.5, -- 1232
			"Center", -- 1232
			3, -- 1232
			0.98, -- 1232
			0.1 -- 1232
		) -- 1232
		drawHairline( -- 1233
			self.uiInkDraw, -- 1233
			self.uiArt, -- 1233
			"tut_done_div", -- 1233
			uiW * 0.5, -- 1233
			dlgY + dlgH - 70, -- 1233
			dlgW - 88, -- 1233
			PALETTE.silkDim, -- 1233
			0.58, -- 1233
			true, -- 1233
			4 -- 1233
		) -- 1233
		self.texts:put( -- 1234
			"sm", -- 1234
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1234
			uiW * 0.5, -- 1234
			dlgY + dlgH - 106, -- 1234
			toColor(PALETTE.amberCore), -- 1234
			0.5, -- 1234
			0.5, -- 1234
			"Center", -- 1234
			0.8, -- 1234
			0.96, -- 1234
			0.08 -- 1234
		) -- 1234
		self.texts:put( -- 1235
			"xs", -- 1235
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1235
			uiW * 0.5, -- 1235
			dlgY + dlgH - 134, -- 1235
			toColor(PALETTE.textMid), -- 1235
			0.5, -- 1235
			0.5, -- 1235
			"Center", -- 1235
			0.4, -- 1235
			0.9, -- 1235
			0.08 -- 1235
		) -- 1235
		local function drawBtn(box, label, selected, primary) -- 1237
			if selected and primary then -- 1238
				fillRadialGlow( -- 1239
					self.uiGlow, -- 1239
					box.x + box.width * 0.5, -- 1239
					box.y + box.height * 0.5, -- 1239
					box.width * 0.55, -- 1239
					28, -- 1239
					toColor(PALETTE.rouge, 54), -- 1239
					Color(182, 58, 56, 0), -- 1239
					12 -- 1239
				) -- 1239
			end -- 1239
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1241
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1244
			self.uiInkDraw:drawRect( -- 1245
				box, -- 1245
				fill, -- 1245
				selected and 1.3 or 0.9, -- 1245
				toColor(bd, selected and 238 or 145) -- 1245
			) -- 1245
			self.texts:put( -- 1246
				"sm", -- 1246
				label, -- 1246
				box.x + box.width * 0.5, -- 1246
				box.y + box.height * 0.5, -- 1246
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1246
				0.5, -- 1246
				0.5, -- 1246
				"Center", -- 1246
				1.4, -- 1246
				selected and 1 or 0.86, -- 1246
				0.08 -- 1246
			) -- 1246
		end -- 1237
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1248
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1249
		if input.navBack or input.uiRightPressed then -- 1251
			self:playMenuUiSound("back") -- 1252
			return {type = "toTitle"} -- 1253
		end -- 1253
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1255
			input.fire.pressed = false -- 1256
			input.uiPressed = false -- 1257
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1258
			self:playMenuUiSound(goStart and "start" or "back") -- 1259
			return {type = goStart and "start" or "toTitle"} -- 1260
		end -- 1260
		return {type = "none"} -- 1262
	end -- 1262
	local safe = self.stageVp.safeUi -- 1266
	local btnW = 78 -- 1267
	local btnH = 26 -- 1268
	local gap = 8 -- 1269
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1270
	local rightEdge = uiW - 32 - safe.right -- 1271
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1272
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1273
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1274
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1275
	self.uiDraw:drawRect( -- 1277
		resetBox, -- 1277
		Color(14, 18, 28, resetHover and 228 or 178), -- 1277
		0.9, -- 1277
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1277
	) -- 1277
	self.texts:put( -- 1278
		"xs", -- 1278
		"重练本节", -- 1278
		resetBox.x + btnW * 0.5, -- 1278
		topY, -- 1278
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1278
		0.5, -- 1278
		0.5, -- 1278
		"Center", -- 1278
		0.4, -- 1278
		0.94, -- 1278
		0.08 -- 1278
	) -- 1278
	self.uiDraw:drawRect( -- 1280
		skipBox, -- 1280
		Color(24, 18, 22, skipHover and 232 or 184), -- 1280
		0.9, -- 1280
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1280
	) -- 1280
	self.texts:put( -- 1281
		"xs", -- 1281
		"跳过本节", -- 1281
		skipBox.x + btnW * 0.5, -- 1281
		topY, -- 1281
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1281
		0.5, -- 1281
		0.5, -- 1281
		"Center", -- 1281
		0.4, -- 1281
		0.96, -- 1281
		0.08 -- 1281
	) -- 1281
	if clicked and resetHover then -- 1283
		input.fire.pressed = false -- 1284
		input.fire.held = false -- 1285
		input.uiPressed = false -- 1286
		self:playMenuUiSound("toggle") -- 1287
		return {type = "tutorialResetStep"} -- 1288
	end -- 1288
	if clicked and skipHover then -- 1290
		input.fire.pressed = false -- 1291
		input.fire.held = false -- 1292
		input.uiPressed = false -- 1293
		self:playMenuUiSound("confirm") -- 1294
		return {type = "tutorialSkipStep"} -- 1295
	end -- 1295
	return {type = "none"} -- 1297
end -- 1191
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1301
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1311
		input.settings.reloadTipSeen = true -- 1312
		saveControlSettings(input.settings) -- 1313
		if self.jitTip.activeKind == "reload" then -- 1314
			self.jitTip:dismiss() -- 1315
		end -- 1315
	end -- 1315
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1318
		input.settings.craftTipSeen = true -- 1319
		saveControlSettings(input.settings) -- 1320
		if self.jitTip.activeKind == "craft" then -- 1321
			self.jitTip:dismiss() -- 1322
		end -- 1322
	end -- 1322
	if not input.settings.assistHints then -- 1326
		self.jitTip:dismiss() -- 1327
		return -- 1328
	end -- 1328
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1330
		return -- 1332
	end -- 1332
	if self.jitTip.activeKind == nil then -- 1335
		local ____opt_24 = p.room.campaign -- 1336
		if (____opt_24 and ____opt_24.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1336
			self.jitTip:show("reload") -- 1337
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1338
			self.jitTip:show("craft") -- 1339
		end -- 1339
	end -- 1339
	local kind = self.jitTip.activeKind -- 1343
	if kind == nil then -- 1344
		return -- 1344
	end -- 1344
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1346
	local ____useUiPtr_26 -- 1347
	if useUiPtr then -- 1347
		____useUiPtr_26 = input.uiInside -- 1347
	else -- 1347
		____useUiPtr_26 = input.inside -- 1347
	end -- 1347
	local ptrInside = ____useUiPtr_26 -- 1347
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1348
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1349
	local res = self.jitTip:updateAndDraw( -- 1351
		{ -- 1352
			dt = uiDt, -- 1353
			inside = ptrInside, -- 1354
			pointer = ptr, -- 1355
			click = clicked, -- 1356
			mode = input.inputMode, -- 1357
			layout = input.settings.gamepadLayout, -- 1358
			safe = self.stageVp.safeUi -- 1359
		}, -- 1359
		self.uiDraw, -- 1361
		self.uiInkDraw, -- 1362
		self.uiArt, -- 1363
		self.uiGlow, -- 1364
		self.texts, -- 1365
		uiW, -- 1366
		uiH, -- 1367
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1368
	) -- 1368
	if res == "dismissed" then -- 1371
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1372
			input.settings.reloadTipSeen = true -- 1373
			saveControlSettings(input.settings) -- 1374
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1375
			input.settings.craftTipSeen = true -- 1376
			saveControlSettings(input.settings) -- 1377
		end -- 1377
		if clicked then -- 1379
			input.fire.pressed = false -- 1380
			input.uiPressed = false -- 1381
		end -- 1381
	elseif res == "consumed" and clicked then -- 1383
		input.fire.pressed = false -- 1384
		input.uiPressed = false -- 1385
	end -- 1385
end -- 1301
return ____exports -- 1301
