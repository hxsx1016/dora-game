-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local App = ____Dora.App -- 8
local ____aim_assist = require("Script.watch.input.aim_assist") -- 9
local collectAimTargets = ____aim_assist.collectAimTargets -- 9
local projectMuzzle = ____aim_assist.projectMuzzle -- 9
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 10
local GamepadRouter = ____gamepad_core.GamepadRouter -- 10
local ____kbm_core = require("Script.watch.input.kbm_core") -- 11
local KbmPoller = ____kbm_core.KbmPoller -- 11
local ____touch_core = require("Script.watch.input.touch_core") -- 12
local TouchRouter = ____touch_core.TouchRouter -- 12
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 13
local TouchControls = ____touch_hud_landscape.TouchControls -- 13
local ____touch_hud_portrait = require("Script.watch.input.touch_hud_portrait") -- 14
local PORTRAIT_TOUCH_DELEGATE = ____touch_hud_portrait.PORTRAIT_TOUCH_DELEGATE -- 14
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 15
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 15
local ____platform_mobile = require("Script.watch.platform_mobile") -- 16
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 16
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 16
local ____controls_config = require("Script.watch.controls_config") -- 17
local MODE_PREF_ORDER = ____controls_config.MODE_PREF_ORDER -- 18
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 19
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 20
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 21
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 22
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 23
local layoutLabelOf = ____controls_config.layoutLabelOf -- 24
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 25
local nextStepValue = ____controls_config.nextStepValue -- 26
local opacityLabelOf = ____controls_config.opacityLabelOf -- 27
local saveControlSettings = ____controls_config.saveControlSettings -- 28
local scaleLabelOf = ____controls_config.scaleLabelOf -- 29
local volumeSettingText = ____controls_config.volumeSettingText -- 30
local ____target_types = require("Script.watch.target_types") -- 33
local getReleaseConfig = ____target_types.getReleaseConfig -- 47
local RETRY_HOLD_DEADZONE = 0.08 -- 50
local RETRY_HOLD_DURATION = 0.65 -- 51
local WEB_SETTINGS_ROWS = { -- 53
	{id = "modePref", title = "操作模式"}, -- 54
	{id = "aimAssist", title = "瞄准磁吸"}, -- 55
	{id = "gpLayout", title = "手柄确认键"}, -- 56
	{id = "crouchMode", title = "蹲伏方式"}, -- 57
	{id = "touchOpacity", title = "触控按键透度"}, -- 58
	{id = "touchScale", title = "触控按键大小"}, -- 59
	{id = "haptics", title = "触觉震动反馈"}, -- 60
	{id = "masterVol", title = "主音量"}, -- 61
	{id = "bgmVol", title = "音乐音量"}, -- 62
	{id = "sfxVol", title = "音效与环境"}, -- 63
	{id = "voiceVol", title = "人声音量"}, -- 64
	{id = "aspectMode", title = "画面比例"}, -- 65
	{id = "fullscreen", title = "显示模式"}, -- 66
	{id = "assistHints", title = "按键辅助"}, -- 67
	{id = "back", title = "返回暂歇菜单"} -- 68
} -- 68
local GUIDE_KBM = {subtitle = "键鼠操作说明 · 全平台通用", soldierRows = { -- 71
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 74
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 75
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 76
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 77
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 78
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 79
}, childRows = { -- 79
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 82
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 83
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 84
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 85
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 86
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 87
}} -- 87
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 全平台通用", soldierRows = { -- 91
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 94
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 95
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 96
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 97
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 98
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 99
}, childRows = { -- 99
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 102
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 103
	{"A 键", "跳跃攀上石阶与矮台"}, -- 104
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 105
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 106
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 107
}} -- 107
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 111
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 114
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 115
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 116
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 117
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 118
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 119
}, childRows = { -- 119
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 122
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 123
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 124
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 125
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 126
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，竖屏自动展掌机台"} -- 127
}} -- 127
local function keyTagWeb(action, mode, layout) -- 131
	if mode == "gamepad" then -- 131
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 133
		local backBtn = layout == "nintendo" and "A" or "B" -- 134
		if action == "interact" then -- 134
			return "Y / RB" -- 135
		end -- 135
		if action == "jump" then -- 135
			return "A" -- 136
		end -- 136
		if action == "crouch" then -- 136
			return "B" -- 137
		end -- 137
		if action == "cover" then -- 137
			return "LT / LB" -- 138
		end -- 138
		if action == "fire" then -- 138
			return "RT / X" -- 139
		end -- 139
		if action == "aim" then -- 139
			return "RT / X" -- 140
		end -- 140
		if action == "pause" then -- 140
			return "START" -- 141
		end -- 141
		if action == "retry" then -- 141
			return "长按 BACK" -- 142
		end -- 142
		if action == "confirm" then -- 142
			return confirmBtn -- 143
		end -- 143
		if action == "back" then -- 143
			return backBtn -- 144
		end -- 144
		return "L3" -- 145
	end -- 145
	if mode == "touch" then -- 145
		if action == "interact" then -- 145
			return "点按" -- 148
		end -- 148
		if action == "jump" then -- 148
			return "跳/滚" -- 149
		end -- 149
		if action == "crouch" then -- 149
			return "蹲伏" -- 150
		end -- 150
		if action == "cover" then -- 150
			return "掩体" -- 151
		end -- 151
		if action == "fire" then -- 151
			return "开火" -- 152
		end -- 152
		if action == "aim" then -- 152
			return "拖投瓶" -- 153
		end -- 153
		if action == "pause" then -- 153
			return "暂歇" -- 154
		end -- 154
		if action == "retry" then -- 154
			return "重试" -- 155
		end -- 155
		if action == "confirm" then -- 155
			return "点选" -- 156
		end -- 156
		if action == "back" then -- 156
			return "返回" -- 157
		end -- 157
		return "穿梭" -- 158
	end -- 158
	if action == "interact" then -- 158
		return "E" -- 160
	end -- 160
	if action == "jump" then -- 160
		return "SPACE" -- 161
	end -- 161
	if action == "crouch" then -- 161
		return "C / CTRL" -- 162
	end -- 162
	if action == "cover" then -- 162
		return "SHIFT" -- 163
	end -- 163
	if action == "fire" then -- 163
		return "左键" -- 164
	end -- 164
	if action == "aim" then -- 164
		return "F / 左键" -- 165
	end -- 165
	if action == "pause" then -- 165
		return "ESC" -- 166
	end -- 166
	if action == "retry" then -- 166
		return "长按 R" -- 167
	end -- 167
	if action == "confirm" then -- 167
		return "ENTER" -- 168
	end -- 168
	if action == "back" then -- 168
		return "ESC" -- 169
	end -- 169
	return "T" -- 170
