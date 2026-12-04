-- [ts]: tri_mode_driver.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____aim_assist = require("Script.watch.input.aim_assist") -- 14
local collectAimTargets = ____aim_assist.collectAimTargets -- 14
local projectMuzzle = ____aim_assist.projectMuzzle -- 14
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 15
local GamepadRouter = ____gamepad_core.GamepadRouter -- 15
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
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 23
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 24
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 25
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 26
local layoutLabelOf = ____controls_config.layoutLabelOf -- 27
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 28
local nextStepValue = ____controls_config.nextStepValue -- 29
local opacityLabelOf = ____controls_config.opacityLabelOf -- 30
local saveControlSettings = ____controls_config.saveControlSettings -- 31
local scaleLabelOf = ____controls_config.scaleLabelOf -- 32
local volumeSettingText = ____controls_config.volumeSettingText -- 33
local TRI_SUPPORTED_MODES = {"kbm", "touch", "gamepad"} -- 49
____exports.TRI_MODE_SETTINGS_ROWS = { -- 57
	{id = "modePref", title = "操作模式"}, -- 58
	{id = "aimAssist", title = "瞄准磁吸"}, -- 59
	{id = "gpLayout", title = "手柄确认键"}, -- 60
	{id = "crouchMode", title = "蹲伏方式"}, -- 61
	{id = "touchOpacity", title = "触控按键透度"}, -- 62
	{id = "touchScale", title = "触控按键大小"}, -- 63
	{id = "haptics", title = "触觉震动反馈"}, -- 64
	{id = "masterVol", title = "主音量"}, -- 65
	{id = "bgmVol", title = "音乐音量"}, -- 66
	{id = "sfxVol", title = "音效与环境"}, -- 67
	{id = "voiceVol", title = "人声音量"}, -- 68
	{id = "back", title = "返回暂歇菜单"} -- 69
} -- 69
____exports.TRI_GUIDE_KBM = {subtitle = "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 72
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 75
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 76
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 77
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 78
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 79
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 80
}, childRows = { -- 80
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 83
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 84
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 85
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 86
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 87
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 88
}} -- 88
____exports.TRI_GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 92
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 95
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 96
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 97
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 98
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 99
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 100
}, childRows = { -- 100
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 103
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 104
	{"A 键", "跳跃攀上石阶与矮台"}, -- 105
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 106
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 107
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 108
}} -- 108
____exports.TRI_GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 112
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 115
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 116
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 117
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 118
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 119
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 120
}, childRows = { -- 120
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 123
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 124
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 125
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 126
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 127
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"} -- 128
}} -- 128
function ____exports.triKeyTagFor(action, mode, layout) -- 132
	if mode == "gamepad" then -- 132
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 134
		local backBtn = layout == "nintendo" and "A" or "B" -- 135
		if action == "interact" then -- 135
			return "Y / RB" -- 136
		end -- 136
		if action == "jump" then -- 136
			return "A" -- 137
		end -- 137
		if action == "crouch" then -- 137
			return "B" -- 138
		end -- 138
		if action == "cover" then -- 138
			return "LT / LB" -- 139
		end -- 139
		if action == "fire" then -- 139
			return "RT / X" -- 140
		end -- 140
		if action == "aim" then -- 140
			return "RT / X" -- 141
		end -- 141
		if action == "pause" then -- 141
			return "START" -- 142
		end -- 142
		if action == "retry" then -- 142
			return "长按 BACK" -- 143
		end -- 143
		if action == "confirm" then -- 143
			return confirmBtn -- 144
		end -- 144
		if action == "back" then -- 144
			return backBtn -- 145
		end -- 145
		return "L3" -- 146
	end -- 146
	if mode == "touch" then -- 146
		if action == "interact" then -- 146
			return "点按" -- 149
		end -- 149
		if action == "jump" then -- 149
			return "跳/滚" -- 150
		end -- 150
		if action == "crouch" then -- 150
			return "蹲伏" -- 151
		end -- 151
		if action == "cover" then -- 151
			return "掩体" -- 152
		end -- 152
		if action == "fire" then -- 152
			return "开火" -- 153
		end -- 153
		if action == "aim" then -- 153
			return "拖投瓶" -- 154
		end -- 154
		if action == "pause" then -- 154
			return "暂歇" -- 155
		end -- 155
		if action == "retry" then -- 155
			return "重试" -- 156
		end -- 156
		if action == "confirm" then -- 156
			return "点选" -- 157
		end -- 157
		if action == "back" then -- 157
			return "返回" -- 158
		end -- 158
		return "穿梭" -- 159
	end -- 159
	if action == "interact" then -- 159
		return "E" -- 161
	end -- 161
	if action == "jump" then -- 161
		return "SPACE" -- 162
	end -- 162
	if action == "crouch" then -- 162
		return "C / CTRL" -- 163
	end -- 163
	if action == "cover" then -- 163
		return "SHIFT" -- 164
	end -- 164
	if action == "fire" then -- 164
		return "左键" -- 165
	end -- 165
	if action == "aim" then -- 165
		return "F / 左键" -- 166
	end -- 166
	if action == "pause" then -- 166
		return "ESC" -- 167
	end -- 167
	if action == "retry" then -- 167
		return "长按 R" -- 168
	end -- 168
	if action == "confirm" then -- 168
		return "ENTER" -- 169
	end -- 169
	if action == "back" then -- 169
		return "ESC" -- 170
	end -- 170
	return "T" -- 171
