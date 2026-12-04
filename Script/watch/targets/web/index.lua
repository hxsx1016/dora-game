-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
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
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 22
local layoutLabelOf = ____controls_config.layoutLabelOf -- 23
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 24
local nextStepValue = ____controls_config.nextStepValue -- 25
local opacityLabelOf = ____controls_config.opacityLabelOf -- 26
local saveControlSettings = ____controls_config.saveControlSettings -- 27
local scaleLabelOf = ____controls_config.scaleLabelOf -- 28
local volumeSettingText = ____controls_config.volumeSettingText -- 29
local ____target_types = require("Script.watch.target_types") -- 32
local getReleaseConfig = ____target_types.getReleaseConfig -- 45
local WEB_SETTINGS_ROWS = { -- 48
	{id = "modePref", title = "操作模式"}, -- 49
	{id = "aimAssist", title = "瞄准磁吸"}, -- 50
	{id = "gpLayout", title = "手柄确认键"}, -- 51
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 52
	{id = "touchOpacity", title = "触控按键透度"}, -- 53
	{id = "touchScale", title = "触控按键大小"}, -- 54
	{id = "haptics", title = "触觉震动反馈"}, -- 55
	{id = "masterVol", title = "主音量"}, -- 56
	{id = "bgmVol", title = "音乐音量"}, -- 57
	{id = "sfxVol", title = "音效与环境"}, -- 58
	{id = "voiceVol", title = "人声音量"}, -- 59
	{id = "back", title = "返回暂歇菜单"} -- 60
} -- 60
local GUIDE_KBM = {subtitle = "键鼠操作说明 · 全平台通用", soldierRows = { -- 63
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 66
	{"鼠标 + 左键 / Q", "瞄准发射火铳 · Q 随时开换弹盘"}, -- 67
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 68
	{"E / 1·2·3", "交互推车工台 · 数字键选护送本领"}, -- 69
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 70
	{"ESC / R / T", "暂歇菜单 / 重试检查点 / 切神器"} -- 71
}, childRows = { -- 73
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 74
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 75
	{"按住 C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 76
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 77
	{"E", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 78
	{"F 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 79
}} -- 79
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 全平台通用", soldierRows = { -- 83
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 86
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 87
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 88
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 89
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 90
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 91
}, childRows = { -- 93
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 94
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 95
	{"A 键", "跳跃攀上石阶与矮台"}, -- 96
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 97
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 98
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 99
}} -- 99
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 103
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 106
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 107
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 108
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 109
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 110
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 111
}, childRows = { -- 113
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 114
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 115
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 116
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 117
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 118
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，竖屏自动展掌机台"} -- 119
}} -- 119
local function keyTagWeb(action, mode, layout) -- 123
	if mode == "gamepad" then -- 124
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 125
		local backBtn = layout == "nintendo" and "A" or "B" -- 126
		if action == "interact" then -- 127
			return "Y / RB" -- 127
		end -- 127
		if action == "jump" then -- 128
			return "A" -- 128
		end -- 128
		if action == "crouch" then -- 129
			return "B" -- 129
		end -- 129
		if action == "cover" then -- 130
			return "LT / LB" -- 130
		end -- 130
		if action == "fire" then -- 131
			return "RT / X" -- 131
		end -- 131
		if action == "aim" then -- 132
			return "RT / X" -- 132
		end -- 132
		if action == "pause" then -- 133
			return "START" -- 133
		end -- 133
		if action == "retry" then -- 134
			return "长按 BACK" -- 134
		end -- 134
		if action == "confirm" then -- 135
			return confirmBtn -- 135
		end -- 135
		if action == "back" then -- 136
			return backBtn -- 136
		end -- 136
		return "L3" -- 137
	end -- 137
	if mode == "touch" then -- 139
		if action == "interact" then -- 140
			return "点按" -- 140
		end -- 140
		if action == "jump" then -- 141
			return "跳/滚" -- 141
		end -- 141
		if action == "crouch" then -- 142
			return "蹲伏" -- 142
		end -- 142
		if action == "cover" then -- 143
			return "掩体" -- 143
		end -- 143
		if action == "fire" then -- 144
			return "开火" -- 144
		end -- 144
		if action == "aim" then -- 145
			return "拖投瓶" -- 145
		end -- 145
		if action == "pause" then -- 146
			return "暂歇" -- 146
		end -- 146
		if action == "retry" then -- 147
			return "重试" -- 147
		end -- 147
		if action == "confirm" then -- 148
			return "点选" -- 148
		end -- 148
		if action == "back" then -- 149
			return "返回" -- 149
		end -- 149
		return "穿梭" -- 150
	end -- 150
	if action == "interact" then -- 152
		return "E" -- 152
	end -- 152
	if action == "jump" then -- 153
		return "SPACE" -- 153
	end -- 153
	if action == "crouch" then -- 154
		return "CTRL" -- 154
	end -- 154
	if action == "cover" then -- 155
		return "SHIFT" -- 155
	end -- 155
	if action == "fire" then -- 156
		return "左键" -- 156
	end -- 156
	if action == "aim" then -- 157
		return "F" -- 157
	end -- 157
	if action == "pause" then -- 158
		return "ESC" -- 158
	end -- 158
	if action == "retry" then -- 159
		return "R" -- 159
	end -- 159
	if action == "confirm" then -- 160
		return "ENTER" -- 160
	end -- 160
	if action == "back" then -- 161
		return "ESC" -- 161
	end -- 161
	return "T" -- 162
