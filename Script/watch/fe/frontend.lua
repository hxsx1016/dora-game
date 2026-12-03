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
	) end -- 197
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
			if self.plugins[i + 1].id == plugin.id then -- 227
				self.plugins[i + 1] = plugin -- 229
				self:syncRuntimeHooks() -- 230
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 230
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
	local ____self_plugins_0 = self.plugins -- 227
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 237
	self:syncRuntimeHooks() -- 238
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 238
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
			if self.plugins[i + 1].id ~= id then -- 248
				self.plugins[w + 1] = self.plugins[i + 1] -- 250
				w = w + 1 -- 251
			end -- 251
			i = i + 1 -- 248
		end -- 248
	end -- 248
	__TS__ArraySetLength(self.plugins, w) -- 248
	self:syncRuntimeHooks() -- 255
end -- 245
function WatchFrontend.prototype.getPlugin(self, id) -- 259
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 259
		return self.roguelikeUi -- 261
	end -- 261
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #self.plugins do -- 264
			if self.plugins[i + 1].id == id then -- 264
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
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 281
	local g = _G -- 282
	local ____temp_1 -- 283
	if g.package ~= nil then -- 283
		____temp_1 = g.package.loaded -- 283
	else -- 283
		____temp_1 = nil -- 283
	end -- 283
	local loaded = ____temp_1 -- 283
	if loaded == nil then -- 283
		return -- 285
	end -- 285
	local rawFe = loaded["watch.fe"] -- 287
	if rawFe ~= nil and type(rawFe) == "table" then -- 287
		local watchFe = rawFe -- 289
		if watchFe.contract ~= self.contract then -- 289
			watchFe.contract = self.contract -- 291
			watchFe.audio = self.audio -- 292
			watchFe.soundscape = self.soundscape -- 293
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 294
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 295
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 296
		end -- 296
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 298
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 299
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 300
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 301
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 302
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 303
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 304
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 305
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 306
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 307
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 308
		watchFe.roguelikeUi = self.roguelikeUi -- 309
	end -- 309
end -- 281
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 313
	local scale = math.max( -- 314
		0.25, -- 314
		math.min(w / 1280, h / 720) -- 314
	) -- 314
	self.uiLayer.scaleX = scale -- 315
	self.uiLayer.scaleY = scale -- 316
	return scale -- 317
end -- 313
function WatchFrontend.prototype.setVisible(self, v) -- 321
	self.layerRoot.visible = v -- 322
	if not v then -- 322
		self.xiaoman3d:hide() -- 324
		self.cam.projection = nil -- 325
		self.texts:hideAll() -- 326
	end -- 326
end -- 321
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 331
	self:syncRuntimeHooks() -- 332
	self.boundPlay = p -- 333
	p.useEscortDeathSummary = true -- 334
	p:openTalentDraft() -- 335
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 336
	self.xiaoman3d:hide() -- 337
	self.cam.projection = nil -- 338
	self.cam:snap(p, w, h) -- 339
	self.adapter:reset(p) -- 340
	self.contract:resetForRoom(p) -- 341
	self.audio:stopRoomTransient() -- 342
	self.soundscape:resetForRoom(p) -- 343
	self.actors:reset(p) -- 344
	self.sceneFx:reset(p.room.key) -- 345
	self.occlusion:reset() -- 346
	self.vfx:reset() -- 347
	self.hud:reset(p) -- 348
	self.narrative:onEnterRoom(p.room.key) -- 349
	local initView = self.contract:peekSnapshot(p) -- 351
	if #self.plugins > 0 then -- 351
		local i = 0 -- 353
		do -- 353
			i = 0 -- 354
			while i < #self.plugins do -- 354
				local pl = self.plugins[i + 1] -- 355
				if pl.onBindPlay ~= nil then -- 355
					pl:onBindPlay(p, initView) -- 357
				end -- 357
				i = i + 1 -- 354
			end -- 354
		end -- 354
	end -- 354
	self.roguelikeUi:onBindPlay(p, initView) -- 361
