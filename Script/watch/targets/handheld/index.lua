-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local App = ____Dora.App -- 12
local ____aim_assist = require("Script.watch.input.aim_assist") -- 13
local collectAimTargets = ____aim_assist.collectAimTargets -- 13
local projectMuzzle = ____aim_assist.projectMuzzle -- 13
local ____gamepad_core = require("Script.watch.input.gamepad_core") -- 14
local GamepadRouter = ____gamepad_core.GamepadRouter -- 14
local ____touch_core = require("Script.watch.input.touch_core") -- 15
local TouchRouter = ____touch_core.TouchRouter -- 15
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 16
local TouchControls = ____touch_hud_landscape.TouchControls -- 16
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 17
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 17
local ____platform_mobile = require("Script.watch.platform_mobile") -- 18
local computeLandscapeSafeViewport = ____platform_mobile.computeLandscapeSafeViewport -- 18
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 18
local ____controls_config = require("Script.watch.controls_config") -- 19
local DEADZONE_STEPS = ____controls_config.DEADZONE_STEPS -- 20
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 21
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 22
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 23
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 24
local deadzoneLabelOf = ____controls_config.deadzoneLabelOf -- 25
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 26
local layoutLabelOf = ____controls_config.layoutLabelOf -- 27
local modeLockLabelOf = ____controls_config.modeLockLabelOf -- 28
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf -- 29
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 30
local nextStepValue = ____controls_config.nextStepValue -- 31
local opacityLabelOf = ____controls_config.opacityLabelOf -- 32
local saveControlSettings = ____controls_config.saveControlSettings -- 33
local scaleLabelOf = ____controls_config.scaleLabelOf -- 34
local volumeSettingText = ____controls_config.volumeSettingText -- 35
local ____target_types = require("Script.watch.target_types") -- 38
local getReleaseConfig = ____target_types.getReleaseConfig -- 53
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"} -- 56
local HANDHELD_SETTINGS_ROWS = { -- 58
	{id = "modeLock", title = "锁定操作模式"}, -- 59
	{id = "modeSelect", title = "操作模式"}, -- 60
	{id = "aimAssist", title = "瞄准磁吸"}, -- 61
	{id = "gpLayout", title = "手柄确认键"}, -- 62
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 63
	{id = "deadzone", title = "摇杆死区"}, -- 64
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
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = { -- 77
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 80
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 81
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 82
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 83
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 84
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"}, -- 85
	{"START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"} -- 86
}, childRows = { -- 86
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 89
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 90
	{"A 键", "跳跃攀上石阶与矮台"}, -- 91
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 92
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 93
	{"START / BACK", "暂歇 / 长按重试检查点"} -- 94
}} -- 94
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = { -- 98
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 101
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 102
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 103
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 104
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 105
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 106
}, childRows = { -- 106
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 109
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 110
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 111
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 112
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 113
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"} -- 114
}} -- 114
local function isStandaloneApk() -- 118
	local cfg = getReleaseConfig() -- 119
	return cfg ~= nil and cfg.platform == "Android" -- 120
end -- 118
local function keyTagHandheld(action, mode, layout) -- 123
	if mode == "touch" then -- 123
		if action == "interact" then -- 123
			return "点按" -- 125
		end -- 125
		if action == "jump" then -- 125
			return "跳/滚" -- 126
		end -- 126
		if action == "crouch" then -- 126
			return "蹲伏" -- 127
		end -- 127
		if action == "cover" then -- 127
			return "掩体" -- 128
		end -- 128
		if action == "fire" then -- 128
			return "开火" -- 129
		end -- 129
		if action == "aim" then -- 129
			return "拖投瓶" -- 130
		end -- 130
		if action == "pause" then -- 130
			return "暂歇" -- 131
		end -- 131
		if action == "retry" then -- 131
			return "重试" -- 132
		end -- 132
		if action == "confirm" then -- 132
			return "点选" -- 133
		end -- 133
		if action == "back" then -- 133
			return "返回" -- 134
		end -- 134
		return "穿梭" -- 135
	end -- 135
	local confirmBtn = layout == "nintendo" and "B" or "A" -- 137
	local backBtn = layout == "nintendo" and "A" or "B" -- 138
	if action == "interact" then -- 138
		return "Y / RB" -- 139
	end -- 139
	if action == "jump" then -- 139
		return "A" -- 140
	end -- 140
	if action == "crouch" then -- 140
		return "B" -- 141
	end -- 141
	if action == "cover" then -- 141
		return "LT / LB" -- 142
	end -- 142
	if action == "fire" then -- 142
		return "RT / X" -- 143
	end -- 143
	if action == "aim" then -- 143
		return "RT / X" -- 144
	end -- 144
	if action == "pause" then -- 144
		return "START" -- 145
	end -- 145
	if action == "retry" then -- 145
		return "长按 BACK" -- 146
	end -- 146
	if action == "confirm" then -- 146
		return confirmBtn -- 147
	end -- 147
	if action == "back" then -- 147
		return backBtn -- 148
	end -- 148
	return "L3" -- 149
