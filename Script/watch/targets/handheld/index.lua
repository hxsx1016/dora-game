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
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"} -- 50
local HANDHELD_SETTINGS_ROWS = { -- 52
	{id = "modePref", title = "操作模式"}, -- 53
	{id = "aimAssist", title = "瞄准磁吸"}, -- 54
	{id = "gpLayout", title = "手柄确认键"}, -- 55
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 56
	{id = "touchOpacity", title = "触控按键透度"}, -- 57
	{id = "touchScale", title = "触控按键大小"}, -- 58
	{id = "haptics", title = "触觉震动反馈"}, -- 59
	{id = "masterVol", title = "主音量"}, -- 60
	{id = "bgmVol", title = "音乐音量"}, -- 61
	{id = "sfxVol", title = "音效与环境"}, -- 62
	{id = "voiceVol", title = "人声音量"}, -- 63
	{id = "back", title = "返回暂歇菜单"} -- 64
} -- 64
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = { -- 67
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 70
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 71
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 72
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 73
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 74
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 75
}, childRows = { -- 77
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 78
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 79
	{"A 键", "跳跃攀上石阶与矮台"}, -- 80
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 81
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 82
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 83
}} -- 83
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = { -- 87
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 90
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 91
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 92
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 93
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 94
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 95
}, childRows = { -- 97
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 98
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 99
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 100
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 101
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 102
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"} -- 103
}} -- 103
local function isStandaloneApk() -- 107
	local cfg = getReleaseConfig() -- 108
	return cfg ~= nil and cfg.platform == "Android" -- 109
end -- 107
local function keyTagHandheld(action, mode, layout) -- 112
	if mode == "touch" then -- 113
		if action == "interact" then -- 114
			return "点按" -- 114
		end -- 114
		if action == "jump" then -- 115
			return "跳/滚" -- 115
		end -- 115
		if action == "crouch" then -- 116
			return "蹲伏" -- 116
		end -- 116
		if action == "cover" then -- 117
			return "掩体" -- 117
		end -- 117
		if action == "fire" then -- 118
			return "开火" -- 118
		end -- 118
		if action == "aim" then -- 119
			return "拖投瓶" -- 119
		end -- 119
		if action == "pause" then -- 120
			return "暂歇" -- 120
		end -- 120
		if action == "retry" then -- 121
			return "重试" -- 121
		end -- 121
		if action == "confirm" then -- 122
			return "点选" -- 122
		end -- 122
		if action == "back" then -- 123
			return "返回" -- 123
		end -- 123
		return "穿梭" -- 124
	end -- 124
	local confirmBtn = layout == "nintendo" and "B" or "A" -- 126
	local backBtn = layout == "nintendo" and "A" or "B" -- 127
	if action == "interact" then -- 128
		return "Y / RB" -- 128
	end -- 128
	if action == "jump" then -- 129
		return "A" -- 129
	end -- 129
	if action == "crouch" then -- 130
		return "B" -- 130
	end -- 130
	if action == "cover" then -- 131
		return "LT / LB" -- 131
	end -- 131
	if action == "fire" then -- 132
		return "RT / X" -- 132
	end -- 132
	if action == "aim" then -- 133
		return "RT / X" -- 133
	end -- 133
	if action == "pause" then -- 134
		return "START" -- 134
	end -- 134
	if action == "retry" then -- 135
		return "长按 BACK" -- 135
	end -- 135
	if action == "confirm" then -- 136
		return confirmBtn -- 136
	end -- 136
	if action == "back" then -- 137
		return backBtn -- 137
	end -- 137
	return "L3" -- 138
