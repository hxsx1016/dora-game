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
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__SetDescriptor = ____lualib.__TS__SetDescriptor -- 1
local ____exports = {} -- 1
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 1
local ____Dora = require("Dora") -- 12
local Rect = ____Dora.Rect -- 12
local ____rooms = require("Script.watch.rooms") -- 13
local ESCORT_VARIANTS = ____rooms.ESCORT_VARIANTS -- 14
local withOrigin = ____rooms.withOrigin -- 15
local CULVERT = ____rooms.CULVERT -- 15
local FOREST_BURROW = ____rooms.FOREST_BURROW -- 15
local SCAVENGER_DEPTH = ____rooms.SCAVENGER_DEPTH -- 15
local DOG_DEPTH = ____rooms.DOG_DEPTH -- 15
local TOWER_DESK = ____rooms.TOWER_DESK -- 15
local OUTSIDE_ARCH_OPEN_DEPTH = ____rooms.OUTSIDE_ARCH_OPEN_DEPTH -- 16
local isChild3DRoom = ____rooms.isChild3DRoom -- 16
local ____run = require("Script.watch.run") -- 18
local ALL_TALENTS = ____run.ALL_TALENTS -- 19
local createRun = ____run.createRun -- 19
local createStoryTalents = ____run.createStoryTalents -- 19
local draftTalentOffers = ____run.draftTalentOffers -- 19
local mmss = ____run.mmss -- 20
local pickEscortVariant = ____run.pickEscortVariant -- 20
local talentNames = ____run.talentNames -- 20
local ____clock = require("Script.watch.clock") -- 23
local STEP = ____clock.STEP -- 23
local ____escort = require("Script.watch.escort") -- 24
local CALM_REACH = ____escort.CALM_REACH -- 24
local Escort = ____escort.Escort -- 24
local FEAR_MAX = ____escort.FEAR_MAX -- 24
local safeAnchorX = ____escort.safeAnchorX -- 24
local ____depth = require("Script.watch.depth") -- 25
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 25
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 25
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 25
local LANE_DEPTH = ____depth.LANE_DEPTH -- 25
local inReachDepth = ____depth.inReachDepth -- 25
local overlapsDepth = ____depth.overlapsDepth -- 25
local ____reload = require("Script.watch.reload") -- 26
local RELOAD_ANSWER_PER_WORLD = ____reload.RELOAD_ANSWER_PER_WORLD -- 27
local RELOAD_ANSWER_TICKS = ____reload.RELOAD_ANSWER_TICKS -- 27
local RELOAD_START = ____reload.RELOAD_START -- 27
local RELOAD_TARGET = ____reload.RELOAD_TARGET -- 27
local reloadAdjacent = ____reload.reloadAdjacent -- 28
local reloadEffectName = ____reload.reloadEffectName -- 28
local reloadEffectOf = ____reload.reloadEffectOf -- 28
local reloadPathValid = ____reload.reloadPathValid -- 28
local ____craft = require("Script.watch.craft") -- 30
local ARTIFACT_WEAPON_ID = ____craft.ARTIFACT_WEAPON_ID -- 31
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 31
local findRecipe = ____craft.findRecipe -- 31
local missingMaterials = ____craft.missingMaterials -- 31
local payMaterials = ____craft.payMaterials -- 31
local weaponEffectOf = ____craft.weaponEffectOf -- 31
local weaponNameOf = ____craft.weaponNameOf -- 31
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 35
local TutorialDirector = ____tutorial_stage.TutorialDirector -- 35
function makeActor(room, index) -- 6593
	local sp = room.spawns -- 6594
	if index < 0 or index >= #sp then -- 6594
		return { -- 6596
			x = 0, -- 6596
			y = 0, -- 6596
			depth = 0, -- 6596
			depthSpeed = 0, -- 6596
			vx = 0, -- 6596
			vy = 0, -- 6596
			w = CHILD_W, -- 6596
			h = CHILD_H, -- 6596
			onGround = true, -- 6596
			facing = 1, -- 6596
			crouch = false, -- 6596
			rollT = 0, -- 6596
			covered = false, -- 6596
			alive = false -- 6596
		} -- 6596
	end -- 6596
	local s = sp[index + 1] -- 6598
	local child = s.h < SOLDIER_H -- 6599
	local ground = room.depth -- 6600
	local depth = ground == nil and 0 or math.max( -- 6601
		ground.min, -- 6601
		math.min(ground.max, s.depth or 0) -- 6601
	) -- 6601
	return { -- 6602
		x = s.x, -- 6603
		y = s.y, -- 6603
		depth = depth, -- 6603
		depthSpeed = 0, -- 6603
		vx = 0, -- 6603
		vy = 0, -- 6603
		w = child and CHILD_W or SOLDIER_W, -- 6604
		h = child and CHILD_H or SOLDIER_H, -- 6605
		onGround = true, -- 6606
		facing = 1, -- 6606
		crouch = false, -- 6606
		rollT = 0, -- 6606
		covered = false, -- 6606
		alive = true -- 6606
	} -- 6606
end -- 6606
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6611
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6612
end -- 6611
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6619
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6620
end -- 6619
function rayInterval(origin, direction, min, max) -- 6627
	if direction == 0 then -- 6627
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6629
	end -- 6629
	local a = (min - origin) / direction -- 6631
	local b = (max - origin) / direction -- 6632
	return { -- 6633
		min = math.min(a, b), -- 6633
		max = math.max(a, b) -- 6633
	} -- 6633
end -- 6633
function hitBox(ray, box) -- 6637
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6638
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6639
	local enter = math.max(0, x.min, y.min) -- 6640
	local leave = math.min(99999, x.max, y.max) -- 6641
	if box.depth ~= nil then -- 6641
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6643
		enter = math.max(enter, depth.min) -- 6644
		leave = math.min(leave, depth.max) -- 6645
	end -- 6645
	return leave >= enter and enter or -1 -- 6647
end -- 6647
____exports.STEP = STEP -- 38
____exports.GRAVITY = 1000 -- 39
____exports.GATE_COUNT_END = 1440 -- 40
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 42
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 44
____exports.TOWER_CONFIRM_TICKS = 480 -- 45
local TOWER_REPLY_TICK = 12 -- 46
local TOWER_NAME_TICK = 60 -- 47
local TOWER_REGISTER_TICKS = 180 -- 48
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 50
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 52
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 56
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 58
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 60
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 62
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 64
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 66
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 68
function ____exports.gateCountAtTick(tick) -- 70
	if tick >= ____exports.GATE_COUNT_END then -- 70
		return 20 -- 71
	end -- 71
	if tick >= 1260 then -- 71
		return 19 -- 72
	end -- 72
	if tick >= 1080 then -- 72
		return 18 -- 73
	end -- 73
	if tick >= 480 then -- 73
		return 11 + math.floor((tick - 480) * 7 / 600) -- 74
	end -- 74
	return 1 + math.floor(math.max(0, tick) / 48) -- 75
end -- 70
____exports.BOTTLE_FLY_TIME = 0.62 -- 85
CHILD_W = 28 -- 160
CHILD_H = 56 -- 161
local CHILD_CROUCH_H = 34 -- 162
local CHILD_SPEED = 160 -- 163
local CHILD_SLOW = 80 -- 164
local CHILD_JUMP = 320 -- 165
SOLDIER_W = 30 -- 168
SOLDIER_H = 88 -- 169
local SOLDIER_SPEED = 264 -- 170
local ROLL_TIME = 0.35 -- 171
local ROLL_SPEED = 280 -- 172
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 174
local LEDGE_RISE = 60 -- 175
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 178
____exports.LOGIC_H = 180 -- 179
____exports.UNITS_PER_PX = 2 -- 180
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 182
local CAM_FOLLOW = 9 -- 183
local CAM_LOOK_UP = 46 -- 184
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 187
--- 握把触发半径。
____exports.CART_REACH = 70 -- 189
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 192
local WARN_TICKS = 36 -- 193
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 195
local CONSUMABLE_CAP = 1 -- 196
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 198
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 200
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 202
local FIRE_COOLDOWN = 150 -- 203
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 205
local ENEMY_RANGE = 760 -- 206
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 208
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 210
local DEPTH_SPEED_RATIO = 0.55 -- 211
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 213
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 214
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 302
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 303
	if zoom < 1 then -- 303
		zoom = 1 -- 305
	end -- 305
	return { -- 307
		zoom = zoom, -- 308
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 309
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 310
	} -- 310
end -- 302
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 333
	if key == "prologue" then -- 333
		return "prologue-wait" -- 337
	end -- 337
	if key == "street" then -- 337
		return "street-run" -- 340
	end -- 340
	if key == "gate" then -- 340
		return "gate-idle" -- 343
	end -- 343
	if key == "gatepath" then -- 343
		return "gatepath-start" -- 346
	end -- 346
	if key == "forest" then -- 346
		return "forest-run" -- 349
	end -- 349
	if key == "tower" then -- 349
		return "tower-wait" -- 352
	end -- 352
	if key == "museum" then -- 352
		return "museum-cabinet" -- 355
	end -- 355
	return "run" -- 357
end -- 333
____exports.Play = __TS__Class() -- 360
local Play = ____exports.Play -- 360
Play.name = "Play" -- 360
function Play.prototype.____constructor(self, room, resume, run) -- 697
	self.enemies = {} -- 365
	self.boxes = {} -- 366
	self.floors = {} -- 367
	self.checkpoint = -1 -- 369
	self.flash = "" -- 371
	self.flashT = 0 -- 372
	self.traceT = 0 -- 375
	self.focusCart = false -- 377
	self.knocks = 0 -- 379
	self.knockT = 0 -- 380
	self.cartAxle = 0 -- 384
	self.cartDocked = false -- 386
	self.gripping = false -- 388
	self.gateOpen = false -- 390
	self.calmConsumed = false -- 392
	self.craftT = 0 -- 394
	self.nextDangerId = 1 -- 396
	self.wantRoom = "" -- 398
	self.carryCartAxle = -1 -- 400
	self.carryCartDocked = false -- 401
	self.checkpointCartAxle = -1 -- 403
	self.hasBottle = false -- 407
	self.bottleLandX = -1 -- 411
	self.bottleLandDepth = 0 -- 412
	self.bottleLandSurface = "brick" -- 413
	self.bottleTargetX = -1 -- 414
	self.bottleTargetY = 0 -- 415
	self.bottleLandT = 0 -- 416
	self.aimHold = 0 -- 418
	self.bottleAimCancelLatch = false -- 420
	self.redCartMemoryT = 0 -- 422
	self.footHintT = 0 -- 424
	self.ditchHinted = false -- 426
	self.forestPath = "" -- 428
	self.waterSeen = false -- 430
	self.scavStallBonus = 0 -- 432
	self.intentGateReunionHold = false -- 434
	self.pendingMuseumIntentTarget = "" -- 436
	self.scavX = 0 -- 438
	self.scavDepth = SCAVENGER_DEPTH -- 439
	self.scavDir = 1 -- 440
	self.scavState = "patrol" -- 441
	self.scavT = 0 -- 442
	self.scavTargetX = 0 -- 443
	self.scavTargetDepth = SCAVENGER_DEPTH -- 444
	self.passed = false -- 446
	self.childMode = false -- 450
	self.phase = "" -- 452
	self.phaseTick = 0 -- 454
	self.gateTick = 0 -- 456
	self.countTick = 0 -- 458
	self.countArmed = false -- 460
	self.countPrevMove = 0 -- 462
	self.caughtT = 0 -- 464
	self.hp = 3 -- 466
	self.maxHp = 3 -- 467
	self.invulnT = 0 -- 473
	self.partnerStuck = 0 -- 475
	self.partnerLaneIdx = 0 -- 477
	self.partnerLaneHold = 0 -- 478
	self.coveredFlash = 0 -- 480
	self.coverHug = false -- 482
	self.coverNear = false -- 484
	self.coverEntity = "" -- 486
	self.coverBlocking = false -- 488
	self.gateNeedConfirm = false -- 490
	self.gateRestartArmed = true -- 492
	self.bottleAimX = -1 -- 494
	self.bottleAimY = 0 -- 495
	self.bottleAimDepth = 0 -- 496
	self.bottleSurfaceY = -1 -- 500
	self.bottleLandY = 0 -- 502
	self.events = {} -- 504
	self.eventSeq = 0 -- 506
	self.dogX = 0 -- 508
	self.dogDepth = DOG_DEPTH -- 509
	self.dogDir = 1 -- 510
	self.dogState = "patrol" -- 511
	self.dogT = 0 -- 512
	self.dogTargetX = 0 -- 513
	self.dogTargetDepth = DOG_DEPTH -- 514
	self.scavSee = 0 -- 516
	self.scavChase = false -- 517
	self.gateSpawned = 0 -- 519
	self.gateFailCount = 0 -- 521
	self.isCampaign = false -- 525
	self.archiveDirty = false -- 533
	self.sessionDirty = false -- 535
	self.restartStory = false -- 537
	self.wellOpen = false -- 539
	self.wellX = 430 -- 541
	self.wellTaken = false -- 543
	self.museumReturn = false -- 545
	self.endingLines = {"", ""} -- 547
	self.towerDoorOpen = false -- 549
	self.towerHanded = false -- 550
	self.deskHold = 0 -- 551
	self.towerEndMustRelease = false -- 553
	self.equippedWeapon = "standard_gun" -- 566
	self.craftBench = { -- 568
		active = false, -- 569
		firstCraftDone = false, -- 570
		justCraftedTimer = 0, -- 571
		inventory = {}, -- 572
		recipes = {}, -- 573
		equippedWeapon = "standard_gun" -- 574
	} -- 574
	self.handledCraftRequests = {} -- 577
	self.benchReach = 48 -- 579
	self.pickups = {} -- 583
	self.rejectedPickupsInReach = {} -- 584
	self.reloadT = 0 -- 586
	self.objectiveDone = false -- 590
	self.hint = "" -- 592
	self.roomStartTick = 0 -- 594
	self.cartHitT = 0 -- 596
	self.cartExposed = false -- 597
	self.storyRoute = "" -- 601
	self.storySettled = false -- 603
	self.hpAtGate = -1 -- 605
	self.maxHpAtGate = -1 -- 606
	self.gatePreviewHp = 0 -- 608
	self.handTicks = 0 -- 610
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 612
	self.handArmed = false -- 614
	self.handDone = false -- 616
	self.lineSaid = false -- 617
	self.tied = false -- 619
	self.pathDone = false -- 621
	self.carryOn = false -- 623
	self.escortDone = false -- 625
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 629
	self.escapeRemaining = 0 -- 631
	self.escapeRetryCount = 0 -- 633
	self.introTick = 0 -- 635
	self.reloadOpen = false -- 639
	self.reloadAnswerTicks = 0 -- 641
	self.reloadWorldTicks = 0 -- 643
	self.reloadPath = {RELOAD_START} -- 645
	self.reloadPendingEffect = "" -- 647
	self.reloadTryCount = 0 -- 649
	self.talentModalActive = false -- 652
	self.useEscortDeathSummary = false -- 653
	self.escortFailed = false -- 654
	self.escortFailedTicks = 0 -- 655
	self.escortSummary = nil -- 656
	self.fieldWedgeSeq = 0 -- 664
	self.coyoteT = 0 -- 667
	self.jumpBufT = 0 -- 668
	self.bufferedJumpReleased = false -- 669
	self.playerJumped = false -- 670
	self.jumpCutActive = false -- 671
	self.isPaused = false -- 673
	self.ticks = 0 -- 680
	self.view = {zoom = 1, ox = 0, oy = 0} -- 682
	self.ox = 0 -- 684
	self.aimX = 0 -- 686
	self.aimY = 0 -- 687
	self.viewW = 0 -- 689
	self.viewH = 0 -- 690
	self.ox = room.originX -- 699
	self.room = withOrigin(room) -- 700
	local wr = self.room -- 701
	self.run = run or createRun() -- 702
	self.inventory = self.run.inventory -- 703
	self.archive = self.run.archive -- 704
	local story = self.run.story -- 705
	local savedEq = story.equippedWeapon -- 706
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 706
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 708
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 708
		self.equippedWeapon = savedEq -- 710
	else -- 710
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 712
	end -- 712
	self.isCampaign = wr.campaign ~= nil -- 714
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 715
	self:buildWorld() -- 716
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 719
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 721
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 722
	local soloRoom = wr.key == "museum" -- 724
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 725
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 726
	self.player = makeActor(wr, playerIdx) -- 727
	self.partner = makeActor(wr, partnerIdx) -- 728
	self.phase = phaseOf(wr.key) -- 729
	if soloRoom then -- 729
		if self.run.source == "chapter" then -- 729
			self.phase = "museum-cabinet" -- 733
		else -- 733
			local mp = self.archive.museumPhase -- 736
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 737
		end -- 737
	end -- 737
	if wr.story ~= nil then -- 737
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 744
	end -- 744
	self.dogDepth = DOG_DEPTH -- 746
	self.dogTargetDepth = DOG_DEPTH -- 747
	self.cam.x = self.player.x -- 748
	self.cam.y = self.player.y + CAM_LOOK_UP -- 749
	self.cartAxle = wr.cart.startX -- 750
	self.escort = __TS__New( -- 751
		Escort, -- 751
		safeAnchorX(wr.marks) -- 751
	) -- 751
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 752
	self.scavDepth = SCAVENGER_DEPTH -- 753
	self.scavTargetDepth = SCAVENGER_DEPTH -- 754
	if self.isCampaign then -- 754
		self:setupCampaign() -- 756
	else -- 756
		self:buildEnemies() -- 758
	end -- 758
	if resume ~= nil and resume.checkpoint > 0 then -- 758
		self.checkpoint = resume.checkpoint -- 762
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 762
			self.cartAxle = self.room.cart.endX -- 764
			self.cartDocked = true -- 765
			self.player.x = self.ox + 380 -- 768
			self.player.y = 0 -- 769
			self.player.vy = 0 -- 770
			self.player.onGround = true -- 771
			self.cam.x = self.player.x -- 772
			self.cam.y = self.player.y + CAM_LOOK_UP -- 773
		end -- 773
	end -- 773
	self:restoreStory() -- 776
	if wr.key == "tutorial" then -- 776
		self.tutorialDirector = __TS__New(TutorialDirector) -- 778
		self.tutorialDirector:init(self) -- 779
	end -- 779
end -- 697
function Play.prototype.towerEndReady(self) -- 556
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 557
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 558
end -- 556
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 784
	if self.childMode then -- 784
		self:swapToSoldier(x, partnerX) -- 786
		return -- 787
	end -- 787
	self.player.alive = true -- 789
	self.player.x = self.ox + x -- 790
	self.player.y = 0 -- 791
	self.player.depth = 0 -- 792
	self.player.vx = 0 -- 793
	self.player.vy = 0 -- 794
	self.player.onGround = true -- 795
	self.player.crouch = false -- 796
	self.player.h = SOLDIER_H -- 797
	self.player.facing = 1 -- 798
	self.partner.alive = true -- 799
	self.partner.x = self.ox + partnerX -- 800
	self.partner.y = 0 -- 801
	self.partner.depth = 0 -- 802
	self.partner.vx = 0 -- 803
	self.partner.vy = 0 -- 804
	self.partner.crouch = false -- 805
	self.partner.h = CHILD_H -- 806
	self.cam.x = self.player.x -- 807
end -- 784
function Play.prototype.enterTutorialChildStep(self, x) -- 811
	if not self.childMode then -- 811
		self:swapToChild(x) -- 813
		return -- 814
	end -- 814
	self.player.alive = true -- 816
	self.player.x = self.ox + x -- 817
	self.player.y = 0 -- 818
	self.player.depth = 0 -- 819
	self.player.vx = 0 -- 820
	self.player.vy = 0 -- 821
	self.player.onGround = true -- 822
	self.player.crouch = false -- 823
	self.player.h = CHILD_H -- 824
	self.player.facing = 1 -- 825
	self.cam.x = self.player.x -- 826
end -- 811
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 830
	local ____self_enemies_0 = self.enemies -- 830
	____self_enemies_0[#____self_enemies_0 + 1] = { -- 831
		x = self.ox + x, -- 832
		y = 0, -- 833
		depth = depth, -- 834
		w = 26, -- 835
		h = 84, -- 836
		alive = true, -- 837
		hitT = 0, -- 838
		warnT = 0, -- 839
		fireCd = kind == "gunner" and 45 or 999999, -- 840
		kind = kind -- 841
	} -- 841
end -- 830
function Play.prototype.recipeViews(self) -- 855
	local out = {} -- 856
	local i = 0 -- 857
	do -- 857
		i = 0 -- 858
		while i < #CRAFT_RECIPES do -- 858
			local r = CRAFT_RECIPES[i + 1] -- 859
			local cost = {} -- 860
			if r.cost.wood ~= nil then -- 860
				cost.wood = r.cost.wood -- 862
			end -- 862
			if r.cost.bell ~= nil then -- 862
				cost.bell = r.cost.bell -- 865
			end -- 865
			out[#out + 1] = { -- 867
				id = r.id, -- 868
				name = r.name, -- 869
				desc = r.desc, -- 870
				enhancedEffect = r.enhancedEffect, -- 871
				cost = cost, -- 872
				crafted = self.run.story.craftedWeapon == r.id -- 873
			} -- 873
			i = i + 1 -- 858
		end -- 858
	end -- 858
	if self.archive.artifactOwned then -- 858
		out[#out + 1] = { -- 878
			id = ARTIFACT_WEAPON_ID, -- 879
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 880
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 881
			enhancedEffect = "light", -- 882
			cost = {}, -- 883
			crafted = true -- 884
		} -- 884
	end -- 884
	return out -- 887
end -- 855
function Play.prototype.syncCraftBench(self) -- 891
	local view = self.craftBench -- 892
	local inv = self.run.inventory -- 893
	view.inventory = { -- 894
		wood = inv.wood, -- 894
		bell = inv.bell, -- 894
		scrap = inv.scrap, -- 894
		wedge = inv.wedge, -- 894
		ammo = inv.ammo -- 894
	} -- 894
	view.recipes = self:recipeViews() -- 895
	view.equippedWeapon = self.equippedWeapon -- 896
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 897
	if view.justCraftedTimer > 0 then -- 897
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 899
	end -- 899
end -- 891
function Play.prototype.inCraftBenchReach(self) -- 903
	local x = self.player.x - self.room.minX -- 904
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 905
end -- 903
function Play.prototype.openCraftBench(self) -- 909
	if self.room.key ~= "escort3" or self.craftBench.active then -- 909
		return -- 911
	end -- 911
	self.jumpBufT = 0 -- 913
	self.craftBench.active = true -- 914
	self.carryOn = false -- 915
	self.run.story.carry = false -- 916
	self.player.vx = 0 -- 917
	self.player.vy = 0 -- 918
	self.craftBench.justCraftedTimer = 0 -- 919
	self:syncCraftBench() -- 920
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 921
	self:log("开工台") -- 922
	self:emit( -- 923
		"benchOpen", -- 923
		{ -- 923
			recipes = __TS__ArrayMap( -- 924
				self.craftBench.recipes, -- 924
				function(____, r) return r.id end -- 924
			), -- 924
			inventory = self.craftBench.inventory, -- 925
			carry = self.carryOn -- 926
		} -- 926
	) -- 926
end -- 909
function Play.prototype.closeCraftBench(self) -- 931
	if not self.craftBench.active then -- 931
		return -- 933
	end -- 933
	self.craftBench.active = false -- 935
	self.craftBench.justCraftedTimer = 0 -- 936
	self.carryOn = true -- 937
	self.run.story.carry = true -- 938
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 939
	self:log("离站背起") -- 940
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 941
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 941
		self:triggerDeferredEscort3Draft() -- 943
	end -- 943
end -- 931
function Play.prototype.triggerDeferredEscort3Draft(self) -- 948
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 948
		return false -- 950
	end -- 950
	if self.run.story.talents == nil then -- 950
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 953
	end -- 953
	local st = self.run.story.talents -- 955
	if not st.deferred and st.room == "escort3" then -- 955
		return false -- 957
	end -- 957
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 959
	if self.useEscortDeathSummary and #st.offers > 0 then -- 959
		self.jumpBufT = 0 -- 961
		self.talentModalActive = true -- 962
	end -- 962
	self.sessionDirty = true -- 964
	return #st.offers > 0 -- 965
end -- 948
function Play.prototype.openTalentDraft(self) -- 969
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 969
		self.jumpBufT = 0 -- 971
		self.talentModalActive = true -- 972
	end -- 972
end -- 969
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 980
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 980
		return false -- 982
	end -- 982
	local recipe = findRecipe(recipeId) -- 984
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 984
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 986
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 987
		return false -- 988
	end -- 988
	local missing = missingMaterials(self.run.inventory, recipe) -- 990
	if #missing > 0 then -- 990
		self:flashSet( -- 992
			"缺料 · " .. table.concat(missing, " / "), -- 992
			1.6 -- 992
		) -- 992
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 993
		return false -- 994
	end -- 994
	payMaterials(self.run.inventory, recipe) -- 996
	self.handledCraftRequests[requestId] = true -- 997
	self.run.story.craftedWeapon = recipe.id -- 998
	self.run.story.equippedWeapon = recipe.id -- 999
	self.equippedWeapon = recipe.id -- 1000
	self.sessionDirty = true -- 1001
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1002
	self.craftBench.firstCraftDone = true -- 1003
	self:syncCraftBench() -- 1004
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1005
	self:log("改制 " .. recipe.id) -- 1006
	self:emit("benchCraft", { -- 1007
		recipeId = recipe.id, -- 1008
		weapon = recipe.id, -- 1009
		effect = recipe.enhancedEffect, -- 1010
		wood = self.run.inventory.wood, -- 1011
		bell = self.run.inventory.bell -- 1012
	}) -- 1012
	return true -- 1014
end -- 980
function Play.prototype.equipWeapon(self, weaponId) -- 1018
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1019
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1019
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1021
		return false -- 1022
	end -- 1022
	self.equippedWeapon = weaponId -- 1024
	self.run.story.equippedWeapon = weaponId -- 1025
	self.sessionDirty = true -- 1026
	self:syncCraftBench() -- 1027
	self:flashSet( -- 1028
		"已装备 " .. weaponNameOf(weaponId), -- 1028
		1 -- 1028
	) -- 1028
	self:emit("benchEquip", {weapon = weaponId}) -- 1029
	return true -- 1030
