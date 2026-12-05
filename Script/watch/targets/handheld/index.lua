-- [ts]: index.ts
local ____lualib = require("lualib_bundle")
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local ____exports = {}
local ____Dora = require("Dora")
local App = ____Dora.App
local ____aim_assist = require("Script.watch.input.aim_assist")
local collectAimTargets = ____aim_assist.collectAimTargets
local projectMuzzle = ____aim_assist.projectMuzzle
local ____gamepad_core = require("Script.watch.input.gamepad_core")
local GamepadRouter = ____gamepad_core.GamepadRouter
local ____touch_core = require("Script.watch.input.touch_core")
local TouchRouter = ____touch_core.TouchRouter
local ____touch_hud_landscape = require("Script.watch.input.touch_hud_landscape")
local TouchControls = ____touch_hud_landscape.TouchControls
local ____play_prompts = require("Script.watch.fe.ui.play_prompts")
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay
local ____platform_mobile = require("Script.watch.platform_mobile")
local computeLandscapeSafeViewport = ____platform_mobile.computeLandscapeSafeViewport
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics
local ____controls_config = require("Script.watch.controls_config")
local DEADZONE_STEPS = ____controls_config.DEADZONE_STEPS
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS
local applyVolumeSetting = ____controls_config.applyVolumeSetting
local aspectModeLabelOf = ____controls_config.aspectModeLabelOf
local deadzoneLabelOf = ____controls_config.deadzoneLabelOf
local inputModeLabelOf = ____controls_config.inputModeLabelOf
local layoutLabelOf = ____controls_config.layoutLabelOf
local modeLockLabelOf = ____controls_config.modeLockLabelOf
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf
local modePrefLabelOf = ____controls_config.modePrefLabelOf
local nextStepValue = ____controls_config.nextStepValue
local opacityLabelOf = ____controls_config.opacityLabelOf
local saveControlSettings = ____controls_config.saveControlSettings
local scaleLabelOf = ____controls_config.scaleLabelOf
local volumeSettingText = ____controls_config.volumeSettingText
local ____target_types = require("Script.watch.target_types")
local getReleaseConfig = ____target_types.getReleaseConfig
local HANDHELD_MODE_PREFS = {"auto", "gamepad", "touch"}
local HANDHELD_SETTINGS_ROWS = {
	{id = "modeLock", title = "锁定操作模式"},
	{id = "modeSelect", title = "操作模式"},
	{id = "aimAssist", title = "瞄准磁吸"},
	{id = "gpLayout", title = "手柄确认键"},
	{id = "crouchMode", title = "手柄蹲伏方式"},
	{id = "deadzone", title = "摇杆死区"},
	{id = "touchOpacity", title = "触控按键透度"},
	{id = "touchScale", title = "触控按键大小"},
	{id = "haptics", title = "触觉震动反馈"},
	{id = "masterVol", title = "主音量"},
	{id = "bgmVol", title = "音乐音量"},
	{id = "sfxVol", title = "音效与环境"},
	{id = "voiceVol", title = "人声音量"},
	{id = "aspectMode", title = "画面比例"},
	{id = "assistHints", title = "游戏辅助"},
	{id = "back", title = "返回暂歇菜单"}
}
local GUIDE_GAMEPAD = {subtitle = "手柄操作说明 · 掌机横屏", soldierRows = {
	{"左摇杆 / 十字键", "左右、前后纵深移动"},
	{"右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"},
	{"按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"},
	{"A 键", "平地翻滚 / 靠近矮柜翻越"},
	{"Y / RB 键", "递物 / 轻敲安抚 / 按住推车"},
	{"B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"},
	{"START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"}
}, childRows = {
	{"左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"},
	{"B 键", "蹲伏隐蔽 · 穿低拱与桌底"},
	{"A 键", "跳跃攀上石阶与矮台"},
	{"Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"},
	{"RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"},
	{"START / BACK", "暂歇 / 长按重试检查点"}
}}
local GUIDE_TOUCH = {subtitle = "触屏操作说明 · 掌机横屏", soldierRows = {
	{"左水墨摇杆", "全向走位与里外道切线"},
	{"点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"},
	{"掩体开关", "轻点贴靠掩体，再点或翻滚离掩"},
	{"翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"},
	{"交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"},
	{"换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"}
}, childRows = {
	{"摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"},
	{"蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"},
	{"跳跃钮", "攀上石阶、红布车与矮台"},
	{"投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"},
	{"交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"},
	{"右上暂歇", "顶栏随时暂歇，手柄与触屏可混用"}
}}
local function isStandaloneApk()
	local cfg = getReleaseConfig()
	return cfg ~= nil and cfg.platform == "Android"
