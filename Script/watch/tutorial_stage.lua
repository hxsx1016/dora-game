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
--- 精简 4 节演练关房间定义（不并入 ROOMS，避免影响 20 房索引与 17 章选章计数）。
____exports.TUTORIAL_ROOM = { -- 33
	key = "tutorial", -- 34
	originX = 0, -- 35
	name = "北城习场 · 初演指引", -- 36
	caption = "4 节精简实操：三道纵深绕障 → 掩体挡弹瞄射 → 推车与安抚 → 切小满穿拱投瓶诱敌", -- 37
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
	}, { -- 47
		x = 470, -- 47
		w = 64, -- 47
		h = 44, -- 47
		y = 0, -- 47
		label = "演练石垒 · 贴左挡弹", -- 47
		lanes = {"lower", "middle"}, -- 47
		art = "cover_stone" -- 47
	}, { -- 49
		x = 1334, -- 49
		w = 32, -- 49
		h = 52, -- 49
		y = 0, -- 49
		label = "瓶架", -- 49
		lanes = {"middle"}, -- 49
		art = "cover_wood" -- 49
	}, { -- 50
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
	}, { -- 54
		x0 = 1564, -- 54
		x1 = 1596, -- 54
		y = 0, -- 54
		h = 6, -- 54
		tint = 4, -- 54
		label = "铁盆" -- 54
	}, { -- 55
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
		h = 44, -- 61
		thickness = 10, -- 62
		depth = LANE_ROAD, -- 63
		label = "演练矮拱 · 净高 44" -- 64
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
	p.hp = p.maxHp -- 132
	self:refreshGuide(p) -- 133
end -- 123
function TutorialDirector.prototype.enterStep(self, p, targetStep, reposition) -- 137
	if reposition == nil then -- 137
		reposition = false -- 137
	end -- 137
	if targetStep > ____exports.TUTORIAL_TOTAL_STEPS then -- 138
		self.step = ____exports.TUTORIAL_TOTAL_STEPS -- 139
		self.completed = true -- 140
		p.enemies = {} -- 141
		p:flashSet("演练完成！已掌握全部核心交互", 2.2) -- 142
		self:refreshGuide(p) -- 143
		return -- 144
	end -- 144
	local s = math.max( -- 146
		1, -- 146
		math.min(____exports.TUTORIAL_TOTAL_STEPS, targetStep) -- 146
	) -- 146
	self.step = s -- 147
	self.completed = false -- 148
	p.hp = p.maxHp -- 149
	if s == 1 then -- 151
		p:enterTutorialSoldierStep(88, 52) -- 152
		p.enemies = {} -- 153
		p.cartAxle = p.room.cart.startX -- 154
		p.cartDocked = false -- 155
		p.gripping = false -- 156
		p.escort.fear = 0 -- 157
		p.escort.state = "follow" -- 158
		p:flashSet("第 1 节 · 三道纵深与信标追踪", 1.8) -- 159
	elseif s == 2 then -- 160
		self.coverPracticed = false -- 161
		self.coverHoldT = 0 -- 162
		if reposition or p.childMode then -- 163
			p:enterTutorialSoldierStep(390, 354) -- 164
		end -- 164
		p.enemies = {} -- 166
		p:spawnTutorialEnemy(650, 0, "gunner") -- 167
		p:spawnTutorialEnemy(720, LANE_DEPTH.upper, "target") -- 168
		p:flashSet("第 2 节 · 掩体挡弹与火铳瞄射", 1.8) -- 169
	elseif s == 3 then -- 170
		self.calmTriggered = false -- 171
		if reposition or p.childMode then -- 172
			p:enterTutorialSoldierStep(770, 736) -- 173
		end -- 173
		p.enemies = {} -- 175
		p.cartAxle = p.room.cart.startX -- 176
		p.cartDocked = false -- 177
		p.gripping = false -- 178
		p.escort.fear = 0 -- 179
		p.escort.state = "follow" -- 180
		p:flashSet("第 3 节 · 推车入窝与安抚小满", 1.8) -- 181
	elseif s == 4 then -- 182
		self.archPassed = false -- 183
		self.bottleDistracted = false -- 184
		p.enemies = {} -- 185
		p.cartAxle = p.room.cart.endX -- 186
		p.cartDocked = true -- 187
		p.gripping = false -- 188
		p.escort.fear = 0 -- 189
		p.escort.state = "follow" -- 190
		p.hasBottle = false -- 191
		p.bottleFly = nil -- 192
		p.bottleLandT = 0 -- 193
		p.passed = false -- 194
		p.scavChase = false -- 195
		p.scavState = "patrol" -- 196
		p.scavSee = 0 -- 197
		p.scavX = p.room.scavenger ~= nil and p.room.scavenger.x0 or 1495 -- 198
		p:enterTutorialChildStep(1148) -- 199
		p.partner.x = 1090 -- 200
		p.partner.y = 0 -- 201
		p.partner.depth = 0 -- 202
		p:flashSet("第 4 节 · 切换小满：蹲伏穿拱与投瓶诱敌", 2) -- 203
	end -- 203
	self:refreshGuide(p) -- 205
end -- 137
function TutorialDirector.prototype.skipStep(self, p) -- 208
	if self.completed then -- 209
		return -- 209
	end -- 209
	self:enterStep(p, self.step + 1, true) -- 210
end -- 208
function TutorialDirector.prototype.resetStep(self, p) -- 213
	self.completed = false -- 214
	self:enterStep(p, self.step, true) -- 215
end -- 213
function TutorialDirector.prototype.update(self, p, dt) -- 218
	if not p.childMode and p.hp < 1 then -- 220
		p.hp = 1 -- 221
		p.player.alive = true -- 222
	end -- 222
	if self.completed then -- 224
		self:refreshGuide(p) -- 225
		return -- 226
	end -- 226
	if self.step == 1 then -- 229
		if p.player.x >= TUT_S1_GOAL_X - TUT_S1_GOAL_R and math.abs(p.player.depth - LANE_DEPTH.upper) <= INTERACT_DEPTH_REACH then -- 231
			self:enterStep(p, 2, false) -- 233
			return -- 234
		end -- 234
	elseif self.step == 2 then -- 236
		if not self.coverPracticed then -- 238
			if p.coveredFlash > 0.1 then -- 239
				self.coverPracticed = true -- 240
				p:flashSet("挡下这一枪！现可瞄准击倒前方靶标", 1.8) -- 241
			elseif p.coverHug and p.player.x <= 480 then -- 242
				self.coverHoldT = self.coverHoldT + dt -- 243
				if self.coverHoldT >= 0.45 then -- 244
					self.coverPracticed = true -- 245
					p:flashSet("贴掩体已就位！瞄准击倒前方靶标", 1.6) -- 246
				end -- 246
			end -- 246
		end -- 246
		local alive = 0 -- 250
		local i = 0 -- 251
		do -- 251
			i = 0 -- 252
			while i < #p.enemies do -- 252
				if p.enemies[i + 1].alive then -- 253
					alive = alive + 1 -- 253
				end -- 253
				i = i + 1 -- 252
			end -- 252
		end -- 252
		if alive == 0 then -- 255
			self:enterStep(p, 3, false) -- 256
			return -- 257
		end -- 257
	elseif self.step == 3 then -- 259
		if p.cartDocked and not self.calmTriggered then -- 260
			self.calmTriggered = true -- 261
			p.gripping = false -- 262
			p.partner.x = math.max( -- 264
				820, -- 264
				math.min(920, p.player.x - 56) -- 264
			) -- 264
			p.partner.y = 0 -- 265
			p.partner.depth = 0 -- 266
			p.escort.fear = 3 -- 267
			p.escort.state = "frozen" -- 268
			p.escort.targetX = p.partner.x -- 269
			p.escort.note = "三格 · 蹲下捂耳" -- 270
			p:flashSet("板车落窝！小满受惊停步，走近按 [E] 安抚她", 2) -- 271
		elseif self.calmTriggered and p.escort.state ~= "frozen" and p.escort.state ~= "calming" then -- 272
			self:enterStep(p, 4, false) -- 273
			return -- 274
		end -- 274
	elseif self.step == 4 then -- 276
		local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 277
		if not self.archPassed and (p.player.x >= p.room.arch.x1 - 4 or p.player.crouch and p.player.x >= archCx - TUT_S4_ARCH_R) then -- 278
			self.archPassed = true -- 280
			p:flashSet("钻进矮拱！去瓶架按 [E] 拾瓶", 1.6) -- 281
		end -- 281
		if not self.bottleDistracted and (p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" or p.bottleLandT > 0 and p.bottleLandSurface ~= "soft") then -- 283
			self.bottleDistracted = true -- 285
			p:flashSet("守卫已被声响引开！快穿过右侧终点门柱", 1.8) -- 286
		end -- 286
		if p.player.x >= TUT_S4_EXIT_X - TUT_S4_EXIT_R then -- 288
			self.completed = true -- 289
			p:flashSet("初演成器！已掌握全部核心玩法", 2.4) -- 290
		end -- 290
	end -- 290
	self:refreshGuide(p) -- 294
end -- 218
function TutorialDirector.prototype.refreshGuide(self, p) -- 297
	if self.completed then -- 298
		p.tutorialGuide = { -- 299
			actorRole = "xiaoman", -- 300
			cue = "成", -- 301
			headline = "演练完成！随时可正式启程或返回标题", -- 302
			urgent = false, -- 303
			stepCurrent = ____exports.TUTORIAL_TOTAL_STEPS, -- 304
			stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 305
			completed = true, -- 306
			waypoints = {} -- 307
		} -- 307
		return -- 309
	end -- 309
	local wps = {} -- 312
	local actorRole = p.childMode and "xiaoman" or "zhoushu" -- 313
	local cue = "习" -- 314
	local headline = "" -- 315
	local urgent = false -- 316
	if self.step == 1 then -- 318
		actorRole = "zhoushu" -- 319
		cue = "纵" -- 320
		headline = p.player.x < 200 and "向右走近木栏，跟着铜针信标按 [W] 切到远道绕过障碍" or "按 [W] 走进远道绕过木栏，踩进右侧光环完成本节" -- 321
		wps[#wps + 1] = { -- 324
			id = "tut_s1_goal", -- 325
			label = "远道标点", -- 326
			category = "move", -- 327
			worldX = TUT_S1_GOAL_X, -- 328
			worldY = 42, -- 329
			depth = LANE_DEPTH.upper, -- 330
			primary = true, -- 331
			groundRingRadius = TUT_S1_GOAL_R, -- 332
			groundY = 0, -- 333
			depthAlignTolerance = INTERACT_DEPTH_REACH, -- 334
			promptYieldRadius = 0 -- 335
		} -- 335
	elseif self.step == 2 then -- 337
		actorRole = "zhoushu" -- 338
		local targetEnemy = __TS__ArrayFind( -- 339
			p.enemies, -- 339
			function(____, e) return e.alive end -- 339
		) -- 339
		local warnEnemy = __TS__ArrayFind( -- 340
			p.enemies, -- 340
			function(____, e) return e.alive and e.warnT > 0 end -- 340
		) -- 340
		local focus = warnEnemy or targetEnemy -- 341
		if not self.coverPracticed then -- 342
			cue = warnEnemy ~= nil and "警" or "守" -- 343
			urgent = warnEnemy ~= nil -- 344
			headline = "贴石垒左侧按住 [SHIFT] 挡下演练弹，再左键瞄射清除木靶" -- 345
			wps[#wps + 1] = { -- 346
				id = "tut_s2_cover", -- 347
				label = "石垒掩体", -- 348
				category = "defend", -- 349
				worldX = TUT_S2_COVER_X, -- 350
				worldY = 50, -- 351
				depth = 0, -- 352
				primary = true, -- 353
				urgent = urgent, -- 354
				groundRingRadius = TUT_S2_COVER_R, -- 355
				groundY = 0, -- 356
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 357
				promptYieldRadius = 60 -- 358
			} -- 358
			if focus ~= nil then -- 360
				wps[#wps + 1] = { -- 361
					id = "tut_s2_enemy", -- 362
					label = "演练靶标", -- 363
					category = "combat", -- 364
					worldX = focus.x, -- 365
					worldY = focus.y + focus.h + 20, -- 366
					depth = focus.depth or 0, -- 367
					primary = false, -- 368
					urgent = urgent, -- 369
					depthAlignTolerance = 0 -- 370
				} -- 370
			end -- 370
		else -- 370
			cue = "战" -- 374
			headline = "瞄准射击击倒剩余演练靶标（也可用 [SPACE] 体验翻滚）" -- 375
			if focus ~= nil then -- 376
				wps[#wps + 1] = { -- 377
					id = "tut_s2_enemy", -- 378
					label = "击倒靶标", -- 379
					category = "combat", -- 380
					worldX = focus.x, -- 381
					worldY = focus.y + focus.h + 20, -- 382
					depth = focus.depth or 0, -- 383
					primary = true, -- 384
					urgent = focus.warnT > 0, -- 385
					depthAlignTolerance = 0 -- 386
				} -- 386
			end -- 386
		end -- 386
	elseif self.step == 3 then -- 390
		actorRole = "zhoushu" -- 391
		if not p.cartDocked then -- 392
			cue = "机" -- 393
			if p.gripping then -- 394
				headline = "按住 [E]+[D] 将红布板车向右推入发光轮窝" -- 395
				wps[#wps + 1] = { -- 396
					id = "tut_s3_dock", -- 397
					label = "板车轮窝", -- 398
					category = "interact", -- 399
					worldX = p.room.cart.endX, -- 400
					worldY = 28, -- 401
					depth = 0, -- 402
					primary = true, -- 403
					groundRingRadius = 34, -- 404
					groundY = 0, -- 405
					depthAlignTolerance = 0 -- 406
				} -- 406
			else -- 406
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入右侧轮窝" -- 409
				wps[#wps + 1] = { -- 410
					id = "tut_s3_handle", -- 411
					label = "红布车左柄", -- 412
					category = "interact", -- 413
					worldX = p.cartAxle + p.room.cart.handleOffset, -- 414
					worldY = 54, -- 415
					depth = 0, -- 416
					primary = true, -- 417
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 418
					promptYieldRadius = 68 -- 419
				} -- 419
			end -- 419
		else -- 419
			cue = "危" -- 423
			urgent = true -- 424
			headline = "小满受惊停步 —— 走到她身旁按 [E] 轻敲两下安抚" -- 425
			wps[#wps + 1] = { -- 426
				id = "tut_s3_calm", -- 427
				label = "安抚小满", -- 428
				category = "defend", -- 429
				worldX = p.partner.x, -- 430
				worldY = p.partner.y + p.partner.h + 24, -- 431
				depth = p.partner.depth, -- 432
				primary = true, -- 433
				urgent = true, -- 434
				groundRingRadius = 28, -- 435
				groundY = 0, -- 436
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 437
				promptYieldRadius = 68 -- 438
			} -- 438
		end -- 438
	else -- 438
		actorRole = "xiaoman" -- 442
		if not self.archPassed then -- 443
			cue = "潜" -- 444
			headline = "已切控小满！按住 [CTRL] 蹲伏穿过前方低矮木拱" -- 445
			wps[#wps + 1] = { -- 446
				id = "tut_s4_arch", -- 447
				label = "蹲伏穿拱", -- 448
				category = "move", -- 449
				worldX = (p.room.arch.x0 + p.room.arch.x1) * 0.5, -- 450
				worldY = 32, -- 451
				depth = 0, -- 452
				primary = true, -- 453
				groundRingRadius = TUT_S4_ARCH_R, -- 454
				groundY = 0, -- 455
				depthAlignTolerance = 0, -- 456
				promptYieldRadius = 64 -- 457
			} -- 457
		elseif not self.bottleDistracted then -- 459
			if p.hasBottle then -- 460
				cue = "诱" -- 461
				headline = "按住 [F] 瞄准右侧铁盆松手投瓶，借双响引开巡逻守卫" -- 462
				wps[#wps + 1] = { -- 463
					id = "tut_s4_basin", -- 464
					label = "投向铁盆", -- 465
					category = "throw", -- 466
					worldX = p.room.basinX or 1580, -- 467
					worldY = 22, -- 468
					depth = 0, -- 469
					primary = true, -- 470
					groundRingRadius = 32, -- 471
					groundY = 0, -- 472
					depthAlignTolerance = 0 -- 473
				} -- 473
			else -- 473
				cue = "潜" -- 476
				headline = "走到瓶架旁按 [E] 拾起陶瓶，准备投响诱敌" -- 477
				local ____opt_0 = p.room.bottle -- 482
				wps[#wps + 1] = { -- 478
					id = "tut_s4_bottle", -- 479
					label = "瓶架拾瓶", -- 480
					category = "interact", -- 481
					worldX = ____opt_0 and ____opt_0.x or 1350, -- 482
					worldY = 74, -- 483
					depth = 0, -- 484
					primary = true, -- 485
					depthAlignTolerance = 26, -- 486
					promptYieldRadius = 58 -- 487
				} -- 487
			end -- 487
		else -- 487
			cue = "行" -- 491
			headline = "守卫已被引开！快穿过右侧终门柱完成全部演练" -- 492
			wps[#wps + 1] = { -- 493
				id = "tut_s4_exit", -- 494
				label = "演练终点", -- 495
				category = "move", -- 496
				worldX = TUT_S4_EXIT_X, -- 497
				worldY = 84, -- 498
				depth = 0, -- 499
				primary = true, -- 500
				groundRingRadius = TUT_S4_EXIT_R, -- 501
				groundY = 0, -- 502
				depthAlignTolerance = 0 -- 503
			} -- 503
		end -- 503
	end -- 503
	p.tutorialGuide = { -- 508
		actorRole = actorRole, -- 509
		cue = cue, -- 510
		headline = headline, -- 511
		urgent = urgent, -- 512
		stepCurrent = self.step, -- 513
		stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 514
		completed = false, -- 515
		waypoints = wps -- 516
	} -- 516
end -- 297
return ____exports -- 297
