-- [ts]: play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 1
local ____Dora = require("Dora") -- 12
local Rect = ____Dora.Rect -- 12
local ____rooms = require("Script.watch.rooms") -- 13
local ESCORT_VARIANTS = ____rooms.ESCORT_VARIANTS -- 14
local withOrigin = ____rooms.withOrigin -- 15
local ____run = require("Script.watch.run") -- 17
local ALL_TALENTS = ____run.ALL_TALENTS -- 18
local createRun = ____run.createRun -- 18
local createStoryTalents = ____run.createStoryTalents -- 18
local draftTalentOffers = ____run.draftTalentOffers -- 18
local mmss = ____run.mmss -- 19
local pickEscortVariant = ____run.pickEscortVariant -- 19
local talentNames = ____run.talentNames -- 19
local ____clock = require("Script.watch.clock") -- 22
local STEP = ____clock.STEP -- 22
local ____escort = require("Script.watch.escort") -- 23
local CALM_REACH = ____escort.CALM_REACH -- 23
local Escort = ____escort.Escort -- 23
local FEAR_MAX = ____escort.FEAR_MAX -- 23
local safeAnchorX = ____escort.safeAnchorX -- 23
local ____depth = require("Script.watch.depth") -- 24
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 24
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 24
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 24
local inReachDepth = ____depth.inReachDepth -- 24
local overlapsDepth = ____depth.overlapsDepth -- 24
local ____reload = require("Script.watch.reload") -- 25
local RELOAD_ANSWER_PER_WORLD = ____reload.RELOAD_ANSWER_PER_WORLD -- 26
local RELOAD_ANSWER_TICKS = ____reload.RELOAD_ANSWER_TICKS -- 26
local RELOAD_START = ____reload.RELOAD_START -- 26
local RELOAD_TARGET = ____reload.RELOAD_TARGET -- 26
local reloadAdjacent = ____reload.reloadAdjacent -- 27
local reloadEffectName = ____reload.reloadEffectName -- 27
local reloadEffectOf = ____reload.reloadEffectOf -- 27
local reloadPathValid = ____reload.reloadPathValid -- 27
local ____craft = require("Script.watch.craft") -- 29
local ARTIFACT_WEAPON_ID = ____craft.ARTIFACT_WEAPON_ID -- 30
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 30
local findRecipe = ____craft.findRecipe -- 30
local missingMaterials = ____craft.missingMaterials -- 30
local payMaterials = ____craft.payMaterials -- 30
local weaponEffectOf = ____craft.weaponEffectOf -- 30
local weaponNameOf = ____craft.weaponNameOf -- 30
function makeActor(room, index) -- 6001
	local sp = room.spawns -- 6002
	if index < 0 or index >= #sp then -- 6002
		return { -- 6004
			x = 0, -- 6004
			y = 0, -- 6004
			depth = 0, -- 6004
			depthSpeed = 0, -- 6004
			vx = 0, -- 6004
			vy = 0, -- 6004
			w = CHILD_W, -- 6004
			h = CHILD_H, -- 6004
			onGround = true, -- 6004
			facing = 1, -- 6004
			crouch = false, -- 6004
			rollT = 0, -- 6004
			covered = false, -- 6004
			alive = false -- 6004
		} -- 6004
	end -- 6004
	local s = sp[index + 1] -- 6006
	local child = s.h < SOLDIER_H -- 6007
	local ground = room.depth -- 6008
	local depth = ground == nil and 0 or math.max( -- 6009
		ground.min, -- 6009
		math.min(ground.max, s.depth or 0) -- 6009
	) -- 6009
	return { -- 6010
		x = s.x, -- 6011
		y = s.y, -- 6011
		depth = depth, -- 6011
		depthSpeed = 0, -- 6011
		vx = 0, -- 6011
		vy = 0, -- 6011
		w = child and CHILD_W or SOLDIER_W, -- 6012
		h = child and CHILD_H or SOLDIER_H, -- 6013
		onGround = true, -- 6014
		facing = 1, -- 6014
		crouch = false, -- 6014
		rollT = 0, -- 6014
		covered = false, -- 6014
		alive = true -- 6014
	} -- 6014
end -- 6014
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6019
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6020
end -- 6019
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6027
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6028
end -- 6027
function rayInterval(origin, direction, min, max) -- 6035
	if direction == 0 then -- 6035
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6037
	end -- 6037
	local a = (min - origin) / direction -- 6039
	local b = (max - origin) / direction -- 6040
	return { -- 6041
		min = math.min(a, b), -- 6041
		max = math.max(a, b) -- 6041
	} -- 6041
end -- 6041
function hitBox(ray, box) -- 6045
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6046
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6047
	local enter = math.max(0, x.min, y.min) -- 6048
	local leave = math.min(99999, x.max, y.max) -- 6049
	if box.depth ~= nil then -- 6049
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6051
		enter = math.max(enter, depth.min) -- 6052
		leave = math.min(leave, depth.max) -- 6053
	end -- 6053
	return leave >= enter and enter or -1 -- 6055
end -- 6055
____exports.STEP = STEP -- 35
____exports.GRAVITY = 1000 -- 36
____exports.GATE_COUNT_END = 1440 -- 37
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 39
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 41
____exports.TOWER_CONFIRM_TICKS = 480 -- 42
local TOWER_REGISTER_TICKS = 180 -- 43
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 45
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 47
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 51
--- P02 门槛内墙上人影截断与瓷碗滚撞门槛（硬核漫画逐帧舒展节奏）：4.5 秒 = 270 拍。
____exports.PROLOGUE_SHADOW_TICKS = 270 -- 53
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 55
--- 入柜后红晕收尽、门缝三阶合拢与柜外脚步渐远：1.8 秒 = 108 拍。
____exports.PROLOGUE_HIDE_TICKS = 108 -- 57
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 59
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 61
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 63
function ____exports.gateCountAtTick(tick) -- 65
	if tick >= ____exports.GATE_COUNT_END then -- 65
		return 20 -- 66
	end -- 66
	if tick >= 1260 then -- 66
		return 19 -- 67
	end -- 67
	if tick >= 1080 then -- 67
		return 18 -- 68
	end -- 68
	if tick >= 480 then -- 68
		return 11 + math.floor((tick - 480) * 7 / 600) -- 69
	end -- 69
	return 1 + math.floor(math.max(0, tick) / 48) -- 70
end -- 65
--- 投瓶的固定飞行时长（秒）：触地拍 = 松手拍 + 37 拍。
local BOTTLE_FLY_TIME = 0.62 -- 73
CHILD_W = 28 -- 148
CHILD_H = 56 -- 149
local CHILD_CROUCH_H = 34 -- 150
local CHILD_SPEED = 160 -- 151
local CHILD_SLOW = 80 -- 152
local CHILD_JUMP = 320 -- 153
SOLDIER_W = 30 -- 156
SOLDIER_H = 88 -- 157
local SOLDIER_SPEED = 264 -- 158
local ROLL_TIME = 0.35 -- 159
local ROLL_SPEED = 280 -- 160
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 162
local LEDGE_RISE = 60 -- 163
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 166
____exports.LOGIC_H = 180 -- 167
____exports.UNITS_PER_PX = 2 -- 168
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 170
local CAM_FOLLOW = 9 -- 171
local CAM_LOOK_UP = 46 -- 172
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 175
--- 握把触发半径。
____exports.CART_REACH = 70 -- 177
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local WARN_TICKS = 36 -- 180
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 182
local CONSUMABLE_CAP = 1 -- 183
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 185
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 187
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 189
local FIRE_COOLDOWN = 150 -- 190
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 192
local ENEMY_RANGE = 760 -- 193
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 195
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 197
local DEPTH_SPEED_RATIO = 0.55 -- 198
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 199
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 286
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 287
	if zoom < 1 then -- 287
		zoom = 1 -- 289
	end -- 289
	return { -- 291
		zoom = zoom, -- 292
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 293
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 294
	} -- 294
end -- 286
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 317
	if key == "prologue" then -- 317
		return "prologue-wait" -- 321
	end -- 321
	if key == "street" then -- 321
		return "street-run" -- 324
	end -- 324
	if key == "gate" then -- 324
		return "gate-idle" -- 327
	end -- 327
	if key == "gatepath" then -- 327
		return "gatepath-start" -- 330
	end -- 330
	if key == "forest" then -- 330
		return "forest-run" -- 333
	end -- 333
	if key == "tower" then -- 333
		return "tower-wait" -- 336
	end -- 336
	if key == "museum" then -- 336
		return "museum-cabinet" -- 339
	end -- 339
	return "run" -- 341
end -- 317
____exports.Play = __TS__Class() -- 344
local Play = ____exports.Play -- 344
Play.name = "Play" -- 344
function Play.prototype.____constructor(self, room, resume, run) -- 660
	self.enemies = {} -- 349
	self.boxes = {} -- 350
	self.floors = {} -- 351
	self.checkpoint = -1 -- 353
	self.flash = "" -- 355
	self.flashT = 0 -- 356
	self.traceT = 0 -- 359
	self.focusCart = false -- 361
	self.knocks = 0 -- 363
	self.knockT = 0 -- 364
	self.cartAxle = 0 -- 368
	self.cartDocked = false -- 370
	self.gripping = false -- 372
	self.gateOpen = false -- 374
	self.calmConsumed = false -- 376
	self.craftT = 0 -- 378
	self.nextDangerId = 1 -- 380
	self.wantRoom = "" -- 382
	self.carryCartAxle = -1 -- 384
	self.carryCartDocked = false -- 385
	self.checkpointCartAxle = -1 -- 387
	self.hasBottle = false -- 391
	self.bottleLandX = -1 -- 395
	self.bottleTargetX = -1 -- 396
	self.bottleTargetY = 0 -- 397
	self.bottleLandT = 0 -- 398
	self.aimHold = 0 -- 400
	self.bottleAimCancelLatch = false -- 402
	self.redCartMemoryT = 0 -- 404
	self.footHintT = 0 -- 406
	self.ditchHinted = false -- 408
	self.forestPath = "" -- 410
	self.waterSeen = false -- 412
	self.scavStallBonus = 0 -- 414
	self.intentGateReunionHold = false -- 416
	self.pendingMuseumIntentTarget = "" -- 418
	self.scavX = 0 -- 420
	self.scavDir = 1 -- 421
	self.scavState = "patrol" -- 422
	self.scavT = 0 -- 423
	self.scavTargetX = 0 -- 424
	self.passed = false -- 426
	self.childMode = false -- 430
	self.phase = "" -- 432
	self.phaseTick = 0 -- 434
	self.gateTick = 0 -- 436
	self.countTick = 0 -- 438
	self.countArmed = false -- 440
	self.countPrevMove = 0 -- 442
	self.caughtT = 0 -- 444
	self.hp = 3 -- 446
	self.maxHp = 3 -- 447
	self.invulnT = 0 -- 453
	self.partnerStuck = 0 -- 455
	self.partnerLaneIdx = 0 -- 457
	self.partnerLaneHold = 0 -- 458
	self.coveredFlash = 0 -- 460
	self.coverHug = false -- 462
	self.coverNear = false -- 464
	self.coverEntity = "" -- 466
	self.coverBlocking = false -- 468
	self.gateNeedConfirm = false -- 470
	self.gateRestartArmed = true -- 472
	self.bottleAimX = -1 -- 474
	self.bottleAimY = 0 -- 475
	self.bottleSurfaceY = -1 -- 477
	self.bottleLandY = 0 -- 479
	self.events = {} -- 481
	self.eventSeq = 0 -- 483
	self.dogX = 0 -- 485
	self.dogDir = 1 -- 486
	self.dogState = "patrol" -- 487
	self.dogT = 0 -- 488
	self.dogTargetX = 0 -- 489
	self.scavSee = 0 -- 491
	self.scavChase = false -- 492
	self.gateSpawned = 0 -- 494
	self.gateFailCount = 0 -- 496
	self.isCampaign = false -- 500
	self.archiveDirty = false -- 508
	self.sessionDirty = false -- 510
	self.restartStory = false -- 512
	self.wellOpen = false -- 514
	self.wellX = 430 -- 516
	self.wellTaken = false -- 518
	self.museumReturn = false -- 520
	self.endingLines = {"", ""} -- 522
	self.towerDoorOpen = false -- 524
	self.towerHanded = false -- 525
	self.deskHold = 0 -- 526
	self.towerEndMustRelease = false -- 528
	self.equippedWeapon = "standard_gun" -- 541
	self.craftBench = { -- 543
		active = false, -- 544
		firstCraftDone = false, -- 545
		justCraftedTimer = 0, -- 546
		inventory = {}, -- 547
		recipes = {}, -- 548
		equippedWeapon = "standard_gun" -- 549
	} -- 549
	self.handledCraftRequests = {} -- 552
	self.benchReach = 48 -- 554
	self.pickups = {} -- 558
	self.reloadT = 0 -- 560
	self.objectiveDone = false -- 564
	self.hint = "" -- 566
	self.roomStartTick = 0 -- 568
	self.cartHitT = 0 -- 570
	self.cartExposed = false -- 571
	self.storyRoute = "" -- 575
	self.storySettled = false -- 577
	self.hpAtGate = -1 -- 579
	self.maxHpAtGate = -1 -- 580
	self.handTicks = 0 -- 582
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 584
	self.handArmed = false -- 586
	self.handDone = false -- 588
	self.lineSaid = false -- 589
	self.tied = false -- 591
	self.pathDone = false -- 593
	self.carryOn = false -- 595
	self.escortDone = false -- 597
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 601
	self.escapeRemaining = 0 -- 603
	self.escapeRetryCount = 0 -- 605
	self.introTick = 0 -- 607
	self.reloadOpen = false -- 611
	self.reloadAnswerTicks = 0 -- 613
	self.reloadWorldTicks = 0 -- 615
	self.reloadPath = {RELOAD_START} -- 617
	self.reloadPendingEffect = "" -- 619
	self.reloadTryCount = 0 -- 621
	self.talentModalActive = false -- 624
	self.useEscortDeathSummary = false -- 625
	self.escortFailed = false -- 626
	self.escortFailedTicks = 0 -- 627
	self.escortSummary = nil -- 628
	self.fieldWedgeSeq = 0 -- 636
	self.coyoteT = 0 -- 639
	self.jumpBufT = 0 -- 640
	self.playerJumped = false -- 641
	self.jumpCutActive = false -- 642
	self.paused = false -- 644
	self.ticks = 0 -- 646
	self.view = {zoom = 1, ox = 0, oy = 0} -- 648
	self.ox = 0 -- 650
	self.aimX = 0 -- 652
	self.aimY = 0 -- 653
	self.viewW = 0 -- 655
	self.viewH = 0 -- 656
	self.ox = room.originX -- 662
	self.room = withOrigin(room) -- 663
	local wr = self.room -- 664
	self.run = run or createRun() -- 665
	self.inventory = self.run.inventory -- 666
	self.archive = self.run.archive -- 667
	local story = self.run.story -- 668
	local savedEq = story.equippedWeapon -- 669
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 669
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 671
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 671
		self.equippedWeapon = savedEq -- 673
	else -- 673
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 675
	end -- 675
	self.isCampaign = wr.campaign ~= nil -- 677
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 678
	self:buildWorld() -- 679
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 682
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 684
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 685
	local soloRoom = wr.key == "museum" -- 687
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 688
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 689
	self.player = makeActor(wr, playerIdx) -- 690
	self.partner = makeActor(wr, partnerIdx) -- 691
	self.phase = phaseOf(wr.key) -- 692
	if soloRoom then -- 692
		local mp = self.archive.museumPhase -- 695
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 696
	end -- 696
	if wr.story ~= nil then -- 696
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 702
	end -- 702
	self.cam.x = self.player.x -- 704
	self.cam.y = self.player.y + CAM_LOOK_UP -- 705
	self.cartAxle = wr.cart.startX -- 706
	self.escort = __TS__New( -- 707
		Escort, -- 707
		safeAnchorX(wr.marks) -- 707
	) -- 707
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 708
	if self.isCampaign then -- 708
		self:setupCampaign() -- 710
	else -- 710
		self:buildEnemies() -- 712
	end -- 712
	if resume ~= nil and resume.checkpoint > 0 then -- 712
		self.checkpoint = resume.checkpoint -- 716
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 716
			self.cartAxle = self.room.cart.endX -- 718
			self.cartDocked = true -- 719
			self.player.x = self.ox + 380 -- 722
			self.player.y = 0 -- 723
			self.player.vy = 0 -- 724
			self.player.onGround = true -- 725
			self.cam.x = self.player.x -- 726
			self.cam.y = self.player.y + CAM_LOOK_UP -- 727
		end -- 727
	end -- 727
	self:restoreStory() -- 730
end -- 660
function Play.prototype.towerEndReady(self) -- 531
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 532
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 533
end -- 531
function Play.prototype.recipeViews(self) -- 743
	local out = {} -- 744
	local i = 0 -- 745
	do -- 745
		i = 0 -- 746
		while i < #CRAFT_RECIPES do -- 746
			local r = CRAFT_RECIPES[i + 1] -- 747
			local cost = {} -- 748
			if r.cost.wood ~= nil then -- 748
				cost.wood = r.cost.wood -- 750
			end -- 750
			if r.cost.bell ~= nil then -- 750
				cost.bell = r.cost.bell -- 753
			end -- 753
			out[#out + 1] = { -- 755
				id = r.id, -- 756
				name = r.name, -- 757
				desc = r.desc, -- 758
				enhancedEffect = r.enhancedEffect, -- 759
				cost = cost, -- 760
				crafted = self.run.story.craftedWeapon == r.id -- 761
			} -- 761
			i = i + 1 -- 746
		end -- 746
	end -- 746
	if self.archive.artifactOwned then -- 746
		out[#out + 1] = { -- 766
			id = ARTIFACT_WEAPON_ID, -- 767
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 768
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 769
			enhancedEffect = "light", -- 770
			cost = {}, -- 771
			crafted = true -- 772
		} -- 772
	end -- 772
	return out -- 775
end -- 743
function Play.prototype.syncCraftBench(self) -- 779
	local view = self.craftBench -- 780
	local inv = self.run.inventory -- 781
	view.inventory = { -- 782
		wood = inv.wood, -- 782
		bell = inv.bell, -- 782
		scrap = inv.scrap, -- 782
		wedge = inv.wedge, -- 782
		ammo = inv.ammo -- 782
	} -- 782
	view.recipes = self:recipeViews() -- 783
	view.equippedWeapon = self.equippedWeapon -- 784
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 785
	if view.justCraftedTimer > 0 then -- 785
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 787
	end -- 787
end -- 779
function Play.prototype.openCraftBench(self) -- 792
	if self.room.key ~= "escort3" or self.craftBench.active then -- 792
		return -- 794
	end -- 794
	self.craftBench.active = true -- 796
	self.carryOn = false -- 797
	self.run.story.carry = false -- 798
	self.player.vx = 0 -- 799
	self.player.vy = 0 -- 800
	self.craftBench.justCraftedTimer = 0 -- 801
	self:syncCraftBench() -- 802
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 803
	self:log("开工台") -- 804
	self:emit( -- 805
		"benchOpen", -- 805
		{ -- 805
			recipes = __TS__ArrayMap( -- 806
				self.craftBench.recipes, -- 806
				function(____, r) return r.id end -- 806
			), -- 806
			inventory = self.craftBench.inventory, -- 807
			carry = self.carryOn -- 808
		} -- 808
	) -- 808
end -- 792
function Play.prototype.closeCraftBench(self) -- 813
	if not self.craftBench.active then -- 813
		return -- 815
	end -- 815
	self.craftBench.active = false -- 817
	self.craftBench.justCraftedTimer = 0 -- 818
	self.carryOn = true -- 819
	self.run.story.carry = true -- 820
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 821
	self:log("离站背起") -- 822
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 823
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 823
		self:triggerDeferredEscort3Draft() -- 825
	end -- 825
end -- 813
function Play.prototype.triggerDeferredEscort3Draft(self) -- 830
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 830
		return false -- 832
	end -- 832
	if self.run.story.talents == nil then -- 832
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 835
	end -- 835
	local st = self.run.story.talents -- 837
	if not st.deferred and st.room == "escort3" then -- 837
		return false -- 839
	end -- 839
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 841
	if self.useEscortDeathSummary and #st.offers > 0 then -- 841
		self.talentModalActive = true -- 843
	end -- 843
	self.sessionDirty = true -- 845
	return #st.offers > 0 -- 846
end -- 830
function Play.prototype.openTalentDraft(self) -- 850
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 850
		self.talentModalActive = true -- 852
	end -- 852
end -- 850
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 860
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 860
		return false -- 862
	end -- 862
	local recipe = findRecipe(recipeId) -- 864
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 864
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 866
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 867
		return false -- 868
	end -- 868
	local missing = missingMaterials(self.run.inventory, recipe) -- 870
	if #missing > 0 then -- 870
		self:flashSet( -- 872
			"缺料 · " .. table.concat(missing, " / "), -- 872
			1.6 -- 872
		) -- 872
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 873
		return false -- 874
	end -- 874
	payMaterials(self.run.inventory, recipe) -- 876
	self.handledCraftRequests[requestId] = true -- 877
	self.run.story.craftedWeapon = recipe.id -- 878
	self.run.story.equippedWeapon = recipe.id -- 879
	self.equippedWeapon = recipe.id -- 880
	self.sessionDirty = true -- 881
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 882
	self.craftBench.firstCraftDone = true -- 883
	self:syncCraftBench() -- 884
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 885
	self:log("改制 " .. recipe.id) -- 886
	self:emit("benchCraft", { -- 887
		recipeId = recipe.id, -- 888
		weapon = recipe.id, -- 889
		effect = recipe.enhancedEffect, -- 890
		wood = self.run.inventory.wood, -- 891
		bell = self.run.inventory.bell -- 892
	}) -- 892
	return true -- 894
end -- 860
function Play.prototype.equipWeapon(self, weaponId) -- 898
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 899
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 899
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 901
		return false -- 902
	end -- 902
	self.equippedWeapon = weaponId -- 904
	self.run.story.equippedWeapon = weaponId -- 905
	self.sessionDirty = true -- 906
	self:syncCraftBench() -- 907
	self:flashSet( -- 908
		"已装备 " .. weaponNameOf(weaponId), -- 908
		1 -- 908
	) -- 908
	self:emit("benchEquip", {weapon = weaponId}) -- 909
	return true -- 910
