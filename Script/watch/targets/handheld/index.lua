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
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 26
local nextStepValue = ____controls_config.nextStepValue -- 27
local opacityLabelOf = ____controls_config.opacityLabelOf -- 28
local saveControlSettings = ____controls_config.saveControlSettings -- 29
local scaleLabelOf = ____controls_config.scaleLabelOf -- 30
local volumeSettingText = ____controls_config.volumeSettingText -- 31
local ____target_types = require("Script.watch.target_types") -- 34
local getReleaseConfig = ____target_types.getReleaseConfig -- 49
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"} -- 52
local HANDHELD_SETTINGS_ROWS = { -- 54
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
	{id = "aspectMode", title = "画面比例"}, -- 66
	{id = "assistHints", title = "按键辅助"}, -- 67
	{id = "back", title = "返回暂歇菜单"} -- 68
} -- 68
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = { -- 71
	{"左摇杆 / 十字键", "左右、前后纵深移动"}, -- 74
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"}, -- 75
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"}, -- 76
	{"A 键", "平地翻滚 / 靠近矮柜翻越"}, -- 77
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"}, -- 78
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"} -- 79
}, childRows = { -- 79
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"}, -- 82
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"}, -- 83
	{"A 键", "跳跃攀上石阶与矮台"}, -- 84
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"}, -- 85
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"}, -- 86
	{"START / BACK", "暂歇 / 长按重试 · L3 切神器"} -- 87
}} -- 87
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = { -- 91
	{"左水墨摇杆", "全向走位与里外道切线"}, -- 94
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"}, -- 95
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"}, -- 96
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"}, -- 97
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"}, -- 98
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"} -- 99
}, childRows = { -- 99
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"}, -- 102
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"}, -- 103
	{"跳跃钮", "攀上石阶、红布车与矮台"}, -- 104
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"}, -- 105
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"}, -- 106
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"} -- 107
}} -- 107
local function isStandaloneApk() -- 111
	local cfg = getReleaseConfig() -- 112
	return cfg ~= nil and cfg.platform == "Android" -- 113
end -- 111
local function keyTagHandheld(action, mode, layout) -- 116
	if mode == "touch" then -- 116
		if action == "interact" then -- 116
			return "点按" -- 118
		end -- 118
		if action == "jump" then -- 118
			return "跳/滚" -- 119
		end -- 119
		if action == "crouch" then -- 119
			return "蹲伏" -- 120
		end -- 120
		if action == "cover" then -- 120
			return "掩体" -- 121
		end -- 121
		if action == "fire" then -- 121
			return "开火" -- 122
		end -- 122
		if action == "aim" then -- 122
			return "拖投瓶" -- 123
		end -- 123
		if action == "pause" then -- 123
			return "暂歇" -- 124
		end -- 124
		if action == "retry" then -- 124
			return "重试" -- 125
		end -- 125
		if action == "confirm" then -- 125
			return "点选" -- 126
		end -- 126
		if action == "back" then -- 126
			return "返回" -- 127
		end -- 127
		return "穿梭" -- 128
	end -- 128
	local confirmBtn = layout == "nintendo" and "B" or "A" -- 130
	local backBtn = layout == "nintendo" and "A" or "B" -- 131
	if action == "interact" then -- 131
		return "Y / RB" -- 132
	end -- 132
	if action == "jump" then -- 132
		return "A" -- 133
	end -- 133
	if action == "crouch" then -- 133
		return "B" -- 134
	end -- 134
	if action == "cover" then -- 134
		return "LT / LB" -- 135
	end -- 135
	if action == "fire" then -- 135
		return "RT / X" -- 136
	end -- 136
	if action == "aim" then -- 136
		return "RT / X" -- 137
	end -- 137
	if action == "pause" then -- 137
		return "START" -- 138
	end -- 138
	if action == "retry" then -- 138
		return "长按 BACK" -- 139
	end -- 139
	if action == "confirm" then -- 139
		return confirmBtn -- 140
	end -- 140
	if action == "back" then -- 140
		return backBtn -- 141
	end -- 141
	return "L3" -- 142
