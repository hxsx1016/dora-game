-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local App = ____Dora.App -- 12
local ____aim_assist = require("Script.watch.input.aim_assist") -- 13
local collectAimTargets = ____aim_assist.collectAimTargets -- 13
local projectMuzzle = ____aim_assist.projectMuzzle -- 13
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 14
local GamepadRouter = ____gamepad_core.GamepadRouter -- 14
local adaptHintSentenceCommon = ____gamepad_core.adaptHintSentenceCommon -- 14
local ____touch_core = require("Script.watch.input.touch_core") -- 15
local TouchRouter = ____touch_core.TouchRouter -- 15
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 16
local TouchControls = ____touch_hud_landscape.TouchControls -- 16
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 17
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 17
local ____platform_mobile = require("Script.watch.platform_mobile") -- 18
local computeLandscapeSafeViewport = ____platform_mobile.computeLandscapeSafeViewport -- 18
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 18
local ____controls_config = require("Script.watch.controls_config") -- 19
local DEADZONE_STEPS = ____controls_config.DEADZONE_STEPS -- 20
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 21
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 22
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 23
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 24
local deadzoneLabelOf = ____controls_config.deadzoneLabelOf -- 25
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 26
local layoutLabelOf = ____controls_config.layoutLabelOf -- 27
local modeLockLabelOf = ____controls_config.modeLockLabelOf -- 28
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf -- 29
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 30
local nextClampedStepValue = ____controls_config.nextClampedStepValue -- 31
local nextStepValue = ____controls_config.nextStepValue -- 32
local opacityLabelOf = ____controls_config.opacityLabelOf -- 33
local saveControlSettings = ____controls_config.saveControlSettings -- 34
local scaleLabelOf = ____controls_config.scaleLabelOf -- 35
local volumeSettingText = ____controls_config.volumeSettingText -- 36
local ____target_types = require("Script.watch.target_types") -- 39
local getReleaseConfig = ____target_types.getReleaseConfig -- 54
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"} -- 57
local HANDHELD_SETTINGS_ROWS = { -- 59
	{id = "modeLock", title = "锁定操作模式"}, -- 60
	{id = "modeSelect", title = "操作模式"}, -- 61
	{id = "aimAssist", title = "瞄准磁吸"}, -- 62
	{id = "gpLayout", title = "手柄确认键"}, -- 63
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 64
	{id = "deadzone", title = "摇杆死区"}, -- 65
	{id = "touchOpacity", title = "触控按键透度"}, -- 66
	{id = "touchScale", title = "触控按键大小"}, -- 67
	{id = "haptics", title = "触觉震动反馈"}, -- 68
	{id = "masterVol", title = "主音量"}, -- 69
	{id = "bgmVol", title = "音乐音量"}, -- 70
	{id = "sfxVol", title = "音效与环境"}, -- 71
	{id = "voiceVol", title = "人声音量"}, -- 72
	{id = "aspectMode", title = "画面比例"}, -- 73
	{id = "assistHints", title = "游戏辅助"}, -- 74
	{id = "back", title = "返回暂歇菜单"} -- 75
} -- 75
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = { -- 78
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 81
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 82
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 83
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 84
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 85
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"}, -- 86
	{"START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"} -- 87
}, childRows = { -- 87
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 90
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 91
	{"A 键", "跳跃攀上石阶与矮台"}, -- 92
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 93
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 94
	{"START / BACK", "暂歇 / 长按重试检查点"} -- 95
}} -- 95
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = { -- 99
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 102
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 103
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 104
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 105
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 106
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 107
}, childRows = { -- 107
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 110
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 111
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 112
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 113
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 114
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"} -- 115
}} -- 115
local function isStandaloneApk() -- 119
	local cfg = getReleaseConfig() -- 120
	return cfg ~= nil and cfg.platform == "Android" -- 121