end -- 123
local function adaptWorldKeyTagWeb(rawKeyTag, mode) -- 165
	if mode == "kbm" then -- 166
		return rawKeyTag -- 166
	end -- 166
	if mode == "gamepad" then -- 167
		if rawKeyTag == "E" then -- 168
			return "Y" -- 168
		end -- 168
		if rawKeyTag == "按住 E" then -- 169
			return "按住 Y" -- 169
		end -- 169
		if rawKeyTag == "松开再按住 E" then -- 170
			return "松开再按 Y" -- 170
		end -- 170
		if rawKeyTag == "按住 E + D" then -- 171
			return "按住 Y + 右" -- 171
		end -- 171
		if rawKeyTag == "E 握柄 + D" then -- 172
			return "Y 握柄 + 右" -- 172
		end -- 172
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 173
			return "RT / X" -- 173
		end -- 173
		if rawKeyTag == "按住 F" then -- 174
			return "按住 RT" -- 174
		end -- 174
		if rawKeyTag == "松开 F" then -- 175
			return "松开 RT" -- 175
		end -- 175
		if rawKeyTag == "按住 Ctrl" then -- 176
			return "按住 B" -- 176
		end -- 176
		if rawKeyTag == "按住 Shift" then -- 177
			return "按住 LT" -- 177
		end -- 177
		if rawKeyTag == "连线" then -- 178
			return "摇杆/触屏连线" -- 178
		end -- 178
		if rawKeyTag == "→" then -- 179
			return "右推摇杆" -- 179
		end -- 179
		return rawKeyTag -- 180
	end -- 180
	if rawKeyTag == "E" then -- 182
		return "轻触" -- 182
	end -- 182
	if rawKeyTag == "按住 E" then -- 183
		return "长按交互" -- 183
	end -- 183
	if rawKeyTag == "松开再按住 E" then -- 184
		return "松开再长按" -- 184
	end -- 184
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 185
		return "点推车+摇杆" -- 185
	end -- 185
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 186
		return "开火" -- 186
	end -- 186
	if rawKeyTag == "按住 F" then -- 187
		return "拖投瓶" -- 187
	end -- 187
	if rawKeyTag == "松开 F" then -- 188
		return "松手投" -- 188
	end -- 188
	if rawKeyTag == "按住 Ctrl" then -- 189
		return "点蹲伏" -- 189
	end -- 189
	if rawKeyTag == "按住 Shift" then -- 190
		return "点掩体" -- 190
	end -- 190
	if rawKeyTag == "连线" then -- 191
		return "一笔划连" -- 191
	end -- 191
	return rawKeyTag -- 192
