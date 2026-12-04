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
	{"点屏 / 开火钮", "直点射击或拖住开火钮 360° 精瞄"}, -- 91
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 92
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 93
	{"交互 / 推车", "点推车自动锁握柄，长按牵手交物"}, -- 94
	{"换弹 / 九宫格", "点「换弹」起盘，单指一笔滑连至右上"} -- 95
}, childRows = { -- 97
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 98
	{"蹲伏开关", "点按蹲下钻桌穿拱，点跳顺滑起身"}, -- 99
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 100
	{"投瓶拖瞄", "按住投瓶拖向砖地，拖回取消圈放弃"}, -- 101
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
			enemyTargets = enemyTargets, -- 308
			dt = ctx.dt -- 309
		}) -- 309
	end -- 309
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 313
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 314
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 315
	local gpCtx = { -- 317
		stageW = vp.stageW, -- 318
		stageH = vp.stageH, -- 319
		uiScale = vp.uiScale, -- 320
		modal = modal, -- 321
		gameplayActive = gameplayActive, -- 322
		reloadActive = reloadActive, -- 323
		craftActive = craftActive, -- 324
		talentOfferCount = talentOfferCount, -- 325
		childMode = p ~= nil and p.childMode, -- 326
		allowDepth = allowDepth, -- 327
		canShoot = canShoot, -- 328
		canBottleAim = canBottleAim, -- 329
		playerRolling = p ~= nil and p.player.rollT > 0, -- 330
		inLowArch = inLowArch, -- 331
		inTowerEnd = inTowerEnd, -- 332
		playerFacing = p ~= nil and p.player.facing or 1, -- 333
		playerScreenX = playerScreenX, -- 334
		playerScreenY = playerScreenY, -- 335
		enemyTargets = enemyTargets -- 336
	} -- 336
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 338
end -- 258
function HandheldInputDriver.prototype.renderOverlay(self) -- 341
	local ____opt_5 = self.touchControls -- 342
	if ____opt_5 ~= nil then -- 342
		____opt_5:render(self.touchRouter) -- 342
	end -- 342
end -- 341
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 345
	self.touchRouter:releaseAll(keepTouchToggles) -- 346
	self.gamepadRouter:clearTransient() -- 347
end -- 345
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 350
	self.touchRouter:vibrate(seconds) -- 351
end -- 350
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 354
	if mode ~= "touch" then -- 355
		self.touchRouter:releaseAll(false) -- 356
	end -- 356
end -- 354
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 360
	if self.settings.modePref == "touch" then -- 361
		return true -- 361
	end -- 361
	if self.settings.modePref == "gamepad" then -- 362
		return false -- 362
	end -- 362
	return input.inputMode == "touch" -- 363
end -- 360
function HandheldInputDriver.prototype.getTouchRouter(self) -- 366
	return self.touchRouter -- 367
end -- 366
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 370
	return self.gamepadRouter -- 371
end -- 370
function HandheldInputDriver.prototype.getTouchControls(self) -- 374
	return self.touchControls -- 375
end -- 374
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 378
	self.touchRouter:injectTouch( -- 379
		phase, -- 379
		id, -- 379
		x, -- 379
		y, -- 379
		fromMouse == true -- 379
	) -- 379
end -- 378
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 382
	self.gamepadRouter:setSimulatedState(state) -- 383
