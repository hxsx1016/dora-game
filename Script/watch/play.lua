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
local __TS__SetDescriptor = ____lualib.__TS__SetDescriptor -- 1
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
local LANE_DEPTH = ____depth.LANE_DEPTH -- 24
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
function makeActor(room, index) -- 6088
	local sp = room.spawns -- 6089
	if index < 0 or index >= #sp then -- 6089
		return { -- 6091
			x = 0, -- 6091
			y = 0, -- 6091
			depth = 0, -- 6091
			depthSpeed = 0, -- 6091
			vx = 0, -- 6091
			vy = 0, -- 6091
			w = CHILD_W, -- 6091
			h = CHILD_H, -- 6091
			onGround = true, -- 6091
			facing = 1, -- 6091
			crouch = false, -- 6091
			rollT = 0, -- 6091
			covered = false, -- 6091
			alive = false -- 6091
		} -- 6091
	end -- 6091
	local s = sp[index + 1] -- 6093
	local child = s.h < SOLDIER_H -- 6094
	local ground = room.depth -- 6095
	local depth = ground == nil and 0 or math.max( -- 6096
		ground.min, -- 6096
		math.min(ground.max, s.depth or 0) -- 6096
	) -- 6096
	return { -- 6097
		x = s.x, -- 6098
		y = s.y, -- 6098
		depth = depth, -- 6098
		depthSpeed = 0, -- 6098
		vx = 0, -- 6098
		vy = 0, -- 6098
		w = child and CHILD_W or SOLDIER_W, -- 6099
		h = child and CHILD_H or SOLDIER_H, -- 6100
		onGround = true, -- 6101
		facing = 1, -- 6101
		crouch = false, -- 6101
		rollT = 0, -- 6101
		covered = false, -- 6101
		alive = true -- 6101
	} -- 6101
end -- 6101
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6106
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6107
end -- 6106
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6114
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6115
end -- 6114
function rayInterval(origin, direction, min, max) -- 6122
	if direction == 0 then -- 6122
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6124
	end -- 6124
	local a = (min - origin) / direction -- 6126
	local b = (max - origin) / direction -- 6127
	return { -- 6128
		min = math.min(a, b), -- 6128
		max = math.max(a, b) -- 6128
	} -- 6128
end -- 6128
function hitBox(ray, box) -- 6132
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6133
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6134
	local enter = math.max(0, x.min, y.min) -- 6135
	local leave = math.min(99999, x.max, y.max) -- 6136
	if box.depth ~= nil then -- 6136
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6138
		enter = math.max(enter, depth.min) -- 6139
		leave = math.min(leave, depth.max) -- 6140
	end -- 6140
	return leave >= enter and enter or -1 -- 6142
end -- 6142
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
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 53
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 55
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 57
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
____exports.BOTTLE_FLY_TIME = 0.62 -- 80
CHILD_W = 28 -- 155
CHILD_H = 56 -- 156
local CHILD_CROUCH_H = 34 -- 157
local CHILD_SPEED = 160 -- 158
local CHILD_SLOW = 80 -- 159
local CHILD_JUMP = 320 -- 160
SOLDIER_W = 30 -- 163
SOLDIER_H = 88 -- 164
local SOLDIER_SPEED = 264 -- 165
local ROLL_TIME = 0.35 -- 166
local ROLL_SPEED = 280 -- 167
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 169
local LEDGE_RISE = 60 -- 170
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 173
____exports.LOGIC_H = 180 -- 174
____exports.UNITS_PER_PX = 2 -- 175
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 177
local CAM_FOLLOW = 9 -- 178
local CAM_LOOK_UP = 46 -- 179
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 182
--- 握把触发半径。
____exports.CART_REACH = 70 -- 184
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local WARN_TICKS = 36 -- 187
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 189
local CONSUMABLE_CAP = 1 -- 190
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 192
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 194
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 196
local FIRE_COOLDOWN = 150 -- 197
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 199
local ENEMY_RANGE = 760 -- 200
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 202
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 204
local DEPTH_SPEED_RATIO = 0.55 -- 205
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 206
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 293
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 294
	if zoom < 1 then -- 294
		zoom = 1 -- 296
	end -- 296
	return { -- 298
		zoom = zoom, -- 299
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 300
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 301
	} -- 301
end -- 293
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 324
	if key == "prologue" then -- 324
		return "prologue-wait" -- 328
	end -- 328
	if key == "street" then -- 328
		return "street-run" -- 331
	end -- 331
	if key == "gate" then -- 331
		return "gate-idle" -- 334
	end -- 334
	if key == "gatepath" then -- 334
		return "gatepath-start" -- 337
	end -- 337
	if key == "forest" then -- 337
		return "forest-run" -- 340
	end -- 340
	if key == "tower" then -- 340
		return "tower-wait" -- 343
	end -- 343
	if key == "museum" then -- 343
		return "museum-cabinet" -- 346
	end -- 346
	return "run" -- 348
end -- 324
____exports.Play = __TS__Class() -- 351
local Play = ____exports.Play -- 351
Play.name = "Play" -- 351
function Play.prototype.____constructor(self, room, resume, run) -- 678
	self.enemies = {} -- 356
	self.boxes = {} -- 357
	self.floors = {} -- 358
	self.checkpoint = -1 -- 360
	self.flash = "" -- 362
	self.flashT = 0 -- 363
	self.traceT = 0 -- 366
	self.focusCart = false -- 368
	self.knocks = 0 -- 370
	self.knockT = 0 -- 371
	self.cartAxle = 0 -- 375
	self.cartDocked = false -- 377
	self.gripping = false -- 379
	self.gateOpen = false -- 381
	self.calmConsumed = false -- 383
	self.craftT = 0 -- 385
	self.nextDangerId = 1 -- 387
	self.wantRoom = "" -- 389
	self.carryCartAxle = -1 -- 391
	self.carryCartDocked = false -- 392
	self.checkpointCartAxle = -1 -- 394
	self.hasBottle = false -- 398
	self.bottleLandX = -1 -- 402
	self.bottleLandDepth = 0 -- 403
	self.bottleLandSurface = "brick" -- 404
	self.bottleTargetX = -1 -- 405
	self.bottleTargetY = 0 -- 406
	self.bottleLandT = 0 -- 407
	self.aimHold = 0 -- 409
	self.bottleAimCancelLatch = false -- 411
	self.redCartMemoryT = 0 -- 413
	self.footHintT = 0 -- 415
	self.ditchHinted = false -- 417
	self.forestPath = "" -- 419
	self.waterSeen = false -- 421
	self.scavStallBonus = 0 -- 423
	self.intentGateReunionHold = false -- 425
	self.pendingMuseumIntentTarget = "" -- 427
	self.scavX = 0 -- 429
	self.scavDir = 1 -- 430
	self.scavState = "patrol" -- 431
	self.scavT = 0 -- 432
	self.scavTargetX = 0 -- 433
	self.passed = false -- 435
	self.childMode = false -- 439
	self.phase = "" -- 441
	self.phaseTick = 0 -- 443
	self.gateTick = 0 -- 445
	self.countTick = 0 -- 447
	self.countArmed = false -- 449
	self.countPrevMove = 0 -- 451
	self.caughtT = 0 -- 453
	self.hp = 3 -- 455
	self.maxHp = 3 -- 456
	self.invulnT = 0 -- 462
	self.partnerStuck = 0 -- 464
	self.partnerLaneIdx = 0 -- 466
	self.partnerLaneHold = 0 -- 467
	self.coveredFlash = 0 -- 469
	self.coverHug = false -- 471
	self.coverNear = false -- 473
	self.coverEntity = "" -- 475
	self.coverBlocking = false -- 477
	self.gateNeedConfirm = false -- 479
	self.gateRestartArmed = true -- 481
	self.bottleAimX = -1 -- 483
	self.bottleAimY = 0 -- 484
	self.bottleAimDepth = 0 -- 485
	self.bottleSurfaceY = -1 -- 489
	self.bottleLandY = 0 -- 491
	self.events = {} -- 493
	self.eventSeq = 0 -- 495
	self.dogX = 0 -- 497
	self.dogDir = 1 -- 498
	self.dogState = "patrol" -- 499
	self.dogT = 0 -- 500
	self.dogTargetX = 0 -- 501
	self.scavSee = 0 -- 503
	self.scavChase = false -- 504
	self.gateSpawned = 0 -- 506
	self.gateFailCount = 0 -- 508
	self.isCampaign = false -- 512
	self.archiveDirty = false -- 520
	self.sessionDirty = false -- 522
	self.restartStory = false -- 524
	self.wellOpen = false -- 526
	self.wellX = 430 -- 528
	self.wellTaken = false -- 530
	self.museumReturn = false -- 532
	self.endingLines = {"", ""} -- 534
	self.towerDoorOpen = false -- 536
	self.towerHanded = false -- 537
	self.deskHold = 0 -- 538
	self.towerEndMustRelease = false -- 540
	self.equippedWeapon = "standard_gun" -- 553
	self.craftBench = { -- 555
		active = false, -- 556
		firstCraftDone = false, -- 557
		justCraftedTimer = 0, -- 558
		inventory = {}, -- 559
		recipes = {}, -- 560
		equippedWeapon = "standard_gun" -- 561
	} -- 561
	self.handledCraftRequests = {} -- 564
	self.benchReach = 48 -- 566
	self.pickups = {} -- 570
	self.reloadT = 0 -- 572
	self.objectiveDone = false -- 576
	self.hint = "" -- 578
	self.roomStartTick = 0 -- 580
	self.cartHitT = 0 -- 582
	self.cartExposed = false -- 583
	self.storyRoute = "" -- 587
	self.storySettled = false -- 589
	self.hpAtGate = -1 -- 591
	self.maxHpAtGate = -1 -- 592
	self.handTicks = 0 -- 594
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 596
	self.handArmed = false -- 598
	self.handDone = false -- 600
	self.lineSaid = false -- 601
	self.tied = false -- 603
	self.pathDone = false -- 605
	self.carryOn = false -- 607
	self.escortDone = false -- 609
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 613
	self.escapeRemaining = 0 -- 615
	self.escapeRetryCount = 0 -- 617
	self.introTick = 0 -- 619
	self.reloadOpen = false -- 623
	self.reloadAnswerTicks = 0 -- 625
	self.reloadWorldTicks = 0 -- 627
	self.reloadPath = {RELOAD_START} -- 629
	self.reloadPendingEffect = "" -- 631
	self.reloadTryCount = 0 -- 633
	self.talentModalActive = false -- 636
	self.useEscortDeathSummary = false -- 637
	self.escortFailed = false -- 638
	self.escortFailedTicks = 0 -- 639
	self.escortSummary = nil -- 640
	self.fieldWedgeSeq = 0 -- 648
	self.coyoteT = 0 -- 651
	self.jumpBufT = 0 -- 652
	self.bufferedJumpReleased = false -- 653
	self.playerJumped = false -- 654
	self.jumpCutActive = false -- 655
	self.isPaused = false -- 657
	self.ticks = 0 -- 664
	self.view = {zoom = 1, ox = 0, oy = 0} -- 666
	self.ox = 0 -- 668
	self.aimX = 0 -- 670
	self.aimY = 0 -- 671
	self.viewW = 0 -- 673
	self.viewH = 0 -- 674
	self.ox = room.originX -- 680
	self.room = withOrigin(room) -- 681
	local wr = self.room -- 682
	self.run = run or createRun() -- 683
	self.inventory = self.run.inventory -- 684
	self.archive = self.run.archive -- 685
	local story = self.run.story -- 686
	local savedEq = story.equippedWeapon -- 687
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 687
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 689
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 689
		self.equippedWeapon = savedEq -- 691
	else -- 691
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 693
	end -- 693
	self.isCampaign = wr.campaign ~= nil -- 695
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 696
	self:buildWorld() -- 697
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 700
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 702
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 703
	local soloRoom = wr.key == "museum" -- 705
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 706
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 707
	self.player = makeActor(wr, playerIdx) -- 708
	self.partner = makeActor(wr, partnerIdx) -- 709
	self.phase = phaseOf(wr.key) -- 710
	if soloRoom then -- 710
		local mp = self.archive.museumPhase -- 713
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 714
	end -- 714
	if wr.story ~= nil then -- 714
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 720
	end -- 720
	self.cam.x = self.player.x -- 722
	self.cam.y = self.player.y + CAM_LOOK_UP -- 723
	self.cartAxle = wr.cart.startX -- 724
	self.escort = __TS__New( -- 725
		Escort, -- 725
		safeAnchorX(wr.marks) -- 725
	) -- 725
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 726
	if self.isCampaign then -- 726
		self:setupCampaign() -- 728
	else -- 728
		self:buildEnemies() -- 730
	end -- 730
	if resume ~= nil and resume.checkpoint > 0 then -- 730
		self.checkpoint = resume.checkpoint -- 734
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 734
			self.cartAxle = self.room.cart.endX -- 736
			self.cartDocked = true -- 737
			self.player.x = self.ox + 380 -- 740
			self.player.y = 0 -- 741
			self.player.vy = 0 -- 742
			self.player.onGround = true -- 743
			self.cam.x = self.player.x -- 744
			self.cam.y = self.player.y + CAM_LOOK_UP -- 745
		end -- 745
	end -- 745
	self:restoreStory() -- 748
end -- 678
function Play.prototype.towerEndReady(self) -- 543
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 544
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 545
end -- 543
function Play.prototype.recipeViews(self) -- 761
	local out = {} -- 762
	local i = 0 -- 763
	do -- 763
		i = 0 -- 764
		while i < #CRAFT_RECIPES do -- 764
			local r = CRAFT_RECIPES[i + 1] -- 765
			local cost = {} -- 766
			if r.cost.wood ~= nil then -- 766
				cost.wood = r.cost.wood -- 768
			end -- 768
			if r.cost.bell ~= nil then -- 768
				cost.bell = r.cost.bell -- 771
			end -- 771
			out[#out + 1] = { -- 773
				id = r.id, -- 774
				name = r.name, -- 775
				desc = r.desc, -- 776
				enhancedEffect = r.enhancedEffect, -- 777
				cost = cost, -- 778
				crafted = self.run.story.craftedWeapon == r.id -- 779
			} -- 779
			i = i + 1 -- 764
		end -- 764
	end -- 764
	if self.archive.artifactOwned then -- 764
		out[#out + 1] = { -- 784
			id = ARTIFACT_WEAPON_ID, -- 785
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 786
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 787
			enhancedEffect = "light", -- 788
			cost = {}, -- 789
			crafted = true -- 790
		} -- 790
	end -- 790
	return out -- 793
end -- 761
function Play.prototype.syncCraftBench(self) -- 797
	local view = self.craftBench -- 798
	local inv = self.run.inventory -- 799
	view.inventory = { -- 800
		wood = inv.wood, -- 800
		bell = inv.bell, -- 800
		scrap = inv.scrap, -- 800
		wedge = inv.wedge, -- 800
		ammo = inv.ammo -- 800
	} -- 800
	view.recipes = self:recipeViews() -- 801
	view.equippedWeapon = self.equippedWeapon -- 802
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 803
	if view.justCraftedTimer > 0 then -- 803
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 805
	end -- 805
end -- 797
function Play.prototype.openCraftBench(self) -- 810
	if self.room.key ~= "escort3" or self.craftBench.active then -- 810
		return -- 812
	end -- 812
	self.jumpBufT = 0 -- 814
	self.craftBench.active = true -- 815
	self.carryOn = false -- 816
	self.run.story.carry = false -- 817
	self.player.vx = 0 -- 818
	self.player.vy = 0 -- 819
	self.craftBench.justCraftedTimer = 0 -- 820
	self:syncCraftBench() -- 821
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 822
	self:log("开工台") -- 823
	self:emit( -- 824
		"benchOpen", -- 824
		{ -- 824
			recipes = __TS__ArrayMap( -- 825
				self.craftBench.recipes, -- 825
				function(____, r) return r.id end -- 825
			), -- 825
			inventory = self.craftBench.inventory, -- 826
			carry = self.carryOn -- 827
		} -- 827
	) -- 827
end -- 810
function Play.prototype.closeCraftBench(self) -- 832
	if not self.craftBench.active then -- 832
		return -- 834
	end -- 834
	self.craftBench.active = false -- 836
	self.craftBench.justCraftedTimer = 0 -- 837
	self.carryOn = true -- 838
	self.run.story.carry = true -- 839
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 840
	self:log("离站背起") -- 841
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 842
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 842
		self:triggerDeferredEscort3Draft() -- 844
	end -- 844
end -- 832
function Play.prototype.triggerDeferredEscort3Draft(self) -- 849
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 849
		return false -- 851
	end -- 851
	if self.run.story.talents == nil then -- 851
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 854
	end -- 854
	local st = self.run.story.talents -- 856
	if not st.deferred and st.room == "escort3" then -- 856
		return false -- 858
	end -- 858
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 860
	if self.useEscortDeathSummary and #st.offers > 0 then -- 860
		self.jumpBufT = 0 -- 862
		self.talentModalActive = true -- 863
	end -- 863
	self.sessionDirty = true -- 865
	return #st.offers > 0 -- 866
end -- 849
function Play.prototype.openTalentDraft(self) -- 870
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 870
		self.jumpBufT = 0 -- 872
		self.talentModalActive = true -- 873
	end -- 873
end -- 870
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 881
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 881
		return false -- 883
	end -- 883
	local recipe = findRecipe(recipeId) -- 885
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 885
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 887
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 888
		return false -- 889
	end -- 889
	local missing = missingMaterials(self.run.inventory, recipe) -- 891
	if #missing > 0 then -- 891
		self:flashSet( -- 893
			"缺料 · " .. table.concat(missing, " / "), -- 893
			1.6 -- 893
		) -- 893
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 894
		return false -- 895
	end -- 895
	payMaterials(self.run.inventory, recipe) -- 897
	self.handledCraftRequests[requestId] = true -- 898
	self.run.story.craftedWeapon = recipe.id -- 899
	self.run.story.equippedWeapon = recipe.id -- 900
	self.equippedWeapon = recipe.id -- 901
	self.sessionDirty = true -- 902
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 903
	self.craftBench.firstCraftDone = true -- 904
	self:syncCraftBench() -- 905
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 906
	self:log("改制 " .. recipe.id) -- 907
	self:emit("benchCraft", { -- 908
		recipeId = recipe.id, -- 909
		weapon = recipe.id, -- 910
		effect = recipe.enhancedEffect, -- 911
		wood = self.run.inventory.wood, -- 912
		bell = self.run.inventory.bell -- 913
	}) -- 913
	return true -- 915
end -- 881
function Play.prototype.equipWeapon(self, weaponId) -- 919
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 920
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 920
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 922
		return false -- 923
	end -- 923
	self.equippedWeapon = weaponId -- 925
	self.run.story.equippedWeapon = weaponId -- 926
	self.sessionDirty = true -- 927
	self:syncCraftBench() -- 928
	self:flashSet( -- 929
		"已装备 " .. weaponNameOf(weaponId), -- 929
		1 -- 929
	) -- 929
	self:emit("benchEquip", {weapon = weaponId}) -- 930
	return true -- 931
