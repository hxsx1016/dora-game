-- [ts]: frontend.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local BlendFunc = ____Dora.BlendFunc -- 13
local Color = ____Dora.Color -- 13
local DrawNode = ____Dora.DrawNode -- 13
local Node = ____Dora.Node -- 13
local Rect = ____Dora.Rect -- 13
local Vec2 = ____Dora.Vec2 -- 13
local ____controls_config = require("Script.watch.controls_config") -- 16
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 16
local saveControlSettings = ____controls_config.saveControlSettings -- 16
local ____platform = require("Script.watch.platform") -- 17
local computeStageViewport = ____platform.computeStageViewport -- 17
local ____adapter = require("Script.watch.fe.adapter") -- 18
local PlayAdapter = ____adapter.PlayAdapter -- 18
local ____assets = require("Script.watch.fe.assets") -- 19
local AssetSlotHost = ____assets.AssetSlotHost -- 19
local ____audio = require("Script.watch.fe.audio") -- 20
local AudioDirector = ____audio.AudioDirector -- 20
local ____bgm = require("Script.watch.fe.bgm") -- 21
local SoundscapeDirector = ____bgm.SoundscapeDirector -- 21
local ____camera = require("Script.watch.fe.camera") -- 22
local CameraDirector = ____camera.CameraDirector -- 22
local ____contract = require("Script.watch.fe.contract") -- 23
local DualRouteContract = ____contract.DualRouteContract -- 23
local ____atmosphere_grade = require("Script.watch.fe.renderer.atmosphere_grade") -- 25
local AtmosphereGradeSystem = ____atmosphere_grade.AtmosphereGradeSystem -- 25
local ____impact_state = require("Script.watch.fe.renderer.impact_state") -- 26
local ImpactState = ____impact_state.ImpactState -- 26
local ____cinematic_timings = require("Script.watch.fe.cutscenes.cinematic_timings") -- 27
local CinematicTimingController = ____cinematic_timings.CinematicTimingController -- 27
local createEmptyCamCue = ____cinematic_timings.createEmptyCamCue -- 27
local ____video_player = require("Script.watch.fe.cutscenes.video_player") -- 28
local CinematicVideoPlayer = ____video_player.CinematicVideoPlayer -- 28
local ____world3d = require("Script.watch.fe.world3d.world3d") -- 29
local World3DScene = ____world3d.World3DScene -- 29
local ____textpool = require("Script.watch.fe.ui.textpool") -- 30
local TextPool = ____textpool.TextPool -- 30
local ____hud = require("Script.watch.fe.ui.hud") -- 31
local HudRenderer = ____hud.HudRenderer -- 31
local ____narrative = require("Script.watch.fe.ui.narrative") -- 32
local NarrativeRenderer = ____narrative.NarrativeRenderer -- 32
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 33
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 33
local ____waypoint_overlay = require("Script.watch.fe.ui.waypoint_overlay") -- 34
local WaypointOverlay = ____waypoint_overlay.WaypointOverlay -- 34
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book") -- 35
local JitTipCardRenderer = ____tutorial_book.JitTipCardRenderer -- 35
local computeJitTipCloseRect = ____tutorial_book.computeJitTipCloseRect -- 35
local ____menus = require("Script.watch.fe.ui.menus") -- 36
local MenuRenderer = ____menus.MenuRenderer -- 36
local ____theme = require("Script.watch.fe.theme") -- 37
local PALETTE = ____theme.PALETTE -- 37
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 37
local drawHairline = ____theme.drawHairline -- 37
local drawSilkVeil = ____theme.drawSilkVeil -- 37
local fillRadialGlow = ____theme.fillRadialGlow -- 37
local toColor = ____theme.toColor -- 37
local visualTextWidth = ____theme.visualTextWidth -- 37
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 38
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 38
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 39
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 39
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 40
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 40
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 40
--- 竖屏信息带内容设计高度上限（状态行 72 + 目标卡 40 + 对白面板 88 + 行距）；触控层胶囊定位依赖同一数值。
local PORTRAIT_BAND_DESIGN_H = 286 -- 43
____exports.WatchFrontend = __TS__Class() -- 45
local WatchFrontend = ____exports.WatchFrontend -- 45
WatchFrontend.name = "WatchFrontend" -- 45
function WatchFrontend.prototype.____constructor(self, parent) -- 101
	self.cam = __TS__New(CameraDirector) -- 61
	self.adapter = __TS__New(PlayAdapter) -- 62
	self.contract = __TS__New( -- 63
		DualRouteContract, -- 63
		function(p) return self:canPickStoryTalent(p) end -- 63
	) -- 63
	self.audio = __TS__New(AudioDirector) -- 64
	self.soundscape = __TS__New(SoundscapeDirector) -- 65
	self.impact = __TS__New(ImpactState) -- 67
	self.cinematics = __TS__New(CinematicTimingController) -- 68
	self.atmosphereGrade = __TS__New(AtmosphereGradeSystem) -- 69
	self.hud = __TS__New(HudRenderer) -- 71
	self.narrative = __TS__New(NarrativeRenderer) -- 72
	self.waypoints = __TS__New(WaypointOverlay) -- 73
	self.jitTip = __TS__New(JitTipCardRenderer) -- 74
	self.menus = __TS__New(MenuRenderer) -- 75
	self.plugins = {} -- 78
	self.screen = "title" -- 80
	self.time = 0 -- 81
	self.stageVp = computeStageViewport(1280, 720) -- 83
	self.fullscreenUi = false -- 84
	self.uiSafe = {left = 0, right = 0, top = 0, bottom = 0} -- 91
	self.stageTransformActive = true -- 92
	self.toastText = "" -- 93
	self.toastTimer = 0 -- 94
	self.tutorialDoneSel = 0 -- 95
	self.brandVideoTried = false -- 98
	self.playedVideos = {} -- 99
	self.layerRoot = Node() -- 102
	self.layerRoot.order = 5 -- 103
	self.layerRoot:addTo(parent) -- 104
	self.world3d = __TS__New(World3DScene, self.layerRoot) -- 105
	self.stageMatte = DrawNode() -- 106
	self.stageMatte.order = 50 -- 107
	self.stageMatte:addTo(parent) -- 108
	self.layerRoot:onCleanup(function() -- 110
		self.world3d:hide() -- 111
		self.videoPlayer:stop() -- 112
		self.atmosphereGrade:clearPostEffect() -- 113
	end) -- 110
	self.audio:attachHost(self.layerRoot) -- 116
	self.audio:prewarmUiAudio() -- 117
	self.menus.onUiSound = function(____, kind) -- 118
		self:playMenuUiSound(kind) -- 119
	end -- 118
	self.menus.onAudioSettingsChanged = function(____, inp) -- 121
		self.audio:applyUserVolumes(inp.settings) -- 122
		if inp.settings.muted and not self.audio:isAllMuted() then -- 122
			inp.settings.muted = false -- 124
			saveControlSettings(inp.settings) -- 125
		end -- 125
	end -- 121
	self.menus.onAssistSettingsChanged = function(____, inp) -- 128
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 129
	end -- 128
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 131
		if rowId == "modeLock" then -- 131
			if inp:isModeLocked() then -- 131
				self:showToast( -- 134
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 134
					2.2 -- 134
				) -- 134
			else -- 134
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 136
			end -- 136
		elseif rowId == "modeSelect" then -- 136
			self:showToast( -- 139
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 139
				2.4 -- 139
			) -- 139
		end -- 139
	end -- 131
	local additive = BlendFunc("SrcAlpha", "One") -- 143
	self.bgDraw = DrawNode() -- 145
	self.bgDraw.order = 10 -- 146
	self.bgDraw:addTo(self.layerRoot) -- 147
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 149
	self.bgGlow = DrawNode() -- 151
	self.bgGlow.order = 15 -- 152
	self.bgGlow.blendFunc = additive -- 153
	self.bgGlow:addTo(self.layerRoot) -- 154
	self.worldOverlayDraw = DrawNode() -- 156
	self.worldOverlayDraw.order = 33 -- 157
	self.worldOverlayDraw:addTo(self.layerRoot) -- 158
	self.fgGlow = DrawNode() -- 160
	self.fgGlow.order = 35 -- 161
	self.fgGlow.blendFunc = additive -- 162
	self.fgGlow:addTo(self.layerRoot) -- 163
	self.uiLayer = Node() -- 166
	self.uiLayer.order = 52 -- 167
	self.uiLayer:addTo(parent) -- 168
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
	self.videoPlayer = __TS__New(CinematicVideoPlayer, self.uiLayer, 5) -- 192
	self.bandRoot = Node() -- 195
	self.bandRoot.order = 51 -- 196
	self.bandRoot.visible = false -- 197
	self.bandRoot:addTo(parent) -- 198
	self.bandDraw = DrawNode() -- 199
	self.bandDraw.order = 0 -- 200
	self.bandDraw:addTo(self.bandRoot) -- 201
	self.bandArt = __TS__New(AssetSlotHost, self.bandRoot, 2) -- 202
	self.bandInk = DrawNode() -- 203
	self.bandInk.order = 4 -- 204
	self.bandInk:addTo(self.bandRoot) -- 205
	self.bandGlow = DrawNode() -- 206
	self.bandGlow.order = 6 -- 207
	self.bandGlow.blendFunc = additive -- 208
	self.bandGlow:addTo(self.bandRoot) -- 209
	self.bandTexts = __TS__New(TextPool, self.bandRoot, 10, { -- 210
		xs = 24, -- 210
		sm = 10, -- 210
		md = 8, -- 210
		lg = 2, -- 210
		seal = 4, -- 210
		sealLg = 2 -- 210
	}) -- 210
	self.roguelikeUi = __TS__New( -- 213
		RoguelikeUiPlugin, -- 213
		self.contract, -- 214
		function() return self.hud.talentSelected end, -- 215
		function(idx) -- 216
			self.hud.talentSelected = idx -- 217
		end -- 216
	) -- 216
	self.hud.roguelikeUiHandled = true -- 220
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 221
		w, -- 222
		h, -- 222
		count, -- 222
		touchMode, -- 222
		safeTop -- 222
	) end -- 222
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 224
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 225
end -- 101
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 228
	local i = 0 -- 229
	do -- 229
		i = 0 -- 230
		while i < #self.plugins do -- 230
			if self.plugins[i + 1].id == plugin.id then -- 230
				self.plugins[i + 1] = plugin -- 232
				self:syncRuntimeHooks() -- 233
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 233
					plugin:onBindPlay( -- 235
						self.boundPlay, -- 235
						self.contract:peekSnapshot(self.boundPlay) -- 235
					) -- 235
				end -- 235
				return -- 237
			end -- 237
			i = i + 1 -- 230
		end -- 230
	end -- 230
	local ____self_plugins_0 = self.plugins -- 230
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 240
	self:syncRuntimeHooks() -- 241
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 241
		plugin:onBindPlay( -- 243
			self.boundPlay, -- 243
			self.contract:peekSnapshot(self.boundPlay) -- 243
		) -- 243
	end -- 243
