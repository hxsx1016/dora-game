-- [ts]: tutorial_stage.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 16
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 16
local LANE_DEPTH = ____depth.LANE_DEPTH -- 16
local LANE_ROAD = ____depth.LANE_ROAD -- 16
____exports.TUTORIAL_TOTAL_STEPS = 4 -- 21
--- 演练关各目标光环与推进判定共享的单一坐标真源，确保角色进圈即触发刷新。
local TUT_S1_GOAL_X = 340 -- 24
local TUT_S1_GOAL_R = 34 -- 25
local TUT_S2_COVER_X = 452 -- 26
local TUT_S2_COVER_R = 20 -- 27
local TUT_S4_ARCH_R = 32 -- 28
local TUT_S4_EXIT_X = 1680 -- 29
local TUT_S4_EXIT_R = 36 -- 30
--- 精简 4 节演练关房间定义（不并入 7 大正式 3D 房 ROOMS）。
____exports.TUTORIAL_ROOM = { -- 33
	key = "tutorial", -- 34
	originX = 0, -- 35
	name = "北城习场 · 初演指引", -- 36
	caption = "4 节实战：绕路切道 → 挡枪射击 → 推车安抚 → 潜行投瓶", -- 37
	minX = 0, -- 38
	maxX = 1760, -- 39
	height = 220, -- 40
	depth = LANE_ROAD, -- 41
	floors = {{y = 0, x0 = 0, x1 = 1760}}, -- 42
	solids = {{ -- 43
		x = 220, -- 45
		w = 68, -- 45
		h = 46, -- 45
		y = 0, -- 45
		label = "演练木栏 · 绕远道通过", -- 45
		lanes = {"lower", "middle"}, -- 45
		art = "cover_wood" -- 45
	}, { -- 45
		x = 470, -- 47
		w = 64, -- 47
		h = 44, -- 47
		y = 0, -- 47
		label = "演练石垒 · 贴左挡弹", -- 47
		lanes = {"lower", "middle"}, -- 47
		art = "cover_stone" -- 47
	}, { -- 47
		x = 1334, -- 49
		w = 32, -- 49
		h = 52, -- 49
		y = 0, -- 49
		label = "瓶架", -- 49
		lanes = {"middle"}, -- 49
		art = "cover_wood" -- 49
	}, { -- 49
		x = 1680, -- 50
		w = 34, -- 50
		h = 132, -- 50
		y = 0, -- 50
		label = "习场终门柱", -- 50
		lanes = {"lower", "upper"}, -- 50
		art = "gate_post" -- 50
	}}, -- 50
	zones = {{ -- 52
		x0 = 1424, -- 53
		x1 = 1456, -- 53
		y = 0, -- 53
		h = 6, -- 53
		tint = 2, -- 53
		label = "软土" -- 53
	}, { -- 53
		x0 = 1564, -- 54
		x1 = 1596, -- 54
		y = 0, -- 54
		h = 6, -- 54
		tint = 4, -- 54
		label = "铁盆" -- 54
	}, { -- 54
		x0 = 1609, -- 55
		x1 = 1641, -- 55
		y = 0, -- 55
		h = 6, -- 55
		tint = 3, -- 55
		label = "砖地" -- 55
	}}, -- 55
	arch = { -- 57
		x0 = 1210, -- 58
		x1 = 1290, -- 59
		y = 0, -- 60
		h = 46, -- 61
		thickness = 10, -- 62
		depth = LANE_ROAD, -- 63
		label = "演练矮拱 · 蹲下通过" -- 64
	}, -- 64
	stairs = {}, -- 66
	cart = { -- 67
		startX = 840, -- 68
		endX = 968, -- 69
		baseY = 0, -- 70
		depth = LANE_DEPTH.middle, -- 71
		bodyW = 48, -- 72
		bodyH = 26, -- 73
		wheelR = 12, -- 74
		handleOffset = -40, -- 75
		clothSide = -1 -- 76
	}, -- 76
	spawns = {{x = 88, y = 0, h = 88, label = "周戍 88"}, {x = 52, y = 0, h = 56, label = "小满 52"}}, -- 78
	marks = {{x = 340, y = 0, kind = 1, label = "远道标点 340"}, {x = 968, y = 0, kind = 1, label = "轮窝 968"}, {x = 1580, y = 0, kind = 5, label = "铁盆 1580"}, {x = 1680, y = 0, kind = 0, label = "习场终点 1680"}}, -- 82
	dims = {{x0 = 220, x1 = 288, text = "绕障木栏"}, {x0 = 840, x1 = 968, text = "推车 128"}, {x0 = 1210, x1 = 1290, text = "矮拱 80"}}, -- 88
	scavenger = { -- 93
		x0 = 1495, -- 94
		x1 = 1545, -- 95
		y = 0, -- 96
		h = 82, -- 97
		patrolSpeed = 36, -- 98
		approachSpeed = 58, -- 99
		hearTicks = 18, -- 100
		stallTicks = 160, -- 101
		range = 460 -- 102
	}, -- 102
	bottle = {x = 1350, y = 52}, -- 104
	softX = 1440, -- 105
	basinX = 1580, -- 106
	brickX = 1625, -- 107
	passLine = 1555 -- 108
} -- 108
____exports.TutorialDirector = __TS__Class() -- 111
local TutorialDirector = ____exports.TutorialDirector -- 111
TutorialDirector.name = "TutorialDirector" -- 111
function TutorialDirector.prototype.____constructor(self) -- 111
	self.step = 1 -- 113
	self.completed = false -- 115
	self.coverPracticed = false -- 117
	self.coverHoldT = 0 -- 118
	self.calmTriggered = false -- 119
	self.archPassed = false -- 120
	self.bottleDistracted = false -- 121
