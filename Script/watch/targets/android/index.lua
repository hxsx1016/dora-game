-- [ts]: index.ts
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
local ____touch_core = require("Script.watch.input.touch_core") -- 16
local TouchRouter = ____touch_core.TouchRouter -- 16
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape") -- 17
local TouchControls = ____touch_hud_landscape.TouchControls -- 17
local ____touch_hud_portrait = require("Script.watch.input.touch_hud_portrait") -- 18
local PORTRAIT_TOUCH_DELEGATE = ____touch_hud_portrait.PORTRAIT_TOUCH_DELEGATE -- 18
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 19
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 19
local ____platform_mobile = require("Script.watch.platform_mobile") -- 20
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 20
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 20
local ____controls_config = require("Script.watch.controls_config") -- 21
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 22
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 23
local applyVolumeSetting = ____controls_config.applyVolumeSetting -- 24
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 25
local layoutLabelOf = ____controls_config.layoutLabelOf -- 26
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 27
local nextStepValue = ____controls_config.nextStepValue -- 28
local opacityLabelOf = ____controls_config.opacityLabelOf -- 29
local saveControlSettings = ____controls_config.saveControlSettings -- 30
local scaleLabelOf = ____controls_config.scaleLabelOf -- 31
local volumeSettingText = ____controls_config.volumeSettingText -- 32
local ____target_types = require("Script.watch.target_types") -- 35
local getReleaseConfig = ____target_types.getReleaseConfig -- 49
local ANDROID_MODE_PREFS = {"auto", "touch", "gamepad"} -- 52
local ANDROID_SETTINGS_ROWS = { -- 54
	{id = "modePref", title = "操作模式"}, -- 55
	{id = "aimAssist", title = "瞄准磁吸"}, -- 56
	{id = "gpLayout", title = "手柄确认键"}, -- 57
	{id = "crouchMode", title = "手柄蹲伏方式"}, -- 58
	{id = "touchOpacity", title = "触控按键透度"}, -- 59
	{id = "touchScale", title = "触控按键大小"}, -- 60
	{id = "haptics", title = "触觉震动反馈"}, -- 61
	{id = "masterVol", title = "主音量"}, -- 62
	{id = "bgmVol", title = "音乐音量"}, -- 63
	{id = "sfxVol", title = "音效与环境"}, -- 64
	{id = "voiceVol", title = "人声音量"}, -- 65
	{id = "back", title = "返回暂歇菜单"} -- 66
} -- 66
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 横屏全屏 / 竖屏掌机台", soldierRows = { -- 69
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 72
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 73
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 74
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 75
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 76
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 77
}, childRows = { -- 79
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 80
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 81
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 82
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 83
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 84
	{"右上暂歇 / 竖屏", "顶栏随时暂歇，竖屏自动展掌机台"} -- 85
}} -- 85
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 全平台通用", soldierRows = { -- 89
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 92
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 93
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 94
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 95
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 96
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 97
}, childRows = { -- 99
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 100
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 101
	{"A 键", "跳跃攀上石阶与矮台"}, -- 102
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 103
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 104
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 105
}} -- 105
local function isStandaloneApk() -- 109
	local cfg = getReleaseConfig() -- 110
	return cfg ~= nil and cfg.platform == "Android" -- 111
end -- 109
local function keyTagAndroid(action, mode, layout) -- 114
	if mode == "gamepad" then -- 115
		local confirmBtn = layout == "nintendo" and "B" or "A" -- 116
		local backBtn = layout == "nintendo" and "A" or "B" -- 117
		if action == "interact" then -- 118
			return "Y / RB" -- 118
		end -- 118
		if action == "jump" then -- 119
			return "A" -- 119
		end -- 119
		if action == "crouch" then -- 120
			return "B" -- 120
		end -- 120
		if action == "cover" then -- 121
			return "LT / LB" -- 121
		end -- 121
		if action == "fire" then -- 122
			return "RT / X" -- 122
		end -- 122
		if action == "aim" then -- 123
			return "RT / X" -- 123
		end -- 123
		if action == "pause" then -- 124
			return "START" -- 124
		end -- 124
		if action == "retry" then -- 125
			return "长按 BACK" -- 125
		end -- 125
		if action == "confirm" then -- 126
			return confirmBtn -- 126
		end -- 126
		if action == "back" then -- 127
			return backBtn -- 127
		end -- 127
		return "L3" -- 128
	end -- 128
	if action == "interact" then -- 130
		return "点按" -- 130
	end -- 130
	if action == "jump" then -- 131
		return "跳/滚" -- 131
	end -- 131
	if action == "crouch" then -- 132
		return "蹲伏" -- 132
	end -- 132
	if action == "cover" then -- 133
		return "掩体" -- 133
	end -- 133
	if action == "fire" then -- 134
		return "开火" -- 134
	end -- 134
	if action == "aim" then -- 135
		return "拖投瓶" -- 135
	end -- 135
	if action == "pause" then -- 136
		return "暂歇" -- 136
	end -- 136
	if action == "retry" then -- 137
		return "重试" -- 137
	end -- 137
	if action == "confirm" then -- 138
		return "点选" -- 138
	end -- 138
	if action == "back" then -- 139
		return "返回" -- 139
	end -- 139
	return "穿梭" -- 140
