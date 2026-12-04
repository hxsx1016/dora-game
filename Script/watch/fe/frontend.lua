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
	self.boundPlay = p -- 363
	p.useEscortDeathSummary = true -- 364
	p:openTalentDraft() -- 365
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 366
	self.xiaoman3d:hide() -- 367
	self.cam.projection = nil -- 368
	self.cam:snap(p, w, h) -- 369
	self.adapter:reset(p) -- 370
	self.contract:resetForRoom(p) -- 371
	self.audio:stopRoomTransient() -- 372
	self.soundscape:resetForRoom(p) -- 373
	self.actors:reset(p) -- 374
	self.sceneFx:reset(p.room.key) -- 375
	self.occlusion:reset() -- 376
	self.vfx:reset() -- 377
	self.hud:reset(p) -- 378
	self.narrative:onEnterRoom(p.room.key) -- 379
	local initView = self.contract:peekSnapshot(p) -- 381
	if #self.plugins > 0 then -- 382
		local i = 0 -- 383
		do -- 383
			i = 0 -- 384
			while i < #self.plugins do -- 384
				local pl = self.plugins[i + 1] -- 385
				if pl.onBindPlay ~= nil then -- 386
					pl:onBindPlay(p, initView) -- 387
				end -- 387
				i = i + 1 -- 384
			end -- 384
		end -- 384
	end -- 384
	self.roguelikeUi:onBindPlay(p, initView) -- 391
end -- 361
function WatchFrontend.prototype.clearAll(self) -- 394
	self.bgDraw:clear() -- 395
	self.escortTowerDraw:clear() -- 396
	self.bgGlow:clear() -- 397
	self.groundDraw:clear() -- 398
	self.fgDraw:clear() -- 399
	self.worldOverlayDraw:clear() -- 400
	self.fgGlow:clear() -- 401
	self.uiDraw:clear() -- 402
	self.uiInkDraw:clear() -- 403
	self.uiGlow:clear() -- 404
	self.uiMask:clear() -- 405
	self.backdropArt:beginFrame() -- 406
	self.groundArt:beginFrame() -- 407
	self.dioramaBg:beginFrame() -- 408
	self.dioramaWorld:beginFrame() -- 409
	self.dioramaFg:beginFrame() -- 410
	self.worldArt:beginFrame() -- 411
	self.uiArt:beginFrame() -- 412
	self.texts:beginFrame() -- 413
end -- 394
function WatchFrontend.prototype.finishFrame(self) -- 416
	self.backdropArt:endFrame() -- 417
	self.groundArt:endFrame() -- 418
	self.dioramaBg:endFrame() -- 419
	self.dioramaWorld:endFrame() -- 420
	self.dioramaFg:endFrame() -- 421
	self.worldArt:endFrame() -- 422
	self.uiArt:endFrame() -- 423
	self.texts:endFrame() -- 424
end -- 416
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 428
	self.stageVp = vp -- 429
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 430
	self:drawStageMatte(vp) -- 431
