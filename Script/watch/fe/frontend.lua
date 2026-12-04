-- [ts]: frontend.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local BlendFunc = ____Dora.BlendFunc -- 12
local DrawNode = ____Dora.DrawNode -- 12
local Node = ____Dora.Node -- 12
local Rect = ____Dora.Rect -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____controls_config = require("Script.watch.controls_config") -- 15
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
local ____menus = require("Script.watch.fe.ui.menus") -- 37
local MenuRenderer = ____menus.MenuRenderer -- 37
local ____theme = require("Script.watch.fe.theme") -- 38
local PALETTE = ____theme.PALETTE -- 38
local drawSilkVeil = ____theme.drawSilkVeil -- 38
local themeOf = ____theme.themeOf -- 38
local toColor = ____theme.toColor -- 38
local visualTextWidth = ____theme.visualTextWidth -- 38
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit") -- 39
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin -- 39
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 40
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin -- 40
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d") -- 41
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene -- 41
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 42
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 42
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 43
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 43
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 44
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 44
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 45
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 45
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 46
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 46
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 47
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 47
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 48
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 48
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 49
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 49
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 50
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 50
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 51
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 51
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 51
____exports.WatchFrontend = __TS__Class() -- 53
local WatchFrontend = ____exports.WatchFrontend -- 53
WatchFrontend.name = "WatchFrontend" -- 53
function WatchFrontend.prototype.____constructor(self, parent) -- 104
	self.occlusion = __TS__New(DepthOcclusion) -- 54
	self.cam = __TS__New(CameraDirector) -- 78
	self.adapter = __TS__New(PlayAdapter) -- 79
	self.contract = __TS__New( -- 80
		DualRouteContract, -- 80
		function(p) return self:canPickStoryTalent(p) end -- 80
	) -- 80
	self.audio = __TS__New(AudioDirector) -- 81
	self.soundscape = __TS__New(SoundscapeDirector) -- 82
	self.stage = __TS__New(StageRenderer) -- 83
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 84
	self.props = __TS__New(PropsRenderer) -- 85
	self.actors = __TS__New(ActorsRenderer) -- 86
	self.sceneFx = __TS__New(SceneFxSystem) -- 87
	self.vfx = __TS__New(VfxSystem) -- 88
	self.hud = __TS__New(HudRenderer) -- 89
	self.narrative = __TS__New(NarrativeRenderer) -- 90
	self.menus = __TS__New(MenuRenderer) -- 91
	self.plugins = {} -- 94
	self.screen = "title" -- 97
	self.time = 0 -- 98
	self.stageVp = computeStageViewport(1280, 720) -- 100
	self.toastText = "" -- 101
	self.toastTimer = 0 -- 102
	self.layerRoot = Node() -- 105
	self.layerRoot.order = 5 -- 106
	self.layerRoot:addTo(parent) -- 107
	self.stageMatte = DrawNode() -- 108
	self.stageMatte.order = 50 -- 109
	self.stageMatte:addTo(parent) -- 110
	ensureSecondHalfAssetsRegistered() -- 111
	ensureDarkPixelAssetsRegistered() -- 112
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 113
	self.audio:attachHost(self.layerRoot) -- 115
	self.menus.onUiSound = function(____, kind) -- 116
		self:playMenuUiSound(kind) -- 117
	end -- 116
	self.menus.onAudioSettingsChanged = function(____, inp) -- 119
		self.audio:applyUserVolumes(inp.settings) -- 120
	end -- 119
	self.menus.onAssistSettingsChanged = function(____, inp) -- 122
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 123
	end -- 122
	local additive = BlendFunc("SrcAlpha", "One") -- 126
	self.bgDraw = DrawNode() -- 128
	self.bgDraw.order = 10 -- 129
	self.bgDraw:addTo(self.layerRoot) -- 130
	self.escortTowerDraw = DrawNode() -- 133
	self.escortTowerDraw.order = 13 -- 134
	self.escortTowerDraw:addTo(self.layerRoot) -- 135
	self.bgGlow = DrawNode() -- 137
	self.bgGlow.order = 15 -- 138
	self.bgGlow.blendFunc = additive -- 139
	self.bgGlow:addTo(self.layerRoot) -- 140
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 142
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 143
	self.groundDraw = DrawNode() -- 145
	self.groundDraw.order = 20 -- 146
	self.groundDraw:addTo(self.layerRoot) -- 147
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 148
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 149
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 150
	self.worldOverlayDraw = DrawNode() -- 151
	self.worldOverlayDraw.order = 33 -- 152
	self.worldOverlayDraw:addTo(self.layerRoot) -- 153
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 154
	self.fgDraw = DrawNode() -- 156
	self.fgDraw.order = 30 -- 157
	self.fgDraw:addTo(self.layerRoot) -- 158
	self.fgGlow = DrawNode() -- 160
	self.fgGlow.order = 35 -- 161
	self.fgGlow.blendFunc = additive -- 162
	self.fgGlow:addTo(self.layerRoot) -- 163
	self.uiLayer = Node() -- 165
	self.uiLayer.order = 40 -- 166
	self.uiLayer:addTo(self.layerRoot) -- 167
	self.uiDraw = DrawNode() -- 169
	self.uiDraw.order = 0 -- 170
	self.uiDraw:addTo(self.uiLayer) -- 171
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 173
	self.uiInkDraw = DrawNode() -- 175
	self.uiInkDraw.order = 4 -- 176
	self.uiInkDraw:addTo(self.uiLayer) -- 177
	self.uiGlow = DrawNode() -- 179
	self.uiGlow.order = 6 -- 180
	self.uiGlow.blendFunc = additive -- 181
	self.uiGlow:addTo(self.uiLayer) -- 182
	self.uiMask = DrawNode() -- 184
	self.uiMask.order = 8 -- 185
	self.uiMask:addTo(self.uiLayer) -- 186
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 188
	self.roguelikeUi = __TS__New( -- 192
		RoguelikeUiPlugin, -- 192
		self.contract, -- 193
		function() return self.hud.talentSelected end, -- 194
		function(idx) -- 195
			self.hud.talentSelected = idx -- 196
		end -- 195
	) -- 195
	self.hud.roguelikeUiHandled = true -- 199
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 200
		w, -- 201
		h, -- 201
		count, -- 201
		touchMode, -- 201
		safeTop -- 201
	) end -- 200
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 215
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 216
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 217
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 218
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 219
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 220
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 221
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 222
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 223
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 224
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 225
end -- 104
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 229
	local i = 0 -- 230
	do -- 230
		i = 0 -- 231
		while i < #self.plugins do -- 231
			if self.plugins[i + 1].id == plugin.id then -- 232
				self.plugins[i + 1] = plugin -- 233
				self:syncRuntimeHooks() -- 234
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 235
					plugin:onBindPlay( -- 236
						self.boundPlay, -- 236
						self.contract:peekSnapshot(self.boundPlay) -- 236
					) -- 236
				end -- 236
				return -- 238
			end -- 238
			i = i + 1 -- 231
		end -- 231
	end -- 231
	local ____self_plugins_0 = self.plugins -- 241
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 241
	self:syncRuntimeHooks() -- 242
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 243
		plugin:onBindPlay( -- 244
			self.boundPlay, -- 244
			self.contract:peekSnapshot(self.boundPlay) -- 244
		) -- 244
	end -- 244
