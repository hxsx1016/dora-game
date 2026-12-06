-- [ts]: tri_mode_driver.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local App = ____Dora.App -- 13
local Vec2 = ____Dora.Vec2 -- 13
local ____aim_assist = require("Script.watch.input.aim_assist") -- 14
local collectAimTargets = ____aim_assist.collectAimTargets -- 14
local projectMuzzle = ____aim_assist.projectMuzzle -- 14
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 15
local GamepadRouter = ____gamepad_core.GamepadRouter -- 15
local adaptHintSentenceCommon = ____gamepad_core.adaptHintSentenceCommon -- 15
local ____kbm_core = require("Script.watch.input.kbm_core") -- 16
local KbmPoller = ____kbm_core.KbmPoller -- 16
local ____touch_core = require("Script.watch.input.touch_core") -- 17
local TouchRouter = ____touch_core.TouchRouter -- 17
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 18
local TouchControls = ____touch_hud_landscape.TouchControls -- 18
local ____touch_hud_portrait = require("Script.watch.input.touch_hud_portrait") -- 19
local PORTRAIT_TOUCH_DELEGATE = ____touch_hud_portrait.PORTRAIT_TOUCH_DELEGATE -- 19
local ____tri_mode_arbiter = require("Script.watch.input.tri_mode_arbiter") -- 20
local KbmAssistState = ____tri_mode_arbiter.KbmAssistState -- 20
local arbitrateInputMode = ____tri_mode_arbiter.arbitrateInputMode -- 20
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 21
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 21
local ____controls_config = require("Script.watch.controls_config") -- 22
local DEADZONE_STEPS = ____controls_config.DEADZONE_STEPS -- 23
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 24
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 25
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 26
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 27
local deadzoneLabelOf = ____controls_config.deadzoneLabelOf -- 28
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 29
local layoutLabelOf = ____controls_config.layoutLabelOf -- 30
local modeLockLabelOf = ____controls_config.modeLockLabelOf -- 31
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 32
local nextClampedStepValue = ____controls_config.nextClampedStepValue -- 33
local nextStepValue = ____controls_config.nextStepValue -- 34
local opacityLabelOf = ____controls_config.opacityLabelOf -- 35
local saveControlSettings = ____controls_config.saveControlSettings -- 36
local scaleLabelOf = ____controls_config.scaleLabelOf -- 37
local volumeSettingText = ____controls_config.volumeSettingText -- 38
local TRI_SUPPORTED_MODES = {"kbm", "touch", "gamepad"} -- 54
____exports.TRI_MODE_SETTINGS_ROWS_ANDROID = { -- 62
	{id = "modeLock", title = "锁定操作模式"}, -- 63
	{id = "modeSelect", title = "操作模式"}, -- 64
	{id = "aimAssist", title = "瞄准磁吸"}, -- 65
	{id = "gpLayout", title = "手柄确认键"}, -- 66
	{id = "crouchMode", title = "蹲伏方式"}, -- 67
	{id = "deadzone", title = "摇杆死区"}, -- 68
	{id = "touchOpacity", title = "触控按键透度"}, -- 69
	{id = "touchScale", title = "触控按键大小"}, -- 70
	{id = "haptics", title = "触觉震动反馈"}, -- 71
	{id = "masterVol", title = "主音量"}, -- 72
	{id = "bgmVol", title = "音乐音量"}, -- 73
	{id = "sfxVol", title = "音效与环境"}, -- 74
	{id = "voiceVol", title = "人声音量"}, -- 75
	{id = "aspectMode", title = "画面比例"}, -- 76
	{id = "assistHints", title = "游戏辅助"}, -- 77
	{id = "back", title = "返回暂歇菜单"} -- 78
} -- 78
____exports.TRI_MODE_SETTINGS_ROWS_WEB = { -- 81
	{id = "modeLock", title = "锁定操作模式"}, -- 82
	{id = "modeSelect", title = "操作模式"}, -- 83
	{id = "aimAssist", title = "瞄准磁吸"}, -- 84
	{id = "gpLayout", title = "手柄确认键"}, -- 85
	{id = "crouchMode", title = "蹲伏方式"}, -- 86
	{id = "deadzone", title = "摇杆死区"}, -- 87
	{id = "touchOpacity", title = "触控按键透度"}, -- 88
	{id = "touchScale", title = "触控按键大小"}, -- 89
	{id = "haptics", title = "触觉震动反馈"}, -- 90
	{id = "masterVol", title = "主音量"}, -- 91
	{id = "bgmVol", title = "音乐音量"}, -- 92
	{id = "sfxVol", title = "音效与环境"}, -- 93
	{id = "voiceVol", title = "人声音量"}, -- 94
	{id = "aspectMode", title = "画面比例"}, -- 95
	{id = "fullscreen", title = "显示模式"}, -- 96
	{id = "assistHints", title = "游戏辅助"}, -- 97
	{id = "back", title = "返回暂歇菜单"} -- 98
} -- 98
____exports.TRI_GUIDE_KBM = {subtitle = "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 101
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 104
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 105
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 106
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 107
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 108
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 109
}, childRows = { -- 109
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 112
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 113
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 114
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 115
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 116
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 117
}} -- 117
____exports.TRI_GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 121
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 124
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 125
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 126
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 127
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 128
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"}, -- 129
	{"START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"} -- 130
}, childRows = { -- 130
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 133
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 134
	{"A 键", "跳跃攀上石阶与矮台"}, -- 135
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 136
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 137
	{"START / BACK", "暂歇 / 长按重试检查点"} -- 138
}} -- 138
____exports.TRI_GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 142
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 145
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 146
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 147
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 148
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 149
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 150
}, childRows = { -- 150
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 153
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 154
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 155
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 156
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 157
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"} -- 158
}} -- 158
function ____exports.triKeyTagFor(action, mode, layout) -- 162
	if mode == "gamepad" then -- 162
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 164
		local backBtn = layout == "nintendo" and "A" or "B" -- 165
		if action == "interact" then -- 165
			return "Y / RB" -- 166
		end -- 166
		if action == "jump" then -- 166
			return "A" -- 167
		end -- 167
		if action == "crouch" then -- 167
			return "B" -- 168
		end -- 168
		if action == "cover" then -- 168
			return "LT / LB" -- 169
		end -- 169
		if action == "fire" then -- 169
			return "RT / X" -- 170
		end -- 170
		if action == "aim" then -- 170
			return "RT / X" -- 171
		end -- 171
		if action == "pause" then -- 171
			return "START" -- 172
		end -- 172
		if action == "retry" then -- 172
			return "长按 BACK" -- 173
		end -- 173
		if action == "confirm" then -- 173
			return confirmBtn -- 174
		end -- 174
		if action == "back" then -- 174
			return backBtn -- 175
		end -- 175
		return "L3" -- 176
	end -- 176
	if mode == "touch" then -- 176
		if action == "interact" then -- 176
			return "点按" -- 179
		end -- 179
		if action == "jump" then -- 179
			return "跳/滚" -- 180
		end -- 180
		if action == "crouch" then -- 180
			return "蹲伏" -- 181
		end -- 181
		if action == "cover" then -- 181
			return "掩体" -- 182
		end -- 182
		if action == "fire" then -- 182
			return "开火" -- 183
		end -- 183
		if action == "aim" then -- 183
			return "拖投瓶" -- 184
		end -- 184
		if action == "pause" then -- 184
			return "暂歇" -- 185
		end -- 185
		if action == "retry" then -- 185
			return "重试" -- 186
		end -- 186
		if action == "confirm" then -- 186
			return "点选" -- 187
		end -- 187
		if action == "back" then -- 187
			return "返回" -- 188
		end -- 188
		return "穿梭" -- 189
	end -- 189
	if action == "interact" then -- 189
		return "E" -- 191
	end -- 191
	if action == "jump" then -- 191
		return "SPACE" -- 192
	end -- 192
	if action == "crouch" then -- 192
		return "C / CTRL" -- 193
	end -- 193
	if action == "cover" then -- 193
		return "SHIFT" -- 194
	end -- 194
	if action == "fire" then -- 194
		return "左键" -- 195
	end -- 195
	if action == "aim" then -- 195
		return "F / 左键" -- 196
	end -- 196
	if action == "pause" then -- 196
		return "ESC" -- 197
	end -- 197
	if action == "retry" then -- 197
		return "长按 R" -- 198
	end -- 198
	if action == "confirm" then -- 198
		return "ENTER" -- 199
	end -- 199
	if action == "back" then -- 199
		return "ESC" -- 200
	end -- 200
	return "T" -- 201
