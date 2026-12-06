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
	if s.kbPressed or s.mouseClicked and s.mouseInsideStage then -- 188
		input.kbmActivitySeq = input.kbmActivitySeq + 1 -- 191
	end -- 191
	if s.anyKb or s.mouseMoved or s.mouseClicked and s.mouseInsideStage then -- 191
		input.userInteracted = true -- 194
	end -- 194
	local crouchHeld = s.crouch -- 198
	if self.settings.crouchToggle then -- 198
		if s.crouchPressed then -- 198
			self.crouchLatched = not self.crouchLatched -- 201
		end -- 201
		if s.jump then -- 201
			self.crouchLatched = false -- 204
		end -- 204
		crouchHeld = self.crouchLatched -- 206
	else -- 206
		self.crouchLatched = false -- 208
	end -- 208
	local retryTriggered = false -- 212
	if s.retry then -- 212
		self.retryHoldSec = self.retryHoldSec + safeDt -- 214
		if self.retryHoldSec >= RETRY_HOLD_DURATION and not self.retryFired then -- 214
			self.retryFired = true -- 216
			retryTriggered = true -- 217
		end -- 217
	else -- 217
		self.retryHoldSec = 0 -- 220
		self.retryFired = false -- 221
	end -- 221
	input.moveX = s.moveX -- 224
	input.moveY = s.moveY -- 225
	input:applyKeyHeld( -- 226
		s.jump, -- 227
		crouchHeld, -- 228
		s.cover, -- 229
		s.interact, -- 230
		s.aim, -- 231
		s.mouseInsideStage and s.mouseLeft, -- 232
		s.flare, -- 233
		s.pause, -- 234
		false, -- 235
		s.toggleView, -- 236
		s.tab -- 237
	) -- 237
	if s.pausePressed then -- 237
		input.pause.pressed = true -- 240
	end -- 240
	if retryTriggered then -- 240
		input.retry.pressed = true -- 243
	end -- 243
	input:resetFrameSignals() -- 246
	input.retryTapPressed = s.retryTapPressed -- 247
	input.retryHoldProgress = not self.retryFired and self.retryHoldSec > RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - RETRY_HOLD_DEADZONE) / (RETRY_HOLD_DURATION - RETRY_HOLD_DEADZONE)) or 0 -- 248
	input.ledgerTogglePressed = s.ledgerTogglePressed -- 251
	input.uiWheelY = s.mouseWheelY -- 252
	if (input.aim.held or input.fire.held) and s.mouseRightPressed then -- 252
		input.bottleCanceled = true -- 255
	end -- 255
	input.navUp = s.navUp -- 258
	input.navDown = s.navDown -- 259
	input.navLeft = s.navLeft -- 260
	input.navRight = s.navRight -- 261
	input.navConfirm = s.navConfirm -- 262
	input.navBack = false -- 263
	input.craftConfirm = s.uiConfirmWithE -- 264
	input.craftCancel = s.uiBackSpace -- 265
	local rCol = (s.navRight and 1 or 0) - (s.navLeft and 1 or 0) -- 267
	local rRow = (s.navUp and 1 or 0) - (s.navDown and 1 or 0) -- 268
	if rCol ~= 0 or rRow ~= 0 then -- 268
		input.reloadDirCol = rCol -- 270
		input.reloadDirRow = rRow -- 271
		input.reloadStepEdge = true -- 272
		input.reloadAutoStep = false -- 273
	end -- 273
	input.reloadConfirm = s.uiConfirmWithE -- 275
	input.reloadReset = s.uiBackSpace -- 276
	input:applyPickRoom(s.pick) -- 278
	input.frameInteractPressed = input.interact.pressed -- 279
	input.mdx = s.mouseStageX - input.mx -- 281
	input.mdy = s.mouseStageY - input.my -- 282
	input.mx = s.mouseStageX -- 283
	input.my = s.mouseStageY -- 284
	input.inside = s.mouseInsideStage -- 285
	input.uiX = s.mouseStageX -- 287
	input.uiY = s.mouseStageY -- 288
	input.uiDx = input.mdx -- 289
	input.uiDy = input.mdy -- 290
	input.uiInside = s.mouseInsideStage -- 291
	input.uiHeld = s.mouseLeft and s.mouseInsideStage -- 292
	input.uiPressed = s.mouseLeftPressed and s.mouseInsideStage -- 293
	input.uiReleased = s.mouseLeftReleased -- 294
	input.uiRightPressed = s.mouseRightPressed and s.mouseInsideStage -- 295