end -- 898
function Play.prototype.toggleArtifactWeapon(self) -- 914
	if not self.archive.artifactOwned or self.childMode then -- 914
		return false -- 916
	end -- 916
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 916
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 919
		return self:equipWeapon(fallback) -- 920
	end -- 920
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 922
end -- 914
function Play.prototype.exportSession(self) -- 926
	self:syncStory() -- 927
	local story = self.run.story -- 928
	local inv = self.run.inventory -- 929
	local taken = {} -- 930
	for k in pairs(self.run.taken) do -- 931
		if self.run.taken[k] == true then -- 931
			taken[#taken + 1] = k -- 933
		end -- 933
	end -- 933
	local segments = {} -- 936
	for k in pairs(story.segments) do -- 937
		if story.segments[k] == true then -- 937
			segments[#segments + 1] = k -- 939
		end -- 939
	end -- 939
	local props = {} -- 942
	for k in pairs(self.run.props) do -- 943
		local st = self.run.props[k] -- 944
		if st ~= nil then -- 944
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 946
		end -- 946
	end -- 946
	local talentRanks = {} -- 955
	if story.talents ~= nil then -- 955
		local ti = 0 -- 957
		do -- 957
			ti = 0 -- 958
			while ti < #ALL_TALENTS do -- 958
				local tid = ALL_TALENTS[ti + 1] -- 959
				local rk = story.talents.ranks[tid] or 0 -- 960
				if rk > 0 then -- 960
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 962
				end -- 962
				ti = ti + 1 -- 958
			end -- 958
		end -- 958
	end -- 958
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 968
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 969
	local ____self_run_seed_6 = self.run.seed -- 970
	local ____story_route_7 = story.route -- 971
	local ____story_hp_8 = story.hp -- 972
	local ____story_maxHp_9 = story.maxHp -- 973
	local ____story_hpAtGate_10 = story.hpAtGate -- 974
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 975
	local ____story_settled_12 = story.settled -- 976
	local ____self_phase_13 = self.phase -- 977
	local ____story_countTick_14 = story.countTick -- 978
	local ____story_phaseTick_15 = story.phaseTick -- 979
	local ____story_handTicks_16 = story.handTicks -- 980
	local ____story_handDone_17 = story.handDone -- 981
	local ____story_lineSaid_18 = story.lineSaid -- 982
	local ____story_tied_19 = story.tied -- 983
	local ____story_carry_20 = story.carry -- 984
	local ____story_escortDone_21 = story.escortDone -- 985
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 986
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 987
	local ____inv_wood_24 = inv.wood -- 988
	local ____inv_bell_25 = inv.bell -- 989
	local ____inv_scrap_26 = inv.scrap -- 990
	local ____inv_wedge_27 = inv.wedge -- 991
	local ____inv_ammo_28 = inv.ammo -- 992
	local ____inv_shield_29 = inv.shield -- 993
	local ____inv_pass_30 = inv.pass -- 994
	local ____inv_quickbelt_31 = inv.quickbelt -- 995
	local ____taken_32 = taken -- 996
	local ____segments_33 = segments -- 997
	local ____self_cartAxle_34 = self.cartAxle -- 998
	local ____self_cartDocked_35 = self.cartDocked -- 999
	local ____self_run_route_36 = self.run.route -- 1000
	local ____self_run_joined_37 = self.run.joined -- 1001
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1002
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1003
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1004
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1005
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1006
	local ____talentRanks_43 = talentRanks -- 1007
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1008
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1009
	local ____temp_0 -- 1010
	if story.talents ~= nil then -- 1010
		____temp_0 = story.talents.deferred -- 1010
	else -- 1010
		____temp_0 = false -- 1010
	end -- 1010
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1011
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1012
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1013
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1014
	local ____props_50 = props -- 1015
	local ____table_escortFailed_1 -- 1016
	if self.escortFailed then -- 1016
		____table_escortFailed_1 = nil -- 1016
	else -- 1016
		____table_escortFailed_1 = self.player.x -- 1016
	end -- 1016
	local ____table_escortFailed_2 -- 1017
	if self.escortFailed then -- 1017
		____table_escortFailed_2 = nil -- 1017
	else -- 1017
		____table_escortFailed_2 = self.player.y -- 1017
	end -- 1017
	local ____table_escortFailed_3 -- 1018
	if self.escortFailed then -- 1018
		____table_escortFailed_3 = nil -- 1018
	else -- 1018
		____table_escortFailed_3 = self.player.depth -- 1018
	end -- 1018
	return { -- 966
		roomKey = ____temp_4, -- 968
		checkpoint = ____temp_5, -- 969
		seed = ____self_run_seed_6, -- 970
		route = ____story_route_7, -- 971
		hp = ____story_hp_8, -- 972
		maxHp = ____story_maxHp_9, -- 973
		hpAtGate = ____story_hpAtGate_10, -- 974
		maxHpAtGate = ____story_maxHpAtGate_11, -- 975
		settled = ____story_settled_12, -- 976
		phase = ____self_phase_13, -- 977
		countTick = ____story_countTick_14, -- 978
		phaseTick = ____story_phaseTick_15, -- 979
		handTicks = ____story_handTicks_16, -- 980
		handDone = ____story_handDone_17, -- 981
		lineSaid = ____story_lineSaid_18, -- 982
		tied = ____story_tied_19, -- 983
		carry = ____story_carry_20, -- 984
		escortDone = ____story_escortDone_21, -- 985
		craftedWeapon = ____story_craftedWeapon_22, -- 986
		equippedWeapon = ____self_equippedWeapon_23, -- 987
		wood = ____inv_wood_24, -- 988
		bell = ____inv_bell_25, -- 989
		scrap = ____inv_scrap_26, -- 990
		wedge = ____inv_wedge_27, -- 991
		ammo = ____inv_ammo_28, -- 992
		shield = ____inv_shield_29, -- 993
		pass = ____inv_pass_30, -- 994
		quickbelt = ____inv_quickbelt_31, -- 995
		taken = ____taken_32, -- 996
		segments = ____segments_33, -- 997
		cartAxle = ____self_cartAxle_34, -- 998
		cartDocked = ____self_cartDocked_35, -- 999
		campaignRoute = ____self_run_route_36, -- 1000
		joined = ____self_run_joined_37, -- 1001
		c1Latch = ____self_run_c1Latch_38, -- 1002
		c2Latch = ____self_run_c2Latch_39, -- 1003
		talentSeed = ____temp_40, -- 1004
		talentRoom = ____temp_41, -- 1005
		talentOffers = ____temp_42, -- 1006
		talentRanks = ____talentRanks_43, -- 1007
		escortAttempt = ____temp_44, -- 1008
		escortVariant = ____temp_45, -- 1009
		talentDeferred = ____temp_0, -- 1010
		talentVitality = ____temp_46, -- 1011
		talentReload = ____temp_47, -- 1012
		talentGuard = ____temp_48, -- 1013
		talentCraft = ____temp_49, -- 1014
		props = ____props_50, -- 1015
		playerX = ____table_escortFailed_1, -- 1016
		playerY = ____table_escortFailed_2, -- 1017
		playerDepth = ____table_escortFailed_3, -- 1018
		gateTick = self.gateTick, -- 1019
		hasBottle = self.hasBottle, -- 1020
		villagePassed = self.passed -- 1021
	} -- 1021
end -- 926
function Play.prototype.submitFeIntent(self, intent) -- 1029
	local kind = intent == nil and "" or intent.kind -- 1030
	if kind == "gateReunionHold" then -- 1030
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1030
			return false -- 1033
		end -- 1033
		local holding = intent.holding == true -- 1035
		self.intentGateReunionHold = holding -- 1036
		if not holding and self.phase == "gate-wait" then -- 1036
			if self.handTicks > 0 then -- 1036
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1039
			end -- 1039
			self.handTicks = 0 -- 1041
			self.handArmed = true -- 1042
		end -- 1042
		return true -- 1044
	end -- 1044
	if kind == "reloadOpen" then -- 1044
		local camp = self.room.campaign -- 1047
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1047
			return false -- 1049
		end -- 1049
		self:beginReload() -- 1051
		return self.reloadOpen -- 1052
	end -- 1052
	if kind == "reloadPathPreview" then -- 1052
		local path = intent.path -- 1055
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1056
	end -- 1056
	if kind == "reloadTapNode" then -- 1056
		local node = intent.node -- 1059
		if type(node) == "number" then -- 1059
			self:reloadTapNode(node) -- 1061
			return true -- 1062
		end -- 1062
		return false -- 1064
	end -- 1064
	if kind == "reloadPathCommit" then -- 1064
		local path = intent.path -- 1067
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1067
			local list = path -- 1069
			local i = 0 -- 1070
			do -- 1070
				i = 0 -- 1071
				while i < #list do -- 1071
					do -- 1071
						if i == 0 and list[i + 1] == RELOAD_START then -- 1071
							goto __continue85 -- 1073
						end -- 1073
						self:reloadTapNode(list[i + 1]) -- 1075
					end -- 1075
					::__continue85:: -- 1075
					i = i + 1 -- 1071
				end -- 1071
			end -- 1071
			return true -- 1077
		end -- 1077
		return false -- 1079
	end -- 1079
	if kind == "reloadCancel" then -- 1079
		self:closeReloadPuzzle() -- 1082
		return true -- 1083
	end -- 1083
	if kind == "craftSubmit" then -- 1083
		local recipeId = intent.recipeId -- 1086
		local requestId = intent.requestId -- 1087
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1087
			return self:craftAtBench(recipeId, requestId) -- 1089
		end -- 1089
		return false -- 1091
	end -- 1091
	if kind == "craftEquip" then -- 1091
		local weaponId = intent.weaponId -- 1094
		if type(weaponId) == "string" then -- 1094
			return self:equipWeapon(weaponId) -- 1096
		end -- 1096
		return false -- 1098
	end -- 1098
	if kind == "craftClose" then -- 1098
		self:closeCraftBench() -- 1101
		return true -- 1102
	end -- 1102
	if kind == "chooseTalent" then -- 1102
		local slot = intent.slot -- 1105
		if type(slot) == "number" then -- 1105
			return self:chooseTalent(slot) -- 1107
		end -- 1107
		return false -- 1109
	end -- 1109
	if kind == "wellPick" then -- 1109
		return self:pickWell() -- 1112
	end -- 1112
	if kind == "museumInteract" then -- 1112
		local target = type(intent.target) == "string" and intent.target or "" -- 1115
		if target == "well_pickup" or target == "well" then -- 1115
			return self:pickWell() -- 1117
		end -- 1117
		if self.room.key ~= "museum" then -- 1117
			return false -- 1120
		end -- 1120
		return self:triggerMuseumIntent(target) -- 1122
	end -- 1122
	return false -- 1124
end -- 1029
function Play.prototype.triggerMuseumIntent(self, target) -- 1128
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1129
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1132
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1133
	if self.phase == "museum-cabinet" then -- 1133
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1133
			self.pendingMuseumIntentTarget = "cabinet" -- 1136
			return true -- 1137
		end -- 1137
	end -- 1137
	if self.phase == "museum-hall" then -- 1137
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1137
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1142
			return true -- 1143
		end -- 1143
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1143
			self.pendingMuseumIntentTarget = "hall" -- 1146
			return true -- 1147
		end -- 1147
	end -- 1147
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1147
		self.pendingMuseumIntentTarget = "lamp" -- 1153
		return true -- 1154
	end -- 1154
	if self.phase == "museum-return" then -- 1154
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1154
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1159
			return true -- 1160
		end -- 1160
	end -- 1160
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1160
		self.pendingMuseumIntentTarget = "done" -- 1164
		return true -- 1165
	end -- 1165
	return false -- 1167
end -- 1128
function Play.prototype.captureCheckpoint(self, id) -- 1171
	local inv = self.run.inventory -- 1172
	self.checkpointSnap = { -- 1173
		id = id, -- 1174
		wood = inv.wood, -- 1175
		bell = inv.bell, -- 1176
		scrap = inv.scrap, -- 1177
		wedge = inv.wedge, -- 1178
		ammo = inv.ammo, -- 1179
		shield = inv.shield, -- 1180
		pass = inv.pass, -- 1181
		quickbelt = inv.quickbelt, -- 1182
		crafted = self.run.story.craftedWeapon, -- 1183
		equipped = self.equippedWeapon, -- 1184
		carry = self.carryOn -- 1185
	} -- 1185
	self.run.story.cp = self.checkpointSnap -- 1187
end -- 1171
function Play.prototype.applyCheckpointSnap(self, id) -- 1191
	local snap = self.run.story.cp -- 1192
	if snap == nil or snap.id ~= id then -- 1192
		return false -- 1194
	end -- 1194
	self.checkpointSnap = snap -- 1196
	local inv = self.run.inventory -- 1197
	inv.wood = snap.wood -- 1198
	inv.bell = snap.bell -- 1199
	inv.scrap = snap.scrap -- 1200
	inv.wedge = snap.wedge -- 1201
	inv.ammo = snap.ammo -- 1202
	inv.shield = snap.shield -- 1203
	inv.pass = snap.pass -- 1204
	inv.quickbelt = snap.quickbelt -- 1205
	self.run.story.craftedWeapon = snap.crafted -- 1206
	self.equippedWeapon = snap.equipped -- 1207
	self.run.story.equippedWeapon = snap.equipped -- 1208
	self.carryOn = snap.carry -- 1209
	self.run.story.carry = snap.carry -- 1210
	self.craftBench.active = false -- 1211
	self:syncCraftBench() -- 1212
	return true -- 1213
end -- 1191
function Play.prototype.restoreStory(self) -- 1216
	local story = self.run.story -- 1217
	if story == nil then -- 1217
		return -- 1219
	end -- 1219
	if story.maxHp > 0 then -- 1219
		self.maxHp = story.maxHp -- 1222
		self.hp = math.max( -- 1223
			1, -- 1223
			math.min(story.hp, story.maxHp) -- 1223
		) -- 1223
	end -- 1223
	self.storyRoute = story.route -- 1225
	self.storySettled = story.settled -- 1226
	self.hpAtGate = story.hpAtGate -- 1227
	self.maxHpAtGate = story.maxHpAtGate -- 1228
	self.handDone = story.handDone -- 1229
	self.lineSaid = story.lineSaid -- 1230
	self.tied = story.handDone -- 1231
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1232
	self.museumReturn = story.museumReturn -- 1233
	story.museumReturn = false -- 1234
	self.escortDone = story.escortDone -- 1235
	self:syncCraftBench() -- 1236
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1236
		self.cartAxle = self.room.cart.endX -- 1238
		self.cartDocked = true -- 1239
	end -- 1239
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1241
	self.waterSeen = story.segments.water_lantern == true -- 1243
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1243
		self:applyCheckpointSnap(self.checkpoint) -- 1246
	end -- 1246
	if self.room.key == "tower" and story.route == "soldier" then -- 1246
		self.carryOn = false -- 1250
		self.run.story.carry = false -- 1251
		self.player.w = SOLDIER_W -- 1252
		self.player.h = SOLDIER_H -- 1253
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1254
		self.partner = { -- 1255
			x = math.max(self.ox + 408, self.player.x - 24), -- 1256
			y = 0, -- 1257
			depth = 0, -- 1258
			depthSpeed = 0, -- 1259
			vx = 0, -- 1260
			vy = 0, -- 1261
			w = CHILD_W, -- 1262
			h = CHILD_H, -- 1263
			onGround = true, -- 1264
			facing = 1, -- 1265
			crouch = false, -- 1266
			rollT = 0, -- 1267
			covered = false, -- 1268
			alive = true -- 1269
		} -- 1269
	end -- 1269
	if self.room.key == "tower" then -- 1269
		if story.segments.tower_door == true then -- 1269
			self:openTowerDoor() -- 1275
		end -- 1275
		self.towerHanded = story.segments.tower_handover == true -- 1277
		self.deskHold = 0 -- 1278
		if story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1278
			self.phase = story.phase -- 1280
			self.phaseTick = 0 -- 1281
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1281
				self.player.x = self.ox + 605 -- 1283
				self.player.y = 0 -- 1284
				if story.route == "soldier" and self.partner.alive then -- 1284
					self.partner.x = self.ox + 568 -- 1286
					self.partner.y = 0 -- 1287
					self.partner.facing = 1 -- 1288
				end -- 1288
			end -- 1288
		end -- 1288
	end -- 1288
	if self.room.key == "prologue" then -- 1288
		local ph = story.phase -- 1295
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1295
			self.phase = ph -- 1297
			self.phaseTick = story.phaseTick -- 1298
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1299
			self.player.y = 0 -- 1300
			self.player.depth = 0 -- 1301
			self.player.vx = 0 -- 1302
			self.partner.x = self.ox + 300 -- 1303
			self.partner.y = 0 -- 1304
			self.partner.depth = 0 -- 1305
			self.partner.vx = 0 -- 1306
			self.partner.alive = true -- 1307
			if ph == "prologue-follow" then -- 1307
				self.partner.crouch = false -- 1309
				self.partner.h = CHILD_H -- 1310
			else -- 1310
				self.partner.crouch = true -- 1312
				self.partner.h = CHILD_CROUCH_H -- 1313
			end -- 1313
			self.cam.x = self.player.x -- 1315
		end -- 1315
		return -- 1317
	end -- 1317
	if self.room.key ~= "gate" then -- 1317
		return -- 1320
	end -- 1320
	local ____temp_51 -- 1322
	if self.room.story == nil then -- 1322
		____temp_51 = nil -- 1322
	else -- 1322
		____temp_51 = self.room.story.gate -- 1322
	end -- 1322
	local g = ____temp_51 -- 1322
	if g == nil then -- 1322
		return -- 1324
	end -- 1324
	if story.phase == "gate-send" then -- 1324
		self.phase = "gate-send" -- 1328
		self.gateTick = g.holdTicks -- 1329
		self.gateSpawned = 4 -- 1330
		self.enemies = {} -- 1331
		self.player.x = self.ox + g.doorX - 40 -- 1332
		self.player.y = 0 -- 1333
		self.player.depth = 0 -- 1334
		self.player.vx = 0 -- 1335
		self.player.vy = 0 -- 1336
		self.player.onGround = true -- 1337
		self.partner.x = self.ox + g.waitX -- 1338
		self.partner.y = 0 -- 1339
		self.partner.depth = 0 -- 1340
		self.partner.alive = true -- 1341
		self.cam.x = self.player.x -- 1342
		self.handTicks = 0 -- 1343
		self.handArmed = false -- 1344
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1345
		return -- 1346
	end -- 1346
	if not story.settled then -- 1346
		return -- 1349
	end -- 1349
	self.gateTick = g.holdTicks -- 1352
	self.gateSpawned = 4 -- 1353
	self.enemies = {} -- 1354
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1354
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1356
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1357
		self:swapToChild(g.doorX + 30) -- 1358
		self.countPrevMove = 0 -- 1359
		self.countArmed = false -- 1360
		return -- 1361
	end -- 1361
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1361
		self.phase = story.phase -- 1364
		self.countTick = ____exports.GATE_COUNT_END -- 1365
		self.phaseTick = story.phaseTick -- 1366
		self:swapToChild(g.doorX + 30) -- 1367
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1368
			0, -- 1368
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1368
		) -- 1368
		self.handArmed = false -- 1369
	end -- 1369
end -- 1216
function Play.prototype.buildWorld(self) -- 1374
	local room = self.room -- 1375
	self.boxes = {} -- 1376
	self.floors = {} -- 1377
	local i = 0 -- 1378
	do -- 1378
		i = 0 -- 1379
		while i < #room.floors do -- 1379
			local f = room.floors[i + 1] -- 1380
			local ____self_floors_52 = self.floors -- 1380
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1381
			i = i + 1 -- 1379
		end -- 1379
	end -- 1379
	do -- 1379
		i = 0 -- 1383
		while i < #room.solids do -- 1383
			local s = room.solids[i + 1] -- 1384
			if not s.decorative then -- 1384
				local ____self_boxes_64 = self.boxes -- 1390
				local ____s_x_55 = s.x -- 1391
				local ____temp_56 = s.x + s.w -- 1391
				local ____s_y_57 = s.y -- 1391
				local ____temp_58 = s.y + s.h -- 1391
				local ____temp_53 -- 1392
				if room.depth == nil then -- 1392
					____temp_53 = nil -- 1392
				else -- 1392
					____temp_53 = s.depth -- 1392
				end -- 1392
				local ____temp_59 = s.passable == true -- 1393
				local ____s_label_60 = s.label -- 1393
				local ____s_id_61 = s.id -- 1394
				local ____temp_62 = s.soft == true -- 1394
				local ____temp_63 = s.hidden == true -- 1394
				local ____temp_54 -- 1395
				if s.breakable == nil then -- 1395
					____temp_54 = nil -- 1395
				else -- 1395
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1395
				end -- 1395
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1390
					x0 = ____s_x_55, -- 1391
					x1 = ____temp_56, -- 1391
					y0 = ____s_y_57, -- 1391
					y1 = ____temp_58, -- 1391
					depth = ____temp_53, -- 1392
					passable = ____temp_59, -- 1393
					label = ____s_label_60, -- 1393
					id = ____s_id_61, -- 1394
					soft = ____temp_62, -- 1394
					hidden = ____temp_63, -- 1394
					breakable = ____temp_54, -- 1395
					interact = s.interact -- 1396
				} -- 1396
			end -- 1396
			i = i + 1 -- 1383
		end -- 1383
	end -- 1383
	do -- 1383
		i = 0 -- 1400
		while i < #room.stairs do -- 1400
			local st = room.stairs[i + 1] -- 1401
			local n = st.steps + 1 -- 1402
			local stepW = (st.x1 - st.x0) / n -- 1403
			local k = 0 -- 1404
			do -- 1404
				k = 0 -- 1405
				while k < n do -- 1405
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1406
					local x0 = st.x0 + stepW * k -- 1407
					local ____self_boxes_68 = self.boxes -- 1410
					local ____temp_66 = x0 + stepW -- 1411
					local ____temp_67 = -8 -- 1411
					local ____temp_65 -- 1412
					if room.depth == nil then -- 1412
						____temp_65 = nil -- 1412
					else -- 1412
						____temp_65 = st.depth -- 1412
					end -- 1412
					____self_boxes_68[#____self_boxes_68 + 1] = { -- 1410
						x0 = x0, -- 1411
						x1 = ____temp_66, -- 1411
						y0 = ____temp_67, -- 1411
						y1 = y, -- 1411
						depth = ____temp_65, -- 1412
						passable = true -- 1413
					} -- 1413
					k = k + 1 -- 1405
				end -- 1405
			end -- 1405
			i = i + 1 -- 1400
		end -- 1400
	end -- 1400
end -- 1374
function Play.prototype.setupCampaign(self) -- 1423
	local wr = self.room -- 1424
	local c = wr.campaign -- 1425
	if c == nil then -- 1425
		return -- 1427
	end -- 1427
	self.roomStartTick = self.run.ticks -- 1429
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1429
		self.run.joined = true -- 1433
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1433
		local ____self_run_73 = self.run -- 1436
		local ____temp_72 -- 1436
		if wr.key == "s2-drygoods" then -- 1436
			local ____temp_71 = self.run.route ~= "drygoods" -- 1437
			if not ____temp_71 then -- 1437
				local ____opt_69 = self.run.props.s2_board -- 1437
				____temp_71 = (____opt_69 and ____opt_69.broken) == true -- 1437
			end -- 1437
			____temp_72 = ____temp_71 -- 1437
		else -- 1437
			____temp_72 = wr.key == "c1-yard" and self.run.c1Latch -- 1438
		end -- 1438
		____self_run_73.joined = ____temp_72 -- 1436
	end -- 1436
	local x = wr.minX + 60 -- 1440
	local y = 0 -- 1441
	local depth = 0 -- 1442
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1442
		x = wr.minX + 210 -- 1444
		depth = -32 -- 1445
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1445
		x = wr.minX + 40 -- 1447
		y = 32 -- 1448
		depth = 32 -- 1449
	end -- 1449
	self.player = { -- 1451
		x = x, -- 1452
		y = y, -- 1452
		depth = depth, -- 1452
		depthSpeed = 0, -- 1452
		vx = 0, -- 1452
		vy = 0, -- 1452
		w = SOLDIER_W, -- 1453
		h = SOLDIER_H, -- 1453
		onGround = y <= 0, -- 1453
		facing = 1, -- 1453
		crouch = false, -- 1453
		rollT = 0, -- 1453
		covered = false, -- 1453
		alive = true -- 1453
	} -- 1453
	self.coyoteT = 0 -- 1455
	self.jumpBufT = 0 -- 1456
	self.playerJumped = false -- 1457
	self.jumpCutActive = false -- 1458
	self.partner = { -- 1459
		x = x + 60, -- 1460
		y = y, -- 1460
		depth = depth, -- 1460
		depthSpeed = 0, -- 1460
		vx = 0, -- 1460
		vy = 0, -- 1460
		w = CHILD_W, -- 1461
		h = CHILD_H, -- 1461
		onGround = y <= 0, -- 1461
		facing = 1, -- 1461
		crouch = false, -- 1461
		rollT = 0, -- 1461
		covered = false, -- 1461
		alive = true -- 1461
	} -- 1461
	self.cam.x = x -- 1463
	self.cam.y = y + CAM_LOOK_UP -- 1464
	self.phase = "run" -- 1465
	self.hp = self.maxHp -- 1466
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1466
		if self.run.story.talents == nil then -- 1466
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1469
		end -- 1469
		local st = self.run.story.talents -- 1471
		local variants = ESCORT_VARIANTS[wr.key] -- 1472
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1472
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1474
		else -- 1474
			st.variant = 0 -- 1476
		end -- 1476
		if wr.key == "escort3" then -- 1476
			if st.room ~= "escort3" then -- 1476
				st.room = "escort3" -- 1482
				st.deferred = true -- 1483
				st.offers = {} -- 1484
			end -- 1484
		else -- 1484
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1487
		end -- 1487
	end -- 1487
	self:buildEnemies() -- 1490
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1491
	local i = 0 -- 1492
	do -- 1492
		i = 0 -- 1493
		while i < #self.boxes do -- 1493
			do -- 1493
				local b = self.boxes[i + 1] -- 1494
				if b.id == nil then -- 1494
					goto __continue157 -- 1496
				end -- 1496
				local st = self.run.props[b.id] -- 1498
				if st ~= nil then -- 1498
					b.broken = st.broken -- 1500
					local ____temp_74 -- 1501
					if b.breakable == nil then -- 1501
						____temp_74 = nil -- 1501
					else -- 1501
						____temp_74 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1501
					end -- 1501
					b.breakable = ____temp_74 -- 1501
					b.hidden = b.hidden == true and st.revealed ~= true -- 1502
					if b.hidden then -- 1502
						b.broken = true -- 1504
					end -- 1504
				elseif b.hidden == true then -- 1504
					b.broken = true -- 1508
				end -- 1508
			end -- 1508
			::__continue157:: -- 1508
			i = i + 1 -- 1493
		end -- 1493
	end -- 1493
	if wr.cart.bodyW > 0 then -- 1493
		self.cartAxle = wr.cart.startX -- 1512
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1512
			self.cartAxle = wr.cart.endX -- 1514
			self.cartDocked = true -- 1515
		end -- 1515
	end -- 1515
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1518
end -- 1423
function Play.prototype.log(self, line) -- 1521
	local ____self_run_log_75 = self.run.log -- 1521
	____self_run_log_75[#____self_run_log_75 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1522
	if #self.run.log > 120 then -- 1522
		table.remove(self.run.log, 1) -- 1524
	end -- 1524
end -- 1521
function Play.prototype.buildEnemies(self) -- 1528
	self.enemies = {} -- 1529
	if self.isCampaign then -- 1529
		local variants = ESCORT_VARIANTS[self.room.key] -- 1531
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1532
		local ____useVariant_79 -- 1537
		if useVariant then -- 1537
			local ____temp_78 = #variants - 1 -- 1538
			local ____opt_76 = self.run.story.talents -- 1538
			____useVariant_79 = math.max( -- 1538
				0, -- 1538
				math.min(____temp_78, ____opt_76 and ____opt_76.variant or 0) -- 1538
			) -- 1538
		else -- 1538
			____useVariant_79 = 0 -- 1539
		end -- 1539
		local vIdx = ____useVariant_79 -- 1537
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1540
		local i = 0 -- 1541
		do -- 1541
			i = 0 -- 1542
			while i < #spawnList do -- 1542
				local sp = spawnList[i + 1] -- 1543
				local kind = sp.kind or "gunner" -- 1544
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1545
				local sx = useVariant and self.ox + sp.x or sp.x -- 1546
				local ____self_enemies_80 = self.enemies -- 1546
				____self_enemies_80[#____self_enemies_80 + 1] = { -- 1547
					x = sx, -- 1548
					y = sp.y, -- 1548
					depth = sp.depth, -- 1548
					w = 26, -- 1548
					h = sp.h, -- 1548
					alive = true, -- 1548
					hitT = 0, -- 1548
					warnT = 0, -- 1548
					fireCd = 40, -- 1548
					kind = kind, -- 1549
					shieldHp = hp, -- 1549
					shieldHpMax = hp, -- 1549
					drop = sp.drop or "none", -- 1549
					homeX = sx, -- 1550
					swingT = 0, -- 1550
					awake = false, -- 1550
					squad = i -- 1550
				} -- 1550
				i = i + 1 -- 1542
			end -- 1542
		end -- 1542
		return -- 1553
	end -- 1553
	if self.room.key == "checkpoint" then -- 1553
		local ____self_enemies_81 = self.enemies -- 1553
		____self_enemies_81[#____self_enemies_81 + 1] = { -- 1556
			x = self.ox + 430, -- 1556
			y = 0, -- 1556
			w = 26, -- 1556
			h = 84, -- 1556
			alive = true, -- 1556
			hitT = 0, -- 1556
			warnT = 0, -- 1556
			fireCd = 0 -- 1556
		} -- 1556
		local ____self_enemies_82 = self.enemies -- 1556
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1557
			x = self.ox + 505, -- 1557
			y = 0, -- 1557
			w = 26, -- 1557
			h = 84, -- 1557
			alive = true, -- 1557
			hitT = 0, -- 1557
			warnT = 0, -- 1557
			fireCd = 0 -- 1557
		} -- 1557
		return -- 1558
	end -- 1558
	if self.room.key == "street" then -- 1558
		local ____self_enemies_83 = self.enemies -- 1558
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1562
			x = self.ox + 340, -- 1562
			y = 0, -- 1562
			w = 26, -- 1562
			h = 84, -- 1562
			alive = true, -- 1562
			hitT = 0, -- 1562
			warnT = 0, -- 1562
			fireCd = 0 -- 1562
		} -- 1562
		local ____self_enemies_84 = self.enemies -- 1562
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1563
			x = self.ox + 560, -- 1563
			y = 0, -- 1563
			w = 26, -- 1563
			h = 84, -- 1563
			alive = true, -- 1563
			hitT = 0, -- 1563
			warnT = 0, -- 1563
			fireCd = 0 -- 1563
		} -- 1563
	end -- 1563
