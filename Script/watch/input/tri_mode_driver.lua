-- [ts]: tri_mode_driver.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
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
local modeLockLabelOf = ____controls_config.modeLockLabelOf -- 29
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 30
local nextStepValue = ____controls_config.nextStepValue -- 31
local opacityLabelOf = ____controls_config.opacityLabelOf -- 32
local saveControlSettings = ____controls_config.saveControlSettings -- 33
local scaleLabelOf = ____controls_config.scaleLabelOf -- 34
local volumeSettingText = ____controls_config.volumeSettingText -- 35
local TRI_SUPPORTED_MODES = {"kbm", "touch", "gamepad"} -- 51
____exports.TRI_MODE_SETTINGS_ROWS_ANDROID = { -- 59
	{id = "modeLock", title = "锁定操作模式"}, -- 60
	{id = "modeSelect", title = "操作模式"}, -- 61
	{id = "aimAssist", title = "瞄准磁吸"}, -- 62
	{id = "gpLayout", title = "手柄确认键"}, -- 63
	{id = "crouchMode", title = "蹲伏方式"}, -- 64
	{id = "touchOpacity", title = "触控按键透度"}, -- 65
	{id = "touchScale", title = "触控按键大小"}, -- 66
	{id = "haptics", title = "触觉震动反馈"}, -- 67
	{id = "masterVol", title = "主音量"}, -- 68
	{id = "bgmVol", title = "音乐音量"}, -- 69
	{id = "sfxVol", title = "音效与环境"}, -- 70
	{id = "voiceVol", title = "人声音量"}, -- 71
	{id = "aspectMode", title = "画面比例"}, -- 72
	{id = "assistHints", title = "游戏辅助"}, -- 73
	{id = "back", title = "返回暂歇菜单"} -- 74
} -- 74
____exports.TRI_MODE_SETTINGS_ROWS_WEB = { -- 77
	{id = "modeLock", title = "锁定操作模式"}, -- 78
	{id = "modeSelect", title = "操作模式"}, -- 79
	{id = "aimAssist", title = "瞄准磁吸"}, -- 80
	{id = "gpLayout", title = "手柄确认键"}, -- 81
	{id = "crouchMode", title = "蹲伏方式"}, -- 82
	{id = "touchOpacity", title = "触控按键透度"}, -- 83
	{id = "touchScale", title = "触控按键大小"}, -- 84
	{id = "haptics", title = "触觉震动反馈"}, -- 85
	{id = "masterVol", title = "主音量"}, -- 86
	{id = "bgmVol", title = "音乐音量"}, -- 87
	{id = "sfxVol", title = "音效与环境"}, -- 88
	{id = "voiceVol", title = "人声音量"}, -- 89
	{id = "aspectMode", title = "画面比例"}, -- 90
	{id = "fullscreen", title = "显示模式"}, -- 91
	{id = "assistHints", title = "游戏辅助"}, -- 92
	{id = "back", title = "返回暂歇菜单"} -- 93
} -- 93
____exports.TRI_GUIDE_KBM = {subtitle = "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 96
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 99
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 100
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 101
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 102
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 103
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 104
}, childRows = { -- 104
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 107
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 108
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 109
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 110
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 111
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 112
}} -- 112
____exports.TRI_GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 116
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 119
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 120
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 121
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 122
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 123
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 124
}, childRows = { -- 124
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 127
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 128
	{"A 键", "跳跃攀上石阶与矮台"}, -- 129
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 130
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 131
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 132
}} -- 132
____exports.TRI_GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 136
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 139
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 140
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 141
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 142
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 143
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 144
}, childRows = { -- 144
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 147
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 148
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 149
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 150
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 151
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"} -- 152
}} -- 152
function ____exports.triKeyTagFor(action, mode, layout) -- 156
	if mode == "gamepad" then -- 156
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 158
		local backBtn = layout == "nintendo" and "A" or "B" -- 159
		if action == "interact" then -- 159
			return "Y / RB" -- 160
		end -- 160
		if action == "jump" then -- 160
			return "A" -- 161
		end -- 161
		if action == "crouch" then -- 161
			return "B" -- 162
		end -- 162
		if action == "cover" then -- 162
			return "LT / LB" -- 163
		end -- 163
		if action == "fire" then -- 163
			return "RT / X" -- 164
		end -- 164
		if action == "aim" then -- 164
			return "RT / X" -- 165
		end -- 165
		if action == "pause" then -- 165
			return "START" -- 166
		end -- 166
		if action == "retry" then -- 166
			return "长按 BACK" -- 167
		end -- 167
		if action == "confirm" then -- 167
			return confirmBtn -- 168
		end -- 168
		if action == "back" then -- 168
			return backBtn -- 169
		end -- 169
		return "L3" -- 170
	end -- 170
	if mode == "touch" then -- 170
		if action == "interact" then -- 170
			return "点按" -- 173
		end -- 173
		if action == "jump" then -- 173
			return "跳/滚" -- 174
		end -- 174
		if action == "crouch" then -- 174
			return "蹲伏" -- 175
		end -- 175
		if action == "cover" then -- 175
			return "掩体" -- 176
		end -- 176
		if action == "fire" then -- 176
			return "开火" -- 177
		end -- 177
		if action == "aim" then -- 177
			return "拖投瓶" -- 178
		end -- 178
		if action == "pause" then -- 178
			return "暂歇" -- 179
		end -- 179
		if action == "retry" then -- 179
			return "重试" -- 180
		end -- 180
		if action == "confirm" then -- 180
			return "点选" -- 181
		end -- 181
		if action == "back" then -- 181
			return "返回" -- 182
		end -- 182
		return "穿梭" -- 183
	end -- 183
	if action == "interact" then -- 183
		return "E" -- 185
	end -- 185
	if action == "jump" then -- 185
		return "SPACE" -- 186
	end -- 186
	if action == "crouch" then -- 186
		return "C / CTRL" -- 187
	end -- 187
	if action == "cover" then -- 187
		return "SHIFT" -- 188
	end -- 188
	if action == "fire" then -- 188
		return "左键" -- 189
	end -- 189
	if action == "aim" then -- 189
		return "F / 左键" -- 190
	end -- 190
	if action == "pause" then -- 190
		return "ESC" -- 191
	end -- 191
	if action == "retry" then -- 191
		return "长按 R" -- 192
	end -- 192
	if action == "confirm" then -- 192
		return "ENTER" -- 193
	end -- 193
	if action == "back" then -- 193
		return "ESC" -- 194
	end -- 194
	return "T" -- 195