end -- 116
local function adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 145
	if mode == "touch" then -- 145
		if rawKeyTag == "E" then -- 145
			return "轻触" -- 147
		end -- 147
		if rawKeyTag == "按住 E" then -- 147
			return "长按交互" -- 148
		end -- 148
		if rawKeyTag == "松开再按住 E" then -- 148
			return "松开再长按" -- 149
		end -- 149
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then -- 149
			return "点推车+摇杆" -- 150
		end -- 150
		if rawKeyTag == "F" or rawKeyTag == "左键" then -- 150
			return "开火" -- 151
		end -- 151
		if rawKeyTag == "按住 F" then -- 151
			return "拖投瓶" -- 152
		end -- 152
		if rawKeyTag == "松开 F" then -- 152
			return "松手投" -- 153
		end -- 153
		if rawKeyTag == "按住 Ctrl" then -- 153
			return "点蹲伏" -- 154
		end -- 154
		if rawKeyTag == "按住 Shift" then -- 154
			return "点掩体" -- 155
		end -- 155
		if rawKeyTag == "连线" then -- 155
			return "一笔划连" -- 156
		end -- 156
		return rawKeyTag -- 157
	end -- 157
	if rawKeyTag == "E" then -- 157
		return "Y" -- 159
	end -- 159
	if rawKeyTag == "按住 E" then -- 159
		return "按住 Y" -- 160
	end -- 160
	if rawKeyTag == "松开再按住 E" then -- 160
		return "松开再按 Y" -- 161
	end -- 161
	if rawKeyTag == "按住 E + D" then -- 161
		return "按住 Y + 右" -- 162
	end -- 162
	if rawKeyTag == "E 握柄 + D" then -- 162
		return "Y 握柄 + 右" -- 163
	end -- 163
	if rawKeyTag == "F" or rawKeyTag == "左键" then -- 163
		return "RT / X" -- 164
	end -- 164
	if rawKeyTag == "按住 F" then -- 164
		return "按住 RT" -- 165
	end -- 165
	if rawKeyTag == "松开 F" then -- 165
		return "松开 RT" -- 166
	end -- 166
	if rawKeyTag == "按住 Ctrl" then -- 166
		return "按住 B" -- 167
	end -- 167
	if rawKeyTag == "按住 Shift" then -- 167
		return "按住 LT" -- 168
	end -- 168
	if rawKeyTag == "连线" then -- 168
		return "摇杆/触屏连线" -- 169
	end -- 169
	if rawKeyTag == "→" then -- 169
		return "右推摇杆" -- 170
	end -- 170
	return rawKeyTag -- 171