end -- 111
function TutorialDirector.prototype.init(self, p) -- 123
	self.step = 1 -- 124
	self.completed = false -- 125
	self.coverPracticed = false -- 126
	self.coverHoldT = 0 -- 127
	self.calmTriggered = false -- 128
	self.archPassed = false -- 129
	self.bottleDistracted = false -- 130
	p.enemies = {} -- 131
	p.projectiles = {} -- 132
	p.hp = p.maxHp -- 133
	self:refreshGuide(p) -- 134
end -- 123
function TutorialDirector.prototype.enterStep(self, p, targetStep, reposition) -- 138
	if reposition == nil then -- 138
		reposition = false -- 138
	end -- 138
	if targetStep > ____exports.TUTORIAL_TOTAL_STEPS then -- 138
		self.step = ____exports.TUTORIAL_TOTAL_STEPS -- 140
		self.completed = true -- 141
		p.enemies = {} -- 142
		p.projectiles = {} -- 143
		p:flashSet("演练完成！已掌握全部核心交互", 2.2) -- 144
		self:refreshGuide(p) -- 145
		return -- 146
	end -- 146
	local s = math.max( -- 148
		1, -- 148
		math.min(____exports.TUTORIAL_TOTAL_STEPS, targetStep) -- 148
	) -- 148
	self.step = s -- 149
	self.completed = false -- 150
	p.projectiles = {} -- 151
	p.hp = p.maxHp -- 152
	if s == 1 then -- 152
		p:enterTutorialSoldierStep(88, 52) -- 155
		p.enemies = {} -- 156
		p.cartAxle = p.room.cart.startX -- 157
		p.cartDocked = false -- 158
		p.gripping = false -- 159
		p.escort.fear = 0 -- 160
		p.escort.state = "follow" -- 161
		p:flashSet("第 1 节 · 切道绕障", 1.8) -- 162
	elseif s == 2 then -- 162
		self.coverPracticed = false -- 164
		self.coverHoldT = 0 -- 165
		if reposition or p.childMode then -- 165
			p:enterTutorialSoldierStep(390, 354) -- 167
		end -- 167
		p.enemies = {} -- 169
		p:spawnTutorialEnemy(650, 0, "gunner") -- 170
		p:spawnTutorialEnemy(720, LANE_DEPTH.upper, "target") -- 171
		p:flashSet("第 2 节 · 掩体挡枪与射击", 1.8) -- 172
	elseif s == 3 then -- 172
		self.calmTriggered = false -- 174
		if reposition or p.childMode then -- 174
			p:enterTutorialSoldierStep(770, 736) -- 176
		end -- 176
		p.enemies = {} -- 178
		p.cartAxle = p.room.cart.startX -- 179
		p.cartDocked = false -- 180
		p.gripping = false -- 181
		p.escort.fear = 0 -- 182
		p.escort.state = "follow" -- 183
		p:flashSet("第 3 节 · 推车与安抚小满", 1.8) -- 184
	elseif s == 4 then -- 184
		self.archPassed = false -- 186
		self.bottleDistracted = false -- 187
		p.enemies = {} -- 188
		p.cartAxle = p.room.cart.endX -- 189
		p.cartDocked = true -- 190
		p.gripping = false -- 191
		p.escort.fear = 0 -- 192
		p.escort.state = "follow" -- 193
		p.hasBottle = false -- 194
		p.bottleFly = nil -- 195
		p.bottleLandT = 0 -- 196
		p.passed = false -- 197
		p.scavChase = false -- 198
		p.scavState = "patrol" -- 199
		p.scavSee = 0 -- 200
		p.scavX = p.room.scavenger ~= nil and p.room.scavenger.x0 or 1495 -- 201
		p:enterTutorialChildStep(1148) -- 202
		p.partner.x = 1090 -- 203
		p.partner.y = 0 -- 204
		p.partner.depth = 0 -- 205
		p:flashSet("第 4 节 · 小满：钻拱与丢瓶", 2) -- 206
	end -- 206
	self:refreshGuide(p) -- 208