end -- 132
function ____exports.triAdaptWorldKeyTag(rawKeyTag, mode) -- 174
	if mode == "kbm" then -- 174
		if rawKeyTag == "按住 F" then -- 174
			return "按住 F / 左键" -- 176
		end -- 176
		if rawKeyTag == "松开 F" then -- 176
			return "松开 F / 左键" -- 177
		end -- 177
		if rawKeyTag == "按住 Ctrl" then -- 177
			return "C / CTRL" -- 178
		end -- 178
		return rawKeyTag -- 179
	end -- 179
	if mode == "gamepad" then -- 179
		if rawKeyTag == "E" then -- 179
			return "Y" -- 182
		end -- 182
		if rawKeyTag == "按住 E" then -- 182
			return "按住 Y" -- 183
		end -- 183
		if rawKeyTag == "松开再按住 E" then -- 183
			return "松开再按 Y" -- 184
		end -- 184
		if rawKeyTag == "按住 E + D" then -- 184
			return "按住 Y + 右" -- 185
		end -- 185
		if rawKeyTag == "E 握柄 + D" then -- 185
			return "Y 握柄 + 右" -- 186
		end -- 186
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 186
			return "RT / X" -- 187
		end -- 187
		if rawKeyTag == "按住 F" then -- 187
			return "按住 RT" -- 188
		end -- 188
		if rawKeyTag == "松开 F" then -- 188
			return "松开 RT" -- 189
		end -- 189
		if rawKeyTag == "按住 Ctrl" then -- 189
			return "按住 B" -- 190
		end -- 190
		if rawKeyTag == "按住 Shift" then -- 190
			return "按住 LT" -- 191
		end -- 191
		if rawKeyTag == "连线" then -- 191
			return "摇杆/触屏连线" -- 192
		end -- 192
		if rawKeyTag == "→" then -- 192
			return "右推摇杆" -- 193
		end -- 193
		return rawKeyTag -- 194
	end -- 194
	if rawKeyTag == "E" then -- 194
		return "轻触" -- 196
	end -- 196
	if rawKeyTag == "按住 E" then -- 196
		return "长按交互" -- 197
	end -- 197
	if rawKeyTag == "松开再按住 E" then -- 197
		return "松开再长按" -- 198
	end -- 198
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 198
		return "点推车+摇杆" -- 199
	end -- 199
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 199
		return "开火" -- 200
	end -- 200
	if rawKeyTag == "按住 F" then -- 200
		return "拖投瓶" -- 201
	end -- 201
	if rawKeyTag == "松开 F" then -- 201
		return "松手投" -- 202
	end -- 202
	if rawKeyTag == "按住 Ctrl" then -- 202
		return "点蹲伏" -- 203
	end -- 203
	if rawKeyTag == "按住 Shift" then -- 203
		return "点掩体" -- 204
	end -- 204
	if rawKeyTag == "连线" then -- 204
		return "一笔划连" -- 205
	end -- 205
	return rawKeyTag -- 206