end -- 919
function Play.prototype.toggleArtifactWeapon(self) -- 935
	if not self.archive.artifactOwned or self.childMode then -- 935
		return false -- 937
	end -- 937
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 937
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 940
		return self:equipWeapon(fallback) -- 941
	end -- 941
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 943
end -- 935
function Play.prototype.exportSession(self) -- 947
	self:syncStory() -- 948
	local story = self.run.story -- 949
	local inv = self.run.inventory -- 950
	local taken = {} -- 951
	for k in pairs(self.run.taken) do -- 952
		if self.run.taken[k] == true then -- 952
			taken[#taken + 1] = k -- 954
		end -- 954
	end -- 954
	local segments = {} -- 957
	for k in pairs(story.segments) do -- 958
		if story.segments[k] == true then -- 958
			segments[#segments + 1] = k -- 960
		end -- 960
	end -- 960
	local props = {} -- 963
	for k in pairs(self.run.props) do -- 964
		local st = self.run.props[k] -- 965
		if st ~= nil then -- 965
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 967
		end -- 967
	end -- 967
	local talentRanks = {} -- 976
	if story.talents ~= nil then -- 976
		local ti = 0 -- 978
		do -- 978
			ti = 0 -- 979
			while ti < #ALL_TALENTS do -- 979
				local tid = ALL_TALENTS[ti + 1] -- 980
				local rk = story.talents.ranks[tid] or 0 -- 981
				if rk > 0 then -- 981
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 983
				end -- 983
				ti = ti + 1 -- 979
			end -- 979
		end -- 979
	end -- 979
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 989
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 990
	local ____self_run_seed_6 = self.run.seed -- 991
	local ____story_route_7 = story.route -- 992
	local ____story_hp_8 = story.hp -- 993
	local ____story_maxHp_9 = story.maxHp -- 994
	local ____story_hpAtGate_10 = story.hpAtGate -- 995
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 996
	local ____story_settled_12 = story.settled -- 997
	local ____self_phase_13 = self.phase -- 998
	local ____story_countTick_14 = story.countTick -- 999
	local ____story_phaseTick_15 = story.phaseTick -- 1000
	local ____story_handTicks_16 = story.handTicks -- 1001
	local ____story_handDone_17 = story.handDone -- 1002
	local ____story_lineSaid_18 = story.lineSaid -- 1003
	local ____story_tied_19 = story.tied -- 1004
	local ____story_carry_20 = story.carry -- 1005
	local ____story_escortDone_21 = story.escortDone -- 1006
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1007
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1008
	local ____inv_wood_24 = inv.wood -- 1009
	local ____inv_bell_25 = inv.bell -- 1010
	local ____inv_scrap_26 = inv.scrap -- 1011
	local ____inv_wedge_27 = inv.wedge -- 1012
	local ____inv_ammo_28 = inv.ammo -- 1013
	local ____inv_shield_29 = inv.shield -- 1014
	local ____inv_pass_30 = inv.pass -- 1015
	local ____inv_quickbelt_31 = inv.quickbelt -- 1016
	local ____taken_32 = taken -- 1017
	local ____segments_33 = segments -- 1018
	local ____self_cartAxle_34 = self.cartAxle -- 1019
	local ____self_cartDocked_35 = self.cartDocked -- 1020
	local ____self_run_route_36 = self.run.route -- 1021
	local ____self_run_joined_37 = self.run.joined -- 1022
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1023
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1024
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1025
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1026
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1027
	local ____talentRanks_43 = talentRanks -- 1028
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1029
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1030
	local ____temp_0 -- 1031
	if story.talents ~= nil then -- 1031
		____temp_0 = story.talents.deferred -- 1031
	else -- 1031
		____temp_0 = false -- 1031
	end -- 1031
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1032
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1033
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1034
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1035
	local ____props_50 = props -- 1036
	local ____table_escortFailed_1 -- 1037
	if self.escortFailed then -- 1037
		____table_escortFailed_1 = nil -- 1037
	else -- 1037
		____table_escortFailed_1 = self.player.x -- 1037
	end -- 1037
	local ____table_escortFailed_2 -- 1038
	if self.escortFailed then -- 1038
		____table_escortFailed_2 = nil -- 1038
	else -- 1038
		____table_escortFailed_2 = self.player.y -- 1038
	end -- 1038
	local ____table_escortFailed_3 -- 1039
	if self.escortFailed then -- 1039
		____table_escortFailed_3 = nil -- 1039
	else -- 1039
		____table_escortFailed_3 = self.player.depth -- 1039
	end -- 1039
	return { -- 987
		roomKey = ____temp_4, -- 989
		checkpoint = ____temp_5, -- 990
		seed = ____self_run_seed_6, -- 991
		route = ____story_route_7, -- 992
		hp = ____story_hp_8, -- 993
		maxHp = ____story_maxHp_9, -- 994
		hpAtGate = ____story_hpAtGate_10, -- 995
		maxHpAtGate = ____story_maxHpAtGate_11, -- 996
		settled = ____story_settled_12, -- 997
		phase = ____self_phase_13, -- 998
		countTick = ____story_countTick_14, -- 999
		phaseTick = ____story_phaseTick_15, -- 1000
		handTicks = ____story_handTicks_16, -- 1001
		handDone = ____story_handDone_17, -- 1002
		lineSaid = ____story_lineSaid_18, -- 1003
		tied = ____story_tied_19, -- 1004
		carry = ____story_carry_20, -- 1005
		escortDone = ____story_escortDone_21, -- 1006
		craftedWeapon = ____story_craftedWeapon_22, -- 1007
		equippedWeapon = ____self_equippedWeapon_23, -- 1008
		wood = ____inv_wood_24, -- 1009
		bell = ____inv_bell_25, -- 1010
		scrap = ____inv_scrap_26, -- 1011
		wedge = ____inv_wedge_27, -- 1012
		ammo = ____inv_ammo_28, -- 1013
		shield = ____inv_shield_29, -- 1014
		pass = ____inv_pass_30, -- 1015
		quickbelt = ____inv_quickbelt_31, -- 1016
		taken = ____taken_32, -- 1017
		segments = ____segments_33, -- 1018
		cartAxle = ____self_cartAxle_34, -- 1019
		cartDocked = ____self_cartDocked_35, -- 1020
		campaignRoute = ____self_run_route_36, -- 1021
		joined = ____self_run_joined_37, -- 1022
		c1Latch = ____self_run_c1Latch_38, -- 1023
		c2Latch = ____self_run_c2Latch_39, -- 1024
		talentSeed = ____temp_40, -- 1025
		talentRoom = ____temp_41, -- 1026
		talentOffers = ____temp_42, -- 1027
		talentRanks = ____talentRanks_43, -- 1028
		escortAttempt = ____temp_44, -- 1029
		escortVariant = ____temp_45, -- 1030
		talentDeferred = ____temp_0, -- 1031
		talentVitality = ____temp_46, -- 1032
		talentReload = ____temp_47, -- 1033
		talentGuard = ____temp_48, -- 1034
		talentCraft = ____temp_49, -- 1035
		props = ____props_50, -- 1036
		playerX = ____table_escortFailed_1, -- 1037
		playerY = ____table_escortFailed_2, -- 1038
		playerDepth = ____table_escortFailed_3, -- 1039
		gateTick = self.gateTick, -- 1040
		hasBottle = self.hasBottle, -- 1041
		villagePassed = self.passed -- 1042
	} -- 1042
end -- 947
function Play.prototype.submitFeIntent(self, intent) -- 1050
	local kind = intent == nil and "" or intent.kind -- 1051
	if kind == "gateReunionHold" then -- 1051
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1051
			return false -- 1054
		end -- 1054
		local holding = intent.holding == true -- 1056
		self.intentGateReunionHold = holding -- 1057
		if not holding and self.phase == "gate-wait" then -- 1057
			if self.handTicks > 0 then -- 1057
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1060
			end -- 1060
			self.handTicks = 0 -- 1062
			self.handArmed = true -- 1063
		end -- 1063
		return true -- 1065
	end -- 1065
	if kind == "reloadOpen" then -- 1065
		local camp = self.room.campaign -- 1068
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1068
			return false -- 1070
		end -- 1070
		self:beginReload() -- 1072
		return self.reloadOpen -- 1073
	end -- 1073
	if kind == "reloadPathPreview" then -- 1073
		local path = intent.path -- 1076
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1077
	end -- 1077
	if kind == "reloadTapNode" then -- 1077
		local node = intent.node -- 1080
		if type(node) == "number" then -- 1080
			self:reloadTapNode(node) -- 1082
			return true -- 1083
		end -- 1083
		return false -- 1085
	end -- 1085
	if kind == "reloadPathCommit" then -- 1085
		local path = intent.path -- 1088
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1088
			local list = path -- 1090
			local i = 0 -- 1091
			do -- 1091
				i = 0 -- 1092
				while i < #list do -- 1092
					do -- 1092
						if i == 0 and list[i + 1] == RELOAD_START then -- 1092
							goto __continue85 -- 1094
						end -- 1094
						self:reloadTapNode(list[i + 1]) -- 1096
					end -- 1096
					::__continue85:: -- 1096
					i = i + 1 -- 1092
				end -- 1092
			end -- 1092
			return true -- 1098
		end -- 1098
		return false -- 1100
	end -- 1100
	if kind == "reloadCancel" then -- 1100
		self:closeReloadPuzzle() -- 1103
		return true -- 1104
	end -- 1104
	if kind == "craftSubmit" then -- 1104
		local recipeId = intent.recipeId -- 1107
		local requestId = intent.requestId -- 1108
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1108
			return self:craftAtBench(recipeId, requestId) -- 1110
		end -- 1110
		return false -- 1112
	end -- 1112
	if kind == "craftEquip" then -- 1112
		local weaponId = intent.weaponId -- 1115
		if type(weaponId) == "string" then -- 1115
			return self:equipWeapon(weaponId) -- 1117
		end -- 1117
		return false -- 1119
	end -- 1119
	if kind == "craftClose" then -- 1119
		self:closeCraftBench() -- 1122
		return true -- 1123
	end -- 1123
	if kind == "chooseTalent" then -- 1123
		local slot = intent.slot -- 1126
		if type(slot) == "number" then -- 1126
			return self:chooseTalent(slot) -- 1128
		end -- 1128
		return false -- 1130
	end -- 1130
	if kind == "wellPick" then -- 1130
		return self:pickWell() -- 1133
	end -- 1133
	if kind == "museumInteract" then -- 1133
		local target = type(intent.target) == "string" and intent.target or "" -- 1136
		if target == "well_pickup" or target == "well" then -- 1136
			return self:pickWell() -- 1138
		end -- 1138
		if self.room.key ~= "museum" then -- 1138
			return false -- 1141
		end -- 1141
		return self:triggerMuseumIntent(target) -- 1143
	end -- 1143
	return false -- 1145
end -- 1050
function Play.prototype.triggerMuseumIntent(self, target) -- 1149
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1150
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1153
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1154
	if self.phase == "museum-cabinet" then -- 1154
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1154
			self.pendingMuseumIntentTarget = "cabinet" -- 1157
			return true -- 1158
		end -- 1158
	end -- 1158
	if self.phase == "museum-hall" then -- 1158
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1158
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1163
			return true -- 1164
		end -- 1164
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1164
			self.pendingMuseumIntentTarget = "hall" -- 1167
			return true -- 1168
		end -- 1168
	end -- 1168
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1168
		self.pendingMuseumIntentTarget = "lamp" -- 1174
		return true -- 1175
	end -- 1175
	if self.phase == "museum-return" then -- 1175
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1175
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1180
			return true -- 1181
		end -- 1181
	end -- 1181
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1181
		self.pendingMuseumIntentTarget = "done" -- 1185
		return true -- 1186
	end -- 1186
	return false -- 1188
end -- 1149
function Play.prototype.captureCheckpoint(self, id) -- 1192
	local inv = self.run.inventory -- 1193
	self.checkpointSnap = { -- 1194
		id = id, -- 1195
		wood = inv.wood, -- 1196
		bell = inv.bell, -- 1197
		scrap = inv.scrap, -- 1198
		wedge = inv.wedge, -- 1199
		ammo = inv.ammo, -- 1200
		shield = inv.shield, -- 1201
		pass = inv.pass, -- 1202
		quickbelt = inv.quickbelt, -- 1203
		crafted = self.run.story.craftedWeapon, -- 1204
		equipped = self.equippedWeapon, -- 1205
		carry = self.carryOn -- 1206
	} -- 1206
	self.run.story.cp = self.checkpointSnap -- 1208
end -- 1192
function Play.prototype.applyCheckpointSnap(self, id) -- 1212
	local snap = self.run.story.cp -- 1213
	if snap == nil or snap.id ~= id then -- 1213
		return false -- 1215
	end -- 1215
	self.checkpointSnap = snap -- 1217
	local inv = self.run.inventory -- 1218
	inv.wood = snap.wood -- 1219
	inv.bell = snap.bell -- 1220
	inv.scrap = snap.scrap -- 1221
	inv.wedge = snap.wedge -- 1222
	inv.ammo = snap.ammo -- 1223
	inv.shield = snap.shield -- 1224
	inv.pass = snap.pass -- 1225
	inv.quickbelt = snap.quickbelt -- 1226
	self.run.story.craftedWeapon = snap.crafted -- 1227
	self.equippedWeapon = snap.equipped -- 1228
	self.run.story.equippedWeapon = snap.equipped -- 1229
	self.carryOn = snap.carry -- 1230
	self.run.story.carry = snap.carry -- 1231
	self.craftBench.active = false -- 1232
	self:syncCraftBench() -- 1233
	return true -- 1234
end -- 1212
function Play.prototype.restoreStory(self) -- 1237
	local story = self.run.story -- 1238
	if story == nil then -- 1238
		return -- 1240
	end -- 1240
	if story.maxHp > 0 then -- 1240
		self.maxHp = story.maxHp -- 1243
		self.hp = math.max( -- 1244
			1, -- 1244
			math.min(story.hp, story.maxHp) -- 1244
		) -- 1244
	end -- 1244
	self.storyRoute = story.route -- 1246
	self.storySettled = story.settled -- 1247
	self.hpAtGate = story.hpAtGate -- 1248
	self.maxHpAtGate = story.maxHpAtGate -- 1249
	self.handDone = story.handDone -- 1250
	self.lineSaid = story.lineSaid -- 1251
	self.tied = story.handDone -- 1252
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1253
	self.museumReturn = story.museumReturn -- 1254
	story.museumReturn = false -- 1255
	self.escortDone = story.escortDone -- 1256
	self:syncCraftBench() -- 1257
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1257
		self.cartAxle = self.room.cart.endX -- 1259
		self.cartDocked = true -- 1260
	end -- 1260
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1262
	self.waterSeen = story.segments.water_lantern == true -- 1264
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1264
		self:applyCheckpointSnap(self.checkpoint) -- 1267
	end -- 1267
	if self.room.key == "tower" and story.route == "soldier" then -- 1267
		self.carryOn = false -- 1271
		self.run.story.carry = false -- 1272
		self.player.w = SOLDIER_W -- 1273
		self.player.h = SOLDIER_H -- 1274
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1275
		self.partner = { -- 1276
			x = math.max(self.ox + 408, self.player.x - 24), -- 1277
			y = 0, -- 1278
			depth = 0, -- 1279
			depthSpeed = 0, -- 1280
			vx = 0, -- 1281
			vy = 0, -- 1282
			w = CHILD_W, -- 1283
			h = CHILD_H, -- 1284
			onGround = true, -- 1285
			facing = 1, -- 1286
			crouch = false, -- 1287
			rollT = 0, -- 1288
			covered = false, -- 1289
			alive = true -- 1290
		} -- 1290
	end -- 1290
	if self.room.key == "tower" then -- 1290
		if story.segments.tower_door == true then -- 1290
			self:openTowerDoor() -- 1296
		end -- 1296
		self.towerHanded = story.segments.tower_handover == true -- 1298
		self.deskHold = 0 -- 1299
		if story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1299
			self.phase = story.phase -- 1301
			self.phaseTick = 0 -- 1302
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1302
				self.player.x = self.ox + 605 -- 1304
				self.player.y = 0 -- 1305
				if story.route == "soldier" and self.partner.alive then -- 1305
					self.partner.x = self.ox + 568 -- 1307
					self.partner.y = 0 -- 1308
					self.partner.facing = 1 -- 1309
				end -- 1309
			end -- 1309
		end -- 1309
	end -- 1309
	if self.room.key == "prologue" then -- 1309
		local ph = story.phase -- 1316
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1316
			self.phase = ph -- 1318
			self.phaseTick = story.phaseTick -- 1319
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1320
			self.player.y = 0 -- 1321
			self.player.depth = 0 -- 1322
			self.player.vx = 0 -- 1323
			self.partner.x = self.ox + 300 -- 1324
			self.partner.y = 0 -- 1325
			self.partner.depth = 0 -- 1326
			self.partner.vx = 0 -- 1327
			self.partner.alive = true -- 1328
			if ph == "prologue-follow" then -- 1328
				self.partner.crouch = false -- 1330
				self.partner.h = CHILD_H -- 1331
			else -- 1331
				self.partner.crouch = true -- 1333
				self.partner.h = CHILD_CROUCH_H -- 1334
			end -- 1334
			self.cam.x = self.player.x -- 1336
		end -- 1336
		return -- 1338
	end -- 1338
	if self.room.key ~= "gate" then -- 1338
		return -- 1341
	end -- 1341
	local ____temp_51 -- 1343
	if self.room.story == nil then -- 1343
		____temp_51 = nil -- 1343
	else -- 1343
		____temp_51 = self.room.story.gate -- 1343
	end -- 1343
	local g = ____temp_51 -- 1343
	if g == nil then -- 1343
		return -- 1345
	end -- 1345
	if story.phase == "gate-send" then -- 1345
		self.phase = "gate-send" -- 1349
		self.gateTick = g.holdTicks -- 1350
		self.gateSpawned = 4 -- 1351
		self.enemies = {} -- 1352
		self.player.x = self.ox + g.doorX - 40 -- 1353
		self.player.y = 0 -- 1354
		self.player.depth = 0 -- 1355
		self.player.vx = 0 -- 1356
		self.player.vy = 0 -- 1357
		self.player.onGround = true -- 1358
		self.partner.x = self.ox + g.waitX -- 1359
		self.partner.y = 0 -- 1360
		self.partner.depth = 0 -- 1361
		self.partner.alive = true -- 1362
		self.cam.x = self.player.x -- 1363
		self.handTicks = 0 -- 1364
		self.handArmed = false -- 1365
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1366
		return -- 1367
	end -- 1367
	if not story.settled then -- 1367
		return -- 1370
	end -- 1370
	self.gateTick = g.holdTicks -- 1373
	self.gateSpawned = 4 -- 1374
	self.enemies = {} -- 1375
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1375
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1377
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1378
		self:swapToChild(g.doorX + 30) -- 1379
		self.countPrevMove = 0 -- 1380
		self.countArmed = false -- 1381
		return -- 1382
	end -- 1382
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1382
		self.phase = story.phase -- 1385
		self.countTick = ____exports.GATE_COUNT_END -- 1386
		self.phaseTick = story.phaseTick -- 1387
		self:swapToChild(g.doorX + 30) -- 1388
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1389
			0, -- 1389
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1389
		) -- 1389
		self.handArmed = false -- 1390
	end -- 1390
end -- 1237
function Play.prototype.buildWorld(self) -- 1395
	local room = self.room -- 1396
	self.boxes = {} -- 1397
	self.floors = {} -- 1398
	local i = 0 -- 1399
	do -- 1399
		i = 0 -- 1400
		while i < #room.floors do -- 1400
			local f = room.floors[i + 1] -- 1401
			local ____self_floors_52 = self.floors -- 1401
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1402
			i = i + 1 -- 1400
		end -- 1400
	end -- 1400
	do -- 1400
		i = 0 -- 1404
		while i < #room.solids do -- 1404
			local s = room.solids[i + 1] -- 1405
			if not s.decorative then -- 1405
				local ____self_boxes_64 = self.boxes -- 1411
				local ____s_x_55 = s.x -- 1412
				local ____temp_56 = s.x + s.w -- 1412
				local ____s_y_57 = s.y -- 1412
				local ____temp_58 = s.y + s.h -- 1412
				local ____temp_53 -- 1413
				if room.depth == nil then -- 1413
					____temp_53 = nil -- 1413
				else -- 1413
					____temp_53 = s.depth -- 1413
				end -- 1413
				local ____temp_59 = s.passable == true -- 1414
				local ____s_label_60 = s.label -- 1414
				local ____s_id_61 = s.id -- 1415
				local ____temp_62 = s.soft == true -- 1415
				local ____temp_63 = s.hidden == true -- 1415
				local ____temp_54 -- 1416
				if s.breakable == nil then -- 1416
					____temp_54 = nil -- 1416
				else -- 1416
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1416
				end -- 1416
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1411
					x0 = ____s_x_55, -- 1412
					x1 = ____temp_56, -- 1412
					y0 = ____s_y_57, -- 1412
					y1 = ____temp_58, -- 1412
					depth = ____temp_53, -- 1413
					passable = ____temp_59, -- 1414
					label = ____s_label_60, -- 1414
					id = ____s_id_61, -- 1415
					soft = ____temp_62, -- 1415
					hidden = ____temp_63, -- 1415
					breakable = ____temp_54, -- 1416
					interact = s.interact -- 1417
				} -- 1417
			end -- 1417
			i = i + 1 -- 1404
		end -- 1404
	end -- 1404
	do -- 1404
		i = 0 -- 1421
		while i < #room.stairs do -- 1421
			local st = room.stairs[i + 1] -- 1422
			local n = st.steps + 1 -- 1423
			local stepW = (st.x1 - st.x0) / n -- 1424
			local k = 0 -- 1425
			do -- 1425
				k = 0 -- 1426
				while k < n do -- 1426
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1427
					local x0 = st.x0 + stepW * k -- 1428
					local ____self_boxes_68 = self.boxes -- 1431
					local ____temp_66 = x0 + stepW -- 1432
					local ____temp_67 = -8 -- 1432
					local ____temp_65 -- 1433
					if room.depth == nil then -- 1433
						____temp_65 = nil -- 1433
					else -- 1433
						____temp_65 = st.depth -- 1433
					end -- 1433
					____self_boxes_68[#____self_boxes_68 + 1] = { -- 1431
						x0 = x0, -- 1432
						x1 = ____temp_66, -- 1432
						y0 = ____temp_67, -- 1432
						y1 = y, -- 1432
						depth = ____temp_65, -- 1433
						passable = true -- 1434
					} -- 1434
					k = k + 1 -- 1426
				end -- 1426
			end -- 1426
			i = i + 1 -- 1421
		end -- 1421
	end -- 1421
end -- 1395
function Play.prototype.setupCampaign(self) -- 1444
	local wr = self.room -- 1445
	local c = wr.campaign -- 1446
	if c == nil then -- 1446
		return -- 1448
	end -- 1448
	self.roomStartTick = self.run.ticks -- 1450
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1450
		self.run.joined = true -- 1454
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1454
		local ____self_run_73 = self.run -- 1457
		local ____temp_72 -- 1457
		if wr.key == "s2-drygoods" then -- 1457
			local ____temp_71 = self.run.route ~= "drygoods" -- 1458
			if not ____temp_71 then -- 1458
				local ____opt_69 = self.run.props.s2_board -- 1458
				____temp_71 = (____opt_69 and ____opt_69.broken) == true -- 1458
			end -- 1458
			____temp_72 = ____temp_71 -- 1458
		else -- 1458
			____temp_72 = wr.key == "c1-yard" and self.run.c1Latch -- 1459
		end -- 1459
		____self_run_73.joined = ____temp_72 -- 1457
	end -- 1457
	local x = wr.minX + 60 -- 1461
	local y = 0 -- 1462
	local depth = 0 -- 1463
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1463
		x = wr.minX + 210 -- 1465
		depth = -32 -- 1466
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1466
		x = wr.minX + 40 -- 1468
		y = 32 -- 1469
		depth = 32 -- 1470
	end -- 1470
	self.player = { -- 1472
		x = x, -- 1473
		y = y, -- 1473
		depth = depth, -- 1473
		depthSpeed = 0, -- 1473
		vx = 0, -- 1473
		vy = 0, -- 1473
		w = SOLDIER_W, -- 1474
		h = SOLDIER_H, -- 1474
		onGround = y <= 0, -- 1474
		facing = 1, -- 1474
		crouch = false, -- 1474
		rollT = 0, -- 1474
		covered = false, -- 1474
		alive = true -- 1474
	} -- 1474
	self.coyoteT = 0 -- 1476
	self.jumpBufT = 0 -- 1477
	self.playerJumped = false -- 1478
	self.jumpCutActive = false -- 1479
	self.partner = { -- 1480
		x = x + 60, -- 1481
		y = y, -- 1481
		depth = depth, -- 1481
		depthSpeed = 0, -- 1481
		vx = 0, -- 1481
		vy = 0, -- 1481
		w = CHILD_W, -- 1482
		h = CHILD_H, -- 1482
		onGround = y <= 0, -- 1482
		facing = 1, -- 1482
		crouch = false, -- 1482
		rollT = 0, -- 1482
		covered = false, -- 1482
		alive = true -- 1482
	} -- 1482
	self.cam.x = x -- 1484
	self.cam.y = y + CAM_LOOK_UP -- 1485
	self.phase = "run" -- 1486
	self.hp = self.maxHp -- 1487
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1487
		if self.run.story.talents == nil then -- 1487
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1490
		end -- 1490
		local st = self.run.story.talents -- 1492
		local variants = ESCORT_VARIANTS[wr.key] -- 1493
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1493
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1495
		else -- 1495
			st.variant = 0 -- 1497
		end -- 1497
		if wr.key == "escort3" then -- 1497
			if st.room ~= "escort3" then -- 1497
				st.room = "escort3" -- 1503
				st.deferred = true -- 1504
				st.offers = {} -- 1505
			end -- 1505
		else -- 1505
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1508
		end -- 1508
	end -- 1508
	self:buildEnemies() -- 1511
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1512
	local i = 0 -- 1513
	do -- 1513
		i = 0 -- 1514
		while i < #self.boxes do -- 1514
			do -- 1514
				local b = self.boxes[i + 1] -- 1515
				if b.id == nil then -- 1515
					goto __continue157 -- 1517
				end -- 1517
				local st = self.run.props[b.id] -- 1519
				if st ~= nil then -- 1519
					b.broken = st.broken -- 1521
					local ____temp_74 -- 1522
					if b.breakable == nil then -- 1522
						____temp_74 = nil -- 1522
					else -- 1522
						____temp_74 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1522
					end -- 1522
					b.breakable = ____temp_74 -- 1522
					b.hidden = b.hidden == true and st.revealed ~= true -- 1523
					if b.hidden then -- 1523
						b.broken = true -- 1525
					end -- 1525
				elseif b.hidden == true then -- 1525
					b.broken = true -- 1529
				end -- 1529
			end -- 1529
			::__continue157:: -- 1529
			i = i + 1 -- 1514
		end -- 1514
	end -- 1514
	if wr.cart.bodyW > 0 then -- 1514
		self.cartAxle = wr.cart.startX -- 1533
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1533
			self.cartAxle = wr.cart.endX -- 1535
			self.cartDocked = true -- 1536
		end -- 1536
	end -- 1536
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1539
end -- 1444
function Play.prototype.log(self, line) -- 1542
	local ____self_run_log_75 = self.run.log -- 1542
	____self_run_log_75[#____self_run_log_75 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1543
	if #self.run.log > 120 then -- 1543
		table.remove(self.run.log, 1) -- 1545
	end -- 1545
end -- 1542
function Play.prototype.buildEnemies(self) -- 1549
	self.enemies = {} -- 1550
	if self.isCampaign then -- 1550
		local variants = ESCORT_VARIANTS[self.room.key] -- 1552
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1553
		local ____useVariant_79 -- 1558
		if useVariant then -- 1558
			local ____temp_78 = #variants - 1 -- 1559
			local ____opt_76 = self.run.story.talents -- 1559
			____useVariant_79 = math.max( -- 1559
				0, -- 1559
				math.min(____temp_78, ____opt_76 and ____opt_76.variant or 0) -- 1559
			) -- 1559
		else -- 1559
			____useVariant_79 = 0 -- 1560
		end -- 1560
		local vIdx = ____useVariant_79 -- 1558
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1561
		local i = 0 -- 1562
		do -- 1562
			i = 0 -- 1563
			while i < #spawnList do -- 1563
				local sp = spawnList[i + 1] -- 1564
				local kind = sp.kind or "gunner" -- 1565
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1566
				local sx = useVariant and self.ox + sp.x or sp.x -- 1567
				local ____self_enemies_80 = self.enemies -- 1567
				____self_enemies_80[#____self_enemies_80 + 1] = { -- 1568
					x = sx, -- 1569
					y = sp.y, -- 1569
					depth = sp.depth, -- 1569
					w = 26, -- 1569
					h = sp.h, -- 1569
					alive = true, -- 1569
					hitT = 0, -- 1569
					warnT = 0, -- 1569
					fireCd = 40, -- 1569
					kind = kind, -- 1570
					shieldHp = hp, -- 1570
					shieldHpMax = hp, -- 1570
					drop = sp.drop or "none", -- 1570
					homeX = sx, -- 1571
					swingT = 0, -- 1571
					awake = false, -- 1571
					squad = i -- 1571
				} -- 1571
				i = i + 1 -- 1563
			end -- 1563
		end -- 1563
		return -- 1574
	end -- 1574
	if self.room.key == "checkpoint" then -- 1574
		local ____self_enemies_81 = self.enemies -- 1574
		____self_enemies_81[#____self_enemies_81 + 1] = { -- 1577
			x = self.ox + 430, -- 1577
			y = 0, -- 1577
			w = 26, -- 1577
			h = 84, -- 1577
			alive = true, -- 1577
			hitT = 0, -- 1577
			warnT = 0, -- 1577
			fireCd = 0 -- 1577
		} -- 1577
		local ____self_enemies_82 = self.enemies -- 1577
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1578
			x = self.ox + 505, -- 1578
			y = 0, -- 1578
			w = 26, -- 1578
			h = 84, -- 1578
			alive = true, -- 1578
			hitT = 0, -- 1578
			warnT = 0, -- 1578
			fireCd = 0 -- 1578
		} -- 1578
		return -- 1579
	end -- 1579
	if self.room.key == "street" then -- 1579
		local ____self_enemies_83 = self.enemies -- 1579
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1583
			x = self.ox + 340, -- 1583
			y = 0, -- 1583
			w = 26, -- 1583
			h = 84, -- 1583
			alive = true, -- 1583
			hitT = 0, -- 1583
			warnT = 0, -- 1583
			fireCd = 0 -- 1583
		} -- 1583
		local ____self_enemies_84 = self.enemies -- 1583
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1584
			x = self.ox + 560, -- 1584
			y = 0, -- 1584
			w = 26, -- 1584
			h = 84, -- 1584
			alive = true, -- 1584
			hitT = 0, -- 1584
			warnT = 0, -- 1584
			fireCd = 0 -- 1584
		} -- 1584
	end -- 1584
