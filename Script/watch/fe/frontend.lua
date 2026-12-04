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
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 126
		if rowId == "modeLock" then -- 126
			if inp:isModeLocked() then -- 126
				self:showToast( -- 129
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 129
					2.2 -- 129
				) -- 129
			else -- 129
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 131
			end -- 131
		elseif rowId == "modeSelect" then -- 131
			self:showToast( -- 134
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 134
				2.4 -- 134
			) -- 134
		end -- 134
	end -- 126
	local additive = BlendFunc("SrcAlpha", "One") -- 138
	self.bgDraw = DrawNode() -- 140
	self.bgDraw.order = 10 -- 141
	self.bgDraw:addTo(self.layerRoot) -- 142
	self.escortTowerDraw = DrawNode() -- 145
	self.escortTowerDraw.order = 13 -- 146
	self.escortTowerDraw:addTo(self.layerRoot) -- 147
	self.bgGlow = DrawNode() -- 149
	self.bgGlow.order = 15 -- 150
	self.bgGlow.blendFunc = additive -- 151
	self.bgGlow:addTo(self.layerRoot) -- 152
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 154
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 155
	self.groundDraw = DrawNode() -- 157
	self.groundDraw.order = 20 -- 158
	self.groundDraw:addTo(self.layerRoot) -- 159
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 160
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 161
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 162
	self.worldOverlayDraw = DrawNode() -- 163
	self.worldOverlayDraw.order = 33 -- 164
	self.worldOverlayDraw:addTo(self.layerRoot) -- 165
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 166
	self.fgDraw = DrawNode() -- 168
	self.fgDraw.order = 30 -- 169
	self.fgDraw:addTo(self.layerRoot) -- 170
	self.fgGlow = DrawNode() -- 172
	self.fgGlow.order = 35 -- 173
	self.fgGlow.blendFunc = additive -- 174
	self.fgGlow:addTo(self.layerRoot) -- 175
	self.uiLayer = Node() -- 177
	self.uiLayer.order = 40 -- 178
	self.uiLayer:addTo(self.layerRoot) -- 179
	self.uiDraw = DrawNode() -- 181
	self.uiDraw.order = 0 -- 182
	self.uiDraw:addTo(self.uiLayer) -- 183
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 185
	self.uiInkDraw = DrawNode() -- 187
	self.uiInkDraw.order = 4 -- 188
	self.uiInkDraw:addTo(self.uiLayer) -- 189
	self.uiGlow = DrawNode() -- 191
	self.uiGlow.order = 6 -- 192
	self.uiGlow.blendFunc = additive -- 193
	self.uiGlow:addTo(self.uiLayer) -- 194
	self.uiMask = DrawNode() -- 196
	self.uiMask.order = 8 -- 197
	self.uiMask:addTo(self.uiLayer) -- 198
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 200
	self.roguelikeUi = __TS__New( -- 204
		RoguelikeUiPlugin, -- 204
		self.contract, -- 205
		function() return self.hud.talentSelected end, -- 206
		function(idx) -- 207
			self.hud.talentSelected = idx -- 208
		end -- 207
	) -- 207
	self.hud.roguelikeUiHandled = true -- 211
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 212
		w, -- 213
		h, -- 213
		count, -- 213
		touchMode, -- 213
		safeTop -- 213
	) end -- 213
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 227
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 228
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 229
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 230
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 231
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 232
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 233
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 234
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 235
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 236
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 237
end -- 105
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 241
	local i = 0 -- 242
	do -- 242
		i = 0 -- 243
		while i < #self.plugins do -- 243
			if self.plugins[i + 1].id == plugin.id then -- 243
				self.plugins[i + 1] = plugin -- 245
				self:syncRuntimeHooks() -- 246
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 246
					plugin:onBindPlay( -- 248
						self.boundPlay, -- 248
						self.contract:peekSnapshot(self.boundPlay) -- 248
					) -- 248
				end -- 248
				return -- 250
			end -- 250
			i = i + 1 -- 243
		end -- 243
	end -- 243
	local ____self_plugins_0 = self.plugins -- 243
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 253
	self:syncRuntimeHooks() -- 254
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 254
		plugin:onBindPlay( -- 256
			self.boundPlay, -- 256
			self.contract:peekSnapshot(self.boundPlay) -- 256
		) -- 256
	end -- 256
end -- 241
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 261
	local w = 0 -- 262
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #self.plugins do -- 264
			if self.plugins[i + 1].id ~= id then -- 264
				self.plugins[w + 1] = self.plugins[i + 1] -- 266
				w = w + 1 -- 267
			end -- 267
			i = i + 1 -- 264
		end -- 264
	end -- 264
	__TS__ArraySetLength(self.plugins, w) -- 264
	self:syncRuntimeHooks() -- 271
end -- 261
function WatchFrontend.prototype.getPlugin(self, id) -- 275
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 275
		return self.roguelikeUi -- 277
	end -- 277
	local i = 0 -- 279
	do -- 279
		i = 0 -- 280
		while i < #self.plugins do -- 280
			if self.plugins[i + 1].id == id then -- 280
				return self.plugins[i + 1] -- 282
			end -- 282
			i = i + 1 -- 280
		end -- 280
	end -- 280
	return nil -- 285