end -- 174
function ____exports.triAdaptHintSentence(text, mode, layout) -- 209
	if mode == "kbm" or text == "" then -- 209
		return text -- 210
	end -- 210
	if mode == "gamepad" then -- 210
		local backBtn = layout == "nintendo" and "A" or "B" -- 212
		return table.concat( -- 213
			__TS__StringSplit( -- 213
				table.concat( -- 213
					__TS__StringSplit( -- 213
						table.concat( -- 213
							__TS__StringSplit( -- 213
								table.concat( -- 213
									__TS__StringSplit( -- 213
										table.concat( -- 213
											__TS__StringSplit( -- 213
												table.concat( -- 213
													__TS__StringSplit( -- 213
														table.concat( -- 213
															__TS__StringSplit( -- 213
																table.concat( -- 213
																	__TS__StringSplit( -- 213
																		table.concat( -- 213
																			__TS__StringSplit( -- 213
																				table.concat( -- 213
																					__TS__StringSplit( -- 213
																						table.concat( -- 213
																							__TS__StringSplit( -- 213
																								table.concat( -- 213
																									__TS__StringSplit( -- 213
																										table.concat( -- 213
																											__TS__StringSplit( -- 213
																												table.concat( -- 213
																													__TS__StringSplit( -- 213
																														table.concat( -- 213
																															__TS__StringSplit( -- 213
																																table.concat( -- 213
																																	__TS__StringSplit( -- 213
																																		table.concat( -- 213
																																			__TS__StringSplit( -- 213
																																				table.concat( -- 213
																																					__TS__StringSplit( -- 213
																																						table.concat( -- 213
																																							__TS__StringSplit( -- 213
																																								table.concat( -- 213
																																									__TS__StringSplit( -- 213
																																										table.concat( -- 213
																																											__TS__StringSplit(text, "[SHIFT]"), -- 213
																																											"[LT/LB]" -- 214
																																										), -- 214
																																										"[CTRL]" -- 215
																																									), -- 215
																																									"[B]" -- 215
																																								), -- 215
																																								"[E]+[D]" -- 216
																																							), -- 216
																																							"[Y]+右推" -- 216
																																						), -- 216
																																						"[E]" -- 217
																																					), -- 217
																																					"[Y]" -- 217
																																				), -- 217
																																				"[F]" -- 218
																																			), -- 218
																																			"[RT/X]" -- 218
																																		), -- 218
																																		"[SPACE]" -- 219
																																	), -- 219
																																	"[A]" -- 219
																																), -- 219
																																"[W/S]" -- 220
																															), -- 220
																															"左摇杆上下" -- 220
																														), -- 220
																														"[A/D]" -- 221
																													), -- 221
																													"左摇杆左右" -- 221
																												), -- 221
																												"[W]" -- 222
																											), -- 222
																											"左摇杆向上" -- 222
																										), -- 222
																										"[S]" -- 223
																									), -- 223
																									"左摇杆向下" -- 223
																								), -- 223
																								"[ESC]" -- 224
																							), -- 224
																							"[START]" -- 224
																						), -- 224
																						"[R]" -- 225
																					), -- 225
																					"长按 [BACK]" -- 225
																				), -- 225
																				"鼠标瞄准，左键发射火铳" -- 226
																			), -- 226
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 226
																		), -- 226
																		"左键先手击倒" -- 227
																	), -- 227
																	"按 [RT/X] 先手击倒" -- 227
																), -- 227
																"左键发射火铳" -- 228
															), -- 228
															"按 [RT/X] 发射火铳" -- 228
														), -- 228
														"左键发铳" -- 229
													), -- 229
													"按 [RT/X] 发铳" -- 229
												), -- 229
												"按 E 再次启程" -- 230
											), -- 230
											"按 Y 再次启程" -- 230
										), -- 230
										"按住 E" -- 231
									), -- 231
									"按住 Y" -- 231
								), -- 231
								"方向键" -- 232
							), -- 232
							"左摇杆" -- 232
						), -- 232
						"Esc 暂歇" -- 233
					), -- 233
					"START 暂歇" -- 233
				), -- 233
				"返回" -- 234
			), -- 234
			("按 " .. backBtn) .. " 返回" or "," -- 234
		) -- 234
	end -- 234
	return table.concat( -- 236
		__TS__StringSplit( -- 236
			table.concat( -- 236
				__TS__StringSplit( -- 236
					table.concat( -- 236
						__TS__StringSplit( -- 236
							table.concat( -- 236
								__TS__StringSplit( -- 236
									table.concat( -- 236
										__TS__StringSplit( -- 236
											table.concat( -- 236
												__TS__StringSplit( -- 236
													table.concat( -- 236
														__TS__StringSplit( -- 236
															table.concat( -- 236
																__TS__StringSplit( -- 236
																	table.concat( -- 236
																		__TS__StringSplit( -- 236
																			table.concat( -- 236
																				__TS__StringSplit( -- 236
																					table.concat( -- 236
																						__TS__StringSplit( -- 236
																							table.concat( -- 236
																								__TS__StringSplit( -- 236
																									table.concat( -- 236
																										__TS__StringSplit( -- 236
																											table.concat( -- 236
																												__TS__StringSplit( -- 236
																													table.concat( -- 236
																														__TS__StringSplit( -- 236
																															table.concat( -- 236
																																__TS__StringSplit( -- 236
																																	table.concat( -- 236
																																		__TS__StringSplit( -- 236
																																			table.concat( -- 236
																																				__TS__StringSplit( -- 236
																																					table.concat( -- 236
																																						__TS__StringSplit( -- 236
																																							table.concat( -- 236
																																								__TS__StringSplit( -- 236
																																									table.concat( -- 236
																																										__TS__StringSplit( -- 236
																																											table.concat( -- 236
																																												__TS__StringSplit( -- 236
																																													table.concat( -- 236
																																														__TS__StringSplit( -- 236
																																															table.concat( -- 236
																																																__TS__StringSplit( -- 236
																																																	table.concat( -- 236
																																																		__TS__StringSplit( -- 236
																																																			table.concat( -- 236
																																																				__TS__StringSplit( -- 236
																																																					table.concat( -- 236
																																																						__TS__StringSplit( -- 236
																																																							table.concat( -- 236
																																																								__TS__StringSplit( -- 236
																																																									table.concat( -- 236
																																																										__TS__StringSplit( -- 236
																																																											table.concat( -- 236
																																																												__TS__StringSplit( -- 236
																																																													table.concat( -- 236
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 236
																																																														"点按推/拉车并推摇杆" -- 237
																																																													), -- 237
																																																													"[E]+[D]" -- 238
																																																												), -- 238
																																																												"推/拉车并推摇杆" -- 238
																																																											), -- 238
																																																											"速按 [CTRL]" -- 239
																																																										), -- 239
																																																										"点按「蹲伏」" -- 239
																																																									), -- 239
																																																									"按住 [CTRL]" -- 240
																																																								), -- 240
																																																								"点按「蹲伏」" -- 240
																																																							), -- 240
																																																							"按 [CTRL]" -- 241
																																																						), -- 241
																																																						"点按「蹲伏」" -- 241
																																																					), -- 241
																																																					"[CTRL]" -- 242
																																																				), -- 242
																																																				"「蹲伏」" -- 242
																																																			), -- 242
																																																			"按住 [SHIFT]" -- 243
																																																		), -- 243
																																																		"点按「轻步/掩体」" -- 243
																																																	), -- 243
																																																	"[SHIFT]" -- 244
																																																), -- 244
																																																"「轻步/掩体」" -- 244
																																															), -- 244
																																															"按住 [F]" -- 245
																																														), -- 245
																																														"按住「投瓶」拖拽" -- 245
																																													), -- 245
																																													"[F]" -- 246
																																												), -- 246
																																												"「投瓶」" -- 246
																																											), -- 246
																																											"按住 E" -- 247
																																										), -- 247
																																										"长按「交互」" -- 247
																																									), -- 247
																																									"按 [E]" -- 248
																																								), -- 248
																																								"点按「交互」" -- 248
																																							), -- 248
																																							"[E]" -- 249
																																						), -- 249
																																						"「交互」" -- 249
																																					), -- 249
																																					"方向键" -- 250
																																				), -- 250
																																				"左下摇杆" -- 250
																																			), -- 250
																																			"按 [ESC]" -- 251
																																		), -- 251
																																		"轻触右上「暂歇」" -- 251
																																	), -- 251
																																	"[ESC]" -- 252
																																), -- 252
																																"右上「暂歇」" -- 252
																															), -- 252
																															"按 [SPACE]" -- 253
																														), -- 253
																														"点按「翻滚/跳跃」" -- 253
																													), -- 253
																													"[SPACE]" -- 254
																												), -- 254
																												"「翻滚/跳跃」" -- 254
																											), -- 254
																											"按 [R]" -- 255
																										), -- 255
																										"在暂歇菜单重试" -- 255
																									), -- 255
																									"[A/D]" -- 256
																								), -- 256
																								"左下摇杆" -- 256
																							), -- 256
																							"[W/S]" -- 257
																						), -- 257
																						"摇杆上下" -- 257
																					), -- 257
																					"[W]" -- 258
																				), -- 258
																				"摇杆向上" -- 258
																			), -- 258
																			"[S]" -- 259
																		), -- 259
																		"摇杆向下" -- 259
																	), -- 259
																	"鼠标瞄准，左键发射火铳" -- 260
																), -- 260
																"点屏或拖「开火」发射火铳" -- 260
															), -- 260
															"左键先手击倒" -- 261
														), -- 261
														"点屏或「开火」先手击倒" -- 261
													), -- 261
													"左键发射火铳" -- 262
												), -- 262
												"点屏或「开火」发射火铳" -- 262
											), -- 262
											"左键发铳" -- 263
										), -- 263
										"点屏或「开火」发铳" -- 263
									), -- 263
									"左键" -- 264
								), -- 264
								"点屏或「开火」" -- 264
							), -- 264
							"鼠标" -- 265
						), -- 265
						"触屏" -- 265
					), -- 265
					"按 E 再次启程" -- 266
				), -- 266
				"轻触屏幕再次启程" -- 266
			), -- 266
			"Esc 暂歇" -- 267
		), -- 267
		"轻触右上暂歇" -- 267
	) -- 267