end -- 228
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 247
	local w = 0 -- 248
	local i = 0 -- 249
	do -- 249
		i = 0 -- 250
		while i < #self.plugins do -- 250
			if self.plugins[i + 1].id ~= id then -- 250
				self.plugins[w + 1] = self.plugins[i + 1] -- 252
				w = w + 1 -- 253
			end -- 253
			i = i + 1 -- 250
		end -- 250
	end -- 250
	__TS__ArraySetLength(self.plugins, w) -- 250
	self:syncRuntimeHooks() -- 257
end -- 247
function WatchFrontend.prototype.getPlugin(self, id) -- 260
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 260
		return self.roguelikeUi -- 262
	end -- 262
	local i = 0 -- 264
	do -- 264
		i = 0 -- 265
		while i < #self.plugins do -- 265
			if self.plugins[i + 1].id == id then -- 265
				return self.plugins[i + 1] -- 267
			end -- 267
			i = i + 1 -- 265
		end -- 265
	end -- 265
	return nil -- 270
end -- 260
function WatchFrontend.prototype.getPlugins(self) -- 273
	return self.plugins -- 274
end -- 273
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 277
	local pl = self:getPlugin("fe-02-reload-wheel") -- 278
	if pl == nil or pl.getState == nil then -- 278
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
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 301
	local g = _G -- 302
	local ____temp_3 -- 303
	if g.package ~= nil then -- 303
		____temp_3 = g.package.loaded -- 303
	else -- 303
		____temp_3 = nil -- 303
	end -- 303
	local loaded = ____temp_3 -- 303
	if loaded == nil then -- 303
		return -- 305
	end -- 305
	local rawFe = loaded["watch.fe"] -- 307
	if rawFe ~= nil and type(rawFe) == "table" then -- 307
		local watchFe = rawFe -- 309
		if watchFe.contract ~= self.contract then -- 309
			watchFe.contract = self.contract -- 311
			watchFe.audio = self.audio -- 312
			watchFe.soundscape = self.soundscape -- 313
			watchFe.world3d = self.world3d -- 314
			watchFe.impact = self.impact -- 315
			watchFe.cinematics = self.cinematics -- 316
			watchFe.videoPlayer = self.videoPlayer -- 317
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 318
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 319
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 320
		end -- 320
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 322
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 323
		watchFe.roguelikeUi = self.roguelikeUi -- 324
	end -- 324
end -- 301
function WatchFrontend.prototype.applyStageUi(self) -- 328
	local vp = self.stageVp -- 329
	local scale = math.max( -- 330
		0.25, -- 330
		math.min(vp.stageW / 1280, vp.stageH / 720) -- 330
	) -- 330
	self.uiLayer.position = Vec2(vp.stageX, vp.stageY) -- 331
	self.uiLayer.scaleX = scale -- 332
	self.uiLayer.scaleY = scale -- 333
	self.fullscreenUi = false -- 334
	self.uiSafe = vp.safeUi -- 335
end -- 328
function WatchFrontend.prototype.applyFullscreenUi(self) -- 338
	local vp = self.stageVp -- 339
	local scale = math.max(0.25, vp.uiFullScale) -- 340
	self.uiLayer.position = Vec2(0, 0) -- 341
	self.uiLayer.scaleX = scale -- 342
	self.uiLayer.scaleY = scale -- 343
	self.fullscreenUi = true -- 344
	self.uiSafe = self:fullscreenSafeInsets() -- 345
end -- 338
function WatchFrontend.prototype.fullscreenSafeInsets(self) -- 348
	local vp = self.stageVp -- 349
	local scale = math.max(0.25, vp.uiFullScale) -- 350
	return { -- 351
		left = math.min( -- 352
			160, -- 352
			math.max(0, vp.safe.left) / scale -- 352
		), -- 352
		right = math.min( -- 353
			160, -- 353
			math.max(0, vp.safe.right) / scale -- 353
		), -- 353
		top = math.min( -- 354
			160, -- 354
			math.max(0, vp.safe.top) / scale -- 354
		), -- 354
		bottom = math.min( -- 355
			160, -- 355
			math.max(0, vp.safe.bottom) / scale -- 355
		) -- 355
	} -- 355
end -- 348
function WatchFrontend.prototype.shouldUseFullscreenUi(self, pausedPlay) -- 359
	if pausedPlay == nil then -- 359
		pausedPlay = false -- 359
	end -- 359
	local vp = self.stageVp -- 360
	if not vp.isPortrait or not vp.portraitUi then -- 360
		return false -- 362
	end -- 362
	if self.screen ~= "play" then -- 362
		return true -- 365
	end -- 365
	return pausedPlay -- 367
end -- 359
function WatchFrontend.prototype.useStageTransform(self) -- 370
	if not self.stageTransformActive then -- 370
		self.stageTransformActive = true -- 372
		self.layerRoot.position = Vec2(self.stageVp.stageX, self.stageVp.stageY) -- 373
		self:drawStageMatte(self.stageVp) -- 374
	end -- 374
	self:applyStageUi() -- 376
end -- 370
function WatchFrontend.prototype.useFullscreenTransform(self, takeLayerRoot) -- 379
	self.stageTransformActive = false -- 380
	if takeLayerRoot then -- 380
		self.layerRoot.position = Vec2(0, 0) -- 382
		self.stageMatte:clear() -- 383
	end -- 383
	self:applyFullscreenUi() -- 385