end -- 165
local function adaptHintSentenceWeb(text, mode, layout) -- 195
	if mode == "kbm" or text == "" then -- 196
		return text -- 196
	end -- 196
	if mode == "gamepad" then -- 197
		local backBtn = layout == "nintendo" and "A" or "B" -- 198
		return table.concat( -- 199
			__TS__StringSplit( -- 199
				table.concat( -- 199
					__TS__StringSplit( -- 199
						table.concat( -- 199
							__TS__StringSplit( -- 199
								table.concat( -- 199
									__TS__StringSplit( -- 199
										table.concat( -- 199
											__TS__StringSplit( -- 199
												table.concat( -- 199
													__TS__StringSplit( -- 199
														table.concat( -- 199
															__TS__StringSplit( -- 199
																table.concat( -- 199
																	__TS__StringSplit( -- 199
																		table.concat( -- 199
																			__TS__StringSplit( -- 199
																				table.concat( -- 199
																					__TS__StringSplit( -- 199
																						table.concat( -- 199
																							__TS__StringSplit( -- 199
																								table.concat( -- 199
																									__TS__StringSplit( -- 199
																										table.concat( -- 199
																											__TS__StringSplit( -- 199
																												table.concat( -- 199
																													__TS__StringSplit( -- 199
																														table.concat( -- 199
																															__TS__StringSplit( -- 199
																																table.concat( -- 199
																																	__TS__StringSplit( -- 199
																																		table.concat( -- 199
																																			__TS__StringSplit( -- 199
																																				table.concat( -- 199
																																					__TS__StringSplit( -- 199
																																						table.concat( -- 199
																																							__TS__StringSplit( -- 199
																																								table.concat( -- 199
																																									__TS__StringSplit( -- 199
																																										table.concat( -- 199
																																											__TS__StringSplit(text, "[SHIFT]"), -- 199
																																											"[LT/LB]" -- 200
																																										), -- 200
																																										"[CTRL]" -- 201
																																									), -- 201
																																									"[B]" -- 201
																																								), -- 201
																																								"[E]+[D]" -- 202
																																							), -- 202
																																							"[Y]+右推" -- 202
																																						), -- 202
																																						"[E]" -- 203
																																					), -- 203
																																					"[Y]" -- 203
																																				), -- 203
																																				"[F]" -- 204
																																			), -- 204
																																			"[RT/X]" -- 204
																																		), -- 204
																																		"[SPACE]" -- 205
																																	), -- 205
																																	"[A]" -- 205
																																), -- 205
																																"[W/S]" -- 206
																															), -- 206
																															"左摇杆上下" -- 206
																														), -- 206
																														"[A/D]" -- 207
																													), -- 207
																													"左摇杆左右" -- 207
																												), -- 207
																												"[W]" -- 208
																											), -- 208
																											"左摇杆向上" -- 208
																										), -- 208
																										"[S]" -- 209
																									), -- 209
																									"左摇杆向下" -- 209
																								), -- 209
																								"[ESC]" -- 210
																							), -- 210
																							"[START]" -- 210
																						), -- 210
																						"[R]" -- 211
																					), -- 211
																					"长按 [BACK]" -- 211
																				), -- 211
																				"鼠标瞄准，左键发射火铳" -- 212
																			), -- 212
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 212
																		), -- 212
																		"左键先手击倒" -- 213
																	), -- 213
																	"按 [RT/X] 先手击倒" -- 213
																), -- 213
																"左键发射火铳" -- 214
															), -- 214
															"按 [RT/X] 发射火铳" -- 214
														), -- 214
														"左键发铳" -- 215
													), -- 215
													"按 [RT/X] 发铳" -- 215
												), -- 215
												"按 E 再次启程" -- 216
											), -- 216
											"按 Y 再次启程" -- 216
										), -- 216
										"按住 E" -- 217
									), -- 217
									"按住 Y" -- 217
								), -- 217
								"方向键" -- 218
							), -- 218
							"左摇杆" -- 218
						), -- 218
						"Esc 暂歇" -- 219
					), -- 219
					"START 暂歇" -- 219
				), -- 219
				"返回" -- 220
			), -- 220
			("按 " .. backBtn) .. " 返回" or "," -- 220
		) -- 220
	end -- 220
	return table.concat( -- 222
		__TS__StringSplit( -- 222
			table.concat( -- 222
				__TS__StringSplit( -- 222
					table.concat( -- 222
						__TS__StringSplit( -- 222
							table.concat( -- 222
								__TS__StringSplit( -- 222
									table.concat( -- 222
										__TS__StringSplit( -- 222
											table.concat( -- 222
												__TS__StringSplit( -- 222
													table.concat( -- 222
														__TS__StringSplit( -- 222
															table.concat( -- 222
																__TS__StringSplit( -- 222
																	table.concat( -- 222
																		__TS__StringSplit( -- 222
																			table.concat( -- 222
																				__TS__StringSplit( -- 222
																					table.concat( -- 222
																						__TS__StringSplit( -- 222
																							table.concat( -- 222
																								__TS__StringSplit( -- 222
																									table.concat( -- 222
																										__TS__StringSplit( -- 222
																											table.concat( -- 222
																												__TS__StringSplit( -- 222
																													table.concat( -- 222
																														__TS__StringSplit( -- 222
																															table.concat( -- 222
																																__TS__StringSplit( -- 222
																																	table.concat( -- 222
																																		__TS__StringSplit( -- 222
																																			table.concat( -- 222
																																				__TS__StringSplit( -- 222
																																					table.concat( -- 222
																																						__TS__StringSplit( -- 222
																																							table.concat( -- 222
																																								__TS__StringSplit( -- 222
																																									table.concat( -- 222
																																										__TS__StringSplit( -- 222
																																											table.concat( -- 222
																																												__TS__StringSplit( -- 222
																																													table.concat( -- 222
																																														__TS__StringSplit( -- 222
																																															table.concat( -- 222
																																																__TS__StringSplit( -- 222
																																																	table.concat( -- 222
																																																		__TS__StringSplit( -- 222
																																																			table.concat( -- 222
																																																				__TS__StringSplit( -- 222
																																																					table.concat( -- 222
																																																						__TS__StringSplit( -- 222
																																																							table.concat( -- 222
																																																								__TS__StringSplit( -- 222
																																																									table.concat( -- 222
																																																										__TS__StringSplit( -- 222
																																																											table.concat( -- 222
																																																												__TS__StringSplit( -- 222
																																																													table.concat( -- 222
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 222
																																																														"点按推/拉车并推摇杆" -- 223
																																																													), -- 223
																																																													"[E]+[D]" -- 224
																																																												), -- 224
																																																												"推/拉车并推摇杆" -- 224
																																																											), -- 224
																																																											"速按 [CTRL]" -- 225
																																																										), -- 225
																																																										"点按「蹲伏」" -- 225
																																																									), -- 225
																																																									"按住 [CTRL]" -- 226
																																																								), -- 226
																																																								"点按「蹲伏」" -- 226
																																																							), -- 226
																																																							"按 [CTRL]" -- 227
																																																						), -- 227
																																																						"点按「蹲伏」" -- 227
																																																					), -- 227
																																																					"[CTRL]" -- 228
																																																				), -- 228
																																																				"「蹲伏」" -- 228
																																																			), -- 228
																																																			"按住 [SHIFT]" -- 229
																																																		), -- 229
																																																		"点按「轻步/掩体」" -- 229
																																																	), -- 229
																																																	"[SHIFT]" -- 230
																																																), -- 230
																																																"「轻步/掩体」" -- 230
																																															), -- 230
																																															"按住 [F]" -- 231
																																														), -- 231
																																														"按住「投瓶」拖拽" -- 231
																																													), -- 231
																																													"[F]" -- 232
																																												), -- 232
																																												"「投瓶」" -- 232
																																											), -- 232
																																											"按住 E" -- 233
																																										), -- 233
																																										"长按「交互」" -- 233
																																									), -- 233
																																									"按 [E]" -- 234
																																								), -- 234
																																								"点按「交互」" -- 234
																																							), -- 234
																																							"[E]" -- 235
																																						), -- 235
																																						"「交互」" -- 235
																																					), -- 235
																																					"方向键" -- 236
																																				), -- 236
																																				"左下摇杆" -- 236
																																			), -- 236
																																			"按 [ESC]" -- 237
																																		), -- 237
																																		"轻触右上「暂歇」" -- 237
																																	), -- 237
																																	"[ESC]" -- 238
																																), -- 238
																																"右上「暂歇」" -- 238
																															), -- 238
																															"按 [SPACE]" -- 239
																														), -- 239
																														"点按「翻滚/跳跃」" -- 239
																													), -- 239
																													"[SPACE]" -- 240
																												), -- 240
																												"「翻滚/跳跃」" -- 240
																											), -- 240
																											"按 [R]" -- 241
																										), -- 241
																										"在暂歇菜单重试" -- 241
																									), -- 241
																									"[A/D]" -- 242
																								), -- 242
																								"左下摇杆" -- 242
																							), -- 242
																							"[W/S]" -- 243
																						), -- 243
																						"摇杆上下" -- 243
																					), -- 243
																					"[W]" -- 244
																				), -- 244
																				"摇杆向上" -- 244
																			), -- 244
																			"[S]" -- 245
																		), -- 245
																		"摇杆向下" -- 245
																	), -- 245
																	"鼠标瞄准，左键发射火铳" -- 246
																), -- 246
																"点屏或拖「开火」发射火铳" -- 246
															), -- 246
															"左键先手击倒" -- 247
														), -- 247
														"点屏或「开火」先手击倒" -- 247
													), -- 247
													"左键发射火铳" -- 248
												), -- 248
												"点屏或「开火」发射火铳" -- 248
											), -- 248
											"左键发铳" -- 249
										), -- 249
										"点屏或「开火」发铳" -- 249
									), -- 249
									"左键" -- 250
								), -- 250
								"点屏或「开火」" -- 250
							), -- 250
							"鼠标" -- 251
						), -- 251
						"触屏" -- 251
					), -- 251
					"按 E 再次启程" -- 252
				), -- 252
				"轻触屏幕再次启程" -- 252
			), -- 252
			"Esc 暂歇" -- 253
		), -- 253
		"轻触右上暂歇" -- 253
	) -- 253
