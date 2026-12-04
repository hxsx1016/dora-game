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
	{id = "assistHints", title = "按键辅助"}, -- 45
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
		safeUi = ZERO_SAFE_INSETS -- 130
	} -- 130
end -- 91
local WindowsInputDriver = __TS__Class() -- 134
WindowsInputDriver.name = "WindowsInputDriver" -- 134
function WindowsInputDriver.prototype.____constructor(self, settings) -- 142
	self.defaultMode = "kbm" -- 135
	self.kbm = __TS__New(KbmPoller) -- 136
	self.crouchLatched = false -- 138
	self.retryHoldSec = 0 -- 139
	self.retryFired = false -- 140
	self.settings = settings -- 143
end -- 142
function WindowsInputDriver.prototype.attach(self, parent, hooks) -- 146
	self.kbm:attach(parent, hooks, {latchTouchEvents = true, disableIme = true}) -- 147
end -- 146
function WindowsInputDriver.prototype.syncFrame(self, _ctx) -- 153
end -- 153
function WindowsInputDriver.prototype.renderOverlay(self) -- 157
end -- 157
function WindowsInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 161
	self.kbm:clearTransient() -- 162
	self.retryHoldSec = 0 -- 163
	self.retryFired = false -- 164
	if not keepTouchToggles then -- 164
		self.crouchLatched = false -- 166
	end -- 166
end -- 161
function WindowsInputDriver.prototype.vibrate(self, _seconds) -- 170
end -- 170
function WindowsInputDriver.prototype.shouldShowTouchControls(self, _input, _vp) -- 174
	return false -- 175
end -- 174
function WindowsInputDriver.prototype.pollInto(self, input, dt) -- 178
	if dt == nil then -- 178
		dt = 1 / 60 -- 178
	end -- 178
	local safeDt = math.min( -- 179
		0.05, -- 179
		math.max(0.001, dt) -- 179
	) -- 179
	input.inputMode = "kbm" -- 180
	local s = self.kbm:sample( -- 181
		input:getStageViewport(), -- 181
		safeDt -- 181
	) -- 181
	if s.anyKb or s.mouseMoved or s.mouseClicked and s.mouseInsideStage then -- 181
		input.userInteracted = true -- 184
	end -- 184
	local crouchHeld = s.crouch -- 188
	if self.settings.crouchToggle then -- 188
		if s.crouchPressed then -- 188
			self.crouchLatched = not self.crouchLatched -- 191
		end -- 191
		if s.jump then -- 191
			self.crouchLatched = false -- 194
		end -- 194
		crouchHeld = self.crouchLatched -- 196
	else -- 196
		self.crouchLatched = false -- 198
	end -- 198
	local retryTriggered = false -- 202
	if s.retry then -- 202
		self.retryHoldSec = self.retryHoldSec + safeDt -- 204
		if self.retryHoldSec >= RETRY_HOLD_DURATION and not self.retryFired then -- 204
			self.retryFired = true -- 206
			retryTriggered = true -- 207
		end -- 207
	else -- 207
		self.retryHoldSec = 0 -- 210
		self.retryFired = false -- 211
	end -- 211
	input.moveX = s.moveX -- 214
	input.moveY = s.moveY -- 215
	input:applyKeyHeld( -- 216
		s.jump, -- 217
		crouchHeld, -- 218
		s.cover, -- 219
		s.interact, -- 220
		s.aim, -- 221
		s.mouseInsideStage and s.mouseLeft, -- 222
		s.flare, -- 223
		s.pause, -- 224
		false, -- 225
		s.toggleView, -- 226
		s.tab -- 227
	) -- 227
	if s.pausePressed then -- 227
		input.pause.pressed = true -- 230
	end -- 230
	if retryTriggered then -- 230
		input.retry.pressed = true -- 233
	end -- 233
	input:resetFrameSignals() -- 236
	input.retryTapPressed = s.retryTapPressed -- 237
	input.retryHoldProgress = not self.retryFired and self.retryHoldSec > RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - RETRY_HOLD_DEADZONE) / (RETRY_HOLD_DURATION - RETRY_HOLD_DEADZONE)) or 0 -- 238
	input.ledgerTogglePressed = s.ledgerTogglePressed -- 241
	input.uiWheelY = s.mouseWheelY -- 242
	if (input.aim.held or input.fire.held) and s.mouseRightPressed then -- 242
		input.bottleCanceled = true -- 245
	end -- 245
	input.navUp = s.navUp -- 248
	input.navDown = s.navDown -- 249
	input.navLeft = s.navLeft -- 250
	input.navRight = s.navRight -- 251
	input.navConfirm = s.navConfirm -- 252
	input.navBack = false -- 253
	input.craftConfirm = s.uiConfirmWithE -- 254
	input.craftCancel = s.uiBackSpace -- 255
	local rCol = (s.navRight and 1 or 0) - (s.navLeft and 1 or 0) -- 257
	local rRow = (s.navUp and 1 or 0) - (s.navDown and 1 or 0) -- 258
	if rCol ~= 0 or rRow ~= 0 then -- 258
		input.reloadDirCol = rCol -- 260
		input.reloadDirRow = rRow -- 261
		input.reloadStepEdge = true -- 262
		input.reloadAutoStep = false -- 263
	end -- 263
	input.reloadConfirm = s.uiConfirmWithE -- 265
	input.reloadReset = s.uiBackSpace -- 266
	input:applyPickRoom(s.pick) -- 268
	input.frameInteractPressed = input.interact.pressed -- 269
	input.mdx = s.mouseStageX - input.mx -- 271
	input.mdy = s.mouseStageY - input.my -- 272
	input.mx = s.mouseStageX -- 273
	input.my = s.mouseStageY -- 274
	input.inside = s.mouseInsideStage -- 275
	input.uiX = s.mouseStageX -- 277
	input.uiY = s.mouseStageY -- 278
	input.uiDx = input.mdx -- 279
	input.uiDy = input.mdy -- 280
	input.uiInside = s.mouseInsideStage -- 281
	input.uiHeld = s.mouseLeft and s.mouseInsideStage -- 282
	input.uiPressed = s.mouseLeftPressed and s.mouseInsideStage -- 283
	input.uiReleased = s.mouseLeftReleased -- 284
	input.uiRightPressed = s.mouseRightPressed and s.mouseInsideStage -- 285