end -- 1528
function Play.prototype.emit(self, name, data) -- 1569
	local ____self_events_85 = self.events -- 1569
	____self_events_85[#____self_events_85 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1570
	self.eventSeq = self.eventSeq + 1 -- 1571
	if #self.events > 256 then -- 1571
		table.remove(self.events, 1) -- 1573
	end -- 1573
end -- 1569
function Play.prototype.drainEvents(self) -- 1581
	local out = self.events -- 1582
	self.events = {} -- 1583
	return out -- 1584
end -- 1581
function Play.prototype.adoptEvents(self, events) -- 1593
	if #events == 0 then -- 1593
		return -- 1595
	end -- 1595
	local keep = {} -- 1597
	local i = 0 -- 1598
	do -- 1598
		i = 0 -- 1599
		while i < #events do -- 1599
			do -- 1599
				local e = events[i + 1] -- 1600
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1600
					goto __continue178 -- 1602
				end -- 1602
				keep[#keep + 1] = e -- 1604
			end -- 1604
			::__continue178:: -- 1604
			i = i + 1 -- 1599
		end -- 1599
	end -- 1599
	if #keep == 0 then -- 1599
		return -- 1607
	end -- 1607
	self.events = __TS__ArrayConcat(keep, self.events) -- 1609
	do -- 1609
		i = 0 -- 1610
		while i < #self.events do -- 1610
			self.events[i + 1].seq = i -- 1611
			i = i + 1 -- 1610
		end -- 1610
	end -- 1610
	self.eventSeq = #self.events -- 1613
end -- 1593
function Play.prototype.talentRank(self, talent) -- 1616
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1616
		return self.run.story.talents.ranks[talent] or 0 -- 1618
	end -- 1618
	return 0 -- 1620
end -- 1616
function Play.prototype.reloadNeedTicks(self) -- 1624
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1625
end -- 1624
function Play.prototype.getStoryTalentOffers(self) -- 1629
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1629
		return {} -- 1631
	end -- 1631
	local st = self.run.story.talents -- 1633
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1634
end -- 1629
function Play.prototype.getStoryTalentRanks(self) -- 1638
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1638
		return nil -- 1640
	end -- 1640
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1642
end -- 1638
function Play.prototype.getEscortAttempt(self) -- 1646
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1647
end -- 1646
function Play.prototype.chooseTalent(self, slot) -- 1650
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1650
		return false -- 1652
	end -- 1652
	local st = self.run.story.talents -- 1654
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1655
	if st == nil or talent == nil then -- 1655
		return false -- 1657
	end -- 1657
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1659
	st.offers = {} -- 1660
	self.talentModalActive = false -- 1661
	local extraMsg = "" -- 1662
	if talent == "vitality" then -- 1662
		self.maxHp = self.maxHp + 1 -- 1664
		self.hp = self.hp + 1 -- 1665
		self.run.story.maxHp = self.maxHp -- 1666
		self.run.story.hp = self.hp -- 1667
	elseif talent == "salvage" then -- 1667
		local inv = self.run.inventory -- 1669
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1669
			inv.wood = inv.wood + 1 -- 1671
			extraMsg = " · 得木纹筹×1" -- 1672
		else -- 1672
			inv.bell = inv.bell + 1 -- 1674
			extraMsg = " · 得铃纹筹×1" -- 1675
		end -- 1675
		self:syncCraftBench() -- 1677
	end -- 1677
	self.sessionDirty = true -- 1679
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1680
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1681
	return true -- 1682
end -- 1650
function Play.prototype.beginReload(self) -- 1689
	self.reloadT = self:reloadTicks() -- 1690
	local camp = self.room.campaign -- 1691
	if camp ~= nil and camp.reloadPuzzle == true then -- 1691
		self:openReloadPuzzle() -- 1693
	end -- 1693
end -- 1689
function Play.prototype.openReloadPuzzle(self) -- 1698
	self.reloadOpen = true -- 1699
	self.reloadAnswerTicks = 0 -- 1700
	self.reloadWorldTicks = 0 -- 1701
	self.reloadPath = {RELOAD_START} -- 1702
	self.reloadPendingEffect = "" -- 1703
	self.reloadTryCount = self.reloadTryCount + 1 -- 1704
	self:emit( -- 1705
		"reloadOpen", -- 1705
		{ -- 1705
			tryCount = self.reloadTryCount, -- 1705
			needTicks = self:reloadNeedTicks() -- 1705
		} -- 1705
	) -- 1705
end -- 1698
function Play.prototype.closeReloadPuzzle(self) -- 1709
	self.reloadOpen = false -- 1710
	self.reloadAnswerTicks = 0 -- 1711
	self.reloadWorldTicks = 0 -- 1712
	self.reloadPath = {RELOAD_START} -- 1713
	self.reloadPendingEffect = "" -- 1714
end -- 1709
function Play.prototype.reloadTapNode(self, node) -- 1721
	if not self.reloadOpen then -- 1721
		return -- 1723
	end -- 1723
	local path = self.reloadPath -- 1725
	local last = path[#path] -- 1726
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1726
		self.reloadPath = {RELOAD_START} -- 1728
		self:emit("reloadInvalid", {node = node, at = last}) -- 1729
		return -- 1730
	end -- 1730
	path[#path + 1] = node -- 1732
	if node ~= RELOAD_TARGET then -- 1732
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1734
		return -- 1735
	end -- 1735
	if not reloadPathValid(path) then -- 1735
		self.reloadPath = {RELOAD_START} -- 1738
		self:emit("reloadInvalid", {node = node, at = last}) -- 1739
		return -- 1740
	end -- 1740
	self.reloadPendingEffect = reloadEffectOf(path) -- 1742
	self.reloadOpen = false -- 1743
	self.reloadT = 0 -- 1744
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1745
	self:flashSet( -- 1748
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1748
		1.4 -- 1748
	) -- 1748
end -- 1721
function Play.prototype.consumeReloadEffect(self) -- 1752
	local e = self.reloadPendingEffect -- 1753
	if e ~= "" then -- 1753
		self.reloadPendingEffect = "" -- 1755
	end -- 1755
	return e -- 1757
end -- 1752
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1764
	if count == nil then -- 1764
		count = 1 -- 1764
	end -- 1764
	if delayTicks == nil then -- 1764
		delayTicks = 60 -- 1764
	end -- 1764
	local best = -1 -- 1765
	local bestD = 1000000000 -- 1766
	local i = 0 -- 1767
	local woken = {} -- 1768
	local n = 0 -- 1769
	while n < count do -- 1769
		best = -1 -- 1771
		bestD = 1000000000 -- 1772
		do -- 1772
			i = 0 -- 1773
			while i < #self.enemies do -- 1773
				do -- 1773
					if woken[i] == true then -- 1773
						goto __continue212 -- 1775
					end -- 1775
					local e = self.enemies[i + 1] -- 1777
					if not e.alive then -- 1777
						goto __continue212 -- 1779
					end -- 1779
					local d = math.abs(e.x - from.x) -- 1781
					if d < bestD then -- 1781
						bestD = d -- 1783
						best = i -- 1784
					end -- 1784
				end -- 1784
				::__continue212:: -- 1784
				i = i + 1 -- 1773
			end -- 1773
		end -- 1773
		if best < 0 then -- 1773
			break -- 1788
		end -- 1788
		woken[best] = true -- 1790
		local e = self.enemies[best + 1] -- 1791
		e.awake = true -- 1792
		e.warnT = 0 -- 1793
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1794
		n = n + 1 -- 1795
	end -- 1795
	if n == 0 then -- 1795
		return -- 1798
	end -- 1798
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1800
end -- 1764
function Play.prototype.reloadTicks(self) -- 1803
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1804
end -- 1803
function Play.prototype.update(self, dt, input) -- 1807
	self:syncCraftBench() -- 1808
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1808
		self:closeCraftBench() -- 1810
		return -- 1811
	end -- 1811
	if input.pause.pressed then -- 1811
		self.paused = not self.paused -- 1814
	end -- 1814
	if self.flashT > 0 then -- 1814
		self.flashT = self.flashT - dt -- 1817
		if self.flashT <= 0 then -- 1817
			self.flash = "" -- 1819
		end -- 1819
	end -- 1819
	if self.traceT > 0 then -- 1819
		self.traceT = self.traceT - dt -- 1823
		if self.traceT <= 0 then -- 1823
			self.trace = nil -- 1825
		end -- 1825
	end -- 1825
	if self.paused then -- 1825
		self:updateCamera(dt) -- 1829
		return -- 1830
	end -- 1830
	if self.escortFailed then -- 1830
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1834
		self:updateCamera(dt) -- 1835
		return -- 1836
	end -- 1836
	if self.craftBench.active then -- 1836
		self:updateCamera(dt) -- 1841
		return -- 1842
	end -- 1842
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1842
		self:updateCamera(dt) -- 1846
		return -- 1847
	end -- 1847
	if self.reloadOpen then -- 1847
		local needTicks = self:reloadNeedTicks() -- 1853
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1854
		if self.reloadAnswerTicks > needTicks then -- 1854
			self.reloadOpen = false -- 1856
			self.reloadPendingEffect = "" -- 1857
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1858
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1859
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1859
			self:updateCamera(dt) -- 1861
			return -- 1862
		else -- 1862
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1864
		end -- 1864
	end -- 1864
	self.ticks = self.ticks + 1 -- 1868
	if self.invulnT > 0 then -- 1868
		self.invulnT = self.invulnT - 1 -- 1872
	end -- 1872
	if self.isCampaign then -- 1872
		local ____self_run_86, ____ticks_87 = self.run, "ticks" -- 1872
		____self_run_86[____ticks_87] = ____self_run_86[____ticks_87] + 1 -- 1875
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1876
	end -- 1876
	local p = self.player -- 1878
	self:stepPlayer(p, dt, input) -- 1879
	self:refreshCover(p, input) -- 1881
	if self.carryOn then -- 1881
		self:carryPose() -- 1883
	end -- 1883
	if self.isCampaign then -- 1883
		self:stepCampaign(dt, input) -- 1886
		if not self.carryOn then -- 1886
			self:stepCampaignPartner(dt) -- 1888
		end -- 1888
	end -- 1888
	self:stepEnemies(dt, input) -- 1893
	if not self.isCampaign then -- 1893
		self:stepStory(dt, input) -- 1895
		self:stepEscort(dt, input) -- 1896
		self:stepVillage(dt, input) -- 1897
		self:stepChase(dt, input) -- 1898
		self:stepInteract(dt, input) -- 1899
	end -- 1899
	self:updateGate() -- 1901
	self:updateCamera(dt) -- 1902
	self:syncStory() -- 1904
end -- 1807
function Play.prototype.underLowArch(self, a) -- 1911
	local arch = self.room.arch -- 1912
	if arch.h <= 0 then -- 1912
		return false -- 1914
	end -- 1914
	if a.x + a.w / 2 <= arch.x0 or a.x - a.w / 2 >= arch.x1 then -- 1914
		return false -- 1917
	end -- 1917
	local top = arch.y + arch.h -- 1919
	return a.y + CHILD_H > top and a.y + CHILD_CROUCH_H <= top -- 1920
end -- 1911
function Play.prototype.coverAt(self, a) -- 1927
	local best = nil -- 1928
	local bestGap = 24 -- 1929
	local half = a.w / 2 -- 1930
	local i = 0 -- 1931
	do -- 1931
		i = 0 -- 1932
		while i < #self.boxes do -- 1932
			do -- 1932
				local b = self.boxes[i + 1] -- 1933
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1933
					goto __continue245 -- 1935
				end -- 1935
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1935
					goto __continue245 -- 1938
				end -- 1938
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1940
				if gap < bestGap then -- 1940
					bestGap = gap -- 1942
					best = b -- 1943
				end -- 1943
			end -- 1943
			::__continue245:: -- 1943
			i = i + 1 -- 1932
		end -- 1932
	end -- 1932
	return best -- 1946
end -- 1927
function Play.prototype.nearCover(self, a) -- 1949
	return self:coverAt(a) ~= nil -- 1950
end -- 1949
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1954
	if enemy == nil then -- 1954
		return false -- 1956
	end -- 1956
	local fromRight = enemy.x >= a.x -- 1958
	local edge = fromRight and b.x0 or b.x1 -- 1959
	local ____fromRight_88 -- 1960
	if fromRight then -- 1960
		____fromRight_88 = edge >= a.x - 0.001 and edge <= enemy.x -- 1960
	else -- 1960
		____fromRight_88 = edge <= a.x + 0.001 and edge >= enemy.x -- 1961
	end -- 1961
	local between = ____fromRight_88 -- 1960
	local separation = enemy.x - a.x -- 1962
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 1963
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 1964
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 1965
end -- 1954
function Play.prototype.nearestEnemy(self, a) -- 1968
	local best -- 1969
	local bestD = 1000000000 -- 1970
	local i = 0 -- 1971
	do -- 1971
		i = 0 -- 1972
		while i < #self.enemies do -- 1972
			do -- 1972
				local e = self.enemies[i + 1] -- 1973
				if not e.alive then -- 1973
					goto __continue254 -- 1975
				end -- 1975
				local d = math.abs(e.x - a.x) -- 1977
				if d < bestD then -- 1977
					bestD = d -- 1979
					best = e -- 1980
				end -- 1980
			end -- 1980
			::__continue254:: -- 1980
			i = i + 1 -- 1972
		end -- 1972
	end -- 1972
	return best -- 1983
end -- 1968
function Play.prototype.refreshCover(self, a, input) -- 1987
	if self.childMode then -- 1987
		self.coverNear = false -- 1989
		self.coverHug = false -- 1990
		self.coverEntity = "" -- 1991
		self.coverBlocking = false -- 1992
		a.covered = false -- 1993
		return -- 1994
	end -- 1994
	local b = self:coverAt(a) -- 1996
	self.coverNear = b ~= nil -- 1997
	a.covered = self.coverNear and input.cover.held -- 1998
	self.coverHug = a.covered -- 1999
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2000
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2001
		b, -- 2001
		a, -- 2001
		self:nearestEnemy(a) -- 2001
	) -- 2001
end -- 1987
function Play.prototype.cartHandleInReach(self, a) -- 2005
	if a == nil then -- 2005
		a = self.player -- 2005
	end -- 2005
	local c = self.room.cart -- 2006
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2006
		return false -- 2008
	end -- 2008
	local handleX = self.cartAxle + c.handleOffset -- 2010
	local ____table_childMode_89 -- 2011
	if self.childMode then -- 2011
		____table_childMode_89 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2012
	else -- 2012
		____table_childMode_89 = inReachDepth(a.depth, c.depth or 0) -- 2013
	end -- 2013
	local depthOk = ____table_childMode_89 -- 2011
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2014
end -- 2005
function Play.prototype.nearLowLedge(self, a) -- 2019
	local reach = 26 -- 2020
	local x0 = a.facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2021
	local x1 = x0 + reach -- 2022
	local i = 0 -- 2023
	do -- 2023
		i = 0 -- 2024
		while i < #self.boxes do -- 2024
			do -- 2024
				local b = self.boxes[i + 1] -- 2025
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2025
					goto __continue263 -- 2027
				end -- 2027
				local rise = b.y1 - a.y -- 2029
				if rise > 0 and rise <= LEDGE_RISE then -- 2029
					return true -- 2031
				end -- 2031
			end -- 2031
			::__continue263:: -- 2031
			i = i + 1 -- 2024
		end -- 2024
	end -- 2024
	return false -- 2034
end -- 2019
function Play.prototype.stepPlayer(self, a, dt, input) -- 2037
	a.depthSpeed = 0 -- 2038
	if not a.alive then -- 2038
		return -- 2040
	end -- 2040
	local isChild = self.childMode -- 2042
	local lowArch = isChild and self:underLowArch(a) -- 2044
	if self:storyLocked() then -- 2044
		a.vx = 0 -- 2047
		a.crouch = isChild and lowArch -- 2048
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2049
		self.coyoteT = 0 -- 2050
		self.jumpBufT = 0 -- 2051
		self.playerJumped = false -- 2052
		self.jumpCutActive = false -- 2053
		self:fallY(a, dt) -- 2054
		return -- 2055
	end -- 2055
	if not isChild and self.escort.state == "calming" then -- 2055
		a.crouch = false -- 2059
		a.h = SOLDIER_H -- 2060
		a.vx = 0 -- 2061
		self.coyoteT = 0 -- 2062
		self.jumpBufT = 0 -- 2063
		self.playerJumped = false -- 2064
		self.jumpCutActive = false -- 2065
		self:fallY(a, dt) -- 2066
		return -- 2067
	end -- 2067
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2069
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2070
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2071
	local nearCover = not isChild and self:nearCover(a) -- 2072
	a.covered = nearCover and input.cover.held -- 2073
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2075
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2076
	if a.onGround then -- 2076
		self.coyoteT = 0.09 -- 2080
		self.playerJumped = false -- 2081
		self.jumpCutActive = false -- 2082
	else -- 2082
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2084
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2084
			self.jumpCutActive = true -- 2086
		end -- 2086
	end -- 2086
	if self.gripping or gripIntent or self.reloadOpen or not isChild and peacefulRoom then -- 2086
		self.jumpBufT = 0 -- 2090
	elseif input.jump.pressed then -- 2090
		self.jumpBufT = 0.1 -- 2092
	else -- 2092
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2094
	end -- 2094
	if a.rollT > 0 then -- 2094
		if a.rollT <= 0.075 and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen then -- 2094
			if input.fire.pressed then -- 2094
				a.rollT = 0 -- 2102
				self:shoot(a) -- 2103
				return -- 2104
			end -- 2104
			if a.onGround and input.jump.pressed and self:nearLowLedge(a) then -- 2104
				a.rollT = 0 -- 2107
				a.vy = SOLDIER_JUMP -- 2108
				a.onGround = false -- 2109
				self.coyoteT = 0 -- 2110
				self.jumpBufT = 0 -- 2111
				self.playerJumped = true -- 2112
				self.jumpCutActive = false -- 2113
				self:flashSet("翻上去", 0.3) -- 2114
				return -- 2115
			end -- 2115
		end -- 2115
		local progress = math.max( -- 2118
			0, -- 2118
			math.min(1, 1 - a.rollT / ROLL_TIME) -- 2118
		) -- 2118
		local curveMul = 1.28 - 0.56 * progress -- 2119
		a.rollT = a.rollT - dt -- 2120
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2121
		a.vx = a.facing * rollSpd * curveMul -- 2122
		self:slideX(a, a.vx * dt) -- 2123
		self:fallY(a, dt, true) -- 2124
		if a.rollT <= 0 then -- 2124
			self:flashSet("翻滚结束", 0.5) -- 2126
		end -- 2126
		return -- 2128
	end -- 2128
	local canSoldierVaultCoyote = not a.onGround and self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 and self:nearLowLedge(a) -- 2131
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and self.jumpBufT > 0 and (a.onGround or canSoldierVaultCoyote) then -- 2131
		self.jumpBufT = 0 -- 2134
		if input.moveX ~= 0 then -- 2134
			a.facing = input.moveX > 0 and 1 or -1 -- 2136
		end -- 2136
		if self:nearLowLedge(a) then -- 2136
			a.vy = SOLDIER_JUMP -- 2140
			a.onGround = false -- 2141
			self.coyoteT = 0 -- 2142
			self.playerJumped = true -- 2143
			self.jumpCutActive = false -- 2144
			self:flashSet("翻上去", 0.3) -- 2145
			return -- 2146
		end -- 2146
		a.rollT = ROLL_TIME -- 2148
		self:flashSet("翻滚", 0.3) -- 2149
		return -- 2150
	end -- 2150
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2153
	if isChild then -- 2153
		if input.cover.held then -- 2153
			speed = CHILD_SLOW -- 2156
		end -- 2156
		if a.crouch then -- 2156
			speed = CHILD_SLOW -- 2159
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2159
			speed = CHILD_SPEED * 1.22 -- 2163
		end -- 2163
	else -- 2163
		if self:isEscortRoom() then -- 2163
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2167
		end -- 2167
		if a.covered then -- 2167
			speed = speed * 0.45 -- 2170
		end -- 2170
	end -- 2170
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2175
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2176
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2178
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2179
	if dir ~= 0 then -- 2179
		a.facing = dir > 0 and 1 or -1 -- 2181
	end -- 2181
	local targetVx = dir * speed * diagonal -- 2184
	if handsBusy then -- 2184
		a.vx = 0 -- 2186
	elseif dir ~= 0 then -- 2186
		local reversing = a.vx * targetVx < -1 -- 2188
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2189
		local maxStep = speed / rampTime * dt -- 2190
		local diffVx = targetVx - a.vx -- 2191
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2192
	else -- 2192
		local stopTime = a.onGround and 0.04 or 0.08 -- 2194
		local maxDecel = speed / stopTime * dt -- 2195
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2196
	end -- 2196
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2200
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2200
		a.vy = CHILD_JUMP -- 2202
		a.onGround = false -- 2203
		self.coyoteT = 0 -- 2204
		self.jumpBufT = 0 -- 2205
		self.playerJumped = true -- 2206
		self.jumpCutActive = false -- 2207
		self:flashSet("跳", 0.25) -- 2208
	end -- 2208
	local previousDepth = a.depth -- 2212
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2213
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2214
	self:slideX(a, a.vx * dt) -- 2215
	self:fallY(a, dt, true) -- 2216
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2216
		self:shoot(a) -- 2220
	end -- 2220
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2223
	local ____temp_92 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2224
	if ____temp_92 then -- 2224
		local ____opt_90 = self.room.campaign -- 2224
		____temp_92 = (____opt_90 and ____opt_90.reloadPuzzle) == true -- 2224
	end -- 2224
	if ____temp_92 and wantManualReload then -- 2224
		input.uiRightPressed = false -- 2226
		self:beginReload() -- 2227
	end -- 2227
end -- 2037
function Play.prototype.stepPartner(self, p, dt) -- 2232
	local a = self.partner -- 2233
	if not a.alive then -- 2233
		return -- 2235
	end -- 2235
	a.crouch = false -- 2237
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2238
	a.vx = 0 -- 2239
	a.depthSpeed = 0 -- 2240
	self:fallY(a, dt) -- 2241
end -- 2232
function Play.prototype.stepEscort(self, dt, input) -- 2248
	local a = self.partner -- 2249
	a.depthSpeed = 0 -- 2250
	if not a.alive then -- 2250
		return -- 2252
	end -- 2252
	if self.room.key == "gatepath" then -- 2252
		if self.carryOn then -- 2252
			return -- 2257
		end -- 2257
		local p = self.player -- 2260
		a.depth = p.depth -- 2261
		a.facing = p.facing -- 2262
		a.crouch = false -- 2263
		a.h = CHILD_H -- 2264
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2265
		a.y = p.y -- 2266
		a.vy = 0 -- 2267
		a.vx = p.vx -- 2268
		a.onGround = p.onGround -- 2269
		return -- 2270
	end -- 2270
	if not self:escortOn() then -- 2270
		a.vx = 0 -- 2273
		self:fallY(a, dt) -- 2274
		return -- 2275
	end -- 2275
	local p = self.player -- 2277
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2278
	local hadKnock1 = self.escort.knock1 -- 2279
	local hadKnock2 = self.escort.knock2 -- 2280
	self.calmConsumed = self.escort:update( -- 2281
		input, -- 2281
		p.x, -- 2281
		p.facing, -- 2281
		a.x, -- 2281
		dist -- 2281
	) -- 2281
	if not hadKnock1 and self.escort.knock1 then -- 2281
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2284
	end -- 2284
	if not hadKnock2 and self.escort.knock2 then -- 2284
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2287
	end -- 2287
	a.crouch = self.escort.crouchPose -- 2289
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2290
	if not self.escort.stopped then -- 2290
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2292
		local previousDepth = a.depth -- 2293
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2294
		local distance = math.max( -- 2295
			-travel, -- 2295
			math.min(travel, targetDepth - previousDepth) -- 2295
		) -- 2295
		self:slideDepth(a, distance) -- 2296
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2297
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2297
			a.vy = CHILD_JUMP -- 2299
			a.onGround = false -- 2300
		end -- 2300
	end -- 2300
	local dir = self.escort:moveDir(a.x) -- 2303
	a.vx = dir * CHILD_SPEED -- 2304
	if dir ~= 0 then -- 2304
		a.facing = dir -- 2306
		local before = a.x -- 2307
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2308
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2308
			a.vy = CHILD_JUMP -- 2311
			a.onGround = false -- 2312
		end -- 2312
	end -- 2312
	self:fallY(a, dt) -- 2315
end -- 2248
function Play.prototype.escortOn(self) -- 2319
	if self.room.key == "checkpoint" then -- 2319
		return true -- 2321
	end -- 2321
	if self.room.key == "gatepath" then -- 2321
		return true -- 2324
	end -- 2324
	if self.room.key == "prologue" then -- 2324
		return self.phase == "prologue-follow" -- 2327
	end -- 2327
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2327
		return true -- 2331
	end -- 2331
	return self.room.key == "street" -- 2333
end -- 2319
function Play.prototype.storyLocked(self) -- 2337
	if self.caughtT > 0 then -- 2337
		return true -- 2339
	end -- 2339
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2339
		return true -- 2343
	end -- 2343
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2343
		return true -- 2346
	end -- 2346
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2346
		return true -- 2349
	end -- 2349
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2349
		return true -- 2352
	end -- 2352
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2352
		return true -- 2355
	end -- 2355
	if self.craftBench.active then -- 2355
		return true -- 2359
	end -- 2359
	return false -- 2361
end -- 2337
function Play.prototype.swapToChild(self, x) -- 2365
	local tmp = self.player -- 2366
	self.player = self.partner -- 2367
	self.partner = tmp -- 2368
	self.childMode = true -- 2369
	self.player.alive = true -- 2370
	self.player.x = self.ox + x -- 2371
	self.player.y = 0 -- 2372
	self.player.depth = 0 -- 2373
	self.player.depthSpeed = 0 -- 2374
	self.player.vy = 0 -- 2375
	self.player.vx = 0 -- 2376
	self.player.onGround = true -- 2377
	self.player.crouch = false -- 2378
	self.player.h = CHILD_H -- 2379
	self.player.facing = 1 -- 2380
	self.coyoteT = 0 -- 2381
	self.jumpBufT = 0 -- 2382
	self.playerJumped = false -- 2383
	self.jumpCutActive = false -- 2384
	self.partner.alive = true -- 2385
	self.cam.x = self.player.x -- 2386
end -- 2365
function Play.prototype.swapToSoldier(self, x, childX) -- 2390
	local tmp = self.player -- 2391
	self.player = self.partner -- 2392
	self.partner = tmp -- 2393
	self.childMode = false -- 2394
	self.player.alive = true -- 2395
	self.player.x = self.ox + x -- 2396
	self.player.y = 0 -- 2397
	self.player.depth = 0 -- 2398
	self.player.depthSpeed = 0 -- 2399
	self.player.vy = 0 -- 2400
	self.player.vx = 0 -- 2401
	self.player.onGround = true -- 2402
	self.player.crouch = false -- 2403
	self.player.h = SOLDIER_H -- 2404
	self.player.facing = 1 -- 2405
	self.coyoteT = 0 -- 2406
	self.jumpBufT = 0 -- 2407
	self.playerJumped = false -- 2408
	self.jumpCutActive = false -- 2409
	self.partner.alive = true -- 2410
	self.partner.x = self.ox + childX -- 2411
	self.partner.y = 0 -- 2412
	self.partner.depth = 0 -- 2413
	self.partner.depthSpeed = 0 -- 2414
	self.partner.vx = 0 -- 2415
	self.partner.vy = 0 -- 2416
	self.partner.onGround = true -- 2417
	self.partner.crouch = true -- 2418
	self.partner.h = CHILD_CROUCH_H -- 2419
	self.cam.x = self.player.x -- 2420
end -- 2390
function Play.prototype.stepStory(self, dt, input) -- 2424
	if self.room.key == "prologue" then -- 2424
		self:stepPrologue(dt, input) -- 2426
	elseif self.room.key == "street" then -- 2426
		self:stepStreet(dt, input) -- 2428
	elseif self.room.key == "gate" then -- 2428
		self:stepGate(dt, input) -- 2430
	elseif self.room.key == "gatepath" then -- 2430
		self:stepGatePath() -- 2432
	elseif self.room.key == "tower" then -- 2432
		self:stepTower(dt, input) -- 2434
	elseif self.room.key == "museum" then -- 2434
		self:stepMuseum(dt, input) -- 2436
	end -- 2436
end -- 2424
function Play.prototype.canPersistProgress(self) -- 2442
	return not self.isCampaign and self.run.source == "official" -- 2443
end -- 2442
function Play.prototype.wellWindow(self) -- 2447
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2448
end -- 2447
function Play.prototype.nearWell(self) -- 2453
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2454
end -- 2453
function Play.prototype.pickWell(self) -- 2462
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2462
		return false -- 2464
	end -- 2464
	self.phase = "prologue-well" -- 2466
	self.phaseTick = 0 -- 2467
	self.wellOpen = false -- 2468
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2469
	self:log("旧井拾取") -- 2470
	return true -- 2471
end -- 2462
function Play.prototype.stepPrologue(self, dt, input) -- 2474
	local child = self.partner -- 2475
	if self.museumReturn then -- 2475
		self.museumReturn = false -- 2478
		self.phase = "prologue-wait" -- 2479
		self.phaseTick = 0 -- 2480
		self.player.x = self.ox + 260 -- 2481
		self.player.y = 0 -- 2482
		self.player.depth = 0 -- 2483
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2484
	end -- 2484
	if self.phase == "prologue-wake" then -- 2484
		self.introTick = self.introTick + 1 -- 2488
		if self.introTick == 60 then -- 2488
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2490
		end -- 2490
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2490
			self.phase = "prologue-shadow" -- 2493
			self.introTick = 0 -- 2494
			self:flashSet("门缝里两道影子", 1.2) -- 2495
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2496
		end -- 2496
		return -- 2498
	end -- 2498
	if self.phase == "prologue-shadow" then -- 2498
		self.introTick = self.introTick + 1 -- 2501
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2501
			self.phase = "prologue-escape" -- 2504
			self.introTick = 0 -- 2505
			self.escapeRemaining = self.escapeDuration -- 2506
			self.escapeRetryCount = 0 -- 2507
			self:swapToChild(100) -- 2508
			self:flashSet( -- 2509
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2509
				1.6 -- 2509
			) -- 2509
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2510
		end -- 2510
		return -- 2514
	end -- 2514
	if self.phase == "prologue-escape" then -- 2514
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2517
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2517
			self.phase = "prologue-hide" -- 2520
			self.introTick = 0 -- 2521
			self.player.vx = 0 -- 2522
			self.player.crouch = true -- 2523
			self.player.h = CHILD_CROUCH_H -- 2524
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2525
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2526
			return -- 2530
		end -- 2530
		if self.escapeRemaining <= 0 then -- 2530
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2534
			self.player.x = self.ox + 100 -- 2535
			self.player.y = 0 -- 2536
			self.player.depth = 0 -- 2537
			self.player.vx = 0 -- 2538
			self.player.vy = 0 -- 2539
			self.escapeRemaining = self.escapeDuration -- 2540
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2541
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2542
			return -- 2543
		end -- 2543
		return -- 2545
	end -- 2545
	if self.phase == "prologue-hide" then -- 2545
		self.introTick = self.introTick + 1 -- 2548
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2548
			self.phase = "prologue-wait" -- 2551
			self.phaseTick = 0 -- 2552
			self.introTick = 0 -- 2553
			self:swapToSoldier(260, 300) -- 2554
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2555
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2556
		end -- 2556
		return -- 2558
	end -- 2558
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2561
	if self.phase == "prologue-wait" then -- 2561
		child.crouch = true -- 2563
		child.h = CHILD_CROUCH_H -- 2564
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2564
			self:pickWell() -- 2566
			return -- 2567
		end -- 2567
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2567
			self.archive.museumPhase = "well_reflect" -- 2572
			self.archiveDirty = true -- 2573
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2574
			return -- 2575
		end -- 2575
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2577
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2579
		if near and input.interact.pressed then -- 2579
			self.phase = "prologue-give" -- 2581
			self.phaseTick = 0 -- 2582
			self:flashSet("递出针套", 1) -- 2583
		end -- 2583
		return -- 2585
	end -- 2585
	if self.phase == "prologue-well" then -- 2585
		self.phaseTick = self.phaseTick + 1 -- 2589
		if self.phaseTick == 12 then -- 2589
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2591
		elseif self.phaseTick >= 30 then -- 2591
			self.phase = "prologue-wait" -- 2593
			self.phaseTick = 0 -- 2594
			self.wellTaken = true -- 2595
			self.wellOpen = false -- 2596
			self.run.archive.artifactOwned = true -- 2597
			self.archiveDirty = true -- 2598
			self:emit("artifactFound", { -- 2599
				x = self.ox + self.wellX, -- 2600
				y = 0, -- 2600
				room = "prologue", -- 2600
				once = true, -- 2600
				source = self.run.source -- 2601
			}) -- 2601
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2603
			self:log("井底取到时间穿梭器") -- 2604
		end -- 2604
		return -- 2606
	end -- 2606
	if self.phase == "prologue-give" then -- 2606
		self.phaseTick = self.phaseTick + 1 -- 2609
		if self.phaseTick == 36 then -- 2609
			self:flashSet("针套递过去", 0.9) -- 2611
		elseif self.phaseTick == 108 then -- 2611
			self:flashSet("纸条塞进针套", 1) -- 2613
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2613
			self.phase = "prologue-follow" -- 2615
			self.phaseTick = 0 -- 2616
			child.crouch = false -- 2617
			child.h = CHILD_H -- 2618
			self:flashSet("她跟上了", 1.2) -- 2619
		end -- 2619
		return -- 2621
	end -- 2621
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2621
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2625
		self:requestRoom(next, "序章跟到门口") -- 2626
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2627
	end -- 2627
end -- 2474
function Play.prototype.stepStreet(self, dt, input) -- 2632
	local p = self.player -- 2633
	local c = self.partner -- 2634
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2634
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2636
		self:requestRoom(next, "两人都到街尾") -- 2637
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2638
	end -- 2638
end -- 2632
function Play.prototype.stepGate(self, dt, input) -- 2643
	local ____temp_93 -- 2644
	if self.room.story == nil then -- 2644
		____temp_93 = nil -- 2644
	else -- 2644
		____temp_93 = self.room.story.gate -- 2644
	end -- 2644
	local g = ____temp_93 -- 2644
	if g == nil then -- 2644
		return -- 2646
	end -- 2646
	local p = self.player -- 2648
	if self.phase == "gate-idle" then -- 2648
		local a = self.partner -- 2651
		local gap = g.waitX - a.x -- 2652
		if math.abs(gap) > 3 then -- 2652
			a.facing = gap > 0 and 1 or -1 -- 2654
			a.vx = a.facing * CHILD_SPEED -- 2655
			local beforeX = a.x -- 2656
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2657
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2657
				a.vy = CHILD_JUMP -- 2659
				a.onGround = false -- 2660
			end -- 2660
			self:fallY(a, dt) -- 2662
		else -- 2662
			a.vx = 0 -- 2664
			a.x = g.waitX -- 2665
		end -- 2665
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2668
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2669
		if self.gateNeedConfirm then -- 2669
			if not input.interact.held then -- 2669
				self.gateRestartArmed = true -- 2674
			end -- 2674
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2674
				self.gateNeedConfirm = false -- 2677
				self.gateRestartArmed = true -- 2678
				self.phase = "gate-hold" -- 2679
				self.gateTick = 0 -- 2680
				self.gateSpawned = 0 -- 2681
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2682
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2683
			end -- 2683
			return -- 2685
		end -- 2685
		if atWinch and atWait then -- 2685
			self.phase = "gate-hold" -- 2688
			self.gateTick = 0 -- 2689
			self.gateSpawned = 0 -- 2690
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2691
		end -- 2691
		return -- 2693
	end -- 2693
	if self.phase == "gate-hold" then -- 2693
		self.gateTick = self.gateTick + 1 -- 2696
		local marks = {0, 540, 900, 1500} -- 2698
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2698
			local idx = self.gateSpawned -- 2700
			local ____self_enemies_94 = self.enemies -- 2700
			____self_enemies_94[#____self_enemies_94 + 1] = { -- 2701
				x = self.ox + 620 + idx * 62, -- 2702
				y = 0, -- 2702
				w = 26, -- 2702
				h = 84, -- 2702
				alive = true, -- 2703
				hitT = 0, -- 2703
				warnT = 0, -- 2703
				fireCd = 90 + idx * 45 -- 2703
			} -- 2703
			self.gateSpawned = self.gateSpawned + 1 -- 2705
			self:flashSet( -- 2706
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2706
				0.9 -- 2706
			) -- 2706
		end -- 2706
		if self.gateTick == 900 then -- 2706
			self:flashSet("棚布落下", 1) -- 2709
		elseif self.gateTick == 2100 then -- 2709
			self:flashSet("门底透进冷光了", 1) -- 2711
		end -- 2711
		if self.gateTick >= g.holdTicks then -- 2711
			self:captureGateBlood() -- 2716
			self.phase = "gate-send" -- 2717
			self.phaseTick = 0 -- 2718
			self.enemies = {} -- 2720
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2721
		end -- 2721
		return -- 2723
	end -- 2723
	if self.phase == "gate-send" then -- 2723
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2726
		if near and input.interact.pressed then -- 2726
			self:commitRoute() -- 2730
			self:swapToChild(g.doorX + 30) -- 2731
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2732
			self.phaseTick = 0 -- 2733
			self.countTick = 0 -- 2734
			self.countArmed = false -- 2736
			self.countPrevMove = input.moveX -- 2737
			self:flashSet("门开了 · 送她出去", 1.8) -- 2738
		end -- 2738
		return -- 2740
	end -- 2740
	if self.phase == "gate-farewell" then -- 2740
		self.phaseTick = self.phaseTick + 1 -- 2743
		self.countPrevMove = input.moveX -- 2744
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2744
			self.phase = "gate-count" -- 2746
			self.phaseTick = 0 -- 2747
			self.countTick = 0 -- 2748
			self.countArmed = false -- 2749
		end -- 2749
		return -- 2751
	end -- 2751
	if self.phase == "gate-count" then -- 2751
		self.countTick = self.countTick + 1 -- 2754
		if self.countTick == 360 then -- 2754
			self:flashSet("门关上", 0.9) -- 2756
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2756
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2758
			if self.storyRoute == "soldier" then -- 2758
				self.phase = "gate-wait" -- 2764
				self.phaseTick = 0 -- 2765
				self.knocks = 1 -- 2766
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2767
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2769
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2770
			else -- 2770
				self:flashSet("数到二十", 2.2) -- 2772
			end -- 2772
		end -- 2772
		local prevMove = self.countPrevMove -- 2777
		self.countPrevMove = input.moveX -- 2778
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2778
			if prevMove <= 0 and input.moveX > 0 then -- 2778
				self.countArmed = true -- 2781
			end -- 2781
			if self.countArmed and input.moveX > 0 then -- 2781
				self.phase = "gate-walk" -- 2784
				self.phaseTick = 0 -- 2785
				self:flashSet("她迈出第一步", 1.4) -- 2786
				self:emit("storyExit", { -- 2787
					route = "child", -- 2787
					via = "walk", -- 2787
					countTick = self.countTick, -- 2787
					hp = self.hp, -- 2787
					maxHp = self.maxHp -- 2787
				}) -- 2787
			end -- 2787
		end -- 2787
		return -- 2790
	end -- 2790
	if self.phase == "gate-wait" then -- 2790
		self.phaseTick = self.phaseTick + 1 -- 2794
		if self.phaseTick == 12 then -- 2794
			self.knocks = 2 -- 2796
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2797
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2798
		end -- 2798
		local held = input.interact.held or self.intentGateReunionHold -- 2800
		if not held then -- 2800
			if self.handTicks > 0 then -- 2800
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2803
			end -- 2803
			self.handTicks = 0 -- 2805
			self.handArmed = true -- 2806
			return -- 2807
		end -- 2807
		if self.handArmed then -- 2807
			self.handTicks = self.handTicks + 1 -- 2810
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2810
				self.intentGateReunionHold = false -- 2812
				self.phase = "gate-hand" -- 2813
				self.phaseTick = 0 -- 2814
				self.handDone = true -- 2815
				self.tied = true -- 2816
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2817
				if not self.lineSaid then -- 2817
					self.lineSaid = true -- 2819
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2820
				end -- 2820
				self:flashSet("我们走吧。", 3) -- 2822
			end -- 2822
		end -- 2822
		return -- 2825
	end -- 2825
	if self.phase == "gate-hand" then -- 2825
		self.phaseTick = self.phaseTick + 1 -- 2829
		if self.phaseTick == 30 then -- 2829
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2831
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2831
			self:emit("storyExit", { -- 2833
				route = "soldier", -- 2833
				via = "hand", -- 2833
				handTicks = self.handTicks, -- 2833
				hp = self.hp, -- 2833
				maxHp = self.maxHp -- 2833
			}) -- 2833
			self:requestRoom("gatepath", "牵手同行") -- 2834
		end -- 2834
		return -- 2836
	end -- 2836
	if self.phase == "gate-walk" then -- 2836
		if self.player.x >= g.exitX then -- 2836
			self:requestRoom("outside", "走出城门") -- 2841
			self:flashSet("出城门 · 城外", 1.4) -- 2842
		end -- 2842
	end -- 2842
end -- 2643
function Play.prototype.captureGateBlood(self) -- 2851
	self.hpAtGate = self.hp -- 2852
	self.maxHpAtGate = self.maxHp -- 2853
end -- 2851
function Play.prototype.commitRoute(self) -- 2860
	if self.storySettled then -- 2860
		return -- 2862
	end -- 2862
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2864
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2865
	self.hpAtGate = hp -- 2866
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2867
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2868
	self.storySettled = true -- 2869
	self.sessionDirty = true -- 2870
	self:emit("storyRouteLocked", { -- 2871
		route = self.storyRoute, -- 2872
		hp = self.hp, -- 2872
		maxHp = self.maxHp, -- 2872
		hpAtGate = self.hpAtGate, -- 2873
		maxHpAtGate = self.maxHpAtGate -- 2873
	}) -- 2873
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2875
end -- 2860
function Play.prototype.syncStory(self) -- 2879
	local s = self.run.story -- 2880
	if s == nil then -- 2880
		return -- 2882
	end -- 2882
	s.hp = self.hp -- 2884
	s.maxHp = self.maxHp -- 2885
	s.route = self.storyRoute -- 2886
	s.settled = self.storySettled -- 2887
	s.hpAtGate = self.hpAtGate -- 2888
	s.maxHpAtGate = self.maxHpAtGate -- 2889
	s.handDone = self.handDone -- 2890
	s.lineSaid = self.lineSaid -- 2891
	s.tied = self.tied -- 2892
	s.carry = self.carryOn -- 2893
	s.museumReturn = self.museumReturn -- 2894
	s.escortDone = self.escortDone -- 2895
	s.craftedWeapon = self.run.story.craftedWeapon -- 2896
	s.equippedWeapon = self.equippedWeapon -- 2897
	s.ending = self.run.story.ending -- 2898
	if self.room.key == "gate" then -- 2898
		s.phase = self.phase -- 2900
		s.countTick = self.countTick -- 2901
		s.phaseTick = self.phaseTick -- 2902
		s.handTicks = self.handTicks -- 2903
	end -- 2903
	if self.room.key == "prologue" then -- 2903
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2903
			s.phase = self.phase -- 2908
			s.phaseTick = self.phaseTick -- 2909
		end -- 2909
	end -- 2909
	if self.room.key == "tower" then -- 2909
		if self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2909
			s.phase = self.phase -- 2915
			s.phaseTick = self.phaseTick -- 2916
		end -- 2916
	end -- 2916
end -- 2879
function Play.prototype.stepGatePath(self) -- 2922
	local ____temp_95 -- 2923
	if self.room.story == nil then -- 2923
		____temp_95 = nil -- 2923
	else -- 2923
		____temp_95 = self.room.story.gatepath -- 2923
	end -- 2923
	local gp = ____temp_95 -- 2923
	if self.phase == "gatepath-start" then -- 2923
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2923
			self.carryOn = true -- 2926
			self.phase = "gatepath-carry" -- 2927
			self.phaseTick = 0 -- 2928
			self.pathDone = true -- 2929
			self.escortDone = false -- 2930
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2931
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2932
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2933
		end -- 2933
		return -- 2935
	end -- 2935
	if self.phase == "gatepath-carry" then -- 2935
		self.phaseTick = self.phaseTick + 1 -- 2938
		if self.phaseTick == 20 then -- 2938
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2940
		end -- 2940
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2940
			self:requestRoom(gp.next, "背负进首战") -- 2943
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2944
		end -- 2944
	end -- 2944
end -- 2922
function Play.prototype.carryPose(self) -- 2953
	local p = self.player -- 2954
	local a = self.partner -- 2955
	a.alive = true -- 2956
	a.x = p.x - p.facing * 12 -- 2957
	a.y = p.y + 26 -- 2958
	a.depth = p.depth -- 2959
	a.vx = p.vx -- 2960
	a.vy = 0 -- 2961
	a.onGround = true -- 2962
	a.crouch = false -- 2963
	a.h = CHILD_CROUCH_H -- 2964
	a.facing = p.facing -- 2965
end -- 2953
function Play.prototype.stepMuseum(self, dt, input) -- 2973
	self.partner.alive = false -- 2974
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 2975
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 2978
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 2979
	local intentTarget = self.pendingMuseumIntentTarget -- 2980
	self.pendingMuseumIntentTarget = "" -- 2981
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 2982
	if self.phase == "museum-cabinet" then -- 2982
		if atCase and interactHit or intentTarget == "cabinet" then -- 2982
			self.phase = "museum-hall" -- 2985
			self.phaseTick = 0 -- 2986
			if self:canPersistProgress() then -- 2986
				self.archive.museumPhase = "hall_walk" -- 2988
				self.archiveDirty = true -- 2989
			end -- 2989
			self:emit( -- 2991
				"museumStep", -- 2991
				{ -- 2991
					step = "cabinet", -- 2991
					x = self.ox + mu.cabinetX, -- 2991
					persisted = self:canPersistProgress() -- 2991
				} -- 2991
			) -- 2991
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 2992
		end -- 2992
		return -- 2994
	end -- 2994
	if self.phase == "museum-hall" then -- 2994
		if intentTarget == "lamp_direct" and nearLamp then -- 2994
			self:emit( -- 2998
				"museumStep", -- 2998
				{ -- 2998
					step = "hall", -- 2998
					x = self.ox + mu.hallX, -- 2998
					persisted = self:canPersistProgress() -- 2998
				} -- 2998
			) -- 2998
			self.phase = "museum-return" -- 2999
			self.phaseTick = 0 -- 3000
			if self:canPersistProgress() then -- 3000
				self.archive.museumPhase = "return_cabinet" -- 3002
				self.archiveDirty = true -- 3003
			end -- 3003
			self:emit( -- 3005
				"museumStep", -- 3005
				{ -- 3005
					step = "lamp", -- 3005
					x = self.ox + mu.lampX, -- 3005
					persisted = self:canPersistProgress() -- 3005
				} -- 3005
			) -- 3005
			self:flashSet("灯 · 转向西窗", 1.8) -- 3006
			return -- 3007
		end -- 3007
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3007
			self.phase = "museum-lamp" -- 3010
			self.phaseTick = 0 -- 3011
			if self:canPersistProgress() then -- 3011
				self.archive.museumPhase = "lamp_turn" -- 3013
				self.archiveDirty = true -- 3014
			end -- 3014
			self:emit( -- 3016
				"museumStep", -- 3016
				{ -- 3016
					step = "hall", -- 3016
					x = self.ox + mu.hallX, -- 3016
					persisted = self:canPersistProgress() -- 3016
				} -- 3016
			) -- 3016
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3017
		end -- 3017
		return -- 3019
	end -- 3019
	if self.phase == "museum-lamp" then -- 3019
		if nearLamp and interactHit then -- 3019
			self.phase = "museum-return" -- 3023
			self.phaseTick = 0 -- 3024
			if self:canPersistProgress() then -- 3024
				self.archive.museumPhase = "return_cabinet" -- 3026
				self.archiveDirty = true -- 3027
			end -- 3027
			self:emit( -- 3029
				"museumStep", -- 3029
				{ -- 3029
					step = "lamp", -- 3029
					x = self.ox + mu.lampX, -- 3029
					persisted = self:canPersistProgress() -- 3029
				} -- 3029
			) -- 3029
			self:flashSet("灯 · 转向西窗", 1.8) -- 3030
		end -- 3030
		return -- 3032
	end -- 3032
	if self.phase == "museum-return" then -- 3032
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3032
			self.phase = "museum-knock" -- 3036
			self.phaseTick = 0 -- 3037
			self:emit( -- 3038
				"museumStep", -- 3038
				{ -- 3038
					step = "knock", -- 3038
					count = 1, -- 3038
					x = self.ox + mu.cabinetX, -- 3038
					persisted = self:canPersistProgress() -- 3038
				} -- 3038
			) -- 3038
			self:flashSet("回柜边 · 第一下", 0.8) -- 3039
		end -- 3039
		return -- 3041
	end -- 3041
	if self.phase == "museum-knock" then -- 3041
		self.phaseTick = self.phaseTick + 1 -- 3044
		if self.phaseTick == 8 then -- 3044
			self:emit( -- 3046
				"museumStep", -- 3046
				{ -- 3046
					step = "knock", -- 3046
					count = 2, -- 3046
					x = self.ox + mu.cabinetX, -- 3046
					persisted = self:canPersistProgress() -- 3046
				} -- 3046
			) -- 3046
			self:flashSet("回柜边 · 第二下", 0.8) -- 3047
		elseif self.phaseTick >= 36 then -- 3047
			self.phase = "museum-done" -- 3049
			self.phaseTick = 0 -- 3050
			if self:canPersistProgress() then -- 3050
				self.archive.museumSeen = true -- 3052
				self.archive.museumPhase = "done" -- 3053
				self.archiveDirty = true -- 3054
			end -- 3054
			self:emit( -- 3056
				"museumDone", -- 3056
				{ -- 3056
					steps = 4, -- 3056
					museumSeen = self.archive.museumSeen, -- 3056
					persisted = self:canPersistProgress() -- 3056
				} -- 3056
			) -- 3056
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3057
			self:log("博物馆 · 回柜边") -- 3058
		end -- 3058
		return -- 3060
	end -- 3060
	if interactHit then -- 3060
		self.museumReturn = true -- 3063
		self:requestRoom("prologue", "回柜边") -- 3064
	end -- 3064
end -- 2973
function Play.prototype.openTowerDoor(self) -- 3068
	self.towerDoorOpen = true -- 3069
	do -- 3069
		local i = 0 -- 3070
		while i < #self.boxes do -- 3070
			if self.boxes[i + 1].id == "tower_door" then -- 3070
				self.boxes[i + 1].hidden = true -- 3072
			end -- 3072
			i = i + 1 -- 3070
		end -- 3070
	end -- 3070
	self.run.story.segments.tower_door = true -- 3075
end -- 3068
function Play.prototype.stepTower(self, dt, input) -- 3078
	local ____temp_96 -- 3079
	if self.room.story == nil then -- 3079
		____temp_96 = nil -- 3079
	else -- 3079
		____temp_96 = self.room.story.tower -- 3079
	end -- 3079
	local t = ____temp_96 -- 3079
	if t == nil then -- 3079
		return -- 3081
	end -- 3081
	if self.storyRoute == "soldier" and self.partner.alive then -- 3081
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3085
		local gap = targetX - self.partner.x -- 3086
		if math.abs(gap) > 2 then -- 3086
			local dir = gap > 0 and 1 or -1 -- 3088
			local stepDist = math.min( -- 3089
				math.abs(gap), -- 3089
				SOLDIER_SPEED * dt -- 3089
			) -- 3089
			self.partner.facing = dir -- 3090
			self.partner.vx = dir * SOLDIER_SPEED -- 3091
			local ____self_partner_97, ____x_98 = self.partner, "x" -- 3091
			____self_partner_97[____x_98] = ____self_partner_97[____x_98] + dir * stepDist -- 3092
		else -- 3092
			self.partner.vx = 0 -- 3094
			self.partner.facing = 1 -- 3095
		end -- 3095
	end -- 3095
	if self.phase == "tower-wait" then -- 3095
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3099
		if near and input.interact.pressed then -- 3099
			self.phase = "tower-knock" -- 3101
			self.phaseTick = 0 -- 3102
			self.knocks = 1 -- 3103
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3104
			self:flashSet("叩两下 · 第一声", 0.6) -- 3105
		end -- 3105
		return -- 3107
	end -- 3107
	if self.phase == "tower-knock" then -- 3107
		self.phaseTick = self.phaseTick + 1 -- 3110
		if self.phaseTick == 12 then -- 3110
			self.knocks = 2 -- 3112
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3113
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3114
		elseif self.phaseTick >= t.knockTicks then -- 3114
			self:openTowerDoor() -- 3116
			self.phase = "tower-enter" -- 3117
			self.phaseTick = 0 -- 3118
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3119
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3120
		end -- 3120
		return -- 3122
	end -- 3122
	if self.phase == "tower-enter" then -- 3122
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3122
			self.phase = "tower-desk" -- 3126
			self.phaseTick = 0 -- 3127
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3128
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3129
		end -- 3129
		return -- 3131
	end -- 3131
	if self.phase == "tower-desk" then -- 3131
		local deskX = self.ox + 605 -- 3134
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3135
		if not near or not input.interact.held then -- 3135
			self.deskHold = 0 -- 3137
			return -- 3138
		end -- 3138
		self.deskHold = self.deskHold + 1 -- 3140
		if self.deskHold == 12 then -- 3140
			self:flashSet("针套 · 放在桌上", 1) -- 3142
		elseif self.deskHold == 24 then -- 3142
			self:flashSet("指南针 · 压住纸条", 1) -- 3144
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3144
			self.towerHanded = true -- 3146
			self.deskHold = 0 -- 3147
			self.run.story.segments.tower_handover = true -- 3148
			self.phase = "tower-given" -- 3149
			self.phaseTick = 0 -- 3150
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3151
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3156
		end -- 3156
		return -- 3158
	end -- 3158
	if self.phase == "tower-given" then -- 3158
		local soldier = self.storyRoute == "soldier" -- 3163
		self.phaseTick = self.phaseTick + 1 -- 3164
		if self.phaseTick == 60 then -- 3164
			self.endingLines = soldier and ({"小满", "周戍"}) or ({"小满", ""}) -- 3166
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3167
		elseif self.phaseTick == 120 then -- 3167
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3169
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3169
			self.phase = "tower-end" -- 3171
			self.phaseTick = 0 -- 3172
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3173
			if not self.run.finished then -- 3173
				self.run.finished = true -- 3175
				local ending = soldier and "reunion" or "lamp" -- 3176
				self.run.story.ending = ending -- 3177
				local ____soldier_99 -- 3180
				if soldier then -- 3180
					____soldier_99 = self.run.story.segments.escort5 == true -- 3181
				else -- 3181
					____soldier_99 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3182
				end -- 3182
				local played = ____soldier_99 -- 3180
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3183
				if official then -- 3183
					if soldier then -- 3183
						self.run.archive.soldierCleared = true -- 3187
					else -- 3187
						self.run.archive.childCleared = true -- 3189
					end -- 3189
					self.archiveDirty = true -- 3191
				end -- 3191
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3193
				self:emit("endingReached", { -- 3194
					route = soldier and "soldier" or "child", -- 3195
					ending = ending, -- 3196
					official = official, -- 3197
					source = self.run.source, -- 3198
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3199
					childCleared = self.run.archive.childCleared, -- 3200
					soldierCleared = self.run.archive.soldierCleared, -- 3201
					artifactOwned = self.run.archive.artifactOwned, -- 3202
					equipped = self.equippedWeapon -- 3203
				}) -- 3203
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3205
			end -- 3205
		end -- 3205
		return -- 3208
	end -- 3208
	self.phaseTick = self.phaseTick + 1 -- 3210
	local held = input.interact.held or input.retry.held -- 3211
	if self.towerEndMustRelease then -- 3211
		if not held then -- 3211
			self.towerEndMustRelease = false -- 3214
		end -- 3214
		return -- 3216
	end -- 3216
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3218
	if self.phaseTick < waitTicks then -- 3218
		if input.interact.pressed or input.retry.pressed then -- 3218
			self.towerEndMustRelease = held -- 3221
		end -- 3221
		return -- 3223
	end -- 3223
	if input.interact.pressed or input.retry.pressed then -- 3223
		self.restartStory = true -- 3227
		self:requestRoom("prologue", "片尾再玩") -- 3228
		self:flashSet("回到序章", 1.4) -- 3229
	end -- 3229
end -- 3078
function Play.prototype.stepChase(self, dt, input) -- 3234
	if self.caughtT > 0 then -- 3234
		self.caughtT = self.caughtT - dt -- 3236
		if self.caughtT <= 0 then -- 3236
			self:recoverFromCaught() -- 3238
		end -- 3238
		return -- 3240
	end -- 3240
	if self.room.key == "village" then -- 3240
		self:stepScavChase() -- 3243
	elseif self.room.key == "forest" then -- 3243
		self:stepForestRoute() -- 3245
		self:stepDog(dt) -- 3246
		if self.player.x >= self.ox + 1450 then -- 3246
			self:requestRoom("tower", "到林缘北塔") -- 3249
			self:flashSet("林缘 · 北塔", 1.4) -- 3250
		end -- 3250
	end -- 3250
end -- 3234
function Play.prototype.stepScavChase(self) -- 3256
	local s = self.room.scavenger -- 3257
	if s == nil then -- 3257
		return -- 3259
	end -- 3259
	local p = self.player -- 3261
	if self.passed and p.x > self.ox + 440 then -- 3261
		if self.scavChase then -- 3261
			self.scavChase = false -- 3265
			self.scavState = "back" -- 3266
			self.scavT = 0 -- 3267
		end -- 3267
		return -- 3269
	end -- 3269
	local dx = p.x - self.scavX -- 3271
	local dist = math.abs(dx) -- 3272
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3273
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3274
	if not self.scavChase then -- 3274
		if visible then -- 3274
			self.scavSee = self.scavSee + 1 -- 3277
			if self.scavSee >= 24 then -- 3277
				self.scavChase = true -- 3279
				self.scavState = "chase" -- 3280
				self.scavTargetX = p.x -- 3281
				self:flashSet("他看见你了", 1.2) -- 3282
			end -- 3282
		else -- 3282
			self.scavSee = 0 -- 3285
		end -- 3285
		return -- 3287
	end -- 3287
	if hidden then -- 3287
		self.scavSee = 0 -- 3291
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3292
		self.scavT = self.scavT - 1 -- 3293
		if self.scavT <= 0 then -- 3293
			self.scavChase = false -- 3295
			self.scavState = "patrol" -- 3296
			self:flashSet("他失去了目标", 1) -- 3297
		end -- 3297
		return -- 3299
	end -- 3299
	local dir = p.x > self.scavX and 1 or -1 -- 3302
	self.scavX = self.scavX + dir * 96 / 60 -- 3303
	if math.abs(p.x - self.scavX) < 18 and math.abs(p.y - s.y) < 40 then -- 3303
		self:caught() -- 3305
		return -- 3306
	end -- 3306
end -- 3256
function Play.prototype.stepDog(self, dt) -- 3311
	local ____temp_100 -- 3312
	if self.room.story == nil then -- 3312
		____temp_100 = nil -- 3312
	else -- 3312
		____temp_100 = self.room.story.dog -- 3312
	end -- 3312
	local dog = ____temp_100 -- 3312
	if dog == nil then -- 3312
		return -- 3314
	end -- 3314
	local p = self.player -- 3316
	local ox = self.ox -- 3317
	local dist = math.abs(p.x - self.dogX) -- 3318
	local inBurrowCover = p.crouch and p.x >= ox + 300 and p.x <= ox + 460 -- 3319
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3320
	local sheltered = inBurrowCover or inBrushCover -- 3324
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3325
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3326
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3327
	if self.dogState == "patrol" then -- 3327
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3329
		if self.dogX < dog.x0 then -- 3329
			self.dogX = dog.x0 -- 3331
			self.dogDir = 1 -- 3332
		elseif self.dogX > dog.x1 then -- 3332
			self.dogX = dog.x1 -- 3334
			self.dogDir = -1 -- 3335
		end -- 3335
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3337
		local twigOffsets = {235, 455, 865, 1115} -- 3338
		local nearTwig = false -- 3339
		local ti = 0 -- 3340
		do -- 3340
			ti = 0 -- 3341
			while ti < #twigOffsets do -- 3341
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3341
					nearTwig = true -- 3343
					break -- 3344
				end -- 3344
				ti = ti + 1 -- 3341
			end -- 3341
		end -- 3341
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3347
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3347
			self.dogState = "ear" -- 3349
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3350
			self.dogTargetX = p.x -- 3351
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3352
		end -- 3352
		return -- 3354
	end -- 3354
	if self.dogState == "ear" then -- 3354
		if sheltered then -- 3354
			self.dogState = "sniff" -- 3358
			self.dogT = 45 -- 3359
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3360
			return -- 3361
		end -- 3361
		self.dogT = self.dogT - 1 -- 3363
		if self.dogT <= 0 then -- 3363
			self.dogState = "chase" -- 3365
			self.dogTargetX = p.x -- 3366
			self:flashSet("狗追来了", 1.4) -- 3367
		end -- 3367
		return -- 3369
	end -- 3369
	if self.dogState == "chase" then -- 3369
		local dir = p.x > self.dogX and 1 or -1 -- 3372
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3373
		if not sheltered and math.abs(p.x - self.dogX) < 18 and math.abs(p.y) < 40 then -- 3373
			self:caught() -- 3375
			self.dogState = "sniff" -- 3376
			self.dogT = 60 -- 3377
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3377
			self.dogState = "sniff" -- 3379
			self.dogT = 60 -- 3380
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3381
		end -- 3381
		return -- 3383
	end -- 3383
	if self.dogState == "sniff" then -- 3383
		self.dogT = self.dogT - 1 -- 3386
		if self.dogT <= 0 then -- 3386
			self.dogState = "back" -- 3388
		end -- 3388
		return -- 3390
	end -- 3390
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3393
	self.dogX = self.dogX + dir * dog.speed * dt -- 3394
	if math.abs(self.dogX - dog.x0) < 2 then -- 3394
		self.dogX = dog.x0 -- 3396
		self.dogState = "patrol" -- 3397
	end -- 3397
end -- 3311
function Play.prototype.stepForestRoute(self) -- 3402
	local p = self.player -- 3403
	local ox = self.ox -- 3404
	if self.forestPath == "" then -- 3404
		if p.crouch and p.x >= ox + 300 and p.x <= ox + 380 then -- 3404
			self.forestPath = "burrow" -- 3407
			self.run.story.segments.forest_burrow = true -- 3408
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3409
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3410
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3410
			self.forestPath = "ditch" -- 3412
			self.run.story.segments.forest_ditch = true -- 3413
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3414
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3415
		end -- 3415
	end -- 3415
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3415
		self.waterSeen = true -- 3419
		self.run.story.segments.water_lantern = true -- 3420
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3421
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3422
	end -- 3422
end -- 3402
function Play.prototype.caught(self) -- 3426
	self.caughtT = 1 -- 3427
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3428
end -- 3426
function Play.prototype.recoverFromCaught(self) -- 3432
	local p = self.player -- 3433
	p.x = self.ox + 140 -- 3434
	p.y = 0 -- 3435
	p.vy = 0 -- 3436
	p.vx = 0 -- 3437
	p.onGround = true -- 3438
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3438
		self.scavX = self.room.scavenger.x0 -- 3440
		self.scavState = "patrol" -- 3441
		self.scavSee = 0 -- 3442
		self.scavChase = false -- 3443
		self.scavT = 0 -- 3444
	end -- 3444
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3444
		self.dogX = self.room.story.dog.x0 -- 3447
		self.dogState = "patrol" -- 3448
		self.dogT = 0 -- 3449
	end -- 3449
	self.cam.x = p.x -- 3451
	self.cam.y = p.y + CAM_LOOK_UP -- 3452
	self:flashSet("回到安全点", 1.2) -- 3453
end -- 3432
function Play.prototype.updateGate(self) -- 3457
	if self.room.key ~= "checkpoint" then -- 3457
		self.gateOpen = false -- 3459
		return -- 3460
	end -- 3460
	local function inZone(x) -- 3462
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3462
	end -- 3462
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3463
end -- 3457
function Play.prototype.addItem(self, kind) -- 3469
	local inv = self.run.inventory -- 3470
	if kind == "shield" then -- 3470
		if inv.shield >= TOOL_CAP then -- 3470
			return false -- 3473
		end -- 3473
		inv.shield = inv.shield + 1 -- 3475
		return true -- 3476
	end -- 3476
	if kind == "wedge" then -- 3476
		if inv.wedge >= CONSUMABLE_CAP then -- 3476
			return false -- 3480
		end -- 3480
		inv.wedge = inv.wedge + 1 -- 3482
		return true -- 3483
	end -- 3483
	if kind == "ammo" then -- 3483
		if inv.ammo >= CONSUMABLE_CAP then -- 3483
			return false -- 3487
		end -- 3487
		inv.ammo = inv.ammo + 1 -- 3489
		return true -- 3490
	end -- 3490
	if kind == "scrap" then -- 3490
		inv.scrap = inv.scrap + 1 -- 3494
		return true -- 3495
	end -- 3495
	if kind == "wood" then -- 3495
		inv.wood = inv.wood + 1 -- 3498
		return true -- 3499
	end -- 3499
	if kind == "bell" then -- 3499
		inv.bell = inv.bell + 1 -- 3502
		return true -- 3503
	end -- 3503
	if kind == "pass" then -- 3503
		inv.pass = inv.pass + 1 -- 3506
		return true -- 3507
	end -- 3507
	if kind == "quickbelt" then -- 3507
		inv.quickbelt = inv.quickbelt + 1 -- 3510
		return true -- 3511
	end -- 3511
	return false -- 3513
end -- 3469
function Play.prototype.findBox(self, id) -- 3516
	local i = 0 -- 3517
	do -- 3517
		i = 0 -- 3518
		while i < #self.boxes do -- 3518
			if self.boxes[i + 1].id == id then -- 3518
				return self.boxes[i + 1] -- 3520
			end -- 3520
			i = i + 1 -- 3518
		end -- 3518
	end -- 3518
	return nil -- 3523
end -- 3516
function Play.prototype.findWedgeTarget(self) -- 3527
	local best = nil -- 3528
	local bestD = 0 -- 3529
	local i = 0 -- 3530
	do -- 3530
		i = 0 -- 3531
		while i < #self.boxes do -- 3531
			do -- 3531
				local b = self.boxes[i + 1] -- 3532
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3532
					goto __continue538 -- 3534
				end -- 3534
				if not self:nearBox(b, 26) then -- 3534
					goto __continue538 -- 3537
				end -- 3537
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3539
				if best == nil or d < bestD then -- 3539
					best = b -- 3541
					bestD = d -- 3542
				end -- 3542
			end -- 3542
			::__continue538:: -- 3542
			i = i + 1 -- 3531
		end -- 3531
	end -- 3531
	return best -- 3545
end -- 3527
function Play.prototype.stepCraft(self, input) -- 3553
	local inv = self.run.inventory -- 3554
	local required = math.max( -- 3555
		6, -- 3555
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3555
	) -- 3555
	if self.craftT > 0 then -- 3555
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3555
			self.craftT = 0 -- 3559
			self:flashSet("制作中断", 0.8) -- 3560
			return true -- 3561
		end -- 3561
		self.craftT = self.craftT + 1 -- 3563
		if self.craftT >= required then -- 3563
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3563
				inv.scrap = inv.scrap - 1 -- 3566
				inv.wedge = inv.wedge + 1 -- 3567
				self:flashSet("制得木楔", 1.2) -- 3568
				self:log("制木楔") -- 3569
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3570
			end -- 3570
			self.craftT = 0 -- 3572
		end -- 3572
		return true -- 3574
	end -- 3574
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3574
		self.craftT = 1 -- 3577
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3578
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3579
		return true -- 3580
	end -- 3580
	return false -- 3582
end -- 3553
function Play.prototype.nearBox(self, b, reach) -- 3585
	local p = self.player -- 3586
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3587
end -- 3585
function Play.prototype.findInteract(self) -- 3593
	local p = self.player -- 3594
	local best = nil -- 3595
	local bestD = 1000000000 -- 3596
	local i = 0 -- 3597
	do -- 3597
		i = 0 -- 3598
		while i < #self.boxes do -- 3598
			do -- 3598
				local b = self.boxes[i + 1] -- 3599
				if b.interact == nil or b.broken == true then -- 3599
					goto __continue551 -- 3601
				end -- 3601
				if not self:nearBox(b, b.interact.reach or 27) then -- 3601
					goto __continue551 -- 3604
				end -- 3604
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3606
				if d < bestD then -- 3606
					bestD = d -- 3608
					best = b -- 3609
				end -- 3609
			end -- 3609
			::__continue551:: -- 3609
			i = i + 1 -- 3598
		end -- 3598
	end -- 3598
	return best -- 3612
end -- 3593
function Play.prototype.stepCampaign(self, dt, input) -- 3616
	local wr = self.room -- 3617
	local p = self.player -- 3618
	if self.reloadT > 0 then -- 3618
		self.reloadT = self.reloadT - 1 -- 3620
	end -- 3620
	if self.bracedShield ~= nil then -- 3620
		self.bracedShield.x = p.x + p.facing * 26 -- 3624
		self.bracedShield.y = p.y -- 3625
		local shBox = __TS__ArrayFind( -- 3626
			self.boxes, -- 3626
			function(____, b) return b.id == "braced_shield" end -- 3626
		) -- 3626
		if shBox ~= nil then -- 3626
			shBox.x0 = self.bracedShield.x - 15 -- 3628
			shBox.x1 = self.bracedShield.x + 15 -- 3629
			shBox.y0 = self.bracedShield.y -- 3630
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3631
		end -- 3631
	end -- 3631
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3631
		self.run.route = "drygoods" -- 3637
		self.run.joined = false -- 3638
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3639
		self:log("转布行线") -- 3640
	end -- 3640
	if wr.key == "escort3" then -- 3640
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3645
		if nearBench and input.interact.pressed then -- 3645
			self:openCraftBench() -- 3647
			return -- 3648
		end -- 3648
		local ____temp_103 = self.storyRoute == "soldier" -- 3650
		if ____temp_103 then -- 3650
			local ____opt_101 = self.run.story.talents -- 3650
			____temp_103 = (____opt_101 and ____opt_101.deferred) == true -- 3650
		end -- 3650
		if ____temp_103 and p.x >= wr.minX + 940 then -- 3650
			self:triggerDeferredEscort3Draft() -- 3651
		end -- 3651
	end -- 3651
	local i = 0 -- 3655
	do -- 3655
		i = 0 -- 3656
		while i < #self.pickups do -- 3656
			do -- 3656
				local pk = self.pickups[i + 1] -- 3657
				if self.run.taken[pk.id] == true then -- 3657
					goto __continue565 -- 3659
				end -- 3659
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3661
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3662
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3662
					if not self:addItem(pk.kind) then -- 3662
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3666
						self:log("满包拒绝 " .. pk.kind) -- 3667
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3668
						goto __continue565 -- 3669
					end -- 3669
					self.run.taken[pk.id] = true -- 3671
					self:flashSet("拾取 " .. pk.label, 1) -- 3672
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3673
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3674
				end -- 3674
			end -- 3674
			::__continue565:: -- 3674
			i = i + 1 -- 3656
		end -- 3656
	end -- 3656
	self.calmConsumed = false -- 3678
	local ____temp_109 = self.partner.alive and self.run.joined -- 3679
	if ____temp_109 then -- 3679
		local ____opt_104 = self.room.campaign -- 3679
		local ____temp_108 = (____opt_104 and ____opt_104.chapter) == "S" -- 3680
		if not ____temp_108 then -- 3680
			local ____opt_106 = self.room.campaign -- 3680
			____temp_108 = (____opt_106 and ____opt_106.chapter) == "C" -- 3680
		end -- 3680
		____temp_109 = ____temp_108 -- 3679
	end -- 3679
	if ____temp_109 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3679
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3682
		local hadK1 = self.escort.knock1 -- 3683
		local hadK2 = self.escort.knock2 -- 3684
		self.calmConsumed = self.escort:update( -- 3685
			input, -- 3685
			p.x, -- 3685
			p.facing, -- 3685
			self.partner.x, -- 3685
			dist -- 3685
		) -- 3685
		if not hadK1 and self.escort.knock1 then -- 3685
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3687
		end -- 3687
		if not hadK2 and self.escort.knock2 then -- 3687
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3690
		end -- 3690
		self.partner.crouch = self.escort.crouchPose -- 3692
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3693
	end -- 3693
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3693
		self:campaignInteract() -- 3696
	end -- 3696
	self:stepCampaignCart(dt, input) -- 3698
	self:stepCampaignGoal() -- 3699
	self:campaignCheckpoint() -- 3700
end -- 3616
function Play.prototype.campaignCheckpoint(self) -- 3704
	local i = 0 -- 3705
	do -- 3705
		i = 0 -- 3706
		while i < #self.room.marks do -- 3706
			do -- 3706
				local m = self.room.marks[i + 1] -- 3707
				if m.kind ~= 0 then -- 3707
					goto __continue575 -- 3709
				end -- 3709
				local dx = self.player.x - m.x -- 3711
				local dy = self.player.y - m.y -- 3712
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3712
					self.checkpoint = m.x -- 3714
					self:captureCheckpoint(m.x) -- 3715
					self:flashSet("检查点", 1) -- 3716
				end -- 3716
			end -- 3716
			::__continue575:: -- 3716
			i = i + 1 -- 3706
		end -- 3706
	end -- 3706
end -- 3704
function Play.prototype.campaignInteract(self) -- 3722
	local b = self:findInteract() -- 3723
	if b ~= nil then -- 3723
		self:useInteract(b) -- 3725
		return -- 3726
	end -- 3726
	local inv = self.run.inventory -- 3728
	if inv.wedge > 0 then -- 3728
		local w = self:findWedgeTarget() -- 3730
		if w ~= nil then -- 3730
			local ____opt_110 = w.breakable -- 3730
			local extraHp = (____opt_110 and ____opt_110.wedgeHp or 1) + self:talentRank("salvage") -- 3732
			if w.breakable ~= nil then -- 3732
				local ____w_breakable_112, ____hp_113 = w.breakable, "hp" -- 3732
				____w_breakable_112[____hp_113] = ____w_breakable_112[____hp_113] + extraHp -- 3734
			end -- 3734
			inv.wedge = inv.wedge - 1 -- 3736
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3737
			self:flashSet( -- 3739
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3739
				1.2 -- 3739
			) -- 3739
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3740
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3741
			return -- 3742
		end -- 3742
		if self:isEscortRoom() then -- 3742
			local p = self.player -- 3745
			local wx = math.max( -- 3746
				self.room.minX + 64, -- 3746
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3746
			) -- 3746
			local hp = 1 + self:talentRank("salvage") -- 3747
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3748
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3749
			local ____self_boxes_114 = self.boxes -- 3749
			____self_boxes_114[#____self_boxes_114 + 1] = { -- 3750
				x0 = wx - 12, -- 3751
				x1 = wx + 12, -- 3752
				y0 = p.y, -- 3753
				y1 = p.y + 48, -- 3754
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3755
				label = "立起的木楔掩体", -- 3756
				id = wid, -- 3757
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3758
			} -- 3758
			inv.wedge = inv.wedge - 1 -- 3760
			self:flashSet( -- 3761
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3761
				1.2 -- 3761
			) -- 3761
			self:log("立木楔掩体") -- 3762
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3763
			return -- 3764
		end -- 3764
	end -- 3764
	if inv.ammo > 0 and self.reloadT > 0 then -- 3764
		self.reloadT = 0 -- 3769
		self:closeReloadPuzzle() -- 3770
		inv.ammo = inv.ammo - 1 -- 3771
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3772
		self:log("用备用弹包") -- 3773
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3774
		return -- 3775
	end -- 3775
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3777
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3777
		local p = self.player -- 3781
		local shHp = 1 + self:talentRank("salvage") -- 3782
		self.bracedShield = { -- 3783
			x = p.x + p.facing * 26, -- 3783
			y = p.y, -- 3783
			w = 30, -- 3783
			h = 64, -- 3783
			hp = shHp -- 3783
		} -- 3783
		local ____self_boxes_115 = self.boxes -- 3783
		____self_boxes_115[#____self_boxes_115 + 1] = { -- 3784
			x0 = self.bracedShield.x - 15, -- 3785
			x1 = self.bracedShield.x + 15, -- 3785
			y0 = p.y, -- 3786
			y1 = p.y + 64, -- 3786
			depth = {min = -46, max = 46}, -- 3786
			label = "架起的残盾", -- 3786
			id = "braced_shield", -- 3786
			soft = true -- 3787
		} -- 3787
		inv.shield = inv.shield - 1 -- 3789
		self:flashSet( -- 3790
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3790
			1.2 -- 3790
		) -- 3790
		self:log("架残盾") -- 3791
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3792
		return -- 3793
	end -- 3793
	if inv.pass > 0 and self.run.joined == false then -- 3793
		inv.pass = inv.pass - 1 -- 3796
		self.run.joined = true -- 3797
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3798
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3799
		return -- 3800
	end -- 3800
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3802
end -- 3722
function Play.prototype.useInteract(self, b) -- 3805
	local kind = b.interact == nil and "" or b.interact.kind -- 3806
	local wr = self.room -- 3807
	if kind == "open_board" then -- 3807
		b.broken = true -- 3809
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3810
		for ____, cover in ipairs(self.boxes) do -- 3811
			if cover.id == "s2_board_cover" then -- 3811
				cover.broken = false -- 3813
				cover.hidden = false -- 3814
			end -- 3814
		end -- 3814
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3817
		self.run.joined = true -- 3818
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3819
		self:log("放下窗板") -- 3820
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3821
		return -- 3822
	end -- 3822
	if kind == "lower_curtain" then -- 3822
		for ____, curtain in ipairs(self.boxes) do -- 3825
			if curtain.id == "c2_curtain" then -- 3825
				curtain.broken = false -- 3827
				curtain.hidden = false -- 3828
			end -- 3828
		end -- 3828
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3831
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3832
		self:log("放下木帘") -- 3833
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3834
		return -- 3835
	end -- 3835
	if kind == "raise_latch" then -- 3835
		if wr.key == "c2-granary" and not self.cartDocked then -- 3835
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3839
			return -- 3840
		end -- 3840
		b.broken = true -- 3842
		self.objectiveDone = true -- 3843
		if wr.key == "c1-yard" then -- 3843
			self.run.c1Latch = true -- 3846
			self.run.joined = true -- 3847
			for ____, door in ipairs(self.boxes) do -- 3848
				if door.id == "c1_door" then -- 3848
					door.broken = true -- 3850
				end -- 3850
			end -- 3850
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3853
		else -- 3853
			self.run.c2Latch = true -- 3855
			self.run.joined = true -- 3856
		end -- 3856
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3858
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3859
		self:log("抬闩") -- 3860
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3861
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3862
	end -- 3862
end -- 3805
function Play.prototype.stepCampaignCart(self, dt, input) -- 3867
	local wr = self.room -- 3868
	local c = wr.cart -- 3869
	if c.bodyW <= 0 then -- 3869
		return -- 3871
	end -- 3871
	local p = self.player -- 3873
	local handleX = self.cartAxle + c.handleOffset -- 3874
	if not self.gripping then -- 3874
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3874
			self.gripping = true -- 3878
			self:flashSet("握住车柄 · A/D 推", 1) -- 3879
		end -- 3879
		return -- 3881
	end -- 3881
	if input.interact.pressed then -- 3881
		self.gripping = false -- 3884
		self:flashSet("松手", 0.5) -- 3885
		return -- 3886
	end -- 3886
	if not self.cartDocked then -- 3886
		if input.moveX ~= 0 and not self:stuckCart() then -- 3886
			self.cartAxle = math.max( -- 3890
				c.startX, -- 3890
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3890
			) -- 3890
		end -- 3890
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3890
			self.cartExposed = true -- 3895
			local gun = nil -- 3896
			local gi = 0 -- 3897
			do -- 3897
				gi = 0 -- 3898
				while gi < #self.enemies do -- 3898
					local e = self.enemies[gi + 1] -- 3899
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3899
						gun = e -- 3901
						break -- 3902
					end -- 3902
					gi = gi + 1 -- 3898
				end -- 3898
			end -- 3898
			if gun ~= nil then -- 3898
				self:campaignEnemyFire(gun) -- 3906
			end -- 3906
		end -- 3906
		p.x = self.cartAxle + c.handleOffset -- 3909
		p.y = c.baseY -- 3910
		p.depth = c.depth or 0 -- 3911
		p.vx = 0 -- 3912
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3912
			self.cartAxle = c.endX -- 3914
			self.cartDocked = true -- 3915
			self.gripping = false -- 3916
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3917
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3918
			self:flashSet("车轮入窝", 1.2) -- 3919
			self:log("车轮入窝") -- 3920
		end -- 3920
	end -- 3920
end -- 3867
function Play.prototype.stuckCart(self) -- 3926
	local i = 0 -- 3927
	do -- 3927
		i = 0 -- 3928
		while i < #self.boxes do -- 3928
			do -- 3928
				local b = self.boxes[i + 1] -- 3929
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3929
					goto __continue618 -- 3931
				end -- 3931
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3933
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3933
					return true -- 3935
				end -- 3935
			end -- 3935
			::__continue618:: -- 3935
			i = i + 1 -- 3928
		end -- 3928
	end -- 3928
	return false -- 3938
end -- 3926
function Play.prototype.stepCampaignGoal(self) -- 3942
	local wr = self.room -- 3943
	local c = wr.campaign -- 3944
	if c == nil then -- 3944
		return -- 3946
	end -- 3946
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 3946
		self.objectiveDone = true -- 3949
	end -- 3949
	if c.goal == "reach_exit" then -- 3949
		self.objectiveDone = true -- 3952
	end -- 3952
	if not self.objectiveDone then -- 3952
		return -- 3955
	end -- 3955
	local p = self.player -- 3957
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 3958
	if p.x < c.exitX or not partnerOk then -- 3958
		return -- 3960
	end -- 3960
	if self.run.story.segments[wr.key] ~= true then -- 3960
		self.run.story.segments[wr.key] = true -- 3964
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 3965
	end -- 3965
	if wr.key == "escort5" then -- 3965
		self.escortDone = true -- 3969
		self.run.story.escortDone = true -- 3970
	end -- 3970
	if c.next ~= nil and c.next ~= "" then -- 3970
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 3973
		self:flashSet("过关 · " .. c.next, 1.2) -- 3974
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 3974
		self:requestRoom("gate", "军粮棚出口") -- 3977
		self:flashSet("出军粮棚 · 城门", 1.4) -- 3978
	elseif not self.run.finished then -- 3978
		self.run.finished = true -- 3980
		self:flashSet( -- 3981
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 3981
			2 -- 3981
		) -- 3981
		self:log("军粮棚清完 · 回城门") -- 3982
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 3983
	end -- 3983
end -- 3942
function Play.prototype.stepCampaignPartner(self, dt) -- 3988
	local a = self.partner -- 3989
	local wr = self.room -- 3990
	local cp = wr.companion -- 3991
	if not a.alive then -- 3991
		return -- 3993
	end -- 3993
	local p = self.player -- 3995
	if self.craftBench.active then -- 3995
		a.vx = 0 -- 3998
		return -- 3999
	end -- 3999
	local wait = false -- 4001
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4002
	local targetDepth = p.depth -- 4003
	if self.run.joined == false then -- 4003
		wait = true -- 4005
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4006
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4007
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4007
		wait = true -- 4009
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4010
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4011
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4011
		wait = true -- 4013
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4014
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4015
	end -- 4015
	if self.partnerStuck > 0.3 then -- 4015
		a.x = a.x + a.facing * 44 -- 4019
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4020
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4021
		self.partnerLaneHold = 1.1 -- 4022
		self.partnerStuck = 0 -- 4023
	end -- 4023
	if self.partnerLaneHold > 0 then -- 4023
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4026
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4027
	end -- 4027
	local dx = targetX - a.x -- 4029
	local stopTol = wait and 18 or 74 -- 4030
	if math.abs(dx) > stopTol then -- 4030
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4032
		local before = a.x -- 4033
		a.vx = dx > 0 and speed or -speed -- 4034
		a.facing = dx > 0 and 1 or -1 -- 4035
		self:slideX(a, a.vx * dt) -- 4036
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4036
			a.vy = CHILD_JUMP -- 4039
			a.onGround = false -- 4040
		end -- 4040
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4042
	else -- 4042
		a.vx = 0 -- 4044
		self.partnerStuck = 0 -- 4045
	end -- 4045
	local dz = targetDepth - a.depth -- 4047
	if math.abs(dz) > 6 then -- 4047
		local step = math.max( -- 4049
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4049
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4049
		) -- 4049
		a.depth = a.depth + step -- 4050
	end -- 4050
	a.depthSpeed = 0 -- 4052
	a.h = CHILD_H -- 4053
	a.crouch = false -- 4054
	self:fallY(a, dt) -- 4055
end -- 3988
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4059
	local p = self.player -- 4060
	local i = 0 -- 4061
	do -- 4061
		i = 0 -- 4062
		while i < #self.enemies and not self.escortFailed do -- 4062
			do -- 4062
				local e = self.enemies[i + 1] -- 4063
				if e.kind == "target" then -- 4063
					if not e.alive then -- 4063
						if e.hitT > 0 then -- 4063
							e.hitT = e.hitT - dt -- 4068
						end -- 4068
						if e.hitT <= 0 then -- 4068
							e.alive = true -- 4071
							e.hitT = 0 -- 4072
						end -- 4072
					end -- 4072
					goto __continue646 -- 4075
				end -- 4075
				if not e.alive then -- 4075
					goto __continue646 -- 4078
				end -- 4078
				if e.kind == "breaker" then -- 4078
					self:stepBreaker(e, dt) -- 4081
					goto __continue646 -- 4082
				end -- 4082
				if e.kind == "shield" then -- 4082
					self:stepShield(e, dt, input) -- 4085
					goto __continue646 -- 4086
				end -- 4086
				local dx = e.x - p.x -- 4089
				if not e.awake then -- 4089
					if math.abs(dx) > 520 then -- 4089
						goto __continue646 -- 4092
					end -- 4092
					e.awake = true -- 4094
					e.fireCd = 48 -- 4095
					goto __continue646 -- 4096
				end -- 4096
				if math.abs(dx) > ENEMY_RANGE then -- 4096
					goto __continue646 -- 4099
				end -- 4099
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4099
					goto __continue646 -- 4104
				end -- 4104
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4104
					goto __continue646 -- 4107
				end -- 4107
				if self:blockedShot(e, p) then -- 4107
					if e.warnT > 0 then -- 4107
						e.warnT = 0 -- 4113
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4114
					end -- 4114
					goto __continue646 -- 4116
				end -- 4116
				if e.warnT > 0 then -- 4116
					e.warnT = e.warnT - 1 -- 4119
					if e.warnT <= 0 then -- 4119
						self:campaignEnemyFire(e) -- 4121
					end -- 4121
				elseif e.fireCd > 0 then -- 4121
					e.fireCd = e.fireCd - 1 -- 4124
					if e.fireCd <= 0 then -- 4124
						e.warnT = WARN_TICKS -- 4126
					end -- 4126
				else -- 4126
					e.fireCd = 40 -- 4129
				end -- 4129
			end -- 4129
			::__continue646:: -- 4129
			i = i + 1 -- 4062
		end -- 4062
	end -- 4062
end -- 4059
function Play.prototype.blockedShot(self, e, p) -- 4135
	local eDepth = e.depth or 0 -- 4136
	local ex = e.x -- 4137
	local ey = e.y + e.h * 0.62 -- 4139
	local px = p.x -- 4140
	local py = p.y + p.h * 0.55 -- 4141
	local dx = px - ex -- 4142
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4143
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4144
	if len < 0.01 then -- 4144
		return false -- 4146
	end -- 4146
	local ray = { -- 4150
		x = ex, -- 4151
		y = ey, -- 4151
		dx = dx / len, -- 4152
		dy = (py - ey) / len, -- 4152
		depth = eDepth, -- 4153
		dDepth = (p.depth - eDepth) / len -- 4153
	} -- 4153
	local best = -1 -- 4155
	local j = 0 -- 4156
	do -- 4156
		j = 0 -- 4157
		while j < #self.boxes do -- 4157
			do -- 4157
				local b = self.boxes[j + 1] -- 4158
				if b.broken == true or b.passable == true or b.hidden == true then -- 4158
					goto __continue669 -- 4160
				end -- 4160
				if b.id == "braced_shield" then -- 4160
					goto __continue669 -- 4165
				end -- 4165
				local t = hitBox(ray, b) -- 4167
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4167
					best = t -- 4171
				end -- 4171
			end -- 4171
			::__continue669:: -- 4171
			j = j + 1 -- 4157
		end -- 4157
	end -- 4157
	return best >= 0 -- 4174
end -- 4135
function Play.prototype.campaignEnemyFire(self, e) -- 4177
	local p = self.player -- 4178
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4179
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4179
		local ____self_bracedShield_116, ____hp_117 = self.bracedShield, "hp" -- 4179
		____self_bracedShield_116[____hp_117] = ____self_bracedShield_116[____hp_117] - 1 -- 4181
		if self.bracedShield.hp <= 0 then -- 4181
			self.boxes = __TS__ArrayFilter( -- 4183
				self.boxes, -- 4183
				function(____, b) return b.id ~= "braced_shield" end -- 4183
			) -- 4183
			self.bracedShield = nil -- 4184
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4185
		else -- 4185
			self:flashSet( -- 4187
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4187
				1 -- 4187
			) -- 4187
		end -- 4187
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4189
		return -- 4190
	end -- 4190
	if self:blockedShot(e, p) then -- 4190
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4193
		return -- 4194
	end -- 4194
	local cover = self:blockedByCover(e, p) -- 4196
	if cover ~= nil and self.coverHug then -- 4196
		self.coveredFlash = 0.5 -- 4198
		self:flashSet("掩体挡下", 0.6) -- 4199
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4200
		return -- 4205
	end -- 4205
	if self.invulnT > 0 then -- 4205
		return -- 4208
	end -- 4208
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4210
	self.craftT = 0 -- 4211
	self.hp = self.hp - 1 -- 4212
	self:emit("actorHit", { -- 4213
		target = "player", -- 4213
		amount = 1, -- 4213
		hp = self.hp, -- 4213
		maxHp = self.maxHp, -- 4213
		enemyX = e.x -- 4213
	}) -- 4213
	self:flashSet( -- 4214
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4214
		0.8 -- 4214
	) -- 4214
	if self.hp <= 0 then -- 4214
		self:campaignFailed() -- 4216
	end -- 4216
end -- 4177
function Play.prototype.stepShield(self, e, dt, input) -- 4221
	local p = self.player -- 4222
	local dx = p.x - e.x -- 4223
	local adx = math.abs(dx) -- 4224
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4227
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4228
	if adx > 44 then -- 4228
		local before = e.x -- 4230
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4231
		local nextX = math.max( -- 4232
			self.room.minX + 16, -- 4232
			math.min(self.room.maxX - 16, e.x + stepX) -- 4232
		) -- 4232
		if not self:enemyBlockedAtX(e, nextX) then -- 4232
			e.x = nextX -- 4234
		end -- 4234
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4234
			e.depth = math.max( -- 4238
				-32, -- 4238
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4238
			) -- 4238
		end -- 4238
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4238
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4243
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4244
		if not rollDodges and self.invulnT <= 0 then -- 4244
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4246
			self.craftT = 0 -- 4247
			self.hp = self.hp - 1 -- 4248
			self:emit("actorHit", { -- 4249
				target = "player", -- 4249
				amount = 1, -- 4249
				hp = self.hp, -- 4249
				maxHp = self.maxHp, -- 4249
				enemyX = e.x -- 4249
			}) -- 4249
			self:flashSet( -- 4250
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4250
				0.8 -- 4250
			) -- 4250
			if self.hp <= 0 then -- 4250
				self:campaignFailed() -- 4252
				return -- 4253
			end -- 4253
		end -- 4253
		e.swingT = 70 -- 4256
	end -- 4256
	if (e.swingT or 0) > 0 then -- 4256
		e.swingT = (e.swingT or 0) - 1 -- 4259
	end -- 4259
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4259
		local dd = p.depth - (e.depth or 0) -- 4262
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4263
	end -- 4263
end -- 4221
function Play.prototype.stepBreaker(self, e, dt) -- 4268
	local p = self.player -- 4269
	if e.awake ~= true then -- 4269
		if math.abs(p.x - e.x) < 560 then -- 4269
			e.awake = true -- 4272
		else -- 4272
			return -- 4274
		end -- 4274
	end -- 4274
	local target = nil -- 4277
	local bestD = 1000000000 -- 4278
	local i = 0 -- 4279
	do -- 4279
		i = 0 -- 4280
		while i < #self.boxes do -- 4280
			do -- 4280
				local b = self.boxes[i + 1] -- 4281
				if b.breakable == nil or b.broken == true then -- 4281
					goto __continue696 -- 4283
				end -- 4283
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4285
				if d < bestD then -- 4285
					bestD = d -- 4287
					target = b -- 4288
				end -- 4288
			end -- 4288
			::__continue696:: -- 4288
			i = i + 1 -- 4280
		end -- 4280
	end -- 4280
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4291
	local dx = tx - e.x -- 4292
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4293
	if math.abs(dx) > reach then -- 4293
		local before = e.x -- 4295
		local nextX = math.max( -- 4296
			self.room.minX + 16, -- 4296
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4296
		) -- 4296
		if not self:enemyBlockedAtX(e, nextX) then -- 4296
			e.x = nextX -- 4298
		end -- 4298
		if math.abs(e.x - before) < 0.3 then -- 4298
			e.depth = math.max( -- 4301
				-32, -- 4301
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4301
			) -- 4301
		end -- 4301
	elseif (e.swingT or 0) <= 0 then -- 4301
		e.swingT = 64 -- 4304
		if target ~= nil then -- 4304
			self:damageProp(target, 2) -- 4306
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4306
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4309
			self.craftT = 0 -- 4310
			self.hp = self.hp - 1 -- 4311
			self:emit("actorHit", { -- 4312
				target = "player", -- 4312
				amount = 1, -- 4312
				hp = self.hp, -- 4312
				maxHp = self.maxHp, -- 4312
				enemyX = e.x -- 4312
			}) -- 4312
			self:flashSet("破障手近身", 0.8) -- 4313
			if self.hp <= 0 then -- 4313
				self:campaignFailed() -- 4315
				return -- 4316
			end -- 4316
		end -- 4316
	end -- 4316
	if (e.swingT or 0) > 0 then -- 4316
		e.swingT = (e.swingT or 0) - 1 -- 4321
	end -- 4321
end -- 4268
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4326
	local half = e.w * 0.5 -- 4327
	local d = e.depth or 0 -- 4328
	local i = 0 -- 4329
	do -- 4329
		i = 0 -- 4330
		while i < #self.boxes do -- 4330
			do -- 4330
				local b = self.boxes[i + 1] -- 4331
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4331
					goto __continue709 -- 4333
				end -- 4333
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4333
					goto __continue709 -- 4336
				end -- 4336
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4336
					return true -- 4339
				end -- 4339
			end -- 4339
			::__continue709:: -- 4339
			i = i + 1 -- 4330
		end -- 4330
	end -- 4330
	return false -- 4342
end -- 4326
function Play.prototype.campaignFailed(self) -- 4345
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4345
		if self.escortFailed then -- 4345
			return -- 4350
		end -- 4350
		if self.useEscortDeathSummary then -- 4350
			local story = self.run.story -- 4352
			local st = story.talents -- 4353
			local ranksCopy = { -- 4354
				vitality = st and st.ranks.vitality or 0, -- 4355
				guard = st and st.ranks.guard or 0, -- 4356
				stride = st and st.ranks.stride or 0, -- 4357
				focus = st and st.ranks.focus or 0, -- 4358
				push_force = st and st.ranks.push_force or 0, -- 4359
				echo_wide = st and st.ranks.echo_wide or 0, -- 4360
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4361
				salvage = st and st.ranks.salvage or 0 -- 4362
			} -- 4362
			local cleared = 0 -- 4364
			local segKeys = { -- 4365
				"escort1", -- 4365
				"escort2", -- 4365
				"escort3", -- 4365
				"escort4", -- 4365
				"escort5" -- 4365
			} -- 4365
			local si = 0 -- 4366
			do -- 4366
				si = 0 -- 4367
				while si < #segKeys do -- 4367
					if story.segments[segKeys[si + 1]] == true then -- 4367
						cleared = cleared + 1 -- 4369
					end -- 4369
					si = si + 1 -- 4367
				end -- 4367
			end -- 4367
			self.escortFailed = true -- 4372
			self.escortFailedTicks = 0 -- 4373
			self.talentModalActive = false -- 4374
			self.craftBench.active = false -- 4375
			self.reloadT = 0 -- 4376
			self:closeReloadPuzzle() -- 4377
			self.gripping = false -- 4378
			self.escortSummary = { -- 4379
				roomKey = self.room.key, -- 4380
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4381
				seed = st ~= nil and st.randomState or self.run.seed, -- 4382
				equippedWeapon = self.equippedWeapon, -- 4383
				segmentsCleared = cleared, -- 4384
				ranks = ranksCopy -- 4385
			} -- 4385
			self:resetEscortAttempt() -- 4387
			self:flashSet("折返山道 · 重整再赴", 2) -- 4388
			self:log("男主线折返 · 展示小结") -- 4389
			self:emit("campaignFailed", { -- 4390
				room = self.room.key, -- 4391
				hp = 0, -- 4391
				maxHp = self.maxHp, -- 4391
				reset = true, -- 4392
				to = "escort1", -- 4392
				route = self.storyRoute, -- 4392
				summary = true -- 4392
			}) -- 4392
			return -- 4394
		end -- 4394
		self:restartEscortRun() -- 4396
		return -- 4397
	end -- 4397
	local p = self.player -- 4399
	self.hp = self.maxHp -- 4400
	self.invulnT = INVULN_RESPAWN_TICKS -- 4401
	self.reloadT = 0 -- 4402
	self:closeReloadPuzzle() -- 4403
	self.gripping = false -- 4404
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4405
	self:log("被击倒") -- 4406
	p.x = self.room.minX + 90 -- 4407
	p.y = 0 -- 4408
	p.depth = 0 -- 4409
	p.vx = 0 -- 4410
	p.vy = 0 -- 4411
	p.onGround = true -- 4412
	p.rollT = 0 -- 4413
	self.partner.x = p.x - 50 -- 4414
	self.partner.y = 0 -- 4415
	self.partner.depth = 0 -- 4416
	self.cam.x = p.x -- 4417
	local i = 0 -- 4418
	do -- 4418
		i = 0 -- 4419
		while i < #self.enemies do -- 4419
			do -- 4419
				local e = self.enemies[i + 1] -- 4420
				if not e.alive then -- 4420
					goto __continue721 -- 4422
				end -- 4422
				e.x = e.homeX == nil and e.x or e.homeX -- 4424
				e.warnT = 0 -- 4425
				e.fireCd = 40 -- 4426
				e.swingT = 0 -- 4427
				e.awake = false -- 4428
			end -- 4428
			::__continue721:: -- 4428
			i = i + 1 -- 4419
		end -- 4419
	end -- 4419
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4430
end -- 4345
function Play.prototype.isEscortRoom(self) -- 4434
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4435
end -- 4434
function Play.prototype.confirmEscortRestart(self) -- 4439
	if not self.escortFailed then -- 4439
		return false -- 4441
	end -- 4441
	self:requestRoom("escort1", "男主线失败重开") -- 4443
	return true -- 4444
end -- 4439
function Play.prototype.restartEscortRun(self) -- 4448
	self:resetEscortAttempt() -- 4449
	self:requestRoom("escort1", "男主线失败重开") -- 4450
end -- 4448
function Play.prototype.resetEscortAttempt(self) -- 4458
	local story = self.run.story -- 4459
	local inv = self.run.inventory -- 4460
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4461
	local nextAttempt = prevAttempt + 1 -- 4462
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4463
	if vitBonus > 0 then -- 4463
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4465
		story.maxHp = self.maxHp -- 4466
	end -- 4466
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4468
	self.hp = self.maxHp -- 4469
	story.hp = self.maxHp -- 4470
	story.cp = nil -- 4471
	self.checkpointSnap = nil -- 4472
	story.carry = false -- 4473
	self.carryOn = false -- 4474
	story.craftedWeapon = "" -- 4475
	self.equippedWeapon = "standard_gun" -- 4476
	story.equippedWeapon = "standard_gun" -- 4477
	story.escortDone = false -- 4478
	self.escortDone = false -- 4479
	story.segments = {} -- 4480
	inv.wood = 0 -- 4481
	inv.bell = 0 -- 4482
	inv.scrap = 0 -- 4483
	inv.wedge = 0 -- 4484
	inv.ammo = 0 -- 4485
	inv.quickbelt = 0 -- 4486
	inv.shield = 0 -- 4487
	inv.pass = 0 -- 4488
	local taken = self.run.taken -- 4489
	local keys = __TS__ObjectKeys(taken) -- 4490
	local i = 0 -- 4491
	do -- 4491
		i = 0 -- 4492
		while i < #keys do -- 4492
			local k = keys[i + 1] -- 4493
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4493
				__TS__Delete(taken, k) -- 4495
			end -- 4495
			i = i + 1 -- 4492
		end -- 4492
	end -- 4492
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4498
	do -- 4498
		i = 0 -- 4499
		while i < #propKeys do -- 4499
			local pk = propKeys[i + 1] -- 4500
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4500
				__TS__Delete(self.run.props, pk) -- 4503
			end -- 4503
			i = i + 1 -- 4499
		end -- 4499
	end -- 4499
	self.bracedShield = nil -- 4506
	self.talentModalActive = false -- 4507
	self.run.joined = true -- 4508
	self.reloadT = 0 -- 4509
	self:closeReloadPuzzle() -- 4510
	self.gripping = false -- 4511
	self.sessionDirty = true -- 4512
	self:flashSet( -- 4513
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4513
		2 -- 4513
	) -- 4513
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4514
	if not self.useEscortDeathSummary then -- 4514
		self:emit("campaignFailed", { -- 4516
			room = self.room.key, -- 4517
			hp = 0, -- 4517
			maxHp = self.maxHp, -- 4517
			reset = true, -- 4518
			to = "escort1", -- 4518
			route = self.storyRoute, -- 4518
			attempt = nextAttempt -- 4518
		}) -- 4518
	end -- 4518
end -- 4458
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4524
	local i = 0 -- 4525
	do -- 4525
		i = 0 -- 4526
		while i < #self.enemies do -- 4526
			do -- 4526
				if i == skipIndex then -- 4526
					goto __continue738 -- 4528
				end -- 4528
				local e = self.enemies[i + 1] -- 4530
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4530
					goto __continue738 -- 4532
				end -- 4532
				e.awake = true -- 4534
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4535
				e.warnT = 0 -- 4536
			end -- 4536
			::__continue738:: -- 4536
			i = i + 1 -- 4526
		end -- 4526
	end -- 4526
end -- 4524
function Play.prototype.stepEnemies(self, dt, input) -- 4540
	local i = 0 -- 4541
	do -- 4541
		i = 0 -- 4542
		while i < #self.enemies do -- 4542
			local e = self.enemies[i + 1] -- 4543
			if e.hitT > 0 then -- 4543
				e.hitT = e.hitT - dt -- 4545
			end -- 4545
			i = i + 1 -- 4542
		end -- 4542
	end -- 4542
	if self.coveredFlash > 0 then -- 4542
		self.coveredFlash = self.coveredFlash - dt -- 4549
	end -- 4549
	if self.isCampaign then -- 4549
		self:stepCampaignEnemies(dt, input) -- 4552
		return -- 4553
	end -- 4553
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4553
		return -- 4557
	end -- 4557
	do -- 4557
		i = 0 -- 4559
		while i < #self.enemies do -- 4559
			do -- 4559
				local e = self.enemies[i + 1] -- 4560
				if not e.alive then -- 4560
					goto __continue749 -- 4562
				end -- 4562
				if e.warnT > 0 then -- 4562
					e.warnT = e.warnT - 1 -- 4565
					if e.warnT <= 0 then -- 4565
						self:enemyFire(e, input) -- 4567
					end -- 4567
					goto __continue749 -- 4569
				end -- 4569
				if e.fireCd > 0 then -- 4569
					e.fireCd = e.fireCd - 1 -- 4572
					if e.fireCd <= 0 then -- 4572
						e.warnT = WARN_TICKS -- 4574
					end -- 4574
				else -- 4574
					e.warnT = WARN_TICKS -- 4578
				end -- 4578
			end -- 4578
			::__continue749:: -- 4578
			i = i + 1 -- 4559
		end -- 4559
	end -- 4559
end -- 4540
function Play.prototype.enemyFire(self, e, input) -- 4584
	local p = self.player -- 4585
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4585
		self:flashSet("枪声响在远处", 0.4) -- 4587
		e.fireCd = FIRE_COOLDOWN -- 4588
		return -- 4589
	end -- 4589
	if self:blockedShot(e, p) then -- 4589
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4592
		e.fireCd = FIRE_COOLDOWN -- 4593
		return -- 4594
	end -- 4594
	local cover = self:blockedByCover(e, p) -- 4597
	local hugging = cover ~= nil -- 4598
	self.coverBlocking = hugging -- 4599
	local covered = hugging and input.cover.held -- 4600
	if covered then -- 4600
		self.coveredFlash = 0.5 -- 4602
		self:flashSet("掩体挡下", 0.5) -- 4603
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4604
		e.fireCd = FIRE_COOLDOWN -- 4609
		return -- 4610
	end -- 4610
	if self.invulnT > 0 then -- 4610
		e.fireCd = FIRE_COOLDOWN -- 4613
		return -- 4614
	end -- 4614
	self.invulnT = INVULN_HIT_TICKS -- 4616
	self.hp = self.hp - 1 -- 4617
	self:emit("actorHit", { -- 4618
		target = "player", -- 4618
		amount = 1, -- 4618
		hp = self.hp, -- 4618
		maxHp = self.maxHp, -- 4618
		enemyX = e.x -- 4618
	}) -- 4618
	self:flashSet( -- 4619
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4619
		0.7 -- 4619
	) -- 4619
	e.fireCd = FIRE_COOLDOWN -- 4620
	if self.hp <= 0 then -- 4620
		self:gateFailed() -- 4622
	end -- 4622
end -- 4584
function Play.prototype.blockedByCover(self, enemy, p) -- 4627
	local b = self:coverAt(p) -- 4628
	if b == nil then -- 4628
		return nil -- 4630
	end -- 4630
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4632
end -- 4627
function Play.prototype.gateFailed(self) -- 4636
	local ____temp_134 -- 4637
	if self.room.story == nil then -- 4637
		____temp_134 = nil -- 4637
	else -- 4637
		____temp_134 = self.room.story.gate -- 4637
	end -- 4637
	local g = ____temp_134 -- 4637
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4638
	self.hp = self.maxHp -- 4639
	self.gateTick = 0 -- 4640
	self.gateSpawned = 0 -- 4641
	self.enemies = {} -- 4642
	self.gateFailCount = self.gateFailCount + 1 -- 4643
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4645
	self.player.y = 0 -- 4646
	self.player.vy = 0 -- 4647
	self.player.depth = 0 -- 4648
	self.player.depthSpeed = 0 -- 4649
	self.player.onGround = true -- 4650
	self.player.crouch = false -- 4651
	self.player.h = SOLDIER_H -- 4652
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4653
	self.partner.y = 0 -- 4654
	self.partner.vy = 0 -- 4655
	self.partner.depth = 0 -- 4656
	self.partner.depthSpeed = 0 -- 4657
	self.partner.onGround = true -- 4658
	self.cam.x = self.player.x -- 4659
	self.phase = "gate-idle" -- 4660
	self.phaseTick = 0 -- 4661
	self.coverHug = false -- 4662
	self.coverBlocking = false -- 4663
	self.coverEntity = "" -- 4664
	self.gateNeedConfirm = true -- 4665
	self.gateRestartArmed = false -- 4666
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4667
end -- 4636
function Play.prototype.finishOutsideCart(self) -- 4671
	self.redCartMemoryT = 30 -- 4672
	if self.run.story ~= nil then -- 4672
		self.run.story.segments.outside_cart = true -- 4674
		self.run.story.segments.outside_memory = true -- 4675
	end -- 4675
	self.sessionDirty = true -- 4677
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4678
end -- 4671
function Play.prototype.stepInteract(self, dt, input) -- 4681
	local p = self.player -- 4682
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4683
	local calmUsed = self.calmConsumed -- 4684
	self.calmConsumed = false -- 4685
	local calming = self.escort.state == "calming" -- 4687
	self.focusCart = false -- 4688
	if self.room.key == "outside" then -- 4688
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4690
	end -- 4690
	if not calmUsed and not calming then -- 4690
		self:stepCart(dt, input) -- 4694
	end -- 4694
	if calmUsed then -- 4694
		self:flashSet("安抚 · 敲两下", 0.8) -- 4699
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4699
		if self.knockT > 0 then -- 4699
			self.knocks = self.knocks + 1 -- 4703
		else -- 4703
			self.knocks = 1 -- 4705
		end -- 4705
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4707
		self.knockT = 1.2 -- 4708
		if self.knocks >= 2 then -- 4708
			self:flashSet("敲两下", 0.8) -- 4710
			self.knocks = 0 -- 4711
		else -- 4711
			self:flashSet("敲一下", 0.5) -- 4713
		end -- 4713
	elseif self.knockT > 0 then -- 4713
		self.knockT = self.knockT - dt -- 4716
		if self.knockT <= 0 then -- 4716
			self.knocks = 0 -- 4718
		end -- 4718
	end -- 4718
	local i = 0 -- 4723
	do -- 4723
		i = 0 -- 4724
		while i < #self.room.marks do -- 4724
			do -- 4724
				local m = self.room.marks[i + 1] -- 4725
				if m.kind ~= 0 then -- 4725
					goto __continue779 -- 4727
				end -- 4727
				local subjects = {self.partner, self.player} -- 4729
				local k = 0 -- 4730
				do -- 4730
					k = 0 -- 4731
					while k < #subjects do -- 4731
						do -- 4731
							local s = subjects[k + 1] -- 4732
							if not s.alive then -- 4732
								goto __continue782 -- 4734
							end -- 4734
							local dx = s.x - m.x -- 4736
							local dy = s.y - m.y -- 4737
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4737
								self.checkpoint = m.x -- 4739
								self.checkpointCartAxle = self.cartAxle -- 4740
								if self.isCampaign then -- 4740
									self:captureCheckpoint(m.x) -- 4743
								end -- 4743
								if self.room.cart.bodyW > 0 then -- 4743
									if self.cartDocked then -- 4743
										self:flashSet("检查点 · 车已落窝", 1) -- 4747
									else -- 4747
										self:flashSet("检查点 · 车还没到位", 1) -- 4749
									end -- 4749
								else -- 4749
									self:flashSet("检查点", 1) -- 4752
								end -- 4752
							end -- 4752
						end -- 4752
						::__continue782:: -- 4752
						k = k + 1 -- 4731
					end -- 4731
				end -- 4731
			end -- 4731
			::__continue779:: -- 4731
			i = i + 1 -- 4724
		end -- 4724
	end -- 4724
	self:checkCarryGate() -- 4758
end -- 4681
function Play.prototype.stepVillage(self, dt, input) -- 4762
	if self.room.key ~= "village" then -- 4762
		return -- 4764
	end -- 4764
	local p = self.player -- 4766
	local bottle = self.room.bottle -- 4767
	local scav = self.room.scavenger -- 4768
	if not self.hasBottle and bottle ~= nil then -- 4768
		local dx = p.x - bottle.x -- 4772
		local dy = p.y + p.h * 0.5 - bottle.y -- 4773
		if dx * dx + dy * dy < 56 * 56 and input.interact.pressed then -- 4773
			self.hasBottle = true -- 4775
			self:flashSet("拾起瓶子", 0.8) -- 4776
		end -- 4776
	end -- 4776
	if self.hasBottle then -- 4776
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4782
		local rawAimHeld = input.aim.held or kbmMouseAim and input.fire.held -- 4783
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4784
		if not rawAimHeld then -- 4784
			self.bottleAimCancelLatch = false -- 4786
		end -- 4786
		if input.bottleCanceled then -- 4786
			self.aimHold = 0 -- 4789
			self.bottleAimX = -1 -- 4790
			self.bottleAimCancelLatch = rawAimHeld -- 4791
		elseif rawAimHeld and not self.bottleAimCancelLatch then -- 4791
			self.aimHold = self.aimHold + dt -- 4793
			if self.aimHold > 1.2 then -- 4793
				self.aimHold = 1.2 -- 4795
			end -- 4795
			local cached = self:bottleEnd() -- 4798
			self.bottleAimX = cached.x -- 4799
			self.bottleAimY = cached.y -- 4800
		elseif rawAimReleased and not self.bottleAimCancelLatch then -- 4800
			if self.aimHold < 0.12 then -- 4800
				self:flashSet( -- 4804
					input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4804
					0.9 -- 4804
				) -- 4804
				self.aimHold = 0 -- 4805
			else -- 4805
				local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY}) or self:bottleEnd() -- 4807
				self:throwBottle(____end.x, ____end.y) -- 4808
				self.aimHold = 0 -- 4809
			end -- 4809
		end -- 4809
	else -- 4809
		self.aimHold = 0 -- 4813
		self.bottleAimX = -1 -- 4814
		self.bottleAimCancelLatch = false -- 4815
	end -- 4815
	local fly = self.bottleFly -- 4820
	if fly ~= nil then -- 4820
		fly.t = fly.t + dt -- 4822
		fly.x = fly.x0 + fly.vx * fly.t -- 4823
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4824
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4825
		if fly.t >= BOTTLE_FLY_TIME and falling then -- 4825
			self:landBottle(fly) -- 4827
		end -- 4827
	end -- 4827
	if self.bottleLandT > 0 then -- 4827
		self.bottleLandT = self.bottleLandT - dt -- 4831
	end -- 4831
	if scav ~= nil then -- 4831
		self:stepScav(dt, scav) -- 4835
	end -- 4835
	local line = self.room.passLine -- 4838
	if line ~= nil and not self.passed and p.x >= line then -- 4838
		self.passed = true -- 4840
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4841
	end -- 4841
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4844
	if underTable then -- 4844
		self.footHintT = self.footHintT - 1 -- 4846
		if self.footHintT <= 0 then -- 4846
			self.footHintT = 90 -- 4848
			local scavX = self.scavX -- 4849
			local near = math.abs(scavX - p.x) < 120 -- 4850
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4851
			local heard = self.scavState == "chase" or near and not walkingAway -- 4852
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4853
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4854
		end -- 4854
	else -- 4854
		self.footHintT = 0 -- 4857
	end -- 4857
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4857
		self.ditchHinted = true -- 4861
		self:flashSet("暗渠口 · 蹲下钻过去", 1.4) -- 4862
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4863
	end -- 4863
	local inCulvert = p.x >= self.ox + 560 and p.x <= self.ox + 640 -- 4866
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4866
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4868
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4869
	end -- 4869
end -- 4762
function Play.prototype.bottleEnd(self) -- 4874
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4875
	local clampedX = math.max( -- 4878
		self.room.minX + 12, -- 4878
		math.min(self.room.maxX - 12, aim.x) -- 4878
	) -- 4878
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4879
	return {x = clampedX, y = g} -- 4880
end -- 4874
function Play.prototype.throwBottle(self, tx, ty) -- 4884
	local p = self.player -- 4885
	local dir = tx >= p.x and 1 or -1 -- 4887
	p.facing = dir -- 4888
	local x0 = p.x + dir * 10 -- 4889
	local y0 = p.y + p.h * 0.7 -- 4890
	self.bottleTargetX = tx -- 4891
	self.bottleTargetY = ty -- 4892
	self.bottleSurfaceY = ty -- 4893
	local vx = (tx - x0) / BOTTLE_FLY_TIME -- 4894
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME -- 4895
	self.bottleFly = { -- 4896
		x = x0, -- 4896
		y = y0, -- 4896
		x0 = x0, -- 4896
		y0 = y0, -- 4896
		vx = vx, -- 4896
		vy = vy, -- 4896
		t = 0 -- 4896
	} -- 4896
	self.hasBottle = false -- 4897
	self:flashSet("投出", 0.4) -- 4898
	self:emit( -- 4899
		"bottleThrown", -- 4899
		{ -- 4899
			fromX = x0, -- 4900
			fromY = y0, -- 4901
			targetX = tx, -- 4902
			targetY = ty, -- 4903
			flightTicks = math.floor(BOTTLE_FLY_TIME * 60 + 0.5) -- 4904
		} -- 4904
	) -- 4904
end -- 4884
function Play.prototype.bottleSurfaceAt(self, x) -- 4909
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 4909
		return "soft" -- 4911
	end -- 4911
	if self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 then -- 4911
		return "iron" -- 4914
	end -- 4914
	return "brick" -- 4916
end -- 4909
function Play.prototype.landBottle(self, fly) -- 4920
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 4921
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 4922
	local s = self.room.scavenger -- 4923
	local surface = self:bottleSurfaceAt(x) -- 4924
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 4925
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 4926
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 4927
	self.bottleFly = nil -- 4928
	self.bottleTargetX = -1 -- 4929
	self.bottleTargetY = 0 -- 4930
	self.bottleSurfaceY = -1 -- 4931
	self.bottleLandX = x -- 4932
	self.bottleLandY = y -- 4933
	self.bottleLandT = 0.9 -- 4934
	self:emit("bottleLanded", { -- 4935
		x = x, -- 4936
		y = y, -- 4937
		surface = surface, -- 4938
		heard = heard, -- 4939
		resonance = surface == "iron", -- 4940
		stallTicks = heard and stallTicks or 0, -- 4941
		scavState = self.scavState -- 4942
	}) -- 4942
	self:hearBottle(x, surface) -- 4944
end -- 4920
function Play.prototype.hearBottle(self, x, surface) -- 4948
	if surface == nil then -- 4948
		surface = "brick" -- 4948
	end -- 4948
	local s = self.room.scavenger -- 4949
	if s == nil then -- 4949
		return -- 4951
	end -- 4951
	if surface == "soft" then -- 4951
		self:flashSet("落在软土 · 没出声", 0.8) -- 4954
		return -- 4955
	end -- 4955
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 4957
	if math.abs(x - self.scavX) > effRange then -- 4957
		self:flashSet("落地 · 他没听见", 0.6) -- 4959
		return -- 4960
	end -- 4960
	self.scavState = "turn" -- 4962
	self.scavT = s.hearTicks -- 4963
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 4964
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 4965
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 4966
end -- 4948
function Play.prototype.stepScav(self, dt, s) -- 4970
	if self.scavState == "chase" then -- 4970
		return -- 4973
	end -- 4973
	if self.scavState == "turn" then -- 4973
		self.scavT = self.scavT - 1 -- 4976
		if self.scavT <= 0 then -- 4976
			self.scavState = "walk" -- 4978
		end -- 4978
		return -- 4980
	end -- 4980
	if self.scavState == "walk" then -- 4980
		local d = self.scavTargetX - self.scavX -- 4983
		if math.abs(d) < 4 then -- 4983
			self.scavState = "stall" -- 4985
			self.scavT = s.stallTicks + self.scavStallBonus -- 4986
			self.scavStallBonus = 0 -- 4987
			return -- 4988
		end -- 4988
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 4990
		return -- 4991
	end -- 4991
	if self.scavState == "stall" then -- 4991
		self.scavT = self.scavT - 1 -- 4994
		if self.scavT <= 0 then -- 4994
			self.scavState = "back" -- 4996
		end -- 4996
		return -- 4998
	end -- 4998
	if self.scavState == "back" then -- 4998
		local home = math.max( -- 5001
			s.x0, -- 5001
			math.min(s.x1, self.scavX) -- 5001
		) -- 5001
		if math.abs(home - self.scavX) < 2 then -- 5001
			self.scavState = "patrol" -- 5003
			return -- 5004
		end -- 5004
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5006
		return -- 5007
	end -- 5007
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5009
	if self.scavX >= s.x1 then -- 5009
		self.scavX = s.x1 -- 5011
		self.scavDir = -1 -- 5012
	elseif self.scavX <= s.x0 then -- 5012
		self.scavX = s.x0 -- 5014
		self.scavDir = 1 -- 5015
	end -- 5015
end -- 4970
function Play.prototype.stepCart(self, dt, input) -- 5023
	local p = self.player -- 5024
	local c = self.room.cart -- 5025
	if self.gripping then -- 5025
		if not input.interact.held then -- 5025
			self.gripping = false -- 5029
			self:flashSet("松开车把", 0.4) -- 5030
			return -- 5031
		end -- 5031
	else -- 5031
		if not input.interact.pressed then -- 5031
			return -- 5035
		end -- 5035
		if not self:cartHandleInReach(p) then -- 5035
			return -- 5038
		end -- 5038
		local track = c.depth or 0 -- 5040
		if self:limitDepth(p, track) ~= track then -- 5040
			return -- 5042
		end -- 5042
		p.depth = track -- 5044
		p.depthSpeed = 0 -- 5045
		self.gripping = true -- 5046
		self:flashSet("握住车把", 0.4) -- 5047
		return -- 5048
	end -- 5048
	if self.cartDocked then -- 5048
		return -- 5052
	end -- 5052
	local dir = input.moveX -- 5054
	if dir == 0 then -- 5054
		return -- 5056
	end -- 5056
	local lo = math.min(c.startX, c.endX) -- 5058
	local hi = math.max(c.startX, c.endX) -- 5059
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5060
	if next < lo then -- 5060
		next = lo -- 5062
	end -- 5062
	if next > hi then -- 5062
		next = hi -- 5065
	end -- 5065
	local delta = next - self.cartAxle -- 5067
	if delta == 0 then -- 5067
		return -- 5069
	end -- 5069
	self.cartAxle = next -- 5071
	p.x = p.x + delta -- 5072
	p.facing = dir > 0 and 1 or -1 -- 5073
	self:slideX(p, 0) -- 5074
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5074
		self.gripping = false -- 5076
		self:flashSet("跟不上了，脱手", 0.6) -- 5077
		return -- 5078
	end -- 5078
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5078
		self.cartDocked = true -- 5081
		self.gripping = false -- 5082
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5083
		self:flashSet("车轮落窝", 1.2) -- 5084
		if self.room.key == "outside" then -- 5084
			self:finishOutsideCart() -- 5086
		end -- 5086
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5086
		self:flashSet("车轮回到起点", 0.5) -- 5089
	end -- 5089
end -- 5023
function Play.prototype.requestRoom(self, key, reason) -- 5097
	if self.wantRoom ~= "" then -- 5097
		return -- 5101
	end -- 5101
	self.wantRoom = key -- 5103
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5104
end -- 5097
function Play.prototype.checkCarryGate(self) -- 5111
	if self.room.key == "checkpoint" then -- 5111
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5111
			self.carryCartAxle = self.cartAxle -- 5114
			self.carryCartDocked = self.cartDocked -- 5115
			self:requestRoom("gate", "检查站出口") -- 5116
			self:flashSet("出检查站 · 城门", 1.2) -- 5117
		end -- 5117
		return -- 5119
	end -- 5119
	if self.room.key == "outside" then -- 5119
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5119
			self.carryCartAxle = self.cartAxle -- 5125
			self.carryCartDocked = self.cartDocked -- 5126
			self:requestRoom("village", "墙根走完") -- 5127
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5128
		end -- 5128
	end -- 5128
end -- 5111
function Play.prototype.aimAt(self, wx, wy) -- 5135
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5136
	self.aimX = s.x -- 5137
	self.aimY = s.y -- 5138
end -- 5135
function Play.prototype.shoot(self, a) -- 5141
	if self.isCampaign and self.reloadT > 0 then -- 5141
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5143
		return -- 5144
	end -- 5144
	local ox = a.x + a.facing * 8 -- 5146
	local muzzleY = a.y + a.h * 0.72 -- 5147
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5148
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5150
	local dx = aim.x - ox -- 5153
	local dy = aim.y - oy -- 5154
	local len = math.sqrt(dx * dx + dy * dy) -- 5155
	if len < 0.001 then -- 5155
		dx = a.facing -- 5157
		dy = 0 -- 5158
	else -- 5158
		dx = dx / len -- 5160
		dy = dy / len -- 5161
	end -- 5161
	if dx ~= 0 then -- 5161
		a.facing = dx > 0 and 1 or -1 -- 5164
	end -- 5164
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5167
	local hitEnemy = self:raycastEnemies(ray) -- 5168
	local tEnemy = hitEnemy.t -- 5169
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5170
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5171
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5172
	local tWall = solid.t -- 5173
	local rawEffect = self:consumeReloadEffect() -- 5175
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5176
	local reloadEffect = rawEffect -- 5177
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5179
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5180
	self.trace = { -- 5182
		x0 = ox, -- 5182
		y0 = oy, -- 5182
		x1 = ox + dx * t, -- 5182
		y1 = oy + dy * t, -- 5182
		hit = hit -- 5182
	} -- 5182
	self.traceT = 0.12 -- 5183
	self:applyFireDanger(ox) -- 5184
	local killed = false -- 5185
	if hit then -- 5185
		local i = hitEnemy.index -- 5187
		local e = self.enemies[i + 1] -- 5188
		local impactY = oy + dy * tEnemy -- 5189
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5190
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5191
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5191
			local pushRank = self:talentRank("push_force") -- 5193
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5194
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5195
			e.hitT = 0.3 -- 5196
			if reloadEffect == "push" then -- 5196
				local kb = 46 + 24 * pushRank -- 5198
				e.x = math.max( -- 5199
					self.room.minX + 20, -- 5199
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5199
				) -- 5199
				if pushRank > 0 then -- 5199
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5201
				end -- 5201
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5203
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5204
			else -- 5204
				self:flashSet( -- 5206
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5206
					0.8 -- 5206
				) -- 5206
			end -- 5206
			self:emit("shotResolved", { -- 5208
				hit = true, -- 5209
				enemyIndex = i, -- 5209
				enemyX = e.x, -- 5209
				aimX = aim.x, -- 5209
				aimY = aim.y, -- 5209
				impactX = ox + dx * t, -- 5210
				impactY = oy + dy * t, -- 5210
				shield = true -- 5210
			}) -- 5210
			self:beginReload() -- 5212
			return -- 5213
		end -- 5213
		e.alive = false -- 5215
		e.hitT = 0.4 -- 5216
		killed = true -- 5217
		self:flashSet("命中", 0.6) -- 5218
		self:dropFor(e) -- 5219
		local lpRank = self:talentRank("lantern_pierce") -- 5220
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5220
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5222
			self:blindNearby(e, blindRadius, i) -- 5223
		end -- 5223
		if reloadEffect == "push" then -- 5223
			local pushRank = self:talentRank("push_force") -- 5226
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5227
			if pushRank > 0 then -- 5227
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5229
			end -- 5229
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5231
		elseif reloadEffect == "echo" then -- 5231
			local echoRank = self:talentRank("echo_wide") -- 5233
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5234
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5235
		elseif reloadEffect == "light" then -- 5235
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5237
		end -- 5237
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5237
		self:damageProp(solid.box, 1) -- 5240
	else -- 5240
		self:flashSet("打空", 0.35) -- 5242
	end -- 5242
	if self.isCampaign then -- 5242
		self:beginReload() -- 5245
	end -- 5245
	self:emit("shotResolved", { -- 5247
		hit = hit, -- 5248
		enemyIndex = hit and hitEnemy.index or -1, -- 5249
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5250
		aimX = aim.x, -- 5251
		aimY = aim.y, -- 5252
		impactX = ox + dx * t, -- 5253
		impactY = oy + dy * t -- 5254
	}) -- 5254
end -- 5141
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5259
	local i = 0 -- 5260
	do -- 5260
		i = 0 -- 5261
		while i < #self.enemies do -- 5261
			do -- 5261
				if i == skipIndex then -- 5261
					goto __continue879 -- 5263
				end -- 5263
				local e = self.enemies[i + 1] -- 5265
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5265
					goto __continue879 -- 5267
				end -- 5267
				e.warnT = 0 -- 5269
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5270
				local pushDir = e.x >= center.x and 1 or -1 -- 5271
				e.x = math.max( -- 5272
					self.room.minX + 20, -- 5272
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5272
				) -- 5272
			end -- 5272
			::__continue879:: -- 5272
			i = i + 1 -- 5261
		end -- 5261
	end -- 5261
end -- 5259
function Play.prototype.applyFireDanger(self, shotX) -- 5277
	local ____temp_140 = self.isCampaign and self.run.joined -- 5278
	if ____temp_140 then -- 5278
		local ____opt_135 = self.room.campaign -- 5278
		local ____temp_139 = (____opt_135 and ____opt_135.chapter) == "S" -- 5279
		if not ____temp_139 then -- 5279
			local ____opt_137 = self.room.campaign -- 5279
			____temp_139 = (____opt_137 and ____opt_137.chapter) == "C" -- 5279
		end -- 5279
		____temp_140 = ____temp_139 -- 5278
	end -- 5278
	local isStorySc = ____temp_140 -- 5278
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5278
		return -- 5281
	end -- 5281
	local dangerX = shotX -- 5283
	local best = -1 -- 5284
	local bestD = 1000000000 -- 5285
	local i = 0 -- 5286
	do -- 5286
		i = 0 -- 5287
		while i < #self.enemies do -- 5287
			do -- 5287
				local e = self.enemies[i + 1] -- 5288
				if not e.alive then -- 5288
					goto __continue885 -- 5290
				end -- 5290
				local d = math.abs(e.x - self.partner.x) -- 5292
				if d < bestD then -- 5292
					bestD = d -- 5294
					best = i -- 5295
				end -- 5295
			end -- 5295
			::__continue885:: -- 5295
			i = i + 1 -- 5287
		end -- 5287
	end -- 5287
	if best >= 0 then -- 5287
		dangerX = self.enemies[best + 1].x -- 5299
	end -- 5299
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5299
		return -- 5303
	end -- 5303
	local exposed = self:childExposed(dangerX) -- 5305
	local before = self.escort.fear -- 5306
	local dangerId = self.nextDangerId -- 5307
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5308
	self.nextDangerId = self.nextDangerId + 1 -- 5309
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5310
	if after > before then -- 5310
		self:flashSet( -- 5312
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5312
			1 -- 5312
		) -- 5312
	elseif not exposed then -- 5312
		self:flashSet("枪声没够到她", 0.5) -- 5314
	end -- 5314
end -- 5277
function Play.prototype.childExposed(self, dangerX) -- 5319
	local c = self.partner -- 5320
	if not c.alive then -- 5320
		return false -- 5322
	end -- 5322
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5322
		self.boxes, -- 5325
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5325
	) then -- 5325
		return false -- 5326
	end -- 5326
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5326
		return false -- 5329
	end -- 5329
	local toDanger = dangerX - c.x -- 5331
	local toPlayer = self.player.x - c.x -- 5332
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5332
		return false -- 5335
	end -- 5335
	return true -- 5337
