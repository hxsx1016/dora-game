-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local App = ____Dora.App -- 13
local ____aim_assist = require("Script.watch.input.aim_assist") -- 14
local collectAimTargets = ____aim_assist.collectAimTargets -- 14
local projectMuzzle = ____aim_assist.projectMuzzle -- 14
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 15
local GamepadRouter = ____gamepad_core.GamepadRouter -- 15
local ____touch_core = require("Script.watch.input.touch_core") -- 16
local TouchRouter = ____touch_core.TouchRouter -- 16
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 17
local TouchControls = ____touch_hud_landscape.TouchControls -- 17
local ____touch_hud_portrait = require("Script.watch.input.touch_hud_portrait") -- 18
local PORTRAIT_TOUCH_DELEGATE = ____touch_hud_portrait.PORTRAIT_TOUCH_DELEGATE -- 18
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 19
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 19
local ____platform_mobile = require("Script.watch.platform_mobile") -- 20
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 20
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 20
local ____controls_config = require("Script.watch.controls_config") -- 21
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 22
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 23
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 24
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 25
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 26
local layoutLabelOf = ____controls_config.layoutLabelOf -- 27
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 28
local nextStepValue = ____controls_config.nextStepValue -- 29
local opacityLabelOf = ____controls_config.opacityLabelOf -- 30
local saveControlSettings = ____controls_config.saveControlSettings -- 31
local scaleLabelOf = ____controls_config.scaleLabelOf -- 32
local volumeSettingText = ____controls_config.volumeSettingText -- 33
local ____target_types = require("Script.watch.target_types") -- 36
local getReleaseConfig = ____target_types.getReleaseConfig -- 51
local ANDROID_MODE_PREFS = {"auto", "touch", "gamepad"} -- 54
local ANDROID_SETTINGS_ROWS = { -- 56
	{id = "modePref", title = "操作模式"}, -- 57
	{id = "aimAssist", title = "瞄准磁吸"}, -- 58
	{id = "gpLayout", title = "手柄确认键"}, -- 59
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 60
	{id = "touchOpacity", title = "触控按键透度"}, -- 61
	{id = "touchScale", title = "触控按键大小"}, -- 62
	{id = "haptics", title = "触觉震动反馈"}, -- 63
	{id = "masterVol", title = "主音量"}, -- 64
	{id = "bgmVol", title = "音乐音量"}, -- 65
	{id = "sfxVol", title = "音效与环境"}, -- 66
	{id = "voiceVol", title = "人声音量"}, -- 67
	{id = "aspectMode", title = "画面比例"}, -- 68
	{id = "assistHints", title = "按键辅助"}, -- 69
	{id = "back", title = "返回暂歇菜单"} -- 70
} -- 70
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 73
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 76
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 77
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 78
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 79
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 80
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 81
}, childRows = { -- 81
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 84
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 85
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 86
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 87
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 88
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，竖屏自动展掌机台"} -- 89
}} -- 89
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 全平台通用", soldierRows = { -- 93
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 96
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 97
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 98
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 99
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 100
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 101
}, childRows = { -- 101
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 104
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 105
	{"A 键", "跳跃攀上石阶与矮台"}, -- 106
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 107
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 108
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 109
}} -- 109
local function isStandaloneApk() -- 113
	local cfg = getReleaseConfig() -- 114
	return cfg ~= nil and cfg.platform == "Android" -- 115
end -- 113
local function keyTagAndroid(action, mode, layout) -- 118
	if mode == "gamepad" then -- 118
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 120
		local backBtn = layout == "nintendo" and "A" or "B" -- 121
		if action == "interact" then -- 121
			return "Y / RB" -- 122
		end -- 122
		if action == "jump" then -- 122
			return "A" -- 123
		end -- 123
		if action == "crouch" then -- 123
			return "B" -- 124
		end -- 124
		if action == "cover" then -- 124
			return "LT / LB" -- 125
		end -- 125
		if action == "fire" then -- 125
			return "RT / X" -- 126
		end -- 126
		if action == "aim" then -- 126
			return "RT / X" -- 127
		end -- 127
		if action == "pause" then -- 127
			return "START" -- 128
		end -- 128
		if action == "retry" then -- 128
			return "长按 BACK" -- 129
		end -- 129
		if action == "confirm" then -- 129
			return confirmBtn -- 130
		end -- 130
		if action == "back" then -- 130
			return backBtn -- 131
		end -- 131
		return "L3" -- 132
	end -- 132
	if action == "interact" then -- 132
		return "点按" -- 134
	end -- 134
	if action == "jump" then -- 134
		return "跳/滚" -- 135
	end -- 135
	if action == "crouch" then -- 135
		return "蹲伏" -- 136
	end -- 136
	if action == "cover" then -- 136
		return "掩体" -- 137
	end -- 137
	if action == "fire" then -- 137
		return "开火" -- 138
	end -- 138
	if action == "aim" then -- 138
		return "拖投瓶" -- 139
	end -- 139
	if action == "pause" then -- 139
		return "暂歇" -- 140
	end -- 140
	if action == "retry" then -- 140
		return "重试" -- 141
	end -- 141
	if action == "confirm" then -- 141
		return "点选" -- 142
	end -- 142
	if action == "back" then -- 142
		return "返回" -- 143
	end -- 143
	return "穿梭" -- 144