end -- 428
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 435
	self.stageMatte:clear() -- 436
	if vp.isPortrait then -- 437
		return -- 438
	end -- 438
	local sx = vp.stageX -- 440
	local sy = vp.stageY -- 441
	local sw = vp.stageW -- 442
	local sh = vp.stageH -- 443
	local rightX = sx + sw -- 444
	local topY = sy + sh -- 445
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 446
		return -- 447
	end -- 447
	local ink = toColor(PALETTE.inkVoid, 255) -- 449
	local line = toColor(PALETTE.silkDim, 92) -- 450
	if sx > 0 then -- 451
		self.stageMatte:drawRect( -- 452
			Rect(0, 0, sx, vp.fullH), -- 452
			ink -- 452
		) -- 452
	end -- 452
	if rightX < vp.fullW then -- 454
		self.stageMatte:drawRect( -- 455
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 455
			ink -- 455
		) -- 455
	end -- 455
	if sy > 0 then -- 457
		self.stageMatte:drawRect( -- 458
			Rect(sx, 0, sw, sy), -- 458
			ink -- 458
		) -- 458
	end -- 458
	if topY < vp.fullH then -- 460
		self.stageMatte:drawRect( -- 461
			Rect(sx, topY, sw, vp.fullH - topY), -- 461
			ink -- 461
		) -- 461
	end -- 461
	if sx > 0 or rightX < vp.fullW then -- 463
		self.stageMatte:drawSegment( -- 464
			Vec2(sx, sy), -- 464
			Vec2(sx, topY), -- 464
			1, -- 464
			line -- 464
		) -- 464
		self.stageMatte:drawSegment( -- 465
			Vec2(rightX, sy), -- 465
			Vec2(rightX, topY), -- 465
			1, -- 465
			line -- 465
		) -- 465
	end -- 465
	if sy > 0 or topY < vp.fullH then -- 467
		self.stageMatte:drawSegment( -- 468
			Vec2(sx, sy), -- 468
			Vec2(rightX, sy), -- 468
			1, -- 468
			line -- 468
		) -- 468
		self.stageMatte:drawSegment( -- 469
			Vec2(sx, topY), -- 469
			Vec2(rightX, topY), -- 469
			1, -- 469
			line -- 469
		) -- 469
	end -- 469
end -- 435
function WatchFrontend.prototype.showToast(self, text, duration) -- 474
	if duration == nil then -- 474
		duration = 1.8 -- 474
	end -- 474
	self.toastText = text -- 475
	self.toastTimer = duration -- 476
end -- 474
function WatchFrontend.prototype.getToastText(self) -- 479
	return self.toastTimer > 0 and self.toastText or "" -- 480
end -- 479
function WatchFrontend.prototype.drawToast(self, uiW) -- 483
	if self.toastTimer <= 0 or self.toastText == "" then -- 484
		return -- 485
	end -- 485
	local alpha = math.min(1, self.toastTimer * 2.4) -- 487
	local cx = uiW * 0.5 -- 488
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 489
	local veilW = math.max( -- 490
		340, -- 490
		math.min( -- 490
			uiW - 80, -- 490
			visualTextWidth(self.toastText, 18) + 84 -- 490
		) -- 490
	) -- 490
	drawSilkVeil( -- 491
		self.uiDraw, -- 491
		self.uiArt, -- 491
		"fe_toast_veil", -- 491
		cx, -- 491
		cy, -- 491
		veilW, -- 491
		40, -- 491
		PALETTE.inkWarm, -- 491
		0.88 * alpha, -- 491
		9 -- 491
	) -- 491
	self.texts:put( -- 492
		"sm", -- 492
		self.toastText, -- 492
		cx, -- 492
		cy, -- 492
		toColor(PALETTE.amberCore), -- 492
		0.5, -- 492
		0.5, -- 492
		"Center", -- 492
		1.4, -- 492
		0.96 * alpha, -- 492
		0.08 -- 492
	) -- 492
end -- 483
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 496
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 497
		return false -- 499
	end -- 499
	local useUiPtr = input.uiInside or input.uiPressed -- 501
	local ____useUiPtr_4 -- 502
	if useUiPtr then -- 502
		____useUiPtr_4 = input.uiInside -- 502
	else -- 502
		____useUiPtr_4 = input.inside -- 502
	end -- 502
	local inside = ____useUiPtr_4 -- 502
	local ____useUiPtr_5 -- 503
	if useUiPtr then -- 503
		____useUiPtr_5 = input.uiPressed -- 503
	else -- 503
		____useUiPtr_5 = input.fire.pressed -- 503
	end -- 503
	local pressed = ____useUiPtr_5 -- 503
	if not inside or not pressed then -- 504
		return false -- 505
	end -- 505
	local uiScale = math.max( -- 507
		0.25, -- 507
		math.min(w / 1280, h / 720) -- 507
	) -- 507
	local rawX = useUiPtr and input.uiX or input.mx -- 508
	local rawY = useUiPtr and input.uiY or input.my -- 509
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 510
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 511
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 512
	return rect.width > 0 and rect:containsPoint(pointer) -- 513
