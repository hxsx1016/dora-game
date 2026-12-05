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
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 20
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 21
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 22
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf -- 23
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 24
local layoutLabelOf = ____controls_config.layoutLabelOf -- 25
local modeLockLabelOf = ____controls_config.modeLockLabelOf -- 26
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf -- 27
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 28
local nextStepValue = ____controls_config.nextStepValue -- 29
local opacityLabelOf = ____controls_config.opacityLabelOf -- 30
local saveControlSettings = ____controls_config.saveControlSettings -- 31
local scaleLabelOf = ____controls_config.scaleLabelOf -- 32
local volumeSettingText = ____controls_config.volumeSettingText -- 33
local ____target_types = require("Script.watch.target_types") -- 36
local getReleaseConfig = ____target_types.getReleaseConfig -- 51
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"} -- 54
local HANDHELD_SETTINGS_ROWS = { -- 56
	{id = "modeLock", title = "锁定操作模式"}, -- 57
	{id = "modeSelect", title = "操作模式"}, -- 58
	{id = "aimAssist", title = "瞄准磁吸"}, -- 59
	{id = "gpLayout", title = "手柄确认键"}, -- 60
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 61
	{id = "touchOpacity", title = "触控按键透度"}, -- 62
	{id = "touchScale", title = "触控按键大小"}, -- 63
	{id = "haptics", title = "触觉震动反馈"}, -- 64
	{id = "masterVol", title = "主音量"}, -- 65
	{id = "bgmVol", title = "音乐音量"}, -- 66
	{id = "sfxVol", title = "音效与环境"}, -- 67
	{id = "voiceVol", title = "人声音量"}, -- 68
	{id = "aspectMode", title = "画面比例"}, -- 69
	{id = "assistHints", title = "游戏辅助"}, -- 70
	{id = "back", title = "返回暂歇菜单"} -- 71
} -- 71
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = { -- 74
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 77
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 78
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 79
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 80
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 81
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 82
}, childRows = { -- 82
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 85
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 86
	{"A 键", "跳跃攀上石阶与矮台"}, -- 87
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 88
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 89
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 90
}} -- 90
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = { -- 94
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 97
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 98
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 99
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 100
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 101
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 102
}, childRows = { -- 102
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 105
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 106
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 107
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 108
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 109
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"} -- 110
}} -- 110
local function isStandaloneApk() -- 114
	local cfg = getReleaseConfig() -- 115
	return cfg ~= nil and cfg.platform == "Android" -- 116
end -- 114
local function keyTagHandheld(action, mode, layout) -- 119
	if mode == "touch" then -- 119
		if action == "interact" then -- 119
			return "点按" -- 121
		end -- 121
		if action == "jump" then -- 121
			return "跳/滚" -- 122
		end -- 122
		if action == "crouch" then -- 122
			return "蹲伏" -- 123
		end -- 123
		if action == "cover" then -- 123
			return "掩体" -- 124
		end -- 124
		if action == "fire" then -- 124
			return "开火" -- 125
		end -- 125
		if action == "aim" then -- 125
			return "拖投瓶" -- 126
		end -- 126
		if action == "pause" then -- 126
			return "暂歇" -- 127
		end -- 127
		if action == "retry" then -- 127
			return "重试" -- 128
		end -- 128
		if action == "confirm" then -- 128
			return "点选" -- 129
		end -- 129
		if action == "back" then -- 129
			return "返回" -- 130
		end -- 130
		return "穿梭" -- 131
	end -- 131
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
end -- 119
local function adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 148
	if mode == "touch" then -- 148
		if rawKeyTag == "E" then -- 148
			return "轻触" -- 150
		end -- 150
		if rawKeyTag == "按住 E" then -- 150
			return "长按交互" -- 151
		end -- 151
		if rawKeyTag == "松开再按住 E" then -- 151
			return "松开再长按" -- 152
		end -- 152
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 152
			return "点推车+摇杆" -- 153
		end -- 153
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 153
			return "开火" -- 154
		end -- 154
		if rawKeyTag == "按住 F" then -- 154
			return "拖投瓶" -- 155
		end -- 155
		if rawKeyTag == "松开 F" then -- 155
			return "松手投" -- 156
		end -- 156
		if rawKeyTag == "按住 Ctrl" then -- 156
			return "点蹲伏" -- 157
		end -- 157
		if rawKeyTag == "按住 Shift" then -- 157
			return "点掩体" -- 158
		end -- 158
		if rawKeyTag == "连线" then -- 158
			return "一笔划连" -- 159
		end -- 159
		return rawKeyTag -- 160
	end -- 160
	if rawKeyTag == "E" then -- 160
		return "Y" -- 162
	end -- 162
	if rawKeyTag == "按住 E" then -- 162
		return "按住 Y" -- 163
	end -- 163
	if rawKeyTag == "松开再按住 E" then -- 163
		return "松开再按 Y" -- 164
	end -- 164
	if rawKeyTag == "按住 E + D" then -- 164
		return "按住 Y + 右" -- 165
	end -- 165
	if rawKeyTag == "E 握柄 + D" then -- 165
		return "Y 握柄 + 右" -- 166
	end -- 166
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 166
		return "RT / X" -- 167
	end -- 167
	if rawKeyTag == "按住 F" then -- 167
		return "按住 RT" -- 168
	end -- 168
	if rawKeyTag == "松开 F" then -- 168
		return "松开 RT" -- 169
	end -- 169
	if rawKeyTag == "按住 Ctrl" then -- 169
		return "按住 B" -- 170
	end -- 170
	if rawKeyTag == "按住 Shift" then -- 170
		return "按住 LT" -- 171
	end -- 171
	if rawKeyTag == "连线" then -- 171
		return "摇杆/触屏连线" -- 172
	end -- 172
	if rawKeyTag == "→" then -- 172
		return "右推摇杆" -- 173
	end -- 173
	return rawKeyTag -- 174