end
local function keyTagHandheld(action, mode, layout)
	if mode == "touch" then
		if action == "interact" then
			return "点按"
		end
		if action == "jump" then
			return "跳/滚"
		end
		if action == "crouch" then
			return "蹲伏"
		end
		if action == "cover" then
			return "掩体"
		end
		if action == "fire" then
			return "开火"
		end
		if action == "aim" then
			return "拖投瓶"
		end
		if action == "pause" then
			return "暂歇"
		end
		if action == "retry" then
			return "重试"
		end
		if action == "confirm" then
			return "点选"
		end
		if action == "back" then
			return "返回"
		end
		return "穿梭"
	end
	local confirmBtn = layout == "nintendo" and "B" or "A"
	local backBtn = layout == "nintendo" and "A" or "B"
	if action == "interact" then
		return "Y / RB"
	end
	if action == "jump" then
		return "A"
	end
	if action == "crouch" then
		return "B"
	end
	if action == "cover" then
		return "LT / LB"
	end
	if action == "fire" then
		return "RT / X"
	end
	if action == "aim" then
		return "RT / X"
	end
	if action == "pause" then
		return "START"
	end
	if action == "retry" then
		return "长按 BACK"
	end
	if action == "confirm" then
		return confirmBtn
	end
	if action == "back" then
		return backBtn
	end
	return "L3"
end
local function adaptWorldKeyTagHandheld(rawKeyTag, mode)
	if mode == "touch" then
		if rawKeyTag == "E" then
			return "轻触"
		end
		if rawKeyTag == "按住 E" then
			return "长按交互"
		end
		if rawKeyTag == "松开再按住 E" then
			return "松开再长按"
		end
		if rawKeyTag == "按住 E + D" or rawKeyTag == "E 握柄 + D" then
			return "点推车+摇杆"
		end
		if rawKeyTag == "F" or rawKeyTag == "左键" then
			return "开火"
		end
		if rawKeyTag == "按住 F" then
			return "拖投瓶"
		end
		if rawKeyTag == "松开 F" then
			return "松手投"
		end
		if rawKeyTag == "按住 Ctrl" then
			return "点蹲伏"
		end
		if rawKeyTag == "按住 Shift" then
			return "点掩体"
		end
		if rawKeyTag == "连线" then
			return "一笔划连"
		end
		return rawKeyTag
	end
	if rawKeyTag == "E" then
		return "Y"
	end
	if rawKeyTag == "按住 E" then
		return "按住 Y"
	end
	if rawKeyTag == "松开再按住 E" then
		return "松开再按 Y"
	end
	if rawKeyTag == "按住 E + D" then
		return "按住 Y + 右"
	end
	if rawKeyTag == "E 握柄 + D" then
		return "Y 握柄 + 右"
	end
	if rawKeyTag == "F" or rawKeyTag == "左键" then
		return "RT / X"
	end
	if rawKeyTag == "按住 F" then
		return "按住 RT"
	end
	if rawKeyTag == "松开 F" then
		return "松开 RT"
	end
	if rawKeyTag == "按住 Ctrl" then
		return "按住 B"
	end
	if rawKeyTag == "按住 Shift" then
		return "按住 LT"
	end
	if rawKeyTag == "连线" then
		return "摇杆/触屏连线"
	end
	if rawKeyTag == "→" then
		return "右推摇杆"
	end
	return rawKeyTag
