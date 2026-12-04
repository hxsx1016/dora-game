-- [ts]: tutorial_stage.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 16
local LANE_DEPTH = ____depth.LANE_DEPTH -- 16
local LANE_ROAD = ____depth.LANE_ROAD -- 16
____exports.TUTORIAL_TOTAL_STEPS = 4 -- 21
--- 精简 4 节演练关房间定义（不并入 ROOMS，避免影响 20 房索引与 17 章选章计数）。
____exports.TUTORIAL_ROOM = { -- 24
	key = "tutorial", -- 25
	originX = 0, -- 26
	name = "北城习场 · 初演指引", -- 27
	caption = "4 节精简实操：三道纵深绕障 → 掩体挡弹瞄射 → 推车与安抚 → 切小满穿拱投瓶诱敌", -- 28
	minX = 0, -- 29
	maxX = 1760, -- 30
	height = 220, -- 31
	depth = LANE_ROAD, -- 32
	floors = {{y = 0, x0 = 0, x1 = 1760}}, -- 33
	solids = {{ -- 34
		x = 220, -- 36
		w = 68, -- 36
		h = 46, -- 36
		y = 0, -- 36
		label = "演练木栏 · 绕远道通过", -- 36
		lanes = {"lower", "middle"}, -- 36
		art = "cover_wood" -- 36
	}, { -- 36
		x = 470, -- 38
		w = 64, -- 38
		h = 44, -- 38
		y = 0, -- 38
		label = "演练石垒 · 贴左挡弹", -- 38
		lanes = {"lower", "middle"}, -- 38
		art = "cover_stone" -- 38
	}, { -- 38
		x = 1334, -- 40
		w = 32, -- 40
		h = 52, -- 40
		y = 0, -- 40
		label = "瓶架", -- 40
		lanes = {"middle"}, -- 40
		art = "cover_wood" -- 40
	}, { -- 40
		x = 1680, -- 41
		w = 34, -- 41
		h = 132, -- 41
		y = 0, -- 41
		label = "习场终门柱", -- 41
		lanes = {"lower", "upper"}, -- 41
		art = "gate_post" -- 41
	}}, -- 41
	zones = {{ -- 43
		x0 = 1424, -- 44
		x1 = 1456, -- 44
		y = 0, -- 44
		h = 6, -- 44
		tint = 2, -- 44
		label = "软土" -- 44
	}, { -- 44
		x0 = 1564, -- 45
		x1 = 1596, -- 45
		y = 0, -- 45
		h = 6, -- 45
		tint = 4, -- 45
		label = "铁盆" -- 45
	}, { -- 45
		x0 = 1609, -- 46
		x1 = 1641, -- 46
		y = 0, -- 46
		h = 6, -- 46
		tint = 3, -- 46
		label = "砖地" -- 46
	}}, -- 46
	arch = { -- 48
		x0 = 1210, -- 49
		x1 = 1290, -- 50
		y = 0, -- 51
		h = 44, -- 52
		thickness = 10, -- 53
		depth = LANE_ROAD, -- 54
		label = "演练矮拱 · 净高 44" -- 55
	}, -- 55
	stairs = {}, -- 57
	cart = { -- 58
		startX = 840, -- 59
		endX = 968, -- 60
		baseY = 0, -- 61
		depth = LANE_DEPTH.middle, -- 62
		bodyW = 48, -- 63
		bodyH = 26, -- 64
		wheelR = 12, -- 65
		handleOffset = -40, -- 66
		clothSide = -1 -- 67
	}, -- 67
	spawns = {{x = 88, y = 0, h = 88, label = "周戍 88"}, {x = 52, y = 0, h = 56, label = "小满 52"}}, -- 69
	marks = {{x = 340, y = 0, kind = 1, label = "远道标点 340"}, {x = 968, y = 0, kind = 1, label = "轮窝 968"}, {x = 1580, y = 0, kind = 5, label = "铁盆 1580"}, {x = 1680, y = 0, kind = 0, label = "习场终点 1680"}}, -- 73
	dims = {{x0 = 220, x1 = 288, text = "绕障木栏"}, {x0 = 840, x1 = 968, text = "推车 128"}, {x0 = 1210, x1 = 1290, text = "矮拱 80"}}, -- 79
	scavenger = { -- 84
		x0 = 1495, -- 85
		x1 = 1545, -- 86
		y = 0, -- 87
		h = 82, -- 88
		patrolSpeed = 36, -- 89
		approachSpeed = 58, -- 90
		hearTicks = 18, -- 91
		stallTicks = 160, -- 92
		range = 460 -- 93
	}, -- 93
	bottle = {x = 1350, y = 52}, -- 95
	softX = 1440, -- 96
	basinX = 1580, -- 97
	brickX = 1625, -- 98
	passLine = 1555 -- 99
} -- 99
____exports.TutorialDirector = __TS__Class() -- 102
local TutorialDirector = ____exports.TutorialDirector -- 102
TutorialDirector.name = "TutorialDirector" -- 102
function TutorialDirector.prototype.____constructor(self) -- 102
	self.step = 1 -- 104
	self.completed = false -- 106
	self.coverPracticed = false -- 108
	self.coverHoldT = 0 -- 109
	self.calmTriggered = false -- 110
	self.archPassed = false -- 111
	self.bottleDistracted = false -- 112