end -- 5319
function Play.prototype.raycastEnemies(self, ray) -- 5341
	local best = -1 -- 5342
	local bestI = -1 -- 5343
	do -- 5343
		local i = 0 -- 5344
		while i < #self.enemies do -- 5344
			do -- 5344
				local e = self.enemies[i + 1] -- 5345
				if not e.alive then -- 5345
					goto __continue900 -- 5347
				end -- 5347
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5349
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5350
				if t >= 0 and (best < 0 or t < best) then -- 5350
					best = t -- 5352
					bestI = i -- 5353
				end -- 5353
			end -- 5353
			::__continue900:: -- 5353
			i = i + 1 -- 5344
		end -- 5344
	end -- 5344
	return {t = best, index = bestI} -- 5356
end -- 5341
function Play.prototype.raycastWorld(self, ray) -- 5359
	return self:raycastSolid(ray).t -- 5360
end -- 5359
function Play.prototype.raycastSolid(self, ray) -- 5364
	local best = -1 -- 5365
	local bestBox = nil -- 5366
	for ____, box in ipairs(self.boxes) do -- 5367
		do -- 5367
			if box.broken == true or box.hidden == true then -- 5367
				goto __continue905 -- 5369
			end -- 5369
			local t = hitBox(ray, box) -- 5374
			if t > 2 and (best < 0 or t < best) then -- 5374
				best = t -- 5377
				bestBox = box -- 5378
			end -- 5378
		end -- 5378
		::__continue905:: -- 5378
	end -- 5378
	if ray.dy < 0 then -- 5378
		local t = -ray.y / ray.dy -- 5382
		if t >= 0 and (best < 0 or t < best) then -- 5382
			best = t -- 5384
			bestBox = nil -- 5385
		end -- 5385
	end -- 5385
	return {t = best, box = bestBox} -- 5388