end -- 119
local function keyTagHandheld(action, mode, layout) -- 124
	if mode == "touch" then -- 124
		if action == "interact" then -- 124
			return "点按" -- 126
		end -- 126
		if action == "jump" then -- 126
			return "跳/滚" -- 127
		end -- 127
		if action == "crouch" then -- 127
			return "蹲伏" -- 128
		end -- 128
		if action == "cover" then -- 128
			return "掩体" -- 129
		end -- 129
		if action == "fire" then -- 129
			return "开火" -- 130
		end -- 130
		if action == "aim" then -- 130
			return "拖投瓶" -- 131
		end -- 131
		if action == "pause" then -- 131
			return "暂歇" -- 132
		end -- 132
		if action == "retry" then -- 132
			return "重试" -- 133
		end -- 133
		if action == "confirm" then -- 133
			return "点选" -- 134
		end -- 134
		if action == "back" then -- 134
			return "返回" -- 135
		end -- 135
		return "穿梭" -- 136
	end -- 136
	local confirmBtn = layout == "nintendo" and "B" or "A" -- 138
	local backBtn = layout == "nintendo" and "A" or "B" -- 139
	if action == "interact" then -- 139
		return "Y / RB" -- 140
	end -- 140
	if action == "jump" then -- 140
		return "A" -- 141
	end -- 141
	if action == "crouch" then -- 141
		return "B" -- 142
	end -- 142
	if action == "cover" then -- 142
		return "LT / LB" -- 143
	end -- 143
	if action == "fire" then -- 143
		return "RT / X" -- 144
	end -- 144
	if action == "aim" then -- 144
		return "RT / X" -- 145
	end -- 145
	if action == "pause" then -- 145
		return "START" -- 146
	end -- 146
	if action == "retry" then -- 146
		return "长按 BACK" -- 147
	end -- 147
	if action == "confirm" then -- 147
		return confirmBtn -- 148
	end -- 148
	if action == "back" then -- 148
		return backBtn -- 149
	end -- 149
	return "L3" -- 150
end -- 124
local function adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 153
	if mode == "touch" then -- 153
		if rawKeyTag == "E" then -- 153
			return "轻触" -- 155
		end -- 155
		if rawKeyTag == "按住 E" then -- 155
			return "长按交互" -- 156
		end -- 156
		if rawKeyTag == "松开再按住 E" then -- 156
			return "松开再长按" -- 157
		end -- 157
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 157
			return "点推车+摇杆" -- 158
		end -- 158
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 158
			return "开火" -- 159
		end -- 159
		if rawKeyTag == "按住 F" then -- 159
			return "拖投瓶" -- 160
		end -- 160
		if rawKeyTag == "松开 F" then -- 160
			return "松手投" -- 161
		end -- 161
		if rawKeyTag == "按住 Ctrl" then -- 161
			return "点蹲伏" -- 162
		end -- 162
		if rawKeyTag == "按住 Shift" then -- 162
			return "点掩体" -- 163
		end -- 163
		if rawKeyTag == "连线" then -- 163
			return "一笔划连" -- 164
		end -- 164
		return rawKeyTag -- 165
	end -- 165
	if rawKeyTag == "E" then -- 165
		return "Y" -- 167
	end -- 167
	if rawKeyTag == "按住 E" then -- 167
		return "按住 Y" -- 168
	end -- 168
	if rawKeyTag == "松开再按住 E" then -- 168
		return "松开再按 Y" -- 169
	end -- 169
	if rawKeyTag == "按住 E + D" then -- 169
		return "按住 Y + 右" -- 170
	end -- 170
	if rawKeyTag == "E 握柄 + D" then -- 170
		return "Y 握柄 + 右" -- 171
	end -- 171
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 171
		return "RT / X" -- 172
	end -- 172
	if rawKeyTag == "按住 F" then -- 172
		return "按住 RT" -- 173
	end -- 173
	if rawKeyTag == "松开 F" then -- 173
		return "松开 RT" -- 174
	end -- 174
	if rawKeyTag == "按住 Ctrl" then -- 174
		return "按住 B" -- 175
	end -- 175
	if rawKeyTag == "按住 Shift" then -- 175
		return "按住 LT" -- 176
	end -- 176
	if rawKeyTag == "连线" then -- 176
		return "摇杆/触屏连线" -- 177
	end -- 177
	if rawKeyTag == "→" then -- 177
		return "右推摇杆" -- 178
	end -- 178
	return rawKeyTag -- 179
end -- 153
local function adaptHintSentenceHandheld(text, mode, layout) -- 182
	return adaptHintSentenceCommon(text, mode == "touch" and "touch" or "gamepad", layout) -- 183