end -- 112
local function adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 141
	if mode == "touch" then -- 142
		if rawKeyTag == "E" then -- 143
			return "轻触" -- 143
		end -- 143
		if rawKeyTag == "按住 E" then -- 144
			return "长按交互" -- 144
		end -- 144
		if rawKeyTag == "松开再按住 E" then -- 145
			return "松开再长按" -- 145
		end -- 145
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 146
			return "点推车+摇杆" -- 146
		end -- 146
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 147
			return "开火" -- 147
		end -- 147
		if rawKeyTag == "按住 F" then -- 148
			return "拖投瓶" -- 148
		end -- 148
		if rawKeyTag == "松开 F" then -- 149
			return "松手投" -- 149
		end -- 149
		if rawKeyTag == "按住 Ctrl" then -- 150
			return "点蹲伏" -- 150
		end -- 150
		if rawKeyTag == "按住 Shift" then -- 151
			return "点掩体" -- 151
		end -- 151
		if rawKeyTag == "连线" then -- 152
			return "一笔划连" -- 152
		end -- 152
		return rawKeyTag -- 153
	end -- 153
	if rawKeyTag == "E" then -- 155
		return "Y" -- 155
	end -- 155
	if rawKeyTag == "按住 E" then -- 156
		return "按住 Y" -- 156
	end -- 156
	if rawKeyTag == "松开再按住 E" then -- 157
		return "松开再按 Y" -- 157
	end -- 157
	if rawKeyTag == "按住 E + D" then -- 158
		return "按住 Y + 右" -- 158
	end -- 158
	if rawKeyTag == "E 握柄 + D" then -- 159
		return "Y 握柄 + 右" -- 159
	end -- 159
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 160
		return "RT / X" -- 160
	end -- 160
	if rawKeyTag == "按住 F" then -- 161
		return "按住 RT" -- 161
	end -- 161
	if rawKeyTag == "松开 F" then -- 162
		return "松开 RT" -- 162
	end -- 162
	if rawKeyTag == "按住 Ctrl" then -- 163
		return "按住 B" -- 163
	end -- 163
	if rawKeyTag == "按住 Shift" then -- 164
		return "按住 LT" -- 164
	end -- 164
	if rawKeyTag == "连线" then -- 165
		return "摇杆/触屏连线" -- 165
	end -- 165
	if rawKeyTag == "→" then -- 166
		return "右推摇杆" -- 166
	end -- 166
	return rawKeyTag -- 167
