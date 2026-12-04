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
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 43
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 43
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 44
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 44
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 45
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 45
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 46
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 46
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 47
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 47
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 48
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 48
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 49
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 49
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 50
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 50
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 51
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 51
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 52
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 52
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 52
____exports.WatchFrontend = __TS__Class() -- 54
local WatchFrontend = ____exports.WatchFrontend -- 54
WatchFrontend.name = "WatchFrontend" -- 54
function WatchFrontend.prototype.____constructor(self, parent) -- 105
	self.occlusion = __TS__New(DepthOcclusion) -- 55
	self.cam = __TS__New(CameraDirector) -- 79
	self.adapter = __TS__New(PlayAdapter) -- 80
	self.contract = __TS__New( -- 81
		DualRouteContract, -- 81
		function(p) return self:canPickStoryTalent(p) end -- 81
	) -- 81
	self.audio = __TS__New(AudioDirector) -- 82
	self.soundscape = __TS__New(SoundscapeDirector) -- 83
	self.stage = __TS__New(StageRenderer) -- 84
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 85
	self.props = __TS__New(PropsRenderer) -- 86
	self.actors = __TS__New(ActorsRenderer) -- 87
	self.sceneFx = __TS__New(SceneFxSystem) -- 88
	self.vfx = __TS__New(VfxSystem) -- 89
	self.hud = __TS__New(HudRenderer) -- 90
	self.narrative = __TS__New(NarrativeRenderer) -- 91
	self.menus = __TS__New(MenuRenderer) -- 92
	self.plugins = {} -- 95
	self.screen = "title" -- 98
	self.time = 0 -- 99
	self.stageVp = computeStageViewport(1280, 720) -- 101
	self.toastText = "" -- 102
	self.toastTimer = 0 -- 103
	self.layerRoot = Node() -- 106
	self.layerRoot.order = 5 -- 107
	self.layerRoot:addTo(parent) -- 108
	self.stageMatte = DrawNode() -- 109
	self.stageMatte.order = 50 -- 110
	self.stageMatte:addTo(parent) -- 111
	ensureSecondHalfAssetsRegistered() -- 112
	ensureDarkPixelAssetsRegistered() -- 113
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 114
	self.audio:attachHost(self.layerRoot) -- 116
	self.menus.onUiSound = function(____, kind) -- 117
		self:playMenuUiSound(kind) -- 118
	end -- 117
	self.menus.onAudioSettingsChanged = function(____, inp) -- 120
		self.audio:applyUserVolumes(inp.settings) -- 121
	end -- 120
	self.menus.onAssistSettingsChanged = function(____, inp) -- 123
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 124
	end -- 123
	local additive = BlendFunc("SrcAlpha", "One") -- 127
	self.bgDraw = DrawNode() -- 129
	self.bgDraw.order = 10 -- 130
	self.bgDraw:addTo(self.layerRoot) -- 131
	self.escortTowerDraw = DrawNode() -- 134
	self.escortTowerDraw.order = 13 -- 135
	self.escortTowerDraw:addTo(self.layerRoot) -- 136
	self.bgGlow = DrawNode() -- 138
	self.bgGlow.order = 15 -- 139
	self.bgGlow.blendFunc = additive -- 140
	self.bgGlow:addTo(self.layerRoot) -- 141
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 143
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 144
	self.groundDraw = DrawNode() -- 146
	self.groundDraw.order = 20 -- 147
	self.groundDraw:addTo(self.layerRoot) -- 148
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 149
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 150
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 151
	self.worldOverlayDraw = DrawNode() -- 152
	self.worldOverlayDraw.order = 33 -- 153
	self.worldOverlayDraw:addTo(self.layerRoot) -- 154
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 155
	self.fgDraw = DrawNode() -- 157
	self.fgDraw.order = 30 -- 158
	self.fgDraw:addTo(self.layerRoot) -- 159
	self.fgGlow = DrawNode() -- 161
	self.fgGlow.order = 35 -- 162
	self.fgGlow.blendFunc = additive -- 163
	self.fgGlow:addTo(self.layerRoot) -- 164
	self.uiLayer = Node() -- 166
	self.uiLayer.order = 40 -- 167
	self.uiLayer:addTo(self.layerRoot) -- 168
	self.uiDraw = DrawNode() -- 170
	self.uiDraw.order = 0 -- 171
	self.uiDraw:addTo(self.uiLayer) -- 172
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 174
	self.uiInkDraw = DrawNode() -- 176
	self.uiInkDraw.order = 4 -- 177
	self.uiInkDraw:addTo(self.uiLayer) -- 178
	self.uiGlow = DrawNode() -- 180
	self.uiGlow.order = 6 -- 181
	self.uiGlow.blendFunc = additive -- 182
	self.uiGlow:addTo(self.uiLayer) -- 183
	self.uiMask = DrawNode() -- 185
	self.uiMask.order = 8 -- 186
	self.uiMask:addTo(self.uiLayer) -- 187
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 189
	self.roguelikeUi = __TS__New( -- 193
		RoguelikeUiPlugin, -- 193
		self.contract, -- 194
		function() return self.hud.talentSelected end, -- 195
		function(idx) -- 196
			self.hud.talentSelected = idx -- 197
		end -- 196
	) -- 196
	self.hud.roguelikeUiHandled = true -- 200
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 201
		w, -- 202
		h, -- 202
		count, -- 202
		touchMode, -- 202
		safeTop -- 202
	) end -- 202
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 216
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 217
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 218
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 219
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 220
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 221
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 222
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 223
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 224
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 225
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 226
end -- 105
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 230
	local i = 0 -- 231
	do -- 231
		i = 0 -- 232
		while i < #self.plugins do -- 232
			if self.plugins[i + 1].id == plugin.id then -- 232
				self.plugins[i + 1] = plugin -- 234
				self:syncRuntimeHooks() -- 235
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 235
					plugin:onBindPlay( -- 237
						self.boundPlay, -- 237
						self.contract:peekSnapshot(self.boundPlay) -- 237
					) -- 237
				end -- 237
				return -- 239
			end -- 239
			i = i + 1 -- 232
		end -- 232
	end -- 232
	local ____self_plugins_0 = self.plugins -- 232
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 242
	self:syncRuntimeHooks() -- 243
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 243
		plugin:onBindPlay( -- 245
			self.boundPlay, -- 245
			self.contract:peekSnapshot(self.boundPlay) -- 245
		) -- 245
	end -- 245
