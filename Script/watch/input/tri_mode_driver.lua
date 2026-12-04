-- [ts]: tri_mode_driver.ts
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
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 26
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 27
local layoutLabelOf = ____controls_config.layoutLabelOf -- 28
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 29
local nextStepValue = ____controls_config.nextStepValue -- 30
local opacityLabelOf = ____controls_config.opacityLabelOf -- 31
local saveControlSettings = ____controls_config.saveControlSettings -- 32
local scaleLabelOf = ____controls_config.scaleLabelOf -- 33
local volumeSettingText = ____controls_config.volumeSettingText -- 34
local TRI_SUPPORTED_MODES = {"kbm", "touch", "gamepad"} -- 50
____exports.TRI_MODE_SETTINGS_ROWS_ANDROID = { -- 58
	{id = "modePref", title = "操作模式"}, -- 59
	{id = "aimAssist", title = "瞄准磁吸"}, -- 60
	{id = "gpLayout", title = "手柄确认键"}, -- 61
	{id = "crouchMode", title = "蹲伏方式"}, -- 62
	{id = "touchOpacity", title = "触控按键透度"}, -- 63
	{id = "touchScale", title = "触控按键大小"}, -- 64
	{id = "haptics", title = "触觉震动反馈"}, -- 65
	{id = "masterVol", title = "主音量"}, -- 66
	{id = "bgmVol", title = "音乐音量"}, -- 67
	{id = "sfxVol", title = "音效与环境"}, -- 68
	{id = "voiceVol", title = "人声音量"}, -- 69
	{id = "aspectMode", title = "画面比例"}, -- 70
	{id = "assistHints", title = "按键辅助"}, -- 71
	{id = "back", title = "返回暂歇菜单"} -- 72
} -- 72
____exports.TRI_MODE_SETTINGS_ROWS_WEB = { -- 75
	{id = "modePref", title = "操作模式"}, -- 76
	{id = "aimAssist", title = "瞄准磁吸"}, -- 77
	{id = "gpLayout", title = "手柄确认键"}, -- 78
	{id = "crouchMode", title = "蹲伏方式"}, -- 79
	{id = "touchOpacity", title = "触控按键透度"}, -- 80
	{id = "touchScale", title = "触控按键大小"}, -- 81
	{id = "haptics", title = "触觉震动反馈"}, -- 82
	{id = "masterVol", title = "主音量"}, -- 83
	{id = "bgmVol", title = "音乐音量"}, -- 84
	{id = "sfxVol", title = "音效与环境"}, -- 85
	{id = "voiceVol", title = "人声音量"}, -- 86
	{id = "aspectMode", title = "画面比例"}, -- 87
	{id = "fullscreen", title = "显示模式"}, -- 88
	{id = "assistHints", title = "按键辅助"}, -- 89
	{id = "back", title = "返回暂歇菜单"} -- 90
} -- 90
____exports.TRI_GUIDE_KBM = {subtitle = "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 93
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 96
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 97
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 98
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 99
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 100
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 101
}, childRows = { -- 101
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 104
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 105
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 106
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 107
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 108
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 109
}} -- 109
____exports.TRI_GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 113
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 116
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 117
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 118
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 119
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 120
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 121
}, childRows = { -- 121
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 124
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 125
	{"A 键", "跳跃攀上石阶与矮台"}, -- 126
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 127
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 128
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 129
}} -- 129
____exports.TRI_GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 133
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 136
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 137
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 138
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 139
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 140
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 141
}, childRows = { -- 141
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 144
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 145
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 146
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 147
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 148
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"} -- 149
}} -- 149
function ____exports.triKeyTagFor(action, mode, layout) -- 153
	if mode == "gamepad" then -- 153
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 155
		local backBtn = layout == "nintendo" and "A" or "B" -- 156
		if action == "interact" then -- 156
			return "Y / RB" -- 157
		end -- 157
		if action == "jump" then -- 157
			return "A" -- 158
		end -- 158
		if action == "crouch" then -- 158
			return "B" -- 159
		end -- 159
		if action == "cover" then -- 159
			return "LT / LB" -- 160
		end -- 160
		if action == "fire" then -- 160
			return "RT / X" -- 161
		end -- 161
		if action == "aim" then -- 161
			return "RT / X" -- 162
		end -- 162
		if action == "pause" then -- 162
			return "START" -- 163
		end -- 163
		if action == "retry" then -- 163
			return "长按 BACK" -- 164
		end -- 164
		if action == "confirm" then -- 164
			return confirmBtn -- 165
		end -- 165
		if action == "back" then -- 165
			return backBtn -- 166
		end -- 166
		return "L3" -- 167
	end -- 167
	if mode == "touch" then -- 167
		if action == "interact" then -- 167
			return "点按" -- 170
		end -- 170
		if action == "jump" then -- 170
			return "跳/滚" -- 171
		end -- 171
		if action == "crouch" then -- 171
			return "蹲伏" -- 172
		end -- 172
		if action == "cover" then -- 172
			return "掩体" -- 173
		end -- 173
		if action == "fire" then -- 173
			return "开火" -- 174
		end -- 174
		if action == "aim" then -- 174
			return "拖投瓶" -- 175
		end -- 175
		if action == "pause" then -- 175
			return "暂歇" -- 176
		end -- 176
		if action == "retry" then -- 176
			return "重试" -- 177
		end -- 177
		if action == "confirm" then -- 177
			return "点选" -- 178
		end -- 178
		if action == "back" then -- 178
			return "返回" -- 179
		end -- 179
		return "穿梭" -- 180
	end -- 180
	if action == "interact" then -- 180
		return "E" -- 182
	end -- 182
	if action == "jump" then -- 182
		return "SPACE" -- 183
	end -- 183
	if action == "crouch" then -- 183
		return "C / CTRL" -- 184
	end -- 184
	if action == "cover" then -- 184
		return "SHIFT" -- 185
	end -- 185
	if action == "fire" then -- 185
		return "左键" -- 186
	end -- 186
	if action == "aim" then -- 186
		return "F / 左键" -- 187
	end -- 187
	if action == "pause" then -- 187
		return "ESC" -- 188
	end -- 188
	if action == "retry" then -- 188
		return "长按 R" -- 189
	end -- 189
	if action == "confirm" then -- 189
		return "ENTER" -- 190
	end -- 190
	if action == "back" then -- 190
		return "ESC" -- 191
	end -- 191
	return "T" -- 192
