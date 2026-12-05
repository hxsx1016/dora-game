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
	self.audio:prewarmUiAudio() -- 123
	self.menus.onUiSound = function(____, kind) -- 124
		self:playMenuUiSound(kind) -- 125
	end -- 124
	self.menus.onAudioSettingsChanged = function(____, inp) -- 127
		self.audio:applyUserVolumes(inp.settings) -- 128
	end -- 127
	self.menus.onAssistSettingsChanged = function(____, inp) -- 130
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 131
	end -- 130
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 133
		if rowId == "modeLock" then -- 134
			if inp:isModeLocked() then -- 135
				self:showToast( -- 136
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 136
					2.2 -- 136
				) -- 136
			else -- 136
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 138
			end -- 138
		elseif rowId == "modeSelect" then -- 140
			self:showToast( -- 141
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 141
				2.4 -- 141
			) -- 141
		end -- 141
	end -- 133
	local additive = BlendFunc("SrcAlpha", "One") -- 145
	self.bgDraw = DrawNode() -- 147
	self.bgDraw.order = 10 -- 148
	self.bgDraw:addTo(self.layerRoot) -- 149
	self.escortTowerDraw = DrawNode() -- 152
	self.escortTowerDraw.order = 13 -- 153
	self.escortTowerDraw:addTo(self.layerRoot) -- 154
	self.bgGlow = DrawNode() -- 156
	self.bgGlow.order = 15 -- 157
	self.bgGlow.blendFunc = additive -- 158
	self.bgGlow:addTo(self.layerRoot) -- 159
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 161
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 162
	self.groundDraw = DrawNode() -- 164
	self.groundDraw.order = 20 -- 165
	self.groundDraw:addTo(self.layerRoot) -- 166
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 167
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 168
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 169
	self.worldOverlayDraw = DrawNode() -- 170
	self.worldOverlayDraw.order = 33 -- 171
	self.worldOverlayDraw:addTo(self.layerRoot) -- 172
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 173
	self.fgDraw = DrawNode() -- 175
	self.fgDraw.order = 30 -- 176
	self.fgDraw:addTo(self.layerRoot) -- 177
	self.fgGlow = DrawNode() -- 179
	self.fgGlow.order = 35 -- 180
	self.fgGlow.blendFunc = additive -- 181
	self.fgGlow:addTo(self.layerRoot) -- 182
	self.uiLayer = Node() -- 184
	self.uiLayer.order = 40 -- 185
	self.uiLayer:addTo(self.layerRoot) -- 186
	self.uiDraw = DrawNode() -- 188
	self.uiDraw.order = 0 -- 189
	self.uiDraw:addTo(self.uiLayer) -- 190
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 192
	self.uiInkDraw = DrawNode() -- 194
	self.uiInkDraw.order = 4 -- 195
	self.uiInkDraw:addTo(self.uiLayer) -- 196
	self.uiGlow = DrawNode() -- 198
	self.uiGlow.order = 6 -- 199
	self.uiGlow.blendFunc = additive -- 200
	self.uiGlow:addTo(self.uiLayer) -- 201
	self.uiMask = DrawNode() -- 203
	self.uiMask.order = 8 -- 204
	self.uiMask:addTo(self.uiLayer) -- 205
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 207
	self.roguelikeUi = __TS__New( -- 211
		RoguelikeUiPlugin, -- 211
		self.contract, -- 212
		function() return self.hud.talentSelected end, -- 213
		function(idx) -- 214
			self.hud.talentSelected = idx -- 215
		end -- 214
	) -- 214
	self.hud.roguelikeUiHandled = true -- 218
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 219
		w, -- 220
		h, -- 220
		count, -- 220
		touchMode, -- 220
		safeTop -- 220
	) end -- 219
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 234
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 235
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 236
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 237
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 238
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 239
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 240
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 241
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 242
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 243
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 244
end -- 111
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 248
	local i = 0 -- 249
	do -- 249
		i = 0 -- 250
		while i < #self.plugins do -- 250
			if self.plugins[i + 1].id == plugin.id then -- 251
				self.plugins[i + 1] = plugin -- 252
				self:syncRuntimeHooks() -- 253
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 254
					plugin:onBindPlay( -- 255
						self.boundPlay, -- 255
						self.contract:peekSnapshot(self.boundPlay) -- 255
					) -- 255
				end -- 255
				return -- 257
			end -- 257
			i = i + 1 -- 250
		end -- 250
	end -- 250
	local ____self_plugins_0 = self.plugins -- 260
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 260
	self:syncRuntimeHooks() -- 261
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 262
		plugin:onBindPlay( -- 263
			self.boundPlay, -- 263
			self.contract:peekSnapshot(self.boundPlay) -- 263
		) -- 263
	end -- 263
end -- 248
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 268
	local w = 0 -- 269
	local i = 0 -- 270
	do -- 270
		i = 0 -- 271
		while i < #self.plugins do -- 271
			if self.plugins[i + 1].id ~= id then -- 272
				self.plugins[w + 1] = self.plugins[i + 1] -- 273
				w = w + 1 -- 274
			end -- 274
			i = i + 1 -- 271
		end -- 271
	end -- 271
	__TS__ArraySetLength(self.plugins, w) -- 277
	self:syncRuntimeHooks() -- 278
end -- 268
function WatchFrontend.prototype.getPlugin(self, id) -- 282
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 283
		return self.roguelikeUi -- 284
	end -- 284
	local i = 0 -- 286
	do -- 286
		i = 0 -- 287
		while i < #self.plugins do -- 287
			if self.plugins[i + 1].id == id then -- 288
				return self.plugins[i + 1] -- 289
			end -- 289
			i = i + 1 -- 287
		end -- 287
	end -- 287
	return nil -- 292
end -- 282
function WatchFrontend.prototype.getPlugins(self) -- 295
	return self.plugins -- 296
end -- 295
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 300
	local pl = self:getPlugin("fe-02-reload-wheel") -- 301
	if pl == nil or pl.getState == nil then -- 302
		return nil -- 303
	end -- 303
	local st = pl:getState() -- 305
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 306
end -- 300
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 309
	local pl = self:getPlugin("fe-02-craft-bench") -- 310
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 311
end -- 309
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 314
	local pl = self:getPlugin("fe-02-craft-bench") -- 315
	local ____temp_1 -- 316
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 316
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 316
	else -- 316
		____temp_1 = false -- 316
	end -- 316
	return ____temp_1 -- 316
end -- 314
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 319
	local pl = self:getPlugin("fe-02-craft-bench") -- 320
	local ____temp_2 -- 321
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 321
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 321
	else -- 321
		____temp_2 = false -- 321
	end -- 321
	return ____temp_2 -- 321
