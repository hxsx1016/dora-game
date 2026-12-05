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
local ____menus = require("Script.watch.fe.ui.menus") -- 39
local MenuRenderer = ____menus.MenuRenderer -- 39
local ____theme = require("Script.watch.fe.theme") -- 40
local PALETTE = ____theme.PALETTE -- 40
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 40
local drawHairline = ____theme.drawHairline -- 40
local drawSilkVeil = ____theme.drawSilkVeil -- 40
local fillRadialGlow = ____theme.fillRadialGlow -- 40
local themeOf = ____theme.themeOf -- 40
local toColor = ____theme.toColor -- 40
local visualTextWidth = ____theme.visualTextWidth -- 40
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit") -- 41
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin -- 41
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 42
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin -- 42
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d") -- 43
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene -- 43
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 45
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 45
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 46
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 46
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 47
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 47
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 48
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 48
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 49
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 49
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 50
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 50
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 51
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 51
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 52
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 52
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 53
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 53
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 54
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 54
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 54
____exports.WatchFrontend = __TS__Class() -- 56
local WatchFrontend = ____exports.WatchFrontend -- 56
WatchFrontend.name = "WatchFrontend" -- 56
function WatchFrontend.prototype.____constructor(self, parent) -- 109
	self.occlusion = __TS__New(DepthOcclusion) -- 57
	self.cam = __TS__New(CameraDirector) -- 81
	self.adapter = __TS__New(PlayAdapter) -- 82
	self.contract = __TS__New( -- 83
		DualRouteContract, -- 83
		function(p) return self:canPickStoryTalent(p) end -- 83
	) -- 83
	self.audio = __TS__New(AudioDirector) -- 84
	self.soundscape = __TS__New(SoundscapeDirector) -- 85
	self.stage = __TS__New(StageRenderer) -- 86
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 87
	self.props = __TS__New(PropsRenderer) -- 88
	self.actors = __TS__New(ActorsRenderer) -- 89
	self.sceneFx = __TS__New(SceneFxSystem) -- 90
	self.vfx = __TS__New(VfxSystem) -- 91
	self.hud = __TS__New(HudRenderer) -- 92
	self.narrative = __TS__New(NarrativeRenderer) -- 93
	self.waypoints = __TS__New(WaypointOverlay) -- 94
	self.menus = __TS__New(MenuRenderer) -- 95
	self.plugins = {} -- 98
	self.screen = "title" -- 101
	self.time = 0 -- 102
	self.stageVp = computeStageViewport(1280, 720) -- 104
	self.toastText = "" -- 105
	self.toastTimer = 0 -- 106
	self.tutorialDoneSel = 0 -- 107
	self.layerRoot = Node() -- 110
	self.layerRoot.order = 5 -- 111
	self.layerRoot:addTo(parent) -- 112
	self.stageMatte = DrawNode() -- 113
	self.stageMatte.order = 50 -- 114
	self.stageMatte:addTo(parent) -- 115
	ensureSecondHalfAssetsRegistered() -- 116
	ensureDarkPixelAssetsRegistered() -- 117
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 118
	self.audio:attachHost(self.layerRoot) -- 120
	self.menus.onUiSound = function(____, kind) -- 121
		self:playMenuUiSound(kind) -- 122
	end -- 121
	self.menus.onAudioSettingsChanged = function(____, inp) -- 124
		self.audio:applyUserVolumes(inp.settings) -- 125
	end -- 124
	self.menus.onAssistSettingsChanged = function(____, inp) -- 127
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 128
	end -- 127
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 130
		if rowId == "modeLock" then -- 130
			if inp:isModeLocked() then -- 130
				self:showToast( -- 133
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 133
					2.2 -- 133
				) -- 133
			else -- 133
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 135
			end -- 135
		elseif rowId == "modeSelect" then -- 135
			self:showToast( -- 138
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 138
				2.4 -- 138
			) -- 138
		end -- 138
	end -- 130
	local additive = BlendFunc("SrcAlpha", "One") -- 142
	self.bgDraw = DrawNode() -- 144
	self.bgDraw.order = 10 -- 145
	self.bgDraw:addTo(self.layerRoot) -- 146
	self.escortTowerDraw = DrawNode() -- 149
	self.escortTowerDraw.order = 13 -- 150
	self.escortTowerDraw:addTo(self.layerRoot) -- 151
	self.bgGlow = DrawNode() -- 153
	self.bgGlow.order = 15 -- 154
	self.bgGlow.blendFunc = additive -- 155
	self.bgGlow:addTo(self.layerRoot) -- 156
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 158
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 159
	self.groundDraw = DrawNode() -- 161
	self.groundDraw.order = 20 -- 162
	self.groundDraw:addTo(self.layerRoot) -- 163
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 164
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 165
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 166
	self.worldOverlayDraw = DrawNode() -- 167
	self.worldOverlayDraw.order = 33 -- 168
	self.worldOverlayDraw:addTo(self.layerRoot) -- 169
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 170
	self.fgDraw = DrawNode() -- 172
	self.fgDraw.order = 30 -- 173
	self.fgDraw:addTo(self.layerRoot) -- 174
	self.fgGlow = DrawNode() -- 176
	self.fgGlow.order = 35 -- 177
	self.fgGlow.blendFunc = additive -- 178
	self.fgGlow:addTo(self.layerRoot) -- 179
	self.uiLayer = Node() -- 181
	self.uiLayer.order = 40 -- 182
	self.uiLayer:addTo(self.layerRoot) -- 183
	self.uiDraw = DrawNode() -- 185
	self.uiDraw.order = 0 -- 186
	self.uiDraw:addTo(self.uiLayer) -- 187
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 189
	self.uiInkDraw = DrawNode() -- 191
	self.uiInkDraw.order = 4 -- 192
	self.uiInkDraw:addTo(self.uiLayer) -- 193
	self.uiGlow = DrawNode() -- 195
	self.uiGlow.order = 6 -- 196
	self.uiGlow.blendFunc = additive -- 197
	self.uiGlow:addTo(self.uiLayer) -- 198
	self.uiMask = DrawNode() -- 200
	self.uiMask.order = 8 -- 201
	self.uiMask:addTo(self.uiLayer) -- 202
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 204
	self.roguelikeUi = __TS__New( -- 208
		RoguelikeUiPlugin, -- 208
		self.contract, -- 209
		function() return self.hud.talentSelected end, -- 210
		function(idx) -- 211
			self.hud.talentSelected = idx -- 212
		end -- 211
	) -- 211
	self.hud.roguelikeUiHandled = true -- 215
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 216
		w, -- 217
		h, -- 217
		count, -- 217
		touchMode, -- 217
		safeTop -- 217
	) end -- 217
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 231
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 232
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 233
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 234
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 235
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 236
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 237
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 238
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 239
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 240
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 241
end -- 109
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 245
	local i = 0 -- 246
	do -- 246
		i = 0 -- 247
		while i < #self.plugins do -- 247
			if self.plugins[i + 1].id == plugin.id then -- 247
				self.plugins[i + 1] = plugin -- 249
				self:syncRuntimeHooks() -- 250
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 250
					plugin:onBindPlay( -- 252
						self.boundPlay, -- 252
						self.contract:peekSnapshot(self.boundPlay) -- 252
					) -- 252
				end -- 252
				return -- 254
			end -- 254
			i = i + 1 -- 247
		end -- 247
	end -- 247
	local ____self_plugins_0 = self.plugins -- 247
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 257
	self:syncRuntimeHooks() -- 258
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 258
		plugin:onBindPlay( -- 260
			self.boundPlay, -- 260
			self.contract:peekSnapshot(self.boundPlay) -- 260
		) -- 260
	end -- 260
