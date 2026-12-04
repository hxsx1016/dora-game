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
	if vp.isPortrait then -- 450
		return -- 452
	end -- 452
	local sx = vp.stageX -- 454
	local sy = vp.stageY -- 455
	local sw = vp.stageW -- 456
	local sh = vp.stageH -- 457
	local rightX = sx + sw -- 458
	local topY = sy + sh -- 459
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 459
		return -- 461
	end -- 461
	local ink = toColor(PALETTE.inkVoid, 255) -- 463
	local line = toColor(PALETTE.silkDim, 92) -- 464
	if sx > 0 then -- 464
		self.stageMatte:drawRect( -- 466
			Rect(0, 0, sx, vp.fullH), -- 466
			ink -- 466
		) -- 466
	end -- 466
	if rightX < vp.fullW then -- 466
		self.stageMatte:drawRect( -- 469
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 469
			ink -- 469
		) -- 469
	end -- 469
	if sy > 0 then -- 469
		self.stageMatte:drawRect( -- 472
			Rect(sx, 0, sw, sy), -- 472
			ink -- 472
		) -- 472
	end -- 472
	if topY < vp.fullH then -- 472
		self.stageMatte:drawRect( -- 475
			Rect(sx, topY, sw, vp.fullH - topY), -- 475
			ink -- 475
		) -- 475
	end -- 475
	if sx > 0 or rightX < vp.fullW then -- 475
		self.stageMatte:drawSegment( -- 478
			Vec2(sx, sy), -- 478
			Vec2(sx, topY), -- 478
			1, -- 478
			line -- 478
		) -- 478
		self.stageMatte:drawSegment( -- 479
			Vec2(rightX, sy), -- 479
			Vec2(rightX, topY), -- 479
			1, -- 479
			line -- 479
		) -- 479
	end -- 479
	if sy > 0 or topY < vp.fullH then -- 479
		self.stageMatte:drawSegment( -- 482
			Vec2(sx, sy), -- 482
			Vec2(rightX, sy), -- 482
			1, -- 482
			line -- 482
		) -- 482
		self.stageMatte:drawSegment( -- 483
			Vec2(sx, topY), -- 483
			Vec2(rightX, topY), -- 483
			1, -- 483
			line -- 483
		) -- 483
	end -- 483
end -- 449
function WatchFrontend.prototype.showToast(self, text, duration) -- 488
	if duration == nil then -- 488
		duration = 1.8 -- 488
	end -- 488
	self.toastText = text -- 489
	self.toastTimer = duration -- 490
end -- 488
function WatchFrontend.prototype.getToastText(self) -- 493
	return self.toastTimer > 0 and self.toastText or "" -- 494
end -- 493
function WatchFrontend.prototype.drawToast(self, uiW) -- 497
	if self.toastTimer <= 0 or self.toastText == "" then -- 497
		return -- 499
	end -- 499
	local alpha = math.min(1, self.toastTimer * 2.4) -- 501
	local cx = uiW * 0.5 -- 502
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 503
	local veilW = math.max( -- 504
		340, -- 504
		math.min( -- 504
			uiW - 80, -- 504
			visualTextWidth(self.toastText, 18) + 84 -- 504
		) -- 504
	) -- 504
	drawSilkVeil( -- 505
		self.uiDraw, -- 505
		self.uiArt, -- 505
		"fe_toast_veil", -- 505
		cx, -- 505
		cy, -- 505
		veilW, -- 505
		40, -- 505
		PALETTE.inkWarm, -- 505
		0.88 * alpha, -- 505
		9 -- 505
	) -- 505
	self.texts:put( -- 506
		"sm", -- 506
		self.toastText, -- 506
		cx, -- 506
		cy, -- 506
		toColor(PALETTE.amberCore), -- 506
		0.5, -- 506
		0.5, -- 506
		"Center", -- 506
		1.4, -- 506
		0.96 * alpha, -- 506
		0.08 -- 506
	) -- 506