end -- 209
function ____exports.triControlsGuideRows(tab) -- 270
	if tab == "gamepad" then -- 270
		return ____exports.TRI_GUIDE_GAMEPAD -- 271
	end -- 271
	if tab == "touch" then -- 271
		return ____exports.TRI_GUIDE_TOUCH -- 272
	end -- 272
	return ____exports.TRI_GUIDE_KBM -- 273
end -- 270
function ____exports.triSettingsValueText(rowId, settings, activeMode, hapticsOnLabel) -- 276
	if rowId == "modePref" then -- 276
		return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 283
	end -- 283
	if rowId == "aimAssist" then -- 283
		return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 287
	end -- 287
	if rowId == "gpLayout" then -- 287
		return layoutLabelOf(settings.gamepadLayout) -- 288
	end -- 288
	if rowId == "crouchMode" then -- 288
		return settings.crouchToggle and "点按切换" or "持续按住" -- 289
	end -- 289
	if rowId == "touchOpacity" then -- 289
		return opacityLabelOf(settings.touchOpacity) -- 290
	end -- 290
	if rowId == "touchScale" then -- 290
		return scaleLabelOf(settings.touchScale) -- 291
	end -- 291
	if rowId == "haptics" then -- 291
		return settings.haptics and hapticsOnLabel or "关" -- 292
	end -- 292
	return volumeSettingText(rowId, settings) -- 293
end -- 276
function ____exports.triApplySettingsDelta(rowId, delta, settings, input, vibrateOnHapticsToggle) -- 296
	if rowId == "back" then -- 296
		return "back" -- 303
	end -- 303
	local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 304
	local wrap = math.abs(delta) >= 2 -- 305
	if rowId == "modePref" then -- 305
		input:cycleModePref(step) -- 307
		return "control" -- 308
	end -- 308
	if rowId == "aimAssist" then -- 308
		settings.aimAssist = not settings.aimAssist -- 311
		saveControlSettings(settings) -- 312
		return "control" -- 313
	end -- 313
	if rowId == "gpLayout" then -- 313
		settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 316
		input.gamepadLayout = settings.gamepadLayout -- 317
		saveControlSettings(settings) -- 318
		return "control" -- 319
	end -- 319
	if rowId == "crouchMode" then -- 319
		settings.crouchToggle = not settings.crouchToggle -- 322
		saveControlSettings(settings) -- 323
		return "control" -- 324
	end -- 324
	if rowId == "touchOpacity" then -- 324
		settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 327
		saveControlSettings(settings) -- 328
		return "control" -- 329
	end -- 329
	if rowId == "touchScale" then -- 329
		settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 332
		saveControlSettings(settings) -- 333
		return "control" -- 334
	end -- 334
	if rowId == "haptics" then -- 334
		settings.haptics = not settings.haptics -- 337
		saveControlSettings(settings) -- 338
		if vibrateOnHapticsToggle and settings.haptics then -- 338
			input:vibrate(0.018) -- 340
		end -- 340
		return "control" -- 342
	end -- 342
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 342
		return "audio" -- 344
	end -- 344
	return "none" -- 345