end -- 245
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 265
	local w = 0 -- 266
	local i = 0 -- 267
	do -- 267
		i = 0 -- 268
		while i < #self.plugins do -- 268
			if self.plugins[i + 1].id ~= id then -- 268
				self.plugins[w + 1] = self.plugins[i + 1] -- 270
				w = w + 1 -- 271
			end -- 271
			i = i + 1 -- 268
		end -- 268
	end -- 268
	__TS__ArraySetLength(self.plugins, w) -- 268
	self:syncRuntimeHooks() -- 275
end -- 265
function WatchFrontend.prototype.getPlugin(self, id) -- 279
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 279
		return self.roguelikeUi -- 281
	end -- 281
	local i = 0 -- 283
	do -- 283
		i = 0 -- 284
		while i < #self.plugins do -- 284
			if self.plugins[i + 1].id == id then -- 284
				return self.plugins[i + 1] -- 286
			end -- 286
			i = i + 1 -- 284
		end -- 284
	end -- 284
	return nil -- 289
end -- 279
function WatchFrontend.prototype.getPlugins(self) -- 292
	return self.plugins -- 293
end -- 292
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 297
	local pl = self:getPlugin("fe-02-reload-wheel") -- 298
	if pl == nil or pl.getState == nil then -- 298
		return nil -- 300
	end -- 300
	local st = pl:getState() -- 302
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 303
end -- 297
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 306
	local pl = self:getPlugin("fe-02-craft-bench") -- 307
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 308
end -- 306
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 311
	local pl = self:getPlugin("fe-02-craft-bench") -- 312
	local ____temp_1 -- 313
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 313
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 313
	else -- 313
		____temp_1 = false -- 313
	end -- 313
	return ____temp_1 -- 313
end -- 311
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 316
	local pl = self:getPlugin("fe-02-craft-bench") -- 317
	local ____temp_2 -- 318
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 318
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 318
	else -- 318
		____temp_2 = false -- 318
	end -- 318
	return ____temp_2 -- 318
end -- 316
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 326
	local g = _G -- 327
	local ____temp_3 -- 328
	if g.package ~= nil then -- 328
		____temp_3 = g.package.loaded -- 328
	else -- 328
		____temp_3 = nil -- 328
	end -- 328
	local loaded = ____temp_3 -- 328
	if loaded == nil then -- 328
		return -- 330
	end -- 330
	local rawFe = loaded["watch.fe"] -- 332
	if rawFe ~= nil and type(rawFe) == "table" then -- 332
		local watchFe = rawFe -- 334
		if watchFe.contract ~= self.contract then -- 334
			watchFe.contract = self.contract -- 336
			watchFe.audio = self.audio -- 337
			watchFe.soundscape = self.soundscape -- 338
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 339
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 340
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 341
		end -- 341
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 343
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 344
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 345
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 346
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 347
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 348
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 349
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 350
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 351
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 352
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 353
		watchFe.roguelikeUi = self.roguelikeUi -- 354
	end -- 354
end -- 326
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 358
	local scale = math.max( -- 359
		0.25, -- 359
		math.min(w / 1280, h / 720) -- 359
	) -- 359
	self.uiLayer.scaleX = scale -- 360
	self.uiLayer.scaleY = scale -- 361
	return scale -- 362
end -- 358
function WatchFrontend.prototype.setVisible(self, v) -- 366
	self.layerRoot.visible = v -- 367
	self.stageMatte.visible = v -- 368
	if not v then -- 368
		self.xiaoman3d:hide() -- 370
		self.cam.projection = nil -- 371
		self.texts:hideAll() -- 372
	end -- 372
end -- 366
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 377
	self:syncRuntimeHooks() -- 378
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 379
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 380
	self.boundPlay = p -- 381
	p.useEscortDeathSummary = true -- 382
	p:openTalentDraft() -- 383
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 384
	self.xiaoman3d:hide() -- 385
	self.cam.projection = nil -- 386
	self.cam:snap(p, w, h) -- 387
	self.adapter:reset(p) -- 388
	self.contract:resetForRoom(p) -- 389
	self.audio:stopRoomTransient() -- 390
	self.soundscape:resetForRoom(p) -- 391
	self.actors:reset(p) -- 392
	self.sceneFx:reset(p.room.key) -- 393
	self.occlusion:reset() -- 394
	self.vfx:reset() -- 395
	self.hud:reset(p) -- 396
	self.waypoints:reset() -- 397
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 398
	local initView = self.contract:peekSnapshot(p) -- 400
	if #self.plugins > 0 then -- 400
		local i = 0 -- 402
		do -- 402
			i = 0 -- 403
			while i < #self.plugins do -- 403
				local pl = self.plugins[i + 1] -- 404
				if pl.onBindPlay ~= nil then -- 404
					pl:onBindPlay(p, initView) -- 406
				end -- 406
				i = i + 1 -- 403
			end -- 403
		end -- 403
	end -- 403
	self.roguelikeUi:onBindPlay(p, initView) -- 410
end -- 377
function WatchFrontend.prototype.clearAll(self) -- 413
	self.bgDraw:clear() -- 414
	self.escortTowerDraw:clear() -- 415
	self.bgGlow:clear() -- 416
	self.groundDraw:clear() -- 417
	self.fgDraw:clear() -- 418
	self.worldOverlayDraw:clear() -- 419
	self.fgGlow:clear() -- 420
	self.uiDraw:clear() -- 421
	self.uiInkDraw:clear() -- 422
	self.uiGlow:clear() -- 423
	self.uiMask:clear() -- 424
	self.backdropArt:beginFrame() -- 425
	self.groundArt:beginFrame() -- 426
	self.dioramaBg:beginFrame() -- 427
	self.dioramaWorld:beginFrame() -- 428
	self.dioramaFg:beginFrame() -- 429
	self.worldArt:beginFrame() -- 430
	self.uiArt:beginFrame() -- 431
	self.texts:beginFrame() -- 432
