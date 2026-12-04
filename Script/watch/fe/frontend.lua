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
	if vp.isPortrait then -- 455
		return -- 457
	end -- 457
	local sx = vp.stageX -- 459
	local sy = vp.stageY -- 460
	local sw = vp.stageW -- 461
	local sh = vp.stageH -- 462
	local rightX = sx + sw -- 463
	local topY = sy + sh -- 464
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 464
		return -- 466
	end -- 466
	local ink = toColor(PALETTE.inkVoid, 255) -- 468
	local line = toColor(PALETTE.silkDim, 92) -- 469
	if sx > 0 then -- 469
		self.stageMatte:drawRect( -- 471
			Rect(0, 0, sx, vp.fullH), -- 471
			ink -- 471
		) -- 471
	end -- 471
	if rightX < vp.fullW then -- 471
		self.stageMatte:drawRect( -- 474
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 474
			ink -- 474
		) -- 474
	end -- 474
	if sy > 0 then -- 474
		self.stageMatte:drawRect( -- 477
			Rect(sx, 0, sw, sy), -- 477
			ink -- 477
		) -- 477
	end -- 477
	if topY < vp.fullH then -- 477
		self.stageMatte:drawRect( -- 480
			Rect(sx, topY, sw, vp.fullH - topY), -- 480
			ink -- 480
		) -- 480
	end -- 480
	if sx > 0 or rightX < vp.fullW then -- 480
		self.stageMatte:drawSegment( -- 483
			Vec2(sx, sy), -- 483
			Vec2(sx, topY), -- 483
			1, -- 483
			line -- 483
		) -- 483
		self.stageMatte:drawSegment( -- 484
			Vec2(rightX, sy), -- 484
			Vec2(rightX, topY), -- 484
			1, -- 484
			line -- 484
		) -- 484
	end -- 484
	if sy > 0 or topY < vp.fullH then -- 484
		self.stageMatte:drawSegment( -- 487
			Vec2(sx, sy), -- 487
			Vec2(rightX, sy), -- 487
			1, -- 487
			line -- 487
		) -- 487
		self.stageMatte:drawSegment( -- 488
			Vec2(sx, topY), -- 488
			Vec2(rightX, topY), -- 488
			1, -- 488
			line -- 488
		) -- 488
	end -- 488
end -- 454
function WatchFrontend.prototype.showToast(self, text, duration) -- 493
	if duration == nil then -- 493
		duration = 1.8 -- 493
	end -- 493
	self.toastText = text -- 494
	self.toastTimer = duration -- 495
end -- 493
function WatchFrontend.prototype.getToastText(self) -- 498
	return self.toastTimer > 0 and self.toastText or "" -- 499
end -- 498
function WatchFrontend.prototype.drawToast(self, uiW) -- 502
	if self.toastTimer <= 0 or self.toastText == "" then -- 502
		return -- 504
	end -- 504
	local alpha = math.min(1, self.toastTimer * 2.4) -- 506
	local cx = uiW * 0.5 -- 507
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 508
	local veilW = math.max( -- 509
		340, -- 509
		math.min( -- 509
			uiW - 80, -- 509
			visualTextWidth(self.toastText, 18) + 84 -- 509
		) -- 509
	) -- 509
	drawSilkVeil( -- 510
		self.uiDraw, -- 510
		self.uiArt, -- 510
		"fe_toast_veil", -- 510
		cx, -- 510
		cy, -- 510
		veilW, -- 510
		40, -- 510
		PALETTE.inkWarm, -- 510
		0.88 * alpha, -- 510
		9 -- 510
	) -- 510
	self.texts:put( -- 511
		"sm", -- 511
		self.toastText, -- 511
		cx, -- 511
		cy, -- 511
		toColor(PALETTE.amberCore), -- 511
		0.5, -- 511
		0.5, -- 511
		"Center", -- 511
		1.4, -- 511
		0.96 * alpha, -- 511
		0.08 -- 511
	) -- 511
end -- 502
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 515
	local uiScale = math.max( -- 516
		0.25, -- 516
		math.min(w / 1280, h / 720) -- 516
	) -- 516
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 517
end -- 515
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 521
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 521
		return false -- 524
	end -- 524
	local useUiPtr = input.uiInside or input.uiPressed -- 526
	local ____useUiPtr_4 -- 527
	if useUiPtr then -- 527
		____useUiPtr_4 = input.uiInside -- 527
	else -- 527
		____useUiPtr_4 = input.inside -- 527
	end -- 527
	local inside = ____useUiPtr_4 -- 527
	local ____useUiPtr_5 -- 528
	if useUiPtr then -- 528
		____useUiPtr_5 = input.uiPressed -- 528
	else -- 528
		____useUiPtr_5 = input.fire.pressed -- 528
	end -- 528
	local pressed = ____useUiPtr_5 -- 528
	if not inside or not pressed then -- 528
		return false -- 530
	end -- 530
	local uiScale = math.max( -- 532
		0.25, -- 532
		math.min(w / 1280, h / 720) -- 532
	) -- 532
	local rawX = useUiPtr and input.uiX or input.mx -- 533
	local rawY = useUiPtr and input.uiY or input.my -- 534
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 535
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 536
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 537
	return rect.width > 0 and rect:containsPoint(pointer) -- 538