end -- 319
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 329
	local g = _G -- 330
	local ____temp_3 -- 331
	if g.package ~= nil then -- 331
		____temp_3 = g.package.loaded -- 331
	else -- 331
		____temp_3 = nil -- 331
	end -- 331
	local loaded = ____temp_3 -- 331
	if loaded == nil then -- 332
		return -- 333
	end -- 333
	local rawFe = loaded["watch.fe"] -- 335
	if rawFe ~= nil and type(rawFe) == "table" then -- 336
		local watchFe = rawFe -- 337
		if watchFe.contract ~= self.contract then -- 338
			watchFe.contract = self.contract -- 339
			watchFe.audio = self.audio -- 340
			watchFe.soundscape = self.soundscape -- 341
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 342
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 343
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 344
		end -- 344
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 346
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 347
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 348
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 349
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 350
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 351
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 352
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 353
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 354
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 355
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 356
		watchFe.roguelikeUi = self.roguelikeUi -- 357
	end -- 357
end -- 329
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 361
	local scale = math.max( -- 362
		0.25, -- 362
		math.min(w / 1280, h / 720) -- 362
	) -- 362
	self.uiLayer.scaleX = scale -- 363
	self.uiLayer.scaleY = scale -- 364
	return scale -- 365
end -- 361
function WatchFrontend.prototype.setVisible(self, v) -- 369
	self.layerRoot.visible = v -- 370
	self.stageMatte.visible = v -- 371
	if not v then -- 372
		self.xiaoman3d:hide() -- 373
		self.cam.projection = nil -- 374
		self.texts:hideAll() -- 375
	end -- 375
end -- 369
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 380
	self:syncRuntimeHooks() -- 381
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 382
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 383
	self.boundPlay = p -- 384
	p.useEscortDeathSummary = true -- 385
	p:openTalentDraft() -- 386
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 387
	self.xiaoman3d:hide() -- 388
	self.cam.projection = nil -- 389
	self.cam:snap(p, w, h) -- 390
	self.adapter:reset(p) -- 391
	self.contract:resetForRoom(p) -- 392
	self.audio:stopRoomTransient() -- 393
	self.soundscape:resetForRoom(p) -- 394
	self.actors:reset(p) -- 395
	self.sceneFx:reset(p.room.key) -- 396
	self.occlusion:reset() -- 397
	self.vfx:reset() -- 398
	self.hud:reset(p) -- 399
	self.waypoints:reset() -- 400
	self.jitTip:dismiss() -- 401
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 402
	local initView = self.contract:peekSnapshot(p) -- 404
	if #self.plugins > 0 then -- 405
		local i = 0 -- 406
		do -- 406
			i = 0 -- 407
			while i < #self.plugins do -- 407
				local pl = self.plugins[i + 1] -- 408
				if pl.onBindPlay ~= nil then -- 409
					pl:onBindPlay(p, initView) -- 410
				end -- 410
				i = i + 1 -- 407
			end -- 407
		end -- 407
	end -- 407
	self.roguelikeUi:onBindPlay(p, initView) -- 414
end -- 380
function WatchFrontend.prototype.clearAll(self) -- 417
	self.bgDraw:clear() -- 418
	self.escortTowerDraw:clear() -- 419
	self.bgGlow:clear() -- 420
	self.groundDraw:clear() -- 421
	self.fgDraw:clear() -- 422
	self.worldOverlayDraw:clear() -- 423
	self.fgGlow:clear() -- 424
	self.uiDraw:clear() -- 425
	self.uiInkDraw:clear() -- 426
	self.uiGlow:clear() -- 427
	self.uiMask:clear() -- 428
	self.backdropArt:beginFrame() -- 429
	self.groundArt:beginFrame() -- 430
	self.dioramaBg:beginFrame() -- 431
	self.dioramaWorld:beginFrame() -- 432
	self.dioramaFg:beginFrame() -- 433
	self.worldArt:beginFrame() -- 434
	self.uiArt:beginFrame() -- 435
	self.texts:beginFrame() -- 436
end -- 417
function WatchFrontend.prototype.finishFrame(self) -- 439
	self.backdropArt:endFrame() -- 440
	self.groundArt:endFrame() -- 441
	self.dioramaBg:endFrame() -- 442
	self.dioramaWorld:endFrame() -- 443
	self.dioramaFg:endFrame() -- 444
	self.worldArt:endFrame() -- 445
	self.uiArt:endFrame() -- 446
	self.texts:endFrame() -- 447
end -- 439
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 451
	self.stageVp = vp -- 452
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 453
	self:drawStageMatte(vp) -- 454
end -- 451
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 458
	self.stageMatte:clear() -- 459
	local sx = vp.stageX -- 460
	local sy = vp.stageY -- 461
	local sw = vp.stageW -- 462
	local sh = vp.stageH -- 463
	local rightX = sx + sw -- 464
	local topY = sy + sh -- 465
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 466
		return -- 467
	end -- 467
	local ink = toColor(PALETTE.inkVoid, 255) -- 469
	local line = toColor(PALETTE.silkDim, 92) -- 470
	if sx > 0 then -- 471
		self.stageMatte:drawRect( -- 472
			Rect(0, 0, sx, vp.fullH), -- 472
			ink -- 472
		) -- 472
	end -- 472
	if rightX < vp.fullW then -- 474
		self.stageMatte:drawRect( -- 475
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 475
			ink -- 475
		) -- 475
	end -- 475
	if sy > 0 then -- 477
		self.stageMatte:drawRect( -- 478
			Rect(sx, 0, sw, sy), -- 478
			ink -- 478
		) -- 478
	end -- 478
	if topY < vp.fullH then -- 480
		self.stageMatte:drawRect( -- 481
			Rect(sx, topY, sw, vp.fullH - topY), -- 481
			ink -- 481
		) -- 481
	end -- 481
	if not vp.isPortrait then -- 483
		if sx > 0 or rightX < vp.fullW then -- 484
			self.stageMatte:drawSegment( -- 485
				Vec2(sx, sy), -- 485
				Vec2(sx, topY), -- 485
				1, -- 485
				line -- 485
			) -- 485
			self.stageMatte:drawSegment( -- 486
				Vec2(rightX, sy), -- 486
				Vec2(rightX, topY), -- 486
				1, -- 486
				line -- 486
			) -- 486
		end -- 486
		if sy > 0 or topY < vp.fullH then -- 488
			self.stageMatte:drawSegment( -- 489
				Vec2(sx, sy), -- 489
				Vec2(rightX, sy), -- 489
				1, -- 489
				line -- 489
			) -- 489
			self.stageMatte:drawSegment( -- 490
				Vec2(sx, topY), -- 490
				Vec2(rightX, topY), -- 490
				1, -- 490
				line -- 490
			) -- 490
		end -- 490
	end -- 490
end -- 458
function WatchFrontend.prototype.showToast(self, text, duration) -- 496
	if duration == nil then -- 496
		duration = 1.8 -- 496
	end -- 496
	self.toastText = text -- 497
	self.toastTimer = duration -- 498