end -- 118
local function adaptWorldKeyTagAndroid(rawKeyTag, mode) -- 147
	if mode == "gamepad" then -- 147
		if rawKeyTag == "E" then -- 147
			return "Y" -- 149
		end -- 149
		if rawKeyTag == "按住 E" then -- 149
			return "按住 Y" -- 150
		end -- 150
		if rawKeyTag == "松开再按住 E" then -- 150
			return "松开再按 Y" -- 151
		end -- 151
		if rawKeyTag == "按住 E + D" then -- 151
			return "按住 Y + 右" -- 152
		end -- 152
		if rawKeyTag == "E 握柄 + D" then -- 152
			return "Y 握柄 + 右" -- 153
		end -- 153
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 153
			return "RT / X" -- 154
		end -- 154
		if rawKeyTag == "按住 F" then -- 154
			return "按住 RT" -- 155
		end -- 155
		if rawKeyTag == "松开 F" then -- 155
			return "松开 RT" -- 156
		end -- 156
		if rawKeyTag == "按住 Ctrl" then -- 156
			return "按住 B" -- 157
		end -- 157
		if rawKeyTag == "按住 Shift" then -- 157
			return "按住 LT" -- 158
		end -- 158
		if rawKeyTag == "连线" then -- 158
			return "摇杆/触屏连线" -- 159
		end -- 159
		if rawKeyTag == "→" then -- 159
			return "右推摇杆" -- 160
		end -- 160
		return rawKeyTag -- 161
	end -- 161
	if rawKeyTag == "E" then -- 161
		return "轻触" -- 163
	end -- 163
	if rawKeyTag == "按住 E" then -- 163
		return "长按交互" -- 164
	end -- 164
	if rawKeyTag == "松开再按住 E" then -- 164
		return "松开再长按" -- 165
	end -- 165
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 165
		return "点推车+摇杆" -- 166
	end -- 166
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 166
		return "开火" -- 167
	end -- 167
	if rawKeyTag == "按住 F" then -- 167
		return "拖投瓶" -- 168
	end -- 168
	if rawKeyTag == "松开 F" then -- 168
		return "松手投" -- 169
	end -- 169
	if rawKeyTag == "按住 Ctrl" then -- 169
		return "点蹲伏" -- 170
	end -- 170
	if rawKeyTag == "按住 Shift" then -- 170
		return "点掩体" -- 171
	end -- 171
	if rawKeyTag == "连线" then -- 171
		return "一笔划连" -- 172
	end -- 172
	return rawKeyTag -- 173