end -- 1018
function Play.prototype.toggleArtifactWeapon(self) -- 1034
	if not self.archive.artifactOwned or self.childMode then -- 1034
		return false -- 1036
	end -- 1036
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1036
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1039
		return self:equipWeapon(fallback) -- 1040
	end -- 1040
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1042
end -- 1034
function Play.prototype.exportSession(self) -- 1046
	self:syncStory() -- 1047
	local story = self.run.story -- 1048
	local inv = self.run.inventory -- 1049
	local taken = {} -- 1050
	for k in pairs(self.run.taken) do -- 1051
		if self.run.taken[k] == true then -- 1051
			taken[#taken + 1] = k -- 1053
		end -- 1053
	end -- 1053
	local segments = {} -- 1056
	for k in pairs(story.segments) do -- 1057
		if story.segments[k] == true then -- 1057
			segments[#segments + 1] = k -- 1059
		end -- 1059
	end -- 1059
	local props = {} -- 1062
	for k in pairs(self.run.props) do -- 1063
		local st = self.run.props[k] -- 1064
		if st ~= nil then -- 1064
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1066
		end -- 1066
	end -- 1066
	local talentRanks = {} -- 1075
	if story.talents ~= nil then -- 1075
		local ti = 0 -- 1077
		do -- 1077
			ti = 0 -- 1078
			while ti < #ALL_TALENTS do -- 1078
				local tid = ALL_TALENTS[ti + 1] -- 1079
				local rk = story.talents.ranks[tid] or 0 -- 1080
				if rk > 0 then -- 1080
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1082
				end -- 1082
				ti = ti + 1 -- 1078
			end -- 1078
		end -- 1078
	end -- 1078
	local ____temp_5 = self.escortFailed and "escort1" or self.room.key -- 1088
	local ____temp_6 = self.escortFailed and 0 or self.checkpoint -- 1089
	local ____self_run_seed_7 = self.run.seed -- 1090
	local ____story_route_8 = story.route -- 1091
	local ____story_hp_9 = story.hp -- 1092
	local ____story_maxHp_10 = story.maxHp -- 1093
	local ____story_hpAtGate_11 = story.hpAtGate -- 1094
	local ____story_maxHpAtGate_12 = story.maxHpAtGate -- 1095
	local ____story_settled_13 = story.settled -- 1096
	local ____self_phase_14 = self.phase -- 1097
	local ____story_countTick_15 = story.countTick -- 1098
	local ____story_phaseTick_16 = story.phaseTick -- 1099
	local ____story_handTicks_17 = story.handTicks -- 1100
	local ____story_handDone_18 = story.handDone -- 1101
	local ____story_lineSaid_19 = story.lineSaid -- 1102
	local ____story_tied_20 = story.tied -- 1103
	local ____story_carry_21 = story.carry -- 1104
	local ____story_escortDone_22 = story.escortDone -- 1105
	local ____story_craftedWeapon_23 = story.craftedWeapon -- 1106
	local ____self_equippedWeapon_24 = self.equippedWeapon -- 1107
	local ____inv_wood_25 = inv.wood -- 1108
	local ____inv_bell_26 = inv.bell -- 1109
	local ____inv_scrap_27 = inv.scrap -- 1110
	local ____inv_wedge_28 = inv.wedge -- 1111
	local ____inv_ammo_29 = inv.ammo -- 1112
	local ____inv_shield_30 = inv.shield -- 1113
	local ____inv_pass_31 = inv.pass -- 1114
	local ____inv_quickbelt_32 = inv.quickbelt -- 1115
	local ____taken_33 = taken -- 1116
	local ____segments_34 = segments -- 1117
	local ____self_cartAxle_35 = self.cartAxle -- 1118
	local ____self_cartDocked_36 = self.cartDocked -- 1119
	local ____self_run_route_37 = self.run.route -- 1120
	local ____self_run_joined_38 = self.run.joined -- 1121
	local ____self_run_c1Latch_39 = self.run.c1Latch -- 1122
	local ____self_run_c2Latch_40 = self.run.c2Latch -- 1123
	local ____temp_41 = story.talents ~= nil and story.talents.randomState or 0 -- 1124
	local ____temp_42 = story.talents ~= nil and story.talents.room or "" -- 1125
	local ____temp_43 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1126
	local ____talentRanks_44 = talentRanks -- 1127
	local ____temp_45 = story.talents ~= nil and story.talents.attempt or 1 -- 1128
	local ____temp_46 = story.talents ~= nil and story.talents.variant or 0 -- 1129
	local ____temp_1 -- 1130
	if story.talents ~= nil then -- 1130
		____temp_1 = story.talents.deferred -- 1130
	else -- 1130
		____temp_1 = false -- 1130
	end -- 1130
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1131
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1132
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1133
	local ____temp_50 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1134
	local ____props_51 = props -- 1135
	local ____table_escortFailed_2 -- 1136
	if self.escortFailed then -- 1136
		____table_escortFailed_2 = nil -- 1136
	else -- 1136
		____table_escortFailed_2 = self.player.x -- 1136
	end -- 1136
	local ____table_escortFailed_3 -- 1137
	if self.escortFailed then -- 1137
		____table_escortFailed_3 = nil -- 1137
	else -- 1137
		____table_escortFailed_3 = self.player.y -- 1137
	end -- 1137
	local ____table_escortFailed_4 -- 1138
	if self.escortFailed then -- 1138
		____table_escortFailed_4 = nil -- 1138
	else -- 1138
		____table_escortFailed_4 = self.player.depth -- 1138
	end -- 1138
	return { -- 1086
		roomKey = ____temp_5, -- 1088
		checkpoint = ____temp_6, -- 1089
		seed = ____self_run_seed_7, -- 1090
		route = ____story_route_8, -- 1091
		hp = ____story_hp_9, -- 1092
		maxHp = ____story_maxHp_10, -- 1093
		hpAtGate = ____story_hpAtGate_11, -- 1094
		maxHpAtGate = ____story_maxHpAtGate_12, -- 1095
		settled = ____story_settled_13, -- 1096
		phase = ____self_phase_14, -- 1097
		countTick = ____story_countTick_15, -- 1098
		phaseTick = ____story_phaseTick_16, -- 1099
		handTicks = ____story_handTicks_17, -- 1100
		handDone = ____story_handDone_18, -- 1101
		lineSaid = ____story_lineSaid_19, -- 1102
		tied = ____story_tied_20, -- 1103
		carry = ____story_carry_21, -- 1104
		escortDone = ____story_escortDone_22, -- 1105
		craftedWeapon = ____story_craftedWeapon_23, -- 1106
		equippedWeapon = ____self_equippedWeapon_24, -- 1107
		wood = ____inv_wood_25, -- 1108
		bell = ____inv_bell_26, -- 1109
		scrap = ____inv_scrap_27, -- 1110
		wedge = ____inv_wedge_28, -- 1111
		ammo = ____inv_ammo_29, -- 1112
		shield = ____inv_shield_30, -- 1113
		pass = ____inv_pass_31, -- 1114
		quickbelt = ____inv_quickbelt_32, -- 1115
		taken = ____taken_33, -- 1116
		segments = ____segments_34, -- 1117
		cartAxle = ____self_cartAxle_35, -- 1118
		cartDocked = ____self_cartDocked_36, -- 1119
		campaignRoute = ____self_run_route_37, -- 1120
		joined = ____self_run_joined_38, -- 1121
		c1Latch = ____self_run_c1Latch_39, -- 1122
		c2Latch = ____self_run_c2Latch_40, -- 1123
		talentSeed = ____temp_41, -- 1124
		talentRoom = ____temp_42, -- 1125
		talentOffers = ____temp_43, -- 1126
		talentRanks = ____talentRanks_44, -- 1127
		escortAttempt = ____temp_45, -- 1128
		escortVariant = ____temp_46, -- 1129
		talentDeferred = ____temp_1, -- 1130
		talentVitality = ____temp_47, -- 1131
		talentReload = ____temp_48, -- 1132
		talentGuard = ____temp_49, -- 1133
		talentCraft = ____temp_50, -- 1134
		props = ____props_51, -- 1135
		playerX = ____table_escortFailed_2, -- 1136
		playerY = ____table_escortFailed_3, -- 1137
		playerDepth = ____table_escortFailed_4, -- 1138
		gateTick = self.gateTick, -- 1139
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1140
			self.enemies, -- 1140
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1140
		) or nil, -- 1140
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1142
		gateFailCount = self.gateFailCount, -- 1143
		gateNeedConfirm = self.gateNeedConfirm, -- 1144
		hasBottle = self.hasBottle, -- 1145
		villagePassed = self.passed -- 1146
	} -- 1146
end -- 1046
function Play.prototype.submitFeIntent(self, intent) -- 1154
	local kind = intent == nil and "" or intent.kind -- 1155
	if kind == "gateReunionHold" then -- 1155
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1155
			return false -- 1158
		end -- 1158
		local holding = intent.holding == true -- 1160
		self.intentGateReunionHold = holding -- 1161
		if not holding and self.phase == "gate-wait" then -- 1161
			if self.handTicks > 0 then -- 1161
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1164
			end -- 1164
			self.handTicks = 0 -- 1166
			self.handArmed = true -- 1167
		end -- 1167
		return true -- 1169
	end -- 1169
	if kind == "reloadOpen" then -- 1169
		local camp = self.room.campaign -- 1172
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1172
			return false -- 1174
		end -- 1174
		self:beginReload() -- 1176
		return self.reloadOpen -- 1177
	end -- 1177
	if kind == "reloadPathPreview" then -- 1177
		local path = intent.path -- 1180
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1181
	end -- 1181
	if kind == "reloadTapNode" then -- 1181
		local node = intent.node -- 1184
		if type(node) == "number" then -- 1184
			self:reloadTapNode(node) -- 1186
			return true -- 1187
		end -- 1187
		return false -- 1189
	end -- 1189
	if kind == "reloadPathCommit" then -- 1189
		local path = intent.path -- 1192
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1192
			local list = path -- 1194
			local i = 0 -- 1195
			do -- 1195
				i = 0 -- 1196
				while i < #list do -- 1196
					do -- 1196
						if i == 0 and list[i + 1] == RELOAD_START then -- 1196
							goto __continue95 -- 1198
						end -- 1198
						self:reloadTapNode(list[i + 1]) -- 1200
					end -- 1200
					::__continue95:: -- 1200
					i = i + 1 -- 1196
				end -- 1196
			end -- 1196
			return true -- 1202
		end -- 1202
		return false -- 1204
	end -- 1204
	if kind == "reloadCancel" then -- 1204
		self:closeReloadPuzzle() -- 1207
		return true -- 1208
	end -- 1208
	if kind == "reloadUseAmmo" then -- 1208
		return self:useAmmoPack() -- 1211
	end -- 1211
	if kind == "craftSubmit" then -- 1211
		local recipeId = intent.recipeId -- 1214
		local requestId = intent.requestId -- 1215
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1215
			return self:craftAtBench(recipeId, requestId) -- 1217
		end -- 1217
		return false -- 1219
	end -- 1219
	if kind == "craftEquip" then -- 1219
		local weaponId = intent.weaponId -- 1222
		if type(weaponId) == "string" then -- 1222
			return self:equipWeapon(weaponId) -- 1224
		end -- 1224
		return false -- 1226
	end -- 1226
	if kind == "craftClose" then -- 1226
		self:closeCraftBench() -- 1229
		return true -- 1230
	end -- 1230
	if kind == "chooseTalent" then -- 1230
		local slot = intent.slot -- 1233
		if type(slot) == "number" then -- 1233
			return self:chooseTalent(slot) -- 1235
		end -- 1235
		return false -- 1237
	end -- 1237
	if kind == "wellPick" then -- 1237
		return self:pickWell() -- 1240
	end -- 1240
	if kind == "museumInteract" then -- 1240
		local target = type(intent.target) == "string" and intent.target or "" -- 1243
		if target == "well_pickup" or target == "well" then -- 1243
			return self:pickWell() -- 1245
		end -- 1245
		if self.room.key ~= "museum" then -- 1245
			return false -- 1248
		end -- 1248
		return self:triggerMuseumIntent(target) -- 1250
	end -- 1250
	return false -- 1252
end -- 1154
function Play.prototype.triggerMuseumIntent(self, target) -- 1256
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1257
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1260
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1261
	if self.phase == "museum-cabinet" then -- 1261
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1261
			self.pendingMuseumIntentTarget = "cabinet" -- 1264
			return true -- 1265
		end -- 1265
	end -- 1265
	if self.phase == "museum-hall" then -- 1265
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1265
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1270
			return true -- 1271
		end -- 1271
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1271
			self.pendingMuseumIntentTarget = "hall" -- 1274
			return true -- 1275
		end -- 1275
	end -- 1275
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1275
		self.pendingMuseumIntentTarget = "lamp" -- 1281
		return true -- 1282
	end -- 1282
	if self.phase == "museum-return" then -- 1282
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1282
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1287
			return true -- 1288
		end -- 1288
	end -- 1288
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1288
		self.pendingMuseumIntentTarget = "done" -- 1292
		return true -- 1293
	end -- 1293
	return false -- 1295
end -- 1256
function Play.prototype.captureCheckpoint(self, id) -- 1299
	local inv = self.run.inventory -- 1300
	self.checkpointSnap = { -- 1301
		id = id, -- 1302
		wood = inv.wood, -- 1303
		bell = inv.bell, -- 1304
		scrap = inv.scrap, -- 1305
		wedge = inv.wedge, -- 1306
		ammo = inv.ammo, -- 1307
		shield = inv.shield, -- 1308
		pass = inv.pass, -- 1309
		quickbelt = inv.quickbelt, -- 1310
		crafted = self.run.story.craftedWeapon, -- 1311
		equipped = self.equippedWeapon, -- 1312
		carry = self.carryOn -- 1313
	} -- 1313
	self.run.story.cp = self.checkpointSnap -- 1315
end -- 1299
function Play.prototype.applyCheckpointSnap(self, id) -- 1319
	local snap = self.run.story.cp -- 1320
	if snap == nil or snap.id ~= id then -- 1320
		return false -- 1322
	end -- 1322
	self.checkpointSnap = snap -- 1324
	local inv = self.run.inventory -- 1325
	inv.wood = snap.wood -- 1326
	inv.bell = snap.bell -- 1327
	inv.scrap = snap.scrap -- 1328
	inv.wedge = snap.wedge -- 1329
	inv.ammo = snap.ammo -- 1330
	inv.shield = snap.shield -- 1331
	inv.pass = snap.pass -- 1332
	inv.quickbelt = snap.quickbelt -- 1333
	self.run.story.craftedWeapon = snap.crafted -- 1334
	self.equippedWeapon = snap.equipped -- 1335
	self.run.story.equippedWeapon = snap.equipped -- 1336
	self.carryOn = snap.carry -- 1337
	self.run.story.carry = snap.carry -- 1338
	self.craftBench.active = false -- 1339
	self:syncCraftBench() -- 1340
	return true -- 1341
end -- 1319
function Play.prototype.restoreStory(self) -- 1344
	local story = self.run.story -- 1345
	if story == nil then -- 1345
		return -- 1347
	end -- 1347
	if story.maxHp > 0 then -- 1347
		self.maxHp = story.maxHp -- 1350
		self.hp = math.max( -- 1351
			1, -- 1351
			math.min(story.hp, story.maxHp) -- 1351
		) -- 1351
	end -- 1351
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1351
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1354
	end -- 1354
	self.storyRoute = story.route -- 1356
	self.storySettled = story.settled -- 1357
	self.hpAtGate = story.hpAtGate -- 1358
	self.maxHpAtGate = story.maxHpAtGate -- 1359
	self.handDone = story.handDone -- 1360
	self.lineSaid = story.lineSaid -- 1361
	self.tied = story.handDone -- 1362
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1363
	self.museumReturn = story.museumReturn -- 1364
	story.museumReturn = false -- 1365
	self.escortDone = story.escortDone -- 1366
	self:syncCraftBench() -- 1367
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1367
		self.cartAxle = self.room.cart.endX -- 1369
		self.cartDocked = true -- 1370
	end -- 1370
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1372
	self.waterSeen = story.segments.water_lantern == true -- 1374
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1374
		self:applyCheckpointSnap(self.checkpoint) -- 1377
	end -- 1377
	if self.room.key == "gatepath" and self.carryOn then -- 1377
		self.phase = "gatepath-carry" -- 1381
		self.pathDone = true -- 1382
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1383
	end -- 1383
	if self.room.key == "tower" and story.route == "soldier" then -- 1383
		self.carryOn = false -- 1387
		self.run.story.carry = false -- 1388
		self.player.w = SOLDIER_W -- 1389
		self.player.h = SOLDIER_H -- 1390
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1391
		self.partner = { -- 1392
			x = math.max(self.ox + 408, self.player.x - 24), -- 1393
			y = 0, -- 1394
			depth = 0, -- 1395
			depthSpeed = 0, -- 1396
			vx = 0, -- 1397
			vy = 0, -- 1398
			w = CHILD_W, -- 1399
			h = CHILD_H, -- 1400
			onGround = true, -- 1401
			facing = 1, -- 1402
			crouch = false, -- 1403
			rollT = 0, -- 1404
			covered = false, -- 1405
			alive = true -- 1406
		} -- 1406
	end -- 1406
	if self.room.key == "tower" then -- 1406
		if story.segments.tower_door == true then -- 1406
			self:openTowerDoor() -- 1412
		end -- 1412
		self.towerHanded = story.segments.tower_handover == true -- 1414
		self.deskHold = 0 -- 1415
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1415
			self.phase = story.phase -- 1417
			self.phaseTick = story.phaseTick -- 1418
			if story.phase == "tower-knock" then -- 1418
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1420
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1420
				self:writeTowerNames() -- 1422
			end -- 1422
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1422
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1425
				self.player.y = 0 -- 1426
				if story.route == "soldier" and self.partner.alive then -- 1426
					self.partner.x = self.player.x - 28 -- 1428
					self.partner.y = 0 -- 1429
					self.partner.facing = 1 -- 1430
				end -- 1430
			end -- 1430
		end -- 1430
	end -- 1430
	if self.room.key == "prologue" then -- 1430
		local ph = story.phase -- 1437
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1437
			self.phase = ph -- 1439
			self.phaseTick = story.phaseTick -- 1440
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1441
			self.player.y = 0 -- 1442
			self.player.depth = 0 -- 1443
			self.player.vx = 0 -- 1444
			self.partner.x = self.ox + 300 -- 1445
			self.partner.y = 0 -- 1446
			self.partner.depth = 0 -- 1447
			self.partner.vx = 0 -- 1448
			self.partner.alive = true -- 1449
			if ph == "prologue-follow" then -- 1449
				self.partner.crouch = false -- 1451
				self.partner.h = CHILD_H -- 1452
			else -- 1452
				self.partner.crouch = true -- 1454
				self.partner.h = CHILD_CROUCH_H -- 1455
			end -- 1455
			self.cam.x = self.player.x -- 1457
		end -- 1457
		return -- 1459
	end -- 1459
	if self.room.key ~= "gate" then -- 1459
		return -- 1462
	end -- 1462
	local ____temp_52 -- 1464
	if self.room.story == nil then -- 1464
		____temp_52 = nil -- 1464
	else -- 1464
		____temp_52 = self.room.story.gate -- 1464
	end -- 1464
	local g = ____temp_52 -- 1464
	if g == nil then -- 1464
		return -- 1466
	end -- 1466
	if story.phase == "gate-send" then -- 1466
		self.phase = "gate-send" -- 1470
		self.gateTick = g.holdTicks -- 1471
		self.gateSpawned = #GATE_WAVE_MARKS -- 1472
		self.enemies = {} -- 1473
		self.player.x = self.ox + g.doorX - 40 -- 1474
		self.player.y = 0 -- 1475
		self.player.depth = 0 -- 1476
		self.player.vx = 0 -- 1477
		self.player.vy = 0 -- 1478
		self.player.onGround = true -- 1479
		self.partner.x = self.ox + g.waitX -- 1480
		self.partner.y = 0 -- 1481
		self.partner.depth = 0 -- 1482
		self.partner.alive = true -- 1483
		self.cam.x = self.player.x -- 1484
		self.handTicks = 0 -- 1485
		self.handArmed = false -- 1486
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1487
		return -- 1488
	end -- 1488
	if not story.settled then -- 1488
		return -- 1491
	end -- 1491
	self.gateTick = g.holdTicks -- 1494
	self.gateSpawned = #GATE_WAVE_MARKS -- 1495
	self.enemies = {} -- 1496
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1496
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1498
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1499
		self:swapToChild(g.doorX + 30) -- 1500
		self.countPrevMove = 0 -- 1501
		self.countArmed = false -- 1502
		return -- 1503
	end -- 1503
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1503
		self.phase = story.phase -- 1506
		self.countTick = ____exports.GATE_COUNT_END -- 1507
		self.phaseTick = story.phaseTick -- 1508
		self:swapToChild(g.doorX + 30) -- 1509
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1510
			0, -- 1510
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1510
		) -- 1510
		self.handArmed = false -- 1511
	end -- 1511
end -- 1344
function Play.prototype.buildWorld(self) -- 1516
	local room = self.room -- 1517
	self.boxes = {} -- 1518
	self.floors = {} -- 1519
	local i = 0 -- 1520
	do -- 1520
		i = 0 -- 1521
		while i < #room.floors do -- 1521
			local f = room.floors[i + 1] -- 1522
			local ____self_floors_58 = self.floors -- 1523
			local ____f_x0_54 = f.x0 -- 1524
			local ____f_x1_55 = f.x1 -- 1524
			local ____f_y_56 = f.y -- 1524
			local ____f_y_57 = f.y -- 1524
			local ____temp_53 -- 1525
			if room.depth == nil then -- 1525
				____temp_53 = nil -- 1525
			else -- 1525
				____temp_53 = f.depth -- 1525
			end -- 1525
			____self_floors_58[#____self_floors_58 + 1] = { -- 1523
				x0 = ____f_x0_54, -- 1524
				x1 = ____f_x1_55, -- 1524
				y0 = ____f_y_56, -- 1524
				y1 = ____f_y_57, -- 1524
				depth = ____temp_53 -- 1525
			} -- 1525
			i = i + 1 -- 1521
		end -- 1521
	end -- 1521
	do -- 1521
		i = 0 -- 1528
		while i < #room.solids do -- 1528
			local s = room.solids[i + 1] -- 1529
			if not s.decorative then -- 1529
				local ____self_boxes_70 = self.boxes -- 1535
				local ____s_x_61 = s.x -- 1536
				local ____temp_62 = s.x + s.w -- 1536
				local ____s_y_63 = s.y -- 1536
				local ____temp_64 = s.y + s.h -- 1536
				local ____temp_59 -- 1537
				if room.depth == nil then -- 1537
					____temp_59 = nil -- 1537
				else -- 1537
					____temp_59 = s.depth -- 1537
				end -- 1537
				local ____temp_65 = s.passable == true -- 1538
				local ____s_label_66 = s.label -- 1538
				local ____s_id_67 = s.id -- 1539
				local ____temp_68 = s.soft == true -- 1539
				local ____temp_69 = s.hidden == true -- 1539
				local ____temp_60 -- 1540
				if s.breakable == nil then -- 1540
					____temp_60 = nil -- 1540
				else -- 1540
					____temp_60 = __TS__ObjectAssign({}, s.breakable) -- 1540
				end -- 1540
				____self_boxes_70[#____self_boxes_70 + 1] = { -- 1535
					x0 = ____s_x_61, -- 1536
					x1 = ____temp_62, -- 1536
					y0 = ____s_y_63, -- 1536
					y1 = ____temp_64, -- 1536
					depth = ____temp_59, -- 1537
					passable = ____temp_65, -- 1538
					label = ____s_label_66, -- 1538
					id = ____s_id_67, -- 1539
					soft = ____temp_68, -- 1539
					hidden = ____temp_69, -- 1539
					breakable = ____temp_60, -- 1540
					interact = s.interact -- 1541
				} -- 1541
			end -- 1541
			i = i + 1 -- 1528
		end -- 1528
	end -- 1528
	local arch = room.arch -- 1545
	if arch.h > 0 then -- 1545
		local bottom = arch.y + arch.h -- 1547
		local ____self_boxes_75 = self.boxes -- 1548
		local ____arch_x0_72 = arch.x0 -- 1549
		local ____arch_x1_73 = arch.x1 -- 1549
		local ____temp_74 = bottom + (arch.thickness or 1) -- 1549
		local ____temp_71 -- 1550
		if room.depth == nil then -- 1550
			____temp_71 = nil -- 1550
		else -- 1550
			____temp_71 = arch.depth or room.depth -- 1550
		end -- 1550
		____self_boxes_75[#____self_boxes_75 + 1] = { -- 1548
			x0 = ____arch_x0_72, -- 1549
			x1 = ____arch_x1_73, -- 1549
			y0 = bottom, -- 1549
			y1 = ____temp_74, -- 1549
			depth = ____temp_71, -- 1550
			label = arch.label -- 1551
		} -- 1551
	end -- 1551
	do -- 1551
		i = 0 -- 1554
		while i < #room.stairs do -- 1554
			local st = room.stairs[i + 1] -- 1555
			local n = st.steps + 1 -- 1556
			local stepW = (st.x1 - st.x0) / n -- 1557
			local k = 0 -- 1558
			do -- 1558
				k = 0 -- 1559
				while k < n do -- 1559
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1560
					local x0 = st.x0 + stepW * k -- 1561
					local ____self_boxes_79 = self.boxes -- 1564
					local ____temp_77 = x0 + stepW -- 1565
					local ____temp_78 = -8 -- 1565
					local ____temp_76 -- 1566
					if room.depth == nil then -- 1566
						____temp_76 = nil -- 1566
					else -- 1566
						____temp_76 = st.depth -- 1566
					end -- 1566
					____self_boxes_79[#____self_boxes_79 + 1] = { -- 1564
						x0 = x0, -- 1565
						x1 = ____temp_77, -- 1565
						y0 = ____temp_78, -- 1565
						y1 = y, -- 1565
						depth = ____temp_76, -- 1566
						passable = true, -- 1567
						crouchStep = st.crouchStep -- 1567
					} -- 1567
					k = k + 1 -- 1559
				end -- 1559
			end -- 1559
			i = i + 1 -- 1554
		end -- 1554
	end -- 1554