end -- 156
function ____exports.triAdaptWorldKeyTag(rawKeyTag, mode) -- 198
	if mode == "kbm" then -- 198
		if rawKeyTag == "按住 F" then -- 198
			return "按住 F / 左键" -- 200
		end -- 200
		if rawKeyTag == "松开 F" then -- 200
			return "松开 F / 左键" -- 201
		end -- 201
		if rawKeyTag == "按住 Ctrl" then -- 201
			return "C / CTRL" -- 202
		end -- 202
		return rawKeyTag -- 203
	end -- 203
	if mode == "gamepad" then -- 203
		if rawKeyTag == "E" then -- 203
			return "Y" -- 206
		end -- 206
		if rawKeyTag == "按住 E" then -- 206
			return "按住 Y" -- 207
		end -- 207
		if rawKeyTag == "松开再按住 E" then -- 207
			return "松开再按 Y" -- 208
		end -- 208
		if rawKeyTag == "按住 E + D" then -- 208
			return "按住 Y + 右" -- 209
		end -- 209
		if rawKeyTag == "E 握柄 + D" then -- 209
			return "Y 握柄 + 右" -- 210
		end -- 210
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 210
			return "RT / X" -- 211
		end -- 211
		if rawKeyTag == "按住 F" then -- 211
			return "按住 RT" -- 212
		end -- 212
		if rawKeyTag == "松开 F" then -- 212
			return "松开 RT" -- 213
		end -- 213
		if rawKeyTag == "按住 Ctrl" then -- 213
			return "按住 B" -- 214
		end -- 214
		if rawKeyTag == "按住 Shift" then -- 214
			return "按住 LT" -- 215
		end -- 215
		if rawKeyTag == "连线" then -- 215
			return "摇杆/触屏连线" -- 216
		end -- 216
		if rawKeyTag == "→" then -- 216
			return "右推摇杆" -- 217
		end -- 217
		return rawKeyTag -- 218
	end -- 218
	if rawKeyTag == "E" then -- 218
		return "轻触" -- 220
	end -- 220
	if rawKeyTag == "按住 E" then -- 220
		return "长按交互" -- 221
	end -- 221
	if rawKeyTag == "松开再按住 E" then -- 221
		return "松开再长按" -- 222
	end -- 222
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 222
		return "点推车+摇杆" -- 223
	end -- 223
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 223
		return "开火" -- 224
	end -- 224
	if rawKeyTag == "按住 F" then -- 224
		return "拖投瓶" -- 225
	end -- 225
	if rawKeyTag == "松开 F" then -- 225
		return "松手投" -- 226
	end -- 226
	if rawKeyTag == "按住 Ctrl" then -- 226
		return "点蹲伏" -- 227
	end -- 227
	if rawKeyTag == "按住 Shift" then -- 227
		return "点掩体" -- 228
	end -- 228
	if rawKeyTag == "连线" then -- 228
		return "一笔划连" -- 229
	end -- 229
	return rawKeyTag -- 230