end -- 413
function WatchFrontend.prototype.finishFrame(self) -- 435
	self.backdropArt:endFrame() -- 436
	self.groundArt:endFrame() -- 437
	self.dioramaBg:endFrame() -- 438
	self.dioramaWorld:endFrame() -- 439
	self.dioramaFg:endFrame() -- 440
	self.worldArt:endFrame() -- 441
	self.uiArt:endFrame() -- 442
	self.texts:endFrame() -- 443
end -- 435
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 447
	self.stageVp = vp -- 448
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 449
	self:drawStageMatte(vp) -- 450
end -- 447
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 454
	self.stageMatte:clear() -- 455
	local sx = vp.stageX -- 456
	local sy = vp.stageY -- 457
	local sw = vp.stageW -- 458
	local sh = vp.stageH -- 459
	local rightX = sx + sw -- 460
	local topY = sy + sh -- 461
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 461
		return -- 463
	end -- 463
	local ink = toColor(PALETTE.inkVoid, 255) -- 465
	local line = toColor(PALETTE.silkDim, 92) -- 466
	if sx > 0 then -- 466
		self.stageMatte:drawRect( -- 468
			Rect(0, 0, sx, vp.fullH), -- 468
			ink -- 468
		) -- 468
	end -- 468
	if rightX < vp.fullW then -- 468
		self.stageMatte:drawRect( -- 471
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 471
			ink -- 471
		) -- 471
	end -- 471
	if sy > 0 then -- 471
		self.stageMatte:drawRect( -- 474
			Rect(sx, 0, sw, sy), -- 474
			ink -- 474
		) -- 474
	end -- 474
	if topY < vp.fullH then -- 474
		self.stageMatte:drawRect( -- 477
			Rect(sx, topY, sw, vp.fullH - topY), -- 477
			ink -- 477
		) -- 477
	end -- 477
	if not vp.isPortrait then -- 477
		if sx > 0 or rightX < vp.fullW then -- 477
			self.stageMatte:drawSegment( -- 481
				Vec2(sx, sy), -- 481
				Vec2(sx, topY), -- 481
				1, -- 481
				line -- 481
			) -- 481
			self.stageMatte:drawSegment( -- 482
				Vec2(rightX, sy), -- 482
				Vec2(rightX, topY), -- 482
				1, -- 482
				line -- 482
			) -- 482
		end -- 482
		if sy > 0 or topY < vp.fullH then -- 482
			self.stageMatte:drawSegment( -- 485
				Vec2(sx, sy), -- 485
				Vec2(rightX, sy), -- 485
				1, -- 485
				line -- 485
			) -- 485
			self.stageMatte:drawSegment( -- 486
				Vec2(sx, topY), -- 486
				Vec2(rightX, topY), -- 486
				1, -- 486
				line -- 486
			) -- 486
		end -- 486
	end -- 486
end -- 454
function WatchFrontend.prototype.showToast(self, text, duration) -- 492
	if duration == nil then -- 492
		duration = 1.8 -- 492
	end -- 492
	self.toastText = text -- 493
	self.toastTimer = duration -- 494
end -- 492
function WatchFrontend.prototype.getToastText(self) -- 497
	return self.toastTimer > 0 and self.toastText or "" -- 498
end -- 497
function WatchFrontend.prototype.drawToast(self, uiW) -- 501
	if self.toastTimer <= 0 or self.toastText == "" then -- 501
		return -- 503
	end -- 503
	local alpha = math.min(1, self.toastTimer * 2.4) -- 505
	local cx = uiW * 0.5 -- 506
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 507
	local veilW = math.max( -- 508
		340, -- 508
		math.min( -- 508
			uiW - 80, -- 508
			visualTextWidth(self.toastText, 18) + 84 -- 508
		) -- 508
	) -- 508
	drawSilkVeil( -- 509
		self.uiDraw, -- 509
		self.uiArt, -- 509
		"fe_toast_veil", -- 509
		cx, -- 509
		cy, -- 509
		veilW, -- 509
		40, -- 509
		PALETTE.inkWarm, -- 509
		0.88 * alpha, -- 509
		9 -- 509
	) -- 509
	self.texts:put( -- 510
		"sm", -- 510
		self.toastText, -- 510
		cx, -- 510
		cy, -- 510
		toColor(PALETTE.amberCore), -- 510
		0.5, -- 510
		0.5, -- 510
		"Center", -- 510
		1.4, -- 510
		0.96 * alpha, -- 510
		0.08 -- 510
	) -- 510
end -- 501
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 514
	local uiScale = math.max( -- 515
		0.25, -- 515
		math.min(w / 1280, h / 720) -- 515
	) -- 515
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 516
end -- 514
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 520
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 520
		return false -- 523
	end -- 523
	local useUiPtr = input.uiInside or input.uiPressed -- 525
	local ____useUiPtr_4 -- 526
	if useUiPtr then -- 526
		____useUiPtr_4 = input.uiInside -- 526
	else -- 526
		____useUiPtr_4 = input.inside -- 526
	end -- 526
	local inside = ____useUiPtr_4 -- 526
	local ____useUiPtr_5 -- 527
	if useUiPtr then -- 527
		____useUiPtr_5 = input.uiPressed -- 527
	else -- 527
		____useUiPtr_5 = input.fire.pressed -- 527
	end -- 527
	local pressed = ____useUiPtr_5 -- 527
	if not inside or not pressed then -- 527
		return false -- 529
	end -- 529
	local uiScale = math.max( -- 531
		0.25, -- 531
		math.min(w / 1280, h / 720) -- 531
	) -- 531
	local rawX = useUiPtr and input.uiX or input.mx -- 532
	local rawY = useUiPtr and input.uiY or input.my -- 533
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 534
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 535
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 536
	return rect.width > 0 and rect:containsPoint(pointer) -- 537
end -- 520
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 541
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 541
		return "none" -- 544
	end -- 544
	local hit = self.hud:getInteractPromptHit() -- 546
	if hit == nil then -- 546
		return "none" -- 548
	end -- 548
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 550
	local ____useUiPtr_6 -- 551
	if useUiPtr then -- 551
		____useUiPtr_6 = input.uiInside -- 551
	else -- 551
		____useUiPtr_6 = input.inside -- 551
	end -- 551
	local inside = ____useUiPtr_6 -- 551
	local ____useUiPtr_7 -- 552
	if useUiPtr then -- 552
		____useUiPtr_7 = input.uiPressed -- 552
	else -- 552
		____useUiPtr_7 = input.fire.pressed -- 552
	end -- 552
	local pressed = ____useUiPtr_7 -- 552
	local ____useUiPtr_8 -- 553
	if useUiPtr then -- 553
		____useUiPtr_8 = input.uiHeld -- 553
	else -- 553
		____useUiPtr_8 = input.fire.held -- 553
	end -- 553
	local held = ____useUiPtr_8 -- 553
	if not inside then -- 553
		return "none" -- 555
	end -- 555
	if hit.mode == "tap" and not pressed then -- 555
		return "none" -- 558
	end -- 558
	if hit.mode == "hold" and not held and not pressed then -- 558
		return "none" -- 561
	end -- 561
	local uiScale = math.max( -- 563
		0.25, -- 563
		math.min(w / 1280, h / 720) -- 563
	) -- 563
	local rawX = useUiPtr and input.uiX or input.mx -- 564
	local rawY = useUiPtr and input.uiY or input.my -- 565
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 566
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 567
end -- 541
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 570
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 571
end -- 570
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 575
	local offers = p:getStoryTalentOffers() -- 576
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 576
		return {} -- 578
	end -- 578
	local uiScale = math.max( -- 580
		0.25, -- 580
		math.min(w / 1280, h / 720) -- 580
	) -- 580
	return self.hud:talentCardRects( -- 581
		w / uiScale, -- 581
		h / uiScale, -- 581
		#offers, -- 581
		touchMode, -- 581
		self.stageVp.safeUi.top -- 581
	) -- 581