end -- 382
function HandheldInputDriver.prototype.pollInto(self, input) -- 386
	input.gamepadLayout = self.settings.gamepadLayout -- 387
	local touch = self.touchRouter:consumeSnapshot() -- 388
	local gp = self.gamepadRouter:consumeSnapshot() -- 389
	if gp.hadGamepadInput or touch.hadRealTouch then -- 391
		input.userInteracted = true -- 392
	end -- 392
	local pref = self.settings.modePref -- 396
	if pref == "gamepad" or pref == "touch" then -- 397
		input:setInputMode(pref) -- 398
	elseif gp.hadGamepadInput then -- 399
		input:setInputMode("gamepad") -- 400
	elseif touch.hadGameplayTouch then -- 401
		input:setInputMode("touch") -- 402
	elseif input.inputMode == "kbm" then -- 403
		input:setInputMode("gamepad") -- 404
	end -- 404
	input.moveX = gp.moveX ~= 0 and gp.moveX or touch.moveX -- 407
	input.moveY = gp.moveY ~= 0 and gp.moveY or touch.moveY -- 408
	input:applyKeyHeld( -- 409
		gp.jumpHeld or touch.jumpHeld, -- 410
		gp.crouchHeld or touch.crouchHeld, -- 411
		gp.coverHeld or touch.coverHeld, -- 412
		gp.interactHeld or touch.interactHeld, -- 413
		gp.aimHeld or touch.aimHeld, -- 414
		gp.fireHeld or touch.fireHeld, -- 415
		gp.flareHeld, -- 416
		false, -- 417
		false, -- 418
		false, -- 419
		false -- 420
	) -- 420
	input:resetFrameSignals() -- 423
	if gp.jumpPressed then -- 425
		input.jump.pressed = true -- 425
	end -- 425
	if gp.crouchPressed then -- 426
		input.crouch.pressed = true -- 426
	end -- 426
	if gp.interactPressed then -- 427
		input.interact.pressed = true -- 427
	end -- 427
	if gp.aimPressed then -- 428
		input.aim.pressed = true -- 428
	end -- 428
	if gp.firePressed then -- 429
		input.fire.pressed = true -- 429
	end -- 429
	if gp.flarePressed then -- 430
		input.flare.pressed = true -- 430
	end -- 430
	if gp.pausePressed then -- 431
		input.pause.pressed = true -- 431
	end -- 431
	if gp.retryPressed then -- 432
		input.retry.pressed = true -- 432
	end -- 432
	if gp.artifactPressed then -- 433
		input.artifactTogglePressed = true -- 433
	end -- 433
	if gp.anyButtonPressed then -- 434
		input.splashSkipPressed = true -- 434
	end -- 434
	if gp.bottleCanceled then -- 435
		input.bottleCanceled = true -- 436
		input.aim.held = false -- 437
		input.aim.pressed = false -- 438
		input.aim.released = false -- 439
	end -- 439
	input.navUp = gp.navUp -- 441
	input.navDown = gp.navDown -- 442
	input.navLeft = gp.navLeft -- 443
	input.navRight = gp.navRight -- 444
	input.navConfirm = gp.navConfirm -- 445
	input.navBack = gp.navBack -- 446
	input.navPrevTab = gp.navPrevTab -- 447
	input.navNextTab = gp.navNextTab -- 448
	input.reloadDirCol = gp.reloadDirCol -- 449
	input.reloadDirRow = gp.reloadDirRow -- 450
	input.reloadStepEdge = gp.reloadStepEdge -- 451
	input.reloadAutoStep = gp.reloadAutoStep -- 452
	input.reloadConfirm = gp.reloadConfirm -- 453
	input.reloadReset = gp.reloadReset -- 454
	input.talentDelta = gp.talentDelta -- 455
	input.talentConfirm = gp.talentConfirm -- 456
	input.retryHoldProgress = gp.retryHoldProgress -- 457
	if touch.jumpPressed then -- 459
		input.jump.pressed = true -- 459
	end -- 459
	if touch.interactPressed then -- 460
		input.interact.pressed = true -- 460
	end -- 460
	if touch.firePressed then -- 461
		input.fire.pressed = true -- 461
	end -- 461
	if touch.flarePressed then -- 462
		input.flare.pressed = true -- 462
	end -- 462
	if touch.pausePressed then -- 463
		input.pause.pressed = true -- 463
	end -- 463
	if touch.retryPressed then -- 464
		input.retry.pressed = true -- 464
	end -- 464
	if touch.artifactPressed then -- 465
		input.artifactTogglePressed = true -- 465
	end -- 465
	if touch.mutePressed then -- 466
		input.muteTogglePressed = true -- 466
	end -- 466
	if touch.anyTapBegan then -- 467
		input.splashSkipPressed = true -- 467
	end -- 467
	if touch.zoneTap ~= "" then -- 468
		input.touchZoneTap = touch.zoneTap -- 468
	end -- 468
	if touch.navUp then -- 469
		input.navUp = true -- 469
	end -- 469
	if touch.navDown then -- 470
		input.navDown = true -- 470
	end -- 470
	if touch.navLeft then -- 471
		input.navLeft = true -- 471
	end -- 471
	if touch.navRight then -- 472
		input.navRight = true -- 472
	end -- 472
	if touch.navConfirm then -- 473
		input.navConfirm = true -- 473
	end -- 473
	if touch.navBack then -- 474
		input.navBack = true -- 474
	end -- 474
	if touch.bottleCanceled then -- 475
		input.bottleCanceled = true -- 476
		input.aim.held = false -- 477
		input.aim.pressed = false -- 478
		input.aim.released = false -- 479
	end -- 479
	input.craftConfirm = input.navConfirm -- 482
	input.craftCancel = input.navBack -- 483
	input.frameInteractPressed = input.interact.pressed -- 484
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 486
		input.uiX = touch.uiX -- 487
		input.uiY = touch.uiY -- 488
		input.uiDx = touch.uiDx -- 489
		input.uiDy = touch.uiDy -- 490
		input.uiInside = touch.uiInside -- 491
		input.uiHeld = touch.uiHeld -- 492
		input.uiPressed = touch.uiPressed -- 493
		input.uiReleased = touch.uiReleased -- 494
		input.uiRightPressed = false -- 495
		if touch.uiHeld or touch.uiPressed then -- 496
			input.mdx = touch.uiDx -- 497
			input.mdy = touch.uiDy -- 498
			input.mx = touch.uiX -- 499
			input.my = touch.uiY -- 500
			input.inside = true -- 501
		elseif touch.hasAim then -- 502
			input.mdx = touch.aimX - input.mx -- 503
			input.mdy = touch.aimY - input.my -- 504
			input.mx = touch.aimX -- 505
			input.my = touch.aimY -- 506
			input.inside = true -- 507
		else -- 507
			input.mdx = 0 -- 509
			input.mdy = 0 -- 510
			input.inside = touch.uiInside -- 511
		end -- 511
		return -- 513
	end -- 513
	if input.inputMode == "gamepad" then -- 516
		if gp.hasAim then -- 517
			input.mdx = gp.aimX - input.mx -- 518
			input.mdy = gp.aimY - input.my -- 519
			input.mx = gp.aimX -- 520
			input.my = gp.aimY -- 521
			input.inside = true -- 522
		else -- 522
			input.mdx = 0 -- 524
			input.mdy = 0 -- 525
			input.inside = false -- 526
		end -- 526
		input.uiX = input.mx -- 528
		input.uiY = input.my -- 529
		input.uiDx = 0 -- 530
		input.uiDy = 0 -- 531
		input.uiInside = false -- 532
		input.uiHeld = false -- 533
		input.uiPressed = false -- 534
		input.uiReleased = false -- 535
		input.uiRightPressed = false -- 536
		return -- 537
	end -- 537
	if touch.hasAim then -- 540
		input.mdx = touch.aimX - input.mx -- 541
		input.mdy = touch.aimY - input.my -- 542
		input.mx = touch.aimX -- 543
		input.my = touch.aimY -- 544
		input.inside = true -- 545
	else -- 545
		input.mdx = 0 -- 547
		input.mdy = 0 -- 548
		input.inside = false -- 549
	end -- 549
	input.uiDx = 0 -- 551
	input.uiDy = 0 -- 552
	input.uiInside = false -- 553
	input.uiHeld = false -- 554
	input.uiPressed = false -- 555
	input.uiReleased = false -- 556
	input.uiRightPressed = false -- 557