end -- 275
function WatchFrontend.prototype.getPlugins(self) -- 288
	return self.plugins -- 289
end -- 288
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 293
	local pl = self:getPlugin("fe-02-reload-wheel") -- 294
	if pl == nil or pl.getState == nil then -- 294
		return nil -- 296
	end -- 296
	local st = pl:getState() -- 298
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 299
end -- 293
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 302
	local pl = self:getPlugin("fe-02-craft-bench") -- 303
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 304
end -- 302
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 307
	local pl = self:getPlugin("fe-02-craft-bench") -- 308
	local ____temp_1 -- 309
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 309
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 309
	else -- 309
		____temp_1 = false -- 309
	end -- 309
	return ____temp_1 -- 309
end -- 307
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 312
	local pl = self:getPlugin("fe-02-craft-bench") -- 313
	local ____temp_2 -- 314
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 314
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 314
	else -- 314
		____temp_2 = false -- 314
	end -- 314
	return ____temp_2 -- 314
end -- 312
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 322
	local g = _G -- 323
	local ____temp_3 -- 324
	if g.package ~= nil then -- 324
		____temp_3 = g.package.loaded -- 324
	else -- 324
		____temp_3 = nil -- 324
	end -- 324
	local loaded = ____temp_3 -- 324
	if loaded == nil then -- 324
		return -- 326
	end -- 326
	local rawFe = loaded["watch.fe"] -- 328
	if rawFe ~= nil and type(rawFe) == "table" then -- 328
		local watchFe = rawFe -- 330
		if watchFe.contract ~= self.contract then -- 330
			watchFe.contract = self.contract -- 332
			watchFe.audio = self.audio -- 333
			watchFe.soundscape = self.soundscape -- 334
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 335
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 336
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 337
		end -- 337
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 339
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 340
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 341
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 342
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 343
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 344
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 345
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 346
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 347
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 348
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 349
		watchFe.roguelikeUi = self.roguelikeUi -- 350
	end -- 350
end -- 322
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 354
	local scale = math.max( -- 355
		0.25, -- 355
		math.min(w / 1280, h / 720) -- 355
	) -- 355
	self.uiLayer.scaleX = scale -- 356
	self.uiLayer.scaleY = scale -- 357
	return scale -- 358
end -- 354
function WatchFrontend.prototype.setVisible(self, v) -- 362
	self.layerRoot.visible = v -- 363
	self.stageMatte.visible = v -- 364
	if not v then -- 364
		self.xiaoman3d:hide() -- 366
		self.cam.projection = nil -- 367
		self.texts:hideAll() -- 368
	end -- 368
end -- 362
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 373
	self:syncRuntimeHooks() -- 374
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 375
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 376
	self.boundPlay = p -- 377
	p.useEscortDeathSummary = true -- 378
	p:openTalentDraft() -- 379
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 380
	self.xiaoman3d:hide() -- 381
	self.cam.projection = nil -- 382
	self.cam:snap(p, w, h) -- 383
	self.adapter:reset(p) -- 384
	self.contract:resetForRoom(p) -- 385
	self.audio:stopRoomTransient() -- 386
	self.soundscape:resetForRoom(p) -- 387
	self.actors:reset(p) -- 388
	self.sceneFx:reset(p.room.key) -- 389
	self.occlusion:reset() -- 390
	self.vfx:reset() -- 391
	self.hud:reset(p) -- 392
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 393
	local initView = self.contract:peekSnapshot(p) -- 395
	if #self.plugins > 0 then -- 395
		local i = 0 -- 397
		do -- 397
			i = 0 -- 398
			while i < #self.plugins do -- 398
				local pl = self.plugins[i + 1] -- 399
				if pl.onBindPlay ~= nil then -- 399
					pl:onBindPlay(p, initView) -- 401
				end -- 401
				i = i + 1 -- 398
			end -- 398
		end -- 398
	end -- 398
	self.roguelikeUi:onBindPlay(p, initView) -- 405
end -- 373
function WatchFrontend.prototype.clearAll(self) -- 408
	self.bgDraw:clear() -- 409
	self.escortTowerDraw:clear() -- 410
	self.bgGlow:clear() -- 411
	self.groundDraw:clear() -- 412
	self.fgDraw:clear() -- 413
	self.worldOverlayDraw:clear() -- 414
	self.fgGlow:clear() -- 415
	self.uiDraw:clear() -- 416
	self.uiInkDraw:clear() -- 417
	self.uiGlow:clear() -- 418
	self.uiMask:clear() -- 419
	self.backdropArt:beginFrame() -- 420
	self.groundArt:beginFrame() -- 421
	self.dioramaBg:beginFrame() -- 422
	self.dioramaWorld:beginFrame() -- 423
	self.dioramaFg:beginFrame() -- 424
	self.worldArt:beginFrame() -- 425
	self.uiArt:beginFrame() -- 426
	self.texts:beginFrame() -- 427