end -- 162
function ____exports.triAdaptWorldKeyTag(rawKeyTag, mode) -- 204
	if mode == "kbm" then -- 204
		if rawKeyTag == "按住 F" then -- 204
			return "按住 F / 左键" -- 206
		end -- 206
		if rawKeyTag == "松开 F" then -- 206
			return "松开 F / 左键" -- 207
		end -- 207
		if rawKeyTag == "按住 Ctrl" then -- 207
			return "C / CTRL" -- 208
		end -- 208
		return rawKeyTag -- 209
	end -- 209
	if mode == "gamepad" then -- 209
		if rawKeyTag == "E" then -- 209
			return "Y" -- 212
		end -- 212
		if rawKeyTag == "按住 E" then -- 212
			return "按住 Y" -- 213
		end -- 213
		if rawKeyTag == "松开再按住 E" then -- 213
			return "松开再按 Y" -- 214
		end -- 214
		if rawKeyTag == "按住 E + D" then -- 214
			return "按住 Y + 右" -- 215
		end -- 215
		if rawKeyTag == "E 握柄 + D" then -- 215
			return "Y 握柄 + 右" -- 216
		end -- 216
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 216
			return "RT / X" -- 217
		end -- 217
		if rawKeyTag == "按住 F" then -- 217
			return "按住 RT" -- 218
		end -- 218
		if rawKeyTag == "松开 F" then -- 218
			return "松开 RT" -- 219
		end -- 219
		if rawKeyTag == "按住 Ctrl" then -- 219
			return "按住 B" -- 220
		end -- 220
		if rawKeyTag == "按住 Shift" then -- 220
			return "按住 LT" -- 221
		end -- 221
		if rawKeyTag == "连线" then -- 221
			return "摇杆/触屏连线" -- 222
		end -- 222
		if rawKeyTag == "→" then -- 222
			return "右推摇杆" -- 223
		end -- 223
		return rawKeyTag -- 224
	end -- 224
	if rawKeyTag == "E" then -- 224
		return "轻触" -- 226
	end -- 226
	if rawKeyTag == "按住 E" then -- 226
		return "长按交互" -- 227
	end -- 227
	if rawKeyTag == "松开再按住 E" then -- 227
		return "松开再长按" -- 228
	end -- 228
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 228
		return "点推车+摇杆" -- 229
	end -- 229
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 229
		return "开火" -- 230
	end -- 230
	if rawKeyTag == "按住 F" then -- 230
		return "拖投瓶" -- 231
	end -- 231
	if rawKeyTag == "松开 F" then -- 231
		return "松手投" -- 232
	end -- 232
	if rawKeyTag == "按住 Ctrl" then -- 232
		return "点蹲伏" -- 233
	end -- 233
	if rawKeyTag == "按住 Shift" then -- 233
		return "点掩体" -- 234
	end -- 234
	if rawKeyTag == "连线" then -- 234
		return "一笔划连" -- 235
	end -- 235
	return rawKeyTag -- 236