end -- 496
function WatchFrontend.prototype.getToastText(self) -- 501
	return self.toastTimer > 0 and self.toastText or "" -- 502
end -- 501
function WatchFrontend.prototype.drawToast(self, uiW) -- 505
	if self.toastTimer <= 0 or self.toastText == "" then -- 506
		return -- 507
	end -- 507
	local alpha = math.min(1, self.toastTimer * 2.4) -- 509
	local cx = uiW * 0.5 -- 510
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 511
	local veilW = math.max( -- 512
		340, -- 512
		math.min( -- 512
			uiW - 80, -- 512
			visualTextWidth(self.toastText, 18) + 84 -- 512
		) -- 512
	) -- 512
	drawSilkVeil( -- 513
		self.uiDraw, -- 513
		self.uiArt, -- 513
		"fe_toast_veil", -- 513
		cx, -- 513
		cy, -- 513
		veilW, -- 513
		40, -- 513
		PALETTE.inkWarm, -- 513
		0.88 * alpha, -- 513
		9 -- 513
	) -- 513
	self.texts:put( -- 514
		"sm", -- 514
		self.toastText, -- 514
		cx, -- 514
		cy, -- 514
		toColor(PALETTE.amberCore), -- 514
		0.5, -- 514
		0.5, -- 514
		"Center", -- 514
		1.4, -- 514
		0.96 * alpha, -- 514
		0.08 -- 514
	) -- 514
end -- 505
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 518
	local uiScale = math.max( -- 519
		0.25, -- 519
		math.min(w / 1280, h / 720) -- 519
	) -- 519
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 520
end -- 518
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 524
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 525
		return false -- 527
	end -- 527
	local useUiPtr = input.uiInside or input.uiPressed -- 529
	local ____useUiPtr_4 -- 530
	if useUiPtr then -- 530
		____useUiPtr_4 = input.uiInside -- 530
	else -- 530
		____useUiPtr_4 = input.inside -- 530
	end -- 530
	local inside = ____useUiPtr_4 -- 530
	local ____useUiPtr_5 -- 531
	if useUiPtr then -- 531
		____useUiPtr_5 = input.uiPressed -- 531
	else -- 531
		____useUiPtr_5 = input.fire.pressed -- 531
	end -- 531
	local pressed = ____useUiPtr_5 -- 531
	if not inside or not pressed then -- 532
		return false -- 533
	end -- 533
	local uiScale = math.max( -- 535
		0.25, -- 535
		math.min(w / 1280, h / 720) -- 535
	) -- 535
	local rawX = useUiPtr and input.uiX or input.mx -- 536
	local rawY = useUiPtr and input.uiY or input.my -- 537
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 538
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 539
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 540
	return rect.width > 0 and rect:containsPoint(pointer) -- 541
end -- 524
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 545
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 546
		return "none" -- 548
	end -- 548
	local hit = self.hud:getInteractPromptHit() -- 550
	if hit == nil then -- 551
		return "none" -- 552
	end -- 552
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 554
	local ____useUiPtr_6 -- 555
	if useUiPtr then -- 555
		____useUiPtr_6 = input.uiInside -- 555
	else -- 555
		____useUiPtr_6 = input.inside -- 555
	end -- 555
	local inside = ____useUiPtr_6 -- 555
	local ____useUiPtr_7 -- 556
	if useUiPtr then -- 556
		____useUiPtr_7 = input.uiPressed -- 556
	else -- 556
		____useUiPtr_7 = input.fire.pressed -- 556
	end -- 556
	local pressed = ____useUiPtr_7 -- 556
	local ____useUiPtr_8 -- 557
	if useUiPtr then -- 557
		____useUiPtr_8 = input.uiHeld -- 557
	else -- 557
		____useUiPtr_8 = input.fire.held -- 557
	end -- 557
	local held = ____useUiPtr_8 -- 557
	if not inside then -- 558
		return "none" -- 559
	end -- 559
	if hit.mode == "tap" and not pressed then -- 561
		return "none" -- 562
	end -- 562
	if hit.mode == "hold" and not held and not pressed then -- 564
		return "none" -- 565
	end -- 565
	local uiScale = math.max( -- 567
		0.25, -- 567
		math.min(w / 1280, h / 720) -- 567
	) -- 567
	local rawX = useUiPtr and input.uiX or input.mx -- 568
	local rawY = useUiPtr and input.uiY or input.my -- 569
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 570
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 571
end -- 545
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 574
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 575
end -- 574
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 579
	local offers = p:getStoryTalentOffers() -- 580
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 581
		return {} -- 582
	end -- 582
	local uiScale = math.max( -- 584
		0.25, -- 584
		math.min(w / 1280, h / 720) -- 584
	) -- 584
	return self.hud:talentCardRects( -- 585
		w / uiScale, -- 585
		h / uiScale, -- 585
		#offers, -- 585
		touchMode, -- 585
		self.stageVp.safeUi.top -- 585
	) -- 585
end -- 579
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 589
	if not p.escortFailed then -- 590
		return nil -- 591
	end -- 591
	local uiScale = math.max( -- 593
		0.25, -- 593
		math.min(w / 1280, h / 720) -- 593
	) -- 593
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 594
end -- 589
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 598
	if not p.escortFailed then -- 599
		return "" -- 600
	end -- 600
	if input.inputMode == "gamepad" and not input.uiPressed then -- 602
		return "" -- 603
	end -- 603
	local useUiPtr = input.uiInside or input.uiPressed -- 605
	local ____useUiPtr_9 -- 606
	if useUiPtr then -- 606
		____useUiPtr_9 = input.uiInside -- 606
	else -- 606
		____useUiPtr_9 = input.inside -- 606
	end -- 606
	local inside = ____useUiPtr_9 -- 606
	if not inside then -- 607
		return "" -- 608
	end -- 608
	local uiScale = math.max( -- 610
		0.25, -- 610
		math.min(w / 1280, h / 720) -- 610
	) -- 610
	local rawX = useUiPtr and input.uiX or input.mx -- 611
	local rawY = useUiPtr and input.uiY or input.my -- 612
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 613
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 614
	if btns.retry:containsPoint(pointer) then -- 615
		self.roguelikeUi.deathSelected = 0 -- 616
		return "retry" -- 617
	end -- 617
	if btns.title:containsPoint(pointer) then -- 619
		self.roguelikeUi.deathSelected = 1 -- 620
		return "title" -- 621
	end -- 621
	return "" -- 623
end -- 598
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 626
	if kind == "hover" then -- 627
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 628
	elseif kind == "confirm" then -- 629
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 630
	elseif kind == "back" then -- 631
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 632
	elseif kind == "start" then -- 633
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 634
	elseif kind == "pauseOpen" then -- 635
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 636
	elseif kind == "pauseClose" then -- 637
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 638
	elseif kind == "toggle" then -- 639
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 640
	end -- 640