end -- 153
function ____exports.triAdaptWorldKeyTag(rawKeyTag, mode) -- 195
	if mode == "kbm" then -- 195
		if rawKeyTag == "按住 F" then -- 195
			return "按住 F / 左键" -- 197
		end -- 197
		if rawKeyTag == "松开 F" then -- 197
			return "松开 F / 左键" -- 198
		end -- 198
		if rawKeyTag == "按住 Ctrl" then -- 198
			return "C / CTRL" -- 199
		end -- 199
		return rawKeyTag -- 200
	end -- 200
	if mode == "gamepad" then -- 200
		if rawKeyTag == "E" then -- 200
			return "Y" -- 203
		end -- 203
		if rawKeyTag == "按住 E" then -- 203
			return "按住 Y" -- 204
		end -- 204
		if rawKeyTag == "松开再按住 E" then -- 204
			return "松开再按 Y" -- 205
		end -- 205
		if rawKeyTag == "按住 E + D" then -- 205
			return "按住 Y + 右" -- 206
		end -- 206
		if rawKeyTag == "E 握柄 + D" then -- 206
			return "Y 握柄 + 右" -- 207
		end -- 207
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 207
			return "RT / X" -- 208
		end -- 208
		if rawKeyTag == "按住 F" then -- 208
			return "按住 RT" -- 209
		end -- 209
		if rawKeyTag == "松开 F" then -- 209
			return "松开 RT" -- 210
		end -- 210
		if rawKeyTag == "按住 Ctrl" then -- 210
			return "按住 B" -- 211
		end -- 211
		if rawKeyTag == "按住 Shift" then -- 211
			return "按住 LT" -- 212
		end -- 212
		if rawKeyTag == "连线" then -- 212
			return "摇杆/触屏连线" -- 213
		end -- 213
		if rawKeyTag == "→" then -- 213
			return "右推摇杆" -- 214
		end -- 214
		return rawKeyTag -- 215
	end -- 215
	if rawKeyTag == "E" then -- 215
		return "轻触" -- 217
	end -- 217
	if rawKeyTag == "按住 E" then -- 217
		return "长按交互" -- 218
	end -- 218
	if rawKeyTag == "松开再按住 E" then -- 218
		return "松开再长按" -- 219
	end -- 219
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 219
		return "点推车+摇杆" -- 220
	end -- 220
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 220
		return "开火" -- 221
	end -- 221
	if rawKeyTag == "按住 F" then -- 221
		return "拖投瓶" -- 222
	end -- 222
	if rawKeyTag == "松开 F" then -- 222
		return "松手投" -- 223
	end -- 223
	if rawKeyTag == "按住 Ctrl" then -- 223
		return "点蹲伏" -- 224
	end -- 224
	if rawKeyTag == "按住 Shift" then -- 224
		return "点掩体" -- 225
	end -- 225
	if rawKeyTag == "连线" then -- 225
		return "一笔划连" -- 226
	end -- 226
	return rawKeyTag -- 227