end -- 229
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 249
	local w = 0 -- 250
	local i = 0 -- 251
	do -- 251
		i = 0 -- 252
		while i < #self.plugins do -- 252
			if self.plugins[i + 1].id ~= id then -- 253
				self.plugins[w + 1] = self.plugins[i + 1] -- 254
				w = w + 1 -- 255
			end -- 255
			i = i + 1 -- 252
		end -- 252
	end -- 252
	__TS__ArraySetLength(self.plugins, w) -- 258
	self:syncRuntimeHooks() -- 259
end -- 249
function WatchFrontend.prototype.getPlugin(self, id) -- 263
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 264
		return self.roguelikeUi -- 265
	end -- 265
	local i = 0 -- 267
	do -- 267
		i = 0 -- 268
		while i < #self.plugins do -- 268
			if self.plugins[i + 1].id == id then -- 269
				return self.plugins[i + 1] -- 270
			end -- 270
			i = i + 1 -- 268
		end -- 268
	end -- 268
	return nil -- 273
end -- 263
function WatchFrontend.prototype.getPlugins(self) -- 276
	return self.plugins -- 277
end -- 276
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 281
	local pl = self:getPlugin("fe-02-reload-wheel") -- 282
	if pl == nil or pl.getState == nil then -- 283
		return nil -- 284
	end -- 284
	local st = pl:getState() -- 286
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 287
end -- 281
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 290
	local pl = self:getPlugin("fe-02-craft-bench") -- 291
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 292
end -- 290
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 295
	local pl = self:getPlugin("fe-02-craft-bench") -- 296
	local ____temp_1 -- 297
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 297
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 297
	else -- 297
		____temp_1 = false -- 297
	end -- 297
	return ____temp_1 -- 297
end -- 295
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 300
	local pl = self:getPlugin("fe-02-craft-bench") -- 301
	local ____temp_2 -- 302
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 302
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 302
	else -- 302
		____temp_2 = false -- 302
	end -- 302
	return ____temp_2 -- 302
end -- 300
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 310
	local g = _G -- 311
	local ____temp_3 -- 312
	if g.package ~= nil then -- 312
		____temp_3 = g.package.loaded -- 312
	else -- 312
		____temp_3 = nil -- 312
	end -- 312
	local loaded = ____temp_3 -- 312
	if loaded == nil then -- 313
		return -- 314
	end -- 314
	local rawFe = loaded["watch.fe"] -- 316
	if rawFe ~= nil and type(rawFe) == "table" then -- 317
		local watchFe = rawFe -- 318
		if watchFe.contract ~= self.contract then -- 319
			watchFe.contract = self.contract -- 320
			watchFe.audio = self.audio -- 321
			watchFe.soundscape = self.soundscape -- 322
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 323
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 324
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 325
		end -- 325
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 327
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 328
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 329
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 330
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 331
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 332
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 333
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 334
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 335
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 336
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 337
		watchFe.roguelikeUi = self.roguelikeUi -- 338
	end -- 338
end -- 310
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 342
	local scale = math.max( -- 343
		0.25, -- 343
		math.min(w / 1280, h / 720) -- 343
	) -- 343
	self.uiLayer.scaleX = scale -- 344
	self.uiLayer.scaleY = scale -- 345
	return scale -- 346