end -- 230
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 250
	local w = 0 -- 251
	local i = 0 -- 252
	do -- 252
		i = 0 -- 253
		while i < #self.plugins do -- 253
			if self.plugins[i + 1].id ~= id then -- 253
				self.plugins[w + 1] = self.plugins[i + 1] -- 255
				w = w + 1 -- 256
			end -- 256
			i = i + 1 -- 253
		end -- 253
	end -- 253
	__TS__ArraySetLength(self.plugins, w) -- 253
	self:syncRuntimeHooks() -- 260
end -- 250
function WatchFrontend.prototype.getPlugin(self, id) -- 264
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 264
		return self.roguelikeUi -- 266
	end -- 266
	local i = 0 -- 268
	do -- 268
		i = 0 -- 269
		while i < #self.plugins do -- 269
			if self.plugins[i + 1].id == id then -- 269
				return self.plugins[i + 1] -- 271
			end -- 271
			i = i + 1 -- 269
		end -- 269
	end -- 269
	return nil -- 274
end -- 264
function WatchFrontend.prototype.getPlugins(self) -- 277
	return self.plugins -- 278
end -- 277
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 282
	local pl = self:getPlugin("fe-02-reload-wheel") -- 283
	if pl == nil or pl.getState == nil then -- 283
		return nil -- 285
	end -- 285
	local st = pl:getState() -- 287
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 288
end -- 282
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 291
	local pl = self:getPlugin("fe-02-craft-bench") -- 292
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 293
end -- 291
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 296
	local pl = self:getPlugin("fe-02-craft-bench") -- 297
	local ____temp_1 -- 298
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 298
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 298
	else -- 298
		____temp_1 = false -- 298
	end -- 298
	return ____temp_1 -- 298
end -- 296
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 301
	local pl = self:getPlugin("fe-02-craft-bench") -- 302
	local ____temp_2 -- 303
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 303
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 303
	else -- 303
		____temp_2 = false -- 303
	end -- 303
	return ____temp_2 -- 303
end -- 301
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 311
	local g = _G -- 312
	local ____temp_3 -- 313
	if g.package ~= nil then -- 313
		____temp_3 = g.package.loaded -- 313
	else -- 313
		____temp_3 = nil -- 313
	end -- 313
	local loaded = ____temp_3 -- 313
	if loaded == nil then -- 313
		return -- 315
	end -- 315
	local rawFe = loaded["watch.fe"] -- 317
	if rawFe ~= nil and type(rawFe) == "table" then -- 317
		local watchFe = rawFe -- 319
		if watchFe.contract ~= self.contract then -- 319
			watchFe.contract = self.contract -- 321
			watchFe.audio = self.audio -- 322
			watchFe.soundscape = self.soundscape -- 323
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 324
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 325
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 326
		end -- 326
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 328
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 329
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 330
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 331
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 332
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 333
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 334
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 335
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 336
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 337
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 338
		watchFe.roguelikeUi = self.roguelikeUi -- 339
	end -- 339
end -- 311
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 343
	local scale = math.max( -- 344
		0.25, -- 344
		math.min(w / 1280, h / 720) -- 344
	) -- 344
	self.uiLayer.scaleX = scale -- 345
	self.uiLayer.scaleY = scale -- 346
	return scale -- 347
end -- 343
function WatchFrontend.prototype.setVisible(self, v) -- 351
	self.layerRoot.visible = v -- 352
	self.stageMatte.visible = v -- 353
	if not v then -- 353
		self.xiaoman3d:hide() -- 355
		self.cam.projection = nil -- 356
		self.texts:hideAll() -- 357
	end -- 357