end -- 331
function WatchFrontend.prototype.clearAll(self) -- 364
	self.bgDraw:clear() -- 365
	self.escortTowerDraw:clear() -- 366
	self.bgGlow:clear() -- 367
	self.groundDraw:clear() -- 368
	self.fgDraw:clear() -- 369
	self.worldOverlayDraw:clear() -- 370
	self.fgGlow:clear() -- 371
	self.uiDraw:clear() -- 372
	self.uiInkDraw:clear() -- 373
	self.uiGlow:clear() -- 374
	self.uiMask:clear() -- 375
	self.backdropArt:beginFrame() -- 376
	self.groundArt:beginFrame() -- 377
	self.dioramaBg:beginFrame() -- 378
	self.dioramaWorld:beginFrame() -- 379
	self.dioramaFg:beginFrame() -- 380
	self.worldArt:beginFrame() -- 381
	self.uiArt:beginFrame() -- 382
	self.texts:beginFrame() -- 383
end -- 364
function WatchFrontend.prototype.finishFrame(self) -- 386
	self.backdropArt:endFrame() -- 387
	self.groundArt:endFrame() -- 388
	self.dioramaBg:endFrame() -- 389
	self.dioramaWorld:endFrame() -- 390
	self.dioramaFg:endFrame() -- 391
	self.worldArt:endFrame() -- 392
	self.uiArt:endFrame() -- 393
	self.texts:endFrame() -- 394
end -- 386
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 398
	self.stageVp = vp -- 399
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 400
end -- 398
function WatchFrontend.prototype.showToast(self, text, duration) -- 404
	if duration == nil then -- 404
		duration = 1.8 -- 404
	end -- 404
	self.toastText = text -- 405
	self.toastTimer = duration -- 406
end -- 404
function WatchFrontend.prototype.getToastText(self) -- 409
	return self.toastTimer > 0 and self.toastText or "" -- 410
end -- 409
function WatchFrontend.prototype.drawToast(self, uiW) -- 413
	if self.toastTimer <= 0 or self.toastText == "" then -- 413
		return -- 415
	end -- 415
	local alpha = math.min(1, self.toastTimer * 2.4) -- 417
	local cx = uiW * 0.5 -- 418
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6 -- 419
	local veilW = math.max( -- 420
		340, -- 420
		math.min( -- 420
			uiW - 80, -- 420
			visualTextWidth(self.toastText, 18) + 84 -- 420
		) -- 420
	) -- 420
	drawSilkVeil( -- 421
		self.uiDraw, -- 421
		self.uiArt, -- 421
		"fe_toast_veil", -- 421
		cx, -- 421
		cy, -- 421
		veilW, -- 421
		40, -- 421
		PALETTE.inkWarm, -- 421
		0.88 * alpha, -- 421
		9 -- 421
	) -- 421
	self.texts:put( -- 422
		"sm", -- 422
		self.toastText, -- 422
		cx, -- 422
		cy, -- 422
		toColor(PALETTE.amberCore), -- 422
		0.5, -- 422
		0.5, -- 422
		"Center", -- 422
		1.4, -- 422
		0.96 * alpha, -- 422
		0.08 -- 422
	) -- 422
end -- 413
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 426
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 426
		return false -- 429
	end -- 429
	local useUiPtr = input.uiInside or input.uiPressed -- 431
	local ____useUiPtr_2 -- 432
	if useUiPtr then -- 432
		____useUiPtr_2 = input.uiInside -- 432
	else -- 432
		____useUiPtr_2 = input.inside -- 432
	end -- 432
	local inside = ____useUiPtr_2 -- 432
	local ____useUiPtr_3 -- 433
	if useUiPtr then -- 433
		____useUiPtr_3 = input.uiPressed -- 433
	else -- 433
		____useUiPtr_3 = input.fire.pressed -- 433
	end -- 433
	local pressed = ____useUiPtr_3 -- 433
	if not inside or not pressed then -- 433
		return false -- 435
	end -- 435
	local uiScale = math.max( -- 437
		0.25, -- 437
		math.min(w / 1280, h / 720) -- 437
	) -- 437
	local rawX = useUiPtr and input.uiX or input.mx -- 438
	local rawY = useUiPtr and input.uiY or input.my -- 439
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 440
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 441
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 442
	return rect.width > 0 and rect:containsPoint(pointer) -- 443