end -- 296
____exports.TriModeInputDriver = __TS__Class() -- 348
local TriModeInputDriver = ____exports.TriModeInputDriver -- 348
TriModeInputDriver.name = "TriModeInputDriver" -- 348
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 361
	self.kbm = __TS__New(KbmPoller) -- 351
	self.kbmAssist = __TS__New(KbmAssistState) -- 354
	self.lastEnemyTargets = {} -- 359
	self.settings = settings -- 362
	self.config = config -- 363
	self.defaultMode = config.defaultMode -- 364
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 365
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 369
end -- 361
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 372
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 373
	self.touchRouter:attach(parent) -- 377
	self.gamepadRouter:attach(parent) -- 378
	if self.touchControls == nil then -- 378
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 380
	end -- 380
end -- 372
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 384
	if self.settings.modePref == "touch" then -- 384
		return true -- 385
	end -- 385
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 385
		return false -- 386
	end -- 386
	return mode == "touch" -- 387
end -- 384
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 390
	if self.touchControls == nil then -- 390
		return -- 392
	end -- 392
	local activeMode = modeOverride or ctx.input.inputMode -- 394
	local pref = self.settings.modePref -- 395
	self.touchControls:syncContext({ -- 396
		viewport = ctx.viewport, -- 397
		mode = ctx.mode, -- 398
		screen = ctx.screen, -- 399
		play = ctx.play, -- 400
		run = ctx.run, -- 401
		cam = ctx.cam, -- 402
		router = self.touchRouter, -- 403
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 404
		activeInputMode = activeMode, -- 405
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 406
		allowMouseOnOverlay = false, -- 408
		showWebTopPills = self.config.showWebTopPills, -- 409
		canToggleFullscreen = self.config.canToggleFullscreen, -- 410
		assistHintsEnabled = ctx.assistHintsEnabled, -- 411
		isMuted = ctx.isMuted, -- 412
		isFullscreen = ctx.isFullscreen, -- 413
		storyTalentBoxes = ctx.storyTalentBoxes, -- 414
		escortDeathBoxes = ctx.escortDeathBoxes, -- 415
		ledgerOpen = ctx.ledgerOpen, -- 416
		ledgerBox = ctx.ledgerBox, -- 417
		talentToggleBox = ctx.talentToggleBox, -- 418
		reloadWheelLayout = ctx.reloadWheelLayout, -- 419
		craftSelectedIdx = ctx.craftSelectedIdx, -- 420
		enemyTargets = self.lastEnemyTargets, -- 421
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 422
	}) -- 422
end -- 390
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 426
	local vp = ctx.viewport -- 427
	local p = ctx.play -- 428
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 429
	local gameplayActive = isPlayMode -- 430
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 431
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 433
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 434
	local talentOfferCount = #ctx.storyTalentBoxes -- 435
	local ____temp_0 -- 436
	if isPlayMode and p ~= nil then -- 436
		____temp_0 = isCutsceneBlockingPlay(p) -- 436
	else -- 436
		____temp_0 = false -- 436
	end -- 436
	local cutsceneBlocking = ____temp_0 -- 436
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 437
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 438
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 439
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 441
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 443
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 449
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 452
	self.lastSyncCtx = ctx -- 456
	self.lastEnemyTargets = enemyTargets -- 457
	self:syncTouchOverlay(ctx) -- 458
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 460
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 461
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 462
	local gpCtx = { -- 464
		stageW = vp.stageW, -- 465
		stageH = vp.stageH, -- 466
		uiScale = vp.uiScale, -- 467
		modal = modal, -- 468
		gameplayActive = gameplayActive, -- 469
		reloadActive = reloadActive, -- 470
		craftActive = craftActive, -- 471
		talentOfferCount = talentOfferCount, -- 472
		childMode = p ~= nil and p.childMode, -- 473
		allowDepth = allowDepth, -- 474
		canShoot = canShoot, -- 475
		canBottleAim = canBottleAim, -- 476
		playerRolling = p ~= nil and p.player.rollT > 0, -- 477
		inLowArch = inLowArch, -- 478
		inTowerEnd = inTowerEnd, -- 479
		playerFacing = p ~= nil and p.player.facing or 1, -- 480
		playerScreenX = playerScreenX, -- 481
		playerScreenY = playerScreenY, -- 482
		enemyTargets = enemyTargets -- 483
	} -- 483
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 485
end -- 426
function TriModeInputDriver.prototype.renderOverlay(self) -- 488
	local ____opt_5 = self.touchControls -- 488
	if ____opt_5 ~= nil then -- 488
		____opt_5:render(self.touchRouter) -- 489
	end -- 489