end -- 379
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 388
	local scale = math.max( -- 389
		0.25, -- 389
		math.min(w / 1280, h / 720) -- 389
	) -- 389
	self.uiLayer.scaleX = scale -- 390
	self.uiLayer.scaleY = scale -- 391
	return scale -- 392
end -- 388
function WatchFrontend.prototype.setVisible(self, v) -- 395
	self.layerRoot.visible = v -- 396
	self.stageMatte.visible = v -- 397
	if not v then -- 397
		self.world3d:hide() -- 399
		self.videoPlayer:stop() -- 400
		self.cam.projection = nil -- 401
		self.texts:hideAll() -- 402
	end -- 402
end -- 395
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 406
	self:syncRuntimeHooks() -- 407
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 408
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 409
	self.boundPlay = p -- 410
	p.useEscortDeathSummary = true -- 411
	p:openTalentDraft() -- 412
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 413
	self.videoPlayer:stop() -- 414
	if prevRoomKey == "" or p.room.key == "city_night" then -- 414
		self.playedVideos = {} -- 416
	end -- 416
	self.cam.projection = nil -- 418
	self.cam:snap(p, w, h) -- 419
	self.adapter:reset(p) -- 420
	self.contract:resetForRoom(p) -- 421
	self.audio:stopRoomTransient() -- 422
	self.soundscape:resetForRoom(p) -- 423
	self.cinematics:reset(p) -- 424
	self.impact:reset() -- 425
	self.atmosphereGrade:reset() -- 426
	self.hud:reset(p) -- 427
	self.waypoints:reset() -- 428
	self.jitTip:dismiss() -- 429
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 430
	local initView = self.contract:peekSnapshot(p) -- 432
	local i = 0 -- 433
	do -- 433
		i = 0 -- 434
		while i < #self.plugins do -- 434
			local pl = self.plugins[i + 1] -- 435
			if pl.onBindPlay ~= nil then -- 435
				pl:onBindPlay(p, initView) -- 437
			end -- 437
			i = i + 1 -- 434
		end -- 434
	end -- 434
	self.roguelikeUi:onBindPlay(p, initView) -- 440
end -- 406
function WatchFrontend.prototype.clearAll(self) -- 443
	self.bgDraw:clear() -- 444
	self.bgGlow:clear() -- 445
	self.worldOverlayDraw:clear() -- 446
	self.fgGlow:clear() -- 447
	self.uiDraw:clear() -- 448
	self.uiInkDraw:clear() -- 449
	self.uiGlow:clear() -- 450
	self.uiMask:clear() -- 451
	self.backdropArt:beginFrame() -- 452
	self.uiArt:beginFrame() -- 453
	self.texts:beginFrame() -- 454
end -- 443
function WatchFrontend.prototype.finishFrame(self) -- 457
	self.backdropArt:endFrame() -- 458
	self.uiArt:endFrame() -- 459
	self.texts:endFrame() -- 460
end -- 457
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 463
	self.stageVp = vp -- 464
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 465
	self.stageTransformActive = true -- 466
	self:drawStageMatte(vp) -- 467
	self:applyStageUi() -- 468
end -- 463
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 471
	self.stageMatte:clear() -- 472
	local sx = vp.stageX -- 473
	local sy = vp.stageY -- 474
	local sw = vp.stageW -- 475
	local sh = vp.stageH -- 476
	local rightX = sx + sw -- 477
	local topY = sy + sh -- 478
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 478
		return -- 480
	end -- 480
	local ink = toColor(PALETTE.inkVoid, 255) -- 482
	local line = toColor(PALETTE.silkDim, 92) -- 483
	if sx > 0 then -- 483
		self.stageMatte:drawRect( -- 485
			Rect(0, 0, sx, vp.fullH), -- 485
			ink -- 485
		) -- 485
	end -- 485
	if rightX < vp.fullW then -- 485
		self.stageMatte:drawRect( -- 488
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 488
			ink -- 488
		) -- 488
	end -- 488
	if sy > 0 then -- 488
		self.stageMatte:drawRect( -- 491
			Rect(sx, 0, sw, sy), -- 491
			ink -- 491
		) -- 491
	end -- 491
	if topY < vp.fullH then -- 491
		self.stageMatte:drawRect( -- 494
			Rect(sx, topY, sw, vp.fullH - topY), -- 494
			ink -- 494
		) -- 494
	end -- 494
	if not vp.isPortrait then -- 494
		if sx > 0 or rightX < vp.fullW then -- 494
			self.stageMatte:drawSegment( -- 498
				Vec2(sx, sy), -- 498
				Vec2(sx, topY), -- 498
				1, -- 498
				line -- 498
			) -- 498
			self.stageMatte:drawSegment( -- 499
				Vec2(rightX, sy), -- 499
				Vec2(rightX, topY), -- 499
				1, -- 499
				line -- 499
			) -- 499
		end -- 499
		if sy > 0 or topY < vp.fullH then -- 499
			self.stageMatte:drawSegment( -- 502
				Vec2(sx, sy), -- 502
				Vec2(rightX, sy), -- 502
				1, -- 502
				line -- 502
			) -- 502
			self.stageMatte:drawSegment( -- 503
				Vec2(sx, topY), -- 503
				Vec2(rightX, topY), -- 503
				1, -- 503
				line -- 503
			) -- 503
		end -- 503
	end -- 503
end -- 471
function WatchFrontend.prototype.showToast(self, text, duration) -- 508
	if duration == nil then -- 508
		duration = 1.8 -- 508
	end -- 508
	self.toastText = text -- 509
	self.toastTimer = duration -- 510
end -- 508
function WatchFrontend.prototype.getToastText(self) -- 513
	return self.toastTimer > 0 and self.toastText or "" -- 514
end -- 513
function WatchFrontend.prototype.drawToast(self, uiW) -- 517
	if self.toastTimer <= 0 or self.toastText == "" then -- 517
		return -- 519
	end -- 519
	local alpha = math.min(1, self.toastTimer * 2.4) -- 521
	local cx = uiW * 0.5 -- 522
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 523
	local veilW = math.max( -- 524
		340, -- 524
		math.min( -- 524
			uiW - 80, -- 524
			visualTextWidth(self.toastText, 18) + 84 -- 524
		) -- 524
	) -- 524
	drawSilkVeil( -- 525
		self.uiDraw, -- 525
		self.uiArt, -- 525
		"fe_toast_veil", -- 525
		cx, -- 525
		cy, -- 525
		veilW, -- 525
		40, -- 525
		PALETTE.inkWarm, -- 525
		0.88 * alpha, -- 525
		9 -- 525
	) -- 525
	self.texts:put( -- 526
		"sm", -- 526
		self.toastText, -- 526
		cx, -- 526
		cy, -- 526
		toColor(PALETTE.amberCore), -- 526
		0.5, -- 526
		0.5, -- 526
		"Center", -- 526
		1.4, -- 526
		0.96 * alpha, -- 526
		0.08 -- 526
	) -- 526