end -- 521
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 542
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 542
		return "none" -- 545
	end -- 545
	local hit = self.hud:getInteractPromptHit() -- 547
	if hit == nil then -- 547
		return "none" -- 549
	end -- 549
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 551
	local ____useUiPtr_6 -- 552
	if useUiPtr then -- 552
		____useUiPtr_6 = input.uiInside -- 552
	else -- 552
		____useUiPtr_6 = input.inside -- 552
	end -- 552
	local inside = ____useUiPtr_6 -- 552
	local ____useUiPtr_7 -- 553
	if useUiPtr then -- 553
		____useUiPtr_7 = input.uiPressed -- 553
	else -- 553
		____useUiPtr_7 = input.fire.pressed -- 553
	end -- 553
	local pressed = ____useUiPtr_7 -- 553
	local ____useUiPtr_8 -- 554
	if useUiPtr then -- 554
		____useUiPtr_8 = input.uiHeld -- 554
	else -- 554
		____useUiPtr_8 = input.fire.held -- 554
	end -- 554
	local held = ____useUiPtr_8 -- 554
	if not inside then -- 554
		return "none" -- 556
	end -- 556
	if hit.mode == "tap" and not pressed then -- 556
		return "none" -- 559
	end -- 559
	if hit.mode == "hold" and not held and not pressed then -- 559
		return "none" -- 562
	end -- 562
	local uiScale = math.max( -- 564
		0.25, -- 564
		math.min(w / 1280, h / 720) -- 564
	) -- 564
	local rawX = useUiPtr and input.uiX or input.mx -- 565
	local rawY = useUiPtr and input.uiY or input.my -- 566
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 567
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 568
end -- 542
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 571
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 572
end -- 571
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 576
	local offers = p:getStoryTalentOffers() -- 577
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 577
		return {} -- 579
	end -- 579
	local uiScale = math.max( -- 581
		0.25, -- 581
		math.min(w / 1280, h / 720) -- 581
	) -- 581
	return self.hud:talentCardRects( -- 582
		w / uiScale, -- 582
		h / uiScale, -- 582
		#offers, -- 582
		touchMode, -- 582
		self.stageVp.safeUi.top -- 582
	) -- 582
end -- 576
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 586
	if not p.escortFailed then -- 586
		return nil -- 588
	end -- 588
	local uiScale = math.max( -- 590
		0.25, -- 590
		math.min(w / 1280, h / 720) -- 590
	) -- 590
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 591
end -- 586
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 595
	if not p.escortFailed then -- 595
		return "" -- 597
	end -- 597
	if input.inputMode == "gamepad" and not input.uiPressed then -- 597
		return "" -- 600
	end -- 600
	local useUiPtr = input.uiInside or input.uiPressed -- 602
	local ____useUiPtr_9 -- 603
	if useUiPtr then -- 603
		____useUiPtr_9 = input.uiInside -- 603
	else -- 603
		____useUiPtr_9 = input.inside -- 603
	end -- 603
	local inside = ____useUiPtr_9 -- 603
	if not inside then -- 603
		return "" -- 605
	end -- 605
	local uiScale = math.max( -- 607
		0.25, -- 607
		math.min(w / 1280, h / 720) -- 607
	) -- 607
	local rawX = useUiPtr and input.uiX or input.mx -- 608
	local rawY = useUiPtr and input.uiY or input.my -- 609
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 610
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 611
	if btns.retry:containsPoint(pointer) then -- 611
		self.roguelikeUi.deathSelected = 0 -- 613
		return "retry" -- 614
	end -- 614
	if btns.title:containsPoint(pointer) then -- 614
		self.roguelikeUi.deathSelected = 1 -- 617
		return "title" -- 618
	end -- 618
	return "" -- 620
end -- 595
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 623
	if kind == "hover" then -- 623
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 625
	elseif kind == "confirm" then -- 625
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 627
	elseif kind == "back" then -- 627
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 629
	elseif kind == "start" then -- 629
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 631
	elseif kind == "pauseOpen" then -- 631
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 633
	elseif kind == "pauseClose" then -- 633
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 635
	elseif kind == "toggle" then -- 635
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 637
	end -- 637