end -- 426
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 447
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 447
		return "none" -- 450
	end -- 450
	local hit = self.hud:getInteractPromptHit() -- 452
	if hit == nil then -- 452
		return "none" -- 454
	end -- 454
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 456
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
	local ____useUiPtr_6 -- 459
	if useUiPtr then -- 459
		____useUiPtr_6 = input.uiHeld -- 459
	else -- 459
		____useUiPtr_6 = input.fire.held -- 459
	end -- 459
	local held = ____useUiPtr_6 -- 459
	if not inside then -- 459
		return "none" -- 461
	end -- 461
	if hit.mode == "tap" and not pressed then -- 461
		return "none" -- 464
	end -- 464
	if hit.mode == "hold" and not held and not pressed then -- 464
		return "none" -- 467
	end -- 467
	local uiScale = math.max( -- 469
		0.25, -- 469
		math.min(w / 1280, h / 720) -- 469
	) -- 469
	local rawX = useUiPtr and input.uiX or input.mx -- 470
	local rawY = useUiPtr and input.uiY or input.my -- 471
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 472
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 473
end -- 447
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 476
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 477
end -- 476
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 481
	local offers = p:getStoryTalentOffers() -- 482
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 482
		return {} -- 484
	end -- 484
	local uiScale = math.max( -- 486
		0.25, -- 486
		math.min(w / 1280, h / 720) -- 486
	) -- 486
	return self.hud:talentCardRects( -- 487
		w / uiScale, -- 487
		h / uiScale, -- 487
		#offers, -- 487
		touchMode, -- 487
		self.stageVp.safeUi.top -- 487
	) -- 487
end -- 481
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 491
	if not p.escortFailed then -- 491
		return nil -- 493
	end -- 493
	local uiScale = math.max( -- 495
		0.25, -- 495
		math.min(w / 1280, h / 720) -- 495
	) -- 495
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 496
end -- 491
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 500
	if not p.escortFailed then -- 500
		return "" -- 502
	end -- 502
	if input.inputMode == "gamepad" and not input.uiPressed then -- 502
		return "" -- 505
	end -- 505
	local useUiPtr = input.uiInside or input.uiPressed -- 507
	local ____useUiPtr_7 -- 508
	if useUiPtr then -- 508
		____useUiPtr_7 = input.uiInside -- 508
	else -- 508
		____useUiPtr_7 = input.inside -- 508
	end -- 508
	local inside = ____useUiPtr_7 -- 508
	if not inside then -- 508
		return "" -- 510
	end -- 510
	local uiScale = math.max( -- 512
		0.25, -- 512
		math.min(w / 1280, h / 720) -- 512
	) -- 512
	local rawX = useUiPtr and input.uiX or input.mx -- 513
	local rawY = useUiPtr and input.uiY or input.my -- 514
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 515
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 516
	if btns.retry:containsPoint(pointer) then -- 516
		self.roguelikeUi.deathSelected = 0 -- 518
		return "retry" -- 519
	end -- 519
	if btns.title:containsPoint(pointer) then -- 519
		self.roguelikeUi.deathSelected = 1 -- 522
		return "title" -- 523
	end -- 523
	return "" -- 525