end -- 342
function WatchFrontend.prototype.setVisible(self, v) -- 350
	self.layerRoot.visible = v -- 351
	self.stageMatte.visible = v -- 352
	if not v then -- 353
		self.xiaoman3d:hide() -- 354
		self.cam.projection = nil -- 355
		self.texts:hideAll() -- 356
	end -- 356
end -- 350
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 361
	self:syncRuntimeHooks() -- 362
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 363
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 364
	self.boundPlay = p -- 365
	p.useEscortDeathSummary = true -- 366
	p:openTalentDraft() -- 367
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 368
	self.xiaoman3d:hide() -- 369
	self.cam.projection = nil -- 370
	self.cam:snap(p, w, h) -- 371
	self.adapter:reset(p) -- 372
	self.contract:resetForRoom(p) -- 373
	self.audio:stopRoomTransient() -- 374
	self.soundscape:resetForRoom(p) -- 375
	self.actors:reset(p) -- 376
	self.sceneFx:reset(p.room.key) -- 377
	self.occlusion:reset() -- 378
	self.vfx:reset() -- 379
	self.hud:reset(p) -- 380
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 381
	local initView = self.contract:peekSnapshot(p) -- 383
	if #self.plugins > 0 then -- 384
		local i = 0 -- 385
		do -- 385
			i = 0 -- 386
			while i < #self.plugins do -- 386
				local pl = self.plugins[i + 1] -- 387
				if pl.onBindPlay ~= nil then -- 388
					pl:onBindPlay(p, initView) -- 389
				end -- 389
				i = i + 1 -- 386
			end -- 386
		end -- 386
	end -- 386
	self.roguelikeUi:onBindPlay(p, initView) -- 393
end -- 361
function WatchFrontend.prototype.clearAll(self) -- 396
	self.bgDraw:clear() -- 397
	self.escortTowerDraw:clear() -- 398
	self.bgGlow:clear() -- 399
	self.groundDraw:clear() -- 400
	self.fgDraw:clear() -- 401
	self.worldOverlayDraw:clear() -- 402
	self.fgGlow:clear() -- 403
	self.uiDraw:clear() -- 404
	self.uiInkDraw:clear() -- 405
	self.uiGlow:clear() -- 406
	self.uiMask:clear() -- 407
	self.backdropArt:beginFrame() -- 408
	self.groundArt:beginFrame() -- 409
	self.dioramaBg:beginFrame() -- 410
	self.dioramaWorld:beginFrame() -- 411
	self.dioramaFg:beginFrame() -- 412
	self.worldArt:beginFrame() -- 413
	self.uiArt:beginFrame() -- 414
	self.texts:beginFrame() -- 415
end -- 396
function WatchFrontend.prototype.finishFrame(self) -- 418
	self.backdropArt:endFrame() -- 419
	self.groundArt:endFrame() -- 420
	self.dioramaBg:endFrame() -- 421
	self.dioramaWorld:endFrame() -- 422
	self.dioramaFg:endFrame() -- 423
	self.worldArt:endFrame() -- 424
	self.uiArt:endFrame() -- 425
	self.texts:endFrame() -- 426
end -- 418
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 430
	self.stageVp = vp -- 431
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 432
	self:drawStageMatte(vp) -- 433
end -- 430
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 437
	self.stageMatte:clear() -- 438
	if vp.isPortrait then -- 439
		return -- 440
	end -- 440
	local sx = vp.stageX -- 442
	local sy = vp.stageY -- 443
	local sw = vp.stageW -- 444
	local sh = vp.stageH -- 445
	local rightX = sx + sw -- 446
	local topY = sy + sh -- 447
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 448
		return -- 449
	end -- 449
	local ink = toColor(PALETTE.inkVoid, 255) -- 451
	local line = toColor(PALETTE.silkDim, 92) -- 452
	if sx > 0 then -- 453
		self.stageMatte:drawRect( -- 454
			Rect(0, 0, sx, vp.fullH), -- 454
			ink -- 454
		) -- 454
	end -- 454
	if rightX < vp.fullW then -- 456
		self.stageMatte:drawRect( -- 457
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 457
			ink -- 457
		) -- 457
	end -- 457
	if sy > 0 then -- 459
		self.stageMatte:drawRect( -- 460
			Rect(sx, 0, sw, sy), -- 460
			ink -- 460
		) -- 460
	end -- 460
	if topY < vp.fullH then -- 462
		self.stageMatte:drawRect( -- 463
			Rect(sx, topY, sw, vp.fullH - topY), -- 463
			ink -- 463
		) -- 463
	end -- 463
	if sx > 0 or rightX < vp.fullW then -- 465
		self.stageMatte:drawSegment( -- 466
			Vec2(sx, sy), -- 466
			Vec2(sx, topY), -- 466
			1, -- 466
			line -- 466
		) -- 466
		self.stageMatte:drawSegment( -- 467
			Vec2(rightX, sy), -- 467
			Vec2(rightX, topY), -- 467
			1, -- 467
			line -- 467
		) -- 467
	end -- 467
	if sy > 0 or topY < vp.fullH then -- 469
		self.stageMatte:drawSegment( -- 470
			Vec2(sx, sy), -- 470
			Vec2(rightX, sy), -- 470
			1, -- 470
			line -- 470
		) -- 470
		self.stageMatte:drawSegment( -- 471
			Vec2(sx, topY), -- 471
			Vec2(rightX, topY), -- 471
			1, -- 471
			line -- 471
		) -- 471
	end -- 471