end -- 114
local function adaptWorldKeyTagAndroid(rawKeyTag, mode) -- 143
	if mode == "gamepad" then -- 144
		if rawKeyTag == "E" then -- 145
			return "Y" -- 145
		end -- 145
		if rawKeyTag == "按住 E" then -- 146
			return "按住 Y" -- 146
		end -- 146
		if rawKeyTag == "松开再按住 E" then -- 147
			return "松开再按 Y" -- 147
		end -- 147
		if rawKeyTag == "按住 E + D" then -- 148
			return "按住 Y + 右" -- 148
		end -- 148
		if rawKeyTag == "E 握柄 + D" then -- 149
			return "Y 握柄 + 右" -- 149
		end -- 149
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 150
			return "RT / X" -- 150
		end -- 150
		if rawKeyTag == "按住 F" then -- 151
			return "按住 RT" -- 151
		end -- 151
		if rawKeyTag == "松开 F" then -- 152
			return "松开 RT" -- 152
		end -- 152
		if rawKeyTag == "按住 Ctrl" then -- 153
			return "按住 B" -- 153
		end -- 153
		if rawKeyTag == "按住 Shift" then -- 154
			return "按住 LT" -- 154
		end -- 154
		if rawKeyTag == "连线" then -- 155
			return "摇杆/触屏连线" -- 155
		end -- 155
		if rawKeyTag == "→" then -- 156
			return "右推摇杆" -- 156
		end -- 156
		return rawKeyTag -- 157
	end -- 157
	if rawKeyTag == "E" then -- 159
		return "轻触" -- 159
	end -- 159
	if rawKeyTag == "按住 E" then -- 160
		return "长按交互" -- 160
	end -- 160
	if rawKeyTag == "松开再按住 E" then -- 161
		return "松开再长按" -- 161
	end -- 161
	if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 162
		return "点推车+摇杆" -- 162
	end -- 162
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 163
		return "开火" -- 163
	end -- 163
	if rawKeyTag == "按住 F" then -- 164
		return "拖投瓶" -- 164
	end -- 164
	if rawKeyTag == "松开 F" then -- 165
		return "松手投" -- 165
	end -- 165
	if rawKeyTag == "按住 Ctrl" then -- 166
		return "点蹲伏" -- 166
	end -- 166
	if rawKeyTag == "按住 Shift" then -- 167
		return "点掩体" -- 167
	end -- 167
	if rawKeyTag == "连线" then -- 168
		return "一笔划连" -- 168
	end -- 168
	return rawKeyTag -- 169