end -- 496
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 517
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 518
		return "none" -- 520
	end -- 520
	local hit = self.hud:getInteractPromptHit() -- 522
	if hit == nil then -- 523
		return "none" -- 524
	end -- 524
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 526
	local ____useUiPtr_6 -- 527
	if useUiPtr then -- 527
		____useUiPtr_6 = input.uiInside -- 527
	else -- 527
		____useUiPtr_6 = input.inside -- 527
	end -- 527
	local inside = ____useUiPtr_6 -- 527
	local ____useUiPtr_7 -- 528
	if useUiPtr then -- 528
		____useUiPtr_7 = input.uiPressed -- 528
	else -- 528
		____useUiPtr_7 = input.fire.pressed -- 528
	end -- 528
	local pressed = ____useUiPtr_7 -- 528
	local ____useUiPtr_8 -- 529
	if useUiPtr then -- 529
		____useUiPtr_8 = input.uiHeld -- 529
	else -- 529
		____useUiPtr_8 = input.fire.held -- 529
	end -- 529
	local held = ____useUiPtr_8 -- 529
	if not inside then -- 530
		return "none" -- 531
	end -- 531
	if hit.mode == "tap" and not pressed then -- 533
		return "none" -- 534
	end -- 534
	if hit.mode == "hold" and not held and not pressed then -- 536
		return "none" -- 537
	end -- 537
	local uiScale = math.max( -- 539
		0.25, -- 539
		math.min(w / 1280, h / 720) -- 539
	) -- 539
	local rawX = useUiPtr and input.uiX or input.mx -- 540
	local rawY = useUiPtr and input.uiY or input.my -- 541
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 542
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 543
end -- 517
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 546
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 547
end -- 546
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 551
	local offers = p:getStoryTalentOffers() -- 552
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 553
		return {} -- 554
	end -- 554
	local uiScale = math.max( -- 556
		0.25, -- 556
		math.min(w / 1280, h / 720) -- 556
	) -- 556
	return self.hud:talentCardRects( -- 557
		w / uiScale, -- 557
		h / uiScale, -- 557
		#offers, -- 557
		touchMode, -- 557
		self.stageVp.safeUi.top -- 557
	) -- 557
end -- 551
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 561
	if not p.escortFailed then -- 562
		return nil -- 563
	end -- 563
	local uiScale = math.max( -- 565
		0.25, -- 565
		math.min(w / 1280, h / 720) -- 565
	) -- 565
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 566
end -- 561
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 570
	if not p.escortFailed then -- 571
		return "" -- 572
	end -- 572
	if input.inputMode == "gamepad" and not input.uiPressed then -- 574
		return "" -- 575
	end -- 575
	local useUiPtr = input.uiInside or input.uiPressed -- 577
	local ____useUiPtr_9 -- 578
	if useUiPtr then -- 578
		____useUiPtr_9 = input.uiInside -- 578
	else -- 578
		____useUiPtr_9 = input.inside -- 578
	end -- 578
	local inside = ____useUiPtr_9 -- 578
	if not inside then -- 579
		return "" -- 580
	end -- 580
	local uiScale = math.max( -- 582
		0.25, -- 582
		math.min(w / 1280, h / 720) -- 582
	) -- 582
	local rawX = useUiPtr and input.uiX or input.mx -- 583
	local rawY = useUiPtr and input.uiY or input.my -- 584
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 585
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 586
	if btns.retry:containsPoint(pointer) then -- 587
		self.roguelikeUi.deathSelected = 0 -- 588
		return "retry" -- 589
	end -- 589
	if btns.title:containsPoint(pointer) then -- 591
		self.roguelikeUi.deathSelected = 1 -- 592
		return "title" -- 593
	end -- 593
	return "" -- 595
