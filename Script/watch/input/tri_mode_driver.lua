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
		saveControlSettings(settings) -- 395
		return "viewport" -- 396
	end -- 396
	if rowId == "assistHints" then -- 396
		settings.assistHints = not settings.assistHints -- 399
		saveControlSettings(settings) -- 400
		return "assist" -- 401
	end -- 401
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 401
		return "audio" -- 403
	end -- 403
	return "none" -- 404
end -- 336
____exports.TriModeInputDriver = __TS__Class() -- 407
local TriModeInputDriver = ____exports.TriModeInputDriver -- 407
TriModeInputDriver.name = "TriModeInputDriver" -- 407
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 420
	self.kbm = __TS__New(KbmPoller) -- 410
	self.kbmAssist = __TS__New(KbmAssistState) -- 413
	self.lastEnemyTargets = {} -- 418
	self.settings = settings -- 421
	self.config = config -- 422
	self.defaultMode = config.defaultMode -- 423
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 424
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 428
end -- 420
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 431
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 432
	self.touchRouter:attach(parent) -- 436
	self.gamepadRouter:attach(parent) -- 437
	if self.touchControls == nil then -- 437
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 439
	end -- 439
end -- 431
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 443
	if self.settings.modePref == "touch" then -- 443
		return true -- 444
	end -- 444
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 444
		return false -- 445
	end -- 445
	return mode == "touch" -- 446
end -- 443
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 449
	if self.touchControls == nil then -- 449
		return -- 451
	end -- 451
	local activeMode = modeOverride or ctx.input.inputMode -- 453
	local pref = self.settings.modePref -- 454
	local modeLocked = pref ~= "auto" -- 455
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 456
	self.touchControls:syncContext({ -- 457
		viewport = ctx.viewport, -- 458
		mode = ctx.mode, -- 459
		screen = ctx.screen, -- 460
		play = ctx.play, -- 461
		run = ctx.run, -- 462
		cam = ctx.cam, -- 463
		router = self.touchRouter, -- 464
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 465
		activeInputMode = activeMode, -- 466
		modeLocked = modeLocked, -- 467
		inMenuScreen = inMenuScreen, -- 468
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 469
		allowMouseOnOverlay = false, -- 471
		showWebTopPills = self.config.showWebTopPills, -- 472
		canToggleFullscreen = self.config.canToggleFullscreen, -- 473
		assistHintsEnabled = ctx.assistHintsEnabled, -- 474
		isMuted = ctx.isMuted, -- 475
		isFullscreen = ctx.isFullscreen, -- 476
		storyTalentBoxes = ctx.storyTalentBoxes, -- 477
		escortDeathBoxes = ctx.escortDeathBoxes, -- 478
		ledgerOpen = ctx.ledgerOpen, -- 479
		ledgerBox = ctx.ledgerBox, -- 480
		talentToggleBox = ctx.talentToggleBox, -- 481
		hudPauseBox = ctx.hudPauseBox, -- 482
		reloadWheelLayout = ctx.reloadWheelLayout, -- 483
		craftSelectedIdx = ctx.craftSelectedIdx, -- 484
		enemyTargets = self.lastEnemyTargets, -- 485
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 486
	}) -- 486