end -- 517
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 529
	local vp = self.stageVp -- 530
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and not self.videoPlayer:isActive() and self.narrative.letterbox < 0.55 -- 531
	if not active then -- 531
		self.bandRoot.visible = false -- 535
		return -- 536
	end -- 536
	local scale = math.max(0.25, vp.uiFullScale) -- 538
	local bandW = vp.fullW / scale -- 539
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 540
	local bandH = math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H) -- 541
	local bandPx = bandH * scale -- 542
	local bandY0 = vp.infoBandY0 + math.max( -- 543
		0, -- 543
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 543
	) -- 543
	self.bandRoot.visible = true -- 544
	self.bandRoot.position = Vec2(0, bandY0) -- 545
	self.bandRoot.scaleX = scale -- 546
	self.bandRoot.scaleY = scale -- 547
	self.bandDraw:clear() -- 548
	self.bandInk:clear() -- 549
	self.bandGlow:clear() -- 550
	self.bandArt:beginFrame() -- 551
	self.bandTexts:beginFrame() -- 552
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 553
	self.hud:draw( -- 559
		self.bandDraw, -- 560
		self.bandInk, -- 561
		self.bandArt, -- 562
		self.bandGlow, -- 563
		self.bandTexts, -- 564
		p, -- 565
		self.cam, -- 566
		self.impact, -- 567
		self.narrative.letterbox, -- 568
		scale, -- 569
		assistHintsEnabled, -- 570
		true, -- 571
		input.inputMode, -- 572
		input.gamepadLayout, -- 573
		safe, -- 574
		input.retryHoldProgress, -- 575
		true, -- 576
		Vec2(0, 0), -- 577
		false, -- 578
		0, -- 579
		true, -- 580
		true, -- 581
		bandW, -- 582
		bandH -- 583
	) -- 583
	self.narrative:drawPortraitBandGuidance( -- 585
		self.bandDraw, -- 586
		self.bandInk, -- 587
		self.bandGlow, -- 588
		self.bandArt, -- 589
		self.bandTexts, -- 590
		p, -- 591
		bandW, -- 592
		bandH, -- 593
		assistHintsEnabled, -- 594
		input.inputMode, -- 595
		input.gamepadLayout, -- 596
		safe -- 597
	) -- 597
	self.narrative:drawPortraitBandDialogue( -- 599
		self.bandDraw, -- 600
		self.bandInk, -- 601
		self.bandGlow, -- 602
		self.bandArt, -- 603
		self.bandTexts, -- 604
		p, -- 605
		bandW, -- 606
		bandH, -- 607
		input.inputMode, -- 608
		input.gamepadLayout, -- 609
		safe -- 610
	) -- 610
	self.bandTexts:endFrame() -- 612
	self.bandArt:endFrame() -- 613
end -- 529
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 616
	local uiScale = math.max( -- 617
		0.25, -- 617
		math.min(w / 1280, h / 720) -- 617
	) -- 617
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 618
end -- 616
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 621
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.videoPlayer:isActive() or self.narrative.letterbox >= 0.5 then -- 621
		return false -- 625
	end -- 625
	local useUiPtr = input.uiInside or input.uiPressed -- 627
	local ____useUiPtr_4 -- 628
	if useUiPtr then -- 628
		____useUiPtr_4 = input.uiInside -- 628
	else -- 628
		____useUiPtr_4 = input.inside -- 628
	end -- 628
	local inside = ____useUiPtr_4 -- 628
	local ____useUiPtr_5 -- 629
	if useUiPtr then -- 629
		____useUiPtr_5 = input.uiPressed -- 629
	else -- 629
		____useUiPtr_5 = input.fire.pressed -- 629
	end -- 629
	local pressed = ____useUiPtr_5 -- 629
	if not inside or not pressed then -- 629
		return false -- 631
	end -- 631
	local uiScale = math.max( -- 633
		0.25, -- 633
		math.min(w / 1280, h / 720) -- 633
	) -- 633
	local rawX = useUiPtr and input.uiX or input.mx -- 634
	local rawY = useUiPtr and input.uiY or input.my -- 635
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 636
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 637
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 638
	return rect.width > 0 and rect:containsPoint(pointer) -- 639
end -- 621
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 642
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.videoPlayer:isActive() or self.narrative.letterbox >= 0.5 then -- 642
		return "none" -- 646
	end -- 646
	local hit = self.hud:getInteractPromptHit() -- 648
	if hit == nil then -- 648
		return "none" -- 650
	end -- 650
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 652
	local ____useUiPtr_6 -- 653
	if useUiPtr then -- 653
		____useUiPtr_6 = input.uiInside -- 653
	else -- 653
		____useUiPtr_6 = input.inside -- 653
	end -- 653
	local inside = ____useUiPtr_6 -- 653
	local ____useUiPtr_7 -- 654
	if useUiPtr then -- 654
		____useUiPtr_7 = input.uiPressed -- 654
	else -- 654
		____useUiPtr_7 = input.fire.pressed -- 654
	end -- 654
	local pressed = ____useUiPtr_7 -- 654
	local ____useUiPtr_8 -- 655
	if useUiPtr then -- 655
		____useUiPtr_8 = input.uiHeld -- 655
	else -- 655
		____useUiPtr_8 = input.fire.held -- 655
	end -- 655
	local held = ____useUiPtr_8 -- 655
	if not inside then -- 655
		return "none" -- 657
	end -- 657
	if hit.mode == "tap" and not pressed then -- 657
		return "none" -- 660
	end -- 660
	if hit.mode == "hold" and not held and not pressed then -- 660
		return "none" -- 663
	end -- 663
	local uiScale = math.max( -- 665
		0.25, -- 665
		math.min(w / 1280, h / 720) -- 665
	) -- 665
	local rawX = useUiPtr and input.uiX or input.mx -- 666
	local rawY = useUiPtr and input.uiY or input.my -- 667
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 668
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 669
end -- 642
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 672
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and not self.videoPlayer:isActive() and self.roguelikeUi:canPickTalent() -- 673
end -- 672
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 676
	local offers = p:getStoryTalentOffers() -- 677
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 677
		return {} -- 679
	end -- 679
	local uiScale = math.max( -- 681
		0.25, -- 681
		math.min(w / 1280, h / 720) -- 681
	) -- 681
	return self.hud:talentCardRects( -- 682
		w / uiScale, -- 682
		h / uiScale, -- 682
		#offers, -- 682
		touchMode, -- 682
		self.stageVp.safeUi.top -- 682
	) -- 682
end -- 676
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 685
	if not p.escortFailed then -- 685
		return nil -- 687
	end -- 687
	local uiScale = math.max( -- 689
		0.25, -- 689
		math.min(w / 1280, h / 720) -- 689
	) -- 689
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 690
end -- 685
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 693
	if not p.escortFailed then -- 693
		return "" -- 695
	end -- 695
	if input.inputMode == "gamepad" and not input.uiPressed then -- 695
		return "" -- 698
	end -- 698
	local useUiPtr = input.uiInside or input.uiPressed -- 700
	local ____useUiPtr_9 -- 701
	if useUiPtr then -- 701
		____useUiPtr_9 = input.uiInside -- 701
	else -- 701
		____useUiPtr_9 = input.inside -- 701
	end -- 701
	local inside = ____useUiPtr_9 -- 701
	if not inside then -- 701
		return "" -- 703
	end -- 703
	local uiScale = math.max( -- 705
		0.25, -- 705
		math.min(w / 1280, h / 720) -- 705
	) -- 705
	local rawX = useUiPtr and input.uiX or input.mx -- 706
	local rawY = useUiPtr and input.uiY or input.my -- 707
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 708
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 709
	if btns.retry:containsPoint(pointer) then -- 709
		self.roguelikeUi.deathSelected = 0 -- 711
		return "retry" -- 712
	end -- 712
	if btns.title:containsPoint(pointer) then -- 712
		self.roguelikeUi.deathSelected = 1 -- 715
		return "title" -- 716
	end -- 716
	return "" -- 718
end -- 693
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 721
	if kind == "hover" then -- 721
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 723
	elseif kind == "confirm" then -- 723
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 725
	elseif kind == "back" then -- 725
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 727
	elseif kind == "start" then -- 727
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 729
	elseif kind == "pauseOpen" then -- 729
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 731
	elseif kind == "pauseClose" then -- 731
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 733
	elseif kind == "toggle" then -- 733
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 735
	end -- 735
end -- 721
function WatchFrontend.prototype.tryPlayOnceVideo(self, id, input) -- 739
	if self.playedVideos[id] then -- 739
		return -- 740
	end -- 740
	self.playedVideos[id] = true -- 741
	local vol = input.settings.muted and 0 or math.max( -- 742
		0, -- 742
		math.min(1, input.settings.masterVol) -- 742
	) -- 742
	self.videoPlayer:play(id, vol) -- 743