end -- 123
local function adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 152
	if mode == "touch" then -- 152
		if rawKeyTag == "E" then -- 152
			return "轻触" -- 154
		end -- 154
		if rawKeyTag == "按住 E" then -- 154
			return "长按交互" -- 155
		end -- 155
		if rawKeyTag == "松开再按住 E" then -- 155
			return "松开再长按" -- 156
		end -- 156
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 156
			return "点推车+摇杆" -- 157
		end -- 157
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 157
			return "开火" -- 158
		end -- 158
		if rawKeyTag == "按住 F" then -- 158
			return "拖投瓶" -- 159
		end -- 159
		if rawKeyTag == "松开 F" then -- 159
			return "松手投" -- 160
		end -- 160
		if rawKeyTag == "按住 Ctrl" then -- 160
			return "点蹲伏" -- 161
		end -- 161
		if rawKeyTag == "按住 Shift" then -- 161
			return "点掩体" -- 162
		end -- 162
		if rawKeyTag == "连线" then -- 162
			return "一笔划连" -- 163
		end -- 163
		return rawKeyTag -- 164
	end -- 164
	if rawKeyTag == "E" then -- 164
		return "Y" -- 166
	end -- 166
	if rawKeyTag == "按住 E" then -- 166
		return "按住 Y" -- 167
	end -- 167
	if rawKeyTag == "松开再按住 E" then -- 167
		return "松开再按 Y" -- 168
	end -- 168
	if rawKeyTag == "按住 E + D" then -- 168
		return "按住 Y + 右" -- 169
	end -- 169
	if rawKeyTag == "E 握柄 + D" then -- 169
		return "Y 握柄 + 右" -- 170
	end -- 170
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 170
		return "RT / X" -- 171
	end -- 171
	if rawKeyTag == "按住 F" then -- 171
		return "按住 RT" -- 172
	end -- 172
	if rawKeyTag == "松开 F" then -- 172
		return "松开 RT" -- 173
	end -- 173
	if rawKeyTag == "按住 Ctrl" then -- 173
		return "按住 B" -- 174
	end -- 174
	if rawKeyTag == "按住 Shift" then -- 174
		return "按住 LT" -- 175
	end -- 175
	if rawKeyTag == "连线" then -- 175
		return "摇杆/触屏连线" -- 176
	end -- 176
	if rawKeyTag == "→" then -- 176
		return "右推摇杆" -- 177
	end -- 177
	return rawKeyTag -- 178