end -- 131
local function adaptWorldKeyTagWeb(rawKeyTag, mode) -- 173
	if mode == "kbm" then -- 173
		if rawKeyTag == "按住 F" then -- 173
			return "按住 F / 左键" -- 175
		end -- 175
		if rawKeyTag == "松开 F" then -- 175
			return "松开 F / 左键" -- 176
		end -- 176
		if rawKeyTag == "按住 Ctrl" then -- 176
			return "C / CTRL" -- 177
		end -- 177
		return rawKeyTag -- 178
	end -- 178
	if mode == "gamepad" then -- 178
		if rawKeyTag == "E" then -- 178
			return "Y" -- 181
		end -- 181
		if rawKeyTag == "按住 E" then -- 181
			return "按住 Y" -- 182
		end -- 182
		if rawKeyTag == "松开再按住 E" then -- 182
			return "松开再按 Y" -- 183
		end -- 183
		if rawKeyTag == "按住 E + D" then -- 183
			return "按住 Y + 右" -- 184
		end -- 184
		if rawKeyTag == "E 握柄 + D" then -- 184
			return "Y 握柄 + 右" -- 185
		end -- 185
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 185
			return "RT / X" -- 186
		end -- 186
		if rawKeyTag == "按住 F" then -- 186
			return "按住 RT" -- 187
		end -- 187
		if rawKeyTag == "松开 F" then -- 187
			return "松开 RT" -- 188
		end -- 188
		if rawKeyTag == "按住 Ctrl" then -- 188
			return "按住 B" -- 189
		end -- 189
		if rawKeyTag == "按住 Shift" then -- 189
			return "按住 LT" -- 190
		end -- 190
		if rawKeyTag == "连线" then -- 190
			return "摇杆/触屏连线" -- 191
		end -- 191
		if rawKeyTag == "→" then -- 191
			return "右推摇杆" -- 192
		end -- 192
		return rawKeyTag -- 193
	end -- 193
	if rawKeyTag == "E" then -- 193
		return "轻触" -- 195
	end -- 195
	if rawKeyTag == "按住 E" then -- 195
		return "长按交互" -- 196
	end -- 196
	if rawKeyTag == "松开再按住 E" then -- 196
		return "松开再长按" -- 197
	end -- 197
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 197
		return "点推车+摇杆" -- 198
	end -- 198
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 198
		return "开火" -- 199
	end -- 199
	if rawKeyTag == "按住 F" then -- 199
		return "拖投瓶" -- 200
	end -- 200
	if rawKeyTag == "松开 F" then -- 200
		return "松手投" -- 201
	end -- 201
	if rawKeyTag == "按住 Ctrl" then -- 201
		return "点蹲伏" -- 202
	end -- 202
	if rawKeyTag == "按住 Shift" then -- 202
		return "点掩体" -- 203
	end -- 203
	if rawKeyTag == "连线" then -- 203
		return "一笔划连" -- 204
	end -- 204
	return rawKeyTag -- 205