end
local function adaptHintSentenceHandheld(text, mode, layout)
	if text == "" then
		return text
	end
	if mode == "touch" then
		return table.concat(
			__TS__StringSplit(
				table.concat(
					__TS__StringSplit(
						table.concat(
							__TS__StringSplit(
								table.concat(
									__TS__StringSplit(
										table.concat(
											__TS__StringSplit(
												table.concat(
													__TS__StringSplit(
														table.concat(
															__TS__StringSplit(
																table.concat(
																	__TS__StringSplit(
																		table.concat(
																			__TS__StringSplit(
																				table.concat(
																					__TS__StringSplit(
																						table.concat(
																							__TS__StringSplit(
																								table.concat(
																									__TS__StringSplit(
																										table.concat(
																											__TS__StringSplit(
																												table.concat(
																													__TS__StringSplit(
																														table.concat(
																															__TS__StringSplit(
																																table.concat(
																																	__TS__StringSplit(
																																		table.concat(
																																			__TS__StringSplit(
																																				table.concat(
																																					__TS__StringSplit(
																																						table.concat(
																																							__TS__StringSplit(
																																								table.concat(
																																									__TS__StringSplit(
																																										table.concat(
																																											__TS__StringSplit(
																																												table.concat(
																																													__TS__StringSplit(
																																														table.concat(
																																															__TS__StringSplit(
																																																table.concat(
																																																	__TS__StringSplit(
																																																		table.concat(
																																																			__TS__StringSplit(
																																																				table.concat(
																																																					__TS__StringSplit(
																																																						table.concat(
																																																							__TS__StringSplit(
																																																								table.concat(
																																																									__TS__StringSplit(
																																																										table.concat(
																																																											__TS__StringSplit(
																																																												table.concat(
																																																													__TS__StringSplit(
																																																														table.concat(
																																																															__TS__StringSplit(
																																																																table.concat(
																																																																	__TS__StringSplit(
																																																																		table.concat(
																																																																			__TS__StringSplit(
																																																																				table.concat(
																																																																					__TS__StringSplit(
																																																																						table.concat(
																																																																							__TS__StringSplit(
																																																																								table.concat(
																																																																									__TS__StringSplit(
																																																																										table.concat(
																																																																											__TS__StringSplit(
																																																																												table.concat(
																																																																													__TS__StringSplit(
																																																																														table.concat(
																																																																															__TS__StringSplit(
																																																																																table.concat(
																																																																																	__TS__StringSplit(
																																																																																		table.concat(
																																																																																			__TS__StringSplit(text, "按住 [E]+[D]"),
																																																																																			"点按推/拉车并推摇杆"
																																																																																		),
																																																																																		"[E]+[D]"
																																																																																	),
																																																																																	"推/拉车并推摇杆"
																																																																																),
																																																																																"速按 [CTRL]"
																																																																															),
																																																																															"点按「蹲伏」"
																																																																														),
																																																																														"按住 [CTRL]"
																																																																													),
																																																																													"点按「蹲伏」"
																																																																												),
																																																																												"按 [CTRL]"
																																																																											),
																																																																											"点按「蹲伏」"
																																																																										),
																																																																										"[CTRL]"
																																																																									),
																																																																									"「蹲伏」"
																																																																								),
																																																																								"按住 [SHIFT]"
																																																																							),
																																																																							"点按「轻步/掩体」"
																																																																						),
																																																																						"[SHIFT]"
																																																																					),
																																																																					"「轻步/掩体」"
																																																																				),
																																																																				"按住 [F]"
																																																																			),
																																																																			"按住「投瓶」拖拽"
																																																																		),
																																																																		"[F]"
																																																																	),
																																																																	"「投瓶」"
																																																																),
																																																																"按住 E"
																																																															),
																																																															"长按「交互」"
																																																														),
																																																														"按 [E]"
																																																													),
																																																													"点按「交互」"
																																																												),
																																																												"[E]"
																																																											),
																																																											"「交互」"
																																																										),
																																																										"方向键"
																																																									),
																																																									"左下摇杆"
																																																								),
																																																								"按 [ESC]"
																																																							),
																																																							"轻触右上「暂歇」"
																																																						),
																																																						"[ESC]"
																																																					),
																																																					"右上「暂歇」"
																																																				),
																																																				"按 [SPACE]"
																																																			),
																																																			"点按「翻滚/跳跃」"
																																																		),
																																																		"[SPACE]"
																																																	),
																																																	"「翻滚/跳跃」"
																																																),
																																																"按 [R]"
																																															),
																																															"在暂歇菜单重试"
																																														),
																																														"[A/D]"
																																													),
																																													"左下摇杆"
																																												),
																																												"[W/S]"
																																											),
																																											"摇杆上下"
																																										),
																																										"[W]"
																																									),
																																									"摇杆向上"
																																								),
																																								"[S]"
																																							),
																																							"摇杆向下"
																																						),
																																						"鼠标瞄准，左键发射火铳"
																																					),
																																					"点屏或拖「开火」发射火铳"
																																				),
																																				"左键先手击倒"
																																			),
																																			"点屏或「开火」先手击倒"
																																		),
																																		"左键发射火铳"
																																	),
																																	"点屏或「开火」发射火铳"
																																),
																																"左键发铳"
																															),
																															"点屏或「开火」发铳"
																														),
																														"左键"
																													),
																													"点屏或「开火」"
																												),
																												"鼠标"
																											),
																											"触屏"
																										),
																										"按 E 再次启程"
																									),
																									"轻触屏幕再次启程"
																								),
																								"点按 E"
																							),
																							"点按「交互」"
																						),
																						"点 E"
																					),
																					"点按「交互」"
																				),
																				"按 E"
																			),
																			"点按「交互」"
																		),
																		"按住 F"
																	),
																	"按住「投瓶」"
																),
																"按 F"
															),
															"「开火」"
														),
														"点 F"
													),
													"「开火」"
												),
												"按空格"
											),
											"「跳跃」"
										),
										"空格"
									),
									"「跳跃」"
								),
								"按 Q"
							),
							"「换弹」"
						),
						"按 T"
					),
					"「穿梭」"
				),
				"Esc 暂歇"
			),
			"轻触右上暂歇"
		)
	end
	local backBtn = layout == "nintendo" and "A" or "B"
	return table.concat(
		__TS__StringSplit(
			table.concat(
				__TS__StringSplit(
					table.concat(
						__TS__StringSplit(
							table.concat(
								__TS__StringSplit(
									table.concat(
										__TS__StringSplit(
											table.concat(
												__TS__StringSplit(
													table.concat(
														__TS__StringSplit(
															table.concat(
																__TS__StringSplit(
																	table.concat(
																		__TS__StringSplit(
																			table.concat(
																				__TS__StringSplit(
																					table.concat(
																						__TS__StringSplit(
																							table.concat(
																								__TS__StringSplit(
																									table.concat(
																										__TS__StringSplit(
																											table.concat(
																												__TS__StringSplit(
																													table.concat(
																														__TS__StringSplit(
																															table.concat(
																																__TS__StringSplit(
																																	table.concat(
																																		__TS__StringSplit(
																																			table.concat(
																																				__TS__StringSplit(
																																					table.concat(
																																						__TS__StringSplit(
																																							table.concat(
																																								__TS__StringSplit(
																																									table.concat(
																																										__TS__StringSplit(
																																											table.concat(
																																												__TS__StringSplit(
																																													table.concat(
																																														__TS__StringSplit(
																																															table.concat(
																																																__TS__StringSplit(
																																																	table.concat(
																																																		__TS__StringSplit(
																																																			table.concat(
																																																				__TS__StringSplit(
																																																					table.concat(
																																																						__TS__StringSplit(
																																																							table.concat(
																																																								__TS__StringSplit(
																																																									table.concat(
																																																										__TS__StringSplit(
																																																											table.concat(
																																																												__TS__StringSplit(
																																																													table.concat(
																																																														__TS__StringSplit(
																																																															table.concat(
																																																																__TS__StringSplit(
																																																																	table.concat(
																																																																		__TS__StringSplit(
																																																																			table.concat(
																																																																				__TS__StringSplit(
																																																																					table.concat(
																																																																						__TS__StringSplit(text, "[SHIFT]"),
																																																																						"[LT/LB]"
																																																																					),
																																																																					"[CTRL]"
																																																																				),
																																																																				"[B]"
																																																																			),
																																																																			"[E]+[D]"
																																																																		),
																																																																		"[Y]+右推"
																																																																	),
																																																																	"[E]"
																																																																),
																																																																"[Y]"
																																																															),
																																																															"[F]"
																																																														),
																																																														"[RT/X]"
																																																													),
																																																													"[SPACE]"
																																																												),
																																																												"[A]"
																																																											),
																																																											"[W/S]"
																																																										),
																																																										"左摇杆上下"
																																																									),
																																																									"[A/D]"
																																																								),
																																																								"左摇杆左右"
																																																							),
																																																							"[W]"
																																																						),
																																																						"左摇杆向上"
																																																					),
																																																					"[S]"
																																																				),
																																																				"左摇杆向下"
																																																			),
																																																			"[ESC]"
																																																		),
																																																		"[START]"
																																																	),
																																																	"[R]"
																																																),
																																																"长按 [BACK]"
																																															),
																																															"鼠标瞄准，左键发射火铳"
																																														),
																																														"右摇杆瞄准，按 [RT/X] 发射火铳"
																																													),
																																													"左键先手击倒"
																																												),
																																												"按 [RT/X] 先手击倒"
																																											),
																																											"左键发射火铳"
																																										),
																																										"按 [RT/X] 发射火铳"
																																									),
																																									"左键发铳"
																																								),
																																								"按 [RT/X] 发铳"
																																							),
																																							"按 E 再次启程"
																																						),
																																						"按 Y 再次启程"
																																					),
																																					"按住 E"
																																				),
																																				"按住 Y"
																																			),
																																			"点按 E"
																																		),
																																		"按 Y"
																																	),
																																	"点 E"
																																),
																																"按 Y"
																															),
																															"按 E"
																														),
																														"按 Y"
																													),
																													"按住 F"
																												),
																												"按住 RT"
																											),
																											"按 F"
																										),
																										"按 RT/X"
																									),
																									"点 F"
																								),
																								"按 RT/X"
																							),
																							"按空格"
																						),
																						"按 A"
																					),
																					"空格"
																				),
																				"A"
																			),
																			"按左键"
																		),
																		"按 RT/X"
																	),
																	"点左键"
																),
																"按 RT/X"
															),
															"左键"
														),
														"RT/X"
													),
													"按 Q"
												),
												"按 B / R3"
											),
											"点 Q"
										),
										"按 B / R3"
									),
									"按 T"
								),
								"按 L3"
							),
							"方向键"
						),
						"左摇杆"
					),
					"Esc 暂歇"
				),
				"START 暂歇"
			),
			"返回"
		),
		("按 " .. backBtn) .. " 返回" or ","
	)