end -- 152
local function adaptHintSentenceHandheld(text, mode, layout) -- 181
	if text == "" then -- 181
		return text -- 182
	end -- 182
	if mode == "touch" then -- 182
		return table.concat( -- 184
			__TS__StringSplit( -- 184
				table.concat( -- 184
					__TS__StringSplit( -- 184
						table.concat( -- 184
							__TS__StringSplit( -- 184
								table.concat( -- 184
									__TS__StringSplit( -- 184
										table.concat( -- 184
											__TS__StringSplit( -- 184
												table.concat( -- 184
													__TS__StringSplit( -- 184
														table.concat( -- 184
															__TS__StringSplit( -- 184
																table.concat( -- 184
																	__TS__StringSplit( -- 184
																		table.concat( -- 184
																			__TS__StringSplit( -- 184
																				table.concat( -- 184
																					__TS__StringSplit( -- 184
																						table.concat( -- 184
																							__TS__StringSplit( -- 184
																								table.concat( -- 184
																									__TS__StringSplit( -- 184
																										table.concat( -- 184
																											__TS__StringSplit( -- 184
																												table.concat( -- 184
																													__TS__StringSplit( -- 184
																														table.concat( -- 184
																															__TS__StringSplit( -- 184
																																table.concat( -- 184
																																	__TS__StringSplit( -- 184
																																		table.concat( -- 184
																																			__TS__StringSplit( -- 184
																																				table.concat( -- 184
																																					__TS__StringSplit( -- 184
																																						table.concat( -- 184
																																							__TS__StringSplit( -- 184
																																								table.concat( -- 184
																																									__TS__StringSplit( -- 184
																																										table.concat( -- 184
																																											__TS__StringSplit( -- 184
																																												table.concat( -- 184
																																													__TS__StringSplit( -- 184
																																														table.concat( -- 184
																																															__TS__StringSplit( -- 184
																																																table.concat( -- 184
																																																	__TS__StringSplit( -- 184
																																																		table.concat( -- 184
																																																			__TS__StringSplit( -- 184
																																																				table.concat( -- 184
																																																					__TS__StringSplit( -- 184
																																																						table.concat( -- 184
																																																							__TS__StringSplit( -- 184
																																																								table.concat( -- 184
																																																									__TS__StringSplit( -- 184
																																																										table.concat( -- 184
																																																											__TS__StringSplit( -- 184
																																																												table.concat( -- 184
																																																													__TS__StringSplit( -- 184
																																																														table.concat( -- 184
																																																															__TS__StringSplit( -- 184
																																																																table.concat( -- 184
																																																																	__TS__StringSplit( -- 184
																																																																		table.concat( -- 184
																																																																			__TS__StringSplit( -- 184
																																																																				table.concat( -- 184
																																																																					__TS__StringSplit( -- 184
																																																																						table.concat( -- 184
																																																																							__TS__StringSplit( -- 184
																																																																								table.concat( -- 184
																																																																									__TS__StringSplit( -- 184
																																																																										table.concat( -- 184
																																																																											__TS__StringSplit( -- 184
																																																																												table.concat( -- 184
																																																																													__TS__StringSplit( -- 184
																																																																														table.concat( -- 184
																																																																															__TS__StringSplit( -- 184
																																																																																table.concat( -- 184
																																																																																	__TS__StringSplit( -- 184
																																																																																		table.concat( -- 184
																																																																																			__TS__StringSplit(text, "按住 [E]+[D]"), -- 184
																																																																																			"点按推/拉车并推摇杆" -- 185
																																																																																		), -- 185
																																																																																		"[E]+[D]" -- 186
																																																																																	), -- 186
																																																																																	"推/拉车并推摇杆" -- 186
																																																																																), -- 186
																																																																																"速按 [CTRL]" -- 187
																																																																															), -- 187
																																																																															"点按「蹲伏」" -- 187
																																																																														), -- 187
																																																																														"按住 [CTRL]" -- 188
																																																																													), -- 188
																																																																													"点按「蹲伏」" -- 188
																																																																												), -- 188
																																																																												"按 [CTRL]" -- 189
																																																																											), -- 189
																																																																											"点按「蹲伏」" -- 189
																																																																										), -- 189
																																																																										"[CTRL]" -- 190
																																																																									), -- 190
																																																																									"「蹲伏」" -- 190
																																																																								), -- 190
																																																																								"按住 [SHIFT]" -- 191
																																																																							), -- 191
																																																																							"点按「轻步/掩体」" -- 191
																																																																						), -- 191
																																																																						"[SHIFT]" -- 192
																																																																					), -- 192
																																																																					"「轻步/掩体」" -- 192
																																																																				), -- 192
																																																																				"按住 [F]" -- 193
																																																																			), -- 193
																																																																			"按住「投瓶」拖拽" -- 193
																																																																		), -- 193
																																																																		"[F]" -- 194
																																																																	), -- 194
																																																																	"「投瓶」" -- 194
																																																																), -- 194
																																																																"按住 E" -- 195
																																																															), -- 195
																																																															"长按「交互」" -- 195
																																																														), -- 195
																																																														"按 [E]" -- 196
																																																													), -- 196
																																																													"点按「交互」" -- 196
																																																												), -- 196
																																																												"[E]" -- 197
																																																											), -- 197
																																																											"「交互」" -- 197
																																																										), -- 197
																																																										"方向键" -- 198
																																																									), -- 198
																																																									"左下摇杆" -- 198
																																																								), -- 198
																																																								"按 [ESC]" -- 199
																																																							), -- 199
																																																							"轻触右上「暂歇」" -- 199
																																																						), -- 199
																																																						"[ESC]" -- 200
																																																					), -- 200
																																																					"右上「暂歇」" -- 200
																																																				), -- 200
																																																				"按 [SPACE]" -- 201
																																																			), -- 201
																																																			"点按「翻滚/跳跃」" -- 201
																																																		), -- 201
																																																		"[SPACE]" -- 202
																																																	), -- 202
																																																	"「翻滚/跳跃」" -- 202
																																																), -- 202
																																																"按 [R]" -- 203
																																															), -- 203
																																															"在暂歇菜单重试" -- 203
																																														), -- 203
																																														"[A/D]" -- 204
																																													), -- 204
																																													"左下摇杆" -- 204
																																												), -- 204
																																												"[W/S]" -- 205
																																											), -- 205
																																											"摇杆上下" -- 205
																																										), -- 205
																																										"[W]" -- 206
																																									), -- 206
																																									"摇杆向上" -- 206
																																								), -- 206
																																								"[S]" -- 207
																																							), -- 207
																																							"摇杆向下" -- 207
																																						), -- 207
																																						"鼠标瞄准，左键发射火铳" -- 208
																																					), -- 208
																																					"点屏或拖「开火」发射火铳" -- 208
																																				), -- 208
																																				"左键先手击倒" -- 209
																																			), -- 209
																																			"点屏或「开火」先手击倒" -- 209
																																		), -- 209
																																		"左键发射火铳" -- 210
																																	), -- 210
																																	"点屏或「开火」发射火铳" -- 210
																																), -- 210
																																"左键发铳" -- 211
																															), -- 211
																															"点屏或「开火」发铳" -- 211
																														), -- 211
																														"左键" -- 212
																													), -- 212
																													"点屏或「开火」" -- 212
																												), -- 212
																												"鼠标" -- 213
																											), -- 213
																											"触屏" -- 213
																										), -- 213
																										"按 E 再次启程" -- 214
																									), -- 214
																									"轻触屏幕再次启程" -- 214
																								), -- 214
																								"点按 E" -- 215
																							), -- 215
																							"点按「交互」" -- 215
																						), -- 215
																						"点 E" -- 216
																					), -- 216
																					"点按「交互」" -- 216
																				), -- 216
																				"按 E" -- 217
																			), -- 217
																			"点按「交互」" -- 217
																		), -- 217
																		"按住 F" -- 218
																	), -- 218
																	"按住「投瓶」" -- 218
																), -- 218
																"按 F" -- 219
															), -- 219
															"「开火」" -- 219
														), -- 219
														"点 F" -- 220
													), -- 220
													"「开火」" -- 220
												), -- 220
												"按空格" -- 221
											), -- 221
											"「跳跃」" -- 221
										), -- 221
										"空格" -- 222
									), -- 222
									"「跳跃」" -- 222
								), -- 222
								"按 Q" -- 223
							), -- 223
							"「换弹」" -- 223
						), -- 223
						"按 T" -- 224
					), -- 224
					"「穿梭」" -- 224
				), -- 224
				"Esc 暂歇" -- 225
			), -- 225
			"轻触右上暂歇" -- 225
		) -- 225
	end -- 225
	local backBtn = layout == "nintendo" and "A" or "B" -- 227
	return table.concat( -- 228
		__TS__StringSplit( -- 228
			table.concat( -- 228
				__TS__StringSplit( -- 228
					table.concat( -- 228
						__TS__StringSplit( -- 228
							table.concat( -- 228
								__TS__StringSplit( -- 228
									table.concat( -- 228
										__TS__StringSplit( -- 228
											table.concat( -- 228
												__TS__StringSplit( -- 228
													table.concat( -- 228
														__TS__StringSplit( -- 228
															table.concat( -- 228
																__TS__StringSplit( -- 228
																	table.concat( -- 228
																		__TS__StringSplit( -- 228
																			table.concat( -- 228
																				__TS__StringSplit( -- 228
																					table.concat( -- 228
																						__TS__StringSplit( -- 228
																							table.concat( -- 228
																								__TS__StringSplit( -- 228
																									table.concat( -- 228
																										__TS__StringSplit( -- 228
																											table.concat( -- 228
																												__TS__StringSplit( -- 228
																													table.concat( -- 228
																														__TS__StringSplit( -- 228
																															table.concat( -- 228
																																__TS__StringSplit( -- 228
																																	table.concat( -- 228
																																		__TS__StringSplit( -- 228
																																			table.concat( -- 228
																																				__TS__StringSplit( -- 228
																																					table.concat( -- 228
																																						__TS__StringSplit( -- 228
																																							table.concat( -- 228
																																								__TS__StringSplit( -- 228
																																									table.concat( -- 228
																																										__TS__StringSplit( -- 228
																																											table.concat( -- 228
																																												__TS__StringSplit( -- 228
																																													table.concat( -- 228
																																														__TS__StringSplit( -- 228
																																															table.concat( -- 228
																																																__TS__StringSplit( -- 228
																																																	table.concat( -- 228
																																																		__TS__StringSplit( -- 228
																																																			table.concat( -- 228
																																																				__TS__StringSplit( -- 228
																																																					table.concat( -- 228
																																																						__TS__StringSplit( -- 228
																																																							table.concat( -- 228
																																																								__TS__StringSplit( -- 228
																																																									table.concat( -- 228
																																																										__TS__StringSplit( -- 228
																																																											table.concat( -- 228
																																																												__TS__StringSplit( -- 228
																																																													table.concat( -- 228
																																																														__TS__StringSplit( -- 228
																																																															table.concat( -- 228
																																																																__TS__StringSplit( -- 228
																																																																	table.concat( -- 228
																																																																		__TS__StringSplit( -- 228
																																																																			table.concat( -- 228
																																																																				__TS__StringSplit( -- 228
																																																																					table.concat( -- 228
																																																																						__TS__StringSplit(text, "[SHIFT]"), -- 228
																																																																						"[LT/LB]" -- 229
																																																																					), -- 229
																																																																					"[CTRL]" -- 230
																																																																				), -- 230
																																																																				"[B]" -- 230
																																																																			), -- 230
																																																																			"[E]+[D]" -- 231
																																																																		), -- 231
																																																																		"[Y]+右推" -- 231
																																																																	), -- 231
																																																																	"[E]" -- 232
																																																																), -- 232
																																																																"[Y]" -- 232
																																																															), -- 232
																																																															"[F]" -- 233
																																																														), -- 233
																																																														"[RT/X]" -- 233
																																																													), -- 233
																																																													"[SPACE]" -- 234
																																																												), -- 234
																																																												"[A]" -- 234
																																																											), -- 234
																																																											"[W/S]" -- 235
																																																										), -- 235
																																																										"左摇杆上下" -- 235
																																																									), -- 235
																																																									"[A/D]" -- 236
																																																								), -- 236
																																																								"左摇杆左右" -- 236
																																																							), -- 236
																																																							"[W]" -- 237
																																																						), -- 237
																																																						"左摇杆向上" -- 237
																																																					), -- 237
																																																					"[S]" -- 238
																																																				), -- 238
																																																				"左摇杆向下" -- 238
																																																			), -- 238
																																																			"[ESC]" -- 239
																																																		), -- 239
																																																		"[START]" -- 239
																																																	), -- 239
																																																	"[R]" -- 240
																																																), -- 240
																																																"长按 [BACK]" -- 240
																																															), -- 240
																																															"鼠标瞄准，左键发射火铳" -- 241
																																														), -- 241
																																														"右摇杆瞄准，按 [RT/X] 发射火铳" -- 241
																																													), -- 241
																																													"左键先手击倒" -- 242
																																												), -- 242
																																												"按 [RT/X] 先手击倒" -- 242
																																											), -- 242
																																											"左键发射火铳" -- 243
																																										), -- 243
																																										"按 [RT/X] 发射火铳" -- 243
																																									), -- 243
																																									"左键发铳" -- 244
																																								), -- 244
																																								"按 [RT/X] 发铳" -- 244
																																							), -- 244
																																							"按 E 再次启程" -- 245
																																						), -- 245
																																						"按 Y 再次启程" -- 245
																																					), -- 245
																																					"按住 E" -- 246
																																				), -- 246
																																				"按住 Y" -- 246
																																			), -- 246
																																			"点按 E" -- 247
																																		), -- 247
																																		"按 Y" -- 247
																																	), -- 247
																																	"点 E" -- 248
																																), -- 248
																																"按 Y" -- 248
																															), -- 248
																															"按 E" -- 249
																														), -- 249
																														"按 Y" -- 249
																													), -- 249
																													"按住 F" -- 250
																												), -- 250
																												"按住 RT" -- 250
																											), -- 250
																											"按 F" -- 251
																										), -- 251
																										"按 RT/X" -- 251
																									), -- 251
																									"点 F" -- 252
																								), -- 252
																								"按 RT/X" -- 252
																							), -- 252
																							"按空格" -- 253
																						), -- 253
																						"按 A" -- 253
																					), -- 253
																					"空格" -- 254
																				), -- 254
																				"A" -- 254
																			), -- 254
																			"按左键" -- 255
																		), -- 255
																		"按 RT/X" -- 255
																	), -- 255
																	"点左键" -- 256
																), -- 256
																"按 RT/X" -- 256
															), -- 256
															"左键" -- 257
														), -- 257
														"RT/X" -- 257
													), -- 257
													"按 Q" -- 258
												), -- 258
												"按 B / R3" -- 258
											), -- 258
											"点 Q" -- 259
										), -- 259
										"按 B / R3" -- 259
									), -- 259
									"按 T" -- 260
								), -- 260
								"按 L3" -- 260
							), -- 260
							"方向键" -- 261
						), -- 261
						"左摇杆" -- 261
					), -- 261
					"Esc 暂歇" -- 262
				), -- 262
				"START 暂歇" -- 262
			), -- 262
			"返回" -- 263
		), -- 263
		("按 " .. backBtn) .. " 返回" or "," -- 263
	) -- 263