end -- 145
local function adaptHintSentenceHandheld(text, mode, layout) -- 174
	if text == "" then -- 174
		return text -- 175
	end -- 175
	if mode == "touch" then -- 175
		return table.concat( -- 177
			__TS__StringSplit( -- 177
				table.concat( -- 177
					__TS__StringSplit( -- 177
						table.concat( -- 177
							__TS__StringSplit( -- 177
								table.concat( -- 177
									__TS__StringSplit( -- 177
										table.concat( -- 177
											__TS__StringSplit( -- 177
												table.concat( -- 177
													__TS__StringSplit( -- 177
														table.concat( -- 177
															__TS__StringSplit( -- 177
																table.concat( -- 177
																	__TS__StringSplit( -- 177
																		table.concat( -- 177
																			__TS__StringSplit( -- 177
																				table.concat( -- 177
																					__TS__StringSplit( -- 177
																						table.concat( -- 177
																							__TS__StringSplit( -- 177
																								table.concat( -- 177
																									__TS__StringSplit( -- 177
																										table.concat( -- 177
																											__TS__StringSplit( -- 177
																												table.concat( -- 177
																													__TS__StringSplit( -- 177
																														table.concat( -- 177
																															__TS__StringSplit( -- 177
																																table.concat( -- 177
																																	__TS__StringSplit( -- 177
																																		table.concat( -- 177
																																			__TS__StringSplit( -- 177
																																				table.concat( -- 177
																																					__TS__StringSplit( -- 177
																																						table.concat( -- 177
																																							__TS__StringSplit( -- 177
																																								table.concat( -- 177
																																									__TS__StringSplit( -- 177
																																										table.concat( -- 177
																																											__TS__StringSplit( -- 177
																																												table.concat( -- 177
																																													__TS__StringSplit( -- 177
																																														table.concat( -- 177
																																															__TS__StringSplit( -- 177
																																																table.concat( -- 177
																																																	__TS__StringSplit( -- 177
																																																		table.concat( -- 177
																																																			__TS__StringSplit( -- 177
																																																				table.concat( -- 177
																																																					__TS__StringSplit( -- 177
																																																						table.concat( -- 177
																																																							__TS__StringSplit( -- 177
																																																								table.concat( -- 177
																																																									__TS__StringSplit( -- 177
																																																										table.concat( -- 177
																																																											__TS__StringSplit( -- 177
																																																												table.concat( -- 177
																																																													__TS__StringSplit( -- 177
																																																														table.concat( -- 177
																																																															__TS__StringSplit(text, "按住 [E]+[D]"), -- 177
																																																															"点按推/拉车并推摇杆" -- 178
																																																														), -- 178
																																																														"[E]+[D]" -- 179
																																																													), -- 179
																																																													"推/拉车并推摇杆" -- 179
																																																												), -- 179
																																																												"速按 [CTRL]" -- 180
																																																											), -- 180
																																																											"点按「蹲伏」" -- 180
																																																										), -- 180
																																																										"按住 [CTRL]" -- 181
																																																									), -- 181
																																																									"点按「蹲伏」" -- 181
																																																								), -- 181
																																																								"按 [CTRL]" -- 182
																																																							), -- 182
																																																							"点按「蹲伏」" -- 182
																																																						), -- 182
																																																						"[CTRL]" -- 183
																																																					), -- 183
																																																					"「蹲伏」" -- 183
																																																				), -- 183
																																																				"按住 [SHIFT]" -- 184
																																																			), -- 184
																																																			"点按「轻步/掩体」" -- 184
																																																		), -- 184
																																																		"[SHIFT]" -- 185
																																																	), -- 185
																																																	"「轻步/掩体」" -- 185
																																																), -- 185
																																																"按住 [F]" -- 186
																																															), -- 186
																																															"按住「投瓶」拖拽" -- 186
																																														), -- 186
																																														"[F]" -- 187
																																													), -- 187
																																													"「投瓶」" -- 187
																																												), -- 187
																																												"按住 E" -- 188
																																											), -- 188
																																											"长按「交互」" -- 188
																																										), -- 188
																																										"按 [E]" -- 189
																																									), -- 189
																																									"点按「交互」" -- 189
																																								), -- 189
																																								"[E]" -- 190
																																							), -- 190
																																							"「交互」" -- 190
																																						), -- 190
																																						"方向键" -- 191
																																					), -- 191
																																					"左下摇杆" -- 191
																																				), -- 191
																																				"按 [ESC]" -- 192
																																			), -- 192
																																			"轻触右上「暂歇」" -- 192
																																		), -- 192
																																		"[ESC]" -- 193
																																	), -- 193
																																	"右上「暂歇」" -- 193
																																), -- 193
																																"按 [SPACE]" -- 194
																															), -- 194
																															"点按「翻滚/跳跃」" -- 194
																														), -- 194
																														"[SPACE]" -- 195
																													), -- 195
																													"「翻滚/跳跃」" -- 195
																												), -- 195
																												"按 [R]" -- 196
																											), -- 196
																											"在暂歇菜单重试" -- 196
																										), -- 196
																										"[A/D]" -- 197
																									), -- 197
																									"左下摇杆" -- 197
																								), -- 197
																								"[W/S]" -- 198
																							), -- 198
																							"摇杆上下" -- 198
																						), -- 198
																						"[W]" -- 199
																					), -- 199
																					"摇杆向上" -- 199
																				), -- 199
																				"[S]" -- 200
																			), -- 200
																			"摇杆向下" -- 200
																		), -- 200
																		"鼠标瞄准，左键发射火铳" -- 201
																	), -- 201
																	"点屏或拖「开火」发射火铳" -- 201
																), -- 201
																"左键先手击倒" -- 202
															), -- 202
															"点屏或「开火」先手击倒" -- 202
														), -- 202
														"左键发射火铳" -- 203
													), -- 203
													"点屏或「开火」发射火铳" -- 203
												), -- 203
												"左键发铳" -- 204
											), -- 204
											"点屏或「开火」发铳" -- 204
										), -- 204
										"左键" -- 205
									), -- 205
									"点屏或「开火」" -- 205
								), -- 205
								"鼠标" -- 206
							), -- 206
							"触屏" -- 206
						), -- 206
						"按 E 再次启程" -- 207
					), -- 207
					"轻触屏幕再次启程" -- 207
				), -- 207
				"Esc 暂歇" -- 208
			), -- 208
			"轻触右上暂歇" -- 208
		) -- 208
	end -- 208
	local backBtn = layout == "nintendo" and "A" or "B" -- 210
	return table.concat( -- 211
		__TS__StringSplit( -- 211
			table.concat( -- 211
				__TS__StringSplit( -- 211
					table.concat( -- 211
						__TS__StringSplit( -- 211
							table.concat( -- 211
								__TS__StringSplit( -- 211
									table.concat( -- 211
										__TS__StringSplit( -- 211
											table.concat( -- 211
												__TS__StringSplit( -- 211
													table.concat( -- 211
														__TS__StringSplit( -- 211
															table.concat( -- 211
																__TS__StringSplit( -- 211
																	table.concat( -- 211
																		__TS__StringSplit( -- 211
																			table.concat( -- 211
																				__TS__StringSplit( -- 211
																					table.concat( -- 211
																						__TS__StringSplit( -- 211
																							table.concat( -- 211
																								__TS__StringSplit( -- 211
																									table.concat( -- 211
																										__TS__StringSplit( -- 211
																											table.concat( -- 211
																												__TS__StringSplit( -- 211
																													table.concat( -- 211
																														__TS__StringSplit( -- 211
																															table.concat( -- 211
																																__TS__StringSplit( -- 211
																																	table.concat( -- 211
																																		__TS__StringSplit( -- 211
																																			table.concat( -- 211
																																				__TS__StringSplit( -- 211
																																					table.concat( -- 211
																																						__TS__StringSplit( -- 211
																																							table.concat( -- 211
																																								__TS__StringSplit( -- 211
																																									table.concat( -- 211
																																										__TS__StringSplit(text, "[SHIFT]"), -- 211
																																										"[LT/LB]" -- 212
																																									), -- 212
																																									"[CTRL]" -- 213
																																								), -- 213
																																								"[B]" -- 213
																																							), -- 213
																																							"[E]+[D]" -- 214
																																						), -- 214
																																						"[Y]+右推" -- 214
																																					), -- 214
																																					"[E]" -- 215
																																				), -- 215
																																				"[Y]" -- 215
																																			), -- 215
																																			"[F]" -- 216
																																		), -- 216
																																		"[RT/X]" -- 216
																																	), -- 216
																																	"[SPACE]" -- 217
																																), -- 217
																																"[A]" -- 217
																															), -- 217
																															"[W/S]" -- 218
																														), -- 218
																														"左摇杆上下" -- 218
																													), -- 218
																													"[A/D]" -- 219
																												), -- 219
																												"左摇杆左右" -- 219
																											), -- 219
																											"[W]" -- 220
																										), -- 220
																										"左摇杆向上" -- 220
																									), -- 220
																									"[S]" -- 221
																								), -- 221
																								"左摇杆向下" -- 221
																							), -- 221
																							"[ESC]" -- 222
																						), -- 222
																						"[START]" -- 222
																					), -- 222
																					"[R]" -- 223
																				), -- 223
																				"长按 [BACK]" -- 223
																			), -- 223
																			"鼠标瞄准，左键发射火铳" -- 224
																		), -- 224
																		"右摇杆瞄准，按 [RT/X] 发射火铳" -- 224
																	), -- 224
																	"左键先手击倒" -- 225
																), -- 225
																"按 [RT/X] 先手击倒" -- 225
															), -- 225
															"左键发射火铳" -- 226
														), -- 226
														"按 [RT/X] 发射火铳" -- 226
													), -- 226
													"左键发铳" -- 227
												), -- 227
												"按 [RT/X] 发铳" -- 227
											), -- 227
											"按 E 再次启程" -- 228
										), -- 228
										"按 Y 再次启程" -- 228
									), -- 228
									"按住 E" -- 229
								), -- 229
								"按住 Y" -- 229
							), -- 229
							"方向键" -- 230
						), -- 230
						"左摇杆" -- 230
					), -- 230
					"Esc 暂歇" -- 231
				), -- 231
				"START 暂歇" -- 231
			), -- 231
			"返回" -- 232
		), -- 232
		("按 " .. backBtn) .. " 返回" or "," -- 232
	) -- 232