end -- 408
function WatchFrontend.prototype.finishFrame(self) -- 430
	self.backdropArt:endFrame() -- 431
	self.groundArt:endFrame() -- 432
	self.dioramaBg:endFrame() -- 433
	self.dioramaWorld:endFrame() -- 434
	self.dioramaFg:endFrame() -- 435
	self.worldArt:endFrame() -- 436
	self.uiArt:endFrame() -- 437
	self.texts:endFrame() -- 438
end -- 430
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 442
	self.stageVp = vp -- 443
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 444
	self:drawStageMatte(vp) -- 445
end -- 442
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 449
	self.stageMatte:clear() -- 450
	local sx = vp.stageX -- 451
	local sy = vp.stageY -- 452
	local sw = vp.stageW -- 453
	local sh = vp.stageH -- 454
	local rightX = sx + sw -- 455
	local topY = sy + sh -- 456
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 456
		return -- 458
	end -- 458
	local ink = toColor(PALETTE.inkVoid, 255) -- 460
	local line = toColor(PALETTE.silkDim, 92) -- 461
	if sx > 0 then -- 461
		self.stageMatte:drawRect( -- 463
			Rect(0, 0, sx, vp.fullH), -- 463
			ink -- 463
		) -- 463
	end -- 463
	if rightX < vp.fullW then -- 463
		self.stageMatte:drawRect( -- 466
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 466
			ink -- 466
		) -- 466
	end -- 466
	if sy > 0 then -- 466
		self.stageMatte:drawRect( -- 469
			Rect(sx, 0, sw, sy), -- 469
			ink -- 469
		) -- 469
	end -- 469
	if topY < vp.fullH then -- 469
		self.stageMatte:drawRect( -- 472
			Rect(sx, topY, sw, vp.fullH - topY), -- 472
			ink -- 472
		) -- 472
	end -- 472
	if not vp.isPortrait then -- 472
		if sx > 0 or rightX < vp.fullW then -- 472
			self.stageMatte:drawSegment( -- 476
				Vec2(sx, sy), -- 476
				Vec2(sx, topY), -- 476
				1, -- 476
				line -- 476
			) -- 476
			self.stageMatte:drawSegment( -- 477
				Vec2(rightX, sy), -- 477
				Vec2(rightX, topY), -- 477
				1, -- 477
				line -- 477
			) -- 477
		end -- 477
		if sy > 0 or topY < vp.fullH then -- 477
			self.stageMatte:drawSegment( -- 480
				Vec2(sx, sy), -- 480
				Vec2(rightX, sy), -- 480
				1, -- 480
				line -- 480
			) -- 480
			self.stageMatte:drawSegment( -- 481
				Vec2(sx, topY), -- 481
				Vec2(rightX, topY), -- 481
				1, -- 481
				line -- 481
			) -- 481
		end -- 481
	end -- 481
end -- 449
function WatchFrontend.prototype.showToast(self, text, duration) -- 487
	if duration == nil then -- 487
		duration = 1.8 -- 487
	end -- 487
	self.toastText = text -- 488
	self.toastTimer = duration -- 489
end -- 487
function WatchFrontend.prototype.getToastText(self) -- 492
	return self.toastTimer > 0 and self.toastText or "" -- 493
end -- 492
function WatchFrontend.prototype.drawToast(self, uiW) -- 496
	if self.toastTimer <= 0 or self.toastText == "" then -- 496
		return -- 498
	end -- 498
	local alpha = math.min(1, self.toastTimer * 2.4) -- 500
	local cx = uiW * 0.5 -- 501
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 502
	local veilW = math.max( -- 503
		340, -- 503
		math.min( -- 503
			uiW - 80, -- 503
			visualTextWidth(self.toastText, 18) + 84 -- 503
		) -- 503
	) -- 503
	drawSilkVeil( -- 504
		self.uiDraw, -- 504
		self.uiArt, -- 504
		"fe_toast_veil", -- 504
		cx, -- 504
		cy, -- 504
		veilW, -- 504
		40, -- 504
		PALETTE.inkWarm, -- 504
		0.88 * alpha, -- 504
		9 -- 504
	) -- 504
	self.texts:put( -- 505
		"sm", -- 505
		self.toastText, -- 505
		cx, -- 505
		cy, -- 505
		toColor(PALETTE.amberCore), -- 505
		0.5, -- 505
		0.5, -- 505
		"Center", -- 505
		1.4, -- 505
		0.96 * alpha, -- 505
		0.08 -- 505
	) -- 505
end -- 496
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 509
	local uiScale = math.max( -- 510
		0.25, -- 510
		math.min(w / 1280, h / 720) -- 510
	) -- 510
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 511
end -- 509
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 515
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 515
		return false -- 518
	end -- 518
	local useUiPtr = input.uiInside or input.uiPressed -- 520
	local ____useUiPtr_4 -- 521
	if useUiPtr then -- 521
		____useUiPtr_4 = input.uiInside -- 521
	else -- 521
		____useUiPtr_4 = input.inside -- 521
	end -- 521
	local inside = ____useUiPtr_4 -- 521
	local ____useUiPtr_5 -- 522
	if useUiPtr then -- 522
		____useUiPtr_5 = input.uiPressed -- 522
	else -- 522
		____useUiPtr_5 = input.fire.pressed -- 522
	end -- 522
	local pressed = ____useUiPtr_5 -- 522
	if not inside or not pressed then -- 522
		return false -- 524
	end -- 524
	local uiScale = math.max( -- 526
		0.25, -- 526
		math.min(w / 1280, h / 720) -- 526
	) -- 526
	local rawX = useUiPtr and input.uiX or input.mx -- 527
	local rawY = useUiPtr and input.uiY or input.my -- 528
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 529
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 530
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 531
	return rect.width > 0 and rect:containsPoint(pointer) -- 532
