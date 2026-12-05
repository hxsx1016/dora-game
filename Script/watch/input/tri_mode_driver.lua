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
local nextStepValue = ____controls_config.nextStepValue -- 33
local opacityLabelOf = ____controls_config.opacityLabelOf -- 34
local saveControlSettings = ____controls_config.saveControlSettings -- 35
local scaleLabelOf = ____controls_config.scaleLabelOf -- 36
local volumeSettingText = ____controls_config.volumeSettingText -- 37
local TRI_SUPPORTED_MODES = {"kbm", "touch", "gamepad"} -- 53
____exports.TRI_MODE_SETTINGS_ROWS_ANDROID = { -- 61
	{id = "modeLock", title = "锁定操作模式"}, -- 62
	{id = "modeSelect", title = "操作模式"}, -- 63
	{id = "aimAssist", title = "瞄准磁吸"}, -- 64
	{id = "gpLayout", title = "手柄确认键"}, -- 65
	{id = "crouchMode", title = "蹲伏方式"}, -- 66
	{id = "deadzone", title = "摇杆死区"}, -- 67
	{id = "touchOpacity", title = "触控按键透度"}, -- 68
	{id = "touchScale", title = "触控按键大小"}, -- 69
	{id = "haptics", title = "触觉震动反馈"}, -- 70
	{id = "masterVol", title = "主音量"}, -- 71
	{id = "bgmVol", title = "音乐音量"}, -- 72
	{id = "sfxVol", title = "音效与环境"}, -- 73
	{id = "voiceVol", title = "人声音量"}, -- 74
	{id = "aspectMode", title = "画面比例"}, -- 75
	{id = "assistHints", title = "游戏辅助"}, -- 76
	{id = "back", title = "返回暂歇菜单"} -- 77
} -- 77
____exports.TRI_MODE_SETTINGS_ROWS_WEB = { -- 80
	{id = "modeLock", title = "锁定操作模式"}, -- 81
	{id = "modeSelect", title = "操作模式"}, -- 82
	{id = "aimAssist", title = "瞄准磁吸"}, -- 83
	{id = "gpLayout", title = "手柄确认键"}, -- 84
	{id = "crouchMode", title = "蹲伏方式"}, -- 85
	{id = "deadzone", title = "摇杆死区"}, -- 86
	{id = "touchOpacity", title = "触控按键透度"}, -- 87
	{id = "touchScale", title = "触控按键大小"}, -- 88
	{id = "haptics", title = "触觉震动反馈"}, -- 89
	{id = "masterVol", title = "主音量"}, -- 90
	{id = "bgmVol", title = "音乐音量"}, -- 91
	{id = "sfxVol", title = "音效与环境"}, -- 92
	{id = "voiceVol", title = "人声音量"}, -- 93
	{id = "aspectMode", title = "画面比例"}, -- 94
	{id = "fullscreen", title = "显示模式"}, -- 95
	{id = "assistHints", title = "游戏辅助"}, -- 96
	{id = "back", title = "返回暂歇菜单"} -- 97
} -- 97
____exports.TRI_GUIDE_KBM = {subtitle = "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 100
	{"WASD / 方向键", "左右、前后纵深自由移动"}, -- 103
	{"鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"}, -- 104
	{"按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"}, -- 105
	{"E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"}, -- 106
	{"拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"}, -- 107
	{"ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"} -- 108
}, childRows = { -- 108
	{"WASD / 方向键", "前后左右纵深潜行"}, -- 111
	{"按住 SHIFT", "轻步慢走（压低脚步声）"}, -- 112
	{"C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"}, -- 113
	{"SPACE", "跳跃攀上石阶与矮台"}, -- 114
	{"E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"}, -- 115
	{"F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"} -- 116
}} -- 116
____exports.TRI_GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切", soldierRows = { -- 120
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 123
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 124
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 125
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 126
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 127
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"}, -- 128
	{"START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"} -- 129
}, childRows = { -- 129
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 132
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 133
	{"A 键", "跳跃攀上石阶与矮台"}, -- 134
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 135
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 136
	{"START / BACK", "暂歇 / 长按重试检查点"} -- 137
}} -- 137
____exports.TRI_GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 141
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 144
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 145
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 146
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 147
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 148
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 149
}, childRows = { -- 149
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 152
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 153
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 154
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 155
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 156
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"} -- 157
}} -- 157
function ____exports.triKeyTagFor(action, mode, layout) -- 161
	if mode == "gamepad" then -- 161
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 163
		local backBtn = layout == "nintendo" and "A" or "B" -- 164
		if action == "interact" then -- 164
			return "Y / RB" -- 165
		end -- 165
		if action == "jump" then -- 165
			return "A" -- 166
		end -- 166
		if action == "crouch" then -- 166
			return "B" -- 167
		end -- 167
		if action == "cover" then -- 167
			return "LT / LB" -- 168
		end -- 168
		if action == "fire" then -- 168
			return "RT / X" -- 169
		end -- 169
		if action == "aim" then -- 169
			return "RT / X" -- 170
		end -- 170
		if action == "pause" then -- 170
			return "START" -- 171
		end -- 171
		if action == "retry" then -- 171
			return "长按 BACK" -- 172
		end -- 172
		if action == "confirm" then -- 172
			return confirmBtn -- 173
		end -- 173
		if action == "back" then -- 173
			return backBtn -- 174
		end -- 174
		return "L3" -- 175
	end -- 175
	if mode == "touch" then -- 175
		if action == "interact" then -- 175
			return "点按" -- 178
		end -- 178
		if action == "jump" then -- 178
			return "跳/滚" -- 179
		end -- 179
		if action == "crouch" then -- 179
			return "蹲伏" -- 180
		end -- 180
		if action == "cover" then -- 180
			return "掩体" -- 181
		end -- 181
		if action == "fire" then -- 181
			return "开火" -- 182
		end -- 182
		if action == "aim" then -- 182
			return "拖投瓶" -- 183
		end -- 183
		if action == "pause" then -- 183
			return "暂歇" -- 184
		end -- 184
		if action == "retry" then -- 184
			return "重试" -- 185
		end -- 185
		if action == "confirm" then -- 185
			return "点选" -- 186
		end -- 186
		if action == "back" then -- 186
			return "返回" -- 187
		end -- 187
		return "穿梭" -- 188
	end -- 188
	if action == "interact" then -- 188
		return "E" -- 190
	end -- 190
	if action == "jump" then -- 190
		return "SPACE" -- 191
	end -- 191
	if action == "crouch" then -- 191
		return "C / CTRL" -- 192
	end -- 192
	if action == "cover" then -- 192
		return "SHIFT" -- 193
	end -- 193
	if action == "fire" then -- 193
		return "左键" -- 194
	end -- 194
	if action == "aim" then -- 194
		return "F / 左键" -- 195
	end -- 195
	if action == "pause" then -- 195
		return "ESC" -- 196
	end -- 196
	if action == "retry" then -- 196
		return "长按 R" -- 197
	end -- 197
	if action == "confirm" then -- 197
		return "ENTER" -- 198
	end -- 198
	if action == "back" then -- 198
		return "ESC" -- 199
	end -- 199
	return "T" -- 200