end -- 148
local function adaptHintSentenceHandheld(text, mode, layout) -- 177
	if text == "" then -- 177
		return text -- 178
	end -- 178
	if mode == "touch" then -- 178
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
																																																															__TS__StringSplit(text, "按住 [E]+[D]"), -- 180
																																																															"点按推/拉车并推摇杆" -- 181
																																																														), -- 181
																																																														"[E]+[D]" -- 182
																																																													), -- 182
																																																													"推/拉车并推摇杆" -- 182
																																																												), -- 182
																																																												"速按 [CTRL]" -- 183
																																																											), -- 183
																																																											"点按「蹲伏」" -- 183
																																																										), -- 183
																																																										"按住 [CTRL]" -- 184
																																																									), -- 184
																																																									"点按「蹲伏」" -- 184
																																																								), -- 184
																																																								"按 [CTRL]" -- 185
																																																							), -- 185
																																																							"点按「蹲伏」" -- 185
																																																						), -- 185
																																																						"[CTRL]" -- 186
																																																					), -- 186
																																																					"「蹲伏」" -- 186
																																																				), -- 186
																																																				"按住 [SHIFT]" -- 187
																																																			), -- 187
																																																			"点按「轻步/掩体」" -- 187
																																																		), -- 187
																																																		"[SHIFT]" -- 188
																																																	), -- 188
																																																	"「轻步/掩体」" -- 188
																																																), -- 188
																																																"按住 [F]" -- 189
																																															), -- 189
																																															"按住「投瓶」拖拽" -- 189
																																														), -- 189
																																														"[F]" -- 190
																																													), -- 190
																																													"「投瓶」" -- 190
																																												), -- 190
																																												"按住 E" -- 191
																																											), -- 191
																																											"长按「交互」" -- 191
																																										), -- 191
																																										"按 [E]" -- 192
																																									), -- 192
																																									"点按「交互」" -- 192
																																								), -- 192
																																								"[E]" -- 193
																																							), -- 193
																																							"「交互」" -- 193
																																						), -- 193
																																						"方向键" -- 194
																																					), -- 194
																																					"左下摇杆" -- 194
																																				), -- 194
																																				"按 [ESC]" -- 195
																																			), -- 195
																																			"轻触右上「暂歇」" -- 195
																																		), -- 195
																																		"[ESC]" -- 196
																																	), -- 196
																																	"右上「暂歇」" -- 196
																																), -- 196
																																"按 [SPACE]" -- 197
																															), -- 197
																															"点按「翻滚/跳跃」" -- 197
																														), -- 197
																														"[SPACE]" -- 198
																													), -- 198
																													"「翻滚/跳跃」" -- 198
																												), -- 198
																												"按 [R]" -- 199
																											), -- 199
																											"在暂歇菜单重试" -- 199
																										), -- 199
																										"[A/D]" -- 200
																									), -- 200
																									"左下摇杆" -- 200
																								), -- 200
																								"[W/S]" -- 201
																							), -- 201
																							"摇杆上下" -- 201
																						), -- 201
																						"[W]" -- 202
																					), -- 202
																					"摇杆向上" -- 202
																				), -- 202
																				"[S]" -- 203
																			), -- 203
																			"摇杆向下" -- 203
																		), -- 203
																		"鼠标瞄准，左键发射火铳" -- 204
																	), -- 204
																	"点屏或拖「开火」发射火铳" -- 204
																), -- 204
																"左键先手击倒" -- 205
															), -- 205
															"点屏或「开火」先手击倒" -- 205
														), -- 205
														"左键发射火铳" -- 206
													), -- 206
													"点屏或「开火」发射火铳" -- 206
												), -- 206
												"左键发铳" -- 207
											), -- 207
											"点屏或「开火」发铳" -- 207
										), -- 207
										"左键" -- 208
									), -- 208
									"点屏或「开火」" -- 208
								), -- 208
								"鼠标" -- 209
							), -- 209
							"触屏" -- 209
						), -- 209
						"按 E 再次启程" -- 210
					), -- 210
					"轻触屏幕再次启程" -- 210
				), -- 210
				"Esc 暂歇" -- 211
			), -- 211
			"轻触右上暂歇" -- 211
		) -- 211
	end -- 211
	local backBtn = layout == "nintendo" and "A" or "B" -- 213
	return table.concat( -- 214
		__TS__StringSplit( -- 214
			table.concat( -- 214
				__TS__StringSplit( -- 214
					table.concat( -- 214
						__TS__StringSplit( -- 214
							table.concat( -- 214
								__TS__StringSplit( -- 214
									table.concat( -- 214
										__TS__StringSplit( -- 214
											table.concat( -- 214
												__TS__StringSplit( -- 214
													table.concat( -- 214
														__TS__StringSplit( -- 214
															table.concat( -- 214
																__TS__StringSplit( -- 214
																	table.concat( -- 214
																		__TS__StringSplit( -- 214
																			table.concat( -- 214
																				__TS__StringSplit( -- 214
																					table.concat( -- 214
																						__TS__StringSplit( -- 214
																							table.concat( -- 214
																								__TS__StringSplit( -- 214
																									table.concat( -- 214
																										__TS__StringSplit( -- 214
																											table.concat( -- 214
																												__TS__StringSplit( -- 214
																													table.concat( -- 214
																														__TS__StringSplit( -- 214
																															table.concat( -- 214
																																__TS__StringSplit( -- 214
																																	table.concat( -- 214
																																		__TS__StringSplit( -- 214
																																			table.concat( -- 214
																																				__TS__StringSplit( -- 214
																																					table.concat( -- 214
																																						__TS__StringSplit( -- 214
																																							table.concat( -- 214
																																								__TS__StringSplit( -- 214
																																									table.concat( -- 214
																																										__TS__StringSplit(text, "[SHIFT]"), -- 214
																																										"[LT/LB]" -- 215
																																									), -- 215
																																									"[CTRL]" -- 216
																																								), -- 216
																																								"[B]" -- 216
																																							), -- 216
																																							"[E]+[D]" -- 217
																																						), -- 217
																																						"[Y]+右推" -- 217
																																					), -- 217
																																					"[E]" -- 218
																																				), -- 218
																																				"[Y]" -- 218
																																			), -- 218
																																			"[F]" -- 219
																																		), -- 219
																																		"[RT/X]" -- 219
																																	), -- 219
																																	"[SPACE]" -- 220
																																), -- 220
																																"[A]" -- 220
																															), -- 220
																															"[W/S]" -- 221
																														), -- 221
																														"左摇杆上下" -- 221
																													), -- 221
																													"[A/D]" -- 222
																												), -- 222
																												"左摇杆左右" -- 222
																											), -- 222
																											"[W]" -- 223
																										), -- 223
																										"左摇杆向上" -- 223
																									), -- 223
																									"[S]" -- 224
																								), -- 224
																								"左摇杆向下" -- 224
																							), -- 224
																							"[ESC]" -- 225
																						), -- 225
																						"[START]" -- 225
																					), -- 225
																					"[R]" -- 226
																				), -- 226
																				"长按 [BACK]" -- 226
																			), -- 226
																			"鼠标瞄准，左键发射火铳" -- 227
																		), -- 227
																		"右摇杆瞄准，按 [RT/X] 发射火铳" -- 227
																	), -- 227
																	"左键先手击倒" -- 228
																), -- 228
																"按 [RT/X] 先手击倒" -- 228
															), -- 228
															"左键发射火铳" -- 229
														), -- 229
														"按 [RT/X] 发射火铳" -- 229
													), -- 229
													"左键发铳" -- 230
												), -- 230
												"按 [RT/X] 发铳" -- 230
											), -- 230
											"按 E 再次启程" -- 231
										), -- 231
										"按 Y 再次启程" -- 231
									), -- 231
									"按住 E" -- 232
								), -- 232
								"按住 Y" -- 232
							), -- 232
							"方向键" -- 233
						), -- 233
						"左摇杆" -- 233
					), -- 233
					"Esc 暂歇" -- 234
				), -- 234
				"START 暂歇" -- 234
			), -- 234
			"返回" -- 235
		), -- 235
		("按 " .. backBtn) .. " 返回" or "," -- 235
	) -- 235