end -- 174
local HandheldInputDriver = __TS__Class() -- 235
HandheldInputDriver.name = "HandheldInputDriver" -- 235
function HandheldInputDriver.prototype.____constructor(self, settings) -- 242
	self.defaultMode = "gamepad" -- 236
	self.settings = settings -- 243
	if settings.modePref == "kbm" then -- 243
		settings.modePref = "auto" -- 245
	end -- 245
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false}) -- 247
	self.gamepadRouter = __TS__New(GamepadRouter, settings) -- 251
end -- 242
function HandheldInputDriver.prototype.attach(self, parent, _hooks) -- 254
	self.touchRouter:attach(parent) -- 255
	self.gamepadRouter:attach(parent) -- 256
	if self.touchControls == nil then -- 256
		self.touchControls = __TS__New(TouchControls, parent) -- 258
	end -- 258
end -- 254
function HandheldInputDriver.prototype.syncFrame(self, ctx) -- 262
	local vp = ctx.viewport -- 263
	local p = ctx.play -- 264
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil -- 265
	local gameplayActive = isPlayMode -- 266
	local modal = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true -- 267
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen -- 269
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active -- 270
	local talentOfferCount = #ctx.storyTalentBoxes -- 271
	local ____temp_0 -- 272
	if isPlayMode and p ~= nil then -- 272
		____temp_0 = isCutsceneBlockingPlay(p) -- 272
	else -- 272
		____temp_0 = false -- 272
	end -- 272
	local cutsceneBlocking = ____temp_0 -- 272
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 273
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 274
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming" -- 275
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed and not modal and not cutsceneBlocking -- 277
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 279
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end" -- 282
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({}) -- 285
	if self.touchControls ~= nil then -- 285
		local pref = self.settings.modePref -- 290
		self.touchControls:syncContext({ -- 291
			viewport = vp, -- 292
			mode = ctx.mode, -- 293
			screen = ctx.screen, -- 294
			play = p, -- 295
			run = ctx.run, -- 296
			cam = ctx.cam, -- 297
			router = self.touchRouter, -- 298
			overlayActive = self:shouldShowTouchControls(ctx.input, vp), -- 299
			allowAutoGameplayTouch = pref == "auto" or pref == "touch", -- 300
			allowMouseOnOverlay = false, -- 301
			showWebTopPills = false, -- 302
			canToggleFullscreen = false, -- 303
			assistHintsEnabled = ctx.assistHintsEnabled, -- 304
			isMuted = ctx.isMuted, -- 305
			isFullscreen = false, -- 306
			storyTalentBoxes = ctx.storyTalentBoxes, -- 307
			escortDeathBoxes = ctx.escortDeathBoxes, -- 308
			ledgerOpen = ctx.ledgerOpen, -- 309
			ledgerBox = ctx.ledgerBox, -- 310
			talentToggleBox = ctx.talentToggleBox, -- 311
			reloadWheelLayout = ctx.reloadWheelLayout, -- 312
			craftSelectedIdx = ctx.craftSelectedIdx, -- 313
			enemyTargets = enemyTargets, -- 314
			dt = ctx.dt -- 315
		}) -- 315
	end -- 315
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil -- 319
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 320
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 321
	local gpCtx = { -- 323
		stageW = vp.stageW, -- 324
		stageH = vp.stageH, -- 325
		uiScale = vp.uiScale, -- 326
		modal = modal, -- 327
		gameplayActive = gameplayActive, -- 328
		reloadActive = reloadActive, -- 329
		craftActive = craftActive, -- 330
		talentOfferCount = talentOfferCount, -- 331
		childMode = p ~= nil and p.childMode, -- 332
		allowDepth = allowDepth, -- 333
		canShoot = canShoot, -- 334
		canBottleAim = canBottleAim, -- 335
		playerRolling = p ~= nil and p.player.rollT > 0, -- 336
		inLowArch = inLowArch, -- 337
		inTowerEnd = inTowerEnd, -- 338
		playerFacing = p ~= nil and p.player.facing or 1, -- 339
		playerScreenX = playerScreenX, -- 340
		playerScreenY = playerScreenY, -- 341
		enemyTargets = enemyTargets -- 342
	} -- 342
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt) -- 344
end -- 262
function HandheldInputDriver.prototype.renderOverlay(self) -- 347
	local ____opt_5 = self.touchControls -- 347
	if ____opt_5 ~= nil then -- 347
		____opt_5:render(self.touchRouter) -- 348
	end -- 348