end
local HandheldInputDriver = __TS__Class()
HandheldInputDriver.name = "HandheldInputDriver"
function HandheldInputDriver.prototype.____constructor(self, settings)
	self.defaultMode = "gamepad"
	self.lastEnemyTargets = {}
	self.settings = settings
	if settings.modePref == "kbm" then
		settings.modePref = "auto"
	end
	self.touchRouter = __TS__New(TouchRouter, settings, {enableMouseCompat = false, enablePortrait = false})
	self.gamepadRouter = __TS__New(GamepadRouter, settings)
end
function HandheldInputDriver.prototype.attach(self, parent, _hooks)
	self.touchRouter:attach(parent)
	self.gamepadRouter:attach(parent)
	if self.touchControls == nil then
		self.touchControls = __TS__New(TouchControls, parent)
	end
end
function HandheldInputDriver.prototype.syncFrame(self, ctx)
	local vp = ctx.viewport
	local p = ctx.play
	local isPlayMode = ctx.mode == 1 and ctx.screen == "play" and p ~= nil
	local gameplayActive = isPlayMode
	local ____temp_2 = not gameplayActive or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or ctx.ledgerOpen == true
	if not ____temp_2 then
		local ____opt_0 = p.tutorialGuide
		____temp_2 = (____opt_0 and ____opt_0.completed) == true
	end
	local modal = ____temp_2
	local reloadActive = isPlayMode and p ~= nil and not p.paused and p.reloadOpen
	local craftActive = isPlayMode and p ~= nil and not p.paused and p.craftBench.active
	local talentOfferCount = #ctx.storyTalentBoxes
	local ____temp_3
	if isPlayMode and p ~= nil then
		____temp_3 = isCutsceneBlockingPlay(p)
	else
		____temp_3 = false
	end
	local cutsceneBlocking = ____temp_3
	local allowDepth = p ~= nil and p.room.depth ~= nil
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower")
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not modal and not cutsceneBlocking and p.escort.state ~= "calming"
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed and not modal and not cutsceneBlocking
	local inLowArch = p ~= nil and p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h
	local inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end"
	local enemyTargets = canShoot and self.settings.aimAssist and p ~= nil and collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH) or ({})
	self.lastSyncCtx = ctx
	self.lastEnemyTargets = enemyTargets
	self:syncTouchOverlay(ctx)
	local muzzle = p ~= nil and projectMuzzle(p, ctx.cam) or nil
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38
	local gpCtx = {
		stageW = vp.stageW,
		stageH = vp.stageH,
		uiScale = vp.uiScale,
		modal = modal,
		gameplayActive = gameplayActive,
		reloadActive = reloadActive,
		craftActive = craftActive,
		talentOfferCount = talentOfferCount,
		childMode = p ~= nil and p.childMode,
		allowDepth = allowDepth,
		canShoot = canShoot,
		canBottleAim = canBottleAim,
		playerRolling = p ~= nil and p.player.rollT > 0,
		inLowArch = inLowArch,
		inTowerEnd = inTowerEnd,
		playerFacing = p ~= nil and p.player.facing or 1,
		playerScreenX = playerScreenX,
		playerScreenY = playerScreenY,
		enemyTargets = enemyTargets
	}
	self.gamepadRouter:setFrameContext(gpCtx, ctx.dt)