end -- 198
function ____exports.triAdaptHintSentence(text, mode, layout) -- 233
	if mode == "kbm" or text == "" then -- 233
		return text -- 234
	end -- 234
	if mode == "gamepad" then -- 234
		local backBtn = layout == "nintendo" and "A" or "B" -- 236
		return table.concat( -- 237
			__TS__StringSplit( -- 237
				table.concat( -- 237
					__TS__StringSplit( -- 237
						table.concat( -- 237
							__TS__StringSplit( -- 237
								table.concat( -- 237
									__TS__StringSplit( -- 237
										table.concat( -- 237
											__TS__StringSplit( -- 237
												table.concat( -- 237
													__TS__StringSplit( -- 237
														table.concat( -- 237
															__TS__StringSplit( -- 237
																table.concat( -- 237
																	__TS__StringSplit( -- 237
																		table.concat( -- 237
																			__TS__StringSplit( -- 237
																				table.concat( -- 237
																					__TS__StringSplit( -- 237
																						table.concat( -- 237
																							__TS__StringSplit( -- 237
																								table.concat( -- 237
																									__TS__StringSplit( -- 237
																										table.concat( -- 237
																											__TS__StringSplit( -- 237
																												table.concat( -- 237
																													__TS__StringSplit( -- 237
																														table.concat( -- 237
																															__TS__StringSplit( -- 237
																																table.concat( -- 237
																																	__TS__StringSplit( -- 237
																																		table.concat( -- 237
																																			__TS__StringSplit( -- 237
																																				table.concat( -- 237
																																					__TS__StringSplit( -- 237
																																						table.concat( -- 237
																																							__TS__StringSplit( -- 237
																																								table.concat( -- 237
																																									__TS__StringSplit( -- 237
																																										table.concat( -- 237
																																											__TS__StringSplit(text, "[SHIFT]"), -- 237
																																											"[LT/LB]" -- 238
																																										), -- 238
																																										"[CTRL]" -- 239
																																									), -- 239
																																									"[B]" -- 239
																																								), -- 239
																																								"[E]+[D]" -- 240
																																							), -- 240
																																							"[Y]+右推" -- 240
																																						), -- 240
																																						"[E]" -- 241
																																					), -- 241
																																					"[Y]" -- 241
																																				), -- 241
																																				"[F]" -- 242
																																			), -- 242
																																			"[RT/X]" -- 242
																																		), -- 242
																																		"[SPACE]" -- 243
																																	), -- 243
																																	"[A]" -- 243
																																), -- 243
																																"[W/S]" -- 244
																															), -- 244
																															"左摇杆上下" -- 244
																														), -- 244
																														"[A/D]" -- 245
																													), -- 245
																													"左摇杆左右" -- 245
																												), -- 245
																												"[W]" -- 246
																											), -- 246
																											"左摇杆向上" -- 246
																										), -- 246
																										"[S]" -- 247
																									), -- 247
																									"左摇杆向下" -- 247
																								), -- 247
																								"[ESC]" -- 248
																							), -- 248
																							"[START]" -- 248
																						), -- 248
																						"[R]" -- 249
																					), -- 249
																					"长按 [BACK]" -- 249
																				), -- 249
																				"鼠标瞄准，左键发射火铳" -- 250
																			), -- 250
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 250
																		), -- 250
																		"左键先手击倒" -- 251
																	), -- 251
																	"按 [RT/X] 先手击倒" -- 251
																), -- 251
																"左键发射火铳" -- 252
															), -- 252
															"按 [RT/X] 发射火铳" -- 252
														), -- 252
														"左键发铳" -- 253
													), -- 253
													"按 [RT/X] 发铳" -- 253
												), -- 253
												"按 E 再次启程" -- 254
											), -- 254
											"按 Y 再次启程" -- 254
										), -- 254
										"按住 E" -- 255
									), -- 255
									"按住 Y" -- 255
								), -- 255
								"方向键" -- 256
							), -- 256
							"左摇杆" -- 256
						), -- 256
						"Esc 暂歇" -- 257
					), -- 257
					"START 暂歇" -- 257
				), -- 257
				"返回" -- 258
			), -- 258
			("按 " .. backBtn) .. " 返回" or "," -- 258
		) -- 258
	end -- 258
	return table.concat( -- 260
		__TS__StringSplit( -- 260
			table.concat( -- 260
				__TS__StringSplit( -- 260
					table.concat( -- 260
						__TS__StringSplit( -- 260
							table.concat( -- 260
								__TS__StringSplit( -- 260
									table.concat( -- 260
										__TS__StringSplit( -- 260
											table.concat( -- 260
												__TS__StringSplit( -- 260
													table.concat( -- 260
														__TS__StringSplit( -- 260
															table.concat( -- 260
																__TS__StringSplit( -- 260
																	table.concat( -- 260
																		__TS__StringSplit( -- 260
																			table.concat( -- 260
																				__TS__StringSplit( -- 260
																					table.concat( -- 260
																						__TS__StringSplit( -- 260
																							table.concat( -- 260
																								__TS__StringSplit( -- 260
																									table.concat( -- 260
																										__TS__StringSplit( -- 260
																											table.concat( -- 260
																												__TS__StringSplit( -- 260
																													table.concat( -- 260
																														__TS__StringSplit( -- 260
																															table.concat( -- 260
																																__TS__StringSplit( -- 260
																																	table.concat( -- 260
																																		__TS__StringSplit( -- 260
																																			table.concat( -- 260
																																				__TS__StringSplit( -- 260
																																					table.concat( -- 260
																																						__TS__StringSplit( -- 260
																																							table.concat( -- 260
																																								__TS__StringSplit( -- 260
																																									table.concat( -- 260
																																										__TS__StringSplit( -- 260
																																											table.concat( -- 260
																																												__TS__StringSplit( -- 260
																																													table.concat( -- 260
																																														__TS__StringSplit( -- 260
																																															table.concat( -- 260
																																																__TS__StringSplit( -- 260
																																																	table.concat( -- 260
																																																		__TS__StringSplit( -- 260
																																																			table.concat( -- 260
																																																				__TS__StringSplit( -- 260
																																																					table.concat( -- 260
																																																						__TS__StringSplit( -- 260
																																																							table.concat( -- 260
																																																								__TS__StringSplit( -- 260
																																																									table.concat( -- 260
																																																										__TS__StringSplit( -- 260
																																																											table.concat( -- 260
																																																												__TS__StringSplit( -- 260
																																																													table.concat( -- 260
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 260
																																																														"点按推/拉车并推摇杆" -- 261
																																																													), -- 261
																																																													"[E]+[D]" -- 262
																																																												), -- 262
																																																												"推/拉车并推摇杆" -- 262
																																																											), -- 262
																																																											"速按 [CTRL]" -- 263
																																																										), -- 263
																																																										"点按「蹲伏」" -- 263
																																																									), -- 263
																																																									"按住 [CTRL]" -- 264
																																																								), -- 264
																																																								"点按「蹲伏」" -- 264
																																																							), -- 264
																																																							"按 [CTRL]" -- 265
																																																						), -- 265
																																																						"点按「蹲伏」" -- 265
																																																					), -- 265
																																																					"[CTRL]" -- 266
																																																				), -- 266
																																																				"「蹲伏」" -- 266
																																																			), -- 266
																																																			"按住 [SHIFT]" -- 267
																																																		), -- 267
																																																		"点按「轻步/掩体」" -- 267
																																																	), -- 267
																																																	"[SHIFT]" -- 268
																																																), -- 268
																																																"「轻步/掩体」" -- 268
																																															), -- 268
																																															"按住 [F]" -- 269
																																														), -- 269
																																														"按住「投瓶」拖拽" -- 269
																																													), -- 269
																																													"[F]" -- 270
																																												), -- 270
																																												"「投瓶」" -- 270
																																											), -- 270
																																											"按住 E" -- 271
																																										), -- 271
																																										"长按「交互」" -- 271
																																									), -- 271
																																									"按 [E]" -- 272
																																								), -- 272
																																								"点按「交互」" -- 272
																																							), -- 272
																																							"[E]" -- 273
																																						), -- 273
																																						"「交互」" -- 273
																																					), -- 273
																																					"方向键" -- 274
																																				), -- 274
																																				"左下摇杆" -- 274
																																			), -- 274
																																			"按 [ESC]" -- 275
																																		), -- 275
																																		"轻触右上「暂歇」" -- 275
																																	), -- 275
																																	"[ESC]" -- 276
																																), -- 276
																																"右上「暂歇」" -- 276
																															), -- 276
																															"按 [SPACE]" -- 277
																														), -- 277
																														"点按「翻滚/跳跃」" -- 277
																													), -- 277
																													"[SPACE]" -- 278
																												), -- 278
																												"「翻滚/跳跃」" -- 278
																											), -- 278
																											"按 [R]" -- 279
																										), -- 279
																										"在暂歇菜单重试" -- 279
																									), -- 279
																									"[A/D]" -- 280
																								), -- 280
																								"左下摇杆" -- 280
																							), -- 280
																							"[W/S]" -- 281
																						), -- 281
																						"摇杆上下" -- 281
																					), -- 281
																					"[W]" -- 282
																				), -- 282
																				"摇杆向上" -- 282
																			), -- 282
																			"[S]" -- 283
																		), -- 283
																		"摇杆向下" -- 283
																	), -- 283
																	"鼠标瞄准，左键发射火铳" -- 284
																), -- 284
																"点屏或拖「开火」发射火铳" -- 284
															), -- 284
															"左键先手击倒" -- 285
														), -- 285
														"点屏或「开火」先手击倒" -- 285
													), -- 285
													"左键发射火铳" -- 286
												), -- 286
												"点屏或「开火」发射火铳" -- 286
											), -- 286
											"左键发铳" -- 287
										), -- 287
										"点屏或「开火」发铳" -- 287
									), -- 287
									"左键" -- 288
								), -- 288
								"点屏或「开火」" -- 288
							), -- 288
							"鼠标" -- 289
						), -- 289
						"触屏" -- 289
					), -- 289
					"按 E 再次启程" -- 290
				), -- 290
				"轻触屏幕再次启程" -- 290
			), -- 290
			"Esc 暂歇" -- 291
		), -- 291
		"轻触右上暂歇" -- 291
	) -- 291