end -- 143
local function adaptHintSentenceAndroid(text, mode, layout) -- 172
	if text == "" then -- 173
		return text -- 173
	end -- 173
	if mode == "gamepad" then -- 174
		local backBtn = layout == "nintendo" and "A" or "B" -- 175
		return table.concat( -- 176
			__TS__StringSplit( -- 176
				table.concat( -- 176
					__TS__StringSplit( -- 176
						table.concat( -- 176
							__TS__StringSplit( -- 176
								table.concat( -- 176
									__TS__StringSplit( -- 176
										table.concat( -- 176
											__TS__StringSplit( -- 176
												table.concat( -- 176
													__TS__StringSplit( -- 176
														table.concat( -- 176
															__TS__StringSplit( -- 176
																table.concat( -- 176
																	__TS__StringSplit( -- 176
																		table.concat( -- 176
																			__TS__StringSplit( -- 176
																				table.concat( -- 176
																					__TS__StringSplit( -- 176
																						table.concat( -- 176
																							__TS__StringSplit( -- 176
																								table.concat( -- 176
																									__TS__StringSplit( -- 176
																										table.concat( -- 176
																											__TS__StringSplit( -- 176
																												table.concat( -- 176
																													__TS__StringSplit( -- 176
																														table.concat( -- 176
																															__TS__StringSplit( -- 176
																																table.concat( -- 176
																																	__TS__StringSplit( -- 176
																																		table.concat( -- 176
																																			__TS__StringSplit( -- 176
																																				table.concat( -- 176
																																					__TS__StringSplit( -- 176
																																						table.concat( -- 176
																																							__TS__StringSplit( -- 176
																																								table.concat( -- 176
																																									__TS__StringSplit( -- 176
																																										table.concat( -- 176
																																											__TS__StringSplit(text, "[SHIFT]"), -- 176
																																											"[LT/LB]" -- 177
																																										), -- 177
																																										"[CTRL]" -- 178
																																									), -- 178
																																									"[B]" -- 178
																																								), -- 178
																																								"[E]+[D]" -- 179
																																							), -- 179
																																							"[Y]+右推" -- 179
																																						), -- 179
																																						"[E]" -- 180
																																					), -- 180
																																					"[Y]" -- 180
																																				), -- 180
																																				"[F]" -- 181
																																			), -- 181
																																			"[RT/X]" -- 181
																																		), -- 181
																																		"[SPACE]" -- 182
																																	), -- 182
																																	"[A]" -- 182
																																), -- 182
																																"[W/S]" -- 183
																															), -- 183
																															"左摇杆上下" -- 183
																														), -- 183
																														"[A/D]" -- 184
																													), -- 184
																													"左摇杆左右" -- 184
																												), -- 184
																												"[W]" -- 185
																											), -- 185
																											"左摇杆向上" -- 185
																										), -- 185
																										"[S]" -- 186
																									), -- 186
																									"左摇杆向下" -- 186
																								), -- 186
																								"[ESC]" -- 187
																							), -- 187
																							"[START]" -- 187
																						), -- 187
																						"[R]" -- 188
																					), -- 188
																					"长按 [BACK]" -- 188
																				), -- 188
																				"鼠标瞄准，左键发射火铳" -- 189
																			), -- 189
																			"右摇杆瞄准，按 [RT/X] 发射火铳" -- 189
																		), -- 189
																		"左键先手击倒" -- 190
																	), -- 190
																	"按 [RT/X] 先手击倒" -- 190
																), -- 190
																"左键发射火铳" -- 191
															), -- 191
															"按 [RT/X] 发射火铳" -- 191
														), -- 191
														"左键发铳" -- 192
													), -- 192
													"按 [RT/X] 发铳" -- 192
												), -- 192
												"按 E 再次启程" -- 193
											), -- 193
											"按 Y 再次启程" -- 193
										), -- 193
										"按住 E" -- 194
									), -- 194
									"按住 Y" -- 194
								), -- 194
								"方向键" -- 195
							), -- 195
							"左摇杆" -- 195
						), -- 195
						"Esc 暂歇" -- 196
					), -- 196
					"START 暂歇" -- 196
				), -- 196
				"返回" -- 197
			), -- 197
			("按 " .. backBtn) .. " 返回" or "," -- 197
		) -- 197
	end -- 197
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
																																																														__TS__StringSplit(text, "按住 [E]+[D]"), -- 199
																																																														"点按推/拉车并推摇杆" -- 200
																																																													), -- 200
																																																													"[E]+[D]" -- 201
																																																												), -- 201
																																																												"推/拉车并推摇杆" -- 201
																																																											), -- 201
																																																											"速按 [CTRL]" -- 202
																																																										), -- 202
																																																										"点按「蹲伏」" -- 202
																																																									), -- 202
																																																									"按住 [CTRL]" -- 203
																																																								), -- 203
																																																								"点按「蹲伏」" -- 203
																																																							), -- 203
																																																							"按 [CTRL]" -- 204
																																																						), -- 204
																																																						"点按「蹲伏」" -- 204
																																																					), -- 204
																																																					"[CTRL]" -- 205
																																																				), -- 205
																																																				"「蹲伏」" -- 205
																																																			), -- 205
																																																			"按住 [SHIFT]" -- 206
																																																		), -- 206
																																																		"点按「轻步/掩体」" -- 206
																																																	), -- 206
																																																	"[SHIFT]" -- 207
																																																), -- 207
																																																"「轻步/掩体」" -- 207
																																															), -- 207
																																															"按住 [F]" -- 208
																																														), -- 208
																																														"按住「投瓶」拖拽" -- 208
																																													), -- 208
																																													"[F]" -- 209
																																												), -- 209
																																												"「投瓶」" -- 209
																																											), -- 209
																																											"按住 E" -- 210
																																										), -- 210
																																										"长按「交互」" -- 210
																																									), -- 210
																																									"按 [E]" -- 211
																																								), -- 211
																																								"点按「交互」" -- 211
																																							), -- 211
																																							"[E]" -- 212
																																						), -- 212
																																						"「交互」" -- 212
																																					), -- 212
																																					"方向键" -- 213
																																				), -- 213
																																				"左下摇杆" -- 213
																																			), -- 213
																																			"按 [ESC]" -- 214
																																		), -- 214
																																		"轻触右上「暂歇」" -- 214
																																	), -- 214
																																	"[ESC]" -- 215
																																), -- 215
																																"右上「暂歇」" -- 215
																															), -- 215
																															"按 [SPACE]" -- 216
																														), -- 216
																														"点按「翻滚/跳跃」" -- 216
																													), -- 216
																													"[SPACE]" -- 217
																												), -- 217
																												"「翻滚/跳跃」" -- 217
																											), -- 217
																											"按 [R]" -- 218
																										), -- 218
																										"在暂歇菜单重试" -- 218
																									), -- 218
																									"[A/D]" -- 219
																								), -- 219
																								"左下摇杆" -- 219
																							), -- 219
																							"[W/S]" -- 220
																						), -- 220
																						"摇杆上下" -- 220
																					), -- 220
																					"[W]" -- 221
																				), -- 221
																				"摇杆向上" -- 221
																			), -- 221
																			"[S]" -- 222
																		), -- 222
																		"摇杆向下" -- 222
																	), -- 222
																	"鼠标瞄准，左键发射火铳" -- 223
																), -- 223
																"点屏或拖「开火」发射火铳" -- 223
															), -- 223
															"左键先手击倒" -- 224
														), -- 224
														"点屏或「开火」先手击倒" -- 224
													), -- 224
													"左键发射火铳" -- 225
												), -- 225
												"点屏或「开火」发射火铳" -- 225
											), -- 225
											"左键发铳" -- 226
										), -- 226
										"点屏或「开火」发铳" -- 226
									), -- 226
									"左键" -- 227
								), -- 227
								"点屏或「开火」" -- 227
							), -- 227
							"鼠标" -- 228
						), -- 228
						"触屏" -- 228
					), -- 228
					"按 E 再次启程" -- 229
				), -- 229
				"轻触屏幕再次启程" -- 229
			), -- 229
			"Esc 暂歇" -- 230
		), -- 230
		"轻触右上暂歇" -- 230
	) -- 230