end
function HandheldInputDriver.prototype.renderOverlay(self)
	local ____opt_8 = self.touchControls
	if ____opt_8 ~= nil then
		____opt_8:render(self.touchRouter)
	end
end
function HandheldInputDriver.prototype.clearTransient(self, keepTouchToggles)
	self.touchRouter:releaseAll(keepTouchToggles)
	self.gamepadRouter:clearTransient()
end
function HandheldInputDriver.prototype.vibrate(self, seconds)
	self.touchRouter:vibrate(seconds)
end
function HandheldInputDriver.prototype.syncTouchOverlay(self, ctx, modeOverride, dtOverride)
	if self.touchControls == nil then
		return
	end
	local pref = self.settings.modePref
	local activeMode = modeOverride or ctx.input.inputMode
	local modeLocked = pref ~= "auto"
	local inMenuScreen = ctx.screen ~= "play" or ctx.play == nil or ctx.play.paused
	local ____temp_11
	if pref == "touch" then
		____temp_11 = true
	else
		local ____temp_10
		if pref == "gamepad" then
			____temp_10 = false
		else
			____temp_10 = activeMode == "touch"
		end
		____temp_11 = ____temp_10
	end
	local overlayActive = ____temp_11
	self.touchControls:syncContext({
		viewport = ctx.viewport,
		mode = ctx.mode,
		screen = ctx.screen,
		play = ctx.play,
		run = ctx.run,
		cam = ctx.cam,
		router = self.touchRouter,
		overlayActive = overlayActive,
		activeInputMode = activeMode,
		modeLocked = modeLocked,
		inMenuScreen = inMenuScreen,
		allowAutoGameplayTouch = pref == "auto" or pref == "touch",
		allowMouseOnOverlay = false,
		showWebTopPills = false,
		canToggleFullscreen = false,
		assistHintsEnabled = ctx.assistHintsEnabled,
		isMuted = ctx.isMuted,
		isFullscreen = false,
		storyTalentBoxes = ctx.storyTalentBoxes,
		escortDeathBoxes = ctx.escortDeathBoxes,
		ledgerOpen = ctx.ledgerOpen,
		ledgerBox = ctx.ledgerBox,
		talentToggleBox = ctx.talentToggleBox,
		hudPauseBox = ctx.hudPauseBox,
		tutorialQuick = ctx.tutorialQuick,
		jitTipClose = ctx.jitTipClose,
		reloadWheelLayout = ctx.reloadWheelLayout,
		craftSelectedIdx = ctx.craftSelectedIdx,
		enemyTargets = self.lastEnemyTargets,
		dt = dtOverride ~= nil and dtOverride or ctx.dt
	})
end
function HandheldInputDriver.prototype.onInputModeChanged(self, mode)
	if mode ~= "touch" then
		self.touchRouter:releaseAll(false)
	end
	if mode ~= "gamepad" then
		self.gamepadRouter:clearTransient()
	end
	if self.lastSyncCtx ~= nil then
		self:syncTouchOverlay(self.lastSyncCtx, mode, 0)
	end
end
function HandheldInputDriver.prototype.shouldShowTouchControls(self, input, _vp)
	if self.settings.modePref == "touch" then
		return true
	end
	if self.settings.modePref == "gamepad" then
		return false
	end
	return input.inputMode == "touch"
end
function HandheldInputDriver.prototype.getTouchRouter(self)
	return self.touchRouter
end
function HandheldInputDriver.prototype.getGamepadRouter(self)
	return self.gamepadRouter
end
function HandheldInputDriver.prototype.getTouchControls(self)
	return self.touchControls
end
function HandheldInputDriver.prototype.injectTouch(self, phase, id, x, y, fromMouse)
	self.touchRouter:injectTouch(
		phase,
		id,
		x,
		y,
		fromMouse == true
	)
end
function HandheldInputDriver.prototype.setGamepadSim(self, state)
	self.gamepadRouter:setSimulatedState(state)