end -- 488
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 492
	self.kbm:clearTransient() -- 493
	self.kbmAssist:reset(keepTouchToggles) -- 494
	self.touchRouter:releaseAll(keepTouchToggles) -- 495
	self.gamepadRouter:clearTransient() -- 496
end -- 492
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 499
	self.touchRouter:vibrate(seconds) -- 500
end -- 499
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 503
	if mode ~= "touch" then -- 503
		self.touchRouter:releaseAll(false) -- 506
	end -- 506
	if mode ~= "gamepad" then -- 506
		self.gamepadRouter:clearTransient() -- 509
	end -- 509
	if mode ~= "kbm" then -- 509
		self.kbm:clearTransient() -- 512
		self.kbmAssist:reset(false) -- 513
	end -- 513
	if self.lastSyncCtx ~= nil then -- 513
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 517
	end -- 517
end -- 503
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 521
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 522
end -- 521
function TriModeInputDriver.prototype.getKbmPoller(self) -- 525
	return self.kbm -- 526
end -- 525
function TriModeInputDriver.prototype.getTouchRouter(self) -- 529
	return self.touchRouter -- 530
end -- 529
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 533
	return self.gamepadRouter -- 534
end -- 533
function TriModeInputDriver.prototype.getTouchControls(self) -- 537
	return self.touchControls -- 538
end -- 537
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 541
	self.touchRouter:injectTouch( -- 542
		phase, -- 542
		id, -- 542
		x, -- 542
		y, -- 542
		fromMouse == true -- 542
	) -- 542
end -- 541
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 545
	if button == nil then -- 545
		button = 1 -- 545
	end -- 545
	self.kbm:injectMouseEvent(phase, x, y, button) -- 546
end -- 545
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 549
	self.gamepadRouter:setSimulatedState(state) -- 550
