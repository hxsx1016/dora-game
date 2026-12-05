-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local App = ____Dora.App -- 10
local View = ____Dora.View -- 10
local ____kbm_core = require("Script.watch.input.kbm_core") -- 11
local KbmPoller = ____kbm_core.KbmPoller -- 11
local ____controls_config = require("Script.watch.controls_config") -- 12
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 12
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 12
local saveControlSettings = ____controls_config.saveControlSettings -- 12
local volumeSettingText = ____controls_config.volumeSettingText -- 12
local ____target_types = require("Script.watch.target_types") -- 14
local ZERO_SAFE_INSETS = ____target_types.ZERO_SAFE_INSETS -- 29
local getReleaseConfig = ____target_types.getReleaseConfig -- 30
local TARGET_ASPECT = 16 / 9 -- 33
local ASPECT_EPS = 0.006 -- 34
local RETRY_HOLD_DEADZONE = 0.08 -- 35
local RETRY_HOLD_DURATION = 0.65 -- 36
local WINDOWS_SETTINGS_ROWS = { -- 38
	{id = "masterVol", title = "主音量"}, -- 39
	{id = "bgmVol", title = "音乐音量"}, -- 40
	{id = "sfxVol", title = "音效与环境"}, -- 41
	{id = "voiceVol", title = "人声音量"}, -- 42
	{id = "fullscreen", title = "显示模式"}, -- 43
	{id = "aspectMode", title = "画面比例"}, -- 44
	{id = "assistHints", title = "游戏辅助"}, -- 45
	{id = "crouchToggle", title = "蹲伏方式"}, -- 46
	{id = "back", title = "返回"} -- 47
} -- 47
local WINDOWS_GUIDE = {subtitle = "键鼠操作说明 · Windows 桌面", soldierRows = { -- 50
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 53
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 54
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 55
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 56
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 57
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 58
}, childRows = { -- 58
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 61
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 62
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 63
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 64
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 65
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 66
}} -- 66
local function desktopKind() -- 70
	local plat = App.platform -- 71
	if plat == "macOS" then -- 71
		return "macos" -- 72
	end -- 72
	if plat == "Linux" then -- 72
		return "linux" -- 73
	end -- 73
	return "windows" -- 74
end -- 70
local function keyTagKbm(action) -- 77
	if action == "interact" then -- 77
		return "E" -- 78
	end -- 78
	if action == "jump" then -- 78
		return "SPACE" -- 79
	end -- 79
	if action == "crouch" then -- 79
		return "C / CTRL" -- 80
	end -- 80
	if action == "cover" then -- 80
		return "SHIFT" -- 81
	end -- 81
	if action == "fire" then -- 81
		return "左键" -- 82
	end -- 82
	if action == "aim" then -- 82
		return "F / 左键" -- 83
	end -- 83
	if action == "pause" then -- 83
		return "ESC" -- 84
	end -- 84
	if action == "retry" then -- 84
		return "长按 R" -- 85
	end -- 85
	if action == "confirm" then -- 85
		return "ENTER" -- 86
	end -- 86
	if action == "back" then -- 86
		return "ESC" -- 87
	end -- 87
	return "T" -- 88
end -- 77
local function computeWindowsViewport(fullW, fullH, aspectMode) -- 91
	if aspectMode == nil then -- 91
		aspectMode = "standard16x9" -- 94
	end -- 94
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 96
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 97
	local stageX = 0 -- 98
	local stageY = 0 -- 99
	local stageW = w -- 100
	local stageH = h -- 101
	if aspectMode ~= "fill" then -- 101
		local aspect = w / h -- 103
		if aspect > TARGET_ASPECT + ASPECT_EPS then -- 103
			stageH = h -- 105
			stageW = math.min( -- 106
				w, -- 106
				math.floor(h * TARGET_ASPECT + 0.5) -- 106
			) -- 106
			stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 107
		elseif aspect < TARGET_ASPECT - ASPECT_EPS then -- 107
			stageW = w -- 109
			stageH = math.min( -- 110
				h, -- 110
				math.floor(w / TARGET_ASPECT + 0.5) -- 110
			) -- 110
			stageY = math.floor((h - stageH) * 0.5 + 0.5) -- 111
		end -- 111
	end -- 111
	local uiScale = math.max( -- 114
		0.25, -- 114
		math.min(stageW / 1280, stageH / 720) -- 114
	) -- 114
	return { -- 115
		fullW = w, -- 116
		fullH = h, -- 117
		stageX = stageX, -- 118
		stageY = stageY, -- 119
		stageW = stageW, -- 120
		stageH = stageH, -- 121
		deckH = 0, -- 122
		topBarH = 0, -- 123
		isPortrait = false, -- 124
		portraitScale = 1, -- 125
		uiScale = uiScale, -- 126
		uiW = stageW / uiScale, -- 127
		uiH = stageH / uiScale, -- 128
		safe = ZERO_SAFE_INSETS, -- 129
		safeUi = ZERO_SAFE_INSETS, -- 130
		portraitUi = false, -- 131
		uiFullScale = uiScale, -- 132
		uiFullW = stageW / uiScale, -- 133
		uiFullH = stageH / uiScale, -- 134
		infoBandY0 = 0, -- 135
		infoBandY1 = 0, -- 136
		controlDeckTop = 0 -- 137
	} -- 137
