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
local saveControlSettings = ____controls_config.saveControlSettings -- 12
local volumeSettingText = ____controls_config.volumeSettingText -- 12
local ____target_types = require("Script.watch.target_types") -- 14
local ZERO_SAFE_INSETS = ____target_types.ZERO_SAFE_INSETS -- 28
local getReleaseConfig = ____target_types.getReleaseConfig -- 29
local RETRY_HOLD_DEADZONE = 0.08 -- 32
local RETRY_HOLD_DURATION = 0.65 -- 33
local WINDOWS_SETTINGS_ROWS = { -- 35
	{id = "masterVol", title = "主音量"}, -- 36
	{id = "bgmVol", title = "音乐音量"}, -- 37
	{id = "sfxVol", title = "音效与环境"}, -- 38
	{id = "voiceVol", title = "人声音量"}, -- 39
	{id = "fullscreen", title = "显示模式"}, -- 40
	{id = "assistHints", title = "按键辅助"}, -- 41
	{id = "crouchToggle", title = "蹲伏方式"}, -- 42
	{id = "back", title = "返回"} -- 43
} -- 43
local WINDOWS_GUIDE = {subtitle = "键鼠操作说明 · Windows 桌面", soldierRows = { -- 46
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 49
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 50
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 51
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 52
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 53
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 54
}, childRows = { -- 54
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 57
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 58
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 59
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 60
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 61
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 62
}} -- 62
local function desktopKind() -- 66
	local plat = App.platform -- 67
	if plat == "macOS" then -- 67
		return "macos" -- 68
	end -- 68
	if plat == "Linux" then -- 68
		return "linux" -- 69
	end -- 69
	return "windows" -- 70
end -- 66
local function keyTagKbm(action) -- 73
	if action == "interact" then -- 73
		return "E" -- 74
	end -- 74
	if action == "jump" then -- 74
		return "SPACE" -- 75
	end -- 75
	if action == "crouch" then -- 75
		return "C / CTRL" -- 76
	end -- 76
	if action == "cover" then -- 76
		return "SHIFT" -- 77
	end -- 77
	if action == "fire" then -- 77
		return "左键" -- 78
	end -- 78
	if action == "aim" then -- 78
		return "F / 左键" -- 79
	end -- 79
	if action == "pause" then -- 79
		return "ESC" -- 80
	end -- 80
	if action == "retry" then -- 80
		return "长按 R" -- 81
	end -- 81
	if action == "confirm" then -- 81
		return "ENTER" -- 82
	end -- 82
	if action == "back" then -- 82
		return "ESC" -- 83
	end -- 83
	return "T" -- 84
end -- 73
local function computeWindowsViewport(fullW, fullH) -- 87
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 88
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 89
	local uiScale = math.max( -- 90
		0.25, -- 90
		math.min(w / 1280, h / 720) -- 90
	) -- 90
	return { -- 91
		fullW = w, -- 92
		fullH = h, -- 93
		stageX = 0, -- 94
		stageY = 0, -- 95
		stageW = w, -- 96
		stageH = h, -- 97
		deckH = 0, -- 98
		topBarH = 0, -- 99
		isPortrait = false, -- 100
		portraitScale = 1, -- 101
		uiScale = uiScale, -- 102
		uiW = w / uiScale, -- 103
		uiH = h / uiScale, -- 104
		safe = ZERO_SAFE_INSETS, -- 105
		safeUi = ZERO_SAFE_INSETS -- 106
	} -- 106
end -- 87
local WindowsInputDriver = __TS__Class() -- 110
WindowsInputDriver.name = "WindowsInputDriver" -- 110
function WindowsInputDriver.prototype.____constructor(self, settings) -- 118
	self.defaultMode = "kbm" -- 111
	self.kbm = __TS__New(KbmPoller) -- 112
	self.crouchLatched = false -- 114
	self.retryHoldSec = 0 -- 115
	self.retryFired = false -- 116
	self.settings = settings -- 119
end -- 118
function WindowsInputDriver.prototype.attach(self, parent, hooks) -- 122
	self.kbm:attach(parent, hooks, {latchTouchEvents = true, disableIme = true}) -- 123
end -- 122
function WindowsInputDriver.prototype.syncFrame(self, _ctx) -- 129
end -- 129
function WindowsInputDriver.prototype.renderOverlay(self) -- 133
end -- 133
function WindowsInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 137
	self.kbm:clearTransient() -- 138
	self.retryHoldSec = 0 -- 139
	self.retryFired = false -- 140
	if not keepTouchToggles then -- 140
		self.crouchLatched = false -- 142
	end -- 142
end -- 137
function WindowsInputDriver.prototype.vibrate(self, _seconds) -- 146
end -- 146
function WindowsInputDriver.prototype.shouldShowTouchControls(self, _input, _vp) -- 150
	return false -- 151