end -- 351
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 362
	self:syncRuntimeHooks() -- 363
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 364
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 365
	self.boundPlay = p -- 366
	p.useEscortDeathSummary = true -- 367
	p:openTalentDraft() -- 368
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 369
	self.xiaoman3d:hide() -- 370
	self.cam.projection = nil -- 371
	self.cam:snap(p, w, h) -- 372
	self.adapter:reset(p) -- 373
	self.contract:resetForRoom(p) -- 374
	self.audio:stopRoomTransient() -- 375
	self.soundscape:resetForRoom(p) -- 376
	self.actors:reset(p) -- 377
	self.sceneFx:reset(p.room.key) -- 378
	self.occlusion:reset() -- 379
	self.vfx:reset() -- 380
	self.hud:reset(p) -- 381
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 382
	local initView = self.contract:peekSnapshot(p) -- 384
	if #self.plugins > 0 then -- 384
		local i = 0 -- 386
		do -- 386
			i = 0 -- 387
			while i < #self.plugins do -- 387
				local pl = self.plugins[i + 1] -- 388
				if pl.onBindPlay ~= nil then -- 388
					pl:onBindPlay(p, initView) -- 390
				end -- 390
				i = i + 1 -- 387
			end -- 387
		end -- 387
	end -- 387
	self.roguelikeUi:onBindPlay(p, initView) -- 394
end -- 362
function WatchFrontend.prototype.clearAll(self) -- 397
	self.bgDraw:clear() -- 398
	self.escortTowerDraw:clear() -- 399
	self.bgGlow:clear() -- 400
	self.groundDraw:clear() -- 401
	self.fgDraw:clear() -- 402
	self.worldOverlayDraw:clear() -- 403
	self.fgGlow:clear() -- 404
	self.uiDraw:clear() -- 405
	self.uiInkDraw:clear() -- 406
	self.uiGlow:clear() -- 407
	self.uiMask:clear() -- 408
	self.backdropArt:beginFrame() -- 409
	self.groundArt:beginFrame() -- 410
	self.dioramaBg:beginFrame() -- 411
	self.dioramaWorld:beginFrame() -- 412
	self.dioramaFg:beginFrame() -- 413
	self.worldArt:beginFrame() -- 414
	self.uiArt:beginFrame() -- 415
	self.texts:beginFrame() -- 416
end -- 397
function WatchFrontend.prototype.finishFrame(self) -- 419
	self.backdropArt:endFrame() -- 420
	self.groundArt:endFrame() -- 421
	self.dioramaBg:endFrame() -- 422
	self.dioramaWorld:endFrame() -- 423
	self.dioramaFg:endFrame() -- 424
	self.worldArt:endFrame() -- 425
	self.uiArt:endFrame() -- 426
	self.texts:endFrame() -- 427
end -- 419
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 431
	self.stageVp = vp -- 432
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 433
	self:drawStageMatte(vp) -- 434
end -- 431
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 438
	self.stageMatte:clear() -- 439
	if vp.isPortrait then -- 439
		return -- 441
	end -- 441
	local sx = vp.stageX -- 443
	local sy = vp.stageY -- 444
	local sw = vp.stageW -- 445
	local sh = vp.stageH -- 446
	local rightX = sx + sw -- 447
	local topY = sy + sh -- 448
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 448
		return -- 450
	end -- 450
	local ink = toColor(PALETTE.inkVoid, 255) -- 452
	local line = toColor(PALETTE.silkDim, 92) -- 453
	if sx > 0 then -- 453
		self.stageMatte:drawRect( -- 455
			Rect(0, 0, sx, vp.fullH), -- 455
			ink -- 455
		) -- 455
	end -- 455
	if rightX < vp.fullW then -- 455
		self.stageMatte:drawRect( -- 458
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 458
			ink -- 458
		) -- 458
	end -- 458
	if sy > 0 then -- 458
		self.stageMatte:drawRect( -- 461
			Rect(sx, 0, sw, sy), -- 461
			ink -- 461
		) -- 461
	end -- 461
	if topY < vp.fullH then -- 461
		self.stageMatte:drawRect( -- 464
			Rect(sx, topY, sw, vp.fullH - topY), -- 464
			ink -- 464
		) -- 464
	end -- 464
	if sx > 0 or rightX < vp.fullW then -- 464
		self.stageMatte:drawSegment( -- 467
			Vec2(sx, sy), -- 467
			Vec2(sx, topY), -- 467
			1, -- 467
			line -- 467
		) -- 467
		self.stageMatte:drawSegment( -- 468
			Vec2(rightX, sy), -- 468
			Vec2(rightX, topY), -- 468
			1, -- 468
			line -- 468
		) -- 468
	end -- 468
	if sy > 0 or topY < vp.fullH then -- 468
		self.stageMatte:drawSegment( -- 471
			Vec2(sx, sy), -- 471
			Vec2(rightX, sy), -- 471
			1, -- 471
			line -- 471
		) -- 471
		self.stageMatte:drawSegment( -- 472
			Vec2(sx, topY), -- 472
			Vec2(rightX, topY), -- 472
			1, -- 472
			line -- 472
		) -- 472
	end -- 472
end -- 438
function WatchFrontend.prototype.showToast(self, text, duration) -- 477
	if duration == nil then -- 477
		duration = 1.8 -- 477
	end -- 477
	self.toastText = text -- 478
	self.toastTimer = duration -- 479
end -- 477
function WatchFrontend.prototype.getToastText(self) -- 482
	return self.toastTimer > 0 and self.toastText or "" -- 483
