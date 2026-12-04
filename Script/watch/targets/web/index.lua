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
	{"点屏 / 开火钮", "直点射击或拖住开火钮 360° 精瞄"}, -- 107
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 108
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 109
	{"交互 / 推车", "点推车自动锁握柄，长按牵手交物"}, -- 110
	{"换弹 / 九宫格", "点「换弹」起盘，单指一笔滑连至右上"} -- 111
}, childRows = { -- 113
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 114
	{"蹲伏开关", "点按蹲下钻桌穿拱，点跳顺滑起身"}, -- 115
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 116
	{"投瓶拖瞄", "按住投瓶拖向砖地，拖回取消圈放弃"}, -- 117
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
			enemyTargets = enemyTargets, -- 335
			dt = ctx.dt -- 336
		}) -- 336
	end -- 336
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 340
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 341
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 342
	local gpCtx = { -- 344
		stageW = vp.stageW, -- 345
		stageH = vp.stageH, -- 346
		uiScale = vp.uiScale, -- 347
		modal = modal, -- 348
		gameplayActive = gameplayActive, -- 349
		reloadActive = reloadActive, -- 350
		craftActive = craftActive, -- 351
		talentOfferCount = talentOfferCount, -- 352
		childMode = p ~= nil and p.childMode, -- 353
		allowDepth = allowDepth, -- 354
		canShoot = canShoot, -- 355
		canBottleAim = canBottleAim, -- 356
		playerRolling = p ~= nil and p.player.rollT > 0, -- 357
		inLowArch = inLowArch, -- 358
		inTowerEnd = inTowerEnd, -- 359
		playerFacing = p ~= nil and p.player.facing or 1, -- 360
		playerScreenX = playerScreenX, -- 361
		playerScreenY = playerScreenY, -- 362
		enemyTargets = enemyTargets -- 363
	} -- 363
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 365
end -- 285
function WebInputDriver.prototype.renderOverlay(self) -- 368
	local ____opt_5 = self.touchControls -- 369
	if ____opt_5 ~= nil then -- 369
		____opt_5:render(self.touchRouter) -- 369
	end -- 369
end -- 368
function WebInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 372
	self.kbm:clearTransient() -- 373
	self.touchRouter:releaseAll(keepTouchToggles) -- 374
	self.gamepadRouter:clearTransient() -- 375
end -- 372
function WebInputDriver.prototype.vibrate(self, seconds) -- 378
	self.touchRouter:vibrate(seconds) -- 379
end -- 378
function WebInputDriver.prototype.onInputModeChanged(self, mode) -- 382
	if mode ~= "touch" then -- 383
		self.touchRouter:releaseAll(false) -- 384
	end -- 384
end -- 382
function WebInputDriver.prototype.shouldShowTouchControls(self, input, vp) -- 388
	if vp.isPortrait then -- 389
		return true -- 389
	end -- 389
	if self.settings.modePref == "touch" then -- 390
		return true -- 390
	end -- 390
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 391
		return false -- 391
	end -- 391
	return input.inputMode == "touch" -- 392
end -- 388
function WebInputDriver.prototype.getTouchRouter(self) -- 395
	return self.touchRouter -- 396
end -- 395
function WebInputDriver.prototype.getGamepadRouter(self) -- 399
	return self.gamepadRouter -- 400
end -- 399
function WebInputDriver.prototype.getTouchControls(self) -- 403
	return self.touchControls -- 404
end -- 403
function WebInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 407
	self.touchRouter:injectTouch( -- 408
		phase, -- 408
		id, -- 408
		x, -- 408
		y, -- 408
		fromMouse == true -- 408
	) -- 408
end -- 407
function WebInputDriver.prototype.setGamepadSim(self, state) -- 411
	self.gamepadRouter:setSimulatedState(state) -- 412