end -- 233
function ____exports.triControlsGuideRows(tab) -- 294
	if tab == "gamepad" then -- 294
		return ____exports.TRI_GUIDE_GAMEPAD -- 295
	end -- 295
	if tab == "touch" then -- 295
		return ____exports.TRI_GUIDE_TOUCH -- 296
	end -- 296
	return ____exports.TRI_GUIDE_KBM -- 297
end -- 294
function ____exports.triSettingsHeaderSummary(activeMode, settings) -- 300
	local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 301
	return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 302
end -- 300
function ____exports.triSettingsValueText(rowId, settings, activeMode, hapticsOnLabel) -- 305
	if rowId == "modeLock" then -- 305
		return modeLockLabelOf(settings.modePref) -- 312
	end -- 312
	if rowId == "modeSelect" then -- 312
		return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 315
	end -- 315
	if rowId == "modePref" then -- 315
		return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 320
	end -- 320
	if rowId == "aimAssist" then -- 320
		return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 324
	end -- 324
	if rowId == "gpLayout" then -- 324
		return layoutLabelOf(settings.gamepadLayout) -- 325
	end -- 325
	if rowId == "crouchMode" then -- 325
		return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 326
	end -- 326
	if rowId == "touchOpacity" then -- 326
		return opacityLabelOf(settings.touchOpacity) -- 327
	end -- 327
	if rowId == "touchScale" then -- 327
		return scaleLabelOf(settings.touchScale) -- 328
	end -- 328
	if rowId == "haptics" then -- 328
		return settings.haptics and hapticsOnLabel or "关" -- 329
	end -- 329
	if rowId == "aspectMode" then -- 329
		return aspectModeLabelOf(settings.aspectMode) -- 330
	end -- 330
	if rowId == "fullscreen" then -- 330
		return App.fullScreen and "全屏" or "窗口" -- 331
	end -- 331
	if rowId == "assistHints" then -- 331
		return settings.assistHints and "开" or "关" -- 332
	end -- 332
	return volumeSettingText(rowId, settings) -- 333
end -- 305
function ____exports.triApplySettingsDelta(rowId, delta, settings, input, vibrateOnHapticsToggle) -- 336
	if rowId == "back" then -- 336
		return "back" -- 343
	end -- 343
	if rowId == "fullscreen" then -- 343
		return "display" -- 344
	end -- 344
	local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 345
	local wrap = math.abs(delta) >= 2 -- 346
	if rowId == "modeLock" then -- 346
		input:toggleModeLock() -- 348
		return "control" -- 349
	end -- 349
	if rowId == "modeSelect" then -- 349
		input:cycleLockedMode(step) -- 352
		return "control" -- 353
	end -- 353
	if rowId == "modePref" then -- 353
		input:cycleModePref(step) -- 356
		return "control" -- 357
	end -- 357
	if rowId == "aimAssist" then -- 357
		settings.aimAssist = not settings.aimAssist -- 360
		saveControlSettings(settings) -- 361
		return "control" -- 362
	end -- 362
	if rowId == "gpLayout" then -- 362
		settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 365
		input.gamepadLayout = settings.gamepadLayout -- 366
		saveControlSettings(settings) -- 367
		return "control" -- 368
	end -- 368
	if rowId == "crouchMode" then -- 368
		settings.crouchToggle = not settings.crouchToggle -- 371
		saveControlSettings(settings) -- 372
		return "control" -- 373
	end -- 373
	if rowId == "touchOpacity" then -- 373
		settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 376
		saveControlSettings(settings) -- 377
		return "control" -- 378
	end -- 378
	if rowId == "touchScale" then -- 378
		settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 381
		saveControlSettings(settings) -- 382
		return "control" -- 383
	end -- 383
	if rowId == "haptics" then -- 383
		settings.haptics = not settings.haptics -- 386
		saveControlSettings(settings) -- 387
		if vibrateOnHapticsToggle and settings.haptics then -- 387
			input:vibrate(0.018) -- 389
		end -- 389
		return "control" -- 391
	end -- 391
	if rowId == "aspectMode" then -- 391
		settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 394
		settings.aspectModeExplicit = true -- 395
		saveControlSettings(settings) -- 396
		return "viewport" -- 397
	end -- 397
	if rowId == "assistHints" then -- 397
		settings.assistHints = not settings.assistHints -- 400
		saveControlSettings(settings) -- 401
		return "assist" -- 402
	end -- 402
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 402
		return "audio" -- 404
	end -- 404
	return "none" -- 405