end -- 515
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 536
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 536
		return "none" -- 539
	end -- 539
	local hit = self.hud:getInteractPromptHit() -- 541
	if hit == nil then -- 541
		return "none" -- 543
	end -- 543
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 545
	local ____useUiPtr_6 -- 546
	if useUiPtr then -- 546
		____useUiPtr_6 = input.uiInside -- 546
	else -- 546
		____useUiPtr_6 = input.inside -- 546
	end -- 546
	local inside = ____useUiPtr_6 -- 546
	local ____useUiPtr_7 -- 547
	if useUiPtr then -- 547
		____useUiPtr_7 = input.uiPressed -- 547
	else -- 547
		____useUiPtr_7 = input.fire.pressed -- 547
	end -- 547
	local pressed = ____useUiPtr_7 -- 547
	local ____useUiPtr_8 -- 548
	if useUiPtr then -- 548
		____useUiPtr_8 = input.uiHeld -- 548
	else -- 548
		____useUiPtr_8 = input.fire.held -- 548
	end -- 548
	local held = ____useUiPtr_8 -- 548
	if not inside then -- 548
		return "none" -- 550
	end -- 550
	if hit.mode == "tap" and not pressed then -- 550
		return "none" -- 553
	end -- 553
	if hit.mode == "hold" and not held and not pressed then -- 553
		return "none" -- 556
	end -- 556
	local uiScale = math.max( -- 558
		0.25, -- 558
		math.min(w / 1280, h / 720) -- 558
	) -- 558
	local rawX = useUiPtr and input.uiX or input.mx -- 559
	local rawY = useUiPtr and input.uiY or input.my -- 560
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 561
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 562
end -- 536
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 565
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 566
end -- 565
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 570
	local offers = p:getStoryTalentOffers() -- 571
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 571
		return {} -- 573
	end -- 573
	local uiScale = math.max( -- 575
		0.25, -- 575
		math.min(w / 1280, h / 720) -- 575
	) -- 575
	return self.hud:talentCardRects( -- 576
		w / uiScale, -- 576
		h / uiScale, -- 576
		#offers, -- 576
		touchMode, -- 576
		self.stageVp.safeUi.top -- 576
	) -- 576
end -- 570
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 580
	if not p.escortFailed then -- 580
		return nil -- 582
	end -- 582
	local uiScale = math.max( -- 584
		0.25, -- 584
		math.min(w / 1280, h / 720) -- 584
	) -- 584
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 585
end -- 580
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 589
	if not p.escortFailed then -- 589
		return "" -- 591
	end -- 591
	if input.inputMode == "gamepad" and not input.uiPressed then -- 591
		return "" -- 594
	end -- 594
	local useUiPtr = input.uiInside or input.uiPressed -- 596
	local ____useUiPtr_9 -- 597
	if useUiPtr then -- 597
		____useUiPtr_9 = input.uiInside -- 597
	else -- 597
		____useUiPtr_9 = input.inside -- 597
	end -- 597
	local inside = ____useUiPtr_9 -- 597
	if not inside then -- 597
		return "" -- 599
	end -- 599
	local uiScale = math.max( -- 601
		0.25, -- 601
		math.min(w / 1280, h / 720) -- 601
	) -- 601
	local rawX = useUiPtr and input.uiX or input.mx -- 602
	local rawY = useUiPtr and input.uiY or input.my -- 603
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 604
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 605
	if btns.retry:containsPoint(pointer) then -- 605
		self.roguelikeUi.deathSelected = 0 -- 607
		return "retry" -- 608
	end -- 608
	if btns.title:containsPoint(pointer) then -- 608
		self.roguelikeUi.deathSelected = 1 -- 611
		return "title" -- 612
	end -- 612
	return "" -- 614
end -- 589
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 617
	if kind == "hover" then -- 617
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 619
	elseif kind == "confirm" then -- 619
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 621
	elseif kind == "back" then -- 621
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 623
	elseif kind == "start" then -- 623
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 625
	elseif kind == "pauseOpen" then -- 625
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 627
	elseif kind == "pauseClose" then -- 627
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 629
	elseif kind == "toggle" then -- 629
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 631
	end -- 631