end -- 161
function ____exports.triAdaptWorldKeyTag(rawKeyTag, mode) -- 203
	if mode == "kbm" then -- 203
		if rawKeyTag == "按住 F" then -- 203
			return "按住 F / 左键" -- 205
		end -- 205
		if rawKeyTag == "松开 F" then -- 205
			return "松开 F / 左键" -- 206
		end -- 206
		if rawKeyTag == "按住 Ctrl" then -- 206
			return "C / CTRL" -- 207
		end -- 207
		return rawKeyTag -- 208
	end -- 208
	if mode == "gamepad" then -- 208
		if rawKeyTag == "E" then -- 208
			return "Y" -- 211
		end -- 211
		if rawKeyTag == "按住 E" then -- 211
			return "按住 Y" -- 212
		end -- 212
		if rawKeyTag == "松开再按住 E" then -- 212
			return "松开再按 Y" -- 213
		end -- 213
		if rawKeyTag == "按住 E + D" then -- 213
			return "按住 Y + 右" -- 214
		end -- 214
		if rawKeyTag == "E 握柄 + D" then -- 214
			return "Y 握柄 + 右" -- 215
		end -- 215
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 215
			return "RT / X" -- 216
		end -- 216
		if rawKeyTag == "按住 F" then -- 216
			return "按住 RT" -- 217
		end -- 217
		if rawKeyTag == "松开 F" then -- 217
			return "松开 RT" -- 218
		end -- 218
		if rawKeyTag == "按住 Ctrl" then -- 218
			return "按住 B" -- 219
		end -- 219
		if rawKeyTag == "按住 Shift" then -- 219
			return "按住 LT" -- 220
		end -- 220
		if rawKeyTag == "连线" then -- 220
			return "摇杆/触屏连线" -- 221
		end -- 221
		if rawKeyTag == "→" then -- 221
			return "右推摇杆" -- 222
		end -- 222
		return rawKeyTag -- 223
	end -- 223
	if rawKeyTag == "E" then -- 223
		return "轻触" -- 225
	end -- 225
	if rawKeyTag == "按住 E" then -- 225
		return "长按交互" -- 226
	end -- 226
	if rawKeyTag == "松开再按住 E" then -- 226
		return "松开再长按" -- 227
	end -- 227
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 227
		return "点推车+摇杆" -- 228
	end -- 228
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 228
		return "开火" -- 229
	end -- 229
	if rawKeyTag == "按住 F" then -- 229
		return "拖投瓶" -- 230
	end -- 230
	if rawKeyTag == "松开 F" then -- 230
		return "松手投" -- 231
	end -- 231
	if rawKeyTag == "按住 Ctrl" then -- 231
		return "点蹲伏" -- 232
	end -- 232
	if rawKeyTag == "按住 Shift" then -- 232
		return "点掩体" -- 233
	end -- 233
	if rawKeyTag == "连线" then -- 233
		return "一笔划连" -- 234
	end -- 234
	return rawKeyTag -- 235