end -- 91
local WindowsInputDriver = __TS__Class() -- 141
WindowsInputDriver.name = "WindowsInputDriver" -- 141
function WindowsInputDriver.prototype.____constructor(self, settings) -- 149
	self.defaultMode = "kbm" -- 142
	self.kbm = __TS__New(KbmPoller) -- 143
	self.crouchLatched = false -- 145
	self.retryHoldSec = 0 -- 146
	self.retryFired = false -- 147
	self.settings = settings -- 150
end -- 149
function WindowsInputDriver.prototype.attach(self, parent, hooks) -- 153
	self.kbm:attach(parent, hooks, {latchTouchEvents = true, disableIme = true}) -- 154
end -- 153
function WindowsInputDriver.prototype.syncFrame(self, _ctx) -- 160
end -- 160
function WindowsInputDriver.prototype.renderOverlay(self) -- 164
end -- 164
function WindowsInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 168
	self.kbm:clearTransient() -- 169
	self.retryHoldSec = 0 -- 170
	self.retryFired = false -- 171
	if not keepTouchToggles then -- 171
		self.crouchLatched = false -- 173
	end -- 173
end -- 168
function WindowsInputDriver.prototype.vibrate(self, _seconds) -- 177
end -- 177
function WindowsInputDriver.prototype.shouldShowTouchControls(self, _input, _vp) -- 181
	return false -- 182