end -- 449
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 490
	local vp = ctx.viewport -- 491
	local p = ctx.play -- 492
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 493
	local gameplayActive = isPlayMode -- 494
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 495
	if not ____temp_2 then -- 495
		local ____opt_0 = p.tutorialGuide -- 495
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 495
	end -- 495
	local modal = ____temp_2 -- 495
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 498
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 499
	local talentOfferCount = #ctx.storyTalentBoxes -- 500
	local ____temp_3 -- 501
	if isPlayMode and p ~= nil then -- 501
		____temp_3 = isCutsceneBlockingPlay(p) -- 501
	else -- 501
		____temp_3 = false -- 501
	end -- 501
	local cutsceneBlocking = ____temp_3 -- 501
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 502
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 503
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 504
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 506
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 508
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 514
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 517
	self.lastSyncCtx = ctx -- 521
	self.lastEnemyTargets = enemyTargets -- 522
	self:syncTouchOverlay(ctx) -- 523
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 525
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 526
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 527
	local gpCtx = { -- 529
		stageW = vp.stageW, -- 530
		stageH = vp.stageH, -- 531
		uiScale = vp.uiScale, -- 532
		modal = modal, -- 533
		gameplayActive = gameplayActive, -- 534
		reloadActive = reloadActive, -- 535
		craftActive = craftActive, -- 536
		talentOfferCount = talentOfferCount, -- 537
		childMode = p ~= nil and p.childMode, -- 538
		allowDepth = allowDepth, -- 539
		canShoot = canShoot, -- 540
		canBottleAim = canBottleAim, -- 541
		playerRolling = p ~= nil and p.player.rollT > 0, -- 542
		inLowArch = inLowArch, -- 543
		inTowerEnd = inTowerEnd, -- 544
		playerFacing = p ~= nil and p.player.facing or 1, -- 545
		playerScreenX = playerScreenX, -- 546
		playerScreenY = playerScreenY, -- 547
		enemyTargets = enemyTargets -- 548
	} -- 548
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 550
end -- 490
function TriModeInputDriver.prototype.renderOverlay(self) -- 553
	local ____opt_8 = self.touchControls -- 553
	if ____opt_8 ~= nil then -- 553
		____opt_8:render(self.touchRouter) -- 554
	end -- 554
end -- 553
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 557
	self.kbm:clearTransient() -- 558
	self.kbmAssist:reset(keepTouchToggles) -- 559
	self.touchRouter:releaseAll(keepTouchToggles) -- 560
	self.gamepadRouter:clearTransient() -- 561
end -- 557
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 564
	self.touchRouter:vibrate(seconds) -- 565
end -- 564
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 568
	if mode ~= "touch" then -- 568
		self.touchRouter:releaseAll(false) -- 571
	end -- 571
	if mode ~= "gamepad" then -- 571
		self.gamepadRouter:clearTransient() -- 574
	end -- 574
	if mode ~= "kbm" then -- 574
		self.kbm:clearTransient() -- 577
		self.kbmAssist:reset(false) -- 578
	end -- 578
	if self.lastSyncCtx ~= nil then -- 578
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 582
	end -- 582
end -- 568
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 586
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 587
end -- 586
function TriModeInputDriver.prototype.getKbmPoller(self) -- 590
	return self.kbm -- 591
end -- 590
function TriModeInputDriver.prototype.getTouchRouter(self) -- 594
	return self.touchRouter -- 595
end -- 594
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 598
	return self.gamepadRouter -- 599
end -- 598
function TriModeInputDriver.prototype.getTouchControls(self) -- 602
	return self.touchControls -- 603
end -- 602
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 606
	self.touchRouter:injectTouch( -- 607
		phase, -- 607
		id, -- 607
		x, -- 607
		y, -- 607
		fromMouse == true -- 607
	) -- 607
end -- 606
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 610
	if button == nil then -- 610
		button = 1 -- 610
	end -- 610
	self.kbm:injectMouseEvent(phase, x, y, button) -- 611
end -- 610
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 614
	self.gamepadRouter:setSimulatedState(state) -- 615