end -- 203
function ____exports.triAdaptHintSentence(text, mode, layout) -- 238
	if mode == "kbm" or text == "" then -- 238
		return text -- 239
	end -- 239
	if mode == "gamepad" then -- 239
		local backBtn = layout == "nintendo" and "A" or "B" -- 241
		return table.concat( -- 242
			__TS__StringSplit( -- 242
				table.concat( -- 242
					__TS__StringSplit( -- 242
						table.concat( -- 242
							__TS__StringSplit( -- 242
								table.concat( -- 242
									__TS__StringSplit( -- 242
										table.concat( -- 242
											__TS__StringSplit( -- 242
												table.concat( -- 242
													__TS__StringSplit( -- 242
														table.concat( -- 242
															__TS__StringSplit( -- 242
																table.concat( -- 242
																	__TS__StringSplit( -- 242
																		table.concat( -- 242
																			__TS__StringSplit( -- 242
																				table.concat( -- 242
																					__TS__StringSplit( -- 242
																						table.concat( -- 242
																							__TS__StringSplit( -- 242
																								table.concat( -- 242
																									__TS__StringSplit( -- 242
																										table.concat( -- 242
																											__TS__StringSplit( -- 242
																												table.concat( -- 242
																													__TS__StringSplit( -- 242
																														table.concat( -- 242
																															__TS__StringSplit( -- 242
																																table.concat( -- 242
																																	__TS__StringSplit( -- 242
																																		table.concat( -- 242
																																			__TS__StringSplit( -- 242
																																				table.concat( -- 242
																																					__TS__StringSplit( -- 242
																																						table.concat( -- 242
																																							__TS__StringSplit( -- 242
																																								table.concat( -- 242
																																									__TS__StringSplit( -- 242
																																										table.concat( -- 242
																																											__TS__StringSplit( -- 242
																																												table.concat( -- 242
																																													__TS__StringSplit( -- 242
																																														table.concat( -- 242
																																															__TS__StringSplit( -- 242
																																																table.concat( -- 242
																																																	__TS__StringSplit( -- 242
																																																		table.concat( -- 242
																																																			__TS__StringSplit( -- 242
																																																				table.concat( -- 242
																																																					__TS__StringSplit( -- 242
																																																						table.concat( -- 242
																																																							__TS__StringSplit( -- 242
																																																								table.concat( -- 242
																																																									__TS__StringSplit( -- 242
																																																										table.concat( -- 242
																																																											__TS__StringSplit( -- 242
																																																												table.concat( -- 242
																																																													__TS__StringSplit( -- 242
																																																														table.concat( -- 242
																																																															__TS__StringSplit( -- 242
																																																																table.concat( -- 242
																																																																	__TS__StringSplit( -- 242
																																																																		table.concat( -- 242
																																																																			__TS__StringSplit( -- 242
																																																																				table.concat( -- 242
																																																																					__TS__StringSplit( -- 242
																																																																						table.concat( -- 242
																																																																							__TS__StringSplit(text, "[SHIFT]"), -- 242
																																																																							"[LT/LB]" -- 243
																																																																						), -- 243
																																																																						"[CTRL]" -- 244
																																																																					), -- 244
																																																																					"[B]" -- 244
																																																																				), -- 244
																																																																				"[E]+[D]" -- 245
																																																																			), -- 245
																																																																			"[Y]+右推" -- 245
																																																																		), -- 245
																																																																		"[E]" -- 246
																																																																	), -- 246
																																																																	"[Y]" -- 246
																																																																), -- 246
																																																																"[F]" -- 247
																																																															), -- 247
																																																															"[RT/X]" -- 247
																																																														), -- 247
																																																														"[SPACE]" -- 248
																																																													), -- 248
																																																													"[A]" -- 248
																																																												), -- 248
																																																												"[W/S]" -- 249
																																																											), -- 249
																																																											"左摇杆上下" -- 249
																																																										), -- 249
																																																										"[A/D]" -- 250
																																																									), -- 250
																																																									"左摇杆左右" -- 250
																																																								), -- 250
																																																								"[W]" -- 251
																																																							), -- 251
																																																							"左摇杆向上" -- 251
																																																						), -- 251
																																																						"[S]" -- 252
																																																					), -- 252
																																																					"左摇杆向下" -- 252
																																																				), -- 252
																																																				"[ESC]" -- 253
																																																			), -- 253
																																																			"[START]" -- 253
																																																		), -- 253
																																																		"[R]" -- 254
																																																	), -- 254
																																																	"长按 [BACK]" -- 254
																																																), -- 254
																																																"鼠标瞄准，左键发射火铳" -- 255
																																															), -- 255
																																															"右摇杆瞄准，按 [RT/X] 发射火铳" -- 255
																																														), -- 255
																																														"左键先手击倒" -- 256
																																													), -- 256
																																													"按 [RT/X] 先手击倒" -- 256
																																												), -- 256
																																												"左键发射火铳" -- 257
																																											), -- 257
																																											"按 [RT/X] 发射火铳" -- 257
																																										), -- 257
																																										"左键发铳" -- 258
																																									), -- 258
																																									"按 [RT/X] 发铳" -- 258
																																								), -- 258
																																								"按 E 再次启程" -- 259
																																							), -- 259
																																							"按 Y 再次启程" -- 259
																																						), -- 259
																																						"按住 E" -- 260
																																					), -- 260
																																					"按住 Y" -- 260
																																				), -- 260
																																				"点按 E" -- 261
																																			), -- 261
																																			"按 Y" -- 261
																																		), -- 261
																																		"点 E" -- 262
																																	), -- 262
																																	"按 Y" -- 262
																																), -- 262
																																"按 E" -- 263
																															), -- 263
																															"按 Y" -- 263
																														), -- 263
																														"按住 F" -- 264
																													), -- 264
																													"按住 RT" -- 264
																												), -- 264
																												"按 F" -- 265
																											), -- 265
																											"按 RT/X" -- 265
																										), -- 265
																										"点 F" -- 266
																									), -- 266
																									"按 RT/X" -- 266
																								), -- 266
																								"按空格" -- 267
																							), -- 267
																							"按 A" -- 267
																						), -- 267
																						"空格" -- 268
																					), -- 268
																					"A" -- 268
																				), -- 268
																				"按左键" -- 269
																			), -- 269
																			"按 RT/X" -- 269
																		), -- 269
																		"点左键" -- 270
																	), -- 270
																	"按 RT/X" -- 270
																), -- 270
																"左键" -- 271
															), -- 271
															"RT/X" -- 271
														), -- 271
														"按 Q" -- 272
													), -- 272
													"按 B / R3" -- 272
												), -- 272
												"点 Q" -- 273
											), -- 273
											"按 B / R3" -- 273
										), -- 273
										"按 T" -- 274
									), -- 274
									"按 L3" -- 274
								), -- 274
								"方向键" -- 275
							), -- 275
							"左摇杆" -- 275
						), -- 275
						"Esc 暂歇" -- 276
					), -- 276
					"START 暂歇" -- 276
				), -- 276
				"返回" -- 277
			), -- 277
			("按 " .. backBtn) .. " 返回" or "," -- 277
		) -- 277
	end -- 277
	return table.concat( -- 279
		__TS__StringSplit( -- 279
			table.concat( -- 279
				__TS__StringSplit( -- 279
					table.concat( -- 279
						__TS__StringSplit( -- 279
							table.concat( -- 279
								__TS__StringSplit( -- 279
									table.concat( -- 279
										__TS__StringSplit( -- 279
											table.concat( -- 279
												__TS__StringSplit( -- 279
													table.concat( -- 279
														__TS__StringSplit( -- 279
															table.concat( -- 279
																__TS__StringSplit( -- 279
																	table.concat( -- 279
																		__TS__StringSplit( -- 279
																			table.concat( -- 279
																				__TS__StringSplit( -- 279
																					table.concat( -- 279
																						__TS__StringSplit( -- 279
																							table.concat( -- 279
																								__TS__StringSplit( -- 279
																									table.concat( -- 279
																										__TS__StringSplit( -- 279
																											table.concat( -- 279
																												__TS__StringSplit( -- 279
																													table.concat( -- 279
																														__TS__StringSplit( -- 279
																															table.concat( -- 279
																																__TS__StringSplit( -- 279
																																	table.concat( -- 279
																																		__TS__StringSplit( -- 279
																																			table.concat( -- 279
																																				__TS__StringSplit( -- 279
																																					table.concat( -- 279
																																						__TS__StringSplit( -- 279
																																							table.concat( -- 279
																																								__TS__StringSplit( -- 279
																																									table.concat( -- 279
																																										__TS__StringSplit( -- 279
																																											table.concat( -- 279
																																												__TS__StringSplit( -- 279
																																													table.concat( -- 279
																																														__TS__StringSplit( -- 279
																																															table.concat( -- 279
																																																__TS__StringSplit( -- 279
																																																	table.concat( -- 279
																																																		__TS__StringSplit( -- 279
																																																			table.concat( -- 279
																																																				__TS__StringSplit( -- 279
																																																					table.concat( -- 279
																																																						__TS__StringSplit( -- 279
																																																							table.concat( -- 279
																																																								__TS__StringSplit( -- 279
																																																									table.concat( -- 279
																																																										__TS__StringSplit( -- 279
																																																											table.concat( -- 279
																																																												__TS__StringSplit( -- 279
																																																													table.concat( -- 279
																																																														__TS__StringSplit( -- 279
																																																															table.concat( -- 279
																																																																__TS__StringSplit( -- 279
																																																																	table.concat( -- 279
																																																																		__TS__StringSplit( -- 279
																																																																			table.concat( -- 279
																																																																				__TS__StringSplit( -- 279
																																																																					table.concat( -- 279
																																																																						__TS__StringSplit( -- 279
																																																																							table.concat( -- 279
																																																																								__TS__StringSplit( -- 279
																																																																									table.concat( -- 279
																																																																										__TS__StringSplit( -- 279
																																																																											table.concat( -- 279
																																																																												__TS__StringSplit( -- 279
																																																																													table.concat( -- 279
																																																																														__TS__StringSplit( -- 279
																																																																															table.concat( -- 279
																																																																																__TS__StringSplit( -- 279
																																																																																	table.concat( -- 279
																																																																																		__TS__StringSplit(text, "按住 [E]+[D]"), -- 279
																																																																																		"点按推/拉车并推摇杆" -- 280
																																																																																	), -- 280
																																																																																	"[E]+[D]" -- 281
																																																																																), -- 281
																																																																																"推/拉车并推摇杆" -- 281
																																																																															), -- 281
																																																																															"速按 [CTRL]" -- 282
																																																																														), -- 282
																																																																														"点按「蹲伏」" -- 282
																																																																													), -- 282
																																																																													"按住 [CTRL]" -- 283
																																																																												), -- 283
																																																																												"点按「蹲伏」" -- 283
																																																																											), -- 283
																																																																											"按 [CTRL]" -- 284
																																																																										), -- 284
																																																																										"点按「蹲伏」" -- 284
																																																																									), -- 284
																																																																									"[CTRL]" -- 285
																																																																								), -- 285
																																																																								"「蹲伏」" -- 285
																																																																							), -- 285
																																																																							"按住 [SHIFT]" -- 286
																																																																						), -- 286
																																																																						"点按「轻步/掩体」" -- 286
																																																																					), -- 286
																																																																					"[SHIFT]" -- 287
																																																																				), -- 287
																																																																				"「轻步/掩体」" -- 287
																																																																			), -- 287
																																																																			"按住 [F]" -- 288
																																																																		), -- 288
																																																																		"按住「投瓶」拖拽" -- 288
																																																																	), -- 288
																																																																	"[F]" -- 289
																																																																), -- 289
																																																																"「投瓶」" -- 289
																																																															), -- 289
																																																															"按住 E" -- 290
																																																														), -- 290
																																																														"长按「交互」" -- 290
																																																													), -- 290
																																																													"按 [E]" -- 291
																																																												), -- 291
																																																												"点按「交互」" -- 291
																																																											), -- 291
																																																											"[E]" -- 292
																																																										), -- 292
																																																										"「交互」" -- 292
																																																									), -- 292
																																																									"方向键" -- 293
																																																								), -- 293
																																																								"左下摇杆" -- 293
																																																							), -- 293
																																																							"按 [ESC]" -- 294
																																																						), -- 294
																																																						"轻触右上「暂歇」" -- 294
																																																					), -- 294
																																																					"[ESC]" -- 295
																																																				), -- 295
																																																				"右上「暂歇」" -- 295
																																																			), -- 295
																																																			"按 [SPACE]" -- 296
																																																		), -- 296
																																																		"点按「翻滚/跳跃」" -- 296
																																																	), -- 296
																																																	"[SPACE]" -- 297
																																																), -- 297
																																																"「翻滚/跳跃」" -- 297
																																															), -- 297
																																															"按 [R]" -- 298
																																														), -- 298
																																														"在暂歇菜单重试" -- 298
																																													), -- 298
																																													"[A/D]" -- 299
																																												), -- 299
																																												"左下摇杆" -- 299
																																											), -- 299
																																											"[W/S]" -- 300
																																										), -- 300
																																										"摇杆上下" -- 300
																																									), -- 300
																																									"[W]" -- 301
																																								), -- 301
																																								"摇杆向上" -- 301
																																							), -- 301
																																							"[S]" -- 302
																																						), -- 302
																																						"摇杆向下" -- 302
																																					), -- 302
																																					"鼠标瞄准，左键发射火铳" -- 303
																																				), -- 303
																																				"点屏或拖「开火」发射火铳" -- 303
																																			), -- 303
																																			"左键先手击倒" -- 304
																																		), -- 304
																																		"点屏或「开火」先手击倒" -- 304
																																	), -- 304
																																	"左键发射火铳" -- 305
																																), -- 305
																																"点屏或「开火」发射火铳" -- 305
																															), -- 305
																															"左键发铳" -- 306
																														), -- 306
																														"点屏或「开火」发铳" -- 306
																													), -- 306
																													"左键" -- 307
																												), -- 307
																												"点屏或「开火」" -- 307
																											), -- 307
																											"鼠标" -- 308
																										), -- 308
																										"触屏" -- 308
																									), -- 308
																									"按 E 再次启程" -- 309
																								), -- 309
																								"轻触屏幕再次启程" -- 309
																							), -- 309
																							"点按 E" -- 310
																						), -- 310
																						"点按「交互」" -- 310
																					), -- 310
																					"点 E" -- 311
																				), -- 311
																				"点按「交互」" -- 311
																			), -- 311
																			"按 E" -- 312
																		), -- 312
																		"点按「交互」" -- 312
																	), -- 312
																	"按住 F" -- 313
																), -- 313
																"按住「投瓶」" -- 313
															), -- 313
															"按 F" -- 314
														), -- 314
														"「开火」" -- 314
													), -- 314
													"点 F" -- 315
												), -- 315
												"「开火」" -- 315
											), -- 315
											"按空格" -- 316
										), -- 316
										"「跳跃」" -- 316
									), -- 316
									"空格" -- 317
								), -- 317
								"「跳跃」" -- 317
							), -- 317
							"按 Q" -- 318
						), -- 318
						"「换弹」" -- 318
					), -- 318
					"按 T" -- 319
				), -- 319
				"「穿梭」" -- 319
			), -- 319
			"Esc 暂歇" -- 320
		), -- 320
		"轻触右上暂歇" -- 320
	) -- 320