end -- 204
function ____exports.triAdaptHintSentence(text, mode, layout) -- 239
	return adaptHintSentenceCommon(text, mode, layout) -- 240
end -- 239
function ____exports.triControlsGuideRows(tab) -- 243
	if tab == "gamepad" then -- 243
		return ____exports.TRI_GUIDE_GAMEPAD -- 244
	end -- 244
	if tab == "touch" then -- 244
		return ____exports.TRI_GUIDE_TOUCH -- 245
	end -- 245
	return ____exports.TRI_GUIDE_KBM -- 246
end -- 243
function ____exports.triSettingsHeaderSummary(activeMode, settings) -- 249
	local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 250
	return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 251
end -- 249
function ____exports.triSettingsValueText(rowId, settings, activeMode, hapticsOnLabel) -- 254
	if rowId == "modeLock" then -- 254
		return modeLockLabelOf(settings.modePref) -- 261
	end -- 261
	if rowId == "modeSelect" then -- 261
		return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 264
	end -- 264
	if rowId == "modePref" then -- 264
		return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 269
	end -- 269
	if rowId == "aimAssist" then -- 269
		return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 273
	end -- 273
	if rowId == "gpLayout" then -- 273
		return layoutLabelOf(settings.gamepadLayout) -- 274
	end -- 274
	if rowId == "crouchMode" then -- 274
		return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 275
	end -- 275
	if rowId == "deadzone" then -- 275
		return deadzoneLabelOf(settings.deadzoneLeft) -- 276
	end -- 276
	if rowId == "touchOpacity" then -- 276
		return opacityLabelOf(settings.touchOpacity) -- 277
	end -- 277
	if rowId == "touchScale" then -- 277
		return scaleLabelOf(settings.touchScale) -- 278
	end -- 278
	if rowId == "haptics" then -- 278
		return settings.haptics and hapticsOnLabel or "关" -- 279
	end -- 279
	if rowId == "aspectMode" then -- 279
		return aspectModeLabelOf(settings.aspectMode) -- 280
	end -- 280
	if rowId == "fullscreen" then -- 280
		return App.fullScreen and "全屏" or "窗口" -- 281
	end -- 281
	if rowId == "assistHints" then -- 281
		return settings.assistHints and "开" or "关" -- 282
	end -- 282
	return volumeSettingText(rowId, settings) -- 283