end -- 173
local function adaptHintSentenceWeb(text, mode, layout) -- 208
	if mode == "kbm" or text == "" then -- 208
		return text -- 209
	end -- 209
	if mode == "gamepad" then -- 209
		local backBtn = layout == "nintendo" and "A" or "B" -- 211
		return table.concat( -- 212
			__TS__StringSplit( -- 212
				table.concat( -- 212
					__TS__StringSplit( -- 212
						table.concat( -- 212
							__TS__StringSplit( -- 212
								table.concat( -- 212
									__TS__StringSplit( -- 212
										table.concat( -- 212
											__TS__StringSplit( -- 212
												table.concat( -- 212
													__TS__StringSplit( -- 212
														table.concat( -- 212
															__TS__StringSplit( -- 212
																table.concat( -- 212
																	__TS__StringSplit( -- 212
																		table.concat( -- 212
																			__TS__StringSplit( -- 212
																				table.concat( -- 212
																					__TS__StringSplit( -- 212
																						table.concat( -- 212
																							__TS__StringSplit( -- 212
																								table.concat( -- 212
																									__TS__StringSplit( -- 212
																										table.concat( -- 212
																											__TS__StringSplit( -- 212
																												table.concat( -- 212
																													__TS__StringSplit( -- 212
																														table.concat( -- 212
																															__TS__StringSplit( -- 212
																																table.concat( -- 212
																																	__TS__StringSplit( -- 212
																																		table.concat( -- 212
																																			__TS__StringSplit( -- 212
																																				table.concat( -- 212
																																					__TS__StringSplit( -- 212
																																						table.concat( -- 212
																																							__TS__StringSplit( -- 212
																																								table.concat( -- 212
																																									__TS__StringSplit( -- 212
																																										table.concat( -- 212
																																											__TS__StringSplit(text, "[SHIFT]"), -- 212
																																											"[LT/LB]" -- 213
																																										), -- 213
																																										"[CTRL]" -- 214
																																									), -- 214
																																									"[B]" -- 214
																																								), -- 214
																																								"[E]+[D]" -- 215
																																							), -- 215
																																							"[Y]+右推" -- 215
																																						), -- 215
																																						"[E]" -- 216
																																					), -- 216
																																					"[Y]" -- 216
																																				), -- 216
																																				"[F]" -- 217
																																			), -- 217
																																			"[RT/X]" -- 217
																																		), -- 217
																																		"[SPACE]" -- 218
																																	), -- 218
																																	"[A]" -- 218
																																), -- 218
																																"[W/S]" -- 219
																															), -- 219
																															"左摇杆上下" -- 219
																														), -- 219
																														"[A/D]" -- 220
																													), -- 220
																													"左摇杆左右" -- 220
																												), -- 220
																												"[W]" -- 221
																											), -- 221
																											"左摇杆向上" -- 221
																										), -- 221
																										"[S]" -- 222
																									), -- 222
																									"左摇杆向下" -- 222
																								), -- 222
																								"[ESC]" -- 223
																							), -- 223
																							"[START]" -- 223
																						), -- 223
																						"[R]" -- 224
																					), -- 224
																					"长按 [BACK]" -- 224
																				), -- 224
																				"鼠标瞄准，左键发射火铳" -- 225
																			), -- 225
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 225
																		), -- 225
																		"左键先手击倒" -- 226
																	), -- 226
																	"按 [RT/X] 先手击倒" -- 226
																), -- 226
																"左键发射火铳" -- 227
															), -- 227
															"按 [RT/X] 发射火铳" -- 227
														), -- 227
														"左键发铳" -- 228
													), -- 228
													"按 [RT/X] 发铳" -- 228
												), -- 228
												"按 E 再次启程" -- 229
											), -- 229
											"按 Y 再次启程" -- 229
										), -- 229
										"按住 E" -- 230
									), -- 230
									"按住 Y" -- 230
								), -- 230
								"方向键" -- 231
							), -- 231
							"左摇杆" -- 231
						), -- 231
						"Esc 暂歇" -- 232
					), -- 232
					"START 暂歇" -- 232
				), -- 232
				"返回" -- 233
			), -- 233
			("按 " .. backBtn) .. " 返回" or "," -- 233
		) -- 233
	end -- 233
	return table.concat( -- 235
		__TS__StringSplit( -- 235
			table.concat( -- 235
				__TS__StringSplit( -- 235
					table.concat( -- 235
						__TS__StringSplit( -- 235
							table.concat( -- 235
								__TS__StringSplit( -- 235
									table.concat( -- 235
										__TS__StringSplit( -- 235
											table.concat( -- 235
												__TS__StringSplit( -- 235
													table.concat( -- 235
														__TS__StringSplit( -- 235
															table.concat( -- 235
																__TS__StringSplit( -- 235
																	table.concat( -- 235
																		__TS__StringSplit( -- 235
																			table.concat( -- 235
																				__TS__StringSplit( -- 235
																					table.concat( -- 235
																						__TS__StringSplit( -- 235
																							table.concat( -- 235
																								__TS__StringSplit( -- 235
																									table.concat( -- 235
																										__TS__StringSplit( -- 235
																											table.concat( -- 235
																												__TS__StringSplit( -- 235
																													table.concat( -- 235
																														__TS__StringSplit( -- 235
																															table.concat( -- 235
																																__TS__StringSplit( -- 235
																																	table.concat( -- 235
																																		__TS__StringSplit( -- 235
																																			table.concat( -- 235
																																				__TS__StringSplit( -- 235
																																					table.concat( -- 235
																																						__TS__StringSplit( -- 235
																																							table.concat( -- 235
																																								__TS__StringSplit( -- 235
																																									table.concat( -- 235
																																										__TS__StringSplit( -- 235
																																											table.concat( -- 235
																																												__TS__StringSplit( -- 235
																																													table.concat( -- 235
																																														__TS__StringSplit( -- 235
																																															table.concat( -- 235
																																																__TS__StringSplit( -- 235
																																																	table.concat( -- 235
																																																		__TS__StringSplit( -- 235
																																																			table.concat( -- 235
																																																				__TS__StringSplit( -- 235
																																																					table.concat( -- 235
																																																						__TS__StringSplit( -- 235
																																																							table.concat( -- 235
																																																								__TS__StringSplit( -- 235
																																																									table.concat( -- 235
																																																										__TS__StringSplit( -- 235
																																																											table.concat( -- 235
																																																												__TS__StringSplit( -- 235
																																																													table.concat( -- 235
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 235
																																																														"点按推/拉车并推摇杆" -- 236
																																																													), -- 236
																																																													"[E]+[D]" -- 237
																																																												), -- 237
																																																												"推/拉车并推摇杆" -- 237
																																																											), -- 237
																																																											"速按 [CTRL]" -- 238
																																																										), -- 238
																																																										"点按「蹲伏」" -- 238
																																																									), -- 238
																																																									"按住 [CTRL]" -- 239
																																																								), -- 239
																																																								"点按「蹲伏」" -- 239
																																																							), -- 239
																																																							"按 [CTRL]" -- 240
																																																						), -- 240
																																																						"点按「蹲伏」" -- 240
																																																					), -- 240
																																																					"[CTRL]" -- 241
																																																				), -- 241
																																																				"「蹲伏」" -- 241
																																																			), -- 241
																																																			"按住 [SHIFT]" -- 242
																																																		), -- 242
																																																		"点按「轻步/掩体」" -- 242
																																																	), -- 242
																																																	"[SHIFT]" -- 243
																																																), -- 243
																																																"「轻步/掩体」" -- 243
																																															), -- 243
																																															"按住 [F]" -- 244
																																														), -- 244
																																														"按住「投瓶」拖拽" -- 244
																																													), -- 244
																																													"[F]" -- 245
																																												), -- 245
																																												"「投瓶」" -- 245
																																											), -- 245
																																											"按住 E" -- 246
																																										), -- 246
																																										"长按「交互」" -- 246
																																									), -- 246
																																									"按 [E]" -- 247
																																								), -- 247
																																								"点按「交互」" -- 247
																																							), -- 247
																																							"[E]" -- 248
																																						), -- 248
																																						"「交互」" -- 248
																																					), -- 248
																																					"方向键" -- 249
																																				), -- 249
																																				"左下摇杆" -- 249
																																			), -- 249
																																			"按 [ESC]" -- 250
																																		), -- 250
																																		"轻触右上「暂歇」" -- 250
																																	), -- 250
																																	"[ESC]" -- 251
																																), -- 251
																																"右上「暂歇」" -- 251
																															), -- 251
																															"按 [SPACE]" -- 252
																														), -- 252
																														"点按「翻滚/跳跃」" -- 252
																													), -- 252
																													"[SPACE]" -- 253
																												), -- 253
																												"「翻滚/跳跃」" -- 253
																											), -- 253
																											"按 [R]" -- 254
																										), -- 254
																										"在暂歇菜单重试" -- 254
																									), -- 254
																									"[A/D]" -- 255
																								), -- 255
																								"左下摇杆" -- 255
																							), -- 255
																							"[W/S]" -- 256
																						), -- 256
																						"摇杆上下" -- 256
																					), -- 256
																					"[W]" -- 257
																				), -- 257
																				"摇杆向上" -- 257
																			), -- 257
																			"[S]" -- 258
																		), -- 258
																		"摇杆向下" -- 258
																	), -- 258
																	"鼠标瞄准，左键发射火铳" -- 259
																), -- 259
																"点屏或拖「开火」发射火铳" -- 259
															), -- 259
															"左键先手击倒" -- 260
														), -- 260
														"点屏或「开火」先手击倒" -- 260
													), -- 260
													"左键发射火铳" -- 261
												), -- 261
												"点屏或「开火」发射火铳" -- 261
											), -- 261
											"左键发铳" -- 262
										), -- 262
										"点屏或「开火」发铳" -- 262
									), -- 262
									"左键" -- 263
								), -- 263
								"点屏或「开火」" -- 263
							), -- 263
							"鼠标" -- 264
						), -- 264
						"触屏" -- 264
					), -- 264
					"按 E 再次启程" -- 265
				), -- 265
				"轻触屏幕再次启程" -- 265
			), -- 265
			"Esc 暂歇" -- 266
		), -- 266
		"轻触右上暂歇" -- 266
	) -- 266