end -- 626
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 645
	self:syncRuntimeHooks() -- 646
	local safeDt = math.min( -- 647
		0.05, -- 647
		math.max(0, dt) -- 647
	) -- 647
	self.time = self.time + safeDt -- 648
	if self.toastTimer > 0 then -- 649
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 650
	end -- 650
	if self.screen == "title" and self.boundPlay ~= nil then -- 652
		self.audio:stopRoomTransient() -- 653
		self.boundPlay = nil -- 654
	end -- 654
	self.audio:update(safeDt) -- 656
	self.xiaoman3d:hide() -- 657
	self.cam.projection = nil -- 658
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 659
	self:setVisible(true) -- 660
	self:clearAll() -- 661
	local uiScale = self:resizeInterface(w, h) -- 662
	local act = self.menus:updateAndDrawScreen( -- 663
		dt, -- 664
		self.screen, -- 665
		input, -- 666
		self.stage, -- 667
		self.bgDraw, -- 668
		self.bgGlow, -- 669
		self.backdropArt, -- 670
		self.uiArt, -- 671
		self.uiDraw, -- 672
		self.uiInkDraw, -- 673
		self.uiGlow, -- 674
		self.texts, -- 675
		w, -- 676
		h, -- 677
		uiScale, -- 678
		self.stageVp.safeUi -- 679
	) -- 679
	if self.screen == "title" then -- 681
		self.sceneFx:drawTitleAtmosphere( -- 682
			self.bgGlow, -- 682
			self.fgGlow, -- 682
			self.backdropArt, -- 682
			self.worldArt, -- 682
			w, -- 682
			h, -- 682
			self.time -- 682
		) -- 682
	end -- 682
	self:drawToast(w / uiScale) -- 684
	self:finishFrame() -- 685
	return act -- 686