end -- 238
function ____exports.triControlsGuideRows(tab) -- 323
	if tab == "gamepad" then -- 323
		return ____exports.TRI_GUIDE_GAMEPAD -- 324
	end -- 324
	if tab == "touch" then -- 324
		return ____exports.TRI_GUIDE_TOUCH -- 325
	end -- 325
	return ____exports.TRI_GUIDE_KBM -- 326
end -- 323
function ____exports.triSettingsHeaderSummary(activeMode, settings) -- 329
	local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 330
	return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 331
end -- 329
function ____exports.triSettingsValueText(rowId, settings, activeMode, hapticsOnLabel) -- 334
	if rowId == "modeLock" then -- 334
		return modeLockLabelOf(settings.modePref) -- 341
	end -- 341
	if rowId == "modeSelect" then -- 341
		return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 344
	end -- 344
	if rowId == "modePref" then -- 344
		return settings.modePref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(settings.modePref) -- 349
	end -- 349
	if rowId == "aimAssist" then -- 349
		return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 353
	end -- 353
	if rowId == "gpLayout" then -- 353
		return layoutLabelOf(settings.gamepadLayout) -- 354
	end -- 354
	if rowId == "crouchMode" then -- 354
		return settings.crouchToggle and "点按切换" or "按住蹲伏" -- 355
	end -- 355
	if rowId == "deadzone" then -- 355
		return deadzoneLabelOf(settings.deadzoneLeft) -- 356
	end -- 356
	if rowId == "touchOpacity" then -- 356
		return opacityLabelOf(settings.touchOpacity) -- 357
	end -- 357
	if rowId == "touchScale" then -- 357
		return scaleLabelOf(settings.touchScale) -- 358
	end -- 358
	if rowId == "haptics" then -- 358
		return settings.haptics and hapticsOnLabel or "关" -- 359
	end -- 359
	if rowId == "aspectMode" then -- 359
		return aspectModeLabelOf(settings.aspectMode) -- 360
	end -- 360
	if rowId == "fullscreen" then -- 360
		return App.fullScreen and "全屏" or "窗口" -- 361
	end -- 361
	if rowId == "assistHints" then -- 361
		return settings.assistHints and "开" or "关" -- 362
	end -- 362
	return volumeSettingText(rowId, settings) -- 363