end -- 195
function ____exports.triAdaptHintSentence(text, mode, layout) -- 230
	if mode == "kbm" or text == "" then -- 230
		return text -- 231
	end -- 231
	if mode == "gamepad" then -- 231
		local backBtn = layout == "nintendo" and "A" or "B" -- 233
		return table.concat( -- 234
			__TS__StringSplit( -- 234
				table.concat( -- 234
					__TS__StringSplit( -- 234
						table.concat( -- 234
							__TS__StringSplit( -- 234
								table.concat( -- 234
									__TS__StringSplit( -- 234
										table.concat( -- 234
											__TS__StringSplit( -- 234
												table.concat( -- 234
													__TS__StringSplit( -- 234
														table.concat( -- 234
															__TS__StringSplit( -- 234
																table.concat( -- 234
																	__TS__StringSplit( -- 234
																		table.concat( -- 234
																			__TS__StringSplit( -- 234
																				table.concat( -- 234
																					__TS__StringSplit( -- 234
																						table.concat( -- 234
																							__TS__StringSplit( -- 234
																								table.concat( -- 234
																									__TS__StringSplit( -- 234
																										table.concat( -- 234
																											__TS__StringSplit( -- 234
																												table.concat( -- 234
																													__TS__StringSplit( -- 234
																														table.concat( -- 234
																															__TS__StringSplit( -- 234
																																table.concat( -- 234
																																	__TS__StringSplit( -- 234
																																		table.concat( -- 234
																																			__TS__StringSplit( -- 234
																																				table.concat( -- 234
																																					__TS__StringSplit( -- 234
																																						table.concat( -- 234
																																							__TS__StringSplit( -- 234
																																								table.concat( -- 234
																																									__TS__StringSplit( -- 234
																																										table.concat( -- 234
																																											__TS__StringSplit(text, "[SHIFT]"), -- 234
																																											"[LT/LB]" -- 235
																																										), -- 235
																																										"[CTRL]" -- 236
																																									), -- 236
																																									"[B]" -- 236
																																								), -- 236
																																								"[E]+[D]" -- 237
																																							), -- 237
																																							"[Y]+右推" -- 237
																																						), -- 237
																																						"[E]" -- 238
																																					), -- 238
																																					"[Y]" -- 238
																																				), -- 238
																																				"[F]" -- 239
																																			), -- 239
																																			"[RT/X]" -- 239
																																		), -- 239
																																		"[SPACE]" -- 240
																																	), -- 240
																																	"[A]" -- 240
																																), -- 240
																																"[W/S]" -- 241
																															), -- 241
																															"左摇杆上下" -- 241
																														), -- 241
																														"[A/D]" -- 242
																													), -- 242
																													"左摇杆左右" -- 242
																												), -- 242
																												"[W]" -- 243
																											), -- 243
																											"左摇杆向上" -- 243
																										), -- 243
																										"[S]" -- 244
																									), -- 244
																									"左摇杆向下" -- 244
																								), -- 244
																								"[ESC]" -- 245
																							), -- 245
																							"[START]" -- 245
																						), -- 245
																						"[R]" -- 246
																					), -- 246
																					"长按 [BACK]" -- 246
																				), -- 246
																				"鼠标瞄准，左键发射火铳" -- 247
																			), -- 247
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 247
																		), -- 247
																		"左键先手击倒" -- 248
																	), -- 248
																	"按 [RT/X] 先手击倒" -- 248
																), -- 248
																"左键发射火铳" -- 249
															), -- 249
															"按 [RT/X] 发射火铳" -- 249
														), -- 249
														"左键发铳" -- 250
													), -- 250
													"按 [RT/X] 发铳" -- 250
												), -- 250
												"按 E 再次启程" -- 251
											), -- 251
											"按 Y 再次启程" -- 251
										), -- 251
										"按住 E" -- 252
									), -- 252
									"按住 Y" -- 252
								), -- 252
								"方向键" -- 253
							), -- 253
							"左摇杆" -- 253
						), -- 253
						"Esc 暂歇" -- 254
					), -- 254
					"START 暂歇" -- 254
				), -- 254
				"返回" -- 255
			), -- 255
			("按 " .. backBtn) .. " 返回" or "," -- 255
		) -- 255
	end -- 255
	return table.concat( -- 257
		__TS__StringSplit( -- 257
			table.concat( -- 257
				__TS__StringSplit( -- 257
					table.concat( -- 257
						__TS__StringSplit( -- 257
							table.concat( -- 257
								__TS__StringSplit( -- 257
									table.concat( -- 257
										__TS__StringSplit( -- 257
											table.concat( -- 257
												__TS__StringSplit( -- 257
													table.concat( -- 257
														__TS__StringSplit( -- 257
															table.concat( -- 257
																__TS__StringSplit( -- 257
																	table.concat( -- 257
																		__TS__StringSplit( -- 257
																			table.concat( -- 257
																				__TS__StringSplit( -- 257
																					table.concat( -- 257
																						__TS__StringSplit( -- 257
																							table.concat( -- 257
																								__TS__StringSplit( -- 257
																									table.concat( -- 257
																										__TS__StringSplit( -- 257
																											table.concat( -- 257
																												__TS__StringSplit( -- 257
																													table.concat( -- 257
																														__TS__StringSplit( -- 257
																															table.concat( -- 257
																																__TS__StringSplit( -- 257
																																	table.concat( -- 257
																																		__TS__StringSplit( -- 257
																																			table.concat( -- 257
																																				__TS__StringSplit( -- 257
																																					table.concat( -- 257
																																						__TS__StringSplit( -- 257
																																							table.concat( -- 257
																																								__TS__StringSplit( -- 257
																																									table.concat( -- 257
																																										__TS__StringSplit( -- 257
																																											table.concat( -- 257
																																												__TS__StringSplit( -- 257
																																													table.concat( -- 257
																																														__TS__StringSplit( -- 257
																																															table.concat( -- 257
																																																__TS__StringSplit( -- 257
																																																	table.concat( -- 257
																																																		__TS__StringSplit( -- 257
																																																			table.concat( -- 257
																																																				__TS__StringSplit( -- 257
																																																					table.concat( -- 257
																																																						__TS__StringSplit( -- 257
																																																							table.concat( -- 257
																																																								__TS__StringSplit( -- 257
																																																									table.concat( -- 257
																																																										__TS__StringSplit( -- 257
																																																											table.concat( -- 257
																																																												__TS__StringSplit( -- 257
																																																													table.concat( -- 257
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 257
																																																														"点按推/拉车并推摇杆" -- 258
																																																													), -- 258
																																																													"[E]+[D]" -- 259
																																																												), -- 259
																																																												"推/拉车并推摇杆" -- 259
																																																											), -- 259
																																																											"速按 [CTRL]" -- 260
																																																										), -- 260
																																																										"点按「蹲伏」" -- 260
																																																									), -- 260
																																																									"按住 [CTRL]" -- 261
																																																								), -- 261
																																																								"点按「蹲伏」" -- 261
																																																							), -- 261
																																																							"按 [CTRL]" -- 262
																																																						), -- 262
																																																						"点按「蹲伏」" -- 262
																																																					), -- 262
																																																					"[CTRL]" -- 263
																																																				), -- 263
																																																				"「蹲伏」" -- 263
																																																			), -- 263
																																																			"按住 [SHIFT]" -- 264
																																																		), -- 264
																																																		"点按「轻步/掩体」" -- 264
																																																	), -- 264
																																																	"[SHIFT]" -- 265
																																																), -- 265
																																																"「轻步/掩体」" -- 265
																																															), -- 265
																																															"按住 [F]" -- 266
																																														), -- 266
																																														"按住「投瓶」拖拽" -- 266
																																													), -- 266
																																													"[F]" -- 267
																																												), -- 267
																																												"「投瓶」" -- 267
																																											), -- 267
																																											"按住 E" -- 268
																																										), -- 268
																																										"长按「交互」" -- 268
																																									), -- 268
																																									"按 [E]" -- 269
																																								), -- 269
																																								"点按「交互」" -- 269
																																							), -- 269
																																							"[E]" -- 270
																																						), -- 270
																																						"「交互」" -- 270
																																					), -- 270
																																					"方向键" -- 271
																																				), -- 271
																																				"左下摇杆" -- 271
																																			), -- 271
																																			"按 [ESC]" -- 272
																																		), -- 272
																																		"轻触右上「暂歇」" -- 272
																																	), -- 272
																																	"[ESC]" -- 273
																																), -- 273
																																"右上「暂歇」" -- 273
																															), -- 273
																															"按 [SPACE]" -- 274
																														), -- 274
																														"点按「翻滚/跳跃」" -- 274
																													), -- 274
																													"[SPACE]" -- 275
																												), -- 275
																												"「翻滚/跳跃」" -- 275
																											), -- 275
																											"按 [R]" -- 276
																										), -- 276
																										"在暂歇菜单重试" -- 276
																									), -- 276
																									"[A/D]" -- 277
																								), -- 277
																								"左下摇杆" -- 277
																							), -- 277
																							"[W/S]" -- 278
																						), -- 278
																						"摇杆上下" -- 278
																					), -- 278
																					"[W]" -- 279
																				), -- 279
																				"摇杆向上" -- 279
																			), -- 279
																			"[S]" -- 280
																		), -- 280
																		"摇杆向下" -- 280
																	), -- 280
																	"鼠标瞄准，左键发射火铳" -- 281
																), -- 281
																"点屏或拖「开火」发射火铳" -- 281
															), -- 281
															"左键先手击倒" -- 282
														), -- 282
														"点屏或「开火」先手击倒" -- 282
													), -- 282
													"左键发射火铳" -- 283
												), -- 283
												"点屏或「开火」发射火铳" -- 283
											), -- 283
											"左键发铳" -- 284
										), -- 284
										"点屏或「开火」发铳" -- 284
									), -- 284
									"左键" -- 285
								), -- 285
								"点屏或「开火」" -- 285
							), -- 285
							"鼠标" -- 286
						), -- 286
						"触屏" -- 286
					), -- 286
					"按 E 再次启程" -- 287
				), -- 287
				"轻触屏幕再次启程" -- 287
			), -- 287
			"Esc 暂歇" -- 288
		), -- 288
		"轻触右上暂歇" -- 288
	) -- 288