end -- 141
local function adaptHintSentenceHandheld(text, mode, layout) -- 170
	if text == "" then -- 171
		return text -- 171
	end -- 171
	if mode == "touch" then -- 172
		return table.concat( -- 173
			__TS__StringSplit( -- 173
				table.concat( -- 173
					__TS__StringSplit( -- 173
						table.concat( -- 173
							__TS__StringSplit( -- 173
								table.concat( -- 173
									__TS__StringSplit( -- 173
										table.concat( -- 173
											__TS__StringSplit( -- 173
												table.concat( -- 173
													__TS__StringSplit( -- 173
														table.concat( -- 173
															__TS__StringSplit( -- 173
																table.concat( -- 173
																	__TS__StringSplit( -- 173
																		table.concat( -- 173
																			__TS__StringSplit( -- 173
																				table.concat( -- 173
																					__TS__StringSplit( -- 173
																						table.concat( -- 173
																							__TS__StringSplit( -- 173
																								table.concat( -- 173
																									__TS__StringSplit( -- 173
																										table.concat( -- 173
																											__TS__StringSplit( -- 173
																												table.concat( -- 173
																													__TS__StringSplit( -- 173
																														table.concat( -- 173
																															__TS__StringSplit( -- 173
																																table.concat( -- 173
																																	__TS__StringSplit( -- 173
																																		table.concat( -- 173
																																			__TS__StringSplit( -- 173
																																				table.concat( -- 173
																																					__TS__StringSplit( -- 173
																																						table.concat( -- 173
																																							__TS__StringSplit( -- 173
																																								table.concat( -- 173
																																									__TS__StringSplit( -- 173
																																										table.concat( -- 173
																																											__TS__StringSplit( -- 173
																																												table.concat( -- 173
																																													__TS__StringSplit( -- 173
																																														table.concat( -- 173
																																															__TS__StringSplit( -- 173
																																																table.concat( -- 173
																																																	__TS__StringSplit( -- 173
																																																		table.concat( -- 173
																																																			__TS__StringSplit( -- 173
																																																				table.concat( -- 173
																																																					__TS__StringSplit( -- 173
																																																						table.concat( -- 173
																																																							__TS__StringSplit( -- 173
																																																								table.concat( -- 173
																																																									__TS__StringSplit( -- 173
																																																										table.concat( -- 173
																																																											__TS__StringSplit( -- 173
																																																												table.concat( -- 173
																																																													__TS__StringSplit( -- 173
																																																														table.concat( -- 173
																																																															__TS__StringSplit(text, "按住 [E]+[D]"), -- 173
																																																															"点按推/拉车并推摇杆" -- 174
																																																														), -- 174
																																																														"[E]+[D]" -- 175
																																																													), -- 175
																																																													"推/拉车并推摇杆" -- 175
																																																												), -- 175
																																																												"速按 [CTRL]" -- 176
																																																											), -- 176
																																																											"点按「蹲伏」" -- 176
																																																										), -- 176
																																																										"按住 [CTRL]" -- 177
																																																									), -- 177
																																																									"点按「蹲伏」" -- 177
																																																								), -- 177
																																																								"按 [CTRL]" -- 178
																																																							), -- 178
																																																							"点按「蹲伏」" -- 178
																																																						), -- 178
																																																						"[CTRL]" -- 179
																																																					), -- 179
																																																					"「蹲伏」" -- 179
																																																				), -- 179
																																																				"按住 [SHIFT]" -- 180
																																																			), -- 180
																																																			"点按「轻步/掩体」" -- 180
																																																		), -- 180
																																																		"[SHIFT]" -- 181
																																																	), -- 181
																																																	"「轻步/掩体」" -- 181
																																																), -- 181
																																																"按住 [F]" -- 182
																																															), -- 182
																																															"按住「投瓶」拖拽" -- 182
																																														), -- 182
																																														"[F]" -- 183
																																													), -- 183
																																													"「投瓶」" -- 183
																																												), -- 183
																																												"按住 E" -- 184
																																											), -- 184
																																											"长按「交互」" -- 184
																																										), -- 184
																																										"按 [E]" -- 185
																																									), -- 185
																																									"点按「交互」" -- 185
																																								), -- 185
																																								"[E]" -- 186
																																							), -- 186
																																							"「交互」" -- 186
																																						), -- 186
																																						"方向键" -- 187
																																					), -- 187
																																					"左下摇杆" -- 187
																																				), -- 187
																																				"按 [ESC]" -- 188
																																			), -- 188
																																			"轻触右上「暂歇」" -- 188
																																		), -- 188
																																		"[ESC]" -- 189
																																	), -- 189
																																	"右上「暂歇」" -- 189
																																), -- 189
																																"按 [SPACE]" -- 190
																															), -- 190
																															"点按「翻滚/跳跃」" -- 190
																														), -- 190
																														"[SPACE]" -- 191
																													), -- 191
																													"「翻滚/跳跃」" -- 191
																												), -- 191
																												"按 [R]" -- 192
																											), -- 192
																											"在暂歇菜单重试" -- 192
																										), -- 192
																										"[A/D]" -- 193
																									), -- 193
																									"左下摇杆" -- 193
																								), -- 193
																								"[W/S]" -- 194
																							), -- 194
																							"摇杆上下" -- 194
																						), -- 194
																						"[W]" -- 195
																					), -- 195
																					"摇杆向上" -- 195
																				), -- 195
																				"[S]" -- 196
																			), -- 196
																			"摇杆向下" -- 196
																		), -- 196
																		"鼠标瞄准，左键发射火铳" -- 197
																	), -- 197
																	"点屏或拖「开火」发射火铳" -- 197
																), -- 197
																"左键先手击倒" -- 198
															), -- 198
															"点屏或「开火」先手击倒" -- 198
														), -- 198
														"左键发射火铳" -- 199
													), -- 199
													"点屏或「开火」发射火铳" -- 199
												), -- 199
												"左键发铳" -- 200
											), -- 200
											"点屏或「开火」发铳" -- 200
										), -- 200
										"左键" -- 201
									), -- 201
									"点屏或「开火」" -- 201
								), -- 201
								"鼠标" -- 202
							), -- 202
							"触屏" -- 202
						), -- 202
						"按 E 再次启程" -- 203
					), -- 203
					"轻触屏幕再次启程" -- 203
				), -- 203
				"Esc 暂歇" -- 204
			), -- 204
			"轻触右上暂歇" -- 204
		) -- 204
	end -- 204
	local backBtn = layout == "nintendo" and "A" or "B" -- 206
	return table.concat( -- 207
		__TS__StringSplit( -- 207
			table.concat( -- 207
				__TS__StringSplit( -- 207
					table.concat( -- 207
						__TS__StringSplit( -- 207
							table.concat( -- 207
								__TS__StringSplit( -- 207
									table.concat( -- 207
										__TS__StringSplit( -- 207
											table.concat( -- 207
												__TS__StringSplit( -- 207
													table.concat( -- 207
														__TS__StringSplit( -- 207
															table.concat( -- 207
																__TS__StringSplit( -- 207
																	table.concat( -- 207
																		__TS__StringSplit( -- 207
																			table.concat( -- 207
																				__TS__StringSplit( -- 207
																					table.concat( -- 207
																						__TS__StringSplit( -- 207
																							table.concat( -- 207
																								__TS__StringSplit( -- 207
																									table.concat( -- 207
																										__TS__StringSplit( -- 207
																											table.concat( -- 207
																												__TS__StringSplit( -- 207
																													table.concat( -- 207
																														__TS__StringSplit( -- 207
																															table.concat( -- 207
																																__TS__StringSplit( -- 207
																																	table.concat( -- 207
																																		__TS__StringSplit( -- 207
																																			table.concat( -- 207
																																				__TS__StringSplit( -- 207
																																					table.concat( -- 207
																																						__TS__StringSplit( -- 207
																																							table.concat( -- 207
																																								__TS__StringSplit( -- 207
																																									table.concat( -- 207
																																										__TS__StringSplit(text, "[SHIFT]"), -- 207
																																										"[LT/LB]" -- 208
																																									), -- 208
																																									"[CTRL]" -- 209
																																								), -- 209
																																								"[B]" -- 209
																																							), -- 209
																																							"[E]+[D]" -- 210
																																						), -- 210
																																						"[Y]+右推" -- 210
																																					), -- 210
																																					"[E]" -- 211
																																				), -- 211
																																				"[Y]" -- 211
																																			), -- 211
																																			"[F]" -- 212
																																		), -- 212
																																		"[RT/X]" -- 212
																																	), -- 212
																																	"[SPACE]" -- 213
																																), -- 213
																																"[A]" -- 213
																															), -- 213
																															"[W/S]" -- 214
																														), -- 214
																														"左摇杆上下" -- 214
																													), -- 214
																													"[A/D]" -- 215
																												), -- 215
																												"左摇杆左右" -- 215
																											), -- 215
																											"[W]" -- 216
																										), -- 216
																										"左摇杆向上" -- 216
																									), -- 216
																									"[S]" -- 217
																								), -- 217
																								"左摇杆向下" -- 217
																							), -- 217
																							"[ESC]" -- 218
																						), -- 218
																						"[START]" -- 218
																					), -- 218
																					"[R]" -- 219
																				), -- 219
																				"长按 [BACK]" -- 219
																			), -- 219
																			"鼠标瞄准，左键发射火铳" -- 220
																		), -- 220
																		"右摇杆瞄准，按 [RT/X] 发射火铳" -- 220
																	), -- 220
																	"左键先手击倒" -- 221
																), -- 221
																"按 [RT/X] 先手击倒" -- 221
															), -- 221
															"左键发射火铳" -- 222
														), -- 222
														"按 [RT/X] 发射火铳" -- 222
													), -- 222
													"左键发铳" -- 223
												), -- 223
												"按 [RT/X] 发铳" -- 223
											), -- 223
											"按 E 再次启程" -- 224
										), -- 224
										"按 Y 再次启程" -- 224
									), -- 224
									"按住 E" -- 225
								), -- 225
								"按住 Y" -- 225
							), -- 225
							"方向键" -- 226
						), -- 226
						"左摇杆" -- 226
					), -- 226
					"Esc 暂歇" -- 227
				), -- 227
				"START 暂歇" -- 227
			), -- 227
			"返回" -- 228
		), -- 228
		("按 " .. backBtn) .. " 返回" or "," -- 228
	) -- 228
