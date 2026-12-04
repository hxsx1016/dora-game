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
function WatchFrontend.prototype.____constructor(self, parent) -- 103
	self.occlusion = __TS__New(DepthOcclusion) -- 54
	self.cam = __TS__New(CameraDirector) -- 77
	self.adapter = __TS__New(PlayAdapter) -- 78
	self.contract = __TS__New( -- 79
		DualRouteContract, -- 79
		function(p) return self:canPickStoryTalent(p) end -- 79
	) -- 79
	self.audio = __TS__New(AudioDirector) -- 80
	self.soundscape = __TS__New(SoundscapeDirector) -- 81
	self.stage = __TS__New(StageRenderer) -- 82
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 83
	self.props = __TS__New(PropsRenderer) -- 84
	self.actors = __TS__New(ActorsRenderer) -- 85
	self.sceneFx = __TS__New(SceneFxSystem) -- 86
	self.vfx = __TS__New(VfxSystem) -- 87
	self.hud = __TS__New(HudRenderer) -- 88
	self.narrative = __TS__New(NarrativeRenderer) -- 89
	self.menus = __TS__New(MenuRenderer) -- 90
	self.plugins = {} -- 93
	self.screen = "title" -- 96
	self.time = 0 -- 97
	self.stageVp = computeStageViewport(1280, 720) -- 99
	self.toastText = "" -- 100
	self.toastTimer = 0 -- 101
	self.layerRoot = Node() -- 104
	self.layerRoot.order = 5 -- 105
	self.layerRoot:addTo(parent) -- 106
	ensureSecondHalfAssetsRegistered() -- 107
	ensureDarkPixelAssetsRegistered() -- 108
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 109
	self.audio:attachHost(self.layerRoot) -- 111
	self.menus.onUiSound = function(____, kind) -- 112
		self:playMenuUiSound(kind) -- 113
	end -- 112
	self.menus.onAudioSettingsChanged = function(____, inp) -- 115
		self.audio:applyUserVolumes(inp.settings) -- 116
	end -- 115
	self.menus.onAssistSettingsChanged = function(____, inp) -- 118
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 119
	end -- 118
	local additive = BlendFunc("SrcAlpha", "One") -- 122
	self.bgDraw = DrawNode() -- 124
	self.bgDraw.order = 10 -- 125
	self.bgDraw:addTo(self.layerRoot) -- 126
	self.escortTowerDraw = DrawNode() -- 129
	self.escortTowerDraw.order = 13 -- 130
	self.escortTowerDraw:addTo(self.layerRoot) -- 131
	self.bgGlow = DrawNode() -- 133
	self.bgGlow.order = 15 -- 134
	self.bgGlow.blendFunc = additive -- 135
	self.bgGlow:addTo(self.layerRoot) -- 136
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 138
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 139
	self.groundDraw = DrawNode() -- 141
	self.groundDraw.order = 20 -- 142
	self.groundDraw:addTo(self.layerRoot) -- 143
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 144
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 145
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 146
	self.worldOverlayDraw = DrawNode() -- 147
	self.worldOverlayDraw.order = 33 -- 148
	self.worldOverlayDraw:addTo(self.layerRoot) -- 149
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 150
	self.fgDraw = DrawNode() -- 152
	self.fgDraw.order = 30 -- 153
	self.fgDraw:addTo(self.layerRoot) -- 154
	self.fgGlow = DrawNode() -- 156
	self.fgGlow.order = 35 -- 157
	self.fgGlow.blendFunc = additive -- 158
	self.fgGlow:addTo(self.layerRoot) -- 159
	self.uiLayer = Node() -- 161
	self.uiLayer.order = 40 -- 162
	self.uiLayer:addTo(self.layerRoot) -- 163
	self.uiDraw = DrawNode() -- 165
	self.uiDraw.order = 0 -- 166
	self.uiDraw:addTo(self.uiLayer) -- 167
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 169
	self.uiInkDraw = DrawNode() -- 171
	self.uiInkDraw.order = 4 -- 172
	self.uiInkDraw:addTo(self.uiLayer) -- 173
	self.uiGlow = DrawNode() -- 175
	self.uiGlow.order = 6 -- 176
	self.uiGlow.blendFunc = additive -- 177
	self.uiGlow:addTo(self.uiLayer) -- 178
	self.uiMask = DrawNode() -- 180
	self.uiMask.order = 8 -- 181
	self.uiMask:addTo(self.uiLayer) -- 182
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 184
	self.roguelikeUi = __TS__New( -- 188
		RoguelikeUiPlugin, -- 188
		self.contract, -- 189
		function() return self.hud.talentSelected end, -- 190
		function(idx) -- 191
			self.hud.talentSelected = idx -- 192
		end -- 191
	) -- 191
	self.hud.roguelikeUiHandled = true -- 195
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 196
		w, -- 197
		h, -- 197
		count, -- 197
		touchMode, -- 197
		safeTop -- 197
	) end -- 196
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 211
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 212
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 213
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 214
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 215
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 216
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 217
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 218
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 219
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 220
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 221
end -- 103
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 225
	local i = 0 -- 226
	do -- 226
		i = 0 -- 227
		while i < #self.plugins do -- 227
			if self.plugins[i + 1].id == plugin.id then -- 228
				self.plugins[i + 1] = plugin -- 229
				self:syncRuntimeHooks() -- 230
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 231
					plugin:onBindPlay( -- 232
						self.boundPlay, -- 232
						self.contract:peekSnapshot(self.boundPlay) -- 232
					) -- 232
				end -- 232
				return -- 234
			end -- 234
			i = i + 1 -- 227
		end -- 227
	end -- 227
	local ____self_plugins_0 = self.plugins -- 237
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 237
	self:syncRuntimeHooks() -- 238
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 239
		plugin:onBindPlay( -- 240
			self.boundPlay, -- 240
			self.contract:peekSnapshot(self.boundPlay) -- 240
		) -- 240
	end -- 240