end -- 575
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 585
	if not p.escortFailed then -- 585
		return nil -- 587
	end -- 587
	local uiScale = math.max( -- 589
		0.25, -- 589
		math.min(w / 1280, h / 720) -- 589
	) -- 589
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 590
end -- 585
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 594
	if not p.escortFailed then -- 594
		return "" -- 596
	end -- 596
	if input.inputMode == "gamepad" and not input.uiPressed then -- 596
		return "" -- 599
	end -- 599
	local useUiPtr = input.uiInside or input.uiPressed -- 601
	local ____useUiPtr_9 -- 602
	if useUiPtr then -- 602
		____useUiPtr_9 = input.uiInside -- 602
	else -- 602
		____useUiPtr_9 = input.inside -- 602
	end -- 602
	local inside = ____useUiPtr_9 -- 602
	if not inside then -- 602
		return "" -- 604
	end -- 604
	local uiScale = math.max( -- 606
		0.25, -- 606
		math.min(w / 1280, h / 720) -- 606
	) -- 606
	local rawX = useUiPtr and input.uiX or input.mx -- 607
	local rawY = useUiPtr and input.uiY or input.my -- 608
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 609
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 610
	if btns.retry:containsPoint(pointer) then -- 610
		self.roguelikeUi.deathSelected = 0 -- 612
		return "retry" -- 613
	end -- 613
	if btns.title:containsPoint(pointer) then -- 613
		self.roguelikeUi.deathSelected = 1 -- 616
		return "title" -- 617
	end -- 617
	return "" -- 619
end -- 594
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 622
	if kind == "hover" then -- 622
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 624
	elseif kind == "confirm" then -- 624
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 626
	elseif kind == "back" then -- 626
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 628
	elseif kind == "start" then -- 628
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 630
	elseif kind == "pauseOpen" then -- 630
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 632
	elseif kind == "pauseClose" then -- 632
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 634
	elseif kind == "toggle" then -- 634
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 636
	end -- 636
end -- 622
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 641
	self:syncRuntimeHooks() -- 642
	local safeDt = math.min( -- 643
		0.05, -- 643
		math.max(0, dt) -- 643
	) -- 643
	self.time = self.time + safeDt -- 644
	if self.toastTimer > 0 then -- 644
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 646
	end -- 646
	if self.screen == "title" and self.boundPlay ~= nil then -- 646
		self.audio:stopRoomTransient() -- 649
		self.boundPlay = nil -- 650
	end -- 650
	self.audio:update(safeDt) -- 652
	self.xiaoman3d:hide() -- 653
	self.cam.projection = nil -- 654
	self.soundscape:updateMenu(self.screen, self.audio) -- 655
	self:setVisible(true) -- 656
	self:clearAll() -- 657
	local uiScale = self:resizeInterface(w, h) -- 658
	local act = self.menus:updateAndDrawScreen( -- 659
		dt, -- 660
		self.screen, -- 661
		input, -- 662
		self.stage, -- 663
		self.bgDraw, -- 664
		self.bgGlow, -- 665
		self.backdropArt, -- 666
		self.uiArt, -- 667
		self.uiDraw, -- 668
		self.uiInkDraw, -- 669
		self.uiGlow, -- 670
		self.texts, -- 671
		w, -- 672
		h, -- 673
		uiScale, -- 674
		self.stageVp.safeUi -- 675
	) -- 675
	if self.screen == "title" then -- 675
		self.sceneFx:drawTitleAtmosphere( -- 678
			self.bgGlow, -- 678
			self.fgGlow, -- 678
			self.backdropArt, -- 678
			self.worldArt, -- 678
			w, -- 678
			h, -- 678
			self.time -- 678
		) -- 678
	end -- 678
	self:drawToast(w / uiScale) -- 680
	self:finishFrame() -- 681
	return act -- 682