end -- 147
local function adaptHintSentenceAndroid(text, mode, layout) -- 176
	if text == "" then -- 176
		return text -- 177
	end -- 177
	if mode == "gamepad" then -- 177
		local backBtn = layout == "nintendo" and "A" or "B" -- 179
		return table.concat( -- 180
			__TS__StringSplit( -- 180
				table.concat( -- 180
					__TS__StringSplit( -- 180
						table.concat( -- 180
							__TS__StringSplit( -- 180
								table.concat( -- 180
									__TS__StringSplit( -- 180
										table.concat( -- 180
											__TS__StringSplit( -- 180
												table.concat( -- 180
													__TS__StringSplit( -- 180
														table.concat( -- 180
															__TS__StringSplit( -- 180
																table.concat( -- 180
																	__TS__StringSplit( -- 180
																		table.concat( -- 180
																			__TS__StringSplit( -- 180
																				table.concat( -- 180
																					__TS__StringSplit( -- 180
																						table.concat( -- 180
																							__TS__StringSplit( -- 180
																								table.concat( -- 180
																									__TS__StringSplit( -- 180
																										table.concat( -- 180
																											__TS__StringSplit( -- 180
																												table.concat( -- 180
																													__TS__StringSplit( -- 180
																														table.concat( -- 180
																															__TS__StringSplit( -- 180
																																table.concat( -- 180
																																	__TS__StringSplit( -- 180
																																		table.concat( -- 180
																																			__TS__StringSplit( -- 180
																																				table.concat( -- 180
																																					__TS__StringSplit( -- 180
																																						table.concat( -- 180
																																							__TS__StringSplit( -- 180
																																								table.concat( -- 180
																																									__TS__StringSplit( -- 180
																																										table.concat( -- 180
																																											__TS__StringSplit(text, "[SHIFT]"), -- 180
																																											"[LT/LB]" -- 181
																																										), -- 181
																																										"[CTRL]" -- 182
																																									), -- 182
																																									"[B]" -- 182
																																								), -- 182
																																								"[E]+[D]" -- 183
																																							), -- 183
																																							"[Y]+右推" -- 183
																																						), -- 183
																																						"[E]" -- 184
																																					), -- 184
																																					"[Y]" -- 184
																																				), -- 184
																																				"[F]" -- 185
																																			), -- 185
																																			"[RT/X]" -- 185
																																		), -- 185
																																		"[SPACE]" -- 186
																																	), -- 186
																																	"[A]" -- 186
																																), -- 186
																																"[W/S]" -- 187
																															), -- 187
																															"左摇杆上下" -- 187
																														), -- 187
																														"[A/D]" -- 188
																													), -- 188
																													"左摇杆左右" -- 188
																												), -- 188
																												"[W]" -- 189
																											), -- 189
																											"左摇杆向上" -- 189
																										), -- 189
																										"[S]" -- 190
																									), -- 190
																									"左摇杆向下" -- 190
																								), -- 190
																								"[ESC]" -- 191
																							), -- 191
																							"[START]" -- 191
																						), -- 191
																						"[R]" -- 192
																					), -- 192
																					"长按 [BACK]" -- 192
																				), -- 192
																				"鼠标瞄准，左键发射火铳" -- 193
																			), -- 193
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 193
																		), -- 193
																		"左键先手击倒" -- 194
																	), -- 194
																	"按 [RT/X] 先手击倒" -- 194
																), -- 194
																"左键发射火铳" -- 195
															), -- 195
															"按 [RT/X] 发射火铳" -- 195
														), -- 195
														"左键发铳" -- 196
													), -- 196
													"按 [RT/X] 发铳" -- 196
												), -- 196
												"按 E 再次启程" -- 197
											), -- 197
											"按 Y 再次启程" -- 197
										), -- 197
										"按住 E" -- 198
									), -- 198
									"按住 Y" -- 198
								), -- 198
								"方向键" -- 199
							), -- 199
							"左摇杆" -- 199
						), -- 199
						"Esc 暂歇" -- 200
					), -- 200
					"START 暂歇" -- 200
				), -- 200
				"返回" -- 201
			), -- 201
			("按 " .. backBtn) .. " 返回" or "," -- 201
		) -- 201
	end -- 201
	return table.concat( -- 203
		__TS__StringSplit( -- 203
			table.concat( -- 203
				__TS__StringSplit( -- 203
					table.concat( -- 203
						__TS__StringSplit( -- 203
							table.concat( -- 203
								__TS__StringSplit( -- 203
									table.concat( -- 203
										__TS__StringSplit( -- 203
											table.concat( -- 203
												__TS__StringSplit( -- 203
													table.concat( -- 203
														__TS__StringSplit( -- 203
															table.concat( -- 203
																__TS__StringSplit( -- 203
																	table.concat( -- 203
																		__TS__StringSplit( -- 203
																			table.concat( -- 203
																				__TS__StringSplit( -- 203
																					table.concat( -- 203
																						__TS__StringSplit( -- 203
																							table.concat( -- 203
																								__TS__StringSplit( -- 203
																									table.concat( -- 203
																										__TS__StringSplit( -- 203
																											table.concat( -- 203
																												__TS__StringSplit( -- 203
																													table.concat( -- 203
																														__TS__StringSplit( -- 203
																															table.concat( -- 203
																																__TS__StringSplit( -- 203
																																	table.concat( -- 203
																																		__TS__StringSplit( -- 203
																																			table.concat( -- 203
																																				__TS__StringSplit( -- 203
																																					table.concat( -- 203
																																						__TS__StringSplit( -- 203
																																							table.concat( -- 203
																																								__TS__StringSplit( -- 203
																																									table.concat( -- 203
																																										__TS__StringSplit( -- 203
																																											table.concat( -- 203
																																												__TS__StringSplit( -- 203
																																													table.concat( -- 203
																																														__TS__StringSplit( -- 203
																																															table.concat( -- 203
																																																__TS__StringSplit( -- 203
																																																	table.concat( -- 203
																																																		__TS__StringSplit( -- 203
																																																			table.concat( -- 203
																																																				__TS__StringSplit( -- 203
																																																					table.concat( -- 203
																																																						__TS__StringSplit( -- 203
																																																							table.concat( -- 203
																																																								__TS__StringSplit( -- 203
																																																									table.concat( -- 203
																																																										__TS__StringSplit( -- 203
																																																											table.concat( -- 203
																																																												__TS__StringSplit( -- 203
																																																													table.concat( -- 203
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 203
																																																														"点按推/拉车并推摇杆" -- 204
																																																													), -- 204
																																																													"[E]+[D]" -- 205
																																																												), -- 205
																																																												"推/拉车并推摇杆" -- 205
																																																											), -- 205
																																																											"速按 [CTRL]" -- 206
																																																										), -- 206
																																																										"点按「蹲伏」" -- 206
																																																									), -- 206
																																																									"按住 [CTRL]" -- 207
																																																								), -- 207
																																																								"点按「蹲伏」" -- 207
																																																							), -- 207
																																																							"按 [CTRL]" -- 208
																																																						), -- 208
																																																						"点按「蹲伏」" -- 208
																																																					), -- 208
																																																					"[CTRL]" -- 209
																																																				), -- 209
																																																				"「蹲伏」" -- 209
																																																			), -- 209
																																																			"按住 [SHIFT]" -- 210
																																																		), -- 210
																																																		"点按「轻步/掩体」" -- 210
																																																	), -- 210
																																																	"[SHIFT]" -- 211
																																																), -- 211
																																																"「轻步/掩体」" -- 211
																																															), -- 211
																																															"按住 [F]" -- 212
																																														), -- 212
																																														"按住「投瓶」拖拽" -- 212
																																													), -- 212
																																													"[F]" -- 213
																																												), -- 213
																																												"「投瓶」" -- 213
																																											), -- 213
																																											"按住 E" -- 214
																																										), -- 214
																																										"长按「交互」" -- 214
																																									), -- 214
																																									"按 [E]" -- 215
																																								), -- 215
																																								"点按「交互」" -- 215
																																							), -- 215
																																							"[E]" -- 216
																																						), -- 216
																																						"「交互」" -- 216
																																					), -- 216
																																					"方向键" -- 217
																																				), -- 217
																																				"左下摇杆" -- 217
																																			), -- 217
																																			"按 [ESC]" -- 218
																																		), -- 218
																																		"轻触右上「暂歇」" -- 218
																																	), -- 218
																																	"[ESC]" -- 219
																																), -- 219
																																"右上「暂歇」" -- 219
																															), -- 219
																															"按 [SPACE]" -- 220
																														), -- 220
																														"点按「翻滚/跳跃」" -- 220
																													), -- 220
																													"[SPACE]" -- 221
																												), -- 221
																												"「翻滚/跳跃」" -- 221
																											), -- 221
																											"按 [R]" -- 222
																										), -- 222
																										"在暂歇菜单重试" -- 222
																									), -- 222
																									"[A/D]" -- 223
																								), -- 223
																								"左下摇杆" -- 223
																							), -- 223
																							"[W/S]" -- 224
																						), -- 224
																						"摇杆上下" -- 224
																					), -- 224
																					"[W]" -- 225
																				), -- 225
																				"摇杆向上" -- 225
																			), -- 225
																			"[S]" -- 226
																		), -- 226
																		"摇杆向下" -- 226
																	), -- 226
																	"鼠标瞄准，左键发射火铳" -- 227
																), -- 227
																"点屏或拖「开火」发射火铳" -- 227
															), -- 227
															"左键先手击倒" -- 228
														), -- 228
														"点屏或「开火」先手击倒" -- 228
													), -- 228
													"左键发射火铳" -- 229
												), -- 229
												"点屏或「开火」发射火铳" -- 229
											), -- 229
											"左键发铳" -- 230
										), -- 230
										"点屏或「开火」发铳" -- 230
									), -- 230
									"左键" -- 231
								), -- 231
								"点屏或「开火」" -- 231
							), -- 231
							"鼠标" -- 232
						), -- 232
						"触屏" -- 232
					), -- 232
					"按 E 再次启程" -- 233
				), -- 233
				"轻触屏幕再次启程" -- 233
			), -- 233
			"Esc 暂歇" -- 234
		), -- 234
		"轻触右上暂歇" -- 234
	) -- 234
