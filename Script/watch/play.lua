-- [ts]: play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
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
local CULVERT_WALLS = ____rooms.CULVERT_WALLS -- 15
local FOREST_BURROW = ____rooms.FOREST_BURROW -- 15
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 15
local SCAVENGER_DEPTH = ____rooms.SCAVENGER_DEPTH -- 15
local DOG_DEPTH = ____rooms.DOG_DEPTH -- 15
local TOWER_DESK = ____rooms.TOWER_DESK -- 15
local OUTSIDE_ARCH_OPEN_DEPTH = ____rooms.OUTSIDE_ARCH_OPEN_DEPTH -- 16
local isChild3DRoom = ____rooms.isChild3DRoom -- 16
local isXiaomanJourney = ____rooms.isXiaomanJourney -- 16
local depthBoundsForRoomAt = ____rooms.depthBoundsForRoomAt -- 16
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 17
local XIAOMAN_WORLD_BUSH_ZONES = ____rooms.XIAOMAN_WORLD_BUSH_ZONES -- 17
local XIAOMAN_WORLD_TWIG_XS = ____rooms.XIAOMAN_WORLD_TWIG_XS -- 17
local ____run = require("Script.watch.run") -- 19
local ALL_TALENTS = ____run.ALL_TALENTS -- 20
local createRun = ____run.createRun -- 20
local createStoryTalents = ____run.createStoryTalents -- 20
local draftTalentOffers = ____run.draftTalentOffers -- 20
local mmss = ____run.mmss -- 21
local pickEscortVariant = ____run.pickEscortVariant -- 21
local talentNames = ____run.talentNames -- 21
local ____clock = require("Script.watch.clock") -- 24
local STEP = ____clock.STEP -- 24
local ____escort = require("Script.watch.escort") -- 25
local CALM_REACH = ____escort.CALM_REACH -- 25
local Escort = ____escort.Escort -- 25
local FEAR_MAX = ____escort.FEAR_MAX -- 25
local safeAnchorX = ____escort.safeAnchorX -- 25
local ____depth = require("Script.watch.depth") -- 26
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 26
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 26
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 26
local LANE_DEPTH = ____depth.LANE_DEPTH -- 26
local inReachDepth = ____depth.inReachDepth -- 26
local overlapsDepth = ____depth.overlapsDepth -- 26
local ____reload = require("Script.watch.reload") -- 27
local RELOAD_ANSWER_PER_WORLD = ____reload.RELOAD_ANSWER_PER_WORLD -- 28
local RELOAD_ANSWER_TICKS = ____reload.RELOAD_ANSWER_TICKS -- 28
local RELOAD_START = ____reload.RELOAD_START -- 28
local RELOAD_TARGET = ____reload.RELOAD_TARGET -- 28
local reloadAdjacent = ____reload.reloadAdjacent -- 29
local reloadEffectName = ____reload.reloadEffectName -- 29
local reloadEffectOf = ____reload.reloadEffectOf -- 29
local reloadPathValid = ____reload.reloadPathValid -- 29
local ____craft = require("Script.watch.craft") -- 31
local ARTIFACT_WEAPON_ID = ____craft.ARTIFACT_WEAPON_ID -- 32
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 32
local findRecipe = ____craft.findRecipe -- 32
local missingMaterials = ____craft.missingMaterials -- 32
local payMaterials = ____craft.payMaterials -- 32
local weaponEffectOf = ____craft.weaponEffectOf -- 32
local weaponNameOf = ____craft.weaponNameOf -- 32
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 36
local TutorialDirector = ____tutorial_stage.TutorialDirector -- 36
local ____dialogues = require("Script.watch.dialogues") -- 37
local INTERACTIVE_STORY_SEQUENCES = ____dialogues.INTERACTIVE_STORY_SEQUENCES -- 37
local ____npc_nav = require("Script.watch.npc_nav") -- 38
local createNavState = ____npc_nav.createNavState -- 39
local hasFullWidthBarrierBetween = ____npc_nav.hasFullWidthBarrierBetween -- 39
local moveNpcDepth = ____npc_nav.moveNpcDepth -- 40
local moveNpcX = ____npc_nav.moveNpcX -- 40
local projectSafeTarget = ____npc_nav.projectSafeTarget -- 40
local resetNavState = ____npc_nav.resetNavState -- 40
local stepNpcNav25D = ____npc_nav.stepNpcNav25D -- 40
function makeActor(room, index) -- 8485
	local sp = room.spawns -- 8486
	if index < 0 or index >= #sp then -- 8486
		return { -- 8488
			x = 0, -- 8488
			y = 0, -- 8488
			depth = 0, -- 8488
			depthSpeed = 0, -- 8488
			vx = 0, -- 8488
			vy = 0, -- 8488
			w = CHILD_W, -- 8488
			h = CHILD_H, -- 8488
			onGround = true, -- 8488
			facing = 1, -- 8488
			crouch = false, -- 8488
			rollT = 0, -- 8488
			covered = false, -- 8488
			alive = false -- 8488
		} -- 8488
	end -- 8488
	local s = sp[index + 1] -- 8490
	local child = s.h < SOLDIER_H -- 8491
	local ground = room.depth -- 8492
	local depth = ground == nil and 0 or math.max( -- 8493
		ground.min, -- 8493
		math.min(ground.max, s.depth or 0) -- 8493
	) -- 8493
	return { -- 8494
		x = s.x, -- 8495
		y = s.y, -- 8495
		depth = depth, -- 8495
		depthSpeed = 0, -- 8495
		vx = 0, -- 8495
		vy = 0, -- 8495
		w = child and CHILD_W or SOLDIER_W, -- 8496
		h = child and CHILD_H or SOLDIER_H, -- 8497
		onGround = true, -- 8498
		facing = 1, -- 8498
		crouch = false, -- 8498
		rollT = 0, -- 8498
		covered = false, -- 8498
		alive = true -- 8498
	} -- 8498
end -- 8498
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 8503
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 8504
end -- 8503
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 8511
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 8512
end -- 8511
function rayInterval(origin, direction, min, max) -- 8519
	if direction == 0 then -- 8519
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 8521
	end -- 8521
	local a = (min - origin) / direction -- 8523
	local b = (max - origin) / direction -- 8524
	return { -- 8525
		min = math.min(a, b), -- 8525
		max = math.max(a, b) -- 8525
	} -- 8525
end -- 8525
function hitBox(ray, box) -- 8529
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 8530
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 8531
	local enter = math.max(0, x.min, y.min) -- 8532
	local leave = math.min(99999, x.max, y.max) -- 8533
	if box.depth ~= nil then -- 8533
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 8535
		enter = math.max(enter, depth.min) -- 8536
		leave = math.min(leave, depth.max) -- 8537
	end -- 8537
	return leave >= enter and enter or -1 -- 8539
end -- 8539
____exports.STEP = STEP -- 44
____exports.GRAVITY = 1000 -- 45
____exports.GATE_COUNT_END = 1440 -- 46
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 48
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 50
____exports.TOWER_CONFIRM_TICKS = 480 -- 51
local TOWER_REPLY_TICK = 12 -- 52
local TOWER_NAME_TICK = 60 -- 53
local TOWER_REGISTER_TICKS = 180 -- 54
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 56
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 58
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 62
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 64
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 66
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 68
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 70
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 72
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 74
function ____exports.gateCountAtTick(tick) -- 76
	if tick >= ____exports.GATE_COUNT_END then -- 76
		return 20 -- 77
	end -- 77
	if tick >= 1260 then -- 77
		return 19 -- 78
	end -- 78
	if tick >= 1080 then -- 78
		return 18 -- 79
	end -- 79
	if tick >= 480 then -- 79
		return 11 + math.floor((tick - 480) * 7 / 600) -- 80
	end -- 80
	return 1 + math.floor(math.max(0, tick) / 48) -- 81
end -- 76
____exports.BOTTLE_FLY_TIME = 0.62 -- 91
CHILD_W = 28 -- 166
CHILD_H = 56 -- 167
local CHILD_CROUCH_H = 34 -- 168
local CHILD_SPEED = 160 -- 169
local CHILD_SLOW = 80 -- 170
local CHILD_JUMP = 320 -- 171
SOLDIER_W = 30 -- 174
SOLDIER_H = 88 -- 175
local SOLDIER_SPEED = 264 -- 176
local ROLL_TIME = 0.35 -- 177
local ROLL_SPEED = 280 -- 178
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 180
local LEDGE_RISE = 60 -- 181
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 184
____exports.LOGIC_H = 180 -- 185
____exports.UNITS_PER_PX = 2 -- 186
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 188
local CAM_FOLLOW = 9 -- 189
local CAM_LOOK_UP = 46 -- 190
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 193
--- 握把触发半径。
____exports.CART_REACH = 70 -- 195
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 198
local WARN_TICKS = 36 -- 199
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 201
local CONSUMABLE_CAP = 1 -- 202
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 204
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 206
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 208
local FIRE_COOLDOWN = 150 -- 209
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 211
local ENEMY_RANGE = 760 -- 212
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 214
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 216
local DEPTH_SPEED_RATIO = 0.55 -- 217
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 219
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 220
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 321
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 322
	if zoom < 1 then -- 322
		zoom = 1 -- 324
	end -- 324
	return { -- 326
		zoom = zoom, -- 327
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 328
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 329
	} -- 329
end -- 321
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 352
	if key == "prologue" or key == "city_night" then -- 352
		return "prologue-wait" -- 356
	end -- 356
	if key == "street" then -- 356
		return "street-run" -- 359
	end -- 359
	if key == "gate" then -- 359
		return "gate-idle" -- 362
	end -- 362
	if key == "gatepath" then -- 362
		return "gatepath-start" -- 365
	end -- 365
	if key == "forest" then -- 365
		return "forest-run" -- 368
	end -- 368
	if key == "xiaoman_journey" then -- 368
		return "journey" -- 371
	end -- 371
	if key == "tower" then -- 371
		return "tower-wait" -- 374
	end -- 374
	if key == "museum" then -- 374
		return "museum-cabinet" -- 377
	end -- 377
	return "run" -- 379
end -- 352
____exports.Play = __TS__Class() -- 382
local Play = ____exports.Play -- 382
Play.name = "Play" -- 382
function Play.prototype.____constructor(self, room, resume, run) -- 847
	self.enemies = {} -- 387
	self.boxes = {} -- 388
	self.floors = {} -- 389
	self.checkpoint = -1 -- 391
	self.flash = "" -- 393
	self.flashT = 0 -- 394
	self.traceT = 0 -- 397
	self.focusCart = false -- 399
	self.knocks = 0 -- 401
	self.knockT = 0 -- 402
	self.cartAxle = 0 -- 406
	self.cartDocked = false -- 408
	self.gripping = false -- 410
	self.gateOpen = false -- 412
	self.calmConsumed = false -- 414
	self.craftT = 0 -- 416
	self.nextDangerId = 1 -- 418
	self.wantRoom = "" -- 420
	self.carryCartAxle = -1 -- 422
	self.carryCartDocked = false -- 423
	self.checkpointCartAxle = -1 -- 425
	self.hasBottle = false -- 429
	self.bottleLandX = -1 -- 433
	self.bottleLandDepth = 0 -- 434
	self.bottleLandSurface = "brick" -- 435
	self.bottleTargetX = -1 -- 436
	self.bottleTargetY = 0 -- 437
	self.bottleLandT = 0 -- 438
	self.aimHold = 0 -- 440
	self.bottleAimCancelLatch = false -- 442
	self.redCartMemoryT = 0 -- 444
	self.footHintT = 0 -- 446
	self.ditchHinted = false -- 448
	self.forestPath = "" -- 450
	self.waterSeen = false -- 452
	self.scavStallBonus = 0 -- 454
	self.intentGateReunionHold = false -- 456
	self.pendingMuseumIntentTarget = "" -- 458
	self.scavX = 0 -- 460
	self.scavDepth = SCAVENGER_DEPTH -- 461
	self.scavVx = 0 -- 462
	self.scavDepthSpeed = 0 -- 463
	self.scavDir = 1 -- 464
	self.scavState = "patrol" -- 465
	self.scavT = 0 -- 466
	self.scavTargetX = 0 -- 467
	self.scavTargetDepth = SCAVENGER_DEPTH -- 468
	self.scavReturnFlankSide = -1 -- 469
	self.dogReturnFlankSide = -1 -- 470
	self.partnerNav = createNavState() -- 472
	self.scavNav = createNavState() -- 473
	self.dogNav = createNavState() -- 474
	self.partnerFollowFacing = 1 -- 476
	self.partnerFacingHold = 0 -- 477
	self.passed = false -- 479
	self.childMode = false -- 483
	self.phase = "" -- 485
	self.phaseTick = 0 -- 487
	self.gateTick = 0 -- 489
	self.countTick = 0 -- 491
	self.countArmed = false -- 493
	self.countPrevMove = 0 -- 495
	self.caughtT = 0 -- 497
	self.hp = 3 -- 499
	self.maxHp = 3 -- 500
	self.invulnT = 0 -- 506
	self.partnerStuck = 0 -- 508
	self.partnerLaneIdx = 0 -- 510
	self.partnerLaneHold = 0 -- 511
	self.coveredFlash = 0 -- 513
	self.coverHug = false -- 515
	self.coverNear = false -- 517
	self.coverEntity = "" -- 519
	self.coverBlocking = false -- 521
	self.gateNeedConfirm = false -- 523
	self.gateRestartArmed = true -- 525
	self.bottleAimX = -1 -- 527
	self.bottleAimY = 0 -- 528
	self.bottleAimDepth = 0 -- 529
	self.bottleSurfaceY = -1 -- 533
	self.bottleLandY = 0 -- 535
	self.events = {} -- 537
	self.eventSeq = 0 -- 539
	self.dogX = 0 -- 541
	self.dogDepth = DOG_DEPTH -- 542
	self.dogVx = 0 -- 543
	self.dogDepthSpeed = 0 -- 544
	self.dogDir = 1 -- 545
	self.dogState = "patrol" -- 546
	self.dogT = 0 -- 547
	self.dogTargetX = 0 -- 548
	self.dogTargetDepth = DOG_DEPTH -- 549
	self.inBrushCover = false -- 551
	self.scavSee = 0 -- 553
	self.scavChase = false -- 554
	self.gateSpawned = 0 -- 556
	self.gateFailCount = 0 -- 558
	self.isCampaign = false -- 562
	self.archiveDirty = false -- 570
	self.sessionDirty = false -- 572
	self.restartStory = false -- 574
	self.wellOpen = false -- 576
	self.wellX = 430 -- 578
	self.wellTaken = false -- 580
	self.museumReturn = false -- 582
	self.endingLines = {"", ""} -- 584
	self.towerDoorOpen = false -- 586
	self.towerHanded = false -- 587
	self.deskHold = 0 -- 588
	self.towerEndMustRelease = false -- 590
	self.storyDialogEnabled = false -- 592
	self.storyDialogKey = "" -- 593
	self.storyDialogIds = {} -- 594
	self.storyDialogIdx = 0 -- 595
	self.storyDialogElapsed = 0 -- 596
	self.storyDialogJustClosedT = 0 -- 597
	self.storyDialogCompleted = {} -- 598
	self.cityZone = 0 -- 600
	self.northCarryDone = false -- 602
	self.northBenchRestDone = false -- 603
	self.equippedWeapon = "standard_gun" -- 712
	self.craftBench = { -- 714
		active = false, -- 715
		firstCraftDone = false, -- 716
		justCraftedTimer = 0, -- 717
		inventory = {}, -- 718
		recipes = {}, -- 719
		equippedWeapon = "standard_gun" -- 720
	} -- 720
	self.handledCraftRequests = {} -- 723
	self.benchReach = 48 -- 725
	self.pickups = {} -- 729
	self.rejectedPickupsInReach = {} -- 730
	self.reloadT = 0 -- 732
	self.objectiveDone = false -- 736
	self.hint = "" -- 738
	self.roomStartTick = 0 -- 740
	self.cartHitT = 0 -- 742
	self.cartExposed = false -- 743
	self.storyRoute = "" -- 747
	self.storySettled = false -- 749
	self.hpAtGate = -1 -- 751
	self.maxHpAtGate = -1 -- 752
	self.gatePreviewHp = 0 -- 754
	self.gateCountDoneEmitted = false -- 756
	self.gateBarrierFlashCd = 0 -- 758
	self.handTicks = 0 -- 760
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 762
	self.handArmed = false -- 764
	self.handDone = false -- 766
	self.lineSaid = false -- 767
	self.tied = false -- 769
	self.pathDone = false -- 771
	self.carryOn = false -- 773
	self.escortDone = false -- 775
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 779
	self.escapeRemaining = 0 -- 781
	self.escapeRetryCount = 0 -- 783
	self.introTick = 0 -- 785
	self.reloadOpen = false -- 789
	self.reloadAnswerTicks = 0 -- 791
	self.reloadWorldTicks = 0 -- 793
	self.reloadPath = {RELOAD_START} -- 795
	self.reloadPendingEffect = "" -- 797
	self.reloadTryCount = 0 -- 799
	self.talentModalActive = false -- 802
	self.useEscortDeathSummary = false -- 803
	self.escortFailed = false -- 804
	self.escortFailedTicks = 0 -- 805
	self.escortSummary = nil -- 806
	self.fieldWedgeSeq = 0 -- 814
	self.coyoteT = 0 -- 817
	self.jumpBufT = 0 -- 818
	self.bufferedJumpReleased = false -- 819
	self.playerJumped = false -- 820
	self.jumpCutActive = false -- 821
	self.isPaused = false -- 823
	self.ticks = 0 -- 830
	self.view = {zoom = 1, ox = 0, oy = 0} -- 832
	self.ox = 0 -- 834
	self.aimX = 0 -- 836
	self.aimY = 0 -- 837
	self.viewW = 0 -- 839
	self.viewH = 0 -- 840
	self.ox = room.originX -- 849
	self.room = withOrigin(room) -- 850
	local wr = self.room -- 851
	self.run = run or createRun() -- 852
	self.inventory = self.run.inventory -- 853
	self.archive = self.run.archive -- 854
	local story = self.run.story -- 855
	local savedEq = story.equippedWeapon -- 856
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 856
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 858
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 858
		self.equippedWeapon = savedEq -- 860
	else -- 860
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 862
	end -- 862
	self.isCampaign = wr.campaign ~= nil -- 864
	self.storyDialogEnabled = (wr.key == "city_night" or wr.key == "north_road") and self.run.source ~= "debug" -- 865
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 866
	self:buildWorld() -- 867
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 870
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 872
	self.childMode = not soldierRoom and (wr.key == "xiaoman_journey" or wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 873
	local soloRoom = wr.key == "museum" -- 875
	if wr.key == "city_night" then -- 875
		self.player = { -- 877
			x = wr.minX + 80, -- 878
			y = 0, -- 878
			depth = 0, -- 878
			depthSpeed = 0, -- 878
			vx = 0, -- 878
			vy = 0, -- 878
			w = SOLDIER_W, -- 879
			h = SOLDIER_H, -- 879
			onGround = true, -- 879
			facing = 1, -- 879
			crouch = false, -- 879
			rollT = 0, -- 879
			covered = false, -- 879
			alive = true -- 879
		} -- 879
		self.partner = { -- 881
			x = wr.minX + 300, -- 882
			y = 0, -- 882
			depth = 0, -- 882
			depthSpeed = 0, -- 882
			vx = 0, -- 882
			vy = 0, -- 882
			w = CHILD_W, -- 883
			h = CHILD_H, -- 883
			onGround = true, -- 883
			facing = 1, -- 883
			crouch = true, -- 883
			rollT = 0, -- 883
			covered = false, -- 883
			alive = true -- 883
		} -- 883
	else -- 883
		local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 886
		local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 887
		self.player = makeActor(wr, playerIdx) -- 888
		self.partner = makeActor(wr, partnerIdx) -- 889
	end -- 889
	self.phase = phaseOf(wr.key) -- 891
	if soloRoom then -- 891
		if self.run.source == "chapter" then -- 891
			self.phase = "museum-cabinet" -- 895
		else -- 895
			local mp = self.archive.museumPhase -- 898
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 899
		end -- 899
	end -- 899
	if wr.story ~= nil then -- 899
		self.dogX = wr.story.dog == nil and 0 or (wr.story.dog.homeX or wr.story.dog.x0) -- 906
	end -- 906
	self.dogDepth = DOG_DEPTH -- 908
	self.dogTargetDepth = DOG_DEPTH -- 909
	self.cam.x = self.player.x -- 910
	self.cam.y = self.player.y + CAM_LOOK_UP -- 911
	self.cartAxle = wr.cart.startX -- 912
	self.escort = __TS__New( -- 913
		Escort, -- 913
		safeAnchorX(wr.marks) -- 913
	) -- 913
	self.scavX = wr.scavenger ~= nil and (wr.scavenger.homeX or wr.scavenger.x0) or 0 -- 914
	self.scavDepth = SCAVENGER_DEPTH -- 915
	self.scavTargetDepth = SCAVENGER_DEPTH -- 916
	if self.isCampaign then -- 916
		self:setupCampaign() -- 918
	else -- 918
		self:buildEnemies() -- 920
		if wr.key == "city_night" then -- 920
			self:setupCityNightProps() -- 922
		end -- 922
	end -- 922
	if resume ~= nil and resume.checkpoint > 0 then -- 922
		self.checkpoint = resume.checkpoint -- 927
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 927
			self.cartAxle = self.room.cart.endX -- 929
			self.cartDocked = true -- 930
			self.player.x = self.ox + 380 -- 931
			self.player.y = 0 -- 932
			self.player.vy = 0 -- 933
			self.player.onGround = true -- 934
			self.cam.x = self.player.x -- 935
			self.cam.y = self.player.y + CAM_LOOK_UP -- 936
		elseif self.room.key == "xiaoman_journey" then -- 936
			if resume.checkpoint >= XIAOMAN_WORLD.cpOutsideArch then -- 936
				self.cartAxle = self.room.cart.endX -- 939
				self.cartDocked = true -- 940
			end -- 940
			if resume.checkpoint >= XIAOMAN_WORLD.cpForest then -- 940
				self.passed = true -- 943
			end -- 943
			if resume.checkpoint >= XIAOMAN_WORLD.cpTowerPorch then -- 943
				self.phase = "tower-wait" -- 946
			end -- 946
			self:placeActorSafely(self.player, resume.checkpoint, 0, 0) -- 948
			self.cam.x = self.player.x -- 949
			self.cam.y = self.player.y + CAM_LOOK_UP -- 950
		end -- 950
	end -- 950
	self:restoreStory() -- 953
	if wr.key == "tutorial" then -- 953
		self.tutorialDirector = __TS__New(TutorialDirector) -- 955
		self.tutorialDirector:init(self) -- 956
	end -- 956
end -- 847
function Play.prototype.isPrologueLike(self) -- 605
	return self.room.key == "prologue" or self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 -- 606
end -- 605
function Play.prototype.isCityExplore(self) -- 610
	return self.room.key == "city_night" and self.phase == "city-explore" -- 611
end -- 610
function Play.prototype.isGateLike(self) -- 614
	return self.room.key == "gate" or self.room.key == "city_night" and (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 -- 615
end -- 614
function Play.prototype.isStoryDialogActive(self) -- 619
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 620
end -- 619
function Play.prototype.getCurrentStoryDialogId(self) -- 623
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 624
end -- 623
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 627
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 627
		return false -- 629
	end -- 629
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 629
		self.storyDialogCompleted[seqKey] = true -- 632
		return false -- 633
	end -- 633
	self.storyDialogKey = seqKey -- 635
	self.storyDialogIds = __TS__ArraySlice(ids) -- 636
	self.storyDialogIdx = 0 -- 637
	self.storyDialogElapsed = 0 -- 638
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 639
	return true -- 640
end -- 627
function Play.prototype.advanceStoryDialog(self) -- 643
	if not self:isStoryDialogActive() then -- 643
		return false -- 645
	end -- 645
	if self.storyDialogElapsed < 0.3 then -- 645
		return false -- 648
	end -- 648
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 650
	self.storyDialogElapsed = 0 -- 651
	if self.storyDialogIdx >= #self.storyDialogIds then -- 651
		local doneKey = self.storyDialogKey -- 653
		self.storyDialogCompleted[doneKey] = true -- 654
		self.storyDialogKey = "" -- 655
		self.storyDialogIds = {} -- 656
		self.storyDialogIdx = 0 -- 657
		self.storyDialogJustClosedT = 0.22 -- 658
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 659
		return true -- 660
	end -- 660
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 662
	return true -- 663
end -- 643
function Play.prototype.isXiaomanWorld(self) -- 667
	return isXiaomanJourney(self.room.key) -- 668
end -- 667
function Play.prototype.isTowerLike(self) -- 672
	return self.room.key == "tower" or self.room.key == "xiaoman_journey" and (self.player.x >= XIAOMAN_WORLD.towerApproachX or (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0) -- 673
end -- 672
function Play.prototype.isNearTowerDoor(self) -- 678
	local ____opt_0 = self.room.story -- 678
	local t = ____opt_0 and ____opt_0.tower -- 679
	if not self:isTowerLike() or t == nil then -- 679
		return false -- 681
	end -- 681
	return math.abs(self.player.x - t.doorX) <= 50 and self.player.depth >= -108 and self.player.depth <= 68 -- 683
end -- 678
function Play.prototype.isNearTowerDesk(self) -- 689
	if not self:isTowerLike() then -- 689
		return false -- 691
	end -- 691
	local deskX = self.room.key == "xiaoman_journey" and (XIAOMAN_WORLD.towerDeskX0 + XIAOMAN_WORLD.towerDeskX1) * 0.5 or self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 693
	return math.abs(self.player.x - deskX) <= 105 and math.abs(self.player.depth) <= 92 and self.player.y < 36 -- 696
end -- 689
function Play.prototype.towerEndReady(self) -- 702
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 703
	return (self.room.key == "tower" or self.room.key == "xiaoman_journey") and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 704
end -- 702
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 961
	if self.childMode then -- 961
		self:swapToSoldier(x, partnerX) -- 963
		return -- 964
	end -- 964
	self.player.alive = true -- 966
	self.player.x = self.ox + x -- 967
	self.player.y = 0 -- 968
	self.player.depth = 0 -- 969
	self.player.vx = 0 -- 970
	self.player.vy = 0 -- 971
	self.player.onGround = true -- 972
	self.player.crouch = false -- 973
	self.player.h = SOLDIER_H -- 974
	self.player.facing = 1 -- 975
	self.partner.alive = true -- 976
	self.partner.x = self.ox + partnerX -- 977
	self.partner.y = 0 -- 978
	self.partner.depth = 0 -- 979
	self.partner.vx = 0 -- 980
	self.partner.vy = 0 -- 981
	self.partner.crouch = false -- 982
	self.partner.h = CHILD_H -- 983
	resetNavState(self.partnerNav) -- 984
	self.partnerFollowFacing = self.player.facing -- 985
	self.partnerFacingHold = 0 -- 986
	self.cam.x = self.player.x -- 987
end -- 961
function Play.prototype.enterTutorialChildStep(self, x) -- 991
	if not self.childMode then -- 991
		self:swapToChild(x) -- 993
		return -- 994
	end -- 994
	self.player.alive = true -- 996
	self.player.x = self.ox + x -- 997
	self.player.y = 0 -- 998
	self.player.depth = 0 -- 999
	self.player.vx = 0 -- 1000
	self.player.vy = 0 -- 1001
	self.player.onGround = true -- 1002
	self.player.crouch = false -- 1003
	self.player.h = CHILD_H -- 1004
	self.player.facing = 1 -- 1005
	self.cam.x = self.player.x -- 1006
end -- 991
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 1010
	local ____self_enemies_2 = self.enemies -- 1010
	____self_enemies_2[#____self_enemies_2 + 1] = { -- 1011
		x = self.ox + x, -- 1012
		y = 0, -- 1013
		depth = depth, -- 1014
		w = 26, -- 1015
		h = 84, -- 1016
		alive = true, -- 1017
		hitT = 0, -- 1018
		warnT = 0, -- 1019
		fireCd = kind == "gunner" and 45 or 999999, -- 1020
		kind = kind -- 1021
	} -- 1021
end -- 1010
function Play.prototype.recipeViews(self) -- 1035
	local out = {} -- 1036
	local i = 0 -- 1037
	do -- 1037
		i = 0 -- 1038
		while i < #CRAFT_RECIPES do -- 1038
			local r = CRAFT_RECIPES[i + 1] -- 1039
			local cost = {} -- 1040
			if r.cost.wood ~= nil then -- 1040
				cost.wood = r.cost.wood -- 1042
			end -- 1042
			if r.cost.bell ~= nil then -- 1042
				cost.bell = r.cost.bell -- 1045
			end -- 1045
			out[#out + 1] = { -- 1047
				id = r.id, -- 1048
				name = r.name, -- 1049
				desc = r.desc, -- 1050
				enhancedEffect = r.enhancedEffect, -- 1051
				cost = cost, -- 1052
				crafted = self.run.story.craftedWeapon == r.id -- 1053
			} -- 1053
			i = i + 1 -- 1038
		end -- 1038
	end -- 1038
	if self.archive.artifactOwned then -- 1038
		out[#out + 1] = { -- 1058
			id = ARTIFACT_WEAPON_ID, -- 1059
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 1060
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 1061
			enhancedEffect = "light", -- 1062
			cost = {}, -- 1063
			crafted = true -- 1064
		} -- 1064
	end -- 1064
	return out -- 1067
end -- 1035
function Play.prototype.syncCraftBench(self) -- 1071
	local view = self.craftBench -- 1072
	local inv = self.run.inventory -- 1073
	view.inventory = { -- 1074
		wood = inv.wood, -- 1074
		bell = inv.bell, -- 1074
		scrap = inv.scrap, -- 1074
		wedge = inv.wedge, -- 1074
		ammo = inv.ammo -- 1074
	} -- 1074
	view.recipes = self:recipeViews() -- 1075
	view.equippedWeapon = self.equippedWeapon -- 1076
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 1077
	if view.justCraftedTimer > 0 then -- 1077
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 1079
	end -- 1079
end -- 1071
function Play.prototype.inCraftBenchReach(self) -- 1083
	local x = self.player.x - self.room.minX -- 1084
	if self.craftBench.active or self.player.y >= 60 then -- 1084
		return false -- 1086
	end -- 1086
	if self.room.key == "escort3" then -- 1086
		return x >= 472 and x <= 710 -- 1089
	end -- 1089
	if self.room.key == "north_road" then -- 1089
		return x >= 2472 and x <= 2720 -- 1092
	end -- 1092
	return false -- 1094
end -- 1083
function Play.prototype.openCraftBench(self) -- 1098
	if self.room.key ~= "escort3" and self.room.key ~= "north_road" or self.craftBench.active then -- 1098
		return -- 1100
	end -- 1100
	self.jumpBufT = 0 -- 1102
	self.craftBench.active = true -- 1103
	self.carryOn = false -- 1104
	self.run.story.carry = false -- 1105
	self.player.vx = 0 -- 1106
	self.player.vy = 0 -- 1107
	self.craftBench.justCraftedTimer = 0 -- 1108
	self:syncCraftBench() -- 1109
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 1110
	self:log("开工台") -- 1111
	self:emit( -- 1112
		"benchOpen", -- 1112
		{ -- 1112
			recipes = __TS__ArrayMap( -- 1113
				self.craftBench.recipes, -- 1113
				function(____, r) return r.id end -- 1113
			), -- 1113
			inventory = self.craftBench.inventory, -- 1114
			carry = self.carryOn -- 1115
		} -- 1115
	) -- 1115
end -- 1098
function Play.prototype.closeCraftBench(self) -- 1120
	if not self.craftBench.active then -- 1120
		return -- 1122
	end -- 1122
	self.craftBench.active = false -- 1124
	self.craftBench.justCraftedTimer = 0 -- 1125
	self.carryOn = true -- 1126
	self.run.story.carry = true -- 1127
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 1128
	self:log("离站背起") -- 1129
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1130
	if (self.room.key == "escort3" or self.room.key == "north_road") and self.storyRoute == "soldier" then -- 1130
		self:triggerDeferredEscort3Draft() -- 1132
	end -- 1132
end -- 1120
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1137
	local key = self.room.key -- 1138
	if key ~= "escort3" and key ~= "north_road" or self.storyRoute ~= "soldier" or self.run.finished then -- 1138
		return false -- 1140
	end -- 1140
	if self.run.story.talents == nil then -- 1140
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1143
	end -- 1143
	local st = self.run.story.talents -- 1145
	if not st.deferred and st.room == key then -- 1145
		return false -- 1147
	end -- 1147
	draftTalentOffers(st, key, self.equippedWeapon) -- 1149
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1149
		self.jumpBufT = 0 -- 1151
		self.talentModalActive = true -- 1152
	end -- 1152
	self.sessionDirty = true -- 1154
	return #st.offers > 0 -- 1155
end -- 1137
function Play.prototype.openTalentDraft(self) -- 1159
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1159
		self.jumpBufT = 0 -- 1161
		self.talentModalActive = true -- 1162
	end -- 1162
end -- 1159
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1170
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1170
		return false -- 1172
	end -- 1172
	local recipe = findRecipe(recipeId) -- 1174
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1174
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1176
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1177
		return false -- 1178
	end -- 1178
	local missing = missingMaterials(self.run.inventory, recipe) -- 1180
	if #missing > 0 then -- 1180
		self:flashSet( -- 1182
			"缺料 · " .. table.concat(missing, " / "), -- 1182
			1.6 -- 1182
		) -- 1182
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1183
		return false -- 1184
	end -- 1184
	payMaterials(self.run.inventory, recipe) -- 1186
	self.handledCraftRequests[requestId] = true -- 1187
	self.run.story.craftedWeapon = recipe.id -- 1188
	self.run.story.equippedWeapon = recipe.id -- 1189
	self.equippedWeapon = recipe.id -- 1190
	self.sessionDirty = true -- 1191
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1192
	self.craftBench.firstCraftDone = true -- 1193
	self:syncCraftBench() -- 1194
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1195
	self:log("改制 " .. recipe.id) -- 1196
	self:emit("benchCraft", { -- 1197
		recipeId = recipe.id, -- 1198
		weapon = recipe.id, -- 1199
		effect = recipe.enhancedEffect, -- 1200
		wood = self.run.inventory.wood, -- 1201
		bell = self.run.inventory.bell -- 1202
	}) -- 1202
	return true -- 1204
end -- 1170
function Play.prototype.equipWeapon(self, weaponId) -- 1208
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1209
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1209
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1211
		return false -- 1212
	end -- 1212
	self.equippedWeapon = weaponId -- 1214
	self.run.story.equippedWeapon = weaponId -- 1215
	self.sessionDirty = true -- 1216
	self:syncCraftBench() -- 1217
	self:flashSet( -- 1218
		"已装备 " .. weaponNameOf(weaponId), -- 1218
		1 -- 1218
	) -- 1218
	self:emit("benchEquip", {weapon = weaponId}) -- 1219
	return true -- 1220
end -- 1208
function Play.prototype.toggleArtifactWeapon(self) -- 1224
	if not self.archive.artifactOwned or self.childMode then -- 1224
		return false -- 1226
	end -- 1226
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1226
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1229
		return self:equipWeapon(fallback) -- 1230
	end -- 1230
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1232
end -- 1224
function Play.prototype.exportSession(self) -- 1236
	self:syncStory() -- 1237
	local story = self.run.story -- 1238
	local inv = self.run.inventory -- 1239
	local taken = {} -- 1240
	for k in pairs(self.run.taken) do -- 1241
		if self.run.taken[k] == true then -- 1241
			taken[#taken + 1] = k -- 1243
		end -- 1243
	end -- 1243
	local segments = {} -- 1246
	for k in pairs(story.segments) do -- 1247
		if story.segments[k] == true then -- 1247
			segments[#segments + 1] = k -- 1249
		end -- 1249
	end -- 1249
	local props = {} -- 1252
	for k in pairs(self.run.props) do -- 1253
		local st = self.run.props[k] -- 1254
		if st ~= nil then -- 1254
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1256
		end -- 1256
	end -- 1256
	local talentRanks = {} -- 1265
	if story.talents ~= nil then -- 1265
		local ti = 0 -- 1267
		do -- 1267
			ti = 0 -- 1268
			while ti < #ALL_TALENTS do -- 1268
				local tid = ALL_TALENTS[ti + 1] -- 1269
				local rk = story.talents.ranks[tid] or 0 -- 1270
				if rk > 0 then -- 1270
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1272
				end -- 1272
				ti = ti + 1 -- 1268
			end -- 1268
		end -- 1268
	end -- 1268
	local ____temp_10 = self.escortFailed and "escort1" or self.room.key -- 1278
	local ____temp_11 = self.escortFailed and 0 or self.checkpoint -- 1279
	local ____self_run_seed_12 = self.run.seed -- 1280
	local ____story_route_13 = story.route -- 1281
	local ____story_hp_14 = story.hp -- 1282
	local ____story_maxHp_15 = story.maxHp -- 1283
	local ____story_hpAtGate_16 = story.hpAtGate -- 1284
	local ____story_maxHpAtGate_17 = story.maxHpAtGate -- 1285
	local ____story_settled_18 = story.settled -- 1286
	local ____self_phase_19 = self.phase -- 1287
	local ____story_countTick_20 = story.countTick -- 1288
	local ____story_phaseTick_21 = story.phaseTick -- 1289
	local ____story_handTicks_22 = story.handTicks -- 1290
	local ____story_handDone_23 = story.handDone -- 1291
	local ____story_lineSaid_24 = story.lineSaid -- 1292
	local ____story_tied_25 = story.tied -- 1293
	local ____story_carry_26 = story.carry -- 1294
	local ____story_escortDone_27 = story.escortDone -- 1295
	local ____story_craftedWeapon_28 = story.craftedWeapon -- 1296
	local ____self_equippedWeapon_29 = self.equippedWeapon -- 1297
	local ____inv_wood_30 = inv.wood -- 1298
	local ____inv_bell_31 = inv.bell -- 1299
	local ____inv_scrap_32 = inv.scrap -- 1300
	local ____inv_wedge_33 = inv.wedge -- 1301
	local ____inv_ammo_34 = inv.ammo -- 1302
	local ____inv_shield_35 = inv.shield -- 1303
	local ____inv_pass_36 = inv.pass -- 1304
	local ____inv_quickbelt_37 = inv.quickbelt -- 1305
	local ____taken_38 = taken -- 1306
	local ____segments_39 = segments -- 1307
	local ____self_cartAxle_40 = self.cartAxle -- 1308
	local ____self_cartDocked_41 = self.cartDocked -- 1309
	local ____self_run_route_42 = self.run.route -- 1310
	local ____self_run_joined_43 = self.run.joined -- 1311
	local ____self_run_c1Latch_44 = self.run.c1Latch -- 1312
	local ____self_run_c2Latch_45 = self.run.c2Latch -- 1313
	local ____temp_46 = story.talents ~= nil and story.talents.randomState or 0 -- 1314
	local ____temp_47 = story.talents ~= nil and story.talents.room or "" -- 1315
	local ____temp_48 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1316
	local ____talentRanks_49 = talentRanks -- 1317
	local ____temp_50 = story.talents ~= nil and story.talents.attempt or 1 -- 1318
	local ____temp_51 = story.talents ~= nil and story.talents.variant or 0 -- 1319
	local ____temp_3 -- 1320
	if story.talents ~= nil then -- 1320
		____temp_3 = story.talents.deferred -- 1320
	else -- 1320
		____temp_3 = false -- 1320
	end -- 1320
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1321
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1322
	local ____temp_54 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1323
	local ____temp_55 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1324
	local ____props_56 = props -- 1325
	local ____table_escortFailed_4 -- 1326
	if self.escortFailed then -- 1326
		____table_escortFailed_4 = nil -- 1326
	else -- 1326
		____table_escortFailed_4 = self.player.x -- 1326
	end -- 1326
	local ____table_escortFailed_5 -- 1327
	if self.escortFailed then -- 1327
		____table_escortFailed_5 = nil -- 1327
	else -- 1327
		____table_escortFailed_5 = self.player.y -- 1327
	end -- 1327
	local ____table_escortFailed_6 -- 1328
	if self.escortFailed then -- 1328
		____table_escortFailed_6 = nil -- 1328
	else -- 1328
		____table_escortFailed_6 = self.player.depth -- 1328
	end -- 1328
	local ____temp_7 -- 1329
	if self.escortFailed or not self.partner.alive then -- 1329
		____temp_7 = nil -- 1329
	else -- 1329
		____temp_7 = self.partner.x -- 1329
	end -- 1329
	local ____temp_8 -- 1330
	if self.escortFailed or not self.partner.alive then -- 1330
		____temp_8 = nil -- 1330
	else -- 1330
		____temp_8 = self.partner.y -- 1330
	end -- 1330
	local ____temp_9 -- 1331
	if self.escortFailed or not self.partner.alive then -- 1331
		____temp_9 = nil -- 1331
	else -- 1331
		____temp_9 = self.partner.depth -- 1331
	end -- 1331
	return { -- 1276
		roomKey = ____temp_10, -- 1278
		checkpoint = ____temp_11, -- 1279
		seed = ____self_run_seed_12, -- 1280
		route = ____story_route_13, -- 1281
		hp = ____story_hp_14, -- 1282
		maxHp = ____story_maxHp_15, -- 1283
		hpAtGate = ____story_hpAtGate_16, -- 1284
		maxHpAtGate = ____story_maxHpAtGate_17, -- 1285
		settled = ____story_settled_18, -- 1286
		phase = ____self_phase_19, -- 1287
		countTick = ____story_countTick_20, -- 1288
		phaseTick = ____story_phaseTick_21, -- 1289
		handTicks = ____story_handTicks_22, -- 1290
		handDone = ____story_handDone_23, -- 1291
		lineSaid = ____story_lineSaid_24, -- 1292
		tied = ____story_tied_25, -- 1293
		carry = ____story_carry_26, -- 1294
		escortDone = ____story_escortDone_27, -- 1295
		craftedWeapon = ____story_craftedWeapon_28, -- 1296
		equippedWeapon = ____self_equippedWeapon_29, -- 1297
		wood = ____inv_wood_30, -- 1298
		bell = ____inv_bell_31, -- 1299
		scrap = ____inv_scrap_32, -- 1300
		wedge = ____inv_wedge_33, -- 1301
		ammo = ____inv_ammo_34, -- 1302
		shield = ____inv_shield_35, -- 1303
		pass = ____inv_pass_36, -- 1304
		quickbelt = ____inv_quickbelt_37, -- 1305
		taken = ____taken_38, -- 1306
		segments = ____segments_39, -- 1307
		cartAxle = ____self_cartAxle_40, -- 1308
		cartDocked = ____self_cartDocked_41, -- 1309
		campaignRoute = ____self_run_route_42, -- 1310
		joined = ____self_run_joined_43, -- 1311
		c1Latch = ____self_run_c1Latch_44, -- 1312
		c2Latch = ____self_run_c2Latch_45, -- 1313
		talentSeed = ____temp_46, -- 1314
		talentRoom = ____temp_47, -- 1315
		talentOffers = ____temp_48, -- 1316
		talentRanks = ____talentRanks_49, -- 1317
		escortAttempt = ____temp_50, -- 1318
		escortVariant = ____temp_51, -- 1319
		talentDeferred = ____temp_3, -- 1320
		talentVitality = ____temp_52, -- 1321
		talentReload = ____temp_53, -- 1322
		talentGuard = ____temp_54, -- 1323
		talentCraft = ____temp_55, -- 1324
		props = ____props_56, -- 1325
		playerX = ____table_escortFailed_4, -- 1326
		playerY = ____table_escortFailed_5, -- 1327
		playerDepth = ____table_escortFailed_6, -- 1328
		partnerX = ____temp_7, -- 1329
		partnerY = ____temp_8, -- 1330
		partnerDepth = ____temp_9, -- 1331
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1332
		gateTick = self.gateTick, -- 1333
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1334
			self.enemies, -- 1334
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1334
		) or nil, -- 1334
		gateInvuln = self:isGateLike() and self.invulnT or 0, -- 1336
		gateFailCount = self.gateFailCount, -- 1337
		gateNeedConfirm = self.gateNeedConfirm, -- 1338
		hasBottle = self.hasBottle, -- 1339
		villagePassed = self.passed -- 1340
	} -- 1340
end -- 1236
function Play.prototype.getGatePreviewHp(self) -- 1345
	return self.gatePreviewHp -- 1346
end -- 1345
function Play.prototype.isGatePartnerReady(self) -- 1350
	local ____opt_57 = self.room.story -- 1350
	local g = ____opt_57 and ____opt_57.gate -- 1351
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1352
end -- 1350
function Play.prototype.isNearGateWinchZone(self, a) -- 1356
	if a == nil then -- 1356
		a = self.player -- 1356
	end -- 1356
	local ____opt_59 = self.room.story -- 1356
	local g = ____opt_59 and ____opt_59.gate -- 1357
	if g == nil then -- 1357
		return false -- 1359
	end -- 1359
	local leftBound = math.max(self.ox + 15, g.winchX - 103) -- 1361
	return a.x >= leftBound and a.x <= g.winchX + 64 and a.y <= 64 -- 1362
end -- 1356
function Play.prototype.isAtGateWinch(self, a) -- 1366
	if a == nil then -- 1366
		a = self.player -- 1366
	end -- 1366
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1367
end -- 1366
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1371
	local half = a.w / 2 -- 1372
	a.x = math.max( -- 1373
		self.room.minX + half, -- 1373
		math.min(self.room.maxX - half, x) -- 1373
	) -- 1373
	a.y = math.max(0, y) -- 1374
	local road = depthBoundsForRoomAt(self.room, a.x) -- 1375
	a.depth = road == nil and 0 or math.max( -- 1376
		road.min, -- 1376
		math.min(road.max, depth) -- 1376
	) -- 1376
	a.vx = 0 -- 1377
	a.vy = 0 -- 1378
	a.depthSpeed = 0 -- 1379
	do -- 1379
		local i = 0 -- 1380
		while i < #self.floors do -- 1380
			local f = self.floors[i + 1] -- 1381
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1381
				a.y = f.y1 -- 1385
				a.onGround = true -- 1386
			end -- 1386
			i = i + 1 -- 1380
		end -- 1380
	end -- 1380
	if (self.room.key == "tower" or self.room.key == "xiaoman_journey") and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1380
		local deskL = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerDeskX0 or self.ox + TOWER_DESK.x -- 1392
		local deskR = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerDeskX1 or deskL + TOWER_DESK.w -- 1393
		if a.x + half > deskL and a.x - half < deskR then -- 1393
			a.x = math.max(self.room.minX + half, deskL - half) -- 1395
		end -- 1395
	end -- 1395
	if self.room.key == "village" then -- 1395
		do -- 1395
			local i = 0 -- 1400
			while i < #CULVERT_WALLS do -- 1400
				local w = CULVERT_WALLS[i + 1] -- 1401
				local left = self.ox + w.x -- 1402
				local right = left + w.w -- 1403
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1403
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1406
					break -- 1407
				end -- 1407
				i = i + 1 -- 1400
			end -- 1400
		end -- 1400
	end -- 1400
	local function overlapsSolid(cx, cy, ch, cd) -- 1411
		do -- 1411
			local i = 0 -- 1412
			while i < #self.boxes do -- 1412
				do -- 1412
					local b = self.boxes[i + 1] -- 1413
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1413
						goto __continue128 -- 1415
					end -- 1415
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1415
						goto __continue128 -- 1418
					end -- 1418
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1418
						goto __continue128 -- 1421
					end -- 1421
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1421
						goto __continue128 -- 1424
					end -- 1424
					return b -- 1426
				end -- 1426
				::__continue128:: -- 1426
				i = i + 1 -- 1412
			end -- 1412
		end -- 1412
		return nil -- 1428
	end -- 1411
	local minX = self.room.minX + half -- 1430
	local maxX = self.room.maxX - half -- 1431
	local isChildActor = a.w == CHILD_W -- 1432
	do -- 1432
		local iter = 0 -- 1433
		while iter < 4 do -- 1433
			do -- 1433
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1434
				if b == nil then -- 1434
					break -- 1436
				end -- 1436
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1436
					a.crouch = true -- 1439
					a.h = CHILD_CROUCH_H -- 1440
					goto __continue134 -- 1441
				end -- 1441
				local candidates = {} -- 1443
				local function pushCandidate(cx, cd) -- 1444
					if cx < minX or cx > maxX then -- 1444
						return -- 1445
					end -- 1445
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1445
						return -- 1446
					end -- 1446
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1446
						return -- 1447
					end -- 1447
					candidates[#candidates + 1] = { -- 1448
						x = cx, -- 1448
						depth = cd, -- 1448
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1448
					} -- 1448
				end -- 1444
				pushCandidate(b.x0 - half, a.depth) -- 1450
				pushCandidate(b.x1 + half, a.depth) -- 1451
				if road ~= nil and b.depth ~= nil then -- 1451
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1453
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1454
				end -- 1454
				if #candidates > 0 then -- 1454
					__TS__ArraySort( -- 1457
						candidates, -- 1457
						function(____, u, v) return u.cost - v.cost end -- 1457
					) -- 1457
					a.x = candidates[1].x -- 1458
					a.depth = candidates[1].depth -- 1459
					break -- 1460
				end -- 1460
				local leftX = b.x0 - half -- 1462
				local rightX = b.x1 + half -- 1463
				local canLeft = leftX >= minX -- 1464
				local canRight = rightX <= maxX -- 1465
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1465
					a.x = leftX -- 1467
				elseif canRight then -- 1467
					a.x = rightX -- 1469
				elseif road ~= nil and b.depth ~= nil then -- 1469
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1471
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1472
					if frontD >= road.min then -- 1472
						a.depth = frontD -- 1473
					elseif backD <= road.max then -- 1473
						a.depth = backD -- 1474
					else -- 1474
						break -- 1475
					end -- 1475
				else -- 1475
					break -- 1477
				end -- 1477
			end -- 1477
			::__continue134:: -- 1477
			iter = iter + 1 -- 1433
		end -- 1433
	end -- 1433
	local ground = self:groundAt( -- 1480
		a.x, -- 1480
		a.y + 0.5, -- 1480
		half, -- 1480
		a.depth, -- 1480
		0 -- 1480
	) -- 1480
	if a.y <= ground + 0.5 then -- 1480
		a.y = math.max(0, ground) -- 1482
		a.onGround = true -- 1483
	else -- 1483
		a.onGround = false -- 1485
	end -- 1485
end -- 1371
function Play.prototype.restoreBracedShield(self, hp) -- 1490
	if not self.isCampaign or hp <= 0 then -- 1490
		return -- 1492
	end -- 1492
	local p = self.player -- 1494
	local bx = p.x + p.facing * 26 -- 1495
	self.bracedShield = { -- 1496
		x = bx, -- 1496
		y = p.y, -- 1496
		w = 30, -- 1496
		h = 64, -- 1496
		hp = hp -- 1496
	} -- 1496
	local existing = __TS__ArrayFind( -- 1497
		self.boxes, -- 1497
		function(____, b) return b.id == "braced_shield" end -- 1497
	) -- 1497
	if existing ~= nil then -- 1497
		existing.x0 = bx - 15 -- 1499
		existing.x1 = bx + 15 -- 1500
		existing.y0 = p.y -- 1501
		existing.y1 = p.y + 64 -- 1502
		existing.broken = false -- 1503
		existing.hidden = false -- 1504
	else -- 1504
		local ____self_boxes_61 = self.boxes -- 1504
		____self_boxes_61[#____self_boxes_61 + 1] = { -- 1506
			x0 = bx - 15, -- 1507
			x1 = bx + 15, -- 1507
			y0 = p.y, -- 1508
			y1 = p.y + 64, -- 1508
			depth = {min = -46, max = 46}, -- 1508
			label = "架起的残盾", -- 1508
			id = "braced_shield", -- 1508
			soft = true -- 1509
		} -- 1509
	end -- 1509
end -- 1490
function Play.prototype.protectResumeNpcOverlap(self) -- 1515
	if (self.room.key == "village" or self.room.key == "xiaoman_journey") and self.room.scavenger ~= nil then -- 1515
		local s = self.room.scavenger -- 1517
		if math.abs(self.player.x - self.scavX) < 110 then -- 1517
			local dist0 = math.abs(self.player.x - s.x0) -- 1519
			local dist1 = math.abs(self.player.x - s.x1) -- 1520
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1521
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1522
			self.scavDepth = SCAVENGER_DEPTH -- 1523
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1524
			self.scavVx = 0 -- 1525
			self.scavDepthSpeed = 0 -- 1526
			self.scavState = "patrol" -- 1527
			self.scavSee = 0 -- 1528
			self.scavChase = false -- 1529
			self.scavT = 0 -- 1530
			resetNavState(self.scavNav) -- 1531
		end -- 1531
	end -- 1531
	local ____temp_64 = self.room.key == "forest" or self.room.key == "xiaoman_journey" -- 1534
	if ____temp_64 then -- 1534
		local ____opt_62 = self.room.story -- 1534
		____temp_64 = (____opt_62 and ____opt_62.dog) ~= nil -- 1534
	end -- 1534
	if ____temp_64 then -- 1534
		local dog = self.room.story.dog -- 1535
		if math.abs(self.player.x - self.dogX) < 140 then -- 1535
			local dist0 = math.abs(self.player.x - dog.x0) -- 1537
			local dist1 = math.abs(self.player.x - dog.x1) -- 1538
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1539
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1540
			self.dogDepth = DOG_DEPTH -- 1541
			self.dogTargetDepth = DOG_DEPTH -- 1542
			self.dogVx = 0 -- 1543
			self.dogDepthSpeed = 0 -- 1544
			self.dogState = "patrol" -- 1545
			self.dogT = 0 -- 1546
			resetNavState(self.dogNav) -- 1547
		end -- 1547
	end -- 1547
end -- 1515
function Play.prototype.submitFeIntent(self, intent) -- 1556
	local kind = intent == nil and "" or intent.kind -- 1557
	if kind == "gateReunionHold" then -- 1557
		if not self:isGateLike() or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1557
			return false -- 1560
		end -- 1560
		local holding = intent.holding == true -- 1562
		self.intentGateReunionHold = holding -- 1563
		if not holding and self.phase == "gate-wait" then -- 1563
			if self.handTicks > 0 then -- 1563
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1566
			end -- 1566
			self.handTicks = 0 -- 1568
			self.handArmed = true -- 1569
		end -- 1569
		return true -- 1571
	end -- 1571
	if kind == "reloadOpen" then -- 1571
		local camp = self.room.campaign -- 1574
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1574
			return false -- 1576
		end -- 1576
		self:beginReload() -- 1578
		return self.reloadOpen -- 1579
	end -- 1579
	if kind == "reloadPathPreview" then -- 1579
		local path = intent.path -- 1582
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1583
	end -- 1583
	if kind == "reloadTapNode" then -- 1583
		local node = intent.node -- 1586
		if type(node) == "number" then -- 1586
			self:reloadTapNode(node) -- 1588
			return true -- 1589
		end -- 1589
		return false -- 1591
	end -- 1591
	if kind == "reloadPathCommit" then -- 1591
		local path = intent.path -- 1594
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1594
			local list = path -- 1596
			local i = 0 -- 1597
			do -- 1597
				i = 0 -- 1598
				while i < #list do -- 1598
					do -- 1598
						if i == 0 and list[i + 1] == RELOAD_START then -- 1598
							goto __continue176 -- 1600
						end -- 1600
						self:reloadTapNode(list[i + 1]) -- 1602
					end -- 1602
					::__continue176:: -- 1602
					i = i + 1 -- 1598
				end -- 1598
			end -- 1598
			return true -- 1604
		end -- 1604
		return false -- 1606
	end -- 1606
	if kind == "reloadCancel" then -- 1606
		self:closeReloadPuzzle() -- 1609
		return true -- 1610
	end -- 1610
	if kind == "reloadUseAmmo" then -- 1610
		return self:useAmmoPack() -- 1613
	end -- 1613
	if kind == "craftSubmit" then -- 1613
		local recipeId = intent.recipeId -- 1616
		local requestId = intent.requestId -- 1617
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1617
			return self:craftAtBench(recipeId, requestId) -- 1619
		end -- 1619
		return false -- 1621
	end -- 1621
	if kind == "craftEquip" then -- 1621
		local weaponId = intent.weaponId -- 1624
		if type(weaponId) == "string" then -- 1624
			return self:equipWeapon(weaponId) -- 1626
		end -- 1626
		return false -- 1628
	end -- 1628
	if kind == "craftClose" then -- 1628
		self:closeCraftBench() -- 1631
		return true -- 1632
	end -- 1632
	if kind == "chooseTalent" then -- 1632
		local slot = intent.slot -- 1635
		if type(slot) == "number" then -- 1635
			return self:chooseTalent(slot) -- 1637
		end -- 1637
		return false -- 1639
	end -- 1639
	if kind == "wellPick" then -- 1639
		return self:pickWell() -- 1642
	end -- 1642
	if kind == "museumInteract" then -- 1642
		local target = type(intent.target) == "string" and intent.target or "" -- 1645
		if target == "well_pickup" or target == "well" then -- 1645
			return self:pickWell() -- 1647
		end -- 1647
		if self.room.key ~= "museum" then -- 1647
			return false -- 1650
		end -- 1650
		return self:triggerMuseumIntent(target) -- 1652
	end -- 1652
	return false -- 1654
end -- 1556
function Play.prototype.triggerMuseumIntent(self, target) -- 1658
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1659
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1662
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1663
	if self.phase == "museum-cabinet" then -- 1663
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1663
			self.pendingMuseumIntentTarget = "cabinet" -- 1666
			return true -- 1667
		end -- 1667
	end -- 1667
	if self.phase == "museum-hall" then -- 1667
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1667
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1672
			return true -- 1673
		end -- 1673
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1673
			self.pendingMuseumIntentTarget = "hall" -- 1676
			return true -- 1677
		end -- 1677
	end -- 1677
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1677
		self.pendingMuseumIntentTarget = "lamp" -- 1683
		return true -- 1684
	end -- 1684
	if self.phase == "museum-return" then -- 1684
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1684
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1689
			return true -- 1690
		end -- 1690
	end -- 1690
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1690
		self.pendingMuseumIntentTarget = "done" -- 1694
		return true -- 1695
	end -- 1695
	return false -- 1697
end -- 1658
function Play.prototype.captureCheckpoint(self, id) -- 1701
	local inv = self.run.inventory -- 1702
	self.checkpointSnap = { -- 1703
		id = id, -- 1704
		wood = inv.wood, -- 1705
		bell = inv.bell, -- 1706
		scrap = inv.scrap, -- 1707
		wedge = inv.wedge, -- 1708
		ammo = inv.ammo, -- 1709
		shield = inv.shield, -- 1710
		pass = inv.pass, -- 1711
		quickbelt = inv.quickbelt, -- 1712
		crafted = self.run.story.craftedWeapon, -- 1713
		equipped = self.equippedWeapon, -- 1714
		carry = self.carryOn -- 1715
	} -- 1715
	self.run.story.cp = self.checkpointSnap -- 1717
end -- 1701
function Play.prototype.applyCheckpointSnap(self, id) -- 1721
	local snap = self.run.story.cp -- 1722
	if snap == nil or snap.id ~= id then -- 1722
		return false -- 1724
	end -- 1724
	self.checkpointSnap = snap -- 1726
	local inv = self.run.inventory -- 1727
	inv.wood = snap.wood -- 1728
	inv.bell = snap.bell -- 1729
	inv.scrap = snap.scrap -- 1730
	inv.wedge = snap.wedge -- 1731
	inv.ammo = snap.ammo -- 1732
	inv.shield = snap.shield -- 1733
	inv.pass = snap.pass -- 1734
	inv.quickbelt = snap.quickbelt -- 1735
	self.run.story.craftedWeapon = snap.crafted -- 1736
	self.equippedWeapon = snap.equipped -- 1737
	self.run.story.equippedWeapon = snap.equipped -- 1738
	self.carryOn = snap.carry -- 1739
	self.run.story.carry = snap.carry -- 1740
	self.craftBench.active = false -- 1741
	self:syncCraftBench() -- 1742
	return true -- 1743
end -- 1721
function Play.prototype.restoreStory(self) -- 1746
	local story = self.run.story -- 1747
	if story == nil then -- 1747
		return -- 1749
	end -- 1749
	if story.maxHp > 0 then -- 1749
		self.maxHp = story.maxHp -- 1752
		self.hp = math.max( -- 1753
			1, -- 1753
			math.min(story.hp, story.maxHp) -- 1753
		) -- 1753
	end -- 1753
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1753
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1756
	end -- 1756
	self.storyRoute = story.route -- 1758
	self.storySettled = story.settled -- 1759
	self.hpAtGate = story.hpAtGate -- 1760
	self.maxHpAtGate = story.maxHpAtGate -- 1761
	self.handDone = story.handDone -- 1762
	self.lineSaid = story.lineSaid -- 1763
	self.tied = story.handDone -- 1764
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1765
	self.museumReturn = story.museumReturn -- 1766
	story.museumReturn = false -- 1767
	self.escortDone = story.escortDone -- 1768
	self:syncCraftBench() -- 1769
	if (self.room.key == "outside" or self.room.key == "xiaoman_journey") and story.segments.outside_cart == true then -- 1769
		self.cartAxle = self.room.cart.endX -- 1771
		self.cartDocked = true -- 1772
	end -- 1772
	if self.room.key == "xiaoman_journey" and story.segments.village_passed == true then -- 1772
		self.passed = true -- 1775
	end -- 1775
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1777
	self.waterSeen = story.segments.water_lantern == true -- 1779
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1779
		self:applyCheckpointSnap(self.checkpoint) -- 1782
	end -- 1782
	if self.room.key == "gatepath" and self.carryOn then -- 1782
		self.phase = "gatepath-carry" -- 1786
		self.pathDone = true -- 1787
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1788
	end -- 1788
	if self.room.key == "tower" and story.route == "soldier" then -- 1788
		self.carryOn = false -- 1792
		self.run.story.carry = false -- 1793
		self.player.w = SOLDIER_W -- 1794
		self.player.h = SOLDIER_H -- 1795
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1796
		self.partner = { -- 1797
			x = math.max(self.ox + 408, self.player.x - 24), -- 1798
			y = 0, -- 1799
			depth = 0, -- 1800
			depthSpeed = 0, -- 1801
			vx = 0, -- 1802
			vy = 0, -- 1803
			w = CHILD_W, -- 1804
			h = CHILD_H, -- 1805
			onGround = true, -- 1806
			facing = 1, -- 1807
			crouch = false, -- 1808
			rollT = 0, -- 1809
			covered = false, -- 1810
			alive = true -- 1811
		} -- 1811
	end -- 1811
	if self.room.key == "tower" or self.room.key == "xiaoman_journey" then -- 1811
		if story.segments.tower_door == true then -- 1811
			self:openTowerDoor() -- 1817
		end -- 1817
		self.towerHanded = story.segments.tower_handover == true -- 1819
		self.deskHold = 0 -- 1820
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1820
			self.phase = story.phase -- 1822
			self.phaseTick = story.phaseTick -- 1823
			if story.phase == "tower-knock" then -- 1823
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1825
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1825
				self:writeTowerNames() -- 1827
			end -- 1827
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1827
				local deskL = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerDeskX0 or self.ox + TOWER_DESK.x -- 1830
				self.player.x = deskL - self.player.w / 2 -- 1831
				self.player.y = 0 -- 1832
				if story.route == "soldier" and self.partner.alive then -- 1832
					self.partner.x = self.player.x - 28 -- 1834
					self.partner.y = 0 -- 1835
					self.partner.facing = 1 -- 1836
				end -- 1836
			end -- 1836
		end -- 1836
	end -- 1836
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1836
		local ph = story.phase -- 1843
		if self.room.key == "city_night" and ph == "city-explore" then -- 1843
			self.phase = "city-explore" -- 1845
			self.run.joined = true -- 1846
			self.partner.crouch = false -- 1847
			self.partner.h = CHILD_H -- 1848
			self.partner.alive = true -- 1849
			return -- 1850
		end -- 1850
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1850
			self.phase = ph -- 1853
			self.phaseTick = story.phaseTick -- 1854
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1855
			self.player.y = 0 -- 1856
			self.player.depth = 0 -- 1857
			self.player.vx = 0 -- 1858
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1860
			self.partner.y = 0 -- 1861
			self.partner.depth = 0 -- 1862
			self.partner.vx = 0 -- 1863
			self.partner.alive = true -- 1864
			if ph == "prologue-follow" then -- 1864
				self.partner.crouch = false -- 1866
				self.partner.h = CHILD_H -- 1867
			else -- 1867
				self.partner.crouch = true -- 1869
				self.partner.h = CHILD_CROUCH_H -- 1870
			end -- 1870
			self.cam.x = self.player.x -- 1872
			return -- 1873
		end -- 1873
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1873
			return -- 1876
		end -- 1876
	end -- 1876
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1876
		return -- 1880
	end -- 1880
	local ____temp_65 -- 1882
	if self.room.story == nil then -- 1882
		____temp_65 = nil -- 1882
	else -- 1882
		____temp_65 = self.room.story.gate -- 1882
	end -- 1882
	local g = ____temp_65 -- 1882
	if g == nil then -- 1882
		return -- 1884
	end -- 1884
	if story.phase == "gate-send" then -- 1884
		self.phase = "gate-send" -- 1888
		self.gateTick = g.holdTicks -- 1889
		self.gateSpawned = #GATE_WAVE_MARKS -- 1890
		self.enemies = {} -- 1891
		self.player.x = self.ox + g.doorX - 40 -- 1892
		self.player.y = 0 -- 1893
		self.player.depth = 0 -- 1894
		self.player.vx = 0 -- 1895
		self.player.vy = 0 -- 1896
		self.player.onGround = true -- 1897
		self.partner.x = self.ox + g.waitX -- 1898
		self.partner.y = 0 -- 1899
		self.partner.depth = 0 -- 1900
		self.partner.alive = true -- 1901
		self.cam.x = self.player.x -- 1902
		self.handTicks = 0 -- 1903
		self.handArmed = false -- 1904
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1905
		return -- 1906
	end -- 1906
	if not story.settled then -- 1906
		return -- 1909
	end -- 1909
	self.gateTick = g.holdTicks -- 1912
	self.gateSpawned = #GATE_WAVE_MARKS -- 1913
	self.enemies = {} -- 1914
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1914
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1916
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1917
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1918
		self:swapToChild(g.doorX + 30) -- 1919
		self.countPrevMove = 0 -- 1920
		self.countArmed = false -- 1921
		return -- 1922
	end -- 1922
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1922
		self.phase = story.phase -- 1925
		self.countTick = ____exports.GATE_COUNT_END -- 1926
		self.gateCountDoneEmitted = true -- 1927
		self.phaseTick = story.phaseTick -- 1928
		self:swapToChild(g.doorX + 30) -- 1929
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1930
			0, -- 1930
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1930
		) -- 1930
		self.handArmed = false -- 1931
	end -- 1931
end -- 1746
function Play.prototype.buildWorld(self) -- 1936
	local room = self.room -- 1937
	self.boxes = {} -- 1938
	self.floors = {} -- 1939
	local i = 0 -- 1940
	do -- 1940
		i = 0 -- 1941
		while i < #room.floors do -- 1941
			local f = room.floors[i + 1] -- 1942
			local ____self_floors_71 = self.floors -- 1943
			local ____f_x0_67 = f.x0 -- 1944
			local ____f_x1_68 = f.x1 -- 1944
			local ____f_y_69 = f.y -- 1944
			local ____f_y_70 = f.y -- 1944
			local ____temp_66 -- 1945
			if room.depth == nil then -- 1945
				____temp_66 = nil -- 1945
			else -- 1945
				____temp_66 = f.depth -- 1945
			end -- 1945
			____self_floors_71[#____self_floors_71 + 1] = { -- 1943
				x0 = ____f_x0_67, -- 1944
				x1 = ____f_x1_68, -- 1944
				y0 = ____f_y_69, -- 1944
				y1 = ____f_y_70, -- 1944
				depth = ____temp_66 -- 1945
			} -- 1945
			i = i + 1 -- 1941
		end -- 1941
	end -- 1941
	do -- 1941
		i = 0 -- 1948
		while i < #room.solids do -- 1948
			local s = room.solids[i + 1] -- 1949
			if not s.decorative then -- 1949
				local ____self_boxes_83 = self.boxes -- 1955
				local ____s_x_74 = s.x -- 1956
				local ____temp_75 = s.x + s.w -- 1956
				local ____s_y_76 = s.y -- 1956
				local ____temp_77 = s.y + s.h -- 1956
				local ____temp_72 -- 1957
				if room.depth == nil then -- 1957
					____temp_72 = nil -- 1957
				else -- 1957
					____temp_72 = s.depth -- 1957
				end -- 1957
				local ____temp_78 = s.passable == true -- 1958
				local ____s_label_79 = s.label -- 1958
				local ____s_id_80 = s.id -- 1959
				local ____temp_81 = s.soft == true -- 1959
				local ____temp_82 = s.hidden == true -- 1959
				local ____temp_73 -- 1960
				if s.breakable == nil then -- 1960
					____temp_73 = nil -- 1960
				else -- 1960
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1960
				end -- 1960
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1955
					x0 = ____s_x_74, -- 1956
					x1 = ____temp_75, -- 1956
					y0 = ____s_y_76, -- 1956
					y1 = ____temp_77, -- 1956
					depth = ____temp_72, -- 1957
					passable = ____temp_78, -- 1958
					label = ____s_label_79, -- 1958
					id = ____s_id_80, -- 1959
					soft = ____temp_81, -- 1959
					hidden = ____temp_82, -- 1959
					breakable = ____temp_73, -- 1960
					interact = s.interact -- 1961
				} -- 1961
			end -- 1961
			i = i + 1 -- 1948
		end -- 1948
	end -- 1948
	local arch = room.arch -- 1965
	if arch.h > 0 then -- 1965
		local bottom = arch.y + arch.h -- 1967
		local ____self_boxes_88 = self.boxes -- 1968
		local ____arch_x0_85 = arch.x0 -- 1969
		local ____arch_x1_86 = arch.x1 -- 1969
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1969
		local ____temp_84 -- 1970
		if room.depth == nil then -- 1970
			____temp_84 = nil -- 1970
		else -- 1970
			____temp_84 = arch.depth or room.depth -- 1970
		end -- 1970
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1968
			x0 = ____arch_x0_85, -- 1969
			x1 = ____arch_x1_86, -- 1969
			y0 = bottom, -- 1969
			y1 = ____temp_87, -- 1969
			depth = ____temp_84, -- 1970
			label = arch.label -- 1971
		} -- 1971
	end -- 1971
	if room.arches ~= nil then -- 1971
		do -- 1971
			i = 0 -- 1975
			while i < #room.arches do -- 1975
				local extra = room.arches[i + 1] -- 1976
				if extra.h > 0 then -- 1976
					local bottom = extra.y + extra.h -- 1978
					local ____self_boxes_93 = self.boxes -- 1979
					local ____extra_x0_90 = extra.x0 -- 1980
					local ____extra_x1_91 = extra.x1 -- 1980
					local ____temp_92 = bottom + (extra.thickness or 1) -- 1980
					local ____temp_89 -- 1981
					if room.depth == nil then -- 1981
						____temp_89 = nil -- 1981
					else -- 1981
						____temp_89 = extra.depth or room.depth -- 1981
					end -- 1981
					____self_boxes_93[#____self_boxes_93 + 1] = { -- 1979
						x0 = ____extra_x0_90, -- 1980
						x1 = ____extra_x1_91, -- 1980
						y0 = bottom, -- 1980
						y1 = ____temp_92, -- 1980
						depth = ____temp_89, -- 1981
						label = extra.label -- 1982
					} -- 1982
				end -- 1982
				i = i + 1 -- 1975
			end -- 1975
		end -- 1975
	end -- 1975
	do -- 1975
		i = 0 -- 1987
		while i < #room.stairs do -- 1987
			local st = room.stairs[i + 1] -- 1988
			local n = st.steps + 1 -- 1989
			local stepW = (st.x1 - st.x0) / n -- 1990
			local k = 0 -- 1991
			do -- 1991
				k = 0 -- 1992
				while k < n do -- 1992
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1993
					local x0 = st.x0 + stepW * k -- 1994
					local ____self_boxes_97 = self.boxes -- 1997
					local ____temp_95 = x0 + stepW -- 1998
					local ____temp_96 = -8 -- 1998
					local ____temp_94 -- 1999
					if room.depth == nil then -- 1999
						____temp_94 = nil -- 1999
					else -- 1999
						____temp_94 = st.depth -- 1999
					end -- 1999
					____self_boxes_97[#____self_boxes_97 + 1] = { -- 1997
						x0 = x0, -- 1998
						x1 = ____temp_95, -- 1998
						y0 = ____temp_96, -- 1998
						y1 = y, -- 1998
						depth = ____temp_94, -- 1999
						passable = true, -- 2000
						crouchStep = st.crouchStep -- 2000
					} -- 2000
					k = k + 1 -- 1992
				end -- 1992
			end -- 1992
			i = i + 1 -- 1987
		end -- 1987
	end -- 1987
end -- 1936
function Play.prototype.setupCampaign(self) -- 2010
	local wr = self.room -- 2011
	local c = wr.campaign -- 2012
	if c == nil then -- 2012
		return -- 2014
	end -- 2014
	self.roomStartTick = self.run.ticks -- 2016
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 2017
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 2017
		self.run.joined = true -- 2022
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 2022
		local ____self_run_102 = self.run -- 2025
		local ____temp_101 -- 2025
		if wr.key == "s2-drygoods" then -- 2025
			local ____temp_100 = self.run.route ~= "drygoods" -- 2026
			if not ____temp_100 then -- 2026
				local ____opt_98 = self.run.props.s2_board -- 2026
				____temp_100 = (____opt_98 and ____opt_98.broken) == true -- 2026
			end -- 2026
			____temp_101 = ____temp_100 -- 2026
		else -- 2026
			____temp_101 = wr.key == "c1-yard" and self.run.c1Latch -- 2027
		end -- 2027
		____self_run_102.joined = ____temp_101 -- 2025
	end -- 2025
	local x = wr.minX + 60 -- 2029
	local y = 0 -- 2030
	local depth = 0 -- 2031
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 2031
		x = wr.minX + 210 -- 2033
		depth = -32 -- 2034
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 2034
		x = wr.minX + 40 -- 2036
		y = 32 -- 2037
		depth = 32 -- 2038
	end -- 2038
	self.player = { -- 2040
		x = x, -- 2041
		y = y, -- 2041
		depth = depth, -- 2041
		depthSpeed = 0, -- 2041
		vx = 0, -- 2041
		vy = 0, -- 2041
		w = SOLDIER_W, -- 2042
		h = SOLDIER_H, -- 2042
		onGround = y <= 0, -- 2042
		facing = 1, -- 2042
		crouch = false, -- 2042
		rollT = 0, -- 2042
		covered = false, -- 2042
		alive = true -- 2042
	} -- 2042
	resetNavState(self.partnerNav) -- 2044
	self.coyoteT = 0 -- 2045
	self.jumpBufT = 0 -- 2046
	self.playerJumped = false -- 2047
	self.jumpCutActive = false -- 2048
	self.partner = { -- 2049
		x = x + 60, -- 2050
		y = y, -- 2050
		depth = depth, -- 2050
		depthSpeed = 0, -- 2050
		vx = 0, -- 2050
		vy = 0, -- 2050
		w = CHILD_W, -- 2051
		h = CHILD_H, -- 2051
		onGround = y <= 0, -- 2051
		facing = 1, -- 2051
		crouch = false, -- 2051
		rollT = 0, -- 2051
		covered = false, -- 2051
		alive = true -- 2051
	} -- 2051
	self.cam.x = x -- 2053
	self.cam.y = y + CAM_LOOK_UP -- 2054
	self.phase = "run" -- 2055
	self.hp = self.maxHp -- 2056
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 2056
		if self.run.story.talents == nil then -- 2056
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 2059
		end -- 2059
		local st = self.run.story.talents -- 2061
		local variants = ESCORT_VARIANTS[wr.key] -- 2062
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 2062
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 2064
		else -- 2064
			st.variant = 0 -- 2066
		end -- 2066
		if wr.key == "escort3" or wr.key == "north_road" then -- 2066
			if st.room ~= wr.key then -- 2066
				st.room = wr.key -- 2072
				st.deferred = true -- 2073
				st.offers = {} -- 2074
			end -- 2074
		else -- 2074
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 2077
		end -- 2077
	end -- 2077
	self:buildEnemies() -- 2080
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2081
	local i = 0 -- 2082
	do -- 2082
		i = 0 -- 2083
		while i < #self.boxes do -- 2083
			do -- 2083
				local b = self.boxes[i + 1] -- 2084
				if b.id == nil then -- 2084
					goto __continue261 -- 2086
				end -- 2086
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2086
					b.broken = true -- 2090
					goto __continue261 -- 2091
				end -- 2091
				local st = self.run.props[b.id] -- 2093
				if st ~= nil then -- 2093
					b.broken = st.broken -- 2095
					local ____temp_103 -- 2096
					if b.breakable == nil then -- 2096
						____temp_103 = nil -- 2096
					else -- 2096
						____temp_103 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2096
					end -- 2096
					b.breakable = ____temp_103 -- 2096
					b.hidden = b.hidden == true and st.revealed ~= true -- 2097
					if b.hidden then -- 2097
						b.broken = true -- 2099
					end -- 2099
				elseif b.hidden == true then -- 2099
					b.broken = true -- 2103
				end -- 2103
			end -- 2103
			::__continue261:: -- 2103
			i = i + 1 -- 2083
		end -- 2083
	end -- 2083
	if wr.cart.bodyW > 0 then -- 2083
		self.cartAxle = wr.cart.startX -- 2107
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2107
			self.cartAxle = wr.cart.endX -- 2109
			self.cartDocked = true -- 2110
		end -- 2110
	end -- 2110
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2113
end -- 2010
function Play.prototype.log(self, line) -- 2116
	local ____self_run_log_104 = self.run.log -- 2116
	____self_run_log_104[#____self_run_log_104 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2117
	if #self.run.log > 120 then -- 2117
		table.remove(self.run.log, 1) -- 2119
	end -- 2119
end -- 2116
function Play.prototype.setupCityNightProps(self) -- 2124
	local wr = self.room -- 2125
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2126
	local i = 0 -- 2127
	do -- 2127
		i = 0 -- 2128
		while i < #self.boxes do -- 2128
			do -- 2128
				local b = self.boxes[i + 1] -- 2129
				if b.id == nil then -- 2129
					goto __continue273 -- 2131
				end -- 2131
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2131
					b.broken = true -- 2134
					goto __continue273 -- 2135
				end -- 2135
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2135
					b.broken = true -- 2138
					goto __continue273 -- 2139
				end -- 2139
				local st = self.run.props[b.id] -- 2141
				if st ~= nil then -- 2141
					b.broken = st.broken -- 2143
					local ____temp_105 -- 2144
					if b.breakable == nil then -- 2144
						____temp_105 = nil -- 2144
					else -- 2144
						____temp_105 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2144
					end -- 2144
					b.breakable = ____temp_105 -- 2144
					b.hidden = b.hidden == true and st.revealed ~= true -- 2145
					if b.hidden then -- 2145
						b.broken = true -- 2147
					end -- 2147
				elseif b.hidden == true then -- 2147
					b.broken = true -- 2150
				end -- 2150
			end -- 2150
			::__continue273:: -- 2150
			i = i + 1 -- 2128
		end -- 2128
	end -- 2128
	if wr.cart.bodyW > 0 then -- 2128
		self.cartAxle = wr.cart.startX -- 2154
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2154
			self.cartAxle = wr.cart.endX -- 2156
			self.cartDocked = true -- 2157
		end -- 2157
	end -- 2157
end -- 2124
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2163
	if self.room.key ~= "city_night" then -- 2163
		return -- 2165
	end -- 2165
	self.cityZone = math.max( -- 2167
		0, -- 2167
		math.min(3, zoneIdx) -- 2167
	) -- 2167
	self.childMode = false -- 2168
	self.player.w = SOLDIER_W -- 2169
	self.player.h = SOLDIER_H -- 2170
	self.partner.alive = true -- 2171
	self.partner.crouch = false -- 2172
	self.partner.h = CHILD_H -- 2173
	if self.cityZone == 0 then -- 2173
		self.phase = "prologue-wait" -- 2175
		self:placeActorSafely(self.player, 260, 0, 0) -- 2176
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2177
		self.partner.crouch = true -- 2178
		self.partner.h = CHILD_CROUCH_H -- 2179
	elseif self.cityZone == 1 then -- 2179
		self.phase = "city-explore" -- 2181
		self.run.joined = true -- 2182
		self.checkpoint = 980 -- 2183
		self:placeActorSafely(self.player, 990, 0, 0) -- 2184
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2185
	elseif self.cityZone == 2 then -- 2185
		self.phase = "city-explore" -- 2187
		self.run.joined = true -- 2188
		self.checkpoint = 2780 -- 2189
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2190
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2191
		local i = 0 -- 2193
		do -- 2193
			i = 0 -- 2194
			while i < #self.enemies do -- 2194
				if self.enemies[i + 1].x < 2600 then -- 2194
					self.enemies[i + 1].alive = false -- 2196
				end -- 2196
				i = i + 1 -- 2194
			end -- 2194
		end -- 2194
	else -- 2194
		self.phase = "gate-idle" -- 2200
		self.run.joined = true -- 2201
		self.run.c1Latch = true -- 2202
		self.run.c2Latch = true -- 2203
		self.cartDocked = true -- 2204
		if self.room.cart ~= nil then -- 2204
			self.cartAxle = self.room.cart.endX -- 2206
		end -- 2206
		self.checkpoint = 5560 -- 2208
		self.enemies = {} -- 2209
		local bi = 0 -- 2210
		do -- 2210
			bi = 0 -- 2211
			while bi < #self.boxes do -- 2211
				local bid = self.boxes[bi + 1].id -- 2212
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2212
					self.boxes[bi + 1].broken = true -- 2214
				end -- 2214
				bi = bi + 1 -- 2211
			end -- 2211
		end -- 2211
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2217
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2218
	end -- 2218
	resetNavState(self.partnerNav) -- 2220
	self.cam.x = self.player.x -- 2221
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2222
end -- 2163
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2226
	if self.room.key ~= "north_road" then -- 2226
		return -- 2228
	end -- 2228
	local z = math.max( -- 2230
		0, -- 2230
		math.min(2, zoneIdx) -- 2230
	) -- 2230
	self.run.joined = true -- 2231
	self.run.story.route = "soldier" -- 2232
	self.storyRoute = "soldier" -- 2233
	self.storySettled = true -- 2234
	if z == 0 then -- 2234
		self.northCarryDone = false -- 2236
		self.northBenchRestDone = false -- 2237
		self.carryOn = false -- 2238
		self.run.story.carry = false -- 2239
		self:placeActorSafely(self.player, 80, 0, 0) -- 2240
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2241
	elseif z == 1 then -- 2241
		self.northCarryDone = true -- 2243
		self.northBenchRestDone = true -- 2244
		self.carryOn = false -- 2245
		self.run.story.carry = false -- 2246
		self.checkpoint = 2480 -- 2247
		if self.run.inventory.wood < 2 then -- 2247
			self.run.inventory.wood = 2 -- 2249
		end -- 2249
		if self.run.inventory.bell < 2 then -- 2249
			self.run.inventory.bell = 2 -- 2250
		end -- 2250
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2251
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2252
		local i = 0 -- 2253
		do -- 2253
			i = 0 -- 2254
			while i < #self.enemies do -- 2254
				if self.enemies[i + 1].x < 2200 then -- 2254
					self.enemies[i + 1].alive = false -- 2256
				end -- 2256
				i = i + 1 -- 2254
			end -- 2254
		end -- 2254
	else -- 2254
		self.northCarryDone = true -- 2260
		self.northBenchRestDone = true -- 2261
		self.carryOn = true -- 2262
		self.run.story.carry = true -- 2263
		self.checkpoint = 3420 -- 2264
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2265
		self:carryPose() -- 2266
		local i = 0 -- 2267
		do -- 2267
			i = 0 -- 2268
			while i < #self.enemies do -- 2268
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2268
					self.enemies[i + 1].alive = false -- 2270
				end -- 2270
				i = i + 1 -- 2268
			end -- 2268
		end -- 2268
	end -- 2268
	resetNavState(self.partnerNav) -- 2274
	self.cam.x = self.player.x -- 2275
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2276
end -- 2226
function Play.prototype.applyXiaomanJourneyZone(self, zoneIdx) -- 2280
	if self.room.key ~= "xiaoman_journey" then -- 2280
		return -- 2282
	end -- 2282
	local z = math.max( -- 2284
		0, -- 2284
		math.min(3, zoneIdx) -- 2284
	) -- 2284
	self.childMode = true -- 2285
	self.storyRoute = "child" -- 2286
	self.storySettled = true -- 2287
	self.run.story.route = "child" -- 2288
	self.run.story.settled = true -- 2289
	self.run.story.countTick = ____exports.GATE_COUNT_END -- 2290
	self.countTick = ____exports.GATE_COUNT_END -- 2291
	self.scavX = XIAOMAN_WORLD.scavHomeX -- 2292
	self.scavDepth = SCAVENGER_DEPTH -- 2293
	self.scavTargetDepth = SCAVENGER_DEPTH -- 2294
	self.scavState = "patrol" -- 2295
	self.scavChase = false -- 2296
	self.scavSee = 0 -- 2297
	self.scavT = 0 -- 2298
	resetNavState(self.scavNav) -- 2299
	self.dogX = XIAOMAN_WORLD.dogHomeX -- 2300
	self.dogDepth = DOG_DEPTH -- 2301
	self.dogTargetDepth = DOG_DEPTH -- 2302
	self.dogState = "patrol" -- 2303
	self.dogT = 0 -- 2304
	resetNavState(self.dogNav) -- 2305
	if z == 0 then -- 2305
		self.phase = "journey" -- 2308
		self.cartDocked = false -- 2309
		self.cartAxle = self.room.cart.startX -- 2310
		self.passed = false -- 2311
		self.checkpoint = XIAOMAN_WORLD.cpGate -- 2312
		self:placeActorSafely(self.player, 100, 0, 0) -- 2313
	elseif z == 1 then -- 2313
		self.phase = "journey" -- 2315
		self.cartDocked = true -- 2316
		self.cartAxle = self.room.cart.endX -- 2317
		self.run.story.segments.outside_cart = true -- 2318
		self.passed = false -- 2319
		self.checkpoint = XIAOMAN_WORLD.cpVillage -- 2320
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpVillage, 0, 0) -- 2321
	elseif z == 2 then -- 2321
		self.phase = "journey" -- 2323
		self.cartDocked = true -- 2324
		self.cartAxle = self.room.cart.endX -- 2325
		self.run.story.segments.outside_cart = true -- 2326
		self.passed = true -- 2327
		self.run.story.segments.village_passed = true -- 2328
		self.checkpoint = XIAOMAN_WORLD.cpForest -- 2329
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpForest, 0, 0) -- 2330
	else -- 2330
		self.phase = "tower-wait" -- 2332
		self.cartDocked = true -- 2333
		self.cartAxle = self.room.cart.endX -- 2334
		self.run.story.segments.outside_cart = true -- 2335
		self.passed = true -- 2336
		self.run.story.segments.village_passed = true -- 2337
		self.waterSeen = true -- 2338
		self.run.story.segments.water_lantern = true -- 2339
		self.checkpoint = XIAOMAN_WORLD.cpTowerPorch -- 2340
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpTowerPorch, 0, 0) -- 2341
	end -- 2341
	self.cam.x = self.player.x -- 2343
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2344
end -- 2280
function Play.prototype.buildEnemies(self) -- 2347
	self.enemies = {} -- 2348
	if self.isCampaign or self.room.key == "city_night" then -- 2348
		local variants = ESCORT_VARIANTS[self.room.key] -- 2350
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2351
		local ____useVariant_109 -- 2357
		if useVariant then -- 2357
			local ____temp_108 = #variants - 1 -- 2358
			local ____opt_106 = self.run.story.talents -- 2358
			____useVariant_109 = math.max( -- 2358
				0, -- 2358
				math.min(____temp_108, ____opt_106 and ____opt_106.variant or 0) -- 2358
			) -- 2358
		else -- 2358
			____useVariant_109 = 0 -- 2359
		end -- 2359
		local vIdx = ____useVariant_109 -- 2357
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2360
		local i = 0 -- 2361
		do -- 2361
			i = 0 -- 2362
			while i < #spawnList do -- 2362
				local sp = spawnList[i + 1] -- 2363
				local kind = sp.kind or "gunner" -- 2364
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2365
				local sx = useVariant and self.ox + sp.x or sp.x -- 2366
				local ____self_enemies_110 = self.enemies -- 2366
				____self_enemies_110[#____self_enemies_110 + 1] = { -- 2367
					x = sx, -- 2368
					y = sp.y, -- 2368
					depth = sp.depth, -- 2368
					w = 26, -- 2368
					h = sp.h, -- 2368
					alive = true, -- 2368
					hitT = 0, -- 2368
					warnT = 0, -- 2368
					fireCd = 40, -- 2368
					kind = kind, -- 2369
					shieldHp = hp, -- 2369
					shieldHpMax = hp, -- 2369
					drop = sp.drop or "none", -- 2369
					homeX = sx, -- 2370
					homeDepth = sp.depth or 0, -- 2370
					facing = -1, -- 2370
					vx = 0, -- 2370
					depthSpeed = 0, -- 2370
					knockVx = 0, -- 2370
					attackPhase = "none", -- 2371
					swingT = 0, -- 2371
					awake = false, -- 2371
					squad = i, -- 2371
					nav = createNavState() -- 2371
				} -- 2371
				i = i + 1 -- 2362
			end -- 2362
		end -- 2362
		return -- 2374
	end -- 2374
	if self.room.key == "checkpoint" then -- 2374
		local ____self_enemies_111 = self.enemies -- 2374
		____self_enemies_111[#____self_enemies_111 + 1] = { -- 2377
			x = self.ox + 430, -- 2377
			y = 0, -- 2377
			w = 26, -- 2377
			h = 84, -- 2377
			alive = true, -- 2377
			hitT = 0, -- 2377
			warnT = 0, -- 2377
			fireCd = 0 -- 2377
		} -- 2377
		local ____self_enemies_112 = self.enemies -- 2377
		____self_enemies_112[#____self_enemies_112 + 1] = { -- 2378
			x = self.ox + 505, -- 2378
			y = 0, -- 2378
			w = 26, -- 2378
			h = 84, -- 2378
			alive = true, -- 2378
			hitT = 0, -- 2378
			warnT = 0, -- 2378
			fireCd = 0 -- 2378
		} -- 2378
		return -- 2379
	end -- 2379
	if self.room.key == "street" then -- 2379
		local ____self_enemies_113 = self.enemies -- 2379
		____self_enemies_113[#____self_enemies_113 + 1] = { -- 2383
			x = self.ox + 340, -- 2383
			y = 0, -- 2383
			w = 26, -- 2383
			h = 84, -- 2383
			alive = true, -- 2383
			hitT = 0, -- 2383
			warnT = 0, -- 2383
			fireCd = 0 -- 2383
		} -- 2383
		local ____self_enemies_114 = self.enemies -- 2383
		____self_enemies_114[#____self_enemies_114 + 1] = { -- 2384
			x = self.ox + 560, -- 2384
			y = 0, -- 2384
			w = 26, -- 2384
			h = 84, -- 2384
			alive = true, -- 2384
			hitT = 0, -- 2384
			warnT = 0, -- 2384
			fireCd = 0 -- 2384
		} -- 2384
	end -- 2384
end -- 2347
function Play.prototype.emit(self, name, data) -- 2390
	local ____self_events_115 = self.events -- 2390
	____self_events_115[#____self_events_115 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2391
	self.eventSeq = self.eventSeq + 1 -- 2392
	if #self.events > 256 then -- 2392
		table.remove(self.events, 1) -- 2394
	end -- 2394
end -- 2390
function Play.prototype.drainEvents(self) -- 2402
	local out = self.events -- 2403
	self.events = {} -- 2404
	return out -- 2405
end -- 2402
function Play.prototype.adoptEvents(self, events) -- 2414
	if #events == 0 then -- 2414
		return -- 2416
	end -- 2416
	local keep = {} -- 2418
	local i = 0 -- 2419
	do -- 2419
		i = 0 -- 2420
		while i < #events do -- 2420
			do -- 2420
				local e = events[i + 1] -- 2421
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2421
					goto __continue326 -- 2423
				end -- 2423
				keep[#keep + 1] = e -- 2425
			end -- 2425
			::__continue326:: -- 2425
			i = i + 1 -- 2420
		end -- 2420
	end -- 2420
	if #keep == 0 then -- 2420
		return -- 2428
	end -- 2428
	self.events = __TS__ArrayConcat(keep, self.events) -- 2430
	do -- 2430
		i = 0 -- 2431
		while i < #self.events do -- 2431
			self.events[i + 1].seq = i -- 2432
			i = i + 1 -- 2431
		end -- 2431
	end -- 2431
	self.eventSeq = #self.events -- 2434
end -- 2414
function Play.prototype.talentRank(self, talent) -- 2437
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2437
		return self.run.story.talents.ranks[talent] or 0 -- 2439
	end -- 2439
	return 0 -- 2441
end -- 2437
function Play.prototype.reloadNeedTicks(self) -- 2445
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2446
end -- 2445
function Play.prototype.getStoryTalentOffers(self) -- 2450
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2450
		return {} -- 2452
	end -- 2452
	local st = self.run.story.talents -- 2454
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2455
end -- 2450
function Play.prototype.getStoryTalentRanks(self) -- 2459
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2459
		return nil -- 2461
	end -- 2461
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2463
end -- 2459
function Play.prototype.getEscortAttempt(self) -- 2467
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2468
end -- 2467
function Play.prototype.chooseTalent(self, slot) -- 2471
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2471
		return false -- 2473
	end -- 2473
	local st = self.run.story.talents -- 2475
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2476
	if st == nil or talent == nil then -- 2476
		return false -- 2478
	end -- 2478
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2480
	st.offers = {} -- 2481
	self.talentModalActive = false -- 2482
	local extraMsg = "" -- 2483
	if talent == "vitality" then -- 2483
		self.maxHp = self.maxHp + 1 -- 2485
		self.hp = self.hp + 1 -- 2486
		self.run.story.maxHp = self.maxHp -- 2487
		self.run.story.hp = self.hp -- 2488
	elseif talent == "salvage" then -- 2488
		local inv = self.run.inventory -- 2490
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2490
			inv.wood = inv.wood + 1 -- 2492
			extraMsg = " · 得木纹筹×1" -- 2493
		else -- 2493
			inv.bell = inv.bell + 1 -- 2495
			extraMsg = " · 得铃纹筹×1" -- 2496
		end -- 2496
		self:syncCraftBench() -- 2498
	end -- 2498
	self.sessionDirty = true -- 2500
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2501
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2502
	return true -- 2503
end -- 2471
function Play.prototype.beginReload(self) -- 2510
	self.reloadT = self:reloadTicks() -- 2511
	local camp = self.room.campaign -- 2512
	if camp ~= nil and camp.reloadPuzzle == true then -- 2512
		self:openReloadPuzzle() -- 2514
	end -- 2514
end -- 2510
function Play.prototype.openReloadPuzzle(self) -- 2519
	self.jumpBufT = 0 -- 2520
	self.reloadOpen = true -- 2521
	self.reloadAnswerTicks = 0 -- 2522
	self.reloadWorldTicks = 0 -- 2523
	self.reloadPath = {RELOAD_START} -- 2524
	self.reloadPendingEffect = "" -- 2525
	self.reloadTryCount = self.reloadTryCount + 1 -- 2526
	self:emit( -- 2527
		"reloadOpen", -- 2527
		{ -- 2527
			tryCount = self.reloadTryCount, -- 2527
			needTicks = self:reloadNeedTicks() -- 2527
		} -- 2527
	) -- 2527
end -- 2519
function Play.prototype.closeReloadPuzzle(self) -- 2531
	self.reloadOpen = false -- 2532
	self.reloadAnswerTicks = 0 -- 2533
	self.reloadWorldTicks = 0 -- 2534
	self.reloadPath = {RELOAD_START} -- 2535
	self.reloadPendingEffect = "" -- 2536
end -- 2531
function Play.prototype.reloadTapNode(self, node) -- 2543
	if not self.reloadOpen then -- 2543
		return -- 2545
	end -- 2545
	local path = self.reloadPath -- 2547
	local last = path[#path] -- 2548
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2548
		self.reloadPath = {RELOAD_START} -- 2550
		self:emit("reloadInvalid", {node = node, at = last}) -- 2551
		return -- 2552
	end -- 2552
	path[#path + 1] = node -- 2554
	if node ~= RELOAD_TARGET then -- 2554
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2556
		return -- 2557
	end -- 2557
	if not reloadPathValid(path) then -- 2557
		self.reloadPath = {RELOAD_START} -- 2560
		self:emit("reloadInvalid", {node = node, at = last}) -- 2561
		return -- 2562
	end -- 2562
	self.reloadPendingEffect = reloadEffectOf(path) -- 2564
	self.reloadOpen = false -- 2565
	self.reloadT = 0 -- 2566
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2567
	self:flashSet( -- 2570
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2570
		1.4 -- 2570
	) -- 2570
end -- 2543
function Play.prototype.consumeReloadEffect(self) -- 2574
	local e = self.reloadPendingEffect -- 2575
	if e ~= "" then -- 2575
		self.reloadPendingEffect = "" -- 2577
	end -- 2577
	return e -- 2579
end -- 2574
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2586
	if count == nil then -- 2586
		count = 1 -- 2586
	end -- 2586
	if delayTicks == nil then -- 2586
		delayTicks = 60 -- 2586
	end -- 2586
	local best = -1 -- 2587
	local bestD = 1000000000 -- 2588
	local i = 0 -- 2589
	local woken = {} -- 2590
	local n = 0 -- 2591
	while n < count do -- 2591
		best = -1 -- 2593
		bestD = 1000000000 -- 2594
		do -- 2594
			i = 0 -- 2595
			while i < #self.enemies do -- 2595
				do -- 2595
					if woken[i] == true then -- 2595
						goto __continue360 -- 2597
					end -- 2597
					local e = self.enemies[i + 1] -- 2599
					if not e.alive then -- 2599
						goto __continue360 -- 2601
					end -- 2601
					local d = math.abs(e.x - from.x) -- 2603
					if d < bestD then -- 2603
						bestD = d -- 2605
						best = i -- 2606
					end -- 2606
				end -- 2606
				::__continue360:: -- 2606
				i = i + 1 -- 2595
			end -- 2595
		end -- 2595
		if best < 0 then -- 2595
			break -- 2610
		end -- 2610
		woken[best] = true -- 2612
		local e = self.enemies[best + 1] -- 2613
		e.awake = true -- 2614
		e.warnT = 0 -- 2615
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2616
		n = n + 1 -- 2617
	end -- 2617
	if n == 0 then -- 2617
		return -- 2620
	end -- 2620
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2622
end -- 2586
function Play.prototype.reloadTicks(self) -- 2625
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2626
end -- 2625
function Play.prototype.update(self, dt, input) -- 2629
	self:syncCraftBench() -- 2630
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2630
		self:closeCraftBench() -- 2632
		return -- 2633
	end -- 2633
	if input.pause.pressed then -- 2633
		self.paused = not self.paused -- 2636
	end -- 2636
	if self.flashT > 0 then -- 2636
		self.flashT = self.flashT - dt -- 2639
		if self.flashT <= 0 then -- 2639
			self.flash = "" -- 2641
		end -- 2641
	end -- 2641
	if self.traceT > 0 then -- 2641
		self.traceT = self.traceT - dt -- 2645
		if self.traceT <= 0 then -- 2645
			self.trace = nil -- 2647
		end -- 2647
	end -- 2647
	if self.paused then -- 2647
		self:updateCamera(dt) -- 2651
		return -- 2652
	end -- 2652
	if self.escortFailed then -- 2652
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2656
		self:updateCamera(dt) -- 2657
		return -- 2658
	end -- 2658
	if self.craftBench.active then -- 2658
		self:updateCamera(dt) -- 2663
		return -- 2664
	end -- 2664
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2664
		self:updateCamera(dt) -- 2668
		return -- 2669
	end -- 2669
	if self.storyDialogJustClosedT > 0 then -- 2669
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2672
	end -- 2672
	if self:isStoryDialogActive() then -- 2672
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2676
		if input.interact.pressed or input.jump.pressed or input.fire.pressed or input.uiPressed or input.navConfirm then -- 2676
			self:advanceStoryDialog() -- 2678
		end -- 2678
		self:updateCamera(dt) -- 2680
		return -- 2681
	end -- 2681
	if self.reloadOpen then -- 2681
		local needTicks = self:reloadNeedTicks() -- 2687
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2688
		if self.reloadAnswerTicks > needTicks then -- 2688
			self.reloadOpen = false -- 2690
			self.reloadPendingEffect = "" -- 2691
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2692
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2693
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2693
			self:updateCamera(dt) -- 2695
			return -- 2696
		else -- 2696
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2698
		end -- 2698
	end -- 2698
	self.ticks = self.ticks + 1 -- 2702
	if self.invulnT > 0 then -- 2702
		self.invulnT = self.invulnT - 1 -- 2706
	end -- 2706
	if self.isCampaign then -- 2706
		local ____self_run_116, ____ticks_117 = self.run, "ticks" -- 2706
		____self_run_116[____ticks_117] = ____self_run_116[____ticks_117] + 1 -- 2709
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2710
	end -- 2710
	local p = self.player -- 2712
	self:stepPlayer(p, dt, input) -- 2713
	self:refreshCover(p, input) -- 2715
	if self.carryOn then -- 2715
		self:carryPose() -- 2717
	end -- 2717
	if self.isCampaign then -- 2717
		self:stepCampaign(dt, input) -- 2720
		if not self.carryOn then -- 2720
			self:stepCampaignPartner(dt) -- 2722
		end -- 2722
	elseif self:isCityExplore() then -- 2722
		self:stepCityNight(dt, input) -- 2725
		self:stepCampaignPartner(dt) -- 2726
	end -- 2726
	self:stepEnemies(dt, input) -- 2730
	if not self.isCampaign and not self:isCityExplore() then -- 2730
		self:stepStory(dt, input) -- 2732
		self:stepEscort(dt, input) -- 2733
		self:stepVillage(dt, input) -- 2734
		self:stepChase(dt, input) -- 2735
		self:stepInteract(dt, input) -- 2736
	end -- 2736
	self:updateGate() -- 2738
	if self.tutorialDirector ~= nil then -- 2738
		self.tutorialDirector:update(self, dt) -- 2740
	end -- 2740
	self:updateCamera(dt) -- 2742
	self:syncStory() -- 2744
end -- 2629
function Play.prototype.isEnemyLineClear(self, index) -- 2748
	local e = self.enemies[index + 1] -- 2749
	if e == nil or not e.alive then -- 2749
		return false -- 2751
	end -- 2751
	if self.reloadPendingEffect == "light" then -- 2751
		return true -- 2754
	end -- 2754
	local a = self.player -- 2756
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2757
	local muzzleY = a.y + a.h * 0.72 -- 2758
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2759
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2760
	local tx = e.x -- 2761
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2762
	local targetDepth = e.depth or 0 -- 2763
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2764
	local dx = tx - ox -- 2765
	local dy = ty - oy -- 2766
	local dist = math.sqrt(dx * dx + dy * dy) -- 2767
	if dist < 1 then -- 2767
		return true -- 2769
	end -- 2769
	local ndx = dx / dist -- 2771
	local ndy = dy / dist -- 2772
	local dDepth = (targetDepth - a.depth) / dist -- 2773
	local solid = self:raycastSolid({ -- 2774
		x = ox, -- 2775
		y = muzzleY, -- 2776
		dx = ndx, -- 2777
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2778
		depth = a.depth, -- 2779
		dDepth = dDepth -- 2780
	}) -- 2780
	return solid.t < 0 or solid.t >= dist - 8 -- 2782
end -- 2748
function Play.prototype.isUnderLowCeiling(self) -- 2786
	return self.childMode and self:needsCrouch(self.player) -- 2787
end -- 2786
function Play.prototype.canUseAmmoPack(self) -- 2791
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2792
end -- 2791
function Play.prototype.useAmmoPack(self) -- 2797
	if not self:canUseAmmoPack() then -- 2797
		return false -- 2799
	end -- 2799
	local inv = self.run.inventory -- 2801
	self.reloadT = 0 -- 2802
	self:closeReloadPuzzle() -- 2803
	inv.ammo = inv.ammo - 1 -- 2804
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2805
	self:log("用备用弹包") -- 2806
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2807
	return true -- 2808
end -- 2797
function Play.prototype.needsCrouch(self, a) -- 2812
	for ____, box in ipairs(self.boxes) do -- 2813
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2813
			return true -- 2818
		end -- 2818
	end -- 2818
	return false -- 2821
end -- 2812
function Play.prototype.coverAt(self, a) -- 2828
	local best = nil -- 2829
	local bestGap = 24 -- 2830
	local half = a.w / 2 -- 2831
	local i = 0 -- 2832
	do -- 2832
		i = 0 -- 2833
		while i < #self.boxes do -- 2833
			do -- 2833
				local b = self.boxes[i + 1] -- 2834
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2834
					goto __continue407 -- 2836
				end -- 2836
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2836
					goto __continue407 -- 2839
				end -- 2839
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2841
				if gap < bestGap then -- 2841
					bestGap = gap -- 2843
					best = b -- 2844
				end -- 2844
			end -- 2844
			::__continue407:: -- 2844
			i = i + 1 -- 2833
		end -- 2833
	end -- 2833
	return best -- 2847
end -- 2828
function Play.prototype.nearCover(self, a) -- 2850
	return self:coverAt(a) ~= nil -- 2851
end -- 2850
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2855
	if enemy == nil then -- 2855
		return false -- 2857
	end -- 2857
	local fromRight = enemy.x >= a.x -- 2859
	local edge = fromRight and b.x0 or b.x1 -- 2860
	local ____fromRight_118 -- 2861
	if fromRight then -- 2861
		____fromRight_118 = edge >= a.x - 0.001 and edge <= enemy.x -- 2861
	else -- 2861
		____fromRight_118 = edge <= a.x + 0.001 and edge >= enemy.x -- 2862
	end -- 2862
	local between = ____fromRight_118 -- 2861
	local separation = enemy.x - a.x -- 2863
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2864
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2865
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2866
end -- 2855
function Play.prototype.nearestEnemy(self, a) -- 2869
	local best -- 2870
	local bestD = 1000000000 -- 2871
	local i = 0 -- 2872
	do -- 2872
		i = 0 -- 2873
		while i < #self.enemies do -- 2873
			do -- 2873
				local e = self.enemies[i + 1] -- 2874
				if not e.alive then -- 2874
					goto __continue416 -- 2876
				end -- 2876
				local d = math.abs(e.x - a.x) -- 2878
				if d < bestD then -- 2878
					bestD = d -- 2880
					best = e -- 2881
				end -- 2881
			end -- 2881
			::__continue416:: -- 2881
			i = i + 1 -- 2873
		end -- 2873
	end -- 2873
	return best -- 2884
end -- 2869
function Play.prototype.refreshCover(self, a, input) -- 2888
	if self.childMode then -- 2888
		self.coverNear = false -- 2890
		self.coverHug = false -- 2891
		self.coverEntity = "" -- 2892
		self.coverBlocking = false -- 2893
		a.covered = false -- 2894
		return -- 2895
	end -- 2895
	local b = self:coverAt(a) -- 2897
	self.coverNear = b ~= nil -- 2898
	a.covered = self.coverNear and input.cover.held -- 2899
	self.coverHug = a.covered -- 2900
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2901
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2902
		b, -- 2902
		a, -- 2902
		self:nearestEnemy(a) -- 2902
	) -- 2902
end -- 2888
function Play.prototype.cartHandleInReach(self, a) -- 2906
	if a == nil then -- 2906
		a = self.player -- 2906
	end -- 2906
	local c = self.room.cart -- 2907
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2907
		return false -- 2909
	end -- 2909
	local handleX = self.cartAxle + c.handleOffset -- 2911
	local ____table_childMode_119 -- 2912
	if self.childMode then -- 2912
		____table_childMode_119 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2913
	else -- 2913
		____table_childMode_119 = inReachDepth(a.depth, c.depth or 0) -- 2914
	end -- 2914
	local depthOk = ____table_childMode_119 -- 2912
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2915
end -- 2906
function Play.prototype.nearLowLedge(self, a, facing) -- 2920
	if facing == nil then -- 2920
		facing = a.facing -- 2920
	end -- 2920
	local reach = 26 -- 2921
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2922
	local x1 = x0 + reach -- 2923
	local i = 0 -- 2924
	do -- 2924
		i = 0 -- 2925
		while i < #self.boxes do -- 2925
			do -- 2925
				local b = self.boxes[i + 1] -- 2926
				if b.passable or b.broken or b.hidden or b.soft then -- 2926
					goto __continue425 -- 2927
				end -- 2927
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2927
					goto __continue425 -- 2929
				end -- 2929
				local rise = b.y1 - a.y -- 2931
				if rise > 0 and rise <= LEDGE_RISE then -- 2931
					return true -- 2933
				end -- 2933
			end -- 2933
			::__continue425:: -- 2933
			i = i + 1 -- 2925
		end -- 2925
	end -- 2925
	return false -- 2936
end -- 2920
function Play.prototype.stepPlayer(self, a, dt, input) -- 2939
	a.depthSpeed = 0 -- 2940
	if not a.alive then -- 2940
		return -- 2942
	end -- 2942
	local isChild = self.childMode -- 2944
	local lowArch = isChild and self:needsCrouch(a) -- 2946
	if self:storyLocked() then -- 2946
		a.vx = 0 -- 2949
		a.crouch = isChild and lowArch -- 2950
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2951
		self.coyoteT = 0 -- 2952
		self.jumpBufT = 0 -- 2953
		self.playerJumped = false -- 2954
		self.jumpCutActive = false -- 2955
		self:fallY(a, dt) -- 2956
		return -- 2957
	end -- 2957
	if not isChild and self.escort.state == "calming" then -- 2957
		a.crouch = false -- 2961
		a.h = SOLDIER_H -- 2962
		a.vx = 0 -- 2963
		self.coyoteT = 0 -- 2964
		self.jumpBufT = 0 -- 2965
		self.playerJumped = false -- 2966
		self.jumpCutActive = false -- 2967
		self:fallY(a, dt) -- 2968
		return -- 2969
	end -- 2969
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2971
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2972
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2973
	local nearCover = not isChild and self:nearCover(a) -- 2974
	a.covered = nearCover and input.cover.held -- 2975
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2977
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" or self.room.key == "xiaoman_journey" and (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 -- 2978
	if a.onGround then -- 2978
		self.coyoteT = 0.09 -- 2983
		self.playerJumped = false -- 2984
		self.jumpCutActive = false -- 2985
	else -- 2985
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2987
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2987
			self.jumpCutActive = true -- 2989
		end -- 2989
	end -- 2989
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2989
		self.jumpBufT = 0 -- 2993
	elseif input.jump.pressed then -- 2993
		self.jumpBufT = 0.1 -- 2995
		self.bufferedJumpReleased = input.jump.released -- 2996
	else -- 2996
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2998
		if self.jumpBufT > 0 and input.jump.released then -- 2998
			self.bufferedJumpReleased = true -- 2999
		end -- 2999
	end -- 2999
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2999
		a.rollT = 0 -- 3004
	end -- 3004
	if a.rollT > 0 then -- 3004
		if a.rollT <= 0.075 then -- 3004
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 3004
				a.rollT = 0 -- 3008
				self.jumpBufT = 0 -- 3009
				self:shoot(a) -- 3010
				return -- 3011
			end -- 3011
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 3011
				a.rollT = 0 -- 3014
				a.vy = SOLDIER_JUMP -- 3015
				a.onGround = false -- 3016
				self.coyoteT = 0 -- 3017
				self.jumpBufT = 0 -- 3018
				self.playerJumped = true -- 3019
				self.jumpCutActive = self.bufferedJumpReleased -- 3020
				self:flashSet("翻上去", 0.3) -- 3021
				return -- 3022
			end -- 3022
		end -- 3022
		local rollStep = math.min(dt, a.rollT) -- 3025
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 3026
		local curveMul = 1.28 - 0.56 * progress -- 3027
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 3028
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 3029
		a.vx = a.facing * rollSpd * curveMul -- 3030
		self:slideX(a, a.vx * rollStep) -- 3031
		self:clampGateIdleBarrier(a) -- 3032
		self:fallY(a, dt, true) -- 3033
		if a.rollT <= 0 then -- 3033
			self:flashSet("翻滚结束", 0.5) -- 3035
		end -- 3035
		return -- 3037
	end -- 3037
	if not isChild and self.jumpBufT > 0 then -- 3037
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 3041
		local vault = self:nearLowLedge(a, facing) -- 3042
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 3043
		if canVault then -- 3043
			a.facing = facing -- 3045
			self.jumpBufT = 0 -- 3046
			a.vy = SOLDIER_JUMP -- 3047
			a.onGround = false -- 3048
			self.coyoteT = 0 -- 3049
			self.playerJumped = true -- 3050
			self.jumpCutActive = self.bufferedJumpReleased -- 3051
			self:flashSet("翻上去", 0.3) -- 3052
			return -- 3053
		end -- 3053
		if a.onGround then -- 3053
			a.facing = facing -- 3056
			self.jumpBufT = 0 -- 3057
			a.rollT = ROLL_TIME -- 3058
			self:flashSet("翻滚", 0.3) -- 3059
			return -- 3060
		end -- 3060
	end -- 3060
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 3064
	if isChild then -- 3064
		if input.cover.held then -- 3064
			speed = CHILD_SLOW -- 3067
		end -- 3067
		if a.crouch then -- 3067
			speed = CHILD_SLOW -- 3070
		elseif (self.room.key == "forest" or self.room.key == "xiaoman_journey") and self.forestPath == "ditch" then -- 3070
			local fOx = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.forestOffset or self.ox -- 3072
			if a.x >= fOx + 700 and a.x <= fOx + 1140 then -- 3072
				speed = CHILD_SPEED * 1.22 -- 3075
			end -- 3075
		end -- 3075
	else -- 3075
		if self:isEscortRoom() then -- 3075
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 3080
		end -- 3080
		if a.covered then -- 3080
			speed = speed * 0.45 -- 3083
		end -- 3083
	end -- 3083
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 3088
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 3089
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 3091
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 3092
	if dir ~= 0 then -- 3092
		a.facing = dir > 0 and 1 or -1 -- 3094
	end -- 3094
	local targetVx = dir * speed * diagonal -- 3097
	if handsBusy then -- 3097
		a.vx = 0 -- 3099
	elseif dir ~= 0 then -- 3099
		local reversing = a.vx * targetVx < -1 -- 3101
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 3102
		local maxStep = speed / rampTime * dt -- 3103
		local diffVx = targetVx - a.vx -- 3104
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 3105
	else -- 3105
		local stopTime = a.onGround and 0.04 or 0.08 -- 3107
		local maxDecel = speed / stopTime * dt -- 3108
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 3109
	end -- 3109
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 3113
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 3113
		a.vy = CHILD_JUMP -- 3115
		a.onGround = false -- 3116
		self.coyoteT = 0 -- 3117
		self.jumpBufT = 0 -- 3118
		self.playerJumped = true -- 3119
		self.jumpCutActive = self.bufferedJumpReleased -- 3120
		self:flashSet("跳", 0.25) -- 3121
	end -- 3121
	local previousDepth = a.depth -- 3125
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 3126
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 3127
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3128
	self:slideX(a, a.vx * dt) -- 3129
	self:clampGateIdleBarrier(a) -- 3130
	self:fallY(a, dt, true) -- 3131
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 3131
		self:shoot(a) -- 3135
	end -- 3135
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 3138
	local ____temp_122 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 3139
	if ____temp_122 then -- 3139
		local ____opt_120 = self.room.campaign -- 3139
		____temp_122 = (____opt_120 and ____opt_120.reloadPuzzle) == true -- 3139
	end -- 3139
	if ____temp_122 and wantManualReload then -- 3139
		input.uiRightPressed = false -- 3141
		self:beginReload() -- 3142
	end -- 3142
end -- 2939
function Play.prototype.clampGateIdleBarrier(self, a) -- 3147
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 3147
		local houseLimit = self.ox + 615 -- 3149
		if a.x > houseLimit then -- 3149
			a.x = houseLimit -- 3151
			a.vx = math.min(0, a.vx) -- 3152
		end -- 3152
		return -- 3154
	end -- 3154
	local ____opt_123 = self.room.story -- 3154
	local g = ____opt_123 and ____opt_123.gate -- 3156
	if g == nil or self.phase ~= "gate-idle" then -- 3156
		return -- 3158
	end -- 3158
	local limitX = g.doorX - 40 -- 3160
	if a.x > limitX then -- 3160
		a.x = limitX -- 3162
		a.vx = math.min(0, a.vx) -- 3163
		if self.gateBarrierFlashCd <= 0 then -- 3163
			self.gateBarrierFlashCd = 150 -- 3165
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3166
		end -- 3166
	end -- 3166
end -- 3147
function Play.prototype.npcNavWorld(self, includeCart, atX) -- 3172
	if includeCart == nil then -- 3172
		includeCart = true -- 3172
	end -- 3172
	local c = self.room.cart -- 3173
	local extraBoxes -- 3174
	if includeCart and c.bodyW > 0 then -- 3174
		local cd = c.depth or 0 -- 3176
		extraBoxes = {{ -- 3177
			x0 = self.cartAxle - c.bodyW * 0.5, -- 3178
			x1 = self.cartAxle + c.bodyW * 0.5, -- 3179
			y0 = c.baseY, -- 3180
			y1 = c.baseY + c.wheelR + c.bodyH, -- 3181
			depth = {min = cd - 12, max = cd + 12} -- 3182
		}} -- 3182
	end -- 3182
	local ____self_room_minX_126 = self.room.minX -- 3186
	local ____self_room_maxX_127 = self.room.maxX -- 3187
	local ____temp_125 -- 3188
	if atX ~= nil then -- 3188
		____temp_125 = depthBoundsForRoomAt(self.room, atX) -- 3188
	else -- 3188
		____temp_125 = self.room.depth -- 3188
	end -- 3188
	return { -- 3185
		minX = ____self_room_minX_126, -- 3186
		maxX = ____self_room_maxX_127, -- 3187
		depth = ____temp_125, -- 3188
		boxes = self.boxes, -- 3189
		extraBoxes = extraBoxes -- 3190
	} -- 3190
end -- 3172
function Play.prototype.updatePartnerFollowFacing(self, dt) -- 3195
	local p = self.player -- 3196
	local pf = p.facing >= 0 and 1 or -1 -- 3197
	if math.abs(p.vx) > 20 then -- 3197
		self.partnerFollowFacing = pf -- 3199
		self.partnerFacingHold = 0 -- 3200
	elseif pf ~= self.partnerFollowFacing then -- 3200
		self.partnerFacingHold = self.partnerFacingHold + dt -- 3202
		if self.partnerFacingHold >= 0.25 then -- 3202
			self.partnerFollowFacing = pf -- 3204
			self.partnerFacingHold = 0 -- 3205
		end -- 3205
	else -- 3205
		self.partnerFacingHold = 0 -- 3208
	end -- 3208
	return self.partnerFollowFacing -- 3210
end -- 3195
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3214
	if probeDepth == nil then -- 3214
		probeDepth = a.depth -- 3214
	end -- 3214
	if dir == 0 or self.room.depth == nil then -- 3214
		return nil -- 3216
	end -- 3216
	local half = a.w / 2 -- 3218
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3219
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3220
	do -- 3220
		local i = 0 -- 3221
		while i < #self.boxes do -- 3221
			do -- 3221
				local b = self.boxes[i + 1] -- 3222
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3222
					goto __continue480 -- 3224
				end -- 3224
				if b.y1 - a.y <= 44 then -- 3224
					goto __continue480 -- 3227
				end -- 3227
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3227
					goto __continue480 -- 3230
				end -- 3230
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3230
					goto __continue480 -- 3233
				end -- 3233
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3233
					goto __continue480 -- 3236
				end -- 3236
				return b -- 3238
			end -- 3238
			::__continue480:: -- 3238
			i = i + 1 -- 3221
		end -- 3221
	end -- 3221
	return nil -- 3240
end -- 3214
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3244
	local road = self.room.depth -- 3245
	if road == nil or blocker.depth == nil then -- 3245
		return nil -- 3247
	end -- 3247
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3249
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3250
	local canFront = frontLane >= road.min -- 3251
	local canBack = backLane <= road.max -- 3252
	if not canFront and not canBack then -- 3252
		return nil -- 3254
	end -- 3254
	if canFront and canBack then -- 3254
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3257
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3258
		return frontCost <= backCost and frontLane or backLane -- 3259
	end -- 3259
	return canFront and frontLane or backLane -- 3261
end -- 3244
function Play.prototype.stepPartner(self, p, dt) -- 3265
	local a = self.partner -- 3266
	if not a.alive then -- 3266
		return -- 3268
	end -- 3268
	a.crouch = false -- 3270
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3271
	a.vx = 0 -- 3272
	a.depthSpeed = 0 -- 3273
	self:fallY(a, dt) -- 3274
end -- 3265
function Play.prototype.stepEscort(self, dt, input) -- 3281
	local a = self.partner -- 3282
	a.depthSpeed = 0 -- 3283
	if not a.alive then -- 3283
		return -- 3285
	end -- 3285
	if self.room.key == "gatepath" then -- 3285
		if self.carryOn then -- 3285
			return -- 3290
		end -- 3290
		local p = self.player -- 3293
		a.depth = p.depth -- 3294
		a.facing = p.facing -- 3295
		a.crouch = false -- 3296
		a.h = CHILD_H -- 3297
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3298
		a.y = p.y -- 3299
		a.vy = 0 -- 3300
		a.vx = p.vx -- 3301
		a.onGround = p.onGround -- 3302
		return -- 3303
	end -- 3303
	if not self:escortOn() then -- 3303
		a.vx = 0 -- 3306
		self:fallY(a, dt) -- 3307
		return -- 3308
	end -- 3308
	local p = self.player -- 3310
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3311
	local hadKnock1 = self.escort.knock1 -- 3312
	local hadKnock2 = self.escort.knock2 -- 3313
	self.calmConsumed = self.escort:update( -- 3314
		input, -- 3314
		p.x, -- 3314
		p.facing, -- 3314
		a.x, -- 3314
		dist -- 3314
	) -- 3314
	if not hadKnock1 and self.escort.knock1 then -- 3314
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3317
	end -- 3317
	if not hadKnock2 and self.escort.knock2 then -- 3317
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3320
	end -- 3320
	a.crouch = self.escort.crouchPose -- 3322
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3323
	if self.escort.stopped then -- 3323
		a.vx = 0 -- 3325
		a.depthSpeed = 0 -- 3326
		resetNavState(self.partnerNav) -- 3327
		self:fallY(a, dt) -- 3328
		return -- 3329
	end -- 3329
	local world = self:npcNavWorld(false) -- 3331
	local followFace = self:updatePartnerFollowFacing(dt) -- 3332
	local desiredX = self.escort.targetX -- 3333
	local desiredDepth = self.escort.state == "follow" and p.depth or 0 -- 3334
	if self.escort.state == "follow" then -- 3334
		local rawX = p.x - followFace * 30 -- 3336
		local safe = projectSafeTarget( -- 3337
			world, -- 3337
			rawX, -- 3337
			p.depth, -- 3337
			p.x, -- 3337
			p.depth, -- 3337
			a.y, -- 3337
			a.w, -- 3337
			a.h, -- 3337
			ACTOR_DEPTH_HALF -- 3337
		) -- 3337
		desiredX = safe.x -- 3338
		desiredDepth = safe.depth -- 3339
	end -- 3339
	local res = stepNpcNav25D(world, { -- 3341
		x = a.x, -- 3342
		y = a.y, -- 3343
		depth = a.depth, -- 3344
		w = a.w, -- 3345
		h = a.h, -- 3346
		halfD = ACTOR_DEPTH_HALF, -- 3347
		targetX = desiredX, -- 3348
		targetDepth = desiredDepth, -- 3349
		moveSpeed = CHILD_SPEED, -- 3350
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3351
		dt = dt, -- 3352
		arriveX = 6, -- 3353
		arriveDepth = 0.25, -- 3354
		jumpableMaxH = 44, -- 3355
		allowJumpBlocked = true, -- 3356
		probeDist = 28, -- 3357
		stuckThreshold = 18 -- 3358
	}, self.partnerNav) -- 3358
	a.x = res.x -- 3360
	a.depth = res.depth -- 3361
	a.vx = res.vx -- 3362
	a.depthSpeed = res.depthSpeed -- 3363
	if res.movedDirX ~= 0 then -- 3363
		a.facing = res.movedDirX -- 3365
	end -- 3365
	local canJumpDepthLow = res.blockedDepth and res.blockerDepth ~= nil and res.blockerDepth.y1 - a.y <= 44 and self.partnerNav.bypassDepth == nil -- 3368
	if a.onGround and not a.crouch and (res.canJumpBlocker or canJumpDepthLow) then -- 3368
		a.vy = CHILD_JUMP -- 3373
		a.onGround = false -- 3374
	end -- 3374
	self:fallY(a, dt) -- 3376
end -- 3281
function Play.prototype.escortOn(self) -- 3380
	if self.room.key == "tutorial" then -- 3380
		return not self.childMode -- 3382
	end -- 3382
	if self.room.key == "checkpoint" then -- 3382
		return true -- 3385
	end -- 3385
	if self.room.key == "gatepath" then -- 3385
		return true -- 3388
	end -- 3388
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3388
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3391
	end -- 3391
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3391
		return true -- 3395
	end -- 3395
	return self.room.key == "street" -- 3397
end -- 3380
function Play.prototype.storyLocked(self) -- 3401
	if self.caughtT > 0 then -- 3401
		return true -- 3403
	end -- 3403
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3403
		return true -- 3407
	end -- 3407
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3407
		return true -- 3410
	end -- 3410
	if (self.room.key == "tower" or self.room.key == "xiaoman_journey") and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3410
		return true -- 3414
	end -- 3414
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3414
		return true -- 3417
	end -- 3417
	if self.craftBench.active then -- 3417
		return true -- 3421
	end -- 3421
	return false -- 3423
end -- 3401
function Play.prototype.swapToChild(self, x) -- 3427
	local tmp = self.player -- 3428
	self.player = self.partner -- 3429
	self.partner = tmp -- 3430
	self.childMode = true -- 3431
	self.player.alive = true -- 3432
	self.player.x = self.ox + x -- 3433
	self.player.y = 0 -- 3434
	self.player.depth = 0 -- 3435
	self.player.depthSpeed = 0 -- 3436
	self.player.vy = 0 -- 3437
	self.player.vx = 0 -- 3438
	self.player.onGround = true -- 3439
	self.player.crouch = false -- 3440
	self.player.h = CHILD_H -- 3441
	self.player.facing = 1 -- 3442
	self.player.rollT = 0 -- 3443
	self.coyoteT = 0 -- 3444
	self.jumpBufT = 0 -- 3445
	self.playerJumped = false -- 3446
	self.jumpCutActive = false -- 3447
	self.partner.alive = true -- 3448
	self.cam.x = self.player.x -- 3449
end -- 3427
function Play.prototype.swapToSoldier(self, x, childX) -- 3453
	local tmp = self.player -- 3454
	self.player = self.partner -- 3455
	self.partner = tmp -- 3456
	self.childMode = false -- 3457
	self.player.alive = true -- 3458
	self.player.x = self.ox + x -- 3459
	self.player.y = 0 -- 3460
	self.player.depth = 0 -- 3461
	self.player.depthSpeed = 0 -- 3462
	self.player.vy = 0 -- 3463
	self.player.vx = 0 -- 3464
	self.player.onGround = true -- 3465
	self.player.crouch = false -- 3466
	self.player.h = SOLDIER_H -- 3467
	self.player.facing = 1 -- 3468
	self.player.rollT = 0 -- 3469
	self.coyoteT = 0 -- 3470
	self.jumpBufT = 0 -- 3471
	self.playerJumped = false -- 3472
	self.jumpCutActive = false -- 3473
	self.partner.alive = true -- 3474
	self.partner.x = self.ox + childX -- 3475
	self.partner.y = 0 -- 3476
	self.partner.depth = 0 -- 3477
	self.partner.depthSpeed = 0 -- 3478
	self.partner.vx = 0 -- 3479
	self.partner.vy = 0 -- 3480
	self.partner.onGround = true -- 3481
	self.partner.crouch = true -- 3482
	self.partner.h = CHILD_CROUCH_H -- 3483
	self.cam.x = self.player.x -- 3484
end -- 3453
function Play.prototype.stepStory(self, dt, input) -- 3488
	if self.room.key == "city_night" then -- 3488
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3488
			self:stepGate(dt, input) -- 3491
		else -- 3491
			self:stepPrologue(dt, input) -- 3493
		end -- 3493
		return -- 3495
	end -- 3495
	if self.room.key == "prologue" then -- 3495
		self:stepPrologue(dt, input) -- 3498
	elseif self.room.key == "street" then -- 3498
		self:stepStreet(dt, input) -- 3500
	elseif self.room.key == "gate" then -- 3500
		self:stepGate(dt, input) -- 3502
	elseif self.room.key == "gatepath" then -- 3502
		self:stepGatePath() -- 3504
	elseif self.room.key == "tower" then -- 3504
		self:stepTower(dt, input) -- 3506
	elseif self.room.key == "xiaoman_journey" then -- 3506
		if self.phase == "journey" and self.player.x >= XIAOMAN_WORLD.towerApproachX then -- 3506
			self.phase = "tower-wait" -- 3510
			self.phaseTick = 0 -- 3511
		elseif self.phase == "tower-wait" and not self.towerDoorOpen and self.player.x < XIAOMAN_WORLD.towerApproachX - 80 then -- 3511
			self.phase = "journey" -- 3513
			self.phaseTick = 0 -- 3514
		end -- 3514
		if (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 3514
			self:stepTower(dt, input) -- 3517
		end -- 3517
	elseif self.room.key == "museum" then -- 3517
		self:stepMuseum(dt, input) -- 3520
	end -- 3520
end -- 3488
function Play.prototype.canPersistProgress(self) -- 3526
	return not self.isCampaign and self.run.source == "official" -- 3527
end -- 3526
function Play.prototype.wellWindow(self) -- 3531
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3532
end -- 3531
function Play.prototype.nearWell(self) -- 3537
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3538
end -- 3537
function Play.prototype.pickWell(self) -- 3546
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3546
		return false -- 3548
	end -- 3548
	self.phase = "prologue-well" -- 3550
	self.phaseTick = 0 -- 3551
	self.wellOpen = false -- 3552
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3553
	self:log("旧井拾取") -- 3554
	return true -- 3555
end -- 3546
function Play.prototype.stepPrologue(self, dt, input) -- 3558
	local child = self.partner -- 3559
	if self.museumReturn then -- 3559
		self.museumReturn = false -- 3562
		self.phase = "prologue-wait" -- 3563
		self.phaseTick = 0 -- 3564
		self.player.x = self.ox + 260 -- 3565
		self.player.y = 0 -- 3566
		self.player.depth = 0 -- 3567
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3568
	end -- 3568
	if self.phase == "prologue-wake" then -- 3568
		self.introTick = self.introTick + 1 -- 3572
		if self.introTick == 60 then -- 3572
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3574
		end -- 3574
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3574
			self.phase = "prologue-shadow" -- 3577
			self.introTick = 0 -- 3578
			self:flashSet("门缝里两道影子", 1.2) -- 3579
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3580
		end -- 3580
		return -- 3582
	end -- 3582
	if self.phase == "prologue-shadow" then -- 3582
		self.introTick = self.introTick + 1 -- 3585
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3585
			self.phase = "prologue-escape" -- 3588
			self.introTick = 0 -- 3589
			self.escapeRemaining = self.escapeDuration -- 3590
			self.escapeRetryCount = 0 -- 3591
			self:swapToChild(100) -- 3592
			self:flashSet( -- 3593
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3593
				1.6 -- 3593
			) -- 3593
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3594
		end -- 3594
		return -- 3598
	end -- 3598
	if self.phase == "prologue-escape" then -- 3598
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3601
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3601
			self.phase = "prologue-hide" -- 3604
			self.introTick = 0 -- 3605
			self.player.vx = 0 -- 3606
			self.player.crouch = true -- 3607
			self.player.h = CHILD_CROUCH_H -- 3608
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3609
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3610
			return -- 3614
		end -- 3614
		if self.escapeRemaining <= 0 then -- 3614
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3618
			self.player.x = self.ox + 100 -- 3619
			self.player.y = 0 -- 3620
			self.player.depth = 0 -- 3621
			self.player.vx = 0 -- 3622
			self.player.vy = 0 -- 3623
			self.escapeRemaining = self.escapeDuration -- 3624
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3625
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3626
			return -- 3627
		end -- 3627
		return -- 3629
	end -- 3629
	if self.phase == "prologue-hide" then -- 3629
		self.introTick = self.introTick + 1 -- 3632
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3632
			self.phase = "prologue-wait" -- 3635
			self.phaseTick = 0 -- 3636
			self.introTick = 0 -- 3637
			self:swapToSoldier(260, 300) -- 3638
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3639
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3640
		end -- 3640
		return -- 3642
	end -- 3642
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3645
	if self.phase == "prologue-wait" then -- 3645
		child.crouch = true -- 3647
		child.h = CHILD_CROUCH_H -- 3648
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3648
			self:pickWell() -- 3650
			return -- 3651
		end -- 3651
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3651
			self.archive.museumPhase = "well_reflect" -- 3656
			self.archiveDirty = true -- 3657
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3658
			return -- 3659
		end -- 3659
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3661
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3663
		if near and input.interact.pressed then -- 3663
			self.phase = "prologue-give" -- 3665
			self.phaseTick = 0 -- 3666
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3667
		end -- 3667
		return -- 3669
	end -- 3669
	if self.phase == "prologue-well" then -- 3669
		self.phaseTick = self.phaseTick + 1 -- 3673
		if self.phaseTick == 12 then -- 3673
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3675
		elseif self.phaseTick >= 30 then -- 3675
			self.phase = "prologue-wait" -- 3677
			self.phaseTick = 0 -- 3678
			self.wellTaken = true -- 3679
			self.wellOpen = false -- 3680
			self.run.archive.artifactOwned = true -- 3681
			self.archiveDirty = true -- 3682
			self:emit("artifactFound", { -- 3683
				x = self.ox + self.wellX, -- 3684
				y = 0, -- 3684
				room = "prologue", -- 3684
				once = true, -- 3684
				source = self.run.source -- 3685
			}) -- 3685
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3687
			self:log("井底取到时间穿梭器") -- 3688
		end -- 3688
		return -- 3690
	end -- 3690
	if self.phase == "prologue-give" then -- 3690
		self.phaseTick = self.phaseTick + 1 -- 3693
		if self.phaseTick == 36 then -- 3693
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3695
		elseif self.phaseTick == 108 then -- 3695
			self:flashSet("托孤字条折进红布袋", 1) -- 3697
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3697
			self.phase = "prologue-follow" -- 3699
			self.phaseTick = 0 -- 3700
			child.crouch = false -- 3701
			child.h = CHILD_H -- 3702
			self:flashSet("她跟上了", 1.2) -- 3703
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3704
		end -- 3704
		return -- 3706
	end -- 3706
	if self.room.key == "city_night" then -- 3706
		if self.player.x >= self.ox + 660 then -- 3706
			self.phase = "city-explore" -- 3711
			self.phaseTick = 0 -- 3712
			self.run.joined = true -- 3713
			self.hp = self.maxHp -- 3714
			self.checkpoint = 660 -- 3715
			self.sessionDirty = true -- 3716
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3717
		end -- 3717
		return -- 3719
	end -- 3719
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3719
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3722
		self:requestRoom(next, "序章跟到门口") -- 3723
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3724
	end -- 3724
end -- 3558
function Play.prototype.stepCityNight(self, dt, input) -- 3729
	local p = self.player -- 3730
	if self.reloadT > 0 then -- 3730
		self.reloadT = self.reloadT - 1 -- 3732
	end -- 3732
	if self.bracedShield ~= nil then -- 3732
		self.bracedShield.x = p.x + p.facing * 26 -- 3735
		self.bracedShield.y = p.y -- 3736
		local shBox = __TS__ArrayFind( -- 3737
			self.boxes, -- 3737
			function(____, b) return b.id == "braced_shield" end -- 3737
		) -- 3737
		if shBox ~= nil then -- 3737
			shBox.x0 = self.bracedShield.x - 15 -- 3739
			shBox.x1 = self.bracedShield.x + 15 -- 3740
			shBox.y0 = self.bracedShield.y -- 3741
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3742
		end -- 3742
	end -- 3742
	local i = 0 -- 3746
	do -- 3746
		i = 0 -- 3747
		while i < #self.pickups do -- 3747
			do -- 3747
				local pk = self.pickups[i + 1] -- 3748
				if self.run.taken[pk.id] == true then -- 3748
					goto __continue569 -- 3750
				end -- 3750
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3752
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3753
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3753
					goto __continue569 -- 3755
				end -- 3755
				if self:addItem(pk.kind) then -- 3755
					self.run.taken[pk.id] = true -- 3758
					self:flashSet("拾取 " .. pk.label, 1) -- 3759
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3760
				end -- 3760
			end -- 3760
			::__continue569:: -- 3760
			i = i + 1 -- 3747
		end -- 3747
	end -- 3747
	self.calmConsumed = false -- 3764
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3764
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3767
		local hadK1 = self.escort.knock1 -- 3768
		local hadK2 = self.escort.knock2 -- 3769
		self.calmConsumed = self.escort:update( -- 3770
			input, -- 3770
			p.x, -- 3770
			p.facing, -- 3770
			self.partner.x, -- 3770
			dist -- 3770
		) -- 3770
		if not hadK1 and self.escort.knock1 then -- 3770
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3772
		end -- 3772
		if not hadK2 and self.escort.knock2 then -- 3772
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3775
		end -- 3775
		self.partner.crouch = self.escort.crouchPose -- 3777
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3778
	end -- 3778
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3781
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3781
		local b = self:nearbyCampaignMechanism() -- 3783
		if b ~= nil then -- 3783
			self:useInteract(b) -- 3785
		else -- 3785
			self:useTacticalItem() -- 3787
		end -- 3787
	end -- 3787
	self:stepCampaignCart(dt, input) -- 3790
	local prevZone = self.cityZone -- 3793
	if p.x >= 5340 then -- 3793
		self.cityZone = 3 -- 3795
	elseif p.x >= 2740 then -- 3795
		self.cityZone = 2 -- 3797
	elseif p.x >= 940 then -- 3797
		self.cityZone = 1 -- 3799
	else -- 3799
		self.cityZone = 0 -- 3801
	end -- 3801
	if self.cityZone ~= prevZone then -- 3801
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3801
			self.checkpoint = 980 -- 3805
			self.sessionDirty = true -- 3806
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3806
			self.checkpoint = 2780 -- 3808
			self.sessionDirty = true -- 3809
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3809
			self.checkpoint = 5520 -- 3811
			self.sessionDirty = true -- 3812
		end -- 3812
	end -- 3812
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3812
		self.checkpoint = 3940 -- 3816
		self.sessionDirty = true -- 3817
	end -- 3817
	if p.x >= 5540 then -- 3817
		self.phase = "gate-idle" -- 3822
		self.phaseTick = 0 -- 3823
		self.gateTick = 0 -- 3824
		self.gateSpawned = 0 -- 3825
		self.enemies = {} -- 3826
		self.hp = self.maxHp -- 3827
		self.checkpoint = 5540 -- 3828
		self.sessionDirty = true -- 3829
		self.escort.fear = 0 -- 3830
		self.escort.state = "follow" -- 3831
		self.partner.crouch = false -- 3832
		self.partner.h = CHILD_H -- 3833
		if self.partner.x < 5460 then -- 3833
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3835
		end -- 3835
		resetNavState(self.partnerNav) -- 3837
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3838
	end -- 3838
end -- 3729
function Play.prototype.stepStreet(self, dt, input) -- 3843
	local p = self.player -- 3844
	local c = self.partner -- 3845
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3845
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3847
		self:requestRoom(next, "两人都到街尾") -- 3848
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3849
	end -- 3849
end -- 3843
function Play.prototype.spawnGateWave(self) -- 3853
	local ____self_128, ____gateSpawned_129 = self, "gateSpawned" -- 3853
	local ____self_gateSpawned_130 = ____self_128[____gateSpawned_129] -- 3853
	____self_128[____gateSpawned_129] = ____self_gateSpawned_130 + 1 -- 3854
	local idx = ____self_gateSpawned_130 -- 3854
	local ____opt_131 = self.room.story -- 3854
	local g = ____opt_131 and ____opt_131.gate -- 3855
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3856
	local enemy = { -- 3857
		x = baseSpawnX + idx * 62, -- 3858
		y = 0, -- 3858
		w = 26, -- 3858
		h = 84, -- 3858
		alive = true, -- 3859
		hitT = 0, -- 3859
		warnT = 0, -- 3859
		fireCd = 90 + idx * 45 -- 3859
	} -- 3859
	local ____self_enemies_133 = self.enemies -- 3859
	____self_enemies_133[#____self_enemies_133 + 1] = enemy -- 3861
	return enemy -- 3862
end -- 3853
function Play.prototype.restoreGateSession(self, s) -- 3866
	local ____opt_134 = self.room.story -- 3866
	local g = ____opt_134 and ____opt_134.gate -- 3867
	if g == nil then -- 3867
		return -- 3868
	end -- 3868
	self.gateFailCount = s.gateFailCount or 0 -- 3869
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3869
		return -- 3870
	end -- 3870
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3871
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3872
	self.gateRestartArmed = not self.gateNeedConfirm -- 3873
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3873
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3873
			local px = math.max( -- 3876
				self.room.minX + self.partner.w / 2, -- 3876
				math.min(g.waitX, s.partnerX) -- 3876
			) -- 3876
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3877
		end -- 3877
		return -- 3879
	end -- 3879
	self.partner.x = g.waitX -- 3881
	if s.phase ~= "gate-hold" then -- 3881
		return -- 3882
	end -- 3882
	self.phase = "gate-hold" -- 3883
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3884
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3884
		local ____opt_136 = s.gateEnemies -- 3884
		local saved = ____opt_136 and ____opt_136[self.gateSpawned + 1] -- 3886
		local enemy = self:spawnGateWave() -- 3887
		if saved ~= nil then -- 3887
			enemy.x = math.max( -- 3890
				self.room.minX, -- 3890
				math.min(self.room.maxX, saved.x) -- 3890
			) -- 3890
			enemy.alive = saved.alive -- 3891
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3892
			enemy.fireCd = saved.fireCd -- 3893
		end -- 3893
	end -- 3893
end -- 3866
function Play.prototype.stepGate(self, dt, input) -- 3899
	local ____temp_138 -- 3900
	if self.room.story == nil then -- 3900
		____temp_138 = nil -- 3900
	else -- 3900
		____temp_138 = self.room.story.gate -- 3900
	end -- 3900
	local g = ____temp_138 -- 3900
	if g == nil then -- 3900
		return -- 3902
	end -- 3902
	local p = self.player -- 3904
	if self.gateBarrierFlashCd > 0 then -- 3904
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3906
	end -- 3906
	if self.phase == "gate-idle" then -- 3906
		local a = self.partner -- 3912
		local gap = g.waitX - a.x -- 3913
		if math.abs(gap) > 3 then -- 3913
			local world = self:npcNavWorld(false) -- 3915
			local res = stepNpcNav25D(world, { -- 3916
				x = a.x, -- 3917
				y = a.y, -- 3918
				depth = a.depth, -- 3919
				w = a.w, -- 3920
				h = CHILD_H, -- 3921
				halfD = ACTOR_DEPTH_HALF, -- 3922
				targetX = g.waitX, -- 3923
				targetDepth = 0, -- 3924
				moveSpeed = CHILD_SPEED, -- 3925
				depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3926
				dt = dt, -- 3927
				arriveX = 3, -- 3928
				arriveDepth = 0.5, -- 3929
				jumpableMaxH = 44, -- 3930
				allowJumpBlocked = true, -- 3931
				probeDist = 28, -- 3932
				stuckThreshold = 18 -- 3933
			}, self.partnerNav) -- 3933
			a.x = res.x -- 3935
			a.depth = res.depth -- 3936
			a.vx = res.vx -- 3937
			a.depthSpeed = res.depthSpeed -- 3938
			a.facing = res.movedDirX ~= 0 and res.movedDirX or (gap > 0 and 1 or -1) -- 3939
			if res.canJumpBlocker and a.onGround then -- 3939
				a.vy = CHILD_JUMP -- 3941
				a.onGround = false -- 3942
			end -- 3942
			self:fallY(a, dt) -- 3944
		else -- 3944
			a.vx = 0 -- 3946
			a.x = g.waitX -- 3947
			resetNavState(self.partnerNav) -- 3948
			local previousDepth = a.depth -- 3950
			local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3951
			self:slideDepth( -- 3952
				a, -- 3952
				math.max( -- 3952
					-travel, -- 3952
					math.min(travel, 0 - previousDepth) -- 3952
				) -- 3952
			) -- 3952
			a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3953
			self:fallY(a, dt) -- 3954
		end -- 3954
		local nearWinch = self:isNearGateWinchZone(p) -- 3957
		local atWinch = self:isAtGateWinch(p) -- 3958
		local atWait = self:isGatePartnerReady() -- 3959
		local function snapWinchIfNeeded() -- 3960
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3960
				local winchLeft = g.winchX - 78 -- 3962
				local winchRight = g.winchX - 18 -- 3963
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3964
				self:placeActorSafely(p, snapX, 0, 0) -- 3965
			end -- 3965
		end -- 3960
		if self.gateNeedConfirm then -- 3960
			if not input.interact.held then -- 3960
				self.gateRestartArmed = true -- 3972
			end -- 3972
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3972
				snapWinchIfNeeded() -- 3975
				self.gateNeedConfirm = false -- 3976
				self.gateRestartArmed = true -- 3977
				self.phase = "gate-hold" -- 3978
				self.gateTick = 0 -- 3979
				self.gateSpawned = 0 -- 3980
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3981
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3982
			end -- 3982
			return -- 3984
		end -- 3984
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3984
			snapWinchIfNeeded() -- 3987
			self.phase = "gate-hold" -- 3988
			self.gateTick = 0 -- 3989
			self.gateSpawned = 0 -- 3990
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3991
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3992
		end -- 3992
		return -- 3994
	end -- 3994
	if self.phase == "gate-hold" then -- 3994
		self.gateTick = self.gateTick + 1 -- 3997
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3997
			local idx = self.gateSpawned -- 4000
			self:spawnGateWave() -- 4001
			self:flashSet( -- 4002
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 4002
				0.9 -- 4002
			) -- 4002
		end -- 4002
		if self.gateTick == 900 then -- 4002
			self:flashSet("棚布落下", 1) -- 4005
		elseif self.gateTick == 2100 then -- 4005
			self:flashSet("门底透进冷光了", 1) -- 4007
		end -- 4007
		if self.gateTick >= g.holdTicks then -- 4007
			self:captureGateBlood() -- 4012
			self.phase = "gate-send" -- 4013
			self.phaseTick = 0 -- 4014
			self.enemies = {} -- 4016
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 4017
		end -- 4017
		return -- 4019
	end -- 4019
	if self.phase == "gate-send" then -- 4019
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 4022
		if near and input.interact.pressed then -- 4022
			self:commitRoute() -- 4026
			self:swapToChild(g.doorX + 30) -- 4027
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 4028
			self.phaseTick = 0 -- 4029
			self.countTick = 0 -- 4030
			self.gateCountDoneEmitted = false -- 4031
			self.countArmed = false -- 4033
			self.countPrevMove = input.moveX -- 4034
			self:flashSet("门开了 · 送她出去", 1.8) -- 4035
		end -- 4035
		return -- 4037
	end -- 4037
	if self.phase == "gate-farewell" then -- 4037
		self.phaseTick = self.phaseTick + 1 -- 4040
		self.countPrevMove = input.moveX -- 4041
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 4041
			self.phase = "gate-count" -- 4043
			self.phaseTick = 0 -- 4044
			self.countTick = 0 -- 4045
			self.gateCountDoneEmitted = false -- 4046
			self.countArmed = false -- 4047
		end -- 4047
		return -- 4049
	end -- 4049
	if self.phase == "gate-count" then -- 4049
		self.countTick = self.countTick + 1 -- 4052
		if self.countTick == 360 then -- 4052
			self:flashSet("门关上", 0.9) -- 4054
		end -- 4054
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 4054
			self.gateCountDoneEmitted = true -- 4057
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 4058
			if self.storyRoute == "soldier" then -- 4058
				self.phase = "gate-wait" -- 4064
				self.phaseTick = 0 -- 4065
				self.knocks = 1 -- 4066
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 4067
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 4069
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 4070
			else -- 4070
				self:flashSet("数到二十", 2.2) -- 4072
			end -- 4072
		end -- 4072
		local prevMove = self.countPrevMove -- 4077
		self.countPrevMove = input.moveX -- 4078
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 4078
			if prevMove <= 0 and input.moveX > 0 then -- 4078
				self.countArmed = true -- 4081
			end -- 4081
			if self.countArmed and input.moveX > 0 then -- 4081
				self.phase = "gate-walk" -- 4084
				self.phaseTick = 0 -- 4085
				self:flashSet("她迈出第一步", 1.4) -- 4086
				self:emit("storyExit", { -- 4087
					route = "child", -- 4087
					via = "walk", -- 4087
					countTick = self.countTick, -- 4087
					hp = self.hp, -- 4087
					maxHp = self.maxHp -- 4087
				}) -- 4087
			end -- 4087
		end -- 4087
		return -- 4090
	end -- 4090
	if self.phase == "gate-wait" then -- 4090
		self.phaseTick = self.phaseTick + 1 -- 4094
		if self.phaseTick == 12 then -- 4094
			self.knocks = 2 -- 4096
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 4097
			self:flashSet("第二下 · 她抬手了", 1.6) -- 4098
		end -- 4098
		local held = input.interact.held or self.intentGateReunionHold -- 4100
		if not held then -- 4100
			if self.handTicks > 0 then -- 4100
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4103
			end -- 4103
			self.handTicks = 0 -- 4105
			self.handArmed = true -- 4106
			return -- 4107
		end -- 4107
		if self.handArmed then -- 4107
			self.handTicks = self.handTicks + 1 -- 4110
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 4110
				self.intentGateReunionHold = false -- 4112
				self.phase = "gate-hand" -- 4113
				self.phaseTick = 0 -- 4114
				self.handDone = true -- 4115
				self.tied = true -- 4116
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4117
				if not self.lineSaid then -- 4117
					self.lineSaid = true -- 4119
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 4120
				end -- 4120
				self:flashSet("我们走吧。", 3) -- 4122
			end -- 4122
		end -- 4122
		return -- 4125
	end -- 4125
	if self.phase == "gate-hand" then -- 4125
		self.phaseTick = self.phaseTick + 1 -- 4129
		if self.phaseTick == 30 then -- 4129
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 4131
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 4131
			self:emit("storyExit", { -- 4133
				route = "soldier", -- 4133
				via = "hand", -- 4133
				handTicks = self.handTicks, -- 4133
				hp = self.hp, -- 4133
				maxHp = self.maxHp -- 4133
			}) -- 4133
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 4134
			self:requestRoom(nextMale, "牵手同行") -- 4135
		end -- 4135
		return -- 4137
	end -- 4137
	if self.phase == "gate-walk" then -- 4137
		if self.player.x >= g.exitX then -- 4137
			local nextChild = self.room.key == "city_night" and "xiaoman_journey" or "outside" -- 4142
			self:requestRoom(nextChild, "走出城门") -- 4143
			self:flashSet("出城门 · 城外", 1.4) -- 4144
		end -- 4144
	end -- 4144
end -- 3899
function Play.prototype.captureGateBlood(self) -- 4153
	self.hpAtGate = self.hp -- 4154
	self.maxHpAtGate = self.maxHp -- 4155
end -- 4153
function Play.prototype.commitRoute(self) -- 4162
	if self.storySettled then -- 4162
		return -- 4164
	end -- 4164
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 4166
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 4167
	self.hpAtGate = hp -- 4168
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 4169
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 4170
	self.storySettled = true -- 4171
	self.sessionDirty = true -- 4172
	self:emit("storyRouteLocked", { -- 4173
		route = self.storyRoute, -- 4174
		hp = self.hp, -- 4174
		maxHp = self.maxHp, -- 4174
		hpAtGate = self.hpAtGate, -- 4175
		maxHpAtGate = self.maxHpAtGate -- 4175
	}) -- 4175
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 4177
end -- 4162
function Play.prototype.syncStory(self) -- 4181
	local s = self.run.story -- 4182
	if s == nil then -- 4182
		return -- 4184
	end -- 4184
	s.hp = self.hp -- 4186
	s.maxHp = self.maxHp -- 4187
	s.route = self.storyRoute -- 4188
	s.settled = self.storySettled -- 4189
	s.hpAtGate = self.hpAtGate -- 4190
	s.maxHpAtGate = self.maxHpAtGate -- 4191
	s.handDone = self.handDone -- 4192
	s.lineSaid = self.lineSaid -- 4193
	s.tied = self.tied -- 4194
	s.carry = self.carryOn -- 4195
	s.museumReturn = self.museumReturn -- 4196
	s.escortDone = self.escortDone -- 4197
	s.craftedWeapon = self.run.story.craftedWeapon -- 4198
	s.equippedWeapon = self.equippedWeapon -- 4199
	s.ending = self.run.story.ending -- 4200
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 4200
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 4200
			s.phase = self.phase -- 4205
			s.phaseTick = self.phaseTick -- 4206
		end -- 4206
	end -- 4206
	if self:isGateLike() then -- 4206
		s.countTick = self.countTick -- 4210
		s.handTicks = self.handTicks -- 4211
	end -- 4211
	if self.room.key == "prologue" then -- 4211
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 4211
			s.phase = self.phase -- 4216
			s.phaseTick = self.phaseTick -- 4217
		end -- 4217
	end -- 4217
	if self.room.key == "tower" or self.room.key == "xiaoman_journey" then -- 4217
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 4217
			s.phase = self.phase -- 4223
			s.phaseTick = self.phaseTick -- 4224
		end -- 4224
	end -- 4224
end -- 4181
function Play.prototype.stepGatePath(self) -- 4230
	local ____temp_139 -- 4231
	if self.room.story == nil then -- 4231
		____temp_139 = nil -- 4231
	else -- 4231
		____temp_139 = self.room.story.gatepath -- 4231
	end -- 4231
	local gp = ____temp_139 -- 4231
	if self.phase == "gatepath-start" then -- 4231
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 4231
			self.carryOn = true -- 4234
			self.phase = "gatepath-carry" -- 4235
			self.phaseTick = 0 -- 4236
			self.pathDone = true -- 4237
			self.escortDone = false -- 4238
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 4239
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4240
			self:flashSet("蹲下 · 背起小满", 2.6) -- 4241
		end -- 4241
		return -- 4243
	end -- 4243
	if self.phase == "gatepath-carry" then -- 4243
		self.phaseTick = self.phaseTick + 1 -- 4246
		if self.phaseTick == 20 then -- 4246
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 4248
		end -- 4248
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 4248
			self:requestRoom(gp.next, "背负进首战") -- 4251
			self:flashSet("背上她 · 巷口有脚步", 2) -- 4252
		end -- 4252
	end -- 4252
end -- 4230
function Play.prototype.carryPose(self) -- 4261
	local p = self.player -- 4262
	local a = self.partner -- 4263
	a.alive = true -- 4264
	a.x = p.x - p.facing * 12 -- 4265
	a.y = p.y + 26 -- 4266
	a.depth = p.depth -- 4267
	a.vx = p.vx -- 4268
	a.vy = 0 -- 4269
	a.onGround = true -- 4270
	a.crouch = false -- 4271
	a.h = CHILD_CROUCH_H -- 4272
	a.facing = p.facing -- 4273
end -- 4261
function Play.prototype.stepMuseum(self, dt, input) -- 4281
	self.partner.alive = false -- 4282
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4283
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 4286
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 4287
	local intentTarget = self.pendingMuseumIntentTarget -- 4288
	self.pendingMuseumIntentTarget = "" -- 4289
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4290
	if self.phase == "museum-cabinet" then -- 4290
		if atCase and interactHit or intentTarget == "cabinet" then -- 4290
			self.phase = "museum-hall" -- 4293
			self.phaseTick = 0 -- 4294
			if self:canPersistProgress() then -- 4294
				self.archive.museumPhase = "hall_walk" -- 4296
				self.archiveDirty = true -- 4297
			end -- 4297
			self:emit( -- 4299
				"museumStep", -- 4299
				{ -- 4299
					step = "cabinet", -- 4299
					x = self.ox + mu.cabinetX, -- 4299
					persisted = self:canPersistProgress() -- 4299
				} -- 4299
			) -- 4299
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4300
		end -- 4300
		return -- 4302
	end -- 4302
	if self.phase == "museum-hall" then -- 4302
		if intentTarget == "lamp_direct" and nearLamp then -- 4302
			self:emit( -- 4306
				"museumStep", -- 4306
				{ -- 4306
					step = "hall", -- 4306
					x = self.ox + mu.hallX, -- 4306
					persisted = self:canPersistProgress() -- 4306
				} -- 4306
			) -- 4306
			self.phase = "museum-return" -- 4307
			self.phaseTick = 0 -- 4308
			if self:canPersistProgress() then -- 4308
				self.archive.museumPhase = "return_cabinet" -- 4310
				self.archiveDirty = true -- 4311
			end -- 4311
			self:emit( -- 4313
				"museumStep", -- 4313
				{ -- 4313
					step = "lamp", -- 4313
					x = self.ox + mu.lampX, -- 4313
					persisted = self:canPersistProgress() -- 4313
				} -- 4313
			) -- 4313
			self:flashSet("灯 · 转向西窗", 1.8) -- 4314
			return -- 4315
		end -- 4315
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4315
			self.phase = "museum-lamp" -- 4318
			self.phaseTick = 0 -- 4319
			if self:canPersistProgress() then -- 4319
				self.archive.museumPhase = "lamp_turn" -- 4321
				self.archiveDirty = true -- 4322
			end -- 4322
			self:emit( -- 4324
				"museumStep", -- 4324
				{ -- 4324
					step = "hall", -- 4324
					x = self.ox + mu.hallX, -- 4324
					persisted = self:canPersistProgress() -- 4324
				} -- 4324
			) -- 4324
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4325
		end -- 4325
		return -- 4327
	end -- 4327
	if self.phase == "museum-lamp" then -- 4327
		if nearLamp and interactHit then -- 4327
			self.phase = "museum-return" -- 4331
			self.phaseTick = 0 -- 4332
			if self:canPersistProgress() then -- 4332
				self.archive.museumPhase = "return_cabinet" -- 4334
				self.archiveDirty = true -- 4335
			end -- 4335
			self:emit( -- 4337
				"museumStep", -- 4337
				{ -- 4337
					step = "lamp", -- 4337
					x = self.ox + mu.lampX, -- 4337
					persisted = self:canPersistProgress() -- 4337
				} -- 4337
			) -- 4337
			self:flashSet("灯 · 转向西窗", 1.8) -- 4338
		end -- 4338
		return -- 4340
	end -- 4340
	if self.phase == "museum-return" then -- 4340
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4340
			self.phase = "museum-knock" -- 4344
			self.phaseTick = 0 -- 4345
			self:emit( -- 4346
				"museumStep", -- 4346
				{ -- 4346
					step = "knock", -- 4346
					count = 1, -- 4346
					x = self.ox + mu.cabinetX, -- 4346
					persisted = self:canPersistProgress() -- 4346
				} -- 4346
			) -- 4346
			self:flashSet("回柜边 · 第一下", 0.8) -- 4347
		end -- 4347
		return -- 4349
	end -- 4349
	if self.phase == "museum-knock" then -- 4349
		self.phaseTick = self.phaseTick + 1 -- 4352
		if self.phaseTick == 8 then -- 4352
			self:emit( -- 4354
				"museumStep", -- 4354
				{ -- 4354
					step = "knock", -- 4354
					count = 2, -- 4354
					x = self.ox + mu.cabinetX, -- 4354
					persisted = self:canPersistProgress() -- 4354
				} -- 4354
			) -- 4354
			self:flashSet("回柜边 · 第二下", 0.8) -- 4355
		elseif self.phaseTick >= 36 then -- 4355
			self.phase = "museum-done" -- 4357
			self.phaseTick = 0 -- 4358
			if self:canPersistProgress() then -- 4358
				self.archive.museumSeen = true -- 4360
				self.archive.museumPhase = "done" -- 4361
				self.archiveDirty = true -- 4362
			end -- 4362
			self:emit( -- 4364
				"museumDone", -- 4364
				{ -- 4364
					steps = 4, -- 4364
					museumSeen = self.archive.museumSeen, -- 4364
					persisted = self:canPersistProgress() -- 4364
				} -- 4364
			) -- 4364
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4365
			self:log("博物馆 · 回柜边") -- 4366
		end -- 4366
		return -- 4368
	end -- 4368
	if interactHit then -- 4368
		self.museumReturn = true -- 4371
		self:requestRoom("prologue", "回柜边") -- 4372
	end -- 4372
end -- 4281
function Play.prototype.openTowerDoor(self) -- 4376
	self.towerDoorOpen = true -- 4377
	do -- 4377
		local i = 0 -- 4378
		while i < #self.boxes do -- 4378
			if self.boxes[i + 1].id == "tower_door" then -- 4378
				self.boxes[i + 1].hidden = true -- 4380
			end -- 4380
			i = i + 1 -- 4378
		end -- 4378
	end -- 4378
	self.run.story.segments.tower_door = true -- 4383
end -- 4376
function Play.prototype.writeTowerNames(self) -- 4386
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4387
end -- 4386
function Play.prototype.stepTower(self, dt, input) -- 4390
	local ____temp_140 -- 4391
	if self.room.story == nil then -- 4391
		____temp_140 = nil -- 4391
	else -- 4391
		____temp_140 = self.room.story.tower -- 4391
	end -- 4391
	local t = ____temp_140 -- 4391
	if t == nil then -- 4391
		return -- 4393
	end -- 4393
	if self.storyRoute == "soldier" and self.partner.alive then -- 4393
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4397
		local gap = targetX - self.partner.x -- 4398
		if math.abs(gap) > 2 then -- 4398
			local dir = gap > 0 and 1 or -1 -- 4400
			local stepDist = math.min( -- 4401
				math.abs(gap), -- 4401
				SOLDIER_SPEED * dt -- 4401
			) -- 4401
			self.partner.facing = dir -- 4402
			self.partner.vx = dir * SOLDIER_SPEED -- 4403
			local ____self_partner_141, ____x_142 = self.partner, "x" -- 4403
			____self_partner_141[____x_142] = ____self_partner_141[____x_142] + dir * stepDist -- 4404
		else -- 4404
			self.partner.vx = 0 -- 4406
			self.partner.facing = 1 -- 4407
		end -- 4407
		local depthGap = self.player.depth - self.partner.depth -- 4409
		if math.abs(depthGap) > 2 then -- 4409
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4411
			self:slideDepth( -- 4412
				self.partner, -- 4412
				math.max( -- 4412
					-maxD, -- 4412
					math.min(maxD, depthGap) -- 4412
				) -- 4412
			) -- 4412
		end -- 4412
	end -- 4412
	if self.phase == "tower-wait" then -- 4412
		if self:isNearTowerDoor() and input.interact.pressed then -- 4412
			self.phase = "tower-knock" -- 4417
			self.phaseTick = 0 -- 4418
			self.knocks = 1 -- 4419
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4420
			self:flashSet("叩两下 · 第一声", 0.6) -- 4421
		end -- 4421
		return -- 4423
	end -- 4423
	if self.phase == "tower-knock" then -- 4423
		self.phaseTick = self.phaseTick + 1 -- 4426
		local replyFlashTick = math.max( -- 4427
			TOWER_REPLY_TICK + 16, -- 4427
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4427
		) -- 4427
		if self.phaseTick == TOWER_REPLY_TICK then -- 4427
			self.knocks = 2 -- 4429
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4430
			self:flashSet("叩两下 · 第二声", 0.6) -- 4431
		elseif self.phaseTick == replyFlashTick then -- 4431
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4433
		elseif self.phaseTick >= t.knockTicks then -- 4433
			self:openTowerDoor() -- 4435
			self.phase = "tower-enter" -- 4436
			self.phaseTick = 0 -- 4437
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4438
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4439
		end -- 4439
		return -- 4441
	end -- 4441
	if self.phase == "tower-enter" then -- 4441
		local threshX = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerThresholdX or self.ox + TOWER_THRESHOLD_X -- 4444
		if self.player.x >= threshX then -- 4444
			self.phase = "tower-desk" -- 4446
			self.phaseTick = 0 -- 4447
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4448
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4449
		end -- 4449
		return -- 4451
	end -- 4451
	if self.phase == "tower-desk" then -- 4451
		if not self:isNearTowerDesk() or not input.interact.held then -- 4451
			self.deskHold = 0 -- 4455
			return -- 4456
		end -- 4456
		self.deskHold = self.deskHold + 1 -- 4458
		if self.deskHold == 12 then -- 4458
			self:flashSet("红布袋 · 放在桌上", 1) -- 4460
		elseif self.deskHold == 24 then -- 4460
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4462
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4462
			self.towerHanded = true -- 4464
			self.deskHold = 0 -- 4465
			self.run.story.segments.tower_handover = true -- 4466
			self.phase = "tower-given" -- 4467
			self.phaseTick = 0 -- 4468
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4469
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4474
		end -- 4474
		return -- 4476
	end -- 4476
	if self.phase == "tower-given" then -- 4476
		local soldier = self.storyRoute == "soldier" -- 4481
		self.phaseTick = self.phaseTick + 1 -- 4482
		if self.phaseTick == TOWER_NAME_TICK then -- 4482
			self:writeTowerNames() -- 4484
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4485
		elseif self.phaseTick == 120 then -- 4485
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4487
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4487
			self.phase = "tower-end" -- 4489
			self.phaseTick = 0 -- 4490
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4491
			if not self.run.finished then -- 4491
				self.run.finished = true -- 4493
				local ending = soldier and "reunion" or "lamp" -- 4494
				self.run.story.ending = ending -- 4495
				local ____soldier_143 -- 4498
				if soldier then -- 4498
					____soldier_143 = self.run.story.segments.escort5 == true -- 4499
				else -- 4499
					____soldier_143 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4500
				end -- 4500
				local played = ____soldier_143 -- 4498
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4501
				if official then -- 4501
					if soldier then -- 4501
						self.run.archive.soldierCleared = true -- 4505
					else -- 4505
						self.run.archive.childCleared = true -- 4507
					end -- 4507
					self.archiveDirty = true -- 4509
				end -- 4509
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4511
				self:emit("endingReached", { -- 4512
					route = soldier and "soldier" or "child", -- 4513
					ending = ending, -- 4514
					official = official, -- 4515
					source = self.run.source, -- 4516
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4517
					childCleared = self.run.archive.childCleared, -- 4518
					soldierCleared = self.run.archive.soldierCleared, -- 4519
					artifactOwned = self.run.archive.artifactOwned, -- 4520
					equipped = self.equippedWeapon -- 4521
				}) -- 4521
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4523
			end -- 4523
		end -- 4523
		return -- 4526
	end -- 4526
	self.phaseTick = self.phaseTick + 1 -- 4528
	local held = input.interact.held or input.retry.held -- 4529
	if self.towerEndMustRelease then -- 4529
		if not held then -- 4529
			self.towerEndMustRelease = false -- 4532
		end -- 4532
		return -- 4534
	end -- 4534
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4536
	if self.phaseTick < waitTicks then -- 4536
		if input.interact.pressed or input.retry.pressed then -- 4536
			self.towerEndMustRelease = held -- 4539
		end -- 4539
		return -- 4541
	end -- 4541
	if input.interact.pressed or input.retry.pressed then -- 4541
		self.restartStory = true -- 4545
		self:requestRoom("prologue", "片尾再玩") -- 4546
		self:flashSet("回到序章", 1.4) -- 4547
	end -- 4547
end -- 4390
function Play.prototype.stepChase(self, dt, input) -- 4552
	if self.caughtT > 0 then -- 4552
		self.caughtT = self.caughtT - dt -- 4554
		if self.caughtT <= 0 then -- 4554
			self:recoverFromCaught() -- 4556
		end -- 4556
		return -- 4558
	end -- 4558
	if self.room.key == "xiaoman_journey" then -- 4558
		self:stepScavChase(dt) -- 4561
		self:stepForestRoute() -- 4562
		self:stepDog(dt) -- 4563
		return -- 4564
	end -- 4564
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4564
		self:stepScavChase(dt) -- 4567
	elseif self.room.key == "forest" then -- 4567
		self:stepForestRoute() -- 4569
		self:stepDog(dt) -- 4570
		if self.player.x >= self.ox + 1450 then -- 4570
			self:requestRoom("tower", "到林缘北塔") -- 4573
			self:flashSet("林缘 · 北塔", 1.4) -- 4574
		end -- 4574
	end -- 4574
end -- 4552
function Play.prototype.villageTableArch(self) -- 4580
	if self.room.key == "village" then -- 4580
		return self.room.arch.h > 0 and self.room.arch or nil -- 4582
	end -- 4582
	if self.room.key == "xiaoman_journey" then -- 4582
		local extra = self.room.arches -- 4585
		if extra ~= nil and #extra > 0 and extra[1].h > 0 then -- 4585
			return extra[1] -- 4587
		end -- 4587
	end -- 4587
	return nil -- 4590
end -- 4580
function Play.prototype.isUnderVillageTable(self, p) -- 4594
	if p == nil then -- 4594
		p = self.player -- 4594
	end -- 4594
	local arch = self:villageTableArch() -- 4595
	if arch == nil then -- 4595
		return false -- 4597
	end -- 4597
	local archDepth = arch.depth or depthBoundsForRoomAt(self.room, p.x) -- 4599
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4600
end -- 4594
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height, nav) -- 4606
	local world = self:npcNavWorld(false, x) -- 4618
	local res = stepNpcNav25D(world, { -- 4619
		x = x, -- 4620
		y = 0, -- 4621
		depth = depth, -- 4622
		w = halfW * 2, -- 4623
		h = height, -- 4624
		halfD = halfD, -- 4625
		targetX = targetX, -- 4626
		targetDepth = targetDepth, -- 4627
		moveSpeed = speed, -- 4628
		depthSpeed = speed, -- 4629
		dt = dt, -- 4630
		arriveX = 3.5, -- 4631
		arriveDepth = 3.5, -- 4632
		roadInset = halfD, -- 4633
		jumpableMaxH = 0, -- 4634
		probeDist = 24, -- 4635
		stuckThreshold = 24, -- 4636
		normalizeDiagonal = true -- 4637
	}, nav) -- 4637
	return { -- 4639
		x = res.x, -- 4640
		depth = res.depth, -- 4641
		vx = res.vx, -- 4642
		depthSpeed = res.depthSpeed, -- 4643
		movedDirX = res.movedDirX, -- 4644
		arrived = res.arrived, -- 4645
		blockedHold = res.blockedHold -- 4646
	} -- 4646
end -- 4606
function Play.prototype.stepScavChase(self, dt) -- 4651
	local s = self.room.scavenger -- 4652
	if s == nil then -- 4652
		return -- 4654
	end -- 4654
	local p = self.player -- 4656
	local isWorld = self.room.key == "xiaoman_journey" -- 4657
	local villageOx = isWorld and XIAOMAN_WORLD.villageOffset or self.ox -- 4658
	local tMin = s.territoryMinX -- 4659
	local tMax = s.territoryMaxX -- 4660
	local outsideTerritory = tMin ~= nil and p.x < tMin - 10 or tMax ~= nil and p.x > tMax + 10 -- 4661
	if outsideTerritory then -- 4661
		self.scavSee = 0 -- 4666
		if self.scavChase then -- 4666
			self.scavChase = false -- 4668
			self.scavState = "disengage" -- 4669
			self.scavT = 33 -- 4670
			self.scavVx = 0 -- 4671
			self.scavDepthSpeed = 0 -- 4672
			self.scavReturnFlankSide = 0 -- 4673
			self.scavDir = p.x >= self.scavX and 1 or -1 -- 4674
			resetNavState(self.scavNav) -- 4675
			if math.abs(p.x - self.scavX) < 520 then -- 4675
				self:flashSet("拾荒者止步院界 · 转身回岗", 1.1) -- 4677
			end -- 4677
		end -- 4677
		return -- 4680
	end -- 4680
	if not isWorld and self.passed and p.x > villageOx + 440 then -- 4680
		if self.scavChase then -- 4680
			self.scavChase = false -- 4686
			self.scavState = "back" -- 4687
			self.scavT = 0 -- 4688
		end -- 4688
		return -- 4690
	end -- 4690
	local dx = p.x - self.scavX -- 4693
	local dz = p.depth - self.scavDepth -- 4694
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4695
	local arch = self:villageTableArch() -- 4696
	local ____temp_144 -- 4697
	if arch ~= nil then -- 4697
		____temp_144 = arch.depth or depthBoundsForRoomAt(self.room, p.x) -- 4697
	else -- 4697
		____temp_144 = depthBoundsForRoomAt(self.room, p.x) -- 4697
	end -- 4697
	local archDepth = ____temp_144 -- 4697
	local underTable = self:isUnderVillageTable(p) -- 4698
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x >= villageOx and p.x <= villageOx + 150 or arch ~= nil and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4700
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4705
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4706
	local ____distracted_146 = distracted -- 4707
	if ____distracted_146 then -- 4707
		local ____temp_145 -- 4707
		if lookDir > 0 then -- 4707
			____temp_145 = p.x < self.scavX - 8 -- 4707
		else -- 4707
			____temp_145 = p.x > self.scavX + 8 -- 4707
		end -- 4707
		____distracted_146 = ____temp_145 -- 4707
	end -- 4707
	local behindBack = ____distracted_146 and dist2D > 28 -- 4707
	local hidden = underTable or behindTableOrShelf or behindBack -- 4708
	local sightRange = p.crouch and 175 or 260 -- 4709
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4710
	if not self.scavChase then -- 4710
		if visible then -- 4710
			self.scavSee = self.scavSee + 1 -- 4713
			if self.scavSee >= 24 then -- 4713
				self.scavChase = true -- 4715
				self.scavState = "chase" -- 4716
				self.scavT = 0 -- 4717
				self.scavReturnFlankSide = 0 -- 4718
				self.scavTargetX = p.x -- 4719
				self.scavTargetDepth = p.depth -- 4720
				self:flashSet("他看见你了", 1.2) -- 4721
			end -- 4721
		else -- 4721
			self.scavSee = 0 -- 4724
		end -- 4724
		return -- 4726
	end -- 4726
	if underTable or behindTableOrShelf then -- 4726
		self.scavSee = 0 -- 4730
		self.scavVx = 0 -- 4731
		self.scavDepthSpeed = 0 -- 4732
		resetNavState(self.scavNav) -- 4733
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4734
		self.scavT = self.scavT - 1 -- 4735
		if self.scavT <= 0 then -- 4735
			self.scavChase = false -- 4737
			self.scavState = "back" -- 4738
			self.scavReturnFlankSide = 0 -- 4739
			self:flashSet("他失去了目标", 1) -- 4740
		end -- 4740
		return -- 4742
	end -- 4742
	local goalX = p.x -- 4745
	if tMin ~= nil and goalX < tMin then -- 4745
		goalX = tMin -- 4746
	end -- 4746
	if tMax ~= nil and goalX > tMax then -- 4746
		goalX = tMax -- 4747
	end -- 4747
	self.scavTargetX = goalX -- 4748
	self.scavTargetDepth = p.depth -- 4749
	local moved = self:moveNpcOnPlane( -- 4750
		self.scavX, -- 4750
		self.scavDepth, -- 4750
		goalX, -- 4750
		p.depth, -- 4750
		96, -- 4750
		dt, -- 4750
		14, -- 4750
		9, -- 4750
		s.h, -- 4750
		self.scavNav -- 4750
	) -- 4750
	local nx = moved.x -- 4751
	if tMin ~= nil and nx < tMin then -- 4751
		nx = tMin -- 4752
	end -- 4752
	if tMax ~= nil and nx > tMax then -- 4752
		nx = tMax -- 4753
	end -- 4753
	self.scavX = nx -- 4754
	self.scavDepth = moved.depth -- 4755
	self.scavVx = moved.vx -- 4756
	self.scavDepthSpeed = moved.depthSpeed -- 4757
	if moved.movedDirX ~= 0 then -- 4757
		self.scavDir = moved.movedDirX -- 4759
	end -- 4759
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4759
		self.scavVx = 0 -- 4762
		self.scavDepthSpeed = 0 -- 4763
		resetNavState(self.scavNav) -- 4764
		self:caught() -- 4765
		return -- 4766
	end -- 4766
	local hitBoundary = tMin ~= nil and p.x < tMin and self.scavX <= tMin + 6 or tMax ~= nil and p.x > tMax and self.scavX >= tMax - 6 -- 4768
	if moved.blockedHold or hitBoundary then -- 4768
		self.scavT = self.scavT > 0 and self.scavT or 45 -- 4771
		self.scavT = self.scavT - 1 -- 4772
		if self.scavT <= 0 then -- 4772
			self.scavChase = false -- 4774
			self.scavState = isWorld and "disengage" or "back" -- 4775
			self.scavT = isWorld and 30 or 0 -- 4776
			self.scavReturnFlankSide = 0 -- 4777
			self.scavVx = 0 -- 4778
			self.scavDepthSpeed = 0 -- 4779
			resetNavState(self.scavNav) -- 4780
		end -- 4780
	else -- 4780
		self.scavT = 0 -- 4783
	end -- 4783
end -- 4651
function Play.prototype.insideBurrow(self) -- 4787
	local p = self.player -- 4788
	local roof = FOREST_BURROW -- 4789
	local forestOx = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.forestOffset or self.ox -- 4790
	local x = p.x - forestOx -- 4791
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4792
end -- 4787
function Play.prototype.isInBrushCover(self) -- 4798
	if self.room.key ~= "forest" and self.room.key ~= "xiaoman_journey" then -- 4798
		return false -- 4800
	end -- 4800
	local p = self.player -- 4802
	if not p.crouch or p.y > 12 then -- 4802
		return false -- 4804
	end -- 4804
	local zones = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD_BUSH_ZONES or FOREST_BUSH_ZONES -- 4806
	local lx = self.room.key == "xiaoman_journey" and p.x or p.x - self.ox -- 4807
	local i = 0 -- 4808
	do -- 4808
		i = 0 -- 4809
		while i < #zones do -- 4809
			local z = zones[i + 1] -- 4810
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4810
				return true -- 4812
			end -- 4812
			i = i + 1 -- 4809
		end -- 4809
	end -- 4809
	return false -- 4815
end -- 4798
function Play.prototype.stepDog(self, dt) -- 4819
	local ____temp_147 -- 4820
	if self.room.story == nil then -- 4820
		____temp_147 = nil -- 4820
	else -- 4820
		____temp_147 = self.room.story.dog -- 4820
	end -- 4820
	local dog = ____temp_147 -- 4820
	if dog == nil then -- 4820
		self.inBrushCover = false -- 4822
		return -- 4823
	end -- 4823
	local p = self.player -- 4825
	local isWorld = self.room.key == "xiaoman_journey" -- 4826
	local forestOx = isWorld and XIAOMAN_WORLD.forestOffset or self.ox -- 4827
	local tMin = dog.territoryMinX -- 4828
	local tMax = dog.territoryMaxX -- 4829
	local outsideTerritory = tMin ~= nil and p.x < tMin - 10 or tMax ~= nil and p.x > tMax + 10 -- 4830
	local homeX = dog.homeX or dog.x0 -- 4832
	local ddx = p.x - self.dogX -- 4833
	local ddz = p.depth - self.dogDepth -- 4834
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4835
	local inBurrowCover = self:insideBurrow() -- 4836
	local inBrushCover = self:isInBrushCover() -- 4837
	self.inBrushCover = inBrushCover -- 4838
	local sheltered = inBurrowCover or inBrushCover -- 4839
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= forestOx + 700 and p.x <= forestOx + 1140 -- 4840
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4841
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4842
	if self.dogState == "patrol" then -- 4842
		local world = self:npcNavWorld(false, self.dogX) -- 4844
		local prevX = self.dogX -- 4845
		local prevD = self.dogDepth -- 4846
		local stepX = self.dogDir * dog.speed * dt -- 4847
		local resX = moveNpcX( -- 4848
			world, -- 4848
			self.dogX, -- 4848
			0, -- 4848
			self.dogDepth, -- 4848
			32, -- 4848
			38, -- 4848
			9, -- 4848
			stepX -- 4848
		) -- 4848
		self.dogX = resX.x -- 4849
		if resX.blocked or self.dogX <= dog.x0 then -- 4849
			if self.dogX < dog.x0 then -- 4849
				self.dogX = dog.x0 -- 4851
			end -- 4851
			self.dogDir = 1 -- 4852
		elseif self.dogX >= dog.x1 then -- 4852
			self.dogX = dog.x1 -- 4854
			self.dogDir = -1 -- 4855
		end -- 4855
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4857
		if math.abs(depthReturn) > 0.5 then -- 4857
			local maxD = dog.speed * 0.6 * dt -- 4859
			local resD = moveNpcDepth( -- 4860
				world, -- 4860
				self.dogX, -- 4860
				0, -- 4860
				self.dogDepth, -- 4860
				32, -- 4860
				38, -- 4860
				9, -- 4860
				math.max( -- 4860
					-maxD, -- 4860
					math.min(maxD, depthReturn) -- 4860
				), -- 4860
				9 -- 4860
			) -- 4860
			self.dogDepth = resD.depth -- 4861
		end -- 4861
		self.dogVx = dt > 0 and (self.dogX - prevX) / dt or 0 -- 4863
		self.dogDepthSpeed = dt > 0 and (self.dogDepth - prevD) / dt or 0 -- 4864
		if outsideTerritory then -- 4864
			return -- 4866
		end -- 4866
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4868
		local nearTwig = false -- 4869
		local ti = 0 -- 4870
		if isWorld then -- 4870
			do -- 4870
				ti = 0 -- 4872
				while ti < #XIAOMAN_WORLD_TWIG_XS do -- 4872
					if math.abs(p.x - XIAOMAN_WORLD_TWIG_XS[ti + 1]) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4872
						nearTwig = true -- 4874
						break -- 4875
					end -- 4875
					ti = ti + 1 -- 4872
				end -- 4872
			end -- 4872
		else -- 4872
			local twigOffsets = {235, 455, 865, 1115} -- 4879
			do -- 4879
				ti = 0 -- 4880
				while ti < #twigOffsets do -- 4880
					if math.abs(p.x - (forestOx + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4880
						nearTwig = true -- 4882
						break -- 4883
					end -- 4883
					ti = ti + 1 -- 4880
				end -- 4880
			end -- 4880
		end -- 4880
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4887
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4887
			self.dogState = "ear" -- 4889
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4890
			self.dogTargetX = p.x -- 4891
			self.dogTargetDepth = p.depth -- 4892
			self.dogVx = 0 -- 4893
			self.dogDepthSpeed = 0 -- 4894
			self.dogDir = p.x >= self.dogX and 1 or -1 -- 4895
			resetNavState(self.dogNav) -- 4896
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4897
		end -- 4897
		return -- 4899
	end -- 4899
	if self.dogState == "ear" then -- 4899
		self.dogVx = 0 -- 4902
		self.dogDepthSpeed = 0 -- 4903
		if sheltered or outsideTerritory then -- 4903
			self.dogState = "sniff" -- 4905
			self.dogT = 45 -- 4906
			self.dogReturnFlankSide = 0 -- 4907
			if not outsideTerritory then -- 4907
				self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4909
			end -- 4909
			return -- 4911
		end -- 4911
		self.dogT = self.dogT - 1 -- 4913
		if self.dogT <= 0 then -- 4913
			self.dogState = "chase" -- 4915
			self.dogTargetX = p.x -- 4916
			self.dogTargetDepth = p.depth -- 4917
			resetNavState(self.dogNav) -- 4918
			self:flashSet("狗追来了", 1.4) -- 4919
		end -- 4919
		return -- 4921
	end -- 4921
	if self.dogState == "chase" then -- 4921
		if outsideTerritory then -- 4921
			self.dogState = "sniff" -- 4925
			self.dogT = 45 -- 4926
			self.dogVx = 0 -- 4927
			self.dogDepthSpeed = 0 -- 4928
			self.dogReturnFlankSide = 0 -- 4929
			self.dogDir = p.x >= self.dogX and 1 or -1 -- 4930
			resetNavState(self.dogNav) -- 4931
			if math.abs(p.x - self.dogX) < 520 then -- 4931
				self:flashSet("猎犬止步林界 · 嗅地后折返", 1.1) -- 4933
			end -- 4933
			return -- 4935
		end -- 4935
		local goalX = p.x -- 4937
		if tMin ~= nil and goalX < tMin then -- 4937
			goalX = tMin -- 4938
		end -- 4938
		if tMax ~= nil and goalX > tMax then -- 4938
			goalX = tMax -- 4939
		end -- 4939
		self.dogTargetX = goalX -- 4940
		self.dogTargetDepth = p.depth -- 4941
		local moved = self:moveNpcOnPlane( -- 4942
			self.dogX, -- 4942
			self.dogDepth, -- 4942
			goalX, -- 4942
			p.depth, -- 4942
			dog.speed * 1.4, -- 4942
			dt, -- 4942
			16, -- 4942
			9, -- 4942
			38, -- 4942
			self.dogNav -- 4942
		) -- 4942
		local nx = moved.x -- 4943
		if tMin ~= nil and nx < tMin then -- 4943
			nx = tMin -- 4944
		end -- 4944
		if tMax ~= nil and nx > tMax then -- 4944
			nx = tMax -- 4945
		end -- 4945
		self.dogX = nx -- 4946
		self.dogDepth = moved.depth -- 4947
		self.dogVx = moved.vx -- 4948
		self.dogDepthSpeed = moved.depthSpeed -- 4949
		if moved.movedDirX ~= 0 then -- 4949
			self.dogDir = moved.movedDirX -- 4951
		end -- 4951
		local atTerritoryEdge = tMin ~= nil and p.x < tMin and self.dogX <= tMin + 12 or tMax ~= nil and p.x > tMax and self.dogX >= tMax - 12 -- 4953
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4953
			self:caught() -- 4956
			self.dogState = "sniff" -- 4957
			self.dogT = 60 -- 4958
			self.dogVx = 0 -- 4959
			self.dogDepthSpeed = 0 -- 4960
			resetNavState(self.dogNav) -- 4961
		elseif dist > effectiveRange * 1.5 or sheltered or atTerritoryEdge or moved.blockedHold and self.dogNav.stuckTicks >= 45 then -- 4961
			self.dogState = "sniff" -- 4963
			self.dogT = atTerritoryEdge and 45 or 60 -- 4964
			self.dogVx = 0 -- 4965
			self.dogDepthSpeed = 0 -- 4966
			self.dogReturnFlankSide = 0 -- 4967
			resetNavState(self.dogNav) -- 4968
			self:flashSet(atTerritoryEdge and "猎犬止步林界 · 嗅地后折返" or (inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了")), 0.9) -- 4969
		end -- 4969
		return -- 4976
	end -- 4976
	if self.dogState == "sniff" then -- 4976
		self.dogVx = 0 -- 4979
		self.dogDepthSpeed = 0 -- 4980
		self.dogT = self.dogT - 1 -- 4981
		if self.dogT <= 0 then -- 4981
			self.dogState = "back" -- 4983
			self.dogReturnFlankSide = 0 -- 4984
			resetNavState(self.dogNav) -- 4985
		end -- 4985
		return -- 4987
	end -- 4987
	local distHome = math.sqrt((self.dogX - homeX) * (self.dogX - homeX) + (self.dogDepth - DOG_DEPTH) * (self.dogDepth - DOG_DEPTH)) -- 4990
	local backSpeed = dog.speed -- 4991
	if dog.homeX ~= nil then -- 4991
		backSpeed = distHome > 220 and dog.speed * 1.25 or (distHome > 90 and dog.speed * 1.05 or dog.speed * 0.88) -- 4993
	end -- 4993
	local waypointX = homeX -- 4995
	local waypointD = DOG_DEPTH -- 4996
	if self.dogReturnFlankSide ~= 0 and math.abs(self.dogX - homeX) > 36 then -- 4996
		waypointD = self.dogReturnFlankSide < 0 and -48 or 36 -- 4998
	end -- 4998
	local moved = self:moveNpcOnPlane( -- 5000
		self.dogX, -- 5000
		self.dogDepth, -- 5000
		waypointX, -- 5000
		waypointD, -- 5000
		backSpeed, -- 5000
		dt, -- 5000
		16, -- 5000
		9, -- 5000
		38, -- 5000
		self.dogNav -- 5000
	) -- 5000
	self.dogX = moved.x -- 5001
	self.dogDepth = moved.depth -- 5002
	self.dogVx = moved.vx -- 5003
	self.dogDepthSpeed = moved.depthSpeed -- 5004
	if moved.movedDirX ~= 0 then -- 5004
		self.dogDir = moved.movedDirX -- 5006
	end -- 5006
	local nearHome = math.abs(self.dogX - homeX) <= 8 and math.abs(self.dogDepth - DOG_DEPTH) <= 8 -- 5008
	if nearHome or not isWorld and (moved.arrived or moved.blockedHold) then -- 5008
		if nearHome or moved.arrived then -- 5008
			self.dogX = homeX -- 5011
			self.dogDepth = DOG_DEPTH -- 5012
		end -- 5012
		self.dogReturnFlankSide = 0 -- 5014
		self.dogState = "patrol" -- 5015
		resetNavState(self.dogNav) -- 5016
	elseif moved.blockedHold then -- 5016
		if self.dogReturnFlankSide == 0 then -- 5016
			self.dogReturnFlankSide = -1 -- 5019
			resetNavState(self.dogNav) -- 5020
		elseif self.dogReturnFlankSide == -1 then -- 5020
			self.dogReturnFlankSide = 1 -- 5022
			resetNavState(self.dogNav) -- 5023
		else -- 5023
			self.dogReturnFlankSide = 0 -- 5025
			self.dogState = "patrol" -- 5026
			resetNavState(self.dogNav) -- 5027
		end -- 5027
	end -- 5027
end -- 4819
function Play.prototype.stepForestRoute(self) -- 5033
	local p = self.player -- 5034
	local isWorld = self.room.key == "xiaoman_journey" -- 5035
	local ox = isWorld and XIAOMAN_WORLD.forestOffset or self.ox -- 5036
	if self.forestPath == "" then -- 5036
		if self:insideBurrow() then -- 5036
			self.forestPath = "burrow" -- 5039
			self.run.story.segments.forest_burrow = true -- 5040
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 5041
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = self.room.key}) -- 5042
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 5042
			self.forestPath = "ditch" -- 5044
			self.run.story.segments.forest_ditch = true -- 5045
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 5046
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = self.room.key}) -- 5047
		end -- 5047
	end -- 5047
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 5047
		self.waterSeen = true -- 5051
		self.run.story.segments.water_lantern = true -- 5052
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 5053
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = self.room.key}) -- 5054
	end -- 5054
end -- 5033
function Play.prototype.caught(self) -- 5058
	self.caughtT = 1 -- 5059
	self:flashSet("被抓 · 回到安全点", 1.6) -- 5060
end -- 5058
function Play.prototype.recoverFromCaught(self) -- 5064
	local p = self.player -- 5065
	self.bottleFly = nil -- 5066
	self.bottleLandT = 0 -- 5067
	self.bottleTargetX = -1 -- 5068
	self.bottleTargetY = 0 -- 5069
	self.bottleSurfaceY = -1 -- 5070
	if self.room.key == "xiaoman_journey" then -- 5070
		local caughtInForest = p.x >= XIAOMAN_WORLD.culvertX1 -- 5072
		local respawnX = caughtInForest and XIAOMAN_WORLD.cpForest or 2060 -- 5073
		self:placeActorSafely(p, respawnX, 0, 0) -- 5074
		if not caughtInForest and self.room.scavenger ~= nil then -- 5074
			self.scavX = self.room.scavenger.homeX or self.room.scavenger.x0 -- 5076
			self.scavDepth = SCAVENGER_DEPTH -- 5077
			self.scavTargetDepth = SCAVENGER_DEPTH -- 5078
			self.scavVx = 0 -- 5079
			self.scavDepthSpeed = 0 -- 5080
			self.scavState = "patrol" -- 5081
			self.scavSee = 0 -- 5082
			self.scavChase = false -- 5083
			self.scavT = 0 -- 5084
			self.scavReturnFlankSide = 0 -- 5085
			resetNavState(self.scavNav) -- 5086
		end -- 5086
		local ____caughtInForest_150 = caughtInForest -- 5088
		if ____caughtInForest_150 then -- 5088
			local ____opt_148 = self.room.story -- 5088
			____caughtInForest_150 = (____opt_148 and ____opt_148.dog) ~= nil -- 5088
		end -- 5088
		if ____caughtInForest_150 then -- 5088
			self.dogX = self.room.story.dog.homeX or self.room.story.dog.x0 -- 5089
			self.dogDepth = DOG_DEPTH -- 5090
			self.dogTargetDepth = DOG_DEPTH -- 5091
			self.dogVx = 0 -- 5092
			self.dogDepthSpeed = 0 -- 5093
			self.dogState = "patrol" -- 5094
			self.dogT = 0 -- 5095
			self.dogReturnFlankSide = 0 -- 5096
			self.inBrushCover = false -- 5097
			resetNavState(self.dogNav) -- 5098
		end -- 5098
		self.cam.x = p.x -- 5100
		self.cam.y = p.y + CAM_LOOK_UP -- 5101
		self:flashSet(caughtInForest and "回到密林入口安全点" or "回到空村入口安全点", 1.2) -- 5102
		return -- 5103
	end -- 5103
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 5106
	p.y = 0 -- 5107
	p.depth = 0 -- 5108
	p.depthSpeed = 0 -- 5109
	p.vy = 0 -- 5110
	p.vx = 0 -- 5111
	p.onGround = true -- 5112
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 5112
		self.scavX = self.room.scavenger.x0 -- 5114
		self.scavDepth = SCAVENGER_DEPTH -- 5115
		self.scavTargetDepth = SCAVENGER_DEPTH -- 5116
		self.scavVx = 0 -- 5117
		self.scavDepthSpeed = 0 -- 5118
		self.scavState = "patrol" -- 5119
		self.scavSee = 0 -- 5120
		self.scavChase = false -- 5121
		self.scavT = 0 -- 5122
		resetNavState(self.scavNav) -- 5123
	end -- 5123
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 5123
		self.dogX = self.room.story.dog.x0 -- 5126
		self.dogDepth = DOG_DEPTH -- 5127
		self.dogTargetDepth = DOG_DEPTH -- 5128
		self.dogVx = 0 -- 5129
		self.dogDepthSpeed = 0 -- 5130
		self.dogState = "patrol" -- 5131
		self.dogT = 0 -- 5132
		self.inBrushCover = false -- 5133
		resetNavState(self.dogNav) -- 5134
	end -- 5134
	self.cam.x = p.x -- 5136
	self.cam.y = p.y + CAM_LOOK_UP -- 5137
	self:flashSet("回到安全点", 1.2) -- 5138
end -- 5064
function Play.prototype.updateGate(self) -- 5142
	if self.room.key ~= "checkpoint" then -- 5142
		self.gateOpen = false -- 5144
		return -- 5145
	end -- 5145
	local function inZone(x) -- 5147
		return x >= self.ox + 792 -- 5147
	end -- 5147
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 5148
end -- 5142
function Play.prototype.addItem(self, kind) -- 5154
	local inv = self.run.inventory -- 5155
	if kind == "shield" then -- 5155
		if inv.shield >= TOOL_CAP then -- 5155
			return false -- 5158
		end -- 5158
		inv.shield = inv.shield + 1 -- 5160
		return true -- 5161
	end -- 5161
	if kind == "wedge" then -- 5161
		if inv.wedge >= CONSUMABLE_CAP then -- 5161
			return false -- 5165
		end -- 5165
		inv.wedge = inv.wedge + 1 -- 5167
		return true -- 5168
	end -- 5168
	if kind == "ammo" then -- 5168
		if inv.ammo >= CONSUMABLE_CAP then -- 5168
			return false -- 5172
		end -- 5172
		inv.ammo = inv.ammo + 1 -- 5174
		return true -- 5175
	end -- 5175
	if kind == "scrap" then -- 5175
		inv.scrap = inv.scrap + 1 -- 5179
		return true -- 5180
	end -- 5180
	if kind == "wood" then -- 5180
		inv.wood = inv.wood + 1 -- 5183
		return true -- 5184
	end -- 5184
	if kind == "bell" then -- 5184
		inv.bell = inv.bell + 1 -- 5187
		return true -- 5188
	end -- 5188
	if kind == "pass" then -- 5188
		inv.pass = inv.pass + 1 -- 5191
		return true -- 5192
	end -- 5192
	if kind == "quickbelt" then -- 5192
		inv.quickbelt = inv.quickbelt + 1 -- 5195
		return true -- 5196
	end -- 5196
	return false -- 5198
end -- 5154
function Play.prototype.findBox(self, id) -- 5201
	local i = 0 -- 5202
	do -- 5202
		i = 0 -- 5203
		while i < #self.boxes do -- 5203
			if self.boxes[i + 1].id == id then -- 5203
				return self.boxes[i + 1] -- 5205
			end -- 5205
			i = i + 1 -- 5203
		end -- 5203
	end -- 5203
	return nil -- 5208
end -- 5201
function Play.prototype.getScrapCraftRequiredTicks(self) -- 5212
	return math.max( -- 5213
		6, -- 5213
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5213
	) -- 5213
end -- 5212
function Play.prototype.canCraftWedgeFromScrap(self) -- 5217
	local inv = self.run.inventory -- 5218
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 5219
end -- 5217
function Play.prototype.getTacticalItemAction(self) -- 5225
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 5225
		return nil -- 5231
	end -- 5231
	local inv = self.run.inventory -- 5233
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 5233
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 5235
	end -- 5235
	if self.reloadOpen then -- 5235
		return nil -- 5238
	end -- 5238
	if inv.wedge > 0 then -- 5238
		if self:findWedgeTarget() ~= nil then -- 5238
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 5242
		end -- 5242
		if self:isEscortRoom() then -- 5242
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 5245
		end -- 5245
	end -- 5245
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 5248
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 5248
		return {kind = "shield", label = "架盾", count = inv.shield} -- 5253
	end -- 5253
	if inv.pass > 0 and self.run.joined == false then -- 5253
		return {kind = "pass", label = "号牌", count = inv.pass} -- 5256
	end -- 5256
	return nil -- 5258
end -- 5225
function Play.prototype.useTacticalItem(self) -- 5262
	local action = self:getTacticalItemAction() -- 5263
	if action == nil then -- 5263
		return false -- 5265
	end -- 5265
	local inv = self.run.inventory -- 5267
	if action.kind == "ammo" then -- 5267
		return self:useAmmoPack() -- 5269
	end -- 5269
	if action.kind == "wedge_reinforce" then -- 5269
		local w = self:findWedgeTarget() -- 5272
		if w == nil then -- 5272
			return false -- 5273
		end -- 5273
		local ____opt_151 = w.breakable -- 5273
		local extraHp = (____opt_151 and ____opt_151.wedgeHp or 1) + self:talentRank("salvage") -- 5274
		if w.breakable ~= nil then -- 5274
			local ____w_breakable_153, ____hp_154 = w.breakable, "hp" -- 5274
			____w_breakable_153[____hp_154] = ____w_breakable_153[____hp_154] + extraHp -- 5276
		end -- 5276
		inv.wedge = inv.wedge - 1 -- 5278
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 5279
		self:flashSet( -- 5281
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 5281
			1.2 -- 5281
		) -- 5281
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 5282
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 5283
		return true -- 5284
	end -- 5284
	if action.kind == "wedge_place" then -- 5284
		local p = self.player -- 5287
		local wx = math.max( -- 5288
			self.room.minX + 64, -- 5288
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 5288
		) -- 5288
		local hp = 1 + self:talentRank("salvage") -- 5289
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 5290
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 5291
		local ____self_boxes_155 = self.boxes -- 5291
		____self_boxes_155[#____self_boxes_155 + 1] = { -- 5292
			x0 = wx - 12, -- 5293
			x1 = wx + 12, -- 5294
			y0 = p.y, -- 5295
			y1 = p.y + 48, -- 5296
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 5297
			label = "立起的木楔掩体", -- 5298
			id = wid, -- 5299
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 5300
		} -- 5300
		inv.wedge = inv.wedge - 1 -- 5302
		self:flashSet( -- 5303
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 5303
			1.2 -- 5303
		) -- 5303
		self:log("立木楔掩体") -- 5304
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 5305
		return true -- 5306
	end -- 5306
	if action.kind == "shield" then -- 5306
		local p = self.player -- 5309
		local shHp = 1 + self:talentRank("salvage") -- 5310
		self.bracedShield = { -- 5311
			x = p.x + p.facing * 26, -- 5311
			y = p.y, -- 5311
			w = 30, -- 5311
			h = 64, -- 5311
			hp = shHp -- 5311
		} -- 5311
		local ____self_boxes_156 = self.boxes -- 5311
		____self_boxes_156[#____self_boxes_156 + 1] = { -- 5312
			x0 = self.bracedShield.x - 15, -- 5313
			x1 = self.bracedShield.x + 15, -- 5313
			y0 = p.y, -- 5314
			y1 = p.y + 64, -- 5314
			depth = {min = -46, max = 46}, -- 5314
			label = "架起的残盾", -- 5314
			id = "braced_shield", -- 5314
			soft = true -- 5315
		} -- 5315
		inv.shield = inv.shield - 1 -- 5317
		self:flashSet( -- 5318
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 5318
			1.2 -- 5318
		) -- 5318
		self:log("架残盾") -- 5319
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 5320
		return true -- 5321
	end -- 5321
	if action.kind == "pass" then -- 5321
		inv.pass = inv.pass - 1 -- 5324
		self.run.joined = true -- 5325
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 5326
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 5327
		return true -- 5328
	end -- 5328
	return false -- 5330
end -- 5262
function Play.prototype.findWedgeTarget(self) -- 5334
	local best = nil -- 5335
	local bestD = 0 -- 5336
	local i = 0 -- 5337
	do -- 5337
		i = 0 -- 5338
		while i < #self.boxes do -- 5338
			do -- 5338
				local b = self.boxes[i + 1] -- 5339
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 5339
					goto __continue856 -- 5341
				end -- 5341
				local ____temp_159 = b.id ~= nil -- 5343
				if ____temp_159 then -- 5343
					local ____opt_157 = self.run.props[b.id] -- 5343
					____temp_159 = (____opt_157 and ____opt_157.wedge) == true -- 5343
				end -- 5343
				if ____temp_159 then -- 5343
					goto __continue856 -- 5344
				end -- 5344
				if not self:nearBox(b, 26) then -- 5344
					goto __continue856 -- 5347
				end -- 5347
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 5349
				if best == nil or d < bestD then -- 5349
					best = b -- 5351
					bestD = d -- 5352
				end -- 5352
			end -- 5352
			::__continue856:: -- 5352
			i = i + 1 -- 5338
		end -- 5338
	end -- 5338
	return best -- 5355
end -- 5334
function Play.prototype.stepCraft(self, input) -- 5363
	local inv = self.run.inventory -- 5364
	local required = math.max( -- 5365
		6, -- 5365
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5365
	) -- 5365
	if self.craftT > 0 then -- 5365
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 5365
			self.craftT = 0 -- 5369
			self:flashSet("制作中断", 0.8) -- 5370
			return true -- 5371
		end -- 5371
		self.craftT = self.craftT + 1 -- 5373
		if self.craftT >= required then -- 5373
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 5373
				inv.scrap = inv.scrap - 1 -- 5376
				inv.wedge = inv.wedge + 1 -- 5377
				self:flashSet("制得木楔", 1.2) -- 5378
				self:log("制木楔") -- 5379
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 5380
			end -- 5380
			self.craftT = 0 -- 5382
		end -- 5382
		return true -- 5384
	end -- 5384
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 5384
		self.craftT = 1 -- 5387
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 5388
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 5389
		return true -- 5390
	end -- 5390
	return false -- 5392
end -- 5363
function Play.prototype.nearBox(self, b, reach) -- 5395
	local p = self.player -- 5396
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 5397
end -- 5395
function Play.prototype.nearbyCampaignMechanism(self) -- 5403
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 5403
		return nil -- 5404
	end -- 5404
	local p = self.player -- 5405
	local best = nil -- 5406
	local bestD = 1000000000 -- 5407
	local i = 0 -- 5408
	do -- 5408
		i = 0 -- 5409
		while i < #self.boxes do -- 5409
			do -- 5409
				local b = self.boxes[i + 1] -- 5410
				if b.interact == nil or b.broken == true or b.hidden == true then -- 5410
					goto __continue871 -- 5412
				end -- 5412
				if not self:nearBox(b, b.interact.reach or 27) then -- 5412
					goto __continue871 -- 5415
				end -- 5415
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 5417
				if d < bestD then -- 5417
					bestD = d -- 5419
					best = b -- 5420
				end -- 5420
			end -- 5420
			::__continue871:: -- 5420
			i = i + 1 -- 5409
		end -- 5409
	end -- 5409
	return best -- 5423
end -- 5403
function Play.prototype.stepCampaign(self, dt, input) -- 5427
	local wr = self.room -- 5428
	local p = self.player -- 5429
	if self.reloadT > 0 then -- 5429
		self.reloadT = self.reloadT - 1 -- 5431
	end -- 5431
	if self.bracedShield ~= nil then -- 5431
		self.bracedShield.x = p.x + p.facing * 26 -- 5435
		self.bracedShield.y = p.y -- 5436
		local shBox = __TS__ArrayFind( -- 5437
			self.boxes, -- 5437
			function(____, b) return b.id == "braced_shield" end -- 5437
		) -- 5437
		if shBox ~= nil then -- 5437
			shBox.x0 = self.bracedShield.x - 15 -- 5439
			shBox.x1 = self.bracedShield.x + 15 -- 5440
			shBox.y0 = self.bracedShield.y -- 5441
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 5442
		end -- 5442
	end -- 5442
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5442
		self.run.route = "drygoods" -- 5448
		local ____self_run_162 = self.run -- 5449
		local ____opt_160 = self.run.props.s2_board -- 5449
		____self_run_162.joined = (____opt_160 and ____opt_160.broken) == true -- 5449
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5450
		self:log("转布行线") -- 5451
	end -- 5451
	if wr.key == "north_road" then -- 5451
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5451
			self.northCarryDone = true -- 5456
			self.carryOn = true -- 5457
			self.run.story.carry = true -- 5458
			self:carryPose() -- 5459
			self.checkpoint = 760 -- 5460
			self:captureCheckpoint(760) -- 5461
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5462
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5463
		end -- 5463
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5463
			self.northBenchRestDone = true -- 5466
			self.carryOn = false -- 5467
			self.run.story.carry = false -- 5468
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5469
			self.checkpoint = 2480 -- 5470
			self:captureCheckpoint(2480) -- 5471
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5472
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5473
		end -- 5473
		if input.interact.pressed and self:inCraftBenchReach() then -- 5473
			self:openCraftBench() -- 5476
			return -- 5477
		end -- 5477
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5477
			self.carryOn = true -- 5480
			self.run.story.carry = true -- 5481
			self:carryPose() -- 5482
			self.checkpoint = 3140 -- 5483
			self:captureCheckpoint(3140) -- 5484
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5485
			local ____temp_165 = self.storyRoute == "soldier" -- 5486
			if ____temp_165 then -- 5486
				local ____opt_163 = self.run.story.talents -- 5486
				____temp_165 = (____opt_163 and ____opt_163.deferred) == true -- 5486
			end -- 5486
			if ____temp_165 then -- 5486
				self:triggerDeferredEscort3Draft() -- 5487
			end -- 5487
		end -- 5487
	end -- 5487
	if wr.key == "escort3" then -- 5487
		if input.interact.pressed and self:inCraftBenchReach() then -- 5487
			self:openCraftBench() -- 5493
			return -- 5494
		end -- 5494
		local ____temp_168 = self.storyRoute == "soldier" -- 5496
		if ____temp_168 then -- 5496
			local ____opt_166 = self.run.story.talents -- 5496
			____temp_168 = (____opt_166 and ____opt_166.deferred) == true -- 5496
		end -- 5496
		if ____temp_168 and p.x >= wr.minX + 940 then -- 5496
			self:triggerDeferredEscort3Draft() -- 5497
		end -- 5497
	end -- 5497
	local i = 0 -- 5501
	do -- 5501
		i = 0 -- 5502
		while i < #self.pickups do -- 5502
			do -- 5502
				local pk = self.pickups[i + 1] -- 5503
				if self.run.taken[pk.id] == true then -- 5503
					goto __continue891 -- 5505
				end -- 5505
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5507
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5508
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5508
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5510
					goto __continue891 -- 5511
				end -- 5511
				if not self:addItem(pk.kind) then -- 5511
					if not self.rejectedPickupsInReach[pk.id] then -- 5511
						self.rejectedPickupsInReach[pk.id] = true -- 5516
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5517
						self:log("满包拒绝 " .. pk.kind) -- 5518
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5519
					end -- 5519
					goto __continue891 -- 5521
				end -- 5521
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5523
				self.run.taken[pk.id] = true -- 5524
				self:flashSet("拾取 " .. pk.label, 1) -- 5525
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5526
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5527
			end -- 5527
			::__continue891:: -- 5527
			i = i + 1 -- 5502
		end -- 5502
	end -- 5502
	self.calmConsumed = false -- 5530
	local ____temp_174 = self.partner.alive and self.run.joined -- 5531
	if ____temp_174 then -- 5531
		local ____opt_169 = self.room.campaign -- 5531
		local ____temp_173 = (____opt_169 and ____opt_169.chapter) == "S" -- 5532
		if not ____temp_173 then -- 5532
			local ____opt_171 = self.room.campaign -- 5532
			____temp_173 = (____opt_171 and ____opt_171.chapter) == "C" -- 5532
		end -- 5532
		____temp_174 = ____temp_173 -- 5531
	end -- 5531
	if ____temp_174 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5531
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5534
		local hadK1 = self.escort.knock1 -- 5535
		local hadK2 = self.escort.knock2 -- 5536
		self.calmConsumed = self.escort:update( -- 5537
			input, -- 5537
			p.x, -- 5537
			p.facing, -- 5537
			self.partner.x, -- 5537
			dist -- 5537
		) -- 5537
		if not hadK1 and self.escort.knock1 then -- 5537
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5539
		end -- 5539
		if not hadK2 and self.escort.knock2 then -- 5539
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5542
		end -- 5542
		self.partner.crouch = self.escort.crouchPose -- 5544
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5545
	end -- 5545
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5547
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5547
		self:campaignInteract() -- 5549
	end -- 5549
	self:stepCampaignCart(dt, input) -- 5551
	self:stepCampaignGoal() -- 5552
	self:campaignCheckpoint() -- 5553
end -- 5427
function Play.prototype.campaignCheckpoint(self) -- 5557
	local i = 0 -- 5558
	do -- 5558
		i = 0 -- 5559
		while i < #self.room.marks do -- 5559
			do -- 5559
				local m = self.room.marks[i + 1] -- 5560
				if m.kind ~= 0 then -- 5560
					goto __continue902 -- 5562
				end -- 5562
				local dx = self.player.x - m.x -- 5564
				local dy = self.player.y - m.y -- 5565
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5565
					self.checkpoint = m.x -- 5567
					self:captureCheckpoint(m.x) -- 5568
					self:flashSet("检查点", 1) -- 5569
				end -- 5569
			end -- 5569
			::__continue902:: -- 5569
			i = i + 1 -- 5559
		end -- 5559
	end -- 5559
end -- 5557
function Play.prototype.campaignInteract(self) -- 5575
	local b = self:nearbyCampaignMechanism() -- 5576
	if b ~= nil then -- 5576
		self:useInteract(b) -- 5578
		return -- 5579
	end -- 5579
	if self:useTacticalItem() then -- 5579
		return -- 5582
	end -- 5582
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5584
end -- 5575
function Play.prototype.useInteract(self, b) -- 5587
	local kind = b.interact == nil and "" or b.interact.kind -- 5588
	local wr = self.room -- 5589
	if kind == "open_board" then -- 5589
		b.broken = true -- 5591
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5592
		for ____, cover in ipairs(self.boxes) do -- 5593
			if cover.id == "s2_board_cover" then -- 5593
				cover.broken = false -- 5595
				cover.hidden = false -- 5596
			end -- 5596
		end -- 5596
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5599
		self.run.joined = true -- 5600
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5601
		self:log("放下窗板") -- 5602
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5603
		return -- 5604
	end -- 5604
	if kind == "lower_curtain" then -- 5604
		for ____, curtain in ipairs(self.boxes) do -- 5607
			if curtain.id == "c2_curtain" then -- 5607
				curtain.broken = false -- 5609
				curtain.hidden = false -- 5610
			end -- 5610
		end -- 5610
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5613
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5614
		self:log("放下木帘") -- 5615
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5616
		return -- 5617
	end -- 5617
	if kind == "raise_latch" then -- 5617
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5620
		if isGranaryLatch and not self.cartDocked then -- 5620
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5622
			return -- 5623
		end -- 5623
		b.broken = true -- 5625
		self.objectiveDone = true -- 5626
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5626
			self.run.c1Latch = true -- 5629
			self.run.joined = true -- 5630
			for ____, door in ipairs(self.boxes) do -- 5631
				if door.id == "c1_door" then -- 5631
					door.broken = true -- 5633
				end -- 5633
			end -- 5633
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5636
		else -- 5636
			self.run.c2Latch = true -- 5638
			self.run.joined = true -- 5639
			for ____, door in ipairs(self.boxes) do -- 5640
				if door.id == "c2_gate_door" then -- 5640
					door.broken = true -- 5642
				end -- 5642
			end -- 5642
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5645
		end -- 5645
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5647
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5648
		self:log("抬闩") -- 5649
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5650
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5651
	end -- 5651
end -- 5587
function Play.prototype.stepCampaignCart(self, dt, input) -- 5656
	local wr = self.room -- 5657
	local c = wr.cart -- 5658
	if c.bodyW <= 0 then -- 5658
		return -- 5660
	end -- 5660
	local p = self.player -- 5662
	local handleX = self.cartAxle + c.handleOffset -- 5663
	if not self.gripping then -- 5663
		local ____temp_175 -- 5665
		if wr.key == "city_night" then -- 5665
			____temp_175 = self.run.c2Latch == true -- 5665
		else -- 5665
			____temp_175 = self.objectiveDone -- 5665
		end -- 5665
		local cartBlocked = ____temp_175 -- 5665
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5665
			self.gripping = true -- 5668
			self:flashSet("握住车柄 · 往右推车", 1) -- 5669
		end -- 5669
		return -- 5671
	end -- 5671
	if input.interact.pressed then -- 5671
		self.gripping = false -- 5674
		self:flashSet("松手", 0.5) -- 5675
		return -- 5676
	end -- 5676
	if not self.cartDocked then -- 5676
		if input.moveX ~= 0 and not self:stuckCart() then -- 5676
			self.cartAxle = math.max( -- 5680
				c.startX, -- 5680
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5680
			) -- 5680
		end -- 5680
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5680
			self.cartExposed = true -- 5685
			local gun = nil -- 5686
			local gi = 0 -- 5687
			do -- 5687
				gi = 0 -- 5688
				while gi < #self.enemies do -- 5688
					local e = self.enemies[gi + 1] -- 5689
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5689
						gun = e -- 5691
						break -- 5692
					end -- 5692
					gi = gi + 1 -- 5688
				end -- 5688
			end -- 5688
			if gun ~= nil then -- 5688
				self:campaignEnemyFire(gun) -- 5696
			end -- 5696
		end -- 5696
		p.x = self.cartAxle + c.handleOffset -- 5699
		p.y = c.baseY -- 5700
		p.depth = c.depth or 0 -- 5701
		p.vx = 0 -- 5702
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5702
			self.cartAxle = c.endX -- 5704
			self.cartDocked = true -- 5705
			self.gripping = false -- 5706
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5707
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5708
			self:flashSet("车轮入窝", 1.2) -- 5709
			self:log("车轮入窝") -- 5710
		end -- 5710
	end -- 5710
end -- 5656
function Play.prototype.stuckCart(self) -- 5716
	local i = 0 -- 5717
	do -- 5717
		i = 0 -- 5718
		while i < #self.boxes do -- 5718
			do -- 5718
				local b = self.boxes[i + 1] -- 5719
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5719
					goto __continue942 -- 5721
				end -- 5721
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5723
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5723
					return true -- 5725
				end -- 5725
			end -- 5725
			::__continue942:: -- 5725
			i = i + 1 -- 5718
		end -- 5718
	end -- 5718
	return false -- 5728
end -- 5716
function Play.prototype.stepCampaignGoal(self) -- 5732
	local wr = self.room -- 5733
	local c = wr.campaign -- 5734
	if c == nil then -- 5734
		return -- 5736
	end -- 5736
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5736
		self.objectiveDone = true -- 5739
	end -- 5739
	if c.goal == "reach_exit" then -- 5739
		self.objectiveDone = true -- 5742
	end -- 5742
	if not self.objectiveDone then -- 5742
		return -- 5745
	end -- 5745
	local p = self.player -- 5747
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5748
	if p.x < c.exitX then -- 5748
		return -- 5750
	end -- 5750
	if not partnerOk then -- 5750
		if self.flash == "" then -- 5750
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5754
		end -- 5754
		return -- 5756
	end -- 5756
	if self.run.story.segments[wr.key] ~= true then -- 5756
		self.run.story.segments[wr.key] = true -- 5760
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5761
	end -- 5761
	if wr.key == "escort5" or wr.key == "north_road" then -- 5761
		self.run.story.segments.escort5 = true -- 5765
		self.escortDone = true -- 5766
		self.run.story.escortDone = true -- 5767
	end -- 5767
	if c.next ~= nil and c.next ~= "" then -- 5767
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5770
		self:flashSet("过关 · " .. c.next, 1.2) -- 5771
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5771
		self:requestRoom("gate", "军粮棚出口") -- 5774
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5775
	elseif not self.run.finished then -- 5775
		self.run.finished = true -- 5777
		self:flashSet( -- 5778
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5778
			2 -- 5778
		) -- 5778
		self:log("军粮棚清完 · 回城门") -- 5779
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5780
	end -- 5780
end -- 5732
function Play.prototype.stepCampaignPartner(self, dt) -- 5785
	local a = self.partner -- 5786
	local wr = self.room -- 5787
	local cp = wr.companion -- 5788
	if not a.alive then -- 5788
		return -- 5790
	end -- 5790
	local p = self.player -- 5792
	if self.craftBench.active then -- 5792
		a.vx = 0 -- 5795
		a.depthSpeed = 0 -- 5796
		return -- 5797
	end -- 5797
	if self.escort.stopped then -- 5797
		a.vx = 0 -- 5801
		a.depthSpeed = 0 -- 5802
		a.crouch = true -- 5803
		a.h = CHILD_CROUCH_H -- 5804
		resetNavState(self.partnerNav) -- 5805
		self:fallY(a, dt) -- 5806
		return -- 5807
	end -- 5807
	local wait = false -- 5809
	local followFace = self:updatePartnerFollowFacing(dt) -- 5810
	local targetX = cp == nil and p.x - 70 or p.x - followFace * 70 -- 5811
	local targetDepth = p.depth -- 5812
	if self.run.joined == false then -- 5812
		wait = true -- 5814
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5815
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5816
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5816
		wait = true -- 5818
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5819
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5820
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5820
		wait = true -- 5822
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5823
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5824
	end -- 5824
	local bypass = cp and cp.groundBypass -- 5826
	if bypass ~= nil then -- 5826
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5826
			targetX = math.min( -- 5830
				targetX, -- 5830
				math.max(a.x, p.x - 52) -- 5830
			) -- 5830
		end -- 5830
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5832
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5835
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5836
		local lastDepth = a.depth -- 5837
		local lastX = a.x -- 5838
		a.h = CHILD_H -- 5839
		a.crouch = false -- 5840
		self:slideDepth( -- 5841
			a, -- 5841
			math.max( -- 5841
				-depthStep, -- 5841
				math.min(depthStep, walkDepth - lastDepth) -- 5841
			) -- 5841
		) -- 5841
		local dx = targetX - a.x -- 5842
		if math.abs(dx) > (wait and 18 or 74) then -- 5842
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5844
			a.facing = dx > 0 and 1 or -1 -- 5845
			self:slideX( -- 5846
				a, -- 5846
				a.facing * math.min( -- 5846
					math.abs(dx), -- 5846
					speed * dt -- 5846
				) -- 5846
			) -- 5846
		end -- 5846
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5848
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5849
		self:fallY(a, dt) -- 5850
		return -- 5851
	end -- 5851
	local world = self:npcNavWorld(false) -- 5853
	local stopTol = wait and 18 or 74 -- 5854
	local goalX = targetX -- 5855
	local goalDepth = targetDepth -- 5856
	if not wait then -- 5856
		local safe = projectSafeTarget( -- 5858
			world, -- 5858
			targetX, -- 5858
			targetDepth, -- 5858
			p.x, -- 5858
			p.depth, -- 5858
			a.y, -- 5858
			a.w, -- 5858
			CHILD_H, -- 5858
			ACTOR_DEPTH_HALF -- 5858
		) -- 5858
		goalX = safe.x -- 5859
		goalDepth = safe.depth -- 5860
	end -- 5860
	local dx = goalX - a.x -- 5862
	local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5863
	local res = stepNpcNav25D(world, { -- 5864
		x = a.x, -- 5865
		y = a.y, -- 5866
		depth = a.depth, -- 5867
		w = a.w, -- 5868
		h = CHILD_H, -- 5869
		halfD = ACTOR_DEPTH_HALF, -- 5870
		targetX = goalX, -- 5871
		targetDepth = goalDepth, -- 5872
		moveSpeed = speed, -- 5873
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 5874
		dt = dt, -- 5875
		arriveX = stopTol, -- 5876
		arriveDepth = 2, -- 5877
		jumpableMaxH = 44, -- 5878
		allowJumpBlocked = true, -- 5879
		probeDist = 28, -- 5880
		stuckThreshold = 18 -- 5881
	}, self.partnerNav) -- 5881
	a.x = res.x -- 5883
	a.depth = res.depth -- 5884
	a.vx = res.vx -- 5885
	a.depthSpeed = res.depthSpeed -- 5886
	if res.movedDirX ~= 0 then -- 5886
		a.facing = res.movedDirX -- 5888
	end -- 5888
	if res.canJumpBlocker and a.onGround then -- 5888
		a.vy = CHILD_JUMP -- 5891
		a.onGround = false -- 5892
	end -- 5892
	self.partnerStuck = self.partnerNav.stuckTicks * dt -- 5894
	self.partnerLaneHold = 0 -- 5895
	a.h = CHILD_H -- 5896
	a.crouch = false -- 5897
	self:fallY(a, dt) -- 5898
end -- 5785
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5902
	local p = self.player -- 5903
	local i = 0 -- 5904
	do -- 5904
		i = 0 -- 5905
		while i < #self.enemies and not self.escortFailed do -- 5905
			do -- 5905
				local e = self.enemies[i + 1] -- 5906
				if e.kind == "target" then -- 5906
					if not e.alive then -- 5906
						if e.hitT > 0 then -- 5906
							e.hitT = e.hitT - dt -- 5911
						end -- 5911
						if e.hitT <= 0 then -- 5911
							e.alive = true -- 5914
							e.hitT = 0 -- 5915
						end -- 5915
					end -- 5915
					goto __continue973 -- 5918
				end -- 5918
				if not e.alive then -- 5918
					e.vx = 0 -- 5921
					e.depthSpeed = 0 -- 5922
					e.knockVx = 0 -- 5923
					goto __continue973 -- 5924
				end -- 5924
				if e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 5924
					local kw = self:npcNavWorld(true) -- 5928
					local resK = moveNpcX( -- 5929
						kw, -- 5929
						e.x, -- 5929
						e.y, -- 5929
						e.depth or 0, -- 5929
						e.w, -- 5929
						e.h, -- 5929
						ACTOR_DEPTH_HALF, -- 5929
						e.knockVx * dt -- 5929
					) -- 5929
					e.x = resK.x -- 5930
					e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 5931
					if math.abs(e.knockVx) <= 4 then -- 5931
						e.knockVx = 0 -- 5933
					end -- 5933
				end -- 5933
				if e.kind == "breaker" then -- 5933
					self:stepBreaker(e, dt) -- 5937
					goto __continue973 -- 5938
				end -- 5938
				if e.kind == "shield" then -- 5938
					self:stepShield(e, dt, input) -- 5941
					goto __continue973 -- 5942
				end -- 5942
				e.vx = 0 -- 5944
				e.depthSpeed = 0 -- 5945
				local dx = e.x - p.x -- 5947
				if not e.awake then -- 5947
					if math.abs(dx) > 520 then -- 5947
						goto __continue973 -- 5950
					end -- 5950
					e.awake = true -- 5952
					e.fireCd = 48 -- 5953
					goto __continue973 -- 5954
				end -- 5954
				if math.abs(dx) > 10 then -- 5954
					e.facing = p.x >= e.x and 1 or -1 -- 5957
				end -- 5957
				if math.abs(dx) > ENEMY_RANGE then -- 5957
					goto __continue973 -- 5960
				end -- 5960
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5960
					goto __continue973 -- 5965
				end -- 5965
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5965
					goto __continue973 -- 5968
				end -- 5968
				if self:blockedShot(e, p) then -- 5968
					if e.warnT > 0 then -- 5968
						e.warnT = 0 -- 5974
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5975
					end -- 5975
					goto __continue973 -- 5977
				end -- 5977
				if e.warnT > 0 then -- 5977
					e.warnT = e.warnT - 1 -- 5980
					if e.warnT <= 0 then -- 5980
						self:campaignEnemyFire(e) -- 5982
					end -- 5982
				elseif e.fireCd > 0 then -- 5982
					e.fireCd = e.fireCd - 1 -- 5985
					if e.fireCd <= 0 then -- 5985
						e.warnT = WARN_TICKS -- 5987
					end -- 5987
				else -- 5987
					e.fireCd = 40 -- 5990
				end -- 5990
			end -- 5990
			::__continue973:: -- 5990
			i = i + 1 -- 5905
		end -- 5905
	end -- 5905
	if not self.escortFailed then -- 5905
		self:applyMeleeEnemySeparation(dt) -- 5994
	end -- 5994
end -- 5902
function Play.prototype.blockedShot(self, e, p) -- 5999
	local eDepth = e.depth or 0 -- 6000
	local ex = e.x -- 6001
	local ey = e.y + e.h * 0.62 -- 6003
	local px = p.x -- 6004
	local py = p.y + p.h * 0.55 -- 6005
	local dx = px - ex -- 6006
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 6007
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 6008
	if len < 0.01 then -- 6008
		return false -- 6010
	end -- 6010
	local ray = { -- 6014
		x = ex, -- 6015
		y = ey, -- 6015
		dx = dx / len, -- 6016
		dy = (py - ey) / len, -- 6016
		depth = eDepth, -- 6017
		dDepth = (p.depth - eDepth) / len -- 6017
	} -- 6017
	local best = -1 -- 6019
	local j = 0 -- 6020
	do -- 6020
		j = 0 -- 6021
		while j < #self.boxes do -- 6021
			do -- 6021
				local b = self.boxes[j + 1] -- 6022
				if b.broken == true or b.passable == true or b.hidden == true then -- 6022
					goto __continue1000 -- 6024
				end -- 6024
				if b.id == "braced_shield" then -- 6024
					goto __continue1000 -- 6029
				end -- 6029
				local t = hitBox(ray, b) -- 6031
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 6031
					best = t -- 6035
				end -- 6035
			end -- 6035
			::__continue1000:: -- 6035
			j = j + 1 -- 6021
		end -- 6021
	end -- 6021
	return best >= 0 -- 6038
end -- 5999
function Play.prototype.campaignEnemyFire(self, e) -- 6041
	local p = self.player -- 6042
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 6043
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 6043
		local ____self_bracedShield_180, ____hp_181 = self.bracedShield, "hp" -- 6043
		____self_bracedShield_180[____hp_181] = ____self_bracedShield_180[____hp_181] - 1 -- 6045
		if self.bracedShield.hp <= 0 then -- 6045
			self.boxes = __TS__ArrayFilter( -- 6047
				self.boxes, -- 6047
				function(____, b) return b.id ~= "braced_shield" end -- 6047
			) -- 6047
			self.bracedShield = nil -- 6048
			self:flashSet("残盾碎 · 挡下一发", 1) -- 6049
		else -- 6049
			self:flashSet( -- 6051
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 6051
				1 -- 6051
			) -- 6051
		end -- 6051
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 6053
		return -- 6054
	end -- 6054
	if self:blockedShot(e, p) then -- 6054
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6057
		return -- 6058
	end -- 6058
	local cover = self:blockedByCover(e, p) -- 6060
	if cover ~= nil and self.coverHug then -- 6060
		self.coveredFlash = 0.5 -- 6062
		self:flashSet("掩体挡下", 0.6) -- 6063
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6064
		return -- 6069
	end -- 6069
	if self.invulnT > 0 then -- 6069
		return -- 6072
	end -- 6072
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6074
	self.craftT = 0 -- 6075
	self.hp = self.hp - 1 -- 6076
	self:emit("actorHit", { -- 6077
		target = "player", -- 6077
		amount = 1, -- 6077
		hp = self.hp, -- 6077
		maxHp = self.maxHp, -- 6077
		enemyX = e.x -- 6077
	}) -- 6077
	self:flashSet( -- 6078
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6078
		0.8 -- 6078
	) -- 6078
	if self.hp <= 0 then -- 6078
		self:campaignFailed() -- 6080
	end -- 6080
end -- 6041
function Play.prototype.stepShield(self, e, dt, input) -- 6085
	local p = self.player -- 6086
	local dx = p.x - e.x -- 6087
	local adx = math.abs(dx) -- 6088
	local world = self:npcNavWorld(true) -- 6089
	if e.nav == nil then -- 6089
		e.nav = createNavState() -- 6091
	end -- 6091
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 6095
	if e.awake ~= true then -- 6095
		if adx < 540 and not hasFullWidthBarrierBetween( -- 6095
			world, -- 6099
			e.x, -- 6099
			p.x, -- 6099
			e.y, -- 6099
			e.h, -- 6099
			ACTOR_DEPTH_HALF -- 6099
		) then -- 6099
			e.awake = true -- 6100
		else -- 6100
			e.vx = 0 -- 6102
			e.depthSpeed = 0 -- 6103
			if adx > 10 then -- 6103
				e.facing = dx > 0 and 1 or -1 -- 6105
			end -- 6105
			return -- 6107
		end -- 6107
	end -- 6107
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6107
		e.vx = 0 -- 6113
		e.depthSpeed = 0 -- 6114
		return -- 6115
	end -- 6115
	local phase = e.attackPhase or "none" -- 6118
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 6119
	local sameHeight = math.abs(p.y - e.y) <= 44 -- 6120
	if phase == "windup" then -- 6120
		e.vx = 0 -- 6124
		e.depthSpeed = 0 -- 6125
		if adx > 8 then -- 6125
			e.facing = dx > 0 and 1 or -1 -- 6127
		end -- 6127
		e.warnT = math.max(0, e.warnT - 1) -- 6129
		if e.warnT <= 0 then -- 6129
			local inHit = math.abs(p.x - e.x) <= 56 and math.abs((e.depth or 0) - p.depth) <= 24 and math.abs(p.y - e.y) <= 44 -- 6131
			if inHit then -- 6131
				local fromFront = (e.x - p.x) * p.facing > 0 -- 6136
				local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 6137
				if not rollDodges and self.invulnT <= 0 then -- 6137
					self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6139
					self.craftT = 0 -- 6140
					self.hp = self.hp - 1 -- 6141
					self:emit("actorHit", { -- 6142
						target = "player", -- 6142
						amount = 1, -- 6142
						hp = self.hp, -- 6142
						maxHp = self.maxHp, -- 6142
						enemyX = e.x -- 6142
					}) -- 6142
					self:flashSet( -- 6143
						(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6143
						0.8 -- 6143
					) -- 6143
					if self.hp <= 0 then -- 6143
						self:campaignFailed() -- 6145
						return -- 6146
					end -- 6146
				end -- 6146
			end -- 6146
			e.attackPhase = "recover" -- 6150
			e.swingT = 54 -- 6151
		end -- 6151
		return -- 6153
	end -- 6153
	if phase == "recover" then -- 6153
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6157
		if e.swingT <= 0 then -- 6157
			e.attackPhase = "none" -- 6159
		end -- 6159
		if (e.swingT or 0) > 40 then -- 6159
			e.vx = 0 -- 6163
			e.depthSpeed = 0 -- 6164
			return -- 6165
		end -- 6165
	elseif (e.swingT or 0) > 0 then -- 6165
		e.swingT = (e.swingT or 0) - 1 -- 6168
	end -- 6168
	if adx <= 46 and sameLane and sameHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6168
		e.attackPhase = "windup" -- 6173
		e.warnT = 16 -- 6174
		e.swingT = 0 -- 6175
		e.vx = 0 -- 6176
		e.depthSpeed = 0 -- 6177
		if adx > 4 then -- 6177
			e.facing = dx > 0 and 1 or -1 -- 6179
		end -- 6179
		resetNavState(e.nav) -- 6181
		return -- 6182
	end -- 6182
	local standSide = dx >= 0 and -1 or 1 -- 6186
	local goalX = p.x + standSide * 38 -- 6187
	local goalDepth = guardLane and (e.depth or 0) or p.depth -- 6188
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6189
	local res = stepNpcNav25D(world, { -- 6190
		x = e.x, -- 6191
		y = e.y, -- 6192
		depth = e.depth or 0, -- 6193
		w = e.w, -- 6194
		h = e.h, -- 6195
		halfD = ACTOR_DEPTH_HALF, -- 6196
		targetX = goalX, -- 6197
		targetDepth = goalDepth, -- 6198
		moveSpeed = 60 * moveMul, -- 6199
		depthSpeed = 48 * moveMul, -- 6200
		dt = dt, -- 6201
		arriveX = 6, -- 6202
		arriveDepth = 10, -- 6203
		lockDepth = guardLane, -- 6204
		jumpableMaxH = 0, -- 6205
		probeDist = 26, -- 6206
		stuckThreshold = 18, -- 6207
		normalizeDiagonal = true -- 6208
	}, e.nav) -- 6208
	e.x = res.x -- 6211
	e.depth = res.depth -- 6212
	e.vx = res.vx -- 6213
	e.depthSpeed = res.depthSpeed -- 6214
	if res.movedDirX ~= 0 then -- 6214
		e.facing = res.movedDirX -- 6216
	elseif adx > 10 then -- 6216
		e.facing = dx > 0 and 1 or -1 -- 6218
	end -- 6218
end -- 6085
function Play.prototype.stepBreaker(self, e, dt) -- 6223
	local p = self.player -- 6224
	local world = self:npcNavWorld(true) -- 6225
	if e.nav == nil then -- 6225
		e.nav = createNavState() -- 6227
	end -- 6227
	if e.awake ~= true then -- 6227
		if math.abs(p.x - e.x) < 560 and not hasFullWidthBarrierBetween( -- 6227
			world, -- 6230
			e.x, -- 6230
			p.x, -- 6230
			e.y, -- 6230
			e.h, -- 6230
			ACTOR_DEPTH_HALF -- 6230
		) then -- 6230
			e.awake = true -- 6231
		else -- 6231
			e.vx = 0 -- 6233
			e.depthSpeed = 0 -- 6234
			if math.abs(p.x - e.x) > 10 then -- 6234
				e.facing = p.x >= e.x and 1 or -1 -- 6236
			end -- 6236
			return -- 6238
		end -- 6238
	end -- 6238
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6238
		e.vx = 0 -- 6243
		e.depthSpeed = 0 -- 6244
		return -- 6245
	end -- 6245
	local target = nil -- 6249
	local bestD = 1000000000 -- 6250
	local i = 0 -- 6251
	do -- 6251
		i = 0 -- 6252
		while i < #self.boxes do -- 6252
			do -- 6252
				local b = self.boxes[i + 1] -- 6253
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 6253
					goto __continue1042 -- 6255
				end -- 6255
				local cx = (b.x0 + b.x1) * 0.5 -- 6257
				local d = math.abs(cx - e.x) -- 6258
				if d > 680 or math.abs(cx - p.x) > 720 then -- 6258
					goto __continue1042 -- 6260
				end -- 6260
				if hasFullWidthBarrierBetween( -- 6260
					world, -- 6262
					e.x, -- 6262
					cx, -- 6262
					e.y, -- 6262
					e.h, -- 6262
					ACTOR_DEPTH_HALF, -- 6262
					0, -- 6262
					b -- 6262
				) then -- 6262
					goto __continue1042 -- 6263
				end -- 6263
				if d < bestD then -- 6263
					bestD = d -- 6266
					target = b -- 6267
				end -- 6267
			end -- 6267
			::__continue1042:: -- 6267
			i = i + 1 -- 6252
		end -- 6252
	end -- 6252
	local phase = e.attackPhase or "none" -- 6271
	if phase == "windup" then -- 6271
		e.vx = 0 -- 6274
		e.depthSpeed = 0 -- 6275
		e.warnT = math.max(0, e.warnT - 1) -- 6276
		if e.warnT <= 0 then -- 6276
			local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6278
			local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6279
			local targetReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 42 or 60 -- 6282
			if target ~= nil and math.abs(targetCx - e.x) <= targetReachX and math.abs((e.depth or 0) - targetDepth) <= 26 then -- 6282
				self:damageProp(target, 2) -- 6284
			elseif math.abs(p.x - e.x) <= 60 and math.abs((e.depth or 0) - p.depth) <= 26 and math.abs(p.y - e.y) <= 44 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 6284
				self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6290
				self.craftT = 0 -- 6291
				self.hp = self.hp - 1 -- 6292
				self:emit("actorHit", { -- 6293
					target = "player", -- 6293
					amount = 1, -- 6293
					hp = self.hp, -- 6293
					maxHp = self.maxHp, -- 6293
					enemyX = e.x -- 6293
				}) -- 6293
				self:flashSet("破障手近身", 0.8) -- 6294
				if self.hp <= 0 then -- 6294
					self:campaignFailed() -- 6296
					return -- 6297
				end -- 6297
			end -- 6297
			e.attackPhase = "recover" -- 6300
			e.swingT = 46 -- 6301
		end -- 6301
		return -- 6303
	end -- 6303
	if phase == "recover" then -- 6303
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6307
		if e.swingT <= 0 then -- 6307
			e.attackPhase = "none" -- 6309
		end -- 6309
		if (e.swingT or 0) > 24 then -- 6309
			e.vx = 0 -- 6313
			e.depthSpeed = 0 -- 6314
			return -- 6315
		end -- 6315
	elseif (e.swingT or 0) > 0 then -- 6315
		e.swingT = (e.swingT or 0) - 1 -- 6318
	end -- 6318
	local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6321
	local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6322
	local side = e.x >= targetCx and 1 or -1 -- 6325
	local goalX = target ~= nil and (side > 0 and target.x1 + e.w * 0.5 + 4 or target.x0 - e.w * 0.5 - 4) or p.x + side * 38 -- 6326
	local attackReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 36 or 50 -- 6329
	local inAttackX = math.abs(targetCx - e.x) <= attackReachX -- 6330
	local inAttackDepth = math.abs((e.depth or 0) - targetDepth) <= (target ~= nil and 22 or 24) -- 6331
	local inAttackHeight = target ~= nil or math.abs(p.y - e.y) <= 44 -- 6332
	if inAttackX and inAttackDepth and inAttackHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6332
		e.attackPhase = "windup" -- 6335
		e.warnT = 18 -- 6336
		e.swingT = 0 -- 6337
		e.vx = 0 -- 6338
		e.depthSpeed = 0 -- 6339
		if math.abs(targetCx - e.x) > 4 then -- 6339
			e.facing = targetCx >= e.x and 1 or -1 -- 6341
		end -- 6341
		resetNavState(e.nav) -- 6343
		return -- 6344
	end -- 6344
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6347
	local res = stepNpcNav25D(world, { -- 6348
		x = e.x, -- 6349
		y = e.y, -- 6350
		depth = e.depth or 0, -- 6351
		w = e.w, -- 6352
		h = e.h, -- 6353
		halfD = ACTOR_DEPTH_HALF, -- 6354
		targetX = goalX, -- 6355
		targetDepth = targetDepth, -- 6356
		moveSpeed = 48 * moveMul, -- 6357
		depthSpeed = 44 * moveMul, -- 6358
		dt = dt, -- 6359
		arriveX = 8, -- 6360
		arriveDepth = 12, -- 6361
		jumpableMaxH = 0, -- 6362
		probeDist = 26, -- 6363
		stuckThreshold = 18, -- 6364
		ignoreBox = target, -- 6365
		normalizeDiagonal = true -- 6366
	}, e.nav) -- 6366
	e.x = res.x -- 6369
	e.depth = res.depth -- 6370
	e.vx = res.vx -- 6371
	e.depthSpeed = res.depthSpeed -- 6372
	if res.movedDirX ~= 0 then -- 6372
		e.facing = res.movedDirX -- 6374
	elseif math.abs(targetCx - e.x) > 10 then -- 6374
		e.facing = targetCx >= e.x and 1 or -1 -- 6376
	end -- 6376
	if res.blockedX and res.blockerX ~= nil and res.blockerX.breakable ~= nil and res.blockerX.broken ~= true and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6376
		e.attackPhase = "windup" -- 6382
		e.warnT = 18 -- 6383
		e.vx = 0 -- 6384
		e.depthSpeed = 0 -- 6385
		local bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5 -- 6386
		e.facing = bcx >= e.x and 1 or -1 -- 6387
	end -- 6387
end -- 6223
function Play.prototype.applyMeleeEnemySeparation(self, dt) -- 6392
	if dt <= 0 or #self.enemies < 2 then -- 6392
		return -- 6394
	end -- 6394
	local world = self:npcNavWorld(true) -- 6396
	local step = 24 * dt -- 6397
	local i = 0 -- 6398
	local j = 0 -- 6399
	do -- 6399
		i = 0 -- 6400
		while i < #self.enemies do -- 6400
			do -- 6400
				local a = self.enemies[i + 1] -- 6401
				if not a.alive or a.awake ~= true or a.kind ~= "shield" and a.kind ~= "breaker" then -- 6401
					goto __continue1064 -- 6403
				end -- 6403
				if (a.attackPhase or "none") == "windup" then -- 6403
					goto __continue1064 -- 6406
				end -- 6406
				do -- 6406
					j = i + 1 -- 6408
					while j < #self.enemies do -- 6408
						do -- 6408
							local b = self.enemies[j + 1] -- 6409
							if not b.alive or b.awake ~= true or b.kind ~= "shield" and b.kind ~= "breaker" then -- 6409
								goto __continue1068 -- 6411
							end -- 6411
							local dx = b.x - a.x -- 6413
							local dd = (b.depth or 0) - (a.depth or 0) -- 6414
							if math.abs(dx) >= 28 or math.abs(dd) >= 14 then -- 6414
								goto __continue1068 -- 6416
							end -- 6416
							local pushDir = dx >= 0 and 1 or -1 -- 6418
							local aGuard = self.room.key == "c2-granary" and a.kind == "shield" and (a.depth or 0) >= 20 -- 6419
							local bGuard = self.room.key == "c2-granary" and b.kind == "shield" and (b.depth or 0) >= 20 -- 6420
							if not aGuard then -- 6420
								local ra = moveNpcX( -- 6422
									world, -- 6422
									a.x, -- 6422
									a.y, -- 6422
									a.depth or 0, -- 6422
									a.w, -- 6422
									a.h, -- 6422
									ACTOR_DEPTH_HALF, -- 6422
									-pushDir * step -- 6422
								) -- 6422
								a.x = ra.x -- 6423
							end -- 6423
							if not bGuard and (b.attackPhase or "none") ~= "windup" then -- 6423
								local rb = moveNpcX( -- 6426
									world, -- 6426
									b.x, -- 6426
									b.y, -- 6426
									b.depth or 0, -- 6426
									b.w, -- 6426
									b.h, -- 6426
									ACTOR_DEPTH_HALF, -- 6426
									pushDir * step -- 6426
								) -- 6426
								b.x = rb.x -- 6427
							end -- 6427
						end -- 6427
						::__continue1068:: -- 6427
						j = j + 1 -- 6408
					end -- 6408
				end -- 6408
			end -- 6408
			::__continue1064:: -- 6408
			i = i + 1 -- 6400
		end -- 6400
	end -- 6400
end -- 6392
function Play.prototype.applyEnemyKnockback(self, e, deltaX, immediateOnly) -- 6434
	if immediateOnly == nil then -- 6434
		immediateOnly = false -- 6434
	end -- 6434
	if math.abs(deltaX) <= 0.1 then -- 6434
		return -- 6436
	end -- 6436
	local world = self:npcNavWorld(true) -- 6438
	if immediateOnly or not e.alive then -- 6438
		local res = moveNpcX( -- 6440
			world, -- 6440
			e.x, -- 6440
			e.y, -- 6440
			e.depth or 0, -- 6440
			e.w, -- 6440
			e.h, -- 6440
			ACTOR_DEPTH_HALF, -- 6440
			deltaX -- 6440
		) -- 6440
		e.x = res.x -- 6441
		return -- 6442
	end -- 6442
	local sign = deltaX >= 0 and 1 or -1 -- 6444
	local instant = sign * math.min( -- 6445
		12, -- 6445
		math.abs(deltaX) -- 6445
	) -- 6445
	local res = moveNpcX( -- 6446
		world, -- 6446
		e.x, -- 6446
		e.y, -- 6446
		e.depth or 0, -- 6446
		e.w, -- 6446
		e.h, -- 6446
		ACTOR_DEPTH_HALF, -- 6446
		instant -- 6446
	) -- 6446
	e.x = res.x -- 6447
	local remain = deltaX - instant -- 6448
	if not res.blocked and math.abs(remain) > 1 then -- 6448
		e.knockVx = (e.knockVx or 0) + remain * 11 -- 6450
	end -- 6450
	if e.attackPhase == "windup" then -- 6450
		e.attackPhase = "none" -- 6454
		e.warnT = 0 -- 6455
	end -- 6455
	resetNavState(e.nav) -- 6457
end -- 6434
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 6461
	local world = self:npcNavWorld(true) -- 6462
	local res = moveNpcX( -- 6463
		world, -- 6463
		e.x, -- 6463
		e.y, -- 6463
		e.depth or 0, -- 6463
		e.w, -- 6463
		e.h, -- 6463
		ACTOR_DEPTH_HALF, -- 6463
		nextX - e.x -- 6463
	) -- 6463
	return res.blocked -- 6464
end -- 6461
function Play.prototype.campaignFailed(self) -- 6467
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 6467
		local p = self.player -- 6470
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 6471
		self.hp = self.maxHp -- 6474
		self.invulnT = INVULN_RESPAWN_TICKS -- 6475
		self.reloadT = 0 -- 6476
		self:closeReloadPuzzle() -- 6477
		self.gripping = false -- 6478
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 6479
		self:placeActorSafely(p, respawnX, 0, 0) -- 6480
		if not self.carryOn and self.partner.alive then -- 6480
			self:placeActorSafely( -- 6482
				self.partner, -- 6482
				math.max(self.room.minX + 30, respawnX - 46), -- 6482
				0, -- 6482
				0 -- 6482
			) -- 6482
		elseif self.carryOn then -- 6482
			self:carryPose() -- 6484
		end -- 6484
		self.cam.x = p.x -- 6486
		local ei = 0 -- 6487
		do -- 6487
			ei = 0 -- 6488
			while ei < #self.enemies do -- 6488
				do -- 6488
					local e = self.enemies[ei + 1] -- 6489
					if not e.alive or e.x < respawnX - 120 then -- 6489
						goto __continue1084 -- 6491
					end -- 6491
					e.x = e.homeX == nil and e.x or e.homeX -- 6493
					if e.homeDepth ~= nil then -- 6493
						e.depth = e.homeDepth -- 6495
					end -- 6495
					e.vx = 0 -- 6497
					e.depthSpeed = 0 -- 6498
					e.knockVx = 0 -- 6499
					e.attackPhase = "none" -- 6500
					e.warnT = 0 -- 6501
					e.fireCd = 45 -- 6502
					e.swingT = 0 -- 6503
					e.awake = false -- 6504
					resetNavState(e.nav) -- 6505
				end -- 6505
				::__continue1084:: -- 6505
				ei = ei + 1 -- 6488
			end -- 6488
		end -- 6488
		resetNavState(self.partnerNav) -- 6507
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6508
		return -- 6509
	end -- 6509
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 6509
		if self.escortFailed then -- 6509
			return -- 6515
		end -- 6515
		if self.useEscortDeathSummary then -- 6515
			local story = self.run.story -- 6517
			local st = story.talents -- 6518
			local ranksCopy = { -- 6519
				vitality = st and st.ranks.vitality or 0, -- 6520
				guard = st and st.ranks.guard or 0, -- 6521
				stride = st and st.ranks.stride or 0, -- 6522
				focus = st and st.ranks.focus or 0, -- 6523
				push_force = st and st.ranks.push_force or 0, -- 6524
				echo_wide = st and st.ranks.echo_wide or 0, -- 6525
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6526
				salvage = st and st.ranks.salvage or 0 -- 6527
			} -- 6527
			local cleared = 0 -- 6529
			local segKeys = { -- 6530
				"escort1", -- 6530
				"escort2", -- 6530
				"escort3", -- 6530
				"escort4", -- 6530
				"escort5" -- 6530
			} -- 6530
			local si = 0 -- 6531
			do -- 6531
				si = 0 -- 6532
				while si < #segKeys do -- 6532
					if story.segments[segKeys[si + 1]] == true then -- 6532
						cleared = cleared + 1 -- 6534
					end -- 6534
					si = si + 1 -- 6532
				end -- 6532
			end -- 6532
			self.escortFailed = true -- 6537
			self.escortFailedTicks = 0 -- 6538
			self.talentModalActive = false -- 6539
			self.craftBench.active = false -- 6540
			self.reloadT = 0 -- 6541
			self:closeReloadPuzzle() -- 6542
			self.gripping = false -- 6543
			self.escortSummary = { -- 6544
				roomKey = self.room.key, -- 6545
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6546
				seed = st ~= nil and st.randomState or self.run.seed, -- 6547
				equippedWeapon = self.equippedWeapon, -- 6548
				segmentsCleared = cleared, -- 6549
				ranks = ranksCopy -- 6550
			} -- 6550
			self:resetEscortAttempt() -- 6552
			self:flashSet("折返山道 · 重整再赴", 2) -- 6553
			self:log("男主线折返 · 展示小结") -- 6554
			self:emit("campaignFailed", { -- 6555
				room = self.room.key, -- 6556
				hp = 0, -- 6556
				maxHp = self.maxHp, -- 6556
				reset = true, -- 6557
				to = "escort1", -- 6557
				route = self.storyRoute, -- 6557
				summary = true -- 6557
			}) -- 6557
			return -- 6559
		end -- 6559
		self:restartEscortRun() -- 6561
		return -- 6562
	end -- 6562
	local p = self.player -- 6564
	self.hp = self.maxHp -- 6565
	self.invulnT = INVULN_RESPAWN_TICKS -- 6566
	self.reloadT = 0 -- 6567
	self:closeReloadPuzzle() -- 6568
	self.gripping = false -- 6569
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 6570
	self:log("被击倒") -- 6571
	p.x = self.room.minX + 90 -- 6572
	p.y = 0 -- 6573
	p.depth = 0 -- 6574
	p.vx = 0 -- 6575
	p.vy = 0 -- 6576
	p.onGround = true -- 6577
	p.rollT = 0 -- 6578
	self.partner.x = p.x - 50 -- 6579
	self.partner.y = 0 -- 6580
	self.partner.depth = 0 -- 6581
	self.cam.x = p.x -- 6582
	local i = 0 -- 6583
	do -- 6583
		i = 0 -- 6584
		while i < #self.enemies do -- 6584
			do -- 6584
				local e = self.enemies[i + 1] -- 6585
				if not e.alive then -- 6585
					goto __continue1094 -- 6587
				end -- 6587
				e.x = e.homeX == nil and e.x or e.homeX -- 6589
				if e.homeDepth ~= nil then -- 6589
					e.depth = e.homeDepth -- 6591
				end -- 6591
				e.vx = 0 -- 6593
				e.depthSpeed = 0 -- 6594
				e.knockVx = 0 -- 6595
				e.attackPhase = "none" -- 6596
				e.warnT = 0 -- 6597
				e.fireCd = 40 -- 6598
				e.swingT = 0 -- 6599
				e.awake = false -- 6600
				resetNavState(e.nav) -- 6601
			end -- 6601
			::__continue1094:: -- 6601
			i = i + 1 -- 6584
		end -- 6584
	end -- 6584
	resetNavState(self.partnerNav) -- 6603
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6604
end -- 6467
function Play.prototype.isEscortRoom(self) -- 6608
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 6609
end -- 6608
function Play.prototype.confirmEscortRestart(self) -- 6613
	if not self.escortFailed then -- 6613
		return false -- 6615
	end -- 6615
	self:requestRoom("escort1", "男主线失败重开") -- 6617
	return true -- 6618
end -- 6613
function Play.prototype.restartEscortRun(self) -- 6622
	self:resetEscortAttempt() -- 6623
	self:requestRoom("escort1", "男主线失败重开") -- 6624
end -- 6622
function Play.prototype.resetEscortAttempt(self) -- 6632
	local story = self.run.story -- 6633
	local inv = self.run.inventory -- 6634
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 6635
	local nextAttempt = prevAttempt + 1 -- 6636
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 6637
	if vitBonus > 0 then -- 6637
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 6639
		story.maxHp = self.maxHp -- 6640
	end -- 6640
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 6642
	self.hp = self.maxHp -- 6643
	story.hp = self.maxHp -- 6644
	story.cp = nil -- 6645
	self.checkpointSnap = nil -- 6646
	story.carry = false -- 6647
	self.carryOn = false -- 6648
	story.craftedWeapon = "" -- 6649
	self.equippedWeapon = "standard_gun" -- 6650
	story.equippedWeapon = "standard_gun" -- 6651
	story.escortDone = false -- 6652
	self.escortDone = false -- 6653
	story.segments = {} -- 6654
	inv.wood = 0 -- 6655
	inv.bell = 0 -- 6656
	inv.scrap = 0 -- 6657
	inv.wedge = 0 -- 6658
	inv.ammo = 0 -- 6659
	inv.quickbelt = 0 -- 6660
	inv.shield = 0 -- 6661
	inv.pass = 0 -- 6662
	local taken = self.run.taken -- 6663
	local keys = __TS__ObjectKeys(taken) -- 6664
	local i = 0 -- 6665
	do -- 6665
		i = 0 -- 6666
		while i < #keys do -- 6666
			local k = keys[i + 1] -- 6667
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 6667
				__TS__Delete(taken, k) -- 6669
			end -- 6669
			i = i + 1 -- 6666
		end -- 6666
	end -- 6666
	local propKeys = __TS__ObjectKeys(self.run.props) -- 6672
	do -- 6672
		i = 0 -- 6673
		while i < #propKeys do -- 6673
			local pk = propKeys[i + 1] -- 6674
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 6674
				__TS__Delete(self.run.props, pk) -- 6677
			end -- 6677
			i = i + 1 -- 6673
		end -- 6673
	end -- 6673
	self.bracedShield = nil -- 6680
	self.talentModalActive = false -- 6681
	self.run.joined = true -- 6682
	self.reloadT = 0 -- 6683
	self:closeReloadPuzzle() -- 6684
	self.gripping = false -- 6685
	self.sessionDirty = true -- 6686
	self:flashSet( -- 6687
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 6687
		2 -- 6687
	) -- 6687
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 6688
	if not self.useEscortDeathSummary then -- 6688
		self:emit("campaignFailed", { -- 6690
			room = self.room.key, -- 6691
			hp = 0, -- 6691
			maxHp = self.maxHp, -- 6691
			reset = true, -- 6692
			to = "escort1", -- 6692
			route = self.storyRoute, -- 6692
			attempt = nextAttempt -- 6692
		}) -- 6692
	end -- 6692
end -- 6632
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 6698
	local i = 0 -- 6699
	do -- 6699
		i = 0 -- 6700
		while i < #self.enemies do -- 6700
			do -- 6700
				if i == skipIndex then -- 6700
					goto __continue1112 -- 6702
				end -- 6702
				local e = self.enemies[i + 1] -- 6704
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6704
					goto __continue1112 -- 6706
				end -- 6706
				e.awake = true -- 6708
				e.fireCd = math.max(e.fireCd or 0, 150) -- 6709
				e.warnT = 0 -- 6710
			end -- 6710
			::__continue1112:: -- 6710
			i = i + 1 -- 6700
		end -- 6700
	end -- 6700
end -- 6698
function Play.prototype.stepEnemies(self, dt, input) -- 6714
	local i = 0 -- 6715
	do -- 6715
		i = 0 -- 6716
		while i < #self.enemies do -- 6716
			local e = self.enemies[i + 1] -- 6717
			if e.hitT > 0 then -- 6717
				e.hitT = e.hitT - dt -- 6719
			end -- 6719
			i = i + 1 -- 6716
		end -- 6716
	end -- 6716
	if self.coveredFlash > 0 then -- 6716
		self.coveredFlash = self.coveredFlash - dt -- 6723
	end -- 6723
	if self.isCampaign or self:isCityExplore() then -- 6723
		self:stepCampaignEnemies(dt, input) -- 6726
		return -- 6727
	end -- 6727
	local nonCampWorld = self:npcNavWorld(true) -- 6729
	do -- 6729
		i = 0 -- 6730
		while i < #self.enemies do -- 6730
			local e = self.enemies[i + 1] -- 6731
			e.vx = 0 -- 6732
			e.depthSpeed = 0 -- 6733
			if e.alive and e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 6733
				local resK = moveNpcX( -- 6735
					nonCampWorld, -- 6735
					e.x, -- 6735
					e.y, -- 6735
					e.depth or 0, -- 6735
					e.w, -- 6735
					e.h, -- 6735
					ACTOR_DEPTH_HALF, -- 6735
					e.knockVx * dt -- 6735
				) -- 6735
				e.x = resK.x -- 6736
				e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 6737
				if math.abs(e.knockVx) <= 4 then -- 6737
					e.knockVx = 0 -- 6739
				end -- 6739
			elseif not e.alive then -- 6739
				e.knockVx = 0 -- 6742
			end -- 6742
			i = i + 1 -- 6730
		end -- 6730
	end -- 6730
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 6746
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 6746
		return -- 6748
	end -- 6748
	do -- 6748
		i = 0 -- 6750
		while i < #self.enemies do -- 6750
			do -- 6750
				local e = self.enemies[i + 1] -- 6751
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 6751
					goto __continue1128 -- 6753
				end -- 6753
				if e.warnT > 0 then -- 6753
					e.warnT = e.warnT - 1 -- 6756
					if e.warnT <= 0 then -- 6756
						self:enemyFire(e, input) -- 6758
					end -- 6758
					goto __continue1128 -- 6760
				end -- 6760
				if e.fireCd > 0 then -- 6760
					e.fireCd = e.fireCd - 1 -- 6763
					if e.fireCd <= 0 then -- 6763
						e.warnT = WARN_TICKS -- 6765
					end -- 6765
				else -- 6765
					e.warnT = WARN_TICKS -- 6769
				end -- 6769
			end -- 6769
			::__continue1128:: -- 6769
			i = i + 1 -- 6750
		end -- 6750
	end -- 6750
end -- 6714
function Play.prototype.enemyFire(self, e, input) -- 6775
	local p = self.player -- 6776
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 6776
		self:flashSet("枪声响在远处", 0.4) -- 6778
		e.fireCd = FIRE_COOLDOWN -- 6779
		return -- 6780
	end -- 6780
	if self:blockedShot(e, p) then -- 6780
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6783
		e.fireCd = FIRE_COOLDOWN -- 6784
		return -- 6785
	end -- 6785
	local cover = self:blockedByCover(e, p) -- 6788
	local hugging = cover ~= nil -- 6789
	self.coverBlocking = hugging -- 6790
	local covered = hugging and input.cover.held -- 6791
	if covered then -- 6791
		self.coveredFlash = 0.5 -- 6793
		self:flashSet("掩体挡下", 0.5) -- 6794
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6795
		e.fireCd = FIRE_COOLDOWN -- 6800
		return -- 6801
	end -- 6801
	if self.invulnT > 0 then -- 6801
		e.fireCd = FIRE_COOLDOWN -- 6804
		return -- 6805
	end -- 6805
	self.invulnT = INVULN_HIT_TICKS -- 6807
	self.hp = self.hp - 1 -- 6808
	self:emit("actorHit", { -- 6809
		target = "player", -- 6809
		amount = 1, -- 6809
		hp = self.hp, -- 6809
		maxHp = self.maxHp, -- 6809
		enemyX = e.x -- 6809
	}) -- 6809
	self:flashSet( -- 6810
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6810
		0.7 -- 6810
	) -- 6810
	e.fireCd = FIRE_COOLDOWN -- 6811
	if self.hp <= 0 then -- 6811
		if self.room.key == "tutorial" then -- 6811
			self.hp = 1 -- 6814
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6815
		else -- 6815
			self:gateFailed() -- 6817
		end -- 6817
	end -- 6817
end -- 6775
function Play.prototype.blockedByCover(self, enemy, p) -- 6823
	local b = self:coverAt(p) -- 6824
	if b == nil then -- 6824
		return nil -- 6826
	end -- 6826
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6828
end -- 6823
function Play.prototype.gateFailed(self) -- 6832
	local ____temp_198 -- 6833
	if self.room.story == nil then -- 6833
		____temp_198 = nil -- 6833
	else -- 6833
		____temp_198 = self.room.story.gate -- 6833
	end -- 6833
	local g = ____temp_198 -- 6833
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6834
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6835
	self.gateTick = 0 -- 6836
	self.gateSpawned = 0 -- 6837
	self.enemies = {} -- 6838
	self.gateFailCount = self.gateFailCount + 1 -- 6839
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6841
	self.player.y = 0 -- 6842
	self.player.vy = 0 -- 6843
	self.player.depth = 0 -- 6844
	self.player.depthSpeed = 0 -- 6845
	self.player.onGround = true -- 6846
	self.player.crouch = false -- 6847
	self.player.h = SOLDIER_H -- 6848
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6849
	self.partner.y = 0 -- 6850
	self.partner.vy = 0 -- 6851
	self.partner.depth = 0 -- 6852
	self.partner.depthSpeed = 0 -- 6853
	self.partner.onGround = true -- 6854
	self.cam.x = self.player.x -- 6855
	self.phase = "gate-idle" -- 6856
	self.phaseTick = 0 -- 6857
	self.coverHug = false -- 6858
	self.coverBlocking = false -- 6859
	self.coverEntity = "" -- 6860
	self.gateNeedConfirm = true -- 6861
	self.gateRestartArmed = false -- 6862
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6863
end -- 6832
function Play.prototype.finishOutsideCart(self) -- 6867
	self.redCartMemoryT = 30 -- 6868
	if self.run.story ~= nil then -- 6868
		self.run.story.segments.outside_cart = true -- 6870
		self.run.story.segments.outside_memory = true -- 6871
	end -- 6871
	self.sessionDirty = true -- 6873
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6874
end -- 6867
function Play.prototype.stepInteract(self, dt, input) -- 6877
	local p = self.player -- 6878
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6879
	local calmUsed = self.calmConsumed -- 6880
	self.calmConsumed = false -- 6881
	local calming = self.escort.state == "calming" -- 6883
	self.focusCart = false -- 6884
	if self.room.key == "outside" or self.room.key == "xiaoman_journey" then -- 6884
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6886
	end -- 6886
	if not calmUsed and not calming then -- 6886
		self:stepCart(dt, input) -- 6890
	end -- 6890
	if calmUsed then -- 6890
		self:flashSet("安抚 · 敲两下", 0.8) -- 6895
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "xiaoman_journey" and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6895
		if self.knockT > 0 then -- 6895
			self.knocks = self.knocks + 1 -- 6900
		else -- 6900
			self.knocks = 1 -- 6902
		end -- 6902
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6904
		self.knockT = 1.2 -- 6905
		if self.knocks >= 2 then -- 6905
			self:flashSet("敲两下", 0.8) -- 6907
			self.knocks = 0 -- 6908
		else -- 6908
			self:flashSet("敲一下", 0.5) -- 6910
		end -- 6910
	elseif self.knockT > 0 then -- 6910
		self.knockT = self.knockT - dt -- 6913
		if self.knockT <= 0 then -- 6913
			self.knocks = 0 -- 6915
		end -- 6915
	end -- 6915
	local i = 0 -- 6920
	do -- 6920
		i = 0 -- 6921
		while i < #self.room.marks do -- 6921
			do -- 6921
				local m = self.room.marks[i + 1] -- 6922
				if m.kind ~= 0 then -- 6922
					goto __continue1160 -- 6924
				end -- 6924
				local subjects = {self.partner, self.player} -- 6926
				local k = 0 -- 6927
				do -- 6927
					k = 0 -- 6928
					while k < #subjects do -- 6928
						do -- 6928
							local s = subjects[k + 1] -- 6929
							if not s.alive then -- 6929
								goto __continue1163 -- 6931
							end -- 6931
							local dx = s.x - m.x -- 6933
							local dy = s.y - m.y -- 6934
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6934
								self.checkpoint = m.x -- 6936
								self.checkpointCartAxle = self.cartAxle -- 6937
								if self.isCampaign then -- 6937
									self:captureCheckpoint(m.x) -- 6940
								end -- 6940
								if self.room.cart.bodyW > 0 then -- 6940
									if self.cartDocked then -- 6940
										self:flashSet("检查点 · 车已落窝", 1) -- 6944
									else -- 6944
										self:flashSet("检查点 · 车还没到位", 1) -- 6946
									end -- 6946
								else -- 6946
									self:flashSet("检查点", 1) -- 6949
								end -- 6949
							end -- 6949
						end -- 6949
						::__continue1163:: -- 6949
						k = k + 1 -- 6928
					end -- 6928
				end -- 6928
			end -- 6928
			::__continue1160:: -- 6928
			i = i + 1 -- 6921
		end -- 6921
	end -- 6921
	self:checkCarryGate() -- 6955
end -- 6877
function Play.prototype.bottleAimHeld(self, input) -- 6958
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6959
end -- 6958
function Play.prototype.cancelBottleAim(self, input) -- 6963
	self.aimHold = 0 -- 6964
	self.bottleAimX = -1 -- 6965
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6966
end -- 6963
function Play.prototype.bottleOnShelf(self) -- 6969
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6970
end -- 6969
function Play.prototype.canPickUpBottle(self) -- 6973
	local bottle = self.room.bottle -- 6974
	if bottle == nil or not self:bottleOnShelf() then -- 6974
		return false -- 6975
	end -- 6975
	local dx = self.player.x - bottle.x -- 6976
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6977
	local dz = self.player.depth -- 6978
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 6979
end -- 6973
function Play.prototype.stepVillage(self, dt, input) -- 6983
	if self.room.key ~= "village" and self.room.key ~= "xiaoman_journey" and not (self.room.key == "tutorial" and self.childMode) then -- 6983
		return -- 6985
	end -- 6985
	local p = self.player -- 6987
	local scav = self.room.scavenger -- 6988
	local isWorld = self.room.key == "xiaoman_journey" -- 6989
	if input.interact.pressed and self:canPickUpBottle() then -- 6989
		self.hasBottle = true -- 6993
		self:flashSet("拾起瓶子", 0.8) -- 6994
	end -- 6994
	if self.hasBottle then -- 6994
		local kbmMouseAim = input:isKbmMode() and input.inside -- 6999
		local rawAimHeld = self:bottleAimHeld(input) -- 7000
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 7001
		if input.bottleCanceled then -- 7001
			self:cancelBottleAim(input) -- 7003
		elseif self.bottleAimCancelLatch then -- 7003
			self.bottleAimCancelLatch = rawAimHeld -- 7005
		elseif rawAimHeld then -- 7005
			self.aimHold = self.aimHold + dt -- 7007
			if self.aimHold > 1.2 then -- 7007
				self.aimHold = 1.2 -- 7009
			end -- 7009
			local cached = self:bottleEnd() -- 7013
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 7013
				local bx = self.room.basinX -- 7016
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 7017
				if dBasin <= 38 then -- 7017
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 7019
				end -- 7019
			end -- 7019
			self.bottleAimX = cached.x -- 7022
			self.bottleAimY = cached.y -- 7023
			self.bottleAimDepth = cached.depth -- 7024
			self.bottleAimHitBasin = cached.hitBasin -- 7025
		else -- 7025
			if rawAimReleased then -- 7025
				if self.aimHold < 0.12 then -- 7025
					self:flashSet( -- 7029
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 7030
						0.9 -- 7033
					) -- 7033
				else -- 7033
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 7036
					self:throwBottle(____end) -- 7039
				end -- 7039
			end -- 7039
			self:cancelBottleAim() -- 7042
		end -- 7042
	else -- 7042
		self.aimHold = 0 -- 7045
		self.bottleAimX = -1 -- 7046
		self.bottleAimCancelLatch = false -- 7047
	end -- 7047
	local fly = self.bottleFly -- 7052
	if fly ~= nil then -- 7052
		fly.t = fly.t + dt -- 7054
		fly.x = fly.x0 + fly.vx * fly.t -- 7055
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 7056
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 7057
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 7057
			self:landBottle(fly) -- 7059
		end -- 7059
	end -- 7059
	if self.bottleLandT > 0 then -- 7059
		self.bottleLandT = self.bottleLandT - dt -- 7063
	end -- 7063
	if scav ~= nil then -- 7063
		self:stepScav(dt, scav) -- 7067
	end -- 7067
	local line = self.room.passLine -- 7070
	if line ~= nil and not self.passed and p.x >= line then -- 7070
		self.passed = true -- 7072
		if isWorld and self.run.story ~= nil then -- 7072
			self.run.story.segments.village_passed = true -- 7074
			self.sessionDirty = true -- 7075
		end -- 7075
		self:flashSet(isWorld and "过了院中木桌 · 右墙砖拱暗渠在前方" or "过了第一院 · 通行线 440", 1.4) -- 7077
	end -- 7077
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 7080
	if underTable then -- 7080
		self.footHintT = self.footHintT - 1 -- 7082
		if self.footHintT <= 0 then -- 7082
			self.footHintT = 90 -- 7084
			local sdx = self.scavX - p.x -- 7085
			local sdz = self.scavDepth - p.depth -- 7086
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 7087
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 7088
			local heard = self.scavState == "chase" or near and not walkingAway -- 7089
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 7090
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = self.room.key}) -- 7091
		end -- 7091
	else -- 7091
		self.footHintT = 0 -- 7094
	end -- 7094
	if isWorld then -- 7094
		if not self.ditchHinted and p.x >= XIAOMAN_WORLD.villageOffset + 560 and p.x <= XIAOMAN_WORLD.culvertX1 then -- 7094
			self.ditchHinted = true -- 7099
			self:flashSet("右墙砖拱暗渠 · 蹲下贴右钻过", 1.5) -- 7100
			self:emit("storyBeat", {beat = "ditch", x = p.x, room = "xiaoman_journey"}) -- 7101
		end -- 7101
		if not self.passed and p.x >= XIAOMAN_WORLD.culvertX1 then -- 7101
			self.passed = true -- 7104
			if self.run.story ~= nil then -- 7104
				self.run.story.segments.village_passed = true -- 7106
			end -- 7106
			self.sessionDirty = true -- 7108
		end -- 7108
		return -- 7110
	end -- 7110
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 7110
		self.ditchHinted = true -- 7114
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 7115
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 7116
	end -- 7116
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 7119
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 7119
		self:requestRoom("forest", "蹲下钻过暗渠") -- 7122
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 7123
	end -- 7123
end -- 6983
function Play.prototype.bottleEnd(self) -- 7128
	local bMin = self.room.bottleBounds ~= nil and self.room.bottleBounds.minX or self.room.minX + 12 -- 7129
	local bMax = self.room.bottleBounds ~= nil and self.room.bottleBounds.maxX or self.room.maxX - 12 -- 7130
	if self.bottleMapper ~= nil then -- 7130
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 7132
		hit.x = math.max( -- 7133
			bMin, -- 7133
			math.min(bMax, hit.x) -- 7133
		) -- 7133
		return hit -- 7134
	end -- 7134
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7136
	local clampedX = math.max( -- 7139
		bMin, -- 7139
		math.min(bMax, aim.x) -- 7139
	) -- 7139
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 7140
	return {x = clampedX, y = g, depth = 0} -- 7141
end -- 7128
function Play.prototype.throwBottle(self, ____end) -- 7145
	local tx = ____end.x -- 7146
	local ty = ____end.y -- 7147
	local p = self.player -- 7148
	local dir = tx >= p.x and 1 or -1 -- 7150
	p.facing = dir -- 7151
	local x0 = p.x + dir * 10 -- 7152
	local y0 = p.y + p.h * 0.7 -- 7153
	self.bottleTargetX = tx -- 7154
	self.bottleTargetY = ty -- 7155
	self.bottleSurfaceY = ty -- 7156
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 7157
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 7158
	self.bottleFly = { -- 7159
		x = x0, -- 7159
		y = y0, -- 7159
		x0 = x0, -- 7159
		y0 = y0, -- 7159
		vx = vx, -- 7159
		vy = vy, -- 7159
		t = 0, -- 7159
		startDepth = p.depth, -- 7159
		target = ____end -- 7159
	} -- 7159
	self.hasBottle = false -- 7160
	self:flashSet("投出", 0.4) -- 7161
	self:emit( -- 7162
		"bottleThrown", -- 7162
		{ -- 7162
			fromX = x0, -- 7163
			fromY = y0, -- 7164
			targetX = tx, -- 7165
			targetY = ty, -- 7166
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 7167
		} -- 7167
	) -- 7167
end -- 7145
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 7172
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 7172
		return "soft" -- 7174
	end -- 7174
	local ____hitBasin_199 = hitBasin -- 7176
	if ____hitBasin_199 == nil then -- 7176
		____hitBasin_199 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 7176
	end -- 7176
	if ____hitBasin_199 then -- 7176
		return "iron" -- 7177
	end -- 7177
	return "brick" -- 7179
end -- 7172
function Play.prototype.landBottle(self, fly) -- 7183
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 7184
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 7185
	local s = self.room.scavenger -- 7186
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 7187
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 7188
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 7189
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 7190
	self.bottleFly = nil -- 7191
	self.bottleTargetX = -1 -- 7192
	self.bottleTargetY = 0 -- 7193
	self.bottleSurfaceY = -1 -- 7194
	self.bottleLandX = x -- 7195
	self.bottleLandY = y -- 7196
	self.bottleLandDepth = fly.target.depth -- 7197
	self.bottleLandSurface = surface -- 7198
	self.bottleLandT = 0.9 -- 7199
	self:emit("bottleLanded", { -- 7200
		x = x, -- 7201
		y = y, -- 7202
		surface = surface, -- 7203
		heard = heard, -- 7204
		resonance = surface == "iron", -- 7205
		stallTicks = heard and stallTicks or 0, -- 7206
		scavState = self.scavState -- 7207
	}) -- 7207
	self:hearBottle(x, surface, fly.target.depth) -- 7209
end -- 7183
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 7213
	if surface == nil then -- 7213
		surface = "brick" -- 7213
	end -- 7213
	if landDepth == nil then -- 7213
		landDepth = SCAVENGER_DEPTH -- 7213
	end -- 7213
	local s = self.room.scavenger -- 7214
	if s == nil then -- 7214
		return -- 7216
	end -- 7216
	if surface == "soft" then -- 7216
		self:flashSet("落在软土 · 没出声", 0.8) -- 7219
		return -- 7220
	end -- 7220
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 7222
	if math.abs(x - self.scavX) > effRange then -- 7222
		self:flashSet("落地 · 他没听见", 0.6) -- 7224
		return -- 7225
	end -- 7225
	self.scavChase = false -- 7228
	self.scavSee = 0 -- 7229
	self.scavVx = 0 -- 7230
	self.scavDepthSpeed = 0 -- 7231
	self.scavState = "turn" -- 7232
	self.scavT = s.hearTicks -- 7233
	resetNavState(self.scavNav) -- 7234
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 7235
	if s.territoryMinX ~= nil and self.scavTargetX < s.territoryMinX then -- 7235
		self.scavTargetX = s.territoryMinX -- 7237
	end -- 7237
	if s.territoryMaxX ~= nil and self.scavTargetX > s.territoryMaxX then -- 7237
		self.scavTargetX = s.territoryMaxX -- 7240
	end -- 7240
	if math.abs(self.scavTargetX - self.scavX) > 2 then -- 7240
		self.scavDir = self.scavTargetX >= self.scavX and 1 or -1 -- 7243
	end -- 7243
	local road = depthBoundsForRoomAt(self.room, self.scavTargetX) -- 7246
	local minD = road ~= nil and road.min + 12 or -40 -- 7247
	local maxD = self.room.key == "xiaoman_journey" and (road ~= nil and road.max - 14 or 60) or math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 7248
	self.scavTargetDepth = surface == "iron" and math.max( -- 7251
		minD, -- 7252
		math.min(maxD, 14) -- 7252
	) or math.max( -- 7252
		minD, -- 7253
		math.min(maxD, landDepth) -- 7253
	) -- 7253
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 7254
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 7255
end -- 7213
function Play.prototype.stepScav(self, dt, s) -- 7259
	if self.scavState == "chase" then -- 7259
		return -- 7262
	end -- 7262
	local isWorld = self.room.key == "xiaoman_journey" -- 7264
	self.scavVx = 0 -- 7265
	self.scavDepthSpeed = 0 -- 7266
	if self.scavState == "disengage" then -- 7266
		self.scavT = self.scavT - 1 -- 7268
		if self.scavT <= 0 then -- 7268
			self.scavState = "back" -- 7270
			self.scavReturnFlankSide = 0 -- 7271
			resetNavState(self.scavNav) -- 7272
		end -- 7272
		return -- 7274
	end -- 7274
	if self.scavState == "turn" then -- 7274
		self.scavT = self.scavT - 1 -- 7277
		if self.scavT <= 0 then -- 7277
			self.scavState = "walk" -- 7279
			resetNavState(self.scavNav) -- 7280
		end -- 7280
		return -- 7282
	end -- 7282
	if self.scavState == "walk" then -- 7282
		local moved = self:moveNpcOnPlane( -- 7285
			self.scavX, -- 7285
			self.scavDepth, -- 7285
			self.scavTargetX, -- 7285
			self.scavTargetDepth, -- 7285
			s.approachSpeed, -- 7285
			dt, -- 7285
			14, -- 7285
			9, -- 7285
			s.h, -- 7285
			self.scavNav -- 7285
		) -- 7285
		local nx = moved.x -- 7286
		if s.territoryMinX ~= nil and nx < s.territoryMinX then -- 7286
			nx = s.territoryMinX -- 7287
		end -- 7287
		if s.territoryMaxX ~= nil and nx > s.territoryMaxX then -- 7287
			nx = s.territoryMaxX -- 7288
		end -- 7288
		self.scavX = nx -- 7289
		self.scavDepth = moved.depth -- 7290
		self.scavVx = moved.vx -- 7291
		self.scavDepthSpeed = moved.depthSpeed -- 7292
		if moved.movedDirX ~= 0 then -- 7292
			self.scavDir = moved.movedDirX -- 7294
		end -- 7294
		if moved.arrived or moved.blockedHold then -- 7294
			self.scavState = "stall" -- 7297
			self.scavT = s.stallTicks + self.scavStallBonus -- 7298
			self.scavStallBonus = 0 -- 7299
			self.scavVx = 0 -- 7300
			self.scavDepthSpeed = 0 -- 7301
			resetNavState(self.scavNav) -- 7302
			return -- 7303
		end -- 7303
		return -- 7305
	end -- 7305
	if self.scavState == "stall" then -- 7305
		self.scavT = self.scavT - 1 -- 7308
		if self.scavT <= 0 then -- 7308
			self.scavState = "back" -- 7310
			self.scavReturnFlankSide = 0 -- 7311
			resetNavState(self.scavNav) -- 7312
		end -- 7312
		return -- 7314
	end -- 7314
	if self.scavState == "back" then -- 7314
		local homeX = s.homeX ~= nil and s.homeX or math.max( -- 7317
			s.x0, -- 7317
			math.min(s.x1, self.scavX) -- 7317
		) -- 7317
		local distHome = math.sqrt((self.scavX - homeX) * (self.scavX - homeX) + (self.scavDepth - SCAVENGER_DEPTH) * (self.scavDepth - SCAVENGER_DEPTH)) -- 7318
		local backSpeed = s.homeX ~= nil and (distHome > 180 and 78 or (distHome > 100 and 68 or s.approachSpeed)) or s.approachSpeed -- 7319
		local waypointX = homeX -- 7322
		local waypointD = SCAVENGER_DEPTH -- 7323
		local ____table = self:villageTableArch() -- 7324
		if isWorld and ____table ~= nil then -- 7324
			local needCrossTable = self.scavX < ____table.x0 + 10 and homeX > ____table.x1 - 10 or self.scavX > ____table.x1 - 10 and homeX < ____table.x0 + 10 -- 7326
			if needCrossTable then -- 7326
				if self.scavReturnFlankSide == 0 then -- 7326
					self.scavReturnFlankSide = self.scavDepth > 36 and 1 or -1 -- 7330
				end -- 7330
				waypointD = self.scavReturnFlankSide < 0 and -62 or 64 -- 7332
			end -- 7332
		end -- 7332
		local moved = self:moveNpcOnPlane( -- 7335
			self.scavX, -- 7335
			self.scavDepth, -- 7335
			waypointX, -- 7335
			waypointD, -- 7335
			backSpeed, -- 7335
			dt, -- 7335
			14, -- 7335
			9, -- 7335
			s.h, -- 7335
			self.scavNav -- 7335
		) -- 7335
		local nx = moved.x -- 7336
		if s.territoryMinX ~= nil and nx < s.territoryMinX then -- 7336
			nx = s.territoryMinX -- 7337
		end -- 7337
		if s.territoryMaxX ~= nil and nx > s.territoryMaxX then -- 7337
			nx = s.territoryMaxX -- 7338
		end -- 7338
		self.scavX = nx -- 7339
		self.scavDepth = moved.depth -- 7340
		self.scavVx = moved.vx -- 7341
		self.scavDepthSpeed = moved.depthSpeed -- 7342
		if moved.movedDirX ~= 0 then -- 7342
			self.scavDir = moved.movedDirX -- 7344
		end -- 7344
		local nearHome = math.abs(self.scavX - homeX) <= 8 and math.abs(self.scavDepth - SCAVENGER_DEPTH) <= 8 -- 7346
		if nearHome or not isWorld and (moved.arrived or moved.blockedHold) then -- 7346
			if nearHome or moved.arrived then -- 7346
				self.scavX = homeX -- 7349
				self.scavDepth = SCAVENGER_DEPTH -- 7350
			end -- 7350
			self.scavReturnFlankSide = 0 -- 7352
			self.scavState = "patrol" -- 7353
			resetNavState(self.scavNav) -- 7354
			return -- 7355
		end -- 7355
		if moved.blockedHold then -- 7355
			if self.scavReturnFlankSide == 0 then -- 7355
				self.scavReturnFlankSide = -1 -- 7359
				resetNavState(self.scavNav) -- 7360
			elseif self.scavReturnFlankSide == -1 then -- 7360
				self.scavReturnFlankSide = 1 -- 7362
				resetNavState(self.scavNav) -- 7363
			else -- 7363
				self.scavReturnFlankSide = 0 -- 7365
				self.scavState = "patrol" -- 7366
				resetNavState(self.scavNav) -- 7367
			end -- 7367
		end -- 7367
		return -- 7370
	end -- 7370
	local world = self:npcNavWorld(false, self.scavX) -- 7372
	local prevX = self.scavX -- 7373
	local prevD = self.scavDepth -- 7374
	local resX = moveNpcX( -- 7375
		world, -- 7375
		self.scavX, -- 7375
		0, -- 7375
		self.scavDepth, -- 7375
		28, -- 7375
		s.h, -- 7375
		9, -- 7375
		self.scavDir * s.patrolSpeed * dt -- 7375
	) -- 7375
	self.scavX = resX.x -- 7376
	if resX.blocked or self.scavX >= s.x1 then -- 7376
		if self.scavX > s.x1 then -- 7376
			self.scavX = s.x1 -- 7378
		end -- 7378
		self.scavDir = -1 -- 7379
	elseif self.scavX <= s.x0 then -- 7379
		self.scavX = s.x0 -- 7381
		self.scavDir = 1 -- 7382
	end -- 7382
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 7384
	if math.abs(depthBack) > 0.5 then -- 7384
		local maxD = s.patrolSpeed * 0.6 * dt -- 7386
		local resD = moveNpcDepth( -- 7387
			world, -- 7387
			self.scavX, -- 7387
			0, -- 7387
			self.scavDepth, -- 7387
			28, -- 7387
			s.h, -- 7387
			9, -- 7387
			math.max( -- 7387
				-maxD, -- 7387
				math.min(maxD, depthBack) -- 7387
			), -- 7387
			9 -- 7387
		) -- 7387
		self.scavDepth = resD.depth -- 7388
	end -- 7388
	self.scavVx = dt > 0 and (self.scavX - prevX) / dt or 0 -- 7390
	self.scavDepthSpeed = dt > 0 and (self.scavDepth - prevD) / dt or 0 -- 7391
end -- 7259
function Play.prototype.stepCart(self, dt, input) -- 7398
	local p = self.player -- 7399
	local c = self.room.cart -- 7400
	if self.gripping then -- 7400
		if not input.interact.held then -- 7400
			self.gripping = false -- 7404
			self:flashSet("松开车把", 0.4) -- 7405
			return -- 7406
		end -- 7406
	else -- 7406
		if not input.interact.pressed then -- 7406
			return -- 7410
		end -- 7410
		if not self:cartHandleInReach(p) then -- 7410
			return -- 7413
		end -- 7413
		local track = c.depth or 0 -- 7415
		if self:limitDepth(p, track) ~= track then -- 7415
			return -- 7417
		end -- 7417
		p.depth = track -- 7419
		p.depthSpeed = 0 -- 7420
		self.gripping = true -- 7421
		self:flashSet("握住车把", 0.4) -- 7422
		return -- 7423
	end -- 7423
	if self.cartDocked then -- 7423
		return -- 7427
	end -- 7427
	local dir = input.moveX -- 7429
	if dir == 0 then -- 7429
		return -- 7431
	end -- 7431
	local lo = math.min(c.startX, c.endX) -- 7433
	local hi = math.max(c.startX, c.endX) -- 7434
	local next = self.cartAxle + dir * CART_SPEED * dt -- 7435
	if next < lo then -- 7435
		next = lo -- 7437
	end -- 7437
	if next > hi then -- 7437
		next = hi -- 7440
	end -- 7440
	local delta = next - self.cartAxle -- 7442
	if delta == 0 then -- 7442
		return -- 7444
	end -- 7444
	self.cartAxle = next -- 7446
	p.x = p.x + delta -- 7447
	p.facing = dir > 0 and 1 or -1 -- 7448
	self:slideX(p, 0) -- 7449
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 7449
		self.gripping = false -- 7451
		self:flashSet("跟不上了，脱手", 0.6) -- 7452
		return -- 7453
	end -- 7453
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 7453
		self.cartDocked = true -- 7456
		self.gripping = false -- 7457
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 7458
		self:flashSet("车轮落窝", 1.2) -- 7459
		if self.room.key == "outside" or self.room.key == "xiaoman_journey" then -- 7459
			self:finishOutsideCart() -- 7461
		end -- 7461
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 7461
		self:flashSet("车轮回到起点", 0.5) -- 7464
	end -- 7464
end -- 7398
function Play.prototype.requestRoom(self, key, reason) -- 7472
	if self.wantRoom ~= "" then -- 7472
		return -- 7476
	end -- 7476
	self.wantRoom = key -- 7478
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 7479
end -- 7472
function Play.prototype.checkCarryGate(self) -- 7486
	if self.room.key == "checkpoint" then -- 7486
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 7486
			self.carryCartAxle = self.cartAxle -- 7489
			self.carryCartDocked = self.cartDocked -- 7490
			self:requestRoom("gate", "检查站出口") -- 7491
			self:flashSet("出检查站 · 城门", 1.2) -- 7492
		end -- 7492
		return -- 7494
	end -- 7494
	if self.room.key == "xiaoman_journey" then -- 7494
		local px = self.player.x -- 7497
		if self.cartDocked and self.checkpoint < XIAOMAN_WORLD.cpOutsideArch and px >= XIAOMAN_WORLD.cpOutsideArch and self.player.y <= 56 then -- 7497
			self.checkpoint = XIAOMAN_WORLD.cpOutsideArch -- 7499
			self.checkpointCartAxle = self.cartAxle -- 7500
			self.sessionDirty = true -- 7501
			self:flashSet("检查点 · 车已落窝", 1) -- 7502
		elseif self.checkpoint < XIAOMAN_WORLD.cpVillage and px >= XIAOMAN_WORLD.cpVillage then -- 7502
			self.checkpoint = XIAOMAN_WORLD.cpVillage -- 7504
			self.sessionDirty = true -- 7505
		elseif self.checkpoint < XIAOMAN_WORLD.cpForest and px >= XIAOMAN_WORLD.culvertX1 + 20 then -- 7505
			self.checkpoint = XIAOMAN_WORLD.cpForest -- 7507
			self.sessionDirty = true -- 7508
		elseif self.checkpoint < XIAOMAN_WORLD.cpCreekBank and px >= XIAOMAN_WORLD.cpCreekBank then -- 7508
			self.checkpoint = XIAOMAN_WORLD.cpCreekBank -- 7510
			self.sessionDirty = true -- 7511
		elseif self.checkpoint < XIAOMAN_WORLD.cpTowerPorch and px >= XIAOMAN_WORLD.cpTowerPorch then -- 7511
			self.checkpoint = XIAOMAN_WORLD.cpTowerPorch -- 7513
			self.sessionDirty = true -- 7514
		end -- 7514
		return -- 7516
	end -- 7516
	if self.room.key == "outside" then -- 7516
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 7516
			self.checkpoint = 380 -- 7521
			self.checkpointCartAxle = self.cartAxle -- 7522
			self:flashSet("检查点 · 车已落窝", 1) -- 7523
		end -- 7523
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 7523
			self.carryCartAxle = self.cartAxle -- 7528
			self.carryCartDocked = self.cartDocked -- 7529
			self:requestRoom("village", "墙根走完") -- 7530
			self:flashSet("墙根走完 · 进村口", 1.2) -- 7531
		end -- 7531
	end -- 7531
end -- 7486
function Play.prototype.aimAt(self, wx, wy) -- 7538
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 7539
	self.aimX = s.x -- 7540
	self.aimY = s.y -- 7541
end -- 7538
function Play.prototype.shoot(self, a) -- 7544
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 7544
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 7546
		return -- 7547
	end -- 7547
	local ox = a.x + a.facing * 8 -- 7549
	local muzzleY = a.y + a.h * 0.72 -- 7550
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 7551
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7553
	local dx = aim.x - ox -- 7556
	local dy = aim.y - oy -- 7557
	local len = math.sqrt(dx * dx + dy * dy) -- 7558
	if len < 0.001 then -- 7558
		dx = a.facing -- 7560
		dy = 0 -- 7561
	else -- 7561
		dx = dx / len -- 7563
		dy = dy / len -- 7564
	end -- 7564
	if dx ~= 0 then -- 7564
		a.facing = dx > 0 and 1 or -1 -- 7567
	end -- 7567
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 7570
	local hitEnemy = self:raycastEnemies(ray) -- 7571
	local tEnemy = hitEnemy.t -- 7572
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 7573
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 7574
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 7575
	local tWall = solid.t -- 7576
	local rawEffect = self:consumeReloadEffect() -- 7578
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 7579
	local reloadEffect = rawEffect -- 7580
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 7582
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 7583
	self.trace = { -- 7585
		x0 = ox, -- 7585
		y0 = oy, -- 7585
		x1 = ox + dx * t, -- 7585
		y1 = oy + dy * t, -- 7585
		hit = hit -- 7585
	} -- 7585
	self.traceT = 0.12 -- 7586
	self:applyFireDanger(ox) -- 7587
	local killed = false -- 7588
	if hit then -- 7588
		local i = hitEnemy.index -- 7590
		local e = self.enemies[i + 1] -- 7591
		local impactY = oy + dy * tEnemy -- 7592
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 7593
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 7594
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 7594
			local pushRank = self:talentRank("push_force") -- 7596
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 7597
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 7598
			e.hitT = 0.3 -- 7599
			if reloadEffect == "push" then -- 7599
				local kb = 46 + 24 * pushRank -- 7601
				self:applyEnemyKnockback(e, a.facing * kb, false) -- 7602
				if pushRank > 0 then -- 7602
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7604
				end -- 7604
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7606
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 7607
			else -- 7607
				self:flashSet( -- 7609
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 7609
					0.8 -- 7609
				) -- 7609
			end -- 7609
			self:emit("shotResolved", { -- 7611
				hit = true, -- 7612
				enemyIndex = i, -- 7612
				enemyX = e.x, -- 7612
				aimX = aim.x, -- 7612
				aimY = aim.y, -- 7612
				impactX = ox + dx * t, -- 7613
				impactY = oy + dy * t, -- 7613
				shield = true -- 7613
			}) -- 7613
			self:beginReload() -- 7615
			return -- 7616
		end -- 7616
		e.alive = false -- 7618
		e.hitT = 0.4 -- 7619
		killed = true -- 7620
		self:flashSet("命中", 0.6) -- 7621
		self:dropFor(e) -- 7622
		local lpRank = self:talentRank("lantern_pierce") -- 7623
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 7623
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 7625
			self:blindNearby(e, blindRadius, i) -- 7626
		end -- 7626
		if reloadEffect == "push" then -- 7626
			local pushRank = self:talentRank("push_force") -- 7629
			self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 7630
			if pushRank > 0 then -- 7630
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7632
			end -- 7632
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7634
		elseif reloadEffect == "echo" then -- 7634
			local echoRank = self:talentRank("echo_wide") -- 7636
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 7637
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 7638
		elseif reloadEffect == "light" then -- 7638
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 7640
		end -- 7640
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 7640
		self:damageProp(solid.box, 1) -- 7643
	else -- 7643
		self:flashSet("打空", 0.35) -- 7645
	end -- 7645
	if self.isCampaign or self:isCityExplore() then -- 7645
		self:beginReload() -- 7648
	end -- 7648
	self:emit("shotResolved", { -- 7650
		hit = hit, -- 7651
		enemyIndex = hit and hitEnemy.index or -1, -- 7652
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 7653
		aimX = aim.x, -- 7654
		aimY = aim.y, -- 7655
		impactX = ox + dx * t, -- 7656
		impactY = oy + dy * t -- 7657
	}) -- 7657
end -- 7544
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 7662
	local i = 0 -- 7663
	do -- 7663
		i = 0 -- 7664
		while i < #self.enemies do -- 7664
			do -- 7664
				if i == skipIndex then -- 7664
					goto __continue1301 -- 7666
				end -- 7666
				local e = self.enemies[i + 1] -- 7668
				if not e.alive or math.abs(e.x - center.x) > radius then -- 7668
					goto __continue1301 -- 7670
				end -- 7670
				e.warnT = 0 -- 7672
				e.attackPhase = "none" -- 7673
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 7674
				local pushDir = e.x >= center.x and 1 or -1 -- 7675
				self:applyEnemyKnockback(e, pushDir * 22, false) -- 7676
			end -- 7676
			::__continue1301:: -- 7676
			i = i + 1 -- 7664
		end -- 7664
	end -- 7664
end -- 7662
function Play.prototype.applyFireDanger(self, shotX) -- 7681
	local ____temp_205 = self.isCampaign and self.run.joined -- 7682
	if ____temp_205 then -- 7682
		local ____opt_200 = self.room.campaign -- 7682
		local ____temp_204 = (____opt_200 and ____opt_200.chapter) == "S" -- 7683
		if not ____temp_204 then -- 7683
			local ____opt_202 = self.room.campaign -- 7683
			____temp_204 = (____opt_202 and ____opt_202.chapter) == "C" -- 7683
		end -- 7683
		____temp_205 = ____temp_204 -- 7682
	end -- 7682
	local isStorySc = ____temp_205 or self:isCityExplore() and self.run.joined -- 7682
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 7682
		return -- 7686
	end -- 7686
	local dangerX = shotX -- 7688
	local best = -1 -- 7689
	local bestD = 1000000000 -- 7690
	local i = 0 -- 7691
	do -- 7691
		i = 0 -- 7692
		while i < #self.enemies do -- 7692
			do -- 7692
				local e = self.enemies[i + 1] -- 7693
				if not e.alive then -- 7693
					goto __continue1307 -- 7695
				end -- 7695
				local d = math.abs(e.x - self.partner.x) -- 7697
				if d < bestD then -- 7697
					bestD = d -- 7699
					best = i -- 7700
				end -- 7700
			end -- 7700
			::__continue1307:: -- 7700
			i = i + 1 -- 7692
		end -- 7692
	end -- 7692
	if best >= 0 then -- 7692
		dangerX = self.enemies[best + 1].x -- 7704
	end -- 7704
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 7704
		return -- 7708
	end -- 7708
	local exposed = self:childExposed(dangerX) -- 7710
	local before = self.escort.fear -- 7711
	local dangerId = self.nextDangerId -- 7712
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 7713
	self.nextDangerId = self.nextDangerId + 1 -- 7714
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 7715
	if after > before then -- 7715
		self:flashSet( -- 7717
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 7717
			1 -- 7717
		) -- 7717
	elseif not exposed then -- 7717
		self:flashSet("枪声没够到她", 0.5) -- 7719
	end -- 7719
end -- 7681
function Play.prototype.childExposed(self, dangerX) -- 7724
	local c = self.partner -- 7725
	if not c.alive then -- 7725
		return false -- 7727
	end -- 7727
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 7727
		self.boxes, -- 7730
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 7730
	) then -- 7730
		return false -- 7731
	end -- 7731
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 7731
		return false -- 7734
	end -- 7734
	local toDanger = dangerX - c.x -- 7736
	local toPlayer = self.player.x - c.x -- 7737
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 7737
		return false -- 7740
	end -- 7740
	return true -- 7742
end -- 7724
function Play.prototype.raycastEnemies(self, ray) -- 7746
	local best = -1 -- 7747
	local bestI = -1 -- 7748
	do -- 7748
		local i = 0 -- 7749
		while i < #self.enemies do -- 7749
			do -- 7749
				local e = self.enemies[i + 1] -- 7750
				if not e.alive then -- 7750
					goto __continue1322 -- 7752
				end -- 7752
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 7754
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 7755
				if t >= 0 and (best < 0 or t < best) then -- 7755
					best = t -- 7757
					bestI = i -- 7758
				end -- 7758
			end -- 7758
			::__continue1322:: -- 7758
			i = i + 1 -- 7749
		end -- 7749
	end -- 7749
	return {t = best, index = bestI} -- 7761
end -- 7746
function Play.prototype.raycastWorld(self, ray) -- 7764
	return self:raycastSolid(ray).t -- 7765
end -- 7764
function Play.prototype.raycastSolid(self, ray) -- 7769
	local best = -1 -- 7770
	local bestBox = nil -- 7771
	for ____, box in ipairs(self.boxes) do -- 7772
		do -- 7772
			if box.broken == true or box.hidden == true then -- 7772
				goto __continue1327 -- 7774
			end -- 7774
			local t = hitBox(ray, box) -- 7779
			if t > 2 and (best < 0 or t < best) then -- 7779
				best = t -- 7782
				bestBox = box -- 7783
			end -- 7783
		end -- 7783
		::__continue1327:: -- 7783
	end -- 7783
	if ray.dy < 0 then -- 7783
		local t = -ray.y / ray.dy -- 7787
		if t >= 0 and (best < 0 or t < best) then -- 7787
			best = t -- 7789
			bestBox = nil -- 7790
		end -- 7790
	end -- 7790
	return {t = best, box = bestBox} -- 7793
end -- 7769
function Play.prototype.dropFor(self, e) -- 7797
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 7797
		return -- 7799
	end -- 7799
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 7799
		return -- 7802
	end -- 7802
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 7804
	local ____self_pickups_206 = self.pickups -- 7804
	____self_pickups_206[#____self_pickups_206 + 1] = { -- 7805
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 7806
		kind = e.drop, -- 7806
		x = e.x, -- 7806
		y = e.y, -- 7806
		depth = e.depth, -- 7807
		label = label .. " ×1" -- 7807
	} -- 7807
	self:log("掉落 " .. label) -- 7809
end -- 7797
function Play.prototype.damageProp(self, b, amount) -- 7813
	if b.breakable == nil or b.broken == true then -- 7813
		return -- 7815
	end -- 7815
	local ____b_breakable_207, ____hp_208 = b.breakable, "hp" -- 7815
	____b_breakable_207[____hp_208] = ____b_breakable_207[____hp_208] - amount -- 7817
	if b.breakable.hp > 0 then -- 7817
		if b.id ~= nil then -- 7817
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 7820
			state.hp = b.breakable.hp -- 7821
			self.run.props[b.id] = state -- 7822
		end -- 7822
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 7824
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 7825
		return -- 7826
	end -- 7826
	b.broken = true -- 7828
	for ____, other in ipairs(self.boxes) do -- 7829
		if other.id ~= nil and other.id == b.id then -- 7829
			other.broken = true -- 7831
		end -- 7831
	end -- 7831
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 7834
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 7835
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 7836
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 7837
end -- 7813
function Play.prototype.slideDepth(self, a, distance) -- 7841
	a.depth = self:limitDepth(a, a.depth + distance) -- 7842
end -- 7841
function Play.prototype.limitDepth(self, a, target) -- 7845
	local road = depthBoundsForRoomAt(self.room, a.x) -- 7846
	if road == nil or target == a.depth then -- 7846
		return a.depth -- 7848
	end -- 7848
	local next = math.max( -- 7850
		road.min, -- 7850
		math.min(road.max, target) -- 7850
	) -- 7850
	local half = a.w / 2 -- 7851
	for ____, b in ipairs(self.boxes) do -- 7852
		do -- 7852
			local footprint = b.depth -- 7853
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7853
				goto __continue1346 -- 7858
			end -- 7858
			local front = footprint.min - ACTOR_DEPTH_HALF -- 7860
			local back = footprint.max + ACTOR_DEPTH_HALF -- 7861
			if a.depth <= front and next > front then -- 7861
				next = front -- 7863
			elseif a.depth >= back and next < back then -- 7863
				next = back -- 7865
			end -- 7865
		end -- 7865
		::__continue1346:: -- 7865
	end -- 7865
	return next -- 7868
end -- 7845
function Play.prototype.cartLatchBounds(self) -- 7872
	if self.room.key ~= "outside" and self.room.key ~= "xiaoman_journey" or self.cartDocked then -- 7872
		return nil -- 7873
	end -- 7873
	local arch = self.room.arch -- 7874
	local halfWidth = self.room.cart.bodyW / 2 -- 7875
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 7876
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 7877
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 7878
end -- 7872
function Play.prototype.slideX(self, a, dx) -- 7882
	local nx = a.x + dx -- 7883
	local half = a.w / 2 -- 7884
	local room = self.room -- 7885
	nx = math.max( -- 7886
		room.minX + half, -- 7886
		math.min(room.maxX - half, nx) -- 7886
	) -- 7886
	local i = 0 -- 7887
	do -- 7887
		i = 0 -- 7888
		while i < #self.boxes do -- 7888
			do -- 7888
				local b = self.boxes[i + 1] -- 7889
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7889
					goto __continue1355 -- 7891
				end -- 7891
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7891
					goto __continue1355 -- 7894
				end -- 7894
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7894
					goto __continue1355 -- 7897
				end -- 7897
				if nx + half > b.x0 and nx - half < b.x1 then -- 7897
					if a.x <= b.x0 then -- 7897
						nx = b.x0 - half -- 7901
					elseif a.x >= b.x1 then -- 7901
						nx = b.x1 + half -- 7903
					else -- 7903
						local canEscapeLeft = b.x0 - half >= room.minX -- 7905
						local canEscapeRight = b.x1 + half <= room.maxX -- 7906
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 7907
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7908
						if not movingOut then -- 7908
							nx = a.x -- 7910
						end -- 7910
					end -- 7910
				end -- 7910
			end -- 7910
			::__continue1355:: -- 7910
			i = i + 1 -- 7888
		end -- 7888
	end -- 7888
	local latch = self:cartLatchBounds() -- 7915
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 7915
		if a.x <= latch.x then -- 7915
			nx = latch.x - half -- 7920
		elseif a.x >= latch.x + latch.width then -- 7920
			nx = latch.x + latch.width + half -- 7922
		else -- 7922
			local canEscapeLeft = latch.x - half >= room.minX -- 7924
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 7925
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 7926
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7927
			if not movingOut then -- 7927
				nx = a.x -- 7929
			end -- 7929
		end -- 7929
	end -- 7929
	a.x = nx -- 7933
	if self.room.depthZones ~= nil then -- 7933
		local road = depthBoundsForRoomAt(self.room, a.x) -- 7935
		if road ~= nil then -- 7935
			if a.depth < road.min then -- 7935
				a.depth = road.min -- 7937
			end -- 7937
			if a.depth > road.max then -- 7937
				a.depth = road.max -- 7938
			end -- 7938
		end -- 7938
	end -- 7938
end -- 7882
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7944
	local gMul = 1 -- 7945
	if usePlayerFeel == true then -- 7945
		if self.jumpCutActive and a.vy > 80 then -- 7945
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7949
		end -- 7949
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7949
			gMul = 0.8 -- 7952
		elseif not a.onGround and a.vy < -55 then -- 7952
			gMul = 1.24 -- 7954
		end -- 7954
	end -- 7954
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7957
	if a.vy < -900 then -- 7957
		a.vy = -900 -- 7959
	end -- 7959
	local ny = a.y + a.vy * dt -- 7961
	local half = a.w / 2 -- 7962
	if a.vy <= 0 then -- 7962
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7965
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7966
		local ground = self:groundAt( -- 7967
			a.x, -- 7967
			a.y + 0.5 + reach, -- 7967
			half, -- 7967
			a.depth, -- 7967
			crouchRise -- 7967
		) -- 7967
		if ny <= ground then -- 7967
			ny = ground -- 7969
			a.vy = 0 -- 7970
			a.onGround = true -- 7971
		else -- 7971
			a.onGround = false -- 7973
		end -- 7973
	else -- 7973
		a.onGround = false -- 7976
		local i = 0 -- 7977
		do -- 7977
			i = 0 -- 7978
			while i < #self.boxes do -- 7978
				do -- 7978
					local b = self.boxes[i + 1] -- 7979
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7979
						goto __continue1384 -- 7981
					end -- 7981
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7981
						goto __continue1384 -- 7984
					end -- 7984
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 7984
						goto __continue1384 -- 7987
					end -- 7987
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 7987
						ny = b.y0 - a.h -- 7990
						a.vy = 0 -- 7991
					end -- 7991
				end -- 7991
				::__continue1384:: -- 7991
				i = i + 1 -- 7978
			end -- 7978
		end -- 7978
	end -- 7978
	a.y = ny -- 7995
end -- 7944
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 7999
	if depth == nil then -- 7999
		depth = 0 -- 7999
	end -- 7999
	if crouchRise == nil then -- 7999
		crouchRise = 0 -- 7999
	end -- 7999
	local g = -9999 -- 8000
	local i = 0 -- 8001
	do -- 8001
		i = 0 -- 8002
		while i < #self.floors do -- 8002
			local f = self.floors[i + 1] -- 8003
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 8003
				g = f.y1 -- 8006
			end -- 8006
			i = i + 1 -- 8002
		end -- 8002
	end -- 8002
	do -- 8002
		i = 0 -- 8009
		while i < #self.boxes do -- 8009
			do -- 8009
				local b = self.boxes[i + 1] -- 8010
				if b.broken == true or b.hidden == true or b.soft == true then -- 8010
					goto __continue1394 -- 8012
				end -- 8012
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 8014
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 8014
					g = b.y1 -- 8017
				end -- 8017
			end -- 8017
			::__continue1394:: -- 8017
			i = i + 1 -- 8009
		end -- 8009
	end -- 8009
	return g -- 8020
end -- 7999
function Play.prototype.updateCamera(self, dt) -- 8023
	local p = self.player -- 8024
	local tx = p.x + p.facing * 30 -- 8025
	local ty = p.y + CAM_LOOK_UP -- 8026
	local k = math.min(1, CAM_FOLLOW * dt) -- 8027
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 8028
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 8029
end -- 8023
function Play.prototype.clampCamera(self, w, h) -- 8033
	local room = self.room -- 8034
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 8035
	local spanX = room.maxX - room.minX -- 8036
	if spanX <= halfW * 2 then -- 8036
		self.cam.x = (room.minX + room.maxX) / 2 -- 8038
	else -- 8038
		self.cam.x = math.max( -- 8040
			room.minX + halfW, -- 8040
			math.min(room.maxX - halfW, self.cam.x) -- 8040
		) -- 8040
	end -- 8040
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 8043
	local spanY = room.height -- 8044
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 8045
	if spanY <= halfH * 2 then -- 8045
		self.cam.y = camY -- 8047
	else -- 8047
		self.cam.y = math.max( -- 8049
			camY, -- 8049
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 8049
		) -- 8049
	end -- 8049
end -- 8033
function Play.prototype.flashSet(self, text, t) -- 8053
	self.flash = text -- 8054
	self.flashT = t -- 8055
end -- 8053
function Play.prototype.statusText(self) -- 8059
	local p = self.player -- 8060
	local parts = {} -- 8061
	local who = self.childMode and "小满" or "周戍" -- 8062
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 8063
	if self.room.key == "prologue" then -- 8063
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8066
		if self.phase == "prologue-wake" then -- 8066
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 8068
		elseif self.phase == "prologue-shadow" then -- 8068
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 8070
		elseif self.phase == "prologue-escape" then -- 8070
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 8072
		elseif self.phase == "prologue-hide" then -- 8072
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 8074
		elseif self.phase == "prologue-wait" then -- 8074
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 8076
		elseif self.phase == "prologue-give" then -- 8076
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 8078
		else -- 8078
			parts[#parts + 1] = "跟随" -- 8080
		end -- 8080
		if self.paused then -- 8080
			parts[#parts + 1] = "已暂停" -- 8083
		end -- 8083
		return table.concat(parts, " · ") -- 8085
	end -- 8085
	if self.room.key == "street" then -- 8085
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8088
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8089
		if self.paused then -- 8089
			parts[#parts + 1] = "已暂停" -- 8091
		end -- 8091
		return table.concat(parts, " · ") -- 8093
	end -- 8093
	if self.room.key == "gate" then -- 8093
		local ____temp_209 -- 8096
		if self.room.story == nil then -- 8096
			____temp_209 = nil -- 8096
		else -- 8096
			____temp_209 = self.room.story.gate -- 8096
		end -- 8096
		local g = ____temp_209 -- 8096
		if g ~= nil then -- 8096
			parts[#parts + 1] = self:gateLabel() -- 8098
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 8099
				0, -- 8100
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 8100
			))) .. " 秒" -- 8100
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8101
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8102
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 8103
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 8104
			if self.gateFailCount > 0 then -- 8104
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 8106
			end -- 8106
			if self.flash ~= "" then -- 8106
				parts[#parts + 1] = self.flash -- 8109
			end -- 8109
		end -- 8109
		if self.paused then -- 8109
			parts[#parts + 1] = "已暂停" -- 8113
		end -- 8113
		return table.concat(parts, " · ") -- 8115
	end -- 8115
	if self.room.key == "xiaoman_journey" then -- 8115
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8118
		if p.x >= XIAOMAN_WORLD.towerApproachX or (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 8118
			if self.phase == "tower-wait" then -- 8118
				parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 8121
			elseif self.phase == "tower-knock" then -- 8121
				parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 8123
			elseif self.phase == "tower-enter" then -- 8123
				parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - XIAOMAN_WORLD.towerThresholdX + 0.5)) -- 8125
			elseif self.phase == "tower-desk" then -- 8125
				parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 8127
			elseif self.phase == "tower-given" then -- 8127
				parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 8129
			else -- 8129
				parts[#parts + 1] = "片尾" -- 8131
			end -- 8131
		elseif p.x >= XIAOMAN_WORLD.culvertX1 then -- 8131
			parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 8134
			parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 8135
		elseif p.x >= XIAOMAN_WORLD.outsideEndX then -- 8135
			parts[#parts + 1] = self.hasBottle and "有瓶" or (self.bottleFly ~= nil and "瓶在飞" or "空手") -- 8137
			parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 8138
			if self.passed then -- 8138
				parts[#parts + 1] = "已过桌" -- 8139
			end -- 8139
		else -- 8139
			parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 8141
			parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8142
		end -- 8142
		if self.paused then -- 8142
			parts[#parts + 1] = "已暂停" -- 8144
		end -- 8144
		return table.concat(parts, " · ") -- 8145
	end -- 8145
	if self.room.key == "forest" then -- 8145
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8148
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 8149
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 8150
		if self.caughtT > 0 then -- 8150
			parts[#parts + 1] = "复位中" -- 8152
		end -- 8152
		if self.paused then -- 8152
			parts[#parts + 1] = "已暂停" -- 8155
		end -- 8155
		return table.concat(parts, " · ") -- 8157
	end -- 8157
	if self.room.key == "tower" then -- 8157
		if self.phase == "tower-wait" then -- 8157
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 8161
		elseif self.phase == "tower-knock" then -- 8161
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 8163
		elseif self.phase == "tower-enter" then -- 8163
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 8165
		elseif self.phase == "tower-desk" then -- 8165
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 8167
		elseif self.phase == "tower-given" then -- 8167
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 8169
		else -- 8169
			parts[#parts + 1] = "片尾" -- 8171
		end -- 8171
		if self.paused then -- 8171
			parts[#parts + 1] = "已暂停" -- 8174
		end -- 8174
		return table.concat(parts, " · ") -- 8176
	end -- 8176
	if self.room.key == "village" then -- 8176
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8179
		if self.hasBottle then -- 8179
			parts[#parts + 1] = "有瓶" -- 8181
		elseif self.bottleFly ~= nil then -- 8181
			parts[#parts + 1] = "瓶在飞" -- 8183
		else -- 8183
			parts[#parts + 1] = "空手" -- 8185
		end -- 8185
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 8187
		if self.scavChase then -- 8187
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 8189
		end -- 8189
		if self.passed then -- 8189
			parts[#parts + 1] = "已过通行线" -- 8192
		end -- 8192
		if self.paused then -- 8192
			parts[#parts + 1] = "已暂停" -- 8195
		end -- 8195
		return table.concat(parts, " · ") -- 8197
	end -- 8197
	local isChild = self.childMode -- 8200
	if isChild then -- 8200
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8202
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 8203
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8204
	else -- 8204
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 8206
		if p.rollT > 0 then -- 8206
			parts[#parts + 1] = "翻滚中" -- 8208
		end -- 8208
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8210
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8211
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 8212
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 8213
	end -- 8213
	if self.checkpoint >= 0 then -- 8213
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 8216
	end -- 8216
	if self.paused then -- 8216
		parts[#parts + 1] = "已暂停" -- 8219
	end -- 8219
	return table.concat(parts, " · ") -- 8221
end -- 8059
function Play.prototype.aliveEnemies(self) -- 8225
	local n = 0 -- 8226
	local i = 0 -- 8227
	do -- 8227
		i = 0 -- 8228
		while i < #self.enemies do -- 8228
			if self.enemies[i + 1].alive then -- 8228
				n = n + 1 -- 8230
			end -- 8230
			i = i + 1 -- 8228
		end -- 8228
	end -- 8228
	return n -- 8233
end -- 8225
function Play.prototype.threatened(self) -- 8238
	do -- 8238
		local i = 0 -- 8239
		while i < #self.enemies do -- 8239
			local e = self.enemies[i + 1] -- 8240
			if e.alive and e.warnT > 0 then -- 8240
				return true -- 8242
			end -- 8242
			i = i + 1 -- 8239
		end -- 8239
	end -- 8239
	return false -- 8245
end -- 8238
function Play.prototype.gateSecondsLeft(self) -- 8248
	local ____temp_210 -- 8249
	if self.room.story == nil then -- 8249
		____temp_210 = nil -- 8249
	else -- 8249
		____temp_210 = self.room.story.gate -- 8249
	end -- 8249
	local g = ____temp_210 -- 8249
	if g == nil then -- 8249
		return 0 -- 8251
	end -- 8251
	return math.max( -- 8253
		0, -- 8253
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 8253
	) -- 8253
end -- 8248
function Play.prototype.gateLabel(self) -- 8256
	if self.phase == "gate-idle" then -- 8256
		return "待就位" -- 8258
	end -- 8258
	if self.phase == "gate-hold" then -- 8258
		return "守点中" -- 8261
	end -- 8261
	if self.phase == "gate-send" then -- 8261
		return "送别" -- 8264
	end -- 8264
	if self.phase == "gate-farewell" then -- 8264
		return "嘱咐 " .. tostring(self.phaseTick) -- 8267
	end -- 8267
	if self.phase == "gate-count" then -- 8267
		return "数数 " .. tostring(self.countTick) -- 8270
	end -- 8270
	return "她走" -- 8272
end -- 8256
function Play.prototype.dogLabel(self) -- 8276
	if self.dogState == "ear" then -- 8276
		return "转耳" -- 8278
	end -- 8278
	if self.dogState == "chase" then -- 8278
		return "追" -- 8281
	end -- 8281
	if self.dogState == "sniff" then -- 8281
		return "停" -- 8284
	end -- 8284
	if self.dogState == "back" then -- 8284
		return "回线" -- 8287
	end -- 8287
	return "巡逻" -- 8289
end -- 8276
function Play.prototype.doorXOf(self) -- 8292
	local ____temp_211 -- 8293
	if self.room.story == nil then -- 8293
		____temp_211 = nil -- 8293
	else -- 8293
		____temp_211 = self.room.story.tower -- 8293
	end -- 8293
	local t = ____temp_211 -- 8293
	return t == nil and 0 or t.doorX -- 8294
end -- 8292
function Play.prototype.scavLabel(self) -- 8298
	if self.scavState == "chase" then -- 8298
		return "追" -- 8300
	end -- 8300
	if self.scavState == "disengage" then -- 8300
		return "张望" -- 8303
	end -- 8303
	if self.scavState == "turn" then -- 8303
		return "转头" -- 8306
	end -- 8306
	if self.scavState == "walk" then -- 8306
		return "赶来" -- 8309
	end -- 8309
	if self.scavState == "stall" then -- 8309
		return "停住" -- 8312
	end -- 8312
	if self.scavState == "back" then -- 8312
		return "回位" -- 8315
	end -- 8315
	return "巡逻" -- 8317
end -- 8298
function Play.prototype.hintText(self) -- 8321
	if self.paused then -- 8321
		return "Esc 继续 · R 重置" -- 8323
	end -- 8323
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 8323
		if self:threatened() then -- 8323
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 8329
		end -- 8329
		if self.coverHug then -- 8329
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 8332
		end -- 8332
		if self.coverNear then -- 8332
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 8335
		end -- 8335
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 8337
	end -- 8337
	if self.flash ~= "" then -- 8337
		return self.flash -- 8340
	end -- 8340
	if self.room.key == "prologue" then -- 8340
		if self.phase == "prologue-wake" then -- 8340
			return "父亲在门外唤 · 小满睁眼" -- 8344
		end -- 8344
		if self.phase == "prologue-shadow" then -- 8344
			return "墙上两道人影 · 碗滚到脚边" -- 8347
		end -- 8347
		if self.phase == "prologue-escape" then -- 8347
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 8350
		end -- 8350
		if self.phase == "prologue-hide" then -- 8350
			return "柜门合上 · 屏住呼吸" -- 8353
		end -- 8353
		if self.phase == "prologue-wait" then -- 8353
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 8356
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 8357
		end -- 8357
		if self.phase == "prologue-give" then -- 8357
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 8360
		end -- 8360
		return "她跟着你了 · 两人一起走到门口 680" -- 8362
	end -- 8362
	if self.room.key == "street" then -- 8362
		if self:aliveEnemies() > 0 then -- 8362
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 8366
		end -- 8366
		return "清完了 · 两人一起走到右边检查站入口 900" -- 8368
	end -- 8368
	if self.room.key == "gate" then -- 8368
		local ____temp_212 -- 8371
		if self.room.story == nil then -- 8371
			____temp_212 = nil -- 8371
		else -- 8371
			____temp_212 = self.room.story.gate -- 8371
		end -- 8371
		local g = ____temp_212 -- 8371
		if g ~= nil then -- 8371
			if self.phase == "gate-idle" then -- 8371
				if self.gateNeedConfirm then -- 8371
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 8375
				end -- 8375
				if self:isGatePartnerReady() then -- 8375
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 8380
				end -- 8380
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 8384
			end -- 8384
			if self.phase == "gate-hold" then -- 8384
				if self.coveredFlash > 0 then -- 8384
					return "掩体挡下了这一枪 · 别露头" -- 8388
				end -- 8388
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 8390
			end -- 8390
			if self.phase == "gate-send" then -- 8390
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 8393
			end -- 8393
			if self.phase == "gate-farewell" then -- 8393
				return "城门送别 · 嘱咐她慢慢数到二十" -- 8396
			end -- 8396
			if self.phase == "gate-count" then -- 8396
				if self.countTick >= ____exports.GATE_COUNT_END then -- 8396
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 8400
				end -- 8400
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 8402
			end -- 8402
			return "她自己走 · 向右走出城门" -- 8404
		end -- 8404
	end -- 8404
	if self.room.key == "xiaoman_journey" then -- 8404
		local px = self.player.x -- 8408
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 8408
			if self.phase == "tower-wait" then -- 8408
				return "走到北塔门前点一次 E 敲两下" -- 8410
			end -- 8410
			if self.phase == "tower-knock" then -- 8410
				return "敲两下 · 等守卒开门" -- 8411
			end -- 8411
			if self.phase == "tower-enter" then -- 8411
				return "跨过门槛走进值夜室" -- 8412
			end -- 8412
			if self.phase == "tower-desk" then -- 8412
				return "走到值夜桌前长按 E 交出红布袋、铜腰牌与纸条" -- 8413
			end -- 8413
			if self.phase == "tower-given" then -- 8413
				return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 8414
			end -- 8414
			return "片尾 · 点 E 再玩一次，回到序章" -- 8415
		end -- 8415
		if px >= XIAOMAN_WORLD.culvertX1 then -- 8415
			if self.dogState == "chase" then -- 8415
				return "狗在追 · 蹲进树根窄洞或高草丛，或过溪上山道甩开" -- 8418
			end -- 8418
			if self.dogState == "ear" then -- 8418
				return "狗转耳朵了 · 停下或蹲下别出声" -- 8419
			end -- 8419
			if px >= XIAOMAN_WORLD.forestCreekX0 then -- 8419
				return "沿青石山道一直往右走，北塔亮着暖灯" -- 8420
			end -- 8420
			return "草后等、Shift 慢走、Ctrl 蹲 · 穿过夜林到溪湾" -- 8421
		end -- 8421
		if px >= XIAOMAN_WORLD.outsideEndX then -- 8421
			if self.bottleFly ~= nil then -- 8421
				return "等瓶子落地 · 触地才发声" -- 8424
			end -- 8424
			if self.hasBottle then -- 8424
				return "按住 F 瞄，准星圈就是落点，松手投往右侧铁盆或砖地" -- 8425
			end -- 8425
			if self.passed then -- 8425
				return "右院墙底砖拱暗渠 · 蹲下贴右钻进北塔密林" -- 8426
			end -- 8426
			return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过木桌" -- 8427
		end -- 8427
		if self.focusCart then -- 8427
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 8429
		end -- 8429
		if not self.cartDocked then -- 8429
			return "上石阶拉动红布车入窝，再下阶蹲过低拱" -- 8430
		end -- 8430
		return "车已入窝 · 蹲过低拱，翻过墙根双阶进荒村" -- 8431
	end -- 8431
	if self.room.key == "forest" then -- 8431
		if self.dogState == "chase" then -- 8431
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 8435
		end -- 8435
		if self.dogState == "ear" then -- 8435
			return "狗转耳朵了 · 停下或蹲下别出声" -- 8438
		end -- 8438
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 8440
	end -- 8440
	if self.room.key == "tower" then -- 8440
		if self.phase == "tower-wait" then -- 8440
			return "走到门前 445 点一次 E 敲两下" -- 8444
		end -- 8444
		if self.phase == "tower-knock" then -- 8444
			return "敲两下 · 等门开" -- 8447
		end -- 8447
		if self.phase == "tower-given" then -- 8447
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 8450
		end -- 8450
		return "片尾 · 点 E 再玩一次，回到序章" -- 8452
	end -- 8452
	if self.room.key == "village" then -- 8452
		if self.bottleFly ~= nil then -- 8452
			return "等瓶子落地 · 触地才发声" -- 8456
		end -- 8456
		if self.hasBottle then -- 8456
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 8459
		end -- 8459
		if self.passed then -- 8459
			return "右侧暗渠口 · 蹲下向后墙走" -- 8462
		end -- 8462
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 8464
	end -- 8464
	if self.room.key == "outside" then -- 8464
		if self.focusCart then -- 8464
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 8468
		end -- 8468
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 8470
	end -- 8470
	if self.escort.state == "frozen" then -- 8470
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 8470
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 8474
		end -- 8474
		return "小满吓住了 · 走过去，靠近再点 E" -- 8476
	end -- 8476
	if self.escort.state == "calming" then -- 8476
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 8479
	end -- 8479
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 8481
end -- 8321
__TS__SetDescriptor( -- 8321
	Play.prototype, -- 8321
	"paused", -- 8321
	{ -- 8321
		get = function(self) -- 8321
			return self.isPaused -- 824
		end, -- 824
		set = function(self, value) -- 824
			self.isPaused = value -- 826
			if value then -- 826
				self.jumpBufT = 0 -- 827
			end -- 827
		end -- 827
	}, -- 827
	true -- 827
) -- 827
return ____exports -- 827