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
	{id = "assistHints", title = "按键辅助"}, -- 70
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
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 272
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 274
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 275
	local talentOfferCount = #ctx.storyTalentBoxes -- 276
	local ____temp_0 -- 277
	if isPlayMode and p ~= nil then -- 277
		____temp_0 = isCutsceneBlockingPlay(p) -- 277
	else -- 277
		____temp_0 = false -- 277
	end -- 277
	local cutsceneBlocking = ____temp_0 -- 277
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 278
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 279
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 280
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 282
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 284
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 287
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 290
	self.lastSyncCtx = ctx -- 294
	self.lastEnemyTargets = enemyTargets -- 295
	self:syncTouchOverlay(ctx) -- 296
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 298
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 299
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 300
	local gpCtx = { -- 302
		stageW = vp.stageW, -- 303
		stageH = vp.stageH, -- 304
		uiScale = vp.uiScale, -- 305
		modal = modal, -- 306
		gameplayActive = gameplayActive, -- 307
		reloadActive = reloadActive, -- 308
		craftActive = craftActive, -- 309
		talentOfferCount = talentOfferCount, -- 310
		childMode = p ~= nil and p.childMode, -- 311
		allowDepth = allowDepth, -- 312
		canShoot = canShoot, -- 313
		canBottleAim = canBottleAim, -- 314
		playerRolling = p ~= nil and p.player.rollT > 0, -- 315
		inLowArch = inLowArch, -- 316
		inTowerEnd = inTowerEnd, -- 317
		playerFacing = p ~= nil and p.player.facing or 1, -- 318
		playerScreenX = playerScreenX, -- 319
		playerScreenY = playerScreenY, -- 320
		enemyTargets = enemyTargets -- 321
	} -- 321
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 323
end -- 267
function HandheldInputDriver.prototype.renderOverlay(self) -- 326
	local ____opt_5 = self.touchControls -- 326
	if ____opt_5 ~= nil then -- 326
		____opt_5:render(self.touchRouter) -- 327
	end -- 327
end -- 326
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 330
	self.touchRouter:releaseAll(keepTouchToggles) -- 331
	self.gamepadRouter:clearTransient() -- 332
end -- 330
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 335
	self.touchRouter:vibrate(seconds) -- 336
end -- 335
function HandheldInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride) -- 339
	if self.touchControls == nil then -- 339
		return -- 341
	end -- 341
	local pref = self.settings.modePref -- 343
	local activeMode = modeOverride or ctx.input.inputMode -- 344
	local modeLocked = pref ~= "auto" -- 345
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused -- 346
	local ____temp_8 -- 347
	if pref == "touch" then -- 347
		____temp_8 = true -- 348
	else -- 348
		local ____temp_7 -- 349
		if pref == "gamepad" then -- 349
			____temp_7 = false -- 349
		else -- 349
			____temp_7 = activeMode == "touch" -- 349
		end -- 349
		____temp_8 = ____temp_7 -- 349
	end -- 349
	local overlayActive = ____temp_8 -- 347
	self.touchControls:syncContext({ -- 350
		viewport = ctx.viewport, -- 351
		mode = ctx.mode, -- 352
		screen = ctx.screen, -- 353
		play = ctx.play, -- 354
		run = ctx.run, -- 355
		cam = ctx.cam, -- 356
		router = self.touchRouter, -- 357
		overlayActive = overlayActive, -- 358
		activeInputMode = activeMode, -- 359
		modeLocked = modeLocked, -- 360
		inMenuScreen = inMenuScreen, -- 361
		allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 362
		allowMouseOnOverlay = false, -- 363
		showWebTopPills = false, -- 364
		canToggleFullscreen = false, -- 365
		assistHintsEnabled = ctx.assistHintsEnabled, -- 366
		isMuted = ctx.isMuted, -- 367
		isFullscreen = false, -- 368
		storyTalentBoxes = ctx.storyTalentBoxes, -- 369
		escortDeathBoxes = ctx.escortDeathBoxes, -- 370
		ledgerOpen = ctx.ledgerOpen, -- 371
		ledgerBox = ctx.ledgerBox, -- 372
		talentToggleBox = ctx.talentToggleBox, -- 373
		hudPauseBox = ctx.hudPauseBox, -- 374
		reloadWheelLayout = ctx.reloadWheelLayout, -- 375
		craftSelectedIdx = ctx.craftSelectedIdx, -- 376
		enemyTargets = self.lastEnemyTargets, -- 377
		dt = dtOverride ~= nil and dtOverride or ctx.dt -- 378
	}) -- 378