end -- 1516
function Play.prototype.setupCampaign(self) -- 1577
	local wr = self.room -- 1578
	local c = wr.campaign -- 1579
	if c == nil then -- 1579
		return -- 1581
	end -- 1581
	self.roomStartTick = self.run.ticks -- 1583
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1584
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1584
		self.run.joined = true -- 1588
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1588
		local ____self_run_84 = self.run -- 1591
		local ____temp_83 -- 1591
		if wr.key == "s2-drygoods" then -- 1591
			local ____temp_82 = self.run.route ~= "drygoods" -- 1592
			if not ____temp_82 then -- 1592
				local ____opt_80 = self.run.props.s2_board -- 1592
				____temp_82 = (____opt_80 and ____opt_80.broken) == true -- 1592
			end -- 1592
			____temp_83 = ____temp_82 -- 1592
		else -- 1592
			____temp_83 = wr.key == "c1-yard" and self.run.c1Latch -- 1593
		end -- 1593
		____self_run_84.joined = ____temp_83 -- 1591
	end -- 1591
	local x = wr.minX + 60 -- 1595
	local y = 0 -- 1596
	local depth = 0 -- 1597
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1597
		x = wr.minX + 210 -- 1599
		depth = -32 -- 1600
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1600
		x = wr.minX + 40 -- 1602
		y = 32 -- 1603
		depth = 32 -- 1604
	end -- 1604
	self.player = { -- 1606
		x = x, -- 1607
		y = y, -- 1607
		depth = depth, -- 1607
		depthSpeed = 0, -- 1607
		vx = 0, -- 1607
		vy = 0, -- 1607
		w = SOLDIER_W, -- 1608
		h = SOLDIER_H, -- 1608
		onGround = y <= 0, -- 1608
		facing = 1, -- 1608
		crouch = false, -- 1608
		rollT = 0, -- 1608
		covered = false, -- 1608
		alive = true -- 1608
	} -- 1608
	self.coyoteT = 0 -- 1610
	self.jumpBufT = 0 -- 1611
	self.playerJumped = false -- 1612
	self.jumpCutActive = false -- 1613
	self.partner = { -- 1614
		x = x + 60, -- 1615
		y = y, -- 1615
		depth = depth, -- 1615
		depthSpeed = 0, -- 1615
		vx = 0, -- 1615
		vy = 0, -- 1615
		w = CHILD_W, -- 1616
		h = CHILD_H, -- 1616
		onGround = y <= 0, -- 1616
		facing = 1, -- 1616
		crouch = false, -- 1616
		rollT = 0, -- 1616
		covered = false, -- 1616
		alive = true -- 1616
	} -- 1616
	self.cam.x = x -- 1618
	self.cam.y = y + CAM_LOOK_UP -- 1619
	self.phase = "run" -- 1620
	self.hp = self.maxHp -- 1621
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1621
		if self.run.story.talents == nil then -- 1621
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1624
		end -- 1624
		local st = self.run.story.talents -- 1626
		local variants = ESCORT_VARIANTS[wr.key] -- 1627
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1627
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1629
		else -- 1629
			st.variant = 0 -- 1631
		end -- 1631
		if wr.key == "escort3" then -- 1631
			if st.room ~= "escort3" then -- 1631
				st.room = "escort3" -- 1637
				st.deferred = true -- 1638
				st.offers = {} -- 1639
			end -- 1639
		else -- 1639
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1642
		end -- 1642
	end -- 1642
	self:buildEnemies() -- 1645
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1646
	local i = 0 -- 1647
	do -- 1647
		i = 0 -- 1648
		while i < #self.boxes do -- 1648
			do -- 1648
				local b = self.boxes[i + 1] -- 1649
				if b.id == nil then -- 1649
					goto __continue173 -- 1651
				end -- 1651
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1651
					b.broken = true -- 1655
					goto __continue173 -- 1656
				end -- 1656
				local st = self.run.props[b.id] -- 1658
				if st ~= nil then -- 1658
					b.broken = st.broken -- 1660
					local ____temp_85 -- 1661
					if b.breakable == nil then -- 1661
						____temp_85 = nil -- 1661
					else -- 1661
						____temp_85 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1661
					end -- 1661
					b.breakable = ____temp_85 -- 1661
					b.hidden = b.hidden == true and st.revealed ~= true -- 1662
					if b.hidden then -- 1662
						b.broken = true -- 1664
					end -- 1664
				elseif b.hidden == true then -- 1664
					b.broken = true -- 1668
				end -- 1668
			end -- 1668
			::__continue173:: -- 1668
			i = i + 1 -- 1648
		end -- 1648
	end -- 1648
	if wr.cart.bodyW > 0 then -- 1648
		self.cartAxle = wr.cart.startX -- 1672
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1672
			self.cartAxle = wr.cart.endX -- 1674
			self.cartDocked = true -- 1675
		end -- 1675
	end -- 1675
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1678
end -- 1577
function Play.prototype.log(self, line) -- 1681
	local ____self_run_log_86 = self.run.log -- 1681
	____self_run_log_86[#____self_run_log_86 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1682
	if #self.run.log > 120 then -- 1682
		table.remove(self.run.log, 1) -- 1684
	end -- 1684
end -- 1681
function Play.prototype.buildEnemies(self) -- 1688
	self.enemies = {} -- 1689
	if self.isCampaign then -- 1689
		local variants = ESCORT_VARIANTS[self.room.key] -- 1691
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1692
		local ____useVariant_90 -- 1697
		if useVariant then -- 1697
			local ____temp_89 = #variants - 1 -- 1698
			local ____opt_87 = self.run.story.talents -- 1698
			____useVariant_90 = math.max( -- 1698
				0, -- 1698
				math.min(____temp_89, ____opt_87 and ____opt_87.variant or 0) -- 1698
			) -- 1698
		else -- 1698
			____useVariant_90 = 0 -- 1699
		end -- 1699
		local vIdx = ____useVariant_90 -- 1697
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1700
		local i = 0 -- 1701
		do -- 1701
			i = 0 -- 1702
			while i < #spawnList do -- 1702
				local sp = spawnList[i + 1] -- 1703
				local kind = sp.kind or "gunner" -- 1704
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1705
				local sx = useVariant and self.ox + sp.x or sp.x -- 1706
				local ____self_enemies_91 = self.enemies -- 1706
				____self_enemies_91[#____self_enemies_91 + 1] = { -- 1707
					x = sx, -- 1708
					y = sp.y, -- 1708
					depth = sp.depth, -- 1708
					w = 26, -- 1708
					h = sp.h, -- 1708
					alive = true, -- 1708
					hitT = 0, -- 1708
					warnT = 0, -- 1708
					fireCd = 40, -- 1708
					kind = kind, -- 1709
					shieldHp = hp, -- 1709
					shieldHpMax = hp, -- 1709
					drop = sp.drop or "none", -- 1709
					homeX = sx, -- 1710
					swingT = 0, -- 1710
					awake = false, -- 1710
					squad = i -- 1710
				} -- 1710
				i = i + 1 -- 1702
			end -- 1702
		end -- 1702
		return -- 1713
	end -- 1713
	if self.room.key == "checkpoint" then -- 1713
		local ____self_enemies_92 = self.enemies -- 1713
		____self_enemies_92[#____self_enemies_92 + 1] = { -- 1716
			x = self.ox + 430, -- 1716
			y = 0, -- 1716
			w = 26, -- 1716
			h = 84, -- 1716
			alive = true, -- 1716
			hitT = 0, -- 1716
			warnT = 0, -- 1716
			fireCd = 0 -- 1716
		} -- 1716
		local ____self_enemies_93 = self.enemies -- 1716
		____self_enemies_93[#____self_enemies_93 + 1] = { -- 1717
			x = self.ox + 505, -- 1717
			y = 0, -- 1717
			w = 26, -- 1717
			h = 84, -- 1717
			alive = true, -- 1717
			hitT = 0, -- 1717
			warnT = 0, -- 1717
			fireCd = 0 -- 1717
		} -- 1717
		return -- 1718
	end -- 1718
	if self.room.key == "street" then -- 1718
		local ____self_enemies_94 = self.enemies -- 1718
		____self_enemies_94[#____self_enemies_94 + 1] = { -- 1722
			x = self.ox + 340, -- 1722
			y = 0, -- 1722
			w = 26, -- 1722
			h = 84, -- 1722
			alive = true, -- 1722
			hitT = 0, -- 1722
			warnT = 0, -- 1722
			fireCd = 0 -- 1722
		} -- 1722
		local ____self_enemies_95 = self.enemies -- 1722
		____self_enemies_95[#____self_enemies_95 + 1] = { -- 1723
			x = self.ox + 560, -- 1723
			y = 0, -- 1723
			w = 26, -- 1723
			h = 84, -- 1723
			alive = true, -- 1723
			hitT = 0, -- 1723
			warnT = 0, -- 1723
			fireCd = 0 -- 1723
		} -- 1723
	end -- 1723
end -- 1688
function Play.prototype.emit(self, name, data) -- 1729
	local ____self_events_96 = self.events -- 1729
	____self_events_96[#____self_events_96 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1730
	self.eventSeq = self.eventSeq + 1 -- 1731
	if #self.events > 256 then -- 1731
		table.remove(self.events, 1) -- 1733
	end -- 1733
end -- 1729
function Play.prototype.drainEvents(self) -- 1741
	local out = self.events -- 1742
	self.events = {} -- 1743
	return out -- 1744
end -- 1741
function Play.prototype.adoptEvents(self, events) -- 1753
	if #events == 0 then -- 1753
		return -- 1755
	end -- 1755
	local keep = {} -- 1757
	local i = 0 -- 1758
	do -- 1758
		i = 0 -- 1759
		while i < #events do -- 1759
			do -- 1759
				local e = events[i + 1] -- 1760
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1760
					goto __continue195 -- 1762
				end -- 1762
				keep[#keep + 1] = e -- 1764
			end -- 1764
			::__continue195:: -- 1764
			i = i + 1 -- 1759
		end -- 1759
	end -- 1759
	if #keep == 0 then -- 1759
		return -- 1767
	end -- 1767
	self.events = __TS__ArrayConcat(keep, self.events) -- 1769
	do -- 1769
		i = 0 -- 1770
		while i < #self.events do -- 1770
			self.events[i + 1].seq = i -- 1771
			i = i + 1 -- 1770
		end -- 1770
	end -- 1770
	self.eventSeq = #self.events -- 1773
end -- 1753
function Play.prototype.talentRank(self, talent) -- 1776
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1776
		return self.run.story.talents.ranks[talent] or 0 -- 1778
	end -- 1778
	return 0 -- 1780
end -- 1776
function Play.prototype.reloadNeedTicks(self) -- 1784
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1785
end -- 1784
function Play.prototype.getStoryTalentOffers(self) -- 1789
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1789
		return {} -- 1791
	end -- 1791
	local st = self.run.story.talents -- 1793
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1794
end -- 1789
function Play.prototype.getStoryTalentRanks(self) -- 1798
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1798
		return nil -- 1800
	end -- 1800
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1802
end -- 1798
function Play.prototype.getEscortAttempt(self) -- 1806
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1807
end -- 1806
function Play.prototype.chooseTalent(self, slot) -- 1810
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1810
		return false -- 1812
	end -- 1812
	local st = self.run.story.talents -- 1814
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1815
	if st == nil or talent == nil then -- 1815
		return false -- 1817
	end -- 1817
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1819
	st.offers = {} -- 1820
	self.talentModalActive = false -- 1821
	local extraMsg = "" -- 1822
	if talent == "vitality" then -- 1822
		self.maxHp = self.maxHp + 1 -- 1824
		self.hp = self.hp + 1 -- 1825
		self.run.story.maxHp = self.maxHp -- 1826
		self.run.story.hp = self.hp -- 1827
	elseif talent == "salvage" then -- 1827
		local inv = self.run.inventory -- 1829
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1829
			inv.wood = inv.wood + 1 -- 1831
			extraMsg = " · 得木纹筹×1" -- 1832
		else -- 1832
			inv.bell = inv.bell + 1 -- 1834
			extraMsg = " · 得铃纹筹×1" -- 1835
		end -- 1835
		self:syncCraftBench() -- 1837
	end -- 1837
	self.sessionDirty = true -- 1839
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1840
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1841
	return true -- 1842
end -- 1810
function Play.prototype.beginReload(self) -- 1849
	self.reloadT = self:reloadTicks() -- 1850
	local camp = self.room.campaign -- 1851
	if camp ~= nil and camp.reloadPuzzle == true then -- 1851
		self:openReloadPuzzle() -- 1853
	end -- 1853
end -- 1849
function Play.prototype.openReloadPuzzle(self) -- 1858
	self.jumpBufT = 0 -- 1859
	self.reloadOpen = true -- 1860
	self.reloadAnswerTicks = 0 -- 1861
	self.reloadWorldTicks = 0 -- 1862
	self.reloadPath = {RELOAD_START} -- 1863
	self.reloadPendingEffect = "" -- 1864
	self.reloadTryCount = self.reloadTryCount + 1 -- 1865
	self:emit( -- 1866
		"reloadOpen", -- 1866
		{ -- 1866
			tryCount = self.reloadTryCount, -- 1866
			needTicks = self:reloadNeedTicks() -- 1866
		} -- 1866
	) -- 1866
end -- 1858
function Play.prototype.closeReloadPuzzle(self) -- 1870
	self.reloadOpen = false -- 1871
	self.reloadAnswerTicks = 0 -- 1872
	self.reloadWorldTicks = 0 -- 1873
	self.reloadPath = {RELOAD_START} -- 1874
	self.reloadPendingEffect = "" -- 1875
end -- 1870
function Play.prototype.reloadTapNode(self, node) -- 1882
	if not self.reloadOpen then -- 1882
		return -- 1884
	end -- 1884
	local path = self.reloadPath -- 1886
	local last = path[#path] -- 1887
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1887
		self.reloadPath = {RELOAD_START} -- 1889
		self:emit("reloadInvalid", {node = node, at = last}) -- 1890
		return -- 1891
	end -- 1891
	path[#path + 1] = node -- 1893
	if node ~= RELOAD_TARGET then -- 1893
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1895
		return -- 1896
	end -- 1896
	if not reloadPathValid(path) then -- 1896
		self.reloadPath = {RELOAD_START} -- 1899
		self:emit("reloadInvalid", {node = node, at = last}) -- 1900
		return -- 1901
	end -- 1901
	self.reloadPendingEffect = reloadEffectOf(path) -- 1903
	self.reloadOpen = false -- 1904
	self.reloadT = 0 -- 1905
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1906
	self:flashSet( -- 1909
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1909
		1.4 -- 1909
	) -- 1909
end -- 1882
function Play.prototype.consumeReloadEffect(self) -- 1913
	local e = self.reloadPendingEffect -- 1914
	if e ~= "" then -- 1914
		self.reloadPendingEffect = "" -- 1916
	end -- 1916
	return e -- 1918
end -- 1913
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1925
	if count == nil then -- 1925
		count = 1 -- 1925
	end -- 1925
	if delayTicks == nil then -- 1925
		delayTicks = 60 -- 1925
	end -- 1925
	local best = -1 -- 1926
	local bestD = 1000000000 -- 1927
	local i = 0 -- 1928
	local woken = {} -- 1929
	local n = 0 -- 1930
	while n < count do -- 1930
		best = -1 -- 1932
		bestD = 1000000000 -- 1933
		do -- 1933
			i = 0 -- 1934
			while i < #self.enemies do -- 1934
				do -- 1934
					if woken[i] == true then -- 1934
						goto __continue229 -- 1936
					end -- 1936
					local e = self.enemies[i + 1] -- 1938
					if not e.alive then -- 1938
						goto __continue229 -- 1940
					end -- 1940
					local d = math.abs(e.x - from.x) -- 1942
					if d < bestD then -- 1942
						bestD = d -- 1944
						best = i -- 1945
					end -- 1945
				end -- 1945
				::__continue229:: -- 1945
				i = i + 1 -- 1934
			end -- 1934
		end -- 1934
		if best < 0 then -- 1934
			break -- 1949
		end -- 1949
		woken[best] = true -- 1951
		local e = self.enemies[best + 1] -- 1952
		e.awake = true -- 1953
		e.warnT = 0 -- 1954
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1955
		n = n + 1 -- 1956
	end -- 1956
	if n == 0 then -- 1956
		return -- 1959
	end -- 1959
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1961
end -- 1925
function Play.prototype.reloadTicks(self) -- 1964
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1965
end -- 1964
function Play.prototype.update(self, dt, input) -- 1968
	self:syncCraftBench() -- 1969
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1969
		self:closeCraftBench() -- 1971
		return -- 1972
	end -- 1972
	if input.pause.pressed then -- 1972
		self.paused = not self.paused -- 1975
	end -- 1975
	if self.flashT > 0 then -- 1975
		self.flashT = self.flashT - dt -- 1978
		if self.flashT <= 0 then -- 1978
			self.flash = "" -- 1980
		end -- 1980
	end -- 1980
	if self.traceT > 0 then -- 1980
		self.traceT = self.traceT - dt -- 1984
		if self.traceT <= 0 then -- 1984
			self.trace = nil -- 1986
		end -- 1986
	end -- 1986
	if self.paused then -- 1986
		self:updateCamera(dt) -- 1990
		return -- 1991
	end -- 1991
	if self.escortFailed then -- 1991
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1995
		self:updateCamera(dt) -- 1996
		return -- 1997
	end -- 1997
	if self.craftBench.active then -- 1997
		self:updateCamera(dt) -- 2002
		return -- 2003
	end -- 2003
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2003
		self:updateCamera(dt) -- 2007
		return -- 2008
	end -- 2008
	if self.reloadOpen then -- 2008
		local needTicks = self:reloadNeedTicks() -- 2014
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2015
		if self.reloadAnswerTicks > needTicks then -- 2015
			self.reloadOpen = false -- 2017
			self.reloadPendingEffect = "" -- 2018
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2019
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2020
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2020
			self:updateCamera(dt) -- 2022
			return -- 2023
		else -- 2023
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2025
		end -- 2025
	end -- 2025
	self.ticks = self.ticks + 1 -- 2029
	if self.invulnT > 0 then -- 2029
		self.invulnT = self.invulnT - 1 -- 2033
	end -- 2033
	if self.isCampaign then -- 2033
		local ____self_run_97, ____ticks_98 = self.run, "ticks" -- 2033
		____self_run_97[____ticks_98] = ____self_run_97[____ticks_98] + 1 -- 2036
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2037
	end -- 2037
	local p = self.player -- 2039
	self:stepPlayer(p, dt, input) -- 2040
	self:refreshCover(p, input) -- 2042
	if self.carryOn then -- 2042
		self:carryPose() -- 2044
	end -- 2044
	if self.isCampaign then -- 2044
		self:stepCampaign(dt, input) -- 2047
		if not self.carryOn then -- 2047
			self:stepCampaignPartner(dt) -- 2049
		end -- 2049
	end -- 2049
	self:stepEnemies(dt, input) -- 2054
	if not self.isCampaign then -- 2054
		self:stepStory(dt, input) -- 2056
		self:stepEscort(dt, input) -- 2057
		self:stepVillage(dt, input) -- 2058
		self:stepChase(dt, input) -- 2059
		self:stepInteract(dt, input) -- 2060
	end -- 2060
	self:updateGate() -- 2062
	if self.tutorialDirector ~= nil then -- 2062
		self.tutorialDirector:update(self, dt) -- 2064
	end -- 2064
	self:updateCamera(dt) -- 2066
	self:syncStory() -- 2068
end -- 1968
function Play.prototype.isEnemyLineClear(self, index) -- 2072
	local e = self.enemies[index + 1] -- 2073
	if e == nil or not e.alive then -- 2073
		return false -- 2075
	end -- 2075
	if self.reloadPendingEffect == "light" then -- 2075
		return true -- 2078
	end -- 2078
	local a = self.player -- 2080
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2081
	local muzzleY = a.y + a.h * 0.72 -- 2082
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2083
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2084
	local tx = e.x -- 2085
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2086
	local targetDepth = e.depth or 0 -- 2087
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2088
	local dx = tx - ox -- 2089
	local dy = ty - oy -- 2090
	local dist = math.sqrt(dx * dx + dy * dy) -- 2091
	if dist < 1 then -- 2091
		return true -- 2093
	end -- 2093
	local ndx = dx / dist -- 2095
	local ndy = dy / dist -- 2096
	local dDepth = (targetDepth - a.depth) / dist -- 2097
	local solid = self:raycastSolid({ -- 2098
		x = ox, -- 2099
		y = muzzleY, -- 2100
		dx = ndx, -- 2101
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2102
		depth = a.depth, -- 2103
		dDepth = dDepth -- 2104
	}) -- 2104
	return solid.t < 0 or solid.t >= dist - 8 -- 2106
end -- 2072
function Play.prototype.isUnderLowCeiling(self) -- 2110
	return self.childMode and self:needsCrouch(self.player) -- 2111
end -- 2110
function Play.prototype.canUseAmmoPack(self) -- 2115
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2116
end -- 2115
function Play.prototype.useAmmoPack(self) -- 2121
	if not self:canUseAmmoPack() then -- 2121
		return false -- 2123
	end -- 2123
	local inv = self.run.inventory -- 2125
	self.reloadT = 0 -- 2126
	self:closeReloadPuzzle() -- 2127
	inv.ammo = inv.ammo - 1 -- 2128
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2129
	self:log("用备用弹包") -- 2130
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2131
	return true -- 2132
end -- 2121
function Play.prototype.needsCrouch(self, a) -- 2136
	for ____, box in ipairs(self.boxes) do -- 2137
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2137
			return true -- 2142
		end -- 2142
	end -- 2142
	return false -- 2145
end -- 2136
function Play.prototype.coverAt(self, a) -- 2152
	local best = nil -- 2153
	local bestGap = 24 -- 2154
	local half = a.w / 2 -- 2155
	local i = 0 -- 2156
	do -- 2156
		i = 0 -- 2157
		while i < #self.boxes do -- 2157
			do -- 2157
				local b = self.boxes[i + 1] -- 2158
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2158
					goto __continue272 -- 2160
				end -- 2160
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2160
					goto __continue272 -- 2163
				end -- 2163
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2165
				if gap < bestGap then -- 2165
					bestGap = gap -- 2167
					best = b -- 2168
				end -- 2168
			end -- 2168
			::__continue272:: -- 2168
			i = i + 1 -- 2157
		end -- 2157
	end -- 2157
	return best -- 2171
end -- 2152
function Play.prototype.nearCover(self, a) -- 2174
	return self:coverAt(a) ~= nil -- 2175
end -- 2174
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2179
	if enemy == nil then -- 2179
		return false -- 2181
	end -- 2181
	local fromRight = enemy.x >= a.x -- 2183
	local edge = fromRight and b.x0 or b.x1 -- 2184
	local ____fromRight_99 -- 2185
	if fromRight then -- 2185
		____fromRight_99 = edge >= a.x - 0.001 and edge <= enemy.x -- 2185
	else -- 2185
		____fromRight_99 = edge <= a.x + 0.001 and edge >= enemy.x -- 2186
	end -- 2186
	local between = ____fromRight_99 -- 2185
	local separation = enemy.x - a.x -- 2187
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2188
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2189
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2190
end -- 2179
function Play.prototype.nearestEnemy(self, a) -- 2193
	local best -- 2194
	local bestD = 1000000000 -- 2195
	local i = 0 -- 2196
	do -- 2196
		i = 0 -- 2197
		while i < #self.enemies do -- 2197
			do -- 2197
				local e = self.enemies[i + 1] -- 2198
				if not e.alive then -- 2198
					goto __continue281 -- 2200
				end -- 2200
				local d = math.abs(e.x - a.x) -- 2202
				if d < bestD then -- 2202
					bestD = d -- 2204
					best = e -- 2205
				end -- 2205
			end -- 2205
			::__continue281:: -- 2205
			i = i + 1 -- 2197
		end -- 2197
	end -- 2197
	return best -- 2208
end -- 2193
function Play.prototype.refreshCover(self, a, input) -- 2212
	if self.childMode then -- 2212
		self.coverNear = false -- 2214
		self.coverHug = false -- 2215
		self.coverEntity = "" -- 2216
		self.coverBlocking = false -- 2217
		a.covered = false -- 2218
		return -- 2219
	end -- 2219
	local b = self:coverAt(a) -- 2221
	self.coverNear = b ~= nil -- 2222
	a.covered = self.coverNear and input.cover.held -- 2223
	self.coverHug = a.covered -- 2224
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2225
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2226
		b, -- 2226
		a, -- 2226
		self:nearestEnemy(a) -- 2226
	) -- 2226
end -- 2212
function Play.prototype.cartHandleInReach(self, a) -- 2230
	if a == nil then -- 2230
		a = self.player -- 2230
	end -- 2230
	local c = self.room.cart -- 2231
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2231
		return false -- 2233
	end -- 2233
	local handleX = self.cartAxle + c.handleOffset -- 2235
	local ____table_childMode_100 -- 2236
	if self.childMode then -- 2236
		____table_childMode_100 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2237
	else -- 2237
		____table_childMode_100 = inReachDepth(a.depth, c.depth or 0) -- 2238
	end -- 2238
	local depthOk = ____table_childMode_100 -- 2236
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2239
end -- 2230
function Play.prototype.nearLowLedge(self, a, facing) -- 2244
	if facing == nil then -- 2244
		facing = a.facing -- 2244
	end -- 2244
	local reach = 26 -- 2245
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2246
	local x1 = x0 + reach -- 2247
	local i = 0 -- 2248
	do -- 2248
		i = 0 -- 2249
		while i < #self.boxes do -- 2249
			do -- 2249
				local b = self.boxes[i + 1] -- 2250
				if b.passable or b.broken or b.hidden or b.soft then -- 2250
					goto __continue290 -- 2251
				end -- 2251
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2251
					goto __continue290 -- 2253
				end -- 2253
				local rise = b.y1 - a.y -- 2255
				if rise > 0 and rise <= LEDGE_RISE then -- 2255
					return true -- 2257
				end -- 2257
			end -- 2257
			::__continue290:: -- 2257
			i = i + 1 -- 2249
		end -- 2249
	end -- 2249
	return false -- 2260
end -- 2244
function Play.prototype.stepPlayer(self, a, dt, input) -- 2263
	a.depthSpeed = 0 -- 2264
	if not a.alive then -- 2264
		return -- 2266
	end -- 2266
	local isChild = self.childMode -- 2268
	local lowArch = isChild and self:needsCrouch(a) -- 2270
	if self:storyLocked() then -- 2270
		a.vx = 0 -- 2273
		a.crouch = isChild and lowArch -- 2274
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2275
		self.coyoteT = 0 -- 2276
		self.jumpBufT = 0 -- 2277
		self.playerJumped = false -- 2278
		self.jumpCutActive = false -- 2279
		self:fallY(a, dt) -- 2280
		return -- 2281
	end -- 2281
	if not isChild and self.escort.state == "calming" then -- 2281
		a.crouch = false -- 2285
		a.h = SOLDIER_H -- 2286
		a.vx = 0 -- 2287
		self.coyoteT = 0 -- 2288
		self.jumpBufT = 0 -- 2289
		self.playerJumped = false -- 2290
		self.jumpCutActive = false -- 2291
		self:fallY(a, dt) -- 2292
		return -- 2293
	end -- 2293
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2295
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2296
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2297
	local nearCover = not isChild and self:nearCover(a) -- 2298
	a.covered = nearCover and input.cover.held -- 2299
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2301
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2302
	if a.onGround then -- 2302
		self.coyoteT = 0.09 -- 2306
		self.playerJumped = false -- 2307
		self.jumpCutActive = false -- 2308
	else -- 2308
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2310
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2310
			self.jumpCutActive = true -- 2312
		end -- 2312
	end -- 2312
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2312
		self.jumpBufT = 0 -- 2316
	elseif input.jump.pressed then -- 2316
		self.jumpBufT = 0.1 -- 2318
		self.bufferedJumpReleased = input.jump.released -- 2319
	else -- 2319
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2321
		if self.jumpBufT > 0 and input.jump.released then -- 2321
			self.bufferedJumpReleased = true -- 2322
		end -- 2322
	end -- 2322
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2322
		a.rollT = 0 -- 2327
	end -- 2327
	if a.rollT > 0 then -- 2327
		if a.rollT <= 0.075 then -- 2327
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2327
				a.rollT = 0 -- 2331
				self.jumpBufT = 0 -- 2332
				self:shoot(a) -- 2333
				return -- 2334
			end -- 2334
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2334
				a.rollT = 0 -- 2337
				a.vy = SOLDIER_JUMP -- 2338
				a.onGround = false -- 2339
				self.coyoteT = 0 -- 2340
				self.jumpBufT = 0 -- 2341
				self.playerJumped = true -- 2342
				self.jumpCutActive = self.bufferedJumpReleased -- 2343
				self:flashSet("翻上去", 0.3) -- 2344
				return -- 2345
			end -- 2345
		end -- 2345
		local rollStep = math.min(dt, a.rollT) -- 2348
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2349
		local curveMul = 1.28 - 0.56 * progress -- 2350
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2351
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2352
		a.vx = a.facing * rollSpd * curveMul -- 2353
		self:slideX(a, a.vx * rollStep) -- 2354
		self:fallY(a, dt, true) -- 2355
		if a.rollT <= 0 then -- 2355
			self:flashSet("翻滚结束", 0.5) -- 2357
		end -- 2357
		return -- 2359
	end -- 2359
	if not isChild and self.jumpBufT > 0 then -- 2359
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2363
		local vault = self:nearLowLedge(a, facing) -- 2364
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2365
		if canVault then -- 2365
			a.facing = facing -- 2367
			self.jumpBufT = 0 -- 2368
			a.vy = SOLDIER_JUMP -- 2369
			a.onGround = false -- 2370
			self.coyoteT = 0 -- 2371
			self.playerJumped = true -- 2372
			self.jumpCutActive = self.bufferedJumpReleased -- 2373
			self:flashSet("翻上去", 0.3) -- 2374
			return -- 2375
		end -- 2375
		if a.onGround then -- 2375
			a.facing = facing -- 2378
			self.jumpBufT = 0 -- 2379
			a.rollT = ROLL_TIME -- 2380
			self:flashSet("翻滚", 0.3) -- 2381
			return -- 2382
		end -- 2382
	end -- 2382
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2386
	if isChild then -- 2386
		if input.cover.held then -- 2386
			speed = CHILD_SLOW -- 2389
		end -- 2389
		if a.crouch then -- 2389
			speed = CHILD_SLOW -- 2392
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2392
			speed = CHILD_SPEED * 1.22 -- 2396
		end -- 2396
	else -- 2396
		if self:isEscortRoom() then -- 2396
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2400
		end -- 2400
		if a.covered then -- 2400
			speed = speed * 0.45 -- 2403
		end -- 2403
	end -- 2403
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2408
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2409
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2411
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2412
	if dir ~= 0 then -- 2412
		a.facing = dir > 0 and 1 or -1 -- 2414
	end -- 2414
	local targetVx = dir * speed * diagonal -- 2417
	if handsBusy then -- 2417
		a.vx = 0 -- 2419
	elseif dir ~= 0 then -- 2419
		local reversing = a.vx * targetVx < -1 -- 2421
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2422
		local maxStep = speed / rampTime * dt -- 2423
		local diffVx = targetVx - a.vx -- 2424
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2425
	else -- 2425
		local stopTime = a.onGround and 0.04 or 0.08 -- 2427
		local maxDecel = speed / stopTime * dt -- 2428
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2429
	end -- 2429
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2433
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2433
		a.vy = CHILD_JUMP -- 2435
		a.onGround = false -- 2436
		self.coyoteT = 0 -- 2437
		self.jumpBufT = 0 -- 2438
		self.playerJumped = true -- 2439
		self.jumpCutActive = self.bufferedJumpReleased -- 2440
		self:flashSet("跳", 0.25) -- 2441
	end -- 2441
	local previousDepth = a.depth -- 2445
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2446
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2447
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2448
	self:slideX(a, a.vx * dt) -- 2449
	self:fallY(a, dt, true) -- 2450
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2450
		self:shoot(a) -- 2454
	end -- 2454
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2457
	local ____temp_103 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2458
	if ____temp_103 then -- 2458
		local ____opt_101 = self.room.campaign -- 2458
		____temp_103 = (____opt_101 and ____opt_101.reloadPuzzle) == true -- 2458
	end -- 2458
	if ____temp_103 and wantManualReload then -- 2458
		input.uiRightPressed = false -- 2460
		self:beginReload() -- 2461
	end -- 2461
end -- 2263
function Play.prototype.stepPartner(self, p, dt) -- 2466
	local a = self.partner -- 2467
	if not a.alive then -- 2467
		return -- 2469
	end -- 2469
	a.crouch = false -- 2471
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2472
	a.vx = 0 -- 2473
	a.depthSpeed = 0 -- 2474
	self:fallY(a, dt) -- 2475
end -- 2466
function Play.prototype.stepEscort(self, dt, input) -- 2482
	local a = self.partner -- 2483
	a.depthSpeed = 0 -- 2484
	if not a.alive then -- 2484
		return -- 2486
	end -- 2486
	if self.room.key == "gatepath" then -- 2486
		if self.carryOn then -- 2486
			return -- 2491
		end -- 2491
		local p = self.player -- 2494
		a.depth = p.depth -- 2495
		a.facing = p.facing -- 2496
		a.crouch = false -- 2497
		a.h = CHILD_H -- 2498
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2499
		a.y = p.y -- 2500
		a.vy = 0 -- 2501
		a.vx = p.vx -- 2502
		a.onGround = p.onGround -- 2503
		return -- 2504
	end -- 2504
	if not self:escortOn() then -- 2504
		a.vx = 0 -- 2507
		self:fallY(a, dt) -- 2508
		return -- 2509
	end -- 2509
	local p = self.player -- 2511
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2512
	local hadKnock1 = self.escort.knock1 -- 2513
	local hadKnock2 = self.escort.knock2 -- 2514
	self.calmConsumed = self.escort:update( -- 2515
		input, -- 2515
		p.x, -- 2515
		p.facing, -- 2515
		a.x, -- 2515
		dist -- 2515
	) -- 2515
	if not hadKnock1 and self.escort.knock1 then -- 2515
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2518
	end -- 2518
	if not hadKnock2 and self.escort.knock2 then -- 2518
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2521
	end -- 2521
	a.crouch = self.escort.crouchPose -- 2523
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2524
	if not self.escort.stopped then -- 2524
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2526
		local previousDepth = a.depth -- 2527
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2528
		local distance = math.max( -- 2529
			-travel, -- 2529
			math.min(travel, targetDepth - previousDepth) -- 2529
		) -- 2529
		self:slideDepth(a, distance) -- 2530
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2531
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2531
			a.vy = CHILD_JUMP -- 2533
			a.onGround = false -- 2534
		end -- 2534
	end -- 2534
	local dir = self.escort:moveDir(a.x) -- 2537
	a.vx = dir * CHILD_SPEED -- 2538
	if dir ~= 0 then -- 2538
		a.facing = dir -- 2540
		local before = a.x -- 2541
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2542
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2542
			a.vy = CHILD_JUMP -- 2545
			a.onGround = false -- 2546
		end -- 2546
	end -- 2546
	self:fallY(a, dt) -- 2549
end -- 2482
function Play.prototype.escortOn(self) -- 2553
	if self.room.key == "tutorial" then -- 2553
		return not self.childMode -- 2555
	end -- 2555
	if self.room.key == "checkpoint" then -- 2555
		return true -- 2558
	end -- 2558
	if self.room.key == "gatepath" then -- 2558
		return true -- 2561
	end -- 2561
	if self.room.key == "prologue" then -- 2561
		return self.phase == "prologue-follow" -- 2564
	end -- 2564
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2564
		return true -- 2568
	end -- 2568
	return self.room.key == "street" -- 2570
end -- 2553
function Play.prototype.storyLocked(self) -- 2574
	if self.caughtT > 0 then -- 2574
		return true -- 2576
	end -- 2576
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2576
		return true -- 2580
	end -- 2580
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2580
		return true -- 2583
	end -- 2583
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2583
		return true -- 2586
	end -- 2586
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2586
		return true -- 2589
	end -- 2589
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2589
		return true -- 2592
	end -- 2592
	if self.craftBench.active then -- 2592
		return true -- 2596
	end -- 2596
	return false -- 2598
end -- 2574
function Play.prototype.swapToChild(self, x) -- 2602
	local tmp = self.player -- 2603
	self.player = self.partner -- 2604
	self.partner = tmp -- 2605
	self.childMode = true -- 2606
	self.player.alive = true -- 2607
	self.player.x = self.ox + x -- 2608
	self.player.y = 0 -- 2609
	self.player.depth = 0 -- 2610
	self.player.depthSpeed = 0 -- 2611
	self.player.vy = 0 -- 2612
	self.player.vx = 0 -- 2613
	self.player.onGround = true -- 2614
	self.player.crouch = false -- 2615
	self.player.h = CHILD_H -- 2616
	self.player.facing = 1 -- 2617
	self.player.rollT = 0 -- 2618
	self.coyoteT = 0 -- 2619
	self.jumpBufT = 0 -- 2620
	self.playerJumped = false -- 2621
	self.jumpCutActive = false -- 2622
	self.partner.alive = true -- 2623
	self.cam.x = self.player.x -- 2624
end -- 2602
function Play.prototype.swapToSoldier(self, x, childX) -- 2628
	local tmp = self.player -- 2629
	self.player = self.partner -- 2630
	self.partner = tmp -- 2631
	self.childMode = false -- 2632
	self.player.alive = true -- 2633
	self.player.x = self.ox + x -- 2634
	self.player.y = 0 -- 2635
	self.player.depth = 0 -- 2636
	self.player.depthSpeed = 0 -- 2637
	self.player.vy = 0 -- 2638
	self.player.vx = 0 -- 2639
	self.player.onGround = true -- 2640
	self.player.crouch = false -- 2641
	self.player.h = SOLDIER_H -- 2642
	self.player.facing = 1 -- 2643
	self.player.rollT = 0 -- 2644
	self.coyoteT = 0 -- 2645
	self.jumpBufT = 0 -- 2646
	self.playerJumped = false -- 2647
	self.jumpCutActive = false -- 2648
	self.partner.alive = true -- 2649
	self.partner.x = self.ox + childX -- 2650
	self.partner.y = 0 -- 2651
	self.partner.depth = 0 -- 2652
	self.partner.depthSpeed = 0 -- 2653
	self.partner.vx = 0 -- 2654
	self.partner.vy = 0 -- 2655
	self.partner.onGround = true -- 2656
	self.partner.crouch = true -- 2657
	self.partner.h = CHILD_CROUCH_H -- 2658
	self.cam.x = self.player.x -- 2659
end -- 2628
function Play.prototype.stepStory(self, dt, input) -- 2663
	if self.room.key == "prologue" then -- 2663
		self:stepPrologue(dt, input) -- 2665
	elseif self.room.key == "street" then -- 2665
		self:stepStreet(dt, input) -- 2667
	elseif self.room.key == "gate" then -- 2667
		self:stepGate(dt, input) -- 2669
	elseif self.room.key == "gatepath" then -- 2669
		self:stepGatePath() -- 2671
	elseif self.room.key == "tower" then -- 2671
		self:stepTower(dt, input) -- 2673
	elseif self.room.key == "museum" then -- 2673
		self:stepMuseum(dt, input) -- 2675
	end -- 2675
end -- 2663
function Play.prototype.canPersistProgress(self) -- 2681
	return not self.isCampaign and self.run.source == "official" -- 2682
end -- 2681
function Play.prototype.wellWindow(self) -- 2686
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2687
end -- 2686
function Play.prototype.nearWell(self) -- 2692
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2693
end -- 2692
function Play.prototype.pickWell(self) -- 2701
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2701
		return false -- 2703
	end -- 2703
	self.phase = "prologue-well" -- 2705
	self.phaseTick = 0 -- 2706
	self.wellOpen = false -- 2707
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2708
	self:log("旧井拾取") -- 2709
	return true -- 2710
end -- 2701
function Play.prototype.stepPrologue(self, dt, input) -- 2713
	local child = self.partner -- 2714
	if self.museumReturn then -- 2714
		self.museumReturn = false -- 2717
		self.phase = "prologue-wait" -- 2718
		self.phaseTick = 0 -- 2719
		self.player.x = self.ox + 260 -- 2720
		self.player.y = 0 -- 2721
		self.player.depth = 0 -- 2722
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2723
	end -- 2723
	if self.phase == "prologue-wake" then -- 2723
		self.introTick = self.introTick + 1 -- 2727
		if self.introTick == 60 then -- 2727
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2729
		end -- 2729
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2729
			self.phase = "prologue-shadow" -- 2732
			self.introTick = 0 -- 2733
			self:flashSet("门缝里两道影子", 1.2) -- 2734
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2735
		end -- 2735
		return -- 2737
	end -- 2737
	if self.phase == "prologue-shadow" then -- 2737
		self.introTick = self.introTick + 1 -- 2740
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2740
			self.phase = "prologue-escape" -- 2743
			self.introTick = 0 -- 2744
			self.escapeRemaining = self.escapeDuration -- 2745
			self.escapeRetryCount = 0 -- 2746
			self:swapToChild(100) -- 2747
			self:flashSet( -- 2748
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2748
				1.6 -- 2748
			) -- 2748
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2749
		end -- 2749
		return -- 2753
	end -- 2753
	if self.phase == "prologue-escape" then -- 2753
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2756
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2756
			self.phase = "prologue-hide" -- 2759
			self.introTick = 0 -- 2760
			self.player.vx = 0 -- 2761
			self.player.crouch = true -- 2762
			self.player.h = CHILD_CROUCH_H -- 2763
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2764
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2765
			return -- 2769
		end -- 2769
		if self.escapeRemaining <= 0 then -- 2769
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2773
			self.player.x = self.ox + 100 -- 2774
			self.player.y = 0 -- 2775
			self.player.depth = 0 -- 2776
			self.player.vx = 0 -- 2777
			self.player.vy = 0 -- 2778
			self.escapeRemaining = self.escapeDuration -- 2779
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2780
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2781
			return -- 2782
		end -- 2782
		return -- 2784
	end -- 2784
	if self.phase == "prologue-hide" then -- 2784
		self.introTick = self.introTick + 1 -- 2787
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2787
			self.phase = "prologue-wait" -- 2790
			self.phaseTick = 0 -- 2791
			self.introTick = 0 -- 2792
			self:swapToSoldier(260, 300) -- 2793
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2794
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2795
		end -- 2795
		return -- 2797
	end -- 2797
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2800
	if self.phase == "prologue-wait" then -- 2800
		child.crouch = true -- 2802
		child.h = CHILD_CROUCH_H -- 2803
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2803
			self:pickWell() -- 2805
			return -- 2806
		end -- 2806
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2806
			self.archive.museumPhase = "well_reflect" -- 2811
			self.archiveDirty = true -- 2812
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2813
			return -- 2814
		end -- 2814
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2816
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2818
		if near and input.interact.pressed then -- 2818
			self.phase = "prologue-give" -- 2820
			self.phaseTick = 0 -- 2821
			self:flashSet("递出针套", 1) -- 2822
		end -- 2822
		return -- 2824
	end -- 2824
	if self.phase == "prologue-well" then -- 2824
		self.phaseTick = self.phaseTick + 1 -- 2828
		if self.phaseTick == 12 then -- 2828
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2830
		elseif self.phaseTick >= 30 then -- 2830
			self.phase = "prologue-wait" -- 2832
			self.phaseTick = 0 -- 2833
			self.wellTaken = true -- 2834
			self.wellOpen = false -- 2835
			self.run.archive.artifactOwned = true -- 2836
			self.archiveDirty = true -- 2837
			self:emit("artifactFound", { -- 2838
				x = self.ox + self.wellX, -- 2839
				y = 0, -- 2839
				room = "prologue", -- 2839
				once = true, -- 2839
				source = self.run.source -- 2840
			}) -- 2840
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2842
			self:log("井底取到时间穿梭器") -- 2843
		end -- 2843
		return -- 2845
	end -- 2845
	if self.phase == "prologue-give" then -- 2845
		self.phaseTick = self.phaseTick + 1 -- 2848
		if self.phaseTick == 36 then -- 2848
			self:flashSet("针套递过去", 0.9) -- 2850
		elseif self.phaseTick == 108 then -- 2850
			self:flashSet("纸条塞进针套", 1) -- 2852
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2852
			self.phase = "prologue-follow" -- 2854
			self.phaseTick = 0 -- 2855
			child.crouch = false -- 2856
			child.h = CHILD_H -- 2857
			self:flashSet("她跟上了", 1.2) -- 2858
		end -- 2858
		return -- 2860
	end -- 2860
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2860
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2864
		self:requestRoom(next, "序章跟到门口") -- 2865
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2866
	end -- 2866
end -- 2713
function Play.prototype.stepStreet(self, dt, input) -- 2871
	local p = self.player -- 2872
	local c = self.partner -- 2873
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2873
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2875
		self:requestRoom(next, "两人都到街尾") -- 2876
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2877
	end -- 2877
end -- 2871
function Play.prototype.spawnGateWave(self) -- 2881
	local ____self_104, ____gateSpawned_105 = self, "gateSpawned" -- 2881
	local ____self_gateSpawned_106 = ____self_104[____gateSpawned_105] -- 2881
	____self_104[____gateSpawned_105] = ____self_gateSpawned_106 + 1 -- 2882
	local idx = ____self_gateSpawned_106 -- 2882
	local enemy = { -- 2883
		x = self.ox + 620 + idx * 62, -- 2884
		y = 0, -- 2884
		w = 26, -- 2884
		h = 84, -- 2884
		alive = true, -- 2885
		hitT = 0, -- 2885
		warnT = 0, -- 2885
		fireCd = 90 + idx * 45 -- 2885
	} -- 2885
	local ____self_enemies_107 = self.enemies -- 2885
	____self_enemies_107[#____self_enemies_107 + 1] = enemy -- 2887
	return enemy -- 2888
end -- 2881
function Play.prototype.restoreGateSession(self, s) -- 2892
	local ____opt_108 = self.room.story -- 2892
	local g = ____opt_108 and ____opt_108.gate -- 2893
	if g == nil then -- 2893
		return -- 2894
	end -- 2894
	self.gateFailCount = s.gateFailCount or 0 -- 2895
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2895
		return -- 2896
	end -- 2896
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2897
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2898
	self.gateRestartArmed = not self.gateNeedConfirm -- 2899
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2899
		return -- 2900
	end -- 2900
	self.partner.x = g.waitX -- 2901
	if s.phase ~= "gate-hold" then -- 2901
		return -- 2902
	end -- 2902
	self.phase = "gate-hold" -- 2903
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2904
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2904
		local ____opt_110 = s.gateEnemies -- 2904
		local saved = ____opt_110 and ____opt_110[self.gateSpawned + 1] -- 2906
		local enemy = self:spawnGateWave() -- 2907
		if saved ~= nil then -- 2907
			enemy.x = math.max( -- 2910
				self.room.minX, -- 2910
				math.min(self.room.maxX, saved.x) -- 2910
			) -- 2910
			enemy.alive = saved.alive -- 2911
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2912
			enemy.fireCd = saved.fireCd -- 2913
		end -- 2913
	end -- 2913
end -- 2892
function Play.prototype.stepGate(self, dt, input) -- 2919
	local ____temp_112 -- 2920
	if self.room.story == nil then -- 2920
		____temp_112 = nil -- 2920
	else -- 2920
		____temp_112 = self.room.story.gate -- 2920
	end -- 2920
	local g = ____temp_112 -- 2920
	if g == nil then -- 2920
		return -- 2922
	end -- 2922
	local p = self.player -- 2924
	if self.phase == "gate-idle" then -- 2924
		local a = self.partner -- 2927
		local gap = g.waitX - a.x -- 2928
		if math.abs(gap) > 3 then -- 2928
			a.facing = gap > 0 and 1 or -1 -- 2930
			a.vx = a.facing * CHILD_SPEED -- 2931
			local beforeX = a.x -- 2932
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2933
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2933
				a.vy = CHILD_JUMP -- 2935
				a.onGround = false -- 2936
			end -- 2936
			self:fallY(a, dt) -- 2938
		else -- 2938
			a.vx = 0 -- 2940
			a.x = g.waitX -- 2941
		end -- 2941
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2944
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2945
		if self.gateNeedConfirm then -- 2945
			if not input.interact.held then -- 2945
				self.gateRestartArmed = true -- 2950
			end -- 2950
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2950
				self.gateNeedConfirm = false -- 2953
				self.gateRestartArmed = true -- 2954
				self.phase = "gate-hold" -- 2955
				self.gateTick = 0 -- 2956
				self.gateSpawned = 0 -- 2957
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2958
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2959
			end -- 2959
			return -- 2961
		end -- 2961
		if atWinch and atWait then -- 2961
			self.phase = "gate-hold" -- 2964
			self.gateTick = 0 -- 2965
			self.gateSpawned = 0 -- 2966
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2967
		end -- 2967
		return -- 2969
	end -- 2969
	if self.phase == "gate-hold" then -- 2969
		self.gateTick = self.gateTick + 1 -- 2972
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2972
			local idx = self.gateSpawned -- 2975
			self:spawnGateWave() -- 2976
			self:flashSet( -- 2977
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2977
				0.9 -- 2977
			) -- 2977
		end -- 2977
		if self.gateTick == 900 then -- 2977
			self:flashSet("棚布落下", 1) -- 2980
		elseif self.gateTick == 2100 then -- 2980
			self:flashSet("门底透进冷光了", 1) -- 2982
		end -- 2982
		if self.gateTick >= g.holdTicks then -- 2982
			self:captureGateBlood() -- 2987
			self.phase = "gate-send" -- 2988
			self.phaseTick = 0 -- 2989
			self.enemies = {} -- 2991
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2992
		end -- 2992
		return -- 2994
	end -- 2994
	if self.phase == "gate-send" then -- 2994
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2997
		if near and input.interact.pressed then -- 2997
			self:commitRoute() -- 3001
			self:swapToChild(g.doorX + 30) -- 3002
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3003
			self.phaseTick = 0 -- 3004
			self.countTick = 0 -- 3005
			self.countArmed = false -- 3007
			self.countPrevMove = input.moveX -- 3008
			self:flashSet("门开了 · 送她出去", 1.8) -- 3009
		end -- 3009
		return -- 3011
	end -- 3011
	if self.phase == "gate-farewell" then -- 3011
		self.phaseTick = self.phaseTick + 1 -- 3014
		self.countPrevMove = input.moveX -- 3015
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3015
			self.phase = "gate-count" -- 3017
			self.phaseTick = 0 -- 3018
			self.countTick = 0 -- 3019
			self.countArmed = false -- 3020
		end -- 3020
		return -- 3022
	end -- 3022
	if self.phase == "gate-count" then -- 3022
		self.countTick = self.countTick + 1 -- 3025
		if self.countTick == 360 then -- 3025
			self:flashSet("门关上", 0.9) -- 3027
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 3027
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3029
			if self.storyRoute == "soldier" then -- 3029
				self.phase = "gate-wait" -- 3035
				self.phaseTick = 0 -- 3036
				self.knocks = 1 -- 3037
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3038
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3040
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3041
			else -- 3041
				self:flashSet("数到二十", 2.2) -- 3043
			end -- 3043
		end -- 3043
		local prevMove = self.countPrevMove -- 3048
		self.countPrevMove = input.moveX -- 3049
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3049
			if prevMove <= 0 and input.moveX > 0 then -- 3049
				self.countArmed = true -- 3052
			end -- 3052
			if self.countArmed and input.moveX > 0 then -- 3052
				self.phase = "gate-walk" -- 3055
				self.phaseTick = 0 -- 3056
				self:flashSet("她迈出第一步", 1.4) -- 3057
				self:emit("storyExit", { -- 3058
					route = "child", -- 3058
					via = "walk", -- 3058
					countTick = self.countTick, -- 3058
					hp = self.hp, -- 3058
					maxHp = self.maxHp -- 3058
				}) -- 3058
			end -- 3058
		end -- 3058
		return -- 3061
	end -- 3061
	if self.phase == "gate-wait" then -- 3061
		self.phaseTick = self.phaseTick + 1 -- 3065
		if self.phaseTick == 12 then -- 3065
			self.knocks = 2 -- 3067
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3068
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3069
		end -- 3069
		local held = input.interact.held or self.intentGateReunionHold -- 3071
		if not held then -- 3071
			if self.handTicks > 0 then -- 3071
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3074
			end -- 3074
			self.handTicks = 0 -- 3076
			self.handArmed = true -- 3077
			return -- 3078
		end -- 3078
		if self.handArmed then -- 3078
			self.handTicks = self.handTicks + 1 -- 3081
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3081
				self.intentGateReunionHold = false -- 3083
				self.phase = "gate-hand" -- 3084
				self.phaseTick = 0 -- 3085
				self.handDone = true -- 3086
				self.tied = true -- 3087
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3088
				if not self.lineSaid then -- 3088
					self.lineSaid = true -- 3090
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3091
				end -- 3091
				self:flashSet("我们走吧。", 3) -- 3093
			end -- 3093
		end -- 3093
		return -- 3096
	end -- 3096
	if self.phase == "gate-hand" then -- 3096
		self.phaseTick = self.phaseTick + 1 -- 3100
		if self.phaseTick == 30 then -- 3100
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3102
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3102
			self:emit("storyExit", { -- 3104
				route = "soldier", -- 3104
				via = "hand", -- 3104
				handTicks = self.handTicks, -- 3104
				hp = self.hp, -- 3104
				maxHp = self.maxHp -- 3104
			}) -- 3104
			self:requestRoom("gatepath", "牵手同行") -- 3105
		end -- 3105
		return -- 3107
	end -- 3107
	if self.phase == "gate-walk" then -- 3107
		if self.player.x >= g.exitX then -- 3107
			self:requestRoom("outside", "走出城门") -- 3112
			self:flashSet("出城门 · 城外", 1.4) -- 3113
		end -- 3113
	end -- 3113
end -- 2919
function Play.prototype.captureGateBlood(self) -- 3122
	self.hpAtGate = self.hp -- 3123
	self.maxHpAtGate = self.maxHp -- 3124
end -- 3122
function Play.prototype.commitRoute(self) -- 3131
	if self.storySettled then -- 3131
		return -- 3133
	end -- 3133
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3135
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3136
	self.hpAtGate = hp -- 3137
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3138
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3139
	self.storySettled = true -- 3140
	self.sessionDirty = true -- 3141
	self:emit("storyRouteLocked", { -- 3142
		route = self.storyRoute, -- 3143
		hp = self.hp, -- 3143
		maxHp = self.maxHp, -- 3143
		hpAtGate = self.hpAtGate, -- 3144
		maxHpAtGate = self.maxHpAtGate -- 3144
	}) -- 3144
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3146
end -- 3131
function Play.prototype.syncStory(self) -- 3150
	local s = self.run.story -- 3151
	if s == nil then -- 3151
		return -- 3153
	end -- 3153
	s.hp = self.hp -- 3155
	s.maxHp = self.maxHp -- 3156
	s.route = self.storyRoute -- 3157
	s.settled = self.storySettled -- 3158
	s.hpAtGate = self.hpAtGate -- 3159
	s.maxHpAtGate = self.maxHpAtGate -- 3160
	s.handDone = self.handDone -- 3161
	s.lineSaid = self.lineSaid -- 3162
	s.tied = self.tied -- 3163
	s.carry = self.carryOn -- 3164
	s.museumReturn = self.museumReturn -- 3165
	s.escortDone = self.escortDone -- 3166
	s.craftedWeapon = self.run.story.craftedWeapon -- 3167
	s.equippedWeapon = self.equippedWeapon -- 3168
	s.ending = self.run.story.ending -- 3169
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3169
		s.phase = self.phase -- 3171
		s.phaseTick = self.phaseTick -- 3172
	end -- 3172
	if self.room.key == "gate" then -- 3172
		s.countTick = self.countTick -- 3175
		s.handTicks = self.handTicks -- 3176
	end -- 3176
	if self.room.key == "prologue" then -- 3176
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3176
			s.phase = self.phase -- 3181
			s.phaseTick = self.phaseTick -- 3182
		end -- 3182
	end -- 3182
	if self.room.key == "tower" then -- 3182
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3182
			s.phase = self.phase -- 3188
			s.phaseTick = self.phaseTick -- 3189
		end -- 3189
	end -- 3189
end -- 3150
function Play.prototype.stepGatePath(self) -- 3195
	local ____temp_113 -- 3196
	if self.room.story == nil then -- 3196
		____temp_113 = nil -- 3196
	else -- 3196
		____temp_113 = self.room.story.gatepath -- 3196
	end -- 3196
	local gp = ____temp_113 -- 3196
	if self.phase == "gatepath-start" then -- 3196
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3196
			self.carryOn = true -- 3199
			self.phase = "gatepath-carry" -- 3200
			self.phaseTick = 0 -- 3201
			self.pathDone = true -- 3202
			self.escortDone = false -- 3203
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3204
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3205
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3206
		end -- 3206
		return -- 3208
	end -- 3208
	if self.phase == "gatepath-carry" then -- 3208
		self.phaseTick = self.phaseTick + 1 -- 3211
		if self.phaseTick == 20 then -- 3211
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3213
		end -- 3213
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3213
			self:requestRoom(gp.next, "背负进首战") -- 3216
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3217
		end -- 3217
	end -- 3217
end -- 3195
function Play.prototype.carryPose(self) -- 3226
	local p = self.player -- 3227
	local a = self.partner -- 3228
	a.alive = true -- 3229
	a.x = p.x - p.facing * 12 -- 3230
	a.y = p.y + 26 -- 3231
	a.depth = p.depth -- 3232
	a.vx = p.vx -- 3233
	a.vy = 0 -- 3234
	a.onGround = true -- 3235
	a.crouch = false -- 3236
	a.h = CHILD_CROUCH_H -- 3237
	a.facing = p.facing -- 3238
end -- 3226
function Play.prototype.stepMuseum(self, dt, input) -- 3246
	self.partner.alive = false -- 3247
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3248
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3251
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3252
	local intentTarget = self.pendingMuseumIntentTarget -- 3253
	self.pendingMuseumIntentTarget = "" -- 3254
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3255
	if self.phase == "museum-cabinet" then -- 3255
		if atCase and interactHit or intentTarget == "cabinet" then -- 3255
			self.phase = "museum-hall" -- 3258
			self.phaseTick = 0 -- 3259
			if self:canPersistProgress() then -- 3259
				self.archive.museumPhase = "hall_walk" -- 3261
				self.archiveDirty = true -- 3262
			end -- 3262
			self:emit( -- 3264
				"museumStep", -- 3264
				{ -- 3264
					step = "cabinet", -- 3264
					x = self.ox + mu.cabinetX, -- 3264
					persisted = self:canPersistProgress() -- 3264
				} -- 3264
			) -- 3264
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3265
		end -- 3265
		return -- 3267
	end -- 3267
	if self.phase == "museum-hall" then -- 3267
		if intentTarget == "lamp_direct" and nearLamp then -- 3267
			self:emit( -- 3271
				"museumStep", -- 3271
				{ -- 3271
					step = "hall", -- 3271
					x = self.ox + mu.hallX, -- 3271
					persisted = self:canPersistProgress() -- 3271
				} -- 3271
			) -- 3271
			self.phase = "museum-return" -- 3272
			self.phaseTick = 0 -- 3273
			if self:canPersistProgress() then -- 3273
				self.archive.museumPhase = "return_cabinet" -- 3275
				self.archiveDirty = true -- 3276
			end -- 3276
			self:emit( -- 3278
				"museumStep", -- 3278
				{ -- 3278
					step = "lamp", -- 3278
					x = self.ox + mu.lampX, -- 3278
					persisted = self:canPersistProgress() -- 3278
				} -- 3278
			) -- 3278
			self:flashSet("灯 · 转向西窗", 1.8) -- 3279
			return -- 3280
		end -- 3280
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3280
			self.phase = "museum-lamp" -- 3283
			self.phaseTick = 0 -- 3284
			if self:canPersistProgress() then -- 3284
				self.archive.museumPhase = "lamp_turn" -- 3286
				self.archiveDirty = true -- 3287
			end -- 3287
			self:emit( -- 3289
				"museumStep", -- 3289
				{ -- 3289
					step = "hall", -- 3289
					x = self.ox + mu.hallX, -- 3289
					persisted = self:canPersistProgress() -- 3289
				} -- 3289
			) -- 3289
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3290
		end -- 3290
		return -- 3292
	end -- 3292
	if self.phase == "museum-lamp" then -- 3292
		if nearLamp and interactHit then -- 3292
			self.phase = "museum-return" -- 3296
			self.phaseTick = 0 -- 3297
			if self:canPersistProgress() then -- 3297
				self.archive.museumPhase = "return_cabinet" -- 3299
				self.archiveDirty = true -- 3300
			end -- 3300
			self:emit( -- 3302
				"museumStep", -- 3302
				{ -- 3302
					step = "lamp", -- 3302
					x = self.ox + mu.lampX, -- 3302
					persisted = self:canPersistProgress() -- 3302
				} -- 3302
			) -- 3302
			self:flashSet("灯 · 转向西窗", 1.8) -- 3303
		end -- 3303
		return -- 3305
	end -- 3305
	if self.phase == "museum-return" then -- 3305
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3305
			self.phase = "museum-knock" -- 3309
			self.phaseTick = 0 -- 3310
			self:emit( -- 3311
				"museumStep", -- 3311
				{ -- 3311
					step = "knock", -- 3311
					count = 1, -- 3311
					x = self.ox + mu.cabinetX, -- 3311
					persisted = self:canPersistProgress() -- 3311
				} -- 3311
			) -- 3311
			self:flashSet("回柜边 · 第一下", 0.8) -- 3312
		end -- 3312
		return -- 3314
	end -- 3314
	if self.phase == "museum-knock" then -- 3314
		self.phaseTick = self.phaseTick + 1 -- 3317
		if self.phaseTick == 8 then -- 3317
			self:emit( -- 3319
				"museumStep", -- 3319
				{ -- 3319
					step = "knock", -- 3319
					count = 2, -- 3319
					x = self.ox + mu.cabinetX, -- 3319
					persisted = self:canPersistProgress() -- 3319
				} -- 3319
			) -- 3319
			self:flashSet("回柜边 · 第二下", 0.8) -- 3320
		elseif self.phaseTick >= 36 then -- 3320
			self.phase = "museum-done" -- 3322
			self.phaseTick = 0 -- 3323
			if self:canPersistProgress() then -- 3323
				self.archive.museumSeen = true -- 3325
				self.archive.museumPhase = "done" -- 3326
				self.archiveDirty = true -- 3327
			end -- 3327
			self:emit( -- 3329
				"museumDone", -- 3329
				{ -- 3329
					steps = 4, -- 3329
					museumSeen = self.archive.museumSeen, -- 3329
					persisted = self:canPersistProgress() -- 3329
				} -- 3329
			) -- 3329
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3330
			self:log("博物馆 · 回柜边") -- 3331
		end -- 3331
		return -- 3333
	end -- 3333
	if interactHit then -- 3333
		self.museumReturn = true -- 3336
		self:requestRoom("prologue", "回柜边") -- 3337
	end -- 3337
end -- 3246
function Play.prototype.openTowerDoor(self) -- 3341
	self.towerDoorOpen = true -- 3342
	do -- 3342
		local i = 0 -- 3343
		while i < #self.boxes do -- 3343
			if self.boxes[i + 1].id == "tower_door" then -- 3343
				self.boxes[i + 1].hidden = true -- 3345
			end -- 3345
			i = i + 1 -- 3343
		end -- 3343
	end -- 3343
	self.run.story.segments.tower_door = true -- 3348
end -- 3341
function Play.prototype.writeTowerNames(self) -- 3351
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3352
end -- 3351
function Play.prototype.stepTower(self, dt, input) -- 3355
	local ____temp_114 -- 3356
	if self.room.story == nil then -- 3356
		____temp_114 = nil -- 3356
	else -- 3356
		____temp_114 = self.room.story.tower -- 3356
	end -- 3356
	local t = ____temp_114 -- 3356
	if t == nil then -- 3356
		return -- 3358
	end -- 3358
	if self.storyRoute == "soldier" and self.partner.alive then -- 3358
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3362
		local gap = targetX - self.partner.x -- 3363
		if math.abs(gap) > 2 then -- 3363
			local dir = gap > 0 and 1 or -1 -- 3365
			local stepDist = math.min( -- 3366
				math.abs(gap), -- 3366
				SOLDIER_SPEED * dt -- 3366
			) -- 3366
			self.partner.facing = dir -- 3367
			self.partner.vx = dir * SOLDIER_SPEED -- 3368
			local ____self_partner_115, ____x_116 = self.partner, "x" -- 3368
			____self_partner_115[____x_116] = ____self_partner_115[____x_116] + dir * stepDist -- 3369
		else -- 3369
			self.partner.vx = 0 -- 3371
			self.partner.facing = 1 -- 3372
		end -- 3372
		local depthGap = self.player.depth - self.partner.depth -- 3374
		if math.abs(depthGap) > 2 then -- 3374
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3376
			self:slideDepth( -- 3377
				self.partner, -- 3377
				math.max( -- 3377
					-maxD, -- 3377
					math.min(maxD, depthGap) -- 3377
				) -- 3377
			) -- 3377
		end -- 3377
	end -- 3377
	if self.phase == "tower-wait" then -- 3377
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3381
		if near and input.interact.pressed then -- 3381
			self.phase = "tower-knock" -- 3383
			self.phaseTick = 0 -- 3384
			self.knocks = 1 -- 3385
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3386
			self:flashSet("叩两下 · 第一声", 0.6) -- 3387
		end -- 3387
		return -- 3389
	end -- 3389
	if self.phase == "tower-knock" then -- 3389
		self.phaseTick = self.phaseTick + 1 -- 3392
		local replyFlashTick = math.max( -- 3393
			TOWER_REPLY_TICK + 16, -- 3393
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3393
		) -- 3393
		if self.phaseTick == TOWER_REPLY_TICK then -- 3393
			self.knocks = 2 -- 3395
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3396
			self:flashSet("叩两下 · 第二声", 0.6) -- 3397
		elseif self.phaseTick == replyFlashTick then -- 3397
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3399
		elseif self.phaseTick >= t.knockTicks then -- 3399
			self:openTowerDoor() -- 3401
			self.phase = "tower-enter" -- 3402
			self.phaseTick = 0 -- 3403
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3404
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3405
		end -- 3405
		return -- 3407
	end -- 3407
	if self.phase == "tower-enter" then -- 3407
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3407
			self.phase = "tower-desk" -- 3411
			self.phaseTick = 0 -- 3412
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3413
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3414
		end -- 3414
		return -- 3416
	end -- 3416
	if self.phase == "tower-desk" then -- 3416
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3419
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3420
		if not near or not input.interact.held then -- 3420
			self.deskHold = 0 -- 3422
			return -- 3423
		end -- 3423
		self.deskHold = self.deskHold + 1 -- 3425
		if self.deskHold == 12 then -- 3425
			self:flashSet("针套 · 放在桌上", 1) -- 3427
		elseif self.deskHold == 24 then -- 3427
			self:flashSet("指南针 · 压住纸条", 1) -- 3429
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3429
			self.towerHanded = true -- 3431
			self.deskHold = 0 -- 3432
			self.run.story.segments.tower_handover = true -- 3433
			self.phase = "tower-given" -- 3434
			self.phaseTick = 0 -- 3435
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3436
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3441
		end -- 3441
		return -- 3443
	end -- 3443
	if self.phase == "tower-given" then -- 3443
		local soldier = self.storyRoute == "soldier" -- 3448
		self.phaseTick = self.phaseTick + 1 -- 3449
		if self.phaseTick == TOWER_NAME_TICK then -- 3449
			self:writeTowerNames() -- 3451
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3452
		elseif self.phaseTick == 120 then -- 3452
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3454
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3454
			self.phase = "tower-end" -- 3456
			self.phaseTick = 0 -- 3457
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3458
			if not self.run.finished then -- 3458
				self.run.finished = true -- 3460
				local ending = soldier and "reunion" or "lamp" -- 3461
				self.run.story.ending = ending -- 3462
				local ____soldier_117 -- 3465
				if soldier then -- 3465
					____soldier_117 = self.run.story.segments.escort5 == true -- 3466
				else -- 3466
					____soldier_117 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3467
				end -- 3467
				local played = ____soldier_117 -- 3465
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3468
				if official then -- 3468
					if soldier then -- 3468
						self.run.archive.soldierCleared = true -- 3472
					else -- 3472
						self.run.archive.childCleared = true -- 3474
					end -- 3474
					self.archiveDirty = true -- 3476
				end -- 3476
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3478
				self:emit("endingReached", { -- 3479
					route = soldier and "soldier" or "child", -- 3480
					ending = ending, -- 3481
					official = official, -- 3482
					source = self.run.source, -- 3483
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3484
					childCleared = self.run.archive.childCleared, -- 3485
					soldierCleared = self.run.archive.soldierCleared, -- 3486
					artifactOwned = self.run.archive.artifactOwned, -- 3487
					equipped = self.equippedWeapon -- 3488
				}) -- 3488
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3490
			end -- 3490
		end -- 3490
		return -- 3493
	end -- 3493
	self.phaseTick = self.phaseTick + 1 -- 3495
	local held = input.interact.held or input.retry.held -- 3496
	if self.towerEndMustRelease then -- 3496
		if not held then -- 3496
			self.towerEndMustRelease = false -- 3499
		end -- 3499
		return -- 3501
	end -- 3501
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3503
	if self.phaseTick < waitTicks then -- 3503
		if input.interact.pressed or input.retry.pressed then -- 3503
			self.towerEndMustRelease = held -- 3506
		end -- 3506
		return -- 3508
	end -- 3508
	if input.interact.pressed or input.retry.pressed then -- 3508
		self.restartStory = true -- 3512
		self:requestRoom("prologue", "片尾再玩") -- 3513
		self:flashSet("回到序章", 1.4) -- 3514
	end -- 3514
end -- 3355
function Play.prototype.stepChase(self, dt, input) -- 3519
	if self.caughtT > 0 then -- 3519
		self.caughtT = self.caughtT - dt -- 3521
		if self.caughtT <= 0 then -- 3521
			self:recoverFromCaught() -- 3523
		end -- 3523
		return -- 3525
	end -- 3525
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 3525
		self:stepScavChase(dt) -- 3528
	elseif self.room.key == "forest" then -- 3528
		self:stepForestRoute() -- 3530
		self:stepDog(dt) -- 3531
		if self.player.x >= self.ox + 1450 then -- 3531
			self:requestRoom("tower", "到林缘北塔") -- 3534
			self:flashSet("林缘 · 北塔", 1.4) -- 3535
		end -- 3535
	end -- 3535
end -- 3519
function Play.prototype.isUnderVillageTable(self, p) -- 3541
	if p == nil then -- 3541
		p = self.player -- 3541
	end -- 3541
	local arch = self.room.arch -- 3542
	if self.room.key ~= "village" or arch.h <= 0 then -- 3542
		return false -- 3544
	end -- 3544
	local archDepth = arch.depth or self.room.depth -- 3546
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3547
end -- 3541
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3553
	local dx = targetX - x -- 3564
	local dz = targetDepth - depth -- 3565
	local dist = math.sqrt(dx * dx + dz * dz) -- 3566
	local maxStep = speed * dt -- 3567
	if dist <= 0.001 then -- 3567
		return {x = x, depth = depth, arrived = true} -- 3569
	end -- 3569
	local step = math.min(dist, maxStep) -- 3571
	local vx = dx / dist * step -- 3572
	local vz = dz / dist * step -- 3573
	local road = self.room.depth -- 3575
	local minD = road ~= nil and road.min + halfD or depth -- 3576
	local maxD = road ~= nil and road.max - halfD or depth -- 3577
	local nx = math.max( -- 3580
		self.room.minX + halfW, -- 3580
		math.min(self.room.maxX - halfW, x + vx) -- 3580
	) -- 3580
	local blocker -- 3581
	do -- 3581
		local i = 0 -- 3582
		while i < #self.boxes do -- 3582
			do -- 3582
				local b = self.boxes[i + 1] -- 3583
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3583
					goto __continue527 -- 3585
				end -- 3585
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3585
					goto __continue527 -- 3588
				end -- 3588
				if not overlapsDepth(depth, b.depth, halfD) then -- 3588
					goto __continue527 -- 3591
				end -- 3591
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3591
					if x <= b.x0 then -- 3591
						nx = b.x0 - halfW -- 3595
					elseif x >= b.x1 then -- 3595
						nx = b.x1 + halfW -- 3597
					else -- 3597
						nx = x -- 3599
					end -- 3599
					blocker = b -- 3601
				end -- 3601
			end -- 3601
			::__continue527:: -- 3601
			i = i + 1 -- 3582
		end -- 3582
	end -- 3582
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3582
		local frontLane = blocker.depth.min - halfD - 4 -- 3606
		local backLane = blocker.depth.max + halfD + 4 -- 3607
		local canFront = frontLane >= minD -- 3608
		local canBack = backLane <= maxD -- 3609
		if canFront or canBack then -- 3609
			local steerDepth = depth -- 3611
			if canFront and canBack then -- 3611
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3613
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3614
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3615
			else -- 3615
				steerDepth = canFront and frontLane or backLane -- 3617
			end -- 3617
			local sdz = steerDepth - depth -- 3619
			if math.abs(sdz) > 0.5 then -- 3619
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3621
					math.abs(sdz), -- 3621
					maxStep -- 3621
				) -- 3621
			end -- 3621
		end -- 3621
	end -- 3621
	local nd = math.max( -- 3626
		minD, -- 3626
		math.min(maxD, depth + vz) -- 3626
	) -- 3626
	do -- 3626
		local i = 0 -- 3627
		while i < #self.boxes do -- 3627
			do -- 3627
				local b = self.boxes[i + 1] -- 3628
				local fp = b.depth -- 3629
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3629
					goto __continue541 -- 3631
				end -- 3631
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3631
					goto __continue541 -- 3634
				end -- 3634
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3634
					goto __continue541 -- 3637
				end -- 3637
				local front = fp.min - halfD -- 3639
				local back = fp.max + halfD -- 3640
				if depth <= front and nd > front then -- 3640
					nd = front -- 3642
				elseif depth >= back and nd < back then -- 3642
					nd = back -- 3644
				end -- 3644
			end -- 3644
			::__continue541:: -- 3644
			i = i + 1 -- 3627
		end -- 3627
	end -- 3627
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3648
	return {x = nx, depth = nd, arrived = rem < 4} -- 3649
end -- 3553
function Play.prototype.stepScavChase(self, dt) -- 3653
	local s = self.room.scavenger -- 3654
	if s == nil then -- 3654
		return -- 3656
	end -- 3656
	local p = self.player -- 3658
	if self.passed and p.x > self.ox + 440 then -- 3658
		if self.scavChase then -- 3658
			self.scavChase = false -- 3662
			self.scavState = "back" -- 3663
			self.scavT = 0 -- 3664
		end -- 3664
		return -- 3666
	end -- 3666
	local dx = p.x - self.scavX -- 3668
	local dz = p.depth - self.scavDepth -- 3669
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3670
	local arch = self.room.arch -- 3671
	local archDepth = arch.depth or self.room.depth -- 3672
	local underTable = self:isUnderVillageTable(p) -- 3673
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3675
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3680
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3681
	local ____distracted_119 = distracted -- 3682
	if ____distracted_119 then -- 3682
		local ____temp_118 -- 3682
		if lookDir > 0 then -- 3682
			____temp_118 = p.x < self.scavX - 8 -- 3682
		else -- 3682
			____temp_118 = p.x > self.scavX + 8 -- 3682
		end -- 3682
		____distracted_119 = ____temp_118 -- 3682
	end -- 3682
	local behindBack = ____distracted_119 and dist2D > 28 -- 3682
	local hidden = underTable or behindTableOrShelf or behindBack -- 3683
	local sightRange = p.crouch and 175 or 260 -- 3684
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3685
	if not self.scavChase then -- 3685
		if visible then -- 3685
			self.scavSee = self.scavSee + 1 -- 3688
			if self.scavSee >= 24 then -- 3688
				self.scavChase = true -- 3690
				self.scavState = "chase" -- 3691
				self.scavTargetX = p.x -- 3692
				self.scavTargetDepth = p.depth -- 3693
				self:flashSet("他看见你了", 1.2) -- 3694
			end -- 3694
		else -- 3694
			self.scavSee = 0 -- 3697
		end -- 3697
		return -- 3699
	end -- 3699
	if underTable or behindTableOrShelf then -- 3699
		self.scavSee = 0 -- 3703
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3704
		self.scavT = self.scavT - 1 -- 3705
		if self.scavT <= 0 then -- 3705
			self.scavChase = false -- 3707
			self.scavState = "back" -- 3708
			self:flashSet("他失去了目标", 1) -- 3709
		end -- 3709
		return -- 3711
	end -- 3711
	self.scavTargetX = p.x -- 3714
	self.scavTargetDepth = p.depth -- 3715
	local moved = self:moveNpcOnPlane( -- 3716
		self.scavX, -- 3716
		self.scavDepth, -- 3716
		p.x, -- 3716
		p.depth, -- 3716
		96, -- 3716
		dt, -- 3716
		14, -- 3716
		9, -- 3716
		s.h -- 3716
	) -- 3716
	self.scavX = moved.x -- 3717
	self.scavDepth = moved.depth -- 3718
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 3718
		self:caught() -- 3720
		return -- 3721
	end -- 3721
end -- 3653
function Play.prototype.insideBurrow(self) -- 3725
	local p = self.player -- 3726
	local roof = FOREST_BURROW -- 3727
	local x = p.x - self.ox -- 3728
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3729
end -- 3725
function Play.prototype.stepDog(self, dt) -- 3735
	local ____temp_120 -- 3736
	if self.room.story == nil then -- 3736
		____temp_120 = nil -- 3736
	else -- 3736
		____temp_120 = self.room.story.dog -- 3736
	end -- 3736
	local dog = ____temp_120 -- 3736
	if dog == nil then -- 3736
		return -- 3738
	end -- 3738
	local p = self.player -- 3740
	local ox = self.ox -- 3741
	local ddx = p.x - self.dogX -- 3742
	local ddz = p.depth - self.dogDepth -- 3743
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 3744
	local inBurrowCover = self:insideBurrow() -- 3745
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 3747
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3748
	local sheltered = inBurrowCover or inBrushCover -- 3752
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3753
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3754
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3755
	if self.dogState == "patrol" then -- 3755
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3757
		if self.dogX < dog.x0 then -- 3757
			self.dogX = dog.x0 -- 3759
			self.dogDir = 1 -- 3760
		elseif self.dogX > dog.x1 then -- 3760
			self.dogX = dog.x1 -- 3762
			self.dogDir = -1 -- 3763
		end -- 3763
		local depthReturn = DOG_DEPTH - self.dogDepth -- 3765
		if math.abs(depthReturn) > 0.5 then -- 3765
			local maxD = dog.speed * 0.6 * dt -- 3767
			self.dogDepth = self.dogDepth + math.max( -- 3768
				-maxD, -- 3768
				math.min(maxD, depthReturn) -- 3768
			) -- 3768
		end -- 3768
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 3770
		local twigOffsets = {235, 455, 865, 1115} -- 3771
		local nearTwig = false -- 3772
		local ti = 0 -- 3773
		do -- 3773
			ti = 0 -- 3774
			while ti < #twigOffsets do -- 3774
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 3774
					nearTwig = true -- 3776
					break -- 3777
				end -- 3777
				ti = ti + 1 -- 3774
			end -- 3774
		end -- 3774
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3780
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3780
			self.dogState = "ear" -- 3782
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3783
			self.dogTargetX = p.x -- 3784
			self.dogTargetDepth = p.depth -- 3785
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3786
		end -- 3786
		return -- 3788
	end -- 3788
	if self.dogState == "ear" then -- 3788
		if sheltered then -- 3788
			self.dogState = "sniff" -- 3792
			self.dogT = 45 -- 3793
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3794
			return -- 3795
		end -- 3795
		self.dogT = self.dogT - 1 -- 3797
		if self.dogT <= 0 then -- 3797
			self.dogState = "chase" -- 3799
			self.dogTargetX = p.x -- 3800
			self.dogTargetDepth = p.depth -- 3801
			self:flashSet("狗追来了", 1.4) -- 3802
		end -- 3802
		return -- 3804
	end -- 3804
	if self.dogState == "chase" then -- 3804
		self.dogTargetX = p.x -- 3807
		self.dogTargetDepth = p.depth -- 3808
		local moved = self:moveNpcOnPlane( -- 3809
			self.dogX, -- 3809
			self.dogDepth, -- 3809
			p.x, -- 3809
			p.depth, -- 3809
			dog.speed * 1.4, -- 3809
			dt, -- 3809
			16, -- 3809
			9, -- 3809
			38 -- 3809
		) -- 3809
		self.dogX = moved.x -- 3810
		self.dogDepth = moved.depth -- 3811
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 3811
			self:caught() -- 3813
			self.dogState = "sniff" -- 3814
			self.dogT = 60 -- 3815
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3815
			self.dogState = "sniff" -- 3817
			self.dogT = 60 -- 3818
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3819
		end -- 3819
		return -- 3821
	end -- 3821
	if self.dogState == "sniff" then -- 3821
		self.dogT = self.dogT - 1 -- 3824
		if self.dogT <= 0 then -- 3824
			self.dogState = "back" -- 3826
		end -- 3826
		return -- 3828
	end -- 3828
	local moved = self:moveNpcOnPlane( -- 3831
		self.dogX, -- 3831
		self.dogDepth, -- 3831
		dog.x0, -- 3831
		DOG_DEPTH, -- 3831
		dog.speed, -- 3831
		dt, -- 3831
		16, -- 3831
		9, -- 3831
		38 -- 3831
	) -- 3831
	self.dogX = moved.x -- 3832
	self.dogDepth = moved.depth -- 3833
	if moved.arrived then -- 3833
		self.dogX = dog.x0 -- 3835
		self.dogDepth = DOG_DEPTH -- 3836
		self.dogState = "patrol" -- 3837
	end -- 3837
end -- 3735
function Play.prototype.stepForestRoute(self) -- 3842
	local p = self.player -- 3843
	local ox = self.ox -- 3844
	if self.forestPath == "" then -- 3844
		if self:insideBurrow() then -- 3844
			self.forestPath = "burrow" -- 3847
			self.run.story.segments.forest_burrow = true -- 3848
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3849
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3850
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3850
			self.forestPath = "ditch" -- 3852
			self.run.story.segments.forest_ditch = true -- 3853
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3854
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3855
		end -- 3855
	end -- 3855
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3855
		self.waterSeen = true -- 3859
		self.run.story.segments.water_lantern = true -- 3860
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3861
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3862
	end -- 3862
end -- 3842
function Play.prototype.caught(self) -- 3866
	self.caughtT = 1 -- 3867
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3868
end -- 3866
function Play.prototype.recoverFromCaught(self) -- 3872
	local p = self.player -- 3873
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 140) -- 3874
	p.y = 0 -- 3875
	p.depth = 0 -- 3876
	p.depthSpeed = 0 -- 3877
	p.vy = 0 -- 3878
	p.vx = 0 -- 3879
	p.onGround = true -- 3880
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 3880
		self.scavX = self.room.scavenger.x0 -- 3882
		self.scavDepth = SCAVENGER_DEPTH -- 3883
		self.scavTargetDepth = SCAVENGER_DEPTH -- 3884
		self.scavState = "patrol" -- 3885
		self.scavSee = 0 -- 3886
		self.scavChase = false -- 3887
		self.scavT = 0 -- 3888
	end -- 3888
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3888
		self.dogX = self.room.story.dog.x0 -- 3891
		self.dogDepth = DOG_DEPTH -- 3892
		self.dogTargetDepth = DOG_DEPTH -- 3893
		self.dogState = "patrol" -- 3894
		self.dogT = 0 -- 3895
	end -- 3895
	self.cam.x = p.x -- 3897
	self.cam.y = p.y + CAM_LOOK_UP -- 3898
	self:flashSet("回到安全点", 1.2) -- 3899
end -- 3872
function Play.prototype.updateGate(self) -- 3903
	if self.room.key ~= "checkpoint" then -- 3903
		self.gateOpen = false -- 3905
		return -- 3906
	end -- 3906
	local function inZone(x) -- 3908
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3908
	end -- 3908
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3909
end -- 3903
function Play.prototype.addItem(self, kind) -- 3915
	local inv = self.run.inventory -- 3916
	if kind == "shield" then -- 3916
		if inv.shield >= TOOL_CAP then -- 3916
			return false -- 3919
		end -- 3919
		inv.shield = inv.shield + 1 -- 3921
		return true -- 3922
	end -- 3922
	if kind == "wedge" then -- 3922
		if inv.wedge >= CONSUMABLE_CAP then -- 3922
			return false -- 3926
		end -- 3926
		inv.wedge = inv.wedge + 1 -- 3928
		return true -- 3929
	end -- 3929
	if kind == "ammo" then -- 3929
		if inv.ammo >= CONSUMABLE_CAP then -- 3929
			return false -- 3933
		end -- 3933
		inv.ammo = inv.ammo + 1 -- 3935
		return true -- 3936
	end -- 3936
	if kind == "scrap" then -- 3936
		inv.scrap = inv.scrap + 1 -- 3940
		return true -- 3941
	end -- 3941
	if kind == "wood" then -- 3941
		inv.wood = inv.wood + 1 -- 3944
		return true -- 3945
	end -- 3945
	if kind == "bell" then -- 3945
		inv.bell = inv.bell + 1 -- 3948
		return true -- 3949
	end -- 3949
	if kind == "pass" then -- 3949
		inv.pass = inv.pass + 1 -- 3952
		return true -- 3953
	end -- 3953
	if kind == "quickbelt" then -- 3953
		inv.quickbelt = inv.quickbelt + 1 -- 3956
		return true -- 3957
	end -- 3957
	return false -- 3959
end -- 3915
function Play.prototype.findBox(self, id) -- 3962
	local i = 0 -- 3963
	do -- 3963
		i = 0 -- 3964
		while i < #self.boxes do -- 3964
			if self.boxes[i + 1].id == id then -- 3964
				return self.boxes[i + 1] -- 3966
			end -- 3966
			i = i + 1 -- 3964
		end -- 3964
	end -- 3964
	return nil -- 3969
end -- 3962
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3973
	return math.max( -- 3974
		6, -- 3974
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3974
	) -- 3974
end -- 3973
function Play.prototype.canCraftWedgeFromScrap(self) -- 3978
	local inv = self.run.inventory -- 3979
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3980
end -- 3978
function Play.prototype.getTacticalItemAction(self) -- 3986
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3986
		return nil -- 3992
	end -- 3992
	local inv = self.run.inventory -- 3994
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3994
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3996
	end -- 3996
	if self.reloadOpen then -- 3996
		return nil -- 3999
	end -- 3999
	if inv.wedge > 0 then -- 3999
		if self:findWedgeTarget() ~= nil then -- 3999
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4003
		end -- 4003
		if self:isEscortRoom() then -- 4003
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4006
		end -- 4006
	end -- 4006
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 4009
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4009
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4013
	end -- 4013
	if inv.pass > 0 and self.run.joined == false then -- 4013
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4016
	end -- 4016
	return nil -- 4018
end -- 3986
function Play.prototype.useTacticalItem(self) -- 4022
	local action = self:getTacticalItemAction() -- 4023
	if action == nil then -- 4023
		return false -- 4025
	end -- 4025
	local inv = self.run.inventory -- 4027
	if action.kind == "ammo" then -- 4027
		return self:useAmmoPack() -- 4029
	end -- 4029
	if action.kind == "wedge_reinforce" then -- 4029
		local w = self:findWedgeTarget() -- 4032
		if w == nil then -- 4032
			return false -- 4033
		end -- 4033
		local ____opt_121 = w.breakable -- 4033
		local extraHp = (____opt_121 and ____opt_121.wedgeHp or 1) + self:talentRank("salvage") -- 4034
		if w.breakable ~= nil then -- 4034
			local ____w_breakable_123, ____hp_124 = w.breakable, "hp" -- 4034
			____w_breakable_123[____hp_124] = ____w_breakable_123[____hp_124] + extraHp -- 4036
		end -- 4036
		inv.wedge = inv.wedge - 1 -- 4038
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4039
		self:flashSet( -- 4041
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4041
			1.2 -- 4041
		) -- 4041
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4042
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4043
		return true -- 4044
	end -- 4044
	if action.kind == "wedge_place" then -- 4044
		local p = self.player -- 4047
		local wx = math.max( -- 4048
			self.room.minX + 64, -- 4048
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4048
		) -- 4048
		local hp = 1 + self:talentRank("salvage") -- 4049
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4050
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4051
		local ____self_boxes_125 = self.boxes -- 4051
		____self_boxes_125[#____self_boxes_125 + 1] = { -- 4052
			x0 = wx - 12, -- 4053
			x1 = wx + 12, -- 4054
			y0 = p.y, -- 4055
			y1 = p.y + 48, -- 4056
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4057
			label = "立起的木楔掩体", -- 4058
			id = wid, -- 4059
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4060
		} -- 4060
		inv.wedge = inv.wedge - 1 -- 4062
		self:flashSet( -- 4063
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4063
			1.2 -- 4063
		) -- 4063
		self:log("立木楔掩体") -- 4064
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4065
		return true -- 4066
	end -- 4066
	if action.kind == "shield" then -- 4066
		local p = self.player -- 4069
		local shHp = 1 + self:talentRank("salvage") -- 4070
		self.bracedShield = { -- 4071
			x = p.x + p.facing * 26, -- 4071
			y = p.y, -- 4071
			w = 30, -- 4071
			h = 64, -- 4071
			hp = shHp -- 4071
		} -- 4071
		local ____self_boxes_126 = self.boxes -- 4071
		____self_boxes_126[#____self_boxes_126 + 1] = { -- 4072
			x0 = self.bracedShield.x - 15, -- 4073
			x1 = self.bracedShield.x + 15, -- 4073
			y0 = p.y, -- 4074
			y1 = p.y + 64, -- 4074
			depth = {min = -46, max = 46}, -- 4074
			label = "架起的残盾", -- 4074
			id = "braced_shield", -- 4074
			soft = true -- 4075
		} -- 4075
		inv.shield = inv.shield - 1 -- 4077
		self:flashSet( -- 4078
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4078
			1.2 -- 4078
		) -- 4078
		self:log("架残盾") -- 4079
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4080
		return true -- 4081
	end -- 4081
	if action.kind == "pass" then -- 4081
		inv.pass = inv.pass - 1 -- 4084
		self.run.joined = true -- 4085
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4086
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4087
		return true -- 4088
	end -- 4088
	return false -- 4090
end -- 4022
function Play.prototype.findWedgeTarget(self) -- 4094
	local best = nil -- 4095
	local bestD = 0 -- 4096
	local i = 0 -- 4097
	do -- 4097
		i = 0 -- 4098
		while i < #self.boxes do -- 4098
			do -- 4098
				local b = self.boxes[i + 1] -- 4099
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4099
					goto __continue628 -- 4101
				end -- 4101
				if not self:nearBox(b, 26) then -- 4101
					goto __continue628 -- 4104
				end -- 4104
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4106
				if best == nil or d < bestD then -- 4106
					best = b -- 4108
					bestD = d -- 4109
				end -- 4109
			end -- 4109
			::__continue628:: -- 4109
			i = i + 1 -- 4098
		end -- 4098
	end -- 4098
	return best -- 4112
end -- 4094
function Play.prototype.stepCraft(self, input) -- 4120
	local inv = self.run.inventory -- 4121
	local required = math.max( -- 4122
		6, -- 4122
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4122
	) -- 4122
	if self.craftT > 0 then -- 4122
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4122
			self.craftT = 0 -- 4126
			self:flashSet("制作中断", 0.8) -- 4127
			return true -- 4128
		end -- 4128
		self.craftT = self.craftT + 1 -- 4130
		if self.craftT >= required then -- 4130
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4130
				inv.scrap = inv.scrap - 1 -- 4133
				inv.wedge = inv.wedge + 1 -- 4134
				self:flashSet("制得木楔", 1.2) -- 4135
				self:log("制木楔") -- 4136
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4137
			end -- 4137
			self.craftT = 0 -- 4139
		end -- 4139
		return true -- 4141
	end -- 4141
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4141
		self.craftT = 1 -- 4144
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4145
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4146
		return true -- 4147
	end -- 4147
	return false -- 4149
end -- 4120
function Play.prototype.nearBox(self, b, reach) -- 4152
	local p = self.player -- 4153
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4154
end -- 4152
function Play.prototype.nearbyCampaignMechanism(self) -- 4160
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4160
		return nil -- 4161
	end -- 4161
	local p = self.player -- 4162
	local best = nil -- 4163
	local bestD = 1000000000 -- 4164
	local i = 0 -- 4165
	do -- 4165
		i = 0 -- 4166
		while i < #self.boxes do -- 4166
			do -- 4166
				local b = self.boxes[i + 1] -- 4167
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4167
					goto __continue642 -- 4169
				end -- 4169
				if not self:nearBox(b, b.interact.reach or 27) then -- 4169
					goto __continue642 -- 4172
				end -- 4172
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4174
				if d < bestD then -- 4174
					bestD = d -- 4176
					best = b -- 4177
				end -- 4177
			end -- 4177
			::__continue642:: -- 4177
			i = i + 1 -- 4166
		end -- 4166
	end -- 4166
	return best -- 4180
end -- 4160
function Play.prototype.stepCampaign(self, dt, input) -- 4184
	local wr = self.room -- 4185
	local p = self.player -- 4186
	if self.reloadT > 0 then -- 4186
		self.reloadT = self.reloadT - 1 -- 4188
	end -- 4188
	if self.bracedShield ~= nil then -- 4188
		self.bracedShield.x = p.x + p.facing * 26 -- 4192
		self.bracedShield.y = p.y -- 4193
		local shBox = __TS__ArrayFind( -- 4194
			self.boxes, -- 4194
			function(____, b) return b.id == "braced_shield" end -- 4194
		) -- 4194
		if shBox ~= nil then -- 4194
			shBox.x0 = self.bracedShield.x - 15 -- 4196
			shBox.x1 = self.bracedShield.x + 15 -- 4197
			shBox.y0 = self.bracedShield.y -- 4198
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4199
		end -- 4199
	end -- 4199
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 4199
		self.run.route = "drygoods" -- 4205
		local ____self_run_129 = self.run -- 4206
		local ____opt_127 = self.run.props.s2_board -- 4206
		____self_run_129.joined = (____opt_127 and ____opt_127.broken) == true -- 4206
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 4207
		self:log("转布行线") -- 4208
	end -- 4208
	if wr.key == "escort3" then -- 4208
		if input.interact.pressed and self:inCraftBenchReach() then -- 4208
			self:openCraftBench() -- 4214
			return -- 4215
		end -- 4215
		local ____temp_132 = self.storyRoute == "soldier" -- 4217
		if ____temp_132 then -- 4217
			local ____opt_130 = self.run.story.talents -- 4217
			____temp_132 = (____opt_130 and ____opt_130.deferred) == true -- 4217
		end -- 4217
		if ____temp_132 and p.x >= wr.minX + 940 then -- 4217
			self:triggerDeferredEscort3Draft() -- 4218
		end -- 4218
	end -- 4218
	local i = 0 -- 4222
	do -- 4222
		i = 0 -- 4223
		while i < #self.pickups do -- 4223
			do -- 4223
				local pk = self.pickups[i + 1] -- 4224
				if self.run.taken[pk.id] == true then -- 4224
					goto __continue656 -- 4226
				end -- 4226
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4228
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4229
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4229
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4231
					goto __continue656 -- 4232
				end -- 4232
				if not self:addItem(pk.kind) then -- 4232
					if not self.rejectedPickupsInReach[pk.id] then -- 4232
						self.rejectedPickupsInReach[pk.id] = true -- 4237
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4238
						self:log("满包拒绝 " .. pk.kind) -- 4239
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4240
					end -- 4240
					goto __continue656 -- 4242
				end -- 4242
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4244
				self.run.taken[pk.id] = true -- 4245
				self:flashSet("拾取 " .. pk.label, 1) -- 4246
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4247
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4248
			end -- 4248
			::__continue656:: -- 4248
			i = i + 1 -- 4223
		end -- 4223
	end -- 4223
	self.calmConsumed = false -- 4251
	local ____temp_138 = self.partner.alive and self.run.joined -- 4252
	if ____temp_138 then -- 4252
		local ____opt_133 = self.room.campaign -- 4252
		local ____temp_137 = (____opt_133 and ____opt_133.chapter) == "S" -- 4253
		if not ____temp_137 then -- 4253
			local ____opt_135 = self.room.campaign -- 4253
			____temp_137 = (____opt_135 and ____opt_135.chapter) == "C" -- 4253
		end -- 4253
		____temp_138 = ____temp_137 -- 4252
	end -- 4252
	if ____temp_138 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4252
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4255
		local hadK1 = self.escort.knock1 -- 4256
		local hadK2 = self.escort.knock2 -- 4257
		self.calmConsumed = self.escort:update( -- 4258
			input, -- 4258
			p.x, -- 4258
			p.facing, -- 4258
			self.partner.x, -- 4258
			dist -- 4258
		) -- 4258
		if not hadK1 and self.escort.knock1 then -- 4258
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4260
		end -- 4260
		if not hadK2 and self.escort.knock2 then -- 4260
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4263
		end -- 4263
		self.partner.crouch = self.escort.crouchPose -- 4265
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4266
	end -- 4266
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4268
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4268
		self:campaignInteract() -- 4270
	end -- 4270
	self:stepCampaignCart(dt, input) -- 4272
	self:stepCampaignGoal() -- 4273
	self:campaignCheckpoint() -- 4274
end -- 4184
function Play.prototype.campaignCheckpoint(self) -- 4278
	local i = 0 -- 4279
	do -- 4279
		i = 0 -- 4280
		while i < #self.room.marks do -- 4280
			do -- 4280
				local m = self.room.marks[i + 1] -- 4281
				if m.kind ~= 0 then -- 4281
					goto __continue667 -- 4283
				end -- 4283
				local dx = self.player.x - m.x -- 4285
				local dy = self.player.y - m.y -- 4286
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4286
					self.checkpoint = m.x -- 4288
					self:captureCheckpoint(m.x) -- 4289
					self:flashSet("检查点", 1) -- 4290
				end -- 4290
			end -- 4290
			::__continue667:: -- 4290
			i = i + 1 -- 4280
		end -- 4280
	end -- 4280
end -- 4278
function Play.prototype.campaignInteract(self) -- 4296
	local b = self:nearbyCampaignMechanism() -- 4297
	if b ~= nil then -- 4297
		self:useInteract(b) -- 4299
		return -- 4300
	end -- 4300
	if self:useTacticalItem() then -- 4300
		return -- 4303
	end -- 4303
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4305
end -- 4296
function Play.prototype.useInteract(self, b) -- 4308
	local kind = b.interact == nil and "" or b.interact.kind -- 4309
	local wr = self.room -- 4310
	if kind == "open_board" then -- 4310
		b.broken = true -- 4312
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4313
		for ____, cover in ipairs(self.boxes) do -- 4314
			if cover.id == "s2_board_cover" then -- 4314
				cover.broken = false -- 4316
				cover.hidden = false -- 4317
			end -- 4317
		end -- 4317
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4320
		self.run.joined = true -- 4321
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4322
		self:log("放下窗板") -- 4323
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4324
		return -- 4325
	end -- 4325
	if kind == "lower_curtain" then -- 4325
		for ____, curtain in ipairs(self.boxes) do -- 4328
			if curtain.id == "c2_curtain" then -- 4328
				curtain.broken = false -- 4330
				curtain.hidden = false -- 4331
			end -- 4331
		end -- 4331
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4334
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4335
		self:log("放下木帘") -- 4336
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4337
		return -- 4338
	end -- 4338
	if kind == "raise_latch" then -- 4338
		if wr.key == "c2-granary" and not self.cartDocked then -- 4338
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4342
			return -- 4343
		end -- 4343
		b.broken = true -- 4345
		self.objectiveDone = true -- 4346
		if wr.key == "c1-yard" then -- 4346
			self.run.c1Latch = true -- 4349
			self.run.joined = true -- 4350
			for ____, door in ipairs(self.boxes) do -- 4351
				if door.id == "c1_door" then -- 4351
					door.broken = true -- 4353
				end -- 4353
			end -- 4353
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4356
		else -- 4356
			self.run.c2Latch = true -- 4358
			self.run.joined = true -- 4359
		end -- 4359
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4361
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4362
		self:log("抬闩") -- 4363
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4364
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4365
	end -- 4365
end -- 4308
function Play.prototype.stepCampaignCart(self, dt, input) -- 4370
	local wr = self.room -- 4371
	local c = wr.cart -- 4372
	if c.bodyW <= 0 then -- 4372
		return -- 4374
	end -- 4374
	local p = self.player -- 4376
	local handleX = self.cartAxle + c.handleOffset -- 4377
	if not self.gripping then -- 4377
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4377
			self.gripping = true -- 4381
			self:flashSet("握住车柄 · 往右推车", 1) -- 4382
		end -- 4382
		return -- 4384
	end -- 4384
	if input.interact.pressed then -- 4384
		self.gripping = false -- 4387
		self:flashSet("松手", 0.5) -- 4388
		return -- 4389
	end -- 4389
	if not self.cartDocked then -- 4389
		if input.moveX ~= 0 and not self:stuckCart() then -- 4389
			self.cartAxle = math.max( -- 4393
				c.startX, -- 4393
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4393
			) -- 4393
		end -- 4393
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4393
			self.cartExposed = true -- 4398
			local gun = nil -- 4399
			local gi = 0 -- 4400
			do -- 4400
				gi = 0 -- 4401
				while gi < #self.enemies do -- 4401
					local e = self.enemies[gi + 1] -- 4402
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4402
						gun = e -- 4404
						break -- 4405
					end -- 4405
					gi = gi + 1 -- 4401
				end -- 4401
			end -- 4401
			if gun ~= nil then -- 4401
				self:campaignEnemyFire(gun) -- 4409
			end -- 4409
		end -- 4409
		p.x = self.cartAxle + c.handleOffset -- 4412
		p.y = c.baseY -- 4413
		p.depth = c.depth or 0 -- 4414
		p.vx = 0 -- 4415
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4415
			self.cartAxle = c.endX -- 4417
			self.cartDocked = true -- 4418
			self.gripping = false -- 4419
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4420
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4421
			self:flashSet("车轮入窝", 1.2) -- 4422
			self:log("车轮入窝") -- 4423
		end -- 4423
	end -- 4423
end -- 4370
function Play.prototype.stuckCart(self) -- 4429
	local i = 0 -- 4430
	do -- 4430
		i = 0 -- 4431
		while i < #self.boxes do -- 4431
			do -- 4431
				local b = self.boxes[i + 1] -- 4432
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4432
					goto __continue704 -- 4434
				end -- 4434
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4436
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4436
					return true -- 4438
				end -- 4438
			end -- 4438
			::__continue704:: -- 4438
			i = i + 1 -- 4431
		end -- 4431
	end -- 4431
	return false -- 4441
end -- 4429
function Play.prototype.stepCampaignGoal(self) -- 4445
	local wr = self.room -- 4446
	local c = wr.campaign -- 4447
	if c == nil then -- 4447
		return -- 4449
	end -- 4449
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4449
		self.objectiveDone = true -- 4452
	end -- 4452
	if c.goal == "reach_exit" then -- 4452
		self.objectiveDone = true -- 4455
	end -- 4455
	if not self.objectiveDone then -- 4455
		return -- 4458
	end -- 4458
	local p = self.player -- 4460
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4461
	if p.x < c.exitX or not partnerOk then -- 4461
		return -- 4463
	end -- 4463
	if self.run.story.segments[wr.key] ~= true then -- 4463
		self.run.story.segments[wr.key] = true -- 4467
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4468
	end -- 4468
	if wr.key == "escort5" then -- 4468
		self.escortDone = true -- 4472
		self.run.story.escortDone = true -- 4473
	end -- 4473
	if c.next ~= nil and c.next ~= "" then -- 4473
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4476
		self:flashSet("过关 · " .. c.next, 1.2) -- 4477
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4477
		self:requestRoom("gate", "军粮棚出口") -- 4480
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4481
	elseif not self.run.finished then -- 4481
		self.run.finished = true -- 4483
		self:flashSet( -- 4484
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4484
			2 -- 4484
		) -- 4484
		self:log("军粮棚清完 · 回城门") -- 4485
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4486
	end -- 4486
end -- 4445
function Play.prototype.stepCampaignPartner(self, dt) -- 4491
	local a = self.partner -- 4492
	local wr = self.room -- 4493
	local cp = wr.companion -- 4494
	if not a.alive then -- 4494
		return -- 4496
	end -- 4496
	local p = self.player -- 4498
	if self.craftBench.active then -- 4498
		a.vx = 0 -- 4501
		return -- 4502
	end -- 4502
	local wait = false -- 4504
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4505
	local targetDepth = p.depth -- 4506
	if self.run.joined == false then -- 4506
		wait = true -- 4508
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4509
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4510
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4510
		wait = true -- 4512
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4513
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4514
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4514
		wait = true -- 4516
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4517
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4518
	end -- 4518
	local bypass = cp and cp.groundBypass -- 4520
	if bypass ~= nil then -- 4520
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4520
			targetX = math.min( -- 4524
				targetX, -- 4524
				math.max(a.x, p.x - 52) -- 4524
			) -- 4524
		end -- 4524
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4526
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4529
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4530
		local lastDepth = a.depth -- 4531
		local lastX = a.x -- 4532
		a.h = CHILD_H -- 4533
		a.crouch = false -- 4534
		self:slideDepth( -- 4535
			a, -- 4535
			math.max( -- 4535
				-depthStep, -- 4535
				math.min(depthStep, walkDepth - lastDepth) -- 4535
			) -- 4535
		) -- 4535
		local dx = targetX - a.x -- 4536
		if math.abs(dx) > (wait and 18 or 74) then -- 4536
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4538
			a.facing = dx > 0 and 1 or -1 -- 4539
			self:slideX( -- 4540
				a, -- 4540
				a.facing * math.min( -- 4540
					math.abs(dx), -- 4540
					speed * dt -- 4540
				) -- 4540
			) -- 4540
		end -- 4540
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4542
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4543
		self:fallY(a, dt) -- 4544
		return -- 4545
	end -- 4545
	if self.partnerStuck > 0.3 then -- 4545
		a.x = a.x + a.facing * 44 -- 4549
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4550
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4551
		self.partnerLaneHold = 1.1 -- 4552
		self.partnerStuck = 0 -- 4553
	end -- 4553
	if self.partnerLaneHold > 0 then -- 4553
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4556
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4557
	end -- 4557
	local dx = targetX - a.x -- 4559
	local stopTol = wait and 18 or 74 -- 4560
	if math.abs(dx) > stopTol then -- 4560
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4562
		local before = a.x -- 4563
		a.vx = dx > 0 and speed or -speed -- 4564
		a.facing = dx > 0 and 1 or -1 -- 4565
		self:slideX(a, a.vx * dt) -- 4566
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4566
			a.vy = CHILD_JUMP -- 4569
			a.onGround = false -- 4570
		end -- 4570
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4572
	else -- 4572
		a.vx = 0 -- 4574
		self.partnerStuck = 0 -- 4575
	end -- 4575
	local dz = targetDepth - a.depth -- 4577
	if math.abs(dz) > 6 then -- 4577
		local step = math.max( -- 4579
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4579
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4579
		) -- 4579
		a.depth = a.depth + step -- 4580
	end -- 4580
	a.depthSpeed = 0 -- 4582
	a.h = CHILD_H -- 4583
	a.crouch = false -- 4584
	self:fallY(a, dt) -- 4585
end -- 4491
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4589
	local p = self.player -- 4590
	local i = 0 -- 4591
	do -- 4591
		i = 0 -- 4592
		while i < #self.enemies and not self.escortFailed do -- 4592
			do -- 4592
				local e = self.enemies[i + 1] -- 4593
				if e.kind == "target" then -- 4593
					if not e.alive then -- 4593
						if e.hitT > 0 then -- 4593
							e.hitT = e.hitT - dt -- 4598
						end -- 4598
						if e.hitT <= 0 then -- 4598
							e.alive = true -- 4601
							e.hitT = 0 -- 4602
						end -- 4602
					end -- 4602
					goto __continue735 -- 4605
				end -- 4605
				if not e.alive then -- 4605
					goto __continue735 -- 4608
				end -- 4608
				if e.kind == "breaker" then -- 4608
					self:stepBreaker(e, dt) -- 4611
					goto __continue735 -- 4612
				end -- 4612
				if e.kind == "shield" then -- 4612
					self:stepShield(e, dt, input) -- 4615
					goto __continue735 -- 4616
				end -- 4616
				local dx = e.x - p.x -- 4619
				if not e.awake then -- 4619
					if math.abs(dx) > 520 then -- 4619
						goto __continue735 -- 4622
					end -- 4622
					e.awake = true -- 4624
					e.fireCd = 48 -- 4625
					goto __continue735 -- 4626
				end -- 4626
				if math.abs(dx) > ENEMY_RANGE then -- 4626
					goto __continue735 -- 4629
				end -- 4629
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4629
					goto __continue735 -- 4634
				end -- 4634
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4634
					goto __continue735 -- 4637
				end -- 4637
				if self:blockedShot(e, p) then -- 4637
					if e.warnT > 0 then -- 4637
						e.warnT = 0 -- 4643
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4644
					end -- 4644
					goto __continue735 -- 4646
				end -- 4646
				if e.warnT > 0 then -- 4646
					e.warnT = e.warnT - 1 -- 4649
					if e.warnT <= 0 then -- 4649
						self:campaignEnemyFire(e) -- 4651
					end -- 4651
				elseif e.fireCd > 0 then -- 4651
					e.fireCd = e.fireCd - 1 -- 4654
					if e.fireCd <= 0 then -- 4654
						e.warnT = WARN_TICKS -- 4656
					end -- 4656
				else -- 4656
					e.fireCd = 40 -- 4659
				end -- 4659
			end -- 4659
			::__continue735:: -- 4659
			i = i + 1 -- 4592
		end -- 4592
	end -- 4592
end -- 4589
function Play.prototype.blockedShot(self, e, p) -- 4665
	local eDepth = e.depth or 0 -- 4666
	local ex = e.x -- 4667
	local ey = e.y + e.h * 0.62 -- 4669
	local px = p.x -- 4670
	local py = p.y + p.h * 0.55 -- 4671
	local dx = px - ex -- 4672
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4673
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4674
	if len < 0.01 then -- 4674
		return false -- 4676
	end -- 4676
	local ray = { -- 4680
		x = ex, -- 4681
		y = ey, -- 4681
		dx = dx / len, -- 4682
		dy = (py - ey) / len, -- 4682
		depth = eDepth, -- 4683
		dDepth = (p.depth - eDepth) / len -- 4683
	} -- 4683
	local best = -1 -- 4685
	local j = 0 -- 4686
	do -- 4686
		j = 0 -- 4687
		while j < #self.boxes do -- 4687
			do -- 4687
				local b = self.boxes[j + 1] -- 4688
				if b.broken == true or b.passable == true or b.hidden == true then -- 4688
					goto __continue758 -- 4690
				end -- 4690
				if b.id == "braced_shield" then -- 4690
					goto __continue758 -- 4695
				end -- 4695
				local t = hitBox(ray, b) -- 4697
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4697
					best = t -- 4701
				end -- 4701
			end -- 4701
			::__continue758:: -- 4701
			j = j + 1 -- 4687
		end -- 4687
	end -- 4687
	return best >= 0 -- 4704
end -- 4665
function Play.prototype.campaignEnemyFire(self, e) -- 4707
	local p = self.player -- 4708
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4709
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4709
		local ____self_bracedShield_143, ____hp_144 = self.bracedShield, "hp" -- 4709
		____self_bracedShield_143[____hp_144] = ____self_bracedShield_143[____hp_144] - 1 -- 4711
		if self.bracedShield.hp <= 0 then -- 4711
			self.boxes = __TS__ArrayFilter( -- 4713
				self.boxes, -- 4713
				function(____, b) return b.id ~= "braced_shield" end -- 4713
			) -- 4713
			self.bracedShield = nil -- 4714
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4715
		else -- 4715
			self:flashSet( -- 4717
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4717
				1 -- 4717
			) -- 4717
		end -- 4717
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4719
		return -- 4720
	end -- 4720
	if self:blockedShot(e, p) then -- 4720
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4723
		return -- 4724
	end -- 4724
	local cover = self:blockedByCover(e, p) -- 4726
	if cover ~= nil and self.coverHug then -- 4726
		self.coveredFlash = 0.5 -- 4728
		self:flashSet("掩体挡下", 0.6) -- 4729
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4730
		return -- 4735
	end -- 4735
	if self.invulnT > 0 then -- 4735
		return -- 4738
	end -- 4738
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4740
	self.craftT = 0 -- 4741
	self.hp = self.hp - 1 -- 4742
	self:emit("actorHit", { -- 4743
		target = "player", -- 4743
		amount = 1, -- 4743
		hp = self.hp, -- 4743
		maxHp = self.maxHp, -- 4743
		enemyX = e.x -- 4743
	}) -- 4743
	self:flashSet( -- 4744
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4744
		0.8 -- 4744
	) -- 4744
	if self.hp <= 0 then -- 4744
		self:campaignFailed() -- 4746
	end -- 4746
end -- 4707
function Play.prototype.stepShield(self, e, dt, input) -- 4751
	local p = self.player -- 4752
	local dx = p.x - e.x -- 4753
	local adx = math.abs(dx) -- 4754
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4757
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4758
	if adx > 44 then -- 4758
		local before = e.x -- 4760
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4761
		local nextX = math.max( -- 4762
			self.room.minX + 16, -- 4762
			math.min(self.room.maxX - 16, e.x + stepX) -- 4762
		) -- 4762
		if not self:enemyBlockedAtX(e, nextX) then -- 4762
			e.x = nextX -- 4764
		end -- 4764
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4764
			e.depth = math.max( -- 4768
				-32, -- 4768
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4768
			) -- 4768
		end -- 4768
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4768
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4773
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4774
		if not rollDodges and self.invulnT <= 0 then -- 4774
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4776
			self.craftT = 0 -- 4777
			self.hp = self.hp - 1 -- 4778
			self:emit("actorHit", { -- 4779
				target = "player", -- 4779
				amount = 1, -- 4779
				hp = self.hp, -- 4779
				maxHp = self.maxHp, -- 4779
				enemyX = e.x -- 4779
			}) -- 4779
			self:flashSet( -- 4780
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4780
				0.8 -- 4780
			) -- 4780
			if self.hp <= 0 then -- 4780
				self:campaignFailed() -- 4782
				return -- 4783
			end -- 4783
		end -- 4783
		e.swingT = 70 -- 4786
	end -- 4786
	if (e.swingT or 0) > 0 then -- 4786
		e.swingT = (e.swingT or 0) - 1 -- 4789
	end -- 4789
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4789
		local dd = p.depth - (e.depth or 0) -- 4792
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4793
	end -- 4793
end -- 4751
function Play.prototype.stepBreaker(self, e, dt) -- 4798
	local p = self.player -- 4799
	if e.awake ~= true then -- 4799
		if math.abs(p.x - e.x) < 560 then -- 4799
			e.awake = true -- 4802
		else -- 4802
			return -- 4804
		end -- 4804
	end -- 4804
	local target = nil -- 4807
	local bestD = 1000000000 -- 4808
	local i = 0 -- 4809
	do -- 4809
		i = 0 -- 4810
		while i < #self.boxes do -- 4810
			do -- 4810
				local b = self.boxes[i + 1] -- 4811
				if b.breakable == nil or b.broken == true then -- 4811
					goto __continue785 -- 4813
				end -- 4813
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4815
				if d < bestD then -- 4815
					bestD = d -- 4817
					target = b -- 4818
				end -- 4818
			end -- 4818
			::__continue785:: -- 4818
			i = i + 1 -- 4810
		end -- 4810
	end -- 4810
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4821
	local dx = tx - e.x -- 4822
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4823
	if math.abs(dx) > reach then -- 4823
		local before = e.x -- 4825
		local nextX = math.max( -- 4826
			self.room.minX + 16, -- 4826
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4826
		) -- 4826
		if not self:enemyBlockedAtX(e, nextX) then -- 4826
			e.x = nextX -- 4828
		end -- 4828
		if math.abs(e.x - before) < 0.3 then -- 4828
			e.depth = math.max( -- 4831
				-32, -- 4831
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4831
			) -- 4831
		end -- 4831
	elseif (e.swingT or 0) <= 0 then -- 4831
		e.swingT = 64 -- 4834
		if target ~= nil then -- 4834
			self:damageProp(target, 2) -- 4836
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4836
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4839
			self.craftT = 0 -- 4840
			self.hp = self.hp - 1 -- 4841
			self:emit("actorHit", { -- 4842
				target = "player", -- 4842
				amount = 1, -- 4842
				hp = self.hp, -- 4842
				maxHp = self.maxHp, -- 4842
				enemyX = e.x -- 4842
			}) -- 4842
			self:flashSet("破障手近身", 0.8) -- 4843
			if self.hp <= 0 then -- 4843
				self:campaignFailed() -- 4845
				return -- 4846
			end -- 4846
		end -- 4846
	end -- 4846
	if (e.swingT or 0) > 0 then -- 4846
		e.swingT = (e.swingT or 0) - 1 -- 4851
	end -- 4851
end -- 4798
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4856
	local half = e.w * 0.5 -- 4857
	local d = e.depth or 0 -- 4858
	local i = 0 -- 4859
	do -- 4859
		i = 0 -- 4860
		while i < #self.boxes do -- 4860
			do -- 4860
				local b = self.boxes[i + 1] -- 4861
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4861
					goto __continue798 -- 4863
				end -- 4863
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4863
					goto __continue798 -- 4866
				end -- 4866
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4866
					return true -- 4869
				end -- 4869
			end -- 4869
			::__continue798:: -- 4869
			i = i + 1 -- 4860
		end -- 4860
	end -- 4860
	return false -- 4872
end -- 4856
function Play.prototype.campaignFailed(self) -- 4875
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4875
		if self.escortFailed then -- 4875
			return -- 4880
		end -- 4880
		if self.useEscortDeathSummary then -- 4880
			local story = self.run.story -- 4882
			local st = story.talents -- 4883
			local ranksCopy = { -- 4884
				vitality = st and st.ranks.vitality or 0, -- 4885
				guard = st and st.ranks.guard or 0, -- 4886
				stride = st and st.ranks.stride or 0, -- 4887
				focus = st and st.ranks.focus or 0, -- 4888
				push_force = st and st.ranks.push_force or 0, -- 4889
				echo_wide = st and st.ranks.echo_wide or 0, -- 4890
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4891
				salvage = st and st.ranks.salvage or 0 -- 4892
			} -- 4892
			local cleared = 0 -- 4894
			local segKeys = { -- 4895
				"escort1", -- 4895
				"escort2", -- 4895
				"escort3", -- 4895
				"escort4", -- 4895
				"escort5" -- 4895
			} -- 4895
			local si = 0 -- 4896
			do -- 4896
				si = 0 -- 4897
				while si < #segKeys do -- 4897
					if story.segments[segKeys[si + 1]] == true then -- 4897
						cleared = cleared + 1 -- 4899
					end -- 4899
					si = si + 1 -- 4897
				end -- 4897
			end -- 4897
			self.escortFailed = true -- 4902
			self.escortFailedTicks = 0 -- 4903
			self.talentModalActive = false -- 4904
			self.craftBench.active = false -- 4905
			self.reloadT = 0 -- 4906
			self:closeReloadPuzzle() -- 4907
			self.gripping = false -- 4908
			self.escortSummary = { -- 4909
				roomKey = self.room.key, -- 4910
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4911
				seed = st ~= nil and st.randomState or self.run.seed, -- 4912
				equippedWeapon = self.equippedWeapon, -- 4913
				segmentsCleared = cleared, -- 4914
				ranks = ranksCopy -- 4915
			} -- 4915
			self:resetEscortAttempt() -- 4917
			self:flashSet("折返山道 · 重整再赴", 2) -- 4918
			self:log("男主线折返 · 展示小结") -- 4919
			self:emit("campaignFailed", { -- 4920
				room = self.room.key, -- 4921
				hp = 0, -- 4921
				maxHp = self.maxHp, -- 4921
				reset = true, -- 4922
				to = "escort1", -- 4922
				route = self.storyRoute, -- 4922
				summary = true -- 4922
			}) -- 4922
			return -- 4924
		end -- 4924
		self:restartEscortRun() -- 4926
		return -- 4927
	end -- 4927
	local p = self.player -- 4929
	self.hp = self.maxHp -- 4930
	self.invulnT = INVULN_RESPAWN_TICKS -- 4931
	self.reloadT = 0 -- 4932
	self:closeReloadPuzzle() -- 4933
	self.gripping = false -- 4934
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4935
	self:log("被击倒") -- 4936
	p.x = self.room.minX + 90 -- 4937
	p.y = 0 -- 4938
	p.depth = 0 -- 4939
	p.vx = 0 -- 4940
	p.vy = 0 -- 4941
	p.onGround = true -- 4942
	p.rollT = 0 -- 4943
	self.partner.x = p.x - 50 -- 4944
	self.partner.y = 0 -- 4945
	self.partner.depth = 0 -- 4946
	self.cam.x = p.x -- 4947
	local i = 0 -- 4948
	do -- 4948
		i = 0 -- 4949
		while i < #self.enemies do -- 4949
			do -- 4949
				local e = self.enemies[i + 1] -- 4950
				if not e.alive then -- 4950
					goto __continue810 -- 4952
				end -- 4952
				e.x = e.homeX == nil and e.x or e.homeX -- 4954
				e.warnT = 0 -- 4955
				e.fireCd = 40 -- 4956
				e.swingT = 0 -- 4957
				e.awake = false -- 4958
			end -- 4958
			::__continue810:: -- 4958
			i = i + 1 -- 4949
		end -- 4949
	end -- 4949
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4960
end -- 4875
function Play.prototype.isEscortRoom(self) -- 4964
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4965
end -- 4964
function Play.prototype.confirmEscortRestart(self) -- 4969
	if not self.escortFailed then -- 4969
		return false -- 4971
	end -- 4971
	self:requestRoom("escort1", "男主线失败重开") -- 4973
	return true -- 4974
end -- 4969
function Play.prototype.restartEscortRun(self) -- 4978
	self:resetEscortAttempt() -- 4979
	self:requestRoom("escort1", "男主线失败重开") -- 4980
end -- 4978
function Play.prototype.resetEscortAttempt(self) -- 4988
	local story = self.run.story -- 4989
	local inv = self.run.inventory -- 4990
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4991
	local nextAttempt = prevAttempt + 1 -- 4992
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4993
	if vitBonus > 0 then -- 4993
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4995
		story.maxHp = self.maxHp -- 4996
	end -- 4996
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4998
	self.hp = self.maxHp -- 4999
	story.hp = self.maxHp -- 5000
	story.cp = nil -- 5001
	self.checkpointSnap = nil -- 5002
	story.carry = false -- 5003
	self.carryOn = false -- 5004
	story.craftedWeapon = "" -- 5005
	self.equippedWeapon = "standard_gun" -- 5006
	story.equippedWeapon = "standard_gun" -- 5007
	story.escortDone = false -- 5008
	self.escortDone = false -- 5009
	story.segments = {} -- 5010
	inv.wood = 0 -- 5011
	inv.bell = 0 -- 5012
	inv.scrap = 0 -- 5013
	inv.wedge = 0 -- 5014
	inv.ammo = 0 -- 5015
	inv.quickbelt = 0 -- 5016
	inv.shield = 0 -- 5017
	inv.pass = 0 -- 5018
	local taken = self.run.taken -- 5019
	local keys = __TS__ObjectKeys(taken) -- 5020
	local i = 0 -- 5021
	do -- 5021
		i = 0 -- 5022
		while i < #keys do -- 5022
			local k = keys[i + 1] -- 5023
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5023
				__TS__Delete(taken, k) -- 5025
			end -- 5025
			i = i + 1 -- 5022
		end -- 5022
	end -- 5022
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5028
	do -- 5028
		i = 0 -- 5029
		while i < #propKeys do -- 5029
			local pk = propKeys[i + 1] -- 5030
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5030
				__TS__Delete(self.run.props, pk) -- 5033
			end -- 5033
			i = i + 1 -- 5029
		end -- 5029
	end -- 5029
	self.bracedShield = nil -- 5036
	self.talentModalActive = false -- 5037
	self.run.joined = true -- 5038
	self.reloadT = 0 -- 5039
	self:closeReloadPuzzle() -- 5040
	self.gripping = false -- 5041
	self.sessionDirty = true -- 5042
	self:flashSet( -- 5043
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5043
		2 -- 5043
	) -- 5043
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5044
	if not self.useEscortDeathSummary then -- 5044
		self:emit("campaignFailed", { -- 5046
			room = self.room.key, -- 5047
			hp = 0, -- 5047
			maxHp = self.maxHp, -- 5047
			reset = true, -- 5048
			to = "escort1", -- 5048
			route = self.storyRoute, -- 5048
			attempt = nextAttempt -- 5048
		}) -- 5048
	end -- 5048
end -- 4988
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5054
	local i = 0 -- 5055
	do -- 5055
		i = 0 -- 5056
		while i < #self.enemies do -- 5056
			do -- 5056
				if i == skipIndex then -- 5056
					goto __continue827 -- 5058
				end -- 5058
				local e = self.enemies[i + 1] -- 5060
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5060
					goto __continue827 -- 5062
				end -- 5062
				e.awake = true -- 5064
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5065
				e.warnT = 0 -- 5066
			end -- 5066
			::__continue827:: -- 5066
			i = i + 1 -- 5056
		end -- 5056
	end -- 5056
end -- 5054
function Play.prototype.stepEnemies(self, dt, input) -- 5070
	local i = 0 -- 5071
	do -- 5071
		i = 0 -- 5072
		while i < #self.enemies do -- 5072
			local e = self.enemies[i + 1] -- 5073
			if e.hitT > 0 then -- 5073
				e.hitT = e.hitT - dt -- 5075
			end -- 5075
			i = i + 1 -- 5072
		end -- 5072
	end -- 5072
	if self.coveredFlash > 0 then -- 5072
		self.coveredFlash = self.coveredFlash - dt -- 5079
	end -- 5079
	if self.isCampaign then -- 5079
		self:stepCampaignEnemies(dt, input) -- 5082
		return -- 5083
	end -- 5083
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5086
	if (self.room.key ~= "gate" or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5086
		return -- 5088
	end -- 5088
	do -- 5088
		i = 0 -- 5090
		while i < #self.enemies do -- 5090
			do -- 5090
				local e = self.enemies[i + 1] -- 5091
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5091
					goto __continue838 -- 5093
				end -- 5093
				if e.warnT > 0 then -- 5093
					e.warnT = e.warnT - 1 -- 5096
					if e.warnT <= 0 then -- 5096
						self:enemyFire(e, input) -- 5098
					end -- 5098
					goto __continue838 -- 5100
				end -- 5100
				if e.fireCd > 0 then -- 5100
					e.fireCd = e.fireCd - 1 -- 5103
					if e.fireCd <= 0 then -- 5103
						e.warnT = WARN_TICKS -- 5105
					end -- 5105
				else -- 5105
					e.warnT = WARN_TICKS -- 5109
				end -- 5109
			end -- 5109
			::__continue838:: -- 5109
			i = i + 1 -- 5090
		end -- 5090
	end -- 5090
end -- 5070
function Play.prototype.enemyFire(self, e, input) -- 5115
	local p = self.player -- 5116
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5116
		self:flashSet("枪声响在远处", 0.4) -- 5118
		e.fireCd = FIRE_COOLDOWN -- 5119
		return -- 5120
	end -- 5120
	if self:blockedShot(e, p) then -- 5120
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5123
		e.fireCd = FIRE_COOLDOWN -- 5124
		return -- 5125
	end -- 5125
	local cover = self:blockedByCover(e, p) -- 5128
	local hugging = cover ~= nil -- 5129
	self.coverBlocking = hugging -- 5130
	local covered = hugging and input.cover.held -- 5131
	if covered then -- 5131
		self.coveredFlash = 0.5 -- 5133
		self:flashSet("掩体挡下", 0.5) -- 5134
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5135
		e.fireCd = FIRE_COOLDOWN -- 5140
		return -- 5141
	end -- 5141
	if self.invulnT > 0 then -- 5141
		e.fireCd = FIRE_COOLDOWN -- 5144
		return -- 5145
	end -- 5145
	self.invulnT = INVULN_HIT_TICKS -- 5147
	self.hp = self.hp - 1 -- 5148
	self:emit("actorHit", { -- 5149
		target = "player", -- 5149
		amount = 1, -- 5149
		hp = self.hp, -- 5149
		maxHp = self.maxHp, -- 5149
		enemyX = e.x -- 5149
	}) -- 5149
	self:flashSet( -- 5150
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5150
		0.7 -- 5150
	) -- 5150
	e.fireCd = FIRE_COOLDOWN -- 5151
	if self.hp <= 0 then -- 5151
		if self.room.key == "tutorial" then -- 5151
			self.hp = 1 -- 5154
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 5155
		else -- 5155
			self:gateFailed() -- 5157
		end -- 5157
	end -- 5157
end -- 5115
function Play.prototype.blockedByCover(self, enemy, p) -- 5163
	local b = self:coverAt(p) -- 5164
	if b == nil then -- 5164
		return nil -- 5166
	end -- 5166
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5168
end -- 5163
function Play.prototype.gateFailed(self) -- 5172
	local ____temp_161 -- 5173
	if self.room.story == nil then -- 5173
		____temp_161 = nil -- 5173
	else -- 5173
		____temp_161 = self.room.story.gate -- 5173
	end -- 5173
	local g = ____temp_161 -- 5173
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5174
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5175
	self.gateTick = 0 -- 5176
	self.gateSpawned = 0 -- 5177
	self.enemies = {} -- 5178
	self.gateFailCount = self.gateFailCount + 1 -- 5179
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5181
	self.player.y = 0 -- 5182
	self.player.vy = 0 -- 5183
	self.player.depth = 0 -- 5184
	self.player.depthSpeed = 0 -- 5185
	self.player.onGround = true -- 5186
	self.player.crouch = false -- 5187
	self.player.h = SOLDIER_H -- 5188
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5189
	self.partner.y = 0 -- 5190
	self.partner.vy = 0 -- 5191
	self.partner.depth = 0 -- 5192
	self.partner.depthSpeed = 0 -- 5193
	self.partner.onGround = true -- 5194
	self.cam.x = self.player.x -- 5195
	self.phase = "gate-idle" -- 5196
	self.phaseTick = 0 -- 5197
	self.coverHug = false -- 5198
	self.coverBlocking = false -- 5199
	self.coverEntity = "" -- 5200
	self.gateNeedConfirm = true -- 5201
	self.gateRestartArmed = false -- 5202
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5203
end -- 5172
function Play.prototype.finishOutsideCart(self) -- 5207
	self.redCartMemoryT = 30 -- 5208
	if self.run.story ~= nil then -- 5208
		self.run.story.segments.outside_cart = true -- 5210
		self.run.story.segments.outside_memory = true -- 5211
	end -- 5211
	self.sessionDirty = true -- 5213
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5214
end -- 5207
function Play.prototype.stepInteract(self, dt, input) -- 5217
	local p = self.player -- 5218
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5219
	local calmUsed = self.calmConsumed -- 5220
	self.calmConsumed = false -- 5221
	local calming = self.escort.state == "calming" -- 5223
	self.focusCart = false -- 5224
	if self.room.key == "outside" then -- 5224
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5226
	end -- 5226
	if not calmUsed and not calming then -- 5226
		self:stepCart(dt, input) -- 5230
	end -- 5230
	if calmUsed then -- 5230
		self:flashSet("安抚 · 敲两下", 0.8) -- 5235
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5235
		if self.knockT > 0 then -- 5235
			self.knocks = self.knocks + 1 -- 5240
		else -- 5240
			self.knocks = 1 -- 5242
		end -- 5242
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5244
		self.knockT = 1.2 -- 5245
		if self.knocks >= 2 then -- 5245
			self:flashSet("敲两下", 0.8) -- 5247
			self.knocks = 0 -- 5248
		else -- 5248
			self:flashSet("敲一下", 0.5) -- 5250
		end -- 5250
	elseif self.knockT > 0 then -- 5250
		self.knockT = self.knockT - dt -- 5253
		if self.knockT <= 0 then -- 5253
			self.knocks = 0 -- 5255
		end -- 5255
	end -- 5255
	local i = 0 -- 5260
	do -- 5260
		i = 0 -- 5261
		while i < #self.room.marks do -- 5261
			do -- 5261
				local m = self.room.marks[i + 1] -- 5262
				if m.kind ~= 0 then -- 5262
					goto __continue870 -- 5264
				end -- 5264
				local subjects = {self.partner, self.player} -- 5266
				local k = 0 -- 5267
				do -- 5267
					k = 0 -- 5268
					while k < #subjects do -- 5268
						do -- 5268
							local s = subjects[k + 1] -- 5269
							if not s.alive then -- 5269
								goto __continue873 -- 5271
							end -- 5271
							local dx = s.x - m.x -- 5273
							local dy = s.y - m.y -- 5274
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5274
								self.checkpoint = m.x -- 5276
								self.checkpointCartAxle = self.cartAxle -- 5277
								if self.isCampaign then -- 5277
									self:captureCheckpoint(m.x) -- 5280
								end -- 5280
								if self.room.cart.bodyW > 0 then -- 5280
									if self.cartDocked then -- 5280
										self:flashSet("检查点 · 车已落窝", 1) -- 5284
									else -- 5284
										self:flashSet("检查点 · 车还没到位", 1) -- 5286
									end -- 5286
								else -- 5286
									self:flashSet("检查点", 1) -- 5289
								end -- 5289
							end -- 5289
						end -- 5289
						::__continue873:: -- 5289
						k = k + 1 -- 5268
					end -- 5268
				end -- 5268
			end -- 5268
			::__continue870:: -- 5268
			i = i + 1 -- 5261
		end -- 5261
	end -- 5261
	self:checkCarryGate() -- 5295
end -- 5217
function Play.prototype.bottleAimHeld(self, input) -- 5298
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5299
end -- 5298
function Play.prototype.cancelBottleAim(self, input) -- 5303
	self.aimHold = 0 -- 5304
	self.bottleAimX = -1 -- 5305
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5306
end -- 5303
function Play.prototype.bottleOnShelf(self) -- 5309
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5310
end -- 5309
function Play.prototype.canPickUpBottle(self) -- 5313
	local bottle = self.room.bottle -- 5314
	if bottle == nil or not self:bottleOnShelf() then -- 5314
		return false -- 5315
	end -- 5315
	local dx = self.player.x - bottle.x -- 5316
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5317
	local dz = self.player.depth -- 5318
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5319
end -- 5313
function Play.prototype.stepVillage(self, dt, input) -- 5323
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 5323
		return -- 5325
	end -- 5325
	local p = self.player -- 5327
	local scav = self.room.scavenger -- 5328
	if input.interact.pressed and self:canPickUpBottle() then -- 5328
		self.hasBottle = true -- 5332
		self:flashSet("拾起瓶子", 0.8) -- 5333
	end -- 5333
	if self.hasBottle then -- 5333
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5338
		local rawAimHeld = self:bottleAimHeld(input) -- 5339
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5340
		if input.bottleCanceled then -- 5340
			self:cancelBottleAim(input) -- 5342
		elseif self.bottleAimCancelLatch then -- 5342
			self.bottleAimCancelLatch = rawAimHeld -- 5344
		elseif rawAimHeld then -- 5344
			self.aimHold = self.aimHold + dt -- 5346
			if self.aimHold > 1.2 then -- 5346
				self.aimHold = 1.2 -- 5348
			end -- 5348
			local cached = self:bottleEnd() -- 5352
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5352
				local bx = self.room.basinX -- 5355
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5356
				if dBasin <= 38 then -- 5356
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5358
				end -- 5358
			end -- 5358
			self.bottleAimX = cached.x -- 5361
			self.bottleAimY = cached.y -- 5362
			self.bottleAimDepth = cached.depth -- 5363
			self.bottleAimHitBasin = cached.hitBasin -- 5364
		else -- 5364
			if rawAimReleased then -- 5364
				if self.aimHold < 0.12 then -- 5364
					self:flashSet( -- 5368
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5369
						0.9 -- 5372
					) -- 5372
				else -- 5372
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5375
					self:throwBottle(____end) -- 5378
				end -- 5378
			end -- 5378
			self:cancelBottleAim() -- 5381
		end -- 5381
	else -- 5381
		self.aimHold = 0 -- 5384
		self.bottleAimX = -1 -- 5385
		self.bottleAimCancelLatch = false -- 5386
	end -- 5386
	local fly = self.bottleFly -- 5391
	if fly ~= nil then -- 5391
		fly.t = fly.t + dt -- 5393
		fly.x = fly.x0 + fly.vx * fly.t -- 5394
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5395
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5396
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5396
			self:landBottle(fly) -- 5398
		end -- 5398
	end -- 5398
	if self.bottleLandT > 0 then -- 5398
		self.bottleLandT = self.bottleLandT - dt -- 5402
	end -- 5402
	if scav ~= nil then -- 5402
		self:stepScav(dt, scav) -- 5406
	end -- 5406
	local line = self.room.passLine -- 5409
	if line ~= nil and not self.passed and p.x >= line then -- 5409
		self.passed = true -- 5411
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5412
	end -- 5412
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5415
	if underTable then -- 5415
		self.footHintT = self.footHintT - 1 -- 5417
		if self.footHintT <= 0 then -- 5417
			self.footHintT = 90 -- 5419
			local sdx = self.scavX - p.x -- 5420
			local sdz = self.scavDepth - p.depth -- 5421
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5422
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5423
			local heard = self.scavState == "chase" or near and not walkingAway -- 5424
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5425
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5426
		end -- 5426
	else -- 5426
		self.footHintT = 0 -- 5429
	end -- 5429
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5429
		self.ditchHinted = true -- 5433
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5434
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5435
	end -- 5435
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5438
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5438
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5441
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5442
	end -- 5442
end -- 5323
function Play.prototype.bottleEnd(self) -- 5447
	if self.bottleMapper ~= nil then -- 5447
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5449
		hit.x = math.max( -- 5450
			self.room.minX + 12, -- 5450
			math.min(self.room.maxX - 12, hit.x) -- 5450
		) -- 5450
		return hit -- 5451
	end -- 5451
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5453
	local clampedX = math.max( -- 5456
		self.room.minX + 12, -- 5456
		math.min(self.room.maxX - 12, aim.x) -- 5456
	) -- 5456
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5457
	return {x = clampedX, y = g, depth = 0} -- 5458
end -- 5447
function Play.prototype.throwBottle(self, ____end) -- 5462
	local tx = ____end.x -- 5463
	local ty = ____end.y -- 5464
	local p = self.player -- 5465
	local dir = tx >= p.x and 1 or -1 -- 5467
	p.facing = dir -- 5468
	local x0 = p.x + dir * 10 -- 5469
	local y0 = p.y + p.h * 0.7 -- 5470
	self.bottleTargetX = tx -- 5471
	self.bottleTargetY = ty -- 5472
	self.bottleSurfaceY = ty -- 5473
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5474
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5475
	self.bottleFly = { -- 5476
		x = x0, -- 5476
		y = y0, -- 5476
		x0 = x0, -- 5476
		y0 = y0, -- 5476
		vx = vx, -- 5476
		vy = vy, -- 5476
		t = 0, -- 5476
		startDepth = p.depth, -- 5476
		target = ____end -- 5476
	} -- 5476
	self.hasBottle = false -- 5477
	self:flashSet("投出", 0.4) -- 5478
	self:emit( -- 5479
		"bottleThrown", -- 5479
		{ -- 5479
			fromX = x0, -- 5480
			fromY = y0, -- 5481
			targetX = tx, -- 5482
			targetY = ty, -- 5483
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5484
		} -- 5484
	) -- 5484
end -- 5462
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5489
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5489
		return "soft" -- 5491
	end -- 5491
	local ____hitBasin_162 = hitBasin -- 5493
	if ____hitBasin_162 == nil then -- 5493
		____hitBasin_162 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5493
	end -- 5493
	if ____hitBasin_162 then -- 5493
		return "iron" -- 5494
	end -- 5494
	return "brick" -- 5496
end -- 5489
function Play.prototype.landBottle(self, fly) -- 5500
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5501
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5502
	local s = self.room.scavenger -- 5503
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5504
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5505
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5506
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5507
	self.bottleFly = nil -- 5508
	self.bottleTargetX = -1 -- 5509
	self.bottleTargetY = 0 -- 5510
	self.bottleSurfaceY = -1 -- 5511
	self.bottleLandX = x -- 5512
	self.bottleLandY = y -- 5513
	self.bottleLandDepth = fly.target.depth -- 5514
	self.bottleLandSurface = surface -- 5515
	self.bottleLandT = 0.9 -- 5516
	self:emit("bottleLanded", { -- 5517
		x = x, -- 5518
		y = y, -- 5519
		surface = surface, -- 5520
		heard = heard, -- 5521
		resonance = surface == "iron", -- 5522
		stallTicks = heard and stallTicks or 0, -- 5523
		scavState = self.scavState -- 5524
	}) -- 5524
	self:hearBottle(x, surface, fly.target.depth) -- 5526
end -- 5500
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5530
	if surface == nil then -- 5530
		surface = "brick" -- 5530
	end -- 5530
	if landDepth == nil then -- 5530
		landDepth = SCAVENGER_DEPTH -- 5530
	end -- 5530
	local s = self.room.scavenger -- 5531
	if s == nil then -- 5531
		return -- 5533
	end -- 5533
	if surface == "soft" then -- 5533
		self:flashSet("落在软土 · 没出声", 0.8) -- 5536
		return -- 5537
	end -- 5537
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5539
	if math.abs(x - self.scavX) > effRange then -- 5539
		self:flashSet("落地 · 他没听见", 0.6) -- 5541
		return -- 5542
	end -- 5542
	self.scavState = "turn" -- 5544
	self.scavT = s.hearTicks -- 5545
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5546
	local road = self.room.depth -- 5548
	local minD = road ~= nil and road.min + 12 or -40 -- 5549
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5550
	self.scavTargetDepth = surface == "iron" and math.max( -- 5551
		minD, -- 5552
		math.min(maxD, 14) -- 5552
	) or math.max( -- 5552
		minD, -- 5553
		math.min(maxD, landDepth) -- 5553
	) -- 5553
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5554
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5555
end -- 5530
function Play.prototype.stepScav(self, dt, s) -- 5559
	if self.scavState == "chase" then -- 5559
		return -- 5562
	end -- 5562
	if self.scavState == "turn" then -- 5562
		self.scavT = self.scavT - 1 -- 5565
		if self.scavT <= 0 then -- 5565
			self.scavState = "walk" -- 5567
		end -- 5567
		return -- 5569
	end -- 5569
	if self.scavState == "walk" then -- 5569
		local moved = self:moveNpcOnPlane( -- 5572
			self.scavX, -- 5572
			self.scavDepth, -- 5572
			self.scavTargetX, -- 5572
			self.scavTargetDepth, -- 5572
			s.approachSpeed, -- 5572
			dt, -- 5572
			14, -- 5572
			9, -- 5572
			s.h -- 5572
		) -- 5572
		self.scavX = moved.x -- 5573
		self.scavDepth = moved.depth -- 5574
		if moved.arrived then -- 5574
			self.scavState = "stall" -- 5576
			self.scavT = s.stallTicks + self.scavStallBonus -- 5577
			self.scavStallBonus = 0 -- 5578
			return -- 5579
		end -- 5579
		return -- 5581
	end -- 5581
	if self.scavState == "stall" then -- 5581
		self.scavT = self.scavT - 1 -- 5584
		if self.scavT <= 0 then -- 5584
			self.scavState = "back" -- 5586
		end -- 5586
		return -- 5588
	end -- 5588
	if self.scavState == "back" then -- 5588
		local homeX = math.max( -- 5591
			s.x0, -- 5591
			math.min(s.x1, self.scavX) -- 5591
		) -- 5591
		local moved = self:moveNpcOnPlane( -- 5592
			self.scavX, -- 5592
			self.scavDepth, -- 5592
			homeX, -- 5592
			SCAVENGER_DEPTH, -- 5592
			s.approachSpeed, -- 5592
			dt, -- 5592
			14, -- 5592
			9, -- 5592
			s.h -- 5592
		) -- 5592
		self.scavX = moved.x -- 5593
		self.scavDepth = moved.depth -- 5594
		if moved.arrived then -- 5594
			self.scavDepth = SCAVENGER_DEPTH -- 5596
			self.scavState = "patrol" -- 5597
			return -- 5598
		end -- 5598
		return -- 5600
	end -- 5600
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5602
	if self.scavX >= s.x1 then -- 5602
		self.scavX = s.x1 -- 5604
		self.scavDir = -1 -- 5605
	elseif self.scavX <= s.x0 then -- 5605
		self.scavX = s.x0 -- 5607
		self.scavDir = 1 -- 5608
	end -- 5608
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5610
	if math.abs(depthBack) > 0.5 then -- 5610
		local maxD = s.patrolSpeed * 0.6 * dt -- 5612
		self.scavDepth = self.scavDepth + math.max( -- 5613
			-maxD, -- 5613
			math.min(maxD, depthBack) -- 5613
		) -- 5613
	end -- 5613
end -- 5559
function Play.prototype.stepCart(self, dt, input) -- 5621
	local p = self.player -- 5622
	local c = self.room.cart -- 5623
	if self.gripping then -- 5623
		if not input.interact.held then -- 5623
			self.gripping = false -- 5627
			self:flashSet("松开车把", 0.4) -- 5628
			return -- 5629
		end -- 5629
	else -- 5629
		if not input.interact.pressed then -- 5629
			return -- 5633
		end -- 5633
		if not self:cartHandleInReach(p) then -- 5633
			return -- 5636
		end -- 5636
		local track = c.depth or 0 -- 5638
		if self:limitDepth(p, track) ~= track then -- 5638
			return -- 5640
		end -- 5640
		p.depth = track -- 5642
		p.depthSpeed = 0 -- 5643
		self.gripping = true -- 5644
		self:flashSet("握住车把", 0.4) -- 5645
		return -- 5646
	end -- 5646
	if self.cartDocked then -- 5646
		return -- 5650
	end -- 5650
	local dir = input.moveX -- 5652
	if dir == 0 then -- 5652
		return -- 5654
	end -- 5654
	local lo = math.min(c.startX, c.endX) -- 5656
	local hi = math.max(c.startX, c.endX) -- 5657
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5658
	if next < lo then -- 5658
		next = lo -- 5660
	end -- 5660
	if next > hi then -- 5660
		next = hi -- 5663
	end -- 5663
	local delta = next - self.cartAxle -- 5665
	if delta == 0 then -- 5665
		return -- 5667
	end -- 5667
	self.cartAxle = next -- 5669
	p.x = p.x + delta -- 5670
	p.facing = dir > 0 and 1 or -1 -- 5671
	self:slideX(p, 0) -- 5672
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5672
		self.gripping = false -- 5674
		self:flashSet("跟不上了，脱手", 0.6) -- 5675
		return -- 5676
	end -- 5676
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5676
		self.cartDocked = true -- 5679
		self.gripping = false -- 5680
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5681
		self:flashSet("车轮落窝", 1.2) -- 5682
		if self.room.key == "outside" then -- 5682
			self:finishOutsideCart() -- 5684
		end -- 5684
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5684
		self:flashSet("车轮回到起点", 0.5) -- 5687
	end -- 5687
end -- 5621
function Play.prototype.requestRoom(self, key, reason) -- 5695
	if self.wantRoom ~= "" then -- 5695
		return -- 5699
	end -- 5699
	self.wantRoom = key -- 5701
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5702
end -- 5695
function Play.prototype.checkCarryGate(self) -- 5709
	if self.room.key == "checkpoint" then -- 5709
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5709
			self.carryCartAxle = self.cartAxle -- 5712
			self.carryCartDocked = self.cartDocked -- 5713
			self:requestRoom("gate", "检查站出口") -- 5714
			self:flashSet("出检查站 · 城门", 1.2) -- 5715
		end -- 5715
		return -- 5717
	end -- 5717
	if self.room.key == "outside" then -- 5717
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5717
			self.carryCartAxle = self.cartAxle -- 5723
			self.carryCartDocked = self.cartDocked -- 5724
			self:requestRoom("village", "墙根走完") -- 5725
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5726
		end -- 5726
	end -- 5726
end -- 5709
function Play.prototype.aimAt(self, wx, wy) -- 5733
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5734
	self.aimX = s.x -- 5735
	self.aimY = s.y -- 5736
end -- 5733
function Play.prototype.shoot(self, a) -- 5739
	if self.isCampaign and self.reloadT > 0 then -- 5739
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5741
		return -- 5742
	end -- 5742
	local ox = a.x + a.facing * 8 -- 5744
	local muzzleY = a.y + a.h * 0.72 -- 5745
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5746
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5748
	local dx = aim.x - ox -- 5751
	local dy = aim.y - oy -- 5752
	local len = math.sqrt(dx * dx + dy * dy) -- 5753
	if len < 0.001 then -- 5753
		dx = a.facing -- 5755
		dy = 0 -- 5756
	else -- 5756
		dx = dx / len -- 5758
		dy = dy / len -- 5759
	end -- 5759
	if dx ~= 0 then -- 5759
		a.facing = dx > 0 and 1 or -1 -- 5762
	end -- 5762
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5765
	local hitEnemy = self:raycastEnemies(ray) -- 5766
	local tEnemy = hitEnemy.t -- 5767
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5768
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5769
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5770
	local tWall = solid.t -- 5771
	local rawEffect = self:consumeReloadEffect() -- 5773
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5774
	local reloadEffect = rawEffect -- 5775
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5777
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5778
	self.trace = { -- 5780
		x0 = ox, -- 5780
		y0 = oy, -- 5780
		x1 = ox + dx * t, -- 5780
		y1 = oy + dy * t, -- 5780
		hit = hit -- 5780
	} -- 5780
	self.traceT = 0.12 -- 5781
	self:applyFireDanger(ox) -- 5782
	local killed = false -- 5783
	if hit then -- 5783
		local i = hitEnemy.index -- 5785
		local e = self.enemies[i + 1] -- 5786
		local impactY = oy + dy * tEnemy -- 5787
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5788
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5789
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5789
			local pushRank = self:talentRank("push_force") -- 5791
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5792
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5793
			e.hitT = 0.3 -- 5794
			if reloadEffect == "push" then -- 5794
				local kb = 46 + 24 * pushRank -- 5796
				e.x = math.max( -- 5797
					self.room.minX + 20, -- 5797
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5797
				) -- 5797
				if pushRank > 0 then -- 5797
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5799
				end -- 5799
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5801
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5802
			else -- 5802
				self:flashSet( -- 5804
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5804
					0.8 -- 5804
				) -- 5804
			end -- 5804
			self:emit("shotResolved", { -- 5806
				hit = true, -- 5807
				enemyIndex = i, -- 5807
				enemyX = e.x, -- 5807
				aimX = aim.x, -- 5807
				aimY = aim.y, -- 5807
				impactX = ox + dx * t, -- 5808
				impactY = oy + dy * t, -- 5808
				shield = true -- 5808
			}) -- 5808
			self:beginReload() -- 5810
			return -- 5811
		end -- 5811
		e.alive = false -- 5813
		e.hitT = 0.4 -- 5814
		killed = true -- 5815
		self:flashSet("命中", 0.6) -- 5816
		self:dropFor(e) -- 5817
		local lpRank = self:talentRank("lantern_pierce") -- 5818
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5818
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5820
			self:blindNearby(e, blindRadius, i) -- 5821
		end -- 5821
		if reloadEffect == "push" then -- 5821
			local pushRank = self:talentRank("push_force") -- 5824
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5825
			if pushRank > 0 then -- 5825
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5827
			end -- 5827
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5829
		elseif reloadEffect == "echo" then -- 5829
			local echoRank = self:talentRank("echo_wide") -- 5831
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5832
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5833
		elseif reloadEffect == "light" then -- 5833
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5835
		end -- 5835
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5835
		self:damageProp(solid.box, 1) -- 5838
	else -- 5838
		self:flashSet("打空", 0.35) -- 5840
	end -- 5840
	if self.isCampaign then -- 5840
		self:beginReload() -- 5843
	end -- 5843
	self:emit("shotResolved", { -- 5845
		hit = hit, -- 5846
		enemyIndex = hit and hitEnemy.index or -1, -- 5847
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5848
		aimX = aim.x, -- 5849
		aimY = aim.y, -- 5850
		impactX = ox + dx * t, -- 5851
		impactY = oy + dy * t -- 5852
	}) -- 5852
end -- 5739
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5857
	local i = 0 -- 5858
	do -- 5858
		i = 0 -- 5859
		while i < #self.enemies do -- 5859
			do -- 5859
				if i == skipIndex then -- 5859
					goto __continue979 -- 5861
				end -- 5861
				local e = self.enemies[i + 1] -- 5863
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5863
					goto __continue979 -- 5865
				end -- 5865
				e.warnT = 0 -- 5867
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5868
				local pushDir = e.x >= center.x and 1 or -1 -- 5869
				e.x = math.max( -- 5870
					self.room.minX + 20, -- 5870
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5870
				) -- 5870
			end -- 5870
			::__continue979:: -- 5870
			i = i + 1 -- 5859
		end -- 5859
	end -- 5859
end -- 5857
function Play.prototype.applyFireDanger(self, shotX) -- 5875
	local ____temp_168 = self.isCampaign and self.run.joined -- 5876
	if ____temp_168 then -- 5876
		local ____opt_163 = self.room.campaign -- 5876
		local ____temp_167 = (____opt_163 and ____opt_163.chapter) == "S" -- 5877
		if not ____temp_167 then -- 5877
			local ____opt_165 = self.room.campaign -- 5877
			____temp_167 = (____opt_165 and ____opt_165.chapter) == "C" -- 5877
		end -- 5877
		____temp_168 = ____temp_167 -- 5876
	end -- 5876
	local isStorySc = ____temp_168 -- 5876
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5876
		return -- 5879
	end -- 5879
	local dangerX = shotX -- 5881
	local best = -1 -- 5882
	local bestD = 1000000000 -- 5883
	local i = 0 -- 5884
	do -- 5884
		i = 0 -- 5885
		while i < #self.enemies do -- 5885
			do -- 5885
				local e = self.enemies[i + 1] -- 5886
				if not e.alive then -- 5886
					goto __continue985 -- 5888
				end -- 5888
				local d = math.abs(e.x - self.partner.x) -- 5890
				if d < bestD then -- 5890
					bestD = d -- 5892
					best = i -- 5893
				end -- 5893
			end -- 5893
			::__continue985:: -- 5893
			i = i + 1 -- 5885
		end -- 5885
	end -- 5885
	if best >= 0 then -- 5885
		dangerX = self.enemies[best + 1].x -- 5897
	end -- 5897
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5897
		return -- 5901
	end -- 5901
	local exposed = self:childExposed(dangerX) -- 5903
	local before = self.escort.fear -- 5904
	local dangerId = self.nextDangerId -- 5905
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5906
	self.nextDangerId = self.nextDangerId + 1 -- 5907
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5908
	if after > before then -- 5908
		self:flashSet( -- 5910
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5910
			1 -- 5910
		) -- 5910
	elseif not exposed then -- 5910
		self:flashSet("枪声没够到她", 0.5) -- 5912
	end -- 5912
end -- 5875
function Play.prototype.childExposed(self, dangerX) -- 5917
	local c = self.partner -- 5918
	if not c.alive then -- 5918
		return false -- 5920
	end -- 5920
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5920
		self.boxes, -- 5923
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5923
	) then -- 5923
		return false -- 5924
	end -- 5924
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5924
		return false -- 5927
	end -- 5927
	local toDanger = dangerX - c.x -- 5929
	local toPlayer = self.player.x - c.x -- 5930
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5930
		return false -- 5933
	end -- 5933
	return true -- 5935
end -- 5917
function Play.prototype.raycastEnemies(self, ray) -- 5939
	local best = -1 -- 5940
	local bestI = -1 -- 5941
	do -- 5941
		local i = 0 -- 5942
		while i < #self.enemies do -- 5942
			do -- 5942
				local e = self.enemies[i + 1] -- 5943
				if not e.alive then -- 5943
					goto __continue1000 -- 5945
				end -- 5945
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5947
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5948
				if t >= 0 and (best < 0 or t < best) then -- 5948
					best = t -- 5950
					bestI = i -- 5951
				end -- 5951
			end -- 5951
			::__continue1000:: -- 5951
			i = i + 1 -- 5942
		end -- 5942
	end -- 5942
	return {t = best, index = bestI} -- 5954
end -- 5939
function Play.prototype.raycastWorld(self, ray) -- 5957
	return self:raycastSolid(ray).t -- 5958
end -- 5957
function Play.prototype.raycastSolid(self, ray) -- 5962
	local best = -1 -- 5963
	local bestBox = nil -- 5964
	for ____, box in ipairs(self.boxes) do -- 5965
		do -- 5965
			if box.broken == true or box.hidden == true then -- 5965
				goto __continue1005 -- 5967
			end -- 5967
			local t = hitBox(ray, box) -- 5972
			if t > 2 and (best < 0 or t < best) then -- 5972
				best = t -- 5975
				bestBox = box -- 5976
			end -- 5976
		end -- 5976
		::__continue1005:: -- 5976
	end -- 5976
	if ray.dy < 0 then -- 5976
		local t = -ray.y / ray.dy -- 5980
		if t >= 0 and (best < 0 or t < best) then -- 5980
			best = t -- 5982
			bestBox = nil -- 5983
		end -- 5983
	end -- 5983
	return {t = best, box = bestBox} -- 5986
end -- 5962
function Play.prototype.dropFor(self, e) -- 5990
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5990
		return -- 5992
	end -- 5992
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5992
		return -- 5995
	end -- 5995
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5997
	local ____self_pickups_169 = self.pickups -- 5997
	____self_pickups_169[#____self_pickups_169 + 1] = { -- 5998
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5999
		kind = e.drop, -- 5999
		x = e.x, -- 5999
		y = e.y, -- 5999
		depth = e.depth, -- 6000
		label = label .. " ×1" -- 6000
	} -- 6000
	self:log("掉落 " .. label) -- 6002
end -- 5990
function Play.prototype.damageProp(self, b, amount) -- 6006
	if b.breakable == nil or b.broken == true then -- 6006
		return -- 6008
	end -- 6008
	local ____b_breakable_170, ____hp_171 = b.breakable, "hp" -- 6008
	____b_breakable_170[____hp_171] = ____b_breakable_170[____hp_171] - amount -- 6010
	if b.breakable.hp > 0 then -- 6010
		if b.id ~= nil then -- 6010
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6013
			state.hp = b.breakable.hp -- 6014
			self.run.props[b.id] = state -- 6015
		end -- 6015
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6017
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6018
		return -- 6019
	end -- 6019
	b.broken = true -- 6021
	for ____, other in ipairs(self.boxes) do -- 6022
		if other.id ~= nil and other.id == b.id then -- 6022
			other.broken = true -- 6024
		end -- 6024
	end -- 6024
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6027
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6028
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6029
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6030
end -- 6006
function Play.prototype.slideDepth(self, a, distance) -- 6034
	a.depth = self:limitDepth(a, a.depth + distance) -- 6035
end -- 6034
function Play.prototype.limitDepth(self, a, target) -- 6038
	local road = self.room.depth -- 6039
	if road == nil or target == a.depth then -- 6039
		return a.depth -- 6041
	end -- 6041
	local next = math.max( -- 6043
		road.min, -- 6043
		math.min(road.max, target) -- 6043
	) -- 6043
	local half = a.w / 2 -- 6044
	for ____, b in ipairs(self.boxes) do -- 6045
		do -- 6045
			local footprint = b.depth -- 6046
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6046
				goto __continue1024 -- 6051
			end -- 6051
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6053
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6054
			if a.depth <= front and next > front then -- 6054
				next = front -- 6056
			elseif a.depth >= back and next < back then -- 6056
				next = back -- 6058
			end -- 6058
		end -- 6058
		::__continue1024:: -- 6058
	end -- 6058
	return next -- 6061
end -- 6038
function Play.prototype.cartLatchBounds(self) -- 6065
	if self.room.key ~= "outside" or self.cartDocked then -- 6065
		return nil -- 6066
	end -- 6066
	local arch = self.room.arch -- 6067
	local halfWidth = self.room.cart.bodyW / 2 -- 6068
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6069
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6070
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6071
end -- 6065
function Play.prototype.slideX(self, a, dx) -- 6075
	local nx = a.x + dx -- 6076
	local half = a.w / 2 -- 6077
	local room = self.room -- 6078
	nx = math.max( -- 6079
		room.minX + half, -- 6079
		math.min(room.maxX - half, nx) -- 6079
	) -- 6079
	local i = 0 -- 6080
	do -- 6080
		i = 0 -- 6081
		while i < #self.boxes do -- 6081
			do -- 6081
				local b = self.boxes[i + 1] -- 6082
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6082
					goto __continue1033 -- 6084
				end -- 6084
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6084
					goto __continue1033 -- 6087
				end -- 6087
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6087
					goto __continue1033 -- 6090
				end -- 6090
				if nx + half > b.x0 and nx - half < b.x1 then -- 6090
					if a.x <= b.x0 then -- 6090
						nx = b.x0 - half -- 6094
					elseif a.x >= b.x1 then -- 6094
						nx = b.x1 + half -- 6096
					else -- 6096
						nx = a.x -- 6098
					end -- 6098
				end -- 6098
			end -- 6098
			::__continue1033:: -- 6098
			i = i + 1 -- 6081
		end -- 6081
	end -- 6081
	local latch = self:cartLatchBounds() -- 6102
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6102
		if a.x <= latch.x then -- 6102
			nx = latch.x - half -- 6107
		elseif a.x >= latch.x + latch.width then -- 6107
			nx = latch.x + latch.width + half -- 6109
		else -- 6109
			nx = a.x -- 6111
		end -- 6111
	end -- 6111
	a.x = nx -- 6114
end -- 6075
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6118
	local gMul = 1 -- 6119
	if usePlayerFeel == true then -- 6119
		if self.jumpCutActive and a.vy > 80 then -- 6119
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6123
		end -- 6123
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6123
			gMul = 0.8 -- 6126
		elseif not a.onGround and a.vy < -55 then -- 6126
			gMul = 1.24 -- 6128
		end -- 6128
	end -- 6128
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6131
	if a.vy < -900 then -- 6131
		a.vy = -900 -- 6133
	end -- 6133
	local ny = a.y + a.vy * dt -- 6135
	local half = a.w / 2 -- 6136
	if a.vy <= 0 then -- 6136
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6139
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6140
		local ground = self:groundAt( -- 6141
			a.x, -- 6141
			a.y + 0.5 + reach, -- 6141
			half, -- 6141
			a.depth, -- 6141
			crouchRise -- 6141
		) -- 6141
		if ny <= ground then -- 6141
			ny = ground -- 6143
			a.vy = 0 -- 6144
			a.onGround = true -- 6145
		else -- 6145
			a.onGround = false -- 6147
		end -- 6147
	else -- 6147
		a.onGround = false -- 6150
		local i = 0 -- 6151
		do -- 6151
			i = 0 -- 6152
			while i < #self.boxes do -- 6152
				do -- 6152
					local b = self.boxes[i + 1] -- 6153
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6153
						goto __continue1056 -- 6155
					end -- 6155
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6155
						goto __continue1056 -- 6158
					end -- 6158
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6158
						goto __continue1056 -- 6161
					end -- 6161
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6161
						ny = b.y0 - a.h -- 6164
						a.vy = 0 -- 6165
					end -- 6165
				end -- 6165
				::__continue1056:: -- 6165
				i = i + 1 -- 6152
			end -- 6152
		end -- 6152
	end -- 6152
	a.y = ny -- 6169
end -- 6118
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6173
	if depth == nil then -- 6173
		depth = 0 -- 6173
	end -- 6173
	if crouchRise == nil then -- 6173
		crouchRise = 0 -- 6173
	end -- 6173
	local g = -9999 -- 6174
	local i = 0 -- 6175
	do -- 6175
		i = 0 -- 6176
		while i < #self.floors do -- 6176
			local f = self.floors[i + 1] -- 6177
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6177
				g = f.y1 -- 6180
			end -- 6180
			i = i + 1 -- 6176
		end -- 6176
	end -- 6176
	do -- 6176
		i = 0 -- 6183
		while i < #self.boxes do -- 6183
			do -- 6183
				local b = self.boxes[i + 1] -- 6184
				if b.broken == true or b.hidden == true or b.soft == true then -- 6184
					goto __continue1066 -- 6186
				end -- 6186
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6188
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6188
					g = b.y1 -- 6191
				end -- 6191
			end -- 6191
			::__continue1066:: -- 6191
			i = i + 1 -- 6183
		end -- 6183
	end -- 6183
	return g -- 6194
end -- 6173
function Play.prototype.updateCamera(self, dt) -- 6197
	local p = self.player -- 6198
	local tx = p.x + p.facing * 30 -- 6199
	local ty = p.y + CAM_LOOK_UP -- 6200
	local k = math.min(1, CAM_FOLLOW * dt) -- 6201
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6202
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6203
end -- 6197
function Play.prototype.clampCamera(self, w, h) -- 6207
	local room = self.room -- 6208
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6209
	local spanX = room.maxX - room.minX -- 6210
	if spanX <= halfW * 2 then -- 6210
		self.cam.x = (room.minX + room.maxX) / 2 -- 6212
	else -- 6212
		self.cam.x = math.max( -- 6214
			room.minX + halfW, -- 6214
			math.min(room.maxX - halfW, self.cam.x) -- 6214
		) -- 6214
	end -- 6214
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6217
	local spanY = room.height -- 6218
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6219
	if spanY <= halfH * 2 then -- 6219
		self.cam.y = camY -- 6221
	else -- 6221
		self.cam.y = math.max( -- 6223
			camY, -- 6223
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6223
		) -- 6223
	end -- 6223
end -- 6207
function Play.prototype.flashSet(self, text, t) -- 6227
	self.flash = text -- 6228
	self.flashT = t -- 6229
end -- 6227
function Play.prototype.statusText(self) -- 6233
	local p = self.player -- 6234
	local parts = {} -- 6235
	local who = self.childMode and "小满" or "周戍" -- 6236
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6237
	if self.room.key == "prologue" then -- 6237
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6240
		if self.phase == "prologue-wake" then -- 6240
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6242
		elseif self.phase == "prologue-shadow" then -- 6242
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6244
		elseif self.phase == "prologue-escape" then -- 6244
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6246
		elseif self.phase == "prologue-hide" then -- 6246
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6248
		elseif self.phase == "prologue-wait" then -- 6248
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6250
		elseif self.phase == "prologue-give" then -- 6250
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6252
		else -- 6252
			parts[#parts + 1] = "跟随" -- 6254
		end -- 6254
		if self.paused then -- 6254
			parts[#parts + 1] = "已暂停" -- 6257
		end -- 6257
		return table.concat(parts, " · ") -- 6259
	end -- 6259
	if self.room.key == "street" then -- 6259
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6262
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6263
		if self.paused then -- 6263
			parts[#parts + 1] = "已暂停" -- 6265
		end -- 6265
		return table.concat(parts, " · ") -- 6267
	end -- 6267
	if self.room.key == "gate" then -- 6267
		local ____temp_172 -- 6270
		if self.room.story == nil then -- 6270
			____temp_172 = nil -- 6270
		else -- 6270
			____temp_172 = self.room.story.gate -- 6270
		end -- 6270
		local g = ____temp_172 -- 6270
		if g ~= nil then -- 6270
			parts[#parts + 1] = self:gateLabel() -- 6272
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6273
				0, -- 6274
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6274
			))) .. " 秒" -- 6274
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6275
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6276
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6277
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6278
			if self.gateFailCount > 0 then -- 6278
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6280
			end -- 6280
			if self.flash ~= "" then -- 6280
				parts[#parts + 1] = self.flash -- 6283
			end -- 6283
		end -- 6283
		if self.paused then -- 6283
			parts[#parts + 1] = "已暂停" -- 6287
		end -- 6287
		return table.concat(parts, " · ") -- 6289
	end -- 6289
	if self.room.key == "forest" then -- 6289
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6292
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6293
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6294
		if self.caughtT > 0 then -- 6294
			parts[#parts + 1] = "复位中" -- 6296
		end -- 6296
		if self.paused then -- 6296
			parts[#parts + 1] = "已暂停" -- 6299
		end -- 6299
		return table.concat(parts, " · ") -- 6301
	end -- 6301
	if self.room.key == "tower" then -- 6301
		if self.phase == "tower-wait" then -- 6301
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6305
		elseif self.phase == "tower-knock" then -- 6305
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6307
		elseif self.phase == "tower-enter" then -- 6307
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6309
		elseif self.phase == "tower-desk" then -- 6309
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6311
		elseif self.phase == "tower-given" then -- 6311
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6313
		else -- 6313
			parts[#parts + 1] = "片尾" -- 6315
		end -- 6315
		if self.paused then -- 6315
			parts[#parts + 1] = "已暂停" -- 6318
		end -- 6318
		return table.concat(parts, " · ") -- 6320
	end -- 6320
	if self.room.key == "village" then -- 6320
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6323
		if self.hasBottle then -- 6323
			parts[#parts + 1] = "有瓶" -- 6325
		elseif self.bottleFly ~= nil then -- 6325
			parts[#parts + 1] = "瓶在飞" -- 6327
		else -- 6327
			parts[#parts + 1] = "空手" -- 6329
		end -- 6329
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6331
		if self.scavChase then -- 6331
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6333
		end -- 6333
		if self.passed then -- 6333
			parts[#parts + 1] = "已过通行线" -- 6336
		end -- 6336
		if self.paused then -- 6336
			parts[#parts + 1] = "已暂停" -- 6339
		end -- 6339
		return table.concat(parts, " · ") -- 6341
	end -- 6341
	local isChild = self.childMode -- 6344
	if isChild then -- 6344
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6346
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6347
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6348
	else -- 6348
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6350
		if p.rollT > 0 then -- 6350
			parts[#parts + 1] = "翻滚中" -- 6352
		end -- 6352
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6354
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6355
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6356
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6357
	end -- 6357
	if self.checkpoint >= 0 then -- 6357
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6360
	end -- 6360
	if self.paused then -- 6360
		parts[#parts + 1] = "已暂停" -- 6363
	end -- 6363
	return table.concat(parts, " · ") -- 6365
end -- 6233
function Play.prototype.aliveEnemies(self) -- 6369
	local n = 0 -- 6370
	local i = 0 -- 6371
	do -- 6371
		i = 0 -- 6372
		while i < #self.enemies do -- 6372
			if self.enemies[i + 1].alive then -- 6372
				n = n + 1 -- 6374
			end -- 6374
			i = i + 1 -- 6372
		end -- 6372
	end -- 6372
	return n -- 6377
end -- 6369
function Play.prototype.threatened(self) -- 6382
	do -- 6382
		local i = 0 -- 6383
		while i < #self.enemies do -- 6383
			local e = self.enemies[i + 1] -- 6384
			if e.alive and e.warnT > 0 then -- 6384
				return true -- 6386
			end -- 6386
			i = i + 1 -- 6383
		end -- 6383
	end -- 6383
	return false -- 6389
end -- 6382
function Play.prototype.gateSecondsLeft(self) -- 6392
	local ____temp_173 -- 6393
	if self.room.story == nil then -- 6393
		____temp_173 = nil -- 6393
	else -- 6393
		____temp_173 = self.room.story.gate -- 6393
	end -- 6393
	local g = ____temp_173 -- 6393
	if g == nil then -- 6393
		return 0 -- 6395
	end -- 6395
	return math.max( -- 6397
		0, -- 6397
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6397
	) -- 6397
end -- 6392
function Play.prototype.gateLabel(self) -- 6400
	if self.phase == "gate-idle" then -- 6400
		return "待就位" -- 6402
	end -- 6402
	if self.phase == "gate-hold" then -- 6402
		return "守点中" -- 6405
	end -- 6405
	if self.phase == "gate-send" then -- 6405
		return "送别" -- 6408
	end -- 6408
	if self.phase == "gate-farewell" then -- 6408
		return "嘱咐 " .. tostring(self.phaseTick) -- 6411
	end -- 6411
	if self.phase == "gate-count" then -- 6411
		return "数数 " .. tostring(self.countTick) -- 6414
	end -- 6414
	return "她走" -- 6416
end -- 6400
function Play.prototype.dogLabel(self) -- 6420
	if self.dogState == "ear" then -- 6420
		return "转耳" -- 6422
	end -- 6422
	if self.dogState == "chase" then -- 6422
		return "追" -- 6425
	end -- 6425
	if self.dogState == "sniff" then -- 6425
		return "停" -- 6428
	end -- 6428
	if self.dogState == "back" then -- 6428
		return "回线" -- 6431
	end -- 6431
	return "巡逻" -- 6433
end -- 6420
function Play.prototype.doorXOf(self) -- 6436
	local ____temp_174 -- 6437
	if self.room.story == nil then -- 6437
		____temp_174 = nil -- 6437
	else -- 6437
		____temp_174 = self.room.story.tower -- 6437
	end -- 6437
	local t = ____temp_174 -- 6437
	return t == nil and 0 or t.doorX -- 6438
end -- 6436
function Play.prototype.scavLabel(self) -- 6442
	if self.scavState == "chase" then -- 6442
		return "追" -- 6444
	end -- 6444
	if self.scavState == "turn" then -- 6444
		return "转头" -- 6447
	end -- 6447
	if self.scavState == "walk" then -- 6447
		return "赶来" -- 6450
	end -- 6450
	if self.scavState == "stall" then -- 6450
		return "停住" -- 6453
	end -- 6453
	if self.scavState == "back" then -- 6453
		return "回位" -- 6456
	end -- 6456
	return "巡逻" -- 6458
end -- 6442
function Play.prototype.hintText(self) -- 6462
	if self.paused then -- 6462
		return "Esc 继续 · R 重置" -- 6464
	end -- 6464
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6464
		if self:threatened() then -- 6464
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6470
		end -- 6470
		if self.coverHug then -- 6470
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6473
		end -- 6473
		if self.coverNear then -- 6473
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6476
		end -- 6476
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6478
	end -- 6478
	if self.flash ~= "" then -- 6478
		return self.flash -- 6481
	end -- 6481
	if self.room.key == "prologue" then -- 6481
		if self.phase == "prologue-wake" then -- 6481
			return "父亲在门外唤 · 小满睁眼" -- 6485
		end -- 6485
		if self.phase == "prologue-shadow" then -- 6485
			return "墙上两道人影 · 碗滚到脚边" -- 6488
		end -- 6488
		if self.phase == "prologue-escape" then -- 6488
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6491
		end -- 6491
		if self.phase == "prologue-hide" then -- 6491
			return "柜门合上 · 屏住呼吸" -- 6494
		end -- 6494
		if self.phase == "prologue-wait" then -- 6494
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6497
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6498
		end -- 6498
		if self.phase == "prologue-give" then -- 6498
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6501
		end -- 6501
		return "她跟着你了 · 两人一起走到门口 680" -- 6503
	end -- 6503
	if self.room.key == "street" then -- 6503
		if self:aliveEnemies() > 0 then -- 6503
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6507
		end -- 6507
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6509
	end -- 6509
	if self.room.key == "gate" then -- 6509
		local ____temp_175 -- 6512
		if self.room.story == nil then -- 6512
			____temp_175 = nil -- 6512
		else -- 6512
			____temp_175 = self.room.story.gate -- 6512
		end -- 6512
		local g = ____temp_175 -- 6512
		if g ~= nil then -- 6512
			if self.phase == "gate-idle" then -- 6512
				if self.gateNeedConfirm then -- 6512
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6516
				end -- 6516
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6518
			end -- 6518
			if self.phase == "gate-hold" then -- 6518
				if self.coveredFlash > 0 then -- 6518
					return "掩体挡下了这一枪 · 别露头" -- 6522
				end -- 6522
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6524
			end -- 6524
			if self.phase == "gate-send" then -- 6524
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6527
			end -- 6527
			if self.phase == "gate-farewell" then -- 6527
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6530
			end -- 6530
			if self.phase == "gate-count" then -- 6530
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6530
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6534
				end -- 6534
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6536
			end -- 6536
			return "她自己走 · 跟着出城门 1120" -- 6538
		end -- 6538
	end -- 6538
	if self.room.key == "forest" then -- 6538
		if self.dogState == "chase" then -- 6538
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6543
		end -- 6543
		if self.dogState == "ear" then -- 6543
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6546
		end -- 6546
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6548
	end -- 6548
	if self.room.key == "tower" then -- 6548
		if self.phase == "tower-wait" then -- 6548
			return "走到门前 445 点一次 E 敲两下" -- 6552
		end -- 6552
		if self.phase == "tower-knock" then -- 6552
			return "敲两下 · 等门开" -- 6555
		end -- 6555
		if self.phase == "tower-given" then -- 6555
			return "递交针套和纸条 · 看登记簿最后一行" -- 6558
		end -- 6558
		return "片尾 · 点 E 再玩一次，回到序章" -- 6560
	end -- 6560
	if self.room.key == "village" then -- 6560
		if self.bottleFly ~= nil then -- 6560
			return "等瓶子落地 · 触地才发声" -- 6564
		end -- 6564
		if self.hasBottle then -- 6564
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6567
		end -- 6567
		if self.passed then -- 6567
			return "右侧暗渠口 · 蹲下向后墙走" -- 6570
		end -- 6570
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6572
	end -- 6572
	if self.room.key == "outside" then -- 6572
		if self.focusCart then -- 6572
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6576
		end -- 6576
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6578
	end -- 6578
	if self.escort.state == "frozen" then -- 6578
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6578
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6582
		end -- 6582
		return "小满吓住了 · 走过去，靠近再点 E" -- 6584
	end -- 6584
	if self.escort.state == "calming" then -- 6584
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6587
	end -- 6587
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6589
end -- 6462
__TS__SetDescriptor( -- 6462
	Play.prototype, -- 6462
	"paused", -- 6462
	{ -- 6462
		get = function(self) -- 6462
			return self.isPaused -- 674
		end, -- 674
		set = function(self, value) -- 674
			self.isPaused = value -- 676
			if value then -- 676
				self.jumpBufT = 0 -- 677
			end -- 677
		end -- 677
	}, -- 677
	true -- 677
) -- 677
return ____exports -- 677