end -- 334
function ____exports.triApplySettingsDelta(rowId, delta, settings, input, vibrateOnHapticsToggle) -- 366
	if rowId == "back" then -- 366
		return "back" -- 373
	end -- 373
	if rowId == "fullscreen" then -- 373
		return "display" -- 374
	end -- 374
	local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 375
	local wrap = math.abs(delta) >= 2 -- 376
	if rowId == "modeLock" then -- 376
		input:toggleModeLock() -- 378
		return "control" -- 379
	end -- 379
	if rowId == "modeSelect" then -- 379
		input:cycleLockedMode(step) -- 382
		return "control" -- 383
	end -- 383
	if rowId == "modePref" then -- 383
		input:cycleModePref(step) -- 386
		return "control" -- 387
	end -- 387
	if rowId == "aimAssist" then -- 387
		settings.aimAssist = not settings.aimAssist -- 390
		saveControlSettings(settings) -- 391
		return "control" -- 392
	end -- 392
	if rowId == "gpLayout" then -- 392
		settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 395
		input.gamepadLayout = settings.gamepadLayout -- 396
		saveControlSettings(settings) -- 397
		return "control" -- 398
	end -- 398
	if rowId == "crouchMode" then -- 398
		settings.crouchToggle = not settings.crouchToggle -- 401
		saveControlSettings(settings) -- 402
		return "control" -- 403
	end -- 403
	if rowId == "deadzone" then -- 403
		settings.deadzoneLeft = nextStepValue(settings.deadzoneLeft, DEADZONE_STEPS, step) -- 406
		settings.deadzoneRight = math.max( -- 407
			0.08, -- 407
			math.floor((settings.deadzoneLeft - 0.04) * 100 + 0.5) / 100 -- 407
		) -- 407
		saveControlSettings(settings) -- 408
		return "control" -- 409
	end -- 409
	if rowId == "touchOpacity" then -- 409
		settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 412
		saveControlSettings(settings) -- 413
		return "control" -- 414
	end -- 414
	if rowId == "touchScale" then -- 414
		settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 417
		saveControlSettings(settings) -- 418
		return "control" -- 419
	end -- 419
	if rowId == "haptics" then -- 419
		settings.haptics = not settings.haptics -- 422
		saveControlSettings(settings) -- 423
		if vibrateOnHapticsToggle and settings.haptics then -- 423
			input:vibrate(0.018) -- 425
		end -- 425
		return "control" -- 427
	end -- 427
	if rowId == "aspectMode" then -- 427
		settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 430
		settings.aspectModeExplicit = true -- 431
		saveControlSettings(settings) -- 432
		return "viewport" -- 433
	end -- 433
	if rowId == "assistHints" then -- 433
		settings.assistHints = not settings.assistHints -- 436
		saveControlSettings(settings) -- 437
		return "assist" -- 438
	end -- 438
	if applyVolumeSetting(rowId, step, settings, wrap) then -- 438
		return "audio" -- 440
	end -- 440
	return "none" -- 441
end -- 366
____exports.TriModeInputDriver = __TS__Class() -- 444
local TriModeInputDriver = ____exports.TriModeInputDriver -- 444
TriModeInputDriver.name = "TriModeInputDriver" -- 444
function TriModeInputDriver.prototype.____constructor(self, settings, config) -- 457
	self.kbm = __TS__New(KbmPoller) -- 447
	self.kbmAssist = __TS__New(KbmAssistState) -- 450
	self.lastEnemyTargets = {} -- 455
	self.settings = settings -- 458
	self.config = config -- 459
	self.defaultMode = config.defaultMode -- 460
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = true, enablePortrait = true}) -- 461
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 465
end -- 457
function TriModeInputDriver.prototype.attach(self, parent, hooks) -- 468
	self.kbm:attach(parent, hooks, {latchTouchEvents = false, disableIme = false}) -- 469
	self.touchRouter:attach(parent) -- 473
	self.gamepadRouter:attach(parent) -- 474
	if self.touchControls == nil then -- 474
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 476
	end -- 476
end -- 468
function TriModeInputDriver.prototype.shouldShowTouchControlsForMode(self, mode) -- 480
	if self.settings.modePref == "touch" then -- 480
		return true -- 481
	end -- 481
	if self.settings.modePref == "kbm" or self.settings.modePref == "gamepad" then -- 481
		return false -- 482
	end -- 482
	return mode == "touch" -- 483
end -- 480
function TriModeInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 486
	if self.touchControls == nil then -- 486
		return -- 488
	end -- 488
	local activeMode = modeOverride or ctx.input.inputMode -- 490
	local pref = self.settings.modePref -- 491
	local modeLocked = pref ~= "auto" -- 492
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 493
	self.touchControls:syncContext({ -- 494
		viewport = ctx.viewport, -- 495
		mode = ctx.mode, -- 496
		screen = ctx.screen, -- 497
		play = ctx.play, -- 498
		run = ctx.run, -- 499
		cam = ctx.cam, -- 500
		router = self.touchRouter, -- 501
		overlayActive = self:shouldShowTouchControlsForMode(activeMode), -- 502
		activeInputMode = activeMode, -- 503
		modeLocked = modeLocked, -- 504
		inMenuScreen = inMenuScreen, -- 505
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 506
		allowMouseOnOverlay = false, -- 508
		showWebTopPills = self.config.showWebTopPills, -- 509
		canToggleFullscreen = self.config.canToggleFullscreen, -- 510
		assistHintsEnabled = ctx.assistHintsEnabled, -- 511
		isMuted = ctx.isMuted, -- 512
		isFullscreen = ctx.isFullscreen, -- 513
		storyTalentBoxes = ctx.storyTalentBoxes, -- 514
		escortDeathBoxes = ctx.escortDeathBoxes, -- 515
		ledgerOpen = ctx.ledgerOpen, -- 516
		ledgerBox = ctx.ledgerBox, -- 517
		talentToggleBox = ctx.talentToggleBox, -- 518
		hudPauseBox = ctx.hudPauseBox, -- 519
		tutorialQuick = ctx.tutorialQuick, -- 520
		jitTipClose = ctx.jitTipClose, -- 521
		reloadWheelLayout = ctx.reloadWheelLayout, -- 522
		craftSelectedIdx = ctx.craftSelectedIdx, -- 523
		enemyTargets = self.lastEnemyTargets, -- 524
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 525
	}) -- 525
end -- 486
function TriModeInputDriver.prototype.syncFrame(self, ctx) -- 529
	local vp = ctx.viewport -- 530
	local p = ctx.play -- 531
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 532
	local gameplayActive = isPlayMode -- 533
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 534
	if not ____temp_2 then -- 534
		local ____opt_0 = p.tutorialGuide -- 534
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 534
	end -- 534
	local modal = ____temp_2 -- 534
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 537
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 538
	local talentOfferCount = #ctx.storyTalentBoxes -- 539
	local ____temp_3 -- 540
	if isPlayMode and p ~= nil then -- 540
		____temp_3 = isCutsceneBlockingPlay(p) -- 540
	else -- 540
		____temp_3 = false -- 540
	end -- 540
	local cutsceneBlocking = ____temp_3 -- 540
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 541
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 542
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 543
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 545
	local inLowArch = p ~= nil and (p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h) -- 547
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 553
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 556
	self.lastSyncCtx = ctx -- 560
	self.lastEnemyTargets = enemyTargets -- 561
	self:syncTouchOverlay(ctx) -- 562
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 564
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 565
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 566
	local gpCtx = { -- 568
		stageW = vp.stageW, -- 569
		stageH = vp.stageH, -- 570
		uiScale = vp.uiScale, -- 571
		modal = modal, -- 572
		gameplayActive = gameplayActive, -- 573
		reloadActive = reloadActive, -- 574
		craftActive = craftActive, -- 575
		talentOfferCount = talentOfferCount, -- 576
		childMode = p ~= nil and p.childMode, -- 577
		allowDepth = allowDepth, -- 578
		canShoot = canShoot, -- 579
		canBottleAim = canBottleAim, -- 580
		playerRolling = p ~= nil and p.player.rollT > 0, -- 581
		inLowArch = inLowArch, -- 582
		inTowerEnd = inTowerEnd, -- 583
		playerFacing = p ~= nil and p.player.facing or 1, -- 584
		playerScreenX = playerScreenX, -- 585
		playerScreenY = playerScreenY, -- 586
		enemyTargets = enemyTargets -- 587
	} -- 587
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 589
end -- 529
function TriModeInputDriver.prototype.renderOverlay(self) -- 592
	local ____opt_8 = self.touchControls -- 592
	if ____opt_8 ~= nil then -- 592
		____opt_8:render(self.touchRouter) -- 593
	end -- 593