end -- 225
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 245
	local w = 0 -- 246
	local i = 0 -- 247
	do -- 247
		i = 0 -- 248
		while i < #self.plugins do -- 248
			if self.plugins[i + 1].id ~= id then -- 249
				self.plugins[w + 1] = self.plugins[i + 1] -- 250
				w = w + 1 -- 251
			end -- 251
			i = i + 1 -- 248
		end -- 248
	end -- 248
	__TS__ArraySetLength(self.plugins, w) -- 254
	self:syncRuntimeHooks() -- 255
end -- 245
function WatchFrontend.prototype.getPlugin(self, id) -- 259
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 260
		return self.roguelikeUi -- 261
	end -- 261
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #self.plugins do -- 264
			if self.plugins[i + 1].id == id then -- 265
				return self.plugins[i + 1] -- 266
			end -- 266
			i = i + 1 -- 264
		end -- 264
	end -- 264
	return nil -- 269
end -- 259
function WatchFrontend.prototype.getPlugins(self) -- 272
	return self.plugins -- 273
end -- 272
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 277
	local pl = self:getPlugin("fe-02-reload-wheel") -- 278
	if pl == nil or pl.getState == nil then -- 279
		return nil -- 280
	end -- 280
	local st = pl:getState() -- 282
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 283
end -- 277
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 286
	local pl = self:getPlugin("fe-02-craft-bench") -- 287
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 288
end -- 286
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 291
	local pl = self:getPlugin("fe-02-craft-bench") -- 292
	local ____temp_1 -- 293
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 293
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 293
	else -- 293
		____temp_1 = false -- 293
	end -- 293
	return ____temp_1 -- 293
end -- 291
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 296
	local pl = self:getPlugin("fe-02-craft-bench") -- 297
	local ____temp_2 -- 298
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 298
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 298
	else -- 298
		____temp_2 = false -- 298
	end -- 298
	return ____temp_2 -- 298
end -- 296
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 306
	local g = _G -- 307
	local ____temp_3 -- 308
	if g.package ~= nil then -- 308
		____temp_3 = g.package.loaded -- 308
	else -- 308
		____temp_3 = nil -- 308
	end -- 308
	local loaded = ____temp_3 -- 308
	if loaded == nil then -- 309
		return -- 310
	end -- 310
	local rawFe = loaded["watch.fe"] -- 312
	if rawFe ~= nil and type(rawFe) == "table" then -- 313
		local watchFe = rawFe -- 314
		if watchFe.contract ~= self.contract then -- 315
			watchFe.contract = self.contract -- 316
			watchFe.audio = self.audio -- 317
			watchFe.soundscape = self.soundscape -- 318
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 319
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 320
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 321
		end -- 321
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 323
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 324
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 325
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 326
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 327
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 328
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 329
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 330
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 331
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 332
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 333
		watchFe.roguelikeUi = self.roguelikeUi -- 334
	end -- 334
end -- 306
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 338
	local scale = math.max( -- 339
		0.25, -- 339
		math.min(w / 1280, h / 720) -- 339
	) -- 339
	self.uiLayer.scaleX = scale -- 340
	self.uiLayer.scaleY = scale -- 341
	return scale -- 342
end -- 338
function WatchFrontend.prototype.setVisible(self, v) -- 346
	self.layerRoot.visible = v -- 347
	if not v then -- 348
		self.xiaoman3d:hide() -- 349
		self.cam.projection = nil -- 350
		self.texts:hideAll() -- 351
	end -- 351