end -- 181
local HandheldInputDriver = __TS__Class() -- 266
HandheldInputDriver.name = "HandheldInputDriver" -- 266
function HandheldInputDriver.prototype.____constructor(self, settings) -- 275
	self.defaultMode = "gamepad" -- 267
	self.lastEnemyTargets = {} -- 273
	self.settings = settings -- 276
	if settings.modePref == "kbm" then -- 276
		settings.modePref = "auto" -- 278
	end -- 278
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false}) -- 280
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 284
end -- 275
function HandheldInputDriver.prototype.attach(self, parent, _hooks) -- 287
	self.touchRouter:attach(parent) -- 288
	self.gamepadRouter:attach(parent) -- 289
	if self.touchControls == nil then -- 289
		self.touchControls = __TS__New(TouchControls, parent) -- 291
	end -- 291
end -- 287
function HandheldInputDriver.prototype.syncFrame(self, ctx) -- 295
	local vp = ctx.viewport -- 296
	local p = ctx.play -- 297
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 298
	local gameplayActive = isPlayMode -- 299
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 300
	if not ____temp_2 then -- 300
		local ____opt_0 = p.tutorialGuide -- 300
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 300
	end -- 300
	local modal = ____temp_2 -- 300
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 303
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 304
	local talentOfferCount = #ctx.storyTalentBoxes -- 305
	local ____temp_3 -- 306
	if isPlayMode and p ~= nil then -- 306
		____temp_3 = isCutsceneBlockingPlay(p) -- 306
	else -- 306
		____temp_3 = false -- 306
	end -- 306
	local cutsceneBlocking = ____temp_3 -- 306
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 307
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 308
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 309
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 311
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 313
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 316
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 319
	self.lastSyncCtx = ctx -- 323
	self.lastEnemyTargets = enemyTargets -- 324
	self:syncTouchOverlay(ctx) -- 325
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 327
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 328
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 329
	local gpCtx = { -- 331
		stageW = vp.stageW, -- 332
		stageH = vp.stageH, -- 333
		uiScale = vp.uiScale, -- 334
		modal = modal, -- 335
		gameplayActive = gameplayActive, -- 336
		reloadActive = reloadActive, -- 337
		craftActive = craftActive, -- 338
		talentOfferCount = talentOfferCount, -- 339
		childMode = p ~= nil and p.childMode, -- 340
		allowDepth = allowDepth, -- 341
		canShoot = canShoot, -- 342
		canBottleAim = canBottleAim, -- 343
		playerRolling = p ~= nil and p.player.rollT > 0, -- 344
		inLowArch = inLowArch, -- 345
		inTowerEnd = inTowerEnd, -- 346
		playerFacing = p ~= nil and p.player.facing or 1, -- 347
		playerScreenX = playerScreenX, -- 348
		playerScreenY = playerScreenY, -- 349
		enemyTargets = enemyTargets -- 350
	} -- 350
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 352
end -- 295
function HandheldInputDriver.prototype.renderOverlay(self) -- 355
	local ____opt_8 = self.touchControls -- 355
	if ____opt_8 ~= nil then -- 355
		____opt_8:render(self.touchRouter) -- 356
	end -- 356