end -- 230
function ____exports.triControlsGuideRows(tab) -- 291
	if tab == "gamepad" then -- 291
		return ____exports.TRI_GUIDE_GAMEPAD -- 292
	end -- 292
	if tab == "touch" then -- 292
		return ____exports.TRI_GUIDE_TOUCH -- 293
	end -- 293
	return ____exports.TRI_GUIDE_KBM -- 294
end -- 291
function ____exports.triSettingsValueText(rowId, settings, activeMode, hapticsOnLabel) -- 297
	if rowId == "modePref" then -- 297
		return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 304
	end -- 304
	if rowId == "aimAssist" then -- 304
		return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 308
	end -- 308
	if rowId == "gpLayout" then -- 308
		return layoutLabelOf(settings.gamepadLayout) -- 309
	end -- 309
	if rowId == "crouchMode" then -- 309
		return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 310
	end -- 310
	if rowId == "touchOpacity" then -- 310
		return opacityLabelOf(settings.touchOpacity) -- 311
	end -- 311
	if rowId == "touchScale" then -- 311
		return scaleLabelOf(settings.touchScale) -- 312
	end -- 312
	if rowId == "haptics" then -- 312
		return settings.haptics and hapticsOnLabel or "关" -- 313
	end -- 313
	if rowId == "aspectMode" then -- 313
		return aspectModeLabelOf(settings.aspectMode) -- 314
	end -- 314
	if rowId == "fullscreen" then -- 314
		return App.fullScreen and "全屏" or "窗口" -- 315
	end -- 315
	if rowId == "assistHints" then -- 315
		return settings.assistHints and "开" or "关" -- 316
	end -- 316
	return volumeSettingText(rowId, settings) -- 317
