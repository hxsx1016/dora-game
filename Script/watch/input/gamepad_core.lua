-- [ts]: gamepad_core.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local Controller = ____Dora.Controller -- 7
local Node = ____Dora.Node -- 7
local Size = ____Dora.Size -- 7
local Vec2 = ____Dora.Vec2 -- 7
local ____aim_assist = require("Script.watch.input.aim_assist") -- 8
local snapConeAim = ____aim_assist.snapConeAim -- 8
local ____input_seq = require("Script.watch.input.input_seq") -- 9
local nextInputEventSeq = ____input_seq.nextInputEventSeq -- 9
local ____controls_config = require("Script.watch.controls_config") -- 10
local defaultControlSettings = ____controls_config.defaultControlSettings -- 14
local saveControlSettings = ____controls_config.saveControlSettings -- 15
--- 触屏/手柄共享文案改写函数（Android 通用、掌机与 Web 共用单一真源；Windows 包不引入）。
function ____exports.adaptHintSentenceCommon(text, mode, layout) -- 19
	if mode == "kbm" or text == "" then -- 19
		return text -- 20
	end -- 20
	if mode == "gamepad" then -- 20
		local backBtn = layout == "nintendo" and "A" or "B" -- 22
		return table.concat( -- 23
			__TS__StringSplit( -- 23
				table.concat( -- 23
					__TS__StringSplit( -- 23
						table.concat( -- 23
							__TS__StringSplit( -- 23
								table.concat( -- 23
									__TS__StringSplit( -- 23
										table.concat( -- 23
											__TS__StringSplit( -- 23
												table.concat( -- 23
													__TS__StringSplit( -- 23
														table.concat( -- 23
															__TS__StringSplit( -- 23
																table.concat( -- 23
																	__TS__StringSplit( -- 23
																		table.concat( -- 23
																			__TS__StringSplit( -- 23
																				table.concat( -- 23
																					__TS__StringSplit( -- 23
																						table.concat( -- 23
																							__TS__StringSplit( -- 23
																								table.concat( -- 23
																									__TS__StringSplit( -- 23
																										table.concat( -- 23
																											__TS__StringSplit( -- 23
																												table.concat( -- 23
																													__TS__StringSplit( -- 23
																														table.concat( -- 23
																															__TS__StringSplit( -- 23
																																table.concat( -- 23
																																	__TS__StringSplit( -- 23
																																		table.concat( -- 23
																																			__TS__StringSplit( -- 23
																																				table.concat( -- 23
																																					__TS__StringSplit( -- 23
																																						table.concat( -- 23
																																							__TS__StringSplit( -- 23
																																								table.concat( -- 23
																																									__TS__StringSplit( -- 23
																																										table.concat( -- 23
																																											__TS__StringSplit( -- 23
																																												table.concat( -- 23
																																													__TS__StringSplit( -- 23
																																														table.concat( -- 23
																																															__TS__StringSplit( -- 23
																																																table.concat( -- 23
																																																	__TS__StringSplit( -- 23
																																																		table.concat( -- 23
																																																			__TS__StringSplit( -- 23
																																																				table.concat( -- 23
																																																					__TS__StringSplit( -- 23
																																																						table.concat( -- 23
																																																							__TS__StringSplit( -- 23
																																																								table.concat( -- 23
																																																									__TS__StringSplit( -- 23
																																																										table.concat( -- 23
																																																											__TS__StringSplit( -- 23
																																																												table.concat( -- 23
																																																													__TS__StringSplit( -- 23
																																																														table.concat( -- 23
																																																															__TS__StringSplit( -- 23
																																																																table.concat( -- 23
																																																																	__TS__StringSplit( -- 23
																																																																		table.concat( -- 23
																																																																			__TS__StringSplit( -- 23
																																																																				table.concat( -- 23
																																																																					__TS__StringSplit( -- 23
																																																																						table.concat( -- 23
																																																																							__TS__StringSplit(text, "[SHIFT]"), -- 23
																																																																							"[LT/LB]" -- 24
																																																																						), -- 24
																																																																						"[CTRL]" -- 25
																																																																					), -- 25
																																																																					"[B]" -- 25
																																																																				), -- 25
																																																																				"[E]+[D]" -- 26
																																																																			), -- 26
																																																																			"[Y]+右推" -- 26
																																																																		), -- 26
																																																																		"[E]" -- 27
																																																																	), -- 27
																																																																	"[Y]" -- 27
																																																																), -- 27
																																																																"[F]" -- 28
																																																															), -- 28
																																																															"[RT/X]" -- 28
																																																														), -- 28
																																																														"[SPACE]" -- 29
																																																													), -- 29
																																																													"[A]" -- 29
																																																												), -- 29
																																																												"[W/S]" -- 30
																																																											), -- 30
																																																											"左摇杆上下" -- 30
																																																										), -- 30
																																																										"[A/D]" -- 31
																																																									), -- 31
																																																									"左摇杆左右" -- 31
																																																								), -- 31
																																																								"[W]" -- 32
																																																							), -- 32
																																																							"左摇杆向上" -- 32
																																																						), -- 32
																																																						"[S]" -- 33
																																																					), -- 33
																																																					"左摇杆向下" -- 33
																																																				), -- 33
																																																				"[ESC]" -- 34
																																																			), -- 34
																																																			"[START]" -- 34
																																																		), -- 34
																																																		"[R]" -- 35
																																																	), -- 35
																																																	"长按 [BACK]" -- 35
																																																), -- 35
																																																"鼠标瞄准，左键发射火铳" -- 36
																																															), -- 36
																																															"右摇杆瞄准，按 [RT/X] 发射火铳" -- 36
																																														), -- 36
																																														"左键先手击倒" -- 37
																																													), -- 37
																																													"按 [RT/X] 先手击倒" -- 37
																																												), -- 37
																																												"左键发射火铳" -- 38
																																											), -- 38
																																											"按 [RT/X] 发射火铳" -- 38
																																										), -- 38
																																										"左键发铳" -- 39
																																									), -- 39
																																									"按 [RT/X] 发铳" -- 39
																																								), -- 39
																																								"按 E 再次启程" -- 40
																																							), -- 40
																																							"按 Y 再次启程" -- 40
																																						), -- 40
																																						"按住 E" -- 41
																																					), -- 41
																																					"按住 Y" -- 41
																																				), -- 41
																																				"点按 E" -- 42
																																			), -- 42
																																			"按 Y" -- 42
																																		), -- 42
																																		"点 E" -- 43
																																	), -- 43
																																	"按 Y" -- 43
																																), -- 43
																																"按 E" -- 44
																															), -- 44
																															"按 Y" -- 44
																														), -- 44
																														"按住 F" -- 45
																													), -- 45
																													"按住 RT" -- 45
																												), -- 45
																												"按 F" -- 46
																											), -- 46
																											"按 RT/X" -- 46
																										), -- 46
																										"点 F" -- 47
																									), -- 47
																									"按 RT/X" -- 47
																								), -- 47
																								"按空格" -- 48
																							), -- 48
																							"按 A" -- 48
																						), -- 48
																						"空格" -- 49
																					), -- 49
																					"A" -- 49
																				), -- 49
																				"按左键" -- 50
																			), -- 50
																			"按 RT/X" -- 50
																		), -- 50
																		"点左键" -- 51
																	), -- 51
																	"按 RT/X" -- 51
																), -- 51
																"左键" -- 52
															), -- 52
															"RT/X" -- 52
														), -- 52
														"按 Q" -- 53
													), -- 53
													"按 B / R3" -- 53
												), -- 53
												"点 Q" -- 54
											), -- 54
											"按 B / R3" -- 54
										), -- 54
										"按 T" -- 55
									), -- 55
									"按 L3" -- 55
								), -- 55
								"方向键" -- 56
							), -- 56
							"左摇杆" -- 56
						), -- 56
						"Esc 暂歇" -- 57
					), -- 57
					"START 暂歇" -- 57
				), -- 57
				"返回" -- 58
			), -- 58
			("按 " .. backBtn) .. " 返回" or "," -- 58
		) -- 58
	end -- 58
	return table.concat( -- 60
		__TS__StringSplit( -- 60
			table.concat( -- 60
				__TS__StringSplit( -- 60
					table.concat( -- 60
						__TS__StringSplit( -- 60
							table.concat( -- 60
								__TS__StringSplit( -- 60
									table.concat( -- 60
										__TS__StringSplit( -- 60
											table.concat( -- 60
												__TS__StringSplit( -- 60
													table.concat( -- 60
														__TS__StringSplit( -- 60
															table.concat( -- 60
																__TS__StringSplit( -- 60
																	table.concat( -- 60
																		__TS__StringSplit( -- 60
																			table.concat( -- 60
																				__TS__StringSplit( -- 60
																					table.concat( -- 60
																						__TS__StringSplit( -- 60
																							table.concat( -- 60
																								__TS__StringSplit( -- 60
																									table.concat( -- 60
																										__TS__StringSplit( -- 60
																											table.concat( -- 60
																												__TS__StringSplit( -- 60
																													table.concat( -- 60
																														__TS__StringSplit( -- 60
																															table.concat( -- 60
																																__TS__StringSplit( -- 60
																																	table.concat( -- 60
																																		__TS__StringSplit( -- 60
																																			table.concat( -- 60
																																				__TS__StringSplit( -- 60
																																					table.concat( -- 60
																																						__TS__StringSplit( -- 60
																																							table.concat( -- 60
																																								__TS__StringSplit( -- 60
																																									table.concat( -- 60
																																										__TS__StringSplit( -- 60
																																											table.concat( -- 60
																																												__TS__StringSplit( -- 60
																																													table.concat( -- 60
																																														__TS__StringSplit( -- 60
																																															table.concat( -- 60
																																																__TS__StringSplit( -- 60
																																																	table.concat( -- 60
																																																		__TS__StringSplit( -- 60
																																																			table.concat( -- 60
																																																				__TS__StringSplit( -- 60
																																																					table.concat( -- 60
																																																						__TS__StringSplit( -- 60
																																																							table.concat( -- 60
																																																								__TS__StringSplit( -- 60
																																																									table.concat( -- 60
																																																										__TS__StringSplit( -- 60
																																																											table.concat( -- 60
																																																												__TS__StringSplit( -- 60
																																																													table.concat( -- 60
																																																														__TS__StringSplit( -- 60
																																																															table.concat( -- 60
																																																																__TS__StringSplit( -- 60
																																																																	table.concat( -- 60
																																																																		__TS__StringSplit( -- 60
																																																																			table.concat( -- 60
																																																																				__TS__StringSplit( -- 60
																																																																					table.concat( -- 60
																																																																						__TS__StringSplit( -- 60
																																																																							table.concat( -- 60
																																																																								__TS__StringSplit( -- 60
																																																																									table.concat( -- 60
																																																																										__TS__StringSplit( -- 60
																																																																											table.concat( -- 60
																																																																												__TS__StringSplit( -- 60
																																																																													table.concat( -- 60
																																																																														__TS__StringSplit( -- 60
																																																																															table.concat( -- 60
																																																																																__TS__StringSplit( -- 60
																																																																																	table.concat( -- 60
																																																																																		__TS__StringSplit( -- 60
																																																																																			table.concat( -- 60
																																																																																				__TS__StringSplit( -- 60
																																																																																					table.concat( -- 60
																																																																																						__TS__StringSplit( -- 60
																																																																																							table.concat( -- 60
																																																																																								__TS__StringSplit( -- 60
																																																																																									table.concat( -- 60
																																																																																										__TS__StringSplit(text, "按住 [E]+[D]"), -- 60
																																																																																										"点按推/拉车并推摇杆" -- 61
																																																																																									), -- 61
																																																																																									"[E]+[D]" -- 62
																																																																																								), -- 62
																																																																																								"推/拉车并推摇杆" -- 62
																																																																																							), -- 62
																																																																																							"速按 [CTRL]" -- 63
																																																																																						), -- 63
																																																																																						"点按「蹲伏」" -- 63
																																																																																					), -- 63
																																																																																					"按住 [CTRL]" -- 64
																																																																																				), -- 64
																																																																																				"点按「蹲伏」" -- 64
																																																																																			), -- 64
																																																																																			"按 [CTRL]" -- 65
																																																																																		), -- 65
																																																																																		"点按「蹲伏」" -- 65
																																																																																	), -- 65
																																																																																	"[CTRL]" -- 66
																																																																																), -- 66
																																																																																"「蹲伏」" -- 66
																																																																															), -- 66
																																																																															"按住 [SHIFT]" -- 67
																																																																														), -- 67
																																																																														"点按「轻步/掩体」" -- 67
																																																																													), -- 67
																																																																													"[SHIFT]" -- 68
																																																																												), -- 68
																																																																												"「轻步/掩体」" -- 68
																																																																											), -- 68
																																																																											"按住 [F]" -- 69
																																																																										), -- 69
																																																																										"按住「投瓶」拖拽" -- 69
																																																																									), -- 69
																																																																									"[F]" -- 70
																																																																								), -- 70
																																																																								"「投瓶」" -- 70
																																																																							), -- 70
																																																																							"按住 E" -- 71
																																																																						), -- 71
																																																																						"长按「交互」" -- 71
																																																																					), -- 71
																																																																					"按 [E]" -- 72
																																																																				), -- 72
																																																																				"点按「交互」" -- 72
																																																																			), -- 72
																																																																			"[E]" -- 73
																																																																		), -- 73
																																																																		"「交互」" -- 73
																																																																	), -- 73
																																																																	"方向键" -- 74
																																																																), -- 74
																																																																"左下摇杆" -- 74
																																																															), -- 74
																																																															"按 [ESC]" -- 75
																																																														), -- 75
																																																														"轻触右上「暂歇」" -- 75
																																																													), -- 75
																																																													"[ESC]" -- 76
																																																												), -- 76
																																																												"右上「暂歇」" -- 76
																																																											), -- 76
																																																											"按 [SPACE]" -- 77
																																																										), -- 77
																																																										"点按「翻滚/跳跃」" -- 77
																																																									), -- 77
																																																									"[SPACE]" -- 78
																																																								), -- 78
																																																								"「翻滚/跳跃」" -- 78
																																																							), -- 78
																																																							"按 [R]" -- 79
																																																						), -- 79
																																																						"在暂歇菜单重试" -- 79
																																																					), -- 79
																																																					"[A/D]" -- 80
																																																				), -- 80
																																																				"左下摇杆" -- 80
																																																			), -- 80
																																																			"[W/S]" -- 81
																																																		), -- 81
																																																		"摇杆上下" -- 81
																																																	), -- 81
																																																	"[W]" -- 82
																																																), -- 82
																																																"摇杆向上" -- 82
																																															), -- 82
																																															"[S]" -- 83
																																														), -- 83
																																														"摇杆向下" -- 83
																																													), -- 83
																																													"鼠标瞄准，左键发射火铳" -- 84
																																												), -- 84
																																												"点屏或拖「开火」发射火铳" -- 84
																																											), -- 84
																																											"左键先手击倒" -- 85
																																										), -- 85
																																										"点屏或「开火」先手击倒" -- 85
																																									), -- 85
																																									"左键发射火铳" -- 86
																																								), -- 86
																																								"点屏或「开火」发射火铳" -- 86
																																							), -- 86
																																							"左键发铳" -- 87
																																						), -- 87
																																						"点屏或「开火」发铳" -- 87
																																					), -- 87
																																					"左键" -- 88
																																				), -- 88
																																				"点屏或「开火」" -- 88
																																			), -- 88
																																			"鼠标" -- 89
																																		), -- 89
																																		"触屏" -- 89
																																	), -- 89
																																	"按 E 再次启程" -- 90
																																), -- 90
																																"轻触屏幕再次启程" -- 90
																															), -- 90
																															"点按 E" -- 91
																														), -- 91
																														"点按「交互」" -- 91
																													), -- 91
																													"点 E" -- 92
																												), -- 92
																												"点按「交互」" -- 92
																											), -- 92
																											"按 E" -- 93
																										), -- 93
																										"点按「交互」" -- 93
																									), -- 93
																									"按住 F" -- 94
																								), -- 94
																								"按住「投瓶」" -- 94
																							), -- 94
																							"按 F 投瓶" -- 95
																						), -- 95
																						"按住「投瓶」" -- 95
																					), -- 95
																					"按 F 丢瓶" -- 96
																				), -- 96
																				"按住「投瓶」" -- 96
																			), -- 96
																			"按 F" -- 97
																		), -- 97
																		"点按「开火」" -- 97
																	), -- 97
																	"点 F" -- 98
																), -- 98
																"点按「开火」" -- 98
															), -- 98
															"按空格翻滚" -- 99
														), -- 99
														"点按「翻滚」" -- 99
													), -- 99
													"按空格跳跃" -- 100
												), -- 100
												"点按「跳跃」" -- 100
											), -- 100
											"按空格" -- 101
										), -- 101
										"点按「跳/滚」" -- 101
									), -- 101
									"空格" -- 102
								), -- 102
								"「跳/滚」" -- 102
							), -- 102
							"按 Q" -- 103
						), -- 103
						"「换弹」" -- 103
					), -- 103
					"按 T" -- 104
				), -- 104
				"「穿梭」" -- 104
			), -- 104
			"Esc 暂歇" -- 105
		), -- 105
		"轻触右上暂歇" -- 105
	) -- 105