end -- 346
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 356
	self:syncRuntimeHooks() -- 357
	self.boundPlay = p -- 358
	p.useEscortDeathSummary = true -- 359
	p:openTalentDraft() -- 360
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 361
	self.xiaoman3d:hide() -- 362
	self.cam.projection = nil -- 363
	self.cam:snap(p, w, h) -- 364
	self.adapter:reset(p) -- 365
	self.contract:resetForRoom(p) -- 366
	self.audio:stopRoomTransient() -- 367
	self.soundscape:resetForRoom(p) -- 368
	self.actors:reset(p) -- 369
	self.sceneFx:reset(p.room.key) -- 370
	self.occlusion:reset() -- 371
	self.vfx:reset() -- 372
	self.hud:reset(p) -- 373
	self.narrative:onEnterRoom(p.room.key) -- 374
	local initView = self.contract:peekSnapshot(p) -- 376
	if #self.plugins > 0 then -- 377
		local i = 0 -- 378
		do -- 378
			i = 0 -- 379
			while i < #self.plugins do -- 379
				local pl = self.plugins[i + 1] -- 380
				if pl.onBindPlay ~= nil then -- 381
					pl:onBindPlay(p, initView) -- 382
				end -- 382
				i = i + 1 -- 379
			end -- 379
		end -- 379
	end -- 379
	self.roguelikeUi:onBindPlay(p, initView) -- 386
end -- 356
function WatchFrontend.prototype.clearAll(self) -- 389
	self.bgDraw:clear() -- 390
	self.escortTowerDraw:clear() -- 391
	self.bgGlow:clear() -- 392
	self.groundDraw:clear() -- 393
	self.fgDraw:clear() -- 394
	self.worldOverlayDraw:clear() -- 395
	self.fgGlow:clear() -- 396
	self.uiDraw:clear() -- 397
	self.uiInkDraw:clear() -- 398
	self.uiGlow:clear() -- 399
	self.uiMask:clear() -- 400
	self.backdropArt:beginFrame() -- 401
	self.groundArt:beginFrame() -- 402
	self.dioramaBg:beginFrame() -- 403
	self.dioramaWorld:beginFrame() -- 404
	self.dioramaFg:beginFrame() -- 405
	self.worldArt:beginFrame() -- 406
	self.uiArt:beginFrame() -- 407
	self.texts:beginFrame() -- 408
end -- 389
function WatchFrontend.prototype.finishFrame(self) -- 411
	self.backdropArt:endFrame() -- 412
	self.groundArt:endFrame() -- 413
	self.dioramaBg:endFrame() -- 414
	self.dioramaWorld:endFrame() -- 415
	self.dioramaFg:endFrame() -- 416
	self.worldArt:endFrame() -- 417
	self.uiArt:endFrame() -- 418
	self.texts:endFrame() -- 419
end -- 411
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 423
	self.stageVp = vp -- 424
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 425
end -- 423
function WatchFrontend.prototype.showToast(self, text, duration) -- 429
	if duration == nil then -- 429
		duration = 1.8 -- 429
	end -- 429
	self.toastText = text -- 430
	self.toastTimer = duration -- 431
end -- 429
function WatchFrontend.prototype.getToastText(self) -- 434
	return self.toastTimer > 0 and self.toastText or "" -- 435
end -- 434
function WatchFrontend.prototype.drawToast(self, uiW) -- 438
	if self.toastTimer <= 0 or self.toastText == "" then -- 439
		return -- 440
	end -- 440
	local alpha = math.min(1, self.toastTimer * 2.4) -- 442
	local cx = uiW * 0.5 -- 443
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 444
	local veilW = math.max( -- 445
		340, -- 445
		math.min( -- 445
			uiW - 80, -- 445
			visualTextWidth(self.toastText, 18) + 84 -- 445
		) -- 445
	) -- 445
	drawSilkVeil( -- 446
		self.uiDraw, -- 446
		self.uiArt, -- 446
		"fe_toast_veil", -- 446
		cx, -- 446
		cy, -- 446
		veilW, -- 446
		40, -- 446
		PALETTE.inkWarm, -- 446
		0.88 * alpha, -- 446
		9 -- 446
	) -- 446
	self.texts:put( -- 447
		"sm", -- 447
		self.toastText, -- 447
		cx, -- 447
		cy, -- 447
		toColor(PALETTE.amberCore), -- 447
		0.5, -- 447
		0.5, -- 447
		"Center", -- 447
		1.4, -- 447
		0.96 * alpha, -- 447
		0.08 -- 447
	) -- 447