end -- 739
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 747
	self:syncRuntimeHooks() -- 748
	local safeDt = math.min( -- 749
		0.05, -- 749
		math.max(0, dt) -- 749
	) -- 749
	self.time = self.time + safeDt -- 750
	if self.toastTimer > 0 then -- 750
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 752
	end -- 752
	if self.screen == "title" and self.boundPlay ~= nil then -- 752
		self.audio:stopRoomTransient() -- 755
		self.boundPlay = nil -- 756
	end -- 756
	self.audio:update(safeDt) -- 758
	self.audio:noteFrameHealth(false) -- 759
	self.atmosphereGrade:clearPostEffect() -- 760
	self.cam.projection = nil -- 761
	self:setVisible(true) -- 762
	self:clearAll() -- 763
	self.bandRoot.visible = false -- 764
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 766
	local uiScale = 0 -- 767
	local menuW = w -- 768
	local menuH = h -- 769
	local menuSafe = self.stageVp.safeUi -- 770
	if fullscreenMenu then -- 770
		self:useFullscreenTransform(true) -- 772
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 773
		menuW = self.stageVp.fullW -- 774
		menuH = self.stageVp.fullH -- 775
		menuSafe = self:fullscreenSafeInsets() -- 776
	else -- 776
		self:useStageTransform() -- 778
		uiScale = self:resizeInterface(w, h) -- 779
	end -- 779
	if self.screen == "splash" then -- 779
		if not self.brandVideoTried then -- 779
			self.brandVideoTried = true -- 785
			local vol = input.settings.muted and 0 or math.max( -- 786
				0, -- 786
				math.min(1, input.settings.masterVol) -- 786
			) -- 786
			self.videoPlayer:play("brand_intro", vol) -- 787
		end -- 787
		if self.videoPlayer:isActive() then -- 787
			self.world3d:hide() -- 790
			local stillPlaying = self.videoPlayer:updateAndDraw( -- 791
				safeDt, -- 792
				input, -- 793
				self.uiDraw, -- 794
				self.texts, -- 795
				menuW, -- 796
				menuH, -- 797
				menuW / uiScale, -- 798
				menuH / uiScale -- 799
			) -- 799
			self:finishFrame() -- 801
			return stillPlaying and ({type = "none"}) or ({type = "splashDone"}) -- 802
		end -- 802
		self.world3d:hide() -- 804
	else -- 804
		if self.videoPlayer:isActive() then -- 804
			self.videoPlayer:stop() -- 807
		end -- 807
		self.world3d:renderTitle(safeDt, menuW, menuH, self.stageVp) -- 809
	end -- 809
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 812
	local act = self.menus:updateAndDrawScreen( -- 813
		dt, -- 814
		self.screen, -- 815
		input, -- 816
		self.bgDraw, -- 817
		self.bgGlow, -- 818
		self.backdropArt, -- 819
		self.uiArt, -- 820
		self.uiDraw, -- 821
		self.uiInkDraw, -- 822
		self.uiGlow, -- 823
		self.texts, -- 824
		menuW, -- 825
		menuH, -- 826
		uiScale, -- 827
		menuSafe -- 828
	) -- 828
	self:drawToast(menuW / uiScale) -- 830
	self:finishFrame() -- 831
	return act -- 832