end -- 176
local AndroidInputDriver = __TS__Class() -- 237
AndroidInputDriver.name = "AndroidInputDriver" -- 237
function AndroidInputDriver.prototype.____constructor(self, settings) -- 244
	self.defaultMode = "touch" -- 238
	self.settings = settings -- 245
	if settings.modePref == "kbm" then -- 245
		settings.modePref = "auto" -- 247
	end -- 247
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = true}) -- 249
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 253
end -- 244
function AndroidInputDriver.prototype.attach(self, parent, _hooks) -- 256
	self.touchRouter:attach(parent) -- 257
	self.gamepadRouter:attach(parent) -- 258
	if self.touchControls == nil then -- 258
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 260
	end -- 260
end -- 256
function AndroidInputDriver.prototype.syncFrame(self, ctx) -- 264
	local vp = ctx.viewport -- 265
	local p = ctx.play -- 266
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 267
	local gameplayActive = isPlayMode -- 268
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 269
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 271
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 272
	local talentOfferCount = #ctx.storyTalentBoxes -- 273
	local ____temp_0 -- 274
	if isPlayMode and p ~= nil then -- 274
		____temp_0 = isCutsceneBlockingPlay(p) -- 274
	else -- 274
		____temp_0 = false -- 274
	end -- 274
	local cutsceneBlocking = ____temp_0 -- 274
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 275
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 276
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 277
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 279
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 281
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 284
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 287
	if self.touchControls ~= nil then -- 287
		local pref = self.settings.modePref -- 292
		self.touchControls:syncContext({ -- 293
			viewport = vp, -- 294
			mode = ctx.mode, -- 295
			screen = ctx.screen, -- 296
			play = p, -- 297
			run = ctx.run, -- 298
			cam = ctx.cam, -- 299
			router = self.touchRouter, -- 300
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 301
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 302
			allowMouseOnOverlay = false, -- 303
			showWebTopPills = false, -- 304
			canToggleFullscreen = false, -- 305
			assistHintsEnabled = ctx.assistHintsEnabled, -- 306
			isMuted = ctx.isMuted, -- 307
			isFullscreen = false, -- 308
			storyTalentBoxes = ctx.storyTalentBoxes, -- 309
			escortDeathBoxes = ctx.escortDeathBoxes, -- 310
			ledgerOpen = ctx.ledgerOpen, -- 311
			ledgerBox = ctx.ledgerBox, -- 312
			talentToggleBox = ctx.talentToggleBox, -- 313
			reloadWheelLayout = ctx.reloadWheelLayout, -- 314
			craftSelectedIdx = ctx.craftSelectedIdx, -- 315
			enemyTargets = enemyTargets, -- 316
			dt = ctx.dt -- 317
		}) -- 317
	end -- 317
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 321
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 322
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 323
	local gpCtx = { -- 325
		stageW = vp.stageW, -- 326
		stageH = vp.stageH, -- 327
		uiScale = vp.uiScale, -- 328
		modal = modal, -- 329
		gameplayActive = gameplayActive, -- 330
		reloadActive = reloadActive, -- 331
		craftActive = craftActive, -- 332
		talentOfferCount = talentOfferCount, -- 333
		childMode = p ~= nil and p.childMode, -- 334
		allowDepth = allowDepth, -- 335
		canShoot = canShoot, -- 336
		canBottleAim = canBottleAim, -- 337
		playerRolling = p ~= nil and p.player.rollT > 0, -- 338
		inLowArch = inLowArch, -- 339
		inTowerEnd = inTowerEnd, -- 340
		playerFacing = p ~= nil and p.player.facing or 1, -- 341
		playerScreenX = playerScreenX, -- 342
		playerScreenY = playerScreenY, -- 343
		enemyTargets = enemyTargets -- 344
	} -- 344
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 346
end -- 264
function AndroidInputDriver.prototype.renderOverlay(self) -- 349
	local ____opt_5 = self.touchControls -- 349
	if ____opt_5 ~= nil then -- 349
		____opt_5:render(self.touchRouter) -- 350
	end -- 350