end -- 5364
function Play.prototype.dropFor(self, e) -- 5392
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5392
		return -- 5394
	end -- 5394
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5394
		return -- 5397
	end -- 5397
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5399
	local ____self_pickups_141 = self.pickups -- 5399
	____self_pickups_141[#____self_pickups_141 + 1] = { -- 5400
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5401
		kind = e.drop, -- 5401
		x = e.x, -- 5401
		y = e.y, -- 5401
		depth = e.depth, -- 5402
		label = label .. " ×1" -- 5402
	} -- 5402
	self:log("掉落 " .. label) -- 5404
end -- 5392
function Play.prototype.damageProp(self, b, amount) -- 5408
	if b.breakable == nil or b.broken == true then -- 5408
		return -- 5410
	end -- 5410
	local ____b_breakable_142, ____hp_143 = b.breakable, "hp" -- 5410
	____b_breakable_142[____hp_143] = ____b_breakable_142[____hp_143] - amount -- 5412
	if b.breakable.hp > 0 then -- 5412
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5414
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5415
		return -- 5416
	end -- 5416
	b.broken = true -- 5418
	for ____, other in ipairs(self.boxes) do -- 5419
		if other.id ~= nil and other.id == b.id then -- 5419
			other.broken = true -- 5421
		end -- 5421
	end -- 5421
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5424
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5425
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5426
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5427
end -- 5408
function Play.prototype.slideDepth(self, a, distance) -- 5431
	a.depth = self:limitDepth(a, a.depth + distance) -- 5432