end -- 1549
function Play.prototype.emit(self, name, data) -- 1590
	local ____self_events_85 = self.events -- 1590
	____self_events_85[#____self_events_85 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1591
	self.eventSeq = self.eventSeq + 1 -- 1592
	if #self.events > 256 then -- 1592
		table.remove(self.events, 1) -- 1594
	end -- 1594
end -- 1590
function Play.prototype.drainEvents(self) -- 1602
	local out = self.events -- 1603
	self.events = {} -- 1604
	return out -- 1605
end -- 1602
function Play.prototype.adoptEvents(self, events) -- 1614
	if #events == 0 then -- 1614
		return -- 1616
	end -- 1616
	local keep = {} -- 1618
	local i = 0 -- 1619
	do -- 1619
		i = 0 -- 1620
		while i < #events do -- 1620
			do -- 1620
				local e = events[i + 1] -- 1621
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1621
					goto __continue178 -- 1623
				end -- 1623
				keep[#keep + 1] = e -- 1625
			end -- 1625
			::__continue178:: -- 1625
			i = i + 1 -- 1620
		end -- 1620
	end -- 1620
	if #keep == 0 then -- 1620
		return -- 1628
	end -- 1628
	self.events = __TS__ArrayConcat(keep, self.events) -- 1630
	do -- 1630
		i = 0 -- 1631
		while i < #self.events do -- 1631
			self.events[i + 1].seq = i -- 1632
			i = i + 1 -- 1631
		end -- 1631
	end -- 1631
	self.eventSeq = #self.events -- 1634
end -- 1614
function Play.prototype.talentRank(self, talent) -- 1637
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1637
		return self.run.story.talents.ranks[talent] or 0 -- 1639
	end -- 1639
	return 0 -- 1641
end -- 1637
function Play.prototype.reloadNeedTicks(self) -- 1645
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1646
end -- 1645
function Play.prototype.getStoryTalentOffers(self) -- 1650
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1650
		return {} -- 1652
	end -- 1652
	local st = self.run.story.talents -- 1654
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1655
end -- 1650
function Play.prototype.getStoryTalentRanks(self) -- 1659
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1659
		return nil -- 1661
	end -- 1661
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1663
end -- 1659
function Play.prototype.getEscortAttempt(self) -- 1667
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1668
end -- 1667
function Play.prototype.chooseTalent(self, slot) -- 1671
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1671
		return false -- 1673
	end -- 1673
	local st = self.run.story.talents -- 1675
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1676
	if st == nil or talent == nil then -- 1676
		return false -- 1678
	end -- 1678
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1680
	st.offers = {} -- 1681
	self.talentModalActive = false -- 1682
	local extraMsg = "" -- 1683
	if talent == "vitality" then -- 1683
		self.maxHp = self.maxHp + 1 -- 1685
		self.hp = self.hp + 1 -- 1686
		self.run.story.maxHp = self.maxHp -- 1687
		self.run.story.hp = self.hp -- 1688
	elseif talent == "salvage" then -- 1688
		local inv = self.run.inventory -- 1690
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1690
			inv.wood = inv.wood + 1 -- 1692
			extraMsg = " · 得木纹筹×1" -- 1693
		else -- 1693
			inv.bell = inv.bell + 1 -- 1695
			extraMsg = " · 得铃纹筹×1" -- 1696
		end -- 1696
		self:syncCraftBench() -- 1698
	end -- 1698
	self.sessionDirty = true -- 1700
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1701
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1702
	return true -- 1703
end -- 1671
function Play.prototype.beginReload(self) -- 1710
	self.reloadT = self:reloadTicks() -- 1711
	local camp = self.room.campaign -- 1712
	if camp ~= nil and camp.reloadPuzzle == true then -- 1712
		self:openReloadPuzzle() -- 1714
	end -- 1714
end -- 1710
function Play.prototype.openReloadPuzzle(self) -- 1719
	self.jumpBufT = 0 -- 1720
	self.reloadOpen = true -- 1721
	self.reloadAnswerTicks = 0 -- 1722
	self.reloadWorldTicks = 0 -- 1723
	self.reloadPath = {RELOAD_START} -- 1724
	self.reloadPendingEffect = "" -- 1725
	self.reloadTryCount = self.reloadTryCount + 1 -- 1726
	self:emit( -- 1727
		"reloadOpen", -- 1727
		{ -- 1727
			tryCount = self.reloadTryCount, -- 1727
			needTicks = self:reloadNeedTicks() -- 1727
		} -- 1727
	) -- 1727
end -- 1719
function Play.prototype.closeReloadPuzzle(self) -- 1731
	self.reloadOpen = false -- 1732
	self.reloadAnswerTicks = 0 -- 1733
	self.reloadWorldTicks = 0 -- 1734
	self.reloadPath = {RELOAD_START} -- 1735
	self.reloadPendingEffect = "" -- 1736
end -- 1731
function Play.prototype.reloadTapNode(self, node) -- 1743
	if not self.reloadOpen then -- 1743
		return -- 1745
	end -- 1745
	local path = self.reloadPath -- 1747
	local last = path[#path] -- 1748
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1748
		self.reloadPath = {RELOAD_START} -- 1750
		self:emit("reloadInvalid", {node = node, at = last}) -- 1751
		return -- 1752
	end -- 1752
	path[#path + 1] = node -- 1754
	if node ~= RELOAD_TARGET then -- 1754
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1756
		return -- 1757
	end -- 1757
	if not reloadPathValid(path) then -- 1757
		self.reloadPath = {RELOAD_START} -- 1760
		self:emit("reloadInvalid", {node = node, at = last}) -- 1761
		return -- 1762
	end -- 1762
	self.reloadPendingEffect = reloadEffectOf(path) -- 1764
	self.reloadOpen = false -- 1765
	self.reloadT = 0 -- 1766
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1767
	self:flashSet( -- 1770
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1770
		1.4 -- 1770
	) -- 1770
end -- 1743
function Play.prototype.consumeReloadEffect(self) -- 1774
	local e = self.reloadPendingEffect -- 1775
	if e ~= "" then -- 1775
		self.reloadPendingEffect = "" -- 1777
	end -- 1777
	return e -- 1779
end -- 1774
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1786
	if count == nil then -- 1786
		count = 1 -- 1786
	end -- 1786
	if delayTicks == nil then -- 1786
		delayTicks = 60 -- 1786
	end -- 1786
	local best = -1 -- 1787
	local bestD = 1000000000 -- 1788
	local i = 0 -- 1789
	local woken = {} -- 1790
	local n = 0 -- 1791
	while n < count do -- 1791
		best = -1 -- 1793
		bestD = 1000000000 -- 1794
		do -- 1794
			i = 0 -- 1795
			while i < #self.enemies do -- 1795
				do -- 1795
					if woken[i] == true then -- 1795
						goto __continue212 -- 1797
					end -- 1797
					local e = self.enemies[i + 1] -- 1799
					if not e.alive then -- 1799
						goto __continue212 -- 1801
					end -- 1801
					local d = math.abs(e.x - from.x) -- 1803
					if d < bestD then -- 1803
						bestD = d -- 1805
						best = i -- 1806
					end -- 1806
				end -- 1806
				::__continue212:: -- 1806
				i = i + 1 -- 1795
			end -- 1795
		end -- 1795
		if best < 0 then -- 1795
			break -- 1810
		end -- 1810
		woken[best] = true -- 1812
		local e = self.enemies[best + 1] -- 1813
		e.awake = true -- 1814
		e.warnT = 0 -- 1815
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1816
		n = n + 1 -- 1817
	end -- 1817
	if n == 0 then -- 1817
		return -- 1820
	end -- 1820
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1822
end -- 1786
function Play.prototype.reloadTicks(self) -- 1825
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1826
end -- 1825
function Play.prototype.update(self, dt, input) -- 1829
	self:syncCraftBench() -- 1830
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1830
		self:closeCraftBench() -- 1832
		return -- 1833
	end -- 1833
	if input.pause.pressed then -- 1833
		self.paused = not self.paused -- 1836
	end -- 1836
	if self.flashT > 0 then -- 1836
		self.flashT = self.flashT - dt -- 1839
		if self.flashT <= 0 then -- 1839
			self.flash = "" -- 1841
		end -- 1841
	end -- 1841
	if self.traceT > 0 then -- 1841
		self.traceT = self.traceT - dt -- 1845
		if self.traceT <= 0 then -- 1845
			self.trace = nil -- 1847
		end -- 1847
	end -- 1847
	if self.paused then -- 1847
		self:updateCamera(dt) -- 1851
		return -- 1852
	end -- 1852
	if self.escortFailed then -- 1852
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1856
		self:updateCamera(dt) -- 1857
		return -- 1858
	end -- 1858
	if self.craftBench.active then -- 1858
		self:updateCamera(dt) -- 1863
		return -- 1864
	end -- 1864
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1864
		self:updateCamera(dt) -- 1868
		return -- 1869
	end -- 1869
	if self.reloadOpen then -- 1869
		local needTicks = self:reloadNeedTicks() -- 1875
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1876
		if self.reloadAnswerTicks > needTicks then -- 1876
			self.reloadOpen = false -- 1878
			self.reloadPendingEffect = "" -- 1879
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1880
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1881
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1881
			self:updateCamera(dt) -- 1883
			return -- 1884
		else -- 1884
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1886
		end -- 1886
	end -- 1886
	self.ticks = self.ticks + 1 -- 1890
	if self.invulnT > 0 then -- 1890
		self.invulnT = self.invulnT - 1 -- 1894
	end -- 1894
	if self.isCampaign then -- 1894
		local ____self_run_86, ____ticks_87 = self.run, "ticks" -- 1894
		____self_run_86[____ticks_87] = ____self_run_86[____ticks_87] + 1 -- 1897
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1898
	end -- 1898
	local p = self.player -- 1900
	self:stepPlayer(p, dt, input) -- 1901
	self:refreshCover(p, input) -- 1903
	if self.carryOn then -- 1903
		self:carryPose() -- 1905
	end -- 1905
	if self.isCampaign then -- 1905
		self:stepCampaign(dt, input) -- 1908
		if not self.carryOn then -- 1908
			self:stepCampaignPartner(dt) -- 1910
		end -- 1910
	end -- 1910
	self:stepEnemies(dt, input) -- 1915
	if not self.isCampaign then -- 1915
		self:stepStory(dt, input) -- 1917
		self:stepEscort(dt, input) -- 1918
		self:stepVillage(dt, input) -- 1919
		self:stepChase(dt, input) -- 1920
		self:stepInteract(dt, input) -- 1921
	end -- 1921
	self:updateGate() -- 1923
	self:updateCamera(dt) -- 1924
	self:syncStory() -- 1926
end -- 1829
function Play.prototype.underLowArch(self, a) -- 1933
	local arch = self.room.arch -- 1934
	if arch.h <= 0 then -- 1934
		return false -- 1936
	end -- 1936
	if a.x + a.w / 2 <= arch.x0 or a.x - a.w / 2 >= arch.x1 then -- 1936
		return false -- 1939
	end -- 1939
	local top = arch.y + arch.h -- 1941
	return a.y + CHILD_H > top and a.y + CHILD_CROUCH_H <= top -- 1942
end -- 1933
function Play.prototype.coverAt(self, a) -- 1949
	local best = nil -- 1950
	local bestGap = 24 -- 1951
	local half = a.w / 2 -- 1952
	local i = 0 -- 1953
	do -- 1953
		i = 0 -- 1954
		while i < #self.boxes do -- 1954
			do -- 1954
				local b = self.boxes[i + 1] -- 1955
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1955
					goto __continue245 -- 1957
				end -- 1957
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1957
					goto __continue245 -- 1960
				end -- 1960
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1962
				if gap < bestGap then -- 1962
					bestGap = gap -- 1964
					best = b -- 1965
				end -- 1965
			end -- 1965
			::__continue245:: -- 1965
			i = i + 1 -- 1954
		end -- 1954
	end -- 1954
	return best -- 1968
end -- 1949
function Play.prototype.nearCover(self, a) -- 1971
	return self:coverAt(a) ~= nil -- 1972
end -- 1971
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1976
	if enemy == nil then -- 1976
		return false -- 1978
	end -- 1978
	local fromRight = enemy.x >= a.x -- 1980
	local edge = fromRight and b.x0 or b.x1 -- 1981
	local ____fromRight_88 -- 1982
	if fromRight then -- 1982
		____fromRight_88 = edge >= a.x - 0.001 and edge <= enemy.x -- 1982
	else -- 1982
		____fromRight_88 = edge <= a.x + 0.001 and edge >= enemy.x -- 1983
	end -- 1983
	local between = ____fromRight_88 -- 1982
	local separation = enemy.x - a.x -- 1984
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 1985
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 1986
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 1987
end -- 1976
function Play.prototype.nearestEnemy(self, a) -- 1990
	local best -- 1991
	local bestD = 1000000000 -- 1992
	local i = 0 -- 1993
	do -- 1993
		i = 0 -- 1994
		while i < #self.enemies do -- 1994
			do -- 1994
				local e = self.enemies[i + 1] -- 1995
				if not e.alive then -- 1995
					goto __continue254 -- 1997
				end -- 1997
				local d = math.abs(e.x - a.x) -- 1999
				if d < bestD then -- 1999
					bestD = d -- 2001
					best = e -- 2002
				end -- 2002
			end -- 2002
			::__continue254:: -- 2002
			i = i + 1 -- 1994
		end -- 1994
	end -- 1994
	return best -- 2005
end -- 1990
function Play.prototype.refreshCover(self, a, input) -- 2009
	if self.childMode then -- 2009
		self.coverNear = false -- 2011
		self.coverHug = false -- 2012
		self.coverEntity = "" -- 2013
		self.coverBlocking = false -- 2014
		a.covered = false -- 2015
		return -- 2016
	end -- 2016
	local b = self:coverAt(a) -- 2018
	self.coverNear = b ~= nil -- 2019
	a.covered = self.coverNear and input.cover.held -- 2020
	self.coverHug = a.covered -- 2021
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2022
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2023
		b, -- 2023
		a, -- 2023
		self:nearestEnemy(a) -- 2023
	) -- 2023
end -- 2009
function Play.prototype.cartHandleInReach(self, a) -- 2027
	if a == nil then -- 2027
		a = self.player -- 2027
	end -- 2027
	local c = self.room.cart -- 2028
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2028
		return false -- 2030
	end -- 2030
	local handleX = self.cartAxle + c.handleOffset -- 2032
	local ____table_childMode_89 -- 2033
	if self.childMode then -- 2033
		____table_childMode_89 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2034
	else -- 2034
		____table_childMode_89 = inReachDepth(a.depth, c.depth or 0) -- 2035
	end -- 2035
	local depthOk = ____table_childMode_89 -- 2033
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2036
end -- 2027
function Play.prototype.nearLowLedge(self, a, facing) -- 2041
	if facing == nil then -- 2041
		facing = a.facing -- 2041
	end -- 2041
	local reach = 26 -- 2042
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2043
	local x1 = x0 + reach -- 2044
	local i = 0 -- 2045
	do -- 2045
		i = 0 -- 2046
		while i < #self.boxes do -- 2046
			do -- 2046
				local b = self.boxes[i + 1] -- 2047
				if b.passable or b.broken or b.hidden or b.soft then -- 2047
					goto __continue263 -- 2048
				end -- 2048
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2048
					goto __continue263 -- 2050
				end -- 2050
				local rise = b.y1 - a.y -- 2052
				if rise > 0 and rise <= LEDGE_RISE then -- 2052
					return true -- 2054
				end -- 2054
			end -- 2054
			::__continue263:: -- 2054
			i = i + 1 -- 2046
		end -- 2046
	end -- 2046
	return false -- 2057
end -- 2041
function Play.prototype.stepPlayer(self, a, dt, input) -- 2060
	a.depthSpeed = 0 -- 2061
	if not a.alive then -- 2061
		return -- 2063
	end -- 2063
	local isChild = self.childMode -- 2065
	local lowArch = isChild and self:underLowArch(a) -- 2067
	if self:storyLocked() then -- 2067
		a.vx = 0 -- 2070
		a.crouch = isChild and lowArch -- 2071
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2072
		self.coyoteT = 0 -- 2073
		self.jumpBufT = 0 -- 2074
		self.playerJumped = false -- 2075
		self.jumpCutActive = false -- 2076
		self:fallY(a, dt) -- 2077
		return -- 2078
	end -- 2078
	if not isChild and self.escort.state == "calming" then -- 2078
		a.crouch = false -- 2082
		a.h = SOLDIER_H -- 2083
		a.vx = 0 -- 2084
		self.coyoteT = 0 -- 2085
		self.jumpBufT = 0 -- 2086
		self.playerJumped = false -- 2087
		self.jumpCutActive = false -- 2088
		self:fallY(a, dt) -- 2089
		return -- 2090
	end -- 2090
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2092
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2093
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2094
	local nearCover = not isChild and self:nearCover(a) -- 2095
	a.covered = nearCover and input.cover.held -- 2096
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2098
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2099
	if a.onGround then -- 2099
		self.coyoteT = 0.09 -- 2103
		self.playerJumped = false -- 2104
		self.jumpCutActive = false -- 2105
	else -- 2105
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2107
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2107
			self.jumpCutActive = true -- 2109
		end -- 2109
	end -- 2109
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2109
		self.jumpBufT = 0 -- 2113
	elseif input.jump.pressed then -- 2113
		self.jumpBufT = 0.1 -- 2115
		self.bufferedJumpReleased = input.jump.released -- 2116
	else -- 2116
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2118
		if self.jumpBufT > 0 and input.jump.released then -- 2118
			self.bufferedJumpReleased = true -- 2119
		end -- 2119
	end -- 2119
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2119
		a.rollT = 0 -- 2124
	end -- 2124
	if a.rollT > 0 then -- 2124
		if a.rollT <= 0.075 then -- 2124
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2124
				a.rollT = 0 -- 2128
				self.jumpBufT = 0 -- 2129
				self:shoot(a) -- 2130
				return -- 2131
			end -- 2131
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2131
				a.rollT = 0 -- 2134
				a.vy = SOLDIER_JUMP -- 2135
				a.onGround = false -- 2136
				self.coyoteT = 0 -- 2137
				self.jumpBufT = 0 -- 2138
				self.playerJumped = true -- 2139
				self.jumpCutActive = self.bufferedJumpReleased -- 2140
				self:flashSet("翻上去", 0.3) -- 2141
				return -- 2142
			end -- 2142
		end -- 2142
		local rollStep = math.min(dt, a.rollT) -- 2145
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2146
		local curveMul = 1.28 - 0.56 * progress -- 2147
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2148
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2149
		a.vx = a.facing * rollSpd * curveMul -- 2150
		self:slideX(a, a.vx * rollStep) -- 2151
		self:fallY(a, dt, true) -- 2152
		if a.rollT <= 0 then -- 2152
			self:flashSet("翻滚结束", 0.5) -- 2154
		end -- 2154
		return -- 2156
	end -- 2156
	if not isChild and self.jumpBufT > 0 then -- 2156
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2160
		local vault = self:nearLowLedge(a, facing) -- 2161
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2162
		if canVault then -- 2162
			a.facing = facing -- 2164
			self.jumpBufT = 0 -- 2165
			a.vy = SOLDIER_JUMP -- 2166
			a.onGround = false -- 2167
			self.coyoteT = 0 -- 2168
			self.playerJumped = true -- 2169
			self.jumpCutActive = self.bufferedJumpReleased -- 2170
			self:flashSet("翻上去", 0.3) -- 2171
			return -- 2172
		end -- 2172
		if a.onGround then -- 2172
			a.facing = facing -- 2175
			self.jumpBufT = 0 -- 2176
			a.rollT = ROLL_TIME -- 2177
			self:flashSet("翻滚", 0.3) -- 2178
			return -- 2179
		end -- 2179
	end -- 2179
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2183
	if isChild then -- 2183
		if input.cover.held then -- 2183
			speed = CHILD_SLOW -- 2186
		end -- 2186
		if a.crouch then -- 2186
			speed = CHILD_SLOW -- 2189
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2189
			speed = CHILD_SPEED * 1.22 -- 2193
		end -- 2193
	else -- 2193
		if self:isEscortRoom() then -- 2193
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2197
		end -- 2197
		if a.covered then -- 2197
			speed = speed * 0.45 -- 2200
		end -- 2200
	end -- 2200
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2205
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2206
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2208
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2209
	if dir ~= 0 then -- 2209
		a.facing = dir > 0 and 1 or -1 -- 2211
	end -- 2211
	local targetVx = dir * speed * diagonal -- 2214
	if handsBusy then -- 2214
		a.vx = 0 -- 2216
	elseif dir ~= 0 then -- 2216
		local reversing = a.vx * targetVx < -1 -- 2218
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2219
		local maxStep = speed / rampTime * dt -- 2220
		local diffVx = targetVx - a.vx -- 2221
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2222
	else -- 2222
		local stopTime = a.onGround and 0.04 or 0.08 -- 2224
		local maxDecel = speed / stopTime * dt -- 2225
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2226
	end -- 2226
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2230
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2230
		a.vy = CHILD_JUMP -- 2232
		a.onGround = false -- 2233
		self.coyoteT = 0 -- 2234
		self.jumpBufT = 0 -- 2235
		self.playerJumped = true -- 2236
		self.jumpCutActive = self.bufferedJumpReleased -- 2237
		self:flashSet("跳", 0.25) -- 2238
	end -- 2238
	local previousDepth = a.depth -- 2242
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2243
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2244
	self:slideX(a, a.vx * dt) -- 2245
	self:fallY(a, dt, true) -- 2246
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2246
		self:shoot(a) -- 2250
	end -- 2250
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2253
	local ____temp_92 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2254
	if ____temp_92 then -- 2254
		local ____opt_90 = self.room.campaign -- 2254
		____temp_92 = (____opt_90 and ____opt_90.reloadPuzzle) == true -- 2254
	end -- 2254
	if ____temp_92 and wantManualReload then -- 2254
		input.uiRightPressed = false -- 2256
		self:beginReload() -- 2257
	end -- 2257
end -- 2060
function Play.prototype.stepPartner(self, p, dt) -- 2262
	local a = self.partner -- 2263
	if not a.alive then -- 2263
		return -- 2265
	end -- 2265
	a.crouch = false -- 2267
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2268
	a.vx = 0 -- 2269
	a.depthSpeed = 0 -- 2270
	self:fallY(a, dt) -- 2271
end -- 2262
function Play.prototype.stepEscort(self, dt, input) -- 2278
	local a = self.partner -- 2279
	a.depthSpeed = 0 -- 2280
	if not a.alive then -- 2280
		return -- 2282
	end -- 2282
	if self.room.key == "gatepath" then -- 2282
		if self.carryOn then -- 2282
			return -- 2287
		end -- 2287
		local p = self.player -- 2290
		a.depth = p.depth -- 2291
		a.facing = p.facing -- 2292
		a.crouch = false -- 2293
		a.h = CHILD_H -- 2294
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2295
		a.y = p.y -- 2296
		a.vy = 0 -- 2297
		a.vx = p.vx -- 2298
		a.onGround = p.onGround -- 2299
		return -- 2300
	end -- 2300
	if not self:escortOn() then -- 2300
		a.vx = 0 -- 2303
		self:fallY(a, dt) -- 2304
		return -- 2305
	end -- 2305
	local p = self.player -- 2307
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2308
	local hadKnock1 = self.escort.knock1 -- 2309
	local hadKnock2 = self.escort.knock2 -- 2310
	self.calmConsumed = self.escort:update( -- 2311
		input, -- 2311
		p.x, -- 2311
		p.facing, -- 2311
		a.x, -- 2311
		dist -- 2311
	) -- 2311
	if not hadKnock1 and self.escort.knock1 then -- 2311
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2314
	end -- 2314
	if not hadKnock2 and self.escort.knock2 then -- 2314
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2317
	end -- 2317
	a.crouch = self.escort.crouchPose -- 2319
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2320
	if not self.escort.stopped then -- 2320
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2322
		local previousDepth = a.depth -- 2323
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2324
		local distance = math.max( -- 2325
			-travel, -- 2325
			math.min(travel, targetDepth - previousDepth) -- 2325
		) -- 2325
		self:slideDepth(a, distance) -- 2326
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2327
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2327
			a.vy = CHILD_JUMP -- 2329
			a.onGround = false -- 2330
		end -- 2330
	end -- 2330
	local dir = self.escort:moveDir(a.x) -- 2333
	a.vx = dir * CHILD_SPEED -- 2334
	if dir ~= 0 then -- 2334
		a.facing = dir -- 2336
		local before = a.x -- 2337
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2338
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2338
			a.vy = CHILD_JUMP -- 2341
			a.onGround = false -- 2342
		end -- 2342
	end -- 2342
	self:fallY(a, dt) -- 2345
end -- 2278
function Play.prototype.escortOn(self) -- 2349
	if self.room.key == "checkpoint" then -- 2349
		return true -- 2351
	end -- 2351
	if self.room.key == "gatepath" then -- 2351
		return true -- 2354
	end -- 2354
	if self.room.key == "prologue" then -- 2354
		return self.phase == "prologue-follow" -- 2357
	end -- 2357
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2357
		return true -- 2361
	end -- 2361
	return self.room.key == "street" -- 2363
end -- 2349
function Play.prototype.storyLocked(self) -- 2367
	if self.caughtT > 0 then -- 2367
		return true -- 2369
	end -- 2369
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2369
		return true -- 2373
	end -- 2373
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2373
		return true -- 2376
	end -- 2376
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2376
		return true -- 2379
	end -- 2379
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2379
		return true -- 2382
	end -- 2382
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2382
		return true -- 2385
	end -- 2385
	if self.craftBench.active then -- 2385
		return true -- 2389
	end -- 2389
	return false -- 2391
end -- 2367
function Play.prototype.swapToChild(self, x) -- 2395
	local tmp = self.player -- 2396
	self.player = self.partner -- 2397
	self.partner = tmp -- 2398
	self.childMode = true -- 2399
	self.player.alive = true -- 2400
	self.player.x = self.ox + x -- 2401
	self.player.y = 0 -- 2402
	self.player.depth = 0 -- 2403
	self.player.depthSpeed = 0 -- 2404
	self.player.vy = 0 -- 2405
	self.player.vx = 0 -- 2406
	self.player.onGround = true -- 2407
	self.player.crouch = false -- 2408
	self.player.h = CHILD_H -- 2409
	self.player.facing = 1 -- 2410
	self.player.rollT = 0 -- 2411
	self.coyoteT = 0 -- 2412
	self.jumpBufT = 0 -- 2413
	self.playerJumped = false -- 2414
	self.jumpCutActive = false -- 2415
	self.partner.alive = true -- 2416
	self.cam.x = self.player.x -- 2417
end -- 2395
function Play.prototype.swapToSoldier(self, x, childX) -- 2421
	local tmp = self.player -- 2422
	self.player = self.partner -- 2423
	self.partner = tmp -- 2424
	self.childMode = false -- 2425
	self.player.alive = true -- 2426
	self.player.x = self.ox + x -- 2427
	self.player.y = 0 -- 2428
	self.player.depth = 0 -- 2429
	self.player.depthSpeed = 0 -- 2430
	self.player.vy = 0 -- 2431
	self.player.vx = 0 -- 2432
	self.player.onGround = true -- 2433
	self.player.crouch = false -- 2434
	self.player.h = SOLDIER_H -- 2435
	self.player.facing = 1 -- 2436
	self.player.rollT = 0 -- 2437
	self.coyoteT = 0 -- 2438
	self.jumpBufT = 0 -- 2439
	self.playerJumped = false -- 2440
	self.jumpCutActive = false -- 2441
	self.partner.alive = true -- 2442
	self.partner.x = self.ox + childX -- 2443
	self.partner.y = 0 -- 2444
	self.partner.depth = 0 -- 2445
	self.partner.depthSpeed = 0 -- 2446
	self.partner.vx = 0 -- 2447
	self.partner.vy = 0 -- 2448
	self.partner.onGround = true -- 2449
	self.partner.crouch = true -- 2450
	self.partner.h = CHILD_CROUCH_H -- 2451
	self.cam.x = self.player.x -- 2452
end -- 2421
function Play.prototype.stepStory(self, dt, input) -- 2456
	if self.room.key == "prologue" then -- 2456
		self:stepPrologue(dt, input) -- 2458
	elseif self.room.key == "street" then -- 2458
		self:stepStreet(dt, input) -- 2460
	elseif self.room.key == "gate" then -- 2460
		self:stepGate(dt, input) -- 2462
	elseif self.room.key == "gatepath" then -- 2462
		self:stepGatePath() -- 2464
	elseif self.room.key == "tower" then -- 2464
		self:stepTower(dt, input) -- 2466
	elseif self.room.key == "museum" then -- 2466
		self:stepMuseum(dt, input) -- 2468
	end -- 2468
end -- 2456
function Play.prototype.canPersistProgress(self) -- 2474
	return not self.isCampaign and self.run.source == "official" -- 2475
end -- 2474
function Play.prototype.wellWindow(self) -- 2479
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2480
end -- 2479
function Play.prototype.nearWell(self) -- 2485
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2486
end -- 2485
function Play.prototype.pickWell(self) -- 2494
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2494
		return false -- 2496
	end -- 2496
	self.phase = "prologue-well" -- 2498
	self.phaseTick = 0 -- 2499
	self.wellOpen = false -- 2500
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2501
	self:log("旧井拾取") -- 2502
	return true -- 2503
end -- 2494
function Play.prototype.stepPrologue(self, dt, input) -- 2506
	local child = self.partner -- 2507
	if self.museumReturn then -- 2507
		self.museumReturn = false -- 2510
		self.phase = "prologue-wait" -- 2511
		self.phaseTick = 0 -- 2512
		self.player.x = self.ox + 260 -- 2513
		self.player.y = 0 -- 2514
		self.player.depth = 0 -- 2515
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2516
	end -- 2516
	if self.phase == "prologue-wake" then -- 2516
		self.introTick = self.introTick + 1 -- 2520
		if self.introTick == 60 then -- 2520
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2522
		end -- 2522
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2522
			self.phase = "prologue-shadow" -- 2525
			self.introTick = 0 -- 2526
			self:flashSet("门缝里两道影子", 1.2) -- 2527
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2528
		end -- 2528
		return -- 2530
	end -- 2530
	if self.phase == "prologue-shadow" then -- 2530
		self.introTick = self.introTick + 1 -- 2533
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2533
			self.phase = "prologue-escape" -- 2536
			self.introTick = 0 -- 2537
			self.escapeRemaining = self.escapeDuration -- 2538
			self.escapeRetryCount = 0 -- 2539
			self:swapToChild(100) -- 2540
			self:flashSet( -- 2541
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2541
				1.6 -- 2541
			) -- 2541
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2542
		end -- 2542
		return -- 2546
	end -- 2546
	if self.phase == "prologue-escape" then -- 2546
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2549
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2549
			self.phase = "prologue-hide" -- 2552
			self.introTick = 0 -- 2553
			self.player.vx = 0 -- 2554
			self.player.crouch = true -- 2555
			self.player.h = CHILD_CROUCH_H -- 2556
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2557
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2558
			return -- 2562
		end -- 2562
		if self.escapeRemaining <= 0 then -- 2562
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2566
			self.player.x = self.ox + 100 -- 2567
			self.player.y = 0 -- 2568
			self.player.depth = 0 -- 2569
			self.player.vx = 0 -- 2570
			self.player.vy = 0 -- 2571
			self.escapeRemaining = self.escapeDuration -- 2572
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2573
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2574
			return -- 2575
		end -- 2575
		return -- 2577
	end -- 2577
	if self.phase == "prologue-hide" then -- 2577
		self.introTick = self.introTick + 1 -- 2580
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2580
			self.phase = "prologue-wait" -- 2583
			self.phaseTick = 0 -- 2584
			self.introTick = 0 -- 2585
			self:swapToSoldier(260, 300) -- 2586
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2587
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2588
		end -- 2588
		return -- 2590
	end -- 2590
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2593
	if self.phase == "prologue-wait" then -- 2593
		child.crouch = true -- 2595
		child.h = CHILD_CROUCH_H -- 2596
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2596
			self:pickWell() -- 2598
			return -- 2599
		end -- 2599
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2599
			self.archive.museumPhase = "well_reflect" -- 2604
			self.archiveDirty = true -- 2605
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2606
			return -- 2607
		end -- 2607
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2609
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2611
		if near and input.interact.pressed then -- 2611
			self.phase = "prologue-give" -- 2613
			self.phaseTick = 0 -- 2614
			self:flashSet("递出针套", 1) -- 2615
		end -- 2615
		return -- 2617
	end -- 2617
	if self.phase == "prologue-well" then -- 2617
		self.phaseTick = self.phaseTick + 1 -- 2621
		if self.phaseTick == 12 then -- 2621
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2623
		elseif self.phaseTick >= 30 then -- 2623
			self.phase = "prologue-wait" -- 2625
			self.phaseTick = 0 -- 2626
			self.wellTaken = true -- 2627
			self.wellOpen = false -- 2628
			self.run.archive.artifactOwned = true -- 2629
			self.archiveDirty = true -- 2630
			self:emit("artifactFound", { -- 2631
				x = self.ox + self.wellX, -- 2632
				y = 0, -- 2632
				room = "prologue", -- 2632
				once = true, -- 2632
				source = self.run.source -- 2633
			}) -- 2633
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2635
			self:log("井底取到时间穿梭器") -- 2636
		end -- 2636
		return -- 2638
	end -- 2638
	if self.phase == "prologue-give" then -- 2638
		self.phaseTick = self.phaseTick + 1 -- 2641
		if self.phaseTick == 36 then -- 2641
			self:flashSet("针套递过去", 0.9) -- 2643
		elseif self.phaseTick == 108 then -- 2643
			self:flashSet("纸条塞进针套", 1) -- 2645
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2645
			self.phase = "prologue-follow" -- 2647
			self.phaseTick = 0 -- 2648
			child.crouch = false -- 2649
			child.h = CHILD_H -- 2650
			self:flashSet("她跟上了", 1.2) -- 2651
		end -- 2651
		return -- 2653
	end -- 2653
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2653
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2657
		self:requestRoom(next, "序章跟到门口") -- 2658
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2659
	end -- 2659
end -- 2506
function Play.prototype.stepStreet(self, dt, input) -- 2664
	local p = self.player -- 2665
	local c = self.partner -- 2666
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2666
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2668
		self:requestRoom(next, "两人都到街尾") -- 2669
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2670
	end -- 2670
end -- 2664
function Play.prototype.stepGate(self, dt, input) -- 2675
	local ____temp_93 -- 2676
	if self.room.story == nil then -- 2676
		____temp_93 = nil -- 2676
	else -- 2676
		____temp_93 = self.room.story.gate -- 2676
	end -- 2676
	local g = ____temp_93 -- 2676
	if g == nil then -- 2676
		return -- 2678
	end -- 2678
	local p = self.player -- 2680
	if self.phase == "gate-idle" then -- 2680
		local a = self.partner -- 2683
		local gap = g.waitX - a.x -- 2684
		if math.abs(gap) > 3 then -- 2684
			a.facing = gap > 0 and 1 or -1 -- 2686
			a.vx = a.facing * CHILD_SPEED -- 2687
			local beforeX = a.x -- 2688
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2689
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2689
				a.vy = CHILD_JUMP -- 2691
				a.onGround = false -- 2692
			end -- 2692
			self:fallY(a, dt) -- 2694
		else -- 2694
			a.vx = 0 -- 2696
			a.x = g.waitX -- 2697
		end -- 2697
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2700
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2701
		if self.gateNeedConfirm then -- 2701
			if not input.interact.held then -- 2701
				self.gateRestartArmed = true -- 2706
			end -- 2706
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2706
				self.gateNeedConfirm = false -- 2709
				self.gateRestartArmed = true -- 2710
				self.phase = "gate-hold" -- 2711
				self.gateTick = 0 -- 2712
				self.gateSpawned = 0 -- 2713
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2714
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2715
			end -- 2715
			return -- 2717
		end -- 2717
		if atWinch and atWait then -- 2717
			self.phase = "gate-hold" -- 2720
			self.gateTick = 0 -- 2721
			self.gateSpawned = 0 -- 2722
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2723
		end -- 2723
		return -- 2725
	end -- 2725
	if self.phase == "gate-hold" then -- 2725
		self.gateTick = self.gateTick + 1 -- 2728
		local marks = {0, 540, 900, 1500} -- 2730
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2730
			local idx = self.gateSpawned -- 2732
			local ____self_enemies_94 = self.enemies -- 2732
			____self_enemies_94[#____self_enemies_94 + 1] = { -- 2733
				x = self.ox + 620 + idx * 62, -- 2734
				y = 0, -- 2734
				w = 26, -- 2734
				h = 84, -- 2734
				alive = true, -- 2735
				hitT = 0, -- 2735
				warnT = 0, -- 2735
				fireCd = 90 + idx * 45 -- 2735
			} -- 2735
			self.gateSpawned = self.gateSpawned + 1 -- 2737
			self:flashSet( -- 2738
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2738
				0.9 -- 2738
			) -- 2738
		end -- 2738
		if self.gateTick == 900 then -- 2738
			self:flashSet("棚布落下", 1) -- 2741
		elseif self.gateTick == 2100 then -- 2741
			self:flashSet("门底透进冷光了", 1) -- 2743
		end -- 2743
		if self.gateTick >= g.holdTicks then -- 2743
			self:captureGateBlood() -- 2748
			self.phase = "gate-send" -- 2749
			self.phaseTick = 0 -- 2750
			self.enemies = {} -- 2752
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2753
		end -- 2753
		return -- 2755
	end -- 2755
	if self.phase == "gate-send" then -- 2755
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2758
		if near and input.interact.pressed then -- 2758
			self:commitRoute() -- 2762
			self:swapToChild(g.doorX + 30) -- 2763
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2764
			self.phaseTick = 0 -- 2765
			self.countTick = 0 -- 2766
			self.countArmed = false -- 2768
			self.countPrevMove = input.moveX -- 2769
			self:flashSet("门开了 · 送她出去", 1.8) -- 2770
		end -- 2770
		return -- 2772
	end -- 2772
	if self.phase == "gate-farewell" then -- 2772
		self.phaseTick = self.phaseTick + 1 -- 2775
		self.countPrevMove = input.moveX -- 2776
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2776
			self.phase = "gate-count" -- 2778
			self.phaseTick = 0 -- 2779
			self.countTick = 0 -- 2780
			self.countArmed = false -- 2781
		end -- 2781
		return -- 2783
	end -- 2783
	if self.phase == "gate-count" then -- 2783
		self.countTick = self.countTick + 1 -- 2786
		if self.countTick == 360 then -- 2786
			self:flashSet("门关上", 0.9) -- 2788
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2788
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2790
			if self.storyRoute == "soldier" then -- 2790
				self.phase = "gate-wait" -- 2796
				self.phaseTick = 0 -- 2797
				self.knocks = 1 -- 2798
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2799
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2801
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2802
			else -- 2802
				self:flashSet("数到二十", 2.2) -- 2804
			end -- 2804
		end -- 2804
		local prevMove = self.countPrevMove -- 2809
		self.countPrevMove = input.moveX -- 2810
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2810
			if prevMove <= 0 and input.moveX > 0 then -- 2810
				self.countArmed = true -- 2813
			end -- 2813
			if self.countArmed and input.moveX > 0 then -- 2813
				self.phase = "gate-walk" -- 2816
				self.phaseTick = 0 -- 2817
				self:flashSet("她迈出第一步", 1.4) -- 2818
				self:emit("storyExit", { -- 2819
					route = "child", -- 2819
					via = "walk", -- 2819
					countTick = self.countTick, -- 2819
					hp = self.hp, -- 2819
					maxHp = self.maxHp -- 2819
				}) -- 2819
			end -- 2819
		end -- 2819
		return -- 2822
	end -- 2822
	if self.phase == "gate-wait" then -- 2822
		self.phaseTick = self.phaseTick + 1 -- 2826
		if self.phaseTick == 12 then -- 2826
			self.knocks = 2 -- 2828
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2829
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2830
		end -- 2830
		local held = input.interact.held or self.intentGateReunionHold -- 2832
		if not held then -- 2832
			if self.handTicks > 0 then -- 2832
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2835
			end -- 2835
			self.handTicks = 0 -- 2837
			self.handArmed = true -- 2838
			return -- 2839
		end -- 2839
		if self.handArmed then -- 2839
			self.handTicks = self.handTicks + 1 -- 2842
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2842
				self.intentGateReunionHold = false -- 2844
				self.phase = "gate-hand" -- 2845
				self.phaseTick = 0 -- 2846
				self.handDone = true -- 2847
				self.tied = true -- 2848
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2849
				if not self.lineSaid then -- 2849
					self.lineSaid = true -- 2851
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2852
				end -- 2852
				self:flashSet("我们走吧。", 3) -- 2854
			end -- 2854
		end -- 2854
		return -- 2857
	end -- 2857
	if self.phase == "gate-hand" then -- 2857
		self.phaseTick = self.phaseTick + 1 -- 2861
		if self.phaseTick == 30 then -- 2861
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2863
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2863
			self:emit("storyExit", { -- 2865
				route = "soldier", -- 2865
				via = "hand", -- 2865
				handTicks = self.handTicks, -- 2865
				hp = self.hp, -- 2865
				maxHp = self.maxHp -- 2865
			}) -- 2865
			self:requestRoom("gatepath", "牵手同行") -- 2866
		end -- 2866
		return -- 2868
	end -- 2868
	if self.phase == "gate-walk" then -- 2868
		if self.player.x >= g.exitX then -- 2868
			self:requestRoom("outside", "走出城门") -- 2873
			self:flashSet("出城门 · 城外", 1.4) -- 2874
		end -- 2874
	end -- 2874
end -- 2675
function Play.prototype.captureGateBlood(self) -- 2883
	self.hpAtGate = self.hp -- 2884
	self.maxHpAtGate = self.maxHp -- 2885
end -- 2883
function Play.prototype.commitRoute(self) -- 2892
	if self.storySettled then -- 2892
		return -- 2894
	end -- 2894
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2896
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2897
	self.hpAtGate = hp -- 2898
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2899
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2900
	self.storySettled = true -- 2901
	self.sessionDirty = true -- 2902
	self:emit("storyRouteLocked", { -- 2903
		route = self.storyRoute, -- 2904
		hp = self.hp, -- 2904
		maxHp = self.maxHp, -- 2904
		hpAtGate = self.hpAtGate, -- 2905
		maxHpAtGate = self.maxHpAtGate -- 2905
	}) -- 2905
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2907
end -- 2892
function Play.prototype.syncStory(self) -- 2911
	local s = self.run.story -- 2912
	if s == nil then -- 2912
		return -- 2914
	end -- 2914
	s.hp = self.hp -- 2916
	s.maxHp = self.maxHp -- 2917
	s.route = self.storyRoute -- 2918
	s.settled = self.storySettled -- 2919
	s.hpAtGate = self.hpAtGate -- 2920
	s.maxHpAtGate = self.maxHpAtGate -- 2921
	s.handDone = self.handDone -- 2922
	s.lineSaid = self.lineSaid -- 2923
	s.tied = self.tied -- 2924
	s.carry = self.carryOn -- 2925
	s.museumReturn = self.museumReturn -- 2926
	s.escortDone = self.escortDone -- 2927
	s.craftedWeapon = self.run.story.craftedWeapon -- 2928
	s.equippedWeapon = self.equippedWeapon -- 2929
	s.ending = self.run.story.ending -- 2930
	if self.room.key == "gate" then -- 2930
		s.phase = self.phase -- 2932
		s.countTick = self.countTick -- 2933
		s.phaseTick = self.phaseTick -- 2934
		s.handTicks = self.handTicks -- 2935
	end -- 2935
	if self.room.key == "prologue" then -- 2935
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2935
			s.phase = self.phase -- 2940
			s.phaseTick = self.phaseTick -- 2941
		end -- 2941
	end -- 2941
	if self.room.key == "tower" then -- 2941
		if self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2941
			s.phase = self.phase -- 2947
			s.phaseTick = self.phaseTick -- 2948
		end -- 2948
	end -- 2948
end -- 2911
function Play.prototype.stepGatePath(self) -- 2954
	local ____temp_95 -- 2955
	if self.room.story == nil then -- 2955
		____temp_95 = nil -- 2955
	else -- 2955
		____temp_95 = self.room.story.gatepath -- 2955
	end -- 2955
	local gp = ____temp_95 -- 2955
	if self.phase == "gatepath-start" then -- 2955
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2955
			self.carryOn = true -- 2958
			self.phase = "gatepath-carry" -- 2959
			self.phaseTick = 0 -- 2960
			self.pathDone = true -- 2961
			self.escortDone = false -- 2962
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2963
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2964
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2965
		end -- 2965
		return -- 2967
	end -- 2967
	if self.phase == "gatepath-carry" then -- 2967
		self.phaseTick = self.phaseTick + 1 -- 2970
		if self.phaseTick == 20 then -- 2970
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2972
		end -- 2972
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2972
			self:requestRoom(gp.next, "背负进首战") -- 2975
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2976
		end -- 2976
	end -- 2976
end -- 2954
function Play.prototype.carryPose(self) -- 2985
	local p = self.player -- 2986
	local a = self.partner -- 2987
	a.alive = true -- 2988
	a.x = p.x - p.facing * 12 -- 2989
	a.y = p.y + 26 -- 2990
	a.depth = p.depth -- 2991
	a.vx = p.vx -- 2992
	a.vy = 0 -- 2993
	a.onGround = true -- 2994
	a.crouch = false -- 2995
	a.h = CHILD_CROUCH_H -- 2996
	a.facing = p.facing -- 2997
end -- 2985
function Play.prototype.stepMuseum(self, dt, input) -- 3005
	self.partner.alive = false -- 3006
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3007
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3010
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3011
	local intentTarget = self.pendingMuseumIntentTarget -- 3012
	self.pendingMuseumIntentTarget = "" -- 3013
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3014
	if self.phase == "museum-cabinet" then -- 3014
		if atCase and interactHit or intentTarget == "cabinet" then -- 3014
			self.phase = "museum-hall" -- 3017
			self.phaseTick = 0 -- 3018
			if self:canPersistProgress() then -- 3018
				self.archive.museumPhase = "hall_walk" -- 3020
				self.archiveDirty = true -- 3021
			end -- 3021
			self:emit( -- 3023
				"museumStep", -- 3023
				{ -- 3023
					step = "cabinet", -- 3023
					x = self.ox + mu.cabinetX, -- 3023
					persisted = self:canPersistProgress() -- 3023
				} -- 3023
			) -- 3023
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3024
		end -- 3024
		return -- 3026
	end -- 3026
	if self.phase == "museum-hall" then -- 3026
		if intentTarget == "lamp_direct" and nearLamp then -- 3026
			self:emit( -- 3030
				"museumStep", -- 3030
				{ -- 3030
					step = "hall", -- 3030
					x = self.ox + mu.hallX, -- 3030
					persisted = self:canPersistProgress() -- 3030
				} -- 3030
			) -- 3030
			self.phase = "museum-return" -- 3031
			self.phaseTick = 0 -- 3032
			if self:canPersistProgress() then -- 3032
				self.archive.museumPhase = "return_cabinet" -- 3034
				self.archiveDirty = true -- 3035
			end -- 3035
			self:emit( -- 3037
				"museumStep", -- 3037
				{ -- 3037
					step = "lamp", -- 3037
					x = self.ox + mu.lampX, -- 3037
					persisted = self:canPersistProgress() -- 3037
				} -- 3037
			) -- 3037
			self:flashSet("灯 · 转向西窗", 1.8) -- 3038
			return -- 3039
		end -- 3039
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3039
			self.phase = "museum-lamp" -- 3042
			self.phaseTick = 0 -- 3043
			if self:canPersistProgress() then -- 3043
				self.archive.museumPhase = "lamp_turn" -- 3045
				self.archiveDirty = true -- 3046
			end -- 3046
			self:emit( -- 3048
				"museumStep", -- 3048
				{ -- 3048
					step = "hall", -- 3048
					x = self.ox + mu.hallX, -- 3048
					persisted = self:canPersistProgress() -- 3048
				} -- 3048
			) -- 3048
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3049
		end -- 3049
		return -- 3051
	end -- 3051
	if self.phase == "museum-lamp" then -- 3051
		if nearLamp and interactHit then -- 3051
			self.phase = "museum-return" -- 3055
			self.phaseTick = 0 -- 3056
			if self:canPersistProgress() then -- 3056
				self.archive.museumPhase = "return_cabinet" -- 3058
				self.archiveDirty = true -- 3059
			end -- 3059
			self:emit( -- 3061
				"museumStep", -- 3061
				{ -- 3061
					step = "lamp", -- 3061
					x = self.ox + mu.lampX, -- 3061
					persisted = self:canPersistProgress() -- 3061
				} -- 3061
			) -- 3061
			self:flashSet("灯 · 转向西窗", 1.8) -- 3062
		end -- 3062
		return -- 3064
	end -- 3064
	if self.phase == "museum-return" then -- 3064
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3064
			self.phase = "museum-knock" -- 3068
			self.phaseTick = 0 -- 3069
			self:emit( -- 3070
				"museumStep", -- 3070
				{ -- 3070
					step = "knock", -- 3070
					count = 1, -- 3070
					x = self.ox + mu.cabinetX, -- 3070
					persisted = self:canPersistProgress() -- 3070
				} -- 3070
			) -- 3070
			self:flashSet("回柜边 · 第一下", 0.8) -- 3071
		end -- 3071
		return -- 3073
	end -- 3073
	if self.phase == "museum-knock" then -- 3073
		self.phaseTick = self.phaseTick + 1 -- 3076
		if self.phaseTick == 8 then -- 3076
			self:emit( -- 3078
				"museumStep", -- 3078
				{ -- 3078
					step = "knock", -- 3078
					count = 2, -- 3078
					x = self.ox + mu.cabinetX, -- 3078
					persisted = self:canPersistProgress() -- 3078
				} -- 3078
			) -- 3078
			self:flashSet("回柜边 · 第二下", 0.8) -- 3079
		elseif self.phaseTick >= 36 then -- 3079
			self.phase = "museum-done" -- 3081
			self.phaseTick = 0 -- 3082
			if self:canPersistProgress() then -- 3082
				self.archive.museumSeen = true -- 3084
				self.archive.museumPhase = "done" -- 3085
				self.archiveDirty = true -- 3086
			end -- 3086
			self:emit( -- 3088
				"museumDone", -- 3088
				{ -- 3088
					steps = 4, -- 3088
					museumSeen = self.archive.museumSeen, -- 3088
					persisted = self:canPersistProgress() -- 3088
				} -- 3088
			) -- 3088
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3089
			self:log("博物馆 · 回柜边") -- 3090
		end -- 3090
		return -- 3092
	end -- 3092
	if interactHit then -- 3092
		self.museumReturn = true -- 3095
		self:requestRoom("prologue", "回柜边") -- 3096
	end -- 3096
end -- 3005
function Play.prototype.openTowerDoor(self) -- 3100
	self.towerDoorOpen = true -- 3101
	do -- 3101
		local i = 0 -- 3102
		while i < #self.boxes do -- 3102
			if self.boxes[i + 1].id == "tower_door" then -- 3102
				self.boxes[i + 1].hidden = true -- 3104
			end -- 3104
			i = i + 1 -- 3102
		end -- 3102
	end -- 3102
	self.run.story.segments.tower_door = true -- 3107
end -- 3100
function Play.prototype.stepTower(self, dt, input) -- 3110
	local ____temp_96 -- 3111
	if self.room.story == nil then -- 3111
		____temp_96 = nil -- 3111
	else -- 3111
		____temp_96 = self.room.story.tower -- 3111
	end -- 3111
	local t = ____temp_96 -- 3111
	if t == nil then -- 3111
		return -- 3113
	end -- 3113
	if self.storyRoute == "soldier" and self.partner.alive then -- 3113
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3117
		local gap = targetX - self.partner.x -- 3118
		if math.abs(gap) > 2 then -- 3118
			local dir = gap > 0 and 1 or -1 -- 3120
			local stepDist = math.min( -- 3121
				math.abs(gap), -- 3121
				SOLDIER_SPEED * dt -- 3121
			) -- 3121
			self.partner.facing = dir -- 3122
			self.partner.vx = dir * SOLDIER_SPEED -- 3123
			local ____self_partner_97, ____x_98 = self.partner, "x" -- 3123
			____self_partner_97[____x_98] = ____self_partner_97[____x_98] + dir * stepDist -- 3124
		else -- 3124
			self.partner.vx = 0 -- 3126
			self.partner.facing = 1 -- 3127
		end -- 3127
	end -- 3127
	if self.phase == "tower-wait" then -- 3127
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3131
		if near and input.interact.pressed then -- 3131
			self.phase = "tower-knock" -- 3133
			self.phaseTick = 0 -- 3134
			self.knocks = 1 -- 3135
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3136
			self:flashSet("叩两下 · 第一声", 0.6) -- 3137
		end -- 3137
		return -- 3139
	end -- 3139
	if self.phase == "tower-knock" then -- 3139
		self.phaseTick = self.phaseTick + 1 -- 3142
		if self.phaseTick == 12 then -- 3142
			self.knocks = 2 -- 3144
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3145
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3146
		elseif self.phaseTick >= t.knockTicks then -- 3146
			self:openTowerDoor() -- 3148
			self.phase = "tower-enter" -- 3149
			self.phaseTick = 0 -- 3150
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3151
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3152
		end -- 3152
		return -- 3154
	end -- 3154
	if self.phase == "tower-enter" then -- 3154
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3154
			self.phase = "tower-desk" -- 3158
			self.phaseTick = 0 -- 3159
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3160
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3161
		end -- 3161
		return -- 3163
	end -- 3163
	if self.phase == "tower-desk" then -- 3163
		local deskX = self.ox + 605 -- 3166
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3167
		if not near or not input.interact.held then -- 3167
			self.deskHold = 0 -- 3169
			return -- 3170
		end -- 3170
		self.deskHold = self.deskHold + 1 -- 3172
		if self.deskHold == 12 then -- 3172
			self:flashSet("针套 · 放在桌上", 1) -- 3174
		elseif self.deskHold == 24 then -- 3174
			self:flashSet("指南针 · 压住纸条", 1) -- 3176
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3176
			self.towerHanded = true -- 3178
			self.deskHold = 0 -- 3179
			self.run.story.segments.tower_handover = true -- 3180
			self.phase = "tower-given" -- 3181
			self.phaseTick = 0 -- 3182
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3183
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3188
		end -- 3188
		return -- 3190
	end -- 3190
	if self.phase == "tower-given" then -- 3190
		local soldier = self.storyRoute == "soldier" -- 3195
		self.phaseTick = self.phaseTick + 1 -- 3196
		if self.phaseTick == 60 then -- 3196
			self.endingLines = soldier and ({"小满", "周戍"}) or ({"小满", ""}) -- 3198
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3199
		elseif self.phaseTick == 120 then -- 3199
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3201
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3201
			self.phase = "tower-end" -- 3203
			self.phaseTick = 0 -- 3204
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3205
			if not self.run.finished then -- 3205
				self.run.finished = true -- 3207
				local ending = soldier and "reunion" or "lamp" -- 3208
				self.run.story.ending = ending -- 3209
				local ____soldier_99 -- 3212
				if soldier then -- 3212
					____soldier_99 = self.run.story.segments.escort5 == true -- 3213
				else -- 3213
					____soldier_99 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3214
				end -- 3214
				local played = ____soldier_99 -- 3212
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3215
				if official then -- 3215
					if soldier then -- 3215
						self.run.archive.soldierCleared = true -- 3219
					else -- 3219
						self.run.archive.childCleared = true -- 3221
					end -- 3221
					self.archiveDirty = true -- 3223
				end -- 3223
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3225
				self:emit("endingReached", { -- 3226
					route = soldier and "soldier" or "child", -- 3227
					ending = ending, -- 3228
					official = official, -- 3229
					source = self.run.source, -- 3230
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3231
					childCleared = self.run.archive.childCleared, -- 3232
					soldierCleared = self.run.archive.soldierCleared, -- 3233
					artifactOwned = self.run.archive.artifactOwned, -- 3234
					equipped = self.equippedWeapon -- 3235
				}) -- 3235
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3237
			end -- 3237
		end -- 3237
		return -- 3240
	end -- 3240
	self.phaseTick = self.phaseTick + 1 -- 3242
	local held = input.interact.held or input.retry.held -- 3243
	if self.towerEndMustRelease then -- 3243
		if not held then -- 3243
			self.towerEndMustRelease = false -- 3246
		end -- 3246
		return -- 3248
	end -- 3248
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3250
	if self.phaseTick < waitTicks then -- 3250
		if input.interact.pressed or input.retry.pressed then -- 3250
			self.towerEndMustRelease = held -- 3253
		end -- 3253
		return -- 3255
	end -- 3255
	if input.interact.pressed or input.retry.pressed then -- 3255
		self.restartStory = true -- 3259
		self:requestRoom("prologue", "片尾再玩") -- 3260
		self:flashSet("回到序章", 1.4) -- 3261
	end -- 3261
end -- 3110
function Play.prototype.stepChase(self, dt, input) -- 3266
	if self.caughtT > 0 then -- 3266
		self.caughtT = self.caughtT - dt -- 3268
		if self.caughtT <= 0 then -- 3268
			self:recoverFromCaught() -- 3270
		end -- 3270
		return -- 3272
	end -- 3272
	if self.room.key == "village" then -- 3272
		self:stepScavChase() -- 3275
	elseif self.room.key == "forest" then -- 3275
		self:stepForestRoute() -- 3277
		self:stepDog(dt) -- 3278
		if self.player.x >= self.ox + 1450 then -- 3278
			self:requestRoom("tower", "到林缘北塔") -- 3281
			self:flashSet("林缘 · 北塔", 1.4) -- 3282
		end -- 3282
	end -- 3282
end -- 3266
function Play.prototype.stepScavChase(self) -- 3288
	local s = self.room.scavenger -- 3289
	if s == nil then -- 3289
		return -- 3291
	end -- 3291
	local p = self.player -- 3293
	if self.passed and p.x > self.ox + 440 then -- 3293
		if self.scavChase then -- 3293
			self.scavChase = false -- 3297
			self.scavState = "back" -- 3298
			self.scavT = 0 -- 3299
		end -- 3299
		return -- 3301
	end -- 3301
	local dx = p.x - self.scavX -- 3303
	local dist = math.abs(dx) -- 3304
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3305
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3306
	if not self.scavChase then -- 3306
		if visible then -- 3306
			self.scavSee = self.scavSee + 1 -- 3309
			if self.scavSee >= 24 then -- 3309
				self.scavChase = true -- 3311
				self.scavState = "chase" -- 3312
				self.scavTargetX = p.x -- 3313
				self:flashSet("他看见你了", 1.2) -- 3314
			end -- 3314
		else -- 3314
			self.scavSee = 0 -- 3317
		end -- 3317
		return -- 3319
	end -- 3319
	if hidden then -- 3319
		self.scavSee = 0 -- 3323
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3324
		self.scavT = self.scavT - 1 -- 3325
		if self.scavT <= 0 then -- 3325
			self.scavChase = false -- 3327
			self.scavState = "patrol" -- 3328
			self:flashSet("他失去了目标", 1) -- 3329
		end -- 3329
		return -- 3331
	end -- 3331
	local dir = p.x > self.scavX and 1 or -1 -- 3334
	self.scavX = self.scavX + dir * 96 / 60 -- 3335
	if math.abs(p.x - self.scavX) < 18 and math.abs(p.y - s.y) < 40 then -- 3335
		self:caught() -- 3337
		return -- 3338
	end -- 3338
end -- 3288
function Play.prototype.stepDog(self, dt) -- 3343
	local ____temp_100 -- 3344
	if self.room.story == nil then -- 3344
		____temp_100 = nil -- 3344
	else -- 3344
		____temp_100 = self.room.story.dog -- 3344
	end -- 3344
	local dog = ____temp_100 -- 3344
	if dog == nil then -- 3344
		return -- 3346
	end -- 3346
	local p = self.player -- 3348
	local ox = self.ox -- 3349
	local dist = math.abs(p.x - self.dogX) -- 3350
	local inBurrowCover = p.crouch and p.x >= ox + 300 and p.x <= ox + 460 -- 3351
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3352
	local sheltered = inBurrowCover or inBrushCover -- 3356
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3357
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3358
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3359
	if self.dogState == "patrol" then -- 3359
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3361
		if self.dogX < dog.x0 then -- 3361
			self.dogX = dog.x0 -- 3363
			self.dogDir = 1 -- 3364
		elseif self.dogX > dog.x1 then -- 3364
			self.dogX = dog.x1 -- 3366
			self.dogDir = -1 -- 3367
		end -- 3367
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3369
		local twigOffsets = {235, 455, 865, 1115} -- 3370
		local nearTwig = false -- 3371
		local ti = 0 -- 3372
		do -- 3372
			ti = 0 -- 3373
			while ti < #twigOffsets do -- 3373
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3373
					nearTwig = true -- 3375
					break -- 3376
				end -- 3376
				ti = ti + 1 -- 3373
			end -- 3373
		end -- 3373
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3379
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3379
			self.dogState = "ear" -- 3381
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3382
			self.dogTargetX = p.x -- 3383
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3384
		end -- 3384
		return -- 3386
	end -- 3386
	if self.dogState == "ear" then -- 3386
		if sheltered then -- 3386
			self.dogState = "sniff" -- 3390
			self.dogT = 45 -- 3391
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3392
			return -- 3393
		end -- 3393
		self.dogT = self.dogT - 1 -- 3395
		if self.dogT <= 0 then -- 3395
			self.dogState = "chase" -- 3397
			self.dogTargetX = p.x -- 3398
			self:flashSet("狗追来了", 1.4) -- 3399
		end -- 3399
		return -- 3401
	end -- 3401
	if self.dogState == "chase" then -- 3401
		local dir = p.x > self.dogX and 1 or -1 -- 3404
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3405
		if not sheltered and math.abs(p.x - self.dogX) < 18 and math.abs(p.y) < 40 then -- 3405
			self:caught() -- 3407
			self.dogState = "sniff" -- 3408
			self.dogT = 60 -- 3409
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3409
			self.dogState = "sniff" -- 3411
			self.dogT = 60 -- 3412
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3413
		end -- 3413
		return -- 3415
	end -- 3415
	if self.dogState == "sniff" then -- 3415
		self.dogT = self.dogT - 1 -- 3418
		if self.dogT <= 0 then -- 3418
			self.dogState = "back" -- 3420
		end -- 3420
		return -- 3422
	end -- 3422
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3425
	self.dogX = self.dogX + dir * dog.speed * dt -- 3426
	if math.abs(self.dogX - dog.x0) < 2 then -- 3426
		self.dogX = dog.x0 -- 3428
		self.dogState = "patrol" -- 3429
	end -- 3429
end -- 3343
function Play.prototype.stepForestRoute(self) -- 3434
	local p = self.player -- 3435
	local ox = self.ox -- 3436
	if self.forestPath == "" then -- 3436
		if p.crouch and p.x >= ox + 300 and p.x <= ox + 380 then -- 3436
			self.forestPath = "burrow" -- 3439
			self.run.story.segments.forest_burrow = true -- 3440
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3441
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3442
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3442
			self.forestPath = "ditch" -- 3444
			self.run.story.segments.forest_ditch = true -- 3445
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3446
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3447
		end -- 3447
	end -- 3447
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3447
		self.waterSeen = true -- 3451
		self.run.story.segments.water_lantern = true -- 3452
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3453
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3454
	end -- 3454
end -- 3434
function Play.prototype.caught(self) -- 3458
	self.caughtT = 1 -- 3459
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3460
end -- 3458
function Play.prototype.recoverFromCaught(self) -- 3464
	local p = self.player -- 3465
	p.x = self.ox + 140 -- 3466
	p.y = 0 -- 3467
	p.vy = 0 -- 3468
	p.vx = 0 -- 3469
	p.onGround = true -- 3470
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3470
		self.scavX = self.room.scavenger.x0 -- 3472
		self.scavState = "patrol" -- 3473
		self.scavSee = 0 -- 3474
		self.scavChase = false -- 3475
		self.scavT = 0 -- 3476
	end -- 3476
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3476
		self.dogX = self.room.story.dog.x0 -- 3479
		self.dogState = "patrol" -- 3480
		self.dogT = 0 -- 3481
	end -- 3481
	self.cam.x = p.x -- 3483
	self.cam.y = p.y + CAM_LOOK_UP -- 3484
	self:flashSet("回到安全点", 1.2) -- 3485
end -- 3464
function Play.prototype.updateGate(self) -- 3489
	if self.room.key ~= "checkpoint" then -- 3489
		self.gateOpen = false -- 3491
		return -- 3492
	end -- 3492
	local function inZone(x) -- 3494
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3494
	end -- 3494
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3495
end -- 3489
function Play.prototype.addItem(self, kind) -- 3501
	local inv = self.run.inventory -- 3502
	if kind == "shield" then -- 3502
		if inv.shield >= TOOL_CAP then -- 3502
			return false -- 3505
		end -- 3505
		inv.shield = inv.shield + 1 -- 3507
		return true -- 3508
	end -- 3508
	if kind == "wedge" then -- 3508
		if inv.wedge >= CONSUMABLE_CAP then -- 3508
			return false -- 3512
		end -- 3512
		inv.wedge = inv.wedge + 1 -- 3514
		return true -- 3515
	end -- 3515
	if kind == "ammo" then -- 3515
		if inv.ammo >= CONSUMABLE_CAP then -- 3515
			return false -- 3519
		end -- 3519
		inv.ammo = inv.ammo + 1 -- 3521
		return true -- 3522
	end -- 3522
	if kind == "scrap" then -- 3522
		inv.scrap = inv.scrap + 1 -- 3526
		return true -- 3527
	end -- 3527
	if kind == "wood" then -- 3527
		inv.wood = inv.wood + 1 -- 3530
		return true -- 3531
	end -- 3531
	if kind == "bell" then -- 3531
		inv.bell = inv.bell + 1 -- 3534
		return true -- 3535
	end -- 3535
	if kind == "pass" then -- 3535
		inv.pass = inv.pass + 1 -- 3538
		return true -- 3539
	end -- 3539
	if kind == "quickbelt" then -- 3539
		inv.quickbelt = inv.quickbelt + 1 -- 3542
		return true -- 3543
	end -- 3543
	return false -- 3545
end -- 3501
function Play.prototype.findBox(self, id) -- 3548
	local i = 0 -- 3549
	do -- 3549
		i = 0 -- 3550
		while i < #self.boxes do -- 3550
			if self.boxes[i + 1].id == id then -- 3550
				return self.boxes[i + 1] -- 3552
			end -- 3552
			i = i + 1 -- 3550
		end -- 3550
	end -- 3550
	return nil -- 3555
end -- 3548
function Play.prototype.findWedgeTarget(self) -- 3559
	local best = nil -- 3560
	local bestD = 0 -- 3561
	local i = 0 -- 3562
	do -- 3562
		i = 0 -- 3563
		while i < #self.boxes do -- 3563
			do -- 3563
				local b = self.boxes[i + 1] -- 3564
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3564
					goto __continue541 -- 3566
				end -- 3566
				if not self:nearBox(b, 26) then -- 3566
					goto __continue541 -- 3569
				end -- 3569
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3571
				if best == nil or d < bestD then -- 3571
					best = b -- 3573
					bestD = d -- 3574
				end -- 3574
			end -- 3574
			::__continue541:: -- 3574
			i = i + 1 -- 3563
		end -- 3563
	end -- 3563
	return best -- 3577
end -- 3559
function Play.prototype.stepCraft(self, input) -- 3585
	local inv = self.run.inventory -- 3586
	local required = math.max( -- 3587
		6, -- 3587
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3587
	) -- 3587
	if self.craftT > 0 then -- 3587
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3587
			self.craftT = 0 -- 3591
			self:flashSet("制作中断", 0.8) -- 3592
			return true -- 3593
		end -- 3593
		self.craftT = self.craftT + 1 -- 3595
		if self.craftT >= required then -- 3595
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3595
				inv.scrap = inv.scrap - 1 -- 3598
				inv.wedge = inv.wedge + 1 -- 3599
				self:flashSet("制得木楔", 1.2) -- 3600
				self:log("制木楔") -- 3601
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3602
			end -- 3602
			self.craftT = 0 -- 3604
		end -- 3604
		return true -- 3606
	end -- 3606
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3606
		self.craftT = 1 -- 3609
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3610
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3611
		return true -- 3612
	end -- 3612
	return false -- 3614
end -- 3585
function Play.prototype.nearBox(self, b, reach) -- 3617
	local p = self.player -- 3618
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3619
end -- 3617
function Play.prototype.findInteract(self) -- 3625
	local p = self.player -- 3626
	local best = nil -- 3627
	local bestD = 1000000000 -- 3628
	local i = 0 -- 3629
	do -- 3629
		i = 0 -- 3630
		while i < #self.boxes do -- 3630
			do -- 3630
				local b = self.boxes[i + 1] -- 3631
				if b.interact == nil or b.broken == true then -- 3631
					goto __continue554 -- 3633
				end -- 3633
				if not self:nearBox(b, b.interact.reach or 27) then -- 3633
					goto __continue554 -- 3636
				end -- 3636
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3638
				if d < bestD then -- 3638
					bestD = d -- 3640
					best = b -- 3641
				end -- 3641
			end -- 3641
			::__continue554:: -- 3641
			i = i + 1 -- 3630
		end -- 3630
	end -- 3630
	return best -- 3644
end -- 3625
function Play.prototype.stepCampaign(self, dt, input) -- 3648
	local wr = self.room -- 3649
	local p = self.player -- 3650
	if self.reloadT > 0 then -- 3650
		self.reloadT = self.reloadT - 1 -- 3652
	end -- 3652
	if self.bracedShield ~= nil then -- 3652
		self.bracedShield.x = p.x + p.facing * 26 -- 3656
		self.bracedShield.y = p.y -- 3657
		local shBox = __TS__ArrayFind( -- 3658
			self.boxes, -- 3658
			function(____, b) return b.id == "braced_shield" end -- 3658
		) -- 3658
		if shBox ~= nil then -- 3658
			shBox.x0 = self.bracedShield.x - 15 -- 3660
			shBox.x1 = self.bracedShield.x + 15 -- 3661
			shBox.y0 = self.bracedShield.y -- 3662
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3663
		end -- 3663
	end -- 3663
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3663
		self.run.route = "drygoods" -- 3669
		self.run.joined = false -- 3670
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3671
		self:log("转布行线") -- 3672
	end -- 3672
	if wr.key == "escort3" then -- 3672
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3677
		if nearBench and input.interact.pressed then -- 3677
			self:openCraftBench() -- 3679
			return -- 3680
		end -- 3680
		local ____temp_103 = self.storyRoute == "soldier" -- 3682
		if ____temp_103 then -- 3682
			local ____opt_101 = self.run.story.talents -- 3682
			____temp_103 = (____opt_101 and ____opt_101.deferred) == true -- 3682
		end -- 3682
		if ____temp_103 and p.x >= wr.minX + 940 then -- 3682
			self:triggerDeferredEscort3Draft() -- 3683
		end -- 3683
	end -- 3683
	local i = 0 -- 3687
	do -- 3687
		i = 0 -- 3688
		while i < #self.pickups do -- 3688
			do -- 3688
				local pk = self.pickups[i + 1] -- 3689
				if self.run.taken[pk.id] == true then -- 3689
					goto __continue568 -- 3691
				end -- 3691
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3693
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3694
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3694
					if not self:addItem(pk.kind) then -- 3694
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3698
						self:log("满包拒绝 " .. pk.kind) -- 3699
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3700
						goto __continue568 -- 3701
					end -- 3701
					self.run.taken[pk.id] = true -- 3703
					self:flashSet("拾取 " .. pk.label, 1) -- 3704
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3705
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3706
				end -- 3706
			end -- 3706
			::__continue568:: -- 3706
			i = i + 1 -- 3688
		end -- 3688
	end -- 3688
	self.calmConsumed = false -- 3710
	local ____temp_109 = self.partner.alive and self.run.joined -- 3711
	if ____temp_109 then -- 3711
		local ____opt_104 = self.room.campaign -- 3711
		local ____temp_108 = (____opt_104 and ____opt_104.chapter) == "S" -- 3712
		if not ____temp_108 then -- 3712
			local ____opt_106 = self.room.campaign -- 3712
			____temp_108 = (____opt_106 and ____opt_106.chapter) == "C" -- 3712
		end -- 3712
		____temp_109 = ____temp_108 -- 3711
	end -- 3711
	if ____temp_109 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3711
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3714
		local hadK1 = self.escort.knock1 -- 3715
		local hadK2 = self.escort.knock2 -- 3716
		self.calmConsumed = self.escort:update( -- 3717
			input, -- 3717
			p.x, -- 3717
			p.facing, -- 3717
			self.partner.x, -- 3717
			dist -- 3717
		) -- 3717
		if not hadK1 and self.escort.knock1 then -- 3717
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3719
		end -- 3719
		if not hadK2 and self.escort.knock2 then -- 3719
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3722
		end -- 3722
		self.partner.crouch = self.escort.crouchPose -- 3724
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3725
	end -- 3725
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3725
		self:campaignInteract() -- 3728
	end -- 3728
	self:stepCampaignCart(dt, input) -- 3730
	self:stepCampaignGoal() -- 3731
	self:campaignCheckpoint() -- 3732
end -- 3648
function Play.prototype.campaignCheckpoint(self) -- 3736
	local i = 0 -- 3737
	do -- 3737
		i = 0 -- 3738
		while i < #self.room.marks do -- 3738
			do -- 3738
				local m = self.room.marks[i + 1] -- 3739
				if m.kind ~= 0 then -- 3739
					goto __continue578 -- 3741
				end -- 3741
				local dx = self.player.x - m.x -- 3743
				local dy = self.player.y - m.y -- 3744
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3744
					self.checkpoint = m.x -- 3746
					self:captureCheckpoint(m.x) -- 3747
					self:flashSet("检查点", 1) -- 3748
				end -- 3748
			end -- 3748
			::__continue578:: -- 3748
			i = i + 1 -- 3738
		end -- 3738
	end -- 3738
end -- 3736
function Play.prototype.campaignInteract(self) -- 3754
	local b = self:findInteract() -- 3755
	if b ~= nil then -- 3755
		self:useInteract(b) -- 3757
		return -- 3758
	end -- 3758
	local inv = self.run.inventory -- 3760
	if inv.wedge > 0 then -- 3760
		local w = self:findWedgeTarget() -- 3762
		if w ~= nil then -- 3762
			local ____opt_110 = w.breakable -- 3762
			local extraHp = (____opt_110 and ____opt_110.wedgeHp or 1) + self:talentRank("salvage") -- 3764
			if w.breakable ~= nil then -- 3764
				local ____w_breakable_112, ____hp_113 = w.breakable, "hp" -- 3764
				____w_breakable_112[____hp_113] = ____w_breakable_112[____hp_113] + extraHp -- 3766
			end -- 3766
			inv.wedge = inv.wedge - 1 -- 3768
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3769
			self:flashSet( -- 3771
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3771
				1.2 -- 3771
			) -- 3771
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3772
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3773
			return -- 3774
		end -- 3774
		if self:isEscortRoom() then -- 3774
			local p = self.player -- 3777
			local wx = math.max( -- 3778
				self.room.minX + 64, -- 3778
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3778
			) -- 3778
			local hp = 1 + self:talentRank("salvage") -- 3779
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3780
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3781
			local ____self_boxes_114 = self.boxes -- 3781
			____self_boxes_114[#____self_boxes_114 + 1] = { -- 3782
				x0 = wx - 12, -- 3783
				x1 = wx + 12, -- 3784
				y0 = p.y, -- 3785
				y1 = p.y + 48, -- 3786
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3787
				label = "立起的木楔掩体", -- 3788
				id = wid, -- 3789
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3790
			} -- 3790
			inv.wedge = inv.wedge - 1 -- 3792
			self:flashSet( -- 3793
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3793
				1.2 -- 3793
			) -- 3793
			self:log("立木楔掩体") -- 3794
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3795
			return -- 3796
		end -- 3796
	end -- 3796
	if inv.ammo > 0 and self.reloadT > 0 then -- 3796
		self.reloadT = 0 -- 3801
		self:closeReloadPuzzle() -- 3802
		inv.ammo = inv.ammo - 1 -- 3803
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3804
		self:log("用备用弹包") -- 3805
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3806
		return -- 3807
	end -- 3807
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3809
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3809
		local p = self.player -- 3813
		local shHp = 1 + self:talentRank("salvage") -- 3814
		self.bracedShield = { -- 3815
			x = p.x + p.facing * 26, -- 3815
			y = p.y, -- 3815
			w = 30, -- 3815
			h = 64, -- 3815
			hp = shHp -- 3815
		} -- 3815
		local ____self_boxes_115 = self.boxes -- 3815
		____self_boxes_115[#____self_boxes_115 + 1] = { -- 3816
			x0 = self.bracedShield.x - 15, -- 3817
			x1 = self.bracedShield.x + 15, -- 3817
			y0 = p.y, -- 3818
			y1 = p.y + 64, -- 3818
			depth = {min = -46, max = 46}, -- 3818
			label = "架起的残盾", -- 3818
			id = "braced_shield", -- 3818
			soft = true -- 3819
		} -- 3819
		inv.shield = inv.shield - 1 -- 3821
		self:flashSet( -- 3822
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3822
			1.2 -- 3822
		) -- 3822
		self:log("架残盾") -- 3823
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3824
		return -- 3825
	end -- 3825
	if inv.pass > 0 and self.run.joined == false then -- 3825
		inv.pass = inv.pass - 1 -- 3828
		self.run.joined = true -- 3829
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3830
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3831
		return -- 3832
	end -- 3832
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3834
end -- 3754
function Play.prototype.useInteract(self, b) -- 3837
	local kind = b.interact == nil and "" or b.interact.kind -- 3838
	local wr = self.room -- 3839
	if kind == "open_board" then -- 3839
		b.broken = true -- 3841
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3842
		for ____, cover in ipairs(self.boxes) do -- 3843
			if cover.id == "s2_board_cover" then -- 3843
				cover.broken = false -- 3845
				cover.hidden = false -- 3846
			end -- 3846
		end -- 3846
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3849
		self.run.joined = true -- 3850
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3851
		self:log("放下窗板") -- 3852
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3853
		return -- 3854
	end -- 3854
	if kind == "lower_curtain" then -- 3854
		for ____, curtain in ipairs(self.boxes) do -- 3857
			if curtain.id == "c2_curtain" then -- 3857
				curtain.broken = false -- 3859
				curtain.hidden = false -- 3860
			end -- 3860
		end -- 3860
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3863
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3864
		self:log("放下木帘") -- 3865
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3866
		return -- 3867
	end -- 3867
	if kind == "raise_latch" then -- 3867
		if wr.key == "c2-granary" and not self.cartDocked then -- 3867
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3871
			return -- 3872
		end -- 3872
		b.broken = true -- 3874
		self.objectiveDone = true -- 3875
		if wr.key == "c1-yard" then -- 3875
			self.run.c1Latch = true -- 3878
			self.run.joined = true -- 3879
			for ____, door in ipairs(self.boxes) do -- 3880
				if door.id == "c1_door" then -- 3880
					door.broken = true -- 3882
				end -- 3882
			end -- 3882
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3885
		else -- 3885
			self.run.c2Latch = true -- 3887
			self.run.joined = true -- 3888
		end -- 3888
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3890
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3891
		self:log("抬闩") -- 3892
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3893
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3894
	end -- 3894
end -- 3837
function Play.prototype.stepCampaignCart(self, dt, input) -- 3899
	local wr = self.room -- 3900
	local c = wr.cart -- 3901
	if c.bodyW <= 0 then -- 3901
		return -- 3903
	end -- 3903
	local p = self.player -- 3905
	local handleX = self.cartAxle + c.handleOffset -- 3906
	if not self.gripping then -- 3906
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3906
			self.gripping = true -- 3910
			self:flashSet("握住车柄 · 往右推车", 1) -- 3911
		end -- 3911
		return -- 3913
	end -- 3913
	if input.interact.pressed then -- 3913
		self.gripping = false -- 3916
		self:flashSet("松手", 0.5) -- 3917
		return -- 3918
	end -- 3918
	if not self.cartDocked then -- 3918
		if input.moveX ~= 0 and not self:stuckCart() then -- 3918
			self.cartAxle = math.max( -- 3922
				c.startX, -- 3922
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3922
			) -- 3922
		end -- 3922
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3922
			self.cartExposed = true -- 3927
			local gun = nil -- 3928
			local gi = 0 -- 3929
			do -- 3929
				gi = 0 -- 3930
				while gi < #self.enemies do -- 3930
					local e = self.enemies[gi + 1] -- 3931
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3931
						gun = e -- 3933
						break -- 3934
					end -- 3934
					gi = gi + 1 -- 3930
				end -- 3930
			end -- 3930
			if gun ~= nil then -- 3930
				self:campaignEnemyFire(gun) -- 3938
			end -- 3938
		end -- 3938
		p.x = self.cartAxle + c.handleOffset -- 3941
		p.y = c.baseY -- 3942
		p.depth = c.depth or 0 -- 3943
		p.vx = 0 -- 3944
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3944
			self.cartAxle = c.endX -- 3946
			self.cartDocked = true -- 3947
			self.gripping = false -- 3948
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3949
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3950
			self:flashSet("车轮入窝", 1.2) -- 3951
			self:log("车轮入窝") -- 3952
		end -- 3952
	end -- 3952
end -- 3899
function Play.prototype.stuckCart(self) -- 3958
	local i = 0 -- 3959
	do -- 3959
		i = 0 -- 3960
		while i < #self.boxes do -- 3960
			do -- 3960
				local b = self.boxes[i + 1] -- 3961
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3961
					goto __continue621 -- 3963
				end -- 3963
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3965
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3965
					return true -- 3967
				end -- 3967
			end -- 3967
			::__continue621:: -- 3967
			i = i + 1 -- 3960
		end -- 3960
	end -- 3960
	return false -- 3970
end -- 3958
function Play.prototype.stepCampaignGoal(self) -- 3974
	local wr = self.room -- 3975
	local c = wr.campaign -- 3976
	if c == nil then -- 3976
		return -- 3978
	end -- 3978
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 3978
		self.objectiveDone = true -- 3981
	end -- 3981
	if c.goal == "reach_exit" then -- 3981
		self.objectiveDone = true -- 3984
	end -- 3984
	if not self.objectiveDone then -- 3984
		return -- 3987
	end -- 3987
	local p = self.player -- 3989
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 3990
	if p.x < c.exitX or not partnerOk then -- 3990
		return -- 3992
	end -- 3992
	if self.run.story.segments[wr.key] ~= true then -- 3992
		self.run.story.segments[wr.key] = true -- 3996
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 3997
	end -- 3997
	if wr.key == "escort5" then -- 3997
		self.escortDone = true -- 4001
		self.run.story.escortDone = true -- 4002
	end -- 4002
	if c.next ~= nil and c.next ~= "" then -- 4002
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4005
		self:flashSet("过关 · " .. c.next, 1.2) -- 4006
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4006
		self:requestRoom("gate", "军粮棚出口") -- 4009
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4010
	elseif not self.run.finished then -- 4010
		self.run.finished = true -- 4012
		self:flashSet( -- 4013
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4013
			2 -- 4013
		) -- 4013
		self:log("军粮棚清完 · 回城门") -- 4014
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4015
	end -- 4015
end -- 3974
function Play.prototype.stepCampaignPartner(self, dt) -- 4020
	local a = self.partner -- 4021
	local wr = self.room -- 4022
	local cp = wr.companion -- 4023
	if not a.alive then -- 4023
		return -- 4025
	end -- 4025
	local p = self.player -- 4027
	if self.craftBench.active then -- 4027
		a.vx = 0 -- 4030
		return -- 4031
	end -- 4031
	local wait = false -- 4033
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4034
	local targetDepth = p.depth -- 4035
	if self.run.joined == false then -- 4035
		wait = true -- 4037
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4038
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4039
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4039
		wait = true -- 4041
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4042
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4043
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4043
		wait = true -- 4045
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4046
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4047
	end -- 4047
	local bypass = cp and cp.groundBypass -- 4049
	if bypass ~= nil then -- 4049
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4049
			targetX = math.min( -- 4053
				targetX, -- 4053
				math.max(a.x, p.x - 52) -- 4053
			) -- 4053
		end -- 4053
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4055
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4058
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4059
		local lastDepth = a.depth -- 4060
		local lastX = a.x -- 4061
		a.h = CHILD_H -- 4062
		a.crouch = false -- 4063
		self:slideDepth( -- 4064
			a, -- 4064
			math.max( -- 4064
				-depthStep, -- 4064
				math.min(depthStep, walkDepth - lastDepth) -- 4064
			) -- 4064
		) -- 4064
		local dx = targetX - a.x -- 4065
		if math.abs(dx) > (wait and 18 or 74) then -- 4065
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4067
			a.facing = dx > 0 and 1 or -1 -- 4068
			self:slideX( -- 4069
				a, -- 4069
				a.facing * math.min( -- 4069
					math.abs(dx), -- 4069
					speed * dt -- 4069
				) -- 4069
			) -- 4069
		end -- 4069
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4071
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4072
		self:fallY(a, dt) -- 4073
		return -- 4074
	end -- 4074
	if self.partnerStuck > 0.3 then -- 4074
		a.x = a.x + a.facing * 44 -- 4078
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4079
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4080
		self.partnerLaneHold = 1.1 -- 4081
		self.partnerStuck = 0 -- 4082
	end -- 4082
	if self.partnerLaneHold > 0 then -- 4082
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4085
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4086
	end -- 4086
	local dx = targetX - a.x -- 4088
	local stopTol = wait and 18 or 74 -- 4089
	if math.abs(dx) > stopTol then -- 4089
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4091
		local before = a.x -- 4092
		a.vx = dx > 0 and speed or -speed -- 4093
		a.facing = dx > 0 and 1 or -1 -- 4094
		self:slideX(a, a.vx * dt) -- 4095
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4095
			a.vy = CHILD_JUMP -- 4098
			a.onGround = false -- 4099
		end -- 4099
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4101
	else -- 4101
		a.vx = 0 -- 4103
		self.partnerStuck = 0 -- 4104
	end -- 4104
	local dz = targetDepth - a.depth -- 4106
	if math.abs(dz) > 6 then -- 4106
		local step = math.max( -- 4108
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4108
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4108
		) -- 4108
		a.depth = a.depth + step -- 4109
	end -- 4109
	a.depthSpeed = 0 -- 4111
	a.h = CHILD_H -- 4112
	a.crouch = false -- 4113
	self:fallY(a, dt) -- 4114
end -- 4020
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4118
	local p = self.player -- 4119
	local i = 0 -- 4120
	do -- 4120
		i = 0 -- 4121
		while i < #self.enemies and not self.escortFailed do -- 4121
			do -- 4121
				local e = self.enemies[i + 1] -- 4122
				if e.kind == "target" then -- 4122
					if not e.alive then -- 4122
						if e.hitT > 0 then -- 4122
							e.hitT = e.hitT - dt -- 4127
						end -- 4127
						if e.hitT <= 0 then -- 4127
							e.alive = true -- 4130
							e.hitT = 0 -- 4131
						end -- 4131
					end -- 4131
					goto __continue652 -- 4134
				end -- 4134
				if not e.alive then -- 4134
					goto __continue652 -- 4137
				end -- 4137
				if e.kind == "breaker" then -- 4137
					self:stepBreaker(e, dt) -- 4140
					goto __continue652 -- 4141
				end -- 4141
				if e.kind == "shield" then -- 4141
					self:stepShield(e, dt, input) -- 4144
					goto __continue652 -- 4145
				end -- 4145
				local dx = e.x - p.x -- 4148
				if not e.awake then -- 4148
					if math.abs(dx) > 520 then -- 4148
						goto __continue652 -- 4151
					end -- 4151
					e.awake = true -- 4153
					e.fireCd = 48 -- 4154
					goto __continue652 -- 4155
				end -- 4155
				if math.abs(dx) > ENEMY_RANGE then -- 4155
					goto __continue652 -- 4158
				end -- 4158
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4158
					goto __continue652 -- 4163
				end -- 4163
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4163
					goto __continue652 -- 4166
				end -- 4166
				if self:blockedShot(e, p) then -- 4166
					if e.warnT > 0 then -- 4166
						e.warnT = 0 -- 4172
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4173
					end -- 4173
					goto __continue652 -- 4175
				end -- 4175
				if e.warnT > 0 then -- 4175
					e.warnT = e.warnT - 1 -- 4178
					if e.warnT <= 0 then -- 4178
						self:campaignEnemyFire(e) -- 4180
					end -- 4180
				elseif e.fireCd > 0 then -- 4180
					e.fireCd = e.fireCd - 1 -- 4183
					if e.fireCd <= 0 then -- 4183
						e.warnT = WARN_TICKS -- 4185
					end -- 4185
				else -- 4185
					e.fireCd = 40 -- 4188
				end -- 4188
			end -- 4188
			::__continue652:: -- 4188
			i = i + 1 -- 4121
		end -- 4121
	end -- 4121
end -- 4118
function Play.prototype.blockedShot(self, e, p) -- 4194
	local eDepth = e.depth or 0 -- 4195
	local ex = e.x -- 4196
	local ey = e.y + e.h * 0.62 -- 4198
	local px = p.x -- 4199
	local py = p.y + p.h * 0.55 -- 4200
	local dx = px - ex -- 4201
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4202
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4203
	if len < 0.01 then -- 4203
		return false -- 4205
	end -- 4205
	local ray = { -- 4209
		x = ex, -- 4210
		y = ey, -- 4210
		dx = dx / len, -- 4211
		dy = (py - ey) / len, -- 4211
		depth = eDepth, -- 4212
		dDepth = (p.depth - eDepth) / len -- 4212
	} -- 4212
	local best = -1 -- 4214
	local j = 0 -- 4215
	do -- 4215
		j = 0 -- 4216
		while j < #self.boxes do -- 4216
			do -- 4216
				local b = self.boxes[j + 1] -- 4217
				if b.broken == true or b.passable == true or b.hidden == true then -- 4217
					goto __continue675 -- 4219
				end -- 4219
				if b.id == "braced_shield" then -- 4219
					goto __continue675 -- 4224
				end -- 4224
				local t = hitBox(ray, b) -- 4226
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4226
					best = t -- 4230
				end -- 4230
			end -- 4230
			::__continue675:: -- 4230
			j = j + 1 -- 4216
		end -- 4216
	end -- 4216
	return best >= 0 -- 4233
end -- 4194
function Play.prototype.campaignEnemyFire(self, e) -- 4236
	local p = self.player -- 4237
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4238
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4238
		local ____self_bracedShield_120, ____hp_121 = self.bracedShield, "hp" -- 4238
		____self_bracedShield_120[____hp_121] = ____self_bracedShield_120[____hp_121] - 1 -- 4240
		if self.bracedShield.hp <= 0 then -- 4240
			self.boxes = __TS__ArrayFilter( -- 4242
				self.boxes, -- 4242
				function(____, b) return b.id ~= "braced_shield" end -- 4242
			) -- 4242
			self.bracedShield = nil -- 4243
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4244
		else -- 4244
			self:flashSet( -- 4246
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4246
				1 -- 4246
			) -- 4246
		end -- 4246
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4248
		return -- 4249
	end -- 4249
	if self:blockedShot(e, p) then -- 4249
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4252
		return -- 4253
	end -- 4253
	local cover = self:blockedByCover(e, p) -- 4255
	if cover ~= nil and self.coverHug then -- 4255
		self.coveredFlash = 0.5 -- 4257
		self:flashSet("掩体挡下", 0.6) -- 4258
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4259
		return -- 4264
	end -- 4264
	if self.invulnT > 0 then -- 4264
		return -- 4267
	end -- 4267
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4269
	self.craftT = 0 -- 4270
	self.hp = self.hp - 1 -- 4271
	self:emit("actorHit", { -- 4272
		target = "player", -- 4272
		amount = 1, -- 4272
		hp = self.hp, -- 4272
		maxHp = self.maxHp, -- 4272
		enemyX = e.x -- 4272
	}) -- 4272
	self:flashSet( -- 4273
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4273
		0.8 -- 4273
	) -- 4273
	if self.hp <= 0 then -- 4273
		self:campaignFailed() -- 4275
	end -- 4275
end -- 4236
function Play.prototype.stepShield(self, e, dt, input) -- 4280
	local p = self.player -- 4281
	local dx = p.x - e.x -- 4282
	local adx = math.abs(dx) -- 4283
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4286
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4287
	if adx > 44 then -- 4287
		local before = e.x -- 4289
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4290
		local nextX = math.max( -- 4291
			self.room.minX + 16, -- 4291
			math.min(self.room.maxX - 16, e.x + stepX) -- 4291
		) -- 4291
		if not self:enemyBlockedAtX(e, nextX) then -- 4291
			e.x = nextX -- 4293
		end -- 4293
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4293
			e.depth = math.max( -- 4297
				-32, -- 4297
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4297
			) -- 4297
		end -- 4297
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4297
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4302
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4303
		if not rollDodges and self.invulnT <= 0 then -- 4303
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4305
			self.craftT = 0 -- 4306
			self.hp = self.hp - 1 -- 4307
			self:emit("actorHit", { -- 4308
				target = "player", -- 4308
				amount = 1, -- 4308
				hp = self.hp, -- 4308
				maxHp = self.maxHp, -- 4308
				enemyX = e.x -- 4308
			}) -- 4308
			self:flashSet( -- 4309
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4309
				0.8 -- 4309
			) -- 4309
			if self.hp <= 0 then -- 4309
				self:campaignFailed() -- 4311
				return -- 4312
			end -- 4312
		end -- 4312
		e.swingT = 70 -- 4315
	end -- 4315
	if (e.swingT or 0) > 0 then -- 4315
		e.swingT = (e.swingT or 0) - 1 -- 4318
	end -- 4318
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4318
		local dd = p.depth - (e.depth or 0) -- 4321
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4322
	end -- 4322
end -- 4280
function Play.prototype.stepBreaker(self, e, dt) -- 4327
	local p = self.player -- 4328
	if e.awake ~= true then -- 4328
		if math.abs(p.x - e.x) < 560 then -- 4328
			e.awake = true -- 4331
		else -- 4331
			return -- 4333
		end -- 4333
	end -- 4333
	local target = nil -- 4336
	local bestD = 1000000000 -- 4337
	local i = 0 -- 4338
	do -- 4338
		i = 0 -- 4339
		while i < #self.boxes do -- 4339
			do -- 4339
				local b = self.boxes[i + 1] -- 4340
				if b.breakable == nil or b.broken == true then -- 4340
					goto __continue702 -- 4342
				end -- 4342
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4344
				if d < bestD then -- 4344
					bestD = d -- 4346
					target = b -- 4347
				end -- 4347
			end -- 4347
			::__continue702:: -- 4347
			i = i + 1 -- 4339
		end -- 4339
	end -- 4339
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4350
	local dx = tx - e.x -- 4351
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4352
	if math.abs(dx) > reach then -- 4352
		local before = e.x -- 4354
		local nextX = math.max( -- 4355
			self.room.minX + 16, -- 4355
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4355
		) -- 4355
		if not self:enemyBlockedAtX(e, nextX) then -- 4355
			e.x = nextX -- 4357
		end -- 4357
		if math.abs(e.x - before) < 0.3 then -- 4357
			e.depth = math.max( -- 4360
				-32, -- 4360
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4360
			) -- 4360
		end -- 4360
	elseif (e.swingT or 0) <= 0 then -- 4360
		e.swingT = 64 -- 4363
		if target ~= nil then -- 4363
			self:damageProp(target, 2) -- 4365
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4365
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4368
			self.craftT = 0 -- 4369
			self.hp = self.hp - 1 -- 4370
			self:emit("actorHit", { -- 4371
				target = "player", -- 4371
				amount = 1, -- 4371
				hp = self.hp, -- 4371
				maxHp = self.maxHp, -- 4371
				enemyX = e.x -- 4371
			}) -- 4371
			self:flashSet("破障手近身", 0.8) -- 4372
			if self.hp <= 0 then -- 4372
				self:campaignFailed() -- 4374
				return -- 4375
			end -- 4375
		end -- 4375
	end -- 4375
	if (e.swingT or 0) > 0 then -- 4375
		e.swingT = (e.swingT or 0) - 1 -- 4380
	end -- 4380
end -- 4327
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4385
	local half = e.w * 0.5 -- 4386
	local d = e.depth or 0 -- 4387
	local i = 0 -- 4388
	do -- 4388
		i = 0 -- 4389
		while i < #self.boxes do -- 4389
			do -- 4389
				local b = self.boxes[i + 1] -- 4390
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4390
					goto __continue715 -- 4392
				end -- 4392
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4392
					goto __continue715 -- 4395
				end -- 4395
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4395
					return true -- 4398
				end -- 4398
			end -- 4398
			::__continue715:: -- 4398
			i = i + 1 -- 4389
		end -- 4389
	end -- 4389
	return false -- 4401
end -- 4385
function Play.prototype.campaignFailed(self) -- 4404
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4404
		if self.escortFailed then -- 4404
			return -- 4409
		end -- 4409
		if self.useEscortDeathSummary then -- 4409
			local story = self.run.story -- 4411
			local st = story.talents -- 4412
			local ranksCopy = { -- 4413
				vitality = st and st.ranks.vitality or 0, -- 4414
				guard = st and st.ranks.guard or 0, -- 4415
				stride = st and st.ranks.stride or 0, -- 4416
				focus = st and st.ranks.focus or 0, -- 4417
				push_force = st and st.ranks.push_force or 0, -- 4418
				echo_wide = st and st.ranks.echo_wide or 0, -- 4419
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4420
				salvage = st and st.ranks.salvage or 0 -- 4421
			} -- 4421
			local cleared = 0 -- 4423
			local segKeys = { -- 4424
				"escort1", -- 4424
				"escort2", -- 4424
				"escort3", -- 4424
				"escort4", -- 4424
				"escort5" -- 4424
			} -- 4424
			local si = 0 -- 4425
			do -- 4425
				si = 0 -- 4426
				while si < #segKeys do -- 4426
					if story.segments[segKeys[si + 1]] == true then -- 4426
						cleared = cleared + 1 -- 4428
					end -- 4428
					si = si + 1 -- 4426
				end -- 4426
			end -- 4426
			self.escortFailed = true -- 4431
			self.escortFailedTicks = 0 -- 4432
			self.talentModalActive = false -- 4433
			self.craftBench.active = false -- 4434
			self.reloadT = 0 -- 4435
			self:closeReloadPuzzle() -- 4436
			self.gripping = false -- 4437
			self.escortSummary = { -- 4438
				roomKey = self.room.key, -- 4439
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4440
				seed = st ~= nil and st.randomState or self.run.seed, -- 4441
				equippedWeapon = self.equippedWeapon, -- 4442
				segmentsCleared = cleared, -- 4443
				ranks = ranksCopy -- 4444
			} -- 4444
			self:resetEscortAttempt() -- 4446
			self:flashSet("折返山道 · 重整再赴", 2) -- 4447
			self:log("男主线折返 · 展示小结") -- 4448
			self:emit("campaignFailed", { -- 4449
				room = self.room.key, -- 4450
				hp = 0, -- 4450
				maxHp = self.maxHp, -- 4450
				reset = true, -- 4451
				to = "escort1", -- 4451
				route = self.storyRoute, -- 4451
				summary = true -- 4451
			}) -- 4451
			return -- 4453
		end -- 4453
		self:restartEscortRun() -- 4455
		return -- 4456
	end -- 4456
	local p = self.player -- 4458
	self.hp = self.maxHp -- 4459
	self.invulnT = INVULN_RESPAWN_TICKS -- 4460
	self.reloadT = 0 -- 4461
	self:closeReloadPuzzle() -- 4462
	self.gripping = false -- 4463
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4464
	self:log("被击倒") -- 4465
	p.x = self.room.minX + 90 -- 4466
	p.y = 0 -- 4467
	p.depth = 0 -- 4468
	p.vx = 0 -- 4469
	p.vy = 0 -- 4470
	p.onGround = true -- 4471
	p.rollT = 0 -- 4472
	self.partner.x = p.x - 50 -- 4473
	self.partner.y = 0 -- 4474
	self.partner.depth = 0 -- 4475
	self.cam.x = p.x -- 4476
	local i = 0 -- 4477
	do -- 4477
		i = 0 -- 4478
		while i < #self.enemies do -- 4478
			do -- 4478
				local e = self.enemies[i + 1] -- 4479
				if not e.alive then -- 4479
					goto __continue727 -- 4481
				end -- 4481
				e.x = e.homeX == nil and e.x or e.homeX -- 4483
				e.warnT = 0 -- 4484
				e.fireCd = 40 -- 4485
				e.swingT = 0 -- 4486
				e.awake = false -- 4487
			end -- 4487
			::__continue727:: -- 4487
			i = i + 1 -- 4478
		end -- 4478
	end -- 4478
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4489
end -- 4404
function Play.prototype.isEscortRoom(self) -- 4493
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4494
end -- 4493
function Play.prototype.confirmEscortRestart(self) -- 4498
	if not self.escortFailed then -- 4498
		return false -- 4500
	end -- 4500
	self:requestRoom("escort1", "男主线失败重开") -- 4502
	return true -- 4503
end -- 4498
function Play.prototype.restartEscortRun(self) -- 4507
	self:resetEscortAttempt() -- 4508
	self:requestRoom("escort1", "男主线失败重开") -- 4509
end -- 4507
function Play.prototype.resetEscortAttempt(self) -- 4517
	local story = self.run.story -- 4518
	local inv = self.run.inventory -- 4519
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4520
	local nextAttempt = prevAttempt + 1 -- 4521
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4522
	if vitBonus > 0 then -- 4522
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4524
		story.maxHp = self.maxHp -- 4525
	end -- 4525
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4527
	self.hp = self.maxHp -- 4528
	story.hp = self.maxHp -- 4529
	story.cp = nil -- 4530
	self.checkpointSnap = nil -- 4531
	story.carry = false -- 4532
	self.carryOn = false -- 4533
	story.craftedWeapon = "" -- 4534
	self.equippedWeapon = "standard_gun" -- 4535
	story.equippedWeapon = "standard_gun" -- 4536
	story.escortDone = false -- 4537
	self.escortDone = false -- 4538
	story.segments = {} -- 4539
	inv.wood = 0 -- 4540
	inv.bell = 0 -- 4541
	inv.scrap = 0 -- 4542
	inv.wedge = 0 -- 4543
	inv.ammo = 0 -- 4544
	inv.quickbelt = 0 -- 4545
	inv.shield = 0 -- 4546
	inv.pass = 0 -- 4547
	local taken = self.run.taken -- 4548
	local keys = __TS__ObjectKeys(taken) -- 4549
	local i = 0 -- 4550
	do -- 4550
		i = 0 -- 4551
		while i < #keys do -- 4551
			local k = keys[i + 1] -- 4552
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4552
				__TS__Delete(taken, k) -- 4554
			end -- 4554
			i = i + 1 -- 4551
		end -- 4551
	end -- 4551
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4557
	do -- 4557
		i = 0 -- 4558
		while i < #propKeys do -- 4558
			local pk = propKeys[i + 1] -- 4559
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4559
				__TS__Delete(self.run.props, pk) -- 4562
			end -- 4562
			i = i + 1 -- 4558
		end -- 4558
	end -- 4558
	self.bracedShield = nil -- 4565
	self.talentModalActive = false -- 4566
	self.run.joined = true -- 4567
	self.reloadT = 0 -- 4568
	self:closeReloadPuzzle() -- 4569
	self.gripping = false -- 4570
	self.sessionDirty = true -- 4571
	self:flashSet( -- 4572
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4572
		2 -- 4572
	) -- 4572
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4573
	if not self.useEscortDeathSummary then -- 4573
		self:emit("campaignFailed", { -- 4575
			room = self.room.key, -- 4576
			hp = 0, -- 4576
			maxHp = self.maxHp, -- 4576
			reset = true, -- 4577
			to = "escort1", -- 4577
			route = self.storyRoute, -- 4577
			attempt = nextAttempt -- 4577
		}) -- 4577
	end -- 4577
end -- 4517
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4583
	local i = 0 -- 4584
	do -- 4584
		i = 0 -- 4585
		while i < #self.enemies do -- 4585
			do -- 4585
				if i == skipIndex then -- 4585
					goto __continue744 -- 4587
				end -- 4587
				local e = self.enemies[i + 1] -- 4589
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4589
					goto __continue744 -- 4591
				end -- 4591
				e.awake = true -- 4593
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4594
				e.warnT = 0 -- 4595
			end -- 4595
			::__continue744:: -- 4595
			i = i + 1 -- 4585
		end -- 4585
	end -- 4585
end -- 4583
function Play.prototype.stepEnemies(self, dt, input) -- 4599
	local i = 0 -- 4600
	do -- 4600
		i = 0 -- 4601
		while i < #self.enemies do -- 4601
			local e = self.enemies[i + 1] -- 4602
			if e.hitT > 0 then -- 4602
				e.hitT = e.hitT - dt -- 4604
			end -- 4604
			i = i + 1 -- 4601
		end -- 4601
	end -- 4601
	if self.coveredFlash > 0 then -- 4601
		self.coveredFlash = self.coveredFlash - dt -- 4608
	end -- 4608
	if self.isCampaign then -- 4608
		self:stepCampaignEnemies(dt, input) -- 4611
		return -- 4612
	end -- 4612
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4612
		return -- 4616
	end -- 4616
	do -- 4616
		i = 0 -- 4618
		while i < #self.enemies do -- 4618
			do -- 4618
				local e = self.enemies[i + 1] -- 4619
				if not e.alive then -- 4619
					goto __continue755 -- 4621
				end -- 4621
				if e.warnT > 0 then -- 4621
					e.warnT = e.warnT - 1 -- 4624
					if e.warnT <= 0 then -- 4624
						self:enemyFire(e, input) -- 4626
					end -- 4626
					goto __continue755 -- 4628
				end -- 4628
				if e.fireCd > 0 then -- 4628
					e.fireCd = e.fireCd - 1 -- 4631
					if e.fireCd <= 0 then -- 4631
						e.warnT = WARN_TICKS -- 4633
					end -- 4633
				else -- 4633
					e.warnT = WARN_TICKS -- 4637
				end -- 4637
			end -- 4637
			::__continue755:: -- 4637
			i = i + 1 -- 4618
		end -- 4618
	end -- 4618
end -- 4599
function Play.prototype.enemyFire(self, e, input) -- 4643
	local p = self.player -- 4644
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4644
		self:flashSet("枪声响在远处", 0.4) -- 4646
		e.fireCd = FIRE_COOLDOWN -- 4647
		return -- 4648
	end -- 4648
	if self:blockedShot(e, p) then -- 4648
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4651
		e.fireCd = FIRE_COOLDOWN -- 4652
		return -- 4653
	end -- 4653
	local cover = self:blockedByCover(e, p) -- 4656
	local hugging = cover ~= nil -- 4657
	self.coverBlocking = hugging -- 4658
	local covered = hugging and input.cover.held -- 4659
	if covered then -- 4659
		self.coveredFlash = 0.5 -- 4661
		self:flashSet("掩体挡下", 0.5) -- 4662
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4663
		e.fireCd = FIRE_COOLDOWN -- 4668
		return -- 4669
	end -- 4669
	if self.invulnT > 0 then -- 4669
		e.fireCd = FIRE_COOLDOWN -- 4672
		return -- 4673
	end -- 4673
	self.invulnT = INVULN_HIT_TICKS -- 4675
	self.hp = self.hp - 1 -- 4676
	self:emit("actorHit", { -- 4677
		target = "player", -- 4677
		amount = 1, -- 4677
		hp = self.hp, -- 4677
		maxHp = self.maxHp, -- 4677
		enemyX = e.x -- 4677
	}) -- 4677
	self:flashSet( -- 4678
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4678
		0.7 -- 4678
	) -- 4678
	e.fireCd = FIRE_COOLDOWN -- 4679
	if self.hp <= 0 then -- 4679
		self:gateFailed() -- 4681
	end -- 4681
end -- 4643
function Play.prototype.blockedByCover(self, enemy, p) -- 4686
	local b = self:coverAt(p) -- 4687
	if b == nil then -- 4687
		return nil -- 4689
	end -- 4689
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4691
end -- 4686
function Play.prototype.gateFailed(self) -- 4695
	local ____temp_138 -- 4696
	if self.room.story == nil then -- 4696
		____temp_138 = nil -- 4696
	else -- 4696
		____temp_138 = self.room.story.gate -- 4696
	end -- 4696
	local g = ____temp_138 -- 4696
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4697
	self.hp = self.maxHp -- 4698
	self.gateTick = 0 -- 4699
	self.gateSpawned = 0 -- 4700
	self.enemies = {} -- 4701
	self.gateFailCount = self.gateFailCount + 1 -- 4702
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4704
	self.player.y = 0 -- 4705
	self.player.vy = 0 -- 4706
	self.player.depth = 0 -- 4707
	self.player.depthSpeed = 0 -- 4708
	self.player.onGround = true -- 4709
	self.player.crouch = false -- 4710
	self.player.h = SOLDIER_H -- 4711
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4712
	self.partner.y = 0 -- 4713
	self.partner.vy = 0 -- 4714
	self.partner.depth = 0 -- 4715
	self.partner.depthSpeed = 0 -- 4716
	self.partner.onGround = true -- 4717
	self.cam.x = self.player.x -- 4718
	self.phase = "gate-idle" -- 4719
	self.phaseTick = 0 -- 4720
	self.coverHug = false -- 4721
	self.coverBlocking = false -- 4722
	self.coverEntity = "" -- 4723
	self.gateNeedConfirm = true -- 4724
	self.gateRestartArmed = false -- 4725
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4726
end -- 4695
function Play.prototype.finishOutsideCart(self) -- 4730
	self.redCartMemoryT = 30 -- 4731
	if self.run.story ~= nil then -- 4731
		self.run.story.segments.outside_cart = true -- 4733
		self.run.story.segments.outside_memory = true -- 4734
	end -- 4734
	self.sessionDirty = true -- 4736
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4737
end -- 4730
function Play.prototype.stepInteract(self, dt, input) -- 4740
	local p = self.player -- 4741
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4742
	local calmUsed = self.calmConsumed -- 4743
	self.calmConsumed = false -- 4744
	local calming = self.escort.state == "calming" -- 4746
	self.focusCart = false -- 4747
	if self.room.key == "outside" then -- 4747
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4749
	end -- 4749
	if not calmUsed and not calming then -- 4749
		self:stepCart(dt, input) -- 4753
	end -- 4753
	if calmUsed then -- 4753
		self:flashSet("安抚 · 敲两下", 0.8) -- 4758
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4758
		if self.knockT > 0 then -- 4758
			self.knocks = self.knocks + 1 -- 4762
		else -- 4762
			self.knocks = 1 -- 4764
		end -- 4764
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4766
		self.knockT = 1.2 -- 4767
		if self.knocks >= 2 then -- 4767
			self:flashSet("敲两下", 0.8) -- 4769
			self.knocks = 0 -- 4770
		else -- 4770
			self:flashSet("敲一下", 0.5) -- 4772
		end -- 4772
	elseif self.knockT > 0 then -- 4772
		self.knockT = self.knockT - dt -- 4775
		if self.knockT <= 0 then -- 4775
			self.knocks = 0 -- 4777
		end -- 4777
	end -- 4777
	local i = 0 -- 4782
	do -- 4782
		i = 0 -- 4783
		while i < #self.room.marks do -- 4783
			do -- 4783
				local m = self.room.marks[i + 1] -- 4784
				if m.kind ~= 0 then -- 4784
					goto __continue785 -- 4786
				end -- 4786
				local subjects = {self.partner, self.player} -- 4788
				local k = 0 -- 4789
				do -- 4789
					k = 0 -- 4790
					while k < #subjects do -- 4790
						do -- 4790
							local s = subjects[k + 1] -- 4791
							if not s.alive then -- 4791
								goto __continue788 -- 4793
							end -- 4793
							local dx = s.x - m.x -- 4795
							local dy = s.y - m.y -- 4796
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4796
								self.checkpoint = m.x -- 4798
								self.checkpointCartAxle = self.cartAxle -- 4799
								if self.isCampaign then -- 4799
									self:captureCheckpoint(m.x) -- 4802
								end -- 4802
								if self.room.cart.bodyW > 0 then -- 4802
									if self.cartDocked then -- 4802
										self:flashSet("检查点 · 车已落窝", 1) -- 4806
									else -- 4806
										self:flashSet("检查点 · 车还没到位", 1) -- 4808
									end -- 4808
								else -- 4808
									self:flashSet("检查点", 1) -- 4811
								end -- 4811
							end -- 4811
						end -- 4811
						::__continue788:: -- 4811
						k = k + 1 -- 4790
					end -- 4790
				end -- 4790
			end -- 4790
			::__continue785:: -- 4790
			i = i + 1 -- 4783
		end -- 4783
	end -- 4783
	self:checkCarryGate() -- 4817
end -- 4740
function Play.prototype.bottleAimHeld(self, input) -- 4820
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4821
end -- 4820
function Play.prototype.cancelBottleAim(self, input) -- 4825
	self.aimHold = 0 -- 4826
	self.bottleAimX = -1 -- 4827
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4828
end -- 4825
function Play.prototype.bottleOnShelf(self) -- 4831
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4832
end -- 4831
function Play.prototype.canPickUpBottle(self) -- 4835
	local bottle = self.room.bottle -- 4836
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4836
		return false -- 4837
	end -- 4837
	local dx = self.player.x - bottle.x -- 4838
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4839
	return dx * dx + dy * dy < 56 * 56 -- 4840
end -- 4835
function Play.prototype.stepVillage(self, dt, input) -- 4844
	if self.room.key ~= "village" then -- 4844
		return -- 4846
	end -- 4846
	local p = self.player -- 4848
	local scav = self.room.scavenger -- 4849
	if input.interact.pressed and self:canPickUpBottle() then -- 4849
		self.hasBottle = true -- 4853
		self:flashSet("拾起瓶子", 0.8) -- 4854
	end -- 4854
	if self.hasBottle then -- 4854
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4859
		local rawAimHeld = self:bottleAimHeld(input) -- 4860
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4861
		if input.bottleCanceled then -- 4861
			self:cancelBottleAim(input) -- 4863
		elseif self.bottleAimCancelLatch then -- 4863
			self.bottleAimCancelLatch = rawAimHeld -- 4865
		elseif rawAimHeld then -- 4865
			self.aimHold = self.aimHold + dt -- 4867
			if self.aimHold > 1.2 then -- 4867
				self.aimHold = 1.2 -- 4869
			end -- 4869
			local cached = self:bottleEnd() -- 4872
			self.bottleAimX = cached.x -- 4873
			self.bottleAimY = cached.y -- 4874
			self.bottleAimDepth = cached.depth -- 4875
			self.bottleAimHitBasin = cached.hitBasin -- 4876
		else -- 4876
			if rawAimReleased then -- 4876
				if self.aimHold < 0.12 then -- 4876
					self:flashSet( -- 4880
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4880
						0.9 -- 4880
					) -- 4880
				else -- 4880
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4882
					self:throwBottle(____end) -- 4885
				end -- 4885
			end -- 4885
			self:cancelBottleAim() -- 4888
		end -- 4888
	else -- 4888
		self.aimHold = 0 -- 4891
		self.bottleAimX = -1 -- 4892
		self.bottleAimCancelLatch = false -- 4893
	end -- 4893
	local fly = self.bottleFly -- 4898
	if fly ~= nil then -- 4898
		fly.t = fly.t + dt -- 4900
		fly.x = fly.x0 + fly.vx * fly.t -- 4901
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4902
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4903
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4903
			self:landBottle(fly) -- 4905
		end -- 4905
	end -- 4905
	if self.bottleLandT > 0 then -- 4905
		self.bottleLandT = self.bottleLandT - dt -- 4909
	end -- 4909
	if scav ~= nil then -- 4909
		self:stepScav(dt, scav) -- 4913
	end -- 4913
	local line = self.room.passLine -- 4916
	if line ~= nil and not self.passed and p.x >= line then -- 4916
		self.passed = true -- 4918
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4919
	end -- 4919
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4922
	if underTable then -- 4922
		self.footHintT = self.footHintT - 1 -- 4924
		if self.footHintT <= 0 then -- 4924
			self.footHintT = 90 -- 4926
			local scavX = self.scavX -- 4927
			local near = math.abs(scavX - p.x) < 120 -- 4928
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4929
			local heard = self.scavState == "chase" or near and not walkingAway -- 4930
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4931
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4932
		end -- 4932
	else -- 4932
		self.footHintT = 0 -- 4935
	end -- 4935
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4935
		self.ditchHinted = true -- 4939
		self:flashSet("暗渠口 · 蹲下钻过去", 1.4) -- 4940
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4941
	end -- 4941
	local inCulvert = p.x >= self.ox + 560 and p.x <= self.ox + 640 -- 4944
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4944
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4946
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4947
	end -- 4947
end -- 4844
function Play.prototype.bottleEnd(self) -- 4952
	if self.bottleMapper ~= nil then -- 4952
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 4954
		hit.x = math.max( -- 4955
			self.room.minX + 12, -- 4955
			math.min(self.room.maxX - 12, hit.x) -- 4955
		) -- 4955
		return hit -- 4956
	end -- 4956
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4958
	local clampedX = math.max( -- 4961
		self.room.minX + 12, -- 4961
		math.min(self.room.maxX - 12, aim.x) -- 4961
	) -- 4961
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4962
	return {x = clampedX, y = g, depth = 0} -- 4963
end -- 4952
function Play.prototype.throwBottle(self, ____end) -- 4967
	local tx = ____end.x -- 4968
	local ty = ____end.y -- 4969
	local p = self.player -- 4970
	local dir = tx >= p.x and 1 or -1 -- 4972
	p.facing = dir -- 4973
	local x0 = p.x + dir * 10 -- 4974
	local y0 = p.y + p.h * 0.7 -- 4975
	self.bottleTargetX = tx -- 4976
	self.bottleTargetY = ty -- 4977
	self.bottleSurfaceY = ty -- 4978
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 4979
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 4980
	self.bottleFly = { -- 4981
		x = x0, -- 4981
		y = y0, -- 4981
		x0 = x0, -- 4981
		y0 = y0, -- 4981
		vx = vx, -- 4981
		vy = vy, -- 4981
		t = 0, -- 4981
		startDepth = p.depth, -- 4981
		target = ____end -- 4981
	} -- 4981
	self.hasBottle = false -- 4982
	self:flashSet("投出", 0.4) -- 4983
	self:emit( -- 4984
		"bottleThrown", -- 4984
		{ -- 4984
			fromX = x0, -- 4985
			fromY = y0, -- 4986
			targetX = tx, -- 4987
			targetY = ty, -- 4988
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 4989
		} -- 4989
	) -- 4989
end -- 4967
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 4994
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 4994
		return "soft" -- 4996
	end -- 4996
	local ____hitBasin_139 = hitBasin -- 4998
	if ____hitBasin_139 == nil then -- 4998
		____hitBasin_139 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 4998
	end -- 4998
	if ____hitBasin_139 then -- 4998
		return "iron" -- 4999
	end -- 4999
	return "brick" -- 5001
end -- 4994
function Play.prototype.landBottle(self, fly) -- 5005
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5006
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5007
	local s = self.room.scavenger -- 5008
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5009
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5010
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5011
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5012
	self.bottleFly = nil -- 5013
	self.bottleTargetX = -1 -- 5014
	self.bottleTargetY = 0 -- 5015
	self.bottleSurfaceY = -1 -- 5016
	self.bottleLandX = x -- 5017
	self.bottleLandY = y -- 5018
	self.bottleLandDepth = fly.target.depth -- 5019
	self.bottleLandSurface = surface -- 5020
	self.bottleLandT = 0.9 -- 5021
	self:emit("bottleLanded", { -- 5022
		x = x, -- 5023
		y = y, -- 5024
		surface = surface, -- 5025
		heard = heard, -- 5026
		resonance = surface == "iron", -- 5027
		stallTicks = heard and stallTicks or 0, -- 5028
		scavState = self.scavState -- 5029
	}) -- 5029
	self:hearBottle(x, surface) -- 5031
end -- 5005
function Play.prototype.hearBottle(self, x, surface) -- 5035
	if surface == nil then -- 5035
		surface = "brick" -- 5035
	end -- 5035
	local s = self.room.scavenger -- 5036
	if s == nil then -- 5036
		return -- 5038
	end -- 5038
	if surface == "soft" then -- 5038
		self:flashSet("落在软土 · 没出声", 0.8) -- 5041
		return -- 5042
	end -- 5042
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5044
	if math.abs(x - self.scavX) > effRange then -- 5044
		self:flashSet("落地 · 他没听见", 0.6) -- 5046
		return -- 5047
	end -- 5047
	self.scavState = "turn" -- 5049
	self.scavT = s.hearTicks -- 5050
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5051
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5052
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5053
end -- 5035
function Play.prototype.stepScav(self, dt, s) -- 5057
	if self.scavState == "chase" then -- 5057
		return -- 5060
	end -- 5060
	if self.scavState == "turn" then -- 5060
		self.scavT = self.scavT - 1 -- 5063
		if self.scavT <= 0 then -- 5063
			self.scavState = "walk" -- 5065
		end -- 5065
		return -- 5067
	end -- 5067
	if self.scavState == "walk" then -- 5067
		local d = self.scavTargetX - self.scavX -- 5070
		if math.abs(d) < 4 then -- 5070
			self.scavState = "stall" -- 5072
			self.scavT = s.stallTicks + self.scavStallBonus -- 5073
			self.scavStallBonus = 0 -- 5074
			return -- 5075
		end -- 5075
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5077
		return -- 5078
	end -- 5078
	if self.scavState == "stall" then -- 5078
		self.scavT = self.scavT - 1 -- 5081
		if self.scavT <= 0 then -- 5081
			self.scavState = "back" -- 5083
		end -- 5083
		return -- 5085
	end -- 5085
	if self.scavState == "back" then -- 5085
		local home = math.max( -- 5088
			s.x0, -- 5088
			math.min(s.x1, self.scavX) -- 5088
		) -- 5088
		if math.abs(home - self.scavX) < 2 then -- 5088
			self.scavState = "patrol" -- 5090
			return -- 5091
		end -- 5091
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5093
		return -- 5094
	end -- 5094
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5096
	if self.scavX >= s.x1 then -- 5096
		self.scavX = s.x1 -- 5098
		self.scavDir = -1 -- 5099
	elseif self.scavX <= s.x0 then -- 5099
		self.scavX = s.x0 -- 5101
		self.scavDir = 1 -- 5102
	end -- 5102
end -- 5057
function Play.prototype.stepCart(self, dt, input) -- 5110
	local p = self.player -- 5111
	local c = self.room.cart -- 5112
	if self.gripping then -- 5112
		if not input.interact.held then -- 5112
			self.gripping = false -- 5116
			self:flashSet("松开车把", 0.4) -- 5117
			return -- 5118
		end -- 5118
	else -- 5118
		if not input.interact.pressed then -- 5118
			return -- 5122
		end -- 5122
		if not self:cartHandleInReach(p) then -- 5122
			return -- 5125
		end -- 5125
		local track = c.depth or 0 -- 5127
		if self:limitDepth(p, track) ~= track then -- 5127
			return -- 5129
		end -- 5129
		p.depth = track -- 5131
		p.depthSpeed = 0 -- 5132
		self.gripping = true -- 5133
		self:flashSet("握住车把", 0.4) -- 5134
		return -- 5135
	end -- 5135
	if self.cartDocked then -- 5135
		return -- 5139
	end -- 5139
	local dir = input.moveX -- 5141
	if dir == 0 then -- 5141
		return -- 5143
	end -- 5143
	local lo = math.min(c.startX, c.endX) -- 5145
	local hi = math.max(c.startX, c.endX) -- 5146
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5147
	if next < lo then -- 5147
		next = lo -- 5149
	end -- 5149
	if next > hi then -- 5149
		next = hi -- 5152
	end -- 5152
	local delta = next - self.cartAxle -- 5154
	if delta == 0 then -- 5154
		return -- 5156
	end -- 5156
	self.cartAxle = next -- 5158
	p.x = p.x + delta -- 5159
	p.facing = dir > 0 and 1 or -1 -- 5160
	self:slideX(p, 0) -- 5161
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5161
		self.gripping = false -- 5163
		self:flashSet("跟不上了，脱手", 0.6) -- 5164
		return -- 5165
	end -- 5165
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5165
		self.cartDocked = true -- 5168
		self.gripping = false -- 5169
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5170
		self:flashSet("车轮落窝", 1.2) -- 5171
		if self.room.key == "outside" then -- 5171
			self:finishOutsideCart() -- 5173
		end -- 5173
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5173
		self:flashSet("车轮回到起点", 0.5) -- 5176
	end -- 5176
end -- 5110
function Play.prototype.requestRoom(self, key, reason) -- 5184
	if self.wantRoom ~= "" then -- 5184
		return -- 5188
	end -- 5188
	self.wantRoom = key -- 5190
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5191
end -- 5184
function Play.prototype.checkCarryGate(self) -- 5198
	if self.room.key == "checkpoint" then -- 5198
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5198
			self.carryCartAxle = self.cartAxle -- 5201
			self.carryCartDocked = self.cartDocked -- 5202
			self:requestRoom("gate", "检查站出口") -- 5203
			self:flashSet("出检查站 · 城门", 1.2) -- 5204
		end -- 5204
		return -- 5206
	end -- 5206
	if self.room.key == "outside" then -- 5206
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5206
			self.carryCartAxle = self.cartAxle -- 5212
			self.carryCartDocked = self.cartDocked -- 5213
			self:requestRoom("village", "墙根走完") -- 5214
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5215
		end -- 5215
	end -- 5215
end -- 5198
function Play.prototype.aimAt(self, wx, wy) -- 5222
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5223
	self.aimX = s.x -- 5224
	self.aimY = s.y -- 5225
end -- 5222
function Play.prototype.shoot(self, a) -- 5228
	if self.isCampaign and self.reloadT > 0 then -- 5228
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5230
		return -- 5231
	end -- 5231
	local ox = a.x + a.facing * 8 -- 5233
	local muzzleY = a.y + a.h * 0.72 -- 5234
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5235
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5237
	local dx = aim.x - ox -- 5240
	local dy = aim.y - oy -- 5241
	local len = math.sqrt(dx * dx + dy * dy) -- 5242
	if len < 0.001 then -- 5242
		dx = a.facing -- 5244
		dy = 0 -- 5245
	else -- 5245
		dx = dx / len -- 5247
		dy = dy / len -- 5248
	end -- 5248
	if dx ~= 0 then -- 5248
		a.facing = dx > 0 and 1 or -1 -- 5251
	end -- 5251
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5254
	local hitEnemy = self:raycastEnemies(ray) -- 5255
	local tEnemy = hitEnemy.t -- 5256
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5257
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5258
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5259
	local tWall = solid.t -- 5260
	local rawEffect = self:consumeReloadEffect() -- 5262
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5263
	local reloadEffect = rawEffect -- 5264
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5266
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5267
	self.trace = { -- 5269
		x0 = ox, -- 5269
		y0 = oy, -- 5269
		x1 = ox + dx * t, -- 5269
		y1 = oy + dy * t, -- 5269
		hit = hit -- 5269
	} -- 5269
	self.traceT = 0.12 -- 5270
	self:applyFireDanger(ox) -- 5271
	local killed = false -- 5272
	if hit then -- 5272
		local i = hitEnemy.index -- 5274
		local e = self.enemies[i + 1] -- 5275
		local impactY = oy + dy * tEnemy -- 5276
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5277
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5278
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5278
			local pushRank = self:talentRank("push_force") -- 5280
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5281
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5282
			e.hitT = 0.3 -- 5283
			if reloadEffect == "push" then -- 5283
				local kb = 46 + 24 * pushRank -- 5285
				e.x = math.max( -- 5286
					self.room.minX + 20, -- 5286
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5286
				) -- 5286
				if pushRank > 0 then -- 5286
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5288
				end -- 5288
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5290
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5291
			else -- 5291
				self:flashSet( -- 5293
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5293
					0.8 -- 5293
				) -- 5293
			end -- 5293
			self:emit("shotResolved", { -- 5295
				hit = true, -- 5296
				enemyIndex = i, -- 5296
				enemyX = e.x, -- 5296
				aimX = aim.x, -- 5296
				aimY = aim.y, -- 5296
				impactX = ox + dx * t, -- 5297
				impactY = oy + dy * t, -- 5297
				shield = true -- 5297
			}) -- 5297
			self:beginReload() -- 5299
			return -- 5300
		end -- 5300
		e.alive = false -- 5302
		e.hitT = 0.4 -- 5303
		killed = true -- 5304
		self:flashSet("命中", 0.6) -- 5305
		self:dropFor(e) -- 5306
		local lpRank = self:talentRank("lantern_pierce") -- 5307
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5307
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5309
			self:blindNearby(e, blindRadius, i) -- 5310
		end -- 5310
		if reloadEffect == "push" then -- 5310
			local pushRank = self:talentRank("push_force") -- 5313
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5314
			if pushRank > 0 then -- 5314
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5316
			end -- 5316
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5318
		elseif reloadEffect == "echo" then -- 5318
			local echoRank = self:talentRank("echo_wide") -- 5320
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5321
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5322
		elseif reloadEffect == "light" then -- 5322
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5324
		end -- 5324
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5324
		self:damageProp(solid.box, 1) -- 5327
	else -- 5327
		self:flashSet("打空", 0.35) -- 5329
	end -- 5329
	if self.isCampaign then -- 5329
		self:beginReload() -- 5332
	end -- 5332
	self:emit("shotResolved", { -- 5334
		hit = hit, -- 5335
		enemyIndex = hit and hitEnemy.index or -1, -- 5336
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5337
		aimX = aim.x, -- 5338
		aimY = aim.y, -- 5339
		impactX = ox + dx * t, -- 5340
		impactY = oy + dy * t -- 5341
	}) -- 5341
end -- 5228
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5346
	local i = 0 -- 5347
	do -- 5347
		i = 0 -- 5348
		while i < #self.enemies do -- 5348
			do -- 5348
				if i == skipIndex then -- 5348
					goto __continue891 -- 5350
				end -- 5350
				local e = self.enemies[i + 1] -- 5352
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5352
					goto __continue891 -- 5354
				end -- 5354
				e.warnT = 0 -- 5356
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5357
				local pushDir = e.x >= center.x and 1 or -1 -- 5358
				e.x = math.max( -- 5359
					self.room.minX + 20, -- 5359
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5359
				) -- 5359
			end -- 5359
			::__continue891:: -- 5359
			i = i + 1 -- 5348
		end -- 5348
	end -- 5348
end -- 5346
function Play.prototype.applyFireDanger(self, shotX) -- 5364
	local ____temp_145 = self.isCampaign and self.run.joined -- 5365
	if ____temp_145 then -- 5365
		local ____opt_140 = self.room.campaign -- 5365
		local ____temp_144 = (____opt_140 and ____opt_140.chapter) == "S" -- 5366
		if not ____temp_144 then -- 5366
			local ____opt_142 = self.room.campaign -- 5366
			____temp_144 = (____opt_142 and ____opt_142.chapter) == "C" -- 5366
		end -- 5366
		____temp_145 = ____temp_144 -- 5365
	end -- 5365
	local isStorySc = ____temp_145 -- 5365
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5365
		return -- 5368
	end -- 5368
	local dangerX = shotX -- 5370
	local best = -1 -- 5371
	local bestD = 1000000000 -- 5372
	local i = 0 -- 5373
	do -- 5373
		i = 0 -- 5374
		while i < #self.enemies do -- 5374
			do -- 5374
				local e = self.enemies[i + 1] -- 5375
				if not e.alive then -- 5375
					goto __continue897 -- 5377
				end -- 5377
				local d = math.abs(e.x - self.partner.x) -- 5379
				if d < bestD then -- 5379
					bestD = d -- 5381
					best = i -- 5382
				end -- 5382
			end -- 5382
			::__continue897:: -- 5382
			i = i + 1 -- 5374
		end -- 5374
	end -- 5374
	if best >= 0 then -- 5374
		dangerX = self.enemies[best + 1].x -- 5386
	end -- 5386
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5386
		return -- 5390
	end -- 5390
	local exposed = self:childExposed(dangerX) -- 5392
	local before = self.escort.fear -- 5393
	local dangerId = self.nextDangerId -- 5394
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5395
	self.nextDangerId = self.nextDangerId + 1 -- 5396
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5397
	if after > before then -- 5397
		self:flashSet( -- 5399
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5399
			1 -- 5399
		) -- 5399
	elseif not exposed then -- 5399
		self:flashSet("枪声没够到她", 0.5) -- 5401
	end -- 5401
end -- 5364
function Play.prototype.childExposed(self, dangerX) -- 5406
	local c = self.partner -- 5407
	if not c.alive then -- 5407
		return false -- 5409
	end -- 5409
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5409
		self.boxes, -- 5412
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5412
	) then -- 5412
		return false -- 5413
	end -- 5413
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5413
		return false -- 5416
	end -- 5416
	local toDanger = dangerX - c.x -- 5418
	local toPlayer = self.player.x - c.x -- 5419
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5419
		return false -- 5422
	end -- 5422
	return true -- 5424
end -- 5406
function Play.prototype.raycastEnemies(self, ray) -- 5428
	local best = -1 -- 5429
	local bestI = -1 -- 5430
	do -- 5430
		local i = 0 -- 5431
		while i < #self.enemies do -- 5431
			do -- 5431
				local e = self.enemies[i + 1] -- 5432
				if not e.alive then -- 5432
					goto __continue912 -- 5434
				end -- 5434
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5436
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5437
				if t >= 0 and (best < 0 or t < best) then -- 5437
					best = t -- 5439
					bestI = i -- 5440
				end -- 5440
			end -- 5440
			::__continue912:: -- 5440
			i = i + 1 -- 5431
		end -- 5431
	end -- 5431
	return {t = best, index = bestI} -- 5443
end -- 5428
function Play.prototype.raycastWorld(self, ray) -- 5446
	return self:raycastSolid(ray).t -- 5447
end -- 5446
function Play.prototype.raycastSolid(self, ray) -- 5451
	local best = -1 -- 5452
	local bestBox = nil -- 5453
	for ____, box in ipairs(self.boxes) do -- 5454
		do -- 5454
			if box.broken == true or box.hidden == true then -- 5454
				goto __continue917 -- 5456
			end -- 5456
			local t = hitBox(ray, box) -- 5461
			if t > 2 and (best < 0 or t < best) then -- 5461
				best = t -- 5464
				bestBox = box -- 5465
			end -- 5465
		end -- 5465
		::__continue917:: -- 5465
	end -- 5465
	if ray.dy < 0 then -- 5465
		local t = -ray.y / ray.dy -- 5469
		if t >= 0 and (best < 0 or t < best) then -- 5469
			best = t -- 5471
			bestBox = nil -- 5472
		end -- 5472
	end -- 5472
	return {t = best, box = bestBox} -- 5475
end -- 5451
function Play.prototype.dropFor(self, e) -- 5479
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5479
		return -- 5481
	end -- 5481
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5481
		return -- 5484
	end -- 5484
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5486
	local ____self_pickups_146 = self.pickups -- 5486
	____self_pickups_146[#____self_pickups_146 + 1] = { -- 5487
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5488
		kind = e.drop, -- 5488
		x = e.x, -- 5488
		y = e.y, -- 5488
		depth = e.depth, -- 5489
		label = label .. " ×1" -- 5489
	} -- 5489
	self:log("掉落 " .. label) -- 5491
end -- 5479
function Play.prototype.damageProp(self, b, amount) -- 5495
	if b.breakable == nil or b.broken == true then -- 5495
		return -- 5497
	end -- 5497
	local ____b_breakable_147, ____hp_148 = b.breakable, "hp" -- 5497
	____b_breakable_147[____hp_148] = ____b_breakable_147[____hp_148] - amount -- 5499
	if b.breakable.hp > 0 then -- 5499
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5501
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5502
		return -- 5503
	end -- 5503
	b.broken = true -- 5505
	for ____, other in ipairs(self.boxes) do -- 5506
		if other.id ~= nil and other.id == b.id then -- 5506
			other.broken = true -- 5508
		end -- 5508
	end -- 5508
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5511
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5512
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5513
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5514
end -- 5495
function Play.prototype.slideDepth(self, a, distance) -- 5518
	a.depth = self:limitDepth(a, a.depth + distance) -- 5519
end -- 5518
function Play.prototype.limitDepth(self, a, target) -- 5522
	local road = self.room.depth -- 5523
	if road == nil or target == a.depth then -- 5523
		return a.depth -- 5525
	end -- 5525
	local next = math.max( -- 5527
		road.min, -- 5527
		math.min(road.max, target) -- 5527
	) -- 5527
	local half = a.w / 2 -- 5528
	for ____, b in ipairs(self.boxes) do -- 5529
		do -- 5529
			local footprint = b.depth -- 5530
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5530
				goto __continue935 -- 5535
			end -- 5535
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5537
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5538
			if a.depth <= front and next > front then -- 5538
				next = front -- 5540
			elseif a.depth >= back and next < back then -- 5540
				next = back -- 5542
			end -- 5542
		end -- 5542
		::__continue935:: -- 5542
	end -- 5542
	return next -- 5545
end -- 5522
function Play.prototype.cartLatchBounds(self) -- 5549
	if self.room.key ~= "outside" or self.cartDocked then -- 5549
		return nil -- 5550
	end -- 5550
	local arch = self.room.arch -- 5551
	local halfWidth = self.room.cart.bodyW / 2 -- 5552
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5553
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5554
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5555
end -- 5549
function Play.prototype.slideX(self, a, dx) -- 5559
	local nx = a.x + dx -- 5560
	local half = a.w / 2 -- 5561
	local room = self.room -- 5562
	nx = math.max( -- 5563
		room.minX + half, -- 5563
		math.min(room.maxX - half, nx) -- 5563
	) -- 5563
	local i = 0 -- 5564
	do -- 5564
		i = 0 -- 5565
		while i < #self.boxes do -- 5565
			do -- 5565
				local b = self.boxes[i + 1] -- 5566
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5566
					goto __continue944 -- 5568
				end -- 5568
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5568
					goto __continue944 -- 5571
				end -- 5571
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5571
					goto __continue944 -- 5574
				end -- 5574
				if nx + half > b.x0 and nx - half < b.x1 then -- 5574
					if a.x <= b.x0 then -- 5574
						nx = b.x0 - half -- 5578
					elseif a.x >= b.x1 then -- 5578
						nx = b.x1 + half -- 5580
					else -- 5580
						nx = a.x -- 5582
					end -- 5582
				end -- 5582
			end -- 5582
			::__continue944:: -- 5582
			i = i + 1 -- 5565
		end -- 5565
	end -- 5565
	local latch = self:cartLatchBounds() -- 5586
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5586
		if a.x <= latch.x then -- 5586
			nx = latch.x - half -- 5590
		elseif a.x >= latch.x + latch.width then -- 5590
			nx = latch.x + latch.width + half -- 5592
		else -- 5592
			nx = a.x -- 5594
		end -- 5594
	end -- 5594
	local arch = room.arch -- 5601
	if arch.h > 0 and a.y < arch.y + arch.h - 0.001 and a.y + a.h > arch.y + arch.h + 0.001 then -- 5601
		local insideNow = a.x > arch.x0 and a.x < arch.x1 -- 5603
		if not insideNow and nx + half > arch.x0 and nx - half < arch.x1 then -- 5603
			if a.x <= arch.x0 then -- 5603
				nx = arch.x0 - half -- 5606
			elseif a.x >= arch.x1 then -- 5606
				nx = arch.x1 + half -- 5608
			end -- 5608
		end -- 5608
	end -- 5608
	a.x = nx -- 5612
end -- 5559
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5616
	local gMul = 1 -- 5617
	if usePlayerFeel == true then -- 5617
		if self.jumpCutActive and a.vy > 80 then -- 5617
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5621
		end -- 5621
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5621
			gMul = 0.8 -- 5624
		elseif not a.onGround and a.vy < -55 then -- 5624
			gMul = 1.24 -- 5626
		end -- 5626
	end -- 5626
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5629
	if a.vy < -900 then -- 5629
		a.vy = -900 -- 5631
	end -- 5631
	local ny = a.y + a.vy * dt -- 5633
	local half = a.w / 2 -- 5634
	if a.vy <= 0 then -- 5634
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5637
		local ground = self:groundAt(a.x, a.y + 0.5 + reach, half, a.depth) -- 5638
		if ny <= ground then -- 5638
			ny = ground -- 5640
			a.vy = 0 -- 5641
			a.onGround = true -- 5642
		else -- 5642
			a.onGround = false -- 5644
		end -- 5644
	else -- 5644
		a.onGround = false -- 5647
		local i = 0 -- 5648
		do -- 5648
			i = 0 -- 5649
			while i < #self.boxes do -- 5649
				do -- 5649
					local b = self.boxes[i + 1] -- 5650
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5650
						goto __continue971 -- 5652
					end -- 5652
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5652
						goto __continue971 -- 5655
					end -- 5655
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5655
						goto __continue971 -- 5658
					end -- 5658
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5658
						ny = b.y0 - a.h -- 5661
						a.vy = 0 -- 5662
					end -- 5662
				end -- 5662
				::__continue971:: -- 5662
				i = i + 1 -- 5649
			end -- 5649
		end -- 5649
	end -- 5649
	a.y = ny -- 5666
end -- 5616
function Play.prototype.groundAt(self, x, ceiling, half, depth) -- 5670
	if depth == nil then -- 5670
		depth = 0 -- 5670
	end -- 5670
	local g = -9999 -- 5671
	local i = 0 -- 5672
	do -- 5672
		i = 0 -- 5673
		while i < #self.floors do -- 5673
			local f = self.floors[i + 1] -- 5674
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5674
				g = f.y1 -- 5676
			end -- 5676
			i = i + 1 -- 5673
		end -- 5673
	end -- 5673
	do -- 5673
		i = 0 -- 5679
		while i < #self.boxes do -- 5679
			do -- 5679
				local b = self.boxes[i + 1] -- 5680
				if b.broken == true or b.hidden == true or b.soft == true then -- 5680
					goto __continue981 -- 5682
				end -- 5682
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= ceiling and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5682
					g = b.y1 -- 5686
				end -- 5686
			end -- 5686
			::__continue981:: -- 5686
			i = i + 1 -- 5679
		end -- 5679
	end -- 5679
	return g -- 5689
end -- 5670
function Play.prototype.updateCamera(self, dt) -- 5692
	local p = self.player -- 5693
	local tx = p.x + p.facing * 30 -- 5694
	local ty = p.y + CAM_LOOK_UP -- 5695
	local k = math.min(1, CAM_FOLLOW * dt) -- 5696
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5697
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5698
end -- 5692
function Play.prototype.clampCamera(self, w, h) -- 5702
	local room = self.room -- 5703
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5704
	local spanX = room.maxX - room.minX -- 5705
	if spanX <= halfW * 2 then -- 5705
		self.cam.x = (room.minX + room.maxX) / 2 -- 5707
	else -- 5707
		self.cam.x = math.max( -- 5709
			room.minX + halfW, -- 5709
			math.min(room.maxX - halfW, self.cam.x) -- 5709
		) -- 5709
	end -- 5709
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5712
	local spanY = room.height -- 5713
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5714
	if spanY <= halfH * 2 then -- 5714
		self.cam.y = camY -- 5716
	else -- 5716
		self.cam.y = math.max( -- 5718
			camY, -- 5718
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5718
		) -- 5718
	end -- 5718
end -- 5702
function Play.prototype.flashSet(self, text, t) -- 5722
	self.flash = text -- 5723
	self.flashT = t -- 5724
end -- 5722
function Play.prototype.statusText(self) -- 5728
	local p = self.player -- 5729
	local parts = {} -- 5730
	local who = self.childMode and "小满" or "周戍" -- 5731
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5732
	if self.room.key == "prologue" then -- 5732
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5735
		if self.phase == "prologue-wake" then -- 5735
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5737
		elseif self.phase == "prologue-shadow" then -- 5737
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5739
		elseif self.phase == "prologue-escape" then -- 5739
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5741
		elseif self.phase == "prologue-hide" then -- 5741
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5743
		elseif self.phase == "prologue-wait" then -- 5743
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5745
		elseif self.phase == "prologue-give" then -- 5745
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5747
		else -- 5747
			parts[#parts + 1] = "跟随" -- 5749
		end -- 5749
		if self.paused then -- 5749
			parts[#parts + 1] = "已暂停" -- 5752
		end -- 5752
		return table.concat(parts, " · ") -- 5754
	end -- 5754
	if self.room.key == "street" then -- 5754
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5757
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5758
		if self.paused then -- 5758
			parts[#parts + 1] = "已暂停" -- 5760
		end -- 5760
		return table.concat(parts, " · ") -- 5762
	end -- 5762
	if self.room.key == "gate" then -- 5762
		local ____temp_149 -- 5765
		if self.room.story == nil then -- 5765
			____temp_149 = nil -- 5765
		else -- 5765
			____temp_149 = self.room.story.gate -- 5765
		end -- 5765
		local g = ____temp_149 -- 5765
		if g ~= nil then -- 5765
			parts[#parts + 1] = self:gateLabel() -- 5767
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5768
				0, -- 5769
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5769
			))) .. " 秒" -- 5769
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5770
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5771
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5772
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5773
			if self.gateFailCount > 0 then -- 5773
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5775
			end -- 5775
			if self.flash ~= "" then -- 5775
				parts[#parts + 1] = self.flash -- 5778
			end -- 5778
		end -- 5778
		if self.paused then -- 5778
			parts[#parts + 1] = "已暂停" -- 5782
		end -- 5782
		return table.concat(parts, " · ") -- 5784
	end -- 5784
	if self.room.key == "forest" then -- 5784
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5787
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5788
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5789
		if self.caughtT > 0 then -- 5789
			parts[#parts + 1] = "复位中" -- 5791
		end -- 5791
		if self.paused then -- 5791
			parts[#parts + 1] = "已暂停" -- 5794
		end -- 5794
		return table.concat(parts, " · ") -- 5796
	end -- 5796
	if self.room.key == "tower" then -- 5796
		if self.phase == "tower-wait" then -- 5796
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5800
		elseif self.phase == "tower-knock" then -- 5800
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5802
		elseif self.phase == "tower-enter" then -- 5802
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5804
		elseif self.phase == "tower-desk" then -- 5804
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5806
		elseif self.phase == "tower-given" then -- 5806
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5808
		else -- 5808
			parts[#parts + 1] = "片尾" -- 5810
		end -- 5810
		if self.paused then -- 5810
			parts[#parts + 1] = "已暂停" -- 5813
		end -- 5813
		return table.concat(parts, " · ") -- 5815
	end -- 5815
	if self.room.key == "village" then -- 5815
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5818
		if self.hasBottle then -- 5818
			parts[#parts + 1] = "有瓶" -- 5820
		elseif self.bottleFly ~= nil then -- 5820
			parts[#parts + 1] = "瓶在飞" -- 5822
		else -- 5822
			parts[#parts + 1] = "空手" -- 5824
		end -- 5824
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5826
		if self.scavChase then -- 5826
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5828
		end -- 5828
		if self.passed then -- 5828
			parts[#parts + 1] = "已过通行线" -- 5831
		end -- 5831
		if self.paused then -- 5831
			parts[#parts + 1] = "已暂停" -- 5834
		end -- 5834
		return table.concat(parts, " · ") -- 5836
	end -- 5836
	local isChild = self.childMode -- 5839
	if isChild then -- 5839
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5841
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5842
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5843
	else -- 5843
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5845
		if p.rollT > 0 then -- 5845
			parts[#parts + 1] = "翻滚中" -- 5847
		end -- 5847
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5849
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5850
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5851
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5852
	end -- 5852
	if self.checkpoint >= 0 then -- 5852
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5855
	end -- 5855
	if self.paused then -- 5855
		parts[#parts + 1] = "已暂停" -- 5858
	end -- 5858
	return table.concat(parts, " · ") -- 5860
end -- 5728
function Play.prototype.aliveEnemies(self) -- 5864
	local n = 0 -- 5865
	local i = 0 -- 5866
	do -- 5866
		i = 0 -- 5867
		while i < #self.enemies do -- 5867
			if self.enemies[i + 1].alive then -- 5867
				n = n + 1 -- 5869
			end -- 5869
			i = i + 1 -- 5867
		end -- 5867
	end -- 5867
	return n -- 5872
end -- 5864
function Play.prototype.threatened(self) -- 5877
	do -- 5877
		local i = 0 -- 5878
		while i < #self.enemies do -- 5878
			local e = self.enemies[i + 1] -- 5879
			if e.alive and e.warnT > 0 then -- 5879
				return true -- 5881
			end -- 5881
			i = i + 1 -- 5878
		end -- 5878
	end -- 5878
	return false -- 5884
end -- 5877
function Play.prototype.gateSecondsLeft(self) -- 5887
	local ____temp_150 -- 5888
	if self.room.story == nil then -- 5888
		____temp_150 = nil -- 5888
	else -- 5888
		____temp_150 = self.room.story.gate -- 5888
	end -- 5888
	local g = ____temp_150 -- 5888
	if g == nil then -- 5888
		return 0 -- 5890
	end -- 5890
	return math.max( -- 5892
		0, -- 5892
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5892
	) -- 5892
end -- 5887
function Play.prototype.gateLabel(self) -- 5895
	if self.phase == "gate-idle" then -- 5895
		return "待就位" -- 5897
	end -- 5897
	if self.phase == "gate-hold" then -- 5897
		return "守点中" -- 5900
	end -- 5900
	if self.phase == "gate-send" then -- 5900
		return "送别" -- 5903
	end -- 5903
	if self.phase == "gate-farewell" then -- 5903
		return "嘱咐 " .. tostring(self.phaseTick) -- 5906
	end -- 5906
	if self.phase == "gate-count" then -- 5906
		return "数数 " .. tostring(self.countTick) -- 5909
	end -- 5909
	return "她走" -- 5911
end -- 5895
function Play.prototype.dogLabel(self) -- 5915
	if self.dogState == "ear" then -- 5915
		return "转耳" -- 5917
	end -- 5917
	if self.dogState == "chase" then -- 5917
		return "追" -- 5920
	end -- 5920
	if self.dogState == "sniff" then -- 5920
		return "停" -- 5923
	end -- 5923
	if self.dogState == "back" then -- 5923
		return "回线" -- 5926
	end -- 5926
	return "巡逻" -- 5928
end -- 5915
function Play.prototype.doorXOf(self) -- 5931
	local ____temp_151 -- 5932
	if self.room.story == nil then -- 5932
		____temp_151 = nil -- 5932
	else -- 5932
		____temp_151 = self.room.story.tower -- 5932
	end -- 5932
	local t = ____temp_151 -- 5932
	return t == nil and 0 or t.doorX -- 5933
end -- 5931
function Play.prototype.scavLabel(self) -- 5937
	if self.scavState == "chase" then -- 5937
		return "追" -- 5939
	end -- 5939
	if self.scavState == "turn" then -- 5939
		return "转头" -- 5942
	end -- 5942
	if self.scavState == "walk" then -- 5942
		return "赶来" -- 5945
	end -- 5945
	if self.scavState == "stall" then -- 5945
		return "停住" -- 5948
	end -- 5948
	if self.scavState == "back" then -- 5948
		return "回位" -- 5951
	end -- 5951
	return "巡逻" -- 5953
end -- 5937
function Play.prototype.hintText(self) -- 5957
	if self.paused then -- 5957
		return "Esc 继续 · R 重置" -- 5959
	end -- 5959
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5959
		if self:threatened() then -- 5959
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5965
		end -- 5965
		if self.coverHug then -- 5965
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5968
		end -- 5968
		if self.coverNear then -- 5968
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5971
		end -- 5971
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5973
	end -- 5973
	if self.flash ~= "" then -- 5973
		return self.flash -- 5976
	end -- 5976
	if self.room.key == "prologue" then -- 5976
		if self.phase == "prologue-wake" then -- 5976
			return "父亲在门外唤 · 小满睁眼" -- 5980
		end -- 5980
		if self.phase == "prologue-shadow" then -- 5980
			return "墙上两道人影 · 碗滚到脚边" -- 5983
		end -- 5983
		if self.phase == "prologue-escape" then -- 5983
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 5986
		end -- 5986
		if self.phase == "prologue-hide" then -- 5986
			return "柜门合上 · 屏住呼吸" -- 5989
		end -- 5989
		if self.phase == "prologue-wait" then -- 5989
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 5992
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 5993
		end -- 5993
		if self.phase == "prologue-give" then -- 5993
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 5996
		end -- 5996
		return "她跟着你了 · 两人一起走到门口 680" -- 5998
	end -- 5998
	if self.room.key == "street" then -- 5998
		if self:aliveEnemies() > 0 then -- 5998
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6002
		end -- 6002
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6004
	end -- 6004
	if self.room.key == "gate" then -- 6004
		local ____temp_152 -- 6007
		if self.room.story == nil then -- 6007
			____temp_152 = nil -- 6007
		else -- 6007
			____temp_152 = self.room.story.gate -- 6007
		end -- 6007
		local g = ____temp_152 -- 6007
		if g ~= nil then -- 6007
			if self.phase == "gate-idle" then -- 6007
				if self.gateNeedConfirm then -- 6007
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6011
				end -- 6011
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6013
			end -- 6013
			if self.phase == "gate-hold" then -- 6013
				if self.coveredFlash > 0 then -- 6013
					return "掩体挡下了这一枪 · 别露头" -- 6017
				end -- 6017
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6019
			end -- 6019
			if self.phase == "gate-send" then -- 6019
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6022
			end -- 6022
			if self.phase == "gate-farewell" then -- 6022
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6025
			end -- 6025
			if self.phase == "gate-count" then -- 6025
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6025
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6029
				end -- 6029
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6031
			end -- 6031
			return "她自己走 · 跟着出城门 1120" -- 6033
		end -- 6033
	end -- 6033
	if self.room.key == "forest" then -- 6033
		if self.dogState == "chase" then -- 6033
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6038
		end -- 6038
		if self.dogState == "ear" then -- 6038
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6041
		end -- 6041
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6043
	end -- 6043
	if self.room.key == "tower" then -- 6043
		if self.phase == "tower-wait" then -- 6043
			return "走到门前 445 点一次 E 敲两下" -- 6047
		end -- 6047
		if self.phase == "tower-knock" then -- 6047
			return "敲两下 · 等门开" -- 6050
		end -- 6050
		if self.phase == "tower-given" then -- 6050
			return "递交针套和纸条 · 看登记簿最后一行" -- 6053
		end -- 6053
		return "片尾 · 点 E 再玩一次，回到序章" -- 6055
	end -- 6055
	if self.room.key == "village" then -- 6055
		if self.bottleFly ~= nil then -- 6055
			return "等瓶子落地 · 触地才发声" -- 6059
		end -- 6059
		if self.hasBottle then -- 6059
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6062
		end -- 6062
		if self.passed then -- 6062
			return "已过第一院 · R 重置可再来一遍" -- 6065
		end -- 6065
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6067
	end -- 6067
	if self.room.key == "outside" then -- 6067
		if self.focusCart then -- 6067
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6071
		end -- 6071
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6073
	end -- 6073
	if self.escort.state == "frozen" then -- 6073
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6073
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6077
		end -- 6077
		return "小满吓住了 · 走过去，靠近再点 E" -- 6079
	end -- 6079
	if self.escort.state == "calming" then -- 6079
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6082
	end -- 6082
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6084
end -- 5957
__TS__SetDescriptor( -- 5957
	Play.prototype, -- 5957
	"paused", -- 5957
	{ -- 5957
		get = function(self) -- 5957
			return self.isPaused -- 658
		end, -- 658
		set = function(self, value) -- 658
			self.isPaused = value -- 660
			if value then -- 660
				self.jumpBufT = 0 -- 661
			end -- 661
		end -- 661
	}, -- 661
	true -- 661
) -- 661
return ____exports -- 661