end -- 570
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 598
	if kind == "hover" then -- 599
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 600
	elseif kind == "confirm" then -- 601
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 602
	elseif kind == "back" then -- 603
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 604
	elseif kind == "start" then -- 605
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 606
	elseif kind == "pauseOpen" then -- 607
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 608
	elseif kind == "pauseClose" then -- 609
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 610
	elseif kind == "toggle" then -- 611
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 612
	end -- 612
end -- 598
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 617
	self:syncRuntimeHooks() -- 618
	local safeDt = math.min( -- 619
		0.05, -- 619
		math.max(0, dt) -- 619
	) -- 619
	self.time = self.time + safeDt -- 620
	if self.toastTimer > 0 then -- 621
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 622
	end -- 622
	if self.screen == "title" and self.boundPlay ~= nil then -- 624
		self.audio:stopRoomTransient() -- 625
		self.boundPlay = nil -- 626
	end -- 626
	self.audio:update(safeDt) -- 628
	self.xiaoman3d:hide() -- 629
	self.cam.projection = nil -- 630
	self.soundscape:updateMenu(self.screen, self.audio) -- 631
	self:setVisible(true) -- 632
	self:clearAll() -- 633
	local uiScale = self:resizeInterface(w, h) -- 634
	local act = self.menus:updateAndDrawScreen( -- 635
		dt, -- 636
		self.screen, -- 637
		input, -- 638
		self.stage, -- 639
		self.bgDraw, -- 640
		self.bgGlow, -- 641
		self.backdropArt, -- 642
		self.uiArt, -- 643
		self.uiDraw, -- 644
		self.uiInkDraw, -- 645
		self.uiGlow, -- 646
		self.texts, -- 647
		w, -- 648
		h, -- 649
		uiScale, -- 650
		self.stageVp.safeUi -- 651
	) -- 651
	if self.screen == "title" then -- 653
		self.sceneFx:drawTitleAtmosphere( -- 654
			self.bgGlow, -- 654
			self.fgGlow, -- 654
			self.backdropArt, -- 654
			self.worldArt, -- 654
			w, -- 654
			h, -- 654
			self.time -- 654
		) -- 654
	end -- 654
	self:drawToast(w / uiScale) -- 656
	self:finishFrame() -- 657
	return act -- 658