end -- 5431
function Play.prototype.limitDepth(self, a, target) -- 5435
	local road = self.room.depth -- 5436
	if road == nil or target == a.depth then -- 5436
		return a.depth -- 5438
	end -- 5438
	local next = math.max( -- 5440
		road.min, -- 5440
		math.min(road.max, target) -- 5440
	) -- 5440
	local half = a.w / 2 -- 5441
	for ____, b in ipairs(self.boxes) do -- 5442
		do -- 5442
			local footprint = b.depth -- 5443
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5443
				goto __continue923 -- 5448
			end -- 5448
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5450
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5451
			if a.depth <= front and next > front then -- 5451
				next = front -- 5453
			elseif a.depth >= back and next < back then -- 5453
				next = back -- 5455
			end -- 5455
		end -- 5455
		::__continue923:: -- 5455
	end -- 5455
	return next -- 5458
end -- 5435
function Play.prototype.cartLatchBounds(self) -- 5462
	if self.room.key ~= "outside" or self.cartDocked then -- 5462
		return nil -- 5463
	end -- 5463
	local arch = self.room.arch -- 5464
	local halfWidth = self.room.cart.bodyW / 2 -- 5465
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5466
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5467
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5468
end -- 5462
function Play.prototype.slideX(self, a, dx) -- 5472
	local nx = a.x + dx -- 5473
	local half = a.w / 2 -- 5474
	local room = self.room -- 5475
	nx = math.max( -- 5476
		room.minX + half, -- 5476
		math.min(room.maxX - half, nx) -- 5476
	) -- 5476
	local i = 0 -- 5477
	do -- 5477
		i = 0 -- 5478
		while i < #self.boxes do -- 5478
			do -- 5478
				local b = self.boxes[i + 1] -- 5479
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5479
					goto __continue932 -- 5481
				end -- 5481
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5481
					goto __continue932 -- 5484
				end -- 5484
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5484
					goto __continue932 -- 5487
				end -- 5487
				if nx + half > b.x0 and nx - half < b.x1 then -- 5487
					if a.x <= b.x0 then -- 5487
						nx = b.x0 - half -- 5491
					elseif a.x >= b.x1 then -- 5491
						nx = b.x1 + half -- 5493
					else -- 5493
						nx = a.x -- 5495
					end -- 5495
				end -- 5495
			end -- 5495
			::__continue932:: -- 5495
			i = i + 1 -- 5478
		end -- 5478
	end -- 5478
	local latch = self:cartLatchBounds() -- 5499
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5499
		if a.x <= latch.x then -- 5499
			nx = latch.x - half -- 5503
		elseif a.x >= latch.x + latch.width then -- 5503
			nx = latch.x + latch.width + half -- 5505
		else -- 5505
			nx = a.x -- 5507
		end -- 5507
	end -- 5507
	local arch = room.arch -- 5514
	if arch.h > 0 and a.y < arch.y + arch.h - 0.001 and a.y + a.h > arch.y + arch.h + 0.001 then -- 5514
		local insideNow = a.x > arch.x0 and a.x < arch.x1 -- 5516
		if not insideNow and nx + half > arch.x0 and nx - half < arch.x1 then -- 5516
			if a.x <= arch.x0 then -- 5516
				nx = arch.x0 - half -- 5519
			elseif a.x >= arch.x1 then -- 5519
				nx = arch.x1 + half -- 5521
			end -- 5521
		end -- 5521
	end -- 5521
	a.x = nx -- 5525