end -- 19
local MAX_CONTROLLER_SLOTS = 4 -- 213
local STICK_MENU_DEADZONE = 0.55 -- 214
local MENU_REPEAT_INITIAL = 0.38 -- 215
local MENU_REPEAT_INTERVAL = 0.13 -- 216
local TRIGGER_PRESS_THRESHOLD = 0.35 -- 217
local TRIGGER_RELEASE_THRESHOLD = 0.2 -- 218
local STICK_SWITCH_MIN_THRESHOLD = 0.35 -- 219
local STICK_SWITCH_DEADZONE_MARGIN = 0.15 -- 220
local STICK_SWITCH_DELTA_THRESHOLD = 0.12 -- 221
--- 手柄长按重试阈值：掌机 BACK/Select 常被当作返回键，0.55s 太短会误重开整轮护送，放长到 1.2s 并要求静止。
local RETRY_HOLD_SEC = 1.2 -- 223
local BOTTLE_AIM_SPEED_UI = 460 -- 224
local function emptyRaw() -- 249
	return { -- 250
		a = false, -- 251
		b = false, -- 251
		x = false, -- 251
		y = false, -- 251
		up = false, -- 252
		down = false, -- 252
		left = false, -- 252
		right = false, -- 252
		lb = false, -- 253
		rb = false, -- 253
		ls = false, -- 253
		rs = false, -- 253
		back = false, -- 254
		start = false, -- 254
		leftX = 0, -- 255
		leftY = 0, -- 255
		rightX = 0, -- 255
		rightY = 0, -- 255
		lt = 0, -- 256
		rt = 0 -- 256
	} -- 256