end -- 347
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles) -- 351
	self.touchRouter:releaseAll(keepTouchToggles) -- 352
	self.gamepadRouter:clearTransient() -- 353
end -- 351
function HandheldInputDriver.prototype.vibrate(self, seconds) -- 356
	self.touchRouter:vibrate(seconds) -- 357
end -- 356
function HandheldInputDriver.prototype.onInputModeChanged(self, mode) -- 360
	if mode ~= "touch" then -- 360
		self.touchRouter:releaseAll(false) -- 362
	end -- 362
end -- 360
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp) -- 366
	if self.settings.modePref == "touch" then -- 366
		return true -- 367
	end -- 367
	if self.settings.modePref == "gamepad" then -- 367
		return false -- 368
	end -- 368
	return input.inputMode == "touch" -- 369
end -- 366
function HandheldInputDriver.prototype.getTouchRouter(self) -- 372
	return self.touchRouter -- 373
end -- 372
function HandheldInputDriver.prototype.getGamepadRouter(self) -- 376
	return self.gamepadRouter -- 377
end -- 376
function HandheldInputDriver.prototype.getTouchControls(self) -- 380
	return self.touchControls -- 381
end -- 380
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 384
	self.touchRouter:injectTouch( -- 385
		phase, -- 385
		id, -- 385
		x, -- 385
		y, -- 385
		fromMouse == true -- 385
	) -- 385
end -- 384
function HandheldInputDriver.prototype.setGamepadSim(self, state) -- 388
	self.gamepadRouter:setSimulatedState(state) -- 389