end -- 623
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 642
	self:syncRuntimeHooks() -- 643
	local safeDt = math.min( -- 644
		0.05, -- 644
		math.max(0, dt) -- 644
	) -- 644
	self.time = self.time + safeDt -- 645
	if self.toastTimer > 0 then -- 645
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 647
	end -- 647
	if self.screen == "title" and self.boundPlay ~= nil then -- 647
		self.audio:stopRoomTransient() -- 650
		self.boundPlay = nil -- 651
	end -- 651
	self.audio:update(safeDt) -- 653
	self.xiaoman3d:hide() -- 654
	self.cam.projection = nil -- 655
	self.soundscape:updateMenu(self.screen, self.audio) -- 656
	self:setVisible(true) -- 657
	self:clearAll() -- 658
	local uiScale = self:resizeInterface(w, h) -- 659
	local act = self.menus:updateAndDrawScreen( -- 660
		dt, -- 661
		self.screen, -- 662
		input, -- 663
		self.stage, -- 664
		self.bgDraw, -- 665
		self.bgGlow, -- 666
		self.backdropArt, -- 667
		self.uiArt, -- 668
		self.uiDraw, -- 669
		self.uiInkDraw, -- 670
		self.uiGlow, -- 671
		self.texts, -- 672
		w, -- 673
		h, -- 674
		uiScale, -- 675
		self.stageVp.safeUi -- 676
	) -- 676
	if self.screen == "title" then -- 676
		self.sceneFx:drawTitleAtmosphere( -- 679
			self.bgGlow, -- 679
			self.fgGlow, -- 679
			self.backdropArt, -- 679
			self.worldArt, -- 679
			w, -- 679
			h, -- 679
			self.time -- 679
		) -- 679
	end -- 679
	self:drawToast(w / uiScale) -- 681
	self:finishFrame() -- 682
	return act -- 683