end -- 249
local function clamp(v, lo, hi) -- 260
	return v < lo and lo or (v > hi and hi or v) -- 261
end -- 260
local function hypot(dx, dy) -- 264
	return math.sqrt(dx * dx + dy * dy) -- 265
end -- 264
local function safeButtonPressed(id, btn) -- 268
	if type(Controller) == "nil" then -- 268
		return false -- 269
	end -- 269
	return Controller:isButtonPressed(id, btn) -- 270
end -- 268
local function safeButtonDown(id, btn) -- 273
	if type(Controller) == "nil" then -- 273
		return false -- 274
	end -- 274
	return Controller:isButtonDown(id, btn) -- 275
end -- 273
local function safeAxis(id, axis) -- 278
	if type(Controller) == "nil" then -- 278
		return 0 -- 279
	end -- 279
	local v = Controller:getAxis(id, axis) -- 280
	return type(v) == "number" and v or 0 -- 281
end -- 278
____exports.GamepadRouter = __TS__Class() -- 284
local GamepadRouter = ____exports.GamepadRouter -- 284
GamepadRouter.name = "GamepadRouter" -- 284
function GamepadRouter.prototype.____constructor(self, sharedSettings) -- 371
	self.activeControllerId = 0 -- 286
	self.latchedButtons = {} -- 290
	self.ctx = { -- 292
		stageW = 1280, -- 293
		stageH = 720, -- 294
		uiScale = 1, -- 295
		modal = true, -- 296
		gameplayActive = false, -- 297
		reloadActive = false, -- 298
		craftActive = false, -- 299
		talentOfferCount = 0, -- 300
		childMode = false, -- 301
		allowDepth = false, -- 302
		canShoot = false, -- 303
		canBottleAim = false, -- 304
		playerRolling = false, -- 305
		inLowArch = false, -- 306
		inTowerEnd = false, -- 307
		playerFacing = 1, -- 308
		playerScreenX = 640, -- 309
		playerScreenY = 240, -- 310
		enemyTargets = {} -- 311
	} -- 311
	self.prevA = false -- 314
	self.prevB = false -- 315
	self.prevX = false -- 316
	self.prevY = false -- 317
	self.prevUp = false -- 318
	self.prevDown = false -- 319
	self.prevLeft = false -- 320
	self.prevRight = false -- 321
	self.prevLb = false -- 322
	self.prevRb = false -- 323
	self.prevLs = false -- 324
	self.prevRs = false -- 325
	self.prevBack = false -- 326
	self.prevStart = false -- 327
	self.ltPressed = false -- 328
	self.rtPressed = false -- 329
	self.prevLtPressed = false -- 330
	self.prevRtPressed = false -- 331
	self.stickBaselineInited = false -- 334
	self.prevLeftStickActive = false -- 335
	self.prevRightStickActive = false -- 336
	self.prevLeftX = 0 -- 337
	self.prevLeftY = 0 -- 338
	self.prevRightX = 0 -- 339
	self.prevRightY = 0 -- 340
	self.lastAxisCallbackValues = {} -- 341
	self.pendingActionSeq = 0 -- 342
	self.pendingMotionSeq = 0 -- 343
	self.chordLocked = false -- 345
	self.backHoldSec = 0 -- 346
	self.backRetryFired = false -- 347
	self.crouchToggled = false -- 349
	self.bottleCancelLock = false -- 350
	self.repeatDirX = 0 -- 352
	self.repeatDirY = 0 -- 353
	self.repeatTimer = 0 -- 354
	self.reloadStickCol = 0 -- 356
	self.reloadStickRow = 0 -- 357
	self.reloadStickTimer = 0 -- 358
	self.reloadStickArmed = false -- 359
	self.aimAngle = 0 -- 361
	self.lastPlayerFacing = 1 -- 362
	self.aimX = 640 -- 363
	self.aimY = 260 -- 364
	self.bottleOffsetX = 160 -- 365
	self.bottleOffsetY = 0 -- 366
	self.wasBottleAiming = false -- 367
	self.lastDt = 1 / 60 -- 369
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 372
end -- 371
function GamepadRouter.prototype.attach(self, parent) -- 375
	if self.listenerNode ~= nil then -- 375
		return -- 377
	end -- 377
	local n = Node() -- 379
	n.size = Size(0, 0) -- 380
	n.position = Vec2(0, 0) -- 381
	n.order = 115 -- 382
	n.controllerEnabled = true -- 383
	n.touchEnabled = false -- 384
	n:onButtonDown(function(controllerId, buttonName) -- 386
		self.activeControllerId = controllerId -- 387
		self.latchedButtons[buttonName] = true -- 388
		self.pendingActionSeq = nextInputEventSeq() -- 389
	end) -- 386
	n:onAxis(function(controllerId, axisName, value) -- 392
		local nameStr = axisName -- 393
		local key = (tostring(controllerId) .. ":") .. nameStr -- 394
		local prev = self.lastAxisCallbackValues[key] -- 395
		self.lastAxisCallbackValues[key] = value -- 396
		local isRightAxis = nameStr == "rightx" or nameStr == "righty" -- 397
		local isLeftAxis = nameStr == "leftx" or nameStr == "lefty" -- 398
		local dz = isRightAxis and self.settings.deadzoneRight or (isLeftAxis and self.settings.deadzoneLeft or 0) -- 399
		local wakeThresh = math.max(STICK_SWITCH_MIN_THRESHOLD, dz) -- 402
		if math.abs(value) > wakeThresh then -- 402
			self.activeControllerId = controllerId -- 404
		end -- 404
		if prev == nil then -- 404
			return -- 407
		end -- 407
		local crossedUp = math.abs(value) >= wakeThresh and math.abs(prev) < wakeThresh -- 409
		local movedSignificantly = math.abs(value) >= wakeThresh and math.abs(value - prev) >= STICK_SWITCH_DELTA_THRESHOLD -- 410
		if crossedUp or movedSignificantly then -- 410
			self.pendingMotionSeq = nextInputEventSeq() -- 413
		end -- 413
	end) -- 392
	n:addTo(parent) -- 417
	self.listenerNode = n -- 418