end -- 208
local WebInputDriver = __TS__Class() -- 269
WebInputDriver.name = "WebInputDriver" -- 269
function WebInputDriver.prototype.____constructor(self, settings) -- 280
	self.defaultMode = "kbm" -- 270
	self.kbm = __TS__New(KbmPoller) -- 271
	self.crouchLatched = false -- 276
	self.retryHoldSec = 0 -- 277
	self.retryFired = false -- 278
	self.settings = settings -- 281
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 282
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 286
end -- 280
function WebInputDriver.prototype.attach(self, parent, hooks) -- 289
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 290
	self.touchRouter:attach(parent) -- 294
	self.gamepadRouter:attach(parent) -- 295
	if self.touchControls == nil then -- 295
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 297
	end -- 297
end -- 289
function WebInputDriver.prototype.syncFrame(self, ctx) -- 301
	local vp = ctx.viewport -- 302
	local p = ctx.play -- 303
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 304
	local gameplayActive = isPlayMode -- 305
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 306
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 308
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 309
	local talentOfferCount = #ctx.storyTalentBoxes -- 310
	local ____temp_0 -- 311
	if isPlayMode and p ~= nil then -- 311
		____temp_0 = isCutsceneBlockingPlay(p) -- 311
	else -- 311
		____temp_0 = false -- 311
	end -- 311
	local cutsceneBlocking = ____temp_0 -- 311
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 312
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 313
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 314
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 316
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 318
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 321
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 324
	if self.touchControls ~= nil then -- 324
		local pref = self.settings.modePref -- 329
		self.touchControls:syncContext({ -- 330
			viewport = vp, -- 331
			mode = ctx.mode, -- 332
			screen = ctx.screen, -- 333
			play = p, -- 334
			run = ctx.run, -- 335
			cam = ctx.cam, -- 336
			router = self.touchRouter, -- 337
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 338
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 339
			allowMouseOnOverlay = vp.isPortrait or pref == "touch", -- 340
			showWebTopPills = true, -- 341
			canToggleFullscreen = true, -- 342
			assistHintsEnabled = ctx.assistHintsEnabled, -- 343
			isMuted = ctx.isMuted, -- 344
			isFullscreen = ctx.isFullscreen, -- 345
			storyTalentBoxes = ctx.storyTalentBoxes, -- 346
			escortDeathBoxes = ctx.escortDeathBoxes, -- 347
			ledgerOpen = ctx.ledgerOpen, -- 348
			ledgerBox = ctx.ledgerBox, -- 349
			talentToggleBox = ctx.talentToggleBox, -- 350
			reloadWheelLayout = ctx.reloadWheelLayout, -- 351
			craftSelectedIdx = ctx.craftSelectedIdx, -- 352
			enemyTargets = enemyTargets, -- 353
			dt = ctx.dt -- 354
		}) -- 354
	end -- 354
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 358
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 359
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 360
	local gpCtx = { -- 362
		stageW = vp.stageW, -- 363
		stageH = vp.stageH, -- 364
		uiScale = vp.uiScale, -- 365
		modal = modal, -- 366
		gameplayActive = gameplayActive, -- 367
		reloadActive = reloadActive, -- 368
		craftActive = craftActive, -- 369
		talentOfferCount = talentOfferCount, -- 370
		childMode = p ~= nil and p.childMode, -- 371
		allowDepth = allowDepth, -- 372
		canShoot = canShoot, -- 373
		canBottleAim = canBottleAim, -- 374
		playerRolling = p ~= nil and p.player.rollT > 0, -- 375
		inLowArch = inLowArch, -- 376
		inTowerEnd = inTowerEnd, -- 377
		playerFacing = p ~= nil and p.player.facing or 1, -- 378
		playerScreenX = playerScreenX, -- 379
		playerScreenY = playerScreenY, -- 380
		enemyTargets = enemyTargets -- 381
	} -- 381
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 383
end -- 301
function WebInputDriver.prototype.renderOverlay(self) -- 386
	local ____opt_5 = self.touchControls -- 386
	if ____opt_5 ~= nil then -- 386
		____opt_5:render(self.touchRouter) -- 387
	end -- 387
end -- 386
function WebInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 390
	self.kbm:clearTransient() -- 391
	self.touchRouter:releaseAll(keepTouchToggles) -- 392
	self.gamepadRouter:clearTransient() -- 393
	self.retryHoldSec = 0 -- 394
	self.retryFired = false -- 395
	if not keepTouchToggles then -- 395
		self.crouchLatched = false -- 397
	end -- 397
end -- 390
function WebInputDriver.prototype.vibrate(self, seconds) -- 401
	self.touchRouter:vibrate(seconds) -- 402
end -- 401
function WebInputDriver.prototype.onInputModeChanged(self, mode) -- 405
	if mode ~= "touch" then -- 405
		self.touchRouter:releaseAll(false) -- 407
	end -- 407