end -- 102
function TutorialDirector.prototype.init(self, p) -- 114
	self.step = 1 -- 115
	self.completed = false -- 116
	self.coverPracticed = false -- 117
	self.coverHoldT = 0 -- 118
	self.calmTriggered = false -- 119
	self.archPassed = false -- 120
	self.bottleDistracted = false -- 121
	p.enemies = {} -- 122
	p.hp = p.maxHp -- 123
	self:refreshGuide(p) -- 124
end -- 114
function TutorialDirector.prototype.enterStep(self, p, targetStep, reposition) -- 128
	if reposition == nil then -- 128
		reposition = false -- 128
	end -- 128
	if targetStep > ____exports.TUTORIAL_TOTAL_STEPS then -- 128
		self.step = ____exports.TUTORIAL_TOTAL_STEPS -- 130
		self.completed = true -- 131
		p.enemies = {} -- 132
		p:flashSet("演练完成！已掌握全部核心交互", 2.2) -- 133
		self:refreshGuide(p) -- 134
		return -- 135
	end -- 135
	local s = math.max( -- 137
		1, -- 137
		math.min(____exports.TUTORIAL_TOTAL_STEPS, targetStep) -- 137
	) -- 137
	self.step = s -- 138
	self.completed = false -- 139
	p.hp = p.maxHp -- 140
	if s == 1 then -- 140
		p:enterTutorialSoldierStep(88, 52) -- 143
		p.enemies = {} -- 144
		p.cartAxle = p.room.cart.startX -- 145
		p.cartDocked = false -- 146
		p.gripping = false -- 147
		p.escort.fear = 0 -- 148
		p.escort.state = "follow" -- 149
		p:flashSet("第 1 节 · 三道纵深与信标追踪", 1.8) -- 150
	elseif s == 2 then -- 150
		self.coverPracticed = false -- 152
		self.coverHoldT = 0 -- 153
		if reposition or p.childMode then -- 153
			p:enterTutorialSoldierStep(390, 354) -- 155
		end -- 155
		p.enemies = {} -- 157
		p:spawnTutorialEnemy(650, 0, "gunner") -- 158
		p:spawnTutorialEnemy(720, LANE_DEPTH.upper, "target") -- 159
		p:flashSet("第 2 节 · 掩体挡弹与火铳瞄射", 1.8) -- 160
	elseif s == 3 then -- 160
		self.calmTriggered = false -- 162
		if reposition or p.childMode then -- 162
			p:enterTutorialSoldierStep(770, 736) -- 164
		end -- 164
		p.enemies = {} -- 166
		p.cartAxle = p.room.cart.startX -- 167
		p.cartDocked = false -- 168
		p.gripping = false -- 169
		p.escort.fear = 0 -- 170
		p.escort.state = "follow" -- 171
		p:flashSet("第 3 节 · 推车入窝与安抚小满", 1.8) -- 172
	elseif s == 4 then -- 172
		self.archPassed = false -- 174
		self.bottleDistracted = false -- 175
		p.enemies = {} -- 176
		p.cartAxle = p.room.cart.endX -- 177
		p.cartDocked = true -- 178
		p.gripping = false -- 179
		p.escort.fear = 0 -- 180
		p.escort.state = "follow" -- 181
		p.hasBottle = false -- 182
		p.bottleFly = nil -- 183
		p.bottleLandT = 0 -- 184
		p.passed = false -- 185
		p.scavChase = false -- 186
		p.scavState = "patrol" -- 187
		p.scavSee = 0 -- 188
		p.scavX = p.room.scavenger ~= nil and p.room.scavenger.x0 or 1495 -- 189
		p:enterTutorialChildStep(1148) -- 190
		p.partner.x = 1090 -- 191
		p.partner.y = 0 -- 192
		p.partner.depth = 0 -- 193
		p:flashSet("第 4 节 · 切换小满：蹲伏穿拱与投瓶诱敌", 2) -- 194
	end -- 194
	self:refreshGuide(p) -- 196