end -- 388
function HandheldInputDriver.prototype.pollInto(self, input) -- 392
	input.gamepadLayout = self.settings.gamepadLayout -- 393
	local touch = self.touchRouter:consumeSnapshot() -- 394
	local gp = self.gamepadRouter:consumeSnapshot() -- 395
	if gp.hadGamepadInput or touch.hadRealTouch then -- 395
		input.userInteracted = true -- 398
	end -- 398
	local pref = self.settings.modePref -- 402
	if pref == "gamepad" or pref == "touch" then -- 402
		input:setInputMode(pref) -- 404
	elseif gp.hadGamepadInput then -- 404
		input:setInputMode("gamepad") -- 406
	elseif touch.hadGameplayTouch then -- 406
		input:setInputMode("touch") -- 408
	elseif input.inputMode == "kbm" then -- 408
		input:setInputMode("gamepad") -- 410
	end -- 410
	input.moveX = gp.moveX ~= 0 and gp.moveX or touch.moveX -- 413
	input.moveY = gp.moveY ~= 0 and gp.moveY or touch.moveY -- 414
	input:applyKeyHeld( -- 415
		gp.jumpHeld or touch.jumpHeld, -- 416
		gp.crouchHeld or touch.crouchHeld, -- 417
		gp.coverHeld or touch.coverHeld, -- 418
		gp.interactHeld or touch.interactHeld, -- 419
		gp.aimHeld or touch.aimHeld, -- 420
		gp.fireHeld or touch.fireHeld, -- 421
		gp.flareHeld, -- 422
		false, -- 423
		false, -- 424
		false, -- 425
		false -- 426
	) -- 426
	input:resetFrameSignals() -- 429
	if gp.jumpPressed then -- 429
		input.jump.pressed = true -- 431
	end -- 431
	if gp.crouchPressed then -- 431
		input.crouch.pressed = true -- 432
	end -- 432
	if gp.interactPressed then -- 432
		input.interact.pressed = true -- 433
	end -- 433
	if gp.aimPressed then -- 433
		input.aim.pressed = true -- 434
	end -- 434
	if gp.firePressed then -- 434
		input.fire.pressed = true -- 435
	end -- 435
	if gp.flarePressed then -- 435
		input.flare.pressed = true -- 436
	end -- 436
	if gp.pausePressed then -- 436
		input.pause.pressed = true -- 437
	end -- 437
	if gp.retryPressed then -- 437
		input.retry.pressed = true -- 438
	end -- 438
	if gp.artifactPressed then -- 438
		input.artifactTogglePressed = true -- 439
	end -- 439
	if gp.anyButtonPressed then -- 439
		input.splashSkipPressed = true -- 440
	end -- 440
	if gp.bottleCanceled then -- 440
		input.bottleCanceled = true -- 442
		input.aim.held = false -- 443
		input.aim.pressed = false -- 444
		input.aim.released = false -- 445
	end -- 445
	input.navUp = gp.navUp -- 447
	input.navDown = gp.navDown -- 448
	input.navLeft = gp.navLeft -- 449
	input.navRight = gp.navRight -- 450
	input.navConfirm = gp.navConfirm -- 451
	input.navBack = gp.navBack -- 452
	input.navPrevTab = gp.navPrevTab -- 453
	input.navNextTab = gp.navNextTab -- 454
	input.reloadDirCol = gp.reloadDirCol -- 455
	input.reloadDirRow = gp.reloadDirRow -- 456
	input.reloadStepEdge = gp.reloadStepEdge -- 457
	input.reloadAutoStep = gp.reloadAutoStep -- 458
	input.reloadConfirm = gp.reloadConfirm -- 459
	input.reloadReset = gp.reloadReset -- 460
	input.talentDelta = gp.talentDelta -- 461
	input.talentConfirm = gp.talentConfirm -- 462
	input.retryHoldProgress = gp.retryHoldProgress -- 463
	if touch.jumpPressed then -- 463
		input.jump.pressed = true -- 465
	end -- 465
	if touch.interactPressed then -- 465
		input.interact.pressed = true -- 466
	end -- 466
	if touch.firePressed then -- 466
		input.fire.pressed = true -- 467
	end -- 467
	if touch.flarePressed then -- 467
		input.flare.pressed = true -- 468
	end -- 468
	if touch.pausePressed then -- 468
		input.pause.pressed = true -- 469
	end -- 469
	if touch.retryPressed then -- 469
		input.retry.pressed = true -- 470
	end -- 470
	if touch.artifactPressed then -- 470
		input.artifactTogglePressed = true -- 471
	end -- 471
	if touch.mutePressed then -- 471
		input.muteTogglePressed = true -- 472
	end -- 472
	if touch.anyTapBegan then -- 472
		input.splashSkipPressed = true -- 473
	end -- 473
	if touch.zoneTap ~= "" then -- 473
		input.touchZoneTap = touch.zoneTap -- 474
	end -- 474
	if touch.navUp then -- 474
		input.navUp = true -- 475
	end -- 475
	if touch.navDown then -- 475
		input.navDown = true -- 476
	end -- 476
	if touch.navLeft then -- 476
		input.navLeft = true -- 477
	end -- 477
	if touch.navRight then -- 477
		input.navRight = true -- 478
	end -- 478
	if touch.navConfirm then -- 478
		input.navConfirm = true -- 479
	end -- 479
	if touch.navBack then -- 479
		input.navBack = true -- 480
	end -- 480
	if touch.bottleCanceled then -- 480
		input.bottleCanceled = true -- 482
		input.aim.held = false -- 483
		input.aim.pressed = false -- 484
		input.aim.released = false -- 485
	end -- 485
	input.craftConfirm = input.navConfirm -- 488
	input.craftCancel = input.navBack -- 489
	input.frameInteractPressed = input.interact.pressed -- 490
	if touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside then -- 490
		input.uiX = touch.uiX -- 493
		input.uiY = touch.uiY -- 494
		input.uiDx = touch.uiDx -- 495
		input.uiDy = touch.uiDy -- 496
		input.uiInside = touch.uiInside -- 497
		input.uiHeld = touch.uiHeld -- 498
		input.uiPressed = touch.uiPressed -- 499
		input.uiReleased = touch.uiReleased -- 500
		input.uiRightPressed = false -- 501
		if touch.uiHeld or touch.uiPressed then -- 501
			input.mdx = touch.uiDx -- 503
			input.mdy = touch.uiDy -- 504
			input.mx = touch.uiX -- 505
			input.my = touch.uiY -- 506
			input.inside = true -- 507
		elseif touch.hasAim then -- 507
			input.mdx = touch.aimX - input.mx -- 509
			input.mdy = touch.aimY - input.my -- 510
			input.mx = touch.aimX -- 511
			input.my = touch.aimY -- 512
			input.inside = true -- 513
		else -- 513
			input.mdx = 0 -- 515
			input.mdy = 0 -- 516
			input.inside = touch.uiInside -- 517
		end -- 517
		return -- 519
	end -- 519
	if input.inputMode == "gamepad" then -- 519
		if gp.hasAim then -- 519
			input.mdx = gp.aimX - input.mx -- 524
			input.mdy = gp.aimY - input.my -- 525
			input.mx = gp.aimX -- 526
			input.my = gp.aimY -- 527
			input.inside = true -- 528
		else -- 528
			input.mdx = 0 -- 530
			input.mdy = 0 -- 531
			input.inside = false -- 532
		end -- 532
		input.uiX = input.mx -- 534
		input.uiY = input.my -- 535
		input.uiDx = 0 -- 536
		input.uiDy = 0 -- 537
		input.uiInside = false -- 538
		input.uiHeld = false -- 539
		input.uiPressed = false -- 540
		input.uiReleased = false -- 541
		input.uiRightPressed = false -- 542
		return -- 543
	end -- 543
	if touch.hasAim then -- 543
		input.mdx = touch.aimX - input.mx -- 547
		input.mdy = touch.aimY - input.my -- 548
		input.mx = touch.aimX -- 549
		input.my = touch.aimY -- 550
		input.inside = true -- 551
	else -- 551
		input.mdx = 0 -- 553
		input.mdy = 0 -- 554
		input.inside = false -- 555
	end -- 555
	input.uiDx = 0 -- 557
	input.uiDy = 0 -- 558
	input.uiInside = false -- 559
	input.uiHeld = false -- 560
	input.uiPressed = false -- 561
	input.uiReleased = false -- 562
	input.uiRightPressed = false -- 563