end -- 185
____exports.TARGET = { -- 299
	id = "windows", -- 300
	supportsKbm = true, -- 301
	supportsTouch = false, -- 302
	supportsGamepad = false, -- 303
	supportsPortrait = false, -- 304
	defaultInputMode = "kbm", -- 305
	supportedModes = {"kbm"}, -- 306
	modePrefOrder = {"kbm"}, -- 307
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}}, -- 308
	getPlatformCaps = function(self) -- 310
		local cfg = getReleaseConfig() -- 311
		return { -- 312
			kind = desktopKind(), -- 313
			target = "windows", -- 314
			isDesktop = true, -- 315
			isMobile = false, -- 316
			isWeb = false, -- 317
			isStandaloneAndroidApk = false, -- 318
			canToggleFullscreen = true, -- 319
			canQuit = true, -- 320
			hasBackButton = false, -- 321
			supportsHaptics = false, -- 322
			needsAudioUnlock = false, -- 323
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 324
			defaultInputMode = "kbm", -- 325
			defaultAspectMode = "standard16x9" -- 326
		} -- 326
	end, -- 310
	canToggleFullscreen = function(self) -- 330
		return true -- 331
	end, -- 330
	canQuitApp = function(self) -- 334
		return true -- 335
	end, -- 334
	isReleaseMode = function(self) -- 338
		local cfg = getReleaseConfig() -- 339
		return cfg ~= nil and cfg.isRelease == true -- 340
	end, -- 338
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 343
		return computeWindowsViewport(fullW, fullH, aspectMode) -- 344
	end, -- 343
	triggerHaptics = function(self, _seconds, _enabled) -- 347
	end, -- 347
	keyTagFor = function(self, action, _mode, _layout) -- 351
		return keyTagKbm(action) -- 352
	end, -- 351
	adaptWorldKeyTag = function(self, rawKeyTag, _mode, _layout) -- 355
		if rawKeyTag == "按住 F" then -- 355
			return "按住 F / 左键" -- 356
		end -- 356
		if rawKeyTag == "松开 F" then -- 356
			return "松开 F / 左键" -- 357
		end -- 357
		if rawKeyTag == "按住 Ctrl" then -- 357
			return "C / CTRL" -- 358
		end -- 358
		return rawKeyTag -- 359
	end, -- 355
	adaptHintSentence = function(self, text, _mode, _layout) -- 362
		return text -- 363
	end, -- 362
	controlsGuideRows = function(self, _tab) -- 366
		return WINDOWS_GUIDE -- 367
	end, -- 366
	splashSkipHint = function(self, _mode, _layout) -- 370
		return "点击 / ESC / SPACE  跳过" -- 371
	end, -- 370
	titleFooterHint = function(self, _mode, _layout) -- 374
		return "上下/滚轮择项   ·   回车或左键启程" -- 375
	end, -- 374
	chapterFooterHint = function(self, _mode, _confirmTag) -- 378
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 379
	end, -- 378
	pauseFooterHint = function(self, _mode, _layout) -- 382
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 383
	end, -- 382
	settingsFooterHint = function(self, _mode, _layout) -- 386
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 387
	end, -- 386
	controlsFooterRightHint = function(self, _mode) -- 390
		return "F11 / Alt+Enter 全屏 · 鼠标右键返回 · 标题与暂歇菜单可调游戏设置" -- 391
	end, -- 390
	epilogueFooterHint = function(self, _mode, _layout) -- 394
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 395
	end, -- 394
	settingsRows = function(self) -- 398
		return WINDOWS_SETTINGS_ROWS -- 399
	end, -- 398
	settingsPauseLabel = function(self, _settings) -- 402
		return "游戏设置" -- 403
	end, -- 402
	settingsHeaderTitle = function(self) -- 406
		return "游戏设置" -- 407
	end, -- 406
	settingsHeaderSummary = function(self, _activeMode, _settings) -- 410
		return "键鼠模式 · 音量、显示、游戏辅助与蹲伏方式自动保存" -- 411
	end, -- 410
	settingsValueText = function(self, rowId, settings, _activeMode) -- 414
		if rowId == "fullscreen" then -- 414
			return App.fullScreen and "全屏" or "窗口" -- 416
		end -- 416
		if rowId == "aspectMode" then -- 416
			return aspectModeLabelOf(settings.aspectMode) -- 419
		end -- 419
		if rowId == "assistHints" then -- 419
			return settings.assistHints and "开" or "关" -- 422
		end -- 422
		if rowId == "crouchToggle" then -- 422
			return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 425
		end -- 425
		return volumeSettingText(rowId, settings) -- 427
	end, -- 414
	applySettingsDelta = function(self, rowId, delta, settings, _input) -- 430
		if rowId == "back" then -- 430
			return "back" -- 436
		end -- 436
		if rowId == "fullscreen" then -- 436
			return "display" -- 437
		end -- 437
		if rowId == "aspectMode" then -- 437
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 439
			settings.aspectModeExplicit = true -- 440
			saveControlSettings(settings) -- 441
			return "viewport" -- 442
		end -- 442
		if rowId == "assistHints" then -- 442
			settings.assistHints = not settings.assistHints -- 445
			saveControlSettings(settings) -- 446
			return "assist" -- 447
		end -- 447
		if rowId == "crouchToggle" then -- 447
			settings.crouchToggle = not settings.crouchToggle -- 450
			saveControlSettings(settings) -- 451
			return "control" -- 452
		end -- 452
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 454
		local wrap = math.abs(delta) >= 2 -- 455
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 455
			return "audio" -- 456
		end -- 456
		return "none" -- 457
	end, -- 430
	createDriver = function(self, settings) -- 460
		return __TS__New(WindowsInputDriver, settings) -- 461
	end -- 460
} -- 460
return ____exports -- 460