end -- 747
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 835
	local offers = p:getStoryTalentOffers() -- 836
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 836
		return false -- 838
	end -- 838
	if input.inputMode == "gamepad" and not input.uiPressed then -- 838
		return false -- 841
	end -- 841
	local useUiPtr = input.uiInside or input.uiPressed -- 843
	local ____useUiPtr_10 -- 844
	if useUiPtr then -- 844
		____useUiPtr_10 = input.uiInside -- 844
	else -- 844
		____useUiPtr_10 = input.inside -- 844
	end -- 844
	local inside = ____useUiPtr_10 -- 844
	if not inside then -- 844
		return false -- 846
	end -- 846
	local uiScale = math.max( -- 848
		0.25, -- 848
		math.min(w / 1280, h / 720) -- 848
	) -- 848
	local uiW = w / uiScale -- 849
	local uiH = h / uiScale -- 850
	local rawX = useUiPtr and input.uiX or input.mx -- 851
	local rawY = useUiPtr and input.uiY or input.my -- 852
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 853
	local boxes = self.hud:talentCardRects( -- 854
		uiW, -- 854
		uiH, -- 854
		#offers, -- 854
		input:isTouchMode(), -- 854
		self.stageVp.safeUi.top -- 854
	) -- 854
	local i = 0 -- 855
	do -- 855
		i = 0 -- 856
		while i < #boxes do -- 856
			if boxes[i + 1]:containsPoint(pointer) then -- 856
				return p:chooseTalent(i) -- 858
			end -- 858
			i = i + 1 -- 856
		end -- 856
	end -- 856
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 861
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 862
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 863
end -- 835
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 868
	self:syncRuntimeHooks() -- 869
	self:setVisible(true) -- 870
	if self.boundPlay ~= p then -- 870
		self:bindPlay(p, w, h) -- 872
	end -- 872
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 874
	if not pauseFullscreen then -- 874
		self:useStageTransform() -- 876
	end -- 876
	local safeDt = math.min( -- 878
		0.05, -- 878
		math.max(0.001, dt) -- 878
	) -- 878
	if self.toastTimer > 0 then -- 878
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 880
	end -- 880
	self.audio:setPaused(p.paused) -- 882
	self.audio:setCameraRef( -- 883
		self.cam.x, -- 883
		self.cam:visibleWorldWidth() -- 883
	) -- 883
	self.audio:update(safeDt) -- 884
	self.audio:noteFrameHealth(p.paused) -- 885
	local ev -- 887
	local worldDt = 0 -- 888
	local uiDt = 0 -- 889
	if not p.paused then -- 889
		ev = self.adapter:sample(p) -- 892
		self.impact:ingest(ev, p, self.cam) -- 893
		self.audio:ingestEvents(ev, p) -- 894
		if ev.playerHit then -- 894
			input:vibrate(0.036) -- 896
		elseif ev.kegExploded then -- 896
			input:vibrate(0.042) -- 898
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 898
			input:vibrate(0.024) -- 900
		elseif ev.coverDeflect or ev.grazeDodge then -- 900
			input:vibrate(0.018) -- 902
		elseif ev.knockPulse then -- 902
			input:vibrate(0.014) -- 904
		end -- 904
	else -- 904
		ev = self.adapter:emptyFrame(p) -- 907
		self.narrative.wipeT = 0 -- 908
	end -- 908
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 911
	if not p.paused then -- 911
		local clampedScale = math.max( -- 913
			0, -- 913
			math.min(2, view.timeScale) -- 913
		) -- 913
		uiDt = safeDt -- 914
		worldDt = safeDt * clampedScale -- 915
	end -- 915
	local uiScale = self:resizeInterface(w, h) -- 918
	local uiW = w / uiScale -- 919
	local uiH = h / uiScale -- 920
	if not p.paused and not self.videoPlayer:isActive() and not view.isRehearsal then -- 920
		if p.room.key == "city_night" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow") and p.phaseTick < 25 then -- 920
			self:tryPlayOnceVideo("prologue_raid", input) -- 925
		elseif p.room.key == "city_night" and p.phase == "gate-count" and p.countTick < 20 then -- 925
			self:tryPlayOnceVideo("gate_farewell", input) -- 927
		elseif p.room.key == "outside" and __TS__ArraySome( -- 927
			ev.storyBeats, -- 928
			function(____, b) return b.beat == "red_cart_memory" end -- 928
		) then -- 928
			self:tryPlayOnceVideo("outside_sewing", input) -- 929
		elseif p.room.key == "museum" and p.phaseTick < 20 then -- 929
			self:tryPlayOnceVideo("well_matchcut", input) -- 931
		end -- 931
	end -- 931
	local ctx = { -- 935
		p = p, -- 936
		view = view, -- 937
		events = ev, -- 938
		input = input, -- 939
		cam = self.cam, -- 940
		audio = self.audio, -- 941
		uiArt = self.uiArt, -- 942
		uiMask = self.uiMask, -- 943
		texts = self.texts, -- 944
		worldDt = worldDt, -- 945
		uiDt = uiDt, -- 946
		w = w, -- 947
		h = h, -- 948
		uiW = uiW, -- 949
		uiH = uiH, -- 950
		uiScale = uiScale, -- 951
		safeUi = self.stageVp.safeUi, -- 952
		paused = p.paused -- 953
	} -- 953
	local i = 0 -- 956
	do -- 956
		i = 0 -- 957
		while i < #self.plugins do -- 957
			local pl = self.plugins[i + 1] -- 958
			if pl.update ~= nil then -- 958
				pl:update(ctx) -- 960
			end -- 960
			i = i + 1 -- 957
		end -- 957
	end -- 957
	self.roguelikeUi:update(ctx) -- 963
	local reloadScale = view.reloadSession.active and math.max( -- 965
		0.25, -- 965
		math.min(1, view.timeScale) -- 965
	) or 1 -- 965
	local focusScale = math.max( -- 966
		0.25, -- 966
		math.min( -- 966
			1, -- 966
			self.roguelikeUi:getFocusScale() -- 966
		) -- 966
	) -- 966
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 967
	if not p.paused then -- 967
		self.time = self.time + worldDt -- 970
		self.cam:update(worldDt, p, w, h) -- 971
		self.audio:setCameraRef( -- 972
			self.cam.x, -- 972
			self.cam:visibleWorldWidth() -- 972
		) -- 972
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 973
		self.impact:update(safeDt) -- 974
		self.hud:update(safeDt, p) -- 975
		self.narrative:update( -- 976
			safeDt, -- 976
			p, -- 976
			ev, -- 976
			input.frameInteractPressed, -- 976
			self.audio -- 976
		) -- 976
	else -- 976
		self.cam:update(0, p, w, h) -- 978
	end -- 978
	self:clearAll() -- 981
	if self.videoPlayer:isActive() then -- 981
		self.videoPlayer:setPaused(p.paused) -- 985
		local vol = input.settings.muted and 0 or math.max( -- 986
			0, -- 986
			math.min(1, input.settings.masterVol) -- 986
		) -- 986
		self.videoPlayer:setVolume(vol) -- 987
		if not p.paused then -- 987
			self.videoPlayer:updateAndDraw( -- 989
				safeDt, -- 989
				input, -- 989
				self.uiDraw, -- 989
				self.texts, -- 989
				w, -- 989
				h, -- 989
				uiW, -- 989
				uiH -- 989
			) -- 989
			self.bandRoot.visible = false -- 990
			self:drawToast(uiW) -- 991
			self:finishFrame() -- 992
			return {type = "none"} -- 993
		end -- 993
	end -- 993
	local camCue = p.paused and createEmptyCamCue() or self.cinematics:update( -- 998
		p, -- 1000
		view, -- 1000
		ev, -- 1000
		worldDt, -- 1000
		self.audio -- 1000
	) -- 1000
	self.world3d:renderPlay( -- 1001
		p, -- 1002
		self.cam, -- 1003
		ev, -- 1004
		self.impact, -- 1005
		self.impact:isHitstopped() and 0 or worldDt, -- 1006
		w, -- 1007
		h, -- 1008
		self.stageVp, -- 1009
		camCue -- 1010
	) -- 1010
	do -- 1010
		i = 0 -- 1014
		while i < #self.plugins do -- 1014
			local pl = self.plugins[i + 1] -- 1015
			if pl.drawWorldOverlay ~= nil then -- 1015
				pl:drawWorldOverlay(self.worldOverlayDraw, self.fgGlow, ctx) -- 1017
			end -- 1017
			i = i + 1 -- 1014
		end -- 1014
	end -- 1014
	self.roguelikeUi:drawWorldOverlay(self.worldOverlayDraw, self.fgGlow, ctx) -- 1020
	self.atmosphereGrade:update( -- 1023
		worldDt, -- 1023
		p, -- 1023
		view, -- 1023
		true, -- 1023
		camCue -- 1023
	) -- 1023
	self.atmosphereGrade:drawOverlay( -- 1024
		self.worldOverlayDraw, -- 1024
		self.fgGlow, -- 1024
		p, -- 1024
		view, -- 1024
		w, -- 1024
		h, -- 1024
		true, -- 1024
		camCue -- 1024
	) -- 1024
	self.impact:drawScreenFeedback(self.worldOverlayDraw, self.fgGlow, w, h) -- 1025
	local action = {type = "none"} -- 1028
	if p.paused then -- 1028
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1030
		if pauseFullscreen then -- 1030
			self:useFullscreenTransform(false) -- 1035
		end -- 1035
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1037
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1038
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1039
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1040
		action = self.menus:updateAndDrawPause( -- 1041
			safeDt, -- 1042
			input, -- 1043
			self.uiDraw, -- 1044
			self.uiInkDraw, -- 1045
			self.uiArt, -- 1046
			self.uiGlow, -- 1047
			self.texts, -- 1048
			pauseW, -- 1049
			pauseH, -- 1050
			pauseScale, -- 1051
			view.assistHintsEnabled, -- 1052
			function() -- 1053
				local next = self.contract:toggleAssistHints() -- 1054
				input.settings.assistHints = next -- 1055
				saveControlSettings(input.settings) -- 1056
			end, -- 1053
			pauseSafe, -- 1058
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1059
			view.roguelike.active, -- 1060
			function() -- 1061
				self.roguelikeUi:openLedger() -- 1062
			end, -- 1061
			canSaveCurrent, -- 1064
			p.room.key == "tutorial" -- 1065
		) -- 1065
	else -- 1065
		local roguelikeModal = self.roguelikeUi:isModalOverlayActive() -- 1068
		local storyDlgActive = p:isStoryDialogActive() -- 1069
		if storyDlgActive and input.uiPressed then -- 1069
			p:advanceStoryDialog() -- 1071
			input.uiPressed = false -- 1072
			input.fire.pressed = false -- 1073
		end -- 1073
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1075
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1076
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1077
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1078
		if not roguelikeModal then -- 1078
			local ____touchOverlayVisible_11 -- 1080
			if touchOverlayVisible then -- 1080
				____touchOverlayVisible_11 = input:getTouchPauseAvoidUi() -- 1080
			else -- 1080
				____touchOverlayVisible_11 = 0 -- 1080
			end -- 1080
			local touchPauseAvoidUi = ____touchOverlayVisible_11 -- 1080
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1081
			local ____useHudPtr_12 -- 1082
			if useHudPtr then -- 1082
				____useHudPtr_12 = input.uiInside -- 1082
			else -- 1082
				____useHudPtr_12 = input.inside -- 1082
			end -- 1082
			local hudPtrInside = ____useHudPtr_12 -- 1082
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1083
			if not storyDlgActive then -- 1083
				self.hud:draw( -- 1085
					self.uiDraw, -- 1086
					self.uiInkDraw, -- 1087
					self.uiArt, -- 1088
					self.uiGlow, -- 1089
					self.texts, -- 1090
					p, -- 1091
					self.cam, -- 1092
					self.impact, -- 1093
					self.narrative.letterbox, -- 1094
					uiScale, -- 1095
					view.assistHintsEnabled, -- 1096
					true, -- 1097
					input.inputMode, -- 1098
					input.gamepadLayout, -- 1099
					self.stageVp.safeUi, -- 1100
					input.retryHoldProgress, -- 1101
					touchOverlayVisible, -- 1102
					hudPtr, -- 1103
					hudPtrInside, -- 1104
					touchPauseAvoidUi, -- 1105
					not portraitBand -- 1105
				) -- 1105
			end -- 1105
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1105
				local wpAlpha = math.max( -- 1115
					0, -- 1115
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1115
				) -- 1115
				self.waypoints:draw( -- 1116
					safeDt, -- 1117
					self.uiDraw, -- 1118
					self.uiInkDraw, -- 1119
					self.uiArt, -- 1120
					self.uiGlow, -- 1121
					self.texts, -- 1122
					p, -- 1123
					self.cam, -- 1124
					guideState.waypoints, -- 1125
					uiW, -- 1126
					uiH, -- 1127
					uiScale, -- 1128
					input.inputMode, -- 1129
					self.stageVp.safeUi, -- 1130
					touchOverlayVisible, -- 1131
					self.hud:hasActiveWorldPrompt(), -- 1132
					wpAlpha, -- 1133
					self.hud:getActiveWorldPromptUiPos() -- 1134
				) -- 1134
			end -- 1134
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1137
			local savedBannerT = self.narrative.bannerT -- 1138
			if suppressBanner then -- 1138
				self.narrative.bannerT = 0 -- 1140
			end -- 1140
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1142
			self.narrative:draw( -- 1143
				self.uiDraw, -- 1144
				self.uiInkDraw, -- 1145
				self.uiGlow, -- 1146
				self.uiArt, -- 1147
				self.texts, -- 1148
				p, -- 1149
				uiW, -- 1150
				uiH, -- 1151
				view.assistHintsEnabled, -- 1152
				input.inputMode, -- 1153
				input.gamepadLayout, -- 1154
				self.stageVp.safeUi, -- 1155
				self.cam, -- 1156
				uiScale, -- 1157
				self.hud:getInteractPromptHit() ~= nil, -- 1158
				true, -- 1159
				hasRouteTrackTop, -- 1160
				guideState, -- 1161
				bandActive -- 1162
			) -- 1162
			if suppressBanner then -- 1162
				self.narrative.bannerT = savedBannerT -- 1165
			end -- 1165
		end -- 1165
		local suppressReticle = roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1169
		do -- 1169
			i = 0 -- 1170
			while i < #self.plugins do -- 1170
				local pl = self.plugins[i + 1] -- 1171
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1171
					self.uiDraw, -- 1173
					self.uiInkDraw, -- 1173
					self.uiArt, -- 1173
					self.uiGlow, -- 1173
					ctx -- 1173
				) then -- 1173
					suppressReticle = true -- 1174
				end -- 1174
				i = i + 1 -- 1170
			end -- 1170
		end -- 1170
		if self.roguelikeUi:drawFullSpeedUi( -- 1170
			self.uiDraw, -- 1177
			self.uiInkDraw, -- 1177
			self.uiArt, -- 1177
			self.uiGlow, -- 1177
			ctx -- 1177
		) then -- 1177
			suppressReticle = true -- 1178
		end -- 1178
		local ____temp_16 = not suppressReticle -- 1180
		if ____temp_16 then -- 1180
			local ____temp_15 = p.room.key == "tutorial" -- 1180
			if ____temp_15 then -- 1180
				local ____opt_13 = p.tutorialGuide -- 1180
				____temp_15 = (____opt_13 and ____opt_13.completed) == true -- 1180
			end -- 1180
			____temp_16 = not ____temp_15 -- 1180
		end -- 1180
		if ____temp_16 then -- 1180
			self.hud:drawReticleOverlay( -- 1181
				self.uiInkDraw, -- 1182
				self.uiArt, -- 1183
				self.uiGlow, -- 1184
				p, -- 1185
				self.cam, -- 1186
				self.impact, -- 1187
				self.narrative.letterbox, -- 1188
				uiScale, -- 1189
				input:isTouchMode() -- 1190
			) -- 1190
		end -- 1190
		if p.room.key == "tutorial" then -- 1190
			action = self:drawTutorialStageUi( -- 1195
				p, -- 1195
				input, -- 1195
				uiW, -- 1195
				uiH, -- 1195
				uiScale, -- 1195
				touchOverlayVisible -- 1195
			) -- 1195
		else -- 1195
			self:updateAndDrawJitTip( -- 1197
				p, -- 1198
				input, -- 1199
				uiDt, -- 1200
				uiW, -- 1201
				uiH, -- 1202
				uiScale, -- 1203
				roguelikeModal or view.isRehearsal -- 1204
			) -- 1204
		end -- 1204
		if view.isRehearsal then -- 1204
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1209
			drawSilkVeil( -- 1210
				self.uiDraw, -- 1210
				self.uiArt, -- 1210
				"rehearsal_tag_veil", -- 1210
				uiW * 0.5, -- 1210
				uiH - 22 - self.stageVp.safeUi.top, -- 1210
				168, -- 1210
				26, -- 1210
				PALETTE.inkWarm, -- 1210
				0.74, -- 1210
				8 -- 1210
			) -- 1210
			self.texts:put( -- 1211
				"xs", -- 1211
				badgeText, -- 1211
				uiW * 0.5, -- 1211
				uiH - 22 - self.stageVp.safeUi.top, -- 1211
				toColor(PALETTE.amberCore), -- 1211
				0.5, -- 1211
				0.5, -- 1211
				"Center", -- 1211
				1.2, -- 1211
				0.92, -- 1211
				0.08 -- 1211
			) -- 1211
		end -- 1211
	end -- 1211
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1215
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1216
	self:finishFrame() -- 1217
	return action -- 1218