end -- 392
____exports.TARGET = { -- 567
	id = "handheld", -- 568
	supportsKbm = false, -- 569
	supportsTouch = true, -- 570
	supportsGamepad = true, -- 571
	supportsPortrait = false, -- 572
	defaultInputMode = "gamepad", -- 573
	supportedModes = {"gamepad", "touch"}, -- 574
	modePrefOrder = HANDHELD_MODE_PREFS, -- 575
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 576
	getPlatformCaps = function(self) -- 581
		local standaloneApk = isStandaloneApk() -- 582
		local cfg = getReleaseConfig() -- 583
		return { -- 584
			kind = "android", -- 585
			target = "handheld", -- 586
			isDesktop = false, -- 587
			isMobile = true, -- 588
			isWeb = false, -- 589
			isStandaloneAndroidApk = standaloneApk, -- 590
			canToggleFullscreen = false, -- 591
			canQuit = standaloneApk, -- 592
			hasBackButton = true, -- 593
			supportsHaptics = type(App.vibrate) == "function", -- 594
			needsAudioUnlock = false, -- 595
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 596
			defaultInputMode = "gamepad" -- 597
		} -- 597
	end, -- 581
	canToggleFullscreen = function(self) -- 601
		return false -- 602
	end, -- 601
	canQuitApp = function(self) -- 605
		return isStandaloneApk() -- 606
	end, -- 605
	isReleaseMode = function(self) -- 609
		local cfg = getReleaseConfig() -- 610
		return cfg ~= nil and cfg.isRelease == true -- 611
	end, -- 609
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 614
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 615
	end, -- 614
	triggerHaptics = function(self, seconds, enabled) -- 618
		triggerMobileHaptics(seconds, enabled) -- 619
	end, -- 618
	keyTagFor = function(self, action, mode, layout) -- 622
		return keyTagHandheld(action, mode, layout) -- 623
	end, -- 622
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 626
		return adaptWorldKeyTagHandheld(rawKeyTag, mode) -- 627
	end, -- 626
	adaptHintSentence = function(self, text, mode, layout) -- 630
		return adaptHintSentenceHandheld(text, mode, layout) -- 631
	end, -- 630
	controlsGuideRows = function(self, tab) -- 634
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD -- 635
	end, -- 634
	splashSkipHint = function(self, mode, layout) -- 638
		if mode == "touch" then -- 638
			return "轻触跳过" -- 639
		end -- 639
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过" -- 640
	end, -- 638
	titleFooterHint = function(self, mode, layout) -- 643
		if mode == "touch" then -- 643
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏" -- 645
		end -- 645
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程" -- 649
	end, -- 643
	chapterFooterHint = function(self, mode, confirmTag) -- 652
		if mode == "touch" then -- 652
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 653
		end -- 653
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 654
	end, -- 652
	pauseFooterHint = function(self, mode, layout) -- 657
		if mode == "touch" then -- 657
			return "轻触确认   ·   点「继续游戏」续行" -- 658
		end -- 658
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认" -- 659
	end, -- 657
	settingsFooterHint = function(self, mode, layout) -- 662
		if mode == "touch" then -- 662
			return "轻触任意条目切换   ·   设置自动保存" -- 663
		end -- 663
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停" -- 664
	end, -- 662
	controlsFooterRightHint = function(self, mode) -- 667
		if mode == "touch" then -- 667
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 668
		end -- 668
		return "LB / RB 或左右切换键位图" -- 669
	end, -- 667
	epilogueFooterHint = function(self, mode, layout) -- 672
		if mode == "touch" then -- 672
			return "轻触任一入口继续" -- 673
		end -- 673
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题" -- 674
	end, -- 672
	settingsRows = function(self) -- 677
		return HANDHELD_SETTINGS_ROWS -- 678
	end, -- 677
	settingsPauseLabel = function(self, settings) -- 681
		local pref = settings.modePref -- 682
		return "操控设置 · " .. modePrefLabelOf(pref) -- 683
	end, -- 681
	settingsHeaderTitle = function(self) -- 686
		return "操控与声音" -- 687
	end, -- 686
	settingsHeaderSummary = function(self, activeMode) -- 690
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 691
	end, -- 690
	settingsValueText = function(self, rowId, settings, activeMode) -- 694
		if rowId == "modePref" then -- 694
			local pref = settings.modePref -- 696
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref) -- 697
		end -- 697
		if rowId == "aimAssist" then -- 697
			return settings.aimAssist and "开（触屏与手柄共用）" or "关" -- 701
		end -- 701
		if rowId == "gpLayout" then -- 701
			return layoutLabelOf(settings.gamepadLayout) -- 702
		end -- 702
		if rowId == "crouchMode" then -- 702
			return settings.crouchToggle and "点按切换" or "持续按住" -- 703
		end -- 703
		if rowId == "touchOpacity" then -- 703
			return opacityLabelOf(settings.touchOpacity) -- 704
		end -- 704
		if rowId == "touchScale" then -- 704
			return scaleLabelOf(settings.touchScale) -- 705
		end -- 705
		if rowId == "haptics" then -- 705
			return settings.haptics and "开" or "关" -- 706
		end -- 706
		if rowId == "aspectMode" then -- 706
			return aspectModeLabelOf(settings.aspectMode) -- 707
		end -- 707
		if rowId == "assistHints" then -- 707
			return settings.assistHints and "开" or "关" -- 708
		end -- 708
		return volumeSettingText(rowId, settings) -- 709
	end, -- 694
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 712
		if rowId == "back" then -- 712
			return "back" -- 718
		end -- 718
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta) -- 719
		local wrap = math.abs(delta) >= 2 -- 720
		if rowId == "modePref" then -- 720
			input:cycleModePref(step) -- 722
			return "control" -- 723
		end -- 723
		if rowId == "aimAssist" then -- 723
			settings.aimAssist = not settings.aimAssist -- 726
			saveControlSettings(settings) -- 727
			return "control" -- 728
		end -- 728
		if rowId == "gpLayout" then -- 728
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 731
			input.gamepadLayout = settings.gamepadLayout -- 732
			saveControlSettings(settings) -- 733
			return "control" -- 734
		end -- 734
		if rowId == "crouchMode" then -- 734
			settings.crouchToggle = not settings.crouchToggle -- 737
			saveControlSettings(settings) -- 738
			return "control" -- 739
		end -- 739
		if rowId == "touchOpacity" then -- 739
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step) -- 742
			saveControlSettings(settings) -- 743
			return "control" -- 744
		end -- 744
		if rowId == "touchScale" then -- 744
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step) -- 747
			saveControlSettings(settings) -- 748
			return "control" -- 749
		end -- 749
		if rowId == "haptics" then -- 749
			settings.haptics = not settings.haptics -- 752
			saveControlSettings(settings) -- 753
			if settings.haptics then -- 753
				input:vibrate(0.018) -- 755
			end -- 755
			return "control" -- 757
		end -- 757
		if rowId == "aspectMode" then -- 757
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill" -- 760
			saveControlSettings(settings) -- 761
			return "viewport" -- 762
		end -- 762
		if rowId == "assistHints" then -- 762
			settings.assistHints = not settings.assistHints -- 765
			saveControlSettings(settings) -- 766
			return "assist" -- 767
		end -- 767
		if applyVolumeSetting(rowId, step, settings, wrap) then -- 767
			return "audio" -- 769
		end -- 769
		return "none" -- 770
	end, -- 712
	createDriver = function(self, settings) -- 773
		return __TS__New(HandheldInputDriver, settings) -- 774
	end -- 773
} -- 773
return ____exports -- 773