end -- 375
function GamepadRouter.prototype.setSimulatedState(self, state) -- 421
	self.simState = state -- 422
end -- 421
function GamepadRouter.prototype.toggleLayout(self) -- 425
	self.settings.gamepadLayout = self.settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 426
	saveControlSettings(self.settings) -- 427
	return self.settings.gamepadLayout -- 428
end -- 425
function GamepadRouter.prototype.toggleAimAssist(self) -- 431
	self.settings.aimAssist = not self.settings.aimAssist -- 432
	saveControlSettings(self.settings) -- 433
	return self.settings.aimAssist -- 434
end -- 431
function GamepadRouter.prototype.toggleCrouchMode(self) -- 437
	self.settings.crouchToggle = not self.settings.crouchToggle -- 438
	if not self.settings.crouchToggle then -- 438
		self.crouchToggled = false -- 440
	end -- 440
	saveControlSettings(self.settings) -- 442
	return self.settings.crouchToggle -- 443
end -- 437
function GamepadRouter.prototype.setFrameContext(self, next, dt) -- 446
	self.lastDt = math.min( -- 447
		0.05, -- 447
		math.max(0.001, dt) -- 447
	) -- 447
	local wasChild = self.ctx.childMode -- 448
	local wasReload = self.ctx.reloadActive -- 449
	self.ctx = next -- 450
	if wasChild ~= next.childMode or next.modal then -- 450
		self.crouchToggled = false -- 452
	end -- 452
	if next.reloadActive and not wasReload then -- 452
		self.reloadStickCol = 0 -- 455
		self.reloadStickRow = 0 -- 456
		self.reloadStickTimer = 0 -- 457
		self.reloadStickArmed = false -- 458
	end -- 458
	if not next.canBottleAim then -- 458
		self.wasBottleAiming = false -- 461
		self.bottleCancelLock = false -- 462
	end -- 462
end -- 446
function GamepadRouter.prototype.clearTransient(self) -- 466
	self.latchedButtons = {} -- 467
	self.pendingActionSeq = 0 -- 468
	self.pendingMotionSeq = 0 -- 469
	self.backHoldSec = 0 -- 470
	self.backRetryFired = false -- 471
	self.chordLocked = false -- 472
	self.crouchToggled = false -- 473
	self.bottleCancelLock = false -- 474
	self.wasBottleAiming = false -- 475
	self.repeatDirX = 0 -- 476
	self.repeatDirY = 0 -- 477
	self.repeatTimer = 0 -- 478