end -- 355
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 359
	self.touchRouter:releaseAll(keepTouchToggles) -- 360
	self.gamepadRouter:clearTransient() -- 361
end -- 359
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 364
	self.touchRouter:vibrate(seconds) -- 365
end -- 364
function HandheldInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 368
	if self.touchControls == nil then -- 368
		return -- 370
	end -- 370
	local pref = self.settings.modePref -- 372
	local activeMode = modeOverride or ctx.input.inputMode -- 373
	local modeLocked = pref ~= "auto" -- 374
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 375
	local ____temp_11 -- 376
	if pref == "touch" then -- 376
		____temp_11 = true -- 377
	else -- 377
		local ____temp_10 -- 378
		if pref == "gamepad" then -- 378
			____temp_10 = false -- 378
		else -- 378
			____temp_10 = activeMode == "touch" -- 378
		end -- 378
		____temp_11 = ____temp_10 -- 378
	end -- 378
	local overlayActive = ____temp_11 -- 376
	self.touchControls:syncContext({ -- 379
		viewport = ctx.viewport, -- 380
		mode = ctx.mode, -- 381
		screen = ctx.screen, -- 382
		play = ctx.play, -- 383
		run = ctx.run, -- 384
		cam = ctx.cam, -- 385
		router = self.touchRouter, -- 386
		overlayActive = overlayActive, -- 387
		activeInputMode = activeMode, -- 388
		modeLocked = modeLocked, -- 389
		inMenuScreen = inMenuScreen, -- 390
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 391
		allowMouseOnOverlay = false, -- 392
		showWebTopPills = false, -- 393
		canToggleFullscreen = false, -- 394
		assistHintsEnabled = ctx.assistHintsEnabled, -- 395
		isMuted = ctx.isMuted, -- 396
		isFullscreen = false, -- 397
		storyTalentBoxes = ctx.storyTalentBoxes, -- 398
		escortDeathBoxes = ctx.escortDeathBoxes, -- 399
		ledgerOpen = ctx.ledgerOpen, -- 400
		ledgerBox = ctx.ledgerBox, -- 401
		talentToggleBox = ctx.talentToggleBox, -- 402
		hudPauseBox = ctx.hudPauseBox, -- 403
		tutorialQuick = ctx.tutorialQuick, -- 404
		jitTipClose = ctx.jitTipClose, -- 405
		reloadWheelLayout = ctx.reloadWheelLayout, -- 406
		craftSelectedIdx = ctx.craftSelectedIdx, -- 407
		enemyTargets = self.lastEnemyTargets, -- 408
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 409
	}) -- 409
end -- 368
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 413
	if mode ~= "touch" then -- 413
		self.touchRouter:releaseAll(false) -- 415
	end -- 415
	if mode ~= "gamepad" then -- 415
		self.gamepadRouter:clearTransient() -- 418
	end -- 418
	if self.lastSyncCtx ~= nil then -- 418
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 421
	end -- 421
end -- 413
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 425
	if self.settings.modePref == "touch" then -- 425
		return true -- 426
	end -- 426
	if self.settings.modePref == "gamepad" then -- 426
		return false -- 427
	end -- 427
	return input.inputMode == "touch" -- 428
end -- 425
function HandheldInputDriver.prototype.getTouchRouter(self) -- 431
	return self.touchRouter -- 432
end -- 431
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 435
	return self.gamepadRouter -- 436
end -- 435
function HandheldInputDriver.prototype.getTouchControls(self) -- 439
	return self.touchControls -- 440
end -- 439
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 443
	self.touchRouter:injectTouch( -- 444
		phase, -- 444
		id, -- 444
		x, -- 444
		y, -- 444
		fromMouse == true -- 444
	) -- 444
end -- 443
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 447
	self.gamepadRouter:setSimulatedState(state) -- 448