end -- 645
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 690
	local offers = p:getStoryTalentOffers() -- 691
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 692
		return false -- 693
	end -- 693
	if input.inputMode == "gamepad" and not input.uiPressed then -- 695
		return false -- 696
	end -- 696
	local useUiPtr = input.uiInside or input.uiPressed -- 698
	local ____useUiPtr_10 -- 699
	if useUiPtr then -- 699
		____useUiPtr_10 = input.uiInside -- 699
	else -- 699
		____useUiPtr_10 = input.inside -- 699
	end -- 699
	local inside = ____useUiPtr_10 -- 699
	if not inside then -- 700
		return false -- 701
	end -- 701
	local uiScale = math.max( -- 703
		0.25, -- 703
		math.min(w / 1280, h / 720) -- 703
	) -- 703
	local uiW = w / uiScale -- 704
	local uiH = h / uiScale -- 705
	local rawX = useUiPtr and input.uiX or input.mx -- 706
	local rawY = useUiPtr and input.uiY or input.my -- 707
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 708
	local boxes = self.hud:talentCardRects( -- 709
		uiW, -- 709
		uiH, -- 709
		#offers, -- 709
		input:isTouchMode(), -- 709
		self.stageVp.safeUi.top -- 709
	) -- 709
	local i = 0 -- 710
	do -- 710
		i = 0 -- 711
		while i < #boxes do -- 711
			if boxes[i + 1]:containsPoint(pointer) then -- 712
				return p:chooseTalent(i) -- 713
			end -- 713
			i = i + 1 -- 711
		end -- 711
	end -- 711
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 717
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 718
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 719
end -- 690
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 724
	self:syncRuntimeHooks() -- 725
	self:setVisible(true) -- 726
	if self.boundPlay ~= p then -- 727
		self:bindPlay(p, w, h) -- 728
	end -- 728
	local safeDt = math.min( -- 730
		0.05, -- 730
		math.max(0.001, dt) -- 730
	) -- 730
	if self.toastTimer > 0 then -- 731
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 732
	end -- 732
	self.audio:setPaused(p.paused) -- 734
	self.audio:setCameraRef( -- 735
		self.cam.x, -- 735
		w / math.max(0.25, self.cam.ppu) -- 735
	) -- 735
	self.audio:update(safeDt) -- 736
	local ev -- 738
	local worldDt = 0 -- 739
	local uiDt = 0 -- 740
	if not p.paused then -- 742
		ev = self.adapter:sample(p) -- 744
		local ____ev_shotFired_11 -- 745
		if ev.shotFired then -- 745
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 745
		else -- 745
			____ev_shotFired_11 = nil -- 745
		end -- 745
		local shotMuzzle = ____ev_shotFired_11 -- 745
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 746
		self.audio:ingestEvents(ev, p) -- 747
		if ev.playerHit then -- 748
			input:vibrate(0.036) -- 749
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 750
			input:vibrate(0.024) -- 751
		elseif ev.coverDeflect then -- 752
			input:vibrate(0.018) -- 753
		elseif ev.knockPulse then -- 754
			input:vibrate(0.014) -- 755
		end -- 755
	else -- 755
		ev = self.adapter:emptyFrame(p) -- 759
		self.narrative.wipeT = 0 -- 760
	end -- 760
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 763
	if not p.paused then -- 764
		local clampedScale = math.max( -- 765
			0, -- 765
			math.min(2, view.timeScale) -- 765
		) -- 765
		uiDt = safeDt -- 766
		worldDt = safeDt * clampedScale -- 767
	end -- 767
	local uiScale = self:resizeInterface(w, h) -- 770
	local uiW = w / uiScale -- 771
	local uiH = h / uiScale -- 772
	local ctx = { -- 774
		p = p, -- 775
		view = view, -- 776
		events = ev, -- 777
		input = input, -- 778
		cam = self.cam, -- 779
		audio = self.audio, -- 780
		assets = self.worldArt, -- 781
		backdropArt = self.backdropArt, -- 782
		worldArt = self.worldArt, -- 783
		uiArt = self.uiArt, -- 784
		uiMask = self.uiMask, -- 785
		dioramaBg = self.dioramaBg, -- 786
		dioramaWorld = self.dioramaWorld, -- 787
		dioramaFg = self.dioramaFg, -- 788
		texts = self.texts, -- 789
		worldDt = worldDt, -- 790
		uiDt = uiDt, -- 791
		w = w, -- 792
		h = h, -- 793
		uiW = uiW, -- 794
		uiH = uiH, -- 795
		uiScale = uiScale, -- 796
		safeUi = self.stageVp.safeUi, -- 797
		paused = p.paused -- 798
	} -- 798
	local i = 0 -- 802
	do -- 802
		i = 0 -- 803
		while i < #self.plugins do -- 803
			local pl = self.plugins[i + 1] -- 804
			if pl.update ~= nil then -- 805
				pl:update(ctx) -- 806
			end -- 806
			i = i + 1 -- 803
		end -- 803
	end -- 803
	self.roguelikeUi:update(ctx) -- 809
	if not p.paused then -- 811
		self.time = self.time + worldDt -- 812
		self.cam:update(worldDt, p, w, h) -- 813
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 814
		self.audio:setCameraRef( -- 815
			self.cam.x, -- 815
			w / math.max(0.25, self.cam.ppu) -- 815
		) -- 815
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 816
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 817
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 818
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 819
		if view.visualMode == "pixel" then -- 820
			self.sceneFx:update(worldDt, p, self.cam) -- 821
		end -- 821
		self.vfx:update( -- 823
			worldDt, -- 823
			themeOf(p.room.key).ambient -- 823
		) -- 823
		self.hud:update(safeDt, p) -- 824
		self.narrative:update( -- 825
			safeDt, -- 825
			p, -- 825
			ev, -- 825
			input.frameInteractPressed, -- 825
			self.audio -- 825
		) -- 825
	else -- 825
		self.cam:update(0, p, w, h) -- 827
	end -- 827
	self:clearAll() -- 830
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 832
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 833
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 834
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 835
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 836
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 838
	if use3D then -- 844
		local ____temp_12 -- 847
		if towerLive ~= nil then -- 847
			____temp_12 = towerLive.active -- 847
		else -- 847
			____temp_12 = false -- 847
		end -- 847
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 846
		local ____temp_13 -- 853
		if gateDbg ~= nil then -- 853
			____temp_13 = gateDbg.active -- 853
		else -- 853
			____temp_13 = false -- 853
		end -- 853
		local camCue = { -- 845
			tower = ____temp_14, -- 846
			gate = { -- 852
				active = ____temp_13, -- 853
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 854
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 855
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 856
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 857
			}, -- 857
			outside = { -- 859
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 860
				latchOpenT = 0 -- 861
			} -- 861
		} -- 861
		self.xiaoman3d:render( -- 864
			p, -- 864
			self.cam, -- 864
			self.actors, -- 864
			worldDt, -- 864
			w, -- 864
			h, -- 864
			self.stageVp, -- 864
			self.worldOverlayDraw, -- 864
			camCue -- 864
		) -- 864
	else -- 864
		self.xiaoman3d:hide() -- 866
		self.cam.projection = nil -- 867
		local backdropHandled = false -- 870
		do -- 870
			i = 0 -- 871
			while i < #self.plugins do -- 871
				local pl = self.plugins[i + 1] -- 872
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 873
					backdropHandled = true -- 874
				end -- 874
				i = i + 1 -- 871
			end -- 871
		end -- 871
		if not backdropHandled then -- 877
			self.stage:drawBackdrop( -- 878
				self.bgDraw, -- 878
				self.bgGlow, -- 878
				self.backdropArt, -- 878
				p, -- 878
				self.cam, -- 878
				self.time -- 878
			) -- 878
		end -- 878
		if view.visualMode == "pixel" then -- 880
			self.escortWorld:drawBackdropOverlay( -- 881
				self.bgDraw, -- 881
				self.bgGlow, -- 881
				self.backdropArt, -- 881
				p, -- 881
				self.cam, -- 881
				self.time, -- 881
				self.escortTowerDraw -- 881
			) -- 881
			self.sceneFx:drawBackdropFx( -- 882
				self.bgDraw, -- 882
				self.bgGlow, -- 882
				self.backdropArt, -- 882
				p, -- 882
				self.cam -- 882
			) -- 882
		end -- 882
		local worldHandled = false -- 886
		do -- 886
			i = 0 -- 887
			while i < #self.plugins do -- 887
				local pl = self.plugins[i + 1] -- 888
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 889
					worldHandled = true -- 890
				end -- 890
				i = i + 1 -- 887
			end -- 887
		end -- 887
		if not worldHandled then -- 893
			self.stage:drawPlayableWorld( -- 894
				self.groundDraw, -- 895
				self.fgGlow, -- 896
				self.worldArt, -- 897
				p, -- 898
				self.cam, -- 899
				self.time, -- 900
				self.occlusion, -- 901
				worldDt, -- 902
				self.groundArt, -- 903
				self.fgDraw, -- 904
				self.worldOverlayDraw -- 905
			) -- 905
		end -- 905
		local propsHandled = false -- 910
		do -- 910
			i = 0 -- 911
			while i < #self.plugins do -- 911
				local pl = self.plugins[i + 1] -- 912
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 913
					propsHandled = true -- 914
				end -- 914
				i = i + 1 -- 911
			end -- 911
		end -- 911
		if not propsHandled then -- 917
			self.props:drawAll( -- 918
				self.fgDraw, -- 918
				self.fgGlow, -- 918
				self.worldArt, -- 918
				p, -- 918
				self.cam, -- 918
				self.time, -- 918
				self.occlusion, -- 918
				worldDt, -- 918
				self.groundArt -- 918
			) -- 918
		end -- 918
		if view.visualMode == "pixel" then -- 920
			self.escortWorld:drawWorldSetpieces( -- 921
				self.fgDraw, -- 921
				self.fgGlow, -- 921
				self.worldArt, -- 921
				p, -- 921
				view, -- 921
				self.cam, -- 921
				self.time -- 921
			) -- 921
			self.sceneFx:drawWorldFx( -- 922
				self.fgDraw, -- 922
				self.fgGlow, -- 922
				self.worldArt, -- 922
				p, -- 922
				self.cam -- 922
			) -- 922
		end -- 922
		if view.visualMode ~= "museum" then -- 926
			local pose -- 927
			for ____, pl in ipairs(self.plugins) do -- 928
				if pl.drawPartyPose ~= nil then -- 929
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 930
					if pose ~= nil then -- 931
						break -- 931
					end -- 931
				end -- 931
			end -- 931
			self.actors:drawAll( -- 934
				self.worldOverlayDraw, -- 934
				self.fgGlow, -- 934
				self.worldArt, -- 934
				p, -- 934
				self.cam, -- 934
				pose -- 934
			) -- 934
		end -- 934
		do -- 934
			i = 0 -- 936
			while i < #self.plugins do -- 936
				local pl = self.plugins[i + 1] -- 937
				if pl.drawActorsOverlay ~= nil then -- 938
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 939
				end -- 939
				i = i + 1 -- 936
			end -- 936
		end -- 936
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 942
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 945
		if view.visualMode == "pixel" then -- 948
			self.stage:drawForegroundFraming( -- 949
				self.worldOverlayDraw, -- 949
				w, -- 949
				h, -- 949
				p, -- 949
				self.cam -- 949
			) -- 949
			self.escortWorld:drawForegroundFraming( -- 950
				self.worldOverlayDraw, -- 950
				self.fgGlow, -- 950
				self.worldArt, -- 950
				p, -- 950
				self.cam, -- 950
				self.time -- 950
			) -- 950
			self.sceneFx:drawForegroundWeather( -- 951
				self.fgGlow, -- 951
				p, -- 951
				self.cam, -- 951
				w, -- 951
				h -- 951
			) -- 951
		end -- 951
	end -- 951
	self.vfx:drawScreenVfx( -- 954
		self.fgGlow, -- 954
		w, -- 954
		h, -- 954
		p.room.key, -- 954
		not use3D and view.visualMode ~= "pixel" -- 954
	) -- 954
	local action = {type = "none"} -- 957
	if p.paused then -- 958
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 959
		action = self.menus:updateAndDrawPause( -- 963
			safeDt, -- 964
			input, -- 965
			self.uiDraw, -- 966
			self.uiInkDraw, -- 967
			self.uiArt, -- 968
			self.uiGlow, -- 969
			self.texts, -- 970
			uiW, -- 971
			uiH, -- 972
			uiScale, -- 973
			view.assistHintsEnabled, -- 974
			function() -- 975
				local next = self.contract:toggleAssistHints() -- 976
				input.settings.assistHints = next -- 977
				saveControlSettings(input.settings) -- 978
			end, -- 975
			self.stageVp.safeUi, -- 980
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 981
			view.roguelike.active, -- 982
			function() -- 983
				self.roguelikeUi:openLedger() -- 984
			end, -- 983
			canSaveCurrent, -- 986
			p.room.key == "tutorial" -- 987
		) -- 987
	else -- 987
		local cutsceneHandled = false -- 991
		do -- 991
			i = 0 -- 992
			while i < #self.plugins do -- 992
				local pl = self.plugins[i + 1] -- 993
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 994
					self.uiDraw, -- 995
					self.uiInkDraw, -- 995
					self.uiArt, -- 995
					self.uiGlow, -- 995
					ctx -- 995
				) then -- 995
					cutsceneHandled = true -- 996
				end -- 996
				i = i + 1 -- 992
			end -- 992
		end -- 992
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1000
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1001
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1002
		if not cutsceneHandled and not roguelikeModal then -- 1003
			local ____touchOverlayVisible_15 -- 1004
			if touchOverlayVisible then -- 1004
				____touchOverlayVisible_15 = input:getTouchPauseAvoidUi() -- 1004
			else -- 1004
				____touchOverlayVisible_15 = 0 -- 1004
			end -- 1004
			local touchPauseAvoidUi = ____touchOverlayVisible_15 -- 1004
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1005
			local ____useHudPtr_16 -- 1006
			if useHudPtr then -- 1006
				____useHudPtr_16 = input.uiInside -- 1006
			else -- 1006
				____useHudPtr_16 = input.inside -- 1006
			end -- 1006
			local hudPtrInside = ____useHudPtr_16 -- 1006
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1007
			self.hud:draw( -- 1008
				self.uiDraw, -- 1009
				self.uiInkDraw, -- 1010
				self.uiArt, -- 1011
				self.uiGlow, -- 1012
				self.texts, -- 1013
				p, -- 1014
				self.cam, -- 1015
				self.vfx, -- 1016
				self.narrative.letterbox, -- 1017
				uiScale, -- 1018
				view.assistHintsEnabled, -- 1019
				true, -- 1020
				input.inputMode, -- 1021
				input.gamepadLayout, -- 1022
				self.stageVp.safeUi, -- 1023
				input.retryHoldProgress, -- 1024
				touchOverlayVisible, -- 1025
				hudPtr, -- 1026
				hudPtrInside, -- 1027
				touchPauseAvoidUi -- 1028
			) -- 1028
			if view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1030
				local wpAlpha = math.max( -- 1035
					0, -- 1035
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1035
				) -- 1035
				self.waypoints:draw( -- 1036
					safeDt, -- 1037
					self.uiDraw, -- 1038
					self.uiInkDraw, -- 1039
					self.uiArt, -- 1040
					self.uiGlow, -- 1041
					self.texts, -- 1042
					p, -- 1043
					self.cam, -- 1044
					guideState.waypoints, -- 1045
					uiW, -- 1046
					uiH, -- 1047
					uiScale, -- 1048
					input.inputMode, -- 1049
					self.stageVp.safeUi, -- 1050
					touchOverlayVisible, -- 1051
					self.hud:hasActiveWorldPrompt(), -- 1052
					wpAlpha -- 1053
				) -- 1053
			end -- 1053
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1056
			local savedBannerT = self.narrative.bannerT -- 1057
			if suppressBanner then -- 1058
				self.narrative.bannerT = 0 -- 1059
			end -- 1059
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1061
			self.narrative:draw( -- 1062
				self.uiDraw, -- 1063
				self.uiInkDraw, -- 1064
				self.uiGlow, -- 1065
				self.uiArt, -- 1066
				self.texts, -- 1067
				p, -- 1068
				uiW, -- 1069
				uiH, -- 1070
				view.assistHintsEnabled, -- 1071
				input.inputMode, -- 1072
				input.gamepadLayout, -- 1073
				self.stageVp.safeUi, -- 1074
				self.cam, -- 1075
				uiScale, -- 1076
				self.hud:getInteractPromptHit() ~= nil, -- 1077
				use3D, -- 1078
				hasRouteTrackTop, -- 1079
				guideState -- 1080
			) -- 1080
			if suppressBanner then -- 1082
				self.narrative.bannerT = savedBannerT -- 1083
			end -- 1083
		elseif cutsceneHandled then -- 1085
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1087
				self.waypoints:draw( -- 1088
					safeDt, -- 1089
					self.uiDraw, -- 1090
					self.uiInkDraw, -- 1091
					self.uiArt, -- 1092
					self.uiGlow, -- 1093
					self.texts, -- 1094
					p, -- 1095
					self.cam, -- 1096
					guideState.waypoints, -- 1097
					uiW, -- 1098
					uiH, -- 1099
					uiScale, -- 1100
					input.inputMode, -- 1101
					self.stageVp.safeUi, -- 1102
					touchOverlayVisible, -- 1103
					false, -- 1104
					0.96 -- 1105
				) -- 1105
				self.narrative:drawPrologueEscapeGuide( -- 1107
					self.uiDraw, -- 1108
					self.uiInkDraw, -- 1109
					self.uiGlow, -- 1110
					self.uiArt, -- 1111
					self.texts, -- 1112
					p, -- 1113
					uiW, -- 1114
					uiH, -- 1115
					input.inputMode, -- 1116
					input.gamepadLayout, -- 1117
					self.stageVp.safeUi, -- 1118
					guideState -- 1119
				) -- 1119
			end -- 1119
			self.narrative:drawCutsceneDialogue( -- 1123
				self.uiDraw, -- 1124
				self.uiInkDraw, -- 1125
				self.uiArt, -- 1126
				self.texts, -- 1127
				p, -- 1128
				uiW, -- 1129
				uiH, -- 1130
				self.stageVp.safeUi, -- 1131
				self.uiGlow -- 1132
			) -- 1132
		end -- 1132
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1136
		do -- 1136
			i = 0 -- 1137
			while i < #self.plugins do -- 1137
				local pl = self.plugins[i + 1] -- 1138
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1139
					self.uiDraw, -- 1140
					self.uiInkDraw, -- 1140
					self.uiArt, -- 1140
					self.uiGlow, -- 1140
					ctx -- 1140
				) then -- 1140
					suppressReticle = true -- 1141
				end -- 1141
				i = i + 1 -- 1137
			end -- 1137
		end -- 1137
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1144
			self.uiDraw, -- 1145
			self.uiInkDraw, -- 1145
			self.uiArt, -- 1145
			self.uiGlow, -- 1145
			ctx -- 1145
		) then -- 1145
			suppressReticle = true -- 1146
		end -- 1146
		local ____temp_20 = not suppressReticle -- 1148
		if ____temp_20 then -- 1148
			local ____temp_19 = p.room.key == "tutorial" -- 1148
			if ____temp_19 then -- 1148
				local ____opt_17 = p.tutorialGuide -- 1148
				____temp_19 = (____opt_17 and ____opt_17.completed) == true -- 1148
			end -- 1148
			____temp_20 = not ____temp_19 -- 1148
		end -- 1148
		if ____temp_20 then -- 1148
			self.hud:drawReticleOverlay( -- 1149
				self.uiInkDraw, -- 1150
				self.uiArt, -- 1151
				self.uiGlow, -- 1152
				p, -- 1153
				self.cam, -- 1154
				self.vfx, -- 1155
				self.narrative.letterbox, -- 1156
				uiScale, -- 1157
				input:isTouchMode() -- 1158
			) -- 1158
		end -- 1158
		if p.room.key == "tutorial" then -- 1163
			action = self:drawTutorialStageUi( -- 1164
				p, -- 1164
				input, -- 1164
				uiW, -- 1164
				uiH, -- 1164
				uiScale, -- 1164
				touchOverlayVisible -- 1164
			) -- 1164
		else -- 1164
			self:updateAndDrawJitTip( -- 1167
				p, -- 1168
				input, -- 1169
				uiDt, -- 1170
				uiW, -- 1171
				uiH, -- 1172
				uiScale, -- 1173
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1174
			) -- 1174
		end -- 1174
		if view.isRehearsal then -- 1179
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1180
			drawSilkVeil( -- 1181
				self.uiDraw, -- 1181
				self.uiArt, -- 1181
				"rehearsal_tag_veil", -- 1181
				uiW * 0.5, -- 1181
				uiH - 22 - self.stageVp.safeUi.top, -- 1181
				168, -- 1181
				26, -- 1181
				PALETTE.inkWarm, -- 1181
				0.74, -- 1181
				8 -- 1181
			) -- 1181
			self.texts:put( -- 1182
				"xs", -- 1182
				badgeText, -- 1182
				uiW * 0.5, -- 1182
				uiH - 22 - self.stageVp.safeUi.top, -- 1182
				toColor(PALETTE.amberCore), -- 1182
				0.5, -- 1182
				0.5, -- 1182
				"Center", -- 1182
				1.2, -- 1182
				0.92, -- 1182
				0.08 -- 1182
			) -- 1182
		end -- 1182
	end -- 1182
	self:drawToast(uiW) -- 1186
	self:finishFrame() -- 1187
	return action -- 1188