end -- 438
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 451
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 452
		return false -- 454
	end -- 454
	local useUiPtr = input.uiInside or input.uiPressed -- 456
	local ____useUiPtr_4 -- 457
	if useUiPtr then -- 457
		____useUiPtr_4 = input.uiInside -- 457
	else -- 457
		____useUiPtr_4 = input.inside -- 457
	end -- 457
	local inside = ____useUiPtr_4 -- 457
	local ____useUiPtr_5 -- 458
	if useUiPtr then -- 458
		____useUiPtr_5 = input.uiPressed -- 458
	else -- 458
		____useUiPtr_5 = input.fire.pressed -- 458
	end -- 458
	local pressed = ____useUiPtr_5 -- 458
	if not inside or not pressed then -- 459
		return false -- 460
	end -- 460
	local uiScale = math.max( -- 462
		0.25, -- 462
		math.min(w / 1280, h / 720) -- 462
	) -- 462
	local rawX = useUiPtr and input.uiX or input.mx -- 463
	local rawY = useUiPtr and input.uiY or input.my -- 464
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 465
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 466
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 467
	return rect.width > 0 and rect:containsPoint(pointer) -- 468
end -- 451
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 472
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 473
		return "none" -- 475
	end -- 475
	local hit = self.hud:getInteractPromptHit() -- 477
	if hit == nil then -- 478
		return "none" -- 479
	end -- 479
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 481
	local ____useUiPtr_6 -- 482
	if useUiPtr then -- 482
		____useUiPtr_6 = input.uiInside -- 482
	else -- 482
		____useUiPtr_6 = input.inside -- 482
	end -- 482
	local inside = ____useUiPtr_6 -- 482
	local ____useUiPtr_7 -- 483
	if useUiPtr then -- 483
		____useUiPtr_7 = input.uiPressed -- 483
	else -- 483
		____useUiPtr_7 = input.fire.pressed -- 483
	end -- 483
	local pressed = ____useUiPtr_7 -- 483
	local ____useUiPtr_8 -- 484
	if useUiPtr then -- 484
		____useUiPtr_8 = input.uiHeld -- 484
	else -- 484
		____useUiPtr_8 = input.fire.held -- 484
	end -- 484
	local held = ____useUiPtr_8 -- 484
	if not inside then -- 485
		return "none" -- 486
	end -- 486
	if hit.mode == "tap" and not pressed then -- 488
		return "none" -- 489
	end -- 489
	if hit.mode == "hold" and not held and not pressed then -- 491
		return "none" -- 492
	end -- 492
	local uiScale = math.max( -- 494
		0.25, -- 494
		math.min(w / 1280, h / 720) -- 494
	) -- 494
	local rawX = useUiPtr and input.uiX or input.mx -- 495
	local rawY = useUiPtr and input.uiY or input.my -- 496
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 497
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 498
end -- 472
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 501
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 502
end -- 501
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 506
	local offers = p:getStoryTalentOffers() -- 507
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 508
		return {} -- 509
	end -- 509
	local uiScale = math.max( -- 511
		0.25, -- 511
		math.min(w / 1280, h / 720) -- 511
	) -- 511
	return self.hud:talentCardRects( -- 512
		w / uiScale, -- 512
		h / uiScale, -- 512
		#offers, -- 512
		touchMode, -- 512
		self.stageVp.safeUi.top -- 512
	) -- 512
end -- 506
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 516
	if not p.escortFailed then -- 517
		return nil -- 518
	end -- 518
	local uiScale = math.max( -- 520
		0.25, -- 520
		math.min(w / 1280, h / 720) -- 520
	) -- 520
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 521
end -- 516
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 525
	if not p.escortFailed then -- 526
		return "" -- 527
	end -- 527
	if input.inputMode == "gamepad" and not input.uiPressed then -- 529
		return "" -- 530
	end -- 530
	local useUiPtr = input.uiInside or input.uiPressed -- 532
	local ____useUiPtr_9 -- 533
	if useUiPtr then -- 533
		____useUiPtr_9 = input.uiInside -- 533
	else -- 533
		____useUiPtr_9 = input.inside -- 533
	end -- 533
	local inside = ____useUiPtr_9 -- 533
	if not inside then -- 534
		return "" -- 535
	end -- 535
	local uiScale = math.max( -- 537
		0.25, -- 537
		math.min(w / 1280, h / 720) -- 537
	) -- 537
	local rawX = useUiPtr and input.uiX or input.mx -- 538
	local rawY = useUiPtr and input.uiY or input.my -- 539
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 540
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 541
	if btns.retry:containsPoint(pointer) then -- 542
		self.roguelikeUi.deathSelected = 0 -- 543
		return "retry" -- 544
	end -- 544
	if btns.title:containsPoint(pointer) then -- 546
		self.roguelikeUi.deathSelected = 1 -- 547
		return "title" -- 548
	end -- 548
	return "" -- 550
end -- 525
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 553
	if kind == "hover" then -- 554
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 555
	elseif kind == "confirm" then -- 556
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 557
	elseif kind == "back" then -- 558
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 559
	elseif kind == "start" then -- 560
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 561
	elseif kind == "pauseOpen" then -- 562
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 563
	elseif kind == "pauseClose" then -- 564
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 565
	elseif kind == "toggle" then -- 566
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 567
	end -- 567