end -- 128
function TutorialDirector.prototype.skipStep(self, p) -- 199
	if self.completed then -- 199
		return -- 200
	end -- 200
	self:enterStep(p, self.step + 1, true) -- 201
end -- 199
function TutorialDirector.prototype.resetStep(self, p) -- 204
	self.completed = false -- 205
	self:enterStep(p, self.step, true) -- 206
end -- 204
function TutorialDirector.prototype.update(self, p, dt) -- 209
	if not p.childMode and p.hp < 1 then -- 209
		p.hp = 1 -- 212
		p.player.alive = true -- 213
	end -- 213
	if self.completed then -- 213
		self:refreshGuide(p) -- 216
		return -- 217
	end -- 217
	if self.step == 1 then -- 217
		if p.player.x >= 312 and p.player.depth >= 16 then -- 217
			self:enterStep(p, 2, false) -- 223
			return -- 224
		end -- 224
	elseif self.step == 2 then -- 224
		if not self.coverPracticed then -- 224
			if p.coveredFlash > 0.1 then -- 224
				self.coverPracticed = true -- 230
				p:flashSet("挡下这一枪！现可瞄准击倒前方靶标", 1.8) -- 231
			elseif p.coverHug and p.player.x <= 480 then -- 231
				self.coverHoldT = self.coverHoldT + dt -- 233
				if self.coverHoldT >= 0.45 then -- 233
					self.coverPracticed = true -- 235
					p:flashSet("贴掩体已就位！瞄准击倒前方靶标", 1.6) -- 236
				end -- 236
			end -- 236
		end -- 236
		local alive = 0 -- 240
		local i = 0 -- 241
		do -- 241
			i = 0 -- 242
			while i < #p.enemies do -- 242
				if p.enemies[i + 1].alive then -- 242
					alive = alive + 1 -- 243
				end -- 243
				i = i + 1 -- 242
			end -- 242
		end -- 242
		if alive == 0 then -- 242
			self:enterStep(p, 3, false) -- 246
			return -- 247
		end -- 247
	elseif self.step == 3 then -- 247
		if p.cartDocked and not self.calmTriggered then -- 247
			self.calmTriggered = true -- 251
			p.gripping = false -- 252
			p.partner.x = math.max( -- 254
				820, -- 254
				math.min(920, p.player.x - 56) -- 254
			) -- 254
			p.partner.y = 0 -- 255
			p.partner.depth = 0 -- 256
			p.escort.fear = 3 -- 257
			p.escort.state = "frozen" -- 258
			p.escort.targetX = p.partner.x -- 259
			p.escort.note = "三格 · 蹲下捂耳" -- 260
			p:flashSet("板车落窝！小满受惊停步，走近按 [E] 安抚她", 2) -- 261
		elseif self.calmTriggered and p.escort.state ~= "frozen" and p.escort.state ~= "calming" then -- 261
			self:enterStep(p, 4, false) -- 263
			return -- 264
		end -- 264
	elseif self.step == 4 then -- 264
		if not self.archPassed and p.player.x >= p.room.arch.x1 - 4 then -- 264
			self.archPassed = true -- 268
			p:flashSet("钻过矮拱！去瓶架按 [E] 拾瓶", 1.6) -- 269
		end -- 269
		if not self.bottleDistracted and (p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" or p.bottleLandT > 0 and p.bottleLandSurface ~= "soft") then -- 269
			self.bottleDistracted = true -- 273
			p:flashSet("守卫已被声响引开！快穿过右侧终点门柱", 1.8) -- 274
		end -- 274
		if p.player.x >= 1656 then -- 274
			self.completed = true -- 277
			p:flashSet("初演成器！已掌握全部核心玩法", 2.4) -- 278
		end -- 278
	end -- 278
	self:refreshGuide(p) -- 282
end -- 209
function TutorialDirector.prototype.refreshGuide(self, p) -- 285
	if self.completed then -- 285
		p.tutorialGuide = { -- 287
			actorRole = "xiaoman", -- 288
			cue = "成", -- 289
			headline = "演练完成！随时可正式启程或返回标题", -- 290
			urgent = false, -- 291
			stepCurrent = ____exports.TUTORIAL_TOTAL_STEPS, -- 292
			stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 293
			completed = true, -- 294
			waypoints = {} -- 295
		} -- 295
		return -- 297
	end -- 297
	local wps = {} -- 300
	local actorRole = p.childMode and "xiaoman" or "zhoushu" -- 301
	local cue = "习" -- 302
	local headline = "" -- 303
	local urgent = false -- 304
	if self.step == 1 then -- 304
		actorRole = "zhoushu" -- 307
		cue = "纵" -- 308
		headline = p.player.x < 200 and "向右走近木栏，跟着铜针信标按 [W] 切到远道绕过障碍" or "按 [W] 走进远道绕过木栏，踩进右侧光环完成本节" -- 309
		wps[#wps + 1] = { -- 312
			id = "tut_s1_goal", -- 313
			label = "远道标点", -- 314
			category = "move", -- 315
			worldX = 340, -- 316
			worldY = 42, -- 317
			depth = LANE_DEPTH.upper, -- 318
			primary = true, -- 319
			groundRingRadius = 34, -- 320
			groundY = 0, -- 321
			depthAlignTolerance = 18, -- 322
			promptYieldRadius = 0 -- 323
		} -- 323
	elseif self.step == 2 then -- 323
		actorRole = "zhoushu" -- 326
		local targetEnemy = __TS__ArrayFind( -- 327
			p.enemies, -- 327
			function(____, e) return e.alive end -- 327
		) -- 327
		local warnEnemy = __TS__ArrayFind( -- 328
			p.enemies, -- 328
			function(____, e) return e.alive and e.warnT > 0 end -- 328
		) -- 328
		local focus = warnEnemy or targetEnemy -- 329
		if not self.coverPracticed then -- 329
			cue = warnEnemy ~= nil and "警" or "守" -- 331
			urgent = warnEnemy ~= nil -- 332
			headline = "贴石垒左侧按住 [SHIFT] 挡下演练弹，再左键瞄射清除木靶" -- 333
			wps[#wps + 1] = { -- 334
				id = "tut_s2_cover", -- 335
				label = "石垒掩体", -- 336
				category = "defend", -- 337
				worldX = 454, -- 338
				worldY = 50, -- 339
				depth = 0, -- 340
				primary = true, -- 341
				urgent = urgent, -- 342
				groundRingRadius = 30, -- 343
				groundY = 0, -- 344
				depthAlignTolerance = 22, -- 345
				promptYieldRadius = 60 -- 346
			} -- 346
			if focus ~= nil then -- 346
				wps[#wps + 1] = { -- 349
					id = "tut_s2_enemy", -- 350
					label = "演练靶标", -- 351
					category = "combat", -- 352
					worldX = focus.x, -- 353
					worldY = focus.y + focus.h + 20, -- 354
					depth = focus.depth or 0, -- 355
					primary = false, -- 356
					urgent = urgent, -- 357
					depthAlignTolerance = 0 -- 358
				} -- 358
			end -- 358
		else -- 358
			cue = "战" -- 362
			headline = "瞄准射击击倒剩余演练靶标（也可用 [SPACE] 体验翻滚）" -- 363
			if focus ~= nil then -- 363
				wps[#wps + 1] = { -- 365
					id = "tut_s2_enemy", -- 366
					label = "击倒靶标", -- 367
					category = "combat", -- 368
					worldX = focus.x, -- 369
					worldY = focus.y + focus.h + 20, -- 370
					depth = focus.depth or 0, -- 371
					primary = true, -- 372
					urgent = focus.warnT > 0, -- 373
					depthAlignTolerance = 0 -- 374
				} -- 374
			end -- 374
		end -- 374
	elseif self.step == 3 then -- 374
		actorRole = "zhoushu" -- 379
		if not p.cartDocked then -- 379
			cue = "机" -- 381
			if p.gripping then -- 381
				headline = "按住 [E]+[D] 将红布板车向右推入发光轮窝" -- 383
				wps[#wps + 1] = { -- 384
					id = "tut_s3_dock", -- 385
					label = "板车轮窝", -- 386
					category = "interact", -- 387
					worldX = p.room.cart.endX, -- 388
					worldY = 28, -- 389
					depth = 0, -- 390
					primary = true, -- 391
					groundRingRadius = 34, -- 392
					groundY = 0, -- 393
					depthAlignTolerance = 0 -- 394
				} -- 394
			else -- 394
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入右侧轮窝" -- 397
				wps[#wps + 1] = { -- 398
					id = "tut_s3_handle", -- 399
					label = "红布车左柄", -- 400
					category = "interact", -- 401
					worldX = p.cartAxle + p.room.cart.handleOffset, -- 402
					worldY = 54, -- 403
					depth = 0, -- 404
					primary = true, -- 405
					depthAlignTolerance = 22, -- 406
					promptYieldRadius = 68 -- 407
				} -- 407
			end -- 407
		else -- 407
			cue = "危" -- 411
			urgent = true -- 412
			headline = "小满受惊停步 —— 走到她身旁按 [E] 轻敲两下安抚" -- 413
			wps[#wps + 1] = { -- 414
				id = "tut_s3_calm", -- 415
				label = "安抚小满", -- 416
				category = "defend", -- 417
				worldX = p.partner.x, -- 418
				worldY = p.partner.y + p.partner.h + 24, -- 419
				depth = p.partner.depth, -- 420
				primary = true, -- 421
				urgent = true, -- 422
				groundRingRadius = 28, -- 423
				groundY = 0, -- 424
				depthAlignTolerance = 22, -- 425
				promptYieldRadius = 68 -- 426
			} -- 426
		end -- 426
	else -- 426
		actorRole = "xiaoman" -- 430
		if not self.archPassed then -- 430
			cue = "潜" -- 432
			headline = "已切控小满！按住 [CTRL] 蹲伏穿过前方低矮木拱" -- 433
			wps[#wps + 1] = { -- 434
				id = "tut_s4_arch", -- 435
				label = "蹲伏穿拱", -- 436
				category = "move", -- 437
				worldX = (p.room.arch.x0 + p.room.arch.x1) * 0.5, -- 438
				worldY = 32, -- 439
				depth = 0, -- 440
				primary = true, -- 441
				groundRingRadius = 32, -- 442
				groundY = 0, -- 443
				depthAlignTolerance = 0, -- 444
				promptYieldRadius = 64 -- 445
			} -- 445
		elseif not self.bottleDistracted then -- 445
			if p.hasBottle then -- 445
				cue = "诱" -- 449
				headline = "按住 [F] 瞄准右侧铁盆松手投瓶，借双响引开巡逻守卫" -- 450
				wps[#wps + 1] = { -- 451
					id = "tut_s4_basin", -- 452
					label = "投向铁盆", -- 453
					category = "throw", -- 454
					worldX = p.room.basinX or 1580, -- 455
					worldY = 22, -- 456
					depth = 0, -- 457
					primary = true, -- 458
					groundRingRadius = 32, -- 459
					groundY = 0, -- 460
					depthAlignTolerance = 0 -- 461
				} -- 461
			else -- 461
				cue = "潜" -- 464
				headline = "走到瓶架旁按 [E] 拾起陶瓶，准备投响诱敌" -- 465
				local ____opt_0 = p.room.bottle -- 465
				wps[#wps + 1] = { -- 466
					id = "tut_s4_bottle", -- 467
					label = "瓶架拾瓶", -- 468
					category = "interact", -- 469
					worldX = ____opt_0 and ____opt_0.x or 1350, -- 470
					worldY = 74, -- 471
					depth = 0, -- 472
					primary = true, -- 473
					depthAlignTolerance = 26, -- 474
					promptYieldRadius = 58 -- 475
				} -- 475
			end -- 475
		else -- 475
			cue = "行" -- 479
			headline = "守卫已被引开！快穿过右侧终门柱完成全部演练" -- 480
			wps[#wps + 1] = { -- 481
				id = "tut_s4_exit", -- 482
				label = "演练终点", -- 483
				category = "move", -- 484
				worldX = 1680, -- 485
				worldY = 84, -- 486
				depth = 0, -- 487
				primary = true, -- 488
				groundRingRadius = 36, -- 489
				groundY = 0, -- 490
				depthAlignTolerance = 0 -- 491
			} -- 491
		end -- 491
	end -- 491
	p.tutorialGuide = { -- 496
		actorRole = actorRole, -- 497
		cue = cue, -- 498
		headline = headline, -- 499
		urgent = urgent, -- 500
		stepCurrent = self.step, -- 501
		stepTotal = ____exports.TUTORIAL_TOTAL_STEPS, -- 502
		completed = false, -- 503
		waypoints = wps -- 504
	} -- 504
end -- 285
return ____exports -- 285