end -- 138
function TutorialDirector.prototype.skipStep(self, p) -- 211
	if self.completed then -- 211
		return -- 212
	end -- 212
	self:enterStep(p, self.step + 1, true) -- 213
end -- 211
function TutorialDirector.prototype.resetStep(self, p) -- 216
	self.completed = false -- 217
	self:enterStep(p, self.step, true) -- 218
end -- 216
function TutorialDirector.prototype.update(self, p, dt) -- 221
	if not p.childMode and p.hp < 1 then -- 221
		p.hp = 1 -- 224
		p.player.alive = true -- 225
	end -- 225
	if self.completed then -- 225
		self:refreshGuide(p) -- 228
		return -- 229
	end -- 229
	if self.step == 1 then -- 229
		if p.player.x >= TUT_S1_GOAL_X - TUT_S1_GOAL_R and math.abs(p.player.depth - LANE_DEPTH.upper) <= INTERACT_DEPTH_REACH then -- 229
			self:enterStep(p, 2, false) -- 236
			return -- 237
		end -- 237
	elseif self.step == 2 then -- 237
		if not self.coverPracticed then -- 237
			if p.coveredFlash > 0.1 then -- 237
				self.coverPracticed = true -- 243
				p:flashSet("挡住了！瞄准击倒前方靶标", 1.8) -- 244
			elseif p.coverHug and p.player.x <= 480 then -- 244
				self.coverHoldT = self.coverHoldT + dt -- 246
				if self.coverHoldT >= 0.45 then -- 246
					self.coverPracticed = true -- 248
					p:flashSet("已贴掩体！瞄准击倒前方靶标", 1.6) -- 249
				end -- 249
			end -- 249
		end -- 249
		local alive = 0 -- 253
		local i = 0 -- 254
		do -- 254
			i = 0 -- 255
			while i < #p.enemies do -- 255
				if p.enemies[i + 1].alive then -- 255
					alive = alive + 1 -- 256
				end -- 256
				i = i + 1 -- 255
			end -- 255
		end -- 255
		if alive == 0 then -- 255
			self:enterStep(p, 3, false) -- 259
			return -- 260
		end -- 260
	elseif self.step == 3 then -- 260
		if p.cartDocked and not self.calmTriggered then -- 260
			self.calmTriggered = true -- 264
			p.gripping = false -- 265
			p.partner.x = math.max( -- 267
				820, -- 267
				math.min(920, p.player.x - 56) -- 267
			) -- 267
			p.partner.y = 0 -- 268
			p.partner.depth = 0 -- 269
			p.escort.fear = 3 -- 270
			p.escort.state = "frozen" -- 271
			p.escort.targetX = p.partner.x -- 272
			p.escort.note = "三格 · 蹲下捂耳" -- 273
			p:flashSet("小满受惊停步！走近连按两下 [E] 安抚", 2) -- 274
		elseif self.calmTriggered and p.escort.state ~= "frozen" and p.escort.state ~= "calming" then -- 274
			self:enterStep(p, 4, false) -- 276
			return -- 277
		end -- 277
	elseif self.step == 4 then -- 277
		local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 280
		if not self.archPassed and (p.player.x >= p.room.arch.x1 - 4 or p.player.crouch and p.player.x >= archCx - TUT_S4_ARCH_R) then -- 280
			self.archPassed = true -- 283
			p:flashSet("钻进矮拱！去瓶架按 [E] 拿瓶", 1.6) -- 284
		end -- 284
		if not self.bottleDistracted and (p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" or p.bottleLandT > 0 and p.bottleLandSurface ~= "soft") then -- 284
			self.bottleDistracted = true -- 288
			p:flashSet("守卫被引开了！快穿过终点", 1.8) -- 289
		end -- 289
		if p.player.x >= TUT_S4_EXIT_X - TUT_S4_EXIT_R then -- 289
			self.completed = true -- 292
			p:flashSet("初演成器！已掌握全部核心玩法", 2.4) -- 293
		end -- 293
	end -- 293
	self:refreshGuide(p) -- 297
end -- 221
function TutorialDirector.prototype.refreshGuide(self, p) -- 300
	if self.completed then -- 300
		p.tutorialGuide = { -- 302
			actorRole = "xiaoman", -- 303
			cue = "成", -- 304
			headline = "演练完成！随时启程或返回标题", -- 305
			urgent = false, -- 306
			stepCurrent = ____exports.TUTORIAL_TOTAL_STEPS, -- 307
			stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 308
			completed = true, -- 309
			waypoints = {} -- 310
		} -- 310
		return -- 312
	end -- 312
	local wps = {} -- 315
	local actorRole = p.childMode and "xiaoman" or "zhoushu" -- 316
	local cue = "习" -- 317
	local headline = "" -- 318
	local urgent = false -- 319
	if self.step == 1 then -- 319
		actorRole = "zhoushu" -- 322
		cue = "纵" -- 323
		headline = p.player.x < 200 and "走近木栏，按 [W] 往里侧绕过" or "按 [W] 绕过木栏，踩进右侧光环" -- 324
		wps[#wps + 1] = { -- 327
			id = "tut_s1_goal", -- 328
			label = "里侧标点", -- 329
			category = "move", -- 330
			worldX = TUT_S1_GOAL_X, -- 331
			worldY = 42, -- 332
			depth = LANE_DEPTH.upper, -- 333
			primary = true, -- 334
			groundRingRadius = TUT_S1_GOAL_R, -- 335
			groundY = 0, -- 336
			depthAlignTolerance = INTERACT_DEPTH_REACH, -- 337
			promptYieldRadius = 0 -- 338
		} -- 338
	elseif self.step == 2 then -- 338
		actorRole = "zhoushu" -- 341
		local targetEnemy = __TS__ArrayFind( -- 342
			p.enemies, -- 342
			function(____, e) return e.alive end -- 342
		) -- 342
		local warnEnemy = __TS__ArrayFind( -- 343
			p.enemies, -- 343
			function(____, e) return e.alive and e.warnT > 0 end -- 343
		) -- 343
		local focus = warnEnemy or targetEnemy -- 344
		if not self.coverPracticed then -- 344
			cue = warnEnemy ~= nil and "警" or "守" -- 346
			urgent = warnEnemy ~= nil -- 347
			headline = "站石垒左侧按住 [SHIFT] 挡枪，再射击清靶" -- 348
			wps[#wps + 1] = { -- 349
				id = "tut_s2_cover", -- 350
				label = "石垒掩体", -- 351
				category = "defend", -- 352
				worldX = TUT_S2_COVER_X, -- 353
				worldY = 50, -- 354
				depth = 0, -- 355
				primary = true, -- 356
				urgent = urgent, -- 357
				groundRingRadius = TUT_S2_COVER_R, -- 358
				groundY = 0, -- 359
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 360
				promptYieldRadius = 60 -- 361
			} -- 361
			if focus ~= nil then -- 361
				wps[#wps + 1] = { -- 364
					id = "tut_s2_enemy", -- 365
					label = "演练靶标", -- 366
					category = "combat", -- 367
					worldX = focus.x, -- 368
					worldY = focus.y + focus.h + 20, -- 369
					depth = focus.depth or 0, -- 370
					primary = false, -- 371
					urgent = urgent, -- 372
					depthAlignTolerance = 0 -- 373
				} -- 373
			end -- 373
		else -- 373
			cue = "战" -- 377
			headline = "瞄准击倒剩余靶标（[SPACE] 可翻滚）" -- 378
			if focus ~= nil then -- 378
				wps[#wps + 1] = { -- 380
					id = "tut_s2_enemy", -- 381
					label = "击倒靶标", -- 382
					category = "combat", -- 383
					worldX = focus.x, -- 384
					worldY = focus.y + focus.h + 20, -- 385
					depth = focus.depth or 0, -- 386
					primary = true, -- 387
					urgent = focus.warnT > 0, -- 388
					depthAlignTolerance = 0 -- 389
				} -- 389
			end -- 389
		end -- 389
	elseif self.step == 3 then -- 389
		actorRole = "zhoushu" -- 394
		if not p.cartDocked then -- 394
			cue = "机" -- 396
			if p.gripping then -- 396
				headline = "按住 [E]+[D] 把红布车推入轮窝" -- 398
				wps[#wps + 1] = { -- 399
					id = "tut_s3_dock", -- 400
					label = "板车轮窝", -- 401
					category = "interact", -- 402
					worldX = p.room.cart.endX, -- 403
					worldY = 28, -- 404
					depth = 0, -- 405
					primary = true, -- 406
					groundRingRadius = 34, -- 407
					groundY = 0, -- 408
					depthAlignTolerance = 0 -- 409
				} -- 409
			else -- 409
				headline = "到红布车左柄按住 [E]+[D] 推入轮窝" -- 412
				wps[#wps + 1] = { -- 413
					id = "tut_s3_handle", -- 414
					label = "红布车左柄", -- 415
					category = "interact", -- 416
					worldX = p.cartAxle + p.room.cart.handleOffset, -- 417
					worldY = 54, -- 418
					depth = 0, -- 419
					primary = true, -- 420
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 421
					promptYieldRadius = 68 -- 422
				} -- 422
			end -- 422
		else -- 422
			cue = "危" -- 426
			urgent = true -- 427
			headline = "小满受惊了 —— 走近连按两下 [E] 安抚" -- 428
			wps[#wps + 1] = { -- 429
				id = "tut_s3_calm", -- 430
				label = "安抚小满", -- 431
				category = "defend", -- 432
				worldX = p.partner.x, -- 433
				worldY = p.partner.y + p.partner.h + 24, -- 434
				depth = p.partner.depth, -- 435
				primary = true, -- 436
				urgent = true, -- 437
				groundRingRadius = 28, -- 438
				groundY = 0, -- 439
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 440
				promptYieldRadius = 68 -- 441
			} -- 441
		end -- 441
	else -- 441
		actorRole = "xiaoman" -- 445
		if not self.archPassed then -- 445
			cue = "潜" -- 447
			headline = "已切小满！按住 [CTRL] 蹲下钻过矮拱" -- 448
			wps[#wps + 1] = { -- 449
				id = "tut_s4_arch", -- 450
				label = "蹲下钻拱", -- 451
				category = "move", -- 452
				worldX = (p.room.arch.x0 + p.room.arch.x1) * 0.5, -- 453
				worldY = 32, -- 454
				depth = 0, -- 455
				primary = true, -- 456
				groundRingRadius = TUT_S4_ARCH_R, -- 457
				groundY = 0, -- 458
				depthAlignTolerance = 0, -- 459
				promptYieldRadius = 64 -- 460
			} -- 460
		elseif not self.bottleDistracted then -- 460
			if p.hasBottle then -- 460
				cue = "诱" -- 464
				headline = "按住 [F] 瞄准铁盆松手投出，引开守卫" -- 465
				wps[#wps + 1] = { -- 466
					id = "tut_s4_basin", -- 467
					label = "投向铁盆", -- 468
					category = "throw", -- 469
					worldX = p.room.basinX or 1580, -- 470
					worldY = 22, -- 471
					depth = 0, -- 472
					primary = true, -- 473
					groundRingRadius = 32, -- 474
					groundY = 0, -- 475
					depthAlignTolerance = 0 -- 476
				} -- 476
			else -- 476
				cue = "潜" -- 479
				headline = "到瓶架旁按 [E] 拾起陶瓶" -- 480
				local ____opt_0 = p.room.bottle -- 480
				wps[#wps + 1] = { -- 481
					id = "tut_s4_bottle", -- 482
					label = "瓶架拾瓶", -- 483
					category = "interact", -- 484
					worldX = ____opt_0 and ____opt_0.x or 1350, -- 485
					worldY = 74, -- 486
					depth = 0, -- 487
					primary = true, -- 488
					depthAlignTolerance = 26, -- 489
					promptYieldRadius = 58 -- 490
				} -- 490
			end -- 490
		else -- 490
			cue = "行" -- 494
			headline = "守卫被引开了！穿过右侧终门柱" -- 495
			wps[#wps + 1] = { -- 496
				id = "tut_s4_exit", -- 497
				label = "演练终点", -- 498
				category = "move", -- 499
				worldX = TUT_S4_EXIT_X, -- 500
				worldY = 84, -- 501
				depth = 0, -- 502
				primary = true, -- 503
				groundRingRadius = TUT_S4_EXIT_R, -- 504
				groundY = 0, -- 505
				depthAlignTolerance = 0 -- 506
			} -- 506
		end -- 506
	end -- 506
	p.tutorialGuide = { -- 511
		actorRole = actorRole, -- 512
		cue = cue, -- 513
		headline = headline, -- 514
		urgent = urgent, -- 515
		stepCurrent = self.step, -- 516
		stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 517
		completed = false, -- 518
		waypoints = wps -- 519
	} -- 519
end -- 300
return ____exports -- 300