end -- 724
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1192
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1200
	local ____useUiPtr_21 -- 1201
	if useUiPtr then -- 1201
		____useUiPtr_21 = input.uiInside -- 1201
	else -- 1201
		____useUiPtr_21 = input.inside -- 1201
	end -- 1201
	local ptrInside = ____useUiPtr_21 -- 1201
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1202
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1203
	local ____opt_22 = p.tutorialGuide -- 1206
	if (____opt_22 and ____opt_22.completed) == true then -- 1206
		local dlgW = math.min(580, uiW - 96) -- 1207
		local dlgH = 264 -- 1208
		local dlgX = (uiW - dlgW) * 0.5 -- 1209
		local dlgY = (uiH - dlgH) * 0.5 -- 1210
		local btnW = 204 -- 1211
		local btnH = 42 -- 1212
		local btnGap = 28 -- 1213
		local btnY = dlgY + 34 -- 1214
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1215
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1216
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1217
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1218
		if input.navLeft or input.navPrevTab then -- 1220
			self.tutorialDoneSel = 0 -- 1221
		elseif input.navRight or input.navNextTab then -- 1222
			self.tutorialDoneSel = 1 -- 1223
		elseif hit0 then -- 1224
			self.tutorialDoneSel = 0 -- 1225
		elseif hit1 then -- 1226
			self.tutorialDoneSel = 1 -- 1227
		end -- 1227
		self.uiDraw:drawRect( -- 1230
			Rect(0, 0, uiW, uiH), -- 1230
			Color(7, 10, 16, 178) -- 1230
		) -- 1230
		self.uiDraw:drawRect( -- 1231
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1231
			Color(14, 18, 28, 246) -- 1231
		) -- 1231
		drawFiligreeCorners( -- 1232
			self.uiInkDraw, -- 1232
			self.uiArt, -- 1232
			"tut_done_frame", -- 1232
			dlgX, -- 1232
			dlgY, -- 1232
			dlgW, -- 1232
			dlgH, -- 1232
			PALETTE.amberCore, -- 1232
			0.88, -- 1232
			28, -- 1232
			true, -- 1232
			5 -- 1232
		) -- 1232
		self.texts:put( -- 1233
			"lg", -- 1233
			"初演成器 · 准备启程", -- 1233
			uiW * 0.5, -- 1233
			dlgY + dlgH - 42, -- 1233
			toColor(PALETTE.textBright), -- 1233
			0.5, -- 1233
			0.5, -- 1233
			"Center", -- 1233
			3, -- 1233
			0.98, -- 1233
			0.1 -- 1233
		) -- 1233
		drawHairline( -- 1234
			self.uiInkDraw, -- 1234
			self.uiArt, -- 1234
			"tut_done_div", -- 1234
			uiW * 0.5, -- 1234
			dlgY + dlgH - 70, -- 1234
			dlgW - 88, -- 1234
			PALETTE.silkDim, -- 1234
			0.58, -- 1234
			true, -- 1234
			4 -- 1234
		) -- 1234
		self.texts:put( -- 1235
			"sm", -- 1235
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1235
			uiW * 0.5, -- 1235
			dlgY + dlgH - 106, -- 1235
			toColor(PALETTE.amberCore), -- 1235
			0.5, -- 1235
			0.5, -- 1235
			"Center", -- 1235
			0.8, -- 1235
			0.96, -- 1235
			0.08 -- 1235
		) -- 1235
		self.texts:put( -- 1236
			"xs", -- 1236
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1236
			uiW * 0.5, -- 1236
			dlgY + dlgH - 134, -- 1236
			toColor(PALETTE.textMid), -- 1236
			0.5, -- 1236
			0.5, -- 1236
			"Center", -- 1236
			0.4, -- 1236
			0.9, -- 1236
			0.08 -- 1236
		) -- 1236
		local function drawBtn(box, label, selected, primary) -- 1238
			if selected and primary then -- 1239
				fillRadialGlow( -- 1240
					self.uiGlow, -- 1240
					box.x + box.width * 0.5, -- 1240
					box.y + box.height * 0.5, -- 1240
					box.width * 0.55, -- 1240
					28, -- 1240
					toColor(PALETTE.rouge, 54), -- 1240
					Color(182, 58, 56, 0), -- 1240
					12 -- 1240
				) -- 1240
			end -- 1240
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1242
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1245
			self.uiInkDraw:drawRect( -- 1246
				box, -- 1246
				fill, -- 1246
				selected and 1.3 or 0.9, -- 1246
				toColor(bd, selected and 238 or 145) -- 1246
			) -- 1246
			self.texts:put( -- 1247
				"sm", -- 1247
				label, -- 1247
				box.x + box.width * 0.5, -- 1247
				box.y + box.height * 0.5, -- 1247
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1247
				0.5, -- 1247
				0.5, -- 1247
				"Center", -- 1247
				1.4, -- 1247
				selected and 1 or 0.86, -- 1247
				0.08 -- 1247
			) -- 1247
		end -- 1238
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1249
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1250
		if input.navBack or input.uiRightPressed then -- 1252
			self:playMenuUiSound("back") -- 1253
			return {type = "toTitle"} -- 1254
		end -- 1254
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1256
			input.fire.pressed = false -- 1257
			input.uiPressed = false -- 1258
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1259
			self:playMenuUiSound(goStart and "start" or "back") -- 1260
			return {type = goStart and "start" or "toTitle"} -- 1261
		end -- 1261
		return {type = "none"} -- 1263
	end -- 1263
	local safe = self.stageVp.safeUi -- 1267
	local btnW = 78 -- 1268
	local btnH = 26 -- 1269
	local gap = 8 -- 1270
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1271
	local rightEdge = uiW - 32 - safe.right -- 1272
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1273
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1274
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1275
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1276
	self.uiDraw:drawRect( -- 1278
		resetBox, -- 1278
		Color(14, 18, 28, resetHover and 228 or 178), -- 1278
		0.9, -- 1278
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1278
	) -- 1278
	self.texts:put( -- 1279
		"xs", -- 1279
		"重练本节", -- 1279
		resetBox.x + btnW * 0.5, -- 1279
		topY, -- 1279
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1279
		0.5, -- 1279
		0.5, -- 1279
		"Center", -- 1279
		0.4, -- 1279
		0.94, -- 1279
		0.08 -- 1279
	) -- 1279
	self.uiDraw:drawRect( -- 1281
		skipBox, -- 1281
		Color(24, 18, 22, skipHover and 232 or 184), -- 1281
		0.9, -- 1281
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1281
	) -- 1281
	self.texts:put( -- 1282
		"xs", -- 1282
		"跳过本节", -- 1282
		skipBox.x + btnW * 0.5, -- 1282
		topY, -- 1282
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1282
		0.5, -- 1282
		0.5, -- 1282
		"Center", -- 1282
		0.4, -- 1282
		0.96, -- 1282
		0.08 -- 1282
	) -- 1282
	if clicked and resetHover then -- 1284
		input.fire.pressed = false -- 1285
		input.fire.held = false -- 1286
		input.uiPressed = false -- 1287
		self:playMenuUiSound("toggle") -- 1288
		return {type = "tutorialResetStep"} -- 1289
	end -- 1289
	if clicked and skipHover then -- 1291
		input.fire.pressed = false -- 1292
		input.fire.held = false -- 1293
		input.uiPressed = false -- 1294
		self:playMenuUiSound("confirm") -- 1295
		return {type = "tutorialSkipStep"} -- 1296
	end -- 1296
	return {type = "none"} -- 1298