end -- 500
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 528
	if kind == "hover" then -- 528
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 530
	elseif kind == "confirm" then -- 530
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 532
	elseif kind == "back" then -- 532
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 534
	elseif kind == "start" then -- 534
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 536
	elseif kind == "pauseOpen" then -- 536
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 538
	elseif kind == "pauseClose" then -- 538
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 540
	elseif kind == "toggle" then -- 540
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 542
	end -- 542
end -- 528
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 547
	self:syncRuntimeHooks() -- 548
	local safeDt = math.min( -- 549
		0.05, -- 549
		math.max(0, dt) -- 549
	) -- 549
	self.time = self.time + safeDt -- 550
	if self.toastTimer > 0 then -- 550
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 552
	end -- 552
	if self.screen == "title" and self.boundPlay ~= nil then -- 552
		self.audio:stopRoomTransient() -- 555
		self.boundPlay = nil -- 556
	end -- 556
	self.audio:update(safeDt) -- 558
	self.xiaoman3d:hide() -- 559
	self.cam.projection = nil -- 560
	self.soundscape:updateMenu(self.screen, self.audio) -- 561
	self:setVisible(true) -- 562
	self:clearAll() -- 563
	local uiScale = self:resizeInterface(w, h) -- 564
	local act = self.menus:updateAndDrawScreen( -- 565
		dt, -- 566
		self.screen, -- 567
		input, -- 568
		self.stage, -- 569
		self.bgDraw, -- 570
		self.bgGlow, -- 571
		self.backdropArt, -- 572
		self.uiArt, -- 573
		self.uiDraw, -- 574
		self.uiInkDraw, -- 575
		self.uiGlow, -- 576
		self.texts, -- 577
		w, -- 578
		h, -- 579
		uiScale, -- 580
		self.stageVp.safeUi -- 581
	) -- 581
	if self.screen == "title" then -- 581
		self.sceneFx:drawTitleAtmosphere( -- 584
			self.bgGlow, -- 584
			self.fgGlow, -- 584
			self.backdropArt, -- 584
			self.worldArt, -- 584
			w, -- 584
			h, -- 584
			self.time -- 584
		) -- 584
	end -- 584
	self:drawToast(w / uiScale) -- 586
	self:finishFrame() -- 587
	return act -- 588