end -- 482
function WatchFrontend.prototype.drawToast(self, uiW) -- 486
	if self.toastTimer <= 0 or self.toastText == "" then -- 486
		return -- 488
	end -- 488
	local alpha = math.min(1, self.toastTimer * 2.4) -- 490
	local cx = uiW * 0.5 -- 491
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 492
	local veilW = math.max( -- 493
		340, -- 493
		math.min( -- 493
			uiW - 80, -- 493
			visualTextWidth(self.toastText, 18) + 84 -- 493
		) -- 493
	) -- 493
	drawSilkVeil( -- 494
		self.uiDraw, -- 494
		self.uiArt, -- 494
		"fe_toast_veil", -- 494
		cx, -- 494
		cy, -- 494
		veilW, -- 494
		40, -- 494
		PALETTE.inkWarm, -- 494
		0.88 * alpha, -- 494
		9 -- 494
	) -- 494
	self.texts:put( -- 495
		"sm", -- 495
		self.toastText, -- 495
		cx, -- 495
		cy, -- 495
		toColor(PALETTE.amberCore), -- 495
		0.5, -- 495
		0.5, -- 495
		"Center", -- 495
		1.4, -- 495
		0.96 * alpha, -- 495
		0.08 -- 495
	) -- 495
end -- 486
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 499
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 499
		return false -- 502
	end -- 502
	local useUiPtr = input.uiInside or input.uiPressed -- 504
	local ____useUiPtr_4 -- 505
	if useUiPtr then -- 505
		____useUiPtr_4 = input.uiInside -- 505
	else -- 505
		____useUiPtr_4 = input.inside -- 505
	end -- 505
	local inside = ____useUiPtr_4 -- 505
	local ____useUiPtr_5 -- 506
	if useUiPtr then -- 506
		____useUiPtr_5 = input.uiPressed -- 506
	else -- 506
		____useUiPtr_5 = input.fire.pressed -- 506
	end -- 506
	local pressed = ____useUiPtr_5 -- 506
	if not inside or not pressed then -- 506
		return false -- 508
	end -- 508
	local uiScale = math.max( -- 510
		0.25, -- 510
		math.min(w / 1280, h / 720) -- 510
	) -- 510
	local rawX = useUiPtr and input.uiX or input.mx -- 511
	local rawY = useUiPtr and input.uiY or input.my -- 512
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 513
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 514
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 515
	return rect.width > 0 and rect:containsPoint(pointer) -- 516
end -- 499
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 520
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 520
		return "none" -- 523
	end -- 523
	local hit = self.hud:getInteractPromptHit() -- 525
	if hit == nil then -- 525
		return "none" -- 527
	end -- 527
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 529
	local ____useUiPtr_6 -- 530
	if useUiPtr then -- 530
		____useUiPtr_6 = input.uiInside -- 530
	else -- 530
		____useUiPtr_6 = input.inside -- 530
	end -- 530
	local inside = ____useUiPtr_6 -- 530
	local ____useUiPtr_7 -- 531
	if useUiPtr then -- 531
		____useUiPtr_7 = input.uiPressed -- 531
	else -- 531
		____useUiPtr_7 = input.fire.pressed -- 531
	end -- 531
	local pressed = ____useUiPtr_7 -- 531
	local ____useUiPtr_8 -- 532
	if useUiPtr then -- 532
		____useUiPtr_8 = input.uiHeld -- 532
	else -- 532
		____useUiPtr_8 = input.fire.held -- 532
	end -- 532
	local held = ____useUiPtr_8 -- 532
	if not inside then -- 532
		return "none" -- 534
	end -- 534
	if hit.mode == "tap" and not pressed then -- 534
		return "none" -- 537
	end -- 537
	if hit.mode == "hold" and not held and not pressed then -- 537
		return "none" -- 540
	end -- 540
	local uiScale = math.max( -- 542
		0.25, -- 542
		math.min(w / 1280, h / 720) -- 542
	) -- 542
	local rawX = useUiPtr and input.uiX or input.mx -- 543
	local rawY = useUiPtr and input.uiY or input.my -- 544
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 545
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 546
end -- 520
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 549
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 550
end -- 549
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 554
	local offers = p:getStoryTalentOffers() -- 555
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 555
		return {} -- 557
	end -- 557
	local uiScale = math.max( -- 559
		0.25, -- 559
		math.min(w / 1280, h / 720) -- 559
	) -- 559
	return self.hud:talentCardRects( -- 560
		w / uiScale, -- 560
		h / uiScale, -- 560
		#offers, -- 560
		touchMode, -- 560
		self.stageVp.safeUi.top -- 560
	) -- 560
end -- 554
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 564
	if not p.escortFailed then -- 564
		return nil -- 566
	end -- 566
	local uiScale = math.max( -- 568
		0.25, -- 568
		math.min(w / 1280, h / 720) -- 568
	) -- 568
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 569
end -- 564
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 573
	if not p.escortFailed then -- 573
		return "" -- 575
	end -- 575
	if input.inputMode == "gamepad" and not input.uiPressed then -- 575
		return "" -- 578
	end -- 578
	local useUiPtr = input.uiInside or input.uiPressed -- 580
	local ____useUiPtr_9 -- 581
	if useUiPtr then -- 581
		____useUiPtr_9 = input.uiInside -- 581
	else -- 581
		____useUiPtr_9 = input.inside -- 581
	end -- 581
	local inside = ____useUiPtr_9 -- 581
	if not inside then -- 581
		return "" -- 583
	end -- 583
	local uiScale = math.max( -- 585
		0.25, -- 585
		math.min(w / 1280, h / 720) -- 585
	) -- 585
	local rawX = useUiPtr and input.uiX or input.mx -- 586
	local rawY = useUiPtr and input.uiY or input.my -- 587
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 588
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 589
	if btns.retry:containsPoint(pointer) then -- 589
		self.roguelikeUi.deathSelected = 0 -- 591
		return "retry" -- 592
	end -- 592
	if btns.title:containsPoint(pointer) then -- 592
		self.roguelikeUi.deathSelected = 1 -- 595
		return "title" -- 596
	end -- 596
	return "" -- 598