end -- 641
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 686
	local offers = p:getStoryTalentOffers() -- 687
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 687
		return false -- 689
	end -- 689
	if input.inputMode == "gamepad" and not input.uiPressed then -- 689
		return false -- 692
	end -- 692
	local useUiPtr = input.uiInside or input.uiPressed -- 694
	local ____useUiPtr_10 -- 695
	if useUiPtr then -- 695
		____useUiPtr_10 = input.uiInside -- 695
	else -- 695
		____useUiPtr_10 = input.inside -- 695
	end -- 695
	local inside = ____useUiPtr_10 -- 695
	if not inside then -- 695
		return false -- 697
	end -- 697
	local uiScale = math.max( -- 699
		0.25, -- 699
		math.min(w / 1280, h / 720) -- 699
	) -- 699
	local uiW = w / uiScale -- 700
	local uiH = h / uiScale -- 701
	local rawX = useUiPtr and input.uiX or input.mx -- 702
	local rawY = useUiPtr and input.uiY or input.my -- 703
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 704
	local boxes = self.hud:talentCardRects( -- 705
		uiW, -- 705
		uiH, -- 705
		#offers, -- 705
		input:isTouchMode(), -- 705
		self.stageVp.safeUi.top -- 705
	) -- 705
	local i = 0 -- 706
	do -- 706
		i = 0 -- 707
		while i < #boxes do -- 707
			if boxes[i + 1]:containsPoint(pointer) then -- 707
				return p:chooseTalent(i) -- 709
			end -- 709
			i = i + 1 -- 707
		end -- 707
	end -- 707
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 713
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 714
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 715
end -- 686
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 720
	self:syncRuntimeHooks() -- 721
	self:setVisible(true) -- 722
	if self.boundPlay ~= p then -- 722
		self:bindPlay(p, w, h) -- 724
	end -- 724
	local safeDt = math.min( -- 726
		0.05, -- 726
		math.max(0.001, dt) -- 726
	) -- 726
	if self.toastTimer > 0 then -- 726
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 728
	end -- 728
	self.audio:setPaused(p.paused) -- 730
	self.audio:setCameraRef( -- 731
		self.cam.x, -- 731
		w / math.max(0.25, self.cam.ppu) -- 731
	) -- 731
	self.audio:update(safeDt) -- 732
	local ev -- 734
	local worldDt = 0 -- 735
	local uiDt = 0 -- 736
	if not p.paused then -- 736
		ev = self.adapter:sample(p) -- 740
		local ____ev_shotFired_11 -- 741
		if ev.shotFired then -- 741
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 741
		else -- 741
			____ev_shotFired_11 = nil -- 741
		end -- 741
		local shotMuzzle = ____ev_shotFired_11 -- 741
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 742
		self.audio:ingestEvents(ev, p) -- 743
		if ev.playerHit then -- 743
			input:vibrate(0.036) -- 745
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 745
			input:vibrate(0.024) -- 747
		elseif ev.coverDeflect then -- 747
			input:vibrate(0.018) -- 749
		elseif ev.knockPulse then -- 749
			input:vibrate(0.014) -- 751
		end -- 751
	else -- 751
		ev = self.adapter:emptyFrame(p) -- 755
		self.narrative.wipeT = 0 -- 756
	end -- 756
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 759
	if not p.paused then -- 759
		local clampedScale = math.max( -- 761
			0, -- 761
			math.min(2, view.timeScale) -- 761
		) -- 761
		uiDt = safeDt -- 762
		worldDt = safeDt * clampedScale -- 763
	end -- 763
	local uiScale = self:resizeInterface(w, h) -- 766
	local uiW = w / uiScale -- 767
	local uiH = h / uiScale -- 768
	local ctx = { -- 770
		p = p, -- 771
		view = view, -- 772
		events = ev, -- 773
		input = input, -- 774
		cam = self.cam, -- 775
		audio = self.audio, -- 776
		assets = self.worldArt, -- 777
		backdropArt = self.backdropArt, -- 778
		worldArt = self.worldArt, -- 779
		uiArt = self.uiArt, -- 780
		uiMask = self.uiMask, -- 781
		dioramaBg = self.dioramaBg, -- 782
		dioramaWorld = self.dioramaWorld, -- 783
		dioramaFg = self.dioramaFg, -- 784
		texts = self.texts, -- 785
		worldDt = worldDt, -- 786
		uiDt = uiDt, -- 787
		w = w, -- 788
		h = h, -- 789
		uiW = uiW, -- 790
		uiH = uiH, -- 791
		uiScale = uiScale, -- 792
		safeUi = self.stageVp.safeUi, -- 793
		paused = p.paused -- 794
	} -- 794
	local i = 0 -- 798
	do -- 798
		i = 0 -- 799
		while i < #self.plugins do -- 799
			local pl = self.plugins[i + 1] -- 800
			if pl.update ~= nil then -- 800
				pl:update(ctx) -- 802
			end -- 802
			i = i + 1 -- 799
		end -- 799
	end -- 799
	self.roguelikeUi:update(ctx) -- 805
	if not p.paused then -- 805
		self.time = self.time + worldDt -- 808
		self.cam:update(worldDt, p, w, h) -- 809
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 810
		self.audio:setCameraRef( -- 811
			self.cam.x, -- 811
			w / math.max(0.25, self.cam.ppu) -- 811
		) -- 811
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 812
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 813
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 814
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 815
		if view.visualMode == "pixel" then -- 815
			self.sceneFx:update(worldDt, p, self.cam) -- 817
		end -- 817
		self.vfx:update( -- 819
			worldDt, -- 819
			themeOf(p.room.key).ambient -- 819
		) -- 819
		self.hud:update(safeDt, p) -- 820
		self.narrative:update( -- 821
			safeDt, -- 821
			p, -- 821
			ev, -- 821
			input.frameInteractPressed, -- 821
			self.audio -- 821
		) -- 821
	else -- 821
		self.cam:update(0, p, w, h) -- 823
	end -- 823
	self:clearAll() -- 826
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 828
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 829
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 830
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 831
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 832
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 834
	if use3D then -- 834
		local ____temp_12 -- 843
		if towerLive ~= nil then -- 843
			____temp_12 = towerLive.active -- 843
		else -- 843
			____temp_12 = false -- 843
		end -- 843
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 842
		local ____temp_13 -- 849
		if gateDbg ~= nil then -- 849
			____temp_13 = gateDbg.active -- 849
		else -- 849
			____temp_13 = false -- 849
		end -- 849
		local camCue = { -- 841
			tower = ____temp_14, -- 842
			gate = { -- 848
				active = ____temp_13, -- 849
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 850
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 851
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 852
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 853
			}, -- 853
			outside = { -- 855
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 856
				latchOpenT = 0 -- 857
			} -- 857
		} -- 857
		self.xiaoman3d:render( -- 860
			p, -- 860
			self.cam, -- 860
			self.actors, -- 860
			worldDt, -- 860
			w, -- 860
			h, -- 860
			self.stageVp, -- 860
			self.worldOverlayDraw, -- 860
			camCue -- 860
		) -- 860
	else -- 860
		self.xiaoman3d:hide() -- 862
		self.cam.projection = nil -- 863
		local backdropHandled = false -- 866
		do -- 866
			i = 0 -- 867
			while i < #self.plugins do -- 867
				local pl = self.plugins[i + 1] -- 868
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 868
					backdropHandled = true -- 870
				end -- 870
				i = i + 1 -- 867
			end -- 867
		end -- 867
		if not backdropHandled then -- 867
			self.stage:drawBackdrop( -- 874
				self.bgDraw, -- 874
				self.bgGlow, -- 874
				self.backdropArt, -- 874
				p, -- 874
				self.cam, -- 874
				self.time -- 874
			) -- 874
		end -- 874
		if view.visualMode == "pixel" then -- 874
			self.escortWorld:drawBackdropOverlay( -- 877
				self.bgDraw, -- 877
				self.bgGlow, -- 877
				self.backdropArt, -- 877
				p, -- 877
				self.cam, -- 877
				self.time, -- 877
				self.escortTowerDraw -- 877
			) -- 877
			self.sceneFx:drawBackdropFx( -- 878
				self.bgDraw, -- 878
				self.bgGlow, -- 878
				self.backdropArt, -- 878
				p, -- 878
				self.cam -- 878
			) -- 878
		end -- 878
		local worldHandled = false -- 882
		do -- 882
			i = 0 -- 883
			while i < #self.plugins do -- 883
				local pl = self.plugins[i + 1] -- 884
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 884
					worldHandled = true -- 886
				end -- 886
				i = i + 1 -- 883
			end -- 883
		end -- 883
		if not worldHandled then -- 883
			self.stage:drawPlayableWorld( -- 890
				self.groundDraw, -- 891
				self.fgGlow, -- 892
				self.worldArt, -- 893
				p, -- 894
				self.cam, -- 895
				self.time, -- 896
				self.occlusion, -- 897
				worldDt, -- 898
				self.groundArt, -- 899
				self.fgDraw, -- 900
				self.worldOverlayDraw -- 901
			) -- 901
		end -- 901
		local propsHandled = false -- 906
		do -- 906
			i = 0 -- 907
			while i < #self.plugins do -- 907
				local pl = self.plugins[i + 1] -- 908
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 908
					propsHandled = true -- 910
				end -- 910
				i = i + 1 -- 907
			end -- 907
		end -- 907
		if not propsHandled then -- 907
			self.props:drawAll( -- 914
				self.fgDraw, -- 914
				self.fgGlow, -- 914
				self.worldArt, -- 914
				p, -- 914
				self.cam, -- 914
				self.time, -- 914
				self.occlusion, -- 914
				worldDt, -- 914
				self.groundArt -- 914
			) -- 914
		end -- 914
		if view.visualMode == "pixel" then -- 914
			self.escortWorld:drawWorldSetpieces( -- 917
				self.fgDraw, -- 917
				self.fgGlow, -- 917
				self.worldArt, -- 917
				p, -- 917
				view, -- 917
				self.cam, -- 917
				self.time -- 917
			) -- 917
			self.sceneFx:drawWorldFx( -- 918
				self.fgDraw, -- 918
				self.fgGlow, -- 918
				self.worldArt, -- 918
				p, -- 918
				self.cam -- 918
			) -- 918
		end -- 918
		if view.visualMode ~= "museum" then -- 918
			local pose -- 923
			for ____, pl in ipairs(self.plugins) do -- 924
				if pl.drawPartyPose ~= nil then -- 924
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 926
					if pose ~= nil then -- 926
						break -- 927
					end -- 927
				end -- 927
			end -- 927
			self.actors:drawAll( -- 930
				self.worldOverlayDraw, -- 930
				self.fgGlow, -- 930
				self.worldArt, -- 930
				p, -- 930
				self.cam, -- 930
				pose -- 930
			) -- 930
		end -- 930
		do -- 930
			i = 0 -- 932
			while i < #self.plugins do -- 932
				local pl = self.plugins[i + 1] -- 933
				if pl.drawActorsOverlay ~= nil then -- 933
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 935
				end -- 935
				i = i + 1 -- 932
			end -- 932
		end -- 932
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 938
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 941
		if view.visualMode == "pixel" then -- 941
			self.stage:drawForegroundFraming( -- 945
				self.worldOverlayDraw, -- 945
				w, -- 945
				h, -- 945
				p, -- 945
				self.cam -- 945
			) -- 945
			self.escortWorld:drawForegroundFraming( -- 946
				self.worldOverlayDraw, -- 946
				self.fgGlow, -- 946
				self.worldArt, -- 946
				p, -- 946
				self.cam, -- 946
				self.time -- 946
			) -- 946
			self.sceneFx:drawForegroundWeather( -- 947
				self.fgGlow, -- 947
				p, -- 947
				self.cam, -- 947
				w, -- 947
				h -- 947
			) -- 947
		end -- 947
	end -- 947
	self.vfx:drawScreenVfx( -- 950
		self.fgGlow, -- 950
		w, -- 950
		h, -- 950
		p.room.key, -- 950
		not use3D and view.visualMode ~= "pixel" -- 950
	) -- 950
	local action = {type = "none"} -- 953
	if p.paused then -- 953
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 955
		action = self.menus:updateAndDrawPause( -- 959
			safeDt, -- 960
			input, -- 961
			self.uiDraw, -- 962
			self.uiInkDraw, -- 963
			self.uiArt, -- 964
			self.uiGlow, -- 965
			self.texts, -- 966
			uiW, -- 967
			uiH, -- 968
			uiScale, -- 969
			view.assistHintsEnabled, -- 970
			function() -- 971
				local next = self.contract:toggleAssistHints() -- 972
				input.settings.assistHints = next -- 973
				saveControlSettings(input.settings) -- 974
			end, -- 971
			self.stageVp.safeUi, -- 976
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 977
			view.roguelike.active, -- 978
			function() -- 979
				self.roguelikeUi:openLedger() -- 980
			end, -- 979
			canSaveCurrent, -- 982
			p.room.key == "tutorial" -- 983
		) -- 983
	else -- 983
		local cutsceneHandled = false -- 987
		do -- 987
			i = 0 -- 988
			while i < #self.plugins do -- 988
				local pl = self.plugins[i + 1] -- 989
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 989
					self.uiDraw, -- 991
					self.uiInkDraw, -- 991
					self.uiArt, -- 991
					self.uiGlow, -- 991
					ctx -- 991
				) then -- 991
					cutsceneHandled = true -- 992
				end -- 992
				i = i + 1 -- 988
			end -- 988
		end -- 988
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 996
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 997
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 998
		if not cutsceneHandled and not roguelikeModal then -- 998
			local ____touchOverlayVisible_15 -- 1000
			if touchOverlayVisible then -- 1000
				____touchOverlayVisible_15 = input:getTouchPauseAvoidUi() -- 1000
			else -- 1000
				____touchOverlayVisible_15 = 0 -- 1000
			end -- 1000
			local touchPauseAvoidUi = ____touchOverlayVisible_15 -- 1000
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1001
			local ____useHudPtr_16 -- 1002
			if useHudPtr then -- 1002
				____useHudPtr_16 = input.uiInside -- 1002
			else -- 1002
				____useHudPtr_16 = input.inside -- 1002
			end -- 1002
			local hudPtrInside = ____useHudPtr_16 -- 1002
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1003
			self.hud:draw( -- 1004
				self.uiDraw, -- 1005
				self.uiInkDraw, -- 1006
				self.uiArt, -- 1007
				self.uiGlow, -- 1008
				self.texts, -- 1009
				p, -- 1010
				self.cam, -- 1011
				self.vfx, -- 1012
				self.narrative.letterbox, -- 1013
				uiScale, -- 1014
				view.assistHintsEnabled, -- 1015
				true, -- 1016
				input.inputMode, -- 1017
				input.gamepadLayout, -- 1018
				self.stageVp.safeUi, -- 1019
				input.retryHoldProgress, -- 1020
				touchOverlayVisible, -- 1021
				hudPtr, -- 1022
				hudPtrInside, -- 1023
				touchPauseAvoidUi -- 1024
			) -- 1024
			if view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1024
				local wpAlpha = math.max( -- 1031
					0, -- 1031
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1031
				) -- 1031
				self.waypoints:draw( -- 1032
					safeDt, -- 1033
					self.uiDraw, -- 1034
					self.uiInkDraw, -- 1035
					self.uiArt, -- 1036
					self.uiGlow, -- 1037
					self.texts, -- 1038
					p, -- 1039
					self.cam, -- 1040
					guideState.waypoints, -- 1041
					uiW, -- 1042
					uiH, -- 1043
					uiScale, -- 1044
					input.inputMode, -- 1045
					self.stageVp.safeUi, -- 1046
					touchOverlayVisible, -- 1047
					self.hud:hasActiveWorldPrompt(), -- 1048
					wpAlpha -- 1049
				) -- 1049
			end -- 1049
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1052
			local savedBannerT = self.narrative.bannerT -- 1053
			if suppressBanner then -- 1053
				self.narrative.bannerT = 0 -- 1055
			end -- 1055
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1057
			self.narrative:draw( -- 1058
				self.uiDraw, -- 1059
				self.uiInkDraw, -- 1060
				self.uiGlow, -- 1061
				self.uiArt, -- 1062
				self.texts, -- 1063
				p, -- 1064
				uiW, -- 1065
				uiH, -- 1066
				view.assistHintsEnabled, -- 1067
				input.inputMode, -- 1068
				input.gamepadLayout, -- 1069
				self.stageVp.safeUi, -- 1070
				self.cam, -- 1071
				uiScale, -- 1072
				self.hud:getInteractPromptHit() ~= nil, -- 1073
				use3D, -- 1074
				hasRouteTrackTop, -- 1075
				guideState -- 1076
			) -- 1076
			if suppressBanner then -- 1076
				self.narrative.bannerT = savedBannerT -- 1079
			end -- 1079
		elseif cutsceneHandled then -- 1079
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1079
				self.waypoints:draw( -- 1084
					safeDt, -- 1085
					self.uiDraw, -- 1086
					self.uiInkDraw, -- 1087
					self.uiArt, -- 1088
					self.uiGlow, -- 1089
					self.texts, -- 1090
					p, -- 1091
					self.cam, -- 1092
					guideState.waypoints, -- 1093
					uiW, -- 1094
					uiH, -- 1095
					uiScale, -- 1096
					input.inputMode, -- 1097
					self.stageVp.safeUi, -- 1098
					touchOverlayVisible, -- 1099
					false, -- 1100
					0.96 -- 1101
				) -- 1101
				self.narrative:drawPrologueEscapeGuide( -- 1103
					self.uiDraw, -- 1104
					self.uiInkDraw, -- 1105
					self.uiGlow, -- 1106
					self.uiArt, -- 1107
					self.texts, -- 1108
					p, -- 1109
					uiW, -- 1110
					uiH, -- 1111
					input.inputMode, -- 1112
					input.gamepadLayout, -- 1113
					self.stageVp.safeUi, -- 1114
					guideState -- 1115
				) -- 1115
			end -- 1115
			self.narrative:drawCutsceneDialogue( -- 1119
				self.uiDraw, -- 1120
				self.uiInkDraw, -- 1121
				self.uiArt, -- 1122
				self.texts, -- 1123
				p, -- 1124
				uiW, -- 1125
				uiH, -- 1126
				self.stageVp.safeUi, -- 1127
				self.uiGlow -- 1128
			) -- 1128
		end -- 1128
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1132
		do -- 1132
			i = 0 -- 1133
			while i < #self.plugins do -- 1133
				local pl = self.plugins[i + 1] -- 1134
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1134
					self.uiDraw, -- 1136
					self.uiInkDraw, -- 1136
					self.uiArt, -- 1136
					self.uiGlow, -- 1136
					ctx -- 1136
				) then -- 1136
					suppressReticle = true -- 1137
				end -- 1137
				i = i + 1 -- 1133
			end -- 1133
		end -- 1133
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1133
			self.uiDraw, -- 1141
			self.uiInkDraw, -- 1141
			self.uiArt, -- 1141
			self.uiGlow, -- 1141
			ctx -- 1141
		) then -- 1141
			suppressReticle = true -- 1142
		end -- 1142
		local ____temp_20 = not suppressReticle -- 1144
		if ____temp_20 then -- 1144
			local ____temp_19 = p.room.key == "tutorial" -- 1144
			if ____temp_19 then -- 1144
				local ____opt_17 = p.tutorialGuide -- 1144
				____temp_19 = (____opt_17 and ____opt_17.completed) == true -- 1144
			end -- 1144
			____temp_20 = not ____temp_19 -- 1144
		end -- 1144
		if ____temp_20 then -- 1144
			self.hud:drawReticleOverlay( -- 1145
				self.uiInkDraw, -- 1146
				self.uiArt, -- 1147
				self.uiGlow, -- 1148
				p, -- 1149
				self.cam, -- 1150
				self.vfx, -- 1151
				self.narrative.letterbox, -- 1152
				uiScale, -- 1153
				input:isTouchMode() -- 1154
			) -- 1154
		end -- 1154
		if p.room.key == "tutorial" then -- 1154
			action = self:drawTutorialStageUi( -- 1160
				p, -- 1160
				input, -- 1160
				uiW, -- 1160
				uiH, -- 1160
				uiScale, -- 1160
				touchOverlayVisible -- 1160
			) -- 1160
		end -- 1160
		if view.isRehearsal then -- 1160
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1165
			drawSilkVeil( -- 1166
				self.uiDraw, -- 1166
				self.uiArt, -- 1166
				"rehearsal_tag_veil", -- 1166
				uiW * 0.5, -- 1166
				uiH - 22 - self.stageVp.safeUi.top, -- 1166
				168, -- 1166
				26, -- 1166
				PALETTE.inkWarm, -- 1166
				0.74, -- 1166
				8 -- 1166
			) -- 1166
			self.texts:put( -- 1167
				"xs", -- 1167
				badgeText, -- 1167
				uiW * 0.5, -- 1167
				uiH - 22 - self.stageVp.safeUi.top, -- 1167
				toColor(PALETTE.amberCore), -- 1167
				0.5, -- 1167
				0.5, -- 1167
				"Center", -- 1167
				1.2, -- 1167
				0.92, -- 1167
				0.08 -- 1167
			) -- 1167
		end -- 1167
	end -- 1167
	self:drawToast(uiW) -- 1171
	self:finishFrame() -- 1172
	return action -- 1173