end -- 549
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 553
	if dt == nil then -- 553
		dt = 1 / 60 -- 553
	end -- 553
	local safeDt = math.min( -- 554
		0.05, -- 554
		math.max(0.001, dt) -- 554
	) -- 554
	input.gamepadLayout = self.settings.gamepadLayout -- 555
	local touch = self.touchRouter:consumeSnapshot() -- 557
	local gp = self.gamepadRouter:consumeSnapshot() -- 558
	local kbm = self.kbm:sample( -- 559
		input:getStageViewport(), -- 559
		safeDt -- 559
	) -- 559
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 559
		input.userInteracted = true -- 562
	end -- 562
	local arb = arbitrateInputMode({ -- 566
		modePref = self.settings.modePref, -- 567
		currentMode = input.inputMode, -- 568
		supportedModes = TRI_SUPPORTED_MODES, -- 569
		kbmActionSeq = kbm.kbmActionSeq, -- 570
		kbmMotionSeq = kbm.kbmMotionSeq, -- 571
		touchActionSeq = touch.touchActionSeq, -- 572
		gamepadActionSeq = gp.gamepadActionSeq, -- 573
		gamepadMotionSeq = gp.gamepadMotionSeq -- 574
	}) -- 574
	if arb.switched then -- 574
		input:setInputMode(arb.nextMode) -- 577
	end -- 577
	local activeMode = input.inputMode -- 580
	local ____temp_7 -- 581
	if activeMode == "kbm" then -- 581
		____temp_7 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 582
	else -- 582
		____temp_7 = false -- 583
	end -- 583
	local kbmCrouchHeld = ____temp_7 -- 581
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 584
	if activeMode == "kbm" then -- 584
		input.moveX = kbm.moveX -- 589
		input.moveY = kbm.moveY -- 590
	elseif activeMode == "gamepad" then -- 590
		input.moveX = gp.moveX -- 592
		input.moveY = gp.moveY -- 593
	else -- 593
		input.moveX = touch.moveX -- 595
		input.moveY = touch.moveY -- 596
	end -- 596
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 599
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 600
	input:applyKeyHeld( -- 604
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 605
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 606
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 607
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 608
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 609
		rawFireHeld, -- 610
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 611
		activeMode == "kbm" and kbm.pause, -- 612
		false, -- 613
		activeMode == "kbm" and kbm.toggleView, -- 614
		activeMode == "kbm" and kbm.tab -- 615
	) -- 615
	input:resetFrameSignals() -- 618
	if activeMode == "kbm" then -- 618
		input.uiWheelY = kbm.mouseWheelY -- 622
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 623
		input.retryTapPressed = kbm.retryTapPressed -- 624
		if kbm.pausePressed then -- 624
			input.pause.pressed = true -- 625
		end -- 625
		if kbmRetry.triggered then -- 625
			input.retry.pressed = true -- 626
		end -- 626
		if kbm.mouseClicked then -- 626
			input.splashSkipPressed = true -- 627
		end -- 627
		input.navUp = kbm.navUp -- 629
		input.navDown = kbm.navDown -- 630
		input.navLeft = kbm.navLeft -- 631
		input.navRight = kbm.navRight -- 632
		input.navConfirm = kbm.navConfirm -- 633
		input.craftConfirm = kbm.uiConfirmWithE -- 634
		input.craftCancel = kbm.uiBackSpace -- 635
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 636
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 637
		if kCol ~= 0 or kRow ~= 0 then -- 637
			input.reloadDirCol = kCol -- 639
			input.reloadDirRow = kRow -- 640
			input.reloadStepEdge = true -- 641
			input.reloadAutoStep = false -- 642
		end -- 642
		input.reloadConfirm = kbm.uiConfirmWithE -- 644
		input.reloadReset = kbm.uiBackSpace -- 645
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 645
			input.bottleCanceled = true -- 647
		end -- 647
		input:applyPickRoom(kbm.pick) -- 649
	else -- 649
		input:applyPickRoom(0) -- 651
	end -- 651
	if activeMode == "gamepad" then -- 651
		if gp.jumpPressed then -- 651
			input.jump.pressed = true -- 656
		end -- 656
		if gp.crouchPressed then -- 656
			input.crouch.pressed = true -- 657
		end -- 657
		if gp.interactPressed then -- 657
			input.interact.pressed = true -- 658
		end -- 658
		if gp.aimPressed then -- 658
			input.aim.pressed = true -- 659
		end -- 659
		if gp.firePressed then -- 659
			input.fire.pressed = true -- 660
		end -- 660
		if gp.flarePressed then -- 660
			input.flare.pressed = true -- 661
		end -- 661
		if gp.pausePressed then -- 661
			input.pause.pressed = true -- 662
		end -- 662
		if gp.retryPressed then -- 662
			input.retry.pressed = true -- 663
		end -- 663
		if gp.artifactPressed then -- 663
			input.artifactTogglePressed = true -- 664
		end -- 664
		if gp.anyButtonPressed then -- 664
			input.splashSkipPressed = true -- 665
		end -- 665
		if gp.bottleCanceled then -- 665
			input.bottleCanceled = true -- 667
			input.aim.held = false -- 668
			input.aim.pressed = false -- 669
			input.aim.released = false -- 670
		end -- 670
		if gp.navUp then -- 670
			input.navUp = true -- 672
		end -- 672
		if gp.navDown then -- 672
			input.navDown = true -- 673
		end -- 673
		if gp.navLeft then -- 673
			input.navLeft = true -- 674
		end -- 674
		if gp.navRight then -- 674
			input.navRight = true -- 675
		end -- 675
		if gp.navConfirm then -- 675
			input.navConfirm = true -- 677
			input.craftConfirm = true -- 678
		end -- 678
		if gp.navBack then -- 678
			input.navBack = true -- 681
			input.craftCancel = true -- 682
		end -- 682
		input.navPrevTab = gp.navPrevTab -- 684
		input.navNextTab = gp.navNextTab -- 685
		if gp.reloadStepEdge then -- 685
			input.reloadDirCol = gp.reloadDirCol -- 687
			input.reloadDirRow = gp.reloadDirRow -- 688
			input.reloadStepEdge = true -- 689
			input.reloadAutoStep = gp.reloadAutoStep -- 690
		end -- 690
		if gp.reloadConfirm then -- 690
			input.reloadConfirm = true -- 692
		end -- 692
		if gp.reloadReset then -- 692
			input.reloadReset = true -- 693
		end -- 693
		input.talentDelta = gp.talentDelta -- 694
		input.talentConfirm = gp.talentConfirm -- 695
	end -- 695
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 698
	if activeMode == "touch" then -- 698
		if touch.jumpPressed then -- 698
			input.jump.pressed = true -- 705
		end -- 705
		if touch.interactPressed then -- 705
			input.interact.pressed = true -- 706
		end -- 706
		if touch.firePressed then -- 706
			input.fire.pressed = true -- 707
		end -- 707
		if touch.flarePressed then -- 707
			input.flare.pressed = true -- 708
		end -- 708
		if touch.pausePressed then -- 708
			input.pause.pressed = true -- 709
		end -- 709
		if touch.retryPressed then -- 709
			input.retry.pressed = true -- 710
		end -- 710
		if touch.artifactPressed then -- 710
			input.artifactTogglePressed = true -- 711
		end -- 711
		if touch.mutePressed then -- 711
			input.muteTogglePressed = true -- 712
		end -- 712
		if touch.fullscreenPressed then -- 712
			input.fullscreenTogglePressed = true -- 713
		end -- 713
		if touch.anyTapBegan then -- 713
			input.splashSkipPressed = true -- 714
		end -- 714
		if touch.zoneTap ~= "" then -- 714
			input.touchZoneTap = touch.zoneTap -- 715
		end -- 715
		if touch.navUp then -- 715
			input.navUp = true -- 716
		end -- 716
		if touch.navDown then -- 716
			input.navDown = true -- 717
		end -- 717
		if touch.navLeft then -- 717
			input.navLeft = true -- 718
		end -- 718
		if touch.navRight then -- 718
			input.navRight = true -- 719
		end -- 719
		if touch.navConfirm then -- 719
			input.navConfirm = true -- 721
			input.craftConfirm = true -- 722
		end -- 722
		if touch.navBack then -- 722
			input.navBack = true -- 725
			input.craftCancel = true -- 726
		end -- 726
		if touch.bottleCanceled then -- 726
			input.bottleCanceled = true -- 729
			input.aim.held = false -- 730
			input.aim.pressed = false -- 731
			input.aim.released = false -- 732
		end -- 732
	end -- 732
	input.frameInteractPressed = input.interact.pressed -- 736
	if activeMode == "touch" then -- 736
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 736
			input.uiX = touch.uiX -- 741
			input.uiY = touch.uiY -- 742
			input.uiDx = touch.uiDx -- 743
			input.uiDy = touch.uiDy -- 744
			input.uiInside = touch.uiInside -- 745
			input.uiHeld = touch.uiHeld -- 746
			input.uiPressed = touch.uiPressed -- 747
			input.uiReleased = touch.uiReleased -- 748
			input.uiRightPressed = false -- 749
			if touch.uiHeld or touch.uiPressed then -- 749
				input.mdx = touch.uiDx -- 751
				input.mdy = touch.uiDy -- 752
				input.mx = touch.uiX -- 753
				input.my = touch.uiY -- 754
				input.inside = true -- 755
			elseif touch.hasAim then -- 755
				input.mdx = touch.aimX - input.mx -- 757
				input.mdy = touch.aimY - input.my -- 758
				input.mx = touch.aimX -- 759
				input.my = touch.aimY -- 760
				input.inside = true -- 761
			else -- 761
				input.mdx = 0 -- 763
				input.mdy = 0 -- 764
				input.inside = touch.uiInside -- 765
			end -- 765
			return -- 767
		end -- 767
		if touch.hasAim then -- 767
			input.mdx = touch.aimX - input.mx -- 770
			input.mdy = touch.aimY - input.my -- 771
			input.mx = touch.aimX -- 772
			input.my = touch.aimY -- 773
			input.inside = true -- 774
		else -- 774
			input.mdx = 0 -- 776
			input.mdy = 0 -- 777
			input.inside = false -- 778
		end -- 778
		if self.settings.modePref == "touch" and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 778
			input.uiDx = kbm.mouseStageX - input.uiX -- 782
			input.uiDy = kbm.mouseStageY - input.uiY -- 783
			input.uiX = kbm.mouseStageX -- 784
			input.uiY = kbm.mouseStageY -- 785
			input.uiInside = true -- 786
			input.uiHeld = kbm.mouseLeft -- 787
			input.uiPressed = kbm.mouseLeftPressed -- 788
			input.uiReleased = kbm.mouseLeftReleased -- 789
			input.uiRightPressed = kbm.mouseRightPressed -- 790
		else -- 790
			input.uiDx = 0 -- 792
			input.uiDy = 0 -- 793
			input.uiInside = false -- 794
			input.uiHeld = false -- 795
			input.uiPressed = false -- 796
			input.uiReleased = false -- 797
			input.uiRightPressed = false -- 798
		end -- 798
		return -- 800
	end -- 800
	if activeMode == "gamepad" then -- 800
		if gp.hasAim then -- 800
			input.mdx = gp.aimX - input.mx -- 805
			input.mdy = gp.aimY - input.my -- 806
			input.mx = gp.aimX -- 807
			input.my = gp.aimY -- 808
			input.inside = true -- 809
		else -- 809
			input.mdx = 0 -- 811
			input.mdy = 0 -- 812
			input.inside = false -- 813
		end -- 813
		if self.settings.modePref == "gamepad" and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 813
			input.uiX = touch.uiX -- 816
			input.uiY = touch.uiY -- 817
			input.uiDx = touch.uiDx -- 818
			input.uiDy = touch.uiDy -- 819
			input.uiInside = touch.uiInside -- 820
			input.uiHeld = touch.uiHeld -- 821
			input.uiPressed = touch.uiPressed -- 822
			input.uiReleased = touch.uiReleased -- 823
			input.uiRightPressed = false -- 824
		elseif self.settings.modePref == "gamepad" and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 824
			input.uiDx = kbm.mouseStageX - input.uiX -- 827
			input.uiDy = kbm.mouseStageY - input.uiY -- 828
			input.uiX = kbm.mouseStageX -- 829
			input.uiY = kbm.mouseStageY -- 830
			input.uiInside = true -- 831
			input.uiHeld = kbm.mouseLeft -- 832
			input.uiPressed = kbm.mouseLeftPressed -- 833
			input.uiReleased = kbm.mouseLeftReleased -- 834
			input.uiRightPressed = kbm.mouseRightPressed -- 835
		else -- 835
			input.uiX = input.mx -- 837
			input.uiY = input.my -- 838
			input.uiDx = 0 -- 839
			input.uiDy = 0 -- 840
			input.uiInside = false -- 841
			input.uiHeld = false -- 842
			input.uiPressed = false -- 843
			input.uiReleased = false -- 844
			input.uiRightPressed = false -- 845
		end -- 845
		return -- 847
	end -- 847
	input.mdx = kbm.mouseStageX - input.mx -- 851
	input.mdy = kbm.mouseStageY - input.my -- 852
	input.mx = kbm.mouseStageX -- 853
	input.my = kbm.mouseStageY -- 854
	input.inside = kbm.mouseInsideStage -- 855
	input.uiX = kbm.mouseStageX -- 857
	input.uiY = kbm.mouseStageY -- 858
	input.uiDx = input.mdx -- 859
	input.uiDy = input.mdy -- 860
	input.uiInside = kbm.mouseInsideStage -- 861
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 862
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 863
	input.uiReleased = kbm.mouseLeftReleased -- 864
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 865
end -- 553
return ____exports -- 553