end
function HandheldInputDriver.prototype.pollInto(self, input)
	input.gamepadLayout = self.settings.gamepadLayout
	local touch = self.touchRouter:consumeSnapshot()
	local gp = self.gamepadRouter:consumeSnapshot()
	if gp.hadGamepadInput or touch.hadRealTouch then
		input.userInteracted = true
	end
	local pref = self.settings.modePref
	if pref == "gamepad" or pref == "touch" then
		input:setInputMode(pref)
	elseif gp.hadGamepadInput then
		input:setInputMode("gamepad")
	elseif touch.hadGameplayTouch then
		input:setInputMode("touch")
	elseif input.inputMode == "kbm" then
		input:setInputMode("gamepad")
	end
	local activeMode = input.inputMode
	local modeLocked = pref ~= "auto"
	local syncCtx = self.lastSyncCtx
	local inMenuScreen = syncCtx == nil or syncCtx.screen ~= "play" or syncCtx.play == nil or syncCtx.play.paused
	local inSettingsScreen = syncCtx ~= nil and syncCtx.settingsOpen == true
	local inActivePlay = syncCtx ~= nil and syncCtx.screen == "play" and syncCtx.play ~= nil and not syncCtx.play.paused
	local acceptGp = not modeLocked or activeMode == "gamepad"
	local acceptTouch = not modeLocked or activeMode == "touch"
	input.moveX = acceptGp and gp.moveX ~= 0 and gp.moveX or (acceptTouch and touch.moveX or 0)
	input.moveY = acceptGp and gp.moveY ~= 0 and gp.moveY or (acceptTouch and touch.moveY or 0)
	input:applyKeyHeld(
		acceptGp and gp.jumpHeld or acceptTouch and touch.jumpHeld,
		acceptGp and gp.crouchHeld or acceptTouch and touch.crouchHeld,
		acceptGp and gp.coverHeld or acceptTouch and touch.coverHeld,
		acceptGp and gp.interactHeld or acceptTouch and touch.interactHeld,
		acceptGp and gp.aimHeld or acceptTouch and touch.aimHeld,
		acceptGp and gp.fireHeld or acceptTouch and touch.fireHeld,
		acceptGp and gp.flareHeld,
		false,
		false,
		false,
		false
	)
	input:resetFrameSignals()
	if acceptGp then
		if gp.jumpPressed then
			input.jump.pressed = true
		end
		if gp.crouchPressed then
			input.crouch.pressed = true
		end
		if gp.interactPressed then
			input.interact.pressed = true
		end
		if gp.aimPressed then
			input.aim.pressed = true
		end
		if gp.firePressed then
			input.fire.pressed = true
		end
		if gp.flarePressed then
			input.flare.pressed = true
		end
		if gp.pausePressed then
			input.pause.pressed = true
		end
		if gp.retryPressed then
			input.retry.pressed = true
		end
		if gp.artifactPressed then
			input.artifactTogglePressed = true
		end
		if gp.anyActionEdge then
			input.splashSkipPressed = true
		end
		if gp.bottleCanceled then
			input.bottleCanceled = true
			input.aim.held = false
			input.aim.pressed = false
			input.aim.released = false
		end
		input.navUp = gp.navUp
		input.navDown = gp.navDown
		input.navLeft = gp.navLeft
		input.navRight = gp.navRight
		input.navConfirm = gp.navConfirm
		input.navBack = gp.navBack
		input.navPrevTab = gp.navPrevTab
		input.navNextTab = gp.navNextTab
		input.reloadDirCol = gp.reloadDirCol
		input.reloadDirRow = gp.reloadDirRow
		input.reloadStepEdge = gp.reloadStepEdge
		input.reloadAutoStep = gp.reloadAutoStep
		input.reloadConfirm = gp.reloadConfirm
		input.reloadReset = gp.reloadReset
		input.talentDelta = gp.talentDelta
		input.talentConfirm = gp.talentConfirm
		input.talentToggle = gp.talentToggle
		input.retryHoldProgress = gp.retryHoldProgress
	end
	if acceptTouch then
		if touch.jumpPressed then
			input.jump.pressed = true
		end
		if touch.interactPressed then
			input.interact.pressed = true
		end
		if touch.firePressed then
			input.fire.pressed = true
		end
		if touch.flarePressed then
			input.flare.pressed = true
		end
		if touch.pausePressed then
			input.pause.pressed = true
		end
		if touch.retryPressed then
			input.retry.pressed = true
		end
		if touch.artifactPressed then
			input.artifactTogglePressed = true
		end
		if touch.mutePressed then
			input.muteTogglePressed = true
		end
		if touch.anyTapBegan then
			input.splashSkipPressed = true
		end
		if touch.zoneTap ~= "" then
			input.touchZoneTap = touch.zoneTap
		end
		if touch.navUp then
			input.navUp = true
		end
		if touch.navDown then
			input.navDown = true
		end
		if touch.navLeft then
			input.navLeft = true
		end
		if touch.navRight then
			input.navRight = true
		end
		if touch.navConfirm then
			input.navConfirm = true
		end
		if touch.navBack then
			input.navBack = true
		end
		if touch.bottleCanceled then
			input.bottleCanceled = true
			input.aim.held = false
			input.aim.pressed = false
			input.aim.released = false
		end
	end
	if modeLocked and inActivePlay and activeMode == "gamepad" and touch.emergencyPausePressed then
		input.pause.pressed = true
	end
	if modeLocked and inSettingsScreen and activeMode ~= "gamepad" then
		if gp.dpadUp then
			input.navUp = true
		end
		if gp.dpadDown then
			input.navDown = true
		end
		if gp.dpadLeft then
			input.navLeft = true
		end
		if gp.dpadRight then
			input.navRight = true
		end
		if gp.navConfirm then
			input.navConfirm = true
		end
		if gp.navBack then
			input.navBack = true
		end
	end
	input.craftConfirm = input.navConfirm
	input.craftCancel = input.navBack
	input.frameInteractPressed = input.interact.pressed
	local allowTouchUiPtr = acceptTouch or modeLocked and inMenuScreen
	if allowTouchUiPtr and (touch.uiHeld or touch.uiPressed or touch.uiReleased or touch.uiInside) then
		input.uiX = touch.uiX
		input.uiY = touch.uiY
		input.uiDx = touch.uiDx
		input.uiDy = touch.uiDy
		input.uiInside = touch.uiInside
		input.uiHeld = touch.uiHeld
		input.uiPressed = touch.uiPressed
		input.uiReleased = touch.uiReleased
		input.uiRightPressed = false
		if touch.uiHeld or touch.uiPressed then
			input.mdx = touch.uiDx
			input.mdy = touch.uiDy
			input.mx = touch.uiX
			input.my = touch.uiY
			input.inside = true
		elseif touch.hasAim then
			input.mdx = touch.aimX - input.mx
			input.mdy = touch.aimY - input.my
			input.mx = touch.aimX
			input.my = touch.aimY
			input.inside = true
		else
			input.mdx = 0
			input.mdy = 0
			input.inside = touch.uiInside
		end
		return
	end
	if input.inputMode == "gamepad" then
		if gp.hasAim then
			input.mdx = gp.aimX - input.mx
			input.mdy = gp.aimY - input.my
			input.mx = gp.aimX
			input.my = gp.aimY
			input.inside = true
		else
			input.mdx = 0
			input.mdy = 0
			input.inside = false
		end
		input.uiX = input.mx
		input.uiY = input.my
		input.uiDx = 0
		input.uiDy = 0
		input.uiInside = false
		input.uiHeld = false
		input.uiPressed = false
		input.uiReleased = false
		input.uiRightPressed = false
		return
	end
	if touch.hasAim then
		input.mdx = touch.aimX - input.mx
		input.mdy = touch.aimY - input.my
		input.mx = touch.aimX
		input.my = touch.aimY
		input.inside = true
	else
		input.mdx = 0
		input.mdy = 0
		input.inside = false
	end
	input.uiDx = 0
	input.uiDy = 0
	input.uiInside = false
	input.uiHeld = false
	input.uiPressed = false
	input.uiReleased = false
	input.uiRightPressed = false