end -- 172
local AndroidInputDriver = __TS__Class() -- 233
AndroidInputDriver.name = "AndroidInputDriver" -- 233
function AndroidInputDriver.prototype.____constructor(self, settings) -- 240
	self.defaultMode = "touch" -- 234
	self.settings = settings -- 241
	if settings.modePref == "kbm" then -- 242
		settings.modePref = "auto" -- 243
	end -- 243
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = true}) -- 245
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 249
end -- 240
function AndroidInputDriver.prototype.attach(self, parent, _hooks) -- 252
	self.touchRouter:attach(parent) -- 253
	self.gamepadRouter:attach(parent) -- 254
	if self.touchControls == nil then -- 255
		self.touchControls = __TS__New(TouchControls, parent, PORTRAIT_TOUCH_DELEGATE) -- 256
	end -- 256
end -- 252
function AndroidInputDriver.prototype.syncFrame(self, ctx) -- 260
	local vp = ctx.viewport -- 261
	local p = ctx.play -- 262
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 263
	local gameplayActive = isPlayMode -- 264
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 265
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 267
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 268
	local talentOfferCount = #ctx.storyTalentBoxes -- 269
	local ____temp_0 -- 270
	if isPlayMode and p ~= nil then -- 270
		____temp_0 = isCutsceneBlockingPlay(p) -- 270
	else -- 270
		____temp_0 = false -- 270
	end -- 270
	local cutsceneBlocking = ____temp_0 -- 270
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 271
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 272
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 273
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 275
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 277
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 280
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 283
	if self.touchControls ~= nil then -- 287
		local pref = self.settings.modePref -- 288
		self.touchControls:syncContext({ -- 289
			viewport = vp, -- 290
			mode = ctx.mode, -- 291
			screen = ctx.screen, -- 292
			play = p, -- 293
			run = ctx.run, -- 294
			cam = ctx.cam, -- 295
			router = self.touchRouter, -- 296
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 297
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 298
			allowMouseOnOverlay = false, -- 299
			showWebTopPills = false, -- 300
			canToggleFullscreen = false, -- 301
			assistHintsEnabled = ctx.assistHintsEnabled, -- 302
			isMuted = ctx.isMuted, -- 303
			isFullscreen = false, -- 304
			storyTalentBoxes = ctx.storyTalentBoxes, -- 305
			escortDeathBoxes = ctx.escortDeathBoxes, -- 306
			ledgerOpen = ctx.ledgerOpen, -- 307
			ledgerBox = ctx.ledgerBox, -- 308
			talentToggleBox = ctx.talentToggleBox, -- 309
			reloadWheelLayout = ctx.reloadWheelLayout, -- 310
			craftSelectedIdx = ctx.craftSelectedIdx, -- 311
			enemyTargets = enemyTargets, -- 312
			dt = ctx.dt -- 313
		}) -- 313
	end -- 313
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 317
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 318
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 319
	local gpCtx = { -- 321
		stageW = vp.stageW, -- 322
		stageH = vp.stageH, -- 323
		uiScale = vp.uiScale, -- 324
		modal = modal, -- 325
		gameplayActive = gameplayActive, -- 326
		reloadActive = reloadActive, -- 327
		craftActive = craftActive, -- 328
		talentOfferCount = talentOfferCount, -- 329
		childMode = p ~= nil and p.childMode, -- 330
		allowDepth = allowDepth, -- 331
		canShoot = canShoot, -- 332
		canBottleAim = canBottleAim, -- 333
		playerRolling = p ~= nil and p.player.rollT > 0, -- 334
		inLowArch = inLowArch, -- 335
		inTowerEnd = inTowerEnd, -- 336
		playerFacing = p ~= nil and p.player.facing or 1, -- 337
		playerScreenX = playerScreenX, -- 338
		playerScreenY = playerScreenY, -- 339
		enemyTargets = enemyTargets -- 340
	} -- 340
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 342
end -- 260
function AndroidInputDriver.prototype.renderOverlay(self) -- 345
	local ____opt_5 = self.touchControls -- 346
	if ____opt_5 ~= nil then -- 346
		____opt_5:render(self.touchRouter) -- 346
	end -- 346