end -- 466
function GamepadRouter.prototype.sampleRaw(self) -- 481
	if self.simState ~= nil then -- 481
		local s = self.simState -- 483
		return { -- 484
			a = s.a == true, -- 485
			b = s.b == true, -- 486
			x = s.x == true, -- 487
			y = s.y == true, -- 488
			up = s.up == true, -- 489
			down = s.down == true, -- 490
			left = s.left == true, -- 491
			right = s.right == true, -- 492
			lb = s.lb == true, -- 493
			rb = s.rb == true, -- 494
			ls = s.ls == true, -- 495
			rs = s.rs == true, -- 496
			back = s.back == true, -- 497
			start = s.start == true, -- 498
			leftX = s.leftX or 0, -- 499
			leftY = s.leftY or 0, -- 500
			rightX = s.rightX or 0, -- 501
			rightY = s.rightY or 0, -- 502
			lt = s.lt or 0, -- 503
			rt = s.rt or 0 -- 504
		} -- 504
	end -- 504
	local out = emptyRaw() -- 508
	if type(Controller) == "nil" then -- 508
		return out -- 510
	end -- 510
	local cid = 0 -- 513
	do -- 513
		cid = 0 -- 514
		while cid < MAX_CONTROLLER_SLOTS do -- 514
			local a = safeButtonPressed(cid, "a") or safeButtonDown(cid, "a") -- 515
			local b = safeButtonPressed(cid, "b") or safeButtonDown(cid, "b") -- 516
			local x = safeButtonPressed(cid, "x") or safeButtonDown(cid, "x") -- 517
			local y = safeButtonPressed(cid, "y") or safeButtonDown(cid, "y") -- 518
			local up = safeButtonPressed(cid, "dpup") or safeButtonDown(cid, "dpup") -- 519
			local down = safeButtonPressed(cid, "dpdown") or safeButtonDown(cid, "dpdown") -- 520
			local left = safeButtonPressed(cid, "dpleft") or safeButtonDown(cid, "dpleft") -- 521
			local right = safeButtonPressed(cid, "dpright") or safeButtonDown(cid, "dpright") -- 522
			local lb = safeButtonPressed(cid, "leftshoulder") or safeButtonDown(cid, "leftshoulder") -- 523
			local rb = safeButtonPressed(cid, "rightshoulder") or safeButtonDown(cid, "rightshoulder") -- 524
			local ls = safeButtonPressed(cid, "leftstick") or safeButtonDown(cid, "leftstick") -- 525
			local rs = safeButtonPressed(cid, "rightstick") or safeButtonDown(cid, "rightstick") -- 526
			local back = safeButtonPressed(cid, "back") or safeButtonDown(cid, "back") -- 527
			local start = safeButtonPressed(cid, "start") or safeButtonDown(cid, "start") -- 528
			local lx = safeAxis(cid, "leftx") -- 530
			local ly = safeAxis(cid, "lefty") -- 531
			local rx = safeAxis(cid, "rightx") -- 532
			local ry = safeAxis(cid, "righty") -- 533
			local lt = math.max( -- 534
				0, -- 534
				safeAxis(cid, "lefttrigger") -- 534
			) -- 534
			local rt = math.max( -- 535
				0, -- 535
				safeAxis(cid, "righttrigger") -- 535
			) -- 535
			local anyBtn = a or b or x or y or up or down or left or right or lb or rb or ls or rs or back or start -- 537
			local anyAxis = math.abs(lx) > 0.25 or math.abs(ly) > 0.25 or math.abs(rx) > 0.25 or math.abs(ry) > 0.25 or lt > 0.25 or rt > 0.25 -- 538
			if anyBtn or anyAxis then -- 538
				self.activeControllerId = cid -- 540
			end -- 540
			if a then -- 540
				out.a = true -- 542
			end -- 542
			if b then -- 542
				out.b = true -- 543
			end -- 543
			if x then -- 543
				out.x = true -- 544
			end -- 544
			if y then -- 544
				out.y = true -- 545
			end -- 545
			if up then -- 545
				out.up = true -- 546
			end -- 546
			if down then -- 546
				out.down = true -- 547
			end -- 547
			if left then -- 547
				out.left = true -- 548
			end -- 548
			if right then -- 548
				out.right = true -- 549
			end -- 549
			if lb then -- 549
				out.lb = true -- 550
			end -- 550
			if rb then -- 550
				out.rb = true -- 551
			end -- 551
			if ls then -- 551
				out.ls = true -- 552
			end -- 552
			if rs then -- 552
				out.rs = true -- 553
			end -- 553
			if back then -- 553
				out.back = true -- 554
			end -- 554
			if start then -- 554
				out.start = true -- 555
			end -- 555
			if math.abs(lx) > math.abs(out.leftX) then -- 555
				out.leftX = lx -- 557
			end -- 557
			if math.abs(ly) > math.abs(out.leftY) then -- 557
				out.leftY = ly -- 558
			end -- 558
			if math.abs(rx) > math.abs(out.rightX) then -- 558
				out.rightX = rx -- 559
			end -- 559
			if math.abs(ry) > math.abs(out.rightY) then -- 559
				out.rightY = ry -- 560
			end -- 560
			if lt > out.lt then -- 560
				out.lt = lt -- 561
			end -- 561
			if rt > out.rt then -- 561
				out.rt = rt -- 562
			end -- 562
			cid = cid + 1 -- 514
		end -- 514
	end -- 514
	if self.latchedButtons.a then -- 514
		out.a = true -- 565
	end -- 565
	if self.latchedButtons.b then -- 565
		out.b = true -- 566
	end -- 566
	if self.latchedButtons.x then -- 566
		out.x = true -- 567
	end -- 567
	if self.latchedButtons.y then -- 567
		out.y = true -- 568
	end -- 568
	if self.latchedButtons.dpup then -- 568
		out.up = true -- 569
	end -- 569
	if self.latchedButtons.dpdown then -- 569
		out.down = true -- 570
	end -- 570
	if self.latchedButtons.dpleft then -- 570
		out.left = true -- 571
	end -- 571
	if self.latchedButtons.dpright then -- 571
		out.right = true -- 572
	end -- 572
	if self.latchedButtons.leftshoulder then -- 572
		out.lb = true -- 573
	end -- 573
	if self.latchedButtons.rightshoulder then -- 573
		out.rb = true -- 574
	end -- 574
	if self.latchedButtons.leftstick then -- 574
		out.ls = true -- 575
	end -- 575
	if self.latchedButtons.rightstick then -- 575
		out.rs = true -- 576
	end -- 576
	if self.latchedButtons.back then -- 576
		out.back = true -- 577
	end -- 577
	if self.latchedButtons.start then -- 577
		out.start = true -- 578
	end -- 578
	self.latchedButtons = {} -- 579
	return out -- 581