end -- 405
function WebInputDriver.prototype.shouldShowTouchControls(self, input, vp) -- 411
	if vp.isPortrait then -- 411
		return true -- 412
	end -- 412
	if self.settings.modePref == "touch" then -- 412
		return true -- 413
	end -- 413
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 413
		return false -- 414
	end -- 414
	return input.inputMode == "touch" -- 415
end -- 411
function WebInputDriver.prototype.getTouchRouter(self) -- 418
	return self.touchRouter -- 419
end -- 418
function WebInputDriver.prototype.getGamepadRouter(self) -- 422
	return self.gamepadRouter -- 423
end -- 422
function WebInputDriver.prototype.getTouchControls(self) -- 426
	return self.touchControls -- 427
end -- 426
function WebInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 430
	self.touchRouter:injectTouch( -- 431
		phase, -- 431
		id, -- 431
		x, -- 431
		y, -- 431
		fromMouse == true -- 431
	) -- 431
end -- 430
function WebInputDriver.prototype.setGamepadSim(self, state) -- 434
	self.gamepadRouter:setSimulatedState(state) -- 435
end -- 434
function WebInputDriver.prototype.pollInto(self, input, dt) -- 438
	if dt == nil then -- 438
		dt = 1 / 60 -- 438
	end -- 438
	local safeDt = math.min( -- 439
		0.05, -- 439
		math.max(0.001, dt) -- 439
	) -- 439
	input.gamepadLayout = self.settings.gamepadLayout -- 440
	local touch = self.touchRouter:consumeSnapshot() -- 441
	local gp = self.gamepadRouter:consumeSnapshot() -- 442
	local kbm = self.kbm:sample( -- 443
		input:getStageViewport(), -- 443
		safeDt -- 443
	) -- 443
	local suppressMouse = touch.suppressSyntheticMouse or touch.mouseConsumedByOverlay -- 445
	local realMouseActive = not suppressMouse and (kbm.mouseMoved or kbm.mouseClicked and kbm.mouseInsideStage) -- 446
	if kbm.anyKb or realMouseActive or gp.hadGamepadInput or touch.hadRealTouch then -- 446
		input.userInteracted = true -- 449
	end -- 449
	if self.settings.modePref ~= "auto" then -- 449
		input:setInputMode(self.settings.modePref) -- 453
	elseif gp.hadGamepadInput then -- 453
		input:setInputMode("gamepad") -- 455
	elseif touch.hadGameplayTouch then -- 455
		input:setInputMode("touch") -- 457
	elseif kbm.anyKb or realMouseActive then -- 457
		input:setInputMode("kbm") -- 459
	elseif touch.hadUiTouch and input.inputMode == "kbm" then -- 459
		input:setInputMode("touch") -- 461
	end -- 461
	local kbmCrouchHeld = kbm.crouch -- 465
	if self.settings.crouchToggle then -- 465
		if kbm.crouchPressed then -- 465
			self.crouchLatched = not self.crouchLatched -- 468
		end -- 468
		if kbm.jump or gp.jumpHeld or touch.jumpHeld then -- 468
			self.crouchLatched = false -- 471
		end -- 471
		kbmCrouchHeld = self.crouchLatched -- 473
	else -- 473
		self.crouchLatched = false -- 475
	end -- 475
	local kbmRetryTriggered = false -- 478
	if kbm.retry then -- 478
		self.retryHoldSec = self.retryHoldSec + safeDt -- 480
		if self.retryHoldSec >= RETRY_HOLD_DURATION and not self.retryFired then -- 480
			self.retryFired = true -- 482
			kbmRetryTriggered = true -- 483
		end -- 483
	else -- 483
		self.retryHoldSec = 0 -- 486
		self.retryFired = false -- 487
	end -- 487
	local kbmRetryHold = not self.retryFired and self.retryHoldSec > RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - RETRY_HOLD_DEADZONE) / (RETRY_HOLD_DURATION - RETRY_HOLD_DEADZONE)) or 0 -- 489
	input.moveX = kbm.moveX ~= 0 and kbm.moveX or (gp.moveX ~= 0 and gp.moveX or touch.moveX) -- 493
	input.moveY = kbm.moveY ~= 0 and kbm.moveY or (gp.moveY ~= 0 and gp.moveY or touch.moveY) -- 494
	local allowMouseFire = not suppressMouse and input.inputMode == "kbm" and kbm.mouseInsideStage -- 496
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or gp.fireHeld or touch.fireHeld -- 497
	input:applyKeyHeld( -- 499
		kbm.jump or gp.jumpHeld or touch.jumpHeld, -- 500
		kbmCrouchHeld or gp.crouchHeld or touch.crouchHeld, -- 501
		kbm.cover or gp.coverHeld or touch.coverHeld, -- 502
		kbm.interact or gp.interactHeld or touch.interactHeld, -- 503
		kbm.aim or gp.aimHeld or touch.aimHeld, -- 504
		rawFireHeld, -- 505
		kbm.flare or gp.flareHeld, -- 506
		kbm.pause, -- 507
		false, -- 508
		kbm.toggleView, -- 509
		kbm.tab -- 510
	) -- 510
	input:resetFrameSignals() -- 513
	input.uiWheelY = kbm.mouseWheelY -- 514
	input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 515
	input.retryTapPressed = kbm.retryTapPressed -- 516
	if kbm.pausePressed then -- 516
		input.pause.pressed = true -- 517
	end -- 517
	if kbmRetryTriggered then -- 517
		input.retry.pressed = true -- 518
	end -- 518
	input.navUp = kbm.navUp -- 521
	input.navDown = kbm.navDown -- 522
	input.navLeft = kbm.navLeft -- 523
	input.navRight = kbm.navRight -- 524
	input.navConfirm = kbm.navConfirm -- 525
	input.craftConfirm = kbm.uiConfirmWithE -- 526
	input.craftCancel = kbm.uiBackSpace -- 527
	local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 528
	local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 529
	if kCol ~= 0 or kRow ~= 0 then -- 529
		input.reloadDirCol = kCol -- 531
		input.reloadDirRow = kRow -- 532
		input.reloadStepEdge = true -- 533
		input.reloadAutoStep = false -- 534
	end -- 534
	input.reloadConfirm = kbm.uiConfirmWithE -- 536
	input.reloadReset = kbm.uiBackSpace -- 537
	if gp.jumpPressed then -- 537
		input.jump.pressed = true -- 539
	end -- 539
	if gp.crouchPressed then -- 539
		input.crouch.pressed = true -- 540
	end -- 540
	if gp.interactPressed then -- 540
		input.interact.pressed = true -- 541
	end -- 541
	if gp.aimPressed then -- 541
		input.aim.pressed = true -- 542
	end -- 542
	if gp.firePressed then -- 542
		input.fire.pressed = true -- 543
	end -- 543
	if gp.flarePressed then -- 543
		input.flare.pressed = true -- 544
	end -- 544
	if gp.pausePressed then -- 544
		input.pause.pressed = true -- 545
	end -- 545
	if gp.retryPressed then -- 545
		input.retry.pressed = true -- 546
	end -- 546
	if gp.artifactPressed then -- 546
		input.artifactTogglePressed = true -- 547
	end -- 547
	if gp.anyButtonPressed then -- 547
		input.splashSkipPressed = true -- 548
	end -- 548
	if gp.bottleCanceled then -- 548
		input.bottleCanceled = true -- 550
		input.aim.held = false -- 551
		input.aim.pressed = false -- 552
		input.aim.released = false -- 553
	end -- 553
	if gp.navUp then -- 553
		input.navUp = true -- 555
	end -- 555
	if gp.navDown then -- 555
		input.navDown = true -- 556
	end -- 556
	if gp.navLeft then -- 556
		input.navLeft = true -- 557
	end -- 557
	if gp.navRight then -- 557
		input.navRight = true -- 558
	end -- 558
	if gp.navConfirm then -- 558
		input.navConfirm = true -- 560
		input.craftConfirm = true -- 561
	end -- 561
	if gp.navBack then -- 561
		input.navBack = true -- 564
		input.craftCancel = true -- 565
	end -- 565
	input.navPrevTab = gp.navPrevTab -- 567
	input.navNextTab = gp.navNextTab -- 568
	if gp.reloadStepEdge then -- 568
		input.reloadDirCol = gp.reloadDirCol -- 570
		input.reloadDirRow = gp.reloadDirRow -- 571
		input.reloadStepEdge = true -- 572
		input.reloadAutoStep = gp.reloadAutoStep -- 573
	end -- 573
	if gp.reloadConfirm then -- 573
		input.reloadConfirm = true -- 575
	end -- 575
	if gp.reloadReset then -- 575
		input.reloadReset = true -- 576
	end -- 576
	input.talentDelta = gp.talentDelta -- 577
	input.talentConfirm = gp.talentConfirm -- 578
	input.retryHoldProgress = math.max(kbmRetryHold, gp.retryHoldProgress) -- 579
	if touch.jumpPressed then -- 579
		input.jump.pressed = true -- 581
	end -- 581
	if touch.interactPressed then -- 581
		input.interact.pressed = true -- 582
	end -- 582
	if touch.firePressed then -- 582
		input.fire.pressed = true -- 583
	end -- 583
	if touch.flarePressed then -- 583
		input.flare.pressed = true -- 584
	end -- 584
	if touch.pausePressed then -- 584
		input.pause.pressed = true -- 585
	end -- 585
	if touch.retryPressed then -- 585
		input.retry.pressed = true -- 586
	end -- 586
	if touch.artifactPressed then -- 586
		input.artifactTogglePressed = true -- 587
	end -- 587
	if touch.mutePressed then -- 587
		input.muteTogglePressed = true -- 588
	end -- 588
	if touch.fullscreenPressed then -- 588
		input.fullscreenTogglePressed = true -- 589
	end -- 589
	if touch.anyTapBegan then -- 589
		input.splashSkipPressed = true -- 590
	end -- 590
	if touch.zoneTap ~= "" then -- 590
		input.touchZoneTap = touch.zoneTap -- 591
	end -- 591
	if touch.navUp then -- 591
		input.navUp = true -- 592
	end -- 592
	if touch.navDown then -- 592
		input.navDown = true -- 593
	end -- 593
	if touch.navLeft then -- 593
		input.navLeft = true -- 594
	end -- 594
	if touch.navRight then -- 594
		input.navRight = true -- 595
	end -- 595
	if touch.navConfirm then -- 595
		input.navConfirm = true -- 597
		input.craftConfirm = true -- 598
	end -- 598
	if touch.navBack then -- 598
		input.navBack = true -- 601
		input.craftCancel = true -- 602
	end -- 602
	if touch.bottleCanceled then -- 602
		input.bottleCanceled = true -- 605
		input.aim.held = false -- 606
		input.aim.pressed = false -- 607
		input.aim.released = false -- 608
	end -- 608
	if not suppressMouse and input.inputMode == "kbm" and (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 608
		input.bottleCanceled = true -- 612
	end -- 612
	input:applyPickRoom(kbm.pick) -- 615
	input.frameInteractPressed = input.interact.pressed -- 616
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 616
		input.uiX = touch.uiX -- 619
		input.uiY = touch.uiY -- 620
		input.uiDx = touch.uiDx -- 621
		input.uiDy = touch.uiDy -- 622
		input.uiInside = touch.uiInside -- 623
		input.uiHeld = touch.uiHeld -- 624
		input.uiPressed = touch.uiPressed -- 625
		input.uiReleased = touch.uiReleased -- 626
		input.uiRightPressed = false -- 627
		if touch.uiHeld or touch.uiPressed then -- 627
			input.mdx = touch.uiDx -- 629
			input.mdy = touch.uiDy -- 630
			input.mx = touch.uiX -- 631
			input.my = touch.uiY -- 632
			input.inside = true -- 633
		elseif touch.hasAim then -- 633
			input.mdx = touch.aimX - input.mx -- 635
			input.mdy = touch.aimY - input.my -- 636
			input.mx = touch.aimX -- 637
			input.my = touch.aimY -- 638
			input.inside = true -- 639
		else -- 639
			input.mdx = 0 -- 641
			input.mdy = 0 -- 642
			input.inside = touch.uiInside -- 643
		end -- 643
		return -- 645
	end -- 645
	if input.inputMode == "gamepad" then -- 645
		if gp.hasAim then -- 645
			input.mdx = gp.aimX - input.mx -- 650
			input.mdy = gp.aimY - input.my -- 651
			input.mx = gp.aimX -- 652
			input.my = gp.aimY -- 653
			input.inside = true -- 654
		else -- 654
			input.mdx = 0 -- 656
			input.mdy = 0 -- 657
			input.inside = false -- 658
		end -- 658
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 658
			input.uiDx = kbm.mouseStageX - input.uiX -- 661
			input.uiDy = kbm.mouseStageY - input.uiY -- 662
			input.uiX = kbm.mouseStageX -- 663
			input.uiY = kbm.mouseStageY -- 664
			input.uiInside = true -- 665
			input.uiHeld = kbm.mouseLeft -- 666
			input.uiPressed = kbm.mouseLeftPressed -- 667
			input.uiReleased = kbm.mouseLeftReleased -- 668
			input.uiRightPressed = kbm.mouseRightPressed -- 669
		else -- 669
			input.uiX = input.mx -- 671
			input.uiY = input.my -- 672
			input.uiDx = 0 -- 673
			input.uiDy = 0 -- 674
			input.uiInside = false -- 675
			input.uiHeld = false -- 676
			input.uiPressed = false -- 677
			input.uiReleased = false -- 678
			input.uiRightPressed = false -- 679
		end -- 679
		return -- 681
	end -- 681
	if input.inputMode == "touch" then -- 681
		if touch.hasAim then -- 681
			input.mdx = touch.aimX - input.mx -- 686
			input.mdy = touch.aimY - input.my -- 687
			input.mx = touch.aimX -- 688
			input.my = touch.aimY -- 689
			input.inside = true -- 690
		else -- 690
			input.mdx = 0 -- 692
			input.mdy = 0 -- 693
			input.inside = false -- 694
		end -- 694
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 694
			input.uiDx = kbm.mouseStageX - input.uiX -- 697
			input.uiDy = kbm.mouseStageY - input.uiY -- 698
			input.uiX = kbm.mouseStageX -- 699
			input.uiY = kbm.mouseStageY -- 700
			input.uiInside = true -- 701
			input.uiHeld = kbm.mouseLeft -- 702
			input.uiPressed = kbm.mouseLeftPressed -- 703
			input.uiReleased = kbm.mouseLeftReleased -- 704
			input.uiRightPressed = kbm.mouseRightPressed -- 705
		else -- 705
			input.uiDx = 0 -- 707
			input.uiDy = 0 -- 708
			input.uiInside = false -- 709
			input.uiHeld = false -- 710
			input.uiPressed = false -- 711
			input.uiReleased = false -- 712
			input.uiRightPressed = false -- 713
		end -- 713
		return -- 715
	end -- 715
	input.mdx = kbm.mouseStageX - input.mx -- 718
	input.mdy = kbm.mouseStageY - input.my -- 719
	input.mx = kbm.mouseStageX -- 720
	input.my = kbm.mouseStageY -- 721
	input.inside = kbm.mouseInsideStage -- 722
	input.uiX = kbm.mouseStageX -- 724
	input.uiY = kbm.mouseStageY -- 725
	input.uiDx = input.mdx -- 726
	input.uiDy = input.mdy -- 727
	input.uiInside = kbm.mouseInsideStage -- 728
	input.uiHeld = not suppressMouse and kbm.mouseLeft and kbm.mouseInsideStage -- 729
	input.uiPressed = not suppressMouse and kbm.mouseLeftPressed and kbm.mouseInsideStage -- 730
	input.uiReleased = not suppressMouse and kbm.mouseLeftReleased -- 731
	input.uiRightPressed = not suppressMouse and kbm.mouseRightPressed and kbm.mouseInsideStage -- 732
end -- 438
____exports.TARGET = { -- 736
	id = "web", -- 737
	supportsKbm = true, -- 738
	supportsTouch = true, -- 739
	supportsGamepad = true, -- 740
	supportsPortrait = true, -- 741
	defaultInputMode = "kbm", -- 742
	supportedModes = {"kbm", "touch", "gamepad"}, -- 743
	modePrefOrder = MODE_PREF_ORDER, -- 744
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 745
	getPlatformCaps = function(self) -- 751
		local cfg = getReleaseConfig() -- 752
		local ____temp_7 -- 765
		if cfg ~= nil and cfg.isRelease ~= nil then -- 765
			____temp_7 = cfg.isRelease == true -- 765
		else -- 765
			____temp_7 = true -- 765
		end -- 765
		return { -- 753
			kind = "web", -- 754
			target = "web", -- 755
			isDesktop = false, -- 756
			isMobile = false, -- 757
			isWeb = true, -- 758
			isStandaloneAndroidApk = false, -- 759
			canToggleFullscreen = true, -- 760
			canQuit = false, -- 761
			hasBackButton = false, -- 762
			supportsHaptics = false, -- 763
			needsAudioUnlock = true, -- 764
			isRelease = ____temp_7, -- 765
			defaultInputMode = "kbm" -- 766
		} -- 766
	end, -- 751
	canToggleFullscreen = function(self) -- 770
		return true -- 771
	end, -- 770
	canQuitApp = function(self) -- 774
		return false -- 775
	end, -- 774
	isReleaseMode = function(self) -- 778
		local cfg = getReleaseConfig() -- 779
		if cfg ~= nil and cfg.isRelease ~= nil then -- 779
			return cfg.isRelease == true -- 781
		end -- 781
		return true -- 783
	end, -- 778
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 786
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 787
	end, -- 786
	triggerHaptics = function(self, seconds, enabled) -- 790
		triggerMobileHaptics(seconds, enabled) -- 791
	end, -- 790
	keyTagFor = function(self, action, mode, layout) -- 794
		return keyTagWeb(action, mode, layout) -- 795
	end, -- 794
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 798
		return adaptWorldKeyTagWeb(rawKeyTag, mode) -- 799
	end, -- 798
	adaptHintSentence = function(self, text, mode, layout) -- 802
		return adaptHintSentenceWeb(text, mode, layout) -- 803
	end, -- 802
	controlsGuideRows = function(self, tab) -- 806
		if tab == "gamepad" then -- 806
			return GUIDE_GAMEPAD -- 807
		end -- 807
		if tab == "touch" then -- 807
			return GUIDE_TOUCH -- 808
		end -- 808
		return GUIDE_KBM -- 809
	end, -- 806
	splashSkipHint = function(self, mode, layout) -- 812
		if mode == "touch" then -- 812
			return "轻触跳过" -- 813
		end -- 813
		if mode == "gamepad" then -- 813
			return keyTagWeb("confirm", "gamepad", layout) .. " / START  跳过" -- 814
		end -- 814
		return "点击 / ESC / SPACE  跳过" -- 815
	end, -- 812
	titleFooterHint = function(self, mode, layout) -- 818
		if mode == "gamepad" then -- 818
			return ("左摇杆 / 十字键择项   ·   " .. keyTagWeb("confirm", "gamepad", layout)) .. " 或点选启程" -- 820
		end -- 820
		if mode == "touch" then -- 820
			return "轻触择项启程   ·   支持键鼠与手柄" -- 822
		end -- 822
		return "上下/滚轮择项   ·   回车或左键启程" -- 823
	end, -- 818
	chapterFooterHint = function(self, mode, confirmTag) -- 826
		if mode == "gamepad" then -- 826
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 827
		end -- 827
		if mode == "touch" then -- 827
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 828
		end -- 828
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 829
	end, -- 826
	pauseFooterHint = function(self, mode, layout) -- 832
		if mode == "gamepad" then -- 832
			return ((keyTagWeb("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagWeb("confirm", "gamepad", layout)) .. " 确认" -- 834
		end -- 834
		if mode == "touch" then -- 834
			return "轻触确认   ·   点「继续游戏」续行" -- 836
		end -- 836
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 837
	end, -- 832
	settingsFooterHint = function(self, mode, layout) -- 840
		if mode == "gamepad" then -- 840
			return ((("左右或 " .. keyTagWeb("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回暂停" -- 842
		end -- 842
		if mode == "touch" then -- 842
			return "轻触任意条目切换   ·   设置自动保存" -- 844
		end -- 844
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 845
	end, -- 840
	controlsFooterRightHint = function(self, mode) -- 848
		if mode == "gamepad" then -- 848
			return "LB / RB 或左右切换键位图" -- 849
		end -- 849
		if mode == "touch" then -- 849
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 850
		end -- 850
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏 · 鼠标右键返回" -- 851
	end, -- 848
	epilogueFooterHint = function(self, mode, layout) -- 854
		if mode == "gamepad" then -- 854
			return ((keyTagWeb("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回标题" -- 856
		end -- 856
		if mode == "touch" then -- 856
			return "轻触任一入口继续" -- 858
		end -- 858
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 859
	end, -- 854
	settingsRows = function(self) -- 862
		return WEB_SETTINGS_ROWS -- 863
	end, -- 862
	settingsPauseLabel = function(self, settings) -- 866
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 867
	end, -- 866
	settingsHeaderTitle = function(self) -- 870
		return "操控与声音" -- 871
	end, -- 870
	settingsHeaderSummary = function(self, activeMode) -- 874
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 875
	end, -- 874
	settingsValueText = function(self, rowId, settings, activeMode) -- 878
		if rowId == "modePref" then -- 878
			return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 880
		end -- 880
		if rowId == "aimAssist" then -- 880
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 884
		end -- 884
		if rowId == "gpLayout" then -- 884
			return layoutLabelOf(settings.gamepadLayout) -- 885
		end -- 885
		if rowId == "crouchMode" then -- 885
			return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 886
		end -- 886
		if rowId == "touchOpacity" then -- 886
			return opacityLabelOf(settings.touchOpacity) -- 887
		end -- 887
		if rowId == "touchScale" then -- 887
			return scaleLabelOf(settings.touchScale) -- 888
		end -- 888
		if rowId == "haptics" then -- 888
			return settings.haptics and "开（仅移动端生效）" or "关" -- 889
		end -- 889
		if rowId == "aspectMode" then -- 889
			return aspectModeLabelOf(settings.aspectMode) -- 890
		end -- 890
		if rowId == "fullscreen" then -- 890
			return App.fullScreen and "全屏" or "窗口" -- 891
		end -- 891
		if rowId == "assistHints" then -- 891
			return settings.assistHints and "开" or "关" -- 892
		end -- 892
		return volumeSettingText(rowId, settings) -- 893
	end, -- 878
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 896
		if rowId == "back" then -- 896
			return "back" -- 902
		end -- 902
		if rowId == "fullscreen" then -- 902
			return "display" -- 903
		end -- 903
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 904
		local wrap = math.abs(delta) >= 2 -- 905
		if rowId == "modePref" then -- 905
			input:cycleModePref(step) -- 907
			return "control" -- 908
		end -- 908
		if rowId == "aimAssist" then -- 908
			settings.aimAssist = not settings.aimAssist -- 911
			saveControlSettings(settings) -- 912
			return "control" -- 913
		end -- 913
		if rowId == "gpLayout" then -- 913
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 916
			input.gamepadLayout = settings.gamepadLayout -- 917
			saveControlSettings(settings) -- 918
			return "control" -- 919
		end -- 919
		if rowId == "crouchMode" then -- 919
			settings.crouchToggle = not settings.crouchToggle -- 922
			saveControlSettings(settings) -- 923
			return "control" -- 924
		end -- 924
		if rowId == "touchOpacity" then -- 924
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 927
			saveControlSettings(settings) -- 928
			return "control" -- 929
		end -- 929
		if rowId == "touchScale" then -- 929
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 932
			saveControlSettings(settings) -- 933
			return "control" -- 934
		end -- 934
		if rowId == "haptics" then -- 934
			settings.haptics = not settings.haptics -- 937
			saveControlSettings(settings) -- 938
			return "control" -- 939
		end -- 939
		if rowId == "aspectMode" then -- 939
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 942
			saveControlSettings(settings) -- 943
			return "viewport" -- 944
		end -- 944
		if rowId == "assistHints" then -- 944
			settings.assistHints = not settings.assistHints -- 947
			saveControlSettings(settings) -- 948
			return "assist" -- 949
		end -- 949
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 949
			return "audio" -- 951
		end -- 951
		return "none" -- 952
	end, -- 896
	createDriver = function(self, settings) -- 955
		return __TS__New(WebInputDriver, settings) -- 956
	end -- 955
} -- 955
return ____exports -- 955