end -- 386
____exports.TARGET = { -- 561
	id = "handheld", -- 562
	supportsKbm = false, -- 563
	supportsTouch = true, -- 564
	supportsGamepad = true, -- 565
	supportsPortrait = false, -- 566
	defaultInputMode = "gamepad", -- 567
	supportedModes = {"gamepad", "touch"}, -- 568
	modePrefOrder = HANDHELD_MODE_PREFS, -- 569
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 570
	getPlatformCaps = function(self) -- 575
		local standaloneApk = isStandaloneApk() -- 576
		local cfg = getReleaseConfig() -- 577
		return { -- 578
			kind = "android", -- 579
			target = "handheld", -- 580
			isDesktop = false, -- 581
			isMobile = true, -- 582
			isWeb = false, -- 583
			isStandaloneAndroidApk = standaloneApk, -- 584
			canToggleFullscreen = false, -- 585
			canQuit = standaloneApk, -- 586
			hasBackButton = true, -- 587
			supportsHaptics = type(App.vibrate) == "function", -- 588
			needsAudioUnlock = false, -- 589
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 590
			defaultInputMode = "gamepad" -- 591
		} -- 591
	end, -- 575
	canToggleFullscreen = function(self) -- 595
		return false -- 596
	end, -- 595
	canQuitApp = function(self) -- 599
		return isStandaloneApk() -- 600
	end, -- 599
	isReleaseMode = function(self) -- 603
		local cfg = getReleaseConfig() -- 604
		return cfg ~= nil and cfg.isRelease == true -- 605
	end, -- 603
	computeStageViewport = function(self, fullW, fullH) -- 608
		return computeLandscapeSafeViewport(fullW, fullH) -- 609
	end, -- 608
	triggerHaptics = function(self, seconds, enabled) -- 612
		triggerMobileHaptics(seconds, enabled) -- 613
	end, -- 612
	keyTagFor = function(self, action, mode, layout) -- 616
		return keyTagHandheld(action, mode, layout) -- 617
	end, -- 616
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 620
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 621
	end, -- 620
	adaptHintSentence = function(self, text, mode, layout) -- 624
		return adaptHintSentenceHandheld(text, mode, layout) -- 625
	end, -- 624
	controlsGuideRows = function(self, tab) -- 628
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 629
	end, -- 628
	splashSkipHint = function(self, mode, layout) -- 632
		if mode == "touch" then -- 633
			return "轻触跳过" -- 633
		end -- 633
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 634
	end, -- 632
	titleFooterHint = function(self, mode, layout) -- 637
		if mode == "touch" then -- 638
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 639
		end -- 639
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 643
	end, -- 637
	chapterFooterHint = function(self, mode, confirmTag) -- 646
		if mode == "touch" then -- 647
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 647
		end -- 647
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 648
	end, -- 646
	pauseFooterHint = function(self, mode, layout) -- 651
		if mode == "touch" then -- 652
			return "轻触确认   ·   点「继续游戏」续行" -- 652
		end -- 652
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 653
	end, -- 651
	settingsFooterHint = function(self, mode, layout) -- 656
		if mode == "touch" then -- 657
			return "轻触任意条目切换   ·   设置自动保存" -- 657
		end -- 657
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 658
	end, -- 656
	controlsFooterRightHint = function(self, mode) -- 661
		if mode == "touch" then -- 662
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 662
		end -- 662
		return "LB / RB 或左右切换键位图" -- 663
	end, -- 661
	epilogueFooterHint = function(self, mode, layout) -- 666
		if mode == "touch" then -- 667
			return "轻触任一入口继续" -- 667
		end -- 667
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 668
	end, -- 666
	settingsRows = function(self) -- 671
		return HANDHELD_SETTINGS_ROWS -- 672
	end, -- 671
	settingsPauseLabel = function(self, settings) -- 675
		local pref = settings.modePref -- 676
		return "操控设置 · " .. modePrefLabelOf(pref) -- 677
	end, -- 675
	settingsHeaderTitle = function(self) -- 680
		return "操控与声音" -- 681
	end, -- 680
	settingsHeaderSummary = function(self, activeMode) -- 684
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 685
	end, -- 684
	settingsValueText = function(self, rowId, settings, activeMode) -- 688
		if rowId == "modePref" then -- 689
			local pref = settings.modePref -- 690
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 691
		end -- 691
		if rowId == "aimAssist" then -- 695
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 695
		end -- 695
		if rowId == "gpLayout" then -- 696
			return layoutLabelOf(settings.gamepadLayout) -- 696
		end -- 696
		if rowId == "crouchMode" then -- 697
			return settings.crouchToggle and "点按切换" or "持续按住" -- 697
		end -- 697
		if rowId == "touchOpacity" then -- 698
			return opacityLabelOf(settings.touchOpacity) -- 698
		end -- 698
		if rowId == "touchScale" then -- 699
			return scaleLabelOf(settings.touchScale) -- 699
		end -- 699
		if rowId == "haptics" then -- 700
			return settings.haptics and "开" or "关" -- 700
		end -- 700
		return volumeSettingText(rowId, settings) -- 701
	end, -- 688
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 704
		if rowId == "back" then -- 705
			return "back" -- 705
		end -- 705
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 706
		local wrap = math.abs(delta) >= 2 -- 707
		if rowId == "modePref" then -- 708
			input:cycleModePref(step) -- 709
			return "control" -- 710
		end -- 710
		if rowId == "aimAssist" then -- 712
			settings.aimAssist = not settings.aimAssist -- 713
			saveControlSettings(settings) -- 714
			return "control" -- 715
		end -- 715
		if rowId == "gpLayout" then -- 717
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 718
			input.gamepadLayout = settings.gamepadLayout -- 719
			saveControlSettings(settings) -- 720
			return "control" -- 721
		end -- 721
		if rowId == "crouchMode" then -- 723
			settings.crouchToggle = not settings.crouchToggle -- 724
			saveControlSettings(settings) -- 725
			return "control" -- 726
		end -- 726
		if rowId == "touchOpacity" then -- 728
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 729
			saveControlSettings(settings) -- 730
			return "control" -- 731
		end -- 731
		if rowId == "touchScale" then -- 733
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 734
			saveControlSettings(settings) -- 735
			return "control" -- 736
		end -- 736
		if rowId == "haptics" then -- 738
			settings.haptics = not settings.haptics -- 739
			saveControlSettings(settings) -- 740
			if settings.haptics then -- 741
				input:vibrate(0.018) -- 742
			end -- 742
			return "control" -- 744
		end -- 744
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 746
			return "audio" -- 746
		end -- 746
		return "none" -- 747
	end, -- 704
	createDriver = function(self, settings) -- 750
		return __TS__New(HandheldInputDriver, settings) -- 751
	end -- 750
} -- 750
return ____exports -- 750