end -- 617
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 636
	self:syncRuntimeHooks() -- 637
	local safeDt = math.min( -- 638
		0.05, -- 638
		math.max(0, dt) -- 638
	) -- 638
	self.time = self.time + safeDt -- 639
	if self.toastTimer > 0 then -- 639
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 641
	end -- 641
	if self.screen == "title" and self.boundPlay ~= nil then -- 641
		self.audio:stopRoomTransient() -- 644
		self.boundPlay = nil -- 645
	end -- 645
	self.audio:update(safeDt) -- 647
	self.xiaoman3d:hide() -- 648
	self.cam.projection = nil -- 649
	self.soundscape:updateMenu(self.screen, self.audio) -- 650
	self:setVisible(true) -- 651
	self:clearAll() -- 652
	local uiScale = self:resizeInterface(w, h) -- 653
	local act = self.menus:updateAndDrawScreen( -- 654
		dt, -- 655
		self.screen, -- 656
		input, -- 657
		self.stage, -- 658
		self.bgDraw, -- 659
		self.bgGlow, -- 660
		self.backdropArt, -- 661
		self.uiArt, -- 662
		self.uiDraw, -- 663
		self.uiInkDraw, -- 664
		self.uiGlow, -- 665
		self.texts, -- 666
		w, -- 667
		h, -- 668
		uiScale, -- 669
		self.stageVp.safeUi -- 670
	) -- 670
	if self.screen == "title" then -- 670
		self.sceneFx:drawTitleAtmosphere( -- 673
			self.bgGlow, -- 673
			self.fgGlow, -- 673
			self.backdropArt, -- 673
			self.worldArt, -- 673
			w, -- 673
			h, -- 673
			self.time -- 673
		) -- 673
	end -- 673
	self:drawToast(w / uiScale) -- 675
	self:finishFrame() -- 676
	return act -- 677