end -- 177
local HandheldInputDriver = __TS__Class() -- 238
HandheldInputDriver.name = "HandheldInputDriver" -- 238
function HandheldInputDriver.prototype.____constructor(self, settings) -- 247
	self.defaultMode = "gamepad" -- 239
	self.lastEnemyTargets = {} -- 245
	self.settings = settings -- 248
	if settings.modePref == "kbm" then -- 248
		settings.modePref = "auto" -- 250
	end -- 250
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false}) -- 252
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 256
end -- 247
function HandheldInputDriver.prototype.attach(self, parent, _hooks) -- 259
	self.touchRouter:attach(parent) -- 260
	self.gamepadRouter:attach(parent) -- 261
	if self.touchControls == nil then -- 261
		self.touchControls = __TS__New(TouchControls, parent) -- 263
	end -- 263
end -- 259
function HandheldInputDriver.prototype.syncFrame(self, ctx) -- 267
	local vp = ctx.viewport -- 268
	local p = ctx.play -- 269
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 270
	local gameplayActive = isPlayMode -- 271
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 272
	if not ____temp_2 then -- 272
		local ____opt_0 = p.tutorialGuide -- 272
		____temp_2 = (____opt_0 and ____opt_0.completed) == true -- 272
	end -- 272
	local modal = ____temp_2 -- 272
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 275
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 276
	local talentOfferCount = #ctx.storyTalentBoxes -- 277
	local ____temp_3 -- 278
	if isPlayMode and p ~= nil then -- 278
		____temp_3 = isCutsceneBlockingPlay(p) -- 278
	else -- 278
		____temp_3 = false -- 278
	end -- 278
	local cutsceneBlocking = ____temp_3 -- 278
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 279
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 280
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 281
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 283
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 285
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 288
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 291
	self.lastSyncCtx = ctx -- 295
	self.lastEnemyTargets = enemyTargets -- 296
	self:syncTouchOverlay(ctx) -- 297
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 299
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 300
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 301
	local gpCtx = { -- 303
		stageW = vp.stageW, -- 304
		stageH = vp.stageH, -- 305
		uiScale = vp.uiScale, -- 306
		modal = modal, -- 307
		gameplayActive = gameplayActive, -- 308
		reloadActive = reloadActive, -- 309
		craftActive = craftActive, -- 310
		talentOfferCount = talentOfferCount, -- 311
		childMode = p ~= nil and p.childMode, -- 312
		allowDepth = allowDepth, -- 313
		canShoot = canShoot, -- 314
		canBottleAim = canBottleAim, -- 315
		playerRolling = p ~= nil and p.player.rollT > 0, -- 316
		inLowArch = inLowArch, -- 317
		inTowerEnd = inTowerEnd, -- 318
		playerFacing = p ~= nil and p.player.facing or 1, -- 319
		playerScreenX = playerScreenX, -- 320
		playerScreenY = playerScreenY, -- 321
		enemyTargets = enemyTargets -- 322
	} -- 322
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 324
end -- 267
function HandheldInputDriver.prototype.renderOverlay(self) -- 327
	local ____opt_8 = self.touchControls -- 327
	if ____opt_8 ~= nil then -- 327
		____opt_8:render(self.touchRouter) -- 328
	end -- 328