end -- 345
function AndroidInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 349
	self.touchRouter:releaseAll(keepTouchToggles) -- 350
	self.gamepadRouter:clearTransient() -- 351
end -- 349
function AndroidInputDriver.prototype.vibrate(self, seconds) -- 354
	self.touchRouter:vibrate(seconds) -- 355
end -- 354
function AndroidInputDriver.prototype.onInputModeChanged(self, mode) -- 358
	if mode ~= "touch" then -- 359
		self.touchRouter:releaseAll(false) -- 360
	end -- 360
end -- 358
function AndroidInputDriver.prototype.shouldShowTouchControls(self, input, vp) -- 364
	if vp.isPortrait then -- 365
		return true -- 365
	end -- 365
	if self.settings.modePref == "touch" then -- 366
		return true -- 366
	end -- 366
	if self.settings.modePref == "gamepad" then -- 367
		return false -- 367
	end -- 367
	return input.inputMode == "touch" -- 368
end -- 364
function AndroidInputDriver.prototype.getTouchRouter(self) -- 371
	return self.touchRouter -- 372
end -- 371
function AndroidInputDriver.prototype.getGamepadRouter(self) -- 375
	return self.gamepadRouter -- 376
end -- 375
function AndroidInputDriver.prototype.getTouchControls(self) -- 379
	return self.touchControls -- 380
end -- 379
function AndroidInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 383
	self.touchRouter:injectTouch( -- 384
		phase, -- 384
		id, -- 384
		x, -- 384
		y, -- 384
		fromMouse == true -- 384
	) -- 384
end -- 383
function AndroidInputDriver.prototype.setGamepadSim(self, state) -- 387
	self.gamepadRouter:setSimulatedState(state) -- 388