end -- 573
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 601
	if kind == "hover" then -- 601
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 603
	elseif kind == "confirm" then -- 603
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 605
	elseif kind == "back" then -- 605
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 607
	elseif kind == "start" then -- 607
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 609
	elseif kind == "pauseOpen" then -- 609
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 611
	elseif kind == "pauseClose" then -- 611
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 613
	elseif kind == "toggle" then -- 613
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 615
	end -- 615
end -- 601
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 620
	self:syncRuntimeHooks() -- 621
	local safeDt = math.min( -- 622
		0.05, -- 622
		math.max(0, dt) -- 622
	) -- 622
	self.time = self.time + safeDt -- 623
	if self.toastTimer > 0 then -- 623
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 625
	end -- 625
	if self.screen == "title" and self.boundPlay ~= nil then -- 625
		self.audio:stopRoomTransient() -- 628
		self.boundPlay = nil -- 629
	end -- 629
	self.audio:update(safeDt) -- 631
	self.xiaoman3d:hide() -- 632
	self.cam.projection = nil -- 633
	self.soundscape:updateMenu(self.screen, self.audio) -- 634
	self:setVisible(true) -- 635
	self:clearAll() -- 636
	local uiScale = self:resizeInterface(w, h) -- 637
	local act = self.menus:updateAndDrawScreen( -- 638
		dt, -- 639
		self.screen, -- 640
		input, -- 641
		self.stage, -- 642
		self.bgDraw, -- 643
		self.bgGlow, -- 644
		self.backdropArt, -- 645
		self.uiArt, -- 646
		self.uiDraw, -- 647
		self.uiInkDraw, -- 648
		self.uiGlow, -- 649
		self.texts, -- 650
		w, -- 651
		h, -- 652
		uiScale, -- 653
		self.stageVp.safeUi -- 654
	) -- 654
	if self.screen == "title" then -- 654
		self.sceneFx:drawTitleAtmosphere( -- 657
			self.bgGlow, -- 657
			self.fgGlow, -- 657
			self.backdropArt, -- 657
			self.worldArt, -- 657
			w, -- 657
			h, -- 657
			self.time -- 657
		) -- 657
	end -- 657
	self:drawToast(w / uiScale) -- 659
	self:finishFrame() -- 660
	return act -- 661