end -- 327
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 331
	self.touchRouter:releaseAll(keepTouchToggles) -- 332
	self.gamepadRouter:clearTransient() -- 333
end -- 331
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 336
	self.touchRouter:vibrate(seconds) -- 337
end -- 336
function HandheldInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 340
	if self.touchControls == nil then -- 340
		return -- 342
	end -- 342
	local pref = self.settings.modePref -- 344
	local activeMode = modeOverride or ctx.input.inputMode -- 345
	local modeLocked = pref ~= "auto" -- 346
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 347
	local ____temp_11 -- 348
	if pref == "touch" then -- 348
		____temp_11 = true -- 349
	else -- 349
		local ____temp_10 -- 350
		if pref == "gamepad" then -- 350
			____temp_10 = false -- 350
		else -- 350
			____temp_10 = activeMode == "touch" -- 350
		end -- 350
		____temp_11 = ____temp_10 -- 350
	end -- 350
	local overlayActive = ____temp_11 -- 348
	self.touchControls:syncContext({ -- 351
		viewport = ctx.viewport, -- 352
		mode = ctx.mode, -- 353
		screen = ctx.screen, -- 354
		play = ctx.play, -- 355
		run = ctx.run, -- 356
		cam = ctx.cam, -- 357
		router = self.touchRouter, -- 358
		overlayActive = overlayActive, -- 359
		activeInputMode = activeMode, -- 360
		modeLocked = modeLocked, -- 361
		inMenuScreen = inMenuScreen, -- 362
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 363
		allowMouseOnOverlay = false, -- 364
		showWebTopPills = false, -- 365
		canToggleFullscreen = false, -- 366
		assistHintsEnabled = ctx.assistHintsEnabled, -- 367
		isMuted = ctx.isMuted, -- 368
		isFullscreen = false, -- 369
		storyTalentBoxes = ctx.storyTalentBoxes, -- 370
		escortDeathBoxes = ctx.escortDeathBoxes, -- 371
		ledgerOpen = ctx.ledgerOpen, -- 372
		ledgerBox = ctx.ledgerBox, -- 373
		talentToggleBox = ctx.talentToggleBox, -- 374
		hudPauseBox = ctx.hudPauseBox, -- 375
		reloadWheelLayout = ctx.reloadWheelLayout, -- 376
		craftSelectedIdx = ctx.craftSelectedIdx, -- 377
		enemyTargets = self.lastEnemyTargets, -- 378
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 379
	}) -- 379