end -- 5472
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5529
	local gMul = 1 -- 5530
	if usePlayerFeel == true then -- 5530
		if self.jumpCutActive and a.vy > 80 then -- 5530
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5534
		end -- 5534
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5534
			gMul = 0.8 -- 5537
		elseif not a.onGround and a.vy < -55 then -- 5537
			gMul = 1.24 -- 5539
		end -- 5539
	end -- 5539
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5542
	if a.vy < -900 then -- 5542
		a.vy = -900 -- 5544
	end -- 5544
	local ny = a.y + a.vy * dt -- 5546
	local half = a.w / 2 -- 5547
	if a.vy <= 0 then -- 5547
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5550
		local ground = self:groundAt(a.x, a.y + 0.5 + reach, half, a.depth) -- 5551
		if ny <= ground then -- 5551
			ny = ground -- 5553
			a.vy = 0 -- 5554
			a.onGround = true -- 5555
		else -- 5555
			a.onGround = false -- 5557
		end -- 5557
	else -- 5557
		a.onGround = false -- 5560
		local i = 0 -- 5561
		do -- 5561
			i = 0 -- 5562
			while i < #self.boxes do -- 5562
				do -- 5562
					local b = self.boxes[i + 1] -- 5563
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5563
						goto __continue959 -- 5565
					end -- 5565
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5565
						goto __continue959 -- 5568
					end -- 5568
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5568
						goto __continue959 -- 5571
					end -- 5571
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5571
						ny = b.y0 - a.h -- 5574
						a.vy = 0 -- 5575
					end -- 5575
				end -- 5575
				::__continue959:: -- 5575
				i = i + 1 -- 5562
			end -- 5562
		end -- 5562
	end -- 5562
	a.y = ny -- 5579