end -- 614
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 618
	if dt == nil then -- 618
		dt = 1 / 60 -- 618
	end -- 618
	local safeDt = math.min( -- 619
		0.05, -- 619
		math.max(0.001, dt) -- 619
	) -- 619
	input.gamepadLayout = self.settings.gamepadLayout -- 620
	local touch = self.touchRouter:consumeSnapshot() -- 622
	local gp = self.gamepadRouter:consumeSnapshot() -- 623
	local kbm = self.kbm:sample( -- 624
		input:getStageViewport(), -- 624
		safeDt -- 624
	) -- 624
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 624
		input.userInteracted = true -- 627
	end -- 627
	local arb = arbitrateInputMode({ -- 631
		modePref = self.settings.modePref, -- 632
		currentMode = input.inputMode, -- 633
		supportedModes = TRI_SUPPORTED_MODES, -- 634
		kbmActionSeq = kbm.kbmActionSeq, -- 635
		kbmMotionSeq = kbm.kbmMotionSeq, -- 636
		touchActionSeq = touch.touchActionSeq, -- 637
		gamepadActionSeq = gp.gamepadActionSeq, -- 638
		gamepadMotionSeq = gp.gamepadMotionSeq -- 639
	}) -- 639
	if arb.switched then -- 639
		input:setInputMode(arb.nextMode) -- 642
	end -- 642
	local activeMode = input.inputMode -- 645
	local ____temp_10 -- 646
	if activeMode == "kbm" then -- 646
		____temp_10 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 647
	else -- 647
		____temp_10 = false -- 648
	end -- 648
	local kbmCrouchHeld = ____temp_10 -- 646
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 649
	if activeMode == "kbm" then -- 649
		input.moveX = kbm.moveX -- 654
		input.moveY = kbm.moveY -- 655
	elseif activeMode == "gamepad" then -- 655
		input.moveX = gp.moveX -- 657
		input.moveY = gp.moveY -- 658
	else -- 658
		input.moveX = touch.moveX -- 660
		input.moveY = touch.moveY -- 661
	end -- 661
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 664
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 665
	input:applyKeyHeld( -- 669
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 670
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 671
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 672
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 673
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 674
		rawFireHeld, -- 675
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 676
		activeMode == "kbm" and kbm.pause, -- 677
		false, -- 678
		activeMode == "kbm" and kbm.toggleView, -- 679
		activeMode == "kbm" and kbm.tab -- 680
	) -- 680
	input:resetFrameSignals() -- 683
	if activeMode == "kbm" then -- 683
		input.uiWheelY = kbm.mouseWheelY -- 687
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 688
		input.retryTapPressed = kbm.retryTapPressed -- 689
		if kbm.pausePressed then -- 689
			input.pause.pressed = true -- 690
		end -- 690
		if kbmRetry.triggered then -- 690
			input.retry.pressed = true -- 691
		end -- 691
		if kbm.mouseClicked then -- 691
			input.splashSkipPressed = true -- 692
		end -- 692
		input.navUp = kbm.navUp -- 694
		input.navDown = kbm.navDown -- 695
		input.navLeft = kbm.navLeft -- 696
		input.navRight = kbm.navRight -- 697
		input.navConfirm = kbm.navConfirm -- 698
		input.craftConfirm = kbm.uiConfirmWithE -- 699
		input.craftCancel = kbm.uiBackSpace -- 700
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 701
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 702
		if kCol ~= 0 or kRow ~= 0 then -- 702
			input.reloadDirCol = kCol -- 704
			input.reloadDirRow = kRow -- 705
			input.reloadStepEdge = true -- 706
			input.reloadAutoStep = false -- 707
		end -- 707
		input.reloadConfirm = kbm.uiConfirmWithE -- 709
		input.reloadReset = kbm.uiBackSpace -- 710
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 710
			input.bottleCanceled = true -- 712
		end -- 712
		input:applyPickRoom(kbm.pick) -- 714
	else -- 714
		input:applyPickRoom(0) -- 716
	end -- 716
	if activeMode == "gamepad" then -- 716
		if gp.jumpPressed then -- 716
			input.jump.pressed = true -- 721
		end -- 721
		if gp.crouchPressed then -- 721
			input.crouch.pressed = true -- 722
		end -- 722
		if gp.interactPressed then -- 722
			input.interact.pressed = true -- 723
		end -- 723
		if gp.aimPressed then -- 723
			input.aim.pressed = true -- 724
		end -- 724
		if gp.firePressed then -- 724
			input.fire.pressed = true -- 725
		end -- 725
		if gp.flarePressed then -- 725
			input.flare.pressed = true -- 726
		end -- 726
		if gp.pausePressed then -- 726
			input.pause.pressed = true -- 727
		end -- 727
		if gp.retryPressed then -- 727
			input.retry.pressed = true -- 728
		end -- 728
		if gp.artifactPressed then -- 728
			input.artifactTogglePressed = true -- 729
		end -- 729
		if gp.anyButtonPressed then -- 729
			input.splashSkipPressed = true -- 730
		end -- 730
		if gp.bottleCanceled then -- 730
			input.bottleCanceled = true -- 732
			input.aim.held = false -- 733
			input.aim.pressed = false -- 734
			input.aim.released = false -- 735
		end -- 735
		if gp.navUp then -- 735
			input.navUp = true -- 737
		end -- 737
		if gp.navDown then -- 737
			input.navDown = true -- 738
		end -- 738
		if gp.navLeft then -- 738
			input.navLeft = true -- 739
		end -- 739
		if gp.navRight then -- 739
			input.navRight = true -- 740
		end -- 740
		if gp.navConfirm then -- 740
			input.navConfirm = true -- 742
			input.craftConfirm = true -- 743
		end -- 743
		if gp.navBack then -- 743
			input.navBack = true -- 746
			input.craftCancel = true -- 747
		end -- 747
		input.navPrevTab = gp.navPrevTab -- 749
		input.navNextTab = gp.navNextTab -- 750
		if gp.reloadStepEdge then -- 750
			input.reloadDirCol = gp.reloadDirCol -- 752
			input.reloadDirRow = gp.reloadDirRow -- 753
			input.reloadStepEdge = true -- 754
			input.reloadAutoStep = gp.reloadAutoStep -- 755
		end -- 755
		if gp.reloadConfirm then -- 755
			input.reloadConfirm = true -- 757
		end -- 757
		if gp.reloadReset then -- 757
			input.reloadReset = true -- 758
		end -- 758
		input.talentDelta = gp.talentDelta -- 759
		input.talentConfirm = gp.talentConfirm -- 760
	end -- 760
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 763
	if activeMode == "touch" then -- 763
		if touch.jumpPressed then -- 763
			input.jump.pressed = true -- 770
		end -- 770
		if touch.interactPressed then -- 770
			input.interact.pressed = true -- 771
		end -- 771
		if touch.firePressed then -- 771
			input.fire.pressed = true -- 772
		end -- 772
		if touch.flarePressed then -- 772
			input.flare.pressed = true -- 773
		end -- 773
		if touch.pausePressed then -- 773
			input.pause.pressed = true -- 774
		end -- 774
		if touch.retryPressed then -- 774
			input.retry.pressed = true -- 775
		end -- 775
		if touch.artifactPressed then -- 775
			input.artifactTogglePressed = true -- 776
		end -- 776
		if touch.mutePressed then -- 776
			input.muteTogglePressed = true -- 777
		end -- 777
		if touch.fullscreenPressed then -- 777
			input.fullscreenTogglePressed = true -- 778
		end -- 778
		if touch.anyTapBegan then -- 778
			input.splashSkipPressed = true -- 779
		end -- 779
		if touch.zoneTap ~= "" then -- 779
			input.touchZoneTap = touch.zoneTap -- 780
		end -- 780
		if touch.navUp then -- 780
			input.navUp = true -- 781
		end -- 781
		if touch.navDown then -- 781
			input.navDown = true -- 782
		end -- 782
		if touch.navLeft then -- 782
			input.navLeft = true -- 783
		end -- 783
		if touch.navRight then -- 783
			input.navRight = true -- 784
		end -- 784
		if touch.navConfirm then -- 784
			input.navConfirm = true -- 786
			input.craftConfirm = true -- 787
		end -- 787
		if touch.navBack then -- 787
			input.navBack = true -- 790
			input.craftCancel = true -- 791
		end -- 791
		if touch.bottleCanceled then -- 791
			input.bottleCanceled = true -- 794
			input.aim.held = false -- 795
			input.aim.pressed = false -- 796
			input.aim.released = false -- 797
		end -- 797
	end -- 797
	input.frameInteractPressed = input.interact.pressed -- 801
	local modeLocked = self.settings.modePref ~= "auto" -- 803
	local syncCtx = self.lastSyncCtx -- 804
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 805
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 806
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 807
	if modeLocked and inActivePlay then -- 807
		if activeMode ~= "touch" and touch.emergencyPausePressed then -- 807
			input.pause.pressed = true -- 812
		end -- 812
		local uiScale = math.max( -- 814
			0.25, -- 814
			input:getStageViewport().uiScale -- 814
		) -- 814
		local ____temp_11 -- 815
		if syncCtx ~= nil then -- 815
			____temp_11 = syncCtx.hudPauseBox -- 815
		else -- 815
			____temp_11 = nil -- 815
		end -- 815
		local pauseBox = ____temp_11 -- 815
		local mouseHitHudPause = kbm.mouseLeftPressed and kbm.mouseInsideStage and pauseBox ~= nil and pauseBox.width > 0 and pauseBox:containsPoint(Vec2(kbm.mouseStageX / uiScale, kbm.mouseStageY / uiScale)) -- 816
		if activeMode == "gamepad" and mouseHitHudPause then -- 816
			input.pause.pressed = true -- 820
		elseif activeMode == "touch" and kbm.mouseLeftPressed and (self.touchRouter:hitsPauseButton(kbm.mouseViewX, kbm.mouseViewY) or mouseHitHudPause) then -- 820
			input.pause.pressed = true -- 823
		end -- 823
	end -- 823
	if modeLocked and inSettingsScreen then -- 823
		if activeMode ~= "kbm" then -- 823
			if kbm.navUp then -- 823
				input.navUp = true -- 830
			end -- 830
			if kbm.navDown then -- 830
				input.navDown = true -- 831
			end -- 831
			if kbm.navLeft then -- 831
				input.navLeft = true -- 832
			end -- 832
			if kbm.navRight then -- 832
				input.navRight = true -- 833
			end -- 833
			if kbm.navConfirm then -- 833
				input.navConfirm = true -- 834
			end -- 834
			if kbm.pausePressed then -- 834
				input.navBack = true -- 835
			end -- 835
		end -- 835
		if activeMode ~= "gamepad" then -- 835
			if gp.dpadUp then -- 835
				input.navUp = true -- 838
			end -- 838
			if gp.dpadDown then -- 838
				input.navDown = true -- 839
			end -- 839
			if gp.dpadLeft then -- 839
				input.navLeft = true -- 840
			end -- 840
			if gp.dpadRight then -- 840
				input.navRight = true -- 841
			end -- 841
			if gp.navConfirm then -- 841
				input.navConfirm = true -- 842
			end -- 842
			if gp.navBack then -- 842
				input.navBack = true -- 843
			end -- 843
		end -- 843
	end -- 843
	local allowMenuPointerEscape = modeLocked and inMenuScreen -- 848
	if activeMode == "touch" then -- 848
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 848
			input.uiX = touch.uiX -- 852
			input.uiY = touch.uiY -- 853
			input.uiDx = touch.uiDx -- 854
			input.uiDy = touch.uiDy -- 855
			input.uiInside = touch.uiInside -- 856
			input.uiHeld = touch.uiHeld -- 857
			input.uiPressed = touch.uiPressed -- 858
			input.uiReleased = touch.uiReleased -- 859
			input.uiRightPressed = false -- 860
			if touch.uiHeld or touch.uiPressed then -- 860
				input.mdx = touch.uiDx -- 862
				input.mdy = touch.uiDy -- 863
				input.mx = touch.uiX -- 864
				input.my = touch.uiY -- 865
				input.inside = true -- 866
			elseif touch.hasAim then -- 866
				input.mdx = touch.aimX - input.mx -- 868
				input.mdy = touch.aimY - input.my -- 869
				input.mx = touch.aimX -- 870
				input.my = touch.aimY -- 871
				input.inside = true -- 872
			else -- 872
				input.mdx = 0 -- 874
				input.mdy = 0 -- 875
				input.inside = touch.uiInside -- 876
			end -- 876
			return -- 878
		end -- 878
		if touch.hasAim then -- 878
			input.mdx = touch.aimX - input.mx -- 881
			input.mdy = touch.aimY - input.my -- 882
			input.mx = touch.aimX -- 883
			input.my = touch.aimY -- 884
			input.inside = true -- 885
		else -- 885
			input.mdx = 0 -- 887
			input.mdy = 0 -- 888
			input.inside = false -- 889
		end -- 889
		if allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 889
			input.uiDx = kbm.mouseStageX - input.uiX -- 893
			input.uiDy = kbm.mouseStageY - input.uiY -- 894
			input.uiX = kbm.mouseStageX -- 895
			input.uiY = kbm.mouseStageY -- 896
			input.uiInside = true -- 897
			input.uiHeld = kbm.mouseLeft -- 898
			input.uiPressed = kbm.mouseLeftPressed -- 899
			input.uiReleased = kbm.mouseLeftReleased -- 900
			input.uiRightPressed = kbm.mouseRightPressed -- 901
		else -- 901
			input.uiDx = 0 -- 903
			input.uiDy = 0 -- 904
			input.uiInside = false -- 905
			input.uiHeld = false -- 906
			input.uiPressed = false -- 907
			input.uiReleased = false -- 908
			input.uiRightPressed = false -- 909
		end -- 909
		return -- 911
	end -- 911
	if activeMode == "gamepad" then -- 911
		if gp.hasAim then -- 911
			input.mdx = gp.aimX - input.mx -- 916
			input.mdy = gp.aimY - input.my -- 917
			input.mx = gp.aimX -- 918
			input.my = gp.aimY -- 919
			input.inside = true -- 920
		else -- 920
			input.mdx = 0 -- 922
			input.mdy = 0 -- 923
			input.inside = false -- 924
		end -- 924
		if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 924
			input.uiX = touch.uiX -- 927
			input.uiY = touch.uiY -- 928
			input.uiDx = touch.uiDx -- 929
			input.uiDy = touch.uiDy -- 930
			input.uiInside = touch.uiInside -- 931
			input.uiHeld = touch.uiHeld -- 932
			input.uiPressed = touch.uiPressed -- 933
			input.uiReleased = touch.uiReleased -- 934
			input.uiRightPressed = false -- 935
		elseif allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 935
			input.uiDx = kbm.mouseStageX - input.uiX -- 938
			input.uiDy = kbm.mouseStageY - input.uiY -- 939
			input.uiX = kbm.mouseStageX -- 940
			input.uiY = kbm.mouseStageY -- 941
			input.uiInside = true -- 942
			input.uiHeld = kbm.mouseLeft -- 943
			input.uiPressed = kbm.mouseLeftPressed -- 944
			input.uiReleased = kbm.mouseLeftReleased -- 945
			input.uiRightPressed = kbm.mouseRightPressed -- 946
		else -- 946
			input.uiX = input.mx -- 948
			input.uiY = input.my -- 949
			input.uiDx = 0 -- 950
			input.uiDy = 0 -- 951
			input.uiInside = false -- 952
			input.uiHeld = false -- 953
			input.uiPressed = false -- 954
			input.uiReleased = false -- 955
			input.uiRightPressed = false -- 956
		end -- 956
		return -- 958
	end -- 958
	input.mdx = kbm.mouseStageX - input.mx -- 962
	input.mdy = kbm.mouseStageY - input.my -- 963
	input.mx = kbm.mouseStageX -- 964
	input.my = kbm.mouseStageY -- 965
	input.inside = kbm.mouseInsideStage -- 966
	if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 966
		input.uiX = touch.uiX -- 969
		input.uiY = touch.uiY -- 970
		input.uiDx = touch.uiDx -- 971
		input.uiDy = touch.uiDy -- 972
		input.uiInside = touch.uiInside -- 973
		input.uiHeld = touch.uiHeld -- 974
		input.uiPressed = touch.uiPressed -- 975
		input.uiReleased = touch.uiReleased -- 976
		input.uiRightPressed = false -- 977
		return -- 978
	end -- 978
	input.uiX = kbm.mouseStageX -- 981
	input.uiY = kbm.mouseStageY -- 982
	input.uiDx = input.mdx -- 983
	input.uiDy = input.mdy -- 984
	input.uiInside = kbm.mouseInsideStage -- 985
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 986
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 987
	input.uiReleased = kbm.mouseLeftReleased -- 988
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 989
end -- 618
return ____exports -- 618