end -- 195
local WebInputDriver = __TS__Class() -- 256
WebInputDriver.name = "WebInputDriver" -- 256
function WebInputDriver.prototype.____constructor(self, settings) -- 264
	self.defaultMode = "kbm" -- 257
	self.kbm = __TS__New(KbmPoller) -- 258
	self.settings = settings -- 265
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 266
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 270
end -- 264
function WebInputDriver.prototype.attach(self, parent, hooks) -- 273
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 274
	self.touchRouter:attach(parent) -- 278
	self.gamepadRouter:attach(parent) -- 279
	if self.touchControls == nil then -- 280
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 281
	end -- 281
end -- 273
function WebInputDriver.prototype.syncFrame(self, ctx) -- 285
	local vp = ctx.viewport -- 286
	local p = ctx.play -- 287
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 288
	local gameplayActive = isPlayMode -- 289
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 290
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 292
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 293
	local talentOfferCount = #ctx.storyTalentBoxes -- 294
	local ____temp_0 -- 295
	if isPlayMode and p ~= nil then -- 295
		____temp_0 = isCutsceneBlockingPlay(p) -- 295
	else -- 295
		____temp_0 = false -- 295
	end -- 295
	local cutsceneBlocking = ____temp_0 -- 295
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 296
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 297
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 298
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 300
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 302
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 305
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 308
	if self.touchControls ~= nil then -- 312
		local pref = self.settings.modePref -- 313
		self.touchControls:syncContext({ -- 314
			viewport = vp, -- 315
			mode = ctx.mode, -- 316
			screen = ctx.screen, -- 317
			play = p, -- 318
			run = ctx.run, -- 319
			cam = ctx.cam, -- 320
			router = self.touchRouter, -- 321
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 322
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 323
			allowMouseOnOverlay = vp.isPortrait or pref == "touch", -- 324
			showWebTopPills = true, -- 325
			canToggleFullscreen = true, -- 326
			assistHintsEnabled = ctx.assistHintsEnabled, -- 327
			isMuted = ctx.isMuted, -- 328
			isFullscreen = ctx.isFullscreen, -- 329
			storyTalentBoxes = ctx.storyTalentBoxes, -- 330
			escortDeathBoxes = ctx.escortDeathBoxes, -- 331
			ledgerOpen = ctx.ledgerOpen, -- 332
			ledgerBox = ctx.ledgerBox, -- 333
			talentToggleBox = ctx.talentToggleBox, -- 334
			reloadWheelLayout = ctx.reloadWheelLayout, -- 335
			craftSelectedIdx = ctx.craftSelectedIdx, -- 336
			enemyTargets = enemyTargets, -- 337
			dt = ctx.dt -- 338
		}) -- 338
	end -- 338
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 342
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 343
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 344
	local gpCtx = { -- 346
		stageW = vp.stageW, -- 347
		stageH = vp.stageH, -- 348
		uiScale = vp.uiScale, -- 349
		modal = modal, -- 350
		gameplayActive = gameplayActive, -- 351
		reloadActive = reloadActive, -- 352
		craftActive = craftActive, -- 353
		talentOfferCount = talentOfferCount, -- 354
		childMode = p ~= nil and p.childMode, -- 355
		allowDepth = allowDepth, -- 356
		canShoot = canShoot, -- 357
		canBottleAim = canBottleAim, -- 358
		playerRolling = p ~= nil and p.player.rollT > 0, -- 359
		inLowArch = inLowArch, -- 360
		inTowerEnd = inTowerEnd, -- 361
		playerFacing = p ~= nil and p.player.facing or 1, -- 362
		playerScreenX = playerScreenX, -- 363
		playerScreenY = playerScreenY, -- 364
		enemyTargets = enemyTargets -- 365
	} -- 365
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 367
end -- 285
function WebInputDriver.prototype.renderOverlay(self) -- 370
	local ____opt_5 = self.touchControls -- 371
	if ____opt_5 ~= nil then -- 371
		____opt_5:render(self.touchRouter) -- 371
	end -- 371
end -- 370
function WebInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 374
	self.kbm:clearTransient() -- 375
	self.touchRouter:releaseAll(keepTouchToggles) -- 376
	self.gamepadRouter:clearTransient() -- 377
end -- 374
function WebInputDriver.prototype.vibrate(self, seconds) -- 380
	self.touchRouter:vibrate(seconds) -- 381
end -- 380
function WebInputDriver.prototype.onInputModeChanged(self, mode) -- 384
	if mode ~= "touch" then -- 385
		self.touchRouter:releaseAll(false) -- 386
	end -- 386