end -- 339
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 382
	if mode ~= "touch" then -- 382
		self.touchRouter:releaseAll(false) -- 384
	end -- 384
	if mode ~= "gamepad" then -- 384
		self.gamepadRouter:clearTransient() -- 387
	end -- 387
	if self.lastSyncCtx ~= nil then -- 387
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0) -- 390
	end -- 390
end -- 382
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 394
	if self.settings.modePref == "touch" then -- 394
		return true -- 395
	end -- 395
	if self.settings.modePref == "gamepad" then -- 395
		return false -- 396
	end -- 396
	return input.inputMode == "touch" -- 397
end -- 394
function HandheldInputDriver.prototype.getTouchRouter(self) -- 400
	return self.touchRouter -- 401
end -- 400
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 404
	return self.gamepadRouter -- 405
end -- 404
function HandheldInputDriver.prototype.getTouchControls(self) -- 408
	return self.touchControls -- 409
end -- 408
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 412
	self.touchRouter:injectTouch( -- 413
		phase, -- 413
		id, -- 413
		x, -- 413
		y, -- 413
		fromMouse == true -- 413
	) -- 413
end -- 412
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 416
	self.gamepadRouter:setSimulatedState(state) -- 417
end -- 416
function HandheldInputDriver.prototype.pollInto(self, input) -- 420
	input.gamepadLayout = self.settings.gamepadLayout -- 421
	local touch = self.touchRouter:consumeSnapshot() -- 422
	local gp = self.gamepadRouter:consumeSnapshot() -- 423
	if gp.hadGamepadInput or touch.hadRealTouch then -- 423
		input.userInteracted = true -- 426
	end -- 426
	local pref = self.settings.modePref -- 430
	if pref == "gamepad" or pref == "touch" then -- 430
		input:setInputMode(pref) -- 432
	elseif gp.hadGamepadInput then -- 432
		input:setInputMode("gamepad") -- 434
	elseif touch.hadGameplayTouch then -- 434
		input:setInputMode("touch") -- 436
	elseif input.inputMode == "kbm" then -- 436
		input:setInputMode("gamepad") -- 438
	end -- 438
	local activeMode = input.inputMode -- 441
	local modeLocked = pref ~= "auto" -- 442
	local syncCtx = self.lastSyncCtx -- 443
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused -- 444
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true -- 445
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused -- 446
	local acceptGp = not modeLocked or activeMode == "gamepad" -- 449
	local acceptTouch = not modeLocked or activeMode == "touch" -- 450
	input.moveX = acceptGp and gp.moveX ~= 0 and gp.moveX or (acceptTouch and touch.moveX or 0) -- 452
	input.moveY = acceptGp and gp.moveY ~= 0 and gp.moveY or (acceptTouch and touch.moveY or 0) -- 453
	input:applyKeyHeld( -- 454
		acceptGp and gp.jumpHeld or acceptTouch and touch.jumpHeld, -- 455
		acceptGp and gp.crouchHeld or acceptTouch and touch.crouchHeld, -- 456
		acceptGp and gp.coverHeld or acceptTouch and touch.coverHeld, -- 457
		acceptGp and gp.interactHeld or acceptTouch and touch.interactHeld, -- 458
		acceptGp and gp.aimHeld or acceptTouch and touch.aimHeld, -- 459
		acceptGp and gp.fireHeld or acceptTouch and touch.fireHeld, -- 460
		acceptGp and gp.flareHeld, -- 461
		false, -- 462
		false, -- 463
		false, -- 464
		false -- 465
	) -- 465
	input:resetFrameSignals() -- 468
	if acceptGp then -- 468
		if gp.jumpPressed then -- 468
			input.jump.pressed = true -- 471
		end -- 471
		if gp.crouchPressed then -- 471
			input.crouch.pressed = true -- 472
		end -- 472
		if gp.interactPressed then -- 472
			input.interact.pressed = true -- 473
		end -- 473
		if gp.aimPressed then -- 473
			input.aim.pressed = true -- 474
		end -- 474
		if gp.firePressed then -- 474
			input.fire.pressed = true -- 475
		end -- 475
		if gp.flarePressed then -- 475
			input.flare.pressed = true -- 476
		end -- 476
		if gp.pausePressed then -- 476
			input.pause.pressed = true -- 477
		end -- 477
		if gp.retryPressed then -- 477
			input.retry.pressed = true -- 478
		end -- 478
		if gp.artifactPressed then -- 478
			input.artifactTogglePressed = true -- 479
		end -- 479
		if gp.anyButtonPressed then -- 479
			input.splashSkipPressed = true -- 480
		end -- 480
		if gp.bottleCanceled then -- 480
			input.bottleCanceled = true -- 482
			input.aim.held = false -- 483
			input.aim.pressed = false -- 484
			input.aim.released = false -- 485
		end -- 485
		input.navUp = gp.navUp -- 487
		input.navDown = gp.navDown -- 488
		input.navLeft = gp.navLeft -- 489
		input.navRight = gp.navRight -- 490
		input.navConfirm = gp.navConfirm -- 491
		input.navBack = gp.navBack -- 492
		input.navPrevTab = gp.navPrevTab -- 493
		input.navNextTab = gp.navNextTab -- 494
		input.reloadDirCol = gp.reloadDirCol -- 495
		input.reloadDirRow = gp.reloadDirRow -- 496
		input.reloadStepEdge = gp.reloadStepEdge -- 497
		input.reloadAutoStep = gp.reloadAutoStep -- 498
		input.reloadConfirm = gp.reloadConfirm -- 499
		input.reloadReset = gp.reloadReset -- 500
		input.talentDelta = gp.talentDelta -- 501
		input.talentConfirm = gp.talentConfirm -- 502
		input.retryHoldProgress = gp.retryHoldProgress -- 503
	end -- 503
	if acceptTouch then -- 503
		if touch.jumpPressed then -- 503
			input.jump.pressed = true -- 507
		end -- 507
		if touch.interactPressed then -- 507
			input.interact.pressed = true -- 508
		end -- 508
		if touch.firePressed then -- 508
			input.fire.pressed = true -- 509
		end -- 509
		if touch.flarePressed then -- 509
			input.flare.pressed = true -- 510
		end -- 510
		if touch.pausePressed then -- 510
			input.pause.pressed = true -- 511
		end -- 511
		if touch.retryPressed then -- 511
			input.retry.pressed = true -- 512
		end -- 512
		if touch.artifactPressed then -- 512
			input.artifactTogglePressed = true -- 513
		end -- 513
		if touch.mutePressed then -- 513
			input.muteTogglePressed = true -- 514
		end -- 514
		if touch.anyTapBegan then -- 514
			input.splashSkipPressed = true -- 515
		end -- 515
		if touch.zoneTap ~= "" then -- 515
			input.touchZoneTap = touch.zoneTap -- 516
		end -- 516
		if touch.navUp then -- 516
			input.navUp = true -- 517
		end -- 517
		if touch.navDown then -- 517
			input.navDown = true -- 518
		end -- 518
		if touch.navLeft then -- 518
			input.navLeft = true -- 519
		end -- 519
		if touch.navRight then -- 519
			input.navRight = true -- 520
		end -- 520
		if touch.navConfirm then -- 520
			input.navConfirm = true -- 521
		end -- 521
		if touch.navBack then -- 521
			input.navBack = true -- 522
		end -- 522
		if touch.bottleCanceled then -- 522
			input.bottleCanceled = true -- 524
			input.aim.held = false -- 525
			input.aim.pressed = false -- 526
			input.aim.released = false -- 527
		end -- 527
	end -- 527
	if modeLocked and inActivePlay and activeMode == "gamepad" and touch.emergencyPausePressed then -- 527
		input.pause.pressed = true -- 533
	end -- 533
	if modeLocked and inSettingsScreen and activeMode ~= "gamepad" then -- 533
		if gp.dpadUp then -- 533
			input.navUp = true -- 536
		end -- 536
		if gp.dpadDown then -- 536
			input.navDown = true -- 537
		end -- 537
		if gp.dpadLeft then -- 537
			input.navLeft = true -- 538
		end -- 538
		if gp.dpadRight then -- 538
			input.navRight = true -- 539
		end -- 539
		if gp.navConfirm then -- 539
			input.navConfirm = true -- 540
		end -- 540
		if gp.navBack then -- 540
			input.navBack = true -- 541
		end -- 541
	end -- 541
	input.craftConfirm = input.navConfirm -- 544
	input.craftCancel = input.navBack -- 545
	input.frameInteractPressed = input.interact.pressed -- 546
	local allowTouchUiPtr = acceptTouch or modeLocked and inMenuScreen -- 548
	if allowTouchUiPtr and (touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside) then -- 548
		input.uiX = touch.uiX -- 550
		input.uiY = touch.uiY -- 551
		input.uiDx = touch.uiDx -- 552
		input.uiDy = touch.uiDy -- 553
		input.uiInside = touch.uiInside -- 554
		input.uiHeld = touch.uiHeld -- 555
		input.uiPressed = touch.uiPressed -- 556
		input.uiReleased = touch.uiReleased -- 557
		input.uiRightPressed = false -- 558
		if touch.uiHeld or touch.uiPressed then -- 558
			input.mdx = touch.uiDx -- 560
			input.mdy = touch.uiDy -- 561
			input.mx = touch.uiX -- 562
			input.my = touch.uiY -- 563
			input.inside = true -- 564
		elseif touch.hasAim then -- 564
			input.mdx = touch.aimX - input.mx -- 566
			input.mdy = touch.aimY - input.my -- 567
			input.mx = touch.aimX -- 568
			input.my = touch.aimY -- 569
			input.inside = true -- 570
		else -- 570
			input.mdx = 0 -- 572
			input.mdy = 0 -- 573
			input.inside = touch.uiInside -- 574
		end -- 574
		return -- 576
	end -- 576
	if input.inputMode == "gamepad" then -- 576
		if gp.hasAim then -- 576
			input.mdx = gp.aimX - input.mx -- 581
			input.mdy = gp.aimY - input.my -- 582
			input.mx = gp.aimX -- 583
			input.my = gp.aimY -- 584
			input.inside = true -- 585
		else -- 585
			input.mdx = 0 -- 587
			input.mdy = 0 -- 588
			input.inside = false -- 589
		end -- 589
		input.uiX = input.mx -- 591
		input.uiY = input.my -- 592
		input.uiDx = 0 -- 593
		input.uiDy = 0 -- 594
		input.uiInside = false -- 595
		input.uiHeld = false -- 596
		input.uiPressed = false -- 597
		input.uiReleased = false -- 598
		input.uiRightPressed = false -- 599
		return -- 600
	end -- 600
	if touch.hasAim then -- 600
		input.mdx = touch.aimX - input.mx -- 604
		input.mdy = touch.aimY - input.my -- 605
		input.mx = touch.aimX -- 606
		input.my = touch.aimY -- 607
		input.inside = true -- 608
	else -- 608
		input.mdx = 0 -- 610
		input.mdy = 0 -- 611
		input.inside = false -- 612
	end -- 612
	input.uiDx = 0 -- 614
	input.uiDy = 0 -- 615
	input.uiInside = false -- 616
	input.uiHeld = false -- 617
	input.uiPressed = false -- 618
	input.uiReleased = false -- 619
	input.uiRightPressed = false -- 620