end -- 481
function GamepadRouter.prototype.consumeSnapshot(self) -- 584
	local dt = self.lastDt -- 585
	local raw = self:sampleRaw() -- 586
	local ____table_ltPressed_0 -- 588
	if self.ltPressed then -- 588
		____table_ltPressed_0 = raw.lt > TRIGGER_RELEASE_THRESHOLD -- 588
	else -- 588
		____table_ltPressed_0 = raw.lt > TRIGGER_PRESS_THRESHOLD -- 588
	end -- 588
	local ltNow = ____table_ltPressed_0 -- 588
	local ____table_rtPressed_1 -- 589
	if self.rtPressed then -- 589
		____table_rtPressed_1 = raw.rt > TRIGGER_RELEASE_THRESHOLD -- 589
	else -- 589
		____table_rtPressed_1 = raw.rt > TRIGGER_PRESS_THRESHOLD -- 589
	end -- 589
	local rtNow = ____table_rtPressed_1 -- 589
	self.ltPressed = ltNow -- 590
	self.rtPressed = rtNow -- 591
	local aPressed = raw.a and not self.prevA -- 593
	local bPressed = raw.b and not self.prevB -- 594
	local xPressed = raw.x and not self.prevX -- 595
	local yPressed = raw.y and not self.prevY -- 596
	local upPressed = raw.up and not self.prevUp -- 597
	local downPressed = raw.down and not self.prevDown -- 598
	local leftPressed = raw.left and not self.prevLeft -- 599
	local rightPressed = raw.right and not self.prevRight -- 600
	local lbPressed = raw.lb and not self.prevLb -- 601
	local rbPressed = raw.rb and not self.prevRb -- 602
	local lsPressed = raw.ls and not self.prevLs -- 603
	local rsPressed = raw.rs and not self.prevRs -- 604
	local backPressed = raw.back and not self.prevBack -- 605
	local startPressed = raw.start and not self.prevStart -- 606
	local ltEdge = ltNow and not self.prevLtPressed -- 607
	local rtEdge = rtNow and not self.prevRtPressed -- 608
	local dzL = self.settings.deadzoneLeft -- 610
	local dzR = self.settings.deadzoneRight -- 611
	local lMag = hypot(raw.leftX, raw.leftY) -- 612
	local rMag = hypot(raw.rightX, raw.rightY) -- 613
	local hadGamepadHeld = raw.a or raw.b or raw.x or raw.y or raw.up or raw.down or raw.left or raw.right or raw.lb or raw.rb or raw.ls or raw.rs or raw.back or raw.start or ltNow or rtNow or lMag > dzL or rMag > dzR -- 614
	local anyButtonPressed = aPressed or bPressed or xPressed or yPressed or startPressed or lbPressed or rbPressed -- 619
	local anyActionEdge = anyButtonPressed or upPressed or downPressed or leftPressed or rightPressed or lsPressed or rsPressed or backPressed or ltEdge or rtEdge -- 620
	local stickSwitchL = math.max(dzL + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 623
	local stickSwitchR = math.max(dzR + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 624
	local leftStickActive = lMag >= stickSwitchL -- 625
	local rightStickActive = rMag >= stickSwitchR -- 626
	local stickIntent = false -- 628
	if not self.stickBaselineInited and self.simState == nil then -- 628
		self.stickBaselineInited = true -- 631
		self.prevLeftStickActive = leftStickActive -- 632
		self.prevRightStickActive = rightStickActive -- 633
		self.prevLeftX = raw.leftX -- 634
		self.prevLeftY = raw.leftY -- 635
		self.prevRightX = raw.rightX -- 636
		self.prevRightY = raw.rightY -- 637
	else -- 637
		self.stickBaselineInited = true -- 639
		local leftDelta = hypot(raw.leftX - self.prevLeftX, raw.leftY - self.prevLeftY) -- 640
		local rightDelta = hypot(raw.rightX - self.prevRightX, raw.rightY - self.prevRightY) -- 641
		local leftIntent = leftStickActive and (not self.prevLeftStickActive or leftDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 642
		local rightIntent = rightStickActive and (not self.prevRightStickActive or rightDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 644
		stickIntent = leftIntent or rightIntent -- 646
		self.prevLeftStickActive = leftStickActive -- 647
		self.prevRightStickActive = rightStickActive -- 648
		self.prevLeftX = raw.leftX -- 649
		self.prevLeftY = raw.leftY -- 650
		self.prevRightX = raw.rightX -- 651
		self.prevRightY = raw.rightY -- 652
	end -- 652
	local gamepadActionSeq = self.pendingActionSeq -- 655
	local gamepadMotionSeq = self.pendingMotionSeq -- 656
	self.pendingActionSeq = 0 -- 657
	self.pendingMotionSeq = 0 -- 658
	if anyActionEdge and gamepadActionSeq == 0 then -- 658
		gamepadActionSeq = nextInputEventSeq() -- 660
	end -- 660
	if stickIntent and gamepadMotionSeq == 0 then -- 660
		gamepadMotionSeq = nextInputEventSeq() -- 663
	end -- 663
	local hadGamepadInput = gamepadActionSeq > 0 or gamepadMotionSeq > 0 -- 665
	local retryInterrupted = math.abs(raw.leftX) > 0.35 or math.abs(raw.leftY) > 0.35 or math.abs(raw.rightX) > 0.35 or math.abs(raw.rightY) > 0.35 or raw.a or raw.b or raw.x or raw.y or raw.lb or raw.rb or raw.ls or raw.rs or raw.up or raw.down or raw.left or raw.right or ltNow or rtNow or aPressed or bPressed or xPressed or yPressed or lbPressed or rbPressed or lsPressed or rsPressed or ltEdge or rtEdge -- 668
	local pausePressed = false -- 679
	local retryPressed = false -- 680
	if raw.back and raw.start then -- 680
		self.chordLocked = true -- 682
		self.backHoldSec = 0 -- 683
		self.backRetryFired = false -- 684
	elseif self.chordLocked then -- 684
		if not raw.back and not raw.start then -- 684
			self.chordLocked = false -- 687
		end -- 687
		self.backHoldSec = 0 -- 689
		self.backRetryFired = false -- 690
	else -- 690
		if startPressed and not raw.back then -- 690
			pausePressed = true -- 693
		end -- 693
		if raw.back and not raw.start and not retryInterrupted and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.inTowerEnd then -- 693
			self.backHoldSec = self.backHoldSec + dt -- 696
			if self.backHoldSec >= RETRY_HOLD_SEC and not self.backRetryFired then -- 696
				retryPressed = true -- 698
				self.backRetryFired = true -- 699
			end -- 699
		else -- 699
			self.backHoldSec = 0 -- 702
			self.backRetryFired = false -- 703
		end -- 703
	end -- 703
	local retryHoldProgress = raw.back and not self.chordLocked and not raw.start and not retryInterrupted and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.inTowerEnd and clamp(self.backHoldSec / RETRY_HOLD_SEC, 0, 1) or 0 -- 706
	local dpadX = (raw.right and 1 or 0) - (raw.left and 1 or 0) -- 712
	local dpadY = (raw.down and 1 or 0) - (raw.up and 1 or 0) -- 713
	local stickMoveX = 0 -- 714
	local stickMoveY = 0 -- 715
	local stickSlowWalk = false -- 716
	if lMag > dzL then -- 716
		local normMag = clamp( -- 718
			(lMag - dzL) / math.max(0.05, 1 - dzL), -- 718
			0, -- 718
			1 -- 718
		) -- 718
		local nx = raw.leftX / lMag -- 719
		local ny = raw.leftY / lMag -- 720
		if self.ctx.allowDepth then -- 720
			local maxAxis = math.max( -- 722
				math.abs(nx), -- 722
				math.abs(ny), -- 722
				0.001 -- 722
			) -- 722
			stickMoveX = clamp(nx / maxAxis * normMag, -1, 1) -- 723
			stickMoveY = clamp(ny / maxAxis * normMag, -1, 1) -- 724
		else -- 724
			if math.abs(raw.leftX) > dzL * 0.85 then -- 724
				stickMoveX = raw.leftX > 0 and 1 or -1 -- 727
				if lMag < 0.56 then -- 727
					stickSlowWalk = true -- 729
				end -- 729
			end -- 729
			if raw.leftY > 0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 729
				stickMoveY = 1 -- 733
			elseif raw.leftY < -0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 733
				stickMoveY = -1 -- 735
			end -- 735
		end -- 735
	end -- 735
	local bottleSteerLocksMove = self.ctx.gameplayActive and self.ctx.childMode and self.ctx.canBottleAim and (rtNow or raw.x) and not self.bottleCancelLock and rMag <= dzR -- 739
	local moveBlocked = bottleSteerLocksMove or self.ctx.modal -- 741
	local moveX = moveBlocked and 0 or (dpadX ~= 0 and dpadX or stickMoveX) -- 742
	local moveY = moveBlocked and 0 or (dpadY ~= 0 and dpadY or stickMoveY) -- 743
	local sMenuX = math.abs(raw.leftX) >= STICK_MENU_DEADZONE and (raw.leftX > 0 and 1 or -1) or 0 -- 746
	local sMenuY = math.abs(raw.leftY) >= STICK_MENU_DEADZONE and (raw.leftY > 0 and 1 or -1) or 0 -- 747
	local stickNavX = 0 -- 748
	local stickNavY = 0 -- 749
	if sMenuX == 0 and sMenuY == 0 then -- 749
		self.repeatDirX = 0 -- 751
		self.repeatDirY = 0 -- 752
		self.repeatTimer = 0 -- 753
	elseif sMenuX ~= self.repeatDirX or sMenuY ~= self.repeatDirY then -- 753
		self.repeatDirX = sMenuX -- 755
		self.repeatDirY = sMenuY -- 756
		self.repeatTimer = MENU_REPEAT_INITIAL -- 757
		stickNavX = sMenuX -- 758
		stickNavY = sMenuY -- 759
	else -- 759
		self.repeatTimer = self.repeatTimer - dt -- 761
		if self.repeatTimer <= 0 then -- 761
			self.repeatTimer = MENU_REPEAT_INTERVAL -- 763
			stickNavX = sMenuX -- 764
			stickNavY = sMenuY -- 765
		end -- 765
	end -- 765
	local navUp = upPressed or stickNavY < 0 -- 769
	local navDown = downPressed or stickNavY > 0 -- 770
	local navLeft = leftPressed or stickNavX < 0 -- 771
	local navRight = rightPressed or stickNavX > 0 -- 772
	local ____temp_2 -- 773
	if self.settings.gamepadLayout == "nintendo" then -- 773
		____temp_2 = bPressed -- 773
	else -- 773
		____temp_2 = aPressed -- 773
	end -- 773
	local navConfirm = ____temp_2 -- 773
	local ____temp_3 -- 774
	if self.settings.gamepadLayout == "nintendo" then -- 774
		____temp_3 = aPressed -- 774
	else -- 774
		____temp_3 = bPressed -- 774
	end -- 774
	local navBack = ____temp_3 -- 774
	local navPrevTab = lbPressed -- 775
	local navNextTab = rbPressed -- 776
	local reloadDirCol = 0 -- 779
	local reloadDirRow = 0 -- 780
	local reloadStepEdge = false -- 781
	local reloadAutoStep = false -- 782
	if self.ctx.reloadActive then -- 782
		local dpCol = (rightPressed and 1 or 0) - (leftPressed and 1 or 0) -- 784
		local dpRow = (upPressed and 1 or 0) - (downPressed and 1 or 0) -- 785
		if dpCol ~= 0 or dpRow ~= 0 then -- 785
			reloadDirCol = dpCol -- 787
			reloadDirRow = dpRow -- 788
			reloadStepEdge = true -- 789
		else -- 789
			local rMagL = hypot(raw.leftX, raw.leftY) -- 791
			if rMagL >= 0.45 then -- 791
				local ux = raw.leftX / rMagL -- 793
				local uy = -raw.leftY / rMagL -- 794
				local qCol = ux > 0.38 and 1 or (ux < -0.38 and -1 or 0) -- 795
				local qRow = uy > 0.38 and 1 or (uy < -0.38 and -1 or 0) -- 796
				if qCol ~= self.reloadStickCol or qRow ~= self.reloadStickRow then -- 796
					self.reloadStickCol = qCol -- 798
					self.reloadStickRow = qRow -- 799
					self.reloadStickTimer = 0.24 -- 800
					self.reloadStickArmed = true -- 801
					reloadDirCol = qCol -- 802
					reloadDirRow = qRow -- 803
					reloadStepEdge = true -- 804
					reloadAutoStep = true -- 805
				elseif self.reloadStickArmed then -- 805
					self.reloadStickTimer = self.reloadStickTimer - dt -- 807
					if self.reloadStickTimer <= 0 then -- 807
						self.reloadStickTimer = 0.16 -- 809
						reloadDirCol = qCol -- 810
						reloadDirRow = qRow -- 811
						reloadStepEdge = true -- 812
						reloadAutoStep = true -- 813
					end -- 813
				end -- 813
			else -- 813
				self.reloadStickCol = 0 -- 817
				self.reloadStickRow = 0 -- 818
				self.reloadStickTimer = 0 -- 819
				self.reloadStickArmed = false -- 820
			end -- 820
		end -- 820
	end -- 820
	local ____temp_4 -- 824
	if self.settings.gamepadLayout == "nintendo" then -- 824
		____temp_4 = bPressed -- 824
	else -- 824
		____temp_4 = aPressed -- 824
	end -- 824
	local gpReloadConfirmBtn = ____temp_4 -- 824
	local ____temp_5 -- 825
	if self.settings.gamepadLayout == "nintendo" then -- 825
		____temp_5 = aPressed -- 825
	else -- 825
		____temp_5 = bPressed -- 825
	end -- 825
	local gpReloadResetBtn = ____temp_5 -- 825
	local reloadConfirm = self.ctx.reloadActive and (gpReloadConfirmBtn or yPressed or rtEdge) -- 826
	local reloadReset = self.ctx.reloadActive and (gpReloadResetBtn or xPressed) -- 827
	local talentDelta = 0 -- 830
	local talentConfirm = false -- 831
	local talentToggle = false -- 832
	local talentCardOpen = self.ctx.talentOfferCount > 0 and self.ctx.talentModalActive ~= false -- 833
	if self.ctx.talentOfferCount > 0 and not self.ctx.reloadActive and not self.ctx.craftActive then -- 833
		if talentCardOpen then -- 833
			if lbPressed then -- 833
				talentDelta = talentDelta - 1 -- 836
			end -- 836
			if rbPressed then -- 836
				talentDelta = talentDelta + 1 -- 837
			end -- 837
			if lsPressed or raw.lb and rbPressed or raw.rb and lbPressed then -- 837
				talentConfirm = true -- 839
			end -- 839
		end -- 839
		if rsPressed then -- 839
			talentToggle = true -- 844
		end -- 844
	end -- 844
	local gpActive = self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.reloadActive and not self.ctx.craftActive -- 849
	local jumpHeld = false -- 850
	local jumpPressed = false -- 851
	local crouchHeld = false -- 852
	local crouchPressed = false -- 853
	local coverHeld = false -- 854
	local interactHeld = false -- 855
	local interactPressed = false -- 856
	local aimHeld = false -- 857
	local aimPressed = false -- 858
	local bottleCanceled = false -- 859
	local fireHeld = false -- 860
	local firePressed = false -- 861
	local flareHeld = false -- 862
	local flarePressed = false -- 863
	local artifactPressed = false -- 864
	if gpActive then -- 864
		jumpHeld = raw.a -- 867
		jumpPressed = aPressed -- 868
		if self.settings.crouchToggle and self.ctx.childMode then -- 868
			if bPressed and not self.wasBottleAiming then -- 868
				self.crouchToggled = not self.crouchToggled -- 872
				crouchPressed = true -- 873
			end -- 873
			crouchHeld = self.crouchToggled -- 875
		else -- 875
			crouchHeld = raw.b and not self.wasBottleAiming -- 877
			crouchPressed = bPressed and not self.wasBottleAiming -- 878
		end -- 878
		coverHeld = ltNow or raw.lb or self.ctx.childMode and stickSlowWalk -- 881
		interactHeld = raw.y or raw.rb -- 882
		interactPressed = yPressed or rbPressed -- 883
		if self.ctx.childMode then -- 883
			local rawBottleBtn = rtNow or raw.x -- 886
			if self.ctx.canBottleAim then -- 886
				if self.bottleCancelLock then -- 886
					if not rawBottleBtn then -- 886
						self.bottleCancelLock = false -- 890
					end -- 890
					aimHeld = false -- 892
				elseif rawBottleBtn and bPressed and self.wasBottleAiming then -- 892
					bottleCanceled = true -- 894
					self.bottleCancelLock = true -- 895
					self.wasBottleAiming = false -- 896
					aimHeld = false -- 897
				else -- 897
					aimHeld = rawBottleBtn -- 899
					aimPressed = (rtEdge or xPressed) and not self.wasBottleAiming -- 900
					self.wasBottleAiming = rawBottleBtn -- 901
				end -- 901
			else -- 901
				self.wasBottleAiming = false -- 904
				self.bottleCancelLock = false -- 905
			end -- 905
		else -- 905
			fireHeld = rtNow or raw.x -- 908
			firePressed = rtEdge or xPressed -- 909
			flareHeld = raw.b or raw.rs and self.ctx.talentOfferCount == 0 -- 910
			flarePressed = bPressed or rsPressed and self.ctx.talentOfferCount == 0 -- 911
			if lsPressed and not talentCardOpen then -- 911
				artifactPressed = true -- 913
			end -- 913
		end -- 913
	end -- 913
	local hasAim = false -- 919
	local scale = math.max(0.25, self.ctx.uiScale) -- 920
	if gpActive and not self.ctx.childMode and self.ctx.canShoot then -- 920
		if rMag > dzR then -- 920
			self.aimAngle = math.atan(-raw.rightY, raw.rightX) -- 923
		elseif self.ctx.playerFacing ~= self.lastPlayerFacing then -- 923
			self.aimAngle = self.ctx.playerFacing >= 0 and 0 or math.pi -- 925
		end -- 925
		self.lastPlayerFacing = self.ctx.playerFacing -- 927
		local pt = snapConeAim( -- 928
			self.ctx.playerScreenX, -- 929
			self.ctx.playerScreenY, -- 930
			math.cos(self.aimAngle), -- 931
			math.sin(self.aimAngle), -- 932
			215 * scale, -- 933
			self.ctx.stageW, -- 934
			self.ctx.stageH, -- 935
			self.ctx.enemyTargets, -- 936
			self.settings.aimAssist -- 937
		) -- 937
		self.aimX = pt.x -- 939
		self.aimY = pt.y -- 940
		hasAim = true -- 941
	elseif gpActive and self.ctx.childMode and self.ctx.canBottleAim then -- 941
		if aimPressed then -- 941
			self.bottleOffsetX = self.ctx.playerFacing * 155 * scale -- 944
			self.bottleOffsetY = 0 -- 945
		end -- 945
		if aimHeld then -- 945
			local steerX = rMag > dzR and raw.rightX or (lMag > dzL and raw.leftX or 0) -- 948
			local steerY = rMag > dzR and -raw.rightY or (lMag > dzL and -raw.leftY or 0) -- 949
			self.bottleOffsetX = clamp(self.bottleOffsetX + steerX * BOTTLE_AIM_SPEED_UI * scale * dt, -self.ctx.stageW * 0.48, self.ctx.stageW * 0.48) -- 950
			self.bottleOffsetY = clamp(self.bottleOffsetY + steerY * BOTTLE_AIM_SPEED_UI * 0.7 * scale * dt, -self.ctx.stageH * 0.35, self.ctx.stageH * 0.45) -- 955
			self.aimX = clamp( -- 960
				self.ctx.playerScreenX + self.bottleOffsetX, -- 960
				16, -- 960
				math.max(32, self.ctx.stageW - 16) -- 960
			) -- 960
			self.aimY = clamp( -- 961
				self.ctx.playerScreenY + self.bottleOffsetY, -- 961
				16, -- 961
				math.max(32, self.ctx.stageH - 16) -- 961
			) -- 961
			hasAim = true -- 962
		end -- 962
	end -- 962
	self.prevA = raw.a -- 966
	self.prevB = raw.b -- 967
	self.prevX = raw.x -- 968
	self.prevY = raw.y -- 969
	self.prevUp = raw.up -- 970
	self.prevDown = raw.down -- 971
	self.prevLeft = raw.left -- 972
	self.prevRight = raw.right -- 973
	self.prevLb = raw.lb -- 974
	self.prevRb = raw.rb -- 975
	self.prevLs = raw.ls -- 976
	self.prevRs = raw.rs -- 977
	self.prevBack = raw.back -- 978
	self.prevStart = raw.start -- 979
	self.prevLtPressed = ltNow -- 980
	self.prevRtPressed = rtNow -- 981
	return { -- 983
		hadGamepadInput = hadGamepadInput, -- 984
		hadGamepadHeld = hadGamepadHeld, -- 985
		gamepadActionSeq = gamepadActionSeq, -- 986
		gamepadMotionSeq = gamepadMotionSeq, -- 987
		anyButtonPressed = anyButtonPressed, -- 988
		anyActionEdge = anyActionEdge, -- 989
		moveX = moveX, -- 990
		moveY = moveY, -- 991
		jumpHeld = jumpHeld, -- 992
		jumpPressed = jumpPressed, -- 993
		crouchHeld = crouchHeld, -- 994
		crouchPressed = crouchPressed, -- 995
		coverHeld = coverHeld, -- 996
		interactHeld = interactHeld, -- 997
		interactPressed = interactPressed, -- 998
		aimHeld = aimHeld, -- 999
		aimPressed = aimPressed, -- 1000
		bottleCanceled = bottleCanceled, -- 1001
		fireHeld = fireHeld, -- 1002
		firePressed = firePressed, -- 1003
		flareHeld = flareHeld, -- 1004
		flarePressed = flarePressed, -- 1005
		pausePressed = pausePressed, -- 1006
		retryPressed = retryPressed, -- 1007
		retryHoldProgress = retryHoldProgress, -- 1008
		artifactPressed = artifactPressed, -- 1009
		hasAim = hasAim, -- 1010
		aimX = self.aimX, -- 1011
		aimY = self.aimY, -- 1012
		navUp = navUp, -- 1013
		navDown = navDown, -- 1014
		navLeft = navLeft, -- 1015
		navRight = navRight, -- 1016
		dpadUp = upPressed, -- 1017
		dpadDown = downPressed, -- 1018
		dpadLeft = leftPressed, -- 1019
		dpadRight = rightPressed, -- 1020
		navConfirm = navConfirm, -- 1021
		navBack = navBack, -- 1022
		navPrevTab = navPrevTab, -- 1023
		navNextTab = navNextTab, -- 1024
		reloadDirCol = reloadDirCol, -- 1025
		reloadDirRow = reloadDirRow, -- 1026
		reloadStepEdge = reloadStepEdge, -- 1027
		reloadAutoStep = reloadAutoStep, -- 1028
		reloadConfirm = reloadConfirm, -- 1029
		reloadReset = reloadReset, -- 1030
		talentDelta = talentDelta, -- 1031
		talentConfirm = talentConfirm, -- 1032
		talentToggle = talentToggle -- 1033
	} -- 1033
end -- 584
return ____exports -- 584