end -- 297
function ____exports.triApplySettingsDelta(rowId, delta, settings, input, vibrateOnHapticsToggle) -- 320
	if rowId == "back" then -- 320
		return "back" -- 327
	end -- 327
	if rowId == "fullscreen" then -- 327
		return "display" -- 328
	end -- 328
	local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 329
	local wrap = math.abs(delta) >= 2 -- 330
	if rowId == "modePref" then -- 330
		input:cycleModePref(step) -- 332
		return "control" -- 333
	end -- 333
	if rowId == "aimAssist" then -- 333
		settings.aimAssist = not settings.aimAssist -- 336
		saveControlSettings(settings) -- 337
		return "control" -- 338
	end -- 338
	if rowId == "gpLayout" then -- 338
		settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 341
		input.gamepadLayout = settings.gamepadLayout -- 342
		saveControlSettings(settings) -- 343
		return "control" -- 344
	end -- 344
	if rowId == "crouchMode" then -- 344
		settings.crouchToggle = not settings.crouchToggle -- 347
		saveControlSettings(settings) -- 348
		return "control" -- 349
	end -- 349
	if rowId == "touchOpacity" then -- 349
		settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 352
		saveControlSettings(settings) -- 353
		return "control" -- 354
	end -- 354
	if rowId == "touchScale" then -- 354
		settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 357
		saveControlSettings(settings) -- 358
		return "control" -- 359
	end -- 359
	if rowId == "haptics" then -- 359
		settings.haptics = not settings.haptics -- 362
		saveControlSettings(settings) -- 363
		if vibrateOnHapticsToggle and settings.haptics then -- 363
			input:vibrate(0.018) -- 365
		end -- 365
		return "control" -- 367
	end -- 367
	if rowId == "aspectMode" then -- 367
		settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 370
		saveControlSettings(settings) -- 371
		return "viewport" -- 372
	end -- 372
	if rowId == "assistHints" then -- 372
		settings.assistHints = not settings.assistHints -- 375
		saveControlSettings(settings) -- 376
		return "assist" -- 377
	end -- 377
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 377
		return "audio" -- 379
	end -- 379
	return "none" -- 380
end -- 320
____exports.TriModeInputDriver = __TS__Class() -- 383
local TriModeInputDriver = ____exports.TriModeInputDriver -- 383
TriModeInputDriver.name = "TriModeInputDriver" -- 383
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 396
	self.kbm = __TS__New(KbmPoller) -- 386
	self.kbmAssist = __TS__New(KbmAssistState) -- 389
	self.lastEnemyTargets = {} -- 394
	self.settings = settings -- 397
	self.config = config -- 398
	self.defaultMode = config.defaultMode -- 399
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 400
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 404
end -- 396
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 407
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 408
	self.touchRouter:attach(parent) -- 412
	self.gamepadRouter:attach(parent) -- 413
	if self.touchControls == nil then -- 413
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 415
	end -- 415
end -- 407
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 419
	if self.settings.modePref == "touch" then -- 419
		return true -- 420
	end -- 420
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 420
		return false -- 421
	end -- 421
	return mode == "touch" -- 422
end -- 419
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 425
	if self.touchControls == nil then -- 425
		return -- 427
	end -- 427
	local activeMode = modeOverride or ctx.input.inputMode -- 429
	local pref = self.settings.modePref -- 430
	self.touchControls:syncContext({ -- 431
		viewport = ctx.viewport, -- 432
		mode = ctx.mode, -- 433
		screen = ctx.screen, -- 434
		play = ctx.play, -- 435
		run = ctx.run, -- 436
		cam = ctx.cam, -- 437
		router = self.touchRouter, -- 438
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 439
		activeInputMode = activeMode, -- 440
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 441
		allowMouseOnOverlay = false, -- 443
		showWebTopPills = self.config.showWebTopPills, -- 444
		canToggleFullscreen = self.config.canToggleFullscreen, -- 445
		assistHintsEnabled = ctx.assistHintsEnabled, -- 446
		isMuted = ctx.isMuted, -- 447
		isFullscreen = ctx.isFullscreen, -- 448
		storyTalentBoxes = ctx.storyTalentBoxes, -- 449
		escortDeathBoxes = ctx.escortDeathBoxes, -- 450
		ledgerOpen = ctx.ledgerOpen, -- 451
		ledgerBox = ctx.ledgerBox, -- 452
		talentToggleBox = ctx.talentToggleBox, -- 453
		reloadWheelLayout = ctx.reloadWheelLayout, -- 454
		craftSelectedIdx = ctx.craftSelectedIdx, -- 455
		enemyTargets = self.lastEnemyTargets, -- 456
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 457
	}) -- 457
end -- 425
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 461
	local vp = ctx.viewport -- 462
	local p = ctx.play -- 463
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 464
	local gameplayActive = isPlayMode -- 465
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 466
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 468
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 469
	local talentOfferCount = #ctx.storyTalentBoxes -- 470
	local ____temp_0 -- 471
	if isPlayMode and p ~= nil then -- 471
		____temp_0 = isCutsceneBlockingPlay(p) -- 471
	else -- 471
		____temp_0 = false -- 471
	end -- 471
	local cutsceneBlocking = ____temp_0 -- 471
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 472
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 473
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 474
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 476
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 478
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 484
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 487
	self.lastSyncCtx = ctx -- 491
	self.lastEnemyTargets = enemyTargets -- 492
	self:syncTouchOverlay(ctx) -- 493
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 495
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 496
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 497
	local gpCtx = { -- 499
		stageW = vp.stageW, -- 500
		stageH = vp.stageH, -- 501
		uiScale = vp.uiScale, -- 502
		modal = modal, -- 503
		gameplayActive = gameplayActive, -- 504
		reloadActive = reloadActive, -- 505
		craftActive = craftActive, -- 506
		talentOfferCount = talentOfferCount, -- 507
		childMode = p ~= nil and p.childMode, -- 508
		allowDepth = allowDepth, -- 509
		canShoot = canShoot, -- 510
		canBottleAim = canBottleAim, -- 511
		playerRolling = p ~= nil and p.player.rollT > 0, -- 512
		inLowArch = inLowArch, -- 513
		inTowerEnd = inTowerEnd, -- 514
		playerFacing = p ~= nil and p.player.facing or 1, -- 515
		playerScreenX = playerScreenX, -- 516
		playerScreenY = playerScreenY, -- 517
		enemyTargets = enemyTargets -- 518
	} -- 518
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 520
end -- 461
function TriModeInputDriver.prototype.renderOverlay(self) -- 523
	local ____opt_5 = self.touchControls -- 523
	if ____opt_5 ~= nil then -- 523
		____opt_5:render(self.touchRouter) -- 524
	end -- 524