end -- 254
function ____exports.triApplySettingsDelta(rowId, delta, settings, input, vibrateOnHapticsToggle) -- 286
	if rowId == "back" then -- 286
		return "back" -- 293
	end -- 293
	if rowId == "fullscreen" then -- 293
		return "display" -- 294
	end -- 294
	local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 295
	local wrap = math.abs(delta) >= 2 -- 296
	if rowId == "modeLock" then -- 296
		input:toggleModeLock() -- 298
		return "control" -- 299
	end -- 299
	if rowId == "modeSelect" then -- 299
		input:cycleLockedMode(step) -- 302
		return "control" -- 303
	end -- 303
	if rowId == "modePref" then -- 303
		input:cycleModePref(step) -- 306
		return "control" -- 307
	end -- 307
	if rowId == "aimAssist" then -- 307
		settings.aimAssist = not settings.aimAssist -- 310
		saveControlSettings(settings) -- 311
		return "control" -- 312
	end -- 312
	if rowId == "gpLayout" then -- 312
		settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 315
		input.gamepadLayout = settings.gamepadLayout -- 316
		saveControlSettings(settings) -- 317
		return "control" -- 318
	end -- 318
	if rowId == "crouchMode" then -- 318
		settings.crouchToggle = not settings.crouchToggle -- 321
		saveControlSettings(settings) -- 322
		return "control" -- 323
	end -- 323
	local stepFn = wrap and nextStepValue or nextClampedStepValue -- 325
	if rowId == "deadzone" then -- 325
		settings.deadzoneLeft = stepFn(settings.deadzoneLeft, DEADZONE_STEPS, step) -- 327
		settings.deadzoneRight = math.max( -- 328
			0.08, -- 328
			math.floor((settings.deadzoneLeft - 0.04) * 100 + 0.5) / 100 -- 328
		) -- 328
		saveControlSettings(settings) -- 329
		return "control" -- 330
	end -- 330
	if rowId == "touchOpacity" then -- 330
		settings.touchOpacity = stepFn(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 333
		saveControlSettings(settings) -- 334
		return "control" -- 335
	end -- 335
	if rowId == "touchScale" then -- 335
		settings.touchScale = stepFn(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 338
		saveControlSettings(settings) -- 339
		return "control" -- 340
	end -- 340
	if rowId == "haptics" then -- 340
		settings.haptics = not settings.haptics -- 343
		saveControlSettings(settings) -- 344
		if vibrateOnHapticsToggle and settings.haptics then -- 344
			input:vibrate(0.018) -- 346
		end -- 346
		return "control" -- 348
	end -- 348
	if rowId == "aspectMode" then -- 348
		settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 351
		settings.aspectModeExplicit = true -- 352
		saveControlSettings(settings) -- 353
		return "viewport" -- 354
	end -- 354
	if rowId == "assistHints" then -- 354
		settings.assistHints = not settings.assistHints -- 357
		saveControlSettings(settings) -- 358
		return "assist" -- 359
	end -- 359
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 359
		return "audio" -- 361
	end -- 361
	return "none" -- 362
end -- 286
____exports.TriModeInputDriver = __TS__Class() -- 365
local TriModeInputDriver = ____exports.TriModeInputDriver -- 365
TriModeInputDriver.name = "TriModeInputDriver" -- 365
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 378
	self.kbm = __TS__New(KbmPoller) -- 368
	self.kbmAssist = __TS__New(KbmAssistState) -- 371
	self.lastEnemyTargets = {} -- 376
	self.settings = settings -- 379
	self.config = config -- 380
	self.defaultMode = config.defaultMode -- 381
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 382
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 386
end -- 378
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 389
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 390
	self.touchRouter:attach(parent) -- 394
	self.gamepadRouter:attach(parent) -- 395
	if self.touchControls == nil then -- 395
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 397
	end -- 397
end -- 389
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 401
	if self.settings.modePref == "touch" then -- 401
		return true -- 402
	end -- 402
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 402
		return false -- 403
	end -- 403
	return mode == "touch" -- 404
end -- 401
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 407
	if self.touchControls == nil then -- 407
		return -- 409
	end -- 409
	local activeMode = modeOverride or ctx.input.inputMode -- 411
	local pref = self.settings.modePref -- 412
	local modeLocked = pref ~= "auto" -- 413
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 414
	self.touchControls:syncContext({ -- 415
		viewport = ctx.viewport, -- 416
		mode = ctx.mode, -- 417
		screen = ctx.screen, -- 418
		play = ctx.play, -- 419
		run = ctx.run, -- 420
		cam = ctx.cam, -- 421
		router = self.touchRouter, -- 422
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 423
		activeInputMode = activeMode, -- 424
		modeLocked = modeLocked, -- 425
		inMenuScreen = inMenuScreen, -- 426
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 427
		allowMouseOnOverlay = false, -- 429
		showWebTopPills = self.config.showWebTopPills, -- 430
		canToggleFullscreen = self.config.canToggleFullscreen, -- 431
		assistHintsEnabled = ctx.assistHintsEnabled, -- 432
		isMuted = ctx.isMuted, -- 433
		isFullscreen = ctx.isFullscreen, -- 434
		storyTalentBoxes = ctx.storyTalentBoxes, -- 435
		escortDeathBoxes = ctx.escortDeathBoxes, -- 436
		ledgerOpen = ctx.ledgerOpen, -- 437
		ledgerBox = ctx.ledgerBox, -- 438
		talentToggleBox = ctx.talentToggleBox, -- 439
		hudPauseBox = ctx.hudPauseBox, -- 440
		tutorialQuick = ctx.tutorialQuick, -- 441
		jitTipClose = ctx.jitTipClose, -- 442
		reloadWheelLayout = ctx.reloadWheelLayout, -- 443
		craftSelectedIdx = ctx.craftSelectedIdx, -- 444
		enemyTargets = self.lastEnemyTargets, -- 445
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 446
	}) -- 446
end -- 407
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 450
	local vp = ctx.viewport -- 451
	local p = ctx.play -- 452
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 453
	local gameplayActive = isPlayMode -- 454
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 455
	if not ____temp_2 then -- 455
		local ____opt_0 = p.tutorialGuide -- 455
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 455
	end -- 455
	local modal = ____temp_2 or p:isStoryDialogActive() -- 455
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 458
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 459
	local talentOfferCount = #ctx.storyTalentBoxes -- 460
	local ____temp_3 -- 461
	if isPlayMode and p ~= nil then -- 461
		____temp_3 = isCutsceneBlockingPlay(p) -- 461
	else -- 461
		____temp_3 = false -- 461
	end -- 461
	local cutsceneBlocking = ____temp_3 -- 461
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 462
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 463
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 464
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 466
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 468
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 474
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 477
	self.lastSyncCtx = ctx -- 481
	self.lastEnemyTargets = enemyTargets -- 482
	self:syncTouchOverlay(ctx) -- 483
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 485
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 486
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 487
	local gpCtx = { -- 489
		stageW = vp.stageW, -- 490
		stageH = vp.stageH, -- 491
		uiScale = vp.uiScale, -- 492
		modal = modal, -- 493
		gameplayActive = gameplayActive, -- 494
		reloadActive = reloadActive, -- 495
		craftActive = craftActive, -- 496
		talentOfferCount = talentOfferCount, -- 497
		talentModalActive = p ~= nil and p.talentModalActive, -- 498
		childMode = p ~= nil and p.childMode, -- 499
		allowDepth = allowDepth, -- 500
		canShoot = canShoot, -- 501
		canBottleAim = canBottleAim, -- 502
		playerRolling = p ~= nil and p.player.rollT > 0, -- 503
		inLowArch = inLowArch, -- 504
		inTowerEnd = inTowerEnd, -- 505
		playerFacing = p ~= nil and p.player.facing or 1, -- 506
		playerScreenX = playerScreenX, -- 507
		playerScreenY = playerScreenY, -- 508
		enemyTargets = enemyTargets -- 509
	} -- 509
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 511
end -- 450
function TriModeInputDriver.prototype.renderOverlay(self) -- 514
	local ____opt_8 = self.touchControls -- 514
	if ____opt_8 ~= nil then -- 514
		____opt_8:render(self.touchRouter) -- 515
	end -- 515
end -- 514
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 518
	self.kbm:clearTransient() -- 519
	self.kbmAssist:reset(keepTouchToggles) -- 520
	self.touchRouter:releaseAll(keepTouchToggles) -- 521
	self.gamepadRouter:clearTransient() -- 522
end -- 518
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 525
	self.touchRouter:vibrate(seconds) -- 526
end -- 525
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 529
	if mode ~= "touch" then -- 529
		self.touchRouter:releaseAll(false) -- 532
	end -- 532
	if mode ~= "gamepad" then -- 532
		self.gamepadRouter:clearTransient() -- 535
	end -- 535
	if mode ~= "kbm" then -- 535
		self.kbm:clearTransient() -- 538
		self.kbmAssist:reset(false) -- 539
	end -- 539
	if self.lastSyncCtx ~= nil then -- 539
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 543
	end -- 543
end -- 529
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 547
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 548
end -- 547
function TriModeInputDriver.prototype.getKbmPoller(self) -- 551
	return self.kbm -- 552
end -- 551
function TriModeInputDriver.prototype.getTouchRouter(self) -- 555
	return self.touchRouter -- 556
end -- 555
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 559
	return self.gamepadRouter -- 560
end -- 559
function TriModeInputDriver.prototype.getTouchControls(self) -- 563
	return self.touchControls -- 564
end -- 563
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 567
	self.touchRouter:injectTouch( -- 568
		phase, -- 568
		id, -- 568
		x, -- 568
		y, -- 568
		fromMouse == true -- 568
	) -- 568
end -- 567
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 571
	if button == nil then -- 571
		button = 1 -- 571
	end -- 571
	self.kbm:injectMouseEvent(phase, x, y, button) -- 572
end -- 571
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 575
	self.gamepadRouter:setSimulatedState(state) -- 576
end -- 575
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 579
	if dt == nil then -- 579
		dt = 1 / 60 -- 579
	end -- 579
	local safeDt = math.min( -- 580
		0.05, -- 580
		math.max(0.001, dt) -- 580
	) -- 580
	input.gamepadLayout = self.settings.gamepadLayout -- 581
	local touch = self.touchRouter:consumeSnapshot() -- 583
	local gp = self.gamepadRouter:consumeSnapshot() -- 584
	local ____self_12 = self.kbm -- 584
	local ____self_12_sample_13 = ____self_12.sample -- 584
	local ____opt_10 = self.lastSyncCtx -- 584
	local kbm = ____self_12_sample_13( -- 585
		____self_12, -- 585
		____opt_10 and ____opt_10.viewport or input:getStageViewport(), -- 585
		safeDt -- 585
	) -- 585
	if kbm.kbPressed or kbm.mouseClicked then -- 585
		input.kbmActivitySeq = input.kbmActivitySeq + 1 -- 589
	end -- 589
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 589
		input.userInteracted = true -- 592
	end -- 592
	local arb = arbitrateInputMode({ -- 596
		modePref = self.settings.modePref, -- 597
		currentMode = input.inputMode, -- 598
		supportedModes = TRI_SUPPORTED_MODES, -- 599
		kbmActionSeq = kbm.kbmActionSeq, -- 600
		kbmMotionSeq = kbm.kbmMotionSeq, -- 601
		touchActionSeq = touch.touchActionSeq, -- 602
		gamepadActionSeq = gp.gamepadActionSeq, -- 603
		gamepadMotionSeq = gp.gamepadMotionSeq -- 604
	}) -- 604
	if arb.switched then -- 604
		input:setInputMode(arb.nextMode) -- 607
	end -- 607
	local activeMode = input.inputMode -- 610
	local ____temp_14 -- 611
	if activeMode == "kbm" then -- 611
		____temp_14 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 612
	else -- 612
		____temp_14 = false -- 613
	end -- 613
	local kbmCrouchHeld = ____temp_14 -- 611
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 614
	if activeMode == "kbm" then -- 614
		input.moveX = kbm.moveX -- 619
		input.moveY = kbm.moveY -- 620
	elseif activeMode == "gamepad" then -- 620
		input.moveX = gp.moveX -- 622
		input.moveY = gp.moveY -- 623
	else -- 623
		input.moveX = touch.moveX -- 625
		input.moveY = touch.moveY -- 626
	end -- 626
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 629
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 630
	input:applyKeyHeld( -- 634
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 635
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 636
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 637
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 638
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 639
		rawFireHeld, -- 640
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 641
		activeMode == "kbm" and kbm.pause, -- 642
		false, -- 643
		activeMode == "kbm" and kbm.toggleView, -- 644
		activeMode == "kbm" and kbm.tab -- 645
	) -- 645
	input:resetFrameSignals() -- 648
	if activeMode == "kbm" then -- 648
		input.uiWheelY = kbm.mouseWheelY -- 652
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 653
		input.retryTapPressed = kbm.retryTapPressed -- 654
		if kbm.pausePressed then -- 654
			input.pause.pressed = true -- 655
		end -- 655
		if kbmRetry.triggered then -- 655
			input.retry.pressed = true -- 656
		end -- 656
		if kbm.mouseClicked then -- 656
			input.splashSkipPressed = true -- 657
		end -- 657
		input.navUp = kbm.navUp -- 659
		input.navDown = kbm.navDown -- 660
		input.navLeft = kbm.navLeft -- 661
		input.navRight = kbm.navRight -- 662
		input.navConfirm = kbm.navConfirm -- 663
		input.craftConfirm = kbm.uiConfirmWithE -- 664
		input.craftCancel = kbm.uiBackSpace -- 665
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 666
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 667
		if kCol ~= 0 or kRow ~= 0 then -- 667
			input.reloadDirCol = kCol -- 669
			input.reloadDirRow = kRow -- 670
			input.reloadStepEdge = true -- 671
			input.reloadAutoStep = false -- 672
		end -- 672
		input.reloadConfirm = kbm.uiConfirmWithE -- 674
		input.reloadReset = kbm.uiBackSpace -- 675
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 675
			input.bottleCanceled = true -- 677
		end -- 677
		input:applyPickRoom(kbm.pick) -- 679
	else -- 679
		input:applyPickRoom(0) -- 681
	end -- 681
	if activeMode == "gamepad" then -- 681
		if gp.jumpPressed then -- 681
			input.jump.pressed = true -- 686
		end -- 686
		if gp.crouchPressed then -- 686
			input.crouch.pressed = true -- 687
		end -- 687
		if gp.interactPressed then -- 687
			input.interact.pressed = true -- 688
		end -- 688
		if gp.aimPressed then -- 688
			input.aim.pressed = true -- 689
		end -- 689
		if gp.firePressed then -- 689
			input.fire.pressed = true -- 690
		end -- 690
		if gp.flarePressed then -- 690
			input.flare.pressed = true -- 691
		end -- 691
		if gp.pausePressed then -- 691
			input.pause.pressed = true -- 692
		end -- 692
		if gp.retryPressed then -- 692
			input.retry.pressed = true -- 693
		end -- 693
		if gp.artifactPressed then -- 693
			input.artifactTogglePressed = true -- 694
		end -- 694
		if gp.anyActionEdge then -- 694
			input.splashSkipPressed = true -- 695
		end -- 695
		if gp.bottleCanceled then -- 695
			input.bottleCanceled = true -- 697
			input.aim.held = false -- 698
			input.aim.pressed = false -- 699
			input.aim.released = false -- 700
		end -- 700
		if gp.navUp then -- 700
			input.navUp = true -- 702
		end -- 702
		if gp.navDown then -- 702
			input.navDown = true -- 703
		end -- 703
		if gp.navLeft then -- 703
			input.navLeft = true -- 704
		end -- 704
		if gp.navRight then -- 704
			input.navRight = true -- 705
		end -- 705
		if gp.navConfirm then -- 705
			input.navConfirm = true -- 707
			input.craftConfirm = true -- 708
		end -- 708
		if gp.navBack then -- 708
			input.navBack = true -- 711
			input.craftCancel = true -- 712
		end -- 712
		input.navPrevTab = gp.navPrevTab -- 714
		input.navNextTab = gp.navNextTab -- 715
		if gp.reloadStepEdge then -- 715
			input.reloadDirCol = gp.reloadDirCol -- 717
			input.reloadDirRow = gp.reloadDirRow -- 718
			input.reloadStepEdge = true -- 719
			input.reloadAutoStep = gp.reloadAutoStep -- 720
		end -- 720
		if gp.reloadConfirm then -- 720
			input.reloadConfirm = true -- 722
		end -- 722
		if gp.reloadReset then -- 722
			input.reloadReset = true -- 723
		end -- 723
		input.talentDelta = gp.talentDelta -- 724
		input.talentConfirm = gp.talentConfirm -- 725
		input.talentToggle = gp.talentToggle -- 726
	end -- 726
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 729
	if activeMode == "touch" then -- 729
		if touch.jumpPressed then -- 729
			input.jump.pressed = true -- 736
		end -- 736
		if touch.interactPressed then -- 736
			input.interact.pressed = true -- 737
		end -- 737
		if touch.firePressed then -- 737
			input.fire.pressed = true -- 738
		end -- 738
		if touch.flarePressed then -- 738
			input.flare.pressed = true -- 739
		end -- 739
		if touch.pausePressed then -- 739
			input.pause.pressed = true -- 740
		end -- 740
		if touch.retryPressed then -- 740
			input.retry.pressed = true -- 741
		end -- 741
		if touch.artifactPressed then -- 741
			input.artifactTogglePressed = true -- 742
		end -- 742
		if touch.mutePressed then -- 742
			input.muteTogglePressed = true -- 743
		end -- 743
		if touch.fullscreenPressed then -- 743
			input.fullscreenTogglePressed = true -- 744
		end -- 744
		if touch.anyTapBegan then -- 744
			input.splashSkipPressed = true -- 745
		end -- 745
		if touch.zoneTap ~= "" then -- 745
			input.touchZoneTap = touch.zoneTap -- 746
		end -- 746
		if touch.navUp then -- 746
			input.navUp = true -- 747
		end -- 747
		if touch.navDown then -- 747
			input.navDown = true -- 748
		end -- 748
		if touch.navLeft then -- 748
			input.navLeft = true -- 749
		end -- 749
		if touch.navRight then -- 749
			input.navRight = true -- 750
		end -- 750
		if touch.navConfirm then -- 750
			input.navConfirm = true -- 752
			input.craftConfirm = true -- 753
		end -- 753
		if touch.navBack then -- 753
			input.navBack = true -- 756
			input.craftCancel = true -- 757
		end -- 757
		if touch.bottleCanceled then -- 757
			input.bottleCanceled = true -- 760
			input.aim.held = false -- 761
			input.aim.pressed = false -- 762
			input.aim.released = false -- 763
		end -- 763
	end -- 763
	input.frameInteractPressed = input.interact.pressed -- 767
	local modeLocked = self.settings.modePref ~= "auto" -- 769
	local syncCtx = self.lastSyncCtx -- 770
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 771
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 772
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 773
	if modeLocked and inActivePlay then -- 773
		if activeMode ~= "touch" and touch.emergencyPausePressed then -- 773
			input.pause.pressed = true -- 778
		end -- 778
		local uiScale = math.max( -- 780
			0.25, -- 780
			input:getStageViewport().uiScale -- 780
		) -- 780
		local ____temp_15 -- 781
		if syncCtx ~= nil then -- 781
			____temp_15 = syncCtx.hudPauseBox -- 781
		else -- 781
			____temp_15 = nil -- 781
		end -- 781
		local pauseBox = ____temp_15 -- 781
		local mouseHitHudPause = kbm.mouseLeftPressed and kbm.mouseInsideStage and pauseBox ~= nil and pauseBox.width > 0 and pauseBox:containsPoint(Vec2(kbm.mouseStageX / uiScale, kbm.mouseStageY / uiScale)) -- 782
		if activeMode == "gamepad" and mouseHitHudPause then -- 782
			input.pause.pressed = true -- 786
		elseif activeMode == "touch" and kbm.mouseLeftPressed and (self.touchRouter:hitsPauseButton(kbm.mouseViewX, kbm.mouseViewY) or mouseHitHudPause) then -- 786
			input.pause.pressed = true -- 789
		end -- 789
	end -- 789
	if modeLocked and inSettingsScreen then -- 789
		if activeMode ~= "kbm" then -- 789
			if kbm.navUp then -- 789
				input.navUp = true -- 796
			end -- 796
			if kbm.navDown then -- 796
				input.navDown = true -- 797
			end -- 797
			if kbm.navLeft then -- 797
				input.navLeft = true -- 798
			end -- 798
			if kbm.navRight then -- 798
				input.navRight = true -- 799
			end -- 799
			if kbm.navConfirm then -- 799
				input.navConfirm = true -- 800
			end -- 800
			if kbm.pausePressed then -- 800
				input.navBack = true -- 801
			end -- 801
		end -- 801
		if activeMode ~= "gamepad" then -- 801
			if gp.dpadUp then -- 801
				input.navUp = true -- 804
			end -- 804
			if gp.dpadDown then -- 804
				input.navDown = true -- 805
			end -- 805
			if gp.dpadLeft then -- 805
				input.navLeft = true -- 806
			end -- 806
			if gp.dpadRight then -- 806
				input.navRight = true -- 807
			end -- 807
			if gp.navConfirm then -- 807
				input.navConfirm = true -- 808
			end -- 808
			if gp.navBack then -- 808
				input.navBack = true -- 809
			end -- 809
		end -- 809
	end -- 809
	local allowMenuPointerEscape = modeLocked and inMenuScreen -- 814
	if activeMode == "touch" then -- 814
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 814
			input.uiX = touch.uiX -- 818
			input.uiY = touch.uiY -- 819
			input.uiDx = touch.uiDx -- 820
			input.uiDy = touch.uiDy -- 821
			input.uiInside = touch.uiInside -- 822
			input.uiHeld = touch.uiHeld -- 823
			input.uiPressed = touch.uiPressed -- 824
			input.uiReleased = touch.uiReleased -- 825
			input.uiRightPressed = false -- 826
			if touch.uiHeld or touch.uiPressed then -- 826
				input.mdx = touch.uiDx -- 828
				input.mdy = touch.uiDy -- 829
				input.mx = touch.uiX -- 830
				input.my = touch.uiY -- 831
				input.inside = true -- 832
			elseif touch.hasAim then -- 832
				input.mdx = touch.aimX - input.mx -- 834
				input.mdy = touch.aimY - input.my -- 835
				input.mx = touch.aimX -- 836
				input.my = touch.aimY -- 837
				input.inside = true -- 838
			else -- 838
				input.mdx = 0 -- 840
				input.mdy = 0 -- 841
				input.inside = touch.uiInside -- 842
			end -- 842
			return -- 844
		end -- 844
		if touch.hasAim then -- 844
			input.mdx = touch.aimX - input.mx -- 847
			input.mdy = touch.aimY - input.my -- 848
			input.mx = touch.aimX -- 849
			input.my = touch.aimY -- 850
			input.inside = true -- 851
		else -- 851
			input.mdx = 0 -- 853
			input.mdy = 0 -- 854
			input.inside = false -- 855
		end -- 855
		if allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 855
			input.uiDx = kbm.mouseStageX - input.uiX -- 859
			input.uiDy = kbm.mouseStageY - input.uiY -- 860
			input.uiX = kbm.mouseStageX -- 861
			input.uiY = kbm.mouseStageY -- 862
			input.uiInside = true -- 863
			input.uiHeld = kbm.mouseLeft -- 864
			input.uiPressed = kbm.mouseLeftPressed -- 865
			input.uiReleased = kbm.mouseLeftReleased -- 866
			input.uiRightPressed = kbm.mouseRightPressed -- 867
		else -- 867
			input.uiDx = 0 -- 869
			input.uiDy = 0 -- 870
			input.uiInside = false -- 871
			input.uiHeld = false -- 872
			input.uiPressed = false -- 873
			input.uiReleased = false -- 874
			input.uiRightPressed = false -- 875
		end -- 875
		return -- 877
	end -- 877
	if activeMode == "gamepad" then -- 877
		if gp.hasAim then -- 877
			input.mdx = gp.aimX - input.mx -- 882
			input.mdy = gp.aimY - input.my -- 883
			input.mx = gp.aimX -- 884
			input.my = gp.aimY -- 885
			input.inside = true -- 886
		else -- 886
			input.mdx = 0 -- 888
			input.mdy = 0 -- 889
			input.inside = false -- 890
		end -- 890
		if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 890
			input.uiX = touch.uiX -- 893
			input.uiY = touch.uiY -- 894
			input.uiDx = touch.uiDx -- 895
			input.uiDy = touch.uiDy -- 896
			input.uiInside = touch.uiInside -- 897
			input.uiHeld = touch.uiHeld -- 898
			input.uiPressed = touch.uiPressed -- 899
			input.uiReleased = touch.uiReleased -- 900
			input.uiRightPressed = false -- 901
		elseif allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 901
			input.uiDx = kbm.mouseStageX - input.uiX -- 904
			input.uiDy = kbm.mouseStageY - input.uiY -- 905
			input.uiX = kbm.mouseStageX -- 906
			input.uiY = kbm.mouseStageY -- 907
			input.uiInside = true -- 908
			input.uiHeld = kbm.mouseLeft -- 909
			input.uiPressed = kbm.mouseLeftPressed -- 910
			input.uiReleased = kbm.mouseLeftReleased -- 911
			input.uiRightPressed = kbm.mouseRightPressed -- 912
		else -- 912
			input.uiX = input.mx -- 914
			input.uiY = input.my -- 915
			input.uiDx = 0 -- 916
			input.uiDy = 0 -- 917
			input.uiInside = false -- 918
			input.uiHeld = false -- 919
			input.uiPressed = false -- 920
			input.uiReleased = false -- 921
			input.uiRightPressed = false -- 922
		end -- 922
		return -- 924
	end -- 924
	input.mdx = kbm.mouseStageX - input.mx -- 928
	input.mdy = kbm.mouseStageY - input.my -- 929
	input.mx = kbm.mouseStageX -- 930
	input.my = kbm.mouseStageY -- 931
	input.inside = kbm.mouseInsideStage -- 932
	if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 932
		input.uiX = touch.uiX -- 935
		input.uiY = touch.uiY -- 936
		input.uiDx = touch.uiDx -- 937
		input.uiDy = touch.uiDy -- 938
		input.uiInside = touch.uiInside -- 939
		input.uiHeld = touch.uiHeld -- 940
		input.uiPressed = touch.uiPressed -- 941
		input.uiReleased = touch.uiReleased -- 942
		input.uiRightPressed = false -- 943
		return -- 944
	end -- 944
	input.uiX = kbm.mouseStageX -- 947
	input.uiY = kbm.mouseStageY -- 948
	input.uiDx = input.mdx -- 949
	input.uiDy = input.mdy -- 950
	input.uiInside = kbm.mouseInsideStage -- 951
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 952
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 953
	input.uiReleased = kbm.mouseLeftReleased -- 954
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 955
end -- 579
return ____exports -- 579