end -- 182
local HandheldInputDriver = __TS__Class() -- 186
HandheldInputDriver.name = "HandheldInputDriver" -- 186
function HandheldInputDriver.prototype.____constructor(self, settings) -- 195
	self.defaultMode = "gamepad" -- 187
	self.lastEnemyTargets = {} -- 193
	self.settings = settings -- 196
	if settings.modePref == "kbm" then -- 196
		settings.modePref = "auto" -- 198
	end -- 198
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false}) -- 200
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 204
end -- 195
function HandheldInputDriver.prototype.attach(self, parent, _hooks) -- 207
	self.touchRouter:attach(parent) -- 208
	self.gamepadRouter:attach(parent) -- 209
	if self.touchControls == nil then -- 209
		self.touchControls = __TS__New(TouchControls, parent) -- 211
	end -- 211
end -- 207
function HandheldInputDriver.prototype.syncFrame(self, ctx) -- 215
	local vp = ctx.viewport -- 216
	local p = ctx.play -- 217
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 218
	local gameplayActive = isPlayMode -- 219
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 220
	if not ____temp_2 then -- 220
		local ____opt_0 = p.tutorialGuide -- 220
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 220
	end -- 220
	local modal = ____temp_2 or p:isStoryDialogActive() -- 220
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 223
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 224
	local talentOfferCount = #ctx.storyTalentBoxes -- 225
	local ____temp_3 -- 226
	if isPlayMode and p ~= nil then -- 226
		____temp_3 = isCutsceneBlockingPlay(p) -- 226
	else -- 226
		____temp_3 = false -- 226
	end -- 226
	local cutsceneBlocking = ____temp_3 -- 226
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 227
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 228
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 229
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 231
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 233
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 239
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 242
	self.lastSyncCtx = ctx -- 246
	self.lastEnemyTargets = enemyTargets -- 247
	self:syncTouchOverlay(ctx) -- 248
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 250
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 251
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 252
	local gpCtx = { -- 254
		stageW = vp.stageW, -- 255
		stageH = vp.stageH, -- 256
		uiScale = vp.uiScale, -- 257
		modal = modal, -- 258
		gameplayActive = gameplayActive, -- 259
		reloadActive = reloadActive, -- 260
		craftActive = craftActive, -- 261
		talentOfferCount = talentOfferCount, -- 262
		talentModalActive = p ~= nil and p.talentModalActive, -- 263
		childMode = p ~= nil and p.childMode, -- 264
		allowDepth = allowDepth, -- 265
		canShoot = canShoot, -- 266
		canBottleAim = canBottleAim, -- 267
		playerRolling = p ~= nil and p.player.rollT > 0, -- 268
		inLowArch = inLowArch, -- 269
		inTowerEnd = inTowerEnd, -- 270
		playerFacing = p ~= nil and p.player.facing or 1, -- 271
		playerScreenX = playerScreenX, -- 272
		playerScreenY = playerScreenY, -- 273
		enemyTargets = enemyTargets -- 274
	} -- 274
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 276
end -- 215
function HandheldInputDriver.prototype.renderOverlay(self) -- 279
	local ____opt_8 = self.touchControls -- 279
	if ____opt_8 ~= nil then -- 279
		____opt_8:render(self.touchRouter) -- 280
	end -- 280
end -- 279
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 283
	self.touchRouter:releaseAll(keepTouchToggles) -- 284
	self.gamepadRouter:clearTransient() -- 285
end -- 283
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 288
	self.touchRouter:vibrate(seconds) -- 289