end -- 868
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1221
	local safe = self.stageVp.safeUi -- 1222
	local btnW = 78 -- 1223
	local btnH = 26 -- 1224
	local gap = 8 -- 1225
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1226
	local rightEdge = uiW - 32 - safe.right -- 1227
	return { -- 1228
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1229
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1230
	} -- 1230
end -- 1221
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1234
	local uiScale = math.max( -- 1235
		0.25, -- 1235
		math.min(w / 1280, h / 720) -- 1235
	) -- 1235
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1236
end -- 1234
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1239
	local kind = self.jitTip.activeKind -- 1240
	if kind == nil then -- 1240
		return nil -- 1242
	end -- 1242
	local uiScale = math.max( -- 1244
		0.25, -- 1244
		math.min(w / 1280, h / 720) -- 1244
	) -- 1244
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1245
end -- 1239
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1248
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1256
	local ____useUiPtr_17 -- 1257
	if useUiPtr then -- 1257
		____useUiPtr_17 = input.uiInside -- 1257
	else -- 1257
		____useUiPtr_17 = input.inside -- 1257
	end -- 1257
	local ptrInside = ____useUiPtr_17 -- 1257
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1258
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1259
	local ____opt_18 = p.tutorialGuide -- 1259
	if (____opt_18 and ____opt_18.completed) == true then -- 1259
		local dlgW = math.min(580, uiW - 96) -- 1262
		local dlgH = 264 -- 1263
		local dlgX = (uiW - dlgW) * 0.5 -- 1264
		local dlgY = (uiH - dlgH) * 0.5 -- 1265
		local btnW = 204 -- 1266
		local btnH = 42 -- 1267
		local btnGap = 28 -- 1268
		local btnY = dlgY + 34 -- 1269
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1270
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1271
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1272
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1273
		if input.navLeft or input.navPrevTab then -- 1273
			self.tutorialDoneSel = 0 -- 1276
		elseif input.navRight or input.navNextTab then -- 1276
			self.tutorialDoneSel = 1 -- 1278
		elseif hit0 then -- 1278
			self.tutorialDoneSel = 0 -- 1280
		elseif hit1 then -- 1280
			self.tutorialDoneSel = 1 -- 1282
		end -- 1282
		self.uiDraw:drawRect( -- 1285
			Rect(0, 0, uiW, uiH), -- 1285
			Color(7, 10, 16, 178) -- 1285
		) -- 1285
		self.uiDraw:drawRect( -- 1286
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1286
			Color(14, 18, 28, 246) -- 1286
		) -- 1286
		drawFiligreeCorners( -- 1287
			self.uiInkDraw, -- 1287
			self.uiArt, -- 1287
			"tut_done_frame", -- 1287
			dlgX, -- 1287
			dlgY, -- 1287
			dlgW, -- 1287
			dlgH, -- 1287
			PALETTE.amberCore, -- 1287
			0.88, -- 1287
			28, -- 1287
			true, -- 1287
			5 -- 1287
		) -- 1287
		self.texts:put( -- 1288
			"lg", -- 1288
			"初演成器 · 准备启程", -- 1288
			uiW * 0.5, -- 1288
			dlgY + dlgH - 42, -- 1288
			toColor(PALETTE.textBright), -- 1288
			0.5, -- 1288
			0.5, -- 1288
			"Center", -- 1288
			3, -- 1288
			0.98, -- 1288
			0.1 -- 1288
		) -- 1288
		drawHairline( -- 1289
			self.uiInkDraw, -- 1289
			self.uiArt, -- 1289
			"tut_done_div", -- 1289
			uiW * 0.5, -- 1289
			dlgY + dlgH - 70, -- 1289
			dlgW - 88, -- 1289
			PALETTE.silkDim, -- 1289
			0.58, -- 1289
			true, -- 1289
			4 -- 1289
		) -- 1289
		self.texts:put( -- 1290
			"sm", -- 1290
			"已掌握 3D 走位闪避、掩体射击、推车安抚与潜行投瓶", -- 1290
			uiW * 0.5, -- 1290
			dlgY + dlgH - 106, -- 1290
			toColor(PALETTE.amberCore), -- 1290
			0.5, -- 1290
			0.5, -- 1290
			"Center", -- 1290
			0.8, -- 1290
			0.96, -- 1290
			0.08 -- 1290
		) -- 1290
		self.texts:put( -- 1291
			"xs", -- 1291
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1291
			uiW * 0.5, -- 1291
			dlgY + dlgH - 134, -- 1291
			toColor(PALETTE.textMid), -- 1291
			0.5, -- 1291
			0.5, -- 1291
			"Center", -- 1291
			0.4, -- 1291
			0.9, -- 1291
			0.08 -- 1291
		) -- 1291
		local function drawBtn(box, label, selected, primary) -- 1293
			if selected and primary then -- 1293
				fillRadialGlow( -- 1295
					self.uiGlow, -- 1295
					box.x + box.width * 0.5, -- 1295
					box.y + box.height * 0.5, -- 1295
					box.width * 0.55, -- 1295
					28, -- 1295
					toColor(PALETTE.rouge, 54), -- 1295
					Color(182, 58, 56, 0), -- 1295
					12 -- 1295
				) -- 1295
			end -- 1295
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1297
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1300
			self.uiInkDraw:drawRect( -- 1301
				box, -- 1301
				fill, -- 1301
				selected and 1.3 or 0.9, -- 1301
				toColor(bd, selected and 238 or 145) -- 1301
			) -- 1301
			self.texts:put( -- 1302
				"sm", -- 1302
				label, -- 1302
				box.x + box.width * 0.5, -- 1302
				box.y + box.height * 0.5, -- 1302
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1302
				0.5, -- 1302
				0.5, -- 1302
				"Center", -- 1302
				1.4, -- 1302
				selected and 1 or 0.86, -- 1302
				0.08 -- 1302
			) -- 1302
		end -- 1293
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1304
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1305
		if input.navBack or input.uiRightPressed then -- 1305
			self:playMenuUiSound("back") -- 1308
			return {type = "toTitle"} -- 1309
		end -- 1309
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1309
			input.fire.pressed = false -- 1312
			input.uiPressed = false -- 1313
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1314
			self:playMenuUiSound(goStart and "start" or "back") -- 1315
			return {type = goStart and "start" or "toTitle"} -- 1316
		end -- 1316
		return {type = "none"} -- 1318
	end -- 1318
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1321
	local skipBox = quickBoxes.skip -- 1322
	local resetBox = quickBoxes.reset -- 1323
	local topY = skipBox.y + skipBox.height * 0.5 -- 1324
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1325
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1326
	self.uiDraw:drawRect( -- 1328
		resetBox, -- 1328
		Color(14, 18, 28, resetHover and 228 or 178), -- 1328
		0.9, -- 1328
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1328
	) -- 1328
	self.texts:put( -- 1329
		"xs", -- 1329
		"重练本节", -- 1329
		resetBox.x + resetBox.width * 0.5, -- 1329
		topY, -- 1329
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1329
		0.5, -- 1329
		0.5, -- 1329
		"Center", -- 1329
		0.4, -- 1329
		0.94, -- 1329
		0.08 -- 1329
	) -- 1329
	self.uiDraw:drawRect( -- 1331
		skipBox, -- 1331
		Color(24, 18, 22, skipHover and 232 or 184), -- 1331
		0.9, -- 1331
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1331
	) -- 1331
	self.texts:put( -- 1332
		"xs", -- 1332
		"跳过本节", -- 1332
		skipBox.x + skipBox.width * 0.5, -- 1332
		topY, -- 1332
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1332
		0.5, -- 1332
		0.5, -- 1332
		"Center", -- 1332
		0.4, -- 1332
		0.96, -- 1332
		0.08 -- 1332
	) -- 1332
	if input.inputMode == "gamepad" then -- 1332
		self.texts:put( -- 1334
			"xs", -- 1334
			"START 暂歇可重练 / 跳过", -- 1334
			resetBox.x - 12, -- 1334
			topY, -- 1334
			toColor(PALETTE.textDim), -- 1334
			1, -- 1334
			0.5, -- 1334
			"Right", -- 1334
			0.3, -- 1334
			0.84, -- 1334
			0.06 -- 1334
		) -- 1334
	end -- 1334
	if clicked and resetHover then -- 1334
		input.fire.pressed = false -- 1338
		input.fire.held = false -- 1339
		input.uiPressed = false -- 1340
		self:playMenuUiSound("toggle") -- 1341
		return {type = "tutorialResetStep"} -- 1342
	end -- 1342
	if clicked and skipHover then -- 1342
		input.fire.pressed = false -- 1345
		input.fire.held = false -- 1346
		input.uiPressed = false -- 1347
		self:playMenuUiSound("confirm") -- 1348
		return {type = "tutorialSkipStep"} -- 1349
	end -- 1349
	return {type = "none"} -- 1351