end
____exports.TARGET = {
	id = "handheld",
	supportsKbm = false,
	supportsTouch = true,
	supportsGamepad = true,
	supportsPortrait = false,
	defaultInputMode = "gamepad",
	supportedModes = {"gamepad", "touch"},
	modePrefOrder = HANDHELD_MODE_PREFS,
	controlsGuideTabs = {{mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}},
	getPlatformCaps = function(self)
		local standaloneApk = isStandaloneApk()
		local cfg = getReleaseConfig()
		return {
			kind = "android",
			target = "handheld",
			isDesktop = false,
			isMobile = true,
			isWeb = false,
			isStandaloneAndroidApk = standaloneApk,
			canToggleFullscreen = false,
			canQuit = standaloneApk,
			hasBackButton = true,
			supportsHaptics = type(App.vibrate) == "function",
			needsAudioUnlock = false,
			isRelease = cfg ~= nil and cfg.isRelease == true,
			defaultInputMode = "gamepad"
		}
	end,
	canToggleFullscreen = function(self)
		return false
	end,
	canQuitApp = function(self)
		return isStandaloneApk()
	end,
	isReleaseMode = function(self)
		local cfg = getReleaseConfig()
		return cfg ~= nil and cfg.isRelease == true
	end,
	computeStageViewport = function(self, fullW, fullH, aspectMode)
		return computeLandscapeSafeViewport(fullW, fullH, aspectMode)
	end,
	triggerHaptics = function(self, seconds, enabled)
		triggerMobileHaptics(seconds, enabled)
	end,
	keyTagFor = function(self, action, mode, layout)
		return keyTagHandheld(action, mode, layout)
	end,
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout)
		return adaptWorldKeyTagHandheld(rawKeyTag, mode)
	end,
	adaptHintSentence = function(self, text, mode, layout)
		return adaptHintSentenceHandheld(text, mode, layout)
	end,
	controlsGuideRows = function(self, tab)
		return tab == "touch" and GUIDE_TOUCH or GUIDE_GAMEPAD
	end,
	splashSkipHint = function(self, mode, layout)
		if mode == "touch" then
			return "轻触跳过"
		end
		return keyTagHandheld("confirm", "gamepad", layout) .. " / START  跳过"
	end,
	titleFooterHint = function(self, mode, layout)
		if mode == "touch" then
			return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持手柄与触屏"
		end
		return ("左摇杆 / 十字键择项   ·   " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 或点选启程"
	end,
	chapterFooterHint = function(self, mode, confirmTag)
		if mode == "touch" then
			return "轻触驿站预览   ·   再点或轻触入此卷章"
		end
		return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入"
	end,
	pauseFooterHint = function(self, mode, layout)
		if mode == "touch" then
			return "轻触确认   ·   点「继续游戏」续行"
		end
		return ((keyTagHandheld("back", "gamepad", layout) .. " / START 续行   ·   ") .. keyTagHandheld("confirm", "gamepad", layout)) .. " 确认"
	end,
	settingsFooterHint = function(self, mode, layout)
		if mode == "touch" then
			return "轻触任意条目切换   ·   设置自动保存"
		end
		return ((("左右或 " .. keyTagHandheld("confirm", "gamepad", layout)) .. " 切换   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回暂停"
	end,
	controlsFooterRightHint = function(self, mode)
		if mode == "touch" then
			return "轻触右上页签切图 · 暂歇菜单可调操控设置"
		end
		return "LB / RB 或左右切换键位图"
	end,
	epilogueFooterHint = function(self, mode, layout)
		if mode == "touch" then
			return "轻触任一入口继续"
		end
		return ((keyTagHandheld("confirm", "gamepad", layout) .. " 确认   ·   ") .. keyTagHandheld("back", "gamepad", layout)) .. " 返回标题"
	end,
	settingsRows = function(self)
		return HANDHELD_SETTINGS_ROWS
	end,
	settingsPauseLabel = function(self, settings)
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref)
	end,
	settingsHeaderTitle = function(self)
		return "操控与声音"
	end,
	settingsHeaderSummary = function(self, activeMode, settings)
		local stateText = settings ~= nil and settings.modePref ~= "auto" and "已锁定" or "自动切换"
		return ((("当前模式：" .. inputModeLabelOf(activeMode)) .. "（") .. stateText) .. "） · 操控与音量实时生效"
	end,
	settingsValueText = function(self, rowId, settings, activeMode)
		if rowId == "modeLock" then
			return modeLockLabelOf(settings.modePref)
		end
		if rowId == "modeSelect" then
			return settings.modePref == "auto" and "自动 · " .. inputModeLabelOf(activeMode) or modePrefLabelOf(settings.modePref)
		end
		if rowId == "modePref" then
			local pref = settings.modePref
			return pref == "auto" and ("自动切换（" .. inputModeLabelOf(activeMode)) .. "）" or "锁定 · " .. modePrefLabelOf(pref)
		end
		if rowId == "aimAssist" then
			return settings.aimAssist and "开（触屏与手柄共用）" or "关"
		end
		if rowId == "gpLayout" then
			return layoutLabelOf(settings.gamepadLayout)
		end
		if rowId == "crouchMode" then
			return settings.crouchToggle and "点按切换" or "持续按住"
		end
		if rowId == "deadzone" then
			return deadzoneLabelOf(settings.deadzoneLeft)
		end
		if rowId == "touchOpacity" then
			return opacityLabelOf(settings.touchOpacity)
		end
		if rowId == "touchScale" then
			return scaleLabelOf(settings.touchScale)
		end
		if rowId == "haptics" then
			return settings.haptics and "开" or "关"
		end
		if rowId == "aspectMode" then
			return aspectModeLabelOf(settings.aspectMode)
		end
		if rowId == "assistHints" then
			return settings.assistHints and "开" or "关"
		end
		return volumeSettingText(rowId, settings)
	end,
	applySettingsDelta = function(self, rowId, delta, settings, input)
		if rowId == "back" then
			return "back"
		end
		local step = delta >= 2 and 1 or (delta <= -2 and -1 or delta)
		local wrap = math.abs(delta) >= 2
		if rowId == "modeLock" then
			input:toggleModeLock()
			return "control"
		end
		if rowId == "modeSelect" then
			input:cycleLockedMode(step)
			return "control"
		end
		if rowId == "modePref" then
			input:cycleModePref(step)
			return "control"
		end
		if rowId == "aimAssist" then
			settings.aimAssist = not settings.aimAssist
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "gpLayout" then
			settings.gamepadLayout = settings.gamepadLayout == "xbox" and "nintendo" or "xbox"
			input.gamepadLayout = settings.gamepadLayout
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "crouchMode" then
			settings.crouchToggle = not settings.crouchToggle
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "deadzone" then
			settings.deadzoneLeft = nextStepValue(settings.deadzoneLeft, DEADZONE_STEPS, step)
			settings.deadzoneRight = math.max(
				0.08,
				math.floor((settings.deadzoneLeft - 0.04) * 100 + 0.5) / 100
			)
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "touchOpacity" then
			settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step)
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "touchScale" then
			settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step)
			saveControlSettings(settings)
			return "control"
		end
		if rowId == "haptics" then
			settings.haptics = not settings.haptics
			saveControlSettings(settings)
			if settings.haptics then
				input:vibrate(0.018)
			end
			return "control"
		end
		if rowId == "aspectMode" then
			settings.aspectMode = settings.aspectMode == "fill" and "standard16x9" or "fill"
			saveControlSettings(settings)
			return "viewport"
		end
		if rowId == "assistHints" then
			settings.assistHints = not settings.assistHints
			saveControlSettings(settings)
			return "assist"
		end
		if applyVolumeSetting(rowId, step, settings, wrap) then
			return "audio"
		end
		return "none"
	end,
	createDriver = function(self, settings)
		return __TS__New(HandheldInputDriver, settings)
	end
}
return ____exports