end -- 497
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 510
	local uiScale = math.max( -- 511
		0.25, -- 511
		math.min(w / 1280, h / 720) -- 511
	) -- 511
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 512
end -- 510
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 516
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 516
		return false -- 519
	end -- 519
	local useUiPtr = input.uiInside or input.uiPressed -- 521
	local ____useUiPtr_4 -- 522
	if useUiPtr then -- 522
		____useUiPtr_4 = input.uiInside -- 522
	else -- 522
		____useUiPtr_4 = input.inside -- 522
	end -- 522
	local inside = ____useUiPtr_4 -- 522
	local ____useUiPtr_5 -- 523
	if useUiPtr then -- 523
		____useUiPtr_5 = input.uiPressed -- 523
	else -- 523
		____useUiPtr_5 = input.fire.pressed -- 523
	end -- 523
	local pressed = ____useUiPtr_5 -- 523
	if not inside or not pressed then -- 523
		return false -- 525
	end -- 525
	local uiScale = math.max( -- 527
		0.25, -- 527
		math.min(w / 1280, h / 720) -- 527
	) -- 527
	local rawX = useUiPtr and input.uiX or input.mx -- 528
	local rawY = useUiPtr and input.uiY or input.my -- 529
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 530
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 531
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 532
	return rect.width > 0 and rect:containsPoint(pointer) -- 533
end -- 516
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 537
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 537
		return "none" -- 540
	end -- 540
	local hit = self.hud:getInteractPromptHit() -- 542
	if hit == nil then -- 542
		return "none" -- 544
	end -- 544
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 546
	local ____useUiPtr_6 -- 547
	if useUiPtr then -- 547
		____useUiPtr_6 = input.uiInside -- 547
	else -- 547
		____useUiPtr_6 = input.inside -- 547
	end -- 547
	local inside = ____useUiPtr_6 -- 547
	local ____useUiPtr_7 -- 548
	if useUiPtr then -- 548
		____useUiPtr_7 = input.uiPressed -- 548
	else -- 548
		____useUiPtr_7 = input.fire.pressed -- 548
	end -- 548
	local pressed = ____useUiPtr_7 -- 548
	local ____useUiPtr_8 -- 549
	if useUiPtr then -- 549
		____useUiPtr_8 = input.uiHeld -- 549
	else -- 549
		____useUiPtr_8 = input.fire.held -- 549
	end -- 549
	local held = ____useUiPtr_8 -- 549
	if not inside then -- 549
		return "none" -- 551
	end -- 551
	if hit.mode == "tap" and not pressed then -- 551
		return "none" -- 554
	end -- 554
	if hit.mode == "hold" and not held and not pressed then -- 554
		return "none" -- 557
	end -- 557
	local uiScale = math.max( -- 559
		0.25, -- 559
		math.min(w / 1280, h / 720) -- 559
	) -- 559
	local rawX = useUiPtr and input.uiX or input.mx -- 560
	local rawY = useUiPtr and input.uiY or input.my -- 561
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 562
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 563
end -- 537
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 566
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 567
end -- 566
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 571
	local offers = p:getStoryTalentOffers() -- 572
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 572
		return {} -- 574
	end -- 574
	local uiScale = math.max( -- 576
		0.25, -- 576
		math.min(w / 1280, h / 720) -- 576
	) -- 576
	return self.hud:talentCardRects( -- 577
		w / uiScale, -- 577
		h / uiScale, -- 577
		#offers, -- 577
		touchMode, -- 577
		self.stageVp.safeUi.top -- 577
	) -- 577
end -- 571
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 581
	if not p.escortFailed then -- 581
		return nil -- 583
	end -- 583
	local uiScale = math.max( -- 585
		0.25, -- 585
		math.min(w / 1280, h / 720) -- 585
	) -- 585
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 586
end -- 581
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 590
	if not p.escortFailed then -- 590
		return "" -- 592
	end -- 592
	if input.inputMode == "gamepad" and not input.uiPressed then -- 592
		return "" -- 595
	end -- 595
	local useUiPtr = input.uiInside or input.uiPressed -- 597
	local ____useUiPtr_9 -- 598
	if useUiPtr then -- 598
		____useUiPtr_9 = input.uiInside -- 598
	else -- 598
		____useUiPtr_9 = input.inside -- 598
	end -- 598
	local inside = ____useUiPtr_9 -- 598
	if not inside then -- 598
		return "" -- 600
	end -- 600
	local uiScale = math.max( -- 602
		0.25, -- 602
		math.min(w / 1280, h / 720) -- 602
	) -- 602
	local rawX = useUiPtr and input.uiX or input.mx -- 603
	local rawY = useUiPtr and input.uiY or input.my -- 604
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 605
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 606
	if btns.retry:containsPoint(pointer) then -- 606
		self.roguelikeUi.deathSelected = 0 -- 608
		return "retry" -- 609
	end -- 609
	if btns.title:containsPoint(pointer) then -- 609
		self.roguelikeUi.deathSelected = 1 -- 612
		return "title" -- 613
	end -- 613
	return "" -- 615