end -- 288
function HandheldInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 292
	if self.touchControls == nil then -- 292
		return -- 294
	end -- 294
	local pref = self.settings.modePref -- 296
	local activeMode = modeOverride or ctx.input.inputMode -- 297
	local modeLocked = pref ~= "auto" -- 298
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 299
	local ____temp_11 -- 300
	if pref == "touch" then -- 300
		____temp_11 = true -- 301
	else -- 301
		local ____temp_10 -- 302
		if pref == "gamepad" then -- 302
			____temp_10 = false -- 302
		else -- 302
			____temp_10 = activeMode == "touch" -- 302
		end -- 302
		____temp_11 = ____temp_10 -- 302
	end -- 302
	local overlayActive = ____temp_11 -- 300
	self.touchControls:syncContext({ -- 303
		viewport = ctx.viewport, -- 304
		mode = ctx.mode, -- 305
		screen = ctx.screen, -- 306
		play = ctx.play, -- 307
		run = ctx.run, -- 308
		cam = ctx.cam, -- 309
		router = self.touchRouter, -- 310
		overlayActive = overlayActive, -- 311
		activeInputMode = activeMode, -- 312
		modeLocked = modeLocked, -- 313
		inMenuScreen = inMenuScreen, -- 314
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 315
		allowMouseOnOverlay = false, -- 316
		showWebTopPills = false, -- 317
		canToggleFullscreen = false, -- 318
		assistHintsEnabled = ctx.assistHintsEnabled, -- 319
		isMuted = ctx.isMuted, -- 320
		isFullscreen = false, -- 321
		storyTalentBoxes = ctx.storyTalentBoxes, -- 322
		escortDeathBoxes = ctx.escortDeathBoxes, -- 323
		ledgerOpen = ctx.ledgerOpen, -- 324
		ledgerBox = ctx.ledgerBox, -- 325
		talentToggleBox = ctx.talentToggleBox, -- 326
		hudPauseBox = ctx.hudPauseBox, -- 327
		tutorialQuick = ctx.tutorialQuick, -- 328
		jitTipClose = ctx.jitTipClose, -- 329
		reloadWheelLayout = ctx.reloadWheelLayout, -- 330
		craftSelectedIdx = ctx.craftSelectedIdx, -- 331
		enemyTargets = self.lastEnemyTargets, -- 332
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 333
	}) -- 333
end -- 292
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 337
	if mode ~= "touch" then -- 337
		self.touchRouter:releaseAll(false) -- 339
	end -- 339
	if mode ~= "gamepad" then -- 339
		self.gamepadRouter:clearTransient() -- 342
	end -- 342
	if self.lastSyncCtx ~= nil then -- 342
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 345
	end -- 345
end -- 337
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 349
	if self.settings.modePref == "touch" then -- 349
		return true -- 350
	end -- 350
	if self.settings.modePref == "gamepad" then -- 350
		return false -- 351
	end -- 351
	return input.inputMode == "touch" -- 352
end -- 349
function HandheldInputDriver.prototype.getTouchRouter(self) -- 355
	return self.touchRouter -- 356
end -- 355
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 359
	return self.gamepadRouter -- 360
end -- 359
function HandheldInputDriver.prototype.getTouchControls(self) -- 363
	return self.touchControls -- 364
end -- 363
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 367
	self.touchRouter:injectTouch( -- 368
		phase, -- 368
		id, -- 368
		x, -- 368
		y, -- 368
		fromMouse == true -- 368
	) -- 368
end -- 367
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 371
	self.gamepadRouter:setSimulatedState(state) -- 372