end -- 349
function AndroidInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 353
	self.touchRouter:releaseAll(keepTouchToggles) -- 354
	self.gamepadRouter:clearTransient() -- 355
end -- 353
function AndroidInputDriver.prototype.vibrate(self, seconds) -- 358
	self.touchRouter:vibrate(seconds) -- 359
end -- 358
function AndroidInputDriver.prototype.onInputModeChanged(self, mode) -- 362
	if mode ~= "touch" then -- 362
		self.touchRouter:releaseAll(false) -- 364
	end -- 364
end -- 362
function AndroidInputDriver.prototype.shouldShowTouchControls(self, input, vp) -- 368
	if vp.isPortrait then -- 368
		return true -- 369
	end -- 369
	if self.settings.modePref == "touch" then -- 369
		return true -- 370
	end -- 370
	if self.settings.modePref == "gamepad" then -- 370
		return false -- 371
	end -- 371
	return input.inputMode == "touch" -- 372
end -- 368
function AndroidInputDriver.prototype.getTouchRouter(self) -- 375
	return self.touchRouter -- 376
end -- 375
function AndroidInputDriver.prototype.getGamepadRouter(self) -- 379
	return self.gamepadRouter -- 380
end -- 379
function AndroidInputDriver.prototype.getTouchControls(self) -- 383
	return self.touchControls -- 384
end -- 383
function AndroidInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 387
	self.touchRouter:injectTouch( -- 388
		phase, -- 388
		id, -- 388
		x, -- 388
		y, -- 388
		fromMouse == true -- 388
	) -- 388
end -- 387
function AndroidInputDriver.prototype.setGamepadSim(self, state) -- 391
	self.gamepadRouter:setSimulatedState(state) -- 392