end -- 592
function TriModeInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 596
	self.kbm:clearTransient() -- 597
	self.kbmAssist:reset(keepTouchToggles) -- 598
	self.touchRouter:releaseAll(keepTouchToggles) -- 599
	self.gamepadRouter:clearTransient() -- 600
end -- 596
function TriModeInputDriver.prototype.vibrate(self, seconds) -- 603
	self.touchRouter:vibrate(seconds) -- 604
end -- 603
function TriModeInputDriver.prototype.onInputModeChanged(self, mode) -- 607
	if mode ~= "touch" then -- 607
		self.touchRouter:releaseAll(false) -- 610
	end -- 610
	if mode ~= "gamepad" then -- 610
		self.gamepadRouter:clearTransient() -- 613
	end -- 613
	if mode ~= "kbm" then -- 613
		self.kbm:clearTransient() -- 616
		self.kbmAssist:reset(false) -- 617
	end -- 617
	if self.lastSyncCtx ~= nil then -- 617
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 621
	end -- 621
end -- 607
function TriModeInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 625
	return self:shouldShowTouchControlsForMode(input.inputMode) -- 626
end -- 625
function TriModeInputDriver.prototype.getKbmPoller(self) -- 629
	return self.kbm -- 630
end -- 629
function TriModeInputDriver.prototype.getTouchRouter(self) -- 633
	return self.touchRouter -- 634
end -- 633
function TriModeInputDriver.prototype.getGamepadRouter(self) -- 637
	return self.gamepadRouter -- 638
end -- 637
function TriModeInputDriver.prototype.getTouchControls(self) -- 641
	return self.touchControls -- 642
end -- 641
function TriModeInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 645
	self.touchRouter:injectTouch( -- 646
		phase, -- 646
		id, -- 646
		x, -- 646
		y, -- 646
		fromMouse == true -- 646
	) -- 646
end -- 645
function TriModeInputDriver.prototype.injectMouseEvent(self, phase, x, y, button) -- 649
	if button == nil then -- 649
		button = 1 -- 649
	end -- 649
	self.kbm:injectMouseEvent(phase, x, y, button) -- 650
end -- 649
function TriModeInputDriver.prototype.setGamepadSim(self, state) -- 653
	self.gamepadRouter:setSimulatedState(state) -- 654