end -- 371
function HandheldInputDriver.prototype.pollInto(self, input) -- 375
	input.gamepadLayout = self.settings.gamepadLayout -- 376
	local touch = self.touchRouter:consumeSnapshot() -- 377
	local gp = self.gamepadRouter:consumeSnapshot() -- 378
	if gp.hadGamepadInput or touch.hadRealTouch then -- 378
		input.userInteracted = true -- 381
	end -- 381
	local pref = self.settings.modePref -- 385
	if pref == "gamepad" or pref == "touch" then -- 385
		input:setInputMode(pref) -- 387
	elseif gp.hadGamepadInput then -- 387
		input:setInputMode("gamepad") -- 389
	elseif touch.hadGameplayTouch then -- 389
		input:setInputMode("touch") -- 391
	elseif input.inputMode == "kbm" then -- 391
		input:setInputMode("gamepad") -- 393
	end -- 393
	local activeMode = input.inputMode -- 396
	local modeLocked = pref ~= "auto" -- 397
	local syncCtx = self.lastSyncCtx -- 398
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 399
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 400
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 401
	local acceptGp = not modeLocked or activeMode == "gamepad" -- 404
	local acceptTouch = not modeLocked or activeMode == "touch" -- 405
	input.moveX = acceptGp and gp.moveX ~= 0 and gp.moveX or (acceptTouch and touch.moveX or 0) -- 407
	input.moveY = acceptGp and gp.moveY ~= 0 and gp.moveY or (acceptTouch and touch.moveY or 0) -- 408
	input:applyKeyHeld( -- 409
		acceptGp and gp.jumpHeld or acceptTouch and touch.jumpHeld, -- 410
		acceptGp and gp.crouchHeld or acceptTouch and touch.crouchHeld, -- 411
		acceptGp and gp.coverHeld or acceptTouch and touch.coverHeld, -- 412
		acceptGp and gp.interactHeld or acceptTouch and touch.interactHeld, -- 413
		acceptGp and gp.aimHeld or acceptTouch and touch.aimHeld, -- 414
		acceptGp and gp.fireHeld or acceptTouch and touch.fireHeld, -- 415
		acceptGp and gp.flareHeld, -- 416
		false, -- 417
		false, -- 418
		false, -- 419
		false -- 420
	) -- 420
	input:resetFrameSignals() -- 423
	if acceptGp then -- 423
		if gp.jumpPressed then -- 423
			input.jump.pressed = true -- 426
		end -- 426
		if gp.crouchPressed then -- 426
			input.crouch.pressed = true -- 427
		end -- 427
		if gp.interactPressed then -- 427
			input.interact.pressed = true -- 428
		end -- 428
		if gp.aimPressed then -- 428
			input.aim.pressed = true -- 429
		end -- 429
		if gp.firePressed then -- 429
			input.fire.pressed = true -- 430
		end -- 430
		if gp.flarePressed then -- 430
			input.flare.pressed = true -- 431
		end -- 431
		if gp.pausePressed then -- 431
			input.pause.pressed = true -- 432
		end -- 432
		if gp.retryPressed then -- 432
			input.retry.pressed = true -- 433
		end -- 433
		if gp.artifactPressed then -- 433
			input.artifactTogglePressed = true -- 434
		end -- 434
		if gp.anyActionEdge then -- 434
			input.splashSkipPressed = true -- 435
		end -- 435
		if gp.bottleCanceled then -- 435
			input.bottleCanceled = true -- 437
			input.aim.held = false -- 438
			input.aim.pressed = false -- 439
			input.aim.released = false -- 440
		end -- 440
		input.navUp = gp.navUp -- 442
		input.navDown = gp.navDown -- 443
		input.navLeft = gp.navLeft -- 444
		input.navRight = gp.navRight -- 445
		input.navConfirm = gp.navConfirm -- 446
		input.navBack = gp.navBack -- 447
		input.navPrevTab = gp.navPrevTab -- 448
		input.navNextTab = gp.navNextTab -- 449
		input.reloadDirCol = gp.reloadDirCol -- 450
		input.reloadDirRow = gp.reloadDirRow -- 451
		input.reloadStepEdge = gp.reloadStepEdge -- 452
		input.reloadAutoStep = gp.reloadAutoStep -- 453
		input.reloadConfirm = gp.reloadConfirm -- 454
		input.reloadReset = gp.reloadReset -- 455
		input.talentDelta = gp.talentDelta -- 456
		input.talentConfirm = gp.talentConfirm -- 457
		input.talentToggle = gp.talentToggle -- 458
		input.retryHoldProgress = gp.retryHoldProgress -- 459
	end -- 459
	if acceptTouch then -- 459
		if touch.jumpPressed then -- 459
			input.jump.pressed = true -- 463
		end -- 463
		if touch.interactPressed then -- 463
			input.interact.pressed = true -- 464
		end -- 464
		if touch.firePressed then -- 464
			input.fire.pressed = true -- 465
		end -- 465
		if touch.flarePressed then -- 465
			input.flare.pressed = true -- 466
		end -- 466
		if touch.pausePressed then -- 466
			input.pause.pressed = true -- 467
		end -- 467
		if touch.retryPressed then -- 467
			input.retry.pressed = true -- 468
		end -- 468
		if touch.artifactPressed then -- 468
			input.artifactTogglePressed = true -- 469
		end -- 469
		if touch.mutePressed then -- 469
			input.muteTogglePressed = true -- 470
		end -- 470
		if touch.anyTapBegan then -- 470
			input.splashSkipPressed = true -- 471
		end -- 471
		if touch.zoneTap ~= "" then -- 471
			input.touchZoneTap = touch.zoneTap -- 472
		end -- 472
		if touch.navUp then -- 472
			input.navUp = true -- 473
		end -- 473
		if touch.navDown then -- 473
			input.navDown = true -- 474
		end -- 474
		if touch.navLeft then -- 474
			input.navLeft = true -- 475
		end -- 475
		if touch.navRight then -- 475
			input.navRight = true -- 476
		end -- 476
		if touch.navConfirm then -- 476
			input.navConfirm = true -- 477
		end -- 477
		if touch.navBack then -- 477
			input.navBack = true -- 478
		end -- 478
		if touch.bottleCanceled then -- 478
			input.bottleCanceled = true -- 480
			input.aim.held = false -- 481
			input.aim.pressed = false -- 482
			input.aim.released = false -- 483
		end -- 483
	end -- 483
	if modeLocked and inActivePlay and activeMode == "gamepad" and touch.emergencyPausePressed then -- 483
		input.pause.pressed = true -- 489
	end -- 489
	if modeLocked and inSettingsScreen and activeMode ~= "gamepad" then -- 489
		if gp.dpadUp then -- 489
			input.navUp = true -- 492
		end -- 492
		if gp.dpadDown then -- 492
			input.navDown = true -- 493
		end -- 493
		if gp.dpadLeft then -- 493
			input.navLeft = true -- 494
		end -- 494
		if gp.dpadRight then -- 494
			input.navRight = true -- 495
		end -- 495
		if gp.navConfirm then -- 495
			input.navConfirm = true -- 496
		end -- 496
		if gp.navBack then -- 496
			input.navBack = true -- 497
		end -- 497
	end -- 497
	input.craftConfirm = input.navConfirm -- 500
	input.craftCancel = input.navBack -- 501
	input.frameInteractPressed = input.interact.pressed -- 502
	local allowTouchUiPtr = acceptTouch or modeLocked and inMenuScreen -- 504
	if allowTouchUiPtr and (touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside) then -- 504
		input.uiX = touch.uiX -- 506
		input.uiY = touch.uiY -- 507
		input.uiDx = touch.uiDx -- 508
		input.uiDy = touch.uiDy -- 509
		input.uiInside = touch.uiInside -- 510
		input.uiHeld = touch.uiHeld -- 511
		input.uiPressed = touch.uiPressed -- 512
		input.uiReleased = touch.uiReleased -- 513
		input.uiRightPressed = false -- 514
		if touch.uiHeld or touch.uiPressed then -- 514
			input.mdx = touch.uiDx -- 516
			input.mdy = touch.uiDy -- 517
			input.mx = touch.uiX -- 518
			input.my = touch.uiY -- 519
			input.inside = true -- 520
		elseif touch.hasAim then -- 520
			input.mdx = touch.aimX - input.mx -- 522
			input.mdy = touch.aimY - input.my -- 523
			input.mx = touch.aimX -- 524
			input.my = touch.aimY -- 525
			input.inside = true -- 526
		else -- 526
			input.mdx = 0 -- 528
			input.mdy = 0 -- 529
			input.inside = touch.uiInside -- 530
		end -- 530
		return -- 532
	end -- 532
	if input.inputMode == "gamepad" then -- 532
		if gp.hasAim then -- 532
			input.mdx = gp.aimX - input.mx -- 537
			input.mdy = gp.aimY - input.my -- 538
			input.mx = gp.aimX -- 539
			input.my = gp.aimY -- 540
			input.inside = true -- 541
		else -- 541
			input.mdx = 0 -- 543
			input.mdy = 0 -- 544
			input.inside = false -- 545
		end -- 545
		input.uiX = input.mx -- 547
		input.uiY = input.my -- 548
		input.uiDx = 0 -- 549
		input.uiDy = 0 -- 550
		input.uiInside = false -- 551
		input.uiHeld = false -- 552
		input.uiPressed = false -- 553
		input.uiReleased = false -- 554
		input.uiRightPressed = false -- 555
		return -- 556
	end -- 556
	if touch.hasAim then -- 556
		input.mdx = touch.aimX - input.mx -- 560
		input.mdy = touch.aimY - input.my -- 561
		input.mx = touch.aimX -- 562
		input.my = touch.aimY -- 563
		input.inside = true -- 564
	else -- 564
		input.mdx = 0 -- 566
		input.mdy = 0 -- 567
		input.inside = false -- 568
	end -- 568
	input.uiDx = 0 -- 570
	input.uiDy = 0 -- 571
	input.uiInside = false -- 572
	input.uiHeld = false -- 573
	input.uiPressed = false -- 574
	input.uiReleased = false -- 575
	input.uiRightPressed = false -- 576