end -- 523
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 527
	self.kbm:clearTransient() -- 528
	self.kbmAssist:reset(keepTouchToggles) -- 529
	self.touchRouter:releaseAll(keepTouchToggles) -- 530
	self.gamepadRouter:clearTransient() -- 531
end -- 527
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 534
	self.touchRouter:vibrate(seconds) -- 535
end -- 534
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 538
	if mode ~= "touch" then -- 538
		self.touchRouter:releaseAll(false) -- 541
	end -- 541
	if mode ~= "gamepad" then -- 541
		self.gamepadRouter:clearTransient() -- 544
	end -- 544
	if mode ~= "kbm" then -- 544
		self.kbm:clearTransient() -- 547
		self.kbmAssist:reset(false) -- 548
	end -- 548
	if self.lastSyncCtx ~= nil then -- 548
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 552
	end -- 552
end -- 538
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 556
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 557
end -- 556
function TriModeInputDriver.prototype.getKbmPoller(self) -- 560
	return self.kbm -- 561
end -- 560
function TriModeInputDriver.prototype.getTouchRouter(self) -- 564
	return self.touchRouter -- 565
end -- 564
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 568
	return self.gamepadRouter -- 569
end -- 568
function TriModeInputDriver.prototype.getTouchControls(self) -- 572
	return self.touchControls -- 573
end -- 572
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 576
	self.touchRouter:injectTouch( -- 577
		phase, -- 577
		id, -- 577
		x, -- 577
		y, -- 577
		fromMouse == true -- 577
	) -- 577
end -- 576
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 580
	if button == nil then -- 580
		button = 1 -- 580
	end -- 580
	self.kbm:injectMouseEvent(phase, x, y, button) -- 581
end -- 580
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 584
	self.gamepadRouter:setSimulatedState(state) -- 585