end -- 170
local HandheldInputDriver = __TS__Class() -- 231
HandheldInputDriver.name = "HandheldInputDriver" -- 231
function HandheldInputDriver.prototype.____constructor(self, settings) -- 238
	self.defaultMode = "gamepad" -- 232
	self.settings = settings -- 239
	if settings.modePref == "kbm" then -- 240
		settings.modePref = "auto" -- 241
	end -- 241
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false}) -- 243
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 247
end -- 238
function HandheldInputDriver.prototype.attach(self, parent, _hooks) -- 250
	self.touchRouter:attach(parent) -- 251
	self.gamepadRouter:attach(parent) -- 252
	if self.touchControls == nil then -- 253
		self.touchControls = __TS__New(TouchControls, parent) -- 254
	end -- 254
end -- 250
function HandheldInputDriver.prototype.syncFrame(self, ctx) -- 258
	local vp = ctx.viewport -- 259
	local p = ctx.play -- 260
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 261
	local gameplayActive = isPlayMode -- 262
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 263
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 265
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 266
	local talentOfferCount = #ctx.storyTalentBoxes -- 267
	local ____temp_0 -- 268
	if isPlayMode and p ~= nil then -- 268
		____temp_0 = isCutsceneBlockingPlay(p) -- 268
	else -- 268
		____temp_0 = false -- 268
	end -- 268
	local cutsceneBlocking = ____temp_0 -- 268
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 269
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 270
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 271
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 273
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 275
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 278
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 281
	if self.touchControls ~= nil then -- 285
		local pref = self.settings.modePref -- 286
		self.touchControls:syncContext({ -- 287
			viewport = vp, -- 288
			mode = ctx.mode, -- 289
			screen = ctx.screen, -- 290
			play = p, -- 291
			run = ctx.run, -- 292
			cam = ctx.cam, -- 293
			router = self.touchRouter, -- 294
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 295
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 296
			allowMouseOnOverlay = false, -- 297
			showWebTopPills = false, -- 298
			canToggleFullscreen = false, -- 299
			assistHintsEnabled = ctx.assistHintsEnabled, -- 300
			isMuted = ctx.isMuted, -- 301
			isFullscreen = false, -- 302
			storyTalentBoxes = ctx.storyTalentBoxes, -- 303
			escortDeathBoxes = ctx.escortDeathBoxes, -- 304
			ledgerOpen = ctx.ledgerOpen, -- 305
			ledgerBox = ctx.ledgerBox, -- 306
			talentToggleBox = ctx.talentToggleBox, -- 307
			reloadWheelLayout = ctx.reloadWheelLayout, -- 308
			craftSelectedIdx = ctx.craftSelectedIdx, -- 309
			enemyTargets = enemyTargets, -- 310
			dt = ctx.dt -- 311
		}) -- 311
	end -- 311
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 315
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 316
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 317
	local gpCtx = { -- 319
		stageW = vp.stageW, -- 320
		stageH = vp.stageH, -- 321
		uiScale = vp.uiScale, -- 322
		modal = modal, -- 323
		gameplayActive = gameplayActive, -- 324
		reloadActive = reloadActive, -- 325
		craftActive = craftActive, -- 326
		talentOfferCount = talentOfferCount, -- 327
		childMode = p ~= nil and p.childMode, -- 328
		allowDepth = allowDepth, -- 329
		canShoot = canShoot, -- 330
		canBottleAim = canBottleAim, -- 331
		playerRolling = p ~= nil and p.player.rollT > 0, -- 332
		inLowArch = inLowArch, -- 333
		inTowerEnd = inTowerEnd, -- 334
		playerFacing = p ~= nil and p.player.facing or 1, -- 335
		playerScreenX = playerScreenX, -- 336
		playerScreenY = playerScreenY, -- 337
		enemyTargets = enemyTargets -- 338
	} -- 338
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 340
end -- 258
function HandheldInputDriver.prototype.renderOverlay(self) -- 343
	local ____opt_5 = self.touchControls -- 344
	if ____opt_5 ~= nil then -- 344
		____opt_5:render(self.touchRouter) -- 344
	end -- 344