end -- 590
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 618
	if kind == "hover" then -- 618
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 620
	elseif kind == "confirm" then -- 620
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 622
	elseif kind == "back" then -- 622
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 624
	elseif kind == "start" then -- 624
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 626
	elseif kind == "pauseOpen" then -- 626
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 628
	elseif kind == "pauseClose" then -- 628
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 630
	elseif kind == "toggle" then -- 630
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 632
	end -- 632
end -- 618
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 637
	self:syncRuntimeHooks() -- 638
	local safeDt = math.min( -- 639
		0.05, -- 639
		math.max(0, dt) -- 639
	) -- 639
	self.time = self.time + safeDt -- 640
	if self.toastTimer > 0 then -- 640
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 642
	end -- 642
	if self.screen == "title" and self.boundPlay ~= nil then -- 642
		self.audio:stopRoomTransient() -- 645
		self.boundPlay = nil -- 646
	end -- 646
	self.audio:update(safeDt) -- 648
	self.xiaoman3d:hide() -- 649
	self.cam.projection = nil -- 650
	self.soundscape:updateMenu(self.screen, self.audio) -- 651
	self:setVisible(true) -- 652
	self:clearAll() -- 653
	local uiScale = self:resizeInterface(w, h) -- 654
	local act = self.menus:updateAndDrawScreen( -- 655
		dt, -- 656
		self.screen, -- 657
		input, -- 658
		self.stage, -- 659
		self.bgDraw, -- 660
		self.bgGlow, -- 661
		self.backdropArt, -- 662
		self.uiArt, -- 663
		self.uiDraw, -- 664
		self.uiInkDraw, -- 665
		self.uiGlow, -- 666
		self.texts, -- 667
		w, -- 668
		h, -- 669
		uiScale, -- 670
		self.stageVp.safeUi -- 671
	) -- 671
	if self.screen == "title" then -- 671
		self.sceneFx:drawTitleAtmosphere( -- 674
			self.bgGlow, -- 674
			self.fgGlow, -- 674
			self.backdropArt, -- 674
			self.worldArt, -- 674
			w, -- 674
			h, -- 674
			self.time -- 674
		) -- 674
	end -- 674
	self:drawToast(w / uiScale) -- 676
	self:finishFrame() -- 677
	return act -- 678