end -- 617
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 662
	local offers = p:getStoryTalentOffers() -- 663
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 664
		return false -- 665
	end -- 665
	if input.inputMode == "gamepad" and not input.uiPressed then -- 667
		return false -- 668
	end -- 668
	local useUiPtr = input.uiInside or input.uiPressed -- 670
	local ____useUiPtr_10 -- 671
	if useUiPtr then -- 671
		____useUiPtr_10 = input.uiInside -- 671
	else -- 671
		____useUiPtr_10 = input.inside -- 671
	end -- 671
	local inside = ____useUiPtr_10 -- 671
	if not inside then -- 672
		return false -- 673
	end -- 673
	local uiScale = math.max( -- 675
		0.25, -- 675
		math.min(w / 1280, h / 720) -- 675
	) -- 675
	local uiW = w / uiScale -- 676
	local uiH = h / uiScale -- 677
	local rawX = useUiPtr and input.uiX or input.mx -- 678
	local rawY = useUiPtr and input.uiY or input.my -- 679
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 680
	local boxes = self.hud:talentCardRects( -- 681
		uiW, -- 681
		uiH, -- 681
		#offers, -- 681
		input:isTouchMode(), -- 681
		self.stageVp.safeUi.top -- 681
	) -- 681
	local i = 0 -- 682
	do -- 682
		i = 0 -- 683
		while i < #boxes do -- 683
			if boxes[i + 1]:containsPoint(pointer) then -- 684
				return p:chooseTalent(i) -- 685
			end -- 685
			i = i + 1 -- 683
		end -- 683
	end -- 683
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 689
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 690
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 691
end -- 662
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 696
	self:syncRuntimeHooks() -- 697
	self:setVisible(true) -- 698
	if self.boundPlay ~= p then -- 699
		self:bindPlay(p, w, h) -- 700
	end -- 700
	local safeDt = math.min( -- 702
		0.05, -- 702
		math.max(0.001, dt) -- 702
	) -- 702
	if self.toastTimer > 0 then -- 703
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 704
	end -- 704
	self.audio:setPaused(p.paused) -- 706
	self.audio:setCameraRef( -- 707
		self.cam.x, -- 707
		w / math.max(0.25, self.cam.ppu) -- 707
	) -- 707
	self.audio:update(safeDt) -- 708
	local ev -- 710
	local worldDt = 0 -- 711
	local uiDt = 0 -- 712
	if not p.paused then -- 714
		ev = self.adapter:sample(p) -- 716
		local ____ev_shotFired_11 -- 717
		if ev.shotFired then -- 717
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 717
		else -- 717
			____ev_shotFired_11 = nil -- 717
		end -- 717
		local shotMuzzle = ____ev_shotFired_11 -- 717
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 718
		self.audio:ingestEvents(ev, p) -- 719
		if ev.playerHit then -- 720
			input:vibrate(0.036) -- 721
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 722
			input:vibrate(0.024) -- 723
		elseif ev.coverDeflect then -- 724
			input:vibrate(0.018) -- 725
		elseif ev.knockPulse then -- 726
			input:vibrate(0.014) -- 727
		end -- 727
	else -- 727
		ev = self.adapter:emptyFrame(p) -- 731
		self.narrative.wipeT = 0 -- 732
	end -- 732
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 735
	if not p.paused then -- 736
		local clampedScale = math.max( -- 737
			0, -- 737
			math.min(2, view.timeScale) -- 737
		) -- 737
		uiDt = safeDt -- 738
		worldDt = safeDt * clampedScale -- 739
	end -- 739
	local uiScale = self:resizeInterface(w, h) -- 742
	local uiW = w / uiScale -- 743
	local uiH = h / uiScale -- 744
	local ctx = { -- 746
		p = p, -- 747
		view = view, -- 748
		events = ev, -- 749
		input = input, -- 750
		cam = self.cam, -- 751
		audio = self.audio, -- 752
		assets = self.worldArt, -- 753
		backdropArt = self.backdropArt, -- 754
		worldArt = self.worldArt, -- 755
		uiArt = self.uiArt, -- 756
		uiMask = self.uiMask, -- 757
		dioramaBg = self.dioramaBg, -- 758
		dioramaWorld = self.dioramaWorld, -- 759
		dioramaFg = self.dioramaFg, -- 760
		texts = self.texts, -- 761
		worldDt = worldDt, -- 762
		uiDt = uiDt, -- 763
		w = w, -- 764
		h = h, -- 765
		uiW = uiW, -- 766
		uiH = uiH, -- 767
		uiScale = uiScale, -- 768
		safeUi = self.stageVp.safeUi, -- 769
		paused = p.paused -- 770
	} -- 770
	local i = 0 -- 774
	do -- 774
		i = 0 -- 775
		while i < #self.plugins do -- 775
			local pl = self.plugins[i + 1] -- 776
			if pl.update ~= nil then -- 777
				pl:update(ctx) -- 778
			end -- 778
			i = i + 1 -- 775
		end -- 775
	end -- 775
	self.roguelikeUi:update(ctx) -- 781
	if not p.paused then -- 783
		self.time = self.time + worldDt -- 784
		self.cam:update(worldDt, p, w, h) -- 785
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 786
		self.audio:setCameraRef( -- 787
			self.cam.x, -- 787
			w / math.max(0.25, self.cam.ppu) -- 787
		) -- 787
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 788
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 789
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 790
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 791
		if view.visualMode == "pixel" then -- 792
			self.sceneFx:update(worldDt, p, self.cam) -- 793
		end -- 793
		self.vfx:update( -- 795
			worldDt, -- 795
			themeOf(p.room.key).ambient -- 795
		) -- 795
		self.hud:update(safeDt, p) -- 796
		self.narrative:update( -- 797
			safeDt, -- 797
			p, -- 797
			ev, -- 797
			input.frameInteractPressed, -- 797
			self.audio -- 797
		) -- 797
	else -- 797
		self.cam:update(0, p, w, h) -- 799
	end -- 799
	self:clearAll() -- 802
	local use3D = self.xiaoman3d:supports(p, view.visualMode) -- 804
	if use3D then -- 805
		self.xiaoman3d:render( -- 806
			p, -- 806
			self.cam, -- 806
			self.actors, -- 806
			worldDt, -- 806
			w, -- 806
			h, -- 806
			self.stageVp, -- 806
			self.worldOverlayDraw -- 806
		) -- 806
	else -- 806
		self.xiaoman3d:hide() -- 808
		self.cam.projection = nil -- 809
		local backdropHandled = false -- 812
		do -- 812
			i = 0 -- 813
			while i < #self.plugins do -- 813
				local pl = self.plugins[i + 1] -- 814
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 815
					backdropHandled = true -- 816
				end -- 816
				i = i + 1 -- 813
			end -- 813
		end -- 813
		if not backdropHandled then -- 819
			self.stage:drawBackdrop( -- 820
				self.bgDraw, -- 820
				self.bgGlow, -- 820
				self.backdropArt, -- 820
				p, -- 820
				self.cam, -- 820
				self.time -- 820
			) -- 820
		end -- 820
		if view.visualMode == "pixel" then -- 822
			self.escortWorld:drawBackdropOverlay( -- 823
				self.bgDraw, -- 823
				self.bgGlow, -- 823
				self.backdropArt, -- 823
				p, -- 823
				self.cam, -- 823
				self.time, -- 823
				self.escortTowerDraw -- 823
			) -- 823
			self.sceneFx:drawBackdropFx( -- 824
				self.bgDraw, -- 824
				self.bgGlow, -- 824
				self.backdropArt, -- 824
				p, -- 824
				self.cam -- 824
			) -- 824
		end -- 824
		local worldHandled = false -- 828
		do -- 828
			i = 0 -- 829
			while i < #self.plugins do -- 829
				local pl = self.plugins[i + 1] -- 830
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 831
					worldHandled = true -- 832
				end -- 832
				i = i + 1 -- 829
			end -- 829
		end -- 829
		if not worldHandled then -- 835
			self.stage:drawPlayableWorld( -- 836
				self.groundDraw, -- 837
				self.fgGlow, -- 838
				self.worldArt, -- 839
				p, -- 840
				self.cam, -- 841
				self.time, -- 842
				self.occlusion, -- 843
				worldDt, -- 844
				self.groundArt, -- 845
				self.fgDraw, -- 846
				self.worldOverlayDraw -- 847
			) -- 847
		end -- 847
		local propsHandled = false -- 852
		do -- 852
			i = 0 -- 853
			while i < #self.plugins do -- 853
				local pl = self.plugins[i + 1] -- 854
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 855
					propsHandled = true -- 856
				end -- 856
				i = i + 1 -- 853
			end -- 853
		end -- 853
		if not propsHandled then -- 859
			self.props:drawAll( -- 860
				self.fgDraw, -- 860
				self.fgGlow, -- 860
				self.worldArt, -- 860
				p, -- 860
				self.cam, -- 860
				self.time, -- 860
				self.occlusion, -- 860
				worldDt, -- 860
				self.groundArt -- 860
			) -- 860
		end -- 860
		if view.visualMode == "pixel" then -- 862
			self.escortWorld:drawWorldSetpieces( -- 863
				self.fgDraw, -- 863
				self.fgGlow, -- 863
				self.worldArt, -- 863
				p, -- 863
				view, -- 863
				self.cam, -- 863
				self.time -- 863
			) -- 863
			self.sceneFx:drawWorldFx( -- 864
				self.fgDraw, -- 864
				self.fgGlow, -- 864
				self.worldArt, -- 864
				p, -- 864
				self.cam -- 864
			) -- 864
		end -- 864
		if view.visualMode ~= "museum" then -- 868
			local pose -- 869
			for ____, pl in ipairs(self.plugins) do -- 870
				if pl.drawPartyPose ~= nil then -- 871
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 872
					if pose ~= nil then -- 873
						break -- 873
					end -- 873
				end -- 873
			end -- 873
			self.actors:drawAll( -- 876
				self.worldOverlayDraw, -- 876
				self.fgGlow, -- 876
				self.worldArt, -- 876
				p, -- 876
				self.cam, -- 876
				pose -- 876
			) -- 876
		end -- 876
		do -- 876
			i = 0 -- 878
			while i < #self.plugins do -- 878
				local pl = self.plugins[i + 1] -- 879
				if pl.drawActorsOverlay ~= nil then -- 880
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 881
				end -- 881
				i = i + 1 -- 878
			end -- 878
		end -- 878
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 884
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 887
		if view.visualMode == "pixel" then -- 890
			self.stage:drawForegroundFraming( -- 891
				self.worldOverlayDraw, -- 891
				w, -- 891
				h, -- 891
				p, -- 891
				self.cam -- 891
			) -- 891
			self.escortWorld:drawForegroundFraming( -- 892
				self.worldOverlayDraw, -- 892
				self.fgGlow, -- 892
				self.worldArt, -- 892
				p, -- 892
				self.cam, -- 892
				self.time -- 892
			) -- 892
			self.sceneFx:drawForegroundWeather( -- 893
				self.fgGlow, -- 893
				p, -- 893
				self.cam, -- 893
				w, -- 893
				h -- 893
			) -- 893
		end -- 893
	end -- 893
	self.vfx:drawScreenVfx( -- 896
		self.fgGlow, -- 896
		w, -- 896
		h, -- 896
		p.room.key, -- 896
		view.visualMode ~= "pixel" -- 896
	) -- 896
	local action = {type = "none"} -- 899
	if p.paused then -- 900
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 901
		action = self.menus:updateAndDrawPause( -- 905
			safeDt, -- 906
			input, -- 907
			self.uiDraw, -- 908
			self.uiInkDraw, -- 909
			self.uiArt, -- 910
			self.uiGlow, -- 911
			self.texts, -- 912
			uiW, -- 913
			uiH, -- 914
			uiScale, -- 915
			view.assistHintsEnabled, -- 916
			function() -- 917
				local next = self.contract:toggleAssistHints() -- 918
				input.settings.assistHints = next -- 919
				saveControlSettings(input.settings) -- 920
			end, -- 917
			self.stageVp.safeUi, -- 922
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 923
			view.roguelike.active, -- 924
			function() -- 925
				self.roguelikeUi:openLedger() -- 926
			end, -- 925
			canSaveCurrent -- 928
		) -- 928
	else -- 928
		local cutsceneHandled = false -- 932
		do -- 932
			i = 0 -- 933
			while i < #self.plugins do -- 933
				local pl = self.plugins[i + 1] -- 934
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 935
					self.uiDraw, -- 936
					self.uiInkDraw, -- 936
					self.uiArt, -- 936
					self.uiGlow, -- 936
					ctx -- 936
				) then -- 936
					cutsceneHandled = true -- 937
				end -- 937
				i = i + 1 -- 933
			end -- 933
		end -- 933
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 941
		if not cutsceneHandled and not roguelikeModal then -- 942
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 943
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 944
			local ____useHudPtr_12 -- 945
			if useHudPtr then -- 945
				____useHudPtr_12 = input.uiInside -- 945
			else -- 945
				____useHudPtr_12 = input.inside -- 945
			end -- 945
			local hudPtrInside = ____useHudPtr_12 -- 945
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 946
			self.hud:draw( -- 947
				self.uiDraw, -- 948
				self.uiInkDraw, -- 949
				self.uiArt, -- 950
				self.uiGlow, -- 951
				self.texts, -- 952
				p, -- 953
				self.cam, -- 954
				self.vfx, -- 955
				self.narrative.letterbox, -- 956
				uiScale, -- 957
				view.assistHintsEnabled, -- 958
				true, -- 959
				input.inputMode, -- 960
				input.gamepadLayout, -- 961
				self.stageVp.safeUi, -- 962
				input.retryHoldProgress, -- 963
				touchOverlayVisible, -- 964
				hudPtr, -- 965
				hudPtrInside -- 966
			) -- 966
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 968
			local savedBannerT = self.narrative.bannerT -- 969
			if suppressBanner then -- 970
				self.narrative.bannerT = 0 -- 971
			end -- 971
			self.narrative:draw( -- 973
				self.uiDraw, -- 974
				self.uiInkDraw, -- 975
				self.uiGlow, -- 976
				self.uiArt, -- 977
				self.texts, -- 978
				p, -- 979
				uiW, -- 980
				uiH, -- 981
				view.assistHintsEnabled, -- 982
				input.inputMode, -- 983
				input.gamepadLayout, -- 984
				self.stageVp.safeUi, -- 985
				self.cam, -- 986
				uiScale, -- 987
				self.hud:getInteractPromptHit() ~= nil -- 988
			) -- 988
			if suppressBanner then -- 990
				self.narrative.bannerT = savedBannerT -- 991
			end -- 991
		elseif cutsceneHandled then -- 993
			self.narrative:drawCutsceneDialogue( -- 995
				self.uiDraw, -- 996
				self.uiInkDraw, -- 997
				self.uiArt, -- 998
				self.texts, -- 999
				p, -- 1000
				uiW, -- 1001
				uiH, -- 1002
				self.stageVp.safeUi -- 1003
			) -- 1003
		end -- 1003
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1007
		do -- 1007
			i = 0 -- 1008
			while i < #self.plugins do -- 1008
				local pl = self.plugins[i + 1] -- 1009
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1010
					self.uiDraw, -- 1011
					self.uiInkDraw, -- 1011
					self.uiArt, -- 1011
					self.uiGlow, -- 1011
					ctx -- 1011
				) then -- 1011
					suppressReticle = true -- 1012
				end -- 1012
				i = i + 1 -- 1008
			end -- 1008
		end -- 1008
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1015
			self.uiDraw, -- 1016
			self.uiInkDraw, -- 1016
			self.uiArt, -- 1016
			self.uiGlow, -- 1016
			ctx -- 1016
		) then -- 1016
			suppressReticle = true -- 1017
		end -- 1017
		if not suppressReticle then -- 1019
			self.hud:drawReticleOverlay( -- 1020
				self.uiInkDraw, -- 1021
				self.uiArt, -- 1022
				self.uiGlow, -- 1023
				p, -- 1024
				self.cam, -- 1025
				self.vfx, -- 1026
				self.narrative.letterbox, -- 1027
				uiScale, -- 1028
				input:isTouchMode() -- 1029
			) -- 1029
		end -- 1029
		if view.isRehearsal then -- 1034
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1035
			drawSilkVeil( -- 1036
				self.uiDraw, -- 1036
				self.uiArt, -- 1036
				"rehearsal_tag_veil", -- 1036
				uiW * 0.5, -- 1036
				uiH - 22 - self.stageVp.safeUi.top, -- 1036
				168, -- 1036
				26, -- 1036
				PALETTE.inkWarm, -- 1036
				0.74, -- 1036
				8 -- 1036
			) -- 1036
			self.texts:put( -- 1037
				"xs", -- 1037
				badgeText, -- 1037
				uiW * 0.5, -- 1037
				uiH - 22 - self.stageVp.safeUi.top, -- 1037
				toColor(PALETTE.amberCore), -- 1037
				0.5, -- 1037
				0.5, -- 1037
				"Center", -- 1037
				1.2, -- 1037
				0.92, -- 1037
				0.08 -- 1037
			) -- 1037
		end -- 1037
	end -- 1037
	self:drawToast(uiW) -- 1041
	self:finishFrame() -- 1042
	return action -- 1043
end -- 696
return ____exports -- 696