end -- 336
____exports.TriModeInputDriver = __TS__Class() -- 408
local TriModeInputDriver = ____exports.TriModeInputDriver -- 408
TriModeInputDriver.name = "TriModeInputDriver" -- 408
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 421
	self.kbm = __TS__New(KbmPoller) -- 411
	self.kbmAssist = __TS__New(KbmAssistState) -- 414
	self.lastEnemyTargets = {} -- 419
	self.settings = settings -- 422
	self.config = config -- 423
	self.defaultMode = config.defaultMode -- 424
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 425
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 429
end -- 421
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 432
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 433
	self.touchRouter:attach(parent) -- 437
	self.gamepadRouter:attach(parent) -- 438
	if self.touchControls == nil then -- 438
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 440
	end -- 440
end -- 432
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 444
	if self.settings.modePref == "touch" then -- 444
		return true -- 445
	end -- 445
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 445
		return false -- 446
	end -- 446
	return mode == "touch" -- 447
end -- 444
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 450
	if self.touchControls == nil then -- 450
		return -- 452
	end -- 452
	local activeMode = modeOverride or ctx.input.inputMode -- 454
	local pref = self.settings.modePref -- 455
	local modeLocked = pref ~= "auto" -- 456
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 457
	self.touchControls:syncContext({ -- 458
		viewport = ctx.viewport, -- 459
		mode = ctx.mode, -- 460
		screen = ctx.screen, -- 461
		play = ctx.play, -- 462
		run = ctx.run, -- 463
		cam = ctx.cam, -- 464
		router = self.touchRouter, -- 465
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 466
		activeInputMode = activeMode, -- 467
		modeLocked = modeLocked, -- 468
		inMenuScreen = inMenuScreen, -- 469
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 470
		allowMouseOnOverlay = false, -- 472
		showWebTopPills = self.config.showWebTopPills, -- 473
		canToggleFullscreen = self.config.canToggleFullscreen, -- 474
		assistHintsEnabled = ctx.assistHintsEnabled, -- 475
		isMuted = ctx.isMuted, -- 476
		isFullscreen = ctx.isFullscreen, -- 477
		storyTalentBoxes = ctx.storyTalentBoxes, -- 478
		escortDeathBoxes = ctx.escortDeathBoxes, -- 479
		ledgerOpen = ctx.ledgerOpen, -- 480
		ledgerBox = ctx.ledgerBox, -- 481
		talentToggleBox = ctx.talentToggleBox, -- 482
		hudPauseBox = ctx.hudPauseBox, -- 483
		reloadWheelLayout = ctx.reloadWheelLayout, -- 484
		craftSelectedIdx = ctx.craftSelectedIdx, -- 485
		enemyTargets = self.lastEnemyTargets, -- 486
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 487
	}) -- 487
end -- 450
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 491
	local vp = ctx.viewport -- 492
	local p = ctx.play -- 493
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 494
	local gameplayActive = isPlayMode -- 495
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 496
	if not ____temp_2 then -- 496
		local ____opt_0 = p.tutorialGuide -- 496
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 496
	end -- 496
	local modal = ____temp_2 -- 496
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 499
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 500
	local talentOfferCount = #ctx.storyTalentBoxes -- 501
	local ____temp_3 -- 502
	if isPlayMode and p ~= nil then -- 502
		____temp_3 = isCutsceneBlockingPlay(p) -- 502
	else -- 502
		____temp_3 = false -- 502
	end -- 502
	local cutsceneBlocking = ____temp_3 -- 502
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 503
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 504
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 505
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 507
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 509
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 515
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 518
	self.lastSyncCtx = ctx -- 522
	self.lastEnemyTargets = enemyTargets -- 523
	self:syncTouchOverlay(ctx) -- 524
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 526
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 527
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 528
	local gpCtx = { -- 530
		stageW = vp.stageW, -- 531
		stageH = vp.stageH, -- 532
		uiScale = vp.uiScale, -- 533
		modal = modal, -- 534
		gameplayActive = gameplayActive, -- 535
		reloadActive = reloadActive, -- 536
		craftActive = craftActive, -- 537
		talentOfferCount = talentOfferCount, -- 538
		childMode = p ~= nil and p.childMode, -- 539
		allowDepth = allowDepth, -- 540
		canShoot = canShoot, -- 541
		canBottleAim = canBottleAim, -- 542
		playerRolling = p ~= nil and p.player.rollT > 0, -- 543
		inLowArch = inLowArch, -- 544
		inTowerEnd = inTowerEnd, -- 545
		playerFacing = p ~= nil and p.player.facing or 1, -- 546
		playerScreenX = playerScreenX, -- 547
		playerScreenY = playerScreenY, -- 548
		enemyTargets = enemyTargets -- 549
	} -- 549
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 551
end -- 491
function TriModeInputDriver.prototype.renderOverlay(self) -- 554
	local ____opt_8 = self.touchControls -- 554
	if ____opt_8 ~= nil then -- 554
		____opt_8:render(self.touchRouter) -- 555
	end -- 555
end -- 554
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 558
	self.kbm:clearTransient() -- 559
	self.kbmAssist:reset(keepTouchToggles) -- 560
	self.touchRouter:releaseAll(keepTouchToggles) -- 561
	self.gamepadRouter:clearTransient() -- 562
end -- 558
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 565
	self.touchRouter:vibrate(seconds) -- 566
end -- 565
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 569
	if mode ~= "touch" then -- 569
		self.touchRouter:releaseAll(false) -- 572
	end -- 572
	if mode ~= "gamepad" then -- 572
		self.gamepadRouter:clearTransient() -- 575
	end -- 575
	if mode ~= "kbm" then -- 575
		self.kbm:clearTransient() -- 578
		self.kbmAssist:reset(false) -- 579
	end -- 579
	if self.lastSyncCtx ~= nil then -- 579
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 583
	end -- 583