end -- 181
function WindowsInputDriver.prototype.pollInto(self, input, dt) -- 185
	if dt == nil then -- 185
		dt = 1 / 60 -- 185
	end -- 185
	local safeDt = math.min( -- 186
		0.05, -- 186
		math.max(0.001, dt) -- 186
	) -- 186
	input.inputMode = "kbm" -- 187
	local s = self.kbm:sample( -- 188
		input:getStageViewport(), -- 188
		safeDt -- 188
	) -- 188
	if s.anyKb or s.mouseMoved or s.mouseClicked and s.mouseInsideStage then -- 188
		input.userInteracted = true -- 191
	end -- 191
	local crouchHeld = s.crouch -- 195
	if self.settings.crouchToggle then -- 195
		if s.crouchPressed then -- 195
			self.crouchLatched = not self.crouchLatched -- 198
		end -- 198
		if s.jump then -- 198
			self.crouchLatched = false -- 201
		end -- 201
		crouchHeld = self.crouchLatched -- 203
	else -- 203
		self.crouchLatched = false -- 205
	end -- 205
	local retryTriggered = false -- 209
	if s.retry then -- 209
		self.retryHoldSec = self.retryHoldSec + safeDt -- 211
		if self.retryHoldSec >= RETRY_HOLD_DURATION and not self.retryFired then -- 211
			self.retryFired = true -- 213
			retryTriggered = true -- 214
		end -- 214
	else -- 214
		self.retryHoldSec = 0 -- 217
		self.retryFired = false -- 218
	end -- 218
	input.moveX = s.moveX -- 221
	input.moveY = s.moveY -- 222
	input:applyKeyHeld( -- 223
		s.jump, -- 224
		crouchHeld, -- 225
		s.cover, -- 226
		s.interact, -- 227
		s.aim, -- 228
		s.mouseInsideStage and s.mouseLeft, -- 229
		s.flare, -- 230
		s.pause, -- 231
		false, -- 232
		s.toggleView, -- 233
		s.tab -- 234
	) -- 234
	if s.pausePressed then -- 234
		input.pause.pressed = true -- 237
	end -- 237
	if retryTriggered then -- 237
		input.retry.pressed = true -- 240
	end -- 240
	input:resetFrameSignals() -- 243
	input.retryTapPressed = s.retryTapPressed -- 244
	input.retryHoldProgress = not self.retryFired and self.retryHoldSec > RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - RETRY_HOLD_DEADZONE) / (RETRY_HOLD_DURATION - RETRY_HOLD_DEADZONE)) or 0 -- 245
	input.ledgerTogglePressed = s.ledgerTogglePressed -- 248
	input.uiWheelY = s.mouseWheelY -- 249
	if (input.aim.held or input.fire.held) and s.mouseRightPressed then -- 249
		input.bottleCanceled = true -- 252
	end -- 252
	input.navUp = s.navUp -- 255
	input.navDown = s.navDown -- 256
	input.navLeft = s.navLeft -- 257
	input.navRight = s.navRight -- 258
	input.navConfirm = s.navConfirm -- 259
	input.navBack = false -- 260
	input.craftConfirm = s.uiConfirmWithE -- 261
	input.craftCancel = s.uiBackSpace -- 262
	local rCol = (s.navRight and 1 or 0) - (s.navLeft and 1 or 0) -- 264
	local rRow = (s.navUp and 1 or 0) - (s.navDown and 1 or 0) -- 265
	if rCol ~= 0 or rRow ~= 0 then -- 265
		input.reloadDirCol = rCol -- 267
		input.reloadDirRow = rRow -- 268
		input.reloadStepEdge = true -- 269
		input.reloadAutoStep = false -- 270
	end -- 270
	input.reloadConfirm = s.uiConfirmWithE -- 272
	input.reloadReset = s.uiBackSpace -- 273
	input:applyPickRoom(s.pick) -- 275
	input.frameInteractPressed = input.interact.pressed -- 276
	input.mdx = s.mouseStageX - input.mx -- 278
	input.mdy = s.mouseStageY - input.my -- 279
	input.mx = s.mouseStageX -- 280
	input.my = s.mouseStageY -- 281
	input.inside = s.mouseInsideStage -- 282
	input.uiX = s.mouseStageX -- 284
	input.uiY = s.mouseStageY -- 285
	input.uiDx = input.mdx -- 286
	input.uiDy = input.mdy -- 287
	input.uiInside = s.mouseInsideStage -- 288
	input.uiHeld = s.mouseLeft and s.mouseInsideStage -- 289
	input.uiPressed = s.mouseLeftPressed and s.mouseInsideStage -- 290
	input.uiReleased = s.mouseLeftReleased -- 291
	input.uiRightPressed = s.mouseRightPressed and s.mouseInsideStage -- 292