end -- 384
function WebInputDriver.prototype.shouldShowTouchControls(self, input, vp) -- 390
	if vp.isPortrait then -- 391
		return true -- 391
	end -- 391
	if self.settings.modePref == "touch" then -- 392
		return true -- 392
	end -- 392
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 393
		return false -- 393
	end -- 393
	return input.inputMode == "touch" -- 394
end -- 390
function WebInputDriver.prototype.getTouchRouter(self) -- 397
	return self.touchRouter -- 398
end -- 397
function WebInputDriver.prototype.getGamepadRouter(self) -- 401
	return self.gamepadRouter -- 402
end -- 401
function WebInputDriver.prototype.getTouchControls(self) -- 405
	return self.touchControls -- 406
end -- 405
function WebInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 409
	self.touchRouter:injectTouch( -- 410
		phase, -- 410
		id, -- 410
		x, -- 410
		y, -- 410
		fromMouse == true -- 410
	) -- 410
end -- 409
function WebInputDriver.prototype.setGamepadSim(self, state) -- 413
	self.gamepadRouter:setSimulatedState(state) -- 414
end -- 413
function WebInputDriver.prototype.pollInto(self, input, dt) -- 417
	if dt == nil then -- 417
		dt = 1 / 60 -- 417
	end -- 417
	input.gamepadLayout = self.settings.gamepadLayout -- 418
	local touch = self.touchRouter:consumeSnapshot() -- 419
	local gp = self.gamepadRouter:consumeSnapshot() -- 420
	local kbm = self.kbm:sample( -- 421
		input:getStageViewport(), -- 421
		dt -- 421
	) -- 421
	local suppressMouse = touch.suppressSyntheticMouse or touch.mouseConsumedByOverlay -- 423
	local realMouseActive = not suppressMouse and (kbm.mouseMoved or kbm.mouseClicked and kbm.mouseInsideStage) -- 424
	if kbm.anyKb or realMouseActive or gp.hadGamepadInput or touch.hadRealTouch then -- 426
		input.userInteracted = true -- 427
	end -- 427
	if self.settings.modePref ~= "auto" then -- 430
		input:setInputMode(self.settings.modePref) -- 431
	elseif gp.hadGamepadInput then -- 432
		input:setInputMode("gamepad") -- 433
	elseif touch.hadGameplayTouch then -- 434
		input:setInputMode("touch") -- 435
	elseif kbm.anyKb or realMouseActive then -- 436
		input:setInputMode("kbm") -- 437
	elseif touch.hadUiTouch and input.inputMode == "kbm" then -- 438
		input:setInputMode("touch") -- 439
	end -- 439
	input.moveX = kbm.moveX ~= 0 and kbm.moveX or (gp.moveX ~= 0 and gp.moveX or touch.moveX) -- 442
	input.moveY = kbm.moveY ~= 0 and kbm.moveY or (gp.moveY ~= 0 and gp.moveY or touch.moveY) -- 443
	local allowMouseFire = not suppressMouse and input.inputMode == "kbm" and kbm.mouseInsideStage -- 445
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or gp.fireHeld or touch.fireHeld -- 446
	input:applyKeyHeld( -- 448
		kbm.jump or gp.jumpHeld or touch.jumpHeld, -- 449
		kbm.crouch or gp.crouchHeld or touch.crouchHeld, -- 450
		kbm.cover or gp.coverHeld or touch.coverHeld, -- 451
		kbm.interact or gp.interactHeld or touch.interactHeld, -- 452
		kbm.aim or gp.aimHeld or touch.aimHeld, -- 453
		rawFireHeld, -- 454
		kbm.flare or gp.flareHeld, -- 455
		kbm.pause, -- 456
		kbm.retry, -- 457
		kbm.toggleView, -- 458
		kbm.tab -- 459
	) -- 459
	input:resetFrameSignals() -- 462
	input.uiWheelY = kbm.mouseWheelY -- 463
	input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 464
	input.retryTapPressed = kbm.retryTapPressed -- 465
	if kbm.pausePressed then -- 466
		input.pause.pressed = true -- 466
	end -- 466
	input.navUp = kbm.navUp -- 469
	input.navDown = kbm.navDown -- 470
	input.navLeft = kbm.navLeft -- 471
	input.navRight = kbm.navRight -- 472
	input.navConfirm = kbm.navConfirm -- 473
	input.craftConfirm = kbm.uiConfirmWithE -- 474
	input.craftCancel = kbm.uiBackSpace -- 475
	local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 476
	local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 477
	if kCol ~= 0 or kRow ~= 0 then -- 478
		input.reloadDirCol = kCol -- 479
		input.reloadDirRow = kRow -- 480
		input.reloadStepEdge = true -- 481
		input.reloadAutoStep = false -- 482
	end -- 482
	input.reloadConfirm = kbm.uiConfirmWithE -- 484
	input.reloadReset = kbm.uiBackSpace -- 485
	if gp.jumpPressed then -- 487
		input.jump.pressed = true -- 487
	end -- 487
	if gp.crouchPressed then -- 488
		input.crouch.pressed = true -- 488
	end -- 488
	if gp.interactPressed then -- 489
		input.interact.pressed = true -- 489
	end -- 489
	if gp.aimPressed then -- 490
		input.aim.pressed = true -- 490
	end -- 490
	if gp.firePressed then -- 491
		input.fire.pressed = true -- 491
	end -- 491
	if gp.flarePressed then -- 492
		input.flare.pressed = true -- 492
	end -- 492
	if gp.pausePressed then -- 493
		input.pause.pressed = true -- 493
	end -- 493
	if gp.retryPressed then -- 494
		input.retry.pressed = true -- 494
	end -- 494
	if gp.artifactPressed then -- 495
		input.artifactTogglePressed = true -- 495
	end -- 495
	if gp.anyButtonPressed then -- 496
		input.splashSkipPressed = true -- 496
	end -- 496
	if gp.bottleCanceled then -- 497
		input.bottleCanceled = true -- 498
		input.aim.held = false -- 499
		input.aim.pressed = false -- 500
		input.aim.released = false -- 501
	end -- 501
	if gp.navUp then -- 503
		input.navUp = true -- 503
	end -- 503
	if gp.navDown then -- 504
		input.navDown = true -- 504
	end -- 504
	if gp.navLeft then -- 505
		input.navLeft = true -- 505
	end -- 505
	if gp.navRight then -- 506
		input.navRight = true -- 506
	end -- 506
	if gp.navConfirm then -- 507
		input.navConfirm = true -- 508
		input.craftConfirm = true -- 509
	end -- 509
	if gp.navBack then -- 511
		input.navBack = true -- 512
		input.craftCancel = true -- 513
	end -- 513
	input.navPrevTab = gp.navPrevTab -- 515
	input.navNextTab = gp.navNextTab -- 516
	if gp.reloadStepEdge then -- 517
		input.reloadDirCol = gp.reloadDirCol -- 518
		input.reloadDirRow = gp.reloadDirRow -- 519
		input.reloadStepEdge = true -- 520
		input.reloadAutoStep = gp.reloadAutoStep -- 521
	end -- 521
	if gp.reloadConfirm then -- 523
		input.reloadConfirm = true -- 523
	end -- 523
	if gp.reloadReset then -- 524
		input.reloadReset = true -- 524
	end -- 524
	input.talentDelta = gp.talentDelta -- 525
	input.talentConfirm = gp.talentConfirm -- 526
	input.retryHoldProgress = gp.retryHoldProgress -- 527
	if touch.jumpPressed then -- 529
		input.jump.pressed = true -- 529
	end -- 529
	if touch.interactPressed then -- 530
		input.interact.pressed = true -- 530
	end -- 530
	if touch.firePressed then -- 531
		input.fire.pressed = true -- 531
	end -- 531
	if touch.flarePressed then -- 532
		input.flare.pressed = true -- 532
	end -- 532
	if touch.pausePressed then -- 533
		input.pause.pressed = true -- 533
	end -- 533
	if touch.retryPressed then -- 534
		input.retry.pressed = true -- 534
	end -- 534
	if touch.artifactPressed then -- 535
		input.artifactTogglePressed = true -- 535
	end -- 535
	if touch.mutePressed then -- 536
		input.muteTogglePressed = true -- 536
	end -- 536
	if touch.fullscreenPressed then -- 537
		input.fullscreenTogglePressed = true -- 537
	end -- 537
	if touch.anyTapBegan then -- 538
		input.splashSkipPressed = true -- 538
	end -- 538
	if touch.zoneTap ~= "" then -- 539
		input.touchZoneTap = touch.zoneTap -- 539
	end -- 539
	if touch.navUp then -- 540
		input.navUp = true -- 540
	end -- 540
	if touch.navDown then -- 541
		input.navDown = true -- 541
	end -- 541
	if touch.navLeft then -- 542
		input.navLeft = true -- 542
	end -- 542
	if touch.navRight then -- 543
		input.navRight = true -- 543
	end -- 543
	if touch.navConfirm then -- 544
		input.navConfirm = true -- 545
		input.craftConfirm = true -- 546
	end -- 546
	if touch.navBack then -- 548
		input.navBack = true -- 549
		input.craftCancel = true -- 550
	end -- 550
	if touch.bottleCanceled then -- 552
		input.bottleCanceled = true -- 553
		input.aim.held = false -- 554
		input.aim.pressed = false -- 555
		input.aim.released = false -- 556
	end -- 556
	if not suppressMouse and input.inputMode == "kbm" and (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 559
		input.bottleCanceled = true -- 560
	end -- 560
	input:applyPickRoom(kbm.pick) -- 563
	input.frameInteractPressed = input.interact.pressed -- 564
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 566
		input.uiX = touch.uiX -- 567
		input.uiY = touch.uiY -- 568
		input.uiDx = touch.uiDx -- 569
		input.uiDy = touch.uiDy -- 570
		input.uiInside = touch.uiInside -- 571
		input.uiHeld = touch.uiHeld -- 572
		input.uiPressed = touch.uiPressed -- 573
		input.uiReleased = touch.uiReleased -- 574
		input.uiRightPressed = false -- 575
		if touch.uiHeld or touch.uiPressed then -- 576
			input.mdx = touch.uiDx -- 577
			input.mdy = touch.uiDy -- 578
			input.mx = touch.uiX -- 579
			input.my = touch.uiY -- 580
			input.inside = true -- 581
		elseif touch.hasAim then -- 582
			input.mdx = touch.aimX - input.mx -- 583
			input.mdy = touch.aimY - input.my -- 584
			input.mx = touch.aimX -- 585
			input.my = touch.aimY -- 586
			input.inside = true -- 587
		else -- 587
			input.mdx = 0 -- 589
			input.mdy = 0 -- 590
			input.inside = touch.uiInside -- 591
		end -- 591
		return -- 593
	end -- 593
	if input.inputMode == "gamepad" then -- 596
		if gp.hasAim then -- 597
			input.mdx = gp.aimX - input.mx -- 598
			input.mdy = gp.aimY - input.my -- 599
			input.mx = gp.aimX -- 600
			input.my = gp.aimY -- 601
			input.inside = true -- 602
		else -- 602
			input.mdx = 0 -- 604
			input.mdy = 0 -- 605
			input.inside = false -- 606
		end -- 606
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 608
			input.uiDx = kbm.mouseStageX - input.uiX -- 609
			input.uiDy = kbm.mouseStageY - input.uiY -- 610
			input.uiX = kbm.mouseStageX -- 611
			input.uiY = kbm.mouseStageY -- 612
			input.uiInside = true -- 613
			input.uiHeld = kbm.mouseLeft -- 614
			input.uiPressed = kbm.mouseLeftPressed -- 615
			input.uiReleased = kbm.mouseLeftReleased -- 616
			input.uiRightPressed = kbm.mouseRightPressed -- 617
		else -- 617
			input.uiX = input.mx -- 619
			input.uiY = input.my -- 620
			input.uiDx = 0 -- 621
			input.uiDy = 0 -- 622
			input.uiInside = false -- 623
			input.uiHeld = false -- 624
			input.uiPressed = false -- 625
			input.uiReleased = false -- 626
			input.uiRightPressed = false -- 627
		end -- 627
		return -- 629
	end -- 629
	if input.inputMode == "touch" then -- 632
		if touch.hasAim then -- 633
			input.mdx = touch.aimX - input.mx -- 634
			input.mdy = touch.aimY - input.my -- 635
			input.mx = touch.aimX -- 636
			input.my = touch.aimY -- 637
			input.inside = true -- 638
		else -- 638
			input.mdx = 0 -- 640
			input.mdy = 0 -- 641
			input.inside = false -- 642
		end -- 642
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 644
			input.uiDx = kbm.mouseStageX - input.uiX -- 645
			input.uiDy = kbm.mouseStageY - input.uiY -- 646
			input.uiX = kbm.mouseStageX -- 647
			input.uiY = kbm.mouseStageY -- 648
			input.uiInside = true -- 649
			input.uiHeld = kbm.mouseLeft -- 650
			input.uiPressed = kbm.mouseLeftPressed -- 651
			input.uiReleased = kbm.mouseLeftReleased -- 652
			input.uiRightPressed = kbm.mouseRightPressed -- 653
		else -- 653
			input.uiDx = 0 -- 655
			input.uiDy = 0 -- 656
			input.uiInside = false -- 657
			input.uiHeld = false -- 658
			input.uiPressed = false -- 659
			input.uiReleased = false -- 660
			input.uiRightPressed = false -- 661
		end -- 661
		return -- 663
	end -- 663
	input.mdx = kbm.mouseStageX - input.mx -- 666
	input.mdy = kbm.mouseStageY - input.my -- 667
	input.mx = kbm.mouseStageX -- 668
	input.my = kbm.mouseStageY -- 669
	input.inside = kbm.mouseInsideStage -- 670
	input.uiX = kbm.mouseStageX -- 672
	input.uiY = kbm.mouseStageY -- 673
	input.uiDx = input.mdx -- 674
	input.uiDy = input.mdy -- 675
	input.uiInside = kbm.mouseInsideStage -- 676
	input.uiHeld = not suppressMouse and kbm.mouseLeft and kbm.mouseInsideStage -- 677
	input.uiPressed = not suppressMouse and kbm.mouseLeftPressed and kbm.mouseInsideStage -- 678
	input.uiReleased = not suppressMouse and kbm.mouseLeftReleased -- 679
	input.uiRightPressed = not suppressMouse and kbm.mouseRightPressed and kbm.mouseInsideStage -- 680
end -- 417
____exports.TARGET = { -- 684
	id = "web", -- 685
	supportsKbm = true, -- 686
	supportsTouch = true, -- 687
	supportsGamepad = true, -- 688
	supportsPortrait = true, -- 689
	defaultInputMode = "kbm", -- 690
	supportedModes = {"kbm", "touch", "gamepad"}, -- 691
	modePrefOrder = MODE_PREF_ORDER, -- 692
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 693
	getPlatformCaps = function(self) -- 699
		local cfg = getReleaseConfig() -- 700
		local ____temp_7 -- 713
		if cfg ~= nil and cfg.isRelease ~= nil then -- 713
			____temp_7 = cfg.isRelease == true -- 713
		else -- 713
			____temp_7 = true -- 713
		end -- 713
		return { -- 701
			kind = "web", -- 702
			target = "web", -- 703
			isDesktop = false, -- 704
			isMobile = false, -- 705
			isWeb = true, -- 706
			isStandaloneAndroidApk = false, -- 707
			canToggleFullscreen = true, -- 708
			canQuit = false, -- 709
			hasBackButton = false, -- 710
			supportsHaptics = false, -- 711
			needsAudioUnlock = true, -- 712
			isRelease = ____temp_7, -- 713
			defaultInputMode = "kbm" -- 714
		} -- 714
	end, -- 699
	canToggleFullscreen = function(self) -- 718
		return true -- 719
	end, -- 718
	canQuitApp = function(self) -- 722
		return false -- 723
	end, -- 722
	isReleaseMode = function(self) -- 726
		local cfg = getReleaseConfig() -- 727
		if cfg ~= nil and cfg.isRelease ~= nil then -- 728
			return cfg.isRelease == true -- 729
		end -- 729
		return true -- 731
	end, -- 726
	computeStageViewport = function(self, fullW, fullH) -- 734
		return computeAdaptiveViewport(fullW, fullH) -- 735
	end, -- 734
	triggerHaptics = function(self, seconds, enabled) -- 738
		triggerMobileHaptics(seconds, enabled) -- 739
	end, -- 738
	keyTagFor = function(self, action, mode, layout) -- 742
		return keyTagWeb(action, mode, layout) -- 743
	end, -- 742
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 746
		return adaptWorldKeyTagWeb(rawKeyTag, mode) -- 747
	end, -- 746
	adaptHintSentence = function(self, text, mode, layout) -- 750
		return adaptHintSentenceWeb(text, mode, layout) -- 751
	end, -- 750
	controlsGuideRows = function(self, tab) -- 754
		if tab == "gamepad" then -- 755
			return GUIDE_GAMEPAD -- 755
		end -- 755
		if tab == "touch" then -- 756
			return GUIDE_TOUCH -- 756
		end -- 756
		return GUIDE_KBM -- 757
	end, -- 754
	splashSkipHint = function(self, mode, layout) -- 760
		if mode == "touch" then -- 761
			return "轻触跳过" -- 761
		end -- 761
		if mode == "gamepad" then -- 762
			return keyTagWeb("confirm", "gamepad", layout) .. " / START  跳过" -- 762
		end -- 762
		return "ESC / SPACE  SKIP" -- 763
	end, -- 760
	titleFooterHint = function(self, mode, layout) -- 766
		if mode == "gamepad" then -- 767
			return ("左摇杆 / 十字键择项   ·   " .. keyTagWeb("confirm", "gamepad", layout)) .. " 或点选启程" -- 768
		end -- 768
		if mode == "touch" then -- 770
			return "轻触择项启程   ·   支持键鼠与手柄" -- 770
		end -- 770
		return "上下择项   ·   回车或点选启程" -- 771
	end, -- 766
	chapterFooterHint = function(self, mode, confirmTag) -- 774
		if mode == "gamepad" then -- 775
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 775
		end -- 775
		if mode == "touch" then -- 776
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 776
		end -- 776
		return "方向键选择   ·   回车或点击进入" -- 777
	end, -- 774
	pauseFooterHint = function(self, mode, layout) -- 780
		if mode == "gamepad" then -- 781
			return ((keyTagWeb("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagWeb("confirm", "gamepad", layout)) .. " 确认" -- 782
		end -- 782
		if mode == "touch" then -- 784
			return "轻触确认   ·   点「继续游戏」续行" -- 784
		end -- 784
		return "Esc 续行   ·   Enter 或点击确认" -- 785
	end, -- 780
	settingsFooterHint = function(self, mode, layout) -- 788
		if mode == "gamepad" then -- 789
			return ((("左右或 " .. keyTagWeb("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回暂停" -- 790
		end -- 790
		if mode == "touch" then -- 792
			return "轻触任意条目切换   ·   设置自动保存" -- 792
		end -- 792
		return "←/→ 或回车/点击切换   ·   Esc 返回暂停" -- 793
	end, -- 788
	controlsFooterRightHint = function(self, mode) -- 796
		if mode == "gamepad" then -- 797
			return "LB / RB 或左右切换键位图" -- 797
		end -- 797
		if mode == "touch" then -- 798
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 798
		end -- 798
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏" -- 799
	end, -- 796
	epilogueFooterHint = function(self, mode, layout) -- 802
		if mode == "gamepad" then -- 803
			return ((keyTagWeb("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回标题" -- 804
		end -- 804
		if mode == "touch" then -- 806
			return "轻触任一入口继续" -- 806
		end -- 806
		return "↑/↓ 选择   ·   Enter / 点击确认   ·   Esc 返回标题" -- 807
	end, -- 802
	settingsRows = function(self) -- 810
		return WEB_SETTINGS_ROWS -- 811
	end, -- 810
	settingsPauseLabel = function(self, settings) -- 814
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 815
	end, -- 814
	settingsHeaderTitle = function(self) -- 818
		return "操控与声音" -- 819
	end, -- 818
	settingsHeaderSummary = function(self, activeMode) -- 822
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 823
	end, -- 822
	settingsValueText = function(self, rowId, settings, activeMode) -- 826
		if rowId == "modePref" then -- 827
			return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 828
		end -- 828
		if rowId == "aimAssist" then -- 832
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 832
		end -- 832
		if rowId == "gpLayout" then -- 833
			return layoutLabelOf(settings.gamepadLayout) -- 833
		end -- 833
		if rowId == "crouchMode" then -- 834
			return settings.crouchToggle and "点按切换" or "持续按住" -- 834
		end -- 834
		if rowId == "touchOpacity" then -- 835
			return opacityLabelOf(settings.touchOpacity) -- 835
		end -- 835
		if rowId == "touchScale" then -- 836
			return scaleLabelOf(settings.touchScale) -- 836
		end -- 836
		if rowId == "haptics" then -- 837
			return settings.haptics and "开（仅移动端生效）" or "关" -- 837
		end -- 837
		return volumeSettingText(rowId, settings) -- 838
	end, -- 826
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 841
		if rowId == "back" then -- 842
			return "back" -- 842
		end -- 842
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 843
		local wrap = math.abs(delta) >= 2 -- 844
		if rowId == "modePref" then -- 845
			input:cycleModePref(step) -- 846
			return "control" -- 847
		end -- 847
		if rowId == "aimAssist" then -- 849
			settings.aimAssist = not settings.aimAssist -- 850
			saveControlSettings(settings) -- 851
			return "control" -- 852
		end -- 852
		if rowId == "gpLayout" then -- 854
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 855
			input.gamepadLayout = settings.gamepadLayout -- 856
			saveControlSettings(settings) -- 857
			return "control" -- 858
		end -- 858
		if rowId == "crouchMode" then -- 860
			settings.crouchToggle = not settings.crouchToggle -- 861
			saveControlSettings(settings) -- 862
			return "control" -- 863
		end -- 863
		if rowId == "touchOpacity" then -- 865
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 866
			saveControlSettings(settings) -- 867
			return "control" -- 868
		end -- 868
		if rowId == "touchScale" then -- 870
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 871
			saveControlSettings(settings) -- 872
			return "control" -- 873
		end -- 873
		if rowId == "haptics" then -- 875
			settings.haptics = not settings.haptics -- 876
			saveControlSettings(settings) -- 877
			return "control" -- 878
		end -- 878
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 880
			return "audio" -- 880
		end -- 880
		return "none" -- 881
	end, -- 841
	createDriver = function(self, settings) -- 884
		return __TS__New(WebInputDriver, settings) -- 885
	end -- 884
} -- 884
return ____exports -- 884