end -- 653
function TriModeInputDriver.prototype.pollInto(self, input, dt) -- 657
	if dt == nil then -- 657
		dt = 1 / 60 -- 657
	end -- 657
	local safeDt = math.min( -- 658
		0.05, -- 658
		math.max(0.001, dt) -- 658
	) -- 658
	input.gamepadLayout = self.settings.gamepadLayout -- 659
	local touch = self.touchRouter:consumeSnapshot() -- 661
	local gp = self.gamepadRouter:consumeSnapshot() -- 662
	local kbm = self.kbm:sample( -- 663
		input:getStageViewport(), -- 663
		safeDt -- 663
	) -- 663
	if kbm.anyKb or kbm.anyRealMouseEvent or touch.hadRealTouch then -- 663
		input.kbmActivitySeq = input.kbmActivitySeq + 1 -- 666
	end -- 666
	if kbm.anyKb or kbm.anyRealMouseEvent or gp.hadGamepadInput or touch.hadRealTouch then -- 666
		input.userInteracted = true -- 669
	end -- 669
	local arb = arbitrateInputMode({ -- 673
		modePref = self.settings.modePref, -- 674
		currentMode = input.inputMode, -- 675
		supportedModes = TRI_SUPPORTED_MODES, -- 676
		kbmActionSeq = kbm.kbmActionSeq, -- 677
		kbmMotionSeq = kbm.kbmMotionSeq, -- 678
		touchActionSeq = touch.touchActionSeq, -- 679
		gamepadActionSeq = gp.gamepadActionSeq, -- 680
		gamepadMotionSeq = gp.gamepadMotionSeq -- 681
	}) -- 681
	if arb.switched then -- 681
		input:setInputMode(arb.nextMode) -- 684
	end -- 684
	local activeMode = input.inputMode -- 687
	local ____temp_10 -- 688
	if activeMode == "kbm" then -- 688
		____temp_10 = self.kbmAssist:stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, self.settings.crouchToggle) -- 689
	else -- 689
		____temp_10 = false -- 690
	end -- 690
	local kbmCrouchHeld = ____temp_10 -- 688
	local kbmRetry = activeMode == "kbm" and self.kbmAssist:stepRetryHold(kbm.retry, safeDt) or ({triggered = false, progress = 0}) -- 691
	if activeMode == "kbm" then -- 691
		input.moveX = kbm.moveX -- 696
		input.moveY = kbm.moveY -- 697
	elseif activeMode == "gamepad" then -- 697
		input.moveX = gp.moveX -- 699
		input.moveY = gp.moveY -- 700
	else -- 700
		input.moveX = touch.moveX -- 702
		input.moveY = touch.moveY -- 703
	end -- 703
	local allowMouseFire = activeMode == "kbm" and kbm.mouseInsideStage -- 706
	local rawFireHeld = allowMouseFire and kbm.mouseLeft or activeMode == "gamepad" and gp.fireHeld or activeMode == "touch" and touch.fireHeld -- 707
	input:applyKeyHeld( -- 711
		activeMode == "kbm" and kbm.jump or activeMode == "gamepad" and gp.jumpHeld or activeMode == "touch" and touch.jumpHeld, -- 712
		kbmCrouchHeld or activeMode == "gamepad" and gp.crouchHeld or activeMode == "touch" and touch.crouchHeld, -- 713
		activeMode == "kbm" and kbm.cover or activeMode == "gamepad" and gp.coverHeld or activeMode == "touch" and touch.coverHeld, -- 714
		activeMode == "kbm" and kbm.interact or activeMode == "gamepad" and gp.interactHeld or activeMode == "touch" and touch.interactHeld, -- 715
		activeMode == "kbm" and kbm.aim or activeMode == "gamepad" and gp.aimHeld or activeMode == "touch" and touch.aimHeld, -- 716
		rawFireHeld, -- 717
		activeMode == "kbm" and kbm.flare or activeMode == "gamepad" and gp.flareHeld, -- 718
		activeMode == "kbm" and kbm.pause, -- 719
		false, -- 720
		activeMode == "kbm" and kbm.toggleView, -- 721
		activeMode == "kbm" and kbm.tab -- 722
	) -- 722
	input:resetFrameSignals() -- 725
	if activeMode == "kbm" then -- 725
		input.uiWheelY = kbm.mouseWheelY -- 729
		input.ledgerTogglePressed = kbm.ledgerTogglePressed -- 730
		input.retryTapPressed = kbm.retryTapPressed -- 731
		if kbm.pausePressed then -- 731
			input.pause.pressed = true -- 732
		end -- 732
		if kbmRetry.triggered then -- 732
			input.retry.pressed = true -- 733
		end -- 733
		if kbm.mouseClicked then -- 733
			input.splashSkipPressed = true -- 734
		end -- 734
		input.navUp = kbm.navUp -- 736
		input.navDown = kbm.navDown -- 737
		input.navLeft = kbm.navLeft -- 738
		input.navRight = kbm.navRight -- 739
		input.navConfirm = kbm.navConfirm -- 740
		input.craftConfirm = kbm.uiConfirmWithE -- 741
		input.craftCancel = kbm.uiBackSpace -- 742
		local kCol = (kbm.navRight and 1 or 0) - (kbm.navLeft and 1 or 0) -- 743
		local kRow = (kbm.navUp and 1 or 0) - (kbm.navDown and 1 or 0) -- 744
		if kCol ~= 0 or kRow ~= 0 then -- 744
			input.reloadDirCol = kCol -- 746
			input.reloadDirRow = kRow -- 747
			input.reloadStepEdge = true -- 748
			input.reloadAutoStep = false -- 749
		end -- 749
		input.reloadConfirm = kbm.uiConfirmWithE -- 751
		input.reloadReset = kbm.uiBackSpace -- 752
		if (input.aim.held or input.fire.held) and kbm.mouseRightPressed then -- 752
			input.bottleCanceled = true -- 754
		end -- 754
		input:applyPickRoom(kbm.pick) -- 756
	else -- 756
		input:applyPickRoom(0) -- 758
	end -- 758
	if activeMode == "gamepad" then -- 758
		if gp.jumpPressed then -- 758
			input.jump.pressed = true -- 763
		end -- 763
		if gp.crouchPressed then -- 763
			input.crouch.pressed = true -- 764
		end -- 764
		if gp.interactPressed then -- 764
			input.interact.pressed = true -- 765
		end -- 765
		if gp.aimPressed then -- 765
			input.aim.pressed = true -- 766
		end -- 766
		if gp.firePressed then -- 766
			input.fire.pressed = true -- 767
		end -- 767
		if gp.flarePressed then -- 767
			input.flare.pressed = true -- 768
		end -- 768
		if gp.pausePressed then -- 768
			input.pause.pressed = true -- 769
		end -- 769
		if gp.retryPressed then -- 769
			input.retry.pressed = true -- 770
		end -- 770
		if gp.artifactPressed then -- 770
			input.artifactTogglePressed = true -- 771
		end -- 771
		if gp.anyActionEdge then -- 771
			input.splashSkipPressed = true -- 772
		end -- 772
		if gp.bottleCanceled then -- 772
			input.bottleCanceled = true -- 774
			input.aim.held = false -- 775
			input.aim.pressed = false -- 776
			input.aim.released = false -- 777
		end -- 777
		if gp.navUp then -- 777
			input.navUp = true -- 779
		end -- 779
		if gp.navDown then -- 779
			input.navDown = true -- 780
		end -- 780
		if gp.navLeft then -- 780
			input.navLeft = true -- 781
		end -- 781
		if gp.navRight then -- 781
			input.navRight = true -- 782
		end -- 782
		if gp.navConfirm then -- 782
			input.navConfirm = true -- 784
			input.craftConfirm = true -- 785
		end -- 785
		if gp.navBack then -- 785
			input.navBack = true -- 788
			input.craftCancel = true -- 789
		end -- 789
		input.navPrevTab = gp.navPrevTab -- 791
		input.navNextTab = gp.navNextTab -- 792
		if gp.reloadStepEdge then -- 792
			input.reloadDirCol = gp.reloadDirCol -- 794
			input.reloadDirRow = gp.reloadDirRow -- 795
			input.reloadStepEdge = true -- 796
			input.reloadAutoStep = gp.reloadAutoStep -- 797
		end -- 797
		if gp.reloadConfirm then -- 797
			input.reloadConfirm = true -- 799
		end -- 799
		if gp.reloadReset then -- 799
			input.reloadReset = true -- 800
		end -- 800
		input.talentDelta = gp.talentDelta -- 801
		input.talentConfirm = gp.talentConfirm -- 802
		input.talentToggle = gp.talentToggle -- 803
	end -- 803
	input.retryHoldProgress = math.max(activeMode == "gamepad" and gp.retryHoldProgress or 0, kbmRetry.progress) -- 806
	if activeMode == "touch" then -- 806
		if touch.jumpPressed then -- 806
			input.jump.pressed = true -- 813
		end -- 813
		if touch.interactPressed then -- 813
			input.interact.pressed = true -- 814
		end -- 814
		if touch.firePressed then -- 814
			input.fire.pressed = true -- 815
		end -- 815
		if touch.flarePressed then -- 815
			input.flare.pressed = true -- 816
		end -- 816
		if touch.pausePressed then -- 816
			input.pause.pressed = true -- 817
		end -- 817
		if touch.retryPressed then -- 817
			input.retry.pressed = true -- 818
		end -- 818
		if touch.artifactPressed then -- 818
			input.artifactTogglePressed = true -- 819
		end -- 819
		if touch.mutePressed then -- 819
			input.muteTogglePressed = true -- 820
		end -- 820
		if touch.fullscreenPressed then -- 820
			input.fullscreenTogglePressed = true -- 821
		end -- 821
		if touch.anyTapBegan then -- 821
			input.splashSkipPressed = true -- 822
		end -- 822
		if touch.zoneTap ~= "" then -- 822
			input.touchZoneTap = touch.zoneTap -- 823
		end -- 823
		if touch.navUp then -- 823
			input.navUp = true -- 824
		end -- 824
		if touch.navDown then -- 824
			input.navDown = true -- 825
		end -- 825
		if touch.navLeft then -- 825
			input.navLeft = true -- 826
		end -- 826
		if touch.navRight then -- 826
			input.navRight = true -- 827
		end -- 827
		if touch.navConfirm then -- 827
			input.navConfirm = true -- 829
			input.craftConfirm = true -- 830
		end -- 830
		if touch.navBack then -- 830
			input.navBack = true -- 833
			input.craftCancel = true -- 834
		end -- 834
		if touch.bottleCanceled then -- 834
			input.bottleCanceled = true -- 837
			input.aim.held = false -- 838
			input.aim.pressed = false -- 839
			input.aim.released = false -- 840
		end -- 840
	end -- 840
	input.frameInteractPressed = input.interact.pressed -- 844
	local modeLocked = self.settings.modePref ~= "auto" -- 846
	local syncCtx = self.lastSyncCtx -- 847
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 848
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 849
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 850
	if modeLocked and inActivePlay then -- 850
		if activeMode ~= "touch" and touch.emergencyPausePressed then -- 850
			input.pause.pressed = true -- 855
		end -- 855
		local uiScale = math.max( -- 857
			0.25, -- 857
			input:getStageViewport().uiScale -- 857
		) -- 857
		local ____temp_11 -- 858
		if syncCtx ~= nil then -- 858
			____temp_11 = syncCtx.hudPauseBox -- 858
		else -- 858
			____temp_11 = nil -- 858
		end -- 858
		local pauseBox = ____temp_11 -- 858
		local mouseHitHudPause = kbm.mouseLeftPressed and kbm.mouseInsideStage and pauseBox ~= nil and pauseBox.width > 0 and pauseBox:containsPoint(Vec2(kbm.mouseStageX / uiScale, kbm.mouseStageY / uiScale)) -- 859
		if activeMode == "gamepad" and mouseHitHudPause then -- 859
			input.pause.pressed = true -- 863
		elseif activeMode == "touch" and kbm.mouseLeftPressed and (self.touchRouter:hitsPauseButton(kbm.mouseViewX, kbm.mouseViewY) or mouseHitHudPause) then -- 863
			input.pause.pressed = true -- 866
		end -- 866
	end -- 866
	if modeLocked and inSettingsScreen then -- 866
		if activeMode ~= "kbm" then -- 866
			if kbm.navUp then -- 866
				input.navUp = true -- 873
			end -- 873
			if kbm.navDown then -- 873
				input.navDown = true -- 874
			end -- 874
			if kbm.navLeft then -- 874
				input.navLeft = true -- 875
			end -- 875
			if kbm.navRight then -- 875
				input.navRight = true -- 876
			end -- 876
			if kbm.navConfirm then -- 876
				input.navConfirm = true -- 877
			end -- 877
			if kbm.pausePressed then -- 877
				input.navBack = true -- 878
			end -- 878
		end -- 878
		if activeMode ~= "gamepad" then -- 878
			if gp.dpadUp then -- 878
				input.navUp = true -- 881
			end -- 881
			if gp.dpadDown then -- 881
				input.navDown = true -- 882
			end -- 882
			if gp.dpadLeft then -- 882
				input.navLeft = true -- 883
			end -- 883
			if gp.dpadRight then -- 883
				input.navRight = true -- 884
			end -- 884
			if gp.navConfirm then -- 884
				input.navConfirm = true -- 885
			end -- 885
			if gp.navBack then -- 885
				input.navBack = true -- 886
			end -- 886
		end -- 886
	end -- 886
	local allowMenuPointerEscape = modeLocked and inMenuScreen -- 891
	if activeMode == "touch" then -- 891
		if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 891
			input.uiX = touch.uiX -- 895
			input.uiY = touch.uiY -- 896
			input.uiDx = touch.uiDx -- 897
			input.uiDy = touch.uiDy -- 898
			input.uiInside = touch.uiInside -- 899
			input.uiHeld = touch.uiHeld -- 900
			input.uiPressed = touch.uiPressed -- 901
			input.uiReleased = touch.uiReleased -- 902
			input.uiRightPressed = false -- 903
			if touch.uiHeld or touch.uiPressed then -- 903
				input.mdx = touch.uiDx -- 905
				input.mdy = touch.uiDy -- 906
				input.mx = touch.uiX -- 907
				input.my = touch.uiY -- 908
				input.inside = true -- 909
			elseif touch.hasAim then -- 909
				input.mdx = touch.aimX - input.mx -- 911
				input.mdy = touch.aimY - input.my -- 912
				input.mx = touch.aimX -- 913
				input.my = touch.aimY -- 914
				input.inside = true -- 915
			else -- 915
				input.mdx = 0 -- 917
				input.mdy = 0 -- 918
				input.inside = touch.uiInside -- 919
			end -- 919
			return -- 921
		end -- 921
		if touch.hasAim then -- 921
			input.mdx = touch.aimX - input.mx -- 924
			input.mdy = touch.aimY - input.my -- 925
			input.mx = touch.aimX -- 926
			input.my = touch.aimY -- 927
			input.inside = true -- 928
		else -- 928
			input.mdx = 0 -- 930
			input.mdy = 0 -- 931
			input.inside = false -- 932
		end -- 932
		if allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 932
			input.uiDx = kbm.mouseStageX - input.uiX -- 936
			input.uiDy = kbm.mouseStageY - input.uiY -- 937
			input.uiX = kbm.mouseStageX -- 938
			input.uiY = kbm.mouseStageY -- 939
			input.uiInside = true -- 940
			input.uiHeld = kbm.mouseLeft -- 941
			input.uiPressed = kbm.mouseLeftPressed -- 942
			input.uiReleased = kbm.mouseLeftReleased -- 943
			input.uiRightPressed = kbm.mouseRightPressed -- 944
		else -- 944
			input.uiDx = 0 -- 946
			input.uiDy = 0 -- 947
			input.uiInside = false -- 948
			input.uiHeld = false -- 949
			input.uiPressed = false -- 950
			input.uiReleased = false -- 951
			input.uiRightPressed = false -- 952
		end -- 952
		return -- 954
	end -- 954
	if activeMode == "gamepad" then -- 954
		if gp.hasAim then -- 954
			input.mdx = gp.aimX - input.mx -- 959
			input.mdy = gp.aimY - input.my -- 960
			input.mx = gp.aimX -- 961
			input.my = gp.aimY -- 962
			input.inside = true -- 963
		else -- 963
			input.mdx = 0 -- 965
			input.mdy = 0 -- 966
			input.inside = false -- 967
		end -- 967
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
		elseif allowMenuPointerEscape and kbm.mouseInsideStage and (kbm.mouseLeft or kbm.mouseLeftPressed or kbm.mouseLeftReleased) then -- 978
			input.uiDx = kbm.mouseStageX - input.uiX -- 981
			input.uiDy = kbm.mouseStageY - input.uiY -- 982
			input.uiX = kbm.mouseStageX -- 983
			input.uiY = kbm.mouseStageY -- 984
			input.uiInside = true -- 985
			input.uiHeld = kbm.mouseLeft -- 986
			input.uiPressed = kbm.mouseLeftPressed -- 987
			input.uiReleased = kbm.mouseLeftReleased -- 988
			input.uiRightPressed = kbm.mouseRightPressed -- 989
		else -- 989
			input.uiX = input.mx -- 991
			input.uiY = input.my -- 992
			input.uiDx = 0 -- 993
			input.uiDy = 0 -- 994
			input.uiInside = false -- 995
			input.uiHeld = false -- 996
			input.uiPressed = false -- 997
			input.uiReleased = false -- 998
			input.uiRightPressed = false -- 999
		end -- 999
		return -- 1001
	end -- 1001
	input.mdx = kbm.mouseStageX - input.mx -- 1005
	input.mdy = kbm.mouseStageY - input.my -- 1006
	input.mx = kbm.mouseStageX -- 1007
	input.my = kbm.mouseStageY -- 1008
	input.inside = kbm.mouseInsideStage -- 1009
	if allowMenuPointerEscape and (touch.uiHeld or touch.uiPressed or touch.uiReleased) then -- 1009
		input.uiX = touch.uiX -- 1012
		input.uiY = touch.uiY -- 1013
		input.uiDx = touch.uiDx -- 1014
		input.uiDy = touch.uiDy -- 1015
		input.uiInside = touch.uiInside -- 1016
		input.uiHeld = touch.uiHeld -- 1017
		input.uiPressed = touch.uiPressed -- 1018
		input.uiReleased = touch.uiReleased -- 1019
		input.uiRightPressed = false -- 1020
		return -- 1021
	end -- 1021
	input.uiX = kbm.mouseStageX -- 1024
	input.uiY = kbm.mouseStageY -- 1025
	input.uiDx = input.mdx -- 1026
	input.uiDy = input.mdy -- 1027
	input.uiInside = kbm.mouseInsideStage -- 1028
	input.uiHeld = kbm.mouseLeft and kbm.mouseInsideStage -- 1029
	input.uiPressed = kbm.mouseLeftPressed and kbm.mouseInsideStage -- 1030
	input.uiReleased = kbm.mouseLeftReleased -- 1031
	input.uiRightPressed = kbm.mouseRightPressed and kbm.mouseInsideStage -- 1032
end -- 657
return ____exports -- 657