end -- 185
____exports.TARGET = { -- 296
	id = "windows", -- 297
	supportsKbm = true, -- 298
	supportsTouch = false, -- 299
	supportsGamepad = false, -- 300
	supportsPortrait = false, -- 301
	defaultInputMode = "kbm", -- 302
	supportedModes = {"kbm"}, -- 303
	modePrefOrder = {"kbm"}, -- 304
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}}, -- 305
	getPlatformCaps = function(self) -- 307
		local cfg = getReleaseConfig() -- 308
		return { -- 309
			kind = desktopKind(), -- 310
			target = "windows", -- 311
			isDesktop = true, -- 312
			isMobile = false, -- 313
			isWeb = false, -- 314
			isStandaloneAndroidApk = false, -- 315
			canToggleFullscreen = true, -- 316
			canQuit = true, -- 317
			hasBackButton = false, -- 318
			supportsHaptics = false, -- 319
			needsAudioUnlock = false, -- 320
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 321
			defaultInputMode = "kbm", -- 322
			defaultAspectMode = "standard16x9" -- 323
		} -- 323
	end, -- 307
	canToggleFullscreen = function(self) -- 327
		return true -- 328
	end, -- 327
	canQuitApp = function(self) -- 331
		return true -- 332
	end, -- 331
	isReleaseMode = function(self) -- 335
		local cfg = getReleaseConfig() -- 336
		return cfg ~= nil and cfg.isRelease == true -- 337
	end, -- 335
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 340
		return computeWindowsViewport(fullW, fullH, aspectMode) -- 341
	end, -- 340
	triggerHaptics = function(self, _seconds, _enabled) -- 344
	end, -- 344
	keyTagFor = function(self, action, _mode, _layout) -- 348
		return keyTagKbm(action) -- 349
	end, -- 348
	adaptWorldKeyTag = function(self, rawKeyTag, _mode, _layout) -- 352
		if rawKeyTag == "按住 F" then -- 352
			return "按住 F / 左键" -- 353
		end -- 353
		if rawKeyTag == "松开 F" then -- 353
			return "松开 F / 左键" -- 354
		end -- 354
		if rawKeyTag == "按住 Ctrl" then -- 354
			return "C / CTRL" -- 355
		end -- 355
		return rawKeyTag -- 356
	end, -- 352
	adaptHintSentence = function(self, text, _mode, _layout) -- 359
		return text -- 360
	end, -- 359
	controlsGuideRows = function(self, _tab) -- 363
		return WINDOWS_GUIDE -- 364
	end, -- 363
	splashSkipHint = function(self, _mode, _layout) -- 367
		return "点击 / ESC / SPACE  跳过" -- 368
	end, -- 367
	titleFooterHint = function(self, _mode, _layout) -- 371
		return "上下/滚轮择项   ·   回车或左键启程" -- 372
	end, -- 371
	chapterFooterHint = function(self, _mode, _confirmTag) -- 375
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 376
	end, -- 375
	pauseFooterHint = function(self, _mode, _layout) -- 379
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 380
	end, -- 379
	settingsFooterHint = function(self, _mode, _layout) -- 383
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 384
	end, -- 383
	controlsFooterRightHint = function(self, _mode) -- 387
		return "F11 / Alt+Enter 全屏 · 鼠标右键返回 · 标题与暂歇菜单可调游戏设置" -- 388
	end, -- 387
	epilogueFooterHint = function(self, _mode, _layout) -- 391
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 392
	end, -- 391
	settingsRows = function(self) -- 395
		return WINDOWS_SETTINGS_ROWS -- 396
	end, -- 395
	settingsPauseLabel = function(self, _settings) -- 399
		return "游戏设置" -- 400
	end, -- 399
	settingsHeaderTitle = function(self) -- 403
		return "游戏设置" -- 404
	end, -- 403
	settingsHeaderSummary = function(self, _activeMode, _settings) -- 407
		return "键鼠模式 · 音量、显示、游戏辅助与蹲伏方式自动保存" -- 408
	end, -- 407
	settingsValueText = function(self, rowId, settings, _activeMode) -- 411
		if rowId == "fullscreen" then -- 411
			return App.fullScreen and "全屏" or "窗口" -- 413
		end -- 413
		if rowId == "aspectMode" then -- 413
			return aspectModeLabelOf(settings.aspectMode) -- 416
		end -- 416
		if rowId == "assistHints" then -- 416
			return settings.assistHints and "开" or "关" -- 419
		end -- 419
		if rowId == "crouchToggle" then -- 419
			return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 422
		end -- 422
		return volumeSettingText(rowId, settings) -- 424
	end, -- 411
	applySettingsDelta = function(self, rowId, delta, settings, _input) -- 427
		if rowId == "back" then -- 427
			return "back" -- 433
		end -- 433
		if rowId == "fullscreen" then -- 433
			return "display" -- 434
		end -- 434
		if rowId == "aspectMode" then -- 434
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 436
			settings.aspectModeExplicit = true -- 437
			saveControlSettings(settings) -- 438
			return "viewport" -- 439
		end -- 439
		if rowId == "assistHints" then -- 439
			settings.assistHints = not settings.assistHints -- 442
			saveControlSettings(settings) -- 443
			return "assist" -- 444
		end -- 444
		if rowId == "crouchToggle" then -- 444
			settings.crouchToggle = not settings.crouchToggle -- 447
			saveControlSettings(settings) -- 448
			return "control" -- 449
		end -- 449
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 451
		local wrap = math.abs(delta) >= 2 -- 452
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 452
			return "audio" -- 453
		end -- 453
		return "none" -- 454
	end, -- 427
	createDriver = function(self, settings) -- 457
		return __TS__New(WindowsInputDriver, settings) -- 458
	end -- 457
} -- 457
return ____exports -- 457