end -- 150
function WindowsInputDriver.prototype.pollInto(self, input, dt) -- 154
	if dt == nil then -- 154
		dt = 1 / 60 -- 154
	end -- 154
	local safeDt = math.min( -- 155
		0.05, -- 155
		math.max(0.001, dt) -- 155
	) -- 155
	input.inputMode = "kbm" -- 156
	local s = self.kbm:sample( -- 157
		input:getStageViewport(), -- 157
		safeDt -- 157
	) -- 157
	if s.anyKb or s.mouseMoved or s.mouseClicked and s.mouseInsideStage then -- 157
		input.userInteracted = true -- 160
	end -- 160
	local crouchHeld = s.crouch -- 164
	if self.settings.crouchToggle then -- 164
		if s.crouchPressed then -- 164
			self.crouchLatched = not self.crouchLatched -- 167
		end -- 167
		if s.jump then -- 167
			self.crouchLatched = false -- 170
		end -- 170
		crouchHeld = self.crouchLatched -- 172
	else -- 172
		self.crouchLatched = false -- 174
	end -- 174
	local retryTriggered = false -- 178
	if s.retry then -- 178
		self.retryHoldSec = self.retryHoldSec + safeDt -- 180
		if self.retryHoldSec >= RETRY_HOLD_DURATION and not self.retryFired then -- 180
			self.retryFired = true -- 182
			retryTriggered = true -- 183
		end -- 183
	else -- 183
		self.retryHoldSec = 0 -- 186
		self.retryFired = false -- 187
	end -- 187
	input.moveX = s.moveX -- 190
	input.moveY = s.moveY -- 191
	input:applyKeyHeld( -- 192
		s.jump, -- 193
		crouchHeld, -- 194
		s.cover, -- 195
		s.interact, -- 196
		s.aim, -- 197
		s.mouseInsideStage and s.mouseLeft, -- 198
		s.flare, -- 199
		s.pause, -- 200
		false, -- 201
		s.toggleView, -- 202
		s.tab -- 203
	) -- 203
	if s.pausePressed then -- 203
		input.pause.pressed = true -- 206
	end -- 206
	if retryTriggered then -- 206
		input.retry.pressed = true -- 209
	end -- 209
	input:resetFrameSignals() -- 212
	input.retryTapPressed = s.retryTapPressed -- 213
	input.retryHoldProgress = not self.retryFired and self.retryHoldSec > RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - RETRY_HOLD_DEADZONE) / (RETRY_HOLD_DURATION - RETRY_HOLD_DEADZONE)) or 0 -- 214
	input.ledgerTogglePressed = s.ledgerTogglePressed -- 217
	input.uiWheelY = s.mouseWheelY -- 218
	if (input.aim.held or input.fire.held) and s.mouseRightPressed then -- 218
		input.bottleCanceled = true -- 221
	end -- 221
	input.navUp = s.navUp -- 224
	input.navDown = s.navDown -- 225
	input.navLeft = s.navLeft -- 226
	input.navRight = s.navRight -- 227
	input.navConfirm = s.navConfirm -- 228
	input.navBack = false -- 229
	input.craftConfirm = s.uiConfirmWithE -- 230
	input.craftCancel = s.uiBackSpace -- 231
	local rCol = (s.navRight and 1 or 0) - (s.navLeft and 1 or 0) -- 233
	local rRow = (s.navUp and 1 or 0) - (s.navDown and 1 or 0) -- 234
	if rCol ~= 0 or rRow ~= 0 then -- 234
		input.reloadDirCol = rCol -- 236
		input.reloadDirRow = rRow -- 237
		input.reloadStepEdge = true -- 238
		input.reloadAutoStep = false -- 239
	end -- 239
	input.reloadConfirm = s.uiConfirmWithE -- 241
	input.reloadReset = s.uiBackSpace -- 242
	input:applyPickRoom(s.pick) -- 244
	input.frameInteractPressed = input.interact.pressed -- 245
	input.mdx = s.mouseStageX - input.mx -- 247
	input.mdy = s.mouseStageY - input.my -- 248
	input.mx = s.mouseStageX -- 249
	input.my = s.mouseStageY -- 250
	input.inside = s.mouseInsideStage -- 251
	input.uiX = s.mouseStageX -- 253
	input.uiY = s.mouseStageY -- 254
	input.uiDx = input.mdx -- 255
	input.uiDy = input.mdy -- 256
	input.uiInside = s.mouseInsideStage -- 257
	input.uiHeld = s.mouseLeft and s.mouseInsideStage -- 258
	input.uiPressed = s.mouseLeftPressed and s.mouseInsideStage -- 259
	input.uiReleased = s.mouseLeftReleased -- 260
	input.uiRightPressed = s.mouseRightPressed and s.mouseInsideStage -- 261