end -- 447
function HandheldInputDriver.prototype.pollInto(self, input) -- 451
	input.gamepadLayout = self.settings.gamepadLayout -- 452
	local touch = self.touchRouter:consumeSnapshot() -- 453
	local gp = self.gamepadRouter:consumeSnapshot() -- 454
	if gp.hadGamepadInput or touch.hadRealTouch then -- 454
		input.userInteracted = true -- 457
	end -- 457
	local pref = self.settings.modePref -- 461
	if pref == "gamepad" or pref == "touch" then -- 461
		input:setInputMode(pref) -- 463
	elseif gp.hadGamepadInput then -- 463
		input:setInputMode("gamepad") -- 465
	elseif touch.hadGameplayTouch then -- 465
		input:setInputMode("touch") -- 467
	elseif input.inputMode == "kbm" then -- 467
		input:setInputMode("gamepad") -- 469
	end -- 469
	local activeMode = input.inputMode -- 472
	local modeLocked = pref ~= "auto" -- 473
	local syncCtx = self.lastSyncCtx -- 474
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 475
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 476
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 477
	local acceptGp = not modeLocked or activeMode == "gamepad" -- 480
	local acceptTouch = not modeLocked or activeMode == "touch" -- 481
	input.moveX = acceptGp and gp.moveX ~= 0 and gp.moveX or (acceptTouch and touch.moveX or 0) -- 483
	input.moveY = acceptGp and gp.moveY ~= 0 and gp.moveY or (acceptTouch and touch.moveY or 0) -- 484
	input:applyKeyHeld( -- 485
		acceptGp and gp.jumpHeld or acceptTouch and touch.jumpHeld, -- 486
		acceptGp and gp.crouchHeld or acceptTouch and touch.crouchHeld, -- 487
		acceptGp and gp.coverHeld or acceptTouch and touch.coverHeld, -- 488
		acceptGp and gp.interactHeld or acceptTouch and touch.interactHeld, -- 489
		acceptGp and gp.aimHeld or acceptTouch and touch.aimHeld, -- 490
		acceptGp and gp.fireHeld or acceptTouch and touch.fireHeld, -- 491
		acceptGp and gp.flareHeld, -- 492
		false, -- 493
		false, -- 494
		false, -- 495
		false -- 496
	) -- 496
	input:resetFrameSignals() -- 499
	if acceptGp then -- 499
		if gp.jumpPressed then -- 499
			input.jump.pressed = true -- 502
		end -- 502
		if gp.crouchPressed then -- 502
			input.crouch.pressed = true -- 503
		end -- 503
		if gp.interactPressed then -- 503
			input.interact.pressed = true -- 504
		end -- 504
		if gp.aimPressed then -- 504
			input.aim.pressed = true -- 505
		end -- 505
		if gp.firePressed then -- 505
			input.fire.pressed = true -- 506
		end -- 506
		if gp.flarePressed then -- 506
			input.flare.pressed = true -- 507
		end -- 507
		if gp.pausePressed then -- 507
			input.pause.pressed = true -- 508
		end -- 508
		if gp.retryPressed then -- 508
			input.retry.pressed = true -- 509
		end -- 509
		if gp.artifactPressed then -- 509
			input.artifactTogglePressed = true -- 510
		end -- 510
		if gp.anyActionEdge then -- 510
			input.splashSkipPressed = true -- 511
		end -- 511
		if gp.bottleCanceled then -- 511
			input.bottleCanceled = true -- 513
			input.aim.held = false -- 514
			input.aim.pressed = false -- 515
			input.aim.released = false -- 516
		end -- 516
		input.navUp = gp.navUp -- 518
		input.navDown = gp.navDown -- 519
		input.navLeft = gp.navLeft -- 520
		input.navRight = gp.navRight -- 521
		input.navConfirm = gp.navConfirm -- 522
		input.navBack = gp.navBack -- 523
		input.navPrevTab = gp.navPrevTab -- 524
		input.navNextTab = gp.navNextTab -- 525
		input.reloadDirCol = gp.reloadDirCol -- 526
		input.reloadDirRow = gp.reloadDirRow -- 527
		input.reloadStepEdge = gp.reloadStepEdge -- 528
		input.reloadAutoStep = gp.reloadAutoStep -- 529
		input.reloadConfirm = gp.reloadConfirm -- 530
		input.reloadReset = gp.reloadReset -- 531
		input.talentDelta = gp.talentDelta -- 532
		input.talentConfirm = gp.talentConfirm -- 533
		input.talentToggle = gp.talentToggle -- 534
		input.retryHoldProgress = gp.retryHoldProgress -- 535
	end -- 535
	if acceptTouch then -- 535
		if touch.jumpPressed then -- 535
			input.jump.pressed = true -- 539
		end -- 539
		if touch.interactPressed then -- 539
			input.interact.pressed = true -- 540
		end -- 540
		if touch.firePressed then -- 540
			input.fire.pressed = true -- 541
		end -- 541
		if touch.flarePressed then -- 541
			input.flare.pressed = true -- 542
		end -- 542
		if touch.pausePressed then -- 542
			input.pause.pressed = true -- 543
		end -- 543
		if touch.retryPressed then -- 543
			input.retry.pressed = true -- 544
		end -- 544
		if touch.artifactPressed then -- 544
			input.artifactTogglePressed = true -- 545
		end -- 545
		if touch.mutePressed then -- 545
			input.muteTogglePressed = true -- 546
		end -- 546
		if touch.anyTapBegan then -- 546
			input.splashSkipPressed = true -- 547
		end -- 547
		if touch.zoneTap ~= "" then -- 547
			input.touchZoneTap = touch.zoneTap -- 548
		end -- 548
		if touch.navUp then -- 548
			input.navUp = true -- 549
		end -- 549
		if touch.navDown then -- 549
			input.navDown = true -- 550
		end -- 550
		if touch.navLeft then -- 550
			input.navLeft = true -- 551
		end -- 551
		if touch.navRight then -- 551
			input.navRight = true -- 552
		end -- 552
		if touch.navConfirm then -- 552
			input.navConfirm = true -- 553
		end -- 553
		if touch.navBack then -- 553
			input.navBack = true -- 554
		end -- 554
		if touch.bottleCanceled then -- 554
			input.bottleCanceled = true -- 556
			input.aim.held = false -- 557
			input.aim.pressed = false -- 558
			input.aim.released = false -- 559
		end -- 559
	end -- 559
	if modeLocked and inActivePlay and activeMode == "gamepad" and touch.emergencyPausePressed then -- 559
		input.pause.pressed = true -- 565
	end -- 565
	if modeLocked and inSettingsScreen and activeMode ~= "gamepad" then -- 565
		if gp.dpadUp then -- 565
			input.navUp = true -- 568
		end -- 568
		if gp.dpadDown then -- 568
			input.navDown = true -- 569
		end -- 569
		if gp.dpadLeft then -- 569
			input.navLeft = true -- 570
		end -- 570
		if gp.dpadRight then -- 570
			input.navRight = true -- 571
		end -- 571
		if gp.navConfirm then -- 571
			input.navConfirm = true -- 572
		end -- 572
		if gp.navBack then -- 572
			input.navBack = true -- 573
		end -- 573
	end -- 573
	input.craftConfirm = input.navConfirm -- 576
	input.craftCancel = input.navBack -- 577
	input.frameInteractPressed = input.interact.pressed -- 578
	local allowTouchUiPtr = acceptTouch or modeLocked and inMenuScreen -- 580
	if allowTouchUiPtr and (touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside) then -- 580
		input.uiX = touch.uiX -- 582
		input.uiY = touch.uiY -- 583
		input.uiDx = touch.uiDx -- 584
		input.uiDy = touch.uiDy -- 585
		input.uiInside = touch.uiInside -- 586
		input.uiHeld = touch.uiHeld -- 587
		input.uiPressed = touch.uiPressed -- 588
		input.uiReleased = touch.uiReleased -- 589
		input.uiRightPressed = false -- 590
		if touch.uiHeld or touch.uiPressed then -- 590
			input.mdx = touch.uiDx -- 592
			input.mdy = touch.uiDy -- 593
			input.mx = touch.uiX -- 594
			input.my = touch.uiY -- 595
			input.inside = true -- 596
		elseif touch.hasAim then -- 596
			input.mdx = touch.aimX - input.mx -- 598
			input.mdy = touch.aimY - input.my -- 599
			input.mx = touch.aimX -- 600
			input.my = touch.aimY -- 601
			input.inside = true -- 602
		else -- 602
			input.mdx = 0 -- 604
			input.mdy = 0 -- 605
			input.inside = touch.uiInside -- 606
		end -- 606
		return -- 608
	end -- 608
	if input.inputMode == "gamepad" then -- 608
		if gp.hasAim then -- 608
			input.mdx = gp.aimX - input.mx -- 613
			input.mdy = gp.aimY - input.my -- 614
			input.mx = gp.aimX -- 615
			input.my = gp.aimY -- 616
			input.inside = true -- 617
		else -- 617
			input.mdx = 0 -- 619
			input.mdy = 0 -- 620
			input.inside = false -- 621
		end -- 621
		input.uiX = input.mx -- 623
		input.uiY = input.my -- 624
		input.uiDx = 0 -- 625
		input.uiDy = 0 -- 626
		input.uiInside = false -- 627
		input.uiHeld = false -- 628
		input.uiPressed = false -- 629
		input.uiReleased = false -- 630
		input.uiRightPressed = false -- 631
		return -- 632
	end -- 632
	if touch.hasAim then -- 632
		input.mdx = touch.aimX - input.mx -- 636
		input.mdy = touch.aimY - input.my -- 637
		input.mx = touch.aimX -- 638
		input.my = touch.aimY -- 639
		input.inside = true -- 640
	else -- 640
		input.mdx = 0 -- 642
		input.mdy = 0 -- 643
		input.inside = false -- 644
	end -- 644
	input.uiDx = 0 -- 646
	input.uiDy = 0 -- 647
	input.uiInside = false -- 648
	input.uiHeld = false -- 649
	input.uiPressed = false -- 650
	input.uiReleased = false -- 651
	input.uiRightPressed = false -- 652