end -- 387
function AndroidInputDriver.prototype.pollInto(self, input) -- 391
	input.gamepadLayout = self.settings.gamepadLayout -- 392
	local touch = self.touchRouter:consumeSnapshot() -- 393
	local gp = self.gamepadRouter:consumeSnapshot() -- 394
	if gp.hadGamepadInput or touch.hadRealTouch then -- 396
		input.userInteracted = true -- 397
	end -- 397
	local pref = self.settings.modePref -- 401
	if pref == "gamepad" or pref == "touch" then -- 402
		input:setInputMode(pref) -- 403
	elseif gp.hadGamepadInput then -- 404
		input:setInputMode("gamepad") -- 405
	elseif touch.hadGameplayTouch then -- 406
		input:setInputMode("touch") -- 407
	elseif input.inputMode == "kbm" then -- 408
		input:setInputMode("touch") -- 409
	end -- 409
	input.moveX = gp.moveX ~= 0 and gp.moveX or touch.moveX -- 412
	input.moveY = gp.moveY ~= 0 and gp.moveY or touch.moveY -- 413
	input:applyKeyHeld( -- 414
		gp.jumpHeld or touch.jumpHeld, -- 415
		gp.crouchHeld or touch.crouchHeld, -- 416
		gp.coverHeld or touch.coverHeld, -- 417
		gp.interactHeld or touch.interactHeld, -- 418
		gp.aimHeld or touch.aimHeld, -- 419
		gp.fireHeld or touch.fireHeld, -- 420
		gp.flareHeld, -- 421
		false, -- 422
		false, -- 423
		false, -- 424
		false -- 425
	) -- 425
	input:resetFrameSignals() -- 428
	if gp.jumpPressed then -- 430
		input.jump.pressed = true -- 430
	end -- 430
	if gp.crouchPressed then -- 431
		input.crouch.pressed = true -- 431
	end -- 431
	if gp.interactPressed then -- 432
		input.interact.pressed = true -- 432
	end -- 432
	if gp.aimPressed then -- 433
		input.aim.pressed = true -- 433
	end -- 433
	if gp.firePressed then -- 434
		input.fire.pressed = true -- 434
	end -- 434
	if gp.flarePressed then -- 435
		input.flare.pressed = true -- 435
	end -- 435
	if gp.pausePressed then -- 436
		input.pause.pressed = true -- 436
	end -- 436
	if gp.retryPressed then -- 437
		input.retry.pressed = true -- 437
	end -- 437
	if gp.artifactPressed then -- 438
		input.artifactTogglePressed = true -- 438
	end -- 438
	if gp.anyButtonPressed then -- 439
		input.splashSkipPressed = true -- 439
	end -- 439
	if gp.bottleCanceled then -- 440
		input.bottleCanceled = true -- 441
		input.aim.held = false -- 442
		input.aim.pressed = false -- 443
		input.aim.released = false -- 444
	end -- 444
	input.navUp = gp.navUp -- 446
	input.navDown = gp.navDown -- 447
	input.navLeft = gp.navLeft -- 448
	input.navRight = gp.navRight -- 449
	input.navConfirm = gp.navConfirm -- 450
	input.navBack = gp.navBack -- 451
	input.navPrevTab = gp.navPrevTab -- 452
	input.navNextTab = gp.navNextTab -- 453
	input.reloadDirCol = gp.reloadDirCol -- 454
	input.reloadDirRow = gp.reloadDirRow -- 455
	input.reloadStepEdge = gp.reloadStepEdge -- 456
	input.reloadAutoStep = gp.reloadAutoStep -- 457
	input.reloadConfirm = gp.reloadConfirm -- 458
	input.reloadReset = gp.reloadReset -- 459
	input.talentDelta = gp.talentDelta -- 460
	input.talentConfirm = gp.talentConfirm -- 461
	input.retryHoldProgress = gp.retryHoldProgress -- 462
	if touch.jumpPressed then -- 464
		input.jump.pressed = true -- 464
	end -- 464
	if touch.interactPressed then -- 465
		input.interact.pressed = true -- 465
	end -- 465
	if touch.firePressed then -- 466
		input.fire.pressed = true -- 466
	end -- 466
	if touch.flarePressed then -- 467
		input.flare.pressed = true -- 467
	end -- 467
	if touch.pausePressed then -- 468
		input.pause.pressed = true -- 468
	end -- 468
	if touch.retryPressed then -- 469
		input.retry.pressed = true -- 469
	end -- 469
	if touch.artifactPressed then -- 470
		input.artifactTogglePressed = true -- 470
	end -- 470
	if touch.mutePressed then -- 471
		input.muteTogglePressed = true -- 471
	end -- 471
	if touch.anyTapBegan then -- 472
		input.splashSkipPressed = true -- 472
	end -- 472
	if touch.zoneTap ~= "" then -- 473
		input.touchZoneTap = touch.zoneTap -- 473
	end -- 473
	if touch.navUp then -- 474
		input.navUp = true -- 474
	end -- 474
	if touch.navDown then -- 475
		input.navDown = true -- 475
	end -- 475
	if touch.navLeft then -- 476
		input.navLeft = true -- 476
	end -- 476
	if touch.navRight then -- 477
		input.navRight = true -- 477
	end -- 477
	if touch.navConfirm then -- 478
		input.navConfirm = true -- 478
	end -- 478
	if touch.navBack then -- 479
		input.navBack = true -- 479
	end -- 479
	if touch.bottleCanceled then -- 480
		input.bottleCanceled = true -- 481
		input.aim.held = false -- 482
		input.aim.pressed = false -- 483
		input.aim.released = false -- 484
	end -- 484
	input.craftConfirm = input.navConfirm -- 487
	input.craftCancel = input.navBack -- 488
	input.frameInteractPressed = input.interact.pressed -- 489
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 491
		input.uiX = touch.uiX -- 492
		input.uiY = touch.uiY -- 493
		input.uiDx = touch.uiDx -- 494
		input.uiDy = touch.uiDy -- 495
		input.uiInside = touch.uiInside -- 496
		input.uiHeld = touch.uiHeld -- 497
		input.uiPressed = touch.uiPressed -- 498
		input.uiReleased = touch.uiReleased -- 499
		input.uiRightPressed = false -- 500
		if touch.uiHeld or touch.uiPressed then -- 501
			input.mdx = touch.uiDx -- 502
			input.mdy = touch.uiDy -- 503
			input.mx = touch.uiX -- 504
			input.my = touch.uiY -- 505
			input.inside = true -- 506
		elseif touch.hasAim then -- 507
			input.mdx = touch.aimX - input.mx -- 508
			input.mdy = touch.aimY - input.my -- 509
			input.mx = touch.aimX -- 510
			input.my = touch.aimY -- 511
			input.inside = true -- 512
		else -- 512
			input.mdx = 0 -- 514
			input.mdy = 0 -- 515
			input.inside = touch.uiInside -- 516
		end -- 516
		return -- 518
	end -- 518
	if input.inputMode == "gamepad" then -- 521
		if gp.hasAim then -- 522
			input.mdx = gp.aimX - input.mx -- 523
			input.mdy = gp.aimY - input.my -- 524
			input.mx = gp.aimX -- 525
			input.my = gp.aimY -- 526
			input.inside = true -- 527
		else -- 527
			input.mdx = 0 -- 529
			input.mdy = 0 -- 530
			input.inside = false -- 531
		end -- 531
		input.uiX = input.mx -- 533
		input.uiY = input.my -- 534
		input.uiDx = 0 -- 535
		input.uiDy = 0 -- 536
		input.uiInside = false -- 537
		input.uiHeld = false -- 538
		input.uiPressed = false -- 539
		input.uiReleased = false -- 540
		input.uiRightPressed = false -- 541
		return -- 542
	end -- 542
	if touch.hasAim then -- 545
		input.mdx = touch.aimX - input.mx -- 546
		input.mdy = touch.aimY - input.my -- 547
		input.mx = touch.aimX -- 548
		input.my = touch.aimY -- 549
		input.inside = true -- 550
	else -- 550
		input.mdx = 0 -- 552
		input.mdy = 0 -- 553
		input.inside = false -- 554
	end -- 554
	input.uiDx = 0 -- 556
	input.uiDy = 0 -- 557
	input.uiInside = false -- 558
	input.uiHeld = false -- 559
	input.uiPressed = false -- 560
	input.uiReleased = false -- 561
	input.uiRightPressed = false -- 562