end -- 1248
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1354
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1354
		input.settings.reloadTipSeen = true -- 1364
		saveControlSettings(input.settings) -- 1365
		if self.jitTip.activeKind == "reload" then -- 1365
			self.jitTip:dismiss() -- 1367
		end -- 1367
	end -- 1367
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1367
		input.settings.craftTipSeen = true -- 1371
		saveControlSettings(input.settings) -- 1372
		if self.jitTip.activeKind == "craft" then -- 1372
			self.jitTip:dismiss() -- 1374
		end -- 1374
	end -- 1374
	if not input.settings.assistHints then -- 1374
		self.jitTip:dismiss() -- 1379
		return -- 1380
	end -- 1380
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1380
		return -- 1384
	end -- 1384
	if self.jitTip.activeKind == nil then -- 1384
		local ____opt_20 = p.room.campaign -- 1384
		if (____opt_20 and ____opt_20.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1384
			self.jitTip:show("reload") -- 1389
		elseif p.room.key == "north_road" and p.player.x >= p.ox + 2200 and not input.settings.craftTipSeen then -- 1389
			self.jitTip:show("craft") -- 1391
		end -- 1391
	end -- 1391
	local kind = self.jitTip.activeKind -- 1395
	if kind == nil then -- 1395
		return -- 1396
	end -- 1396
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1398
	local ____useUiPtr_22 -- 1399
	if useUiPtr then -- 1399
		____useUiPtr_22 = input.uiInside -- 1399
	else -- 1399
		____useUiPtr_22 = input.inside -- 1399
	end -- 1399
	local ptrInside = ____useUiPtr_22 -- 1399
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1400
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1401
	local res = self.jitTip:updateAndDraw( -- 1403
		{ -- 1404
			dt = uiDt, -- 1405
			inside = ptrInside, -- 1406
			pointer = ptr, -- 1407
			click = clicked, -- 1408
			mode = input.inputMode, -- 1409
			layout = input.settings.gamepadLayout, -- 1410
			safe = self.stageVp.safeUi -- 1411
		}, -- 1411
		self.uiDraw, -- 1413
		self.uiInkDraw, -- 1414
		self.uiArt, -- 1415
		self.uiGlow, -- 1416
		self.texts, -- 1417
		uiW, -- 1418
		uiH, -- 1419
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1420
	) -- 1420
	if res == "dismissed" then -- 1420
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1420
			input.settings.reloadTipSeen = true -- 1425
			saveControlSettings(input.settings) -- 1426
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1426
			input.settings.craftTipSeen = true -- 1428
			saveControlSettings(input.settings) -- 1429
		end -- 1429
		if clicked then -- 1429
			input.fire.pressed = false -- 1432
			input.uiPressed = false -- 1433
		end -- 1433
	elseif res == "consumed" and clicked then -- 1433
		input.fire.pressed = false -- 1436
		input.uiPressed = false -- 1437
	end -- 1437
end -- 1354
return ____exports -- 1354