end -- 642
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 687
	local offers = p:getStoryTalentOffers() -- 688
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 688
		return false -- 690
	end -- 690
	if input.inputMode == "gamepad" and not input.uiPressed then -- 690
		return false -- 693
	end -- 693
	local useUiPtr = input.uiInside or input.uiPressed -- 695
	local ____useUiPtr_10 -- 696
	if useUiPtr then -- 696
		____useUiPtr_10 = input.uiInside -- 696
	else -- 696
		____useUiPtr_10 = input.inside -- 696
	end -- 696
	local inside = ____useUiPtr_10 -- 696
	if not inside then -- 696
		return false -- 698
	end -- 698
	local uiScale = math.max( -- 700
		0.25, -- 700
		math.min(w / 1280, h / 720) -- 700
	) -- 700
	local uiW = w / uiScale -- 701
	local uiH = h / uiScale -- 702
	local rawX = useUiPtr and input.uiX or input.mx -- 703
	local rawY = useUiPtr and input.uiY or input.my -- 704
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 705
	local boxes = self.hud:talentCardRects( -- 706
		uiW, -- 706
		uiH, -- 706
		#offers, -- 706
		input:isTouchMode(), -- 706
		self.stageVp.safeUi.top -- 706
	) -- 706
	local i = 0 -- 707
	do -- 707
		i = 0 -- 708
		while i < #boxes do -- 708
			if boxes[i + 1]:containsPoint(pointer) then -- 708
				return p:chooseTalent(i) -- 710
			end -- 710
			i = i + 1 -- 708
		end -- 708
	end -- 708
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 714
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 715
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 716
end -- 687
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 721
	self:syncRuntimeHooks() -- 722
	self:setVisible(true) -- 723
	if self.boundPlay ~= p then -- 723
		self:bindPlay(p, w, h) -- 725
	end -- 725
	local safeDt = math.min( -- 727
		0.05, -- 727
		math.max(0.001, dt) -- 727
	) -- 727
	if self.toastTimer > 0 then -- 727
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 729
	end -- 729
	self.audio:setPaused(p.paused) -- 731
	self.audio:setCameraRef( -- 732
		self.cam.x, -- 732
		w / math.max(0.25, self.cam.ppu) -- 732
	) -- 732
	self.audio:update(safeDt) -- 733
	local ev -- 735
	local worldDt = 0 -- 736
	local uiDt = 0 -- 737
	if not p.paused then -- 737
		ev = self.adapter:sample(p) -- 741
		local ____ev_shotFired_11 -- 742
		if ev.shotFired then -- 742
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 742
		else -- 742
			____ev_shotFired_11 = nil -- 742
		end -- 742
		local shotMuzzle = ____ev_shotFired_11 -- 742
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 743
		self.audio:ingestEvents(ev, p) -- 744
		if ev.playerHit then -- 744
			input:vibrate(0.036) -- 746
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 746
			input:vibrate(0.024) -- 748
		elseif ev.coverDeflect then -- 748
			input:vibrate(0.018) -- 750
		elseif ev.knockPulse then -- 750
			input:vibrate(0.014) -- 752
		end -- 752
	else -- 752
		ev = self.adapter:emptyFrame(p) -- 756
		self.narrative.wipeT = 0 -- 757
	end -- 757
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 760
	if not p.paused then -- 760
		local clampedScale = math.max( -- 762
			0, -- 762
			math.min(2, view.timeScale) -- 762
		) -- 762
		uiDt = safeDt -- 763
		worldDt = safeDt * clampedScale -- 764
	end -- 764
	local uiScale = self:resizeInterface(w, h) -- 767
	local uiW = w / uiScale -- 768
	local uiH = h / uiScale -- 769
	local ctx = { -- 771
		p = p, -- 772
		view = view, -- 773
		events = ev, -- 774
		input = input, -- 775
		cam = self.cam, -- 776
		audio = self.audio, -- 777
		assets = self.worldArt, -- 778
		backdropArt = self.backdropArt, -- 779
		worldArt = self.worldArt, -- 780
		uiArt = self.uiArt, -- 781
		uiMask = self.uiMask, -- 782
		dioramaBg = self.dioramaBg, -- 783
		dioramaWorld = self.dioramaWorld, -- 784
		dioramaFg = self.dioramaFg, -- 785
		texts = self.texts, -- 786
		worldDt = worldDt, -- 787
		uiDt = uiDt, -- 788
		w = w, -- 789
		h = h, -- 790
		uiW = uiW, -- 791
		uiH = uiH, -- 792
		uiScale = uiScale, -- 793
		safeUi = self.stageVp.safeUi, -- 794
		paused = p.paused -- 795
	} -- 795
	local i = 0 -- 799
	do -- 799
		i = 0 -- 800
		while i < #self.plugins do -- 800
			local pl = self.plugins[i + 1] -- 801
			if pl.update ~= nil then -- 801
				pl:update(ctx) -- 803
			end -- 803
			i = i + 1 -- 800
		end -- 800
	end -- 800
	self.roguelikeUi:update(ctx) -- 806
	if not p.paused then -- 806
		self.time = self.time + worldDt -- 809
		self.cam:update(worldDt, p, w, h) -- 810
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 811
		self.audio:setCameraRef( -- 812
			self.cam.x, -- 812
			w / math.max(0.25, self.cam.ppu) -- 812
		) -- 812
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 813
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 814
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 815
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 816
		if view.visualMode == "pixel" then -- 816
			self.sceneFx:update(worldDt, p, self.cam) -- 818
		end -- 818
		self.vfx:update( -- 820
			worldDt, -- 820
			themeOf(p.room.key).ambient -- 820
		) -- 820
		self.hud:update(safeDt, p) -- 821
		self.narrative:update( -- 822
			safeDt, -- 822
			p, -- 822
			ev, -- 822
			input.frameInteractPressed, -- 822
			self.audio -- 822
		) -- 822
	else -- 822
		self.cam:update(0, p, w, h) -- 824
	end -- 824
	self:clearAll() -- 827
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 829
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 830
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 831
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 832
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 833
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 835
	if use3D then -- 835
		local ____temp_12 -- 844
		if towerLive ~= nil then -- 844
			____temp_12 = towerLive.active -- 844
		else -- 844
			____temp_12 = false -- 844
		end -- 844
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 843
		local ____temp_13 -- 850
		if gateDbg ~= nil then -- 850
			____temp_13 = gateDbg.active -- 850
		else -- 850
			____temp_13 = false -- 850
		end -- 850
		local camCue = { -- 842
			tower = ____temp_14, -- 843
			gate = { -- 849
				active = ____temp_13, -- 850
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 851
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 852
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 853
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 854
			}, -- 854
			outside = { -- 856
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 857
				latchOpenT = 0 -- 858
			} -- 858
		} -- 858
		self.xiaoman3d:render( -- 861
			p, -- 861
			self.cam, -- 861
			self.actors, -- 861
			worldDt, -- 861
			w, -- 861
			h, -- 861
			self.stageVp, -- 861
			self.worldOverlayDraw, -- 861
			camCue -- 861
		) -- 861
	else -- 861
		self.xiaoman3d:hide() -- 863
		self.cam.projection = nil -- 864
		local backdropHandled = false -- 867
		do -- 867
			i = 0 -- 868
			while i < #self.plugins do -- 868
				local pl = self.plugins[i + 1] -- 869
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 869
					backdropHandled = true -- 871
				end -- 871
				i = i + 1 -- 868
			end -- 868
		end -- 868
		if not backdropHandled then -- 868
			self.stage:drawBackdrop( -- 875
				self.bgDraw, -- 875
				self.bgGlow, -- 875
				self.backdropArt, -- 875
				p, -- 875
				self.cam, -- 875
				self.time -- 875
			) -- 875
		end -- 875
		if view.visualMode == "pixel" then -- 875
			self.escortWorld:drawBackdropOverlay( -- 878
				self.bgDraw, -- 878
				self.bgGlow, -- 878
				self.backdropArt, -- 878
				p, -- 878
				self.cam, -- 878
				self.time, -- 878
				self.escortTowerDraw -- 878
			) -- 878
			self.sceneFx:drawBackdropFx( -- 879
				self.bgDraw, -- 879
				self.bgGlow, -- 879
				self.backdropArt, -- 879
				p, -- 879
				self.cam -- 879
			) -- 879
		end -- 879
		local worldHandled = false -- 883
		do -- 883
			i = 0 -- 884
			while i < #self.plugins do -- 884
				local pl = self.plugins[i + 1] -- 885
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 885
					worldHandled = true -- 887
				end -- 887
				i = i + 1 -- 884
			end -- 884
		end -- 884
		if not worldHandled then -- 884
			self.stage:drawPlayableWorld( -- 891
				self.groundDraw, -- 892
				self.fgGlow, -- 893
				self.worldArt, -- 894
				p, -- 895
				self.cam, -- 896
				self.time, -- 897
				self.occlusion, -- 898
				worldDt, -- 899
				self.groundArt, -- 900
				self.fgDraw, -- 901
				self.worldOverlayDraw -- 902
			) -- 902
		end -- 902
		local propsHandled = false -- 907
		do -- 907
			i = 0 -- 908
			while i < #self.plugins do -- 908
				local pl = self.plugins[i + 1] -- 909
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 909
					propsHandled = true -- 911
				end -- 911
				i = i + 1 -- 908
			end -- 908
		end -- 908
		if not propsHandled then -- 908
			self.props:drawAll( -- 915
				self.fgDraw, -- 915
				self.fgGlow, -- 915
				self.worldArt, -- 915
				p, -- 915
				self.cam, -- 915
				self.time, -- 915
				self.occlusion, -- 915
				worldDt, -- 915
				self.groundArt -- 915
			) -- 915
		end -- 915
		if view.visualMode == "pixel" then -- 915
			self.escortWorld:drawWorldSetpieces( -- 918
				self.fgDraw, -- 918
				self.fgGlow, -- 918
				self.worldArt, -- 918
				p, -- 918
				view, -- 918
				self.cam, -- 918
				self.time -- 918
			) -- 918
			self.sceneFx:drawWorldFx( -- 919
				self.fgDraw, -- 919
				self.fgGlow, -- 919
				self.worldArt, -- 919
				p, -- 919
				self.cam -- 919
			) -- 919
		end -- 919
		if view.visualMode ~= "museum" then -- 919
			local pose -- 924
			for ____, pl in ipairs(self.plugins) do -- 925
				if pl.drawPartyPose ~= nil then -- 925
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 927
					if pose ~= nil then -- 927
						break -- 928
					end -- 928
				end -- 928
			end -- 928
			self.actors:drawAll( -- 931
				self.worldOverlayDraw, -- 931
				self.fgGlow, -- 931
				self.worldArt, -- 931
				p, -- 931
				self.cam, -- 931
				pose -- 931
			) -- 931
		end -- 931
		do -- 931
			i = 0 -- 933
			while i < #self.plugins do -- 933
				local pl = self.plugins[i + 1] -- 934
				if pl.drawActorsOverlay ~= nil then -- 934
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 936
				end -- 936
				i = i + 1 -- 933
			end -- 933
		end -- 933
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 939
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 942
		if view.visualMode == "pixel" then -- 942
			self.stage:drawForegroundFraming( -- 946
				self.worldOverlayDraw, -- 946
				w, -- 946
				h, -- 946
				p, -- 946
				self.cam -- 946
			) -- 946
			self.escortWorld:drawForegroundFraming( -- 947
				self.worldOverlayDraw, -- 947
				self.fgGlow, -- 947
				self.worldArt, -- 947
				p, -- 947
				self.cam, -- 947
				self.time -- 947
			) -- 947
			self.sceneFx:drawForegroundWeather( -- 948
				self.fgGlow, -- 948
				p, -- 948
				self.cam, -- 948
				w, -- 948
				h -- 948
			) -- 948
		end -- 948
	end -- 948
	self.vfx:drawScreenVfx( -- 951
		self.fgGlow, -- 951
		w, -- 951
		h, -- 951
		p.room.key, -- 951
		not use3D and view.visualMode ~= "pixel" -- 951
	) -- 951
	local action = {type = "none"} -- 954
	if p.paused then -- 954
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 956
		action = self.menus:updateAndDrawPause( -- 960
			safeDt, -- 961
			input, -- 962
			self.uiDraw, -- 963
			self.uiInkDraw, -- 964
			self.uiArt, -- 965
			self.uiGlow, -- 966
			self.texts, -- 967
			uiW, -- 968
			uiH, -- 969
			uiScale, -- 970
			view.assistHintsEnabled, -- 971
			function() -- 972
				local next = self.contract:toggleAssistHints() -- 973
				input.settings.assistHints = next -- 974
				saveControlSettings(input.settings) -- 975
			end, -- 972
			self.stageVp.safeUi, -- 977
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 978
			view.roguelike.active, -- 979
			function() -- 980
				self.roguelikeUi:openLedger() -- 981
			end, -- 980
			canSaveCurrent, -- 983
			p.room.key == "tutorial" -- 984
		) -- 984
	else -- 984
		local cutsceneHandled = false -- 988
		do -- 988
			i = 0 -- 989
			while i < #self.plugins do -- 989
				local pl = self.plugins[i + 1] -- 990
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 990
					self.uiDraw, -- 992
					self.uiInkDraw, -- 992
					self.uiArt, -- 992
					self.uiGlow, -- 992
					ctx -- 992
				) then -- 992
					cutsceneHandled = true -- 993
				end -- 993
				i = i + 1 -- 989
			end -- 989
		end -- 989
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 997
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 998
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 999
		if not cutsceneHandled and not roguelikeModal then -- 999
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1001
			local ____useHudPtr_15 -- 1002
			if useHudPtr then -- 1002
				____useHudPtr_15 = input.uiInside -- 1002
			else -- 1002
				____useHudPtr_15 = input.inside -- 1002
			end -- 1002
			local hudPtrInside = ____useHudPtr_15 -- 1002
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
				hudPtrInside -- 1023
			) -- 1023
			if view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1023
				local wpAlpha = math.max( -- 1030
					0, -- 1030
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1030
				) -- 1030
				self.waypoints:draw( -- 1031
					safeDt, -- 1032
					self.uiDraw, -- 1033
					self.uiInkDraw, -- 1034
					self.uiArt, -- 1035
					self.uiGlow, -- 1036
					self.texts, -- 1037
					p, -- 1038
					self.cam, -- 1039
					guideState.waypoints, -- 1040
					uiW, -- 1041
					uiH, -- 1042
					uiScale, -- 1043
					input.inputMode, -- 1044
					self.stageVp.safeUi, -- 1045
					touchOverlayVisible, -- 1046
					self.hud:hasActiveWorldPrompt(), -- 1047
					wpAlpha -- 1048
				) -- 1048
			end -- 1048
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1051
			local savedBannerT = self.narrative.bannerT -- 1052
			if suppressBanner then -- 1052
				self.narrative.bannerT = 0 -- 1054
			end -- 1054
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1056
			self.narrative:draw( -- 1057
				self.uiDraw, -- 1058
				self.uiInkDraw, -- 1059
				self.uiGlow, -- 1060
				self.uiArt, -- 1061
				self.texts, -- 1062
				p, -- 1063
				uiW, -- 1064
				uiH, -- 1065
				view.assistHintsEnabled, -- 1066
				input.inputMode, -- 1067
				input.gamepadLayout, -- 1068
				self.stageVp.safeUi, -- 1069
				self.cam, -- 1070
				uiScale, -- 1071
				self.hud:getInteractPromptHit() ~= nil, -- 1072
				use3D, -- 1073
				hasRouteTrackTop, -- 1074
				guideState -- 1075
			) -- 1075
			if suppressBanner then -- 1075
				self.narrative.bannerT = savedBannerT -- 1078
			end -- 1078
		elseif cutsceneHandled then -- 1078
			if p.room.key == "prologue" and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1078
				self.waypoints:draw( -- 1083
					safeDt, -- 1084
					self.uiDraw, -- 1085
					self.uiInkDraw, -- 1086
					self.uiArt, -- 1087
					self.uiGlow, -- 1088
					self.texts, -- 1089
					p, -- 1090
					self.cam, -- 1091
					guideState.waypoints, -- 1092
					uiW, -- 1093
					uiH, -- 1094
					uiScale, -- 1095
					input.inputMode, -- 1096
					self.stageVp.safeUi, -- 1097
					touchOverlayVisible, -- 1098
					false, -- 1099
					0.96 -- 1100
				) -- 1100
				self.narrative:drawPrologueEscapeGuide( -- 1102
					self.uiDraw, -- 1103
					self.uiInkDraw, -- 1104
					self.uiGlow, -- 1105
					self.uiArt, -- 1106
					self.texts, -- 1107
					p, -- 1108
					uiW, -- 1109
					uiH, -- 1110
					input.inputMode, -- 1111
					input.gamepadLayout, -- 1112
					self.stageVp.safeUi, -- 1113
					guideState -- 1114
				) -- 1114
			end -- 1114
			self.narrative:drawCutsceneDialogue( -- 1118
				self.uiDraw, -- 1119
				self.uiInkDraw, -- 1120
				self.uiArt, -- 1121
				self.texts, -- 1122
				p, -- 1123
				uiW, -- 1124
				uiH, -- 1125
				self.stageVp.safeUi, -- 1126
				self.uiGlow -- 1127
			) -- 1127
		end -- 1127
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1131
		do -- 1131
			i = 0 -- 1132
			while i < #self.plugins do -- 1132
				local pl = self.plugins[i + 1] -- 1133
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1133
					self.uiDraw, -- 1135
					self.uiInkDraw, -- 1135
					self.uiArt, -- 1135
					self.uiGlow, -- 1135
					ctx -- 1135
				) then -- 1135
					suppressReticle = true -- 1136
				end -- 1136
				i = i + 1 -- 1132
			end -- 1132
		end -- 1132
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1132
			self.uiDraw, -- 1140
			self.uiInkDraw, -- 1140
			self.uiArt, -- 1140
			self.uiGlow, -- 1140
			ctx -- 1140
		) then -- 1140
			suppressReticle = true -- 1141
		end -- 1141
		local ____temp_19 = not suppressReticle -- 1143
		if ____temp_19 then -- 1143
			local ____temp_18 = p.room.key == "tutorial" -- 1143
			if ____temp_18 then -- 1143
				local ____opt_16 = p.tutorialGuide -- 1143
				____temp_18 = (____opt_16 and ____opt_16.completed) == true -- 1143
			end -- 1143
			____temp_19 = not ____temp_18 -- 1143
		end -- 1143
		if ____temp_19 then -- 1143
			self.hud:drawReticleOverlay( -- 1144
				self.uiInkDraw, -- 1145
				self.uiArt, -- 1146
				self.uiGlow, -- 1147
				p, -- 1148
				self.cam, -- 1149
				self.vfx, -- 1150
				self.narrative.letterbox, -- 1151
				uiScale, -- 1152
				input:isTouchMode() -- 1153
			) -- 1153
		end -- 1153
		if p.room.key == "tutorial" then -- 1153
			action = self:drawTutorialStageUi( -- 1159
				p, -- 1159
				input, -- 1159
				uiW, -- 1159
				uiH, -- 1159
				uiScale, -- 1159
				touchOverlayVisible -- 1159
			) -- 1159
		end -- 1159
		if view.isRehearsal then -- 1159
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1164
			drawSilkVeil( -- 1165
				self.uiDraw, -- 1165
				self.uiArt, -- 1165
				"rehearsal_tag_veil", -- 1165
				uiW * 0.5, -- 1165
				uiH - 22 - self.stageVp.safeUi.top, -- 1165
				168, -- 1165
				26, -- 1165
				PALETTE.inkWarm, -- 1165
				0.74, -- 1165
				8 -- 1165
			) -- 1165
			self.texts:put( -- 1166
				"xs", -- 1166
				badgeText, -- 1166
				uiW * 0.5, -- 1166
				uiH - 22 - self.stageVp.safeUi.top, -- 1166
				toColor(PALETTE.amberCore), -- 1166
				0.5, -- 1166
				0.5, -- 1166
				"Center", -- 1166
				1.2, -- 1166
				0.92, -- 1166
				0.08 -- 1166
			) -- 1166
		end -- 1166
	end -- 1166
	self:drawToast(uiW) -- 1170
	self:finishFrame() -- 1171
	return action -- 1172