end -- 437
function WatchFrontend.prototype.showToast(self, text, duration) -- 476
	if duration == nil then -- 476
		duration = 1.8 -- 476
	end -- 476
	self.toastText = text -- 477
	self.toastTimer = duration -- 478
end -- 476
function WatchFrontend.prototype.getToastText(self) -- 481
	return self.toastTimer > 0 and self.toastText or "" -- 482
end -- 481
function WatchFrontend.prototype.drawToast(self, uiW) -- 485
	if self.toastTimer <= 0 or self.toastText == "" then -- 486
		return -- 487
	end -- 487
	local alpha = math.min(1, self.toastTimer * 2.4) -- 489
	local cx = uiW * 0.5 -- 490
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 491
	local veilW = math.max( -- 492
		340, -- 492
		math.min( -- 492
			uiW - 80, -- 492
			visualTextWidth(self.toastText, 18) + 84 -- 492
		) -- 492
	) -- 492
	drawSilkVeil( -- 493
		self.uiDraw, -- 493
		self.uiArt, -- 493
		"fe_toast_veil", -- 493
		cx, -- 493
		cy, -- 493
		veilW, -- 493
		40, -- 493
		PALETTE.inkWarm, -- 493
		0.88 * alpha, -- 493
		9 -- 493
	) -- 493
	self.texts:put( -- 494
		"sm", -- 494
		self.toastText, -- 494
		cx, -- 494
		cy, -- 494
		toColor(PALETTE.amberCore), -- 494
		0.5, -- 494
		0.5, -- 494
		"Center", -- 494
		1.4, -- 494
		0.96 * alpha, -- 494
		0.08 -- 494
	) -- 494
end -- 485
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 498
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 499
		return false -- 501
	end -- 501
	local useUiPtr = input.uiInside or input.uiPressed -- 503
	local ____useUiPtr_4 -- 504
	if useUiPtr then -- 504
		____useUiPtr_4 = input.uiInside -- 504
	else -- 504
		____useUiPtr_4 = input.inside -- 504
	end -- 504
	local inside = ____useUiPtr_4 -- 504
	local ____useUiPtr_5 -- 505
	if useUiPtr then -- 505
		____useUiPtr_5 = input.uiPressed -- 505
	else -- 505
		____useUiPtr_5 = input.fire.pressed -- 505
	end -- 505
	local pressed = ____useUiPtr_5 -- 505
	if not inside or not pressed then -- 506
		return false -- 507
	end -- 507
	local uiScale = math.max( -- 509
		0.25, -- 509
		math.min(w / 1280, h / 720) -- 509
	) -- 509
	local rawX = useUiPtr and input.uiX or input.mx -- 510
	local rawY = useUiPtr and input.uiY or input.my -- 511
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 512
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 513
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 514
	return rect.width > 0 and rect:containsPoint(pointer) -- 515
end -- 498
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 519
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 520
		return "none" -- 522
	end -- 522
	local hit = self.hud:getInteractPromptHit() -- 524
	if hit == nil then -- 525
		return "none" -- 526
	end -- 526
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 528
	local ____useUiPtr_6 -- 529
	if useUiPtr then -- 529
		____useUiPtr_6 = input.uiInside -- 529
	else -- 529
		____useUiPtr_6 = input.inside -- 529
	end -- 529
	local inside = ____useUiPtr_6 -- 529
	local ____useUiPtr_7 -- 530
	if useUiPtr then -- 530
		____useUiPtr_7 = input.uiPressed -- 530
	else -- 530
		____useUiPtr_7 = input.fire.pressed -- 530
	end -- 530
	local pressed = ____useUiPtr_7 -- 530
	local ____useUiPtr_8 -- 531
	if useUiPtr then -- 531
		____useUiPtr_8 = input.uiHeld -- 531
	else -- 531
		____useUiPtr_8 = input.fire.held -- 531
	end -- 531
	local held = ____useUiPtr_8 -- 531
	if not inside then -- 532
		return "none" -- 533
	end -- 533
	if hit.mode == "tap" and not pressed then -- 535
		return "none" -- 536
	end -- 536
	if hit.mode == "hold" and not held and not pressed then -- 538
		return "none" -- 539
	end -- 539
	local uiScale = math.max( -- 541
		0.25, -- 541
		math.min(w / 1280, h / 720) -- 541
	) -- 541
	local rawX = useUiPtr and input.uiX or input.mx -- 542
	local rawY = useUiPtr and input.uiY or input.my -- 543
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 544
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 545
end -- 519
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 548
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 549
end -- 548
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 553
	local offers = p:getStoryTalentOffers() -- 554
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 555
		return {} -- 556
	end -- 556
	local uiScale = math.max( -- 558
		0.25, -- 558
		math.min(w / 1280, h / 720) -- 558
	) -- 558
	return self.hud:talentCardRects( -- 559
		w / uiScale, -- 559
		h / uiScale, -- 559
		#offers, -- 559
		touchMode, -- 559
		self.stageVp.safeUi.top -- 559
	) -- 559