end -- 343
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 347
	self.touchRouter:releaseAll(keepTouchToggles) -- 348
	self.gamepadRouter:clearTransient() -- 349
end -- 347
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 352
	self.touchRouter:vibrate(seconds) -- 353
end -- 352
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 356
	if mode ~= "touch" then -- 357
		self.touchRouter:releaseAll(false) -- 358
	end -- 358
end -- 356
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 362
	if self.settings.modePref == "touch" then -- 363
		return true -- 363
	end -- 363
	if self.settings.modePref == "gamepad" then -- 364
		return false -- 364
	end -- 364
	return input.inputMode == "touch" -- 365
end -- 362
function HandheldInputDriver.prototype.getTouchRouter(self) -- 368
	return self.touchRouter -- 369
end -- 368
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 372
	return self.gamepadRouter -- 373
end -- 372
function HandheldInputDriver.prototype.getTouchControls(self) -- 376
	return self.touchControls -- 377
end -- 376
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 380
	self.touchRouter:injectTouch( -- 381
		phase, -- 381
		id, -- 381
		x, -- 381
		y, -- 381
		fromMouse == true -- 381
	) -- 381
end -- 380
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 384
	self.gamepadRouter:setSimulatedState(state) -- 385
end -- 384
function HandheldInputDriver.prototype.pollInto(self, input) -- 388
	input.gamepadLayout = self.settings.gamepadLayout -- 389
	local touch = self.touchRouter:consumeSnapshot() -- 390
	local gp = self.gamepadRouter:consumeSnapshot() -- 391
	if gp.hadGamepadInput or touch.hadRealTouch then -- 393
		input.userInteracted = true -- 394
	end -- 394
	local pref = self.settings.modePref -- 398
	if pref == "gamepad" or pref == "touch" then -- 399
		input:setInputMode(pref) -- 400
	elseif gp.hadGamepadInput then -- 401
		input:setInputMode("gamepad") -- 402
	elseif touch.hadGameplayTouch then -- 403
		input:setInputMode("touch") -- 404
	elseif input.inputMode == "kbm" then -- 405
		input:setInputMode("gamepad") -- 406
	end -- 406
	input.moveX = gp.moveX ~= 0 and gp.moveX or touch.moveX -- 409
	input.moveY = gp.moveY ~= 0 and gp.moveY or touch.moveY -- 410
	input:applyKeyHeld( -- 411
		gp.jumpHeld or touch.jumpHeld, -- 412
		gp.crouchHeld or touch.crouchHeld, -- 413
		gp.coverHeld or touch.coverHeld, -- 414
		gp.interactHeld or touch.interactHeld, -- 415
		gp.aimHeld or touch.aimHeld, -- 416
		gp.fireHeld or touch.fireHeld, -- 417
		gp.flareHeld, -- 418
		false, -- 419
		false, -- 420
		false, -- 421
		false -- 422
	) -- 422
	input:resetFrameSignals() -- 425
	if gp.jumpPressed then -- 427
		input.jump.pressed = true -- 427
	end -- 427
	if gp.crouchPressed then -- 428
		input.crouch.pressed = true -- 428
	end -- 428
	if gp.interactPressed then -- 429
		input.interact.pressed = true -- 429
	end -- 429
	if gp.aimPressed then -- 430
		input.aim.pressed = true -- 430
	end -- 430
	if gp.firePressed then -- 431
		input.fire.pressed = true -- 431
	end -- 431
	if gp.flarePressed then -- 432
		input.flare.pressed = true -- 432
	end -- 432
	if gp.pausePressed then -- 433
		input.pause.pressed = true -- 433
	end -- 433
	if gp.retryPressed then -- 434
		input.retry.pressed = true -- 434
	end -- 434
	if gp.artifactPressed then -- 435
		input.artifactTogglePressed = true -- 435
	end -- 435
	if gp.anyButtonPressed then -- 436
		input.splashSkipPressed = true -- 436
	end -- 436
	if gp.bottleCanceled then -- 437
		input.bottleCanceled = true -- 438
		input.aim.held = false -- 439
		input.aim.pressed = false -- 440
		input.aim.released = false -- 441
	end -- 441
	input.navUp = gp.navUp -- 443
	input.navDown = gp.navDown -- 444
	input.navLeft = gp.navLeft -- 445
	input.navRight = gp.navRight -- 446
	input.navConfirm = gp.navConfirm -- 447
	input.navBack = gp.navBack -- 448
	input.navPrevTab = gp.navPrevTab -- 449
	input.navNextTab = gp.navNextTab -- 450
	input.reloadDirCol = gp.reloadDirCol -- 451
	input.reloadDirRow = gp.reloadDirRow -- 452
	input.reloadStepEdge = gp.reloadStepEdge -- 453
	input.reloadAutoStep = gp.reloadAutoStep -- 454
	input.reloadConfirm = gp.reloadConfirm -- 455
	input.reloadReset = gp.reloadReset -- 456
	input.talentDelta = gp.talentDelta -- 457
	input.talentConfirm = gp.talentConfirm -- 458
	input.retryHoldProgress = gp.retryHoldProgress -- 459
	if touch.jumpPressed then -- 461
		input.jump.pressed = true -- 461
	end -- 461
	if touch.interactPressed then -- 462
		input.interact.pressed = true -- 462
	end -- 462
	if touch.firePressed then -- 463
		input.fire.pressed = true -- 463
	end -- 463
	if touch.flarePressed then -- 464
		input.flare.pressed = true -- 464
	end -- 464
	if touch.pausePressed then -- 465
		input.pause.pressed = true -- 465
	end -- 465
	if touch.retryPressed then -- 466
		input.retry.pressed = true -- 466
	end -- 466
	if touch.artifactPressed then -- 467
		input.artifactTogglePressed = true -- 467
	end -- 467
	if touch.mutePressed then -- 468
		input.muteTogglePressed = true -- 468
	end -- 468
	if touch.anyTapBegan then -- 469
		input.splashSkipPressed = true -- 469
	end -- 469
	if touch.zoneTap ~= "" then -- 470
		input.touchZoneTap = touch.zoneTap -- 470
	end -- 470
	if touch.navUp then -- 471
		input.navUp = true -- 471
	end -- 471
	if touch.navDown then -- 472
		input.navDown = true -- 472
	end -- 472
	if touch.navLeft then -- 473
		input.navLeft = true -- 473
	end -- 473
	if touch.navRight then -- 474
		input.navRight = true -- 474
	end -- 474
	if touch.navConfirm then -- 475
		input.navConfirm = true -- 475
	end -- 475
	if touch.navBack then -- 476
		input.navBack = true -- 476
	end -- 476
	if touch.bottleCanceled then -- 477
		input.bottleCanceled = true -- 478
		input.aim.held = false -- 479
		input.aim.pressed = false -- 480
		input.aim.released = false -- 481
	end -- 481
	input.craftConfirm = input.navConfirm -- 484
	input.craftCancel = input.navBack -- 485
	input.frameInteractPressed = input.interact.pressed -- 486
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 488
		input.uiX = touch.uiX -- 489
		input.uiY = touch.uiY -- 490
		input.uiDx = touch.uiDx -- 491
		input.uiDy = touch.uiDy -- 492
		input.uiInside = touch.uiInside -- 493
		input.uiHeld = touch.uiHeld -- 494
		input.uiPressed = touch.uiPressed -- 495
		input.uiReleased = touch.uiReleased -- 496
		input.uiRightPressed = false -- 497
		if touch.uiHeld or touch.uiPressed then -- 498
			input.mdx = touch.uiDx -- 499
			input.mdy = touch.uiDy -- 500
			input.mx = touch.uiX -- 501
			input.my = touch.uiY -- 502
			input.inside = true -- 503
		elseif touch.hasAim then -- 504
			input.mdx = touch.aimX - input.mx -- 505
			input.mdy = touch.aimY - input.my -- 506
			input.mx = touch.aimX -- 507
			input.my = touch.aimY -- 508
			input.inside = true -- 509
		else -- 509
			input.mdx = 0 -- 511
			input.mdy = 0 -- 512
			input.inside = touch.uiInside -- 513
		end -- 513
		return -- 515
	end -- 515
	if input.inputMode == "gamepad" then -- 518
		if gp.hasAim then -- 519
			input.mdx = gp.aimX - input.mx -- 520
			input.mdy = gp.aimY - input.my -- 521
			input.mx = gp.aimX -- 522
			input.my = gp.aimY -- 523
			input.inside = true -- 524
		else -- 524
			input.mdx = 0 -- 526
			input.mdy = 0 -- 527
			input.inside = false -- 528
		end -- 528
		input.uiX = input.mx -- 530
		input.uiY = input.my -- 531
		input.uiDx = 0 -- 532
		input.uiDy = 0 -- 533
		input.uiInside = false -- 534
		input.uiHeld = false -- 535
		input.uiPressed = false -- 536
		input.uiReleased = false -- 537
		input.uiRightPressed = false -- 538
		return -- 539
	end -- 539
	if touch.hasAim then -- 542
		input.mdx = touch.aimX - input.mx -- 543
		input.mdy = touch.aimY - input.my -- 544
		input.mx = touch.aimX -- 545
		input.my = touch.aimY -- 546
		input.inside = true -- 547
	else -- 547
		input.mdx = 0 -- 549
		input.mdy = 0 -- 550
		input.inside = false -- 551
	end -- 551
	input.uiDx = 0 -- 553
	input.uiDy = 0 -- 554
	input.uiInside = false -- 555
	input.uiHeld = false -- 556
	input.uiPressed = false -- 557
	input.uiReleased = false -- 558
	input.uiRightPressed = false -- 559