end -- 553
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 572
	self:syncRuntimeHooks() -- 573
	local safeDt = math.min( -- 574
		0.05, -- 574
		math.max(0, dt) -- 574
	) -- 574
	self.time = self.time + safeDt -- 575
	if self.toastTimer > 0 then -- 576
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 577
	end -- 577
	if self.screen == "title" and self.boundPlay ~= nil then -- 579
		self.audio:stopRoomTransient() -- 580
		self.boundPlay = nil -- 581
	end -- 581
	self.audio:update(safeDt) -- 583
	self.xiaoman3d:hide() -- 584
	self.cam.projection = nil -- 585
	self.soundscape:updateMenu(self.screen, self.audio) -- 586
	self:setVisible(true) -- 587
	self:clearAll() -- 588
	local uiScale = self:resizeInterface(w, h) -- 589
	local act = self.menus:updateAndDrawScreen( -- 590
		dt, -- 591
		self.screen, -- 592
		input, -- 593
		self.stage, -- 594
		self.bgDraw, -- 595
		self.bgGlow, -- 596
		self.backdropArt, -- 597
		self.uiArt, -- 598
		self.uiDraw, -- 599
		self.uiInkDraw, -- 600
		self.uiGlow, -- 601
		self.texts, -- 602
		w, -- 603
		h, -- 604
		uiScale, -- 605
		self.stageVp.safeUi -- 606
	) -- 606
	if self.screen == "title" then -- 608
		self.sceneFx:drawTitleAtmosphere( -- 609
			self.bgGlow, -- 609
			self.fgGlow, -- 609
			self.backdropArt, -- 609
			self.worldArt, -- 609
			w, -- 609
			h, -- 609
			self.time -- 609
		) -- 609
	end -- 609
	self:drawToast(w / uiScale) -- 611
	self:finishFrame() -- 612
	return act -- 613