end -- 391
function AndroidInputDriver.prototype.pollInto(self, input) -- 395
	input.gamepadLayout = self.settings.gamepadLayout -- 396
	local touch = self.touchRouter:consumeSnapshot() -- 397
	local gp = self.gamepadRouter:consumeSnapshot() -- 398
	if gp.hadGamepadInput or touch.hadRealTouch then -- 398
		input.userInteracted = true -- 401
	end -- 401
	local pref = self.settings.modePref -- 405
	if pref == "gamepad" or pref == "touch" then -- 405
		input:setInputMode(pref) -- 407
	elseif gp.hadGamepadInput then -- 407
		input:setInputMode("gamepad") -- 409
	elseif touch.hadGameplayTouch then -- 409
		input:setInputMode("touch") -- 411
	elseif input.inputMode == "kbm" then -- 411
		input:setInputMode("touch") -- 413
	end -- 413
	input.moveX = gp.moveX ~= 0 and gp.moveX or touch.moveX -- 416
	input.moveY = gp.moveY ~= 0 and gp.moveY or touch.moveY -- 417
	input:applyKeyHeld( -- 418
		gp.jumpHeld or touch.jumpHeld, -- 419
		gp.crouchHeld or touch.crouchHeld, -- 420
		gp.coverHeld or touch.coverHeld, -- 421
		gp.interactHeld or touch.interactHeld, -- 422
		gp.aimHeld or touch.aimHeld, -- 423
		gp.fireHeld or touch.fireHeld, -- 424
		gp.flareHeld, -- 425
		false, -- 426
		false, -- 427
		false, -- 428
		false -- 429
	) -- 429
	input:resetFrameSignals() -- 432
	if gp.jumpPressed then -- 432
		input.jump.pressed = true -- 434
	end -- 434
	if gp.crouchPressed then -- 434
		input.crouch.pressed = true -- 435
	end -- 435
	if gp.interactPressed then -- 435
		input.interact.pressed = true -- 436
	end -- 436
	if gp.aimPressed then -- 436
		input.aim.pressed = true -- 437
	end -- 437
	if gp.firePressed then -- 437
		input.fire.pressed = true -- 438
	end -- 438
	if gp.flarePressed then -- 438
		input.flare.pressed = true -- 439
	end -- 439
	if gp.pausePressed then -- 439
		input.pause.pressed = true -- 440
	end -- 440
	if gp.retryPressed then -- 440
		input.retry.pressed = true -- 441
	end -- 441
	if gp.artifactPressed then -- 441
		input.artifactTogglePressed = true -- 442
	end -- 442
	if gp.anyButtonPressed then -- 442
		input.splashSkipPressed = true -- 443
	end -- 443
	if gp.bottleCanceled then -- 443
		input.bottleCanceled = true -- 445
		input.aim.held = false -- 446
		input.aim.pressed = false -- 447
		input.aim.released = false -- 448
	end -- 448
	input.navUp = gp.navUp -- 450
	input.navDown = gp.navDown -- 451
	input.navLeft = gp.navLeft -- 452
	input.navRight = gp.navRight -- 453
	input.navConfirm = gp.navConfirm -- 454
	input.navBack = gp.navBack -- 455
	input.navPrevTab = gp.navPrevTab -- 456
	input.navNextTab = gp.navNextTab -- 457
	input.reloadDirCol = gp.reloadDirCol -- 458
	input.reloadDirRow = gp.reloadDirRow -- 459
	input.reloadStepEdge = gp.reloadStepEdge -- 460
	input.reloadAutoStep = gp.reloadAutoStep -- 461
	input.reloadConfirm = gp.reloadConfirm -- 462
	input.reloadReset = gp.reloadReset -- 463
	input.talentDelta = gp.talentDelta -- 464
	input.talentConfirm = gp.talentConfirm -- 465
	input.retryHoldProgress = gp.retryHoldProgress -- 466
	if touch.jumpPressed then -- 466
		input.jump.pressed = true -- 468
	end -- 468
	if touch.interactPressed then -- 468
		input.interact.pressed = true -- 469
	end -- 469
	if touch.firePressed then -- 469
		input.fire.pressed = true -- 470
	end -- 470
	if touch.flarePressed then -- 470
		input.flare.pressed = true -- 471
	end -- 471
	if touch.pausePressed then -- 471
		input.pause.pressed = true -- 472
	end -- 472
	if touch.retryPressed then -- 472
		input.retry.pressed = true -- 473
	end -- 473
	if touch.artifactPressed then -- 473
		input.artifactTogglePressed = true -- 474
	end -- 474
	if touch.mutePressed then -- 474
		input.muteTogglePressed = true -- 475
	end -- 475
	if touch.anyTapBegan then -- 475
		input.splashSkipPressed = true -- 476
	end -- 476
	if touch.zoneTap ~= "" then -- 476
		input.touchZoneTap = touch.zoneTap -- 477
	end -- 477
	if touch.navUp then -- 477
		input.navUp = true -- 478
	end -- 478
	if touch.navDown then -- 478
		input.navDown = true -- 479
	end -- 479
	if touch.navLeft then -- 479
		input.navLeft = true -- 480
	end -- 480
	if touch.navRight then -- 480
		input.navRight = true -- 481
	end -- 481
	if touch.navConfirm then -- 481
		input.navConfirm = true -- 482
	end -- 482
	if touch.navBack then -- 482
		input.navBack = true -- 483
	end -- 483
	if touch.bottleCanceled then -- 483
		input.bottleCanceled = true -- 485
		input.aim.held = false -- 486
		input.aim.pressed = false -- 487
		input.aim.released = false -- 488
	end -- 488
	input.craftConfirm = input.navConfirm -- 491
	input.craftCancel = input.navBack -- 492
	input.frameInteractPressed = input.interact.pressed -- 493
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 493
		input.uiX = touch.uiX -- 496
		input.uiY = touch.uiY -- 497
		input.uiDx = touch.uiDx -- 498
		input.uiDy = touch.uiDy -- 499
		input.uiInside = touch.uiInside -- 500
		input.uiHeld = touch.uiHeld -- 501
		input.uiPressed = touch.uiPressed -- 502
		input.uiReleased = touch.uiReleased -- 503
		input.uiRightPressed = false -- 504
		if touch.uiHeld or touch.uiPressed then -- 504
			input.mdx = touch.uiDx -- 506
			input.mdy = touch.uiDy -- 507
			input.mx = touch.uiX -- 508
			input.my = touch.uiY -- 509
			input.inside = true -- 510
		elseif touch.hasAim then -- 510
			input.mdx = touch.aimX - input.mx -- 512
			input.mdy = touch.aimY - input.my -- 513
			input.mx = touch.aimX -- 514
			input.my = touch.aimY -- 515
			input.inside = true -- 516
		else -- 516
			input.mdx = 0 -- 518
			input.mdy = 0 -- 519
			input.inside = touch.uiInside -- 520
		end -- 520
		return -- 522
	end -- 522
	if input.inputMode == "gamepad" then -- 522
		if gp.hasAim then -- 522
			input.mdx = gp.aimX - input.mx -- 527
			input.mdy = gp.aimY - input.my -- 528
			input.mx = gp.aimX -- 529
			input.my = gp.aimY -- 530
			input.inside = true -- 531
		else -- 531
			input.mdx = 0 -- 533
			input.mdy = 0 -- 534
			input.inside = false -- 535
		end -- 535
		input.uiX = input.mx -- 537
		input.uiY = input.my -- 538
		input.uiDx = 0 -- 539
		input.uiDy = 0 -- 540
		input.uiInside = false -- 541
		input.uiHeld = false -- 542
		input.uiPressed = false -- 543
		input.uiReleased = false -- 544
		input.uiRightPressed = false -- 545
		return -- 546
	end -- 546
	if touch.hasAim then -- 546
		input.mdx = touch.aimX - input.mx -- 550
		input.mdy = touch.aimY - input.my -- 551
		input.mx = touch.aimX -- 552
		input.my = touch.aimY -- 553
		input.inside = true -- 554
	else -- 554
		input.mdx = 0 -- 556
		input.mdy = 0 -- 557
		input.inside = false -- 558
	end -- 558
	input.uiDx = 0 -- 560
	input.uiDy = 0 -- 561
	input.uiInside = false -- 562
	input.uiHeld = false -- 563
	input.uiPressed = false -- 564
	input.uiReleased = false -- 565
	input.uiRightPressed = false -- 566