end -- 388
____exports.TARGET = { -- 563
	id = "handheld", -- 564
	supportsKbm = false, -- 565
	supportsTouch = true, -- 566
	supportsGamepad = true, -- 567
	supportsPortrait = false, -- 568
	defaultInputMode = "gamepad", -- 569
	supportedModes = {"gamepad", "touch"}, -- 570
	modePrefOrder = HANDHELD_MODE_PREFS, -- 571
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 572
	getPlatformCaps = function(self) -- 577
		local standaloneApk = isStandaloneApk() -- 578
		local cfg = getReleaseConfig() -- 579
		return { -- 580
			kind = "android", -- 581
			target = "handheld", -- 582
			isDesktop = false, -- 583
			isMobile = true, -- 584
			isWeb = false, -- 585
			isStandaloneAndroidApk = standaloneApk, -- 586
			canToggleFullscreen = false, -- 587
			canQuit = standaloneApk, -- 588
			hasBackButton = true, -- 589
			supportsHaptics = type(App.vibrate) == "function", -- 590
			needsAudioUnlock = false, -- 591
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 592
			defaultInputMode = "gamepad" -- 593
		} -- 593
	end, -- 577
	canToggleFullscreen = function(self) -- 597
		return false -- 598
	end, -- 597
	canQuitApp = function(self) -- 601
		return isStandaloneApk() -- 602
	end, -- 601
	isReleaseMode = function(self) -- 605
		local cfg = getReleaseConfig() -- 606
		return cfg ~= nil and cfg.isRelease == true -- 607
	end, -- 605
	computeStageViewport = function(self, fullW, fullH) -- 610
		return computeLandscapeSafeViewport(fullW, fullH) -- 611
	end, -- 610
	triggerHaptics = function(self, seconds, enabled) -- 614
		triggerMobileHaptics(seconds, enabled) -- 615
	end, -- 614
	keyTagFor = function(self, action, mode, layout) -- 618
		return keyTagHandheld(action, mode, layout) -- 619
	end, -- 618
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 622
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 623
	end, -- 622
	adaptHintSentence = function(self, text, mode, layout) -- 626
		return adaptHintSentenceHandheld(text, mode, layout) -- 627
	end, -- 626
	controlsGuideRows = function(self, tab) -- 630
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 631
	end, -- 630
	splashSkipHint = function(self, mode, layout) -- 634
		if mode == "touch" then -- 635
			return "轻触跳过" -- 635
		end -- 635
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 636
	end, -- 634
	titleFooterHint = function(self, mode, layout) -- 639
		if mode == "touch" then -- 640
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 641
		end -- 641
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 645
	end, -- 639
	chapterFooterHint = function(self, mode, confirmTag) -- 648
		if mode == "touch" then -- 649
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 649
		end -- 649
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 650
	end, -- 648
	pauseFooterHint = function(self, mode, layout) -- 653
		if mode == "touch" then -- 654
			return "轻触确认   ·   点「继续游戏」续行" -- 654
		end -- 654
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 655
	end, -- 653
	settingsFooterHint = function(self, mode, layout) -- 658
		if mode == "touch" then -- 659
			return "轻触任意条目切换   ·   设置自动保存" -- 659
		end -- 659
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 660
	end, -- 658
	controlsFooterRightHint = function(self, mode) -- 663
		if mode == "touch" then -- 664
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 664
		end -- 664
		return "LB / RB 或左右切换键位图" -- 665
	end, -- 663
	epilogueFooterHint = function(self, mode, layout) -- 668
		if mode == "touch" then -- 669
			return "轻触任一入口继续" -- 669
		end -- 669
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 670
	end, -- 668
	settingsRows = function(self) -- 673
		return HANDHELD_SETTINGS_ROWS -- 674
	end, -- 673
	settingsPauseLabel = function(self, settings) -- 677
		local pref = settings.modePref -- 678
		return "操控设置 · " .. modePrefLabelOf(pref) -- 679
	end, -- 677
	settingsHeaderTitle = function(self) -- 682
		return "操控与声音" -- 683
	end, -- 682
	settingsHeaderSummary = function(self, activeMode) -- 686
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 687
	end, -- 686
	settingsValueText = function(self, rowId, settings, activeMode) -- 690
		if rowId == "modePref" then -- 691
			local pref = settings.modePref -- 692
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 693
		end -- 693
		if rowId == "aimAssist" then -- 697
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 697
		end -- 697
		if rowId == "gpLayout" then -- 698
			return layoutLabelOf(settings.gamepadLayout) -- 698
		end -- 698
		if rowId == "crouchMode" then -- 699
			return settings.crouchToggle and "点按切换" or "持续按住" -- 699
		end -- 699
		if rowId == "touchOpacity" then -- 700
			return opacityLabelOf(settings.touchOpacity) -- 700
		end -- 700
		if rowId == "touchScale" then -- 701
			return scaleLabelOf(settings.touchScale) -- 701
		end -- 701
		if rowId == "haptics" then -- 702
			return settings.haptics and "开" or "关" -- 702
		end -- 702
		return volumeSettingText(rowId, settings) -- 703
	end, -- 690
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 706
		if rowId == "back" then -- 707
			return "back" -- 707
		end -- 707
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 708
		local wrap = math.abs(delta) >= 2 -- 709
		if rowId == "modePref" then -- 710
			input:cycleModePref(step) -- 711
			return "control" -- 712
		end -- 712
		if rowId == "aimAssist" then -- 714
			settings.aimAssist = not settings.aimAssist -- 715
			saveControlSettings(settings) -- 716
			return "control" -- 717
		end -- 717
		if rowId == "gpLayout" then -- 719
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 720
			input.gamepadLayout = settings.gamepadLayout -- 721
			saveControlSettings(settings) -- 722
			return "control" -- 723
		end -- 723
		if rowId == "crouchMode" then -- 725
			settings.crouchToggle = not settings.crouchToggle -- 726
			saveControlSettings(settings) -- 727
			return "control" -- 728
		end -- 728
		if rowId == "touchOpacity" then -- 730
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 731
			saveControlSettings(settings) -- 732
			return "control" -- 733
		end -- 733
		if rowId == "touchScale" then -- 735
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 736
			saveControlSettings(settings) -- 737
			return "control" -- 738
		end -- 738
		if rowId == "haptics" then -- 740
			settings.haptics = not settings.haptics -- 741
			saveControlSettings(settings) -- 742
			if settings.haptics then -- 743
				input:vibrate(0.018) -- 744
			end -- 744
			return "control" -- 746
		end -- 746
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 748
			return "audio" -- 748
		end -- 748
		return "none" -- 749
	end, -- 706
	createDriver = function(self, settings) -- 752
		return __TS__New(HandheldInputDriver, settings) -- 753
	end -- 752
} -- 752
return ____exports -- 752