end -- 572
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 617
	local offers = p:getStoryTalentOffers() -- 618
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 619
		return false -- 620
	end -- 620
	if input.inputMode == "gamepad" and not input.uiPressed then -- 622
		return false -- 623
	end -- 623
	local useUiPtr = input.uiInside or input.uiPressed -- 625
	local ____useUiPtr_10 -- 626
	if useUiPtr then -- 626
		____useUiPtr_10 = input.uiInside -- 626
	else -- 626
		____useUiPtr_10 = input.inside -- 626
	end -- 626
	local inside = ____useUiPtr_10 -- 626
	if not inside then -- 627
		return false -- 628
	end -- 628
	local uiScale = math.max( -- 630
		0.25, -- 630
		math.min(w / 1280, h / 720) -- 630
	) -- 630
	local uiW = w / uiScale -- 631
	local uiH = h / uiScale -- 632
	local rawX = useUiPtr and input.uiX or input.mx -- 633
	local rawY = useUiPtr and input.uiY or input.my -- 634
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 635
	local boxes = self.hud:talentCardRects( -- 636
		uiW, -- 636
		uiH, -- 636
		#offers, -- 636
		input:isTouchMode(), -- 636
		self.stageVp.safeUi.top -- 636
	) -- 636
	local i = 0 -- 637
	do -- 637
		i = 0 -- 638
		while i < #boxes do -- 638
			if boxes[i + 1]:containsPoint(pointer) then -- 639
				return p:chooseTalent(i) -- 640
			end -- 640
			i = i + 1 -- 638
		end -- 638
	end -- 638
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 644
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 645
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 646
end -- 617
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 651
	self:syncRuntimeHooks() -- 652
	self:setVisible(true) -- 653
	if self.boundPlay ~= p then -- 654
		self:bindPlay(p, w, h) -- 655
	end -- 655
	local safeDt = math.min( -- 657
		0.05, -- 657
		math.max(0.001, dt) -- 657
	) -- 657
	if self.toastTimer > 0 then -- 658
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 659
	end -- 659
	self.audio:setPaused(p.paused) -- 661
	self.audio:setCameraRef( -- 662
		self.cam.x, -- 662
		w / math.max(0.25, self.cam.ppu) -- 662
	) -- 662
	self.audio:update(safeDt) -- 663
	local ev -- 665
	local worldDt = 0 -- 666
	local uiDt = 0 -- 667
	if not p.paused then -- 669
		ev = self.adapter:sample(p) -- 671
		local ____ev_shotFired_11 -- 672
		if ev.shotFired then -- 672
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 672
		else -- 672
			____ev_shotFired_11 = nil -- 672
		end -- 672
		local shotMuzzle = ____ev_shotFired_11 -- 672
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 673
		self.audio:ingestEvents(ev, p) -- 674
		if ev.playerHit then -- 675
			input:vibrate(0.036) -- 676
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 677
			input:vibrate(0.024) -- 678
		elseif ev.coverDeflect then -- 679
			input:vibrate(0.018) -- 680
		elseif ev.knockPulse then -- 681
			input:vibrate(0.014) -- 682
		end -- 682
	else -- 682
		ev = self.adapter:emptyFrame(p) -- 686
		self.narrative.wipeT = 0 -- 687
	end -- 687
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 690
	if not p.paused then -- 691
		local clampedScale = math.max( -- 692
			0, -- 692
			math.min(2, view.timeScale) -- 692
		) -- 692
		uiDt = safeDt -- 693
		worldDt = safeDt * clampedScale -- 694
	end -- 694
	local uiScale = self:resizeInterface(w, h) -- 697
	local uiW = w / uiScale -- 698
	local uiH = h / uiScale -- 699
	local ctx = { -- 701
		p = p, -- 702
		view = view, -- 703
		events = ev, -- 704
		input = input, -- 705
		cam = self.cam, -- 706
		audio = self.audio, -- 707
		assets = self.worldArt, -- 708
		backdropArt = self.backdropArt, -- 709
		worldArt = self.worldArt, -- 710
		uiArt = self.uiArt, -- 711
		uiMask = self.uiMask, -- 712
		dioramaBg = self.dioramaBg, -- 713
		dioramaWorld = self.dioramaWorld, -- 714
		dioramaFg = self.dioramaFg, -- 715
		texts = self.texts, -- 716
		worldDt = worldDt, -- 717
		uiDt = uiDt, -- 718
		w = w, -- 719
		h = h, -- 720
		uiW = uiW, -- 721
		uiH = uiH, -- 722
		uiScale = uiScale, -- 723
		safeUi = self.stageVp.safeUi, -- 724
		paused = p.paused -- 725
	} -- 725
	local i = 0 -- 729
	do -- 729
		i = 0 -- 730
		while i < #self.plugins do -- 730
			local pl = self.plugins[i + 1] -- 731
			if pl.update ~= nil then -- 732
				pl:update(ctx) -- 733
			end -- 733
			i = i + 1 -- 730
		end -- 730
	end -- 730
	self.roguelikeUi:update(ctx) -- 736
	if not p.paused then -- 738
		self.time = self.time + worldDt -- 739
		self.cam:update(worldDt, p, w, h) -- 740
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 741
		self.audio:setCameraRef( -- 742
			self.cam.x, -- 742
			w / math.max(0.25, self.cam.ppu) -- 742
		) -- 742
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 743
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 744
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 745
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 746
		if view.visualMode == "pixel" then -- 747
			self.sceneFx:update(worldDt, p, self.cam) -- 748
		end -- 748
		self.vfx:update( -- 750
			worldDt, -- 750
			themeOf(p.room.key).ambient -- 750
		) -- 750
		self.hud:update(safeDt, p) -- 751
		self.narrative:update(safeDt, p, ev, input.frameInteractPressed) -- 752
	else -- 752
		self.cam:update(0, p, w, h) -- 754
	end -- 754
	self:clearAll() -- 757
	local use3D = self.xiaoman3d:supports(p, view.visualMode) -- 759
	if use3D then -- 760
		self.xiaoman3d:render( -- 761
			p, -- 761
			self.cam, -- 761
			self.actors, -- 761
			worldDt, -- 761
			w, -- 761
			h, -- 761
			self.stageVp, -- 761
			self.worldOverlayDraw -- 761
		) -- 761
	else -- 761
		self.xiaoman3d:hide() -- 763
		self.cam.projection = nil -- 764
		local backdropHandled = false -- 767
		do -- 767
			i = 0 -- 768
			while i < #self.plugins do -- 768
				local pl = self.plugins[i + 1] -- 769
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 770
					backdropHandled = true -- 771
				end -- 771
				i = i + 1 -- 768
			end -- 768
		end -- 768
		if not backdropHandled then -- 774
			self.stage:drawBackdrop( -- 775
				self.bgDraw, -- 775
				self.bgGlow, -- 775
				self.backdropArt, -- 775
				p, -- 775
				self.cam, -- 775
				self.time -- 775
			) -- 775
		end -- 775
		if view.visualMode == "pixel" then -- 777
			self.escortWorld:drawBackdropOverlay( -- 778
				self.bgDraw, -- 778
				self.bgGlow, -- 778
				self.backdropArt, -- 778
				p, -- 778
				self.cam, -- 778
				self.time, -- 778
				self.escortTowerDraw -- 778
			) -- 778
			self.sceneFx:drawBackdropFx( -- 779
				self.bgDraw, -- 779
				self.bgGlow, -- 779
				self.backdropArt, -- 779
				p, -- 779
				self.cam -- 779
			) -- 779
		end -- 779
		local worldHandled = false -- 783
		do -- 783
			i = 0 -- 784
			while i < #self.plugins do -- 784
				local pl = self.plugins[i + 1] -- 785
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 786
					worldHandled = true -- 787
				end -- 787
				i = i + 1 -- 784
			end -- 784
		end -- 784
		if not worldHandled then -- 790
			self.stage:drawPlayableWorld( -- 791
				self.groundDraw, -- 792
				self.fgGlow, -- 793
				self.worldArt, -- 794
				p, -- 795
				self.cam, -- 796
				self.time, -- 797
				self.occlusion, -- 798
				worldDt, -- 799
				self.groundArt, -- 800
				self.fgDraw, -- 801
				self.worldOverlayDraw -- 802
			) -- 802
		end -- 802
		local propsHandled = false -- 807
		do -- 807
			i = 0 -- 808
			while i < #self.plugins do -- 808
				local pl = self.plugins[i + 1] -- 809
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 810
					propsHandled = true -- 811
				end -- 811
				i = i + 1 -- 808
			end -- 808
		end -- 808
		if not propsHandled then -- 814
			self.props:drawAll( -- 815
				self.fgDraw, -- 815
				self.fgGlow, -- 815
				self.worldArt, -- 815
				p, -- 815
				self.cam, -- 815
				self.time, -- 815
				self.occlusion, -- 815
				worldDt, -- 815
				self.groundArt -- 815
			) -- 815
		end -- 815
		if view.visualMode == "pixel" then -- 817
			self.escortWorld:drawWorldSetpieces( -- 818
				self.fgDraw, -- 818
				self.fgGlow, -- 818
				self.worldArt, -- 818
				p, -- 818
				view, -- 818
				self.cam, -- 818
				self.time -- 818
			) -- 818
			self.sceneFx:drawWorldFx( -- 819
				self.fgDraw, -- 819
				self.fgGlow, -- 819
				self.worldArt, -- 819
				p, -- 819
				self.cam -- 819
			) -- 819
		end -- 819
		if view.visualMode ~= "museum" then -- 823
			local pose -- 824
			for ____, pl in ipairs(self.plugins) do -- 825
				if pl.drawPartyPose ~= nil then -- 826
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 827
					if pose ~= nil then -- 828
						break -- 828
					end -- 828
				end -- 828
			end -- 828
			self.actors:drawAll( -- 831
				self.worldOverlayDraw, -- 831
				self.fgGlow, -- 831
				self.worldArt, -- 831
				p, -- 831
				self.cam, -- 831
				pose -- 831
			) -- 831
		end -- 831
		do -- 831
			i = 0 -- 833
			while i < #self.plugins do -- 833
				local pl = self.plugins[i + 1] -- 834
				if pl.drawActorsOverlay ~= nil then -- 835
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 836
				end -- 836
				i = i + 1 -- 833
			end -- 833
		end -- 833
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 839
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 842
		if view.visualMode == "pixel" then -- 845
			self.stage:drawForegroundFraming( -- 846
				self.worldOverlayDraw, -- 846
				w, -- 846
				h, -- 846
				p, -- 846
				self.cam -- 846
			) -- 846
			self.escortWorld:drawForegroundFraming( -- 847
				self.worldOverlayDraw, -- 847
				self.fgGlow, -- 847
				self.worldArt, -- 847
				p, -- 847
				self.cam, -- 847
				self.time -- 847
			) -- 847
			self.sceneFx:drawForegroundWeather( -- 848
				self.fgGlow, -- 848
				p, -- 848
				self.cam, -- 848
				w, -- 848
				h -- 848
			) -- 848
		end -- 848
	end -- 848
	self.vfx:drawScreenVfx( -- 851
		self.fgGlow, -- 851
		w, -- 851
		h, -- 851
		p.room.key, -- 851
		view.visualMode ~= "pixel" -- 851
	) -- 851
	local action = {type = "none"} -- 854
	if p.paused then -- 855
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 856
		action = self.menus:updateAndDrawPause( -- 860
			safeDt, -- 861
			input, -- 862
			self.uiDraw, -- 863
			self.uiInkDraw, -- 864
			self.uiArt, -- 865
			self.uiGlow, -- 866
			self.texts, -- 867
			uiW, -- 868
			uiH, -- 869
			uiScale, -- 870
			view.assistHintsEnabled, -- 871
			function() -- 872
				local next = self.contract:toggleAssistHints() -- 873
				input.settings.assistHints = next -- 874
				saveControlSettings(input.settings) -- 875
			end, -- 872
			self.stageVp.safeUi, -- 877
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 878
			view.roguelike.active, -- 879
			function() -- 880
				self.roguelikeUi:openLedger() -- 881
			end, -- 880
			canSaveCurrent -- 883
		) -- 883
	else -- 883
		local cutsceneHandled = false -- 887
		do -- 887
			i = 0 -- 888
			while i < #self.plugins do -- 888
				local pl = self.plugins[i + 1] -- 889
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 890
					self.uiDraw, -- 891
					self.uiInkDraw, -- 891
					self.uiArt, -- 891
					self.uiGlow, -- 891
					ctx -- 891
				) then -- 891
					cutsceneHandled = true -- 892
				end -- 892
				i = i + 1 -- 888
			end -- 888
		end -- 888
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 896
		if not cutsceneHandled and not roguelikeModal then -- 897
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 898
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 899
			local ____useHudPtr_12 -- 900
			if useHudPtr then -- 900
				____useHudPtr_12 = input.uiInside -- 900
			else -- 900
				____useHudPtr_12 = input.inside -- 900
			end -- 900
			local hudPtrInside = ____useHudPtr_12 -- 900
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 901
			self.hud:draw( -- 902
				self.uiDraw, -- 903
				self.uiInkDraw, -- 904
				self.uiArt, -- 905
				self.uiGlow, -- 906
				self.texts, -- 907
				p, -- 908
				self.cam, -- 909
				self.vfx, -- 910
				self.narrative.letterbox, -- 911
				uiScale, -- 912
				view.assistHintsEnabled, -- 913
				true, -- 914
				input.inputMode, -- 915
				input.gamepadLayout, -- 916
				self.stageVp.safeUi, -- 917
				input.retryHoldProgress, -- 918
				touchOverlayVisible, -- 919
				hudPtr, -- 920
				hudPtrInside -- 921
			) -- 921
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 923
			local savedBannerT = self.narrative.bannerT -- 924
			if suppressBanner then -- 925
				self.narrative.bannerT = 0 -- 926
			end -- 926
			self.narrative:draw( -- 928
				self.uiDraw, -- 929
				self.uiInkDraw, -- 930
				self.uiGlow, -- 931
				self.uiArt, -- 932
				self.texts, -- 933
				p, -- 934
				uiW, -- 935
				uiH, -- 936
				view.assistHintsEnabled, -- 937
				input.inputMode, -- 938
				input.gamepadLayout, -- 939
				self.stageVp.safeUi -- 940
			) -- 940
			if suppressBanner then -- 942
				self.narrative.bannerT = savedBannerT -- 943
			end -- 943
		elseif cutsceneHandled then -- 945
			self.narrative:drawCutsceneDialogue( -- 947
				self.uiDraw, -- 948
				self.uiInkDraw, -- 949
				self.uiArt, -- 950
				self.texts, -- 951
				p, -- 952
				uiW, -- 953
				uiH, -- 954
				self.stageVp.safeUi -- 955
			) -- 955
		end -- 955
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 959
		do -- 959
			i = 0 -- 960
			while i < #self.plugins do -- 960
				local pl = self.plugins[i + 1] -- 961
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 962
					self.uiDraw, -- 963
					self.uiInkDraw, -- 963
					self.uiArt, -- 963
					self.uiGlow, -- 963
					ctx -- 963
				) then -- 963
					suppressReticle = true -- 964
				end -- 964
				i = i + 1 -- 960
			end -- 960
		end -- 960
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 967
			self.uiDraw, -- 968
			self.uiInkDraw, -- 968
			self.uiArt, -- 968
			self.uiGlow, -- 968
			ctx -- 968
		) then -- 968
			suppressReticle = true -- 969
		end -- 969
		if not suppressReticle then -- 971
			self.hud:drawReticleOverlay( -- 972
				self.uiInkDraw, -- 973
				self.uiArt, -- 974
				self.uiGlow, -- 975
				p, -- 976
				self.cam, -- 977
				self.vfx, -- 978
				self.narrative.letterbox, -- 979
				uiScale, -- 980
				input:isTouchMode() -- 981
			) -- 981
		end -- 981
		if view.isRehearsal then -- 986
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 987
			drawSilkVeil( -- 988
				self.uiDraw, -- 988
				self.uiArt, -- 988
				"rehearsal_tag_veil", -- 988
				uiW * 0.5, -- 988
				uiH - 22 - self.stageVp.safeUi.top, -- 988
				168, -- 988
				26, -- 988
				PALETTE.inkWarm, -- 988
				0.74, -- 988
				8 -- 988
			) -- 988
			self.texts:put( -- 989
				"xs", -- 989
				badgeText, -- 989
				uiW * 0.5, -- 989
				uiH - 22 - self.stageVp.safeUi.top, -- 989
				toColor(PALETTE.amberCore), -- 989
				0.5, -- 989
				0.5, -- 989
				"Center", -- 989
				1.2, -- 989
				0.92, -- 989
				0.08 -- 989
			) -- 989
		end -- 989
	end -- 989
	self:drawToast(uiW) -- 993
	self:finishFrame() -- 994
	return action -- 995
end -- 651
return ____exports -- 651