end -- 637
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 682
	local offers = p:getStoryTalentOffers() -- 683
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 683
		return false -- 685
	end -- 685
	if input.inputMode == "gamepad" and not input.uiPressed then -- 685
		return false -- 688
	end -- 688
	local useUiPtr = input.uiInside or input.uiPressed -- 690
	local ____useUiPtr_10 -- 691
	if useUiPtr then -- 691
		____useUiPtr_10 = input.uiInside -- 691
	else -- 691
		____useUiPtr_10 = input.inside -- 691
	end -- 691
	local inside = ____useUiPtr_10 -- 691
	if not inside then -- 691
		return false -- 693
	end -- 693
	local uiScale = math.max( -- 695
		0.25, -- 695
		math.min(w / 1280, h / 720) -- 695
	) -- 695
	local uiW = w / uiScale -- 696
	local uiH = h / uiScale -- 697
	local rawX = useUiPtr and input.uiX or input.mx -- 698
	local rawY = useUiPtr and input.uiY or input.my -- 699
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 700
	local boxes = self.hud:talentCardRects( -- 701
		uiW, -- 701
		uiH, -- 701
		#offers, -- 701
		input:isTouchMode(), -- 701
		self.stageVp.safeUi.top -- 701
	) -- 701
	local i = 0 -- 702
	do -- 702
		i = 0 -- 703
		while i < #boxes do -- 703
			if boxes[i + 1]:containsPoint(pointer) then -- 703
				return p:chooseTalent(i) -- 705
			end -- 705
			i = i + 1 -- 703
		end -- 703
	end -- 703
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 709
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 710
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 711
end -- 682
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 716
	self:syncRuntimeHooks() -- 717
	self:setVisible(true) -- 718
	if self.boundPlay ~= p then -- 718
		self:bindPlay(p, w, h) -- 720
	end -- 720
	local safeDt = math.min( -- 722
		0.05, -- 722
		math.max(0.001, dt) -- 722
	) -- 722
	if self.toastTimer > 0 then -- 722
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 724
	end -- 724
	self.audio:setPaused(p.paused) -- 726
	self.audio:setCameraRef( -- 727
		self.cam.x, -- 727
		w / math.max(0.25, self.cam.ppu) -- 727
	) -- 727
	self.audio:update(safeDt) -- 728
	local ev -- 730
	local worldDt = 0 -- 731
	local uiDt = 0 -- 732
	if not p.paused then -- 732
		ev = self.adapter:sample(p) -- 736
		local ____ev_shotFired_11 -- 737
		if ev.shotFired then -- 737
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 737
		else -- 737
			____ev_shotFired_11 = nil -- 737
		end -- 737
		local shotMuzzle = ____ev_shotFired_11 -- 737
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 738
		self.audio:ingestEvents(ev, p) -- 739
		if ev.playerHit then -- 739
			input:vibrate(0.036) -- 741
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 741
			input:vibrate(0.024) -- 743
		elseif ev.coverDeflect then -- 743
			input:vibrate(0.018) -- 745
		elseif ev.knockPulse then -- 745
			input:vibrate(0.014) -- 747
		end -- 747
	else -- 747
		ev = self.adapter:emptyFrame(p) -- 751
		self.narrative.wipeT = 0 -- 752
	end -- 752
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 755
	if not p.paused then -- 755
		local clampedScale = math.max( -- 757
			0, -- 757
			math.min(2, view.timeScale) -- 757
		) -- 757
		uiDt = safeDt -- 758
		worldDt = safeDt * clampedScale -- 759
	end -- 759
	local uiScale = self:resizeInterface(w, h) -- 762
	local uiW = w / uiScale -- 763
	local uiH = h / uiScale -- 764
	local ctx = { -- 766
		p = p, -- 767
		view = view, -- 768
		events = ev, -- 769
		input = input, -- 770
		cam = self.cam, -- 771
		audio = self.audio, -- 772
		assets = self.worldArt, -- 773
		backdropArt = self.backdropArt, -- 774
		worldArt = self.worldArt, -- 775
		uiArt = self.uiArt, -- 776
		uiMask = self.uiMask, -- 777
		dioramaBg = self.dioramaBg, -- 778
		dioramaWorld = self.dioramaWorld, -- 779
		dioramaFg = self.dioramaFg, -- 780
		texts = self.texts, -- 781
		worldDt = worldDt, -- 782
		uiDt = uiDt, -- 783
		w = w, -- 784
		h = h, -- 785
		uiW = uiW, -- 786
		uiH = uiH, -- 787
		uiScale = uiScale, -- 788
		safeUi = self.stageVp.safeUi, -- 789
		paused = p.paused -- 790
	} -- 790
	local i = 0 -- 794
	do -- 794
		i = 0 -- 795
		while i < #self.plugins do -- 795
			local pl = self.plugins[i + 1] -- 796
			if pl.update ~= nil then -- 796
				pl:update(ctx) -- 798
			end -- 798
			i = i + 1 -- 795
		end -- 795
	end -- 795
	self.roguelikeUi:update(ctx) -- 801
	if not p.paused then -- 801
		self.time = self.time + worldDt -- 804
		self.cam:update(worldDt, p, w, h) -- 805
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 806
		self.audio:setCameraRef( -- 807
			self.cam.x, -- 807
			w / math.max(0.25, self.cam.ppu) -- 807
		) -- 807
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 808
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 809
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 810
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 811
		if view.visualMode == "pixel" then -- 811
			self.sceneFx:update(worldDt, p, self.cam) -- 813
		end -- 813
		self.vfx:update( -- 815
			worldDt, -- 815
			themeOf(p.room.key).ambient -- 815
		) -- 815
		self.hud:update(safeDt, p) -- 816
		self.narrative:update( -- 817
			safeDt, -- 817
			p, -- 817
			ev, -- 817
			input.frameInteractPressed, -- 817
			self.audio -- 817
		) -- 817
	else -- 817
		self.cam:update(0, p, w, h) -- 819
	end -- 819
	self:clearAll() -- 822
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 824
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 825
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 826
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 827
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 828
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 830
	if use3D then -- 830
		local ____temp_12 -- 839
		if towerLive ~= nil then -- 839
			____temp_12 = towerLive.active -- 839
		else -- 839
			____temp_12 = false -- 839
		end -- 839
		local ____temp_14 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 838
		local ____temp_13 -- 845
		if gateDbg ~= nil then -- 845
			____temp_13 = gateDbg.active -- 845
		else -- 845
			____temp_13 = false -- 845
		end -- 845
		local camCue = { -- 837
			tower = ____temp_14, -- 838
			gate = { -- 844
				active = ____temp_13, -- 845
				morph = gateDbg ~= nil and gateDbg.morph or 0, -- 846
				effectiveMorph = gateDbg ~= nil and gateDbg.effectiveMorph or 0, -- 847
				countTick = gateDbg ~= nil and gateDbg.countTick or p.countTick, -- 848
				reunionPixelReturn = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 849
			}, -- 849
			outside = { -- 851
				clothMemoryT = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0, -- 852
				latchOpenT = 0 -- 853
			} -- 853
		} -- 853
		self.xiaoman3d:render( -- 856
			p, -- 856
			self.cam, -- 856
			self.actors, -- 856
			worldDt, -- 856
			w, -- 856
			h, -- 856
			self.stageVp, -- 856
			self.worldOverlayDraw, -- 856
			camCue -- 856
		) -- 856
	else -- 856
		self.xiaoman3d:hide() -- 858
		self.cam.projection = nil -- 859
		local backdropHandled = false -- 862
		do -- 862
			i = 0 -- 863
			while i < #self.plugins do -- 863
				local pl = self.plugins[i + 1] -- 864
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 864
					backdropHandled = true -- 866
				end -- 866
				i = i + 1 -- 863
			end -- 863
		end -- 863
		if not backdropHandled then -- 863
			self.stage:drawBackdrop( -- 870
				self.bgDraw, -- 870
				self.bgGlow, -- 870
				self.backdropArt, -- 870
				p, -- 870
				self.cam, -- 870
				self.time -- 870
			) -- 870
		end -- 870
		if view.visualMode == "pixel" then -- 870
			self.escortWorld:drawBackdropOverlay( -- 873
				self.bgDraw, -- 873
				self.bgGlow, -- 873
				self.backdropArt, -- 873
				p, -- 873
				self.cam, -- 873
				self.time, -- 873
				self.escortTowerDraw -- 873
			) -- 873
			self.sceneFx:drawBackdropFx( -- 874
				self.bgDraw, -- 874
				self.bgGlow, -- 874
				self.backdropArt, -- 874
				p, -- 874
				self.cam -- 874
			) -- 874
		end -- 874
		local worldHandled = false -- 878
		do -- 878
			i = 0 -- 879
			while i < #self.plugins do -- 879
				local pl = self.plugins[i + 1] -- 880
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 880
					worldHandled = true -- 882
				end -- 882
				i = i + 1 -- 879
			end -- 879
		end -- 879
		if not worldHandled then -- 879
			self.stage:drawPlayableWorld( -- 886
				self.groundDraw, -- 887
				self.fgGlow, -- 888
				self.worldArt, -- 889
				p, -- 890
				self.cam, -- 891
				self.time, -- 892
				self.occlusion, -- 893
				worldDt, -- 894
				self.groundArt, -- 895
				self.fgDraw, -- 896
				self.worldOverlayDraw -- 897
			) -- 897
		end -- 897
		local propsHandled = false -- 902
		do -- 902
			i = 0 -- 903
			while i < #self.plugins do -- 903
				local pl = self.plugins[i + 1] -- 904
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 904
					propsHandled = true -- 906
				end -- 906
				i = i + 1 -- 903
			end -- 903
		end -- 903
		if not propsHandled then -- 903
			self.props:drawAll( -- 910
				self.fgDraw, -- 910
				self.fgGlow, -- 910
				self.worldArt, -- 910
				p, -- 910
				self.cam, -- 910
				self.time, -- 910
				self.occlusion, -- 910
				worldDt, -- 910
				self.groundArt -- 910
			) -- 910
		end -- 910
		if view.visualMode == "pixel" then -- 910
			self.escortWorld:drawWorldSetpieces( -- 913
				self.fgDraw, -- 913
				self.fgGlow, -- 913
				self.worldArt, -- 913
				p, -- 913
				view, -- 913
				self.cam, -- 913
				self.time -- 913
			) -- 913
			self.sceneFx:drawWorldFx( -- 914
				self.fgDraw, -- 914
				self.fgGlow, -- 914
				self.worldArt, -- 914
				p, -- 914
				self.cam -- 914
			) -- 914
		end -- 914
		if view.visualMode ~= "museum" then -- 914
			local pose -- 919
			for ____, pl in ipairs(self.plugins) do -- 920
				if pl.drawPartyPose ~= nil then -- 920
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 922
					if pose ~= nil then -- 922
						break -- 923
					end -- 923
				end -- 923
			end -- 923
			self.actors:drawAll( -- 926
				self.worldOverlayDraw, -- 926
				self.fgGlow, -- 926
				self.worldArt, -- 926
				p, -- 926
				self.cam, -- 926
				pose -- 926
			) -- 926
		end -- 926
		do -- 926
			i = 0 -- 928
			while i < #self.plugins do -- 928
				local pl = self.plugins[i + 1] -- 929
				if pl.drawActorsOverlay ~= nil then -- 929
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 931
				end -- 931
				i = i + 1 -- 928
			end -- 928
		end -- 928
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 934
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 937
		if view.visualMode == "pixel" then -- 937
			self.stage:drawForegroundFraming( -- 941
				self.worldOverlayDraw, -- 941
				w, -- 941
				h, -- 941
				p, -- 941
				self.cam -- 941
			) -- 941
			self.escortWorld:drawForegroundFraming( -- 942
				self.worldOverlayDraw, -- 942
				self.fgGlow, -- 942
				self.worldArt, -- 942
				p, -- 942
				self.cam, -- 942
				self.time -- 942
			) -- 942
			self.sceneFx:drawForegroundWeather( -- 943
				self.fgGlow, -- 943
				p, -- 943
				self.cam, -- 943
				w, -- 943
				h -- 943
			) -- 943
		end -- 943
	end -- 943
	self.vfx:drawScreenVfx( -- 946
		self.fgGlow, -- 946
		w, -- 946
		h, -- 946
		p.room.key, -- 946
		not use3D and view.visualMode ~= "pixel" -- 946
	) -- 946
	local action = {type = "none"} -- 949
	if p.paused then -- 949
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 951
		action = self.menus:updateAndDrawPause( -- 955
			safeDt, -- 956
			input, -- 957
			self.uiDraw, -- 958
			self.uiInkDraw, -- 959
			self.uiArt, -- 960
			self.uiGlow, -- 961
			self.texts, -- 962
			uiW, -- 963
			uiH, -- 964
			uiScale, -- 965
			view.assistHintsEnabled, -- 966
			function() -- 967
				local next = self.contract:toggleAssistHints() -- 968
				input.settings.assistHints = next -- 969
				saveControlSettings(input.settings) -- 970
			end, -- 967
			self.stageVp.safeUi, -- 972
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 973
			view.roguelike.active, -- 974
			function() -- 975
				self.roguelikeUi:openLedger() -- 976
			end, -- 975
			canSaveCurrent -- 978
		) -- 978
	else -- 978
		local cutsceneHandled = false -- 982
		do -- 982
			i = 0 -- 983
			while i < #self.plugins do -- 983
				local pl = self.plugins[i + 1] -- 984
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 984
					self.uiDraw, -- 986
					self.uiInkDraw, -- 986
					self.uiArt, -- 986
					self.uiGlow, -- 986
					ctx -- 986
				) then -- 986
					cutsceneHandled = true -- 987
				end -- 987
				i = i + 1 -- 983
			end -- 983
		end -- 983
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 991
		if not cutsceneHandled and not roguelikeModal then -- 991
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 993
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 994
			local ____useHudPtr_15 -- 995
			if useHudPtr then -- 995
				____useHudPtr_15 = input.uiInside -- 995
			else -- 995
				____useHudPtr_15 = input.inside -- 995
			end -- 995
			local hudPtrInside = ____useHudPtr_15 -- 995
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
				hudPtrInside -- 1016
			) -- 1016
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1018
			local savedBannerT = self.narrative.bannerT -- 1019
			if suppressBanner then -- 1019
				self.narrative.bannerT = 0 -- 1021
			end -- 1021
			self.narrative:draw( -- 1023
				self.uiDraw, -- 1024
				self.uiInkDraw, -- 1025
				self.uiGlow, -- 1026
				self.uiArt, -- 1027
				self.texts, -- 1028
				p, -- 1029
				uiW, -- 1030
				uiH, -- 1031
				view.assistHintsEnabled, -- 1032
				input.inputMode, -- 1033
				input.gamepadLayout, -- 1034
				self.stageVp.safeUi, -- 1035
				self.cam, -- 1036
				uiScale, -- 1037
				self.hud:getInteractPromptHit() ~= nil, -- 1038
				use3D -- 1039
			) -- 1039
			if suppressBanner then -- 1039
				self.narrative.bannerT = savedBannerT -- 1042
			end -- 1042
		elseif cutsceneHandled then -- 1042
			self.narrative:drawCutsceneDialogue( -- 1046
				self.uiDraw, -- 1047
				self.uiInkDraw, -- 1048
				self.uiArt, -- 1049
				self.texts, -- 1050
				p, -- 1051
				uiW, -- 1052
				uiH, -- 1053
				self.stageVp.safeUi, -- 1054
				self.uiGlow -- 1055
			) -- 1055
		end -- 1055
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1059
		do -- 1059
			i = 0 -- 1060
			while i < #self.plugins do -- 1060
				local pl = self.plugins[i + 1] -- 1061
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1061
					self.uiDraw, -- 1063
					self.uiInkDraw, -- 1063
					self.uiArt, -- 1063
					self.uiGlow, -- 1063
					ctx -- 1063
				) then -- 1063
					suppressReticle = true -- 1064
				end -- 1064
				i = i + 1 -- 1060
			end -- 1060
		end -- 1060
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1060
			self.uiDraw, -- 1068
			self.uiInkDraw, -- 1068
			self.uiArt, -- 1068
			self.uiGlow, -- 1068
			ctx -- 1068
		) then -- 1068
			suppressReticle = true -- 1069
		end -- 1069
		if not suppressReticle then -- 1069
			self.hud:drawReticleOverlay( -- 1072
				self.uiInkDraw, -- 1073
				self.uiArt, -- 1074
				self.uiGlow, -- 1075
				p, -- 1076
				self.cam, -- 1077
				self.vfx, -- 1078
				self.narrative.letterbox, -- 1079
				uiScale, -- 1080
				input:isTouchMode() -- 1081
			) -- 1081
		end -- 1081
		if view.isRehearsal then -- 1081
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1087
			drawSilkVeil( -- 1088
				self.uiDraw, -- 1088
				self.uiArt, -- 1088
				"rehearsal_tag_veil", -- 1088
				uiW * 0.5, -- 1088
				uiH - 22 - self.stageVp.safeUi.top, -- 1088
				168, -- 1088
				26, -- 1088
				PALETTE.inkWarm, -- 1088
				0.74, -- 1088
				8 -- 1088
			) -- 1088
			self.texts:put( -- 1089
				"xs", -- 1089
				badgeText, -- 1089
				uiW * 0.5, -- 1089
				uiH - 22 - self.stageVp.safeUi.top, -- 1089
				toColor(PALETTE.amberCore), -- 1089
				0.5, -- 1089
				0.5, -- 1089
				"Center", -- 1089
				1.2, -- 1089
				0.92, -- 1089
				0.08 -- 1089
			) -- 1089
		end -- 1089
	end -- 1089
	self:drawToast(uiW) -- 1093
	self:finishFrame() -- 1094
	return action -- 1095
end -- 716
return ____exports -- 716