end -- 584
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 588
	if dt == nil then -- 588
		dt = 1 / 60 -- 588
	end -- 588
	local safeDt = math.min( -- 589
		0.05, -- 589
		math.max(0.001, dt) -- 589
	) -- 589
	input.gamepadLayout = self.settings.gamepadLayout -- 590
	local touch = self.touchRouter:consumeSnapshot() -- 592
	local gp = self.gamepadRouter:consumeSnapshot() -- 593
	local kbm = self.kbm:sample( -- 594
		input:getStageViewport(), -- 594
		safeDt -- 594
	) -- 594
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 594
		input.userInteracted = true -- 597
	end -- 597
	local arb = arbitrateInputMode({ -- 601
		modePref = self.settings.modePref, -- 602
		currentMode = input.inputMode, -- 603
		supportedModes = TRI_SUPPORTED_MODES, -- 604
		kbmActionSeq = kbm.kbmActionSeq, -- 605
		kbmMotionSeq = kbm.kbmMotionSeq, -- 606
		touchActionSeq = touch.touchActionSeq, -- 607
		gamepadActionSeq = gp.gamepadActionSeq, -- 608
		gamepadMotionSeq = gp.gamepadMotionSeq -- 609
	}) -- 609
	if arb.switched then -- 609
		input:setInputMode(arb.nextMode) -- 612
	end -- 612
	local activeMode = input.inputMode -- 615
	local ____temp_7 -- 616
	if activeMode == "kbm" then -- 616
		____temp_7 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 617
	else -- 617
		____temp_7 = false -- 618
	end -- 618
	local kbmCrouchHeld = ____temp_7 -- 616
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 619
	if activeMode == "kbm" then -- 619
		input.moveX = kbm.moveX -- 624
		input.moveY = kbm.moveY -- 625
	elseif activeMode == "gamepad" then -- 625
		input.moveX = gp.moveX -- 627
		input.moveY = gp.moveY -- 628
	else -- 628
		input.moveX = touch.moveX -- 630
		input.moveY = touch.moveY -- 631
	end -- 631
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 634
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 635
	input:applyKeyHeld( -- 639
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 640
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 641
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 642
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 643
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 644
		rawFireHeld, -- 645
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 646
		activeMode == "kbm" and kbm.pause, -- 647
		false, -- 648
		activeMode == "kbm" and kbm.toggleView, -- 649
		activeMode == "kbm" and kbm.tab -- 650
	) -- 650
	input:resetFrameSignals() -- 653
	if activeMode == "kbm" then -- 653
		input.uiWheelY = kbm.mouseWheelY -- 657
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 658
		input.retryTapPressed = kbm.retryTapPressed -- 659
		if kbm.pausePressed then -- 659
			input.pause.pressed = true -- 660
		end -- 660
		if kbmRetry.triggered then -- 660
			input.retry.pressed = true -- 661
		end -- 661
		if kbm.mouseClicked then -- 661
			input.splashSkipPressed = true -- 662
		end -- 662
		input.navUp = kbm.navUp -- 664
		input.navDown = kbm.navDown -- 665
		input.navLeft = kbm.navLeft -- 666
		input.navRight = kbm.navRight -- 667
		input.navConfirm = kbm.navConfirm -- 668
		input.craftConfirm = kbm.uiConfirmWithE -- 669
		input.craftCancel = kbm.uiBackSpace -- 670
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 671
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 672
		if kCol ~= 0 or kRow ~= 0 then -- 672
			input.reloadDirCol = kCol -- 674
			input.reloadDirRow = kRow -- 675
			input.reloadStepEdge = true -- 676
			input.reloadAutoStep = false -- 677
		end -- 677
		input.reloadConfirm = kbm.uiConfirmWithE -- 679
		input.reloadReset = kbm.uiBackSpace -- 680
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 680
			input.bottleCanceled = true -- 682
		end -- 682
		input:applyPickRoom(kbm.pick) -- 684
	else -- 684
		input:applyPickRoom(0) -- 686
	end -- 686
	if activeMode == "gamepad" then -- 686
		if gp.jumpPressed then -- 686
			input.jump.pressed = true -- 691
		end -- 691
		if gp.crouchPressed then -- 691
			input.crouch.pressed = true -- 692
		end -- 692
		if gp.interactPressed then -- 692
			input.interact.pressed = true -- 693
		end -- 693
		if gp.aimPressed then -- 693
			input.aim.pressed = true -- 694
		end -- 694
		if gp.firePressed then -- 694
			input.fire.pressed = true -- 695
		end -- 695
		if gp.flarePressed then -- 695
			input.flare.pressed = true -- 696
		end -- 696
		if gp.pausePressed then -- 696
			input.pause.pressed = true -- 697
		end -- 697
		if gp.retryPressed then -- 697
			input.retry.pressed = true -- 698
		end -- 698
		if gp.artifactPressed then -- 698
			input.artifactTogglePressed = true -- 699
		end -- 699
		if gp.anyButtonPressed then -- 699
			input.splashSkipPressed = true -- 700
		end -- 700
		if gp.bottleCanceled then -- 700
			input.bottleCanceled = true -- 702
			input.aim.held = false -- 703
			input.aim.pressed = false -- 704
			input.aim.released = false -- 705
		end -- 705
		if gp.navUp then -- 705
			input.navUp = true -- 707
		end -- 707
		if gp.navDown then -- 707
			input.navDown = true -- 708
		end -- 708
		if gp.navLeft then -- 708
			input.navLeft = true -- 709
		end -- 709
		if gp.navRight then -- 709
			input.navRight = true -- 710
		end -- 710
		if gp.navConfirm then -- 710
			input.navConfirm = true -- 712
			input.craftConfirm = true -- 713
		end -- 713
		if gp.navBack then -- 713
			input.navBack = true -- 716
			input.craftCancel = true -- 717
		end -- 717
		input.navPrevTab = gp.navPrevTab -- 719
		input.navNextTab = gp.navNextTab -- 720
		if gp.reloadStepEdge then -- 720
			input.reloadDirCol = gp.reloadDirCol -- 722
			input.reloadDirRow = gp.reloadDirRow -- 723
			input.reloadStepEdge = true -- 724
			input.reloadAutoStep = gp.reloadAutoStep -- 725
		end -- 725
		if gp.reloadConfirm then -- 725
			input.reloadConfirm = true -- 727
		end -- 727
		if gp.reloadReset then -- 727
			input.reloadReset = true -- 728
		end -- 728
		input.talentDelta = gp.talentDelta -- 729
		input.talentConfirm = gp.talentConfirm -- 730
	end -- 730
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 733
	if activeMode == "touch" then -- 733
		if touch.jumpPressed then -- 733
			input.jump.pressed = true -- 740
		end -- 740
		if touch.interactPressed then -- 740
			input.interact.pressed = true -- 741
		end -- 741
		if touch.firePressed then -- 741
			input.fire.pressed = true -- 742
		end -- 742
		if touch.flarePressed then -- 742
			input.flare.pressed = true -- 743
		end -- 743
		if touch.pausePressed then -- 743
			input.pause.pressed = true -- 744
		end -- 744
		if touch.retryPressed then -- 744
			input.retry.pressed = true -- 745
		end -- 745
		if touch.artifactPressed then -- 745
			input.artifactTogglePressed = true -- 746
		end -- 746
		if touch.mutePressed then -- 746
			input.muteTogglePressed = true -- 747
		end -- 747
		if touch.fullscreenPressed then -- 747
			input.fullscreenTogglePressed = true -- 748
		end -- 748
		if touch.anyTapBegan then -- 748
			input.splashSkipPressed = true -- 749
		end -- 749
		if touch.zoneTap ~= "" then -- 749
			input.touchZoneTap = touch.zoneTap -- 750
		end -- 750
		if touch.navUp then -- 750
			input.navUp = true -- 751
		end -- 751
		if touch.navDown then -- 751
			input.navDown = true -- 752
		end -- 752
		if touch.navLeft then -- 752
			input.navLeft = true -- 753
		end -- 753
		if touch.navRight then -- 753
			input.navRight = true -- 754
		end -- 754
		if touch.navConfirm then -- 754
			input.navConfirm = true -- 756
			input.craftConfirm = true -- 757
		end -- 757
		if touch.navBack then -- 757
			input.navBack = true -- 760
			input.craftCancel = true -- 761
		end -- 761
		if touch.bottleCanceled then -- 761
			input.bottleCanceled = true -- 764
			input.aim.held = false -- 765
			input.aim.pressed = false -- 766
			input.aim.released = false -- 767
		end -- 767
	end -- 767
	input.frameInteractPressed = input.interact.pressed -- 771
	if activeMode == "touch" then -- 771
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 771
			input.uiX = touch.uiX -- 776
			input.uiY = touch.uiY -- 777
			input.uiDx = touch.uiDx -- 778
			input.uiDy = touch.uiDy -- 779
			input.uiInside = touch.uiInside -- 780
			input.uiHeld = touch.uiHeld -- 781
			input.uiPressed = touch.uiPressed -- 782
			input.uiReleased = touch.uiReleased -- 783
			input.uiRightPressed = false -- 784
			if touch.uiHeld or touch.uiPressed then -- 784
				input.mdx = touch.uiDx -- 786
				input.mdy = touch.uiDy -- 787
				input.mx = touch.uiX -- 788
				input.my = touch.uiY -- 789
				input.inside = true -- 790
			elseif touch.hasAim then -- 790
				input.mdx = touch.aimX - input.mx -- 792
				input.mdy = touch.aimY - input.my -- 793
				input.mx = touch.aimX -- 794
				input.my = touch.aimY -- 795
				input.inside = true -- 796
			else -- 796
				input.mdx = 0 -- 798
				input.mdy = 0 -- 799
				input.inside = touch.uiInside -- 800
			end -- 800
			return -- 802
		end -- 802
		if touch.hasAim then -- 802
			input.mdx = touch.aimX - input.mx -- 805
			input.mdy = touch.aimY - input.my -- 806
			input.mx = touch.aimX -- 807
			input.my = touch.aimY -- 808
			input.inside = true -- 809
		else -- 809
			input.mdx = 0 -- 811
			input.mdy = 0 -- 812
			input.inside = false -- 813
		end -- 813
		if self.settings.modePref == "touch" and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 813
			input.uiDx = kbm.mouseStageX - input.uiX -- 817
			input.uiDy = kbm.mouseStageY - input.uiY -- 818
			input.uiX = kbm.mouseStageX -- 819
			input.uiY = kbm.mouseStageY -- 820
			input.uiInside = true -- 821
			input.uiHeld = kbm.mouseLeft -- 822
			input.uiPressed = kbm.mouseLeftPressed -- 823
			input.uiReleased = kbm.mouseLeftReleased -- 824
			input.uiRightPressed = kbm.mouseRightPressed -- 825
		else -- 825
			input.uiDx = 0 -- 827
			input.uiDy = 0 -- 828
			input.uiInside = false -- 829
			input.uiHeld = false -- 830
			input.uiPressed = false -- 831
			input.uiReleased = false -- 832
			input.uiRightPressed = false -- 833
		end -- 833
		return -- 835
	end -- 835
	if activeMode == "gamepad" then -- 835
		if gp.hasAim then -- 835
			input.mdx = gp.aimX - input.mx -- 840
			input.mdy = gp.aimY - input.my -- 841
			input.mx = gp.aimX -- 842
			input.my = gp.aimY -- 843
			input.inside = true -- 844
		else -- 844
			input.mdx = 0 -- 846
			input.mdy = 0 -- 847
			input.inside = false -- 848
		end -- 848
		if self.settings.modePref == "gamepad" and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 848
			input.uiX = touch.uiX -- 851
			input.uiY = touch.uiY -- 852
			input.uiDx = touch.uiDx -- 853
			input.uiDy = touch.uiDy -- 854
			input.uiInside = touch.uiInside -- 855
			input.uiHeld = touch.uiHeld -- 856
			input.uiPressed = touch.uiPressed -- 857
			input.uiReleased = touch.uiReleased -- 858
			input.uiRightPressed = false -- 859
		elseif self.settings.modePref == "gamepad" and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 859
			input.uiDx = kbm.mouseStageX - input.uiX -- 862
			input.uiDy = kbm.mouseStageY - input.uiY -- 863
			input.uiX = kbm.mouseStageX -- 864
			input.uiY = kbm.mouseStageY -- 865
			input.uiInside = true -- 866
			input.uiHeld = kbm.mouseLeft -- 867
			input.uiPressed = kbm.mouseLeftPressed -- 868
			input.uiReleased = kbm.mouseLeftReleased -- 869
			input.uiRightPressed = kbm.mouseRightPressed -- 870
		else -- 870
			input.uiX = input.mx -- 872
			input.uiY = input.my -- 873
			input.uiDx = 0 -- 874
			input.uiDy = 0 -- 875
			input.uiInside = false -- 876
			input.uiHeld = false -- 877
			input.uiPressed = false -- 878
			input.uiReleased = false -- 879
			input.uiRightPressed = false -- 880
		end -- 880
		return -- 882
	end -- 882
	input.mdx = kbm.mouseStageX - input.mx -- 886
	input.mdy = kbm.mouseStageY - input.my -- 887
	input.mx = kbm.mouseStageX -- 888
	input.my = kbm.mouseStageY -- 889
	input.inside = kbm.mouseInsideStage -- 890
	input.uiX = kbm.mouseStageX -- 892
	input.uiY = kbm.mouseStageY -- 893
	input.uiDx = input.mdx -- 894
	input.uiDy = input.mdy -- 895
	input.uiInside = kbm.mouseInsideStage -- 896
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 897
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 898
	input.uiReleased = kbm.mouseLeftReleased -- 899
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 900
end -- 588
return ____exports -- 588