end -- 411
function WebInputDriver.prototype.pollInto(self, input, dt) -- 415
	if dt == nil then -- 415
		dt = 1 / 60 -- 415
	end -- 415
	input.gamepadLayout = self.settings.gamepadLayout -- 416
	local touch = self.touchRouter:consumeSnapshot() -- 417
	local gp = self.gamepadRouter:consumeSnapshot() -- 418
	local kbm = self.kbm:sample( -- 419
		input:getStageViewport(), -- 419
		dt -- 419
	) -- 419
	local suppressMouse = touch.suppressSyntheticMouse or touch.mouseConsumedByOverlay -- 421
	local realMouseActive = not suppressMouse and (kbm.mouseMoved or kbm.mouseClicked and kbm.mouseInsideStage) -- 422
	if kbm.anyKb or realMouseActive or gp.hadGamepadInput or touch.hadRealTouch then -- 424
		input.userInteracted = true -- 425
	end -- 425
	if self.settings.modePref ~= "auto" then -- 428
		input:setInputMode(self.settings.modePref) -- 429
	elseif gp.hadGamepadInput then -- 430
		input:setInputMode("gamepad") -- 431
	elseif touch.hadGameplayTouch then -- 432
		input:setInputMode("touch") -- 433
	elseif kbm.anyKb or realMouseActive then -- 434
		input:setInputMode("kbm") -- 435
	elseif touch.hadUiTouch and input.inputMode == "kbm" then -- 436
		input:setInputMode("touch") -- 437
	end -- 437
	input.moveX = kbm.moveX ~= 0 and kbm.moveX or (gp.moveX ~= 0 and gp.moveX or touch.moveX) -- 440
	input.moveY = kbm.moveY ~= 0 and kbm.moveY or (gp.moveY ~= 0 and gp.moveY or touch.moveY) -- 441
	local allowMouseFire = not suppressMouse and input.inputMode == "kbm" and kbm.mouseInsideStage -- 443
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or gp.fireHeld or touch.fireHeld -- 444
	input:applyKeyHeld( -- 446
		kbm.jump or gp.jumpHeld or touch.jumpHeld, -- 447
		kbm.crouch or gp.crouchHeld or touch.crouchHeld, -- 448
		kbm.cover or gp.coverHeld or touch.coverHeld, -- 449
		kbm.interact or gp.interactHeld or touch.interactHeld, -- 450
		kbm.aim or gp.aimHeld or touch.aimHeld, -- 451
		rawFireHeld, -- 452
		kbm.flare or gp.flareHeld, -- 453
		kbm.pause, -- 454
		kbm.retry, -- 455
		kbm.toggleView, -- 456
		kbm.tab -- 457
	) -- 457
	input:resetFrameSignals() -- 460
	input.uiWheelY = kbm.mouseWheelY -- 461
	input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 462
	input.retryTapPressed = kbm.retryTapPressed -- 463
	if kbm.pausePressed then -- 464
		input.pause.pressed = true -- 464
	end -- 464
	input.navUp = kbm.navUp -- 467
	input.navDown = kbm.navDown -- 468
	input.navLeft = kbm.navLeft -- 469
	input.navRight = kbm.navRight -- 470
	input.navConfirm = kbm.navConfirm -- 471
	input.craftConfirm = kbm.uiConfirmWithE -- 472
	input.craftCancel = kbm.uiBackSpace -- 473
	local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 474
	local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 475
	if kCol ~= 0 or kRow ~= 0 then -- 476
		input.reloadDirCol = kCol -- 477
		input.reloadDirRow = kRow -- 478
		input.reloadStepEdge = true -- 479
		input.reloadAutoStep = false -- 480
	end -- 480
	input.reloadConfirm = kbm.uiConfirmWithE -- 482
	input.reloadReset = kbm.uiBackSpace -- 483
	if gp.jumpPressed then -- 485
		input.jump.pressed = true -- 485
	end -- 485
	if gp.crouchPressed then -- 486
		input.crouch.pressed = true -- 486
	end -- 486
	if gp.interactPressed then -- 487
		input.interact.pressed = true -- 487
	end -- 487
	if gp.aimPressed then -- 488
		input.aim.pressed = true -- 488
	end -- 488
	if gp.firePressed then -- 489
		input.fire.pressed = true -- 489
	end -- 489
	if gp.flarePressed then -- 490
		input.flare.pressed = true -- 490
	end -- 490
	if gp.pausePressed then -- 491
		input.pause.pressed = true -- 491
	end -- 491
	if gp.retryPressed then -- 492
		input.retry.pressed = true -- 492
	end -- 492
	if gp.artifactPressed then -- 493
		input.artifactTogglePressed = true -- 493
	end -- 493
	if gp.anyButtonPressed then -- 494
		input.splashSkipPressed = true -- 494
	end -- 494
	if gp.bottleCanceled then -- 495
		input.bottleCanceled = true -- 496
		input.aim.held = false -- 497
		input.aim.pressed = false -- 498
		input.aim.released = false -- 499
	end -- 499
	if gp.navUp then -- 501
		input.navUp = true -- 501
	end -- 501
	if gp.navDown then -- 502
		input.navDown = true -- 502
	end -- 502
	if gp.navLeft then -- 503
		input.navLeft = true -- 503
	end -- 503
	if gp.navRight then -- 504
		input.navRight = true -- 504
	end -- 504
	if gp.navConfirm then -- 505
		input.navConfirm = true -- 506
		input.craftConfirm = true -- 507
	end -- 507
	if gp.navBack then -- 509
		input.navBack = true -- 510
		input.craftCancel = true -- 511
	end -- 511
	input.navPrevTab = gp.navPrevTab -- 513
	input.navNextTab = gp.navNextTab -- 514
	if gp.reloadStepEdge then -- 515
		input.reloadDirCol = gp.reloadDirCol -- 516
		input.reloadDirRow = gp.reloadDirRow -- 517
		input.reloadStepEdge = true -- 518
		input.reloadAutoStep = gp.reloadAutoStep -- 519
	end -- 519
	if gp.reloadConfirm then -- 521
		input.reloadConfirm = true -- 521
	end -- 521
	if gp.reloadReset then -- 522
		input.reloadReset = true -- 522
	end -- 522
	input.talentDelta = gp.talentDelta -- 523
	input.talentConfirm = gp.talentConfirm -- 524
	input.retryHoldProgress = gp.retryHoldProgress -- 525
	if touch.jumpPressed then -- 527
		input.jump.pressed = true -- 527
	end -- 527
	if touch.interactPressed then -- 528
		input.interact.pressed = true -- 528
	end -- 528
	if touch.firePressed then -- 529
		input.fire.pressed = true -- 529
	end -- 529
	if touch.flarePressed then -- 530
		input.flare.pressed = true -- 530
	end -- 530
	if touch.pausePressed then -- 531
		input.pause.pressed = true -- 531
	end -- 531
	if touch.retryPressed then -- 532
		input.retry.pressed = true -- 532
	end -- 532
	if touch.artifactPressed then -- 533
		input.artifactTogglePressed = true -- 533
	end -- 533
	if touch.mutePressed then -- 534
		input.muteTogglePressed = true -- 534
	end -- 534
	if touch.fullscreenPressed then -- 535
		input.fullscreenTogglePressed = true -- 535
	end -- 535
	if touch.anyTapBegan then -- 536
		input.splashSkipPressed = true -- 536
	end -- 536
	if touch.zoneTap ~= "" then -- 537
		input.touchZoneTap = touch.zoneTap -- 537
	end -- 537
	if touch.navUp then -- 538
		input.navUp = true -- 538
	end -- 538
	if touch.navDown then -- 539
		input.navDown = true -- 539
	end -- 539
	if touch.navLeft then -- 540
		input.navLeft = true -- 540
	end -- 540
	if touch.navRight then -- 541
		input.navRight = true -- 541
	end -- 541
	if touch.navConfirm then -- 542
		input.navConfirm = true -- 543
		input.craftConfirm = true -- 544
	end -- 544
	if touch.navBack then -- 546
		input.navBack = true -- 547
		input.craftCancel = true -- 548
	end -- 548
	if touch.bottleCanceled then -- 550
		input.bottleCanceled = true -- 551
		input.aim.held = false -- 552
		input.aim.pressed = false -- 553
		input.aim.released = false -- 554
	end -- 554
	if not suppressMouse and input.inputMode == "kbm" and (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 557
		input.bottleCanceled = true -- 558
	end -- 558
	input:applyPickRoom(kbm.pick) -- 561
	input.frameInteractPressed = input.interact.pressed -- 562
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 564
		input.uiX = touch.uiX -- 565
		input.uiY = touch.uiY -- 566
		input.uiDx = touch.uiDx -- 567
		input.uiDy = touch.uiDy -- 568
		input.uiInside = touch.uiInside -- 569
		input.uiHeld = touch.uiHeld -- 570
		input.uiPressed = touch.uiPressed -- 571
		input.uiReleased = touch.uiReleased -- 572
		input.uiRightPressed = false -- 573
		if touch.uiHeld or touch.uiPressed then -- 574
			input.mdx = touch.uiDx -- 575
			input.mdy = touch.uiDy -- 576
			input.mx = touch.uiX -- 577
			input.my = touch.uiY -- 578
			input.inside = true -- 579
		elseif touch.hasAim then -- 580
			input.mdx = touch.aimX - input.mx -- 581
			input.mdy = touch.aimY - input.my -- 582
			input.mx = touch.aimX -- 583
			input.my = touch.aimY -- 584
			input.inside = true -- 585
		else -- 585
			input.mdx = 0 -- 587
			input.mdy = 0 -- 588
			input.inside = touch.uiInside -- 589
		end -- 589
		return -- 591
	end -- 591
	if input.inputMode == "gamepad" then -- 594
		if gp.hasAim then -- 595
			input.mdx = gp.aimX - input.mx -- 596
			input.mdy = gp.aimY - input.my -- 597
			input.mx = gp.aimX -- 598
			input.my = gp.aimY -- 599
			input.inside = true -- 600
		else -- 600
			input.mdx = 0 -- 602
			input.mdy = 0 -- 603
			input.inside = false -- 604
		end -- 604
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 606
			input.uiDx = kbm.mouseStageX - input.uiX -- 607
			input.uiDy = kbm.mouseStageY - input.uiY -- 608
			input.uiX = kbm.mouseStageX -- 609
			input.uiY = kbm.mouseStageY -- 610
			input.uiInside = true -- 611
			input.uiHeld = kbm.mouseLeft -- 612
			input.uiPressed = kbm.mouseLeftPressed -- 613
			input.uiReleased = kbm.mouseLeftReleased -- 614
			input.uiRightPressed = kbm.mouseRightPressed -- 615
		else -- 615
			input.uiX = input.mx -- 617
			input.uiY = input.my -- 618
			input.uiDx = 0 -- 619
			input.uiDy = 0 -- 620
			input.uiInside = false -- 621
			input.uiHeld = false -- 622
			input.uiPressed = false -- 623
			input.uiReleased = false -- 624
			input.uiRightPressed = false -- 625
		end -- 625
		return -- 627
	end -- 627
	if input.inputMode == "touch" then -- 630
		if touch.hasAim then -- 631
			input.mdx = touch.aimX - input.mx -- 632
			input.mdy = touch.aimY - input.my -- 633
			input.mx = touch.aimX -- 634
			input.my = touch.aimY -- 635
			input.inside = true -- 636
		else -- 636
			input.mdx = 0 -- 638
			input.mdy = 0 -- 639
			input.inside = false -- 640
		end -- 640
		if not suppressMouse and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 642
			input.uiDx = kbm.mouseStageX - input.uiX -- 643
			input.uiDy = kbm.mouseStageY - input.uiY -- 644
			input.uiX = kbm.mouseStageX -- 645
			input.uiY = kbm.mouseStageY -- 646
			input.uiInside = true -- 647
			input.uiHeld = kbm.mouseLeft -- 648
			input.uiPressed = kbm.mouseLeftPressed -- 649
			input.uiReleased = kbm.mouseLeftReleased -- 650
			input.uiRightPressed = kbm.mouseRightPressed -- 651
		else -- 651
			input.uiDx = 0 -- 653
			input.uiDy = 0 -- 654
			input.uiInside = false -- 655
			input.uiHeld = false -- 656
			input.uiPressed = false -- 657
			input.uiReleased = false -- 658
			input.uiRightPressed = false -- 659
		end -- 659
		return -- 661
	end -- 661
	input.mdx = kbm.mouseStageX - input.mx -- 664
	input.mdy = kbm.mouseStageY - input.my -- 665
	input.mx = kbm.mouseStageX -- 666
	input.my = kbm.mouseStageY -- 667
	input.inside = kbm.mouseInsideStage -- 668
	input.uiX = kbm.mouseStageX -- 670
	input.uiY = kbm.mouseStageY -- 671
	input.uiDx = input.mdx -- 672
	input.uiDy = input.mdy -- 673
	input.uiInside = kbm.mouseInsideStage -- 674
	input.uiHeld = not suppressMouse and kbm.mouseLeft and kbm.mouseInsideStage -- 675
	input.uiPressed = not suppressMouse and kbm.mouseLeftPressed and kbm.mouseInsideStage -- 676
	input.uiReleased = not suppressMouse and kbm.mouseLeftReleased -- 677
	input.uiRightPressed = not suppressMouse and kbm.mouseRightPressed and kbm.mouseInsideStage -- 678
end -- 415
____exports.TARGET = { -- 682
	id = "web", -- 683
	supportsKbm = true, -- 684
	supportsTouch = true, -- 685
	supportsGamepad = true, -- 686
	supportsPortrait = true, -- 687
	defaultInputMode = "kbm", -- 688
	supportedModes = {"kbm", "touch", "gamepad"}, -- 689
	modePrefOrder = MODE_PREF_ORDER, -- 690
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 691
	getPlatformCaps = function(self) -- 697
		local cfg = getReleaseConfig() -- 698
		local ____temp_7 -- 711
		if cfg ~= nil and cfg.isRelease ~= nil then -- 711
			____temp_7 = cfg.isRelease == true -- 711
		else -- 711
			____temp_7 = true -- 711
		end -- 711
		return { -- 699
			kind = "web", -- 700
			target = "web", -- 701
			isDesktop = false, -- 702
			isMobile = false, -- 703
			isWeb = true, -- 704
			isStandaloneAndroidApk = false, -- 705
			canToggleFullscreen = true, -- 706
			canQuit = false, -- 707
			hasBackButton = false, -- 708
			supportsHaptics = false, -- 709
			needsAudioUnlock = true, -- 710
			isRelease = ____temp_7, -- 711
			defaultInputMode = "kbm" -- 712
		} -- 712
	end, -- 697
	canToggleFullscreen = function(self) -- 716
		return true -- 717
	end, -- 716
	canQuitApp = function(self) -- 720
		return false -- 721
	end, -- 720
	isReleaseMode = function(self) -- 724
		local cfg = getReleaseConfig() -- 725
		if cfg ~= nil and cfg.isRelease ~= nil then -- 726
			return cfg.isRelease == true -- 727
		end -- 727
		return true -- 729
	end, -- 724
	computeStageViewport = function(self, fullW, fullH) -- 732
		return computeAdaptiveViewport(fullW, fullH) -- 733
	end, -- 732
	triggerHaptics = function(self, seconds, enabled) -- 736
		triggerMobileHaptics(seconds, enabled) -- 737
	end, -- 736
	keyTagFor = function(self, action, mode, layout) -- 740
		return keyTagWeb(action, mode, layout) -- 741
	end, -- 740
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 744
		return adaptWorldKeyTagWeb(rawKeyTag, mode) -- 745
	end, -- 744
	adaptHintSentence = function(self, text, mode, layout) -- 748
		return adaptHintSentenceWeb(text, mode, layout) -- 749
	end, -- 748
	controlsGuideRows = function(self, tab) -- 752
		if tab == "gamepad" then -- 753
			return GUIDE_GAMEPAD -- 753
		end -- 753
		if tab == "touch" then -- 754
			return GUIDE_TOUCH -- 754
		end -- 754
		return GUIDE_KBM -- 755
	end, -- 752
	splashSkipHint = function(self, mode, layout) -- 758
		if mode == "touch" then -- 759
			return "轻触跳过" -- 759
		end -- 759
		if mode == "gamepad" then -- 760
			return keyTagWeb("confirm", "gamepad", layout) .. " / START  跳过" -- 760
		end -- 760
		return "ESC / SPACE  SKIP" -- 761
	end, -- 758
	titleFooterHint = function(self, mode, layout) -- 764
		if mode == "gamepad" then -- 765
			return ("左摇杆 / 十字键择项   ·   " .. keyTagWeb("confirm", "gamepad", layout)) .. " 或点选启程" -- 766
		end -- 766
		if mode == "touch" then -- 768
			return "轻触择项启程   ·   支持键鼠与手柄" -- 768
		end -- 768
		return "上下择项   ·   回车或点选启程" -- 769
	end, -- 764
	chapterFooterHint = function(self, mode, confirmTag) -- 772
		if mode == "gamepad" then -- 773
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 773
		end -- 773
		if mode == "touch" then -- 774
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 774
		end -- 774
		return "方向键选择   ·   回车或点击进入" -- 775
	end, -- 772
	pauseFooterHint = function(self, mode, layout) -- 778
		if mode == "gamepad" then -- 779
			return ((keyTagWeb("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagWeb("confirm", "gamepad", layout)) .. " 确认" -- 780
		end -- 780
		if mode == "touch" then -- 782
			return "轻触确认   ·   点「继续游戏」续行" -- 782
		end -- 782
		return "Esc 续行   ·   Enter 或点击确认" -- 783
	end, -- 778
	settingsFooterHint = function(self, mode, layout) -- 786
		if mode == "gamepad" then -- 787
			return ((("左右或 " .. keyTagWeb("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回暂停" -- 788
		end -- 788
		if mode == "touch" then -- 790
			return "轻触任意条目切换   ·   设置自动保存" -- 790
		end -- 790
		return "←/→ 或回车/点击切换   ·   Esc 返回暂停" -- 791
	end, -- 786
	controlsFooterRightHint = function(self, mode) -- 794
		if mode == "gamepad" then -- 795
			return "LB / RB 或左右切换键位图" -- 795
		end -- 795
		if mode == "touch" then -- 796
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 796
		end -- 796
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏" -- 797
	end, -- 794
	epilogueFooterHint = function(self, mode, layout) -- 800
		if mode == "gamepad" then -- 801
			return ((keyTagWeb("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagWeb("back", "gamepad", layout)) .. " 返回标题" -- 802
		end -- 802
		if mode == "touch" then -- 804
			return "轻触任一入口继续" -- 804
		end -- 804
		return "↑/↓ 选择   ·   Enter / 点击确认   ·   Esc 返回标题" -- 805
	end, -- 800
	settingsRows = function(self) -- 808
		return WEB_SETTINGS_ROWS -- 809
	end, -- 808
	settingsPauseLabel = function(self, settings) -- 812
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 813
	end, -- 812
	settingsHeaderTitle = function(self) -- 816
		return "操控与声音" -- 817
	end, -- 816
	settingsHeaderSummary = function(self, activeMode) -- 820
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 821
	end, -- 820
	settingsValueText = function(self, rowId, settings, activeMode) -- 824
		if rowId == "modePref" then -- 825
			return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 826
		end -- 826
		if rowId == "aimAssist" then -- 830
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 830
		end -- 830
		if rowId == "gpLayout" then -- 831
			return layoutLabelOf(settings.gamepadLayout) -- 831
		end -- 831
		if rowId == "crouchMode" then -- 832
			return settings.crouchToggle and "点按切换" or "持续按住" -- 832
		end -- 832
		if rowId == "touchOpacity" then -- 833
			return opacityLabelOf(settings.touchOpacity) -- 833
		end -- 833
		if rowId == "touchScale" then -- 834
			return scaleLabelOf(settings.touchScale) -- 834
		end -- 834
		if rowId == "haptics" then -- 835
			return settings.haptics and "开（仅移动端生效）" or "关" -- 835
		end -- 835
		return volumeSettingText(rowId, settings) -- 836
	end, -- 824
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 839
		if rowId == "back" then -- 840
			return "back" -- 840
		end -- 840
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 841
		local wrap = math.abs(delta) >= 2 -- 842
		if rowId == "modePref" then -- 843
			input:cycleModePref(step) -- 844
			return "control" -- 845
		end -- 845
		if rowId == "aimAssist" then -- 847
			settings.aimAssist = not settings.aimAssist -- 848
			saveControlSettings(settings) -- 849
			return "control" -- 850
		end -- 850
		if rowId == "gpLayout" then -- 852
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 853
			input.gamepadLayout = settings.gamepadLayout -- 854
			saveControlSettings(settings) -- 855
			return "control" -- 856
		end -- 856
		if rowId == "crouchMode" then -- 858
			settings.crouchToggle = not settings.crouchToggle -- 859
			saveControlSettings(settings) -- 860
			return "control" -- 861
		end -- 861
		if rowId == "touchOpacity" then -- 863
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 864
			saveControlSettings(settings) -- 865
			return "control" -- 866
		end -- 866
		if rowId == "touchScale" then -- 868
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 869
			saveControlSettings(settings) -- 870
			return "control" -- 871
		end -- 871
		if rowId == "haptics" then -- 873
			settings.haptics = not settings.haptics -- 874
			saveControlSettings(settings) -- 875
			return "control" -- 876
		end -- 876
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 878
			return "audio" -- 878
		end -- 878
		return "none" -- 879
	end, -- 839
	createDriver = function(self, settings) -- 882
		return __TS__New(WebInputDriver, settings) -- 883
	end -- 882
} -- 882
return ____exports -- 882