end -- 636
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 681
	local offers = p:getStoryTalentOffers() -- 682
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 682
		return false -- 684
	end -- 684
	if input.inputMode == "gamepad" and not input.uiPressed then -- 684
		return false -- 687
	end -- 687
	local useUiPtr = input.uiInside or input.uiPressed -- 689
	local ____useUiPtr_10 -- 690
	if useUiPtr then -- 690
		____useUiPtr_10 = input.uiInside -- 690
	else -- 690
		____useUiPtr_10 = input.inside -- 690
	end -- 690
	local inside = ____useUiPtr_10 -- 690
	if not inside then -- 690
		return false -- 692
	end -- 692
	local uiScale = math.max( -- 694
		0.25, -- 694
		math.min(w / 1280, h / 720) -- 694
	) -- 694
	local uiW = w / uiScale -- 695
	local uiH = h / uiScale -- 696
	local rawX = useUiPtr and input.uiX or input.mx -- 697
	local rawY = useUiPtr and input.uiY or input.my -- 698
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 699
	local boxes = self.hud:talentCardRects( -- 700
		uiW, -- 700
		uiH, -- 700
		#offers, -- 700
		input:isTouchMode(), -- 700
		self.stageVp.safeUi.top -- 700
	) -- 700
	local i = 0 -- 701
	do -- 701
		i = 0 -- 702
		while i < #boxes do -- 702
			if boxes[i + 1]:containsPoint(pointer) then -- 702
				return p:chooseTalent(i) -- 704
			end -- 704
			i = i + 1 -- 702
		end -- 702
	end -- 702
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 708
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 709
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 710
end -- 681
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 715
	self:syncRuntimeHooks() -- 716
	self:setVisible(true) -- 717
	if self.boundPlay ~= p then -- 717
		self:bindPlay(p, w, h) -- 719
	end -- 719
	local safeDt = math.min( -- 721
		0.05, -- 721
		math.max(0.001, dt) -- 721
	) -- 721
	if self.toastTimer > 0 then -- 721
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 723
	end -- 723
	self.audio:setPaused(p.paused) -- 725
	self.audio:setCameraRef( -- 726
		self.cam.x, -- 726
		w / math.max(0.25, self.cam.ppu) -- 726
	) -- 726
	self.audio:update(safeDt) -- 727
	local ev -- 729
	local worldDt = 0 -- 730
	local uiDt = 0 -- 731
	if not p.paused then -- 731
		ev = self.adapter:sample(p) -- 735
		local ____ev_shotFired_11 -- 736
		if ev.shotFired then -- 736
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 736
		else -- 736
			____ev_shotFired_11 = nil -- 736
		end -- 736
		local shotMuzzle = ____ev_shotFired_11 -- 736
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 737
		self.audio:ingestEvents(ev, p) -- 738
		if ev.playerHit then -- 738
			input:vibrate(0.036) -- 740
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 740
			input:vibrate(0.024) -- 742
		elseif ev.coverDeflect then -- 742
			input:vibrate(0.018) -- 744
		elseif ev.knockPulse then -- 744
			input:vibrate(0.014) -- 746
		end -- 746
	else -- 746
		ev = self.adapter:emptyFrame(p) -- 750
		self.narrative.wipeT = 0 -- 751
	end -- 751
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 754
	if not p.paused then -- 754
		local clampedScale = math.max( -- 756
			0, -- 756
			math.min(2, view.timeScale) -- 756
		) -- 756
		uiDt = safeDt -- 757
		worldDt = safeDt * clampedScale -- 758
	end -- 758
	local uiScale = self:resizeInterface(w, h) -- 761
	local uiW = w / uiScale -- 762
	local uiH = h / uiScale -- 763
	local ctx = { -- 765
		p = p, -- 766
		view = view, -- 767
		events = ev, -- 768
		input = input, -- 769
		cam = self.cam, -- 770
		audio = self.audio, -- 771
		assets = self.worldArt, -- 772
		backdropArt = self.backdropArt, -- 773
		worldArt = self.worldArt, -- 774
		uiArt = self.uiArt, -- 775
		uiMask = self.uiMask, -- 776
		dioramaBg = self.dioramaBg, -- 777
		dioramaWorld = self.dioramaWorld, -- 778
		dioramaFg = self.dioramaFg, -- 779
		texts = self.texts, -- 780
		worldDt = worldDt, -- 781
		uiDt = uiDt, -- 782
		w = w, -- 783
		h = h, -- 784
		uiW = uiW, -- 785
		uiH = uiH, -- 786
		uiScale = uiScale, -- 787
		safeUi = self.stageVp.safeUi, -- 788
		paused = p.paused -- 789
	} -- 789
	local i = 0 -- 793
	do -- 793
		i = 0 -- 794
		while i < #self.plugins do -- 794
			local pl = self.plugins[i + 1] -- 795
			if pl.update ~= nil then -- 795
				pl:update(ctx) -- 797
			end -- 797
			i = i + 1 -- 794
		end -- 794
	end -- 794
	self.roguelikeUi:update(ctx) -- 800
	if not p.paused then -- 800
		self.time = self.time + worldDt -- 803
		self.cam:update(worldDt, p, w, h) -- 804
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 805
		self.audio:setCameraRef( -- 806
			self.cam.x, -- 806
			w / math.max(0.25, self.cam.ppu) -- 806
		) -- 806
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 807
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 808
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 809
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 810
		if view.visualMode == "pixel" then -- 810
			self.sceneFx:update(worldDt, p, self.cam) -- 812
		end -- 812
		self.vfx:update( -- 814
			worldDt, -- 814
			themeOf(p.room.key).ambient -- 814
		) -- 814
		self.hud:update(safeDt, p) -- 815
		self.narrative:update( -- 816
			safeDt, -- 816
			p, -- 816
			ev, -- 816
			input.frameInteractPressed, -- 816
			self.audio -- 816
		) -- 816
	else -- 816
		self.cam:update(0, p, w, h) -- 818
	end -- 818
	self:clearAll() -- 821
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 823
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 824
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 825
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 826
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 827
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 829
	if use3D then -- 829
		local ____temp_12 -- 838
		if towerLive ~= nil then -- 838
			____temp_12 = towerLive.active -- 838
		else -- 838
			____temp_12 = false -- 838
		end -- 838
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 837
		local ____temp_13 -- 844
		if gateDbg ~= nil then -- 844
			____temp_13 = gateDbg.active -- 844
		else -- 844
			____temp_13 = false -- 844
		end -- 844
		local camCue = { -- 836
			tower = ____temp_14, -- 837
			gate = { -- 843
				active = ____temp_13, -- 844
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 845
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 846
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 847
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 848
			}, -- 848
			outside = { -- 850
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 851
				latchOpenT = 0 -- 852
			} -- 852
		} -- 852
		self.xiaoman3d:render( -- 855
			p, -- 855
			self.cam, -- 855
			self.actors, -- 855
			worldDt, -- 855
			w, -- 855
			h, -- 855
			self.stageVp, -- 855
			self.worldOverlayDraw, -- 855
			camCue -- 855
		) -- 855
	else -- 855
		self.xiaoman3d:hide() -- 857
		self.cam.projection = nil -- 858
		local backdropHandled = false -- 861
		do -- 861
			i = 0 -- 862
			while i < #self.plugins do -- 862
				local pl = self.plugins[i + 1] -- 863
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 863
					backdropHandled = true -- 865
				end -- 865
				i = i + 1 -- 862
			end -- 862
		end -- 862
		if not backdropHandled then -- 862
			self.stage:drawBackdrop( -- 869
				self.bgDraw, -- 869
				self.bgGlow, -- 869
				self.backdropArt, -- 869
				p, -- 869
				self.cam, -- 869
				self.time -- 869
			) -- 869
		end -- 869
		if view.visualMode == "pixel" then -- 869
			self.escortWorld:drawBackdropOverlay( -- 872
				self.bgDraw, -- 872
				self.bgGlow, -- 872
				self.backdropArt, -- 872
				p, -- 872
				self.cam, -- 872
				self.time, -- 872
				self.escortTowerDraw -- 872
			) -- 872
			self.sceneFx:drawBackdropFx( -- 873
				self.bgDraw, -- 873
				self.bgGlow, -- 873
				self.backdropArt, -- 873
				p, -- 873
				self.cam -- 873
			) -- 873
		end -- 873
		local worldHandled = false -- 877
		do -- 877
			i = 0 -- 878
			while i < #self.plugins do -- 878
				local pl = self.plugins[i + 1] -- 879
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 879
					worldHandled = true -- 881
				end -- 881
				i = i + 1 -- 878
			end -- 878
		end -- 878
		if not worldHandled then -- 878
			self.stage:drawPlayableWorld( -- 885
				self.groundDraw, -- 886
				self.fgGlow, -- 887
				self.worldArt, -- 888
				p, -- 889
				self.cam, -- 890
				self.time, -- 891
				self.occlusion, -- 892
				worldDt, -- 893
				self.groundArt, -- 894
				self.fgDraw, -- 895
				self.worldOverlayDraw -- 896
			) -- 896
		end -- 896
		local propsHandled = false -- 901
		do -- 901
			i = 0 -- 902
			while i < #self.plugins do -- 902
				local pl = self.plugins[i + 1] -- 903
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 903
					propsHandled = true -- 905
				end -- 905
				i = i + 1 -- 902
			end -- 902
		end -- 902
		if not propsHandled then -- 902
			self.props:drawAll( -- 909
				self.fgDraw, -- 909
				self.fgGlow, -- 909
				self.worldArt, -- 909
				p, -- 909
				self.cam, -- 909
				self.time, -- 909
				self.occlusion, -- 909
				worldDt, -- 909
				self.groundArt -- 909
			) -- 909
		end -- 909
		if view.visualMode == "pixel" then -- 909
			self.escortWorld:drawWorldSetpieces( -- 912
				self.fgDraw, -- 912
				self.fgGlow, -- 912
				self.worldArt, -- 912
				p, -- 912
				view, -- 912
				self.cam, -- 912
				self.time -- 912
			) -- 912
			self.sceneFx:drawWorldFx( -- 913
				self.fgDraw, -- 913
				self.fgGlow, -- 913
				self.worldArt, -- 913
				p, -- 913
				self.cam -- 913
			) -- 913
		end -- 913
		if view.visualMode ~= "museum" then -- 913
			local pose -- 918
			for ____, pl in ipairs(self.plugins) do -- 919
				if pl.drawPartyPose ~= nil then -- 919
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 921
					if pose ~= nil then -- 921
						break -- 922
					end -- 922
				end -- 922
			end -- 922
			self.actors:drawAll( -- 925
				self.worldOverlayDraw, -- 925
				self.fgGlow, -- 925
				self.worldArt, -- 925
				p, -- 925
				self.cam, -- 925
				pose -- 925
			) -- 925
		end -- 925
		do -- 925
			i = 0 -- 927
			while i < #self.plugins do -- 927
				local pl = self.plugins[i + 1] -- 928
				if pl.drawActorsOverlay ~= nil then -- 928
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 930
				end -- 930
				i = i + 1 -- 927
			end -- 927
		end -- 927
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 933
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 936
		if view.visualMode == "pixel" then -- 936
			self.stage:drawForegroundFraming( -- 940
				self.worldOverlayDraw, -- 940
				w, -- 940
				h, -- 940
				p, -- 940
				self.cam -- 940
			) -- 940
			self.escortWorld:drawForegroundFraming( -- 941
				self.worldOverlayDraw, -- 941
				self.fgGlow, -- 941
				self.worldArt, -- 941
				p, -- 941
				self.cam, -- 941
				self.time -- 941
			) -- 941
			self.sceneFx:drawForegroundWeather( -- 942
				self.fgGlow, -- 942
				p, -- 942
				self.cam, -- 942
				w, -- 942
				h -- 942
			) -- 942
		end -- 942
	end -- 942
	self.vfx:drawScreenVfx( -- 945
		self.fgGlow, -- 945
		w, -- 945
		h, -- 945
		p.room.key, -- 945
		not use3D and view.visualMode ~= "pixel" -- 945
	) -- 945
	local action = {type = "none"} -- 948
	if p.paused then -- 948
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 950
		action = self.menus:updateAndDrawPause( -- 954
			safeDt, -- 955
			input, -- 956
			self.uiDraw, -- 957
			self.uiInkDraw, -- 958
			self.uiArt, -- 959
			self.uiGlow, -- 960
			self.texts, -- 961
			uiW, -- 962
			uiH, -- 963
			uiScale, -- 964
			view.assistHintsEnabled, -- 965
			function() -- 966
				local next = self.contract:toggleAssistHints() -- 967
				input.settings.assistHints = next -- 968
				saveControlSettings(input.settings) -- 969
			end, -- 966
			self.stageVp.safeUi, -- 971
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 972
			view.roguelike.active, -- 973
			function() -- 974
				self.roguelikeUi:openLedger() -- 975
			end, -- 974
			canSaveCurrent -- 977
		) -- 977
	else -- 977
		local cutsceneHandled = false -- 981
		do -- 981
			i = 0 -- 982
			while i < #self.plugins do -- 982
				local pl = self.plugins[i + 1] -- 983
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 983
					self.uiDraw, -- 985
					self.uiInkDraw, -- 985
					self.uiArt, -- 985
					self.uiGlow, -- 985
					ctx -- 985
				) then -- 985
					cutsceneHandled = true -- 986
				end -- 986
				i = i + 1 -- 982
			end -- 982
		end -- 982
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 990
		if not cutsceneHandled and not roguelikeModal then -- 990
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 992
			local ____touchOverlayVisible_15 -- 993
			if touchOverlayVisible then -- 993
				____touchOverlayVisible_15 = input:getTouchPauseAvoidUi() -- 993
			else -- 993
				____touchOverlayVisible_15 = 0 -- 993
			end -- 993
			local touchPauseAvoidUi = ____touchOverlayVisible_15 -- 993
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 994
			local ____useHudPtr_16 -- 995
			if useHudPtr then -- 995
				____useHudPtr_16 = input.uiInside -- 995
			else -- 995
				____useHudPtr_16 = input.inside -- 995
			end -- 995
			local hudPtrInside = ____useHudPtr_16 -- 995
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 996
			self.hud:draw( -- 997
				self.uiDraw, -- 998
				self.uiInkDraw, -- 999
				self.uiArt, -- 1000
				self.uiGlow, -- 1001
				self.texts, -- 1002
				p, -- 1003
				self.cam, -- 1004
				self.vfx, -- 1005
				self.narrative.letterbox, -- 1006
				uiScale, -- 1007
				view.assistHintsEnabled, -- 1008
				true, -- 1009
				input.inputMode, -- 1010
				input.gamepadLayout, -- 1011
				self.stageVp.safeUi, -- 1012
				input.retryHoldProgress, -- 1013
				touchOverlayVisible, -- 1014
				hudPtr, -- 1015
				hudPtrInside, -- 1016
				touchPauseAvoidUi -- 1017
			) -- 1017
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1019
			local savedBannerT = self.narrative.bannerT -- 1020
			if suppressBanner then -- 1020
				self.narrative.bannerT = 0 -- 1022
			end -- 1022
			self.narrative:draw( -- 1024
				self.uiDraw, -- 1025
				self.uiInkDraw, -- 1026
				self.uiGlow, -- 1027
				self.uiArt, -- 1028
				self.texts, -- 1029
				p, -- 1030
				uiW, -- 1031
				uiH, -- 1032
				view.assistHintsEnabled, -- 1033
				input.inputMode, -- 1034
				input.gamepadLayout, -- 1035
				self.stageVp.safeUi, -- 1036
				self.cam, -- 1037
				uiScale, -- 1038
				self.hud:getInteractPromptHit() ~= nil, -- 1039
				use3D -- 1040
			) -- 1040
			if suppressBanner then -- 1040
				self.narrative.bannerT = savedBannerT -- 1043
			end -- 1043
		elseif cutsceneHandled then -- 1043
			self.narrative:drawCutsceneDialogue( -- 1047
				self.uiDraw, -- 1048
				self.uiInkDraw, -- 1049
				self.uiArt, -- 1050
				self.texts, -- 1051
				p, -- 1052
				uiW, -- 1053
				uiH, -- 1054
				self.stageVp.safeUi, -- 1055
				self.uiGlow -- 1056
			) -- 1056
		end -- 1056
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1060
		do -- 1060
			i = 0 -- 1061
			while i < #self.plugins do -- 1061
				local pl = self.plugins[i + 1] -- 1062
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1062
					self.uiDraw, -- 1064
					self.uiInkDraw, -- 1064
					self.uiArt, -- 1064
					self.uiGlow, -- 1064
					ctx -- 1064
				) then -- 1064
					suppressReticle = true -- 1065
				end -- 1065
				i = i + 1 -- 1061
			end -- 1061
		end -- 1061
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1061
			self.uiDraw, -- 1069
			self.uiInkDraw, -- 1069
			self.uiArt, -- 1069
			self.uiGlow, -- 1069
			ctx -- 1069
		) then -- 1069
			suppressReticle = true -- 1070
		end -- 1070
		if not suppressReticle then -- 1070
			self.hud:drawReticleOverlay( -- 1073
				self.uiInkDraw, -- 1074
				self.uiArt, -- 1075
				self.uiGlow, -- 1076
				p, -- 1077
				self.cam, -- 1078
				self.vfx, -- 1079
				self.narrative.letterbox, -- 1080
				uiScale, -- 1081
				input:isTouchMode() -- 1082
			) -- 1082
		end -- 1082
		if view.isRehearsal then -- 1082
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1088
			drawSilkVeil( -- 1089
				self.uiDraw, -- 1089
				self.uiArt, -- 1089
				"rehearsal_tag_veil", -- 1089
				uiW * 0.5, -- 1089
				uiH - 22 - self.stageVp.safeUi.top, -- 1089
				168, -- 1089
				26, -- 1089
				PALETTE.inkWarm, -- 1089
				0.74, -- 1089
				8 -- 1089
			) -- 1089
			self.texts:put( -- 1090
				"xs", -- 1090
				badgeText, -- 1090
				uiW * 0.5, -- 1090
				uiH - 22 - self.stageVp.safeUi.top, -- 1090
				toColor(PALETTE.amberCore), -- 1090
				0.5, -- 1090
				0.5, -- 1090
				"Center", -- 1090
				1.2, -- 1090
				0.92, -- 1090
				0.08 -- 1090
			) -- 1090
		end -- 1090
	end -- 1090
	self:drawToast(uiW) -- 1094
	self:finishFrame() -- 1095
	return action -- 1096
end -- 715
return ____exports -- 715