end -- 5529
function Play.prototype.groundAt(self, x, ceiling, half, depth) -- 5583
	if depth == nil then -- 5583
		depth = 0 -- 5583
	end -- 5583
	local g = -9999 -- 5584
	local i = 0 -- 5585
	do -- 5585
		i = 0 -- 5586
		while i < #self.floors do -- 5586
			local f = self.floors[i + 1] -- 5587
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5587
				g = f.y1 -- 5589
			end -- 5589
			i = i + 1 -- 5586
		end -- 5586
	end -- 5586
	do -- 5586
		i = 0 -- 5592
		while i < #self.boxes do -- 5592
			do -- 5592
				local b = self.boxes[i + 1] -- 5593
				if b.broken == true or b.hidden == true or b.soft == true then -- 5593
					goto __continue969 -- 5595
				end -- 5595
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= ceiling and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5595
					g = b.y1 -- 5599
				end -- 5599
			end -- 5599
			::__continue969:: -- 5599
			i = i + 1 -- 5592
		end -- 5592
	end -- 5592
	return g -- 5602
end -- 5583
function Play.prototype.updateCamera(self, dt) -- 5605
	local p = self.player -- 5606
	local tx = p.x + p.facing * 30 -- 5607
	local ty = p.y + CAM_LOOK_UP -- 5608
	local k = math.min(1, CAM_FOLLOW * dt) -- 5609
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5610
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5611
end -- 5605
function Play.prototype.clampCamera(self, w, h) -- 5615
	local room = self.room -- 5616
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5617
	local spanX = room.maxX - room.minX -- 5618
	if spanX <= halfW * 2 then -- 5618
		self.cam.x = (room.minX + room.maxX) / 2 -- 5620
	else -- 5620
		self.cam.x = math.max( -- 5622
			room.minX + halfW, -- 5622
			math.min(room.maxX - halfW, self.cam.x) -- 5622
		) -- 5622
	end -- 5622
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5625
	local spanY = room.height -- 5626
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5627
	if spanY <= halfH * 2 then -- 5627
		self.cam.y = camY -- 5629
	else -- 5629
		self.cam.y = math.max( -- 5631
			camY, -- 5631
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5631
		) -- 5631
	end -- 5631
end -- 5615
function Play.prototype.flashSet(self, text, t) -- 5635
	self.flash = text -- 5636
	self.flashT = t -- 5637
end -- 5635
function Play.prototype.statusText(self) -- 5641
	local p = self.player -- 5642
	local parts = {} -- 5643
	local who = self.childMode and "小满" or "周戍" -- 5644
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5645
	if self.room.key == "prologue" then -- 5645
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5648
		if self.phase == "prologue-wake" then -- 5648
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5650
		elseif self.phase == "prologue-shadow" then -- 5650
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5652
		elseif self.phase == "prologue-escape" then -- 5652
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5654
		elseif self.phase == "prologue-hide" then -- 5654
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5656
		elseif self.phase == "prologue-wait" then -- 5656
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5658
		elseif self.phase == "prologue-give" then -- 5658
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5660
		else -- 5660
			parts[#parts + 1] = "跟随" -- 5662
		end -- 5662
		if self.paused then -- 5662
			parts[#parts + 1] = "已暂停" -- 5665
		end -- 5665
		return table.concat(parts, " · ") -- 5667
	end -- 5667
	if self.room.key == "street" then -- 5667
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5670
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5671
		if self.paused then -- 5671
			parts[#parts + 1] = "已暂停" -- 5673
		end -- 5673
		return table.concat(parts, " · ") -- 5675
	end -- 5675
	if self.room.key == "gate" then -- 5675
		local ____temp_144 -- 5678
		if self.room.story == nil then -- 5678
			____temp_144 = nil -- 5678
		else -- 5678
			____temp_144 = self.room.story.gate -- 5678
		end -- 5678
		local g = ____temp_144 -- 5678
		if g ~= nil then -- 5678
			parts[#parts + 1] = self:gateLabel() -- 5680
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5681
				0, -- 5682
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5682
			))) .. " 秒" -- 5682
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5683
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5684
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5685
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5686
			if self.gateFailCount > 0 then -- 5686
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5688
			end -- 5688
			if self.flash ~= "" then -- 5688
				parts[#parts + 1] = self.flash -- 5691
			end -- 5691
		end -- 5691
		if self.paused then -- 5691
			parts[#parts + 1] = "已暂停" -- 5695
		end -- 5695
		return table.concat(parts, " · ") -- 5697
	end -- 5697
	if self.room.key == "forest" then -- 5697
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5700
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5701
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5702
		if self.caughtT > 0 then -- 5702
			parts[#parts + 1] = "复位中" -- 5704
		end -- 5704
		if self.paused then -- 5704
			parts[#parts + 1] = "已暂停" -- 5707
		end -- 5707
		return table.concat(parts, " · ") -- 5709
	end -- 5709
	if self.room.key == "tower" then -- 5709
		if self.phase == "tower-wait" then -- 5709
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5713
		elseif self.phase == "tower-knock" then -- 5713
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5715
		elseif self.phase == "tower-enter" then -- 5715
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5717
		elseif self.phase == "tower-desk" then -- 5717
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5719
		elseif self.phase == "tower-given" then -- 5719
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5721
		else -- 5721
			parts[#parts + 1] = "片尾" -- 5723
		end -- 5723
		if self.paused then -- 5723
			parts[#parts + 1] = "已暂停" -- 5726
		end -- 5726
		return table.concat(parts, " · ") -- 5728
	end -- 5728
	if self.room.key == "village" then -- 5728
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5731
		if self.hasBottle then -- 5731
			parts[#parts + 1] = "有瓶" -- 5733
		elseif self.bottleFly ~= nil then -- 5733
			parts[#parts + 1] = "瓶在飞" -- 5735
		else -- 5735
			parts[#parts + 1] = "空手" -- 5737
		end -- 5737
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5739
		if self.scavChase then -- 5739
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5741
		end -- 5741
		if self.passed then -- 5741
			parts[#parts + 1] = "已过通行线" -- 5744
		end -- 5744
		if self.paused then -- 5744
			parts[#parts + 1] = "已暂停" -- 5747
		end -- 5747
		return table.concat(parts, " · ") -- 5749
	end -- 5749
	local isChild = self.childMode -- 5752
	if isChild then -- 5752
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5754
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5755
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5756
	else -- 5756
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5758
		if p.rollT > 0 then -- 5758
			parts[#parts + 1] = "翻滚中" -- 5760
		end -- 5760
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5762
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5763
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5764
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5765
	end -- 5765
	if self.checkpoint >= 0 then -- 5765
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5768
	end -- 5768
	if self.paused then -- 5768
		parts[#parts + 1] = "已暂停" -- 5771
	end -- 5771
	return table.concat(parts, " · ") -- 5773
end -- 5641
function Play.prototype.aliveEnemies(self) -- 5777
	local n = 0 -- 5778
	local i = 0 -- 5779
	do -- 5779
		i = 0 -- 5780
		while i < #self.enemies do -- 5780
			if self.enemies[i + 1].alive then -- 5780
				n = n + 1 -- 5782
			end -- 5782
			i = i + 1 -- 5780
		end -- 5780
	end -- 5780
	return n -- 5785
end -- 5777
function Play.prototype.threatened(self) -- 5790
	do -- 5790
		local i = 0 -- 5791
		while i < #self.enemies do -- 5791
			local e = self.enemies[i + 1] -- 5792
			if e.alive and e.warnT > 0 then -- 5792
				return true -- 5794
			end -- 5794
			i = i + 1 -- 5791
		end -- 5791
	end -- 5791
	return false -- 5797
end -- 5790
function Play.prototype.gateSecondsLeft(self) -- 5800
	local ____temp_145 -- 5801
	if self.room.story == nil then -- 5801
		____temp_145 = nil -- 5801
	else -- 5801
		____temp_145 = self.room.story.gate -- 5801
	end -- 5801
	local g = ____temp_145 -- 5801
	if g == nil then -- 5801
		return 0 -- 5803
	end -- 5803
	return math.max( -- 5805
		0, -- 5805
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5805
	) -- 5805
end -- 5800
function Play.prototype.gateLabel(self) -- 5808
	if self.phase == "gate-idle" then -- 5808
		return "待就位" -- 5810
	end -- 5810
	if self.phase == "gate-hold" then -- 5810
		return "守点中" -- 5813
	end -- 5813
	if self.phase == "gate-send" then -- 5813
		return "送别" -- 5816
	end -- 5816
	if self.phase == "gate-farewell" then -- 5816
		return "嘱咐 " .. tostring(self.phaseTick) -- 5819
	end -- 5819
	if self.phase == "gate-count" then -- 5819
		return "数数 " .. tostring(self.countTick) -- 5822
	end -- 5822
	return "她走" -- 5824
end -- 5808
function Play.prototype.dogLabel(self) -- 5828
	if self.dogState == "ear" then -- 5828
		return "转耳" -- 5830
	end -- 5830
	if self.dogState == "chase" then -- 5830
		return "追" -- 5833
	end -- 5833
	if self.dogState == "sniff" then -- 5833
		return "停" -- 5836
	end -- 5836
	if self.dogState == "back" then -- 5836
		return "回线" -- 5839
	end -- 5839
	return "巡逻" -- 5841
end -- 5828
function Play.prototype.doorXOf(self) -- 5844
	local ____temp_146 -- 5845
	if self.room.story == nil then -- 5845
		____temp_146 = nil -- 5845
	else -- 5845
		____temp_146 = self.room.story.tower -- 5845
	end -- 5845
	local t = ____temp_146 -- 5845
	return t == nil and 0 or t.doorX -- 5846
end -- 5844
function Play.prototype.scavLabel(self) -- 5850
	if self.scavState == "chase" then -- 5850
		return "追" -- 5852
	end -- 5852
	if self.scavState == "turn" then -- 5852
		return "转头" -- 5855
	end -- 5855
	if self.scavState == "walk" then -- 5855
		return "赶来" -- 5858
	end -- 5858
	if self.scavState == "stall" then -- 5858
		return "停住" -- 5861
	end -- 5861
	if self.scavState == "back" then -- 5861
		return "回位" -- 5864
	end -- 5864
	return "巡逻" -- 5866
end -- 5850
function Play.prototype.hintText(self) -- 5870
	if self.paused then -- 5870
		return "Esc 继续 · R 重置" -- 5872
	end -- 5872
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5872
		if self:threatened() then -- 5872
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5878
		end -- 5878
		if self.coverHug then -- 5878
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5881
		end -- 5881
		if self.coverNear then -- 5881
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5884
		end -- 5884
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5886
	end -- 5886
	if self.flash ~= "" then -- 5886
		return self.flash -- 5889
	end -- 5889
	if self.room.key == "prologue" then -- 5889
		if self.phase == "prologue-wake" then -- 5889
			return "父亲在门外唤 · 小满睁眼" -- 5893
		end -- 5893
		if self.phase == "prologue-shadow" then -- 5893
			return "墙上两道人影 · 碗滚到脚边" -- 5896
		end -- 5896
		if self.phase == "prologue-escape" then -- 5896
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 5899
		end -- 5899
		if self.phase == "prologue-hide" then -- 5899
			return "柜门合上 · 屏住呼吸" -- 5902
		end -- 5902
		if self.phase == "prologue-wait" then -- 5902
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 5905
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 5906
		end -- 5906
		if self.phase == "prologue-give" then -- 5906
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 5909
		end -- 5909
		return "她跟着你了 · 两人一起走到门口 680" -- 5911
	end -- 5911
	if self.room.key == "street" then -- 5911
		if self:aliveEnemies() > 0 then -- 5911
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 5915
		end -- 5915
		return "清完了 · 两人一起走到右边检查站入口 900" -- 5917
	end -- 5917
	if self.room.key == "gate" then -- 5917
		local ____temp_147 -- 5920
		if self.room.story == nil then -- 5920
			____temp_147 = nil -- 5920
		else -- 5920
			____temp_147 = self.room.story.gate -- 5920
		end -- 5920
		local g = ____temp_147 -- 5920
		if g ~= nil then -- 5920
			if self.phase == "gate-idle" then -- 5920
				if self.gateNeedConfirm then -- 5920
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 5924
				end -- 5924
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 5926
			end -- 5926
			if self.phase == "gate-hold" then -- 5926
				if self.coveredFlash > 0 then -- 5926
					return "掩体挡下了这一枪 · 别露头" -- 5930
				end -- 5930
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 5932
			end -- 5932
			if self.phase == "gate-send" then -- 5932
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 5935
			end -- 5935
			if self.phase == "gate-farewell" then -- 5935
				return "城门送别 · 嘱咐她慢慢数到二十" -- 5938
			end -- 5938
			if self.phase == "gate-count" then -- 5938
				if self.countTick >= ____exports.GATE_COUNT_END then -- 5938
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 5942
				end -- 5942
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 5944
			end -- 5944
			return "她自己走 · 跟着出城门 1120" -- 5946
		end -- 5946
	end -- 5946
	if self.room.key == "forest" then -- 5946
		if self.dogState == "chase" then -- 5946
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 5951
		end -- 5951
		if self.dogState == "ear" then -- 5951
			return "狗转耳朵了 · 停下或蹲下别出声" -- 5954
		end -- 5954
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 5956
	end -- 5956
	if self.room.key == "tower" then -- 5956
		if self.phase == "tower-wait" then -- 5956
			return "走到门前 445 点一次 E 敲两下" -- 5960
		end -- 5960
		if self.phase == "tower-knock" then -- 5960
			return "敲两下 · 等门开" -- 5963
		end -- 5963
		if self.phase == "tower-given" then -- 5963
			return "递交针套和纸条 · 看登记簿最后一行" -- 5966
		end -- 5966
		return "片尾 · 点 E 再玩一次，回到序章" -- 5968
	end -- 5968
	if self.room.key == "village" then -- 5968
		if self.bottleFly ~= nil then -- 5968
			return "等瓶子落地 · 触地才发声" -- 5972
		end -- 5972
		if self.hasBottle then -- 5972
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 5975
		end -- 5975
		if self.passed then -- 5975
			return "已过第一院 · R 重置可再来一遍" -- 5978
		end -- 5978
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 5980
	end -- 5980
	if self.room.key == "outside" then -- 5980
		if self.focusCart then -- 5980
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 5984
		end -- 5984
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 5986
	end -- 5986
	if self.escort.state == "frozen" then -- 5986
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 5986
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 5990
		end -- 5990
		return "小满吓住了 · 走过去，靠近再点 E" -- 5992
	end -- 5992
	if self.escort.state == "calming" then -- 5992
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 5995
	end -- 5995
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 5997
end -- 5870
return ____exports -- 5870