end -- 178
____exports.TARGET = { -- 289
	id = "windows", -- 290
	supportsKbm = true, -- 291
	supportsTouch = false, -- 292
	supportsGamepad = false, -- 293
	supportsPortrait = false, -- 294
	defaultInputMode = "kbm", -- 295
	supportedModes = {"kbm"}, -- 296
	modePrefOrder = {"kbm"}, -- 297
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}}, -- 298
	getPlatformCaps = function(self) -- 300
		local cfg = getReleaseConfig() -- 301
		return { -- 302
			kind = desktopKind(), -- 303
			target = "windows", -- 304
			isDesktop = true, -- 305
			isMobile = false, -- 306
			isWeb = false, -- 307
			isStandaloneAndroidApk = false, -- 308
			canToggleFullscreen = true, -- 309
			canQuit = true, -- 310
			hasBackButton = false, -- 311
			supportsHaptics = false, -- 312
			needsAudioUnlock = false, -- 313
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 314
			defaultInputMode = "kbm" -- 315
		} -- 315
	end, -- 300
	canToggleFullscreen = function(self) -- 319
		return true -- 320
	end, -- 319
	canQuitApp = function(self) -- 323
		return true -- 324
	end, -- 323
	isReleaseMode = function(self) -- 327
		local cfg = getReleaseConfig() -- 328
		return cfg ~= nil and cfg.isRelease == true -- 329
	end, -- 327
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 332
		return computeWindowsViewport(fullW, fullH, aspectMode) -- 333
	end, -- 332
	triggerHaptics = function(self, _seconds, _enabled) -- 336
	end, -- 336
	keyTagFor = function(self, action, _mode, _layout) -- 340
		return keyTagKbm(action) -- 341
	end, -- 340
	adaptWorldKeyTag = function(self, rawKeyTag, _mode, _layout) -- 344
		if rawKeyTag == "按住 F" then -- 344
			return "按住 F / 左键" -- 345
		end -- 345
		if rawKeyTag == "松开 F" then -- 345
			return "松开 F / 左键" -- 346
		end -- 346
		if rawKeyTag == "按住 Ctrl" then -- 346
			return "C / CTRL" -- 347
		end -- 347
		return rawKeyTag -- 348
	end, -- 344
	adaptHintSentence = function(self, text, _mode, _layout) -- 351
		return text -- 352
	end, -- 351
	controlsGuideRows = function(self, _tab) -- 355
		return WINDOWS_GUIDE -- 356
	end, -- 355
	splashSkipHint = function(self, _mode, _layout) -- 359
		return "点击 / ESC / SPACE  跳过" -- 360
	end, -- 359
	titleFooterHint = function(self, _mode, _layout) -- 363
		return "上下/滚轮择项   ·   回车或左键启程" -- 364
	end, -- 363
	chapterFooterHint = function(self, _mode, _confirmTag) -- 367
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 368
	end, -- 367
	pauseFooterHint = function(self, _mode, _layout) -- 371
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 372
	end, -- 371
	settingsFooterHint = function(self, _mode, _layout) -- 375
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 376
	end, -- 375
	controlsFooterRightHint = function(self, _mode) -- 379
		return "F11 / Alt+Enter 全屏 · 鼠标右键返回 · 标题与暂歇菜单可调游戏设置" -- 380
	end, -- 379
	epilogueFooterHint = function(self, _mode, _layout) -- 383
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 384
	end, -- 383
	settingsRows = function(self) -- 387
		return WINDOWS_SETTINGS_ROWS -- 388
	end, -- 387
	settingsPauseLabel = function(self, _settings) -- 391
		return "游戏设置" -- 392
	end, -- 391
	settingsHeaderTitle = function(self) -- 395
		return "游戏设置" -- 396
	end, -- 395
	settingsHeaderSummary = function(self, _activeMode, _settings) -- 399
		return "键鼠模式 · 音量、显示、按键辅助与蹲伏方式自动保存" -- 400
	end, -- 399
	settingsValueText = function(self, rowId, settings, _activeMode) -- 403
		if rowId == "fullscreen" then -- 403
			return App.fullScreen and "全屏" or "窗口" -- 405
		end -- 405
		if rowId == "aspectMode" then -- 405
			return aspectModeLabelOf(settings.aspectMode) -- 408
		end -- 408
		if rowId == "assistHints" then -- 408
			return settings.assistHints and "开" or "关" -- 411
		end -- 411
		if rowId == "crouchToggle" then -- 411
			return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 414
		end -- 414
		return volumeSettingText(rowId, settings) -- 416
	end, -- 403
	applySettingsDelta = function(self, rowId, delta, settings, _input) -- 419
		if rowId == "back" then -- 419
			return "back" -- 425
		end -- 425
		if rowId == "fullscreen" then -- 425
			return "display" -- 426
		end -- 426
		if rowId == "aspectMode" then -- 426
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 428
			saveControlSettings(settings) -- 429
			return "viewport" -- 430
		end -- 430
		if rowId == "assistHints" then -- 430
			settings.assistHints = not settings.assistHints -- 433
			saveControlSettings(settings) -- 434
			return "assist" -- 435
		end -- 435
		if rowId == "crouchToggle" then -- 435
			settings.crouchToggle = not settings.crouchToggle -- 438
			saveControlSettings(settings) -- 439
			return "control" -- 440
		end -- 440
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 442
		local wrap = math.abs(delta) >= 2 -- 443
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 443
			return "audio" -- 444
		end -- 444
		return "none" -- 445
	end, -- 419
	createDriver = function(self, settings) -- 448
		return __TS__New(WindowsInputDriver, settings) -- 449
	end -- 448
} -- 448
return ____exports -- 448