end -- 569
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 587
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 588
end -- 587
function TriModeInputDriver.prototype.getKbmPoller(self) -- 591
	return self.kbm -- 592
end -- 591
function TriModeInputDriver.prototype.getTouchRouter(self) -- 595
	return self.touchRouter -- 596
end -- 595
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 599
	return self.gamepadRouter -- 600
end -- 599
function TriModeInputDriver.prototype.getTouchControls(self) -- 603
	return self.touchControls -- 604
end -- 603
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 607
	self.touchRouter:injectTouch( -- 608
		phase, -- 608
		id, -- 608
		x, -- 608
		y, -- 608
		fromMouse == true -- 608
	) -- 608
end -- 607
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 611
	if button == nil then -- 611
		button = 1 -- 611
	end -- 611
	self.kbm:injectMouseEvent(phase, x, y, button) -- 612
end -- 611
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 615
	self.gamepadRouter:setSimulatedState(state) -- 616
end -- 615
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 619
	if dt == nil then -- 619
		dt = 1 / 60 -- 619
	end -- 619
	local safeDt = math.min( -- 620
		0.05, -- 620
		math.max(0.001, dt) -- 620
	) -- 620
	input.gamepadLayout = self.settings.gamepadLayout -- 621
	local touch = self.touchRouter:consumeSnapshot() -- 623
	local gp = self.gamepadRouter:consumeSnapshot() -- 624
	local kbm = self.kbm:sample( -- 625
		input:getStageViewport(), -- 625
		safeDt -- 625
	) -- 625
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 625
		input.userInteracted = true -- 628
	end -- 628
	local arb = arbitrateInputMode({ -- 632
		modePref = self.settings.modePref, -- 633
		currentMode = input.inputMode, -- 634
		supportedModes = TRI_SUPPORTED_MODES, -- 635
		kbmActionSeq = kbm.kbmActionSeq, -- 636
		kbmMotionSeq = kbm.kbmMotionSeq, -- 637
		touchActionSeq = touch.touchActionSeq, -- 638
		gamepadActionSeq = gp.gamepadActionSeq, -- 639
		gamepadMotionSeq = gp.gamepadMotionSeq -- 640
	}) -- 640
	if arb.switched then -- 640
		input:setInputMode(arb.nextMode) -- 643
	end -- 643
	local activeMode = input.inputMode -- 646
	local ____temp_10 -- 647
	if activeMode == "kbm" then -- 647
		____temp_10 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 648
	else -- 648
		____temp_10 = false -- 649
	end -- 649
	local kbmCrouchHeld = ____temp_10 -- 647
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 650
	if activeMode == "kbm" then -- 650
		input.moveX = kbm.moveX -- 655
		input.moveY = kbm.moveY -- 656
	elseif activeMode == "gamepad" then -- 656
		input.moveX = gp.moveX -- 658
		input.moveY = gp.moveY -- 659
	else -- 659
		input.moveX = touch.moveX -- 661
		input.moveY = touch.moveY -- 662
	end -- 662
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 665
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 666
	input:applyKeyHeld( -- 670
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 671
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 672
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 673
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 674
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 675
		rawFireHeld, -- 676
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 677
		activeMode == "kbm" and kbm.pause, -- 678
		false, -- 679
		activeMode == "kbm" and kbm.toggleView, -- 680
		activeMode == "kbm" and kbm.tab -- 681
	) -- 681
	input:resetFrameSignals() -- 684
	if activeMode == "kbm" then -- 684
		input.uiWheelY = kbm.mouseWheelY -- 688
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 689
		input.retryTapPressed = kbm.retryTapPressed -- 690
		if kbm.pausePressed then -- 690
			input.pause.pressed = true -- 691
		end -- 691
		if kbmRetry.triggered then -- 691
			input.retry.pressed = true -- 692
		end -- 692
		if kbm.mouseClicked then -- 692
			input.splashSkipPressed = true -- 693
		end -- 693
		input.navUp = kbm.navUp -- 695
		input.navDown = kbm.navDown -- 696
		input.navLeft = kbm.navLeft -- 697
		input.navRight = kbm.navRight -- 698
		input.navConfirm = kbm.navConfirm -- 699
		input.craftConfirm = kbm.uiConfirmWithE -- 700
		input.craftCancel = kbm.uiBackSpace -- 701
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 702
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 703
		if kCol ~= 0 or kRow ~= 0 then -- 703
			input.reloadDirCol = kCol -- 705
			input.reloadDirRow = kRow -- 706
			input.reloadStepEdge = true -- 707
			input.reloadAutoStep = false -- 708
		end -- 708
		input.reloadConfirm = kbm.uiConfirmWithE -- 710
		input.reloadReset = kbm.uiBackSpace -- 711
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 711
			input.bottleCanceled = true -- 713
		end -- 713
		input:applyPickRoom(kbm.pick) -- 715
	else -- 715
		input:applyPickRoom(0) -- 717
	end -- 717
	if activeMode == "gamepad" then -- 717
		if gp.jumpPressed then -- 717
			input.jump.pressed = true -- 722
		end -- 722
		if gp.crouchPressed then -- 722
			input.crouch.pressed = true -- 723
		end -- 723
		if gp.interactPressed then -- 723
			input.interact.pressed = true -- 724
		end -- 724
		if gp.aimPressed then -- 724
			input.aim.pressed = true -- 725
		end -- 725
		if gp.firePressed then -- 725
			input.fire.pressed = true -- 726
		end -- 726
		if gp.flarePressed then -- 726
			input.flare.pressed = true -- 727
		end -- 727
		if gp.pausePressed then -- 727
			input.pause.pressed = true -- 728
		end -- 728
		if gp.retryPressed then -- 728
			input.retry.pressed = true -- 729
		end -- 729
		if gp.artifactPressed then -- 729
			input.artifactTogglePressed = true -- 730
		end -- 730
		if gp.anyButtonPressed then -- 730
			input.splashSkipPressed = true -- 731
		end -- 731
		if gp.bottleCanceled then -- 731
			input.bottleCanceled = true -- 733
			input.aim.held = false -- 734
			input.aim.pressed = false -- 735
			input.aim.released = false -- 736
		end -- 736
		if gp.navUp then -- 736
			input.navUp = true -- 738
		end -- 738
		if gp.navDown then -- 738
			input.navDown = true -- 739
		end -- 739
		if gp.navLeft then -- 739
			input.navLeft = true -- 740
		end -- 740
		if gp.navRight then -- 740
			input.navRight = true -- 741
		end -- 741
		if gp.navConfirm then -- 741
			input.navConfirm = true -- 743
			input.craftConfirm = true -- 744
		end -- 744
		if gp.navBack then -- 744
			input.navBack = true -- 747
			input.craftCancel = true -- 748
		end -- 748
		input.navPrevTab = gp.navPrevTab -- 750
		input.navNextTab = gp.navNextTab -- 751
		if gp.reloadStepEdge then -- 751
			input.reloadDirCol = gp.reloadDirCol -- 753
			input.reloadDirRow = gp.reloadDirRow -- 754
			input.reloadStepEdge = true -- 755
			input.reloadAutoStep = gp.reloadAutoStep -- 756
		end -- 756
		if gp.reloadConfirm then -- 756
			input.reloadConfirm = true -- 758
		end -- 758
		if gp.reloadReset then -- 758
			input.reloadReset = true -- 759
		end -- 759
		input.talentDelta = gp.talentDelta -- 760
		input.talentConfirm = gp.talentConfirm -- 761
	end -- 761
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 764
	if activeMode == "touch" then -- 764
		if touch.jumpPressed then -- 764
			input.jump.pressed = true -- 771
		end -- 771
		if touch.interactPressed then -- 771
			input.interact.pressed = true -- 772
		end -- 772
		if touch.firePressed then -- 772
			input.fire.pressed = true -- 773
		end -- 773
		if touch.flarePressed then -- 773
			input.flare.pressed = true -- 774
		end -- 774
		if touch.pausePressed then -- 774
			input.pause.pressed = true -- 775
		end -- 775
		if touch.retryPressed then -- 775
			input.retry.pressed = true -- 776
		end -- 776
		if touch.artifactPressed then -- 776
			input.artifactTogglePressed = true -- 777
		end -- 777
		if touch.mutePressed then -- 777
			input.muteTogglePressed = true -- 778
		end -- 778
		if touch.fullscreenPressed then -- 778
			input.fullscreenTogglePressed = true -- 779
		end -- 779
		if touch.anyTapBegan then -- 779
			input.splashSkipPressed = true -- 780
		end -- 780
		if touch.zoneTap ~= "" then -- 780
			input.touchZoneTap = touch.zoneTap -- 781
		end -- 781
		if touch.navUp then -- 781
			input.navUp = true -- 782
		end -- 782
		if touch.navDown then -- 782
			input.navDown = true -- 783
		end -- 783
		if touch.navLeft then -- 783
			input.navLeft = true -- 784
		end -- 784
		if touch.navRight then -- 784
			input.navRight = true -- 785
		end -- 785
		if touch.navConfirm then -- 785
			input.navConfirm = true -- 787
			input.craftConfirm = true -- 788
		end -- 788
		if touch.navBack then -- 788
			input.navBack = true -- 791
			input.craftCancel = true -- 792
		end -- 792
		if touch.bottleCanceled then -- 792
			input.bottleCanceled = true -- 795
			input.aim.held = false -- 796
			input.aim.pressed = false -- 797
			input.aim.released = false -- 798
		end -- 798
	end -- 798
	input.frameInteractPressed = input.interact.pressed -- 802
	local modeLocked = self.settings.modePref ~= "auto" -- 804
	local syncCtx = self.lastSyncCtx -- 805
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 806
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 807
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 808
	if modeLocked and inActivePlay then -- 808
		if activeMode ~= "touch" and touch.emergencyPausePressed then -- 808
			input.pause.pressed = true -- 813
		end -- 813
		local uiScale = math.max( -- 815
			0.25, -- 815
			input:getStageViewport().uiScale -- 815
		) -- 815
		local ____temp_11 -- 816
		if syncCtx ~= nil then -- 816
			____temp_11 = syncCtx.hudPauseBox -- 816
		else -- 816
			____temp_11 = nil -- 816
		end -- 816
		local pauseBox = ____temp_11 -- 816
		local mouseHitHudPause = kbm.mouseLeftPressed and kbm.mouseInsideStage and pauseBox ~= nil and pauseBox.width > 0 and pauseBox:containsPoint(Vec2(kbm.mouseStageX / uiScale, kbm.mouseStageY / uiScale)) -- 817
		if activeMode == "gamepad" and mouseHitHudPause then -- 817
			input.pause.pressed = true -- 821
		elseif activeMode == "touch" and kbm.mouseLeftPressed and (self.touchRouter:hitsPauseButton(kbm.mouseViewX, kbm.mouseViewY) or mouseHitHudPause) then -- 821
			input.pause.pressed = true -- 824
		end -- 824
	end -- 824
	if modeLocked and inSettingsScreen then -- 824
		if activeMode ~= "kbm" then -- 824
			if kbm.navUp then -- 824
				input.navUp = true -- 831
			end -- 831
			if kbm.navDown then -- 831
				input.navDown = true -- 832
			end -- 832
			if kbm.navLeft then -- 832
				input.navLeft = true -- 833
			end -- 833
			if kbm.navRight then -- 833
				input.navRight = true -- 834
			end -- 834
			if kbm.navConfirm then -- 834
				input.navConfirm = true -- 835
			end -- 835
			if kbm.pausePressed then -- 835
				input.navBack = true -- 836
			end -- 836
		end -- 836
		if activeMode ~= "gamepad" then -- 836
			if gp.dpadUp then -- 836
				input.navUp = true -- 839
			end -- 839
			if gp.dpadDown then -- 839
				input.navDown = true -- 840
			end -- 840
			if gp.dpadLeft then -- 840
				input.navLeft = true -- 841
			end -- 841
			if gp.dpadRight then -- 841
				input.navRight = true -- 842
			end -- 842
			if gp.navConfirm then -- 842
				input.navConfirm = true -- 843
			end -- 843
			if gp.navBack then -- 843
				input.navBack = true -- 844
			end -- 844
		end -- 844
	end -- 844
	local allowMenuPointerEscape = modeLocked and inMenuScreen -- 849
	if activeMode == "touch" then -- 849
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 849
			input.uiX = touch.uiX -- 853
			input.uiY = touch.uiY -- 854
			input.uiDx = touch.uiDx -- 855
			input.uiDy = touch.uiDy -- 856
			input.uiInside = touch.uiInside -- 857
			input.uiHeld = touch.uiHeld -- 858
			input.uiPressed = touch.uiPressed -- 859
			input.uiReleased = touch.uiReleased -- 860
			input.uiRightPressed = false -- 861
			if touch.uiHeld or touch.uiPressed then -- 861
				input.mdx = touch.uiDx -- 863
				input.mdy = touch.uiDy -- 864
				input.mx = touch.uiX -- 865
				input.my = touch.uiY -- 866
				input.inside = true -- 867
			elseif touch.hasAim then -- 867
				input.mdx = touch.aimX - input.mx -- 869
				input.mdy = touch.aimY - input.my -- 870
				input.mx = touch.aimX -- 871
				input.my = touch.aimY -- 872
				input.inside = true -- 873
			else -- 873
				input.mdx = 0 -- 875
				input.mdy = 0 -- 876
				input.inside = touch.uiInside -- 877
			end -- 877
			return -- 879
		end -- 879
		if touch.hasAim then -- 879
			input.mdx = touch.aimX - input.mx -- 882
			input.mdy = touch.aimY - input.my -- 883
			input.mx = touch.aimX -- 884
			input.my = touch.aimY -- 885
			input.inside = true -- 886
		else -- 886
			input.mdx = 0 -- 888
			input.mdy = 0 -- 889
			input.inside = false -- 890
		end -- 890
		if allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 890
			input.uiDx = kbm.mouseStageX - input.uiX -- 894
			input.uiDy = kbm.mouseStageY - input.uiY -- 895
			input.uiX = kbm.mouseStageX -- 896
			input.uiY = kbm.mouseStageY -- 897
			input.uiInside = true -- 898
			input.uiHeld = kbm.mouseLeft -- 899
			input.uiPressed = kbm.mouseLeftPressed -- 900
			input.uiReleased = kbm.mouseLeftReleased -- 901
			input.uiRightPressed = kbm.mouseRightPressed -- 902
		else -- 902
			input.uiDx = 0 -- 904
			input.uiDy = 0 -- 905
			input.uiInside = false -- 906
			input.uiHeld = false -- 907
			input.uiPressed = false -- 908
			input.uiReleased = false -- 909
			input.uiRightPressed = false -- 910
		end -- 910
		return -- 912
	end -- 912
	if activeMode == "gamepad" then -- 912
		if gp.hasAim then -- 912
			input.mdx = gp.aimX - input.mx -- 917
			input.mdy = gp.aimY - input.my -- 918
			input.mx = gp.aimX -- 919
			input.my = gp.aimY -- 920
			input.inside = true -- 921
		else -- 921
			input.mdx = 0 -- 923
			input.mdy = 0 -- 924
			input.inside = false -- 925
		end -- 925
		if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 925
			input.uiX = touch.uiX -- 928
			input.uiY = touch.uiY -- 929
			input.uiDx = touch.uiDx -- 930
			input.uiDy = touch.uiDy -- 931
			input.uiInside = touch.uiInside -- 932
			input.uiHeld = touch.uiHeld -- 933
			input.uiPressed = touch.uiPressed -- 934
			input.uiReleased = touch.uiReleased -- 935
			input.uiRightPressed = false -- 936
		elseif allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 936
			input.uiDx = kbm.mouseStageX - input.uiX -- 939
			input.uiDy = kbm.mouseStageY - input.uiY -- 940
			input.uiX = kbm.mouseStageX -- 941
			input.uiY = kbm.mouseStageY -- 942
			input.uiInside = true -- 943
			input.uiHeld = kbm.mouseLeft -- 944
			input.uiPressed = kbm.mouseLeftPressed -- 945
			input.uiReleased = kbm.mouseLeftReleased -- 946
			input.uiRightPressed = kbm.mouseRightPressed -- 947
		else -- 947
			input.uiX = input.mx -- 949
			input.uiY = input.my -- 950
			input.uiDx = 0 -- 951
			input.uiDy = 0 -- 952
			input.uiInside = false -- 953
			input.uiHeld = false -- 954
			input.uiPressed = false -- 955
			input.uiReleased = false -- 956
			input.uiRightPressed = false -- 957
		end -- 957
		return -- 959
	end -- 959
	input.mdx = kbm.mouseStageX - input.mx -- 963
	input.mdy = kbm.mouseStageY - input.my -- 964
	input.mx = kbm.mouseStageX -- 965
	input.my = kbm.mouseStageY -- 966
	input.inside = kbm.mouseInsideStage -- 967
	if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 967
		input.uiX = touch.uiX -- 970
		input.uiY = touch.uiY -- 971
		input.uiDx = touch.uiDx -- 972
		input.uiDy = touch.uiDy -- 973
		input.uiInside = touch.uiInside -- 974
		input.uiHeld = touch.uiHeld -- 975
		input.uiPressed = touch.uiPressed -- 976
		input.uiReleased = touch.uiReleased -- 977
		input.uiRightPressed = false -- 978
		return -- 979
	end -- 979
	input.uiX = kbm.mouseStageX -- 982
	input.uiY = kbm.mouseStageY -- 983
	input.uiDx = input.mdx -- 984
	input.uiDy = input.mdy -- 985
	input.uiInside = kbm.mouseInsideStage -- 986
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 987
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 988
	input.uiReleased = kbm.mouseLeftReleased -- 989
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 990
end -- 619
return ____exports -- 619