end -- 154
____exports.TARGET = { -- 265
	id = "windows", -- 266
	supportsKbm = true, -- 267
	supportsTouch = false, -- 268
	supportsGamepad = false, -- 269
	supportsPortrait = false, -- 270
	defaultInputMode = "kbm", -- 271
	supportedModes = {"kbm"}, -- 272
	modePrefOrder = {"kbm"}, -- 273
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}}, -- 274
	getPlatformCaps = function(self) -- 276
		local cfg = getReleaseConfig() -- 277
		return { -- 278
			kind = desktopKind(), -- 279
			target = "windows", -- 280
			isDesktop = true, -- 281
			isMobile = false, -- 282
			isWeb = false, -- 283
			isStandaloneAndroidApk = false, -- 284
			canToggleFullscreen = true, -- 285
			canQuit = true, -- 286
			hasBackButton = false, -- 287
			supportsHaptics = false, -- 288
			needsAudioUnlock = false, -- 289
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 290
			defaultInputMode = "kbm" -- 291
		} -- 291
	end, -- 276
	canToggleFullscreen = function(self) -- 295
		return true -- 296
	end, -- 295
	canQuitApp = function(self) -- 299
		return true -- 300
	end, -- 299
	isReleaseMode = function(self) -- 303
		local cfg = getReleaseConfig() -- 304
		return cfg ~= nil and cfg.isRelease == true -- 305
	end, -- 303
	computeStageViewport = function(self, fullW, fullH) -- 308
		return computeWindowsViewport(fullW, fullH) -- 309
	end, -- 308
	triggerHaptics = function(self, _seconds, _enabled) -- 312
	end, -- 312
	keyTagFor = function(self, action, _mode, _layout) -- 316
		return keyTagKbm(action) -- 317
	end, -- 316
	adaptWorldKeyTag = function(self, rawKeyTag, _mode, _layout) -- 320
		if rawKeyTag == "按住 F" then -- 320
			return "按住 F / 左键" -- 321
		end -- 321
		if rawKeyTag == "松开 F" then -- 321
			return "松开 F / 左键" -- 322
		end -- 322
		if rawKeyTag == "按住 Ctrl" then -- 322
			return "C / CTRL" -- 323
		end -- 323
		return rawKeyTag -- 324
	end, -- 320
	adaptHintSentence = function(self, text, _mode, _layout) -- 327
		return text -- 328
	end, -- 327
	controlsGuideRows = function(self, _tab) -- 331
		return WINDOWS_GUIDE -- 332
	end, -- 331
	splashSkipHint = function(self, _mode, _layout) -- 335
		return "点击 / ESC / SPACE  跳过" -- 336
	end, -- 335
	titleFooterHint = function(self, _mode, _layout) -- 339
		return "上下/滚轮择项   ·   回车或左键启程" -- 340
	end, -- 339
	chapterFooterHint = function(self, _mode, _confirmTag) -- 343
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 344
	end, -- 343
	pauseFooterHint = function(self, _mode, _layout) -- 347
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 348
	end, -- 347
	settingsFooterHint = function(self, _mode, _layout) -- 351
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 352
	end, -- 351
	controlsFooterRightHint = function(self, _mode) -- 355
		return "F11 / Alt+Enter 全屏 · 鼠标右键返回 · 标题与暂歇菜单可调游戏设置" -- 356
	end, -- 355
	epilogueFooterHint = function(self, _mode, _layout) -- 359
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 360
	end, -- 359
	settingsRows = function(self) -- 363
		return WINDOWS_SETTINGS_ROWS -- 364
	end, -- 363
	settingsPauseLabel = function(self, _settings) -- 367
		return "游戏设置" -- 368
	end, -- 367
	settingsHeaderTitle = function(self) -- 371
		return "游戏设置" -- 372
	end, -- 371
	settingsHeaderSummary = function(self, _activeMode) -- 375
		return "键鼠模式 · 音量、显示、按键辅助与蹲伏方式自动保存" -- 376
	end, -- 375
	settingsValueText = function(self, rowId, settings, _activeMode) -- 379
		if rowId == "fullscreen" then -- 379
			return App.fullScreen and "全屏" or "窗口" -- 381
		end -- 381
		if rowId == "assistHints" then -- 381
			return settings.assistHints and "开" or "关" -- 384
		end -- 384
		if rowId == "crouchToggle" then -- 384
			return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 387
		end -- 387
		return volumeSettingText(rowId, settings) -- 389
	end, -- 379
	applySettingsDelta = function(self, rowId, delta, settings, _input) -- 392
		if rowId == "back" then -- 392
			return "back" -- 398
		end -- 398
		if rowId == "fullscreen" then -- 398
			return "display" -- 399
		end -- 399
		if rowId == "assistHints" then -- 399
			settings.assistHints = not settings.assistHints -- 401
			saveControlSettings(settings) -- 402
			return "assist" -- 403
		end -- 403
		if rowId == "crouchToggle" then -- 403
			settings.crouchToggle = not settings.crouchToggle -- 406
			saveControlSettings(settings) -- 407
			return "control" -- 408
		end -- 408
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 410
		local wrap = math.abs(delta) >= 2 -- 411
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 411
			return "audio" -- 412
		end -- 412
		return "none" -- 413
	end, -- 392
	createDriver = function(self, settings) -- 416
		return __TS__New(WindowsInputDriver, settings) -- 417
	end -- 416
} -- 416
return ____exports -- 416