end -- 340
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 383
	if mode ~= "touch" then -- 383
		self.touchRouter:releaseAll(false) -- 385
	end -- 385
	if mode ~= "gamepad" then -- 385
		self.gamepadRouter:clearTransient() -- 388
	end -- 388
	if self.lastSyncCtx ~= nil then -- 388
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 391
	end -- 391
end -- 383
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 395
	if self.settings.modePref == "touch" then -- 395
		return true -- 396
	end -- 396
	if self.settings.modePref == "gamepad" then -- 396
		return false -- 397
	end -- 397
	return input.inputMode == "touch" -- 398
end -- 395
function HandheldInputDriver.prototype.getTouchRouter(self) -- 401
	return self.touchRouter -- 402
end -- 401
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 405
	return self.gamepadRouter -- 406
end -- 405
function HandheldInputDriver.prototype.getTouchControls(self) -- 409
	return self.touchControls -- 410
end -- 409
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 413
	self.touchRouter:injectTouch( -- 414
		phase, -- 414
		id, -- 414
		x, -- 414
		y, -- 414
		fromMouse == true -- 414
	) -- 414
end -- 413
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 417
	self.gamepadRouter:setSimulatedState(state) -- 418
end -- 417
function HandheldInputDriver.prototype.pollInto(self, input) -- 421
	input.gamepadLayout = self.settings.gamepadLayout -- 422
	local touch = self.touchRouter:consumeSnapshot() -- 423
	local gp = self.gamepadRouter:consumeSnapshot() -- 424
	if gp.hadGamepadInput or touch.hadRealTouch then -- 424
		input.userInteracted = true -- 427
	end -- 427
	local pref = self.settings.modePref -- 431
	if pref == "gamepad" or pref == "touch" then -- 431
		input:setInputMode(pref) -- 433
	elseif gp.hadGamepadInput then -- 433
		input:setInputMode("gamepad") -- 435
	elseif touch.hadGameplayTouch then -- 435
		input:setInputMode("touch") -- 437
	elseif input.inputMode == "kbm" then -- 437
		input:setInputMode("gamepad") -- 439
	end -- 439
	local activeMode = input.inputMode -- 442
	local modeLocked = pref ~= "auto" -- 443
	local syncCtx = self.lastSyncCtx -- 444
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 445
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 446
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 447
	local acceptGp = not modeLocked or activeMode == "gamepad" -- 450
	local acceptTouch = not modeLocked or activeMode == "touch" -- 451
	input.moveX = acceptGp and gp.moveX ~= 0 and gp.moveX or (acceptTouch and touch.moveX or 0) -- 453
	input.moveY = acceptGp and gp.moveY ~= 0 and gp.moveY or (acceptTouch and touch.moveY or 0) -- 454
	input:applyKeyHeld( -- 455
		acceptGp and gp.jumpHeld or acceptTouch and touch.jumpHeld, -- 456
		acceptGp and gp.crouchHeld or acceptTouch and touch.crouchHeld, -- 457
		acceptGp and gp.coverHeld or acceptTouch and touch.coverHeld, -- 458
		acceptGp and gp.interactHeld or acceptTouch and touch.interactHeld, -- 459
		acceptGp and gp.aimHeld or acceptTouch and touch.aimHeld, -- 460
		acceptGp and gp.fireHeld or acceptTouch and touch.fireHeld, -- 461
		acceptGp and gp.flareHeld, -- 462
		false, -- 463
		false, -- 464
		false, -- 465
		false -- 466
	) -- 466
	input:resetFrameSignals() -- 469
	if acceptGp then -- 469
		if gp.jumpPressed then -- 469
			input.jump.pressed = true -- 472
		end -- 472
		if gp.crouchPressed then -- 472
			input.crouch.pressed = true -- 473
		end -- 473
		if gp.interactPressed then -- 473
			input.interact.pressed = true -- 474
		end -- 474
		if gp.aimPressed then -- 474
			input.aim.pressed = true -- 475
		end -- 475
		if gp.firePressed then -- 475
			input.fire.pressed = true -- 476
		end -- 476
		if gp.flarePressed then -- 476
			input.flare.pressed = true -- 477
		end -- 477
		if gp.pausePressed then -- 477
			input.pause.pressed = true -- 478
		end -- 478
		if gp.retryPressed then -- 478
			input.retry.pressed = true -- 479
		end -- 479
		if gp.artifactPressed then -- 479
			input.artifactTogglePressed = true -- 480
		end -- 480
		if gp.anyButtonPressed then -- 480
			input.splashSkipPressed = true -- 481
		end -- 481
		if gp.bottleCanceled then -- 481
			input.bottleCanceled = true -- 483
			input.aim.held = false -- 484
			input.aim.pressed = false -- 485
			input.aim.released = false -- 486
		end -- 486
		input.navUp = gp.navUp -- 488
		input.navDown = gp.navDown -- 489
		input.navLeft = gp.navLeft -- 490
		input.navRight = gp.navRight -- 491
		input.navConfirm = gp.navConfirm -- 492
		input.navBack = gp.navBack -- 493
		input.navPrevTab = gp.navPrevTab -- 494
		input.navNextTab = gp.navNextTab -- 495
		input.reloadDirCol = gp.reloadDirCol -- 496
		input.reloadDirRow = gp.reloadDirRow -- 497
		input.reloadStepEdge = gp.reloadStepEdge -- 498
		input.reloadAutoStep = gp.reloadAutoStep -- 499
		input.reloadConfirm = gp.reloadConfirm -- 500
		input.reloadReset = gp.reloadReset -- 501
		input.talentDelta = gp.talentDelta -- 502
		input.talentConfirm = gp.talentConfirm -- 503
		input.retryHoldProgress = gp.retryHoldProgress -- 504
	end -- 504
	if acceptTouch then -- 504
		if touch.jumpPressed then -- 504
			input.jump.pressed = true -- 508
		end -- 508
		if touch.interactPressed then -- 508
			input.interact.pressed = true -- 509
		end -- 509
		if touch.firePressed then -- 509
			input.fire.pressed = true -- 510
		end -- 510
		if touch.flarePressed then -- 510
			input.flare.pressed = true -- 511
		end -- 511
		if touch.pausePressed then -- 511
			input.pause.pressed = true -- 512
		end -- 512
		if touch.retryPressed then -- 512
			input.retry.pressed = true -- 513
		end -- 513
		if touch.artifactPressed then -- 513
			input.artifactTogglePressed = true -- 514
		end -- 514
		if touch.mutePressed then -- 514
			input.muteTogglePressed = true -- 515
		end -- 515
		if touch.anyTapBegan then -- 515
			input.splashSkipPressed = true -- 516
		end -- 516
		if touch.zoneTap ~= "" then -- 516
			input.touchZoneTap = touch.zoneTap -- 517
		end -- 517
		if touch.navUp then -- 517
			input.navUp = true -- 518
		end -- 518
		if touch.navDown then -- 518
			input.navDown = true -- 519
		end -- 519
		if touch.navLeft then -- 519
			input.navLeft = true -- 520
		end -- 520
		if touch.navRight then -- 520
			input.navRight = true -- 521
		end -- 521
		if touch.navConfirm then -- 521
			input.navConfirm = true -- 522
		end -- 522
		if touch.navBack then -- 522
			input.navBack = true -- 523
		end -- 523
		if touch.bottleCanceled then -- 523
			input.bottleCanceled = true -- 525
			input.aim.held = false -- 526
			input.aim.pressed = false -- 527
			input.aim.released = false -- 528
		end -- 528
	end -- 528
	if modeLocked and inActivePlay and activeMode == "gamepad" and touch.emergencyPausePressed then -- 528
		input.pause.pressed = true -- 534
	end -- 534
	if modeLocked and inSettingsScreen and activeMode ~= "gamepad" then -- 534
		if gp.dpadUp then -- 534
			input.navUp = true -- 537
		end -- 537
		if gp.dpadDown then -- 537
			input.navDown = true -- 538
		end -- 538
		if gp.dpadLeft then -- 538
			input.navLeft = true -- 539
		end -- 539
		if gp.dpadRight then -- 539
			input.navRight = true -- 540
		end -- 540
		if gp.navConfirm then -- 540
			input.navConfirm = true -- 541
		end -- 541
		if gp.navBack then -- 541
			input.navBack = true -- 542
		end -- 542
	end -- 542
	input.craftConfirm = input.navConfirm -- 545
	input.craftCancel = input.navBack -- 546
	input.frameInteractPressed = input.interact.pressed -- 547
	local allowTouchUiPtr = acceptTouch or modeLocked and inMenuScreen -- 549
	if allowTouchUiPtr and (touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside) then -- 549
		input.uiX = touch.uiX -- 551
		input.uiY = touch.uiY -- 552
		input.uiDx = touch.uiDx -- 553
		input.uiDy = touch.uiDy -- 554
		input.uiInside = touch.uiInside -- 555
		input.uiHeld = touch.uiHeld -- 556
		input.uiPressed = touch.uiPressed -- 557
		input.uiReleased = touch.uiReleased -- 558
		input.uiRightPressed = false -- 559
		if touch.uiHeld or touch.uiPressed then -- 559
			input.mdx = touch.uiDx -- 561
			input.mdy = touch.uiDy -- 562
			input.mx = touch.uiX -- 563
			input.my = touch.uiY -- 564
			input.inside = true -- 565
		elseif touch.hasAim then -- 565
			input.mdx = touch.aimX - input.mx -- 567
			input.mdy = touch.aimY - input.my -- 568
			input.mx = touch.aimX -- 569
			input.my = touch.aimY -- 570
			input.inside = true -- 571
		else -- 571
			input.mdx = 0 -- 573
			input.mdy = 0 -- 574
			input.inside = touch.uiInside -- 575
		end -- 575
		return -- 577
	end -- 577
	if input.inputMode == "gamepad" then -- 577
		if gp.hasAim then -- 577
			input.mdx = gp.aimX - input.mx -- 582
			input.mdy = gp.aimY - input.my -- 583
			input.mx = gp.aimX -- 584
			input.my = gp.aimY -- 585
			input.inside = true -- 586
		else -- 586
			input.mdx = 0 -- 588
			input.mdy = 0 -- 589
			input.inside = false -- 590
		end -- 590
		input.uiX = input.mx -- 592
		input.uiY = input.my -- 593
		input.uiDx = 0 -- 594
		input.uiDy = 0 -- 595
		input.uiInside = false -- 596
		input.uiHeld = false -- 597
		input.uiPressed = false -- 598
		input.uiReleased = false -- 599
		input.uiRightPressed = false -- 600
		return -- 601
	end -- 601
	if touch.hasAim then -- 601
		input.mdx = touch.aimX - input.mx -- 605
		input.mdy = touch.aimY - input.my -- 606
		input.mx = touch.aimX -- 607
		input.my = touch.aimY -- 608
		input.inside = true -- 609
	else -- 609
		input.mdx = 0 -- 611
		input.mdy = 0 -- 612
		input.inside = false -- 613
	end -- 613
	input.uiDx = 0 -- 615
	input.uiDy = 0 -- 616
	input.uiInside = false -- 617
	input.uiHeld = false -- 618
	input.uiPressed = false -- 619
	input.uiReleased = false -- 620
	input.uiRightPressed = false -- 621