end -- 375
____exports.TARGET = { -- 580
	id = "handheld", -- 581
	supportsKbm = false, -- 582
	supportsTouch = true, -- 583
	supportsGamepad = true, -- 584
	supportsPortrait = false, -- 585
	defaultInputMode = "gamepad", -- 586
	supportedModes = {"gamepad", "touch"}, -- 587
	modePrefOrder = HANDHELD_MODE_PREFS, -- 588
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 589
	getPlatformCaps = function(self) -- 594
		local standaloneApk = isStandaloneApk() -- 595
		local cfg = getReleaseConfig() -- 596
		return { -- 597
			kind = "android", -- 598
			target = "handheld", -- 599
			isDesktop = false, -- 600
			isMobile = true, -- 601
			isWeb = false, -- 602
			isStandaloneAndroidApk = standaloneApk, -- 603
			canToggleFullscreen = false, -- 604
			canQuit = standaloneApk, -- 605
			hasBackButton = true, -- 606
			supportsHaptics = type(App.vibrate) == "function", -- 607
			needsAudioUnlock = false, -- 608
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 609
			defaultInputMode = "gamepad", -- 610
			defaultAspectMode = "standard16x9" -- 611
		} -- 611
	end, -- 594
	canToggleFullscreen = function(self) -- 615
		return false -- 616
	end, -- 615
	canQuitApp = function(self) -- 619
		return isStandaloneApk() -- 620
	end, -- 619
	isReleaseMode = function(self) -- 623
		local cfg = getReleaseConfig() -- 624
		return cfg ~= nil and cfg.isRelease == true -- 625
	end, -- 623
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 628
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 629
	end, -- 628
	triggerHaptics = function(self, seconds, enabled) -- 632
		triggerMobileHaptics(seconds, enabled) -- 633
	end, -- 632
	keyTagFor = function(self, action, mode, layout) -- 636
		return keyTagHandheld(action, mode, layout) -- 637
	end, -- 636
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 640
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 641
	end, -- 640
	adaptHintSentence = function(self, text, mode, layout) -- 644
		return adaptHintSentenceHandheld(text, mode, layout) -- 645
	end, -- 644
	controlsGuideRows = function(self, tab) -- 648
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 649
	end, -- 648
	splashSkipHint = function(self, mode, layout) -- 652
		if mode == "touch" then -- 652
			return "轻触跳过" -- 653
		end -- 653
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 654
	end, -- 652
	titleFooterHint = function(self, mode, layout) -- 657
		if mode == "touch" then -- 657
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 659
		end -- 659
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 663
	end, -- 657
	chapterFooterHint = function(self, mode, confirmTag) -- 666
		if mode == "touch" then -- 666
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 667
		end -- 667
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 668
	end, -- 666
	pauseFooterHint = function(self, mode, layout) -- 671
		if mode == "touch" then -- 671
			return "轻触确认   ·   点「继续游戏」续行" -- 672
		end -- 672
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 673
	end, -- 671
	settingsFooterHint = function(self, mode, layout) -- 676
		if mode == "touch" then -- 676
			return "轻触任意条目切换   ·   设置自动保存" -- 677
		end -- 677
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 678
	end, -- 676
	controlsFooterRightHint = function(self, mode) -- 681
		if mode == "touch" then -- 681
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 682
		end -- 682
		return "LB / RB 或左右切换键位图" -- 683
	end, -- 681
	epilogueFooterHint = function(self, mode, layout) -- 686
		if mode == "touch" then -- 686
			return "轻触任一入口继续" -- 687
		end -- 687
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 688
	end, -- 686
	settingsRows = function(self) -- 691
		return HANDHELD_SETTINGS_ROWS -- 692
	end, -- 691
	settingsPauseLabel = function(self, settings) -- 695
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 696
	end, -- 695
	settingsHeaderTitle = function(self) -- 699
		return "操控与声音" -- 700
	end, -- 699
	settingsHeaderSummary = function(self, activeMode, settings) -- 703
		local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 704
		return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 705
	end, -- 703
	settingsValueText = function(self, rowId, settings, activeMode) -- 708
		if rowId == "modeLock" then -- 708
			return modeLockLabelOf(settings.modePref) -- 710
		end -- 710
		if rowId == "modeSelect" then -- 710
			return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 713
		end -- 713
		if rowId == "modePref" then -- 713
			local pref = settings.modePref -- 718
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 719
		end -- 719
		if rowId == "aimAssist" then -- 719
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 723
		end -- 723
		if rowId == "gpLayout" then -- 723
			return layoutLabelOf(settings.gamepadLayout) -- 724
		end -- 724
		if rowId == "crouchMode" then -- 724
			return settings.crouchToggle and "点按切换" or "持续按住" -- 725
		end -- 725
		if rowId == "deadzone" then -- 725
			return deadzoneLabelOf(settings.deadzoneLeft) -- 726
		end -- 726
		if rowId == "touchOpacity" then -- 726
			return opacityLabelOf(settings.touchOpacity) -- 727
		end -- 727
		if rowId == "touchScale" then -- 727
			return scaleLabelOf(settings.touchScale) -- 728
		end -- 728
		if rowId == "haptics" then -- 728
			return settings.haptics and "开" or "关" -- 729
		end -- 729
		if rowId == "aspectMode" then -- 729
			return aspectModeLabelOf(settings.aspectMode) -- 730
		end -- 730
		if rowId == "assistHints" then -- 730
			return settings.assistHints and "开" or "关" -- 731
		end -- 731
		return volumeSettingText(rowId, settings) -- 732
	end, -- 708
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 735
		if rowId == "back" then -- 735
			return "back" -- 741
		end -- 741
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 742
		local wrap = math.abs(delta) >= 2 -- 743
		if rowId == "modeLock" then -- 743
			input:toggleModeLock() -- 745
			return "control" -- 746
		end -- 746
		if rowId == "modeSelect" then -- 746
			input:cycleLockedMode(step) -- 749
			return "control" -- 750
		end -- 750
		if rowId == "modePref" then -- 750
			input:cycleModePref(step) -- 753
			return "control" -- 754
		end -- 754
		if rowId == "aimAssist" then -- 754
			settings.aimAssist = not settings.aimAssist -- 757
			saveControlSettings(settings) -- 758
			return "control" -- 759
		end -- 759
		if rowId == "gpLayout" then -- 759
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 762
			input.gamepadLayout = settings.gamepadLayout -- 763
			saveControlSettings(settings) -- 764
			return "control" -- 765
		end -- 765
		if rowId == "crouchMode" then -- 765
			settings.crouchToggle = not settings.crouchToggle -- 768
			saveControlSettings(settings) -- 769
			return "control" -- 770
		end -- 770
		local stepFn = wrap and nextStepValue or nextClampedStepValue -- 772
		if rowId == "deadzone" then -- 772
			settings.deadzoneLeft = stepFn(settings.deadzoneLeft, DEADZONE_STEPS, step) -- 774
			settings.deadzoneRight = math.max( -- 775
				0.08, -- 775
				math.floor((settings.deadzoneLeft - 0.04) * 100 + 0.5) / 100 -- 775
			) -- 775
			saveControlSettings(settings) -- 776
			return "control" -- 777
		end -- 777
		if rowId == "touchOpacity" then -- 777
			settings.touchOpacity = stepFn(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 780
			saveControlSettings(settings) -- 781
			return "control" -- 782
		end -- 782
		if rowId == "touchScale" then -- 782
			settings.touchScale = stepFn(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 785
			saveControlSettings(settings) -- 786
			return "control" -- 787
		end -- 787
		if rowId == "haptics" then -- 787
			settings.haptics = not settings.haptics -- 790
			saveControlSettings(settings) -- 791
			if settings.haptics then -- 791
				input:vibrate(0.018) -- 793
			end -- 793
			return "control" -- 795
		end -- 795
		if rowId == "aspectMode" then -- 795
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 798
			settings.aspectModeExplicit = true -- 799
			saveControlSettings(settings) -- 800
			return "viewport" -- 801
		end -- 801
		if rowId == "assistHints" then -- 801
			settings.assistHints = not settings.assistHints -- 804
			saveControlSettings(settings) -- 805
			return "assist" -- 806
		end -- 806
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 806
			return "audio" -- 808
		end -- 808
		return "none" -- 809
	end, -- 735
	createDriver = function(self, settings) -- 812
		return __TS__New(HandheldInputDriver, settings) -- 813
	end -- 812
} -- 812
return ____exports -- 812