end -- 620
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 665
	local offers = p:getStoryTalentOffers() -- 666
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 666
		return false -- 668
	end -- 668
	if input.inputMode == "gamepad" and not input.uiPressed then -- 668
		return false -- 671
	end -- 671
	local useUiPtr = input.uiInside or input.uiPressed -- 673
	local ____useUiPtr_10 -- 674
	if useUiPtr then -- 674
		____useUiPtr_10 = input.uiInside -- 674
	else -- 674
		____useUiPtr_10 = input.inside -- 674
	end -- 674
	local inside = ____useUiPtr_10 -- 674
	if not inside then -- 674
		return false -- 676
	end -- 676
	local uiScale = math.max( -- 678
		0.25, -- 678
		math.min(w / 1280, h / 720) -- 678
	) -- 678
	local uiW = w / uiScale -- 679
	local uiH = h / uiScale -- 680
	local rawX = useUiPtr and input.uiX or input.mx -- 681
	local rawY = useUiPtr and input.uiY or input.my -- 682
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 683
	local boxes = self.hud:talentCardRects( -- 684
		uiW, -- 684
		uiH, -- 684
		#offers, -- 684
		input:isTouchMode(), -- 684
		self.stageVp.safeUi.top -- 684
	) -- 684
	local i = 0 -- 685
	do -- 685
		i = 0 -- 686
		while i < #boxes do -- 686
			if boxes[i + 1]:containsPoint(pointer) then -- 686
				return p:chooseTalent(i) -- 688
			end -- 688
			i = i + 1 -- 686
		end -- 686
	end -- 686
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 692
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 693
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 694
end -- 665
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 699
	self:syncRuntimeHooks() -- 700
	self:setVisible(true) -- 701
	if self.boundPlay ~= p then -- 701
		self:bindPlay(p, w, h) -- 703
	end -- 703
	local safeDt = math.min( -- 705
		0.05, -- 705
		math.max(0.001, dt) -- 705
	) -- 705
	if self.toastTimer > 0 then -- 705
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 707
	end -- 707
	self.audio:setPaused(p.paused) -- 709
	self.audio:setCameraRef( -- 710
		self.cam.x, -- 710
		w / math.max(0.25, self.cam.ppu) -- 710
	) -- 710
	self.audio:update(safeDt) -- 711
	local ev -- 713
	local worldDt = 0 -- 714
	local uiDt = 0 -- 715
	if not p.paused then -- 715
		ev = self.adapter:sample(p) -- 719
		local ____ev_shotFired_11 -- 720
		if ev.shotFired then -- 720
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 720
		else -- 720
			____ev_shotFired_11 = nil -- 720
		end -- 720
		local shotMuzzle = ____ev_shotFired_11 -- 720
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 721
		self.audio:ingestEvents(ev, p) -- 722
		if ev.playerHit then -- 722
			input:vibrate(0.036) -- 724
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 724
			input:vibrate(0.024) -- 726
		elseif ev.coverDeflect then -- 726
			input:vibrate(0.018) -- 728
		elseif ev.knockPulse then -- 728
			input:vibrate(0.014) -- 730
		end -- 730
	else -- 730
		ev = self.adapter:emptyFrame(p) -- 734
		self.narrative.wipeT = 0 -- 735
	end -- 735
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 738
	if not p.paused then -- 738
		local clampedScale = math.max( -- 740
			0, -- 740
			math.min(2, view.timeScale) -- 740
		) -- 740
		uiDt = safeDt -- 741
		worldDt = safeDt * clampedScale -- 742
	end -- 742
	local uiScale = self:resizeInterface(w, h) -- 745
	local uiW = w / uiScale -- 746
	local uiH = h / uiScale -- 747
	local ctx = { -- 749
		p = p, -- 750
		view = view, -- 751
		events = ev, -- 752
		input = input, -- 753
		cam = self.cam, -- 754
		audio = self.audio, -- 755
		assets = self.worldArt, -- 756
		backdropArt = self.backdropArt, -- 757
		worldArt = self.worldArt, -- 758
		uiArt = self.uiArt, -- 759
		uiMask = self.uiMask, -- 760
		dioramaBg = self.dioramaBg, -- 761
		dioramaWorld = self.dioramaWorld, -- 762
		dioramaFg = self.dioramaFg, -- 763
		texts = self.texts, -- 764
		worldDt = worldDt, -- 765
		uiDt = uiDt, -- 766
		w = w, -- 767
		h = h, -- 768
		uiW = uiW, -- 769
		uiH = uiH, -- 770
		uiScale = uiScale, -- 771
		safeUi = self.stageVp.safeUi, -- 772
		paused = p.paused -- 773
	} -- 773
	local i = 0 -- 777
	do -- 777
		i = 0 -- 778
		while i < #self.plugins do -- 778
			local pl = self.plugins[i + 1] -- 779
			if pl.update ~= nil then -- 779
				pl:update(ctx) -- 781
			end -- 781
			i = i + 1 -- 778
		end -- 778
	end -- 778
	self.roguelikeUi:update(ctx) -- 784
	if not p.paused then -- 784
		self.time = self.time + worldDt -- 787
		self.cam:update(worldDt, p, w, h) -- 788
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 789
		self.audio:setCameraRef( -- 790
			self.cam.x, -- 790
			w / math.max(0.25, self.cam.ppu) -- 790
		) -- 790
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 791
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 792
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 793
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 794
		if view.visualMode == "pixel" then -- 794
			self.sceneFx:update(worldDt, p, self.cam) -- 796
		end -- 796
		self.vfx:update( -- 798
			worldDt, -- 798
			themeOf(p.room.key).ambient -- 798
		) -- 798
		self.hud:update(safeDt, p) -- 799
		self.narrative:update( -- 800
			safeDt, -- 800
			p, -- 800
			ev, -- 800
			input.frameInteractPressed, -- 800
			self.audio -- 800
		) -- 800
	else -- 800
		self.cam:update(0, p, w, h) -- 802
	end -- 802
	self:clearAll() -- 805
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 807
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 808
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 809
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 810
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 811
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 813
	if use3D then -- 813
		local ____temp_12 -- 822
		if towerLive ~= nil then -- 822
			____temp_12 = towerLive.active -- 822
		else -- 822
			____temp_12 = false -- 822
		end -- 822
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 821
		local ____temp_13 -- 828
		if gateDbg ~= nil then -- 828
			____temp_13 = gateDbg.active -- 828
		else -- 828
			____temp_13 = false -- 828
		end -- 828
		local camCue = { -- 820
			tower = ____temp_14, -- 821
			gate = { -- 827
				active = ____temp_13, -- 828
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 829
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 830
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 831
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 832
			}, -- 832
			outside = { -- 834
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 835
				latchOpenT = 0 -- 836
			} -- 836
		} -- 836
		self.xiaoman3d:render( -- 839
			p, -- 839
			self.cam, -- 839
			self.actors, -- 839
			worldDt, -- 839
			w, -- 839
			h, -- 839
			self.stageVp, -- 839
			self.worldOverlayDraw, -- 839
			camCue -- 839
		) -- 839
	else -- 839
		self.xiaoman3d:hide() -- 841
		self.cam.projection = nil -- 842
		local backdropHandled = false -- 845
		do -- 845
			i = 0 -- 846
			while i < #self.plugins do -- 846
				local pl = self.plugins[i + 1] -- 847
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 847
					backdropHandled = true -- 849
				end -- 849
				i = i + 1 -- 846
			end -- 846
		end -- 846
		if not backdropHandled then -- 846
			self.stage:drawBackdrop( -- 853
				self.bgDraw, -- 853
				self.bgGlow, -- 853
				self.backdropArt, -- 853
				p, -- 853
				self.cam, -- 853
				self.time -- 853
			) -- 853
		end -- 853
		if view.visualMode == "pixel" then -- 853
			self.escortWorld:drawBackdropOverlay( -- 856
				self.bgDraw, -- 856
				self.bgGlow, -- 856
				self.backdropArt, -- 856
				p, -- 856
				self.cam, -- 856
				self.time, -- 856
				self.escortTowerDraw -- 856
			) -- 856
			self.sceneFx:drawBackdropFx( -- 857
				self.bgDraw, -- 857
				self.bgGlow, -- 857
				self.backdropArt, -- 857
				p, -- 857
				self.cam -- 857
			) -- 857
		end -- 857
		local worldHandled = false -- 861
		do -- 861
			i = 0 -- 862
			while i < #self.plugins do -- 862
				local pl = self.plugins[i + 1] -- 863
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 863
					worldHandled = true -- 865
				end -- 865
				i = i + 1 -- 862
			end -- 862
		end -- 862
		if not worldHandled then -- 862
			self.stage:drawPlayableWorld( -- 869
				self.groundDraw, -- 870
				self.fgGlow, -- 871
				self.worldArt, -- 872
				p, -- 873
				self.cam, -- 874
				self.time, -- 875
				self.occlusion, -- 876
				worldDt, -- 877
				self.groundArt, -- 878
				self.fgDraw, -- 879
				self.worldOverlayDraw -- 880
			) -- 880
		end -- 880
		local propsHandled = false -- 885
		do -- 885
			i = 0 -- 886
			while i < #self.plugins do -- 886
				local pl = self.plugins[i + 1] -- 887
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 887
					propsHandled = true -- 889
				end -- 889
				i = i + 1 -- 886
			end -- 886
		end -- 886
		if not propsHandled then -- 886
			self.props:drawAll( -- 893
				self.fgDraw, -- 893
				self.fgGlow, -- 893
				self.worldArt, -- 893
				p, -- 893
				self.cam, -- 893
				self.time, -- 893
				self.occlusion, -- 893
				worldDt, -- 893
				self.groundArt -- 893
			) -- 893
		end -- 893
		if view.visualMode == "pixel" then -- 893
			self.escortWorld:drawWorldSetpieces( -- 896
				self.fgDraw, -- 896
				self.fgGlow, -- 896
				self.worldArt, -- 896
				p, -- 896
				view, -- 896
				self.cam, -- 896
				self.time -- 896
			) -- 896
			self.sceneFx:drawWorldFx( -- 897
				self.fgDraw, -- 897
				self.fgGlow, -- 897
				self.worldArt, -- 897
				p, -- 897
				self.cam -- 897
			) -- 897
		end -- 897
		if view.visualMode ~= "museum" then -- 897
			local pose -- 902
			for ____, pl in ipairs(self.plugins) do -- 903
				if pl.drawPartyPose ~= nil then -- 903
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 905
					if pose ~= nil then -- 905
						break -- 906
					end -- 906
				end -- 906
			end -- 906
			self.actors:drawAll( -- 909
				self.worldOverlayDraw, -- 909
				self.fgGlow, -- 909
				self.worldArt, -- 909
				p, -- 909
				self.cam, -- 909
				pose -- 909
			) -- 909
		end -- 909
		do -- 909
			i = 0 -- 911
			while i < #self.plugins do -- 911
				local pl = self.plugins[i + 1] -- 912
				if pl.drawActorsOverlay ~= nil then -- 912
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 914
				end -- 914
				i = i + 1 -- 911
			end -- 911
		end -- 911
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 917
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 920
		if view.visualMode == "pixel" then -- 920
			self.stage:drawForegroundFraming( -- 924
				self.worldOverlayDraw, -- 924
				w, -- 924
				h, -- 924
				p, -- 924
				self.cam -- 924
			) -- 924
			self.escortWorld:drawForegroundFraming( -- 925
				self.worldOverlayDraw, -- 925
				self.fgGlow, -- 925
				self.worldArt, -- 925
				p, -- 925
				self.cam, -- 925
				self.time -- 925
			) -- 925
			self.sceneFx:drawForegroundWeather( -- 926
				self.fgGlow, -- 926
				p, -- 926
				self.cam, -- 926
				w, -- 926
				h -- 926
			) -- 926
		end -- 926
	end -- 926
	self.vfx:drawScreenVfx( -- 929
		self.fgGlow, -- 929
		w, -- 929
		h, -- 929
		p.room.key, -- 929
		not use3D and view.visualMode ~= "pixel" -- 929
	) -- 929
	local action = {type = "none"} -- 932
	if p.paused then -- 932
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 934
		action = self.menus:updateAndDrawPause( -- 938
			safeDt, -- 939
			input, -- 940
			self.uiDraw, -- 941
			self.uiInkDraw, -- 942
			self.uiArt, -- 943
			self.uiGlow, -- 944
			self.texts, -- 945
			uiW, -- 946
			uiH, -- 947
			uiScale, -- 948
			view.assistHintsEnabled, -- 949
			function() -- 950
				local next = self.contract:toggleAssistHints() -- 951
				input.settings.assistHints = next -- 952
				saveControlSettings(input.settings) -- 953
			end, -- 950
			self.stageVp.safeUi, -- 955
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 956
			view.roguelike.active, -- 957
			function() -- 958
				self.roguelikeUi:openLedger() -- 959
			end, -- 958
			canSaveCurrent -- 961
		) -- 961
	else -- 961
		local cutsceneHandled = false -- 965
		do -- 965
			i = 0 -- 966
			while i < #self.plugins do -- 966
				local pl = self.plugins[i + 1] -- 967
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 967
					self.uiDraw, -- 969
					self.uiInkDraw, -- 969
					self.uiArt, -- 969
					self.uiGlow, -- 969
					ctx -- 969
				) then -- 969
					cutsceneHandled = true -- 970
				end -- 970
				i = i + 1 -- 966
			end -- 966
		end -- 966
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 974
		if not cutsceneHandled and not roguelikeModal then -- 974
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 976
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 977
			local ____useHudPtr_15 -- 978
			if useHudPtr then -- 978
				____useHudPtr_15 = input.uiInside -- 978
			else -- 978
				____useHudPtr_15 = input.inside -- 978
			end -- 978
			local hudPtrInside = ____useHudPtr_15 -- 978
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 979
			self.hud:draw( -- 980
				self.uiDraw, -- 981
				self.uiInkDraw, -- 982
				self.uiArt, -- 983
				self.uiGlow, -- 984
				self.texts, -- 985
				p, -- 986
				self.cam, -- 987
				self.vfx, -- 988
				self.narrative.letterbox, -- 989
				uiScale, -- 990
				view.assistHintsEnabled, -- 991
				true, -- 992
				input.inputMode, -- 993
				input.gamepadLayout, -- 994
				self.stageVp.safeUi, -- 995
				input.retryHoldProgress, -- 996
				touchOverlayVisible, -- 997
				hudPtr, -- 998
				hudPtrInside -- 999
			) -- 999
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1001
			local savedBannerT = self.narrative.bannerT -- 1002
			if suppressBanner then -- 1002
				self.narrative.bannerT = 0 -- 1004
			end -- 1004
			self.narrative:draw( -- 1006
				self.uiDraw, -- 1007
				self.uiInkDraw, -- 1008
				self.uiGlow, -- 1009
				self.uiArt, -- 1010
				self.texts, -- 1011
				p, -- 1012
				uiW, -- 1013
				uiH, -- 1014
				view.assistHintsEnabled, -- 1015
				input.inputMode, -- 1016
				input.gamepadLayout, -- 1017
				self.stageVp.safeUi, -- 1018
				self.cam, -- 1019
				uiScale, -- 1020
				self.hud:getInteractPromptHit() ~= nil, -- 1021
				use3D -- 1022
			) -- 1022
			if suppressBanner then -- 1022
				self.narrative.bannerT = savedBannerT -- 1025
			end -- 1025
		elseif cutsceneHandled then -- 1025
			self.narrative:drawCutsceneDialogue( -- 1029
				self.uiDraw, -- 1030
				self.uiInkDraw, -- 1031
				self.uiArt, -- 1032
				self.texts, -- 1033
				p, -- 1034
				uiW, -- 1035
				uiH, -- 1036
				self.stageVp.safeUi, -- 1037
				self.uiGlow -- 1038
			) -- 1038
		end -- 1038
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1042
		do -- 1042
			i = 0 -- 1043
			while i < #self.plugins do -- 1043
				local pl = self.plugins[i + 1] -- 1044
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1044
					self.uiDraw, -- 1046
					self.uiInkDraw, -- 1046
					self.uiArt, -- 1046
					self.uiGlow, -- 1046
					ctx -- 1046
				) then -- 1046
					suppressReticle = true -- 1047
				end -- 1047
				i = i + 1 -- 1043
			end -- 1043
		end -- 1043
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1043
			self.uiDraw, -- 1051
			self.uiInkDraw, -- 1051
			self.uiArt, -- 1051
			self.uiGlow, -- 1051
			ctx -- 1051
		) then -- 1051
			suppressReticle = true -- 1052
		end -- 1052
		if not suppressReticle then -- 1052
			self.hud:drawReticleOverlay( -- 1055
				self.uiInkDraw, -- 1056
				self.uiArt, -- 1057
				self.uiGlow, -- 1058
				p, -- 1059
				self.cam, -- 1060
				self.vfx, -- 1061
				self.narrative.letterbox, -- 1062
				uiScale, -- 1063
				input:isTouchMode() -- 1064
			) -- 1064
		end -- 1064
		if view.isRehearsal then -- 1064
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1070
			drawSilkVeil( -- 1071
				self.uiDraw, -- 1071
				self.uiArt, -- 1071
				"rehearsal_tag_veil", -- 1071
				uiW * 0.5, -- 1071
				uiH - 22 - self.stageVp.safeUi.top, -- 1071
				168, -- 1071
				26, -- 1071
				PALETTE.inkWarm, -- 1071
				0.74, -- 1071
				8 -- 1071
			) -- 1071
			self.texts:put( -- 1072
				"xs", -- 1072
				badgeText, -- 1072
				uiW * 0.5, -- 1072
				uiH - 22 - self.stageVp.safeUi.top, -- 1072
				toColor(PALETTE.amberCore), -- 1072
				0.5, -- 1072
				0.5, -- 1072
				"Center", -- 1072
				1.2, -- 1072
				0.92, -- 1072
				0.08 -- 1072
			) -- 1072
		end -- 1072
	end -- 1072
	self:drawToast(uiW) -- 1076
	self:finishFrame() -- 1077
	return action -- 1078
end -- 699
return ____exports -- 699