end -- 721
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1176
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1184
	local ____useUiPtr_20 -- 1185
	if useUiPtr then -- 1185
		____useUiPtr_20 = input.uiInside -- 1185
	else -- 1185
		____useUiPtr_20 = input.inside -- 1185
	end -- 1185
	local ptrInside = ____useUiPtr_20 -- 1185
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1186
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1187
	local ____opt_21 = p.tutorialGuide -- 1187
	if (____opt_21 and ____opt_21.completed) == true then -- 1187
		local dlgW = math.min(580, uiW - 96) -- 1191
		local dlgH = 264 -- 1192
		local dlgX = (uiW - dlgW) * 0.5 -- 1193
		local dlgY = (uiH - dlgH) * 0.5 -- 1194
		local btnW = 204 -- 1195
		local btnH = 42 -- 1196
		local btnGap = 28 -- 1197
		local btnY = dlgY + 34 -- 1198
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1199
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1200
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1201
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1202
		if input.navLeft or input.navPrevTab then -- 1202
			self.tutorialDoneSel = 0 -- 1205
		elseif input.navRight or input.navNextTab then -- 1205
			self.tutorialDoneSel = 1 -- 1207
		elseif hit0 then -- 1207
			self.tutorialDoneSel = 0 -- 1209
		elseif hit1 then -- 1209
			self.tutorialDoneSel = 1 -- 1211
		end -- 1211
		self.uiDraw:drawRect( -- 1214
			Rect(0, 0, uiW, uiH), -- 1214
			Color(7, 10, 16, 178) -- 1214
		) -- 1214
		self.uiDraw:drawRect( -- 1215
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1215
			Color(14, 18, 28, 246) -- 1215
		) -- 1215
		drawFiligreeCorners( -- 1216
			self.uiInkDraw, -- 1216
			self.uiArt, -- 1216
			"tut_done_frame", -- 1216
			dlgX, -- 1216
			dlgY, -- 1216
			dlgW, -- 1216
			dlgH, -- 1216
			PALETTE.amberCore, -- 1216
			0.88, -- 1216
			28, -- 1216
			true, -- 1216
			5 -- 1216
		) -- 1216
		self.texts:put( -- 1217
			"lg", -- 1217
			"初演成器 · 准备启程", -- 1217
			uiW * 0.5, -- 1217
			dlgY + dlgH - 42, -- 1217
			toColor(PALETTE.textBright), -- 1217
			0.5, -- 1217
			0.5, -- 1217
			"Center", -- 1217
			3, -- 1217
			0.98, -- 1217
			0.1 -- 1217
		) -- 1217
		drawHairline( -- 1218
			self.uiInkDraw, -- 1218
			self.uiArt, -- 1218
			"tut_done_div", -- 1218
			uiW * 0.5, -- 1218
			dlgY + dlgH - 70, -- 1218
			dlgW - 88, -- 1218
			PALETTE.silkDim, -- 1218
			0.58, -- 1218
			true, -- 1218
			4 -- 1218
		) -- 1218
		self.texts:put( -- 1219
			"sm", -- 1219
			"已掌握三道纵深、掩体瞄射、推车安抚与潜行投瓶", -- 1219
			uiW * 0.5, -- 1219
			dlgY + dlgH - 106, -- 1219
			toColor(PALETTE.amberCore), -- 1219
			0.5, -- 1219
			0.5, -- 1219
			"Center", -- 1219
			0.8, -- 1219
			0.96, -- 1219
			0.08 -- 1219
		) -- 1219
		self.texts:put( -- 1220
			"xs", -- 1220
			"局内随时可按暂歇开关「游戏辅助」或翻阅 5 页图文指南（含 3×3 换弹盘演示）", -- 1220
			uiW * 0.5, -- 1220
			dlgY + dlgH - 134, -- 1220
			toColor(PALETTE.textMid), -- 1220
			0.5, -- 1220
			0.5, -- 1220
			"Center", -- 1220
			0.4, -- 1220
			0.9, -- 1220
			0.08 -- 1220
		) -- 1220
		local function drawBtn(box, label, selected, primary) -- 1222
			if selected and primary then -- 1222
				fillRadialGlow( -- 1224
					self.uiGlow, -- 1224
					box.x + box.width * 0.5, -- 1224
					box.y + box.height * 0.5, -- 1224
					box.width * 0.55, -- 1224
					28, -- 1224
					toColor(PALETTE.rouge, 54), -- 1224
					Color(182, 58, 56, 0), -- 1224
					12 -- 1224
				) -- 1224
			end -- 1224
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1226
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1229
			self.uiInkDraw:drawRect( -- 1230
				box, -- 1230
				fill, -- 1230
				selected and 1.3 or 0.9, -- 1230
				toColor(bd, selected and 238 or 145) -- 1230
			) -- 1230
			self.texts:put( -- 1231
				"sm", -- 1231
				label, -- 1231
				box.x + box.width * 0.5, -- 1231
				box.y + box.height * 0.5, -- 1231
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1231
				0.5, -- 1231
				0.5, -- 1231
				"Center", -- 1231
				1.4, -- 1231
				selected and 1 or 0.86, -- 1231
				0.08 -- 1231
			) -- 1231
		end -- 1222
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1233
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1234
		if input.navBack or input.uiRightPressed then -- 1234
			self:playMenuUiSound("back") -- 1237
			return {type = "toTitle"} -- 1238
		end -- 1238
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1238
			input.fire.pressed = false -- 1241
			input.uiPressed = false -- 1242
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1243
			self:playMenuUiSound(goStart and "start" or "back") -- 1244
			return {type = goStart and "start" or "toTitle"} -- 1245
		end -- 1245
		return {type = "none"} -- 1247
	end -- 1247
	local safe = self.stageVp.safeUi -- 1251
	local btnW = 78 -- 1252
	local btnH = 26 -- 1253
	local gap = 8 -- 1254
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1255
	local rightEdge = uiW - 32 - safe.right -- 1256
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1257
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1258
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1259
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1260
	self.uiDraw:drawRect( -- 1262
		resetBox, -- 1262
		Color(14, 18, 28, resetHover and 228 or 178), -- 1262
		0.9, -- 1262
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1262
	) -- 1262
	self.texts:put( -- 1263
		"xs", -- 1263
		"重练本节", -- 1263
		resetBox.x + btnW * 0.5, -- 1263
		topY, -- 1263
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1263
		0.5, -- 1263
		0.5, -- 1263
		"Center", -- 1263
		0.4, -- 1263
		0.94, -- 1263
		0.08 -- 1263
	) -- 1263
	self.uiDraw:drawRect( -- 1265
		skipBox, -- 1265
		Color(24, 18, 22, skipHover and 232 or 184), -- 1265
		0.9, -- 1265
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1265
	) -- 1265
	self.texts:put( -- 1266
		"xs", -- 1266
		"跳过本节", -- 1266
		skipBox.x + btnW * 0.5, -- 1266
		topY, -- 1266
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1266
		0.5, -- 1266
		0.5, -- 1266
		"Center", -- 1266
		0.4, -- 1266
		0.96, -- 1266
		0.08 -- 1266
	) -- 1266
	if clicked and resetHover then -- 1266
		input.fire.pressed = false -- 1269
		input.fire.held = false -- 1270
		input.uiPressed = false -- 1271
		self:playMenuUiSound("toggle") -- 1272
		return {type = "tutorialResetStep"} -- 1273
	end -- 1273
	if clicked and skipHover then -- 1273
		input.fire.pressed = false -- 1276
		input.fire.held = false -- 1277
		input.uiPressed = false -- 1278
		self:playMenuUiSound("confirm") -- 1279
		return {type = "tutorialSkipStep"} -- 1280
	end -- 1280
	return {type = "none"} -- 1282
end -- 1176
return ____exports -- 1176