end -- 547
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 592
	local offers = p:getStoryTalentOffers() -- 593
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 593
		return false -- 595
	end -- 595
	if input.inputMode == "gamepad" and not input.uiPressed then -- 595
		return false -- 598
	end -- 598
	local useUiPtr = input.uiInside or input.uiPressed -- 600
	local ____useUiPtr_8 -- 601
	if useUiPtr then -- 601
		____useUiPtr_8 = input.uiInside -- 601
	else -- 601
		____useUiPtr_8 = input.inside -- 601
	end -- 601
	local inside = ____useUiPtr_8 -- 601
	if not inside then -- 601
		return false -- 603
	end -- 603
	local uiScale = math.max( -- 605
		0.25, -- 605
		math.min(w / 1280, h / 720) -- 605
	) -- 605
	local uiW = w / uiScale -- 606
	local uiH = h / uiScale -- 607
	local rawX = useUiPtr and input.uiX or input.mx -- 608
	local rawY = useUiPtr and input.uiY or input.my -- 609
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 610
	local boxes = self.hud:talentCardRects( -- 611
		uiW, -- 611
		uiH, -- 611
		#offers, -- 611
		input:isTouchMode(), -- 611
		self.stageVp.safeUi.top -- 611
	) -- 611
	local i = 0 -- 612
	do -- 612
		i = 0 -- 613
		while i < #boxes do -- 613
			if boxes[i + 1]:containsPoint(pointer) then -- 613
				return p:chooseTalent(i) -- 615
			end -- 615
			i = i + 1 -- 613
		end -- 613
	end -- 613
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 619
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 620
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 621
end -- 592
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 626
	self:syncRuntimeHooks() -- 627
	self:setVisible(true) -- 628
	if self.boundPlay ~= p then -- 628
		self:bindPlay(p, w, h) -- 630
	end -- 630
	local safeDt = math.min( -- 632
		0.05, -- 632
		math.max(0.001, dt) -- 632
	) -- 632
	if self.toastTimer > 0 then -- 632
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 634
	end -- 634
	self.audio:setPaused(p.paused) -- 636
	self.audio:setCameraRef( -- 637
		self.cam.x, -- 637
		w / math.max(0.25, self.cam.ppu) -- 637
	) -- 637
	self.audio:update(safeDt) -- 638
	local ev -- 640
	local worldDt = 0 -- 641
	local uiDt = 0 -- 642
	if not p.paused then -- 642
		ev = self.adapter:sample(p) -- 646
		local ____ev_shotFired_9 -- 647
		if ev.shotFired then -- 647
			____ev_shotFired_9 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 647
		else -- 647
			____ev_shotFired_9 = nil -- 647
		end -- 647
		local shotMuzzle = ____ev_shotFired_9 -- 647
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 648
		self.audio:ingestEvents(ev, p) -- 649
		if ev.playerHit then -- 649
			input:vibrate(0.036) -- 651
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 651
			input:vibrate(0.024) -- 653
		elseif ev.coverDeflect then -- 653
			input:vibrate(0.018) -- 655
		elseif ev.knockPulse then -- 655
			input:vibrate(0.014) -- 657
		end -- 657
	else -- 657
		ev = self.adapter:emptyFrame(p) -- 661
		self.narrative.wipeT = 0 -- 662
	end -- 662
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 665
	if not p.paused then -- 665
		local clampedScale = math.max( -- 667
			0, -- 667
			math.min(2, view.timeScale) -- 667
		) -- 667
		uiDt = safeDt -- 668
		worldDt = safeDt * clampedScale -- 669
	end -- 669
	local uiScale = self:resizeInterface(w, h) -- 672
	local uiW = w / uiScale -- 673
	local uiH = h / uiScale -- 674
	local ctx = { -- 676
		p = p, -- 677
		view = view, -- 678
		events = ev, -- 679
		input = input, -- 680
		cam = self.cam, -- 681
		audio = self.audio, -- 682
		assets = self.worldArt, -- 683
		backdropArt = self.backdropArt, -- 684
		worldArt = self.worldArt, -- 685
		uiArt = self.uiArt, -- 686
		uiMask = self.uiMask, -- 687
		dioramaBg = self.dioramaBg, -- 688
		dioramaWorld = self.dioramaWorld, -- 689
		dioramaFg = self.dioramaFg, -- 690
		texts = self.texts, -- 691
		worldDt = worldDt, -- 692
		uiDt = uiDt, -- 693
		w = w, -- 694
		h = h, -- 695
		uiW = uiW, -- 696
		uiH = uiH, -- 697
		uiScale = uiScale, -- 698
		safeUi = self.stageVp.safeUi, -- 699
		paused = p.paused -- 700
	} -- 700
	local i = 0 -- 704
	do -- 704
		i = 0 -- 705
		while i < #self.plugins do -- 705
			local pl = self.plugins[i + 1] -- 706
			if pl.update ~= nil then -- 706
				pl:update(ctx) -- 708
			end -- 708
			i = i + 1 -- 705
		end -- 705
	end -- 705
	self.roguelikeUi:update(ctx) -- 711
	if not p.paused then -- 711
		self.time = self.time + worldDt -- 714
		self.cam:update(worldDt, p, w, h) -- 715
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 716
		self.audio:setCameraRef( -- 717
			self.cam.x, -- 717
			w / math.max(0.25, self.cam.ppu) -- 717
		) -- 717
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 718
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 719
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 720
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 721
		if view.visualMode == "pixel" then -- 721
			self.sceneFx:update(worldDt, p, self.cam) -- 723
		end -- 723
		self.vfx:update( -- 725
			worldDt, -- 725
			themeOf(p.room.key).ambient -- 725
		) -- 725
		self.hud:update(safeDt, p) -- 726
		self.narrative:update(safeDt, p, ev, input.frameInteractPressed) -- 727
	else -- 727
		self.cam:update(0, p, w, h) -- 729
	end -- 729
	self:clearAll() -- 732
	local use3D = self.xiaoman3d:supports(p, view.visualMode) -- 734
	if use3D then -- 734
		self.xiaoman3d:render( -- 736
			p, -- 736
			self.cam, -- 736
			self.actors, -- 736
			worldDt, -- 736
			w, -- 736
			h, -- 736
			self.stageVp, -- 736
			self.worldOverlayDraw -- 736
		) -- 736
	else -- 736
		self.xiaoman3d:hide() -- 738
		self.cam.projection = nil -- 739
		local backdropHandled = false -- 742
		do -- 742
			i = 0 -- 743
			while i < #self.plugins do -- 743
				local pl = self.plugins[i + 1] -- 744
				if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 744
					backdropHandled = true -- 746
				end -- 746
				i = i + 1 -- 743
			end -- 743
		end -- 743
		if not backdropHandled then -- 743
			self.stage:drawBackdrop( -- 750
				self.bgDraw, -- 750
				self.bgGlow, -- 750
				self.backdropArt, -- 750
				p, -- 750
				self.cam, -- 750
				self.time -- 750
			) -- 750
		end -- 750
		if view.visualMode == "pixel" then -- 750
			self.escortWorld:drawBackdropOverlay( -- 753
				self.bgDraw, -- 753
				self.bgGlow, -- 753
				self.backdropArt, -- 753
				p, -- 753
				self.cam, -- 753
				self.time, -- 753
				self.escortTowerDraw -- 753
			) -- 753
			self.sceneFx:drawBackdropFx( -- 754
				self.bgDraw, -- 754
				self.bgGlow, -- 754
				self.backdropArt, -- 754
				p, -- 754
				self.cam -- 754
			) -- 754
		end -- 754
		local worldHandled = false -- 758
		do -- 758
			i = 0 -- 759
			while i < #self.plugins do -- 759
				local pl = self.plugins[i + 1] -- 760
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 760
					worldHandled = true -- 762
				end -- 762
				i = i + 1 -- 759
			end -- 759
		end -- 759
		if not worldHandled then -- 759
			self.stage:drawPlayableWorld( -- 766
				self.groundDraw, -- 767
				self.fgGlow, -- 768
				self.worldArt, -- 769
				p, -- 770
				self.cam, -- 771
				self.time, -- 772
				self.occlusion, -- 773
				worldDt, -- 774
				self.groundArt, -- 775
				self.fgDraw, -- 776
				self.worldOverlayDraw -- 777
			) -- 777
		end -- 777
		local propsHandled = false -- 782
		do -- 782
			i = 0 -- 783
			while i < #self.plugins do -- 783
				local pl = self.plugins[i + 1] -- 784
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 784
					propsHandled = true -- 786
				end -- 786
				i = i + 1 -- 783
			end -- 783
		end -- 783
		if not propsHandled then -- 783
			self.props:drawAll( -- 790
				self.fgDraw, -- 790
				self.fgGlow, -- 790
				self.worldArt, -- 790
				p, -- 790
				self.cam, -- 790
				self.time, -- 790
				self.occlusion, -- 790
				worldDt, -- 790
				self.groundArt -- 790
			) -- 790
		end -- 790
		if view.visualMode == "pixel" then -- 790
			self.escortWorld:drawWorldSetpieces( -- 793
				self.fgDraw, -- 793
				self.fgGlow, -- 793
				self.worldArt, -- 793
				p, -- 793
				view, -- 793
				self.cam, -- 793
				self.time -- 793
			) -- 793
			self.sceneFx:drawWorldFx( -- 794
				self.fgDraw, -- 794
				self.fgGlow, -- 794
				self.worldArt, -- 794
				p, -- 794
				self.cam -- 794
			) -- 794
		end -- 794
		if view.visualMode ~= "museum" then -- 794
			local pose -- 799
			for ____, pl in ipairs(self.plugins) do -- 800
				if pl.drawPartyPose ~= nil then -- 800
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 802
					if pose ~= nil then -- 802
						break -- 803
					end -- 803
				end -- 803
			end -- 803
			self.actors:drawAll( -- 806
				self.worldOverlayDraw, -- 806
				self.fgGlow, -- 806
				self.worldArt, -- 806
				p, -- 806
				self.cam, -- 806
				pose -- 806
			) -- 806
		end -- 806
		do -- 806
			i = 0 -- 808
			while i < #self.plugins do -- 808
				local pl = self.plugins[i + 1] -- 809
				if pl.drawActorsOverlay ~= nil then -- 809
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 811
				end -- 811
				i = i + 1 -- 808
			end -- 808
		end -- 808
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 814
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 817
		if view.visualMode == "pixel" then -- 817
			self.stage:drawForegroundFraming( -- 821
				self.worldOverlayDraw, -- 821
				w, -- 821
				h, -- 821
				p, -- 821
				self.cam -- 821
			) -- 821
			self.escortWorld:drawForegroundFraming( -- 822
				self.worldOverlayDraw, -- 822
				self.fgGlow, -- 822
				self.worldArt, -- 822
				p, -- 822
				self.cam, -- 822
				self.time -- 822
			) -- 822
			self.sceneFx:drawForegroundWeather( -- 823
				self.fgGlow, -- 823
				p, -- 823
				self.cam, -- 823
				w, -- 823
				h -- 823
			) -- 823
		end -- 823
	end -- 823
	self.vfx:drawScreenVfx( -- 826
		self.fgGlow, -- 826
		w, -- 826
		h, -- 826
		p.room.key, -- 826
		view.visualMode ~= "pixel" -- 826
	) -- 826
	local action = {type = "none"} -- 829
	if p.paused then -- 829
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 831
		action = self.menus:updateAndDrawPause( -- 835
			safeDt, -- 836
			input, -- 837
			self.uiDraw, -- 838
			self.uiInkDraw, -- 839
			self.uiArt, -- 840
			self.uiGlow, -- 841
			self.texts, -- 842
			uiW, -- 843
			uiH, -- 844
			uiScale, -- 845
			view.assistHintsEnabled, -- 846
			function() -- 847
				local next = self.contract:toggleAssistHints() -- 848
				input.settings.assistHints = next -- 849
				saveControlSettings(input.settings) -- 850
			end, -- 847
			self.stageVp.safeUi, -- 852
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 853
			view.roguelike.active, -- 854
			function() -- 855
				self.roguelikeUi:openLedger() -- 856
			end, -- 855
			canSaveCurrent -- 858
		) -- 858
	else -- 858
		local cutsceneHandled = false -- 862
		do -- 862
			i = 0 -- 863
			while i < #self.plugins do -- 863
				local pl = self.plugins[i + 1] -- 864
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 864
					self.uiDraw, -- 866
					self.uiInkDraw, -- 866
					self.uiArt, -- 866
					self.uiGlow, -- 866
					ctx -- 866
				) then -- 866
					cutsceneHandled = true -- 867
				end -- 867
				i = i + 1 -- 863
			end -- 863
		end -- 863
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 871
		if not cutsceneHandled and not roguelikeModal then -- 871
			local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 873
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 874
			local ____useHudPtr_10 -- 875
			if useHudPtr then -- 875
				____useHudPtr_10 = input.uiInside -- 875
			else -- 875
				____useHudPtr_10 = input.inside -- 875
			end -- 875
			local hudPtrInside = ____useHudPtr_10 -- 875
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 876
			self.hud:draw( -- 877
				self.uiDraw, -- 878
				self.uiInkDraw, -- 879
				self.uiArt, -- 880
				self.uiGlow, -- 881
				self.texts, -- 882
				p, -- 883
				self.cam, -- 884
				self.vfx, -- 885
				self.narrative.letterbox, -- 886
				uiScale, -- 887
				view.assistHintsEnabled, -- 888
				true, -- 889
				input.inputMode, -- 890
				input.gamepadLayout, -- 891
				self.stageVp.safeUi, -- 892
				input.retryHoldProgress, -- 893
				touchOverlayVisible, -- 894
				hudPtr, -- 895
				hudPtrInside -- 896
			) -- 896
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 898
			local savedBannerT = self.narrative.bannerT -- 899
			if suppressBanner then -- 899
				self.narrative.bannerT = 0 -- 901
			end -- 901
			self.narrative:draw( -- 903
				self.uiDraw, -- 904
				self.uiInkDraw, -- 905
				self.uiGlow, -- 906
				self.uiArt, -- 907
				self.texts, -- 908
				p, -- 909
				uiW, -- 910
				uiH, -- 911
				view.assistHintsEnabled, -- 912
				input.inputMode, -- 913
				input.gamepadLayout, -- 914
				self.stageVp.safeUi -- 915
			) -- 915
			if suppressBanner then -- 915
				self.narrative.bannerT = savedBannerT -- 918
			end -- 918
		elseif cutsceneHandled then -- 918
			self.narrative:drawCutsceneDialogue( -- 922
				self.uiDraw, -- 923
				self.uiInkDraw, -- 924
				self.uiArt, -- 925
				self.texts, -- 926
				p, -- 927
				uiW, -- 928
				uiH, -- 929
				self.stageVp.safeUi -- 930
			) -- 930
		end -- 930
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 934
		do -- 934
			i = 0 -- 935
			while i < #self.plugins do -- 935
				local pl = self.plugins[i + 1] -- 936
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 936
					self.uiDraw, -- 938
					self.uiInkDraw, -- 938
					self.uiArt, -- 938
					self.uiGlow, -- 938
					ctx -- 938
				) then -- 938
					suppressReticle = true -- 939
				end -- 939
				i = i + 1 -- 935
			end -- 935
		end -- 935
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 935
			self.uiDraw, -- 943
			self.uiInkDraw, -- 943
			self.uiArt, -- 943
			self.uiGlow, -- 943
			ctx -- 943
		) then -- 943
			suppressReticle = true -- 944
		end -- 944
		if not suppressReticle then -- 944
			self.hud:drawReticleOverlay( -- 947
				self.uiInkDraw, -- 948
				self.uiArt, -- 949
				self.uiGlow, -- 950
				p, -- 951
				self.cam, -- 952
				self.vfx, -- 953
				self.narrative.letterbox, -- 954
				uiScale, -- 955
				input:isTouchMode() -- 956
			) -- 956
		end -- 956
		if view.isRehearsal then -- 956
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 962
			drawSilkVeil( -- 963
				self.uiDraw, -- 963
				self.uiArt, -- 963
				"rehearsal_tag_veil", -- 963
				uiW * 0.5, -- 963
				uiH - 22 - self.stageVp.safeUi.top, -- 963
				168, -- 963
				26, -- 963
				PALETTE.inkWarm, -- 963
				0.74, -- 963
				8 -- 963
			) -- 963
			self.texts:put( -- 964
				"xs", -- 964
				badgeText, -- 964
				uiW * 0.5, -- 964
				uiH - 22 - self.stageVp.safeUi.top, -- 964
				toColor(PALETTE.amberCore), -- 964
				0.5, -- 964
				0.5, -- 964
				"Center", -- 964
				1.2, -- 964
				0.92, -- 964
				0.08 -- 964
			) -- 964
		end -- 964
	end -- 964
	self:drawToast(uiW) -- 968
	self:finishFrame() -- 969
	return action -- 970
end -- 626
return ____exports -- 626