end -- 553
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 563
	if not p.escortFailed then -- 564
		return nil -- 565
	end -- 565
	local uiScale = math.max( -- 567
		0.25, -- 567
		math.min(w / 1280, h / 720) -- 567
	) -- 567
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 568
end -- 563
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 572
	if not p.escortFailed then -- 573
		return "" -- 574
	end -- 574
	if input.inputMode == "gamepad" and not input.uiPressed then -- 576
		return "" -- 577
	end -- 577
	local useUiPtr = input.uiInside or input.uiPressed -- 579
	local ____useUiPtr_9 -- 580
	if useUiPtr then -- 580
		____useUiPtr_9 = input.uiInside -- 580
	else -- 580
		____useUiPtr_9 = input.inside -- 580
	end -- 580
	local inside = ____useUiPtr_9 -- 580
	if not inside then -- 581
		return "" -- 582
	end -- 582
	local uiScale = math.max( -- 584
		0.25, -- 584
		math.min(w / 1280, h / 720) -- 584
	) -- 584
	local rawX = useUiPtr and input.uiX or input.mx -- 585
	local rawY = useUiPtr and input.uiY or input.my -- 586
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 587
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 588
	if btns.retry:containsPoint(pointer) then -- 589
		self.roguelikeUi.deathSelected = 0 -- 590
		return "retry" -- 591
	end -- 591
	if btns.title:containsPoint(pointer) then -- 593
		self.roguelikeUi.deathSelected = 1 -- 594
		return "title" -- 595
	end -- 595
	return "" -- 597
end -- 572
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 600
	if kind == "hover" then -- 601
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 602
	elseif kind == "confirm" then -- 603
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 604
	elseif kind == "back" then -- 605
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 606
	elseif kind == "start" then -- 607
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 608
	elseif kind == "pauseOpen" then -- 609
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 610
	elseif kind == "pauseClose" then -- 611
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 612
	elseif kind == "toggle" then -- 613
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 614
	end -- 614
end -- 600
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 619
	self:syncRuntimeHooks() -- 620
	local safeDt = math.min( -- 621
		0.05, -- 621
		math.max(0, dt) -- 621
	) -- 621
	self.time = self.time + safeDt -- 622
	if self.toastTimer > 0 then -- 623
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 624
	end -- 624
	if self.screen == "title" and self.boundPlay ~= nil then -- 626
		self.audio:stopRoomTransient() -- 627
		self.boundPlay = nil -- 628
	end -- 628
	self.audio:update(safeDt) -- 630
	self.xiaoman3d:hide() -- 631
	self.cam.projection = nil -- 632
	self.soundscape:updateMenu(self.screen, self.audio) -- 633
	self:setVisible(true) -- 634
	self:clearAll() -- 635
	local uiScale = self:resizeInterface(w, h) -- 636
	local act = self.menus:updateAndDrawScreen( -- 637
		dt, -- 638
		self.screen, -- 639
		input, -- 640
		self.stage, -- 641
		self.bgDraw, -- 642
		self.bgGlow, -- 643
		self.backdropArt, -- 644
		self.uiArt, -- 645
		self.uiDraw, -- 646
		self.uiInkDraw, -- 647
		self.uiGlow, -- 648
		self.texts, -- 649
		w, -- 650
		h, -- 651
		uiScale, -- 652
		self.stageVp.safeUi -- 653
	) -- 653
	if self.screen == "title" then -- 655
		self.sceneFx:drawTitleAtmosphere( -- 656
			self.bgGlow, -- 656
			self.fgGlow, -- 656
			self.backdropArt, -- 656
			self.worldArt, -- 656
			w, -- 656
			h, -- 656
			self.time -- 656
		) -- 656
	end -- 656
	self:drawToast(w / uiScale) -- 658
	self:finishFrame() -- 659
	return act -- 660