end -- 720
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1177
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1185
	local ____useUiPtr_21 -- 1186
	if useUiPtr then -- 1186
		____useUiPtr_21 = input.uiInside -- 1186
	else -- 1186
		____useUiPtr_21 = input.inside -- 1186
	end -- 1186
	local ptrInside = ____useUiPtr_21 -- 1186
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1187
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1188
	local ____opt_22 = p.tutorialGuide -- 1188
	if (____opt_22 and ____opt_22.completed) == true then -- 1188
		local dlgW = math.min(580, uiW - 96) -- 1192
		local dlgH = 264 -- 1193
		local dlgX = (uiW - dlgW) * 0.5 -- 1194
		local dlgY = (uiH - dlgH) * 0.5 -- 1195
		local btnW = 204 -- 1196
		local btnH = 42 -- 1197
		local btnGap = 28 -- 1198
		local btnY = dlgY + 34 -- 1199
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1200
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1201
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1202
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1203
		if input.navLeft or input.navPrevTab then -- 1203
			self.tutorialDoneSel = 0 -- 1206
		elseif input.navRight or input.navNextTab then -- 1206
			self.tutorialDoneSel = 1 -- 1208
		elseif hit0 then -- 1208
			self.tutorialDoneSel = 0 -- 1210
		elseif hit1 then -- 1210
			self.tutorialDoneSel = 1 -- 1212
		end -- 1212
		self.uiDraw:drawRect( -- 1215
			Rect(0, 0, uiW, uiH), -- 1215
			Color(7, 10, 16, 178) -- 1215
		) -- 1215
		self.uiDraw:drawRect( -- 1216
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1216
			Color(14, 18, 28, 246) -- 1216
		) -- 1216
		drawFiligreeCorners( -- 1217
			self.uiInkDraw, -- 1217
			self.uiArt, -- 1217
			"tut_done_frame", -- 1217
			dlgX, -- 1217
			dlgY, -- 1217
			dlgW, -- 1217
			dlgH, -- 1217
			PALETTE.amberCore, -- 1217
			0.88, -- 1217
			28, -- 1217
			true, -- 1217
			5 -- 1217
		) -- 1217
		self.texts:put( -- 1218
			"lg", -- 1218
			"初演成器 · 准备启程", -- 1218
			uiW * 0.5, -- 1218
			dlgY + dlgH - 42, -- 1218
			toColor(PALETTE.textBright), -- 1218
			0.5, -- 1218
			0.5, -- 1218
			"Center", -- 1218
			3, -- 1218
			0.98, -- 1218
			0.1 -- 1218
		) -- 1218
		drawHairline( -- 1219
			self.uiInkDraw, -- 1219
			self.uiArt, -- 1219
			"tut_done_div", -- 1219
			uiW * 0.5, -- 1219
			dlgY + dlgH - 70, -- 1219
			dlgW - 88, -- 1219
			PALETTE.silkDim, -- 1219
			0.58, -- 1219
			true, -- 1219
			4 -- 1219
		) -- 1219
		self.texts:put( -- 1220
			"sm", -- 1220
			"已掌握三道纵深、掩体瞄射、推车安抚与潜行投瓶", -- 1220
			uiW * 0.5, -- 1220
			dlgY + dlgH - 106, -- 1220
			toColor(PALETTE.amberCore), -- 1220
			0.5, -- 1220
			0.5, -- 1220
			"Center", -- 1220
			0.8, -- 1220
			0.96, -- 1220
			0.08 -- 1220
		) -- 1220
		self.texts:put( -- 1221
			"xs", -- 1221
			"局内随时可按暂歇开关「游戏辅助」或翻阅 5 页图文指南（含 3×3 换弹盘演示）", -- 1221
			uiW * 0.5, -- 1221
			dlgY + dlgH - 134, -- 1221
			toColor(PALETTE.textMid), -- 1221
			0.5, -- 1221
			0.5, -- 1221
			"Center", -- 1221
			0.4, -- 1221
			0.9, -- 1221
			0.08 -- 1221
		) -- 1221
		local function drawBtn(box, label, selected, primary) -- 1223
			if selected and primary then -- 1223
				fillRadialGlow( -- 1225
					self.uiGlow, -- 1225
					box.x + box.width * 0.5, -- 1225
					box.y + box.height * 0.5, -- 1225
					box.width * 0.55, -- 1225
					28, -- 1225
					toColor(PALETTE.rouge, 54), -- 1225
					Color(182, 58, 56, 0), -- 1225
					12 -- 1225
				) -- 1225
			end -- 1225
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1227
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1230
			self.uiInkDraw:drawRect( -- 1231
				box, -- 1231
				fill, -- 1231
				selected and 1.3 or 0.9, -- 1231
				toColor(bd, selected and 238 or 145) -- 1231
			) -- 1231
			self.texts:put( -- 1232
				"sm", -- 1232
				label, -- 1232
				box.x + box.width * 0.5, -- 1232
				box.y + box.height * 0.5, -- 1232
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1232
				0.5, -- 1232
				0.5, -- 1232
				"Center", -- 1232
				1.4, -- 1232
				selected and 1 or 0.86, -- 1232
				0.08 -- 1232
			) -- 1232
		end -- 1223
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1234
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1235
		if input.navBack or input.uiRightPressed then -- 1235
			self:playMenuUiSound("back") -- 1238
			return {type = "toTitle"} -- 1239
		end -- 1239
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1239
			input.fire.pressed = false -- 1242
			input.uiPressed = false -- 1243
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1244
			self:playMenuUiSound(goStart and "start" or "back") -- 1245
			return {type = goStart and "start" or "toTitle"} -- 1246
		end -- 1246
		return {type = "none"} -- 1248
	end -- 1248
	local safe = self.stageVp.safeUi -- 1252
	local btnW = 78 -- 1253
	local btnH = 26 -- 1254
	local gap = 8 -- 1255
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1256
	local rightEdge = uiW - 32 - safe.right -- 1257
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1258
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1259
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1260
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1261
	self.uiDraw:drawRect( -- 1263
		resetBox, -- 1263
		Color(14, 18, 28, resetHover and 228 or 178), -- 1263
		0.9, -- 1263
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1263
	) -- 1263
	self.texts:put( -- 1264
		"xs", -- 1264
		"重练本节", -- 1264
		resetBox.x + btnW * 0.5, -- 1264
		topY, -- 1264
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1264
		0.5, -- 1264
		0.5, -- 1264
		"Center", -- 1264
		0.4, -- 1264
		0.94, -- 1264
		0.08 -- 1264
	) -- 1264
	self.uiDraw:drawRect( -- 1266
		skipBox, -- 1266
		Color(24, 18, 22, skipHover and 232 or 184), -- 1266
		0.9, -- 1266
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1266
	) -- 1266
	self.texts:put( -- 1267
		"xs", -- 1267
		"跳过本节", -- 1267
		skipBox.x + btnW * 0.5, -- 1267
		topY, -- 1267
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1267
		0.5, -- 1267
		0.5, -- 1267
		"Center", -- 1267
		0.4, -- 1267
		0.96, -- 1267
		0.08 -- 1267
	) -- 1267
	if clicked and resetHover then -- 1267
		input.fire.pressed = false -- 1270
		input.fire.held = false -- 1271
		input.uiPressed = false -- 1272
		self:playMenuUiSound("toggle") -- 1273
		return {type = "tutorialResetStep"} -- 1274
	end -- 1274
	if clicked and skipHover then -- 1274
		input.fire.pressed = false -- 1277
		input.fire.held = false -- 1278
		input.uiPressed = false -- 1279
		self:playMenuUiSound("confirm") -- 1280
		return {type = "tutorialSkipStep"} -- 1281
	end -- 1281
	return {type = "none"} -- 1283
end -- 1177
return ____exports -- 1177