end -- 1192
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1302
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1312
		input.settings.reloadTipSeen = true -- 1313
		saveControlSettings(input.settings) -- 1314
		if self.jitTip.activeKind == "reload" then -- 1315
			self.jitTip:dismiss() -- 1316
		end -- 1316
	end -- 1316
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1319
		input.settings.craftTipSeen = true -- 1320
		saveControlSettings(input.settings) -- 1321
		if self.jitTip.activeKind == "craft" then -- 1322
			self.jitTip:dismiss() -- 1323
		end -- 1323
	end -- 1323
	if not input.settings.assistHints then -- 1327
		self.jitTip:dismiss() -- 1328
		return -- 1329
	end -- 1329
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1331
		return -- 1333
	end -- 1333
	if self.jitTip.activeKind == nil then -- 1336
		local ____opt_24 = p.room.campaign -- 1337
		if (____opt_24 and ____opt_24.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1337
			self.jitTip:show("reload") -- 1338
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1339
			self.jitTip:show("craft") -- 1340
		end -- 1340
	end -- 1340
	local kind = self.jitTip.activeKind -- 1344
	if kind == nil then -- 1345
		return -- 1345
	end -- 1345
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1347
	local ____useUiPtr_26 -- 1348
	if useUiPtr then -- 1348
		____useUiPtr_26 = input.uiInside -- 1348
	else -- 1348
		____useUiPtr_26 = input.inside -- 1348
	end -- 1348
	local ptrInside = ____useUiPtr_26 -- 1348
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1349
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1350
	local res = self.jitTip:updateAndDraw( -- 1352
		{ -- 1353
			dt = uiDt, -- 1354
			inside = ptrInside, -- 1355
			pointer = ptr, -- 1356
			click = clicked, -- 1357
			mode = input.inputMode, -- 1358
			layout = input.settings.gamepadLayout, -- 1359
			safe = self.stageVp.safeUi -- 1360
		}, -- 1360
		self.uiDraw, -- 1362
		self.uiInkDraw, -- 1363
		self.uiArt, -- 1364
		self.uiGlow, -- 1365
		self.texts, -- 1366
		uiW, -- 1367
		uiH, -- 1368
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1369
	) -- 1369
	if res == "dismissed" then -- 1372
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1373
			input.settings.reloadTipSeen = true -- 1374
			saveControlSettings(input.settings) -- 1375
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1376
			input.settings.craftTipSeen = true -- 1377
			saveControlSettings(input.settings) -- 1378
		end -- 1378
		if clicked then -- 1380
			input.fire.pressed = false -- 1381
			input.uiPressed = false -- 1382
		end -- 1382
	elseif res == "consumed" and clicked then -- 1384
		input.fire.pressed = false -- 1385
		input.uiPressed = false -- 1386
	end -- 1386
end -- 1302
return ____exports -- 1302