end -- 619
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 664
	local offers = p:getStoryTalentOffers() -- 665
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 666
		return false -- 667
	end -- 667
	if input.inputMode == "gamepad" and not input.uiPressed then -- 669
		return false -- 670
	end -- 670
	local useUiPtr = input.uiInside or input.uiPressed -- 672
	local ____useUiPtr_10 -- 673
	if useUiPtr then -- 673
		____useUiPtr_10 = input.uiInside -- 673
	else -- 673
		____useUiPtr_10 = input.inside -- 673
	end -- 673
	local inside = ____useUiPtr_10 -- 673
	if not inside then -- 674
		return false -- 675
	end -- 675
	local uiScale = math.max( -- 677
		0.25, -- 677
		math.min(w / 1280, h / 720) -- 677
	) -- 677
	local uiW = w / uiScale -- 678
	local uiH = h / uiScale -- 679
	local rawX = useUiPtr and input.uiX or input.mx -- 680
	local rawY = useUiPtr and input.uiY or input.my -- 681
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 682
	local boxes = self.hud:talentCardRects( -- 683
		uiW, -- 683
		uiH, -- 683
		#offers, -- 683
		input:isTouchMode(), -- 683
		self.stageVp.safeUi.top -- 683
	) -- 683
	local i = 0 -- 684
	do -- 684
		i = 0 -- 685
		while i < #boxes do -- 685
			if boxes[i + 1]:containsPoint(pointer) then -- 686
				return p:chooseTalent(i) -- 687
			end -- 687
			i = i + 1 -- 685
		end -- 685
	end -- 685
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 691
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 692
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 693
end -- 664
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 698
	self:syncRuntimeHooks() -- 699
	self:setVisible(true) -- 700
	if self.boundPlay ~= p then -- 701
		self:bindPlay(p, w, h) -- 702
	end -- 702
	local safeDt = math.min( -- 704
		0.05, -- 704
		math.max(0.001, dt) -- 704
	) -- 704
	if self.toastTimer > 0 then -- 705
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 706
	end -- 706
	self.audio:setPaused(p.paused) -- 708
	self.audio:setCameraRef( -- 709
		self.cam.x, -- 709
		w / math.max(0.25, self.cam.ppu) -- 709
	) -- 709
	self.audio:update(safeDt) -- 710
	local ev -- 712
	local worldDt = 0 -- 713
	local uiDt = 0 -- 714
	if not p.paused then -- 716
		ev = self.adapter:sample(p) -- 718
		local ____ev_shotFired_11 -- 719
		if ev.shotFired then -- 719
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 719
		else -- 719
			____ev_shotFired_11 = nil -- 719
		end -- 719
		local shotMuzzle = ____ev_shotFired_11 -- 719
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 720
		self.audio:ingestEvents(ev, p) -- 721
		if ev.playerHit then -- 722
			input:vibrate(0.036) -- 723
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 724
			input:vibrate(0.024) -- 725
		elseif ev.coverDeflect then -- 726
			input:vibrate(0.018) -- 727
		elseif ev.knockPulse then -- 728
			input:vibrate(0.014) -- 729
		end -- 729
	else -- 729
		ev = self.adapter:emptyFrame(p) -- 733
		self.narrative.wipeT = 0 -- 734
	end -- 734
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 737
	if not p.paused then -- 738
		local clampedScale = math.max( -- 739
			0, -- 739
			math.min(2, view.timeScale) -- 739
		) -- 739
		uiDt = safeDt -- 740
		worldDt = safeDt * clampedScale -- 741
	end -- 741
	local uiScale = self:resizeInterface(w, h) -- 744
	local uiW = w / uiScale -- 745
	local uiH = h / uiScale -- 746
	local ctx = { -- 748
		p = p, -- 749
		view = view, -- 750
		events = ev, -- 751
		input = input, -- 752
		cam = self.cam, -- 753
		audio = self.audio, -- 754
		assets = self.worldArt, -- 755
		backdropArt = self.backdropArt, -- 756
		worldArt = self.worldArt, -- 757
		uiArt = self.uiArt, -- 758
		uiMask = self.uiMask, -- 759
		dioramaBg = self.dioramaBg, -- 760
		dioramaWorld = self.dioramaWorld, -- 761
		dioramaFg = self.dioramaFg, -- 762
		texts = self.texts, -- 763
		worldDt = worldDt, -- 764
		uiDt = uiDt, -- 765
		w = w, -- 766
		h = h, -- 767
		uiW = uiW, -- 768
		uiH = uiH, -- 769
		uiScale = uiScale, -- 770
		safeUi = self.stageVp.safeUi, -- 771
		paused = p.paused -- 772
	} -- 772
	local i = 0 -- 776
	do -- 776
		i = 0 -- 777
		while i < #self.plugins do -- 777
			local pl = self.plugins[i + 1] -- 778
			if pl.update ~= nil then -- 779
				pl:update(ctx) -- 780
			end -- 780
			i = i + 1 -- 777
		end -- 777
	end -- 777
	self.roguelikeUi:update(ctx) -- 783
	if not p.paused then -- 785
		self.time = self.time + worldDt -- 786
		self.cam:update(worldDt, p, w, h) -- 787
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 788
		self.audio:setCameraRef( -- 789
			self.cam.x, -- 789
			w / math.max(0.25, self.cam.ppu) -- 789
		) -- 789
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 790
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 791
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 792
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 793
		if view.visualMode == "pixel" then -- 794
			self.sceneFx:update(worldDt, p, self.cam) -- 795
		end -- 795
		self.vfx:update( -- 797
			worldDt, -- 797
			themeOf(p.room.key).ambient -- 797
		) -- 797
		self.hud:update(safeDt, p) -- 798
		self.narrative:update( -- 799
			safeDt, -- 799
			p, -- 799
			ev, -- 799
			input.frameInteractPressed, -- 799
			self.audio -- 799
		) -- 799
	else -- 799
		self.cam:update(0, p, w, h) -- 801
	end -- 801
	self:clearAll() -- 804
	local use3D = self.xiaoman3d:supports(p, view.visualMode) -- 806
	if use3D then -- 807
		self.xiaoman3d:render( -- 808
			p, -- 808
			self.cam, -- 808
			self.actors, -- 808
			worldDt, -- 808
			w, -- 808
			h, -- 808
			self.stageVp, -- 808
			self.worldOverlayDraw -- 808
		) -- 808
	else -- 808
		self.xiaoman3d:hide() -- 810
		self.cam.projection = nil -- 811
		local backdropHandled = false -- 814
		do -- 814
			i = 0 -- 815
			while i < #self.plugins do -- 815
				local pl = self.plugins[i + 1] -- 816
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 817
					backdropHandled = true -- 818
				end -- 818
				i = i + 1 -- 815
			end -- 815
		end -- 815
		if not backdropHandled then -- 821
			self.stage:drawBackdrop( -- 822
				self.bgDraw, -- 822
				self.bgGlow, -- 822
				self.backdropArt, -- 822
				p, -- 822
				self.cam, -- 822
				self.time -- 822
			) -- 822
		end -- 822
		if view.visualMode == "pixel" then -- 824
			self.escortWorld:drawBackdropOverlay( -- 825
				self.bgDraw, -- 825
				self.bgGlow, -- 825
				self.backdropArt, -- 825
				p, -- 825
				self.cam, -- 825
				self.time, -- 825
				self.escortTowerDraw -- 825
			) -- 825
			self.sceneFx:drawBackdropFx( -- 826
				self.bgDraw, -- 826
				self.bgGlow, -- 826
				self.backdropArt, -- 826
				p, -- 826
				self.cam -- 826
			) -- 826
		end -- 826
		local worldHandled = false -- 830
		do -- 830
			i = 0 -- 831
			while i < #self.plugins do -- 831
				local pl = self.plugins[i + 1] -- 832
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 833
					worldHandled = true -- 834
				end -- 834
				i = i + 1 -- 831
			end -- 831
		end -- 831
		if not worldHandled then -- 837
			self.stage:drawPlayableWorld( -- 838
				self.groundDraw, -- 839
				self.fgGlow, -- 840
				self.worldArt, -- 841
				p, -- 842
				self.cam, -- 843
				self.time, -- 844
				self.occlusion, -- 845
				worldDt, -- 846
				self.groundArt, -- 847
				self.fgDraw, -- 848
				self.worldOverlayDraw -- 849
			) -- 849
		end -- 849
		local propsHandled = false -- 854
		do -- 854
			i = 0 -- 855
			while i < #self.plugins do -- 855
				local pl = self.plugins[i + 1] -- 856
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 857
					propsHandled = true -- 858
				end -- 858
				i = i + 1 -- 855
			end -- 855
		end -- 855
		if not propsHandled then -- 861
			self.props:drawAll( -- 862
				self.fgDraw, -- 862
				self.fgGlow, -- 862
				self.worldArt, -- 862
				p, -- 862
				self.cam, -- 862
				self.time, -- 862
				self.occlusion, -- 862
				worldDt, -- 862
				self.groundArt -- 862
			) -- 862
		end -- 862
		if view.visualMode == "pixel" then -- 864
			self.escortWorld:drawWorldSetpieces( -- 865
				self.fgDraw, -- 865
				self.fgGlow, -- 865
				self.worldArt, -- 865
				p, -- 865
				view, -- 865
				self.cam, -- 865
				self.time -- 865
			) -- 865
			self.sceneFx:drawWorldFx( -- 866
				self.fgDraw, -- 866
				self.fgGlow, -- 866
				self.worldArt, -- 866
				p, -- 866
				self.cam -- 866
			) -- 866
		end -- 866
		if view.visualMode ~= "museum" then -- 870
			local pose -- 871
			for ____, pl in ipairs(self.plugins) do -- 872
				if pl.drawPartyPose ~= nil then -- 873
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 874
					if pose ~= nil then -- 875
						break -- 875
					end -- 875
				end -- 875
			end -- 875
			self.actors:drawAll( -- 878
				self.worldOverlayDraw, -- 878
				self.fgGlow, -- 878
				self.worldArt, -- 878
				p, -- 878
				self.cam, -- 878
				pose -- 878
			) -- 878
		end -- 878
		do -- 878
			i = 0 -- 880
			while i < #self.plugins do -- 880
				local pl = self.plugins[i + 1] -- 881
				if pl.drawActorsOverlay ~= nil then -- 882
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 883
				end -- 883
				i = i + 1 -- 880
			end -- 880
		end -- 880
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 886
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 889
		if view.visualMode == "pixel" then -- 892
			self.stage:drawForegroundFraming( -- 893
				self.worldOverlayDraw, -- 893
				w, -- 893
				h, -- 893
				p, -- 893
				self.cam -- 893
			) -- 893
			self.escortWorld:drawForegroundFraming( -- 894
				self.worldOverlayDraw, -- 894
				self.fgGlow, -- 894
				self.worldArt, -- 894
				p, -- 894
				self.cam, -- 894
				self.time -- 894
			) -- 894
			self.sceneFx:drawForegroundWeather( -- 895
				self.fgGlow, -- 895
				p, -- 895
				self.cam, -- 895
				w, -- 895
				h -- 895
			) -- 895
		end -- 895
	end -- 895
	self.vfx:drawScreenVfx( -- 898
		self.fgGlow, -- 898
		w, -- 898
		h, -- 898
		p.room.key, -- 898
		view.visualMode ~= "pixel" -- 898
	) -- 898
	local action = {type = "none"} -- 901
	if p.paused then -- 902
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 903
		action = self.menus:updateAndDrawPause( -- 907
			safeDt, -- 908
			input, -- 909
			self.uiDraw, -- 910
			self.uiInkDraw, -- 911
			self.uiArt, -- 912
			self.uiGlow, -- 913
			self.texts, -- 914
			uiW, -- 915
			uiH, -- 916
			uiScale, -- 917
			view.assistHintsEnabled, -- 918
			function() -- 919
				local next = self.contract:toggleAssistHints() -- 920
				input.settings.assistHints = next -- 921
				saveControlSettings(input.settings) -- 922
			end, -- 919
			self.stageVp.safeUi, -- 924
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 925
			view.roguelike.active, -- 926
			function() -- 927
				self.roguelikeUi:openLedger() -- 928
			end, -- 927
			canSaveCurrent -- 930
		) -- 930
	else -- 930
		local cutsceneHandled = false -- 934
		do -- 934
			i = 0 -- 935
			while i < #self.plugins do -- 935
				local pl = self.plugins[i + 1] -- 936
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 937
					self.uiDraw, -- 938
					self.uiInkDraw, -- 938
					self.uiArt, -- 938
					self.uiGlow, -- 938
					ctx -- 938
				) then -- 938
					cutsceneHandled = true -- 939
				end -- 939
				i = i + 1 -- 935
			end -- 935
		end -- 935
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 943
		if not cutsceneHandled and not roguelikeModal then -- 944
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 945
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 946
			local ____useHudPtr_12 -- 947
			if useHudPtr then -- 947
				____useHudPtr_12 = input.uiInside -- 947
			else -- 947
				____useHudPtr_12 = input.inside -- 947
			end -- 947
			local hudPtrInside = ____useHudPtr_12 -- 947
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 948
			self.hud:draw( -- 949
				self.uiDraw, -- 950
				self.uiInkDraw, -- 951
				self.uiArt, -- 952
				self.uiGlow, -- 953
				self.texts, -- 954
				p, -- 955
				self.cam, -- 956
				self.vfx, -- 957
				self.narrative.letterbox, -- 958
				uiScale, -- 959
				view.assistHintsEnabled, -- 960
				true, -- 961
				input.inputMode, -- 962
				input.gamepadLayout, -- 963
				self.stageVp.safeUi, -- 964
				input.retryHoldProgress, -- 965
				touchOverlayVisible, -- 966
				hudPtr, -- 967
				hudPtrInside -- 968
			) -- 968
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 970
			local savedBannerT = self.narrative.bannerT -- 971
			if suppressBanner then -- 972
				self.narrative.bannerT = 0 -- 973
			end -- 973
			self.narrative:draw( -- 975
				self.uiDraw, -- 976
				self.uiInkDraw, -- 977
				self.uiGlow, -- 978
				self.uiArt, -- 979
				self.texts, -- 980
				p, -- 981
				uiW, -- 982
				uiH, -- 983
				view.assistHintsEnabled, -- 984
				input.inputMode, -- 985
				input.gamepadLayout, -- 986
				self.stageVp.safeUi, -- 987
				self.cam, -- 988
				uiScale, -- 989
				self.hud:getInteractPromptHit() ~= nil -- 990
			) -- 990
			if suppressBanner then -- 992
				self.narrative.bannerT = savedBannerT -- 993
			end -- 993
		elseif cutsceneHandled then -- 995
			self.narrative:drawCutsceneDialogue( -- 997
				self.uiDraw, -- 998
				self.uiInkDraw, -- 999
				self.uiArt, -- 1000
				self.texts, -- 1001
				p, -- 1002
				uiW, -- 1003
				uiH, -- 1004
				self.stageVp.safeUi, -- 1005
				self.uiGlow -- 1006
			) -- 1006
		end -- 1006
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1010
		do -- 1010
			i = 0 -- 1011
			while i < #self.plugins do -- 1011
				local pl = self.plugins[i + 1] -- 1012
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1013
					self.uiDraw, -- 1014
					self.uiInkDraw, -- 1014
					self.uiArt, -- 1014
					self.uiGlow, -- 1014
					ctx -- 1014
				) then -- 1014
					suppressReticle = true -- 1015
				end -- 1015
				i = i + 1 -- 1011
			end -- 1011
		end -- 1011
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1018
			self.uiDraw, -- 1019
			self.uiInkDraw, -- 1019
			self.uiArt, -- 1019
			self.uiGlow, -- 1019
			ctx -- 1019
		) then -- 1019
			suppressReticle = true -- 1020
		end -- 1020
		if not suppressReticle then -- 1022
			self.hud:drawReticleOverlay( -- 1023
				self.uiInkDraw, -- 1024
				self.uiArt, -- 1025
				self.uiGlow, -- 1026
				p, -- 1027
				self.cam, -- 1028
				self.vfx, -- 1029
				self.narrative.letterbox, -- 1030
				uiScale, -- 1031
				input:isTouchMode() -- 1032
			) -- 1032
		end -- 1032
		if view.isRehearsal then -- 1037
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1038
			drawSilkVeil( -- 1039
				self.uiDraw, -- 1039
				self.uiArt, -- 1039
				"rehearsal_tag_veil", -- 1039
				uiW * 0.5, -- 1039
				uiH - 22 - self.stageVp.safeUi.top, -- 1039
				168, -- 1039
				26, -- 1039
				PALETTE.inkWarm, -- 1039
				0.74, -- 1039
				8 -- 1039
			) -- 1039
			self.texts:put( -- 1040
				"xs", -- 1040
				badgeText, -- 1040
				uiW * 0.5, -- 1040
				uiH - 22 - self.stageVp.safeUi.top, -- 1040
				toColor(PALETTE.amberCore), -- 1040
				0.5, -- 1040
				0.5, -- 1040
				"Center", -- 1040
				1.2, -- 1040
				0.92, -- 1040
				0.08 -- 1040
			) -- 1040
		end -- 1040
	end -- 1040
	self:drawToast(uiW) -- 1044
	self:finishFrame() -- 1045
	return action -- 1046
end -- 698
return ____exports -- 698