end -- 420
____exports.TARGET = { -- 624
	id = "handheld", -- 625
	supportsKbm = false, -- 626
	supportsTouch = true, -- 627
	supportsGamepad = true, -- 628
	supportsPortrait = false, -- 629
	defaultInputMode = "gamepad", -- 630
	supportedModes = {"gamepad", "touch"}, -- 631
	modePrefOrder = HANDHELD_MODE_PREFS, -- 632
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 633
	getPlatformCaps = function(self) -- 638
		local standaloneApk = isStandaloneApk() -- 639
		local cfg = getReleaseConfig() -- 640
		return { -- 641
			kind = "android", -- 642
			target = "handheld", -- 643
			isDesktop = false, -- 644
			isMobile = true, -- 645
			isWeb = false, -- 646
			isStandaloneAndroidApk = standaloneApk, -- 647
			canToggleFullscreen = false, -- 648
			canQuit = standaloneApk, -- 649
			hasBackButton = true, -- 650
			supportsHaptics = type(App.vibrate) == "function", -- 651
			needsAudioUnlock = false, -- 652
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 653
			defaultInputMode = "gamepad" -- 654
		} -- 654
	end, -- 638
	canToggleFullscreen = function(self) -- 658
		return false -- 659
	end, -- 658
	canQuitApp = function(self) -- 662
		return isStandaloneApk() -- 663
	end, -- 662
	isReleaseMode = function(self) -- 666
		local cfg = getReleaseConfig() -- 667
		return cfg ~= nil and cfg.isRelease == true -- 668
	end, -- 666
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 671
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 672
	end, -- 671
	triggerHaptics = function(self, seconds, enabled) -- 675
		triggerMobileHaptics(seconds, enabled) -- 676
	end, -- 675
	keyTagFor = function(self, action, mode, layout) -- 679
		return keyTagHandheld(action, mode, layout) -- 680
	end, -- 679
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 683
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 684
	end, -- 683
	adaptHintSentence = function(self, text, mode, layout) -- 687
		return adaptHintSentenceHandheld(text, mode, layout) -- 688
	end, -- 687
	controlsGuideRows = function(self, tab) -- 691
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 692
	end, -- 691
	splashSkipHint = function(self, mode, layout) -- 695
		if mode == "touch" then -- 695
			return "轻触跳过" -- 696
		end -- 696
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 697
	end, -- 695
	titleFooterHint = function(self, mode, layout) -- 700
		if mode == "touch" then -- 700
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 702
		end -- 702
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 706
	end, -- 700
	chapterFooterHint = function(self, mode, confirmTag) -- 709
		if mode == "touch" then -- 709
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 710
		end -- 710
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 711
	end, -- 709
	pauseFooterHint = function(self, mode, layout) -- 714
		if mode == "touch" then -- 714
			return "轻触确认   ·   点「继续游戏」续行" -- 715
		end -- 715
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 716
	end, -- 714
	settingsFooterHint = function(self, mode, layout) -- 719
		if mode == "touch" then -- 719
			return "轻触任意条目切换   ·   设置自动保存" -- 720
		end -- 720
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 721
	end, -- 719
	controlsFooterRightHint = function(self, mode) -- 724
		if mode == "touch" then -- 724
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 725
		end -- 725
		return "LB / RB 或左右切换键位图" -- 726
	end, -- 724
	epilogueFooterHint = function(self, mode, layout) -- 729
		if mode == "touch" then -- 729
			return "轻触任一入口继续" -- 730
		end -- 730
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 731
	end, -- 729
	settingsRows = function(self) -- 734
		return HANDHELD_SETTINGS_ROWS -- 735
	end, -- 734
	settingsPauseLabel = function(self, settings) -- 738
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 739
	end, -- 738
	settingsHeaderTitle = function(self) -- 742
		return "操控与声音" -- 743
	end, -- 742
	settingsHeaderSummary = function(self, activeMode, settings) -- 746
		local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换" -- 747
		return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效" -- 748
	end, -- 746
	settingsValueText = function(self, rowId, settings, activeMode) -- 751
		if rowId == "modeLock" then -- 751
			return modeLockLabelOf(settings.modePref) -- 753
		end -- 753
		if rowId == "modeSelect" then -- 753
			return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref) -- 756
		end -- 756
		if rowId == "modePref" then -- 756
			local pref = settings.modePref -- 761
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 762
		end -- 762
		if rowId == "aimAssist" then -- 762
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 766
		end -- 766
		if rowId == "gpLayout" then -- 766
			return layoutLabelOf(settings.gamepadLayout) -- 767
		end -- 767
		if rowId == "crouchMode" then -- 767
			return settings.crouchToggle and "点按切换" or "持续按住" -- 768
		end -- 768
		if rowId == "touchOpacity" then -- 768
			return opacityLabelOf(settings.touchOpacity) -- 769
		end -- 769
		if rowId == "touchScale" then -- 769
			return scaleLabelOf(settings.touchScale) -- 770
		end -- 770
		if rowId == "haptics" then -- 770
			return settings.haptics and "开" or "关" -- 771
		end -- 771
		if rowId == "aspectMode" then -- 771
			return aspectModeLabelOf(settings.aspectMode) -- 772
		end -- 772
		if rowId == "assistHints" then -- 772
			return settings.assistHints and "开" or "关" -- 773
		end -- 773
		return volumeSettingText(rowId, settings) -- 774
	end, -- 751
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 777
		if rowId == "back" then -- 777
			return "back" -- 783
		end -- 783
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 784
		local wrap = math.abs(delta) >= 2 -- 785
		if rowId == "modeLock" then -- 785
			input:toggleModeLock() -- 787
			return "control" -- 788
		end -- 788
		if rowId == "modeSelect" then -- 788
			input:cycleLockedMode(step) -- 791
			return "control" -- 792
		end -- 792
		if rowId == "modePref" then -- 792
			input:cycleModePref(step) -- 795
			return "control" -- 796
		end -- 796
		if rowId == "aimAssist" then -- 796
			settings.aimAssist = not settings.aimAssist -- 799
			saveControlSettings(settings) -- 800
			return "control" -- 801
		end -- 801
		if rowId == "gpLayout" then -- 801
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 804
			input.gamepadLayout = settings.gamepadLayout -- 805
			saveControlSettings(settings) -- 806
			return "control" -- 807
		end -- 807
		if rowId == "crouchMode" then -- 807
			settings.crouchToggle = not settings.crouchToggle -- 810
			saveControlSettings(settings) -- 811
			return "control" -- 812
		end -- 812
		if rowId == "touchOpacity" then -- 812
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 815
			saveControlSettings(settings) -- 816
			return "control" -- 817
		end -- 817
		if rowId == "touchScale" then -- 817
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 820
			saveControlSettings(settings) -- 821
			return "control" -- 822
		end -- 822
		if rowId == "haptics" then -- 822
			settings.haptics = not settings.haptics -- 825
			saveControlSettings(settings) -- 826
			if settings.haptics then -- 826
				input:vibrate(0.018) -- 828
			end -- 828
			return "control" -- 830
		end -- 830
		if rowId == "aspectMode" then -- 830
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 833
			saveControlSettings(settings) -- 834
			return "viewport" -- 835
		end -- 835
		if rowId == "assistHints" then -- 835
			settings.assistHints = not settings.assistHints -- 838
			saveControlSettings(settings) -- 839
			return "assist" -- 840
		end -- 840
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 840
			return "audio" -- 842
		end -- 842
		return "none" -- 843
	end, -- 777
	createDriver = function(self, settings) -- 846
		return __TS__New(HandheldInputDriver, settings) -- 847
	end -- 846
} -- 846
return ____exports -- 846