end -- 395
____exports.TARGET = { -- 570
	id = "android", -- 571
	supportsKbm = false, -- 572
	supportsTouch = true, -- 573
	supportsGamepad = true, -- 574
	supportsPortrait = true, -- 575
	defaultInputMode = "touch", -- 576
	supportedModes = {"touch", "gamepad"}, -- 577
	modePrefOrder = ANDROID_MODE_PREFS, -- 578
	controlsGuideTabs = {{mode = "touch", label = "触屏"}, {mode = "gamepad", label = "手柄"}}, -- 579
	getPlatformCaps = function(self) -- 584
		local standaloneApk = isStandaloneApk() -- 585
		local cfg = getReleaseConfig() -- 586
		return { -- 587
			kind = "android", -- 588
			target = "android", -- 589
			isDesktop = false, -- 590
			isMobile = true, -- 591
			isWeb = false, -- 592
			isStandaloneAndroidApk = standaloneApk, -- 593
			canToggleFullscreen = false, -- 594
			canQuit = standaloneApk, -- 595
			hasBackButton = true, -- 596
			supportsHaptics = type(App.vibrate) == "function", -- 597
			needsAudioUnlock = false, -- 598
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 599
			defaultInputMode = "touch" -- 600
		} -- 600
	end, -- 584
	canToggleFullscreen = function(self) -- 604
		return false -- 605
	end, -- 604
	canQuitApp = function(self) -- 608
		return isStandaloneApk() -- 609
	end, -- 608
	isReleaseMode = function(self) -- 612
		local cfg = getReleaseConfig() -- 613
		return cfg ~= nil and cfg.isRelease == true -- 614
	end, -- 612
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 617
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 618
	end, -- 617
	triggerHaptics = function(self, seconds, enabled) -- 621
		triggerMobileHaptics(seconds, enabled) -- 622
	end, -- 621
	keyTagFor = function(self, action, mode, layout) -- 625
		return keyTagAndroid(action, mode, layout) -- 626
	end, -- 625
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 629
		return adaptWorldKeyTagAndroid(rawKeyTag, mode) -- 630
	end, -- 629
	adaptHintSentence = function(self, text, mode, layout) -- 633
		return adaptHintSentenceAndroid(text, mode, layout) -- 634
	end, -- 633
	controlsGuideRows = function(self, tab) -- 637
		return tab == "gamepad" and GUIDE_GAMEPAD or GUIDE_TOUCH -- 638
	end, -- 637
	splashSkipHint = function(self, mode, layout) -- 641
		if mode == "gamepad" then -- 641
			return keyTagAndroid("confirm", "gamepad", layout) .. " / START  跳过" -- 643
		end -- 643
		return "轻触跳过" -- 645
	end, -- 641
	titleFooterHint = function(self, mode, layout) -- 648
		if mode == "gamepad" then -- 648
			return ("左摇杆 / 十字键择项   ·   " .. keyTagAndroid("confirm", "gamepad", layout)) .. " 或点选启程" -- 650
		end -- 650
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 652
	end, -- 648
	chapterFooterHint = function(self, mode, confirmTag) -- 657
		if mode == "gamepad" then -- 657
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 659
		end -- 659
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 661
	end, -- 657
	pauseFooterHint = function(self, mode, layout) -- 664
		if mode == "gamepad" then -- 664
			return ((keyTagAndroid("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagAndroid("confirm", "gamepad", layout)) .. " 确认" -- 666
		end -- 666
		return "轻触确认   ·   点「继续游戏」续行" -- 668
	end, -- 664
	settingsFooterHint = function(self, mode, layout) -- 671
		if mode == "gamepad" then -- 671
			return ((("左右或 " .. keyTagAndroid("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagAndroid("back", "gamepad", layout)) .. " 返回暂停" -- 673
		end -- 673
		return "轻触任意条目切换   ·   设置自动保存" -- 675
	end, -- 671
	controlsFooterRightHint = function(self, mode) -- 678
		if mode == "gamepad" then -- 678
			return "LB / RB 或左右切换键位图" -- 679
		end -- 679
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 680
	end, -- 678
	epilogueFooterHint = function(self, mode, layout) -- 683
		if mode == "gamepad" then -- 683
			return ((keyTagAndroid("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagAndroid("back", "gamepad", layout)) .. " 返回标题" -- 685
		end -- 685
		return "轻触任一入口继续" -- 687
	end, -- 683
	settingsRows = function(self) -- 690
		return ANDROID_SETTINGS_ROWS -- 691
	end, -- 690
	settingsPauseLabel = function(self, settings) -- 694
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 695
	end, -- 694
	settingsHeaderTitle = function(self) -- 698
		return "操控与声音" -- 699
	end, -- 698
	settingsHeaderSummary = function(self, activeMode) -- 702
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 703
	end, -- 702
	settingsValueText = function(self, rowId, settings, activeMode) -- 706
		if rowId == "modePref" then -- 706
			local pref = settings.modePref -- 708
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 709
		end -- 709
		if rowId == "aimAssist" then -- 709
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 713
		end -- 713
		if rowId == "gpLayout" then -- 713
			return layoutLabelOf(settings.gamepadLayout) -- 714
		end -- 714
		if rowId == "crouchMode" then -- 714
			return settings.crouchToggle and "点按切换" or "持续按住" -- 715
		end -- 715
		if rowId == "touchOpacity" then -- 715
			return opacityLabelOf(settings.touchOpacity) -- 716
		end -- 716
		if rowId == "touchScale" then -- 716
			return scaleLabelOf(settings.touchScale) -- 717
		end -- 717
		if rowId == "haptics" then -- 717
			return settings.haptics and "开" or "关" -- 718
		end -- 718
		if rowId == "aspectMode" then -- 718
			return aspectModeLabelOf(settings.aspectMode) -- 719
		end -- 719
		if rowId == "assistHints" then -- 719
			return settings.assistHints and "开" or "关" -- 720
		end -- 720
		return volumeSettingText(rowId, settings) -- 721
	end, -- 706
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 724
		if rowId == "back" then -- 724
			return "back" -- 730
		end -- 730
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 731
		local wrap = math.abs(delta) >= 2 -- 732
		if rowId == "modePref" then -- 732
			input:cycleModePref(step) -- 734
			return "control" -- 735
		end -- 735
		if rowId == "aimAssist" then -- 735
			settings.aimAssist = not settings.aimAssist -- 738
			saveControlSettings(settings) -- 739
			return "control" -- 740
		end -- 740
		if rowId == "gpLayout" then -- 740
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 743
			input.gamepadLayout = settings.gamepadLayout -- 744
			saveControlSettings(settings) -- 745
			return "control" -- 746
		end -- 746
		if rowId == "crouchMode" then -- 746
			settings.crouchToggle = not settings.crouchToggle -- 749
			saveControlSettings(settings) -- 750
			return "control" -- 751
		end -- 751
		if rowId == "touchOpacity" then -- 751
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 754
			saveControlSettings(settings) -- 755
			return "control" -- 756
		end -- 756
		if rowId == "touchScale" then -- 756
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 759
			saveControlSettings(settings) -- 760
			return "control" -- 761
		end -- 761
		if rowId == "haptics" then -- 761
			settings.haptics = not settings.haptics -- 764
			saveControlSettings(settings) -- 765
			if settings.haptics then -- 765
				input:vibrate(0.018) -- 767
			end -- 767
			return "control" -- 769
		end -- 769
		if rowId == "aspectMode" then -- 769
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 772
			saveControlSettings(settings) -- 773
			return "viewport" -- 774
		end -- 774
		if rowId == "assistHints" then -- 774
			settings.assistHints = not settings.assistHints -- 777
			saveControlSettings(settings) -- 778
			return "assist" -- 779
		end -- 779
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 779
			return "audio" -- 781
		end -- 781
		return "none" -- 782
	end, -- 724
	createDriver = function(self, settings) -- 785
		return __TS__New(AndroidInputDriver, settings) -- 786
	end -- 785
} -- 785
return ____exports -- 785