end -- 391
____exports.TARGET = { -- 566
	id = "android", -- 567
	supportsKbm = false, -- 568
	supportsTouch = true, -- 569
	supportsGamepad = true, -- 570
	supportsPortrait = true, -- 571
	defaultInputMode = "touch", -- 572
	supportedModes = {"touch", "gamepad"}, -- 573
	modePrefOrder = ANDROID_MODE_PREFS, -- 574
	controlsGuideTabs = {{mode = "touch", label = "触屏"}, {mode = "gamepad", label = "手柄"}}, -- 575
	getPlatformCaps = function(self) -- 580
		local standaloneApk = isStandaloneApk() -- 581
		local cfg = getReleaseConfig() -- 582
		return { -- 583
			kind = "android", -- 584
			target = "android", -- 585
			isDesktop = false, -- 586
			isMobile = true, -- 587
			isWeb = false, -- 588
			isStandaloneAndroidApk = standaloneApk, -- 589
			canToggleFullscreen = false, -- 590
			canQuit = standaloneApk, -- 591
			hasBackButton = true, -- 592
			supportsHaptics = type(App.vibrate) == "function", -- 593
			needsAudioUnlock = false, -- 594
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 595
			defaultInputMode = "touch" -- 596
		} -- 596
	end, -- 580
	canToggleFullscreen = function(self) -- 600
		return false -- 601
	end, -- 600
	canQuitApp = function(self) -- 604
		return isStandaloneApk() -- 605
	end, -- 604
	isReleaseMode = function(self) -- 608
		local cfg = getReleaseConfig() -- 609
		return cfg ~= nil and cfg.isRelease == true -- 610
	end, -- 608
	computeStageViewport = function(self, fullW, fullH) -- 613
		return computeAdaptiveViewport(fullW, fullH) -- 614
	end, -- 613
	triggerHaptics = function(self, seconds, enabled) -- 617
		triggerMobileHaptics(seconds, enabled) -- 618
	end, -- 617
	keyTagFor = function(self, action, mode, layout) -- 621
		return keyTagAndroid(action, mode, layout) -- 622
	end, -- 621
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 625
		return adaptWorldKeyTagAndroid(rawKeyTag, mode) -- 626
	end, -- 625
	adaptHintSentence = function(self, text, mode, layout) -- 629
		return adaptHintSentenceAndroid(text, mode, layout) -- 630
	end, -- 629
	controlsGuideRows = function(self, tab) -- 633
		return tab == "gamepad" and GUIDE_GAMEPAD or GUIDE_TOUCH -- 634
	end, -- 633
	splashSkipHint = function(self, mode, layout) -- 637
		if mode == "gamepad" then -- 638
			return keyTagAndroid("confirm", "gamepad", layout) .. " / START  跳过" -- 639
		end -- 639
		return "轻触跳过" -- 641
	end, -- 637
	titleFooterHint = function(self, mode, layout) -- 644
		if mode == "gamepad" then -- 645
			return ("左摇杆 / 十字键择项   ·   " .. keyTagAndroid("confirm", "gamepad", layout)) .. " 或点选启程" -- 646
		end -- 646
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 648
	end, -- 644
	chapterFooterHint = function(self, mode, confirmTag) -- 653
		if mode == "gamepad" then -- 654
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 655
		end -- 655
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 657
	end, -- 653
	pauseFooterHint = function(self, mode, layout) -- 660
		if mode == "gamepad" then -- 661
			return ((keyTagAndroid("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagAndroid("confirm", "gamepad", layout)) .. " 确认" -- 662
		end -- 662
		return "轻触确认   ·   点「继续游戏」续行" -- 664
	end, -- 660
	settingsFooterHint = function(self, mode, layout) -- 667
		if mode == "gamepad" then -- 668
			return ((("左右或 " .. keyTagAndroid("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagAndroid("back", "gamepad", layout)) .. " 返回暂停" -- 669
		end -- 669
		return "轻触任意条目切换   ·   设置自动保存" -- 671
	end, -- 667
	controlsFooterRightHint = function(self, mode) -- 674
		if mode == "gamepad" then -- 675
			return "LB / RB 或左右切换键位图" -- 675
		end -- 675
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 676
	end, -- 674
	epilogueFooterHint = function(self, mode, layout) -- 679
		if mode == "gamepad" then -- 680
			return ((keyTagAndroid("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagAndroid("back", "gamepad", layout)) .. " 返回标题" -- 681
		end -- 681
		return "轻触任一入口继续" -- 683
	end, -- 679
	settingsRows = function(self) -- 686
		return ANDROID_SETTINGS_ROWS -- 687
	end, -- 686
	settingsPauseLabel = function(self, settings) -- 690
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 691
	end, -- 690
	settingsHeaderTitle = function(self) -- 694
		return "操控与声音" -- 695
	end, -- 694
	settingsHeaderSummary = function(self, activeMode) -- 698
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 699
	end, -- 698
	settingsValueText = function(self, rowId, settings, activeMode) -- 702
		if rowId == "modePref" then -- 703
			local pref = settings.modePref -- 704
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 705
		end -- 705
		if rowId == "aimAssist" then -- 709
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 709
		end -- 709
		if rowId == "gpLayout" then -- 710
			return layoutLabelOf(settings.gamepadLayout) -- 710
		end -- 710
		if rowId == "crouchMode" then -- 711
			return settings.crouchToggle and "点按切换" or "持续按住" -- 711
		end -- 711
		if rowId == "touchOpacity" then -- 712
			return opacityLabelOf(settings.touchOpacity) -- 712
		end -- 712
		if rowId == "touchScale" then -- 713
			return scaleLabelOf(settings.touchScale) -- 713
		end -- 713
		if rowId == "haptics" then -- 714
			return settings.haptics and "开" or "关" -- 714
		end -- 714
		return volumeSettingText(rowId, settings) -- 715
	end, -- 702
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 718
		if rowId == "back" then -- 719
			return "back" -- 719
		end -- 719
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 720
		local wrap = math.abs(delta) >= 2 -- 721
		if rowId == "modePref" then -- 722
			input:cycleModePref(step) -- 723
			return "control" -- 724
		end -- 724
		if rowId == "aimAssist" then -- 726
			settings.aimAssist = not settings.aimAssist -- 727
			saveControlSettings(settings) -- 728
			return "control" -- 729
		end -- 729
		if rowId == "gpLayout" then -- 731
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 732
			input.gamepadLayout = settings.gamepadLayout -- 733
			saveControlSettings(settings) -- 734
			return "control" -- 735
		end -- 735
		if rowId == "crouchMode" then -- 737
			settings.crouchToggle = not settings.crouchToggle -- 738
			saveControlSettings(settings) -- 739
			return "control" -- 740
		end -- 740
		if rowId == "touchOpacity" then -- 742
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 743
			saveControlSettings(settings) -- 744
			return "control" -- 745
		end -- 745
		if rowId == "touchScale" then -- 747
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 748
			saveControlSettings(settings) -- 749
			return "control" -- 750
		end -- 750
		if rowId == "haptics" then -- 752
			settings.haptics = not settings.haptics -- 753
			saveControlSettings(settings) -- 754
			if settings.haptics then -- 755
				input:vibrate(0.018) -- 756
			end -- 756
			return "control" -- 758
		end -- 758
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 760
			return "audio" -- 760
		end -- 760
		return "none" -- 761
	end, -- 718
	createDriver = function(self, settings) -- 764
		return __TS__New(AndroidInputDriver, settings) -- 765
	end -- 764
} -- 764
return ____exports -- 764