end -- 421
____exports.TARGET = { -- 625
	id = "handheld", -- 626
	supportsKbm = false, -- 627
	supportsTouch = true, -- 628
	supportsGamepad = true, -- 629
	supportsPortrait = false, -- 630
	defaultInputMode = "gamepad", -- 631
	supportedModes = {"gamepad", "touch"}, -- 632
	modePrefOrder = HANDHELD_MODE_PREFS, -- 633
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 634
	getPlatformCaps = function(self) -- 639
		local standaloneApk = isStandaloneApk() -- 640
		local cfg = getReleaseConfig() -- 641
		return { -- 642
			kind = "android", -- 643
			target = "handheld", -- 644
			isDesktop = false, -- 645
			isMobile = true, -- 646
			isWeb = false, -- 647
			isStandaloneAndroidApk = standaloneApk, -- 648
			canToggleFullscreen = false, -- 649
			canQuit = standaloneApk, -- 650
			hasBackButton = true, -- 651
			supportsHaptics = type(App.vibrate) == "function", -- 652
			needsAudioUnlock = false, -- 653
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 654
			defaultInputMode = "gamepad", -- 655
			defaultAspectMode = "standard16x9" -- 656
		} -- 656
	end, -- 639
	canToggleFullscreen = function(self) -- 660
		return false -- 661
	end, -- 660
	canQuitApp = function(self) -- 664
		return isStandaloneApk() -- 665
	end, -- 664
	isReleaseMode = function(self) -- 668
		local cfg = getReleaseConfig() -- 669
		return cfg ~= nil and cfg.isRelease == true -- 670
	end, -- 668
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 673
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 674
	end, -- 673
	triggerHaptics = function(self, seconds, enabled) -- 677
		triggerMobileHaptics(seconds, enabled) -- 678
	end, -- 677
	keyTagFor = function(self, action, mode, layout) -- 681
		return keyTagHandheld(action, mode, layout) -- 682
	end, -- 681
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 685
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 686
	end, -- 685
	adaptHintSentence = function(self, text, mode, layout) -- 689
		return adaptHintSentenceHandheld(text, mode, layout) -- 690
	end, -- 689
	controlsGuideRows = function(self, tab) -- 693
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 694
	end, -- 693
	splashSkipHint = function(self, mode, layout) -- 697
		if mode == "touch" then -- 697
			return "轻触跳过" -- 698
		end -- 698
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 699
	end, -- 697
	titleFooterHint = function(self, mode, layout) -- 702
		if mode == "touch" then -- 702
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 704
		end -- 704
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 708
	end, -- 702
	chapterFooterHint = function(self, mode, confirmTag) -- 711
		if mode == "touch" then -- 711
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 712
		end -- 712
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 713
	end, -- 711
	pauseFooterHint = function(self, mode, layout) -- 716
		if mode == "touch" then -- 716
			return "轻触确认   ·   点「继续游戏」续行" -- 717
		end -- 717
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 718
	end, -- 716
	settingsFooterHint = function(self, mode, layout) -- 721
		if mode == "touch" then -- 721
			return "轻触任意条目切换   ·   设置自动保存" -- 722
		end -- 722
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 723
	end, -- 721
	controlsFooterRightHint = function(self, mode) -- 726
		if mode == "touch" then -- 726
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 727
		end -- 727
		return "LB / RB 或左右切换键位图" -- 728
	end, -- 726
	epilogueFooterHint = function(self, mode, layout) -- 731
		if mode == "touch" then -- 731
			return "轻触任一入口继续" -- 732
		end -- 732
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 733
	end, -- 731
	settingsRows = function(self) -- 736
		return HANDHELD_SETTINGS_ROWS -- 737
	end, -- 736
	settingsPauseLabel = function(self, settings) -- 740
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 741
	end, -- 740
	settingsHeaderTitle = function(self) -- 744
		return "操控与声音" -- 745
	end, -- 744
	settingsHeaderSummary = function(self, activeMode, settings) -- 748
		local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 749
		return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 750
	end, -- 748
	settingsValueText = function(self, rowId, settings, activeMode) -- 753
		if rowId == "modeLock" then -- 753
			return modeLockLabelOf(settings.modePref) -- 755
		end -- 755
		if rowId == "modeSelect" then -- 755
			return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 758
		end -- 758
		if rowId == "modePref" then -- 758
			local pref = settings.modePref -- 763
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 764
		end -- 764
		if rowId == "aimAssist" then -- 764
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 768
		end -- 768
		if rowId == "gpLayout" then -- 768
			return layoutLabelOf(settings.gamepadLayout) -- 769
		end -- 769
		if rowId == "crouchMode" then -- 769
			return settings.crouchToggle and "点按切换" or "持续按住" -- 770
		end -- 770
		if rowId == "touchOpacity" then -- 770
			return opacityLabelOf(settings.touchOpacity) -- 771
		end -- 771
		if rowId == "touchScale" then -- 771
			return scaleLabelOf(settings.touchScale) -- 772
		end -- 772
		if rowId == "haptics" then -- 772
			return settings.haptics and "开" or "关" -- 773
		end -- 773
		if rowId == "aspectMode" then -- 773
			return aspectModeLabelOf(settings.aspectMode) -- 774
		end -- 774
		if rowId == "assistHints" then -- 774
			return settings.assistHints and "开" or "关" -- 775
		end -- 775
		return volumeSettingText(rowId, settings) -- 776
	end, -- 753
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 779
		if rowId == "back" then -- 779
			return "back" -- 785
		end -- 785
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 786
		local wrap = math.abs(delta) >= 2 -- 787
		if rowId == "modeLock" then -- 787
			input:toggleModeLock() -- 789
			return "control" -- 790
		end -- 790
		if rowId == "modeSelect" then -- 790
			input:cycleLockedMode(step) -- 793
			return "control" -- 794
		end -- 794
		if rowId == "modePref" then -- 794
			input:cycleModePref(step) -- 797
			return "control" -- 798
		end -- 798
		if rowId == "aimAssist" then -- 798
			settings.aimAssist = not settings.aimAssist -- 801
			saveControlSettings(settings) -- 802
			return "control" -- 803
		end -- 803
		if rowId == "gpLayout" then -- 803
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 806
			input.gamepadLayout = settings.gamepadLayout -- 807
			saveControlSettings(settings) -- 808
			return "control" -- 809
		end -- 809
		if rowId == "crouchMode" then -- 809
			settings.crouchToggle = not settings.crouchToggle -- 812
			saveControlSettings(settings) -- 813
			return "control" -- 814
		end -- 814
		if rowId == "touchOpacity" then -- 814
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 817
			saveControlSettings(settings) -- 818
			return "control" -- 819
		end -- 819
		if rowId == "touchScale" then -- 819
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 822
			saveControlSettings(settings) -- 823
			return "control" -- 824
		end -- 824
		if rowId == "haptics" then -- 824
			settings.haptics = not settings.haptics -- 827
			saveControlSettings(settings) -- 828
			if settings.haptics then -- 828
				input:vibrate(0.018) -- 830
			end -- 830
			return "control" -- 832
		end -- 832
		if rowId == "aspectMode" then -- 832
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 835
			settings.aspectModeExplicit = true -- 836
			saveControlSettings(settings) -- 837
			return "viewport" -- 838
		end -- 838
		if rowId == "assistHints" then -- 838
			settings.assistHints = not settings.assistHints -- 841
			saveControlSettings(settings) -- 842
			return "assist" -- 843
		end -- 843
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 843
			return "audio" -- 845
		end -- 845
		return "none" -- 846
	end, -- 779
	createDriver = function(self, settings) -- 849
		return __TS__New(HandheldInputDriver, settings) -- 850
	end -- 849
} -- 849
return ____exports -- 849