end -- 451
____exports.TARGET = { -- 656
	id = "handheld", -- 657
	supportsKbm = false, -- 658
	supportsTouch = true, -- 659
	supportsGamepad = true, -- 660
	supportsPortrait = false, -- 661
	defaultInputMode = "gamepad", -- 662
	supportedModes = {"gamepad", "touch"}, -- 663
	modePrefOrder = HANDHELD_MODE_PREFS, -- 664
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 665
	getPlatformCaps = function(self) -- 670
		local standaloneApk = isStandaloneApk() -- 671
		local cfg = getReleaseConfig() -- 672
		return { -- 673
			kind = "android", -- 674
			target = "handheld", -- 675
			isDesktop = false, -- 676
			isMobile = true, -- 677
			isWeb = false, -- 678
			isStandaloneAndroidApk = standaloneApk, -- 679
			canToggleFullscreen = false, -- 680
			canQuit = standaloneApk, -- 681
			hasBackButton = true, -- 682
			supportsHaptics = type(App.vibrate) == "function", -- 683
			needsAudioUnlock = false, -- 684
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 685
			defaultInputMode = "gamepad", -- 686
			defaultAspectMode = "standard16x9" -- 687
		} -- 687
	end, -- 670
	canToggleFullscreen = function(self) -- 691
		return false -- 692
	end, -- 691
	canQuitApp = function(self) -- 695
		return isStandaloneApk() -- 696
	end, -- 695
	isReleaseMode = function(self) -- 699
		local cfg = getReleaseConfig() -- 700
		return cfg ~= nil and cfg.isRelease == true -- 701
	end, -- 699
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 704
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 705
	end, -- 704
	triggerHaptics = function(self, seconds, enabled) -- 708
		triggerMobileHaptics(seconds, enabled) -- 709
	end, -- 708
	keyTagFor = function(self, action, mode, layout) -- 712
		return keyTagHandheld(action, mode, layout) -- 713
	end, -- 712
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 716
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 717
	end, -- 716
	adaptHintSentence = function(self, text, mode, layout) -- 720
		return adaptHintSentenceHandheld(text, mode, layout) -- 721
	end, -- 720
	controlsGuideRows = function(self, tab) -- 724
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 725
	end, -- 724
	splashSkipHint = function(self, mode, layout) -- 728
		if mode == "touch" then -- 728
			return "轻触跳过" -- 729
		end -- 729
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 730
	end, -- 728
	titleFooterHint = function(self, mode, layout) -- 733
		if mode == "touch" then -- 733
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 735
		end -- 735
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 739
	end, -- 733
	chapterFooterHint = function(self, mode, confirmTag) -- 742
		if mode == "touch" then -- 742
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 743
		end -- 743
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 744
	end, -- 742
	pauseFooterHint = function(self, mode, layout) -- 747
		if mode == "touch" then -- 747
			return "轻触确认   ·   点「继续游戏」续行" -- 748
		end -- 748
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 749
	end, -- 747
	settingsFooterHint = function(self, mode, layout) -- 752
		if mode == "touch" then -- 752
			return "轻触任意条目切换   ·   设置自动保存" -- 753
		end -- 753
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 754
	end, -- 752
	controlsFooterRightHint = function(self, mode) -- 757
		if mode == "touch" then -- 757
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 758
		end -- 758
		return "LB / RB 或左右切换键位图" -- 759
	end, -- 757
	epilogueFooterHint = function(self, mode, layout) -- 762
		if mode == "touch" then -- 762
			return "轻触任一入口继续" -- 763
		end -- 763
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 764
	end, -- 762
	settingsRows = function(self) -- 767
		return HANDHELD_SETTINGS_ROWS -- 768
	end, -- 767
	settingsPauseLabel = function(self, settings) -- 771
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 772
	end, -- 771
	settingsHeaderTitle = function(self) -- 775
		return "操控与声音" -- 776
	end, -- 775
	settingsHeaderSummary = function(self, activeMode, settings) -- 779
		local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 780
		return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 781
	end, -- 779
	settingsValueText = function(self, rowId, settings, activeMode) -- 784
		if rowId == "modeLock" then -- 784
			return modeLockLabelOf(settings.modePref) -- 786
		end -- 786
		if rowId == "modeSelect" then -- 786
			return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 789
		end -- 789
		if rowId == "modePref" then -- 789
			local pref = settings.modePref -- 794
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 795
		end -- 795
		if rowId == "aimAssist" then -- 795
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 799
		end -- 799
		if rowId == "gpLayout" then -- 799
			return layoutLabelOf(settings.gamepadLayout) -- 800
		end -- 800
		if rowId == "crouchMode" then -- 800
			return settings.crouchToggle and "点按切换" or "持续按住" -- 801
		end -- 801
		if rowId == "deadzone" then -- 801
			return deadzoneLabelOf(settings.deadzoneLeft) -- 802
		end -- 802
		if rowId == "touchOpacity" then -- 802
			return opacityLabelOf(settings.touchOpacity) -- 803
		end -- 803
		if rowId == "touchScale" then -- 803
			return scaleLabelOf(settings.touchScale) -- 804
		end -- 804
		if rowId == "haptics" then -- 804
			return settings.haptics and "开" or "关" -- 805
		end -- 805
		if rowId == "aspectMode" then -- 805
			return aspectModeLabelOf(settings.aspectMode) -- 806
		end -- 806
		if rowId == "assistHints" then -- 806
			return settings.assistHints and "开" or "关" -- 807
		end -- 807
		return volumeSettingText(rowId, settings) -- 808
	end, -- 784
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 811
		if rowId == "back" then -- 811
			return "back" -- 817
		end -- 817
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 818
		local wrap = math.abs(delta) >= 2 -- 819
		if rowId == "modeLock" then -- 819
			input:toggleModeLock() -- 821
			return "control" -- 822
		end -- 822
		if rowId == "modeSelect" then -- 822
			input:cycleLockedMode(step) -- 825
			return "control" -- 826
		end -- 826
		if rowId == "modePref" then -- 826
			input:cycleModePref(step) -- 829
			return "control" -- 830
		end -- 830
		if rowId == "aimAssist" then -- 830
			settings.aimAssist = not settings.aimAssist -- 833
			saveControlSettings(settings) -- 834
			return "control" -- 835
		end -- 835
		if rowId == "gpLayout" then -- 835
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 838
			input.gamepadLayout = settings.gamepadLayout -- 839
			saveControlSettings(settings) -- 840
			return "control" -- 841
		end -- 841
		if rowId == "crouchMode" then -- 841
			settings.crouchToggle = not settings.crouchToggle -- 844
			saveControlSettings(settings) -- 845
			return "control" -- 846
		end -- 846
		if rowId == "deadzone" then -- 846
			settings.deadzoneLeft = nextStepValue(settings.deadzoneLeft, DEADZONE_STEPS, step) -- 849
			settings.deadzoneRight = math.max( -- 850
				0.08, -- 850
				math.floor((settings.deadzoneLeft - 0.04) * 100 + 0.5) / 100 -- 850
			) -- 850
			saveControlSettings(settings) -- 851
			return "control" -- 852
		end -- 852
		if rowId == "touchOpacity" then -- 852
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 855
			saveControlSettings(settings) -- 856
			return "control" -- 857
		end -- 857
		if rowId == "touchScale" then -- 857
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 860
			saveControlSettings(settings) -- 861
			return "control" -- 862
		end -- 862
		if rowId == "haptics" then -- 862
			settings.haptics = not settings.haptics -- 865
			saveControlSettings(settings) -- 866
			if settings.haptics then -- 866
				input:vibrate(0.018) -- 868
			end -- 868
			return "control" -- 870
		end -- 870
		if rowId == "aspectMode" then -- 870
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 873
			settings.aspectModeExplicit = true -- 874
			saveControlSettings(settings) -- 875
			return "viewport" -- 876
		end -- 876
		if rowId == "assistHints" then -- 876
			settings.assistHints = not settings.assistHints -- 879
			saveControlSettings(settings) -- 880
			return "assist" -- 881
		end -- 881
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 881
			return "audio" -- 883
		end -- 883
		return "none" -- 884
	end, -- 811
	createDriver = function(self, settings) -- 887
		return __TS__New(HandheldInputDriver, settings) -- 888
	end -- 887
} -- 887
return ____exports -- 887