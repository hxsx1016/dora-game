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
function makeActor(room, index) -- 8506
	local sp = room.spawns -- 8507
	if index < 0 or index >= #sp then -- 8507
		return { -- 8509
			x = 0, -- 8509
			y = 0, -- 8509
			depth = 0, -- 8509
			depthSpeed = 0, -- 8509
			vx = 0, -- 8509
			vy = 0, -- 8509
			w = CHILD_W, -- 8509
			h = CHILD_H, -- 8509
			onGround = true, -- 8509
			facing = 1, -- 8509
			crouch = false, -- 8509
			rollT = 0, -- 8509
			covered = false, -- 8509
			alive = false -- 8509
		} -- 8509
	end -- 8509
	local s = sp[index + 1] -- 8511
	local child = s.h < SOLDIER_H -- 8512
	local ground = room.depth -- 8513
	local depth = ground == nil and 0 or math.max( -- 8514
		ground.min, -- 8514
		math.min(ground.max, s.depth or 0) -- 8514
	) -- 8514
	return { -- 8515
		x = s.x, -- 8516
		y = s.y, -- 8516
		depth = depth, -- 8516
		depthSpeed = 0, -- 8516
		vx = 0, -- 8516
		vy = 0, -- 8516
		w = child and CHILD_W or SOLDIER_W, -- 8517
		h = child and CHILD_H or SOLDIER_H, -- 8518
		onGround = true, -- 8519
		facing = 1, -- 8519
		crouch = false, -- 8519
		rollT = 0, -- 8519
		covered = false, -- 8519
		alive = true -- 8519
	} -- 8519
end -- 8519
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 8524
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 8525
end -- 8524
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 8532
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 8533
end -- 8532
function rayInterval(origin, direction, min, max) -- 8540
	if direction == 0 then -- 8540
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 8542
	end -- 8542
	local a = (min - origin) / direction -- 8544
	local b = (max - origin) / direction -- 8545
	return { -- 8546
		min = math.min(a, b), -- 8546
		max = math.max(a, b) -- 8546
	} -- 8546
end -- 8546
function hitBox(ray, box) -- 8550
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 8551
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 8552
	local enter = math.max(0, x.min, y.min) -- 8553
	local leave = math.min(99999, x.max, y.max) -- 8554
	if box.depth ~= nil then -- 8554
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 8556
		enter = math.max(enter, depth.min) -- 8557
		leave = math.min(leave, depth.max) -- 8558
	end -- 8558
	return leave >= enter and enter or -1 -- 8560
end -- 8560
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
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 or math.abs(self.player.x - (self.ox + 638)) <= 104 -- 1662
	local nearLamp = self.player.x >= self.ox + 1058 and self.player.x <= self.ox + 1360 -- 1664
	if self.phase == "museum-cabinet" then -- 1664
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1664
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1667
			return true -- 1668
		end -- 1668
		if target == "enter_hall" or target == "cabinet_auto" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1668
			self.pendingMuseumIntentTarget = "cabinet" -- 1673
			return true -- 1674
		end -- 1674
	end -- 1674
	if self.phase == "museum-hall" then -- 1674
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1674
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1679
			return true -- 1680
		end -- 1680
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1680
			self.pendingMuseumIntentTarget = "hall" -- 1683
			return true -- 1684
		end -- 1684
	end -- 1684
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1684
		self.pendingMuseumIntentTarget = "lamp" -- 1690
		return true -- 1691
	end -- 1691
	if self.phase == "museum-return" then -- 1691
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1691
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1696
			return true -- 1697
		end -- 1697
	end -- 1697
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1697
		self.pendingMuseumIntentTarget = "done" -- 1701
		return true -- 1702
	end -- 1702
	return false -- 1704
end -- 1658
function Play.prototype.captureCheckpoint(self, id) -- 1708
	local inv = self.run.inventory -- 1709
	self.checkpointSnap = { -- 1710
		id = id, -- 1711
		wood = inv.wood, -- 1712
		bell = inv.bell, -- 1713
		scrap = inv.scrap, -- 1714
		wedge = inv.wedge, -- 1715
		ammo = inv.ammo, -- 1716
		shield = inv.shield, -- 1717
		pass = inv.pass, -- 1718
		quickbelt = inv.quickbelt, -- 1719
		crafted = self.run.story.craftedWeapon, -- 1720
		equipped = self.equippedWeapon, -- 1721
		carry = self.carryOn -- 1722
	} -- 1722
	self.run.story.cp = self.checkpointSnap -- 1724
end -- 1708
function Play.prototype.applyCheckpointSnap(self, id) -- 1728
	local snap = self.run.story.cp -- 1729
	if snap == nil or snap.id ~= id then -- 1729
		return false -- 1731
	end -- 1731
	self.checkpointSnap = snap -- 1733
	local inv = self.run.inventory -- 1734
	inv.wood = snap.wood -- 1735
	inv.bell = snap.bell -- 1736
	inv.scrap = snap.scrap -- 1737
	inv.wedge = snap.wedge -- 1738
	inv.ammo = snap.ammo -- 1739
	inv.shield = snap.shield -- 1740
	inv.pass = snap.pass -- 1741
	inv.quickbelt = snap.quickbelt -- 1742
	self.run.story.craftedWeapon = snap.crafted -- 1743
	self.equippedWeapon = snap.equipped -- 1744
	self.run.story.equippedWeapon = snap.equipped -- 1745
	self.carryOn = snap.carry -- 1746
	self.run.story.carry = snap.carry -- 1747
	self.craftBench.active = false -- 1748
	self:syncCraftBench() -- 1749
	return true -- 1750
end -- 1728
function Play.prototype.restoreStory(self) -- 1753
	local story = self.run.story -- 1754
	if story == nil then -- 1754
		return -- 1756
	end -- 1756
	if story.maxHp > 0 then -- 1756
		self.maxHp = story.maxHp -- 1759
		self.hp = math.max( -- 1760
			1, -- 1760
			math.min(story.hp, story.maxHp) -- 1760
		) -- 1760
	end -- 1760
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1760
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1763
	end -- 1763
	self.storyRoute = story.route -- 1765
	self.storySettled = story.settled -- 1766
	self.hpAtGate = story.hpAtGate -- 1767
	self.maxHpAtGate = story.maxHpAtGate -- 1768
	self.handDone = story.handDone -- 1769
	self.lineSaid = story.lineSaid -- 1770
	self.tied = story.handDone -- 1771
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1772
	self.museumReturn = story.museumReturn -- 1773
	story.museumReturn = false -- 1774
	self.escortDone = story.escortDone -- 1775
	self:syncCraftBench() -- 1776
	if (self.room.key == "outside" or self.room.key == "xiaoman_journey") and story.segments.outside_cart == true then -- 1776
		self.cartAxle = self.room.cart.endX -- 1778
		self.cartDocked = true -- 1779
	end -- 1779
	if self.room.key == "xiaoman_journey" and story.segments.village_passed == true then -- 1779
		self.passed = true -- 1782
	end -- 1782
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1784
	self.waterSeen = story.segments.water_lantern == true -- 1786
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1786
		self:applyCheckpointSnap(self.checkpoint) -- 1789
	end -- 1789
	if self.room.key == "gatepath" and self.carryOn then -- 1789
		self.phase = "gatepath-carry" -- 1793
		self.pathDone = true -- 1794
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1795
	end -- 1795
	if self.room.key == "tower" and story.route == "soldier" then -- 1795
		self.carryOn = false -- 1799
		self.run.story.carry = false -- 1800
		self.player.w = SOLDIER_W -- 1801
		self.player.h = SOLDIER_H -- 1802
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1803
		self.partner = { -- 1804
			x = math.max(self.ox + 408, self.player.x - 24), -- 1805
			y = 0, -- 1806
			depth = 0, -- 1807
			depthSpeed = 0, -- 1808
			vx = 0, -- 1809
			vy = 0, -- 1810
			w = CHILD_W, -- 1811
			h = CHILD_H, -- 1812
			onGround = true, -- 1813
			facing = 1, -- 1814
			crouch = false, -- 1815
			rollT = 0, -- 1816
			covered = false, -- 1817
			alive = true -- 1818
		} -- 1818
	end -- 1818
	if self.room.key == "tower" or self.room.key == "xiaoman_journey" then -- 1818
		if story.segments.tower_door == true then -- 1818
			self:openTowerDoor() -- 1824
		end -- 1824
		self.towerHanded = story.segments.tower_handover == true -- 1826
		self.deskHold = 0 -- 1827
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1827
			self.phase = story.phase -- 1829
			self.phaseTick = story.phaseTick -- 1830
			if story.phase == "tower-knock" then -- 1830
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1832
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1832
				self:writeTowerNames() -- 1834
			end -- 1834
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1834
				local deskL = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerDeskX0 or self.ox + TOWER_DESK.x -- 1837
				self.player.x = deskL - self.player.w / 2 -- 1838
				self.player.y = 0 -- 1839
				if story.route == "soldier" and self.partner.alive then -- 1839
					self.partner.x = self.player.x - 28 -- 1841
					self.partner.y = 0 -- 1842
					self.partner.facing = 1 -- 1843
				end -- 1843
			end -- 1843
		end -- 1843
	end -- 1843
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1843
		local ph = story.phase -- 1850
		if self.room.key == "city_night" and ph == "city-explore" then -- 1850
			self.phase = "city-explore" -- 1852
			self.run.joined = true -- 1853
			self.partner.crouch = false -- 1854
			self.partner.h = CHILD_H -- 1855
			self.partner.alive = true -- 1856
			return -- 1857
		end -- 1857
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1857
			self.phase = ph -- 1860
			self.phaseTick = story.phaseTick -- 1861
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1862
			self.player.y = 0 -- 1863
			self.player.depth = 0 -- 1864
			self.player.vx = 0 -- 1865
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1867
			self.partner.y = 0 -- 1868
			self.partner.depth = 0 -- 1869
			self.partner.vx = 0 -- 1870
			self.partner.alive = true -- 1871
			if ph == "prologue-follow" then -- 1871
				self.partner.crouch = false -- 1873
				self.partner.h = CHILD_H -- 1874
			else -- 1874
				self.partner.crouch = true -- 1876
				self.partner.h = CHILD_CROUCH_H -- 1877
			end -- 1877
			self.cam.x = self.player.x -- 1879
			return -- 1880
		end -- 1880
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1880
			return -- 1883
		end -- 1883
	end -- 1883
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1883
		return -- 1887
	end -- 1887
	local ____temp_65 -- 1889
	if self.room.story == nil then -- 1889
		____temp_65 = nil -- 1889
	else -- 1889
		____temp_65 = self.room.story.gate -- 1889
	end -- 1889
	local g = ____temp_65 -- 1889
	if g == nil then -- 1889
		return -- 1891
	end -- 1891
	if story.phase == "gate-send" then -- 1891
		self.phase = "gate-send" -- 1895
		self.gateTick = g.holdTicks -- 1896
		self.gateSpawned = #GATE_WAVE_MARKS -- 1897
		self.enemies = {} -- 1898
		self.player.x = self.ox + g.doorX - 40 -- 1899
		self.player.y = 0 -- 1900
		self.player.depth = 0 -- 1901
		self.player.vx = 0 -- 1902
		self.player.vy = 0 -- 1903
		self.player.onGround = true -- 1904
		self.partner.x = self.ox + g.waitX -- 1905
		self.partner.y = 0 -- 1906
		self.partner.depth = 0 -- 1907
		self.partner.alive = true -- 1908
		self.cam.x = self.player.x -- 1909
		self.handTicks = 0 -- 1910
		self.handArmed = false -- 1911
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1912
		return -- 1913
	end -- 1913
	if not story.settled then -- 1913
		return -- 1916
	end -- 1916
	self.gateTick = g.holdTicks -- 1919
	self.gateSpawned = #GATE_WAVE_MARKS -- 1920
	self.enemies = {} -- 1921
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1921
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1923
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1924
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1925
		self:swapToChild(g.doorX + 30) -- 1926
		self.countPrevMove = 0 -- 1927
		self.countArmed = false -- 1928
		return -- 1929
	end -- 1929
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1929
		self.phase = story.phase -- 1932
		self.countTick = ____exports.GATE_COUNT_END -- 1933
		self.gateCountDoneEmitted = true -- 1934
		self.phaseTick = story.phaseTick -- 1935
		self:swapToChild(g.doorX + 30) -- 1936
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1937
			0, -- 1937
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1937
		) -- 1937
		self.handArmed = false -- 1938
	end -- 1938
end -- 1753
function Play.prototype.buildWorld(self) -- 1943
	local room = self.room -- 1944
	self.boxes = {} -- 1945
	self.floors = {} -- 1946
	local i = 0 -- 1947
	do -- 1947
		i = 0 -- 1948
		while i < #room.floors do -- 1948
			local f = room.floors[i + 1] -- 1949
			local ____self_floors_71 = self.floors -- 1950
			local ____f_x0_67 = f.x0 -- 1951
			local ____f_x1_68 = f.x1 -- 1951
			local ____f_y_69 = f.y -- 1951
			local ____f_y_70 = f.y -- 1951
			local ____temp_66 -- 1952
			if room.depth == nil then -- 1952
				____temp_66 = nil -- 1952
			else -- 1952
				____temp_66 = f.depth -- 1952
			end -- 1952
			____self_floors_71[#____self_floors_71 + 1] = { -- 1950
				x0 = ____f_x0_67, -- 1951
				x1 = ____f_x1_68, -- 1951
				y0 = ____f_y_69, -- 1951
				y1 = ____f_y_70, -- 1951
				depth = ____temp_66 -- 1952
			} -- 1952
			i = i + 1 -- 1948
		end -- 1948
	end -- 1948
	do -- 1948
		i = 0 -- 1955
		while i < #room.solids do -- 1955
			local s = room.solids[i + 1] -- 1956
			if not s.decorative then -- 1956
				local ____self_boxes_83 = self.boxes -- 1962
				local ____s_x_74 = s.x -- 1963
				local ____temp_75 = s.x + s.w -- 1963
				local ____s_y_76 = s.y -- 1963
				local ____temp_77 = s.y + s.h -- 1963
				local ____temp_72 -- 1964
				if room.depth == nil then -- 1964
					____temp_72 = nil -- 1964
				else -- 1964
					____temp_72 = s.depth -- 1964
				end -- 1964
				local ____temp_78 = s.passable == true -- 1965
				local ____s_label_79 = s.label -- 1965
				local ____s_id_80 = s.id -- 1966
				local ____temp_81 = s.soft == true -- 1966
				local ____temp_82 = s.hidden == true -- 1966
				local ____temp_73 -- 1967
				if s.breakable == nil then -- 1967
					____temp_73 = nil -- 1967
				else -- 1967
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1967
				end -- 1967
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1962
					x0 = ____s_x_74, -- 1963
					x1 = ____temp_75, -- 1963
					y0 = ____s_y_76, -- 1963
					y1 = ____temp_77, -- 1963
					depth = ____temp_72, -- 1964
					passable = ____temp_78, -- 1965
					label = ____s_label_79, -- 1965
					id = ____s_id_80, -- 1966
					soft = ____temp_81, -- 1966
					hidden = ____temp_82, -- 1966
					breakable = ____temp_73, -- 1967
					interact = s.interact -- 1968
				} -- 1968
			end -- 1968
			i = i + 1 -- 1955
		end -- 1955
	end -- 1955
	local arch = room.arch -- 1972
	if arch.h > 0 then -- 1972
		local bottom = arch.y + arch.h -- 1974
		local ____self_boxes_88 = self.boxes -- 1975
		local ____arch_x0_85 = arch.x0 -- 1976
		local ____arch_x1_86 = arch.x1 -- 1976
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1976
		local ____temp_84 -- 1977
		if room.depth == nil then -- 1977
			____temp_84 = nil -- 1977
		else -- 1977
			____temp_84 = arch.depth or room.depth -- 1977
		end -- 1977
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1975
			x0 = ____arch_x0_85, -- 1976
			x1 = ____arch_x1_86, -- 1976
			y0 = bottom, -- 1976
			y1 = ____temp_87, -- 1976
			depth = ____temp_84, -- 1977
			label = arch.label -- 1978
		} -- 1978
	end -- 1978
	if room.arches ~= nil then -- 1978
		do -- 1978
			i = 0 -- 1982
			while i < #room.arches do -- 1982
				local extra = room.arches[i + 1] -- 1983
				if extra.h > 0 then -- 1983
					local bottom = extra.y + extra.h -- 1985
					local ____self_boxes_93 = self.boxes -- 1986
					local ____extra_x0_90 = extra.x0 -- 1987
					local ____extra_x1_91 = extra.x1 -- 1987
					local ____temp_92 = bottom + (extra.thickness or 1) -- 1987
					local ____temp_89 -- 1988
					if room.depth == nil then -- 1988
						____temp_89 = nil -- 1988
					else -- 1988
						____temp_89 = extra.depth or room.depth -- 1988
					end -- 1988
					____self_boxes_93[#____self_boxes_93 + 1] = { -- 1986
						x0 = ____extra_x0_90, -- 1987
						x1 = ____extra_x1_91, -- 1987
						y0 = bottom, -- 1987
						y1 = ____temp_92, -- 1987
						depth = ____temp_89, -- 1988
						label = extra.label -- 1989
					} -- 1989
				end -- 1989
				i = i + 1 -- 1982
			end -- 1982
		end -- 1982
	end -- 1982
	do -- 1982
		i = 0 -- 1994
		while i < #room.stairs do -- 1994
			local st = room.stairs[i + 1] -- 1995
			local n = st.steps + 1 -- 1996
			local stepW = (st.x1 - st.x0) / n -- 1997
			local k = 0 -- 1998
			do -- 1998
				k = 0 -- 1999
				while k < n do -- 1999
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 2000
					local x0 = st.x0 + stepW * k -- 2001
					local ____self_boxes_97 = self.boxes -- 2004
					local ____temp_95 = x0 + stepW -- 2005
					local ____temp_96 = -8 -- 2005
					local ____temp_94 -- 2006
					if room.depth == nil then -- 2006
						____temp_94 = nil -- 2006
					else -- 2006
						____temp_94 = st.depth -- 2006
					end -- 2006
					____self_boxes_97[#____self_boxes_97 + 1] = { -- 2004
						x0 = x0, -- 2005
						x1 = ____temp_95, -- 2005
						y0 = ____temp_96, -- 2005
						y1 = y, -- 2005
						depth = ____temp_94, -- 2006
						passable = true, -- 2007
						crouchStep = st.crouchStep -- 2007
					} -- 2007
					k = k + 1 -- 1999
				end -- 1999
			end -- 1999
			i = i + 1 -- 1994
		end -- 1994
	end -- 1994
end -- 1943
function Play.prototype.setupCampaign(self) -- 2017
	local wr = self.room -- 2018
	local c = wr.campaign -- 2019
	if c == nil then -- 2019
		return -- 2021
	end -- 2021
	self.roomStartTick = self.run.ticks -- 2023
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 2024
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 2024
		self.run.joined = true -- 2029
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 2029
		local ____self_run_102 = self.run -- 2032
		local ____temp_101 -- 2032
		if wr.key == "s2-drygoods" then -- 2032
			local ____temp_100 = self.run.route ~= "drygoods" -- 2033
			if not ____temp_100 then -- 2033
				local ____opt_98 = self.run.props.s2_board -- 2033
				____temp_100 = (____opt_98 and ____opt_98.broken) == true -- 2033
			end -- 2033
			____temp_101 = ____temp_100 -- 2033
		else -- 2033
			____temp_101 = wr.key == "c1-yard" and self.run.c1Latch -- 2034
		end -- 2034
		____self_run_102.joined = ____temp_101 -- 2032
	end -- 2032
	local x = wr.minX + 60 -- 2036
	local y = 0 -- 2037
	local depth = 0 -- 2038
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 2038
		x = wr.minX + 210 -- 2040
		depth = -32 -- 2041
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 2041
		x = wr.minX + 40 -- 2043
		y = 32 -- 2044
		depth = 32 -- 2045
	end -- 2045
	self.player = { -- 2047
		x = x, -- 2048
		y = y, -- 2048
		depth = depth, -- 2048
		depthSpeed = 0, -- 2048
		vx = 0, -- 2048
		vy = 0, -- 2048
		w = SOLDIER_W, -- 2049
		h = SOLDIER_H, -- 2049
		onGround = y <= 0, -- 2049
		facing = 1, -- 2049
		crouch = false, -- 2049
		rollT = 0, -- 2049
		covered = false, -- 2049
		alive = true -- 2049
	} -- 2049
	resetNavState(self.partnerNav) -- 2051
	self.coyoteT = 0 -- 2052
	self.jumpBufT = 0 -- 2053
	self.playerJumped = false -- 2054
	self.jumpCutActive = false -- 2055
	self.partner = { -- 2056
		x = x + 60, -- 2057
		y = y, -- 2057
		depth = depth, -- 2057
		depthSpeed = 0, -- 2057
		vx = 0, -- 2057
		vy = 0, -- 2057
		w = CHILD_W, -- 2058
		h = CHILD_H, -- 2058
		onGround = y <= 0, -- 2058
		facing = 1, -- 2058
		crouch = false, -- 2058
		rollT = 0, -- 2058
		covered = false, -- 2058
		alive = true -- 2058
	} -- 2058
	self.cam.x = x -- 2060
	self.cam.y = y + CAM_LOOK_UP -- 2061
	self.phase = "run" -- 2062
	self.hp = self.maxHp -- 2063
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 2063
		if self.run.story.talents == nil then -- 2063
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 2066
		end -- 2066
		local st = self.run.story.talents -- 2068
		local variants = ESCORT_VARIANTS[wr.key] -- 2069
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 2069
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 2071
		else -- 2071
			st.variant = 0 -- 2073
		end -- 2073
		if wr.key == "escort3" or wr.key == "north_road" then -- 2073
			if st.room ~= wr.key then -- 2073
				st.room = wr.key -- 2079
				st.deferred = true -- 2080
				st.offers = {} -- 2081
			end -- 2081
		else -- 2081
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 2084
		end -- 2084
	end -- 2084
	self:buildEnemies() -- 2087
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2088
	local i = 0 -- 2089
	do -- 2089
		i = 0 -- 2090
		while i < #self.boxes do -- 2090
			do -- 2090
				local b = self.boxes[i + 1] -- 2091
				if b.id == nil then -- 2091
					goto __continue262 -- 2093
				end -- 2093
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2093
					b.broken = true -- 2097
					goto __continue262 -- 2098
				end -- 2098
				local st = self.run.props[b.id] -- 2100
				if st ~= nil then -- 2100
					b.broken = st.broken -- 2102
					local ____temp_103 -- 2103
					if b.breakable == nil then -- 2103
						____temp_103 = nil -- 2103
					else -- 2103
						____temp_103 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2103
					end -- 2103
					b.breakable = ____temp_103 -- 2103
					b.hidden = b.hidden == true and st.revealed ~= true -- 2104
					if b.hidden then -- 2104
						b.broken = true -- 2106
					end -- 2106
				elseif b.hidden == true then -- 2106
					b.broken = true -- 2110
				end -- 2110
			end -- 2110
			::__continue262:: -- 2110
			i = i + 1 -- 2090
		end -- 2090
	end -- 2090
	if wr.cart.bodyW > 0 then -- 2090
		self.cartAxle = wr.cart.startX -- 2114
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2114
			self.cartAxle = wr.cart.endX -- 2116
			self.cartDocked = true -- 2117
		end -- 2117
	end -- 2117
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2120
end -- 2017
function Play.prototype.log(self, line) -- 2123
	local ____self_run_log_104 = self.run.log -- 2123
	____self_run_log_104[#____self_run_log_104 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2124
	if #self.run.log > 120 then -- 2124
		table.remove(self.run.log, 1) -- 2126
	end -- 2126
end -- 2123
function Play.prototype.setupCityNightProps(self) -- 2131
	local wr = self.room -- 2132
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2133
	local i = 0 -- 2134
	do -- 2134
		i = 0 -- 2135
		while i < #self.boxes do -- 2135
			do -- 2135
				local b = self.boxes[i + 1] -- 2136
				if b.id == nil then -- 2136
					goto __continue274 -- 2138
				end -- 2138
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2138
					b.broken = true -- 2141
					goto __continue274 -- 2142
				end -- 2142
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2142
					b.broken = true -- 2145
					goto __continue274 -- 2146
				end -- 2146
				local st = self.run.props[b.id] -- 2148
				if st ~= nil then -- 2148
					b.broken = st.broken -- 2150
					local ____temp_105 -- 2151
					if b.breakable == nil then -- 2151
						____temp_105 = nil -- 2151
					else -- 2151
						____temp_105 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2151
					end -- 2151
					b.breakable = ____temp_105 -- 2151
					b.hidden = b.hidden == true and st.revealed ~= true -- 2152
					if b.hidden then -- 2152
						b.broken = true -- 2154
					end -- 2154
				elseif b.hidden == true then -- 2154
					b.broken = true -- 2157
				end -- 2157
			end -- 2157
			::__continue274:: -- 2157
			i = i + 1 -- 2135
		end -- 2135
	end -- 2135
	if wr.cart.bodyW > 0 then -- 2135
		self.cartAxle = wr.cart.startX -- 2161
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2161
			self.cartAxle = wr.cart.endX -- 2163
			self.cartDocked = true -- 2164
		end -- 2164
	end -- 2164
end -- 2131
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2170
	if self.room.key ~= "city_night" then -- 2170
		return -- 2172
	end -- 2172
	self.cityZone = math.max( -- 2174
		0, -- 2174
		math.min(3, zoneIdx) -- 2174
	) -- 2174
	self.childMode = false -- 2175
	self.player.w = SOLDIER_W -- 2176
	self.player.h = SOLDIER_H -- 2177
	self.partner.alive = true -- 2178
	self.partner.crouch = false -- 2179
	self.partner.h = CHILD_H -- 2180
	if self.cityZone == 0 then -- 2180
		self.phase = "prologue-wait" -- 2182
		self:placeActorSafely(self.player, 260, 0, 0) -- 2183
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2184
		self.partner.crouch = true -- 2185
		self.partner.h = CHILD_CROUCH_H -- 2186
	elseif self.cityZone == 1 then -- 2186
		self.phase = "city-explore" -- 2188
		self.run.joined = true -- 2189
		self.checkpoint = 980 -- 2190
		self:placeActorSafely(self.player, 990, 0, 0) -- 2191
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2192
	elseif self.cityZone == 2 then -- 2192
		self.phase = "city-explore" -- 2194
		self.run.joined = true -- 2195
		self.checkpoint = 2780 -- 2196
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2197
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2198
		local i = 0 -- 2200
		do -- 2200
			i = 0 -- 2201
			while i < #self.enemies do -- 2201
				if self.enemies[i + 1].x < 2600 then -- 2201
					self.enemies[i + 1].alive = false -- 2203
				end -- 2203
				i = i + 1 -- 2201
			end -- 2201
		end -- 2201
	else -- 2201
		self.phase = "gate-idle" -- 2207
		self.run.joined = true -- 2208
		self.run.c1Latch = true -- 2209
		self.run.c2Latch = true -- 2210
		self.cartDocked = true -- 2211
		if self.room.cart ~= nil then -- 2211
			self.cartAxle = self.room.cart.endX -- 2213
		end -- 2213
		self.checkpoint = 5560 -- 2215
		self.enemies = {} -- 2216
		local bi = 0 -- 2217
		do -- 2217
			bi = 0 -- 2218
			while bi < #self.boxes do -- 2218
				local bid = self.boxes[bi + 1].id -- 2219
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2219
					self.boxes[bi + 1].broken = true -- 2221
				end -- 2221
				bi = bi + 1 -- 2218
			end -- 2218
		end -- 2218
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2224
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2225
	end -- 2225
	resetNavState(self.partnerNav) -- 2227
	self.cam.x = self.player.x -- 2228
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2229
end -- 2170
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2233
	if self.room.key ~= "north_road" then -- 2233
		return -- 2235
	end -- 2235
	local z = math.max( -- 2237
		0, -- 2237
		math.min(2, zoneIdx) -- 2237
	) -- 2237
	self.run.joined = true -- 2238
	self.run.story.route = "soldier" -- 2239
	self.storyRoute = "soldier" -- 2240
	self.storySettled = true -- 2241
	if z == 0 then -- 2241
		self.northCarryDone = false -- 2243
		self.northBenchRestDone = false -- 2244
		self.carryOn = false -- 2245
		self.run.story.carry = false -- 2246
		self:placeActorSafely(self.player, 80, 0, 0) -- 2247
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2248
	elseif z == 1 then -- 2248
		self.northCarryDone = true -- 2250
		self.northBenchRestDone = true -- 2251
		self.carryOn = false -- 2252
		self.run.story.carry = false -- 2253
		self.checkpoint = 2480 -- 2254
		if self.run.inventory.wood < 2 then -- 2254
			self.run.inventory.wood = 2 -- 2256
		end -- 2256
		if self.run.inventory.bell < 2 then -- 2256
			self.run.inventory.bell = 2 -- 2257
		end -- 2257
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2258
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2259
		local i = 0 -- 2260
		do -- 2260
			i = 0 -- 2261
			while i < #self.enemies do -- 2261
				if self.enemies[i + 1].x < 2200 then -- 2261
					self.enemies[i + 1].alive = false -- 2263
				end -- 2263
				i = i + 1 -- 2261
			end -- 2261
		end -- 2261
	else -- 2261
		self.northCarryDone = true -- 2267
		self.northBenchRestDone = true -- 2268
		self.carryOn = true -- 2269
		self.run.story.carry = true -- 2270
		self.checkpoint = 3420 -- 2271
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2272
		self:carryPose() -- 2273
		local i = 0 -- 2274
		do -- 2274
			i = 0 -- 2275
			while i < #self.enemies do -- 2275
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2275
					self.enemies[i + 1].alive = false -- 2277
				end -- 2277
				i = i + 1 -- 2275
			end -- 2275
		end -- 2275
	end -- 2275
	resetNavState(self.partnerNav) -- 2281
	self.cam.x = self.player.x -- 2282
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2283
end -- 2233
function Play.prototype.applyXiaomanJourneyZone(self, zoneIdx) -- 2287
	if self.room.key ~= "xiaoman_journey" then -- 2287
		return -- 2289
	end -- 2289
	local z = math.max( -- 2291
		0, -- 2291
		math.min(3, zoneIdx) -- 2291
	) -- 2291
	self.childMode = true -- 2292
	self.storyRoute = "child" -- 2293
	self.storySettled = true -- 2294
	self.run.story.route = "child" -- 2295
	self.run.story.settled = true -- 2296
	self.run.story.countTick = ____exports.GATE_COUNT_END -- 2297
	self.countTick = ____exports.GATE_COUNT_END -- 2298
	self.scavX = XIAOMAN_WORLD.scavHomeX -- 2299
	self.scavDepth = SCAVENGER_DEPTH -- 2300
	self.scavTargetDepth = SCAVENGER_DEPTH -- 2301
	self.scavState = "patrol" -- 2302
	self.scavChase = false -- 2303
	self.scavSee = 0 -- 2304
	self.scavT = 0 -- 2305
	resetNavState(self.scavNav) -- 2306
	self.dogX = XIAOMAN_WORLD.dogHomeX -- 2307
	self.dogDepth = DOG_DEPTH -- 2308
	self.dogTargetDepth = DOG_DEPTH -- 2309
	self.dogState = "patrol" -- 2310
	self.dogT = 0 -- 2311
	resetNavState(self.dogNav) -- 2312
	if z == 0 then -- 2312
		self.phase = "journey" -- 2315
		self.cartDocked = false -- 2316
		self.cartAxle = self.room.cart.startX -- 2317
		self.passed = false -- 2318
		self.checkpoint = XIAOMAN_WORLD.cpGate -- 2319
		self:placeActorSafely(self.player, 100, 0, 0) -- 2320
	elseif z == 1 then -- 2320
		self.phase = "journey" -- 2322
		self.cartDocked = true -- 2323
		self.cartAxle = self.room.cart.endX -- 2324
		self.run.story.segments.outside_cart = true -- 2325
		self.passed = false -- 2326
		self.checkpoint = XIAOMAN_WORLD.cpVillage -- 2327
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpVillage, 0, 0) -- 2328
	elseif z == 2 then -- 2328
		self.phase = "journey" -- 2330
		self.cartDocked = true -- 2331
		self.cartAxle = self.room.cart.endX -- 2332
		self.run.story.segments.outside_cart = true -- 2333
		self.passed = true -- 2334
		self.run.story.segments.village_passed = true -- 2335
		self.checkpoint = XIAOMAN_WORLD.cpForest -- 2336
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpForest, 0, 0) -- 2337
	else -- 2337
		self.phase = "tower-wait" -- 2339
		self.cartDocked = true -- 2340
		self.cartAxle = self.room.cart.endX -- 2341
		self.run.story.segments.outside_cart = true -- 2342
		self.passed = true -- 2343
		self.run.story.segments.village_passed = true -- 2344
		self.waterSeen = true -- 2345
		self.run.story.segments.water_lantern = true -- 2346
		self.checkpoint = XIAOMAN_WORLD.cpTowerPorch -- 2347
		self:placeActorSafely(self.player, XIAOMAN_WORLD.cpTowerPorch, 0, 0) -- 2348
	end -- 2348
	self.cam.x = self.player.x -- 2350
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2351
end -- 2287
function Play.prototype.buildEnemies(self) -- 2354
	self.enemies = {} -- 2355
	if self.isCampaign or self.room.key == "city_night" then -- 2355
		local variants = ESCORT_VARIANTS[self.room.key] -- 2357
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2358
		local ____useVariant_109 -- 2364
		if useVariant then -- 2364
			local ____temp_108 = #variants - 1 -- 2365
			local ____opt_106 = self.run.story.talents -- 2365
			____useVariant_109 = math.max( -- 2365
				0, -- 2365
				math.min(____temp_108, ____opt_106 and ____opt_106.variant or 0) -- 2365
			) -- 2365
		else -- 2365
			____useVariant_109 = 0 -- 2366
		end -- 2366
		local vIdx = ____useVariant_109 -- 2364
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2367
		local i = 0 -- 2368
		do -- 2368
			i = 0 -- 2369
			while i < #spawnList do -- 2369
				local sp = spawnList[i + 1] -- 2370
				local kind = sp.kind or "gunner" -- 2371
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2372
				local sx = useVariant and self.ox + sp.x or sp.x -- 2373
				local ____self_enemies_110 = self.enemies -- 2373
				____self_enemies_110[#____self_enemies_110 + 1] = { -- 2374
					x = sx, -- 2375
					y = sp.y, -- 2375
					depth = sp.depth, -- 2375
					w = 26, -- 2375
					h = sp.h, -- 2375
					alive = true, -- 2375
					hitT = 0, -- 2375
					warnT = 0, -- 2375
					fireCd = 40, -- 2375
					kind = kind, -- 2376
					shieldHp = hp, -- 2376
					shieldHpMax = hp, -- 2376
					drop = sp.drop or "none", -- 2376
					homeX = sx, -- 2377
					homeDepth = sp.depth or 0, -- 2377
					facing = -1, -- 2377
					vx = 0, -- 2377
					depthSpeed = 0, -- 2377
					knockVx = 0, -- 2377
					attackPhase = "none", -- 2378
					swingT = 0, -- 2378
					awake = false, -- 2378
					squad = i, -- 2378
					nav = createNavState() -- 2378
				} -- 2378
				i = i + 1 -- 2369
			end -- 2369
		end -- 2369
		return -- 2381
	end -- 2381
	if self.room.key == "checkpoint" then -- 2381
		local ____self_enemies_111 = self.enemies -- 2381
		____self_enemies_111[#____self_enemies_111 + 1] = { -- 2384
			x = self.ox + 430, -- 2384
			y = 0, -- 2384
			w = 26, -- 2384
			h = 84, -- 2384
			alive = true, -- 2384
			hitT = 0, -- 2384
			warnT = 0, -- 2384
			fireCd = 0 -- 2384
		} -- 2384
		local ____self_enemies_112 = self.enemies -- 2384
		____self_enemies_112[#____self_enemies_112 + 1] = { -- 2385
			x = self.ox + 505, -- 2385
			y = 0, -- 2385
			w = 26, -- 2385
			h = 84, -- 2385
			alive = true, -- 2385
			hitT = 0, -- 2385
			warnT = 0, -- 2385
			fireCd = 0 -- 2385
		} -- 2385
		return -- 2386
	end -- 2386
	if self.room.key == "street" then -- 2386
		local ____self_enemies_113 = self.enemies -- 2386
		____self_enemies_113[#____self_enemies_113 + 1] = { -- 2390
			x = self.ox + 340, -- 2390
			y = 0, -- 2390
			w = 26, -- 2390
			h = 84, -- 2390
			alive = true, -- 2390
			hitT = 0, -- 2390
			warnT = 0, -- 2390
			fireCd = 0 -- 2390
		} -- 2390
		local ____self_enemies_114 = self.enemies -- 2390
		____self_enemies_114[#____self_enemies_114 + 1] = { -- 2391
			x = self.ox + 560, -- 2391
			y = 0, -- 2391
			w = 26, -- 2391
			h = 84, -- 2391
			alive = true, -- 2391
			hitT = 0, -- 2391
			warnT = 0, -- 2391
			fireCd = 0 -- 2391
		} -- 2391
	end -- 2391
end -- 2354
function Play.prototype.emit(self, name, data) -- 2397
	local ____self_events_115 = self.events -- 2397
	____self_events_115[#____self_events_115 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2398
	self.eventSeq = self.eventSeq + 1 -- 2399
	if #self.events > 256 then -- 2399
		table.remove(self.events, 1) -- 2401
	end -- 2401
end -- 2397
function Play.prototype.drainEvents(self) -- 2409
	local out = self.events -- 2410
	self.events = {} -- 2411
	return out -- 2412
end -- 2409
function Play.prototype.adoptEvents(self, events) -- 2421
	if #events == 0 then -- 2421
		return -- 2423
	end -- 2423
	local keep = {} -- 2425
	local i = 0 -- 2426
	do -- 2426
		i = 0 -- 2427
		while i < #events do -- 2427
			do -- 2427
				local e = events[i + 1] -- 2428
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2428
					goto __continue327 -- 2430
				end -- 2430
				keep[#keep + 1] = e -- 2432
			end -- 2432
			::__continue327:: -- 2432
			i = i + 1 -- 2427
		end -- 2427
	end -- 2427
	if #keep == 0 then -- 2427
		return -- 2435
	end -- 2435
	self.events = __TS__ArrayConcat(keep, self.events) -- 2437
	do -- 2437
		i = 0 -- 2438
		while i < #self.events do -- 2438
			self.events[i + 1].seq = i -- 2439
			i = i + 1 -- 2438
		end -- 2438
	end -- 2438
	self.eventSeq = #self.events -- 2441
end -- 2421
function Play.prototype.talentRank(self, talent) -- 2444
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2444
		return self.run.story.talents.ranks[talent] or 0 -- 2446
	end -- 2446
	return 0 -- 2448
end -- 2444
function Play.prototype.reloadNeedTicks(self) -- 2452
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2453
end -- 2452
function Play.prototype.getStoryTalentOffers(self) -- 2457
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2457
		return {} -- 2459
	end -- 2459
	local st = self.run.story.talents -- 2461
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2462
end -- 2457
function Play.prototype.getStoryTalentRanks(self) -- 2466
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2466
		return nil -- 2468
	end -- 2468
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2470
end -- 2466
function Play.prototype.getEscortAttempt(self) -- 2474
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2475
end -- 2474
function Play.prototype.chooseTalent(self, slot) -- 2478
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2478
		return false -- 2480
	end -- 2480
	local st = self.run.story.talents -- 2482
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2483
	if st == nil or talent == nil then -- 2483
		return false -- 2485
	end -- 2485
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2487
	st.offers = {} -- 2488
	self.talentModalActive = false -- 2489
	local extraMsg = "" -- 2490
	if talent == "vitality" then -- 2490
		self.maxHp = self.maxHp + 1 -- 2492
		self.hp = self.hp + 1 -- 2493
		self.run.story.maxHp = self.maxHp -- 2494
		self.run.story.hp = self.hp -- 2495
	elseif talent == "salvage" then -- 2495
		local inv = self.run.inventory -- 2497
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2497
			inv.wood = inv.wood + 1 -- 2499
			extraMsg = " · 得木纹筹×1" -- 2500
		else -- 2500
			inv.bell = inv.bell + 1 -- 2502
			extraMsg = " · 得铃纹筹×1" -- 2503
		end -- 2503
		self:syncCraftBench() -- 2505
	end -- 2505
	self.sessionDirty = true -- 2507
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2508
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2509
	return true -- 2510
end -- 2478
function Play.prototype.beginReload(self) -- 2517
	self.reloadT = self:reloadTicks() -- 2518
	local camp = self.room.campaign -- 2519
	if camp ~= nil and camp.reloadPuzzle == true then -- 2519
		self:openReloadPuzzle() -- 2521
	end -- 2521
end -- 2517
function Play.prototype.openReloadPuzzle(self) -- 2526
	self.jumpBufT = 0 -- 2527
	self.reloadOpen = true -- 2528
	self.reloadAnswerTicks = 0 -- 2529
	self.reloadWorldTicks = 0 -- 2530
	self.reloadPath = {RELOAD_START} -- 2531
	self.reloadPendingEffect = "" -- 2532
	self.reloadTryCount = self.reloadTryCount + 1 -- 2533
	self:emit( -- 2534
		"reloadOpen", -- 2534
		{ -- 2534
			tryCount = self.reloadTryCount, -- 2534
			needTicks = self:reloadNeedTicks() -- 2534
		} -- 2534
	) -- 2534
end -- 2526
function Play.prototype.closeReloadPuzzle(self) -- 2538
	self.reloadOpen = false -- 2539
	self.reloadAnswerTicks = 0 -- 2540
	self.reloadWorldTicks = 0 -- 2541
	self.reloadPath = {RELOAD_START} -- 2542
	self.reloadPendingEffect = "" -- 2543
end -- 2538
function Play.prototype.reloadTapNode(self, node) -- 2550
	if not self.reloadOpen then -- 2550
		return -- 2552
	end -- 2552
	local path = self.reloadPath -- 2554
	local last = path[#path] -- 2555
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2555
		self.reloadPath = {RELOAD_START} -- 2557
		self:emit("reloadInvalid", {node = node, at = last}) -- 2558
		return -- 2559
	end -- 2559
	path[#path + 1] = node -- 2561
	if node ~= RELOAD_TARGET then -- 2561
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2563
		return -- 2564
	end -- 2564
	if not reloadPathValid(path) then -- 2564
		self.reloadPath = {RELOAD_START} -- 2567
		self:emit("reloadInvalid", {node = node, at = last}) -- 2568
		return -- 2569
	end -- 2569
	self.reloadPendingEffect = reloadEffectOf(path) -- 2571
	self.reloadOpen = false -- 2572
	self.reloadT = 0 -- 2573
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2574
	self:flashSet( -- 2577
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2577
		1.4 -- 2577
	) -- 2577
end -- 2550
function Play.prototype.consumeReloadEffect(self) -- 2581
	local e = self.reloadPendingEffect -- 2582
	if e ~= "" then -- 2582
		self.reloadPendingEffect = "" -- 2584
	end -- 2584
	return e -- 2586
end -- 2581
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2593
	if count == nil then -- 2593
		count = 1 -- 2593
	end -- 2593
	if delayTicks == nil then -- 2593
		delayTicks = 60 -- 2593
	end -- 2593
	local best = -1 -- 2594
	local bestD = 1000000000 -- 2595
	local i = 0 -- 2596
	local woken = {} -- 2597
	local n = 0 -- 2598
	while n < count do -- 2598
		best = -1 -- 2600
		bestD = 1000000000 -- 2601
		do -- 2601
			i = 0 -- 2602
			while i < #self.enemies do -- 2602
				do -- 2602
					if woken[i] == true then -- 2602
						goto __continue361 -- 2604
					end -- 2604
					local e = self.enemies[i + 1] -- 2606
					if not e.alive then -- 2606
						goto __continue361 -- 2608
					end -- 2608
					local d = math.abs(e.x - from.x) -- 2610
					if d < bestD then -- 2610
						bestD = d -- 2612
						best = i -- 2613
					end -- 2613
				end -- 2613
				::__continue361:: -- 2613
				i = i + 1 -- 2602
			end -- 2602
		end -- 2602
		if best < 0 then -- 2602
			break -- 2617
		end -- 2617
		woken[best] = true -- 2619
		local e = self.enemies[best + 1] -- 2620
		e.awake = true -- 2621
		e.warnT = 0 -- 2622
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2623
		n = n + 1 -- 2624
	end -- 2624
	if n == 0 then -- 2624
		return -- 2627
	end -- 2627
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2629
end -- 2593
function Play.prototype.reloadTicks(self) -- 2632
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2633
end -- 2632
function Play.prototype.update(self, dt, input) -- 2636
	self:syncCraftBench() -- 2637
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2637
		self:closeCraftBench() -- 2639
		return -- 2640
	end -- 2640
	if input.pause.pressed then -- 2640
		self.paused = not self.paused -- 2643
	end -- 2643
	if self.flashT > 0 then -- 2643
		self.flashT = self.flashT - dt -- 2646
		if self.flashT <= 0 then -- 2646
			self.flash = "" -- 2648
		end -- 2648
	end -- 2648
	if self.traceT > 0 then -- 2648
		self.traceT = self.traceT - dt -- 2652
		if self.traceT <= 0 then -- 2652
			self.trace = nil -- 2654
		end -- 2654
	end -- 2654
	if self.paused then -- 2654
		self:updateCamera(dt) -- 2658
		return -- 2659
	end -- 2659
	if self.escortFailed then -- 2659
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2663
		self:updateCamera(dt) -- 2664
		return -- 2665
	end -- 2665
	if self.craftBench.active then -- 2665
		self:updateCamera(dt) -- 2670
		return -- 2671
	end -- 2671
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2671
		self:updateCamera(dt) -- 2675
		return -- 2676
	end -- 2676
	if self.storyDialogJustClosedT > 0 then -- 2676
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2679
	end -- 2679
	if self:isStoryDialogActive() then -- 2679
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2683
		if input.interact.pressed or input.jump.pressed or input.fire.pressed or input.uiPressed or input.navConfirm then -- 2683
			self:advanceStoryDialog() -- 2685
		end -- 2685
		self:updateCamera(dt) -- 2687
		return -- 2688
	end -- 2688
	if self.reloadOpen then -- 2688
		local needTicks = self:reloadNeedTicks() -- 2694
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2695
		if self.reloadAnswerTicks > needTicks then -- 2695
			self.reloadOpen = false -- 2697
			self.reloadPendingEffect = "" -- 2698
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2699
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2700
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2700
			self:updateCamera(dt) -- 2702
			return -- 2703
		else -- 2703
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2705
		end -- 2705
	end -- 2705
	self.ticks = self.ticks + 1 -- 2709
	if self.invulnT > 0 then -- 2709
		self.invulnT = self.invulnT - 1 -- 2713
	end -- 2713
	if self.isCampaign then -- 2713
		local ____self_run_116, ____ticks_117 = self.run, "ticks" -- 2713
		____self_run_116[____ticks_117] = ____self_run_116[____ticks_117] + 1 -- 2716
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2717
	end -- 2717
	local p = self.player -- 2719
	self:stepPlayer(p, dt, input) -- 2720
	self:refreshCover(p, input) -- 2722
	if self.carryOn then -- 2722
		self:carryPose() -- 2724
	end -- 2724
	if self.isCampaign then -- 2724
		self:stepCampaign(dt, input) -- 2727
		if not self.carryOn then -- 2727
			self:stepCampaignPartner(dt) -- 2729
		end -- 2729
	elseif self:isCityExplore() then -- 2729
		self:stepCityNight(dt, input) -- 2732
		self:stepCampaignPartner(dt) -- 2733
	end -- 2733
	self:stepEnemies(dt, input) -- 2737
	if not self.isCampaign and not self:isCityExplore() then -- 2737
		self:stepStory(dt, input) -- 2739
		self:stepEscort(dt, input) -- 2740
		self:stepVillage(dt, input) -- 2741
		self:stepChase(dt, input) -- 2742
		self:stepInteract(dt, input) -- 2743
	end -- 2743
	self:updateGate() -- 2745
	if self.tutorialDirector ~= nil then -- 2745
		self.tutorialDirector:update(self, dt) -- 2747
	end -- 2747
	self:updateCamera(dt) -- 2749
	self:syncStory() -- 2751
end -- 2636
function Play.prototype.isEnemyLineClear(self, index) -- 2755
	local e = self.enemies[index + 1] -- 2756
	if e == nil or not e.alive then -- 2756
		return false -- 2758
	end -- 2758
	if self.reloadPendingEffect == "light" then -- 2758
		return true -- 2761
	end -- 2761
	local a = self.player -- 2763
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2764
	local muzzleY = a.y + a.h * 0.72 -- 2765
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2766
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2767
	local tx = e.x -- 2768
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2769
	local targetDepth = e.depth or 0 -- 2770
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2771
	local dx = tx - ox -- 2772
	local dy = ty - oy -- 2773
	local dist = math.sqrt(dx * dx + dy * dy) -- 2774
	if dist < 1 then -- 2774
		return true -- 2776
	end -- 2776
	local ndx = dx / dist -- 2778
	local ndy = dy / dist -- 2779
	local dDepth = (targetDepth - a.depth) / dist -- 2780
	local solid = self:raycastSolid({ -- 2781
		x = ox, -- 2782
		y = muzzleY, -- 2783
		dx = ndx, -- 2784
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2785
		depth = a.depth, -- 2786
		dDepth = dDepth -- 2787
	}) -- 2787
	return solid.t < 0 or solid.t >= dist - 8 -- 2789
end -- 2755
function Play.prototype.isUnderLowCeiling(self) -- 2793
	return self.childMode and self:needsCrouch(self.player) -- 2794
end -- 2793
function Play.prototype.canUseAmmoPack(self) -- 2798
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2799
end -- 2798
function Play.prototype.useAmmoPack(self) -- 2804
	if not self:canUseAmmoPack() then -- 2804
		return false -- 2806
	end -- 2806
	local inv = self.run.inventory -- 2808
	self.reloadT = 0 -- 2809
	self:closeReloadPuzzle() -- 2810
	inv.ammo = inv.ammo - 1 -- 2811
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2812
	self:log("用备用弹包") -- 2813
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2814
	return true -- 2815
end -- 2804
function Play.prototype.needsCrouch(self, a) -- 2819
	for ____, box in ipairs(self.boxes) do -- 2820
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2820
			return true -- 2825
		end -- 2825
	end -- 2825
	return false -- 2828
end -- 2819
function Play.prototype.coverAt(self, a) -- 2835
	local best = nil -- 2836
	local bestGap = 24 -- 2837
	local half = a.w / 2 -- 2838
	local i = 0 -- 2839
	do -- 2839
		i = 0 -- 2840
		while i < #self.boxes do -- 2840
			do -- 2840
				local b = self.boxes[i + 1] -- 2841
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2841
					goto __continue408 -- 2843
				end -- 2843
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2843
					goto __continue408 -- 2846
				end -- 2846
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2848
				if gap < bestGap then -- 2848
					bestGap = gap -- 2850
					best = b -- 2851
				end -- 2851
			end -- 2851
			::__continue408:: -- 2851
			i = i + 1 -- 2840
		end -- 2840
	end -- 2840
	return best -- 2854
end -- 2835
function Play.prototype.nearCover(self, a) -- 2857
	return self:coverAt(a) ~= nil -- 2858
end -- 2857
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2862
	if enemy == nil then -- 2862
		return false -- 2864
	end -- 2864
	local fromRight = enemy.x >= a.x -- 2866
	local edge = fromRight and b.x0 or b.x1 -- 2867
	local ____fromRight_118 -- 2868
	if fromRight then -- 2868
		____fromRight_118 = edge >= a.x - 0.001 and edge <= enemy.x -- 2868
	else -- 2868
		____fromRight_118 = edge <= a.x + 0.001 and edge >= enemy.x -- 2869
	end -- 2869
	local between = ____fromRight_118 -- 2868
	local separation = enemy.x - a.x -- 2870
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2871
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2872
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2873
end -- 2862
function Play.prototype.nearestEnemy(self, a) -- 2876
	local best -- 2877
	local bestD = 1000000000 -- 2878
	local i = 0 -- 2879
	do -- 2879
		i = 0 -- 2880
		while i < #self.enemies do -- 2880
			do -- 2880
				local e = self.enemies[i + 1] -- 2881
				if not e.alive then -- 2881
					goto __continue417 -- 2883
				end -- 2883
				local d = math.abs(e.x - a.x) -- 2885
				if d < bestD then -- 2885
					bestD = d -- 2887
					best = e -- 2888
				end -- 2888
			end -- 2888
			::__continue417:: -- 2888
			i = i + 1 -- 2880
		end -- 2880
	end -- 2880
	return best -- 2891
end -- 2876
function Play.prototype.refreshCover(self, a, input) -- 2895
	if self.childMode then -- 2895
		self.coverNear = false -- 2897
		self.coverHug = false -- 2898
		self.coverEntity = "" -- 2899
		self.coverBlocking = false -- 2900
		a.covered = false -- 2901
		return -- 2902
	end -- 2902
	local b = self:coverAt(a) -- 2904
	self.coverNear = b ~= nil -- 2905
	a.covered = self.coverNear and input.cover.held -- 2906
	self.coverHug = a.covered -- 2907
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2908
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2909
		b, -- 2909
		a, -- 2909
		self:nearestEnemy(a) -- 2909
	) -- 2909
end -- 2895
function Play.prototype.cartHandleInReach(self, a) -- 2913
	if a == nil then -- 2913
		a = self.player -- 2913
	end -- 2913
	local c = self.room.cart -- 2914
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2914
		return false -- 2916
	end -- 2916
	local handleX = self.cartAxle + c.handleOffset -- 2918
	local ____table_childMode_119 -- 2919
	if self.childMode then -- 2919
		____table_childMode_119 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2920
	else -- 2920
		____table_childMode_119 = inReachDepth(a.depth, c.depth or 0) -- 2921
	end -- 2921
	local depthOk = ____table_childMode_119 -- 2919
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2922
end -- 2913
function Play.prototype.nearLowLedge(self, a, facing) -- 2927
	if facing == nil then -- 2927
		facing = a.facing -- 2927
	end -- 2927
	local reach = 26 -- 2928
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2929
	local x1 = x0 + reach -- 2930
	local i = 0 -- 2931
	do -- 2931
		i = 0 -- 2932
		while i < #self.boxes do -- 2932
			do -- 2932
				local b = self.boxes[i + 1] -- 2933
				if b.passable or b.broken or b.hidden or b.soft then -- 2933
					goto __continue426 -- 2934
				end -- 2934
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2934
					goto __continue426 -- 2936
				end -- 2936
				local rise = b.y1 - a.y -- 2938
				if rise > 0 and rise <= LEDGE_RISE then -- 2938
					return true -- 2940
				end -- 2940
			end -- 2940
			::__continue426:: -- 2940
			i = i + 1 -- 2932
		end -- 2932
	end -- 2932
	return false -- 2943
end -- 2927
function Play.prototype.stepPlayer(self, a, dt, input) -- 2946
	a.depthSpeed = 0 -- 2947
	if not a.alive then -- 2947
		return -- 2949
	end -- 2949
	local isChild = self.childMode -- 2951
	local lowArch = isChild and self:needsCrouch(a) -- 2953
	if self:storyLocked() then -- 2953
		a.vx = 0 -- 2956
		a.crouch = isChild and lowArch -- 2957
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2958
		self.coyoteT = 0 -- 2959
		self.jumpBufT = 0 -- 2960
		self.playerJumped = false -- 2961
		self.jumpCutActive = false -- 2962
		self:fallY(a, dt) -- 2963
		return -- 2964
	end -- 2964
	if not isChild and self.escort.state == "calming" then -- 2964
		a.crouch = false -- 2968
		a.h = SOLDIER_H -- 2969
		a.vx = 0 -- 2970
		self.coyoteT = 0 -- 2971
		self.jumpBufT = 0 -- 2972
		self.playerJumped = false -- 2973
		self.jumpCutActive = false -- 2974
		self:fallY(a, dt) -- 2975
		return -- 2976
	end -- 2976
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2978
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2979
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2980
	local nearCover = not isChild and self:nearCover(a) -- 2981
	a.covered = nearCover and input.cover.held -- 2982
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2984
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" or self.room.key == "xiaoman_journey" and (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 -- 2985
	if a.onGround then -- 2985
		self.coyoteT = 0.09 -- 2990
		self.playerJumped = false -- 2991
		self.jumpCutActive = false -- 2992
	else -- 2992
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2994
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2994
			self.jumpCutActive = true -- 2996
		end -- 2996
	end -- 2996
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2996
		self.jumpBufT = 0 -- 3000
	elseif input.jump.pressed then -- 3000
		self.jumpBufT = 0.1 -- 3002
		self.bufferedJumpReleased = input.jump.released -- 3003
	else -- 3003
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 3005
		if self.jumpBufT > 0 and input.jump.released then -- 3005
			self.bufferedJumpReleased = true -- 3006
		end -- 3006
	end -- 3006
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 3006
		a.rollT = 0 -- 3011
	end -- 3011
	if a.rollT > 0 then -- 3011
		if a.rollT <= 0.075 then -- 3011
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 3011
				a.rollT = 0 -- 3015
				self.jumpBufT = 0 -- 3016
				self:shoot(a) -- 3017
				return -- 3018
			end -- 3018
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 3018
				a.rollT = 0 -- 3021
				a.vy = SOLDIER_JUMP -- 3022
				a.onGround = false -- 3023
				self.coyoteT = 0 -- 3024
				self.jumpBufT = 0 -- 3025
				self.playerJumped = true -- 3026
				self.jumpCutActive = self.bufferedJumpReleased -- 3027
				self:flashSet("翻上去", 0.3) -- 3028
				return -- 3029
			end -- 3029
		end -- 3029
		local rollStep = math.min(dt, a.rollT) -- 3032
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 3033
		local curveMul = 1.28 - 0.56 * progress -- 3034
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 3035
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 3036
		a.vx = a.facing * rollSpd * curveMul -- 3037
		self:slideX(a, a.vx * rollStep) -- 3038
		self:clampGateIdleBarrier(a) -- 3039
		self:fallY(a, dt, true) -- 3040
		if a.rollT <= 0 then -- 3040
			self:flashSet("翻滚结束", 0.5) -- 3042
		end -- 3042
		return -- 3044
	end -- 3044
	if not isChild and self.jumpBufT > 0 then -- 3044
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 3048
		local vault = self:nearLowLedge(a, facing) -- 3049
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 3050
		if canVault then -- 3050
			a.facing = facing -- 3052
			self.jumpBufT = 0 -- 3053
			a.vy = SOLDIER_JUMP -- 3054
			a.onGround = false -- 3055
			self.coyoteT = 0 -- 3056
			self.playerJumped = true -- 3057
			self.jumpCutActive = self.bufferedJumpReleased -- 3058
			self:flashSet("翻上去", 0.3) -- 3059
			return -- 3060
		end -- 3060
		if a.onGround then -- 3060
			a.facing = facing -- 3063
			self.jumpBufT = 0 -- 3064
			a.rollT = ROLL_TIME -- 3065
			self:flashSet("翻滚", 0.3) -- 3066
			return -- 3067
		end -- 3067
	end -- 3067
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 3071
	if isChild then -- 3071
		if input.cover.held then -- 3071
			speed = CHILD_SLOW -- 3074
		end -- 3074
		if a.crouch then -- 3074
			speed = CHILD_SLOW -- 3077
		elseif (self.room.key == "forest" or self.room.key == "xiaoman_journey") and self.forestPath == "ditch" then -- 3077
			local fOx = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.forestOffset or self.ox -- 3079
			if a.x >= fOx + 700 and a.x <= fOx + 1140 then -- 3079
				speed = CHILD_SPEED * 1.22 -- 3082
			end -- 3082
		end -- 3082
	else -- 3082
		if self:isEscortRoom() then -- 3082
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 3087
		end -- 3087
		if a.covered then -- 3087
			speed = speed * 0.45 -- 3090
		end -- 3090
	end -- 3090
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 3095
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 3096
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 3098
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 3099
	if dir ~= 0 then -- 3099
		a.facing = dir > 0 and 1 or -1 -- 3101
	end -- 3101
	local targetVx = dir * speed * diagonal -- 3104
	if handsBusy then -- 3104
		a.vx = 0 -- 3106
	elseif dir ~= 0 then -- 3106
		local reversing = a.vx * targetVx < -1 -- 3108
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 3109
		local maxStep = speed / rampTime * dt -- 3110
		local diffVx = targetVx - a.vx -- 3111
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 3112
	else -- 3112
		local stopTime = a.onGround and 0.04 or 0.08 -- 3114
		local maxDecel = speed / stopTime * dt -- 3115
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 3116
	end -- 3116
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 3120
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 3120
		a.vy = CHILD_JUMP -- 3122
		a.onGround = false -- 3123
		self.coyoteT = 0 -- 3124
		self.jumpBufT = 0 -- 3125
		self.playerJumped = true -- 3126
		self.jumpCutActive = self.bufferedJumpReleased -- 3127
		self:flashSet("跳", 0.25) -- 3128
	end -- 3128
	local previousDepth = a.depth -- 3132
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 3133
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 3134
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3135
	self:slideX(a, a.vx * dt) -- 3136
	self:clampGateIdleBarrier(a) -- 3137
	self:fallY(a, dt, true) -- 3138
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 3138
		self:shoot(a) -- 3142
	end -- 3142
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 3145
	local ____temp_122 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 3146
	if ____temp_122 then -- 3146
		local ____opt_120 = self.room.campaign -- 3146
		____temp_122 = (____opt_120 and ____opt_120.reloadPuzzle) == true -- 3146
	end -- 3146
	if ____temp_122 and wantManualReload then -- 3146
		input.uiRightPressed = false -- 3148
		self:beginReload() -- 3149
	end -- 3149
end -- 2946
function Play.prototype.clampGateIdleBarrier(self, a) -- 3154
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 3154
		local houseLimit = self.ox + 615 -- 3156
		if a.x > houseLimit then -- 3156
			a.x = houseLimit -- 3158
			a.vx = math.min(0, a.vx) -- 3159
		end -- 3159
		return -- 3161
	end -- 3161
	local ____opt_123 = self.room.story -- 3161
	local g = ____opt_123 and ____opt_123.gate -- 3163
	if g == nil or self.phase ~= "gate-idle" then -- 3163
		return -- 3165
	end -- 3165
	local limitX = g.doorX - 40 -- 3167
	if a.x > limitX then -- 3167
		a.x = limitX -- 3169
		a.vx = math.min(0, a.vx) -- 3170
		if self.gateBarrierFlashCd <= 0 then -- 3170
			self.gateBarrierFlashCd = 150 -- 3172
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3173
		end -- 3173
	end -- 3173
end -- 3154
function Play.prototype.npcNavWorld(self, includeCart, atX) -- 3179
	if includeCart == nil then -- 3179
		includeCart = true -- 3179
	end -- 3179
	local c = self.room.cart -- 3180
	local extraBoxes -- 3181
	if includeCart and c.bodyW > 0 then -- 3181
		local cd = c.depth or 0 -- 3183
		extraBoxes = {{ -- 3184
			x0 = self.cartAxle - c.bodyW * 0.5, -- 3185
			x1 = self.cartAxle + c.bodyW * 0.5, -- 3186
			y0 = c.baseY, -- 3187
			y1 = c.baseY + c.wheelR + c.bodyH, -- 3188
			depth = {min = cd - 12, max = cd + 12} -- 3189
		}} -- 3189
	end -- 3189
	local ____self_room_minX_126 = self.room.minX -- 3193
	local ____self_room_maxX_127 = self.room.maxX -- 3194
	local ____temp_125 -- 3195
	if atX ~= nil then -- 3195
		____temp_125 = depthBoundsForRoomAt(self.room, atX) -- 3195
	else -- 3195
		____temp_125 = self.room.depth -- 3195
	end -- 3195
	return { -- 3192
		minX = ____self_room_minX_126, -- 3193
		maxX = ____self_room_maxX_127, -- 3194
		depth = ____temp_125, -- 3195
		boxes = self.boxes, -- 3196
		extraBoxes = extraBoxes -- 3197
	} -- 3197
end -- 3179
function Play.prototype.updatePartnerFollowFacing(self, dt) -- 3202
	local p = self.player -- 3203
	local pf = p.facing >= 0 and 1 or -1 -- 3204
	if math.abs(p.vx) > 20 then -- 3204
		self.partnerFollowFacing = pf -- 3206
		self.partnerFacingHold = 0 -- 3207
	elseif pf ~= self.partnerFollowFacing then -- 3207
		self.partnerFacingHold = self.partnerFacingHold + dt -- 3209
		if self.partnerFacingHold >= 0.25 then -- 3209
			self.partnerFollowFacing = pf -- 3211
			self.partnerFacingHold = 0 -- 3212
		end -- 3212
	else -- 3212
		self.partnerFacingHold = 0 -- 3215
	end -- 3215
	return self.partnerFollowFacing -- 3217
end -- 3202
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3221
	if probeDepth == nil then -- 3221
		probeDepth = a.depth -- 3221
	end -- 3221
	if dir == 0 or self.room.depth == nil then -- 3221
		return nil -- 3223
	end -- 3223
	local half = a.w / 2 -- 3225
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3226
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3227
	do -- 3227
		local i = 0 -- 3228
		while i < #self.boxes do -- 3228
			do -- 3228
				local b = self.boxes[i + 1] -- 3229
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3229
					goto __continue481 -- 3231
				end -- 3231
				if b.y1 - a.y <= 44 then -- 3231
					goto __continue481 -- 3234
				end -- 3234
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3234
					goto __continue481 -- 3237
				end -- 3237
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3237
					goto __continue481 -- 3240
				end -- 3240
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3240
					goto __continue481 -- 3243
				end -- 3243
				return b -- 3245
			end -- 3245
			::__continue481:: -- 3245
			i = i + 1 -- 3228
		end -- 3228
	end -- 3228
	return nil -- 3247
end -- 3221
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3251
	local road = self.room.depth -- 3252
	if road == nil or blocker.depth == nil then -- 3252
		return nil -- 3254
	end -- 3254
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3256
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3257
	local canFront = frontLane >= road.min -- 3258
	local canBack = backLane <= road.max -- 3259
	if not canFront and not canBack then -- 3259
		return nil -- 3261
	end -- 3261
	if canFront and canBack then -- 3261
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3264
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3265
		return frontCost <= backCost and frontLane or backLane -- 3266
	end -- 3266
	return canFront and frontLane or backLane -- 3268
end -- 3251
function Play.prototype.stepPartner(self, p, dt) -- 3272
	local a = self.partner -- 3273
	if not a.alive then -- 3273
		return -- 3275
	end -- 3275
	a.crouch = false -- 3277
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3278
	a.vx = 0 -- 3279
	a.depthSpeed = 0 -- 3280
	self:fallY(a, dt) -- 3281
end -- 3272
function Play.prototype.stepEscort(self, dt, input) -- 3288
	local a = self.partner -- 3289
	a.depthSpeed = 0 -- 3290
	if not a.alive then -- 3290
		return -- 3292
	end -- 3292
	if self.room.key == "gatepath" then -- 3292
		if self.carryOn then -- 3292
			return -- 3297
		end -- 3297
		local p = self.player -- 3300
		a.depth = p.depth -- 3301
		a.facing = p.facing -- 3302
		a.crouch = false -- 3303
		a.h = CHILD_H -- 3304
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3305
		a.y = p.y -- 3306
		a.vy = 0 -- 3307
		a.vx = p.vx -- 3308
		a.onGround = p.onGround -- 3309
		return -- 3310
	end -- 3310
	if not self:escortOn() then -- 3310
		a.vx = 0 -- 3313
		self:fallY(a, dt) -- 3314
		return -- 3315
	end -- 3315
	local p = self.player -- 3317
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3318
	local hadKnock1 = self.escort.knock1 -- 3319
	local hadKnock2 = self.escort.knock2 -- 3320
	self.calmConsumed = self.escort:update( -- 3321
		input, -- 3321
		p.x, -- 3321
		p.facing, -- 3321
		a.x, -- 3321
		dist -- 3321
	) -- 3321
	if not hadKnock1 and self.escort.knock1 then -- 3321
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3324
	end -- 3324
	if not hadKnock2 and self.escort.knock2 then -- 3324
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3327
	end -- 3327
	a.crouch = self.escort.crouchPose -- 3329
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3330
	if self.escort.stopped then -- 3330
		a.vx = 0 -- 3332
		a.depthSpeed = 0 -- 3333
		resetNavState(self.partnerNav) -- 3334
		self:fallY(a, dt) -- 3335
		return -- 3336
	end -- 3336
	local world = self:npcNavWorld(false) -- 3338
	local followFace = self:updatePartnerFollowFacing(dt) -- 3339
	local desiredX = self.escort.targetX -- 3340
	local desiredDepth = self.escort.state == "follow" and p.depth or 0 -- 3341
	if self.escort.state == "follow" then -- 3341
		local rawX = p.x - followFace * 30 -- 3343
		local safe = projectSafeTarget( -- 3344
			world, -- 3344
			rawX, -- 3344
			p.depth, -- 3344
			p.x, -- 3344
			p.depth, -- 3344
			a.y, -- 3344
			a.w, -- 3344
			a.h, -- 3344
			ACTOR_DEPTH_HALF -- 3344
		) -- 3344
		desiredX = safe.x -- 3345
		desiredDepth = safe.depth -- 3346
	end -- 3346
	local res = stepNpcNav25D(world, { -- 3348
		x = a.x, -- 3349
		y = a.y, -- 3350
		depth = a.depth, -- 3351
		w = a.w, -- 3352
		h = a.h, -- 3353
		halfD = ACTOR_DEPTH_HALF, -- 3354
		targetX = desiredX, -- 3355
		targetDepth = desiredDepth, -- 3356
		moveSpeed = CHILD_SPEED, -- 3357
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3358
		dt = dt, -- 3359
		arriveX = 6, -- 3360
		arriveDepth = 0.25, -- 3361
		jumpableMaxH = 44, -- 3362
		allowJumpBlocked = true, -- 3363
		probeDist = 28, -- 3364
		stuckThreshold = 18 -- 3365
	}, self.partnerNav) -- 3365
	a.x = res.x -- 3367
	a.depth = res.depth -- 3368
	a.vx = res.vx -- 3369
	a.depthSpeed = res.depthSpeed -- 3370
	if res.movedDirX ~= 0 then -- 3370
		a.facing = res.movedDirX -- 3372
	end -- 3372
	local canJumpDepthLow = res.blockedDepth and res.blockerDepth ~= nil and res.blockerDepth.y1 - a.y <= 44 and self.partnerNav.bypassDepth == nil -- 3375
	if a.onGround and not a.crouch and (res.canJumpBlocker or canJumpDepthLow) then -- 3375
		a.vy = CHILD_JUMP -- 3380
		a.onGround = false -- 3381
	end -- 3381
	self:fallY(a, dt) -- 3383
end -- 3288
function Play.prototype.escortOn(self) -- 3387
	if self.room.key == "tutorial" then -- 3387
		return not self.childMode -- 3389
	end -- 3389
	if self.room.key == "checkpoint" then -- 3389
		return true -- 3392
	end -- 3392
	if self.room.key == "gatepath" then -- 3392
		return true -- 3395
	end -- 3395
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3395
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3398
	end -- 3398
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3398
		return true -- 3402
	end -- 3402
	return self.room.key == "street" -- 3404
end -- 3387
function Play.prototype.storyLocked(self) -- 3408
	if self.caughtT > 0 then -- 3408
		return true -- 3410
	end -- 3410
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3410
		return true -- 3414
	end -- 3414
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3414
		return true -- 3417
	end -- 3417
	if (self.room.key == "tower" or self.room.key == "xiaoman_journey") and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3417
		return true -- 3421
	end -- 3421
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3421
		return true -- 3424
	end -- 3424
	if self.craftBench.active then -- 3424
		return true -- 3428
	end -- 3428
	return false -- 3430
end -- 3408
function Play.prototype.swapToChild(self, x) -- 3434
	local tmp = self.player -- 3435
	self.player = self.partner -- 3436
	self.partner = tmp -- 3437
	self.childMode = true -- 3438
	self.player.alive = true -- 3439
	self.player.x = self.ox + x -- 3440
	self.player.y = 0 -- 3441
	self.player.depth = 0 -- 3442
	self.player.depthSpeed = 0 -- 3443
	self.player.vy = 0 -- 3444
	self.player.vx = 0 -- 3445
	self.player.onGround = true -- 3446
	self.player.crouch = false -- 3447
	self.player.h = CHILD_H -- 3448
	self.player.facing = 1 -- 3449
	self.player.rollT = 0 -- 3450
	self.coyoteT = 0 -- 3451
	self.jumpBufT = 0 -- 3452
	self.playerJumped = false -- 3453
	self.jumpCutActive = false -- 3454
	self.partner.alive = true -- 3455
	self.cam.x = self.player.x -- 3456
end -- 3434
function Play.prototype.swapToSoldier(self, x, childX) -- 3460
	local tmp = self.player -- 3461
	self.player = self.partner -- 3462
	self.partner = tmp -- 3463
	self.childMode = false -- 3464
	self.player.alive = true -- 3465
	self.player.x = self.ox + x -- 3466
	self.player.y = 0 -- 3467
	self.player.depth = 0 -- 3468
	self.player.depthSpeed = 0 -- 3469
	self.player.vy = 0 -- 3470
	self.player.vx = 0 -- 3471
	self.player.onGround = true -- 3472
	self.player.crouch = false -- 3473
	self.player.h = SOLDIER_H -- 3474
	self.player.facing = 1 -- 3475
	self.player.rollT = 0 -- 3476
	self.coyoteT = 0 -- 3477
	self.jumpBufT = 0 -- 3478
	self.playerJumped = false -- 3479
	self.jumpCutActive = false -- 3480
	self.partner.alive = true -- 3481
	self.partner.x = self.ox + childX -- 3482
	self.partner.y = 0 -- 3483
	self.partner.depth = 0 -- 3484
	self.partner.depthSpeed = 0 -- 3485
	self.partner.vx = 0 -- 3486
	self.partner.vy = 0 -- 3487
	self.partner.onGround = true -- 3488
	self.partner.crouch = true -- 3489
	self.partner.h = CHILD_CROUCH_H -- 3490
	self.cam.x = self.player.x -- 3491
end -- 3460
function Play.prototype.stepStory(self, dt, input) -- 3495
	if self.room.key == "city_night" then -- 3495
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3495
			self:stepGate(dt, input) -- 3498
		else -- 3498
			self:stepPrologue(dt, input) -- 3500
		end -- 3500
		return -- 3502
	end -- 3502
	if self.room.key == "prologue" then -- 3502
		self:stepPrologue(dt, input) -- 3505
	elseif self.room.key == "street" then -- 3505
		self:stepStreet(dt, input) -- 3507
	elseif self.room.key == "gate" then -- 3507
		self:stepGate(dt, input) -- 3509
	elseif self.room.key == "gatepath" then -- 3509
		self:stepGatePath() -- 3511
	elseif self.room.key == "tower" then -- 3511
		self:stepTower(dt, input) -- 3513
	elseif self.room.key == "xiaoman_journey" then -- 3513
		if self.phase == "journey" and self.player.x >= XIAOMAN_WORLD.towerApproachX then -- 3513
			self.phase = "tower-wait" -- 3517
			self.phaseTick = 0 -- 3518
		elseif self.phase == "tower-wait" and not self.towerDoorOpen and self.player.x < XIAOMAN_WORLD.towerApproachX - 80 then -- 3518
			self.phase = "journey" -- 3520
			self.phaseTick = 0 -- 3521
		end -- 3521
		if (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 3521
			self:stepTower(dt, input) -- 3524
		end -- 3524
	elseif self.room.key == "museum" then -- 3524
		self:stepMuseum(dt, input) -- 3527
	end -- 3527
end -- 3495
function Play.prototype.canPersistProgress(self) -- 3533
	return not self.isCampaign and self.run.source == "official" -- 3534
end -- 3533
function Play.prototype.wellWindow(self) -- 3538
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3539
end -- 3538
function Play.prototype.nearWell(self) -- 3544
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3545
end -- 3544
function Play.prototype.pickWell(self) -- 3553
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3553
		return false -- 3555
	end -- 3555
	self.phase = "prologue-well" -- 3557
	self.phaseTick = 0 -- 3558
	self.wellOpen = false -- 3559
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3560
	self:log("旧井拾取") -- 3561
	return true -- 3562
end -- 3553
function Play.prototype.stepPrologue(self, dt, input) -- 3565
	local child = self.partner -- 3566
	if self.museumReturn then -- 3566
		self.museumReturn = false -- 3569
		self.phase = "prologue-wait" -- 3570
		self.phaseTick = 0 -- 3571
		self.player.x = self.ox + 260 -- 3572
		self.player.y = 0 -- 3573
		self.player.depth = 0 -- 3574
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3575
	end -- 3575
	if self.phase == "prologue-wake" then -- 3575
		self.introTick = self.introTick + 1 -- 3579
		if self.introTick == 60 then -- 3579
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3581
		end -- 3581
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3581
			self.phase = "prologue-shadow" -- 3584
			self.introTick = 0 -- 3585
			self:flashSet("门缝里两道影子", 1.2) -- 3586
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3587
		end -- 3587
		return -- 3589
	end -- 3589
	if self.phase == "prologue-shadow" then -- 3589
		self.introTick = self.introTick + 1 -- 3592
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3592
			self.phase = "prologue-escape" -- 3595
			self.introTick = 0 -- 3596
			self.escapeRemaining = self.escapeDuration -- 3597
			self.escapeRetryCount = 0 -- 3598
			self:swapToChild(100) -- 3599
			self:flashSet( -- 3600
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3600
				1.6 -- 3600
			) -- 3600
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3601
		end -- 3601
		return -- 3605
	end -- 3605
	if self.phase == "prologue-escape" then -- 3605
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3608
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3608
			self.phase = "prologue-hide" -- 3611
			self.introTick = 0 -- 3612
			self.player.vx = 0 -- 3613
			self.player.crouch = true -- 3614
			self.player.h = CHILD_CROUCH_H -- 3615
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3616
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3617
			return -- 3621
		end -- 3621
		if self.escapeRemaining <= 0 then -- 3621
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3625
			self.player.x = self.ox + 100 -- 3626
			self.player.y = 0 -- 3627
			self.player.depth = 0 -- 3628
			self.player.vx = 0 -- 3629
			self.player.vy = 0 -- 3630
			self.escapeRemaining = self.escapeDuration -- 3631
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3632
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3633
			return -- 3634
		end -- 3634
		return -- 3636
	end -- 3636
	if self.phase == "prologue-hide" then -- 3636
		self.introTick = self.introTick + 1 -- 3639
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3639
			self.phase = "prologue-wait" -- 3642
			self.phaseTick = 0 -- 3643
			self.introTick = 0 -- 3644
			self:swapToSoldier(260, 300) -- 3645
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3646
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3647
		end -- 3647
		return -- 3649
	end -- 3649
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3652
	if self.phase == "prologue-wait" then -- 3652
		child.crouch = true -- 3654
		child.h = CHILD_CROUCH_H -- 3655
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3655
			self:pickWell() -- 3657
			return -- 3658
		end -- 3658
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3658
			self.archive.museumPhase = "well_reflect" -- 3663
			self.archiveDirty = true -- 3664
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3665
			return -- 3666
		end -- 3666
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3668
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3670
		if near and input.interact.pressed then -- 3670
			self.phase = "prologue-give" -- 3672
			self.phaseTick = 0 -- 3673
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3674
		end -- 3674
		return -- 3676
	end -- 3676
	if self.phase == "prologue-well" then -- 3676
		self.phaseTick = self.phaseTick + 1 -- 3680
		if self.phaseTick == 12 then -- 3680
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3682
		elseif self.phaseTick >= 30 then -- 3682
			self.phase = "prologue-wait" -- 3684
			self.phaseTick = 0 -- 3685
			self.wellTaken = true -- 3686
			self.wellOpen = false -- 3687
			self.run.archive.artifactOwned = true -- 3688
			self.archiveDirty = true -- 3689
			self:emit("artifactFound", { -- 3690
				x = self.ox + self.wellX, -- 3691
				y = 0, -- 3691
				room = "prologue", -- 3691
				once = true, -- 3691
				source = self.run.source -- 3692
			}) -- 3692
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3694
			self:log("井底取到时间穿梭器") -- 3695
		end -- 3695
		return -- 3697
	end -- 3697
	if self.phase == "prologue-give" then -- 3697
		self.phaseTick = self.phaseTick + 1 -- 3700
		if self.phaseTick == 36 then -- 3700
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3702
		elseif self.phaseTick == 108 then -- 3702
			self:flashSet("托孤字条折进红布袋", 1) -- 3704
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3704
			self.phase = "prologue-follow" -- 3706
			self.phaseTick = 0 -- 3707
			child.crouch = false -- 3708
			child.h = CHILD_H -- 3709
			self:flashSet("她跟上了", 1.2) -- 3710
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3711
		end -- 3711
		return -- 3713
	end -- 3713
	if self.room.key == "city_night" then -- 3713
		if self.player.x >= self.ox + 660 then -- 3713
			self.phase = "city-explore" -- 3718
			self.phaseTick = 0 -- 3719
			self.run.joined = true -- 3720
			self.hp = self.maxHp -- 3721
			self.checkpoint = 660 -- 3722
			self.sessionDirty = true -- 3723
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3724
		end -- 3724
		return -- 3726
	end -- 3726
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3726
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3729
		self:requestRoom(next, "序章跟到门口") -- 3730
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3731
	end -- 3731
end -- 3565
function Play.prototype.stepCityNight(self, dt, input) -- 3736
	local p = self.player -- 3737
	if self.reloadT > 0 then -- 3737
		self.reloadT = self.reloadT - 1 -- 3739
	end -- 3739
	if self.bracedShield ~= nil then -- 3739
		self.bracedShield.x = p.x + p.facing * 26 -- 3742
		self.bracedShield.y = p.y -- 3743
		local shBox = __TS__ArrayFind( -- 3744
			self.boxes, -- 3744
			function(____, b) return b.id == "braced_shield" end -- 3744
		) -- 3744
		if shBox ~= nil then -- 3744
			shBox.x0 = self.bracedShield.x - 15 -- 3746
			shBox.x1 = self.bracedShield.x + 15 -- 3747
			shBox.y0 = self.bracedShield.y -- 3748
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3749
		end -- 3749
	end -- 3749
	local i = 0 -- 3753
	do -- 3753
		i = 0 -- 3754
		while i < #self.pickups do -- 3754
			do -- 3754
				local pk = self.pickups[i + 1] -- 3755
				if self.run.taken[pk.id] == true then -- 3755
					goto __continue570 -- 3757
				end -- 3757
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3759
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3760
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3760
					goto __continue570 -- 3762
				end -- 3762
				if self:addItem(pk.kind) then -- 3762
					self.run.taken[pk.id] = true -- 3765
					self:flashSet("拾取 " .. pk.label, 1) -- 3766
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3767
				end -- 3767
			end -- 3767
			::__continue570:: -- 3767
			i = i + 1 -- 3754
		end -- 3754
	end -- 3754
	self.calmConsumed = false -- 3771
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3771
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3774
		local hadK1 = self.escort.knock1 -- 3775
		local hadK2 = self.escort.knock2 -- 3776
		self.calmConsumed = self.escort:update( -- 3777
			input, -- 3777
			p.x, -- 3777
			p.facing, -- 3777
			self.partner.x, -- 3777
			dist -- 3777
		) -- 3777
		if not hadK1 and self.escort.knock1 then -- 3777
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3779
		end -- 3779
		if not hadK2 and self.escort.knock2 then -- 3779
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3782
		end -- 3782
		self.partner.crouch = self.escort.crouchPose -- 3784
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3785
	end -- 3785
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3788
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3788
		local b = self:nearbyCampaignMechanism() -- 3790
		if b ~= nil then -- 3790
			self:useInteract(b) -- 3792
		else -- 3792
			self:useTacticalItem() -- 3794
		end -- 3794
	end -- 3794
	self:stepCampaignCart(dt, input) -- 3797
	local prevZone = self.cityZone -- 3800
	if p.x >= 5340 then -- 3800
		self.cityZone = 3 -- 3802
	elseif p.x >= 2740 then -- 3802
		self.cityZone = 2 -- 3804
	elseif p.x >= 940 then -- 3804
		self.cityZone = 1 -- 3806
	else -- 3806
		self.cityZone = 0 -- 3808
	end -- 3808
	if self.cityZone ~= prevZone then -- 3808
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3808
			self.checkpoint = 980 -- 3812
			self.sessionDirty = true -- 3813
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3813
			self.checkpoint = 2780 -- 3815
			self.sessionDirty = true -- 3816
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3816
			self.checkpoint = 5520 -- 3818
			self.sessionDirty = true -- 3819
		end -- 3819
	end -- 3819
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3819
		self.checkpoint = 3940 -- 3823
		self.sessionDirty = true -- 3824
	end -- 3824
	if p.x >= 5540 then -- 3824
		self.phase = "gate-idle" -- 3829
		self.phaseTick = 0 -- 3830
		self.gateTick = 0 -- 3831
		self.gateSpawned = 0 -- 3832
		self.enemies = {} -- 3833
		self.hp = self.maxHp -- 3834
		self.checkpoint = 5540 -- 3835
		self.sessionDirty = true -- 3836
		self.escort.fear = 0 -- 3837
		self.escort.state = "follow" -- 3838
		self.partner.crouch = false -- 3839
		self.partner.h = CHILD_H -- 3840
		if self.partner.x < 5460 then -- 3840
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3842
		end -- 3842
		resetNavState(self.partnerNav) -- 3844
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3845
	end -- 3845
end -- 3736
function Play.prototype.stepStreet(self, dt, input) -- 3850
	local p = self.player -- 3851
	local c = self.partner -- 3852
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3852
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3854
		self:requestRoom(next, "两人都到街尾") -- 3855
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3856
	end -- 3856
end -- 3850
function Play.prototype.spawnGateWave(self) -- 3860
	local ____self_128, ____gateSpawned_129 = self, "gateSpawned" -- 3860
	local ____self_gateSpawned_130 = ____self_128[____gateSpawned_129] -- 3860
	____self_128[____gateSpawned_129] = ____self_gateSpawned_130 + 1 -- 3861
	local idx = ____self_gateSpawned_130 -- 3861
	local ____opt_131 = self.room.story -- 3861
	local g = ____opt_131 and ____opt_131.gate -- 3862
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3863
	local enemy = { -- 3864
		x = baseSpawnX + idx * 62, -- 3865
		y = 0, -- 3865
		w = 26, -- 3865
		h = 84, -- 3865
		alive = true, -- 3866
		hitT = 0, -- 3866
		warnT = 0, -- 3866
		fireCd = 90 + idx * 45 -- 3866
	} -- 3866
	local ____self_enemies_133 = self.enemies -- 3866
	____self_enemies_133[#____self_enemies_133 + 1] = enemy -- 3868
	return enemy -- 3869
end -- 3860
function Play.prototype.restoreGateSession(self, s) -- 3873
	local ____opt_134 = self.room.story -- 3873
	local g = ____opt_134 and ____opt_134.gate -- 3874
	if g == nil then -- 3874
		return -- 3875
	end -- 3875
	self.gateFailCount = s.gateFailCount or 0 -- 3876
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3876
		return -- 3877
	end -- 3877
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3878
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3879
	self.gateRestartArmed = not self.gateNeedConfirm -- 3880
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3880
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3880
			local px = math.max( -- 3883
				self.room.minX + self.partner.w / 2, -- 3883
				math.min(g.waitX, s.partnerX) -- 3883
			) -- 3883
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3884
		end -- 3884
		return -- 3886
	end -- 3886
	self.partner.x = g.waitX -- 3888
	if s.phase ~= "gate-hold" then -- 3888
		return -- 3889
	end -- 3889
	self.phase = "gate-hold" -- 3890
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3891
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3891
		local ____opt_136 = s.gateEnemies -- 3891
		local saved = ____opt_136 and ____opt_136[self.gateSpawned + 1] -- 3893
		local enemy = self:spawnGateWave() -- 3894
		if saved ~= nil then -- 3894
			enemy.x = math.max( -- 3897
				self.room.minX, -- 3897
				math.min(self.room.maxX, saved.x) -- 3897
			) -- 3897
			enemy.alive = saved.alive -- 3898
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3899
			enemy.fireCd = saved.fireCd -- 3900
		end -- 3900
	end -- 3900
end -- 3873
function Play.prototype.stepGate(self, dt, input) -- 3906
	local ____temp_138 -- 3907
	if self.room.story == nil then -- 3907
		____temp_138 = nil -- 3907
	else -- 3907
		____temp_138 = self.room.story.gate -- 3907
	end -- 3907
	local g = ____temp_138 -- 3907
	if g == nil then -- 3907
		return -- 3909
	end -- 3909
	local p = self.player -- 3911
	if self.gateBarrierFlashCd > 0 then -- 3911
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3913
	end -- 3913
	if self.phase == "gate-idle" then -- 3913
		local a = self.partner -- 3919
		local gap = g.waitX - a.x -- 3920
		if math.abs(gap) > 3 then -- 3920
			local world = self:npcNavWorld(false) -- 3922
			local res = stepNpcNav25D(world, { -- 3923
				x = a.x, -- 3924
				y = a.y, -- 3925
				depth = a.depth, -- 3926
				w = a.w, -- 3927
				h = CHILD_H, -- 3928
				halfD = ACTOR_DEPTH_HALF, -- 3929
				targetX = g.waitX, -- 3930
				targetDepth = 0, -- 3931
				moveSpeed = CHILD_SPEED, -- 3932
				depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3933
				dt = dt, -- 3934
				arriveX = 3, -- 3935
				arriveDepth = 0.5, -- 3936
				jumpableMaxH = 44, -- 3937
				allowJumpBlocked = true, -- 3938
				probeDist = 28, -- 3939
				stuckThreshold = 18 -- 3940
			}, self.partnerNav) -- 3940
			a.x = res.x -- 3942
			a.depth = res.depth -- 3943
			a.vx = res.vx -- 3944
			a.depthSpeed = res.depthSpeed -- 3945
			a.facing = res.movedDirX ~= 0 and res.movedDirX or (gap > 0 and 1 or -1) -- 3946
			if res.canJumpBlocker and a.onGround then -- 3946
				a.vy = CHILD_JUMP -- 3948
				a.onGround = false -- 3949
			end -- 3949
			self:fallY(a, dt) -- 3951
		else -- 3951
			a.vx = 0 -- 3953
			a.x = g.waitX -- 3954
			resetNavState(self.partnerNav) -- 3955
			local previousDepth = a.depth -- 3957
			local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3958
			self:slideDepth( -- 3959
				a, -- 3959
				math.max( -- 3959
					-travel, -- 3959
					math.min(travel, 0 - previousDepth) -- 3959
				) -- 3959
			) -- 3959
			a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3960
			self:fallY(a, dt) -- 3961
		end -- 3961
		local nearWinch = self:isNearGateWinchZone(p) -- 3964
		local atWinch = self:isAtGateWinch(p) -- 3965
		local atWait = self:isGatePartnerReady() -- 3966
		local function snapWinchIfNeeded() -- 3967
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3967
				local winchLeft = g.winchX - 78 -- 3969
				local winchRight = g.winchX - 18 -- 3970
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3971
				self:placeActorSafely(p, snapX, 0, 0) -- 3972
			end -- 3972
		end -- 3967
		if self.gateNeedConfirm then -- 3967
			if not input.interact.held then -- 3967
				self.gateRestartArmed = true -- 3979
			end -- 3979
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3979
				snapWinchIfNeeded() -- 3982
				self.gateNeedConfirm = false -- 3983
				self.gateRestartArmed = true -- 3984
				self.phase = "gate-hold" -- 3985
				self.gateTick = 0 -- 3986
				self.gateSpawned = 0 -- 3987
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3988
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3989
			end -- 3989
			return -- 3991
		end -- 3991
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3991
			snapWinchIfNeeded() -- 3994
			self.phase = "gate-hold" -- 3995
			self.gateTick = 0 -- 3996
			self.gateSpawned = 0 -- 3997
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3998
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3999
		end -- 3999
		return -- 4001
	end -- 4001
	if self.phase == "gate-hold" then -- 4001
		self.gateTick = self.gateTick + 1 -- 4004
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 4004
			local idx = self.gateSpawned -- 4007
			self:spawnGateWave() -- 4008
			self:flashSet( -- 4009
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 4009
				0.9 -- 4009
			) -- 4009
		end -- 4009
		if self.gateTick == 900 then -- 4009
			self:flashSet("棚布落下", 1) -- 4012
		elseif self.gateTick == 2100 then -- 4012
			self:flashSet("门底透进冷光了", 1) -- 4014
		end -- 4014
		if self.gateTick >= g.holdTicks then -- 4014
			self:captureGateBlood() -- 4019
			self.phase = "gate-send" -- 4020
			self.phaseTick = 0 -- 4021
			self.enemies = {} -- 4023
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 4024
		end -- 4024
		return -- 4026
	end -- 4026
	if self.phase == "gate-send" then -- 4026
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 4029
		if near and input.interact.pressed then -- 4029
			self:commitRoute() -- 4033
			self:swapToChild(g.doorX + 30) -- 4034
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 4035
			self.phaseTick = 0 -- 4036
			self.countTick = 0 -- 4037
			self.gateCountDoneEmitted = false -- 4038
			self.countArmed = false -- 4040
			self.countPrevMove = input.moveX -- 4041
			self:flashSet("门开了 · 送她出去", 1.8) -- 4042
		end -- 4042
		return -- 4044
	end -- 4044
	if self.phase == "gate-farewell" then -- 4044
		self.phaseTick = self.phaseTick + 1 -- 4047
		self.countPrevMove = input.moveX -- 4048
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 4048
			self.phase = "gate-count" -- 4050
			self.phaseTick = 0 -- 4051
			self.countTick = 0 -- 4052
			self.gateCountDoneEmitted = false -- 4053
			self.countArmed = false -- 4054
		end -- 4054
		return -- 4056
	end -- 4056
	if self.phase == "gate-count" then -- 4056
		self.countTick = self.countTick + 1 -- 4059
		if self.countTick == 360 then -- 4059
			self:flashSet("门关上", 0.9) -- 4061
		end -- 4061
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 4061
			self.gateCountDoneEmitted = true -- 4064
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 4065
			if self.storyRoute == "soldier" then -- 4065
				self.phase = "gate-wait" -- 4071
				self.phaseTick = 0 -- 4072
				self.knocks = 1 -- 4073
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 4074
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 4076
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 4077
			else -- 4077
				self:flashSet("数到二十", 2.2) -- 4079
			end -- 4079
		end -- 4079
		local prevMove = self.countPrevMove -- 4084
		self.countPrevMove = input.moveX -- 4085
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 4085
			if prevMove <= 0 and input.moveX > 0 then -- 4085
				self.countArmed = true -- 4088
			end -- 4088
			if self.countArmed and input.moveX > 0 then -- 4088
				self.phase = "gate-walk" -- 4091
				self.phaseTick = 0 -- 4092
				self:flashSet("她迈出第一步", 1.4) -- 4093
				self:emit("storyExit", { -- 4094
					route = "child", -- 4094
					via = "walk", -- 4094
					countTick = self.countTick, -- 4094
					hp = self.hp, -- 4094
					maxHp = self.maxHp -- 4094
				}) -- 4094
			end -- 4094
		end -- 4094
		return -- 4097
	end -- 4097
	if self.phase == "gate-wait" then -- 4097
		self.phaseTick = self.phaseTick + 1 -- 4101
		if self.phaseTick == 12 then -- 4101
			self.knocks = 2 -- 4103
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 4104
			self:flashSet("第二下 · 她抬手了", 1.6) -- 4105
		end -- 4105
		local held = input.interact.held or self.intentGateReunionHold -- 4107
		if not held then -- 4107
			if self.handTicks > 0 then -- 4107
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4110
			end -- 4110
			self.handTicks = 0 -- 4112
			self.handArmed = true -- 4113
			return -- 4114
		end -- 4114
		if self.handArmed then -- 4114
			self.handTicks = self.handTicks + 1 -- 4117
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 4117
				self.intentGateReunionHold = false -- 4119
				self.phase = "gate-hand" -- 4120
				self.phaseTick = 0 -- 4121
				self.handDone = true -- 4122
				self.tied = true -- 4123
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4124
				if not self.lineSaid then -- 4124
					self.lineSaid = true -- 4126
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 4127
				end -- 4127
				self:flashSet("我们走吧。", 3) -- 4129
			end -- 4129
		end -- 4129
		return -- 4132
	end -- 4132
	if self.phase == "gate-hand" then -- 4132
		self.phaseTick = self.phaseTick + 1 -- 4136
		if self.phaseTick == 30 then -- 4136
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 4138
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 4138
			self:emit("storyExit", { -- 4140
				route = "soldier", -- 4140
				via = "hand", -- 4140
				handTicks = self.handTicks, -- 4140
				hp = self.hp, -- 4140
				maxHp = self.maxHp -- 4140
			}) -- 4140
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 4141
			self:requestRoom(nextMale, "牵手同行") -- 4142
		end -- 4142
		return -- 4144
	end -- 4144
	if self.phase == "gate-walk" then -- 4144
		if self.player.x >= g.exitX then -- 4144
			local nextChild = self.room.key == "city_night" and "xiaoman_journey" or "outside" -- 4149
			self:requestRoom(nextChild, "走出城门") -- 4150
			self:flashSet("出城门 · 城外", 1.4) -- 4151
		end -- 4151
	end -- 4151
end -- 3906
function Play.prototype.captureGateBlood(self) -- 4160
	self.hpAtGate = self.hp -- 4161
	self.maxHpAtGate = self.maxHp -- 4162
end -- 4160
function Play.prototype.commitRoute(self) -- 4169
	if self.storySettled then -- 4169
		return -- 4171
	end -- 4171
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 4173
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 4174
	self.hpAtGate = hp -- 4175
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 4176
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 4177
	self.storySettled = true -- 4178
	self.sessionDirty = true -- 4179
	self:emit("storyRouteLocked", { -- 4180
		route = self.storyRoute, -- 4181
		hp = self.hp, -- 4181
		maxHp = self.maxHp, -- 4181
		hpAtGate = self.hpAtGate, -- 4182
		maxHpAtGate = self.maxHpAtGate -- 4182
	}) -- 4182
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 4184
end -- 4169
function Play.prototype.syncStory(self) -- 4188
	local s = self.run.story -- 4189
	if s == nil then -- 4189
		return -- 4191
	end -- 4191
	s.hp = self.hp -- 4193
	s.maxHp = self.maxHp -- 4194
	s.route = self.storyRoute -- 4195
	s.settled = self.storySettled -- 4196
	s.hpAtGate = self.hpAtGate -- 4197
	s.maxHpAtGate = self.maxHpAtGate -- 4198
	s.handDone = self.handDone -- 4199
	s.lineSaid = self.lineSaid -- 4200
	s.tied = self.tied -- 4201
	s.carry = self.carryOn -- 4202
	s.museumReturn = self.museumReturn -- 4203
	s.escortDone = self.escortDone -- 4204
	s.craftedWeapon = self.run.story.craftedWeapon -- 4205
	s.equippedWeapon = self.equippedWeapon -- 4206
	s.ending = self.run.story.ending -- 4207
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 4207
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 4207
			s.phase = self.phase -- 4212
			s.phaseTick = self.phaseTick -- 4213
		end -- 4213
	end -- 4213
	if self:isGateLike() then -- 4213
		s.countTick = self.countTick -- 4217
		s.handTicks = self.handTicks -- 4218
	end -- 4218
	if self.room.key == "prologue" then -- 4218
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 4218
			s.phase = self.phase -- 4223
			s.phaseTick = self.phaseTick -- 4224
		end -- 4224
	end -- 4224
	if self.room.key == "tower" or self.room.key == "xiaoman_journey" then -- 4224
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 4224
			s.phase = self.phase -- 4230
			s.phaseTick = self.phaseTick -- 4231
		end -- 4231
	end -- 4231
end -- 4188
function Play.prototype.stepGatePath(self) -- 4237
	local ____temp_139 -- 4238
	if self.room.story == nil then -- 4238
		____temp_139 = nil -- 4238
	else -- 4238
		____temp_139 = self.room.story.gatepath -- 4238
	end -- 4238
	local gp = ____temp_139 -- 4238
	if self.phase == "gatepath-start" then -- 4238
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 4238
			self.carryOn = true -- 4241
			self.phase = "gatepath-carry" -- 4242
			self.phaseTick = 0 -- 4243
			self.pathDone = true -- 4244
			self.escortDone = false -- 4245
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 4246
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4247
			self:flashSet("蹲下 · 背起小满", 2.6) -- 4248
		end -- 4248
		return -- 4250
	end -- 4250
	if self.phase == "gatepath-carry" then -- 4250
		self.phaseTick = self.phaseTick + 1 -- 4253
		if self.phaseTick == 20 then -- 4253
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 4255
		end -- 4255
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 4255
			self:requestRoom(gp.next, "背负进首战") -- 4258
			self:flashSet("背上她 · 巷口有脚步", 2) -- 4259
		end -- 4259
	end -- 4259
end -- 4237
function Play.prototype.carryPose(self) -- 4268
	local p = self.player -- 4269
	local a = self.partner -- 4270
	a.alive = true -- 4271
	a.x = p.x - p.facing * 12 -- 4272
	a.y = p.y + 26 -- 4273
	a.depth = p.depth -- 4274
	a.vx = p.vx -- 4275
	a.vy = 0 -- 4276
	a.onGround = true -- 4277
	a.crouch = false -- 4278
	a.h = CHILD_CROUCH_H -- 4279
	a.facing = p.facing -- 4280
end -- 4268
function Play.prototype.stepMuseum(self, dt, input) -- 4288
	self.partner.alive = false -- 4289
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4290
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 or math.abs(self.player.x - (self.ox + 638)) <= 104 -- 4293
	local nearLamp = self.player.x >= self.ox + 1058 and self.player.x <= self.ox + 1360 -- 4295
	local intentTarget = self.pendingMuseumIntentTarget -- 4296
	self.pendingMuseumIntentTarget = "" -- 4297
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4298
	if self.phase == "museum-cabinet" then -- 4298
		if intentTarget == "lamp_direct" and nearLamp then -- 4298
			self:emit( -- 4301
				"museumStep", -- 4301
				{ -- 4301
					step = "cabinet", -- 4301
					x = self.ox + 638, -- 4301
					persisted = self:canPersistProgress() -- 4301
				} -- 4301
			) -- 4301
			self:emit( -- 4302
				"museumStep", -- 4302
				{ -- 4302
					step = "hall", -- 4302
					x = self.ox + mu.hallX, -- 4302
					persisted = self:canPersistProgress() -- 4302
				} -- 4302
			) -- 4302
			self.phase = "museum-return" -- 4303
			self.phaseTick = 0 -- 4304
			if self:canPersistProgress() then -- 4304
				self.archive.museumPhase = "return_cabinet" -- 4306
				self.archiveDirty = true -- 4307
			end -- 4307
			self:emit( -- 4309
				"museumStep", -- 4309
				{ -- 4309
					step = "lamp", -- 4309
					x = self.ox + 1140, -- 4309
					persisted = self:canPersistProgress() -- 4309
				} -- 4309
			) -- 4309
			self:flashSet("灯 · 转向西窗", 1.8) -- 4310
			return -- 4311
		end -- 4311
		if atCase and interactHit or intentTarget == "cabinet" then -- 4311
			self.phase = "museum-hall" -- 4314
			self.phaseTick = 0 -- 4315
			if self:canPersistProgress() then -- 4315
				self.archive.museumPhase = "hall_walk" -- 4317
				self.archiveDirty = true -- 4318
			end -- 4318
			self:emit( -- 4320
				"museumStep", -- 4320
				{ -- 4320
					step = "cabinet", -- 4320
					x = self.ox + mu.cabinetX, -- 4320
					persisted = self:canPersistProgress() -- 4320
				} -- 4320
			) -- 4320
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4321
		end -- 4321
		return -- 4323
	end -- 4323
	if self.phase == "museum-hall" then -- 4323
		if intentTarget == "lamp_direct" and nearLamp then -- 4323
			self:emit( -- 4327
				"museumStep", -- 4327
				{ -- 4327
					step = "hall", -- 4327
					x = self.ox + mu.hallX, -- 4327
					persisted = self:canPersistProgress() -- 4327
				} -- 4327
			) -- 4327
			self.phase = "museum-return" -- 4328
			self.phaseTick = 0 -- 4329
			if self:canPersistProgress() then -- 4329
				self.archive.museumPhase = "return_cabinet" -- 4331
				self.archiveDirty = true -- 4332
			end -- 4332
			self:emit( -- 4334
				"museumStep", -- 4334
				{ -- 4334
					step = "lamp", -- 4334
					x = self.ox + mu.lampX, -- 4334
					persisted = self:canPersistProgress() -- 4334
				} -- 4334
			) -- 4334
			self:flashSet("灯 · 转向西窗", 1.8) -- 4335
			return -- 4336
		end -- 4336
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4336
			self.phase = "museum-lamp" -- 4339
			self.phaseTick = 0 -- 4340
			if self:canPersistProgress() then -- 4340
				self.archive.museumPhase = "lamp_turn" -- 4342
				self.archiveDirty = true -- 4343
			end -- 4343
			self:emit( -- 4345
				"museumStep", -- 4345
				{ -- 4345
					step = "hall", -- 4345
					x = self.ox + mu.hallX, -- 4345
					persisted = self:canPersistProgress() -- 4345
				} -- 4345
			) -- 4345
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4346
		end -- 4346
		return -- 4348
	end -- 4348
	if self.phase == "museum-lamp" then -- 4348
		if nearLamp and interactHit then -- 4348
			self.phase = "museum-return" -- 4352
			self.phaseTick = 0 -- 4353
			if self:canPersistProgress() then -- 4353
				self.archive.museumPhase = "return_cabinet" -- 4355
				self.archiveDirty = true -- 4356
			end -- 4356
			self:emit( -- 4358
				"museumStep", -- 4358
				{ -- 4358
					step = "lamp", -- 4358
					x = self.ox + mu.lampX, -- 4358
					persisted = self:canPersistProgress() -- 4358
				} -- 4358
			) -- 4358
			self:flashSet("灯 · 转向西窗", 1.8) -- 4359
		end -- 4359
		return -- 4361
	end -- 4361
	if self.phase == "museum-return" then -- 4361
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4361
			self.phase = "museum-knock" -- 4365
			self.phaseTick = 0 -- 4366
			self:emit( -- 4367
				"museumStep", -- 4367
				{ -- 4367
					step = "knock", -- 4367
					count = 1, -- 4367
					x = self.ox + mu.cabinetX, -- 4367
					persisted = self:canPersistProgress() -- 4367
				} -- 4367
			) -- 4367
			self:flashSet("回柜边 · 第一下", 0.8) -- 4368
		end -- 4368
		return -- 4370
	end -- 4370
	if self.phase == "museum-knock" then -- 4370
		self.phaseTick = self.phaseTick + 1 -- 4373
		if self.phaseTick == 8 then -- 4373
			self:emit( -- 4375
				"museumStep", -- 4375
				{ -- 4375
					step = "knock", -- 4375
					count = 2, -- 4375
					x = self.ox + mu.cabinetX, -- 4375
					persisted = self:canPersistProgress() -- 4375
				} -- 4375
			) -- 4375
			self:flashSet("回柜边 · 第二下", 0.8) -- 4376
		elseif self.phaseTick >= 36 then -- 4376
			self.phase = "museum-done" -- 4378
			self.phaseTick = 0 -- 4379
			if self:canPersistProgress() then -- 4379
				self.archive.museumSeen = true -- 4381
				self.archive.museumPhase = "done" -- 4382
				self.archiveDirty = true -- 4383
			end -- 4383
			self:emit( -- 4385
				"museumDone", -- 4385
				{ -- 4385
					steps = 4, -- 4385
					museumSeen = self.archive.museumSeen, -- 4385
					persisted = self:canPersistProgress() -- 4385
				} -- 4385
			) -- 4385
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4386
			self:log("博物馆 · 回柜边") -- 4387
		end -- 4387
		return -- 4389
	end -- 4389
	if interactHit then -- 4389
		self.museumReturn = true -- 4392
		self:requestRoom("prologue", "回柜边") -- 4393
	end -- 4393
end -- 4288
function Play.prototype.openTowerDoor(self) -- 4397
	self.towerDoorOpen = true -- 4398
	do -- 4398
		local i = 0 -- 4399
		while i < #self.boxes do -- 4399
			if self.boxes[i + 1].id == "tower_door" then -- 4399
				self.boxes[i + 1].hidden = true -- 4401
			end -- 4401
			i = i + 1 -- 4399
		end -- 4399
	end -- 4399
	self.run.story.segments.tower_door = true -- 4404
end -- 4397
function Play.prototype.writeTowerNames(self) -- 4407
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4408
end -- 4407
function Play.prototype.stepTower(self, dt, input) -- 4411
	local ____temp_140 -- 4412
	if self.room.story == nil then -- 4412
		____temp_140 = nil -- 4412
	else -- 4412
		____temp_140 = self.room.story.tower -- 4412
	end -- 4412
	local t = ____temp_140 -- 4412
	if t == nil then -- 4412
		return -- 4414
	end -- 4414
	if self.storyRoute == "soldier" and self.partner.alive then -- 4414
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4418
		local gap = targetX - self.partner.x -- 4419
		if math.abs(gap) > 2 then -- 4419
			local dir = gap > 0 and 1 or -1 -- 4421
			local stepDist = math.min( -- 4422
				math.abs(gap), -- 4422
				SOLDIER_SPEED * dt -- 4422
			) -- 4422
			self.partner.facing = dir -- 4423
			self.partner.vx = dir * SOLDIER_SPEED -- 4424
			local ____self_partner_141, ____x_142 = self.partner, "x" -- 4424
			____self_partner_141[____x_142] = ____self_partner_141[____x_142] + dir * stepDist -- 4425
		else -- 4425
			self.partner.vx = 0 -- 4427
			self.partner.facing = 1 -- 4428
		end -- 4428
		local depthGap = self.player.depth - self.partner.depth -- 4430
		if math.abs(depthGap) > 2 then -- 4430
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4432
			self:slideDepth( -- 4433
				self.partner, -- 4433
				math.max( -- 4433
					-maxD, -- 4433
					math.min(maxD, depthGap) -- 4433
				) -- 4433
			) -- 4433
		end -- 4433
	end -- 4433
	if self.phase == "tower-wait" then -- 4433
		if self:isNearTowerDoor() and input.interact.pressed then -- 4433
			self.phase = "tower-knock" -- 4438
			self.phaseTick = 0 -- 4439
			self.knocks = 1 -- 4440
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4441
			self:flashSet("叩两下 · 第一声", 0.6) -- 4442
		end -- 4442
		return -- 4444
	end -- 4444
	if self.phase == "tower-knock" then -- 4444
		self.phaseTick = self.phaseTick + 1 -- 4447
		local replyFlashTick = math.max( -- 4448
			TOWER_REPLY_TICK + 16, -- 4448
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4448
		) -- 4448
		if self.phaseTick == TOWER_REPLY_TICK then -- 4448
			self.knocks = 2 -- 4450
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4451
			self:flashSet("叩两下 · 第二声", 0.6) -- 4452
		elseif self.phaseTick == replyFlashTick then -- 4452
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4454
		elseif self.phaseTick >= t.knockTicks then -- 4454
			self:openTowerDoor() -- 4456
			self.phase = "tower-enter" -- 4457
			self.phaseTick = 0 -- 4458
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4459
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4460
		end -- 4460
		return -- 4462
	end -- 4462
	if self.phase == "tower-enter" then -- 4462
		local threshX = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerThresholdX or self.ox + TOWER_THRESHOLD_X -- 4465
		if self.player.x >= threshX then -- 4465
			self.phase = "tower-desk" -- 4467
			self.phaseTick = 0 -- 4468
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4469
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4470
		end -- 4470
		return -- 4472
	end -- 4472
	if self.phase == "tower-desk" then -- 4472
		if not self:isNearTowerDesk() or not input.interact.held then -- 4472
			self.deskHold = 0 -- 4476
			return -- 4477
		end -- 4477
		self.deskHold = self.deskHold + 1 -- 4479
		if self.deskHold == 12 then -- 4479
			self:flashSet("红布袋 · 放在桌上", 1) -- 4481
		elseif self.deskHold == 24 then -- 4481
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4483
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4483
			self.towerHanded = true -- 4485
			self.deskHold = 0 -- 4486
			self.run.story.segments.tower_handover = true -- 4487
			self.phase = "tower-given" -- 4488
			self.phaseTick = 0 -- 4489
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4490
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4495
		end -- 4495
		return -- 4497
	end -- 4497
	if self.phase == "tower-given" then -- 4497
		local soldier = self.storyRoute == "soldier" -- 4502
		self.phaseTick = self.phaseTick + 1 -- 4503
		if self.phaseTick == TOWER_NAME_TICK then -- 4503
			self:writeTowerNames() -- 4505
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4506
		elseif self.phaseTick == 120 then -- 4506
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4508
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4508
			self.phase = "tower-end" -- 4510
			self.phaseTick = 0 -- 4511
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4512
			if not self.run.finished then -- 4512
				self.run.finished = true -- 4514
				local ending = soldier and "reunion" or "lamp" -- 4515
				self.run.story.ending = ending -- 4516
				local ____soldier_143 -- 4519
				if soldier then -- 4519
					____soldier_143 = self.run.story.segments.escort5 == true -- 4520
				else -- 4520
					____soldier_143 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4521
				end -- 4521
				local played = ____soldier_143 -- 4519
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4522
				if official then -- 4522
					if soldier then -- 4522
						self.run.archive.soldierCleared = true -- 4526
					else -- 4526
						self.run.archive.childCleared = true -- 4528
					end -- 4528
					self.archiveDirty = true -- 4530
				end -- 4530
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4532
				self:emit("endingReached", { -- 4533
					route = soldier and "soldier" or "child", -- 4534
					ending = ending, -- 4535
					official = official, -- 4536
					source = self.run.source, -- 4537
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4538
					childCleared = self.run.archive.childCleared, -- 4539
					soldierCleared = self.run.archive.soldierCleared, -- 4540
					artifactOwned = self.run.archive.artifactOwned, -- 4541
					equipped = self.equippedWeapon -- 4542
				}) -- 4542
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4544
			end -- 4544
		end -- 4544
		return -- 4547
	end -- 4547
	self.phaseTick = self.phaseTick + 1 -- 4549
	local held = input.interact.held or input.retry.held -- 4550
	if self.towerEndMustRelease then -- 4550
		if not held then -- 4550
			self.towerEndMustRelease = false -- 4553
		end -- 4553
		return -- 4555
	end -- 4555
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4557
	if self.phaseTick < waitTicks then -- 4557
		if input.interact.pressed or input.retry.pressed then -- 4557
			self.towerEndMustRelease = held -- 4560
		end -- 4560
		return -- 4562
	end -- 4562
	if input.interact.pressed or input.retry.pressed then -- 4562
		self.restartStory = true -- 4566
		self:requestRoom("prologue", "片尾再玩") -- 4567
		self:flashSet("回到序章", 1.4) -- 4568
	end -- 4568
end -- 4411
function Play.prototype.stepChase(self, dt, input) -- 4573
	if self.caughtT > 0 then -- 4573
		self.caughtT = self.caughtT - dt -- 4575
		if self.caughtT <= 0 then -- 4575
			self:recoverFromCaught() -- 4577
		end -- 4577
		return -- 4579
	end -- 4579
	if self.room.key == "xiaoman_journey" then -- 4579
		self:stepScavChase(dt) -- 4582
		self:stepForestRoute() -- 4583
		self:stepDog(dt) -- 4584
		return -- 4585
	end -- 4585
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4585
		self:stepScavChase(dt) -- 4588
	elseif self.room.key == "forest" then -- 4588
		self:stepForestRoute() -- 4590
		self:stepDog(dt) -- 4591
		if self.player.x >= self.ox + 1450 then -- 4591
			self:requestRoom("tower", "到林缘北塔") -- 4594
			self:flashSet("林缘 · 北塔", 1.4) -- 4595
		end -- 4595
	end -- 4595
end -- 4573
function Play.prototype.villageTableArch(self) -- 4601
	if self.room.key == "village" then -- 4601
		return self.room.arch.h > 0 and self.room.arch or nil -- 4603
	end -- 4603
	if self.room.key == "xiaoman_journey" then -- 4603
		local extra = self.room.arches -- 4606
		if extra ~= nil and #extra > 0 and extra[1].h > 0 then -- 4606
			return extra[1] -- 4608
		end -- 4608
	end -- 4608
	return nil -- 4611
end -- 4601
function Play.prototype.isUnderVillageTable(self, p) -- 4615
	if p == nil then -- 4615
		p = self.player -- 4615
	end -- 4615
	local arch = self:villageTableArch() -- 4616
	if arch == nil then -- 4616
		return false -- 4618
	end -- 4618
	local archDepth = arch.depth or depthBoundsForRoomAt(self.room, p.x) -- 4620
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4621
end -- 4615
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height, nav) -- 4627
	local world = self:npcNavWorld(false, x) -- 4639
	local res = stepNpcNav25D(world, { -- 4640
		x = x, -- 4641
		y = 0, -- 4642
		depth = depth, -- 4643
		w = halfW * 2, -- 4644
		h = height, -- 4645
		halfD = halfD, -- 4646
		targetX = targetX, -- 4647
		targetDepth = targetDepth, -- 4648
		moveSpeed = speed, -- 4649
		depthSpeed = speed, -- 4650
		dt = dt, -- 4651
		arriveX = 3.5, -- 4652
		arriveDepth = 3.5, -- 4653
		roadInset = halfD, -- 4654
		jumpableMaxH = 0, -- 4655
		probeDist = 24, -- 4656
		stuckThreshold = 24, -- 4657
		normalizeDiagonal = true -- 4658
	}, nav) -- 4658
	return { -- 4660
		x = res.x, -- 4661
		depth = res.depth, -- 4662
		vx = res.vx, -- 4663
		depthSpeed = res.depthSpeed, -- 4664
		movedDirX = res.movedDirX, -- 4665
		arrived = res.arrived, -- 4666
		blockedHold = res.blockedHold -- 4667
	} -- 4667
end -- 4627
function Play.prototype.stepScavChase(self, dt) -- 4672
	local s = self.room.scavenger -- 4673
	if s == nil then -- 4673
		return -- 4675
	end -- 4675
	local p = self.player -- 4677
	local isWorld = self.room.key == "xiaoman_journey" -- 4678
	local villageOx = isWorld and XIAOMAN_WORLD.villageOffset or self.ox -- 4679
	local tMin = s.territoryMinX -- 4680
	local tMax = s.territoryMaxX -- 4681
	local outsideTerritory = tMin ~= nil and p.x < tMin - 10 or tMax ~= nil and p.x > tMax + 10 -- 4682
	if outsideTerritory then -- 4682
		self.scavSee = 0 -- 4687
		if self.scavChase then -- 4687
			self.scavChase = false -- 4689
			self.scavState = "disengage" -- 4690
			self.scavT = 33 -- 4691
			self.scavVx = 0 -- 4692
			self.scavDepthSpeed = 0 -- 4693
			self.scavReturnFlankSide = 0 -- 4694
			self.scavDir = p.x >= self.scavX and 1 or -1 -- 4695
			resetNavState(self.scavNav) -- 4696
			if math.abs(p.x - self.scavX) < 520 then -- 4696
				self:flashSet("拾荒者止步院界 · 转身回岗", 1.1) -- 4698
			end -- 4698
		end -- 4698
		return -- 4701
	end -- 4701
	if not isWorld and self.passed and p.x > villageOx + 440 then -- 4701
		if self.scavChase then -- 4701
			self.scavChase = false -- 4707
			self.scavState = "back" -- 4708
			self.scavT = 0 -- 4709
		end -- 4709
		return -- 4711
	end -- 4711
	local dx = p.x - self.scavX -- 4714
	local dz = p.depth - self.scavDepth -- 4715
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4716
	local arch = self:villageTableArch() -- 4717
	local ____temp_144 -- 4718
	if arch ~= nil then -- 4718
		____temp_144 = arch.depth or depthBoundsForRoomAt(self.room, p.x) -- 4718
	else -- 4718
		____temp_144 = depthBoundsForRoomAt(self.room, p.x) -- 4718
	end -- 4718
	local archDepth = ____temp_144 -- 4718
	local underTable = self:isUnderVillageTable(p) -- 4719
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x >= villageOx and p.x <= villageOx + 150 or arch ~= nil and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4721
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4726
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4727
	local ____distracted_146 = distracted -- 4728
	if ____distracted_146 then -- 4728
		local ____temp_145 -- 4728
		if lookDir > 0 then -- 4728
			____temp_145 = p.x < self.scavX - 8 -- 4728
		else -- 4728
			____temp_145 = p.x > self.scavX + 8 -- 4728
		end -- 4728
		____distracted_146 = ____temp_145 -- 4728
	end -- 4728
	local behindBack = ____distracted_146 and dist2D > 28 -- 4728
	local hidden = underTable or behindTableOrShelf or behindBack -- 4729
	local sightRange = p.crouch and 175 or 260 -- 4730
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4731
	if not self.scavChase then -- 4731
		if visible then -- 4731
			self.scavSee = self.scavSee + 1 -- 4734
			if self.scavSee >= 24 then -- 4734
				self.scavChase = true -- 4736
				self.scavState = "chase" -- 4737
				self.scavT = 0 -- 4738
				self.scavReturnFlankSide = 0 -- 4739
				self.scavTargetX = p.x -- 4740
				self.scavTargetDepth = p.depth -- 4741
				self:flashSet("他看见你了", 1.2) -- 4742
			end -- 4742
		else -- 4742
			self.scavSee = 0 -- 4745
		end -- 4745
		return -- 4747
	end -- 4747
	if underTable or behindTableOrShelf then -- 4747
		self.scavSee = 0 -- 4751
		self.scavVx = 0 -- 4752
		self.scavDepthSpeed = 0 -- 4753
		resetNavState(self.scavNav) -- 4754
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4755
		self.scavT = self.scavT - 1 -- 4756
		if self.scavT <= 0 then -- 4756
			self.scavChase = false -- 4758
			self.scavState = "back" -- 4759
			self.scavReturnFlankSide = 0 -- 4760
			self:flashSet("他失去了目标", 1) -- 4761
		end -- 4761
		return -- 4763
	end -- 4763
	local goalX = p.x -- 4766
	if tMin ~= nil and goalX < tMin then -- 4766
		goalX = tMin -- 4767
	end -- 4767
	if tMax ~= nil and goalX > tMax then -- 4767
		goalX = tMax -- 4768
	end -- 4768
	self.scavTargetX = goalX -- 4769
	self.scavTargetDepth = p.depth -- 4770
	local moved = self:moveNpcOnPlane( -- 4771
		self.scavX, -- 4771
		self.scavDepth, -- 4771
		goalX, -- 4771
		p.depth, -- 4771
		96, -- 4771
		dt, -- 4771
		14, -- 4771
		9, -- 4771
		s.h, -- 4771
		self.scavNav -- 4771
	) -- 4771
	local nx = moved.x -- 4772
	if tMin ~= nil and nx < tMin then -- 4772
		nx = tMin -- 4773
	end -- 4773
	if tMax ~= nil and nx > tMax then -- 4773
		nx = tMax -- 4774
	end -- 4774
	self.scavX = nx -- 4775
	self.scavDepth = moved.depth -- 4776
	self.scavVx = moved.vx -- 4777
	self.scavDepthSpeed = moved.depthSpeed -- 4778
	if moved.movedDirX ~= 0 then -- 4778
		self.scavDir = moved.movedDirX -- 4780
	end -- 4780
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4780
		self.scavVx = 0 -- 4783
		self.scavDepthSpeed = 0 -- 4784
		resetNavState(self.scavNav) -- 4785
		self:caught() -- 4786
		return -- 4787
	end -- 4787
	local hitBoundary = tMin ~= nil and p.x < tMin and self.scavX <= tMin + 6 or tMax ~= nil and p.x > tMax and self.scavX >= tMax - 6 -- 4789
	if moved.blockedHold or hitBoundary then -- 4789
		self.scavT = self.scavT > 0 and self.scavT or 45 -- 4792
		self.scavT = self.scavT - 1 -- 4793
		if self.scavT <= 0 then -- 4793
			self.scavChase = false -- 4795
			self.scavState = isWorld and "disengage" or "back" -- 4796
			self.scavT = isWorld and 30 or 0 -- 4797
			self.scavReturnFlankSide = 0 -- 4798
			self.scavVx = 0 -- 4799
			self.scavDepthSpeed = 0 -- 4800
			resetNavState(self.scavNav) -- 4801
		end -- 4801
	else -- 4801
		self.scavT = 0 -- 4804
	end -- 4804
end -- 4672
function Play.prototype.insideBurrow(self) -- 4808
	local p = self.player -- 4809
	local roof = FOREST_BURROW -- 4810
	local forestOx = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD.forestOffset or self.ox -- 4811
	local x = p.x - forestOx -- 4812
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4813
end -- 4808
function Play.prototype.isInBrushCover(self) -- 4819
	if self.room.key ~= "forest" and self.room.key ~= "xiaoman_journey" then -- 4819
		return false -- 4821
	end -- 4821
	local p = self.player -- 4823
	if not p.crouch or p.y > 12 then -- 4823
		return false -- 4825
	end -- 4825
	local zones = self.room.key == "xiaoman_journey" and XIAOMAN_WORLD_BUSH_ZONES or FOREST_BUSH_ZONES -- 4827
	local lx = self.room.key == "xiaoman_journey" and p.x or p.x - self.ox -- 4828
	local i = 0 -- 4829
	do -- 4829
		i = 0 -- 4830
		while i < #zones do -- 4830
			local z = zones[i + 1] -- 4831
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4831
				return true -- 4833
			end -- 4833
			i = i + 1 -- 4830
		end -- 4830
	end -- 4830
	return false -- 4836
end -- 4819
function Play.prototype.stepDog(self, dt) -- 4840
	local ____temp_147 -- 4841
	if self.room.story == nil then -- 4841
		____temp_147 = nil -- 4841
	else -- 4841
		____temp_147 = self.room.story.dog -- 4841
	end -- 4841
	local dog = ____temp_147 -- 4841
	if dog == nil then -- 4841
		self.inBrushCover = false -- 4843
		return -- 4844
	end -- 4844
	local p = self.player -- 4846
	local isWorld = self.room.key == "xiaoman_journey" -- 4847
	local forestOx = isWorld and XIAOMAN_WORLD.forestOffset or self.ox -- 4848
	local tMin = dog.territoryMinX -- 4849
	local tMax = dog.territoryMaxX -- 4850
	local outsideTerritory = tMin ~= nil and p.x < tMin - 10 or tMax ~= nil and p.x > tMax + 10 -- 4851
	local homeX = dog.homeX or dog.x0 -- 4853
	local ddx = p.x - self.dogX -- 4854
	local ddz = p.depth - self.dogDepth -- 4855
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4856
	local inBurrowCover = self:insideBurrow() -- 4857
	local inBrushCover = self:isInBrushCover() -- 4858
	self.inBrushCover = inBrushCover -- 4859
	local sheltered = inBurrowCover or inBrushCover -- 4860
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= forestOx + 700 and p.x <= forestOx + 1140 -- 4861
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4862
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4863
	if self.dogState == "patrol" then -- 4863
		local world = self:npcNavWorld(false, self.dogX) -- 4865
		local prevX = self.dogX -- 4866
		local prevD = self.dogDepth -- 4867
		local stepX = self.dogDir * dog.speed * dt -- 4868
		local resX = moveNpcX( -- 4869
			world, -- 4869
			self.dogX, -- 4869
			0, -- 4869
			self.dogDepth, -- 4869
			32, -- 4869
			38, -- 4869
			9, -- 4869
			stepX -- 4869
		) -- 4869
		self.dogX = resX.x -- 4870
		if resX.blocked or self.dogX <= dog.x0 then -- 4870
			if self.dogX < dog.x0 then -- 4870
				self.dogX = dog.x0 -- 4872
			end -- 4872
			self.dogDir = 1 -- 4873
		elseif self.dogX >= dog.x1 then -- 4873
			self.dogX = dog.x1 -- 4875
			self.dogDir = -1 -- 4876
		end -- 4876
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4878
		if math.abs(depthReturn) > 0.5 then -- 4878
			local maxD = dog.speed * 0.6 * dt -- 4880
			local resD = moveNpcDepth( -- 4881
				world, -- 4881
				self.dogX, -- 4881
				0, -- 4881
				self.dogDepth, -- 4881
				32, -- 4881
				38, -- 4881
				9, -- 4881
				math.max( -- 4881
					-maxD, -- 4881
					math.min(maxD, depthReturn) -- 4881
				), -- 4881
				9 -- 4881
			) -- 4881
			self.dogDepth = resD.depth -- 4882
		end -- 4882
		self.dogVx = dt > 0 and (self.dogX - prevX) / dt or 0 -- 4884
		self.dogDepthSpeed = dt > 0 and (self.dogDepth - prevD) / dt or 0 -- 4885
		if outsideTerritory then -- 4885
			return -- 4887
		end -- 4887
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4889
		local nearTwig = false -- 4890
		local ti = 0 -- 4891
		if isWorld then -- 4891
			do -- 4891
				ti = 0 -- 4893
				while ti < #XIAOMAN_WORLD_TWIG_XS do -- 4893
					if math.abs(p.x - XIAOMAN_WORLD_TWIG_XS[ti + 1]) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4893
						nearTwig = true -- 4895
						break -- 4896
					end -- 4896
					ti = ti + 1 -- 4893
				end -- 4893
			end -- 4893
		else -- 4893
			local twigOffsets = {235, 455, 865, 1115} -- 4900
			do -- 4900
				ti = 0 -- 4901
				while ti < #twigOffsets do -- 4901
					if math.abs(p.x - (forestOx + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4901
						nearTwig = true -- 4903
						break -- 4904
					end -- 4904
					ti = ti + 1 -- 4901
				end -- 4901
			end -- 4901
		end -- 4901
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4908
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4908
			self.dogState = "ear" -- 4910
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4911
			self.dogTargetX = p.x -- 4912
			self.dogTargetDepth = p.depth -- 4913
			self.dogVx = 0 -- 4914
			self.dogDepthSpeed = 0 -- 4915
			self.dogDir = p.x >= self.dogX and 1 or -1 -- 4916
			resetNavState(self.dogNav) -- 4917
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4918
		end -- 4918
		return -- 4920
	end -- 4920
	if self.dogState == "ear" then -- 4920
		self.dogVx = 0 -- 4923
		self.dogDepthSpeed = 0 -- 4924
		if sheltered or outsideTerritory then -- 4924
			self.dogState = "sniff" -- 4926
			self.dogT = 45 -- 4927
			self.dogReturnFlankSide = 0 -- 4928
			if not outsideTerritory then -- 4928
				self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4930
			end -- 4930
			return -- 4932
		end -- 4932
		self.dogT = self.dogT - 1 -- 4934
		if self.dogT <= 0 then -- 4934
			self.dogState = "chase" -- 4936
			self.dogTargetX = p.x -- 4937
			self.dogTargetDepth = p.depth -- 4938
			resetNavState(self.dogNav) -- 4939
			self:flashSet("狗追来了", 1.4) -- 4940
		end -- 4940
		return -- 4942
	end -- 4942
	if self.dogState == "chase" then -- 4942
		if outsideTerritory then -- 4942
			self.dogState = "sniff" -- 4946
			self.dogT = 45 -- 4947
			self.dogVx = 0 -- 4948
			self.dogDepthSpeed = 0 -- 4949
			self.dogReturnFlankSide = 0 -- 4950
			self.dogDir = p.x >= self.dogX and 1 or -1 -- 4951
			resetNavState(self.dogNav) -- 4952
			if math.abs(p.x - self.dogX) < 520 then -- 4952
				self:flashSet("猎犬止步林界 · 嗅地后折返", 1.1) -- 4954
			end -- 4954
			return -- 4956
		end -- 4956
		local goalX = p.x -- 4958
		if tMin ~= nil and goalX < tMin then -- 4958
			goalX = tMin -- 4959
		end -- 4959
		if tMax ~= nil and goalX > tMax then -- 4959
			goalX = tMax -- 4960
		end -- 4960
		self.dogTargetX = goalX -- 4961
		self.dogTargetDepth = p.depth -- 4962
		local moved = self:moveNpcOnPlane( -- 4963
			self.dogX, -- 4963
			self.dogDepth, -- 4963
			goalX, -- 4963
			p.depth, -- 4963
			dog.speed * 1.4, -- 4963
			dt, -- 4963
			16, -- 4963
			9, -- 4963
			38, -- 4963
			self.dogNav -- 4963
		) -- 4963
		local nx = moved.x -- 4964
		if tMin ~= nil and nx < tMin then -- 4964
			nx = tMin -- 4965
		end -- 4965
		if tMax ~= nil and nx > tMax then -- 4965
			nx = tMax -- 4966
		end -- 4966
		self.dogX = nx -- 4967
		self.dogDepth = moved.depth -- 4968
		self.dogVx = moved.vx -- 4969
		self.dogDepthSpeed = moved.depthSpeed -- 4970
		if moved.movedDirX ~= 0 then -- 4970
			self.dogDir = moved.movedDirX -- 4972
		end -- 4972
		local atTerritoryEdge = tMin ~= nil and p.x < tMin and self.dogX <= tMin + 12 or tMax ~= nil and p.x > tMax and self.dogX >= tMax - 12 -- 4974
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4974
			self:caught() -- 4977
			self.dogState = "sniff" -- 4978
			self.dogT = 60 -- 4979
			self.dogVx = 0 -- 4980
			self.dogDepthSpeed = 0 -- 4981
			resetNavState(self.dogNav) -- 4982
		elseif dist > effectiveRange * 1.5 or sheltered or atTerritoryEdge or moved.blockedHold and self.dogNav.stuckTicks >= 45 then -- 4982
			self.dogState = "sniff" -- 4984
			self.dogT = atTerritoryEdge and 45 or 60 -- 4985
			self.dogVx = 0 -- 4986
			self.dogDepthSpeed = 0 -- 4987
			self.dogReturnFlankSide = 0 -- 4988
			resetNavState(self.dogNav) -- 4989
			self:flashSet(atTerritoryEdge and "猎犬止步林界 · 嗅地后折返" or (inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了")), 0.9) -- 4990
		end -- 4990
		return -- 4997
	end -- 4997
	if self.dogState == "sniff" then -- 4997
		self.dogVx = 0 -- 5000
		self.dogDepthSpeed = 0 -- 5001
		self.dogT = self.dogT - 1 -- 5002
		if self.dogT <= 0 then -- 5002
			self.dogState = "back" -- 5004
			self.dogReturnFlankSide = 0 -- 5005
			resetNavState(self.dogNav) -- 5006
		end -- 5006
		return -- 5008
	end -- 5008
	local distHome = math.sqrt((self.dogX - homeX) * (self.dogX - homeX) + (self.dogDepth - DOG_DEPTH) * (self.dogDepth - DOG_DEPTH)) -- 5011
	local backSpeed = dog.speed -- 5012
	if dog.homeX ~= nil then -- 5012
		backSpeed = distHome > 220 and dog.speed * 1.25 or (distHome > 90 and dog.speed * 1.05 or dog.speed * 0.88) -- 5014
	end -- 5014
	local waypointX = homeX -- 5016
	local waypointD = DOG_DEPTH -- 5017
	if self.dogReturnFlankSide ~= 0 and math.abs(self.dogX - homeX) > 36 then -- 5017
		waypointD = self.dogReturnFlankSide < 0 and -48 or 36 -- 5019
	end -- 5019
	local moved = self:moveNpcOnPlane( -- 5021
		self.dogX, -- 5021
		self.dogDepth, -- 5021
		waypointX, -- 5021
		waypointD, -- 5021
		backSpeed, -- 5021
		dt, -- 5021
		16, -- 5021
		9, -- 5021
		38, -- 5021
		self.dogNav -- 5021
	) -- 5021
	self.dogX = moved.x -- 5022
	self.dogDepth = moved.depth -- 5023
	self.dogVx = moved.vx -- 5024
	self.dogDepthSpeed = moved.depthSpeed -- 5025
	if moved.movedDirX ~= 0 then -- 5025
		self.dogDir = moved.movedDirX -- 5027
	end -- 5027
	local nearHome = math.abs(self.dogX - homeX) <= 8 and math.abs(self.dogDepth - DOG_DEPTH) <= 8 -- 5029
	if nearHome or not isWorld and (moved.arrived or moved.blockedHold) then -- 5029
		if nearHome or moved.arrived then -- 5029
			self.dogX = homeX -- 5032
			self.dogDepth = DOG_DEPTH -- 5033
		end -- 5033
		self.dogReturnFlankSide = 0 -- 5035
		self.dogState = "patrol" -- 5036
		resetNavState(self.dogNav) -- 5037
	elseif moved.blockedHold then -- 5037
		if self.dogReturnFlankSide == 0 then -- 5037
			self.dogReturnFlankSide = -1 -- 5040
			resetNavState(self.dogNav) -- 5041
		elseif self.dogReturnFlankSide == -1 then -- 5041
			self.dogReturnFlankSide = 1 -- 5043
			resetNavState(self.dogNav) -- 5044
		else -- 5044
			self.dogReturnFlankSide = 0 -- 5046
			self.dogState = "patrol" -- 5047
			resetNavState(self.dogNav) -- 5048
		end -- 5048
	end -- 5048
end -- 4840
function Play.prototype.stepForestRoute(self) -- 5054
	local p = self.player -- 5055
	local isWorld = self.room.key == "xiaoman_journey" -- 5056
	local ox = isWorld and XIAOMAN_WORLD.forestOffset or self.ox -- 5057
	if self.forestPath == "" then -- 5057
		if self:insideBurrow() then -- 5057
			self.forestPath = "burrow" -- 5060
			self.run.story.segments.forest_burrow = true -- 5061
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 5062
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = self.room.key}) -- 5063
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 5063
			self.forestPath = "ditch" -- 5065
			self.run.story.segments.forest_ditch = true -- 5066
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 5067
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = self.room.key}) -- 5068
		end -- 5068
	end -- 5068
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 5068
		self.waterSeen = true -- 5072
		self.run.story.segments.water_lantern = true -- 5073
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 5074
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = self.room.key}) -- 5075
	end -- 5075
end -- 5054
function Play.prototype.caught(self) -- 5079
	self.caughtT = 1 -- 5080
	self:flashSet("被抓 · 回到安全点", 1.6) -- 5081
end -- 5079
function Play.prototype.recoverFromCaught(self) -- 5085
	local p = self.player -- 5086
	self.bottleFly = nil -- 5087
	self.bottleLandT = 0 -- 5088
	self.bottleTargetX = -1 -- 5089
	self.bottleTargetY = 0 -- 5090
	self.bottleSurfaceY = -1 -- 5091
	if self.room.key == "xiaoman_journey" then -- 5091
		local caughtInForest = p.x >= XIAOMAN_WORLD.culvertX1 -- 5093
		local respawnX = caughtInForest and XIAOMAN_WORLD.cpForest or 2060 -- 5094
		self:placeActorSafely(p, respawnX, 0, 0) -- 5095
		if not caughtInForest and self.room.scavenger ~= nil then -- 5095
			self.scavX = self.room.scavenger.homeX or self.room.scavenger.x0 -- 5097
			self.scavDepth = SCAVENGER_DEPTH -- 5098
			self.scavTargetDepth = SCAVENGER_DEPTH -- 5099
			self.scavVx = 0 -- 5100
			self.scavDepthSpeed = 0 -- 5101
			self.scavState = "patrol" -- 5102
			self.scavSee = 0 -- 5103
			self.scavChase = false -- 5104
			self.scavT = 0 -- 5105
			self.scavReturnFlankSide = 0 -- 5106
			resetNavState(self.scavNav) -- 5107
		end -- 5107
		local ____caughtInForest_150 = caughtInForest -- 5109
		if ____caughtInForest_150 then -- 5109
			local ____opt_148 = self.room.story -- 5109
			____caughtInForest_150 = (____opt_148 and ____opt_148.dog) ~= nil -- 5109
		end -- 5109
		if ____caughtInForest_150 then -- 5109
			self.dogX = self.room.story.dog.homeX or self.room.story.dog.x0 -- 5110
			self.dogDepth = DOG_DEPTH -- 5111
			self.dogTargetDepth = DOG_DEPTH -- 5112
			self.dogVx = 0 -- 5113
			self.dogDepthSpeed = 0 -- 5114
			self.dogState = "patrol" -- 5115
			self.dogT = 0 -- 5116
			self.dogReturnFlankSide = 0 -- 5117
			self.inBrushCover = false -- 5118
			resetNavState(self.dogNav) -- 5119
		end -- 5119
		self.cam.x = p.x -- 5121
		self.cam.y = p.y + CAM_LOOK_UP -- 5122
		self:flashSet(caughtInForest and "回到密林入口安全点" or "回到空村入口安全点", 1.2) -- 5123
		return -- 5124
	end -- 5124
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 5127
	p.y = 0 -- 5128
	p.depth = 0 -- 5129
	p.depthSpeed = 0 -- 5130
	p.vy = 0 -- 5131
	p.vx = 0 -- 5132
	p.onGround = true -- 5133
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 5133
		self.scavX = self.room.scavenger.x0 -- 5135
		self.scavDepth = SCAVENGER_DEPTH -- 5136
		self.scavTargetDepth = SCAVENGER_DEPTH -- 5137
		self.scavVx = 0 -- 5138
		self.scavDepthSpeed = 0 -- 5139
		self.scavState = "patrol" -- 5140
		self.scavSee = 0 -- 5141
		self.scavChase = false -- 5142
		self.scavT = 0 -- 5143
		resetNavState(self.scavNav) -- 5144
	end -- 5144
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 5144
		self.dogX = self.room.story.dog.x0 -- 5147
		self.dogDepth = DOG_DEPTH -- 5148
		self.dogTargetDepth = DOG_DEPTH -- 5149
		self.dogVx = 0 -- 5150
		self.dogDepthSpeed = 0 -- 5151
		self.dogState = "patrol" -- 5152
		self.dogT = 0 -- 5153
		self.inBrushCover = false -- 5154
		resetNavState(self.dogNav) -- 5155
	end -- 5155
	self.cam.x = p.x -- 5157
	self.cam.y = p.y + CAM_LOOK_UP -- 5158
	self:flashSet("回到安全点", 1.2) -- 5159
end -- 5085
function Play.prototype.updateGate(self) -- 5163
	if self.room.key ~= "checkpoint" then -- 5163
		self.gateOpen = false -- 5165
		return -- 5166
	end -- 5166
	local function inZone(x) -- 5168
		return x >= self.ox + 792 -- 5168
	end -- 5168
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 5169
end -- 5163
function Play.prototype.addItem(self, kind) -- 5175
	local inv = self.run.inventory -- 5176
	if kind == "shield" then -- 5176
		if inv.shield >= TOOL_CAP then -- 5176
			return false -- 5179
		end -- 5179
		inv.shield = inv.shield + 1 -- 5181
		return true -- 5182
	end -- 5182
	if kind == "wedge" then -- 5182
		if inv.wedge >= CONSUMABLE_CAP then -- 5182
			return false -- 5186
		end -- 5186
		inv.wedge = inv.wedge + 1 -- 5188
		return true -- 5189
	end -- 5189
	if kind == "ammo" then -- 5189
		if inv.ammo >= CONSUMABLE_CAP then -- 5189
			return false -- 5193
		end -- 5193
		inv.ammo = inv.ammo + 1 -- 5195
		return true -- 5196
	end -- 5196
	if kind == "scrap" then -- 5196
		inv.scrap = inv.scrap + 1 -- 5200
		return true -- 5201
	end -- 5201
	if kind == "wood" then -- 5201
		inv.wood = inv.wood + 1 -- 5204
		return true -- 5205
	end -- 5205
	if kind == "bell" then -- 5205
		inv.bell = inv.bell + 1 -- 5208
		return true -- 5209
	end -- 5209
	if kind == "pass" then -- 5209
		inv.pass = inv.pass + 1 -- 5212
		return true -- 5213
	end -- 5213
	if kind == "quickbelt" then -- 5213
		inv.quickbelt = inv.quickbelt + 1 -- 5216
		return true -- 5217
	end -- 5217
	return false -- 5219
end -- 5175
function Play.prototype.findBox(self, id) -- 5222
	local i = 0 -- 5223
	do -- 5223
		i = 0 -- 5224
		while i < #self.boxes do -- 5224
			if self.boxes[i + 1].id == id then -- 5224
				return self.boxes[i + 1] -- 5226
			end -- 5226
			i = i + 1 -- 5224
		end -- 5224
	end -- 5224
	return nil -- 5229
end -- 5222
function Play.prototype.getScrapCraftRequiredTicks(self) -- 5233
	return math.max( -- 5234
		6, -- 5234
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5234
	) -- 5234
end -- 5233
function Play.prototype.canCraftWedgeFromScrap(self) -- 5238
	local inv = self.run.inventory -- 5239
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 5240
end -- 5238
function Play.prototype.getTacticalItemAction(self) -- 5246
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 5246
		return nil -- 5252
	end -- 5252
	local inv = self.run.inventory -- 5254
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 5254
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 5256
	end -- 5256
	if self.reloadOpen then -- 5256
		return nil -- 5259
	end -- 5259
	if inv.wedge > 0 then -- 5259
		if self:findWedgeTarget() ~= nil then -- 5259
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 5263
		end -- 5263
		if self:isEscortRoom() then -- 5263
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 5266
		end -- 5266
	end -- 5266
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 5269
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 5269
		return {kind = "shield", label = "架盾", count = inv.shield} -- 5274
	end -- 5274
	if inv.pass > 0 and self.run.joined == false then -- 5274
		return {kind = "pass", label = "号牌", count = inv.pass} -- 5277
	end -- 5277
	return nil -- 5279
end -- 5246
function Play.prototype.useTacticalItem(self) -- 5283
	local action = self:getTacticalItemAction() -- 5284
	if action == nil then -- 5284
		return false -- 5286
	end -- 5286
	local inv = self.run.inventory -- 5288
	if action.kind == "ammo" then -- 5288
		return self:useAmmoPack() -- 5290
	end -- 5290
	if action.kind == "wedge_reinforce" then -- 5290
		local w = self:findWedgeTarget() -- 5293
		if w == nil then -- 5293
			return false -- 5294
		end -- 5294
		local ____opt_151 = w.breakable -- 5294
		local extraHp = (____opt_151 and ____opt_151.wedgeHp or 1) + self:talentRank("salvage") -- 5295
		if w.breakable ~= nil then -- 5295
			local ____w_breakable_153, ____hp_154 = w.breakable, "hp" -- 5295
			____w_breakable_153[____hp_154] = ____w_breakable_153[____hp_154] + extraHp -- 5297
		end -- 5297
		inv.wedge = inv.wedge - 1 -- 5299
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 5300
		self:flashSet( -- 5302
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 5302
			1.2 -- 5302
		) -- 5302
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 5303
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 5304
		return true -- 5305
	end -- 5305
	if action.kind == "wedge_place" then -- 5305
		local p = self.player -- 5308
		local wx = math.max( -- 5309
			self.room.minX + 64, -- 5309
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 5309
		) -- 5309
		local hp = 1 + self:talentRank("salvage") -- 5310
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 5311
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 5312
		local ____self_boxes_155 = self.boxes -- 5312
		____self_boxes_155[#____self_boxes_155 + 1] = { -- 5313
			x0 = wx - 12, -- 5314
			x1 = wx + 12, -- 5315
			y0 = p.y, -- 5316
			y1 = p.y + 48, -- 5317
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 5318
			label = "立起的木楔掩体", -- 5319
			id = wid, -- 5320
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 5321
		} -- 5321
		inv.wedge = inv.wedge - 1 -- 5323
		self:flashSet( -- 5324
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 5324
			1.2 -- 5324
		) -- 5324
		self:log("立木楔掩体") -- 5325
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 5326
		return true -- 5327
	end -- 5327
	if action.kind == "shield" then -- 5327
		local p = self.player -- 5330
		local shHp = 1 + self:talentRank("salvage") -- 5331
		self.bracedShield = { -- 5332
			x = p.x + p.facing * 26, -- 5332
			y = p.y, -- 5332
			w = 30, -- 5332
			h = 64, -- 5332
			hp = shHp -- 5332
		} -- 5332
		local ____self_boxes_156 = self.boxes -- 5332
		____self_boxes_156[#____self_boxes_156 + 1] = { -- 5333
			x0 = self.bracedShield.x - 15, -- 5334
			x1 = self.bracedShield.x + 15, -- 5334
			y0 = p.y, -- 5335
			y1 = p.y + 64, -- 5335
			depth = {min = -46, max = 46}, -- 5335
			label = "架起的残盾", -- 5335
			id = "braced_shield", -- 5335
			soft = true -- 5336
		} -- 5336
		inv.shield = inv.shield - 1 -- 5338
		self:flashSet( -- 5339
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 5339
			1.2 -- 5339
		) -- 5339
		self:log("架残盾") -- 5340
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 5341
		return true -- 5342
	end -- 5342
	if action.kind == "pass" then -- 5342
		inv.pass = inv.pass - 1 -- 5345
		self.run.joined = true -- 5346
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 5347
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 5348
		return true -- 5349
	end -- 5349
	return false -- 5351
end -- 5283
function Play.prototype.findWedgeTarget(self) -- 5355
	local best = nil -- 5356
	local bestD = 0 -- 5357
	local i = 0 -- 5358
	do -- 5358
		i = 0 -- 5359
		while i < #self.boxes do -- 5359
			do -- 5359
				local b = self.boxes[i + 1] -- 5360
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 5360
					goto __continue859 -- 5362
				end -- 5362
				local ____temp_159 = b.id ~= nil -- 5364
				if ____temp_159 then -- 5364
					local ____opt_157 = self.run.props[b.id] -- 5364
					____temp_159 = (____opt_157 and ____opt_157.wedge) == true -- 5364
				end -- 5364
				if ____temp_159 then -- 5364
					goto __continue859 -- 5365
				end -- 5365
				if not self:nearBox(b, 26) then -- 5365
					goto __continue859 -- 5368
				end -- 5368
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 5370
				if best == nil or d < bestD then -- 5370
					best = b -- 5372
					bestD = d -- 5373
				end -- 5373
			end -- 5373
			::__continue859:: -- 5373
			i = i + 1 -- 5359
		end -- 5359
	end -- 5359
	return best -- 5376
end -- 5355
function Play.prototype.stepCraft(self, input) -- 5384
	local inv = self.run.inventory -- 5385
	local required = math.max( -- 5386
		6, -- 5386
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5386
	) -- 5386
	if self.craftT > 0 then -- 5386
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 5386
			self.craftT = 0 -- 5390
			self:flashSet("制作中断", 0.8) -- 5391
			return true -- 5392
		end -- 5392
		self.craftT = self.craftT + 1 -- 5394
		if self.craftT >= required then -- 5394
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 5394
				inv.scrap = inv.scrap - 1 -- 5397
				inv.wedge = inv.wedge + 1 -- 5398
				self:flashSet("制得木楔", 1.2) -- 5399
				self:log("制木楔") -- 5400
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 5401
			end -- 5401
			self.craftT = 0 -- 5403
		end -- 5403
		return true -- 5405
	end -- 5405
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 5405
		self.craftT = 1 -- 5408
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 5409
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 5410
		return true -- 5411
	end -- 5411
	return false -- 5413
end -- 5384
function Play.prototype.nearBox(self, b, reach) -- 5416
	local p = self.player -- 5417
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 5418
end -- 5416
function Play.prototype.nearbyCampaignMechanism(self) -- 5424
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 5424
		return nil -- 5425
	end -- 5425
	local p = self.player -- 5426
	local best = nil -- 5427
	local bestD = 1000000000 -- 5428
	local i = 0 -- 5429
	do -- 5429
		i = 0 -- 5430
		while i < #self.boxes do -- 5430
			do -- 5430
				local b = self.boxes[i + 1] -- 5431
				if b.interact == nil or b.broken == true or b.hidden == true then -- 5431
					goto __continue874 -- 5433
				end -- 5433
				if not self:nearBox(b, b.interact.reach or 27) then -- 5433
					goto __continue874 -- 5436
				end -- 5436
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 5438
				if d < bestD then -- 5438
					bestD = d -- 5440
					best = b -- 5441
				end -- 5441
			end -- 5441
			::__continue874:: -- 5441
			i = i + 1 -- 5430
		end -- 5430
	end -- 5430
	return best -- 5444
end -- 5424
function Play.prototype.stepCampaign(self, dt, input) -- 5448
	local wr = self.room -- 5449
	local p = self.player -- 5450
	if self.reloadT > 0 then -- 5450
		self.reloadT = self.reloadT - 1 -- 5452
	end -- 5452
	if self.bracedShield ~= nil then -- 5452
		self.bracedShield.x = p.x + p.facing * 26 -- 5456
		self.bracedShield.y = p.y -- 5457
		local shBox = __TS__ArrayFind( -- 5458
			self.boxes, -- 5458
			function(____, b) return b.id == "braced_shield" end -- 5458
		) -- 5458
		if shBox ~= nil then -- 5458
			shBox.x0 = self.bracedShield.x - 15 -- 5460
			shBox.x1 = self.bracedShield.x + 15 -- 5461
			shBox.y0 = self.bracedShield.y -- 5462
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 5463
		end -- 5463
	end -- 5463
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5463
		self.run.route = "drygoods" -- 5469
		local ____self_run_162 = self.run -- 5470
		local ____opt_160 = self.run.props.s2_board -- 5470
		____self_run_162.joined = (____opt_160 and ____opt_160.broken) == true -- 5470
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5471
		self:log("转布行线") -- 5472
	end -- 5472
	if wr.key == "north_road" then -- 5472
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5472
			self.northCarryDone = true -- 5477
			self.carryOn = true -- 5478
			self.run.story.carry = true -- 5479
			self:carryPose() -- 5480
			self.checkpoint = 760 -- 5481
			self:captureCheckpoint(760) -- 5482
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5483
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5484
		end -- 5484
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5484
			self.northBenchRestDone = true -- 5487
			self.carryOn = false -- 5488
			self.run.story.carry = false -- 5489
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5490
			self.checkpoint = 2480 -- 5491
			self:captureCheckpoint(2480) -- 5492
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5493
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5494
		end -- 5494
		if input.interact.pressed and self:inCraftBenchReach() then -- 5494
			self:openCraftBench() -- 5497
			return -- 5498
		end -- 5498
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5498
			self.carryOn = true -- 5501
			self.run.story.carry = true -- 5502
			self:carryPose() -- 5503
			self.checkpoint = 3140 -- 5504
			self:captureCheckpoint(3140) -- 5505
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5506
			local ____temp_165 = self.storyRoute == "soldier" -- 5507
			if ____temp_165 then -- 5507
				local ____opt_163 = self.run.story.talents -- 5507
				____temp_165 = (____opt_163 and ____opt_163.deferred) == true -- 5507
			end -- 5507
			if ____temp_165 then -- 5507
				self:triggerDeferredEscort3Draft() -- 5508
			end -- 5508
		end -- 5508
	end -- 5508
	if wr.key == "escort3" then -- 5508
		if input.interact.pressed and self:inCraftBenchReach() then -- 5508
			self:openCraftBench() -- 5514
			return -- 5515
		end -- 5515
		local ____temp_168 = self.storyRoute == "soldier" -- 5517
		if ____temp_168 then -- 5517
			local ____opt_166 = self.run.story.talents -- 5517
			____temp_168 = (____opt_166 and ____opt_166.deferred) == true -- 5517
		end -- 5517
		if ____temp_168 and p.x >= wr.minX + 940 then -- 5517
			self:triggerDeferredEscort3Draft() -- 5518
		end -- 5518
	end -- 5518
	local i = 0 -- 5522
	do -- 5522
		i = 0 -- 5523
		while i < #self.pickups do -- 5523
			do -- 5523
				local pk = self.pickups[i + 1] -- 5524
				if self.run.taken[pk.id] == true then -- 5524
					goto __continue894 -- 5526
				end -- 5526
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5528
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5529
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5529
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5531
					goto __continue894 -- 5532
				end -- 5532
				if not self:addItem(pk.kind) then -- 5532
					if not self.rejectedPickupsInReach[pk.id] then -- 5532
						self.rejectedPickupsInReach[pk.id] = true -- 5537
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5538
						self:log("满包拒绝 " .. pk.kind) -- 5539
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5540
					end -- 5540
					goto __continue894 -- 5542
				end -- 5542
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5544
				self.run.taken[pk.id] = true -- 5545
				self:flashSet("拾取 " .. pk.label, 1) -- 5546
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5547
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5548
			end -- 5548
			::__continue894:: -- 5548
			i = i + 1 -- 5523
		end -- 5523
	end -- 5523
	self.calmConsumed = false -- 5551
	local ____temp_174 = self.partner.alive and self.run.joined -- 5552
	if ____temp_174 then -- 5552
		local ____opt_169 = self.room.campaign -- 5552
		local ____temp_173 = (____opt_169 and ____opt_169.chapter) == "S" -- 5553
		if not ____temp_173 then -- 5553
			local ____opt_171 = self.room.campaign -- 5553
			____temp_173 = (____opt_171 and ____opt_171.chapter) == "C" -- 5553
		end -- 5553
		____temp_174 = ____temp_173 -- 5552
	end -- 5552
	if ____temp_174 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5552
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5555
		local hadK1 = self.escort.knock1 -- 5556
		local hadK2 = self.escort.knock2 -- 5557
		self.calmConsumed = self.escort:update( -- 5558
			input, -- 5558
			p.x, -- 5558
			p.facing, -- 5558
			self.partner.x, -- 5558
			dist -- 5558
		) -- 5558
		if not hadK1 and self.escort.knock1 then -- 5558
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5560
		end -- 5560
		if not hadK2 and self.escort.knock2 then -- 5560
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5563
		end -- 5563
		self.partner.crouch = self.escort.crouchPose -- 5565
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5566
	end -- 5566
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5568
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5568
		self:campaignInteract() -- 5570
	end -- 5570
	self:stepCampaignCart(dt, input) -- 5572
	self:stepCampaignGoal() -- 5573
	self:campaignCheckpoint() -- 5574
end -- 5448
function Play.prototype.campaignCheckpoint(self) -- 5578
	local i = 0 -- 5579
	do -- 5579
		i = 0 -- 5580
		while i < #self.room.marks do -- 5580
			do -- 5580
				local m = self.room.marks[i + 1] -- 5581
				if m.kind ~= 0 then -- 5581
					goto __continue905 -- 5583
				end -- 5583
				local dx = self.player.x - m.x -- 5585
				local dy = self.player.y - m.y -- 5586
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5586
					self.checkpoint = m.x -- 5588
					self:captureCheckpoint(m.x) -- 5589
					self:flashSet("检查点", 1) -- 5590
				end -- 5590
			end -- 5590
			::__continue905:: -- 5590
			i = i + 1 -- 5580
		end -- 5580
	end -- 5580
end -- 5578
function Play.prototype.campaignInteract(self) -- 5596
	local b = self:nearbyCampaignMechanism() -- 5597
	if b ~= nil then -- 5597
		self:useInteract(b) -- 5599
		return -- 5600
	end -- 5600
	if self:useTacticalItem() then -- 5600
		return -- 5603
	end -- 5603
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5605
end -- 5596
function Play.prototype.useInteract(self, b) -- 5608
	local kind = b.interact == nil and "" or b.interact.kind -- 5609
	local wr = self.room -- 5610
	if kind == "open_board" then -- 5610
		b.broken = true -- 5612
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5613
		for ____, cover in ipairs(self.boxes) do -- 5614
			if cover.id == "s2_board_cover" then -- 5614
				cover.broken = false -- 5616
				cover.hidden = false -- 5617
			end -- 5617
		end -- 5617
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5620
		self.run.joined = true -- 5621
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5622
		self:log("放下窗板") -- 5623
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5624
		return -- 5625
	end -- 5625
	if kind == "lower_curtain" then -- 5625
		for ____, curtain in ipairs(self.boxes) do -- 5628
			if curtain.id == "c2_curtain" then -- 5628
				curtain.broken = false -- 5630
				curtain.hidden = false -- 5631
			end -- 5631
		end -- 5631
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5634
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5635
		self:log("放下木帘") -- 5636
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5637
		return -- 5638
	end -- 5638
	if kind == "raise_latch" then -- 5638
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5641
		if isGranaryLatch and not self.cartDocked then -- 5641
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5643
			return -- 5644
		end -- 5644
		b.broken = true -- 5646
		self.objectiveDone = true -- 5647
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5647
			self.run.c1Latch = true -- 5650
			self.run.joined = true -- 5651
			for ____, door in ipairs(self.boxes) do -- 5652
				if door.id == "c1_door" then -- 5652
					door.broken = true -- 5654
				end -- 5654
			end -- 5654
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5657
		else -- 5657
			self.run.c2Latch = true -- 5659
			self.run.joined = true -- 5660
			for ____, door in ipairs(self.boxes) do -- 5661
				if door.id == "c2_gate_door" then -- 5661
					door.broken = true -- 5663
				end -- 5663
			end -- 5663
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5666
		end -- 5666
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5668
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5669
		self:log("抬闩") -- 5670
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5671
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5672
	end -- 5672
end -- 5608
function Play.prototype.stepCampaignCart(self, dt, input) -- 5677
	local wr = self.room -- 5678
	local c = wr.cart -- 5679
	if c.bodyW <= 0 then -- 5679
		return -- 5681
	end -- 5681
	local p = self.player -- 5683
	local handleX = self.cartAxle + c.handleOffset -- 5684
	if not self.gripping then -- 5684
		local ____temp_175 -- 5686
		if wr.key == "city_night" then -- 5686
			____temp_175 = self.run.c2Latch == true -- 5686
		else -- 5686
			____temp_175 = self.objectiveDone -- 5686
		end -- 5686
		local cartBlocked = ____temp_175 -- 5686
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5686
			self.gripping = true -- 5689
			self:flashSet("握住车柄 · 往右推车", 1) -- 5690
		end -- 5690
		return -- 5692
	end -- 5692
	if input.interact.pressed then -- 5692
		self.gripping = false -- 5695
		self:flashSet("松手", 0.5) -- 5696
		return -- 5697
	end -- 5697
	if not self.cartDocked then -- 5697
		if input.moveX ~= 0 and not self:stuckCart() then -- 5697
			self.cartAxle = math.max( -- 5701
				c.startX, -- 5701
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5701
			) -- 5701
		end -- 5701
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5701
			self.cartExposed = true -- 5706
			local gun = nil -- 5707
			local gi = 0 -- 5708
			do -- 5708
				gi = 0 -- 5709
				while gi < #self.enemies do -- 5709
					local e = self.enemies[gi + 1] -- 5710
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5710
						gun = e -- 5712
						break -- 5713
					end -- 5713
					gi = gi + 1 -- 5709
				end -- 5709
			end -- 5709
			if gun ~= nil then -- 5709
				self:campaignEnemyFire(gun) -- 5717
			end -- 5717
		end -- 5717
		p.x = self.cartAxle + c.handleOffset -- 5720
		p.y = c.baseY -- 5721
		p.depth = c.depth or 0 -- 5722
		p.vx = 0 -- 5723
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5723
			self.cartAxle = c.endX -- 5725
			self.cartDocked = true -- 5726
			self.gripping = false -- 5727
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5728
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5729
			self:flashSet("车轮入窝", 1.2) -- 5730
			self:log("车轮入窝") -- 5731
		end -- 5731
	end -- 5731
end -- 5677
function Play.prototype.stuckCart(self) -- 5737
	local i = 0 -- 5738
	do -- 5738
		i = 0 -- 5739
		while i < #self.boxes do -- 5739
			do -- 5739
				local b = self.boxes[i + 1] -- 5740
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5740
					goto __continue945 -- 5742
				end -- 5742
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5744
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5744
					return true -- 5746
				end -- 5746
			end -- 5746
			::__continue945:: -- 5746
			i = i + 1 -- 5739
		end -- 5739
	end -- 5739
	return false -- 5749
end -- 5737
function Play.prototype.stepCampaignGoal(self) -- 5753
	local wr = self.room -- 5754
	local c = wr.campaign -- 5755
	if c == nil then -- 5755
		return -- 5757
	end -- 5757
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5757
		self.objectiveDone = true -- 5760
	end -- 5760
	if c.goal == "reach_exit" then -- 5760
		self.objectiveDone = true -- 5763
	end -- 5763
	if not self.objectiveDone then -- 5763
		return -- 5766
	end -- 5766
	local p = self.player -- 5768
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5769
	if p.x < c.exitX then -- 5769
		return -- 5771
	end -- 5771
	if not partnerOk then -- 5771
		if self.flash == "" then -- 5771
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5775
		end -- 5775
		return -- 5777
	end -- 5777
	if self.run.story.segments[wr.key] ~= true then -- 5777
		self.run.story.segments[wr.key] = true -- 5781
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5782
	end -- 5782
	if wr.key == "escort5" or wr.key == "north_road" then -- 5782
		self.run.story.segments.escort5 = true -- 5786
		self.escortDone = true -- 5787
		self.run.story.escortDone = true -- 5788
	end -- 5788
	if c.next ~= nil and c.next ~= "" then -- 5788
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5791
		self:flashSet("过关 · " .. c.next, 1.2) -- 5792
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5792
		self:requestRoom("gate", "军粮棚出口") -- 5795
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5796
	elseif not self.run.finished then -- 5796
		self.run.finished = true -- 5798
		self:flashSet( -- 5799
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5799
			2 -- 5799
		) -- 5799
		self:log("军粮棚清完 · 回城门") -- 5800
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5801
	end -- 5801
end -- 5753
function Play.prototype.stepCampaignPartner(self, dt) -- 5806
	local a = self.partner -- 5807
	local wr = self.room -- 5808
	local cp = wr.companion -- 5809
	if not a.alive then -- 5809
		return -- 5811
	end -- 5811
	local p = self.player -- 5813
	if self.craftBench.active then -- 5813
		a.vx = 0 -- 5816
		a.depthSpeed = 0 -- 5817
		return -- 5818
	end -- 5818
	if self.escort.stopped then -- 5818
		a.vx = 0 -- 5822
		a.depthSpeed = 0 -- 5823
		a.crouch = true -- 5824
		a.h = CHILD_CROUCH_H -- 5825
		resetNavState(self.partnerNav) -- 5826
		self:fallY(a, dt) -- 5827
		return -- 5828
	end -- 5828
	local wait = false -- 5830
	local followFace = self:updatePartnerFollowFacing(dt) -- 5831
	local targetX = cp == nil and p.x - 70 or p.x - followFace * 70 -- 5832
	local targetDepth = p.depth -- 5833
	if self.run.joined == false then -- 5833
		wait = true -- 5835
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5836
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5837
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5837
		wait = true -- 5839
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5840
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5841
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5841
		wait = true -- 5843
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5844
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5845
	end -- 5845
	local bypass = cp and cp.groundBypass -- 5847
	if bypass ~= nil then -- 5847
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5847
			targetX = math.min( -- 5851
				targetX, -- 5851
				math.max(a.x, p.x - 52) -- 5851
			) -- 5851
		end -- 5851
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5853
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5856
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5857
		local lastDepth = a.depth -- 5858
		local lastX = a.x -- 5859
		a.h = CHILD_H -- 5860
		a.crouch = false -- 5861
		self:slideDepth( -- 5862
			a, -- 5862
			math.max( -- 5862
				-depthStep, -- 5862
				math.min(depthStep, walkDepth - lastDepth) -- 5862
			) -- 5862
		) -- 5862
		local dx = targetX - a.x -- 5863
		if math.abs(dx) > (wait and 18 or 74) then -- 5863
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5865
			a.facing = dx > 0 and 1 or -1 -- 5866
			self:slideX( -- 5867
				a, -- 5867
				a.facing * math.min( -- 5867
					math.abs(dx), -- 5867
					speed * dt -- 5867
				) -- 5867
			) -- 5867
		end -- 5867
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5869
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5870
		self:fallY(a, dt) -- 5871
		return -- 5872
	end -- 5872
	local world = self:npcNavWorld(false) -- 5874
	local stopTol = wait and 18 or 74 -- 5875
	local goalX = targetX -- 5876
	local goalDepth = targetDepth -- 5877
	if not wait then -- 5877
		local safe = projectSafeTarget( -- 5879
			world, -- 5879
			targetX, -- 5879
			targetDepth, -- 5879
			p.x, -- 5879
			p.depth, -- 5879
			a.y, -- 5879
			a.w, -- 5879
			CHILD_H, -- 5879
			ACTOR_DEPTH_HALF -- 5879
		) -- 5879
		goalX = safe.x -- 5880
		goalDepth = safe.depth -- 5881
	end -- 5881
	local dx = goalX - a.x -- 5883
	local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5884
	local res = stepNpcNav25D(world, { -- 5885
		x = a.x, -- 5886
		y = a.y, -- 5887
		depth = a.depth, -- 5888
		w = a.w, -- 5889
		h = CHILD_H, -- 5890
		halfD = ACTOR_DEPTH_HALF, -- 5891
		targetX = goalX, -- 5892
		targetDepth = goalDepth, -- 5893
		moveSpeed = speed, -- 5894
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 5895
		dt = dt, -- 5896
		arriveX = stopTol, -- 5897
		arriveDepth = 2, -- 5898
		jumpableMaxH = 44, -- 5899
		allowJumpBlocked = true, -- 5900
		probeDist = 28, -- 5901
		stuckThreshold = 18 -- 5902
	}, self.partnerNav) -- 5902
	a.x = res.x -- 5904
	a.depth = res.depth -- 5905
	a.vx = res.vx -- 5906
	a.depthSpeed = res.depthSpeed -- 5907
	if res.movedDirX ~= 0 then -- 5907
		a.facing = res.movedDirX -- 5909
	end -- 5909
	if res.canJumpBlocker and a.onGround then -- 5909
		a.vy = CHILD_JUMP -- 5912
		a.onGround = false -- 5913
	end -- 5913
	self.partnerStuck = self.partnerNav.stuckTicks * dt -- 5915
	self.partnerLaneHold = 0 -- 5916
	a.h = CHILD_H -- 5917
	a.crouch = false -- 5918
	self:fallY(a, dt) -- 5919
end -- 5806
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5923
	local p = self.player -- 5924
	local i = 0 -- 5925
	do -- 5925
		i = 0 -- 5926
		while i < #self.enemies and not self.escortFailed do -- 5926
			do -- 5926
				local e = self.enemies[i + 1] -- 5927
				if e.kind == "target" then -- 5927
					if not e.alive then -- 5927
						if e.hitT > 0 then -- 5927
							e.hitT = e.hitT - dt -- 5932
						end -- 5932
						if e.hitT <= 0 then -- 5932
							e.alive = true -- 5935
							e.hitT = 0 -- 5936
						end -- 5936
					end -- 5936
					goto __continue976 -- 5939
				end -- 5939
				if not e.alive then -- 5939
					e.vx = 0 -- 5942
					e.depthSpeed = 0 -- 5943
					e.knockVx = 0 -- 5944
					goto __continue976 -- 5945
				end -- 5945
				if e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 5945
					local kw = self:npcNavWorld(true) -- 5949
					local resK = moveNpcX( -- 5950
						kw, -- 5950
						e.x, -- 5950
						e.y, -- 5950
						e.depth or 0, -- 5950
						e.w, -- 5950
						e.h, -- 5950
						ACTOR_DEPTH_HALF, -- 5950
						e.knockVx * dt -- 5950
					) -- 5950
					e.x = resK.x -- 5951
					e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 5952
					if math.abs(e.knockVx) <= 4 then -- 5952
						e.knockVx = 0 -- 5954
					end -- 5954
				end -- 5954
				if e.kind == "breaker" then -- 5954
					self:stepBreaker(e, dt) -- 5958
					goto __continue976 -- 5959
				end -- 5959
				if e.kind == "shield" then -- 5959
					self:stepShield(e, dt, input) -- 5962
					goto __continue976 -- 5963
				end -- 5963
				e.vx = 0 -- 5965
				e.depthSpeed = 0 -- 5966
				local dx = e.x - p.x -- 5968
				if not e.awake then -- 5968
					if math.abs(dx) > 520 then -- 5968
						goto __continue976 -- 5971
					end -- 5971
					e.awake = true -- 5973
					e.fireCd = 48 -- 5974
					goto __continue976 -- 5975
				end -- 5975
				if math.abs(dx) > 10 then -- 5975
					e.facing = p.x >= e.x and 1 or -1 -- 5978
				end -- 5978
				if math.abs(dx) > ENEMY_RANGE then -- 5978
					goto __continue976 -- 5981
				end -- 5981
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5981
					goto __continue976 -- 5986
				end -- 5986
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5986
					goto __continue976 -- 5989
				end -- 5989
				if self:blockedShot(e, p) then -- 5989
					if e.warnT > 0 then -- 5989
						e.warnT = 0 -- 5995
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5996
					end -- 5996
					goto __continue976 -- 5998
				end -- 5998
				if e.warnT > 0 then -- 5998
					e.warnT = e.warnT - 1 -- 6001
					if e.warnT <= 0 then -- 6001
						self:campaignEnemyFire(e) -- 6003
					end -- 6003
				elseif e.fireCd > 0 then -- 6003
					e.fireCd = e.fireCd - 1 -- 6006
					if e.fireCd <= 0 then -- 6006
						e.warnT = WARN_TICKS -- 6008
					end -- 6008
				else -- 6008
					e.fireCd = 40 -- 6011
				end -- 6011
			end -- 6011
			::__continue976:: -- 6011
			i = i + 1 -- 5926
		end -- 5926
	end -- 5926
	if not self.escortFailed then -- 5926
		self:applyMeleeEnemySeparation(dt) -- 6015
	end -- 6015
end -- 5923
function Play.prototype.blockedShot(self, e, p) -- 6020
	local eDepth = e.depth or 0 -- 6021
	local ex = e.x -- 6022
	local ey = e.y + e.h * 0.62 -- 6024
	local px = p.x -- 6025
	local py = p.y + p.h * 0.55 -- 6026
	local dx = px - ex -- 6027
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 6028
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 6029
	if len < 0.01 then -- 6029
		return false -- 6031
	end -- 6031
	local ray = { -- 6035
		x = ex, -- 6036
		y = ey, -- 6036
		dx = dx / len, -- 6037
		dy = (py - ey) / len, -- 6037
		depth = eDepth, -- 6038
		dDepth = (p.depth - eDepth) / len -- 6038
	} -- 6038
	local best = -1 -- 6040
	local j = 0 -- 6041
	do -- 6041
		j = 0 -- 6042
		while j < #self.boxes do -- 6042
			do -- 6042
				local b = self.boxes[j + 1] -- 6043
				if b.broken == true or b.passable == true or b.hidden == true then -- 6043
					goto __continue1003 -- 6045
				end -- 6045
				if b.id == "braced_shield" then -- 6045
					goto __continue1003 -- 6050
				end -- 6050
				local t = hitBox(ray, b) -- 6052
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 6052
					best = t -- 6056
				end -- 6056
			end -- 6056
			::__continue1003:: -- 6056
			j = j + 1 -- 6042
		end -- 6042
	end -- 6042
	return best >= 0 -- 6059
end -- 6020
function Play.prototype.campaignEnemyFire(self, e) -- 6062
	local p = self.player -- 6063
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 6064
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 6064
		local ____self_bracedShield_180, ____hp_181 = self.bracedShield, "hp" -- 6064
		____self_bracedShield_180[____hp_181] = ____self_bracedShield_180[____hp_181] - 1 -- 6066
		if self.bracedShield.hp <= 0 then -- 6066
			self.boxes = __TS__ArrayFilter( -- 6068
				self.boxes, -- 6068
				function(____, b) return b.id ~= "braced_shield" end -- 6068
			) -- 6068
			self.bracedShield = nil -- 6069
			self:flashSet("残盾碎 · 挡下一发", 1) -- 6070
		else -- 6070
			self:flashSet( -- 6072
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 6072
				1 -- 6072
			) -- 6072
		end -- 6072
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 6074
		return -- 6075
	end -- 6075
	if self:blockedShot(e, p) then -- 6075
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6078
		return -- 6079
	end -- 6079
	local cover = self:blockedByCover(e, p) -- 6081
	if cover ~= nil and self.coverHug then -- 6081
		self.coveredFlash = 0.5 -- 6083
		self:flashSet("掩体挡下", 0.6) -- 6084
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6085
		return -- 6090
	end -- 6090
	if self.invulnT > 0 then -- 6090
		return -- 6093
	end -- 6093
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6095
	self.craftT = 0 -- 6096
	self.hp = self.hp - 1 -- 6097
	self:emit("actorHit", { -- 6098
		target = "player", -- 6098
		amount = 1, -- 6098
		hp = self.hp, -- 6098
		maxHp = self.maxHp, -- 6098
		enemyX = e.x -- 6098
	}) -- 6098
	self:flashSet( -- 6099
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6099
		0.8 -- 6099
	) -- 6099
	if self.hp <= 0 then -- 6099
		self:campaignFailed() -- 6101
	end -- 6101
end -- 6062
function Play.prototype.stepShield(self, e, dt, input) -- 6106
	local p = self.player -- 6107
	local dx = p.x - e.x -- 6108
	local adx = math.abs(dx) -- 6109
	local world = self:npcNavWorld(true) -- 6110
	if e.nav == nil then -- 6110
		e.nav = createNavState() -- 6112
	end -- 6112
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 6116
	if e.awake ~= true then -- 6116
		if adx < 540 and not hasFullWidthBarrierBetween( -- 6116
			world, -- 6120
			e.x, -- 6120
			p.x, -- 6120
			e.y, -- 6120
			e.h, -- 6120
			ACTOR_DEPTH_HALF -- 6120
		) then -- 6120
			e.awake = true -- 6121
		else -- 6121
			e.vx = 0 -- 6123
			e.depthSpeed = 0 -- 6124
			if adx > 10 then -- 6124
				e.facing = dx > 0 and 1 or -1 -- 6126
			end -- 6126
			return -- 6128
		end -- 6128
	end -- 6128
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6128
		e.vx = 0 -- 6134
		e.depthSpeed = 0 -- 6135
		return -- 6136
	end -- 6136
	local phase = e.attackPhase or "none" -- 6139
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 6140
	local sameHeight = math.abs(p.y - e.y) <= 44 -- 6141
	if phase == "windup" then -- 6141
		e.vx = 0 -- 6145
		e.depthSpeed = 0 -- 6146
		if adx > 8 then -- 6146
			e.facing = dx > 0 and 1 or -1 -- 6148
		end -- 6148
		e.warnT = math.max(0, e.warnT - 1) -- 6150
		if e.warnT <= 0 then -- 6150
			local inHit = math.abs(p.x - e.x) <= 56 and math.abs((e.depth or 0) - p.depth) <= 24 and math.abs(p.y - e.y) <= 44 -- 6152
			if inHit then -- 6152
				local fromFront = (e.x - p.x) * p.facing > 0 -- 6157
				local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 6158
				if not rollDodges and self.invulnT <= 0 then -- 6158
					self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6160
					self.craftT = 0 -- 6161
					self.hp = self.hp - 1 -- 6162
					self:emit("actorHit", { -- 6163
						target = "player", -- 6163
						amount = 1, -- 6163
						hp = self.hp, -- 6163
						maxHp = self.maxHp, -- 6163
						enemyX = e.x -- 6163
					}) -- 6163
					self:flashSet( -- 6164
						(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6164
						0.8 -- 6164
					) -- 6164
					if self.hp <= 0 then -- 6164
						self:campaignFailed() -- 6166
						return -- 6167
					end -- 6167
				end -- 6167
			end -- 6167
			e.attackPhase = "recover" -- 6171
			e.swingT = 54 -- 6172
		end -- 6172
		return -- 6174
	end -- 6174
	if phase == "recover" then -- 6174
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6178
		if e.swingT <= 0 then -- 6178
			e.attackPhase = "none" -- 6180
		end -- 6180
		if (e.swingT or 0) > 40 then -- 6180
			e.vx = 0 -- 6184
			e.depthSpeed = 0 -- 6185
			return -- 6186
		end -- 6186
	elseif (e.swingT or 0) > 0 then -- 6186
		e.swingT = (e.swingT or 0) - 1 -- 6189
	end -- 6189
	if adx <= 46 and sameLane and sameHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6189
		e.attackPhase = "windup" -- 6194
		e.warnT = 16 -- 6195
		e.swingT = 0 -- 6196
		e.vx = 0 -- 6197
		e.depthSpeed = 0 -- 6198
		if adx > 4 then -- 6198
			e.facing = dx > 0 and 1 or -1 -- 6200
		end -- 6200
		resetNavState(e.nav) -- 6202
		return -- 6203
	end -- 6203
	local standSide = dx >= 0 and -1 or 1 -- 6207
	local goalX = p.x + standSide * 38 -- 6208
	local goalDepth = guardLane and (e.depth or 0) or p.depth -- 6209
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6210
	local res = stepNpcNav25D(world, { -- 6211
		x = e.x, -- 6212
		y = e.y, -- 6213
		depth = e.depth or 0, -- 6214
		w = e.w, -- 6215
		h = e.h, -- 6216
		halfD = ACTOR_DEPTH_HALF, -- 6217
		targetX = goalX, -- 6218
		targetDepth = goalDepth, -- 6219
		moveSpeed = 60 * moveMul, -- 6220
		depthSpeed = 48 * moveMul, -- 6221
		dt = dt, -- 6222
		arriveX = 6, -- 6223
		arriveDepth = 10, -- 6224
		lockDepth = guardLane, -- 6225
		jumpableMaxH = 0, -- 6226
		probeDist = 26, -- 6227
		stuckThreshold = 18, -- 6228
		normalizeDiagonal = true -- 6229
	}, e.nav) -- 6229
	e.x = res.x -- 6232
	e.depth = res.depth -- 6233
	e.vx = res.vx -- 6234
	e.depthSpeed = res.depthSpeed -- 6235
	if res.movedDirX ~= 0 then -- 6235
		e.facing = res.movedDirX -- 6237
	elseif adx > 10 then -- 6237
		e.facing = dx > 0 and 1 or -1 -- 6239
	end -- 6239
end -- 6106
function Play.prototype.stepBreaker(self, e, dt) -- 6244
	local p = self.player -- 6245
	local world = self:npcNavWorld(true) -- 6246
	if e.nav == nil then -- 6246
		e.nav = createNavState() -- 6248
	end -- 6248
	if e.awake ~= true then -- 6248
		if math.abs(p.x - e.x) < 560 and not hasFullWidthBarrierBetween( -- 6248
			world, -- 6251
			e.x, -- 6251
			p.x, -- 6251
			e.y, -- 6251
			e.h, -- 6251
			ACTOR_DEPTH_HALF -- 6251
		) then -- 6251
			e.awake = true -- 6252
		else -- 6252
			e.vx = 0 -- 6254
			e.depthSpeed = 0 -- 6255
			if math.abs(p.x - e.x) > 10 then -- 6255
				e.facing = p.x >= e.x and 1 or -1 -- 6257
			end -- 6257
			return -- 6259
		end -- 6259
	end -- 6259
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6259
		e.vx = 0 -- 6264
		e.depthSpeed = 0 -- 6265
		return -- 6266
	end -- 6266
	local target = nil -- 6270
	local bestD = 1000000000 -- 6271
	local i = 0 -- 6272
	do -- 6272
		i = 0 -- 6273
		while i < #self.boxes do -- 6273
			do -- 6273
				local b = self.boxes[i + 1] -- 6274
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 6274
					goto __continue1045 -- 6276
				end -- 6276
				local cx = (b.x0 + b.x1) * 0.5 -- 6278
				local d = math.abs(cx - e.x) -- 6279
				if d > 680 or math.abs(cx - p.x) > 720 then -- 6279
					goto __continue1045 -- 6281
				end -- 6281
				if hasFullWidthBarrierBetween( -- 6281
					world, -- 6283
					e.x, -- 6283
					cx, -- 6283
					e.y, -- 6283
					e.h, -- 6283
					ACTOR_DEPTH_HALF, -- 6283
					0, -- 6283
					b -- 6283
				) then -- 6283
					goto __continue1045 -- 6284
				end -- 6284
				if d < bestD then -- 6284
					bestD = d -- 6287
					target = b -- 6288
				end -- 6288
			end -- 6288
			::__continue1045:: -- 6288
			i = i + 1 -- 6273
		end -- 6273
	end -- 6273
	local phase = e.attackPhase or "none" -- 6292
	if phase == "windup" then -- 6292
		e.vx = 0 -- 6295
		e.depthSpeed = 0 -- 6296
		e.warnT = math.max(0, e.warnT - 1) -- 6297
		if e.warnT <= 0 then -- 6297
			local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6299
			local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6300
			local targetReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 42 or 60 -- 6303
			if target ~= nil and math.abs(targetCx - e.x) <= targetReachX and math.abs((e.depth or 0) - targetDepth) <= 26 then -- 6303
				self:damageProp(target, 2) -- 6305
			elseif math.abs(p.x - e.x) <= 60 and math.abs((e.depth or 0) - p.depth) <= 26 and math.abs(p.y - e.y) <= 44 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 6305
				self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6311
				self.craftT = 0 -- 6312
				self.hp = self.hp - 1 -- 6313
				self:emit("actorHit", { -- 6314
					target = "player", -- 6314
					amount = 1, -- 6314
					hp = self.hp, -- 6314
					maxHp = self.maxHp, -- 6314
					enemyX = e.x -- 6314
				}) -- 6314
				self:flashSet("破障手近身", 0.8) -- 6315
				if self.hp <= 0 then -- 6315
					self:campaignFailed() -- 6317
					return -- 6318
				end -- 6318
			end -- 6318
			e.attackPhase = "recover" -- 6321
			e.swingT = 46 -- 6322
		end -- 6322
		return -- 6324
	end -- 6324
	if phase == "recover" then -- 6324
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6328
		if e.swingT <= 0 then -- 6328
			e.attackPhase = "none" -- 6330
		end -- 6330
		if (e.swingT or 0) > 24 then -- 6330
			e.vx = 0 -- 6334
			e.depthSpeed = 0 -- 6335
			return -- 6336
		end -- 6336
	elseif (e.swingT or 0) > 0 then -- 6336
		e.swingT = (e.swingT or 0) - 1 -- 6339
	end -- 6339
	local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6342
	local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6343
	local side = e.x >= targetCx and 1 or -1 -- 6346
	local goalX = target ~= nil and (side > 0 and target.x1 + e.w * 0.5 + 4 or target.x0 - e.w * 0.5 - 4) or p.x + side * 38 -- 6347
	local attackReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 36 or 50 -- 6350
	local inAttackX = math.abs(targetCx - e.x) <= attackReachX -- 6351
	local inAttackDepth = math.abs((e.depth or 0) - targetDepth) <= (target ~= nil and 22 or 24) -- 6352
	local inAttackHeight = target ~= nil or math.abs(p.y - e.y) <= 44 -- 6353
	if inAttackX and inAttackDepth and inAttackHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6353
		e.attackPhase = "windup" -- 6356
		e.warnT = 18 -- 6357
		e.swingT = 0 -- 6358
		e.vx = 0 -- 6359
		e.depthSpeed = 0 -- 6360
		if math.abs(targetCx - e.x) > 4 then -- 6360
			e.facing = targetCx >= e.x and 1 or -1 -- 6362
		end -- 6362
		resetNavState(e.nav) -- 6364
		return -- 6365
	end -- 6365
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6368
	local res = stepNpcNav25D(world, { -- 6369
		x = e.x, -- 6370
		y = e.y, -- 6371
		depth = e.depth or 0, -- 6372
		w = e.w, -- 6373
		h = e.h, -- 6374
		halfD = ACTOR_DEPTH_HALF, -- 6375
		targetX = goalX, -- 6376
		targetDepth = targetDepth, -- 6377
		moveSpeed = 48 * moveMul, -- 6378
		depthSpeed = 44 * moveMul, -- 6379
		dt = dt, -- 6380
		arriveX = 8, -- 6381
		arriveDepth = 12, -- 6382
		jumpableMaxH = 0, -- 6383
		probeDist = 26, -- 6384
		stuckThreshold = 18, -- 6385
		ignoreBox = target, -- 6386
		normalizeDiagonal = true -- 6387
	}, e.nav) -- 6387
	e.x = res.x -- 6390
	e.depth = res.depth -- 6391
	e.vx = res.vx -- 6392
	e.depthSpeed = res.depthSpeed -- 6393
	if res.movedDirX ~= 0 then -- 6393
		e.facing = res.movedDirX -- 6395
	elseif math.abs(targetCx - e.x) > 10 then -- 6395
		e.facing = targetCx >= e.x and 1 or -1 -- 6397
	end -- 6397
	if res.blockedX and res.blockerX ~= nil and res.blockerX.breakable ~= nil and res.blockerX.broken ~= true and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6397
		e.attackPhase = "windup" -- 6403
		e.warnT = 18 -- 6404
		e.vx = 0 -- 6405
		e.depthSpeed = 0 -- 6406
		local bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5 -- 6407
		e.facing = bcx >= e.x and 1 or -1 -- 6408
	end -- 6408
end -- 6244
function Play.prototype.applyMeleeEnemySeparation(self, dt) -- 6413
	if dt <= 0 or #self.enemies < 2 then -- 6413
		return -- 6415
	end -- 6415
	local world = self:npcNavWorld(true) -- 6417
	local step = 24 * dt -- 6418
	local i = 0 -- 6419
	local j = 0 -- 6420
	do -- 6420
		i = 0 -- 6421
		while i < #self.enemies do -- 6421
			do -- 6421
				local a = self.enemies[i + 1] -- 6422
				if not a.alive or a.awake ~= true or a.kind ~= "shield" and a.kind ~= "breaker" then -- 6422
					goto __continue1067 -- 6424
				end -- 6424
				if (a.attackPhase or "none") == "windup" then -- 6424
					goto __continue1067 -- 6427
				end -- 6427
				do -- 6427
					j = i + 1 -- 6429
					while j < #self.enemies do -- 6429
						do -- 6429
							local b = self.enemies[j + 1] -- 6430
							if not b.alive or b.awake ~= true or b.kind ~= "shield" and b.kind ~= "breaker" then -- 6430
								goto __continue1071 -- 6432
							end -- 6432
							local dx = b.x - a.x -- 6434
							local dd = (b.depth or 0) - (a.depth or 0) -- 6435
							if math.abs(dx) >= 28 or math.abs(dd) >= 14 then -- 6435
								goto __continue1071 -- 6437
							end -- 6437
							local pushDir = dx >= 0 and 1 or -1 -- 6439
							local aGuard = self.room.key == "c2-granary" and a.kind == "shield" and (a.depth or 0) >= 20 -- 6440
							local bGuard = self.room.key == "c2-granary" and b.kind == "shield" and (b.depth or 0) >= 20 -- 6441
							if not aGuard then -- 6441
								local ra = moveNpcX( -- 6443
									world, -- 6443
									a.x, -- 6443
									a.y, -- 6443
									a.depth or 0, -- 6443
									a.w, -- 6443
									a.h, -- 6443
									ACTOR_DEPTH_HALF, -- 6443
									-pushDir * step -- 6443
								) -- 6443
								a.x = ra.x -- 6444
							end -- 6444
							if not bGuard and (b.attackPhase or "none") ~= "windup" then -- 6444
								local rb = moveNpcX( -- 6447
									world, -- 6447
									b.x, -- 6447
									b.y, -- 6447
									b.depth or 0, -- 6447
									b.w, -- 6447
									b.h, -- 6447
									ACTOR_DEPTH_HALF, -- 6447
									pushDir * step -- 6447
								) -- 6447
								b.x = rb.x -- 6448
							end -- 6448
						end -- 6448
						::__continue1071:: -- 6448
						j = j + 1 -- 6429
					end -- 6429
				end -- 6429
			end -- 6429
			::__continue1067:: -- 6429
			i = i + 1 -- 6421
		end -- 6421
	end -- 6421
end -- 6413
function Play.prototype.applyEnemyKnockback(self, e, deltaX, immediateOnly) -- 6455
	if immediateOnly == nil then -- 6455
		immediateOnly = false -- 6455
	end -- 6455
	if math.abs(deltaX) <= 0.1 then -- 6455
		return -- 6457
	end -- 6457
	local world = self:npcNavWorld(true) -- 6459
	if immediateOnly or not e.alive then -- 6459
		local res = moveNpcX( -- 6461
			world, -- 6461
			e.x, -- 6461
			e.y, -- 6461
			e.depth or 0, -- 6461
			e.w, -- 6461
			e.h, -- 6461
			ACTOR_DEPTH_HALF, -- 6461
			deltaX -- 6461
		) -- 6461
		e.x = res.x -- 6462
		return -- 6463
	end -- 6463
	local sign = deltaX >= 0 and 1 or -1 -- 6465
	local instant = sign * math.min( -- 6466
		12, -- 6466
		math.abs(deltaX) -- 6466
	) -- 6466
	local res = moveNpcX( -- 6467
		world, -- 6467
		e.x, -- 6467
		e.y, -- 6467
		e.depth or 0, -- 6467
		e.w, -- 6467
		e.h, -- 6467
		ACTOR_DEPTH_HALF, -- 6467
		instant -- 6467
	) -- 6467
	e.x = res.x -- 6468
	local remain = deltaX - instant -- 6469
	if not res.blocked and math.abs(remain) > 1 then -- 6469
		e.knockVx = (e.knockVx or 0) + remain * 11 -- 6471
	end -- 6471
	if e.attackPhase == "windup" then -- 6471
		e.attackPhase = "none" -- 6475
		e.warnT = 0 -- 6476
	end -- 6476
	resetNavState(e.nav) -- 6478
end -- 6455
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 6482
	local world = self:npcNavWorld(true) -- 6483
	local res = moveNpcX( -- 6484
		world, -- 6484
		e.x, -- 6484
		e.y, -- 6484
		e.depth or 0, -- 6484
		e.w, -- 6484
		e.h, -- 6484
		ACTOR_DEPTH_HALF, -- 6484
		nextX - e.x -- 6484
	) -- 6484
	return res.blocked -- 6485
end -- 6482
function Play.prototype.campaignFailed(self) -- 6488
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 6488
		local p = self.player -- 6491
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 6492
		self.hp = self.maxHp -- 6495
		self.invulnT = INVULN_RESPAWN_TICKS -- 6496
		self.reloadT = 0 -- 6497
		self:closeReloadPuzzle() -- 6498
		self.gripping = false -- 6499
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 6500
		self:placeActorSafely(p, respawnX, 0, 0) -- 6501
		if not self.carryOn and self.partner.alive then -- 6501
			self:placeActorSafely( -- 6503
				self.partner, -- 6503
				math.max(self.room.minX + 30, respawnX - 46), -- 6503
				0, -- 6503
				0 -- 6503
			) -- 6503
		elseif self.carryOn then -- 6503
			self:carryPose() -- 6505
		end -- 6505
		self.cam.x = p.x -- 6507
		local ei = 0 -- 6508
		do -- 6508
			ei = 0 -- 6509
			while ei < #self.enemies do -- 6509
				do -- 6509
					local e = self.enemies[ei + 1] -- 6510
					if not e.alive or e.x < respawnX - 120 then -- 6510
						goto __continue1087 -- 6512
					end -- 6512
					e.x = e.homeX == nil and e.x or e.homeX -- 6514
					if e.homeDepth ~= nil then -- 6514
						e.depth = e.homeDepth -- 6516
					end -- 6516
					e.vx = 0 -- 6518
					e.depthSpeed = 0 -- 6519
					e.knockVx = 0 -- 6520
					e.attackPhase = "none" -- 6521
					e.warnT = 0 -- 6522
					e.fireCd = 45 -- 6523
					e.swingT = 0 -- 6524
					e.awake = false -- 6525
					resetNavState(e.nav) -- 6526
				end -- 6526
				::__continue1087:: -- 6526
				ei = ei + 1 -- 6509
			end -- 6509
		end -- 6509
		resetNavState(self.partnerNav) -- 6528
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6529
		return -- 6530
	end -- 6530
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 6530
		if self.escortFailed then -- 6530
			return -- 6536
		end -- 6536
		if self.useEscortDeathSummary then -- 6536
			local story = self.run.story -- 6538
			local st = story.talents -- 6539
			local ranksCopy = { -- 6540
				vitality = st and st.ranks.vitality or 0, -- 6541
				guard = st and st.ranks.guard or 0, -- 6542
				stride = st and st.ranks.stride or 0, -- 6543
				focus = st and st.ranks.focus or 0, -- 6544
				push_force = st and st.ranks.push_force or 0, -- 6545
				echo_wide = st and st.ranks.echo_wide or 0, -- 6546
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6547
				salvage = st and st.ranks.salvage or 0 -- 6548
			} -- 6548
			local cleared = 0 -- 6550
			local segKeys = { -- 6551
				"escort1", -- 6551
				"escort2", -- 6551
				"escort3", -- 6551
				"escort4", -- 6551
				"escort5" -- 6551
			} -- 6551
			local si = 0 -- 6552
			do -- 6552
				si = 0 -- 6553
				while si < #segKeys do -- 6553
					if story.segments[segKeys[si + 1]] == true then -- 6553
						cleared = cleared + 1 -- 6555
					end -- 6555
					si = si + 1 -- 6553
				end -- 6553
			end -- 6553
			self.escortFailed = true -- 6558
			self.escortFailedTicks = 0 -- 6559
			self.talentModalActive = false -- 6560
			self.craftBench.active = false -- 6561
			self.reloadT = 0 -- 6562
			self:closeReloadPuzzle() -- 6563
			self.gripping = false -- 6564
			self.escortSummary = { -- 6565
				roomKey = self.room.key, -- 6566
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6567
				seed = st ~= nil and st.randomState or self.run.seed, -- 6568
				equippedWeapon = self.equippedWeapon, -- 6569
				segmentsCleared = cleared, -- 6570
				ranks = ranksCopy -- 6571
			} -- 6571
			self:resetEscortAttempt() -- 6573
			self:flashSet("折返山道 · 重整再赴", 2) -- 6574
			self:log("男主线折返 · 展示小结") -- 6575
			self:emit("campaignFailed", { -- 6576
				room = self.room.key, -- 6577
				hp = 0, -- 6577
				maxHp = self.maxHp, -- 6577
				reset = true, -- 6578
				to = "escort1", -- 6578
				route = self.storyRoute, -- 6578
				summary = true -- 6578
			}) -- 6578
			return -- 6580
		end -- 6580
		self:restartEscortRun() -- 6582
		return -- 6583
	end -- 6583
	local p = self.player -- 6585
	self.hp = self.maxHp -- 6586
	self.invulnT = INVULN_RESPAWN_TICKS -- 6587
	self.reloadT = 0 -- 6588
	self:closeReloadPuzzle() -- 6589
	self.gripping = false -- 6590
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 6591
	self:log("被击倒") -- 6592
	p.x = self.room.minX + 90 -- 6593
	p.y = 0 -- 6594
	p.depth = 0 -- 6595
	p.vx = 0 -- 6596
	p.vy = 0 -- 6597
	p.onGround = true -- 6598
	p.rollT = 0 -- 6599
	self.partner.x = p.x - 50 -- 6600
	self.partner.y = 0 -- 6601
	self.partner.depth = 0 -- 6602
	self.cam.x = p.x -- 6603
	local i = 0 -- 6604
	do -- 6604
		i = 0 -- 6605
		while i < #self.enemies do -- 6605
			do -- 6605
				local e = self.enemies[i + 1] -- 6606
				if not e.alive then -- 6606
					goto __continue1097 -- 6608
				end -- 6608
				e.x = e.homeX == nil and e.x or e.homeX -- 6610
				if e.homeDepth ~= nil then -- 6610
					e.depth = e.homeDepth -- 6612
				end -- 6612
				e.vx = 0 -- 6614
				e.depthSpeed = 0 -- 6615
				e.knockVx = 0 -- 6616
				e.attackPhase = "none" -- 6617
				e.warnT = 0 -- 6618
				e.fireCd = 40 -- 6619
				e.swingT = 0 -- 6620
				e.awake = false -- 6621
				resetNavState(e.nav) -- 6622
			end -- 6622
			::__continue1097:: -- 6622
			i = i + 1 -- 6605
		end -- 6605
	end -- 6605
	resetNavState(self.partnerNav) -- 6624
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6625
end -- 6488
function Play.prototype.isEscortRoom(self) -- 6629
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 6630
end -- 6629
function Play.prototype.confirmEscortRestart(self) -- 6634
	if not self.escortFailed then -- 6634
		return false -- 6636
	end -- 6636
	self:requestRoom("escort1", "男主线失败重开") -- 6638
	return true -- 6639
end -- 6634
function Play.prototype.restartEscortRun(self) -- 6643
	self:resetEscortAttempt() -- 6644
	self:requestRoom("escort1", "男主线失败重开") -- 6645
end -- 6643
function Play.prototype.resetEscortAttempt(self) -- 6653
	local story = self.run.story -- 6654
	local inv = self.run.inventory -- 6655
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 6656
	local nextAttempt = prevAttempt + 1 -- 6657
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 6658
	if vitBonus > 0 then -- 6658
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 6660
		story.maxHp = self.maxHp -- 6661
	end -- 6661
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 6663
	self.hp = self.maxHp -- 6664
	story.hp = self.maxHp -- 6665
	story.cp = nil -- 6666
	self.checkpointSnap = nil -- 6667
	story.carry = false -- 6668
	self.carryOn = false -- 6669
	story.craftedWeapon = "" -- 6670
	self.equippedWeapon = "standard_gun" -- 6671
	story.equippedWeapon = "standard_gun" -- 6672
	story.escortDone = false -- 6673
	self.escortDone = false -- 6674
	story.segments = {} -- 6675
	inv.wood = 0 -- 6676
	inv.bell = 0 -- 6677
	inv.scrap = 0 -- 6678
	inv.wedge = 0 -- 6679
	inv.ammo = 0 -- 6680
	inv.quickbelt = 0 -- 6681
	inv.shield = 0 -- 6682
	inv.pass = 0 -- 6683
	local taken = self.run.taken -- 6684
	local keys = __TS__ObjectKeys(taken) -- 6685
	local i = 0 -- 6686
	do -- 6686
		i = 0 -- 6687
		while i < #keys do -- 6687
			local k = keys[i + 1] -- 6688
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 6688
				__TS__Delete(taken, k) -- 6690
			end -- 6690
			i = i + 1 -- 6687
		end -- 6687
	end -- 6687
	local propKeys = __TS__ObjectKeys(self.run.props) -- 6693
	do -- 6693
		i = 0 -- 6694
		while i < #propKeys do -- 6694
			local pk = propKeys[i + 1] -- 6695
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 6695
				__TS__Delete(self.run.props, pk) -- 6698
			end -- 6698
			i = i + 1 -- 6694
		end -- 6694
	end -- 6694
	self.bracedShield = nil -- 6701
	self.talentModalActive = false -- 6702
	self.run.joined = true -- 6703
	self.reloadT = 0 -- 6704
	self:closeReloadPuzzle() -- 6705
	self.gripping = false -- 6706
	self.sessionDirty = true -- 6707
	self:flashSet( -- 6708
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 6708
		2 -- 6708
	) -- 6708
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 6709
	if not self.useEscortDeathSummary then -- 6709
		self:emit("campaignFailed", { -- 6711
			room = self.room.key, -- 6712
			hp = 0, -- 6712
			maxHp = self.maxHp, -- 6712
			reset = true, -- 6713
			to = "escort1", -- 6713
			route = self.storyRoute, -- 6713
			attempt = nextAttempt -- 6713
		}) -- 6713
	end -- 6713
end -- 6653
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 6719
	local i = 0 -- 6720
	do -- 6720
		i = 0 -- 6721
		while i < #self.enemies do -- 6721
			do -- 6721
				if i == skipIndex then -- 6721
					goto __continue1115 -- 6723
				end -- 6723
				local e = self.enemies[i + 1] -- 6725
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6725
					goto __continue1115 -- 6727
				end -- 6727
				e.awake = true -- 6729
				e.fireCd = math.max(e.fireCd or 0, 150) -- 6730
				e.warnT = 0 -- 6731
			end -- 6731
			::__continue1115:: -- 6731
			i = i + 1 -- 6721
		end -- 6721
	end -- 6721
end -- 6719
function Play.prototype.stepEnemies(self, dt, input) -- 6735
	local i = 0 -- 6736
	do -- 6736
		i = 0 -- 6737
		while i < #self.enemies do -- 6737
			local e = self.enemies[i + 1] -- 6738
			if e.hitT > 0 then -- 6738
				e.hitT = e.hitT - dt -- 6740
			end -- 6740
			i = i + 1 -- 6737
		end -- 6737
	end -- 6737
	if self.coveredFlash > 0 then -- 6737
		self.coveredFlash = self.coveredFlash - dt -- 6744
	end -- 6744
	if self.isCampaign or self:isCityExplore() then -- 6744
		self:stepCampaignEnemies(dt, input) -- 6747
		return -- 6748
	end -- 6748
	local nonCampWorld = self:npcNavWorld(true) -- 6750
	do -- 6750
		i = 0 -- 6751
		while i < #self.enemies do -- 6751
			local e = self.enemies[i + 1] -- 6752
			e.vx = 0 -- 6753
			e.depthSpeed = 0 -- 6754
			if e.alive and e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 6754
				local resK = moveNpcX( -- 6756
					nonCampWorld, -- 6756
					e.x, -- 6756
					e.y, -- 6756
					e.depth or 0, -- 6756
					e.w, -- 6756
					e.h, -- 6756
					ACTOR_DEPTH_HALF, -- 6756
					e.knockVx * dt -- 6756
				) -- 6756
				e.x = resK.x -- 6757
				e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 6758
				if math.abs(e.knockVx) <= 4 then -- 6758
					e.knockVx = 0 -- 6760
				end -- 6760
			elseif not e.alive then -- 6760
				e.knockVx = 0 -- 6763
			end -- 6763
			i = i + 1 -- 6751
		end -- 6751
	end -- 6751
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 6767
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 6767
		return -- 6769
	end -- 6769
	do -- 6769
		i = 0 -- 6771
		while i < #self.enemies do -- 6771
			do -- 6771
				local e = self.enemies[i + 1] -- 6772
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 6772
					goto __continue1131 -- 6774
				end -- 6774
				if e.warnT > 0 then -- 6774
					e.warnT = e.warnT - 1 -- 6777
					if e.warnT <= 0 then -- 6777
						self:enemyFire(e, input) -- 6779
					end -- 6779
					goto __continue1131 -- 6781
				end -- 6781
				if e.fireCd > 0 then -- 6781
					e.fireCd = e.fireCd - 1 -- 6784
					if e.fireCd <= 0 then -- 6784
						e.warnT = WARN_TICKS -- 6786
					end -- 6786
				else -- 6786
					e.warnT = WARN_TICKS -- 6790
				end -- 6790
			end -- 6790
			::__continue1131:: -- 6790
			i = i + 1 -- 6771
		end -- 6771
	end -- 6771
end -- 6735
function Play.prototype.enemyFire(self, e, input) -- 6796
	local p = self.player -- 6797
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 6797
		self:flashSet("枪声响在远处", 0.4) -- 6799
		e.fireCd = FIRE_COOLDOWN -- 6800
		return -- 6801
	end -- 6801
	if self:blockedShot(e, p) then -- 6801
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6804
		e.fireCd = FIRE_COOLDOWN -- 6805
		return -- 6806
	end -- 6806
	local cover = self:blockedByCover(e, p) -- 6809
	local hugging = cover ~= nil -- 6810
	self.coverBlocking = hugging -- 6811
	local covered = hugging and input.cover.held -- 6812
	if covered then -- 6812
		self.coveredFlash = 0.5 -- 6814
		self:flashSet("掩体挡下", 0.5) -- 6815
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6816
		e.fireCd = FIRE_COOLDOWN -- 6821
		return -- 6822
	end -- 6822
	if self.invulnT > 0 then -- 6822
		e.fireCd = FIRE_COOLDOWN -- 6825
		return -- 6826
	end -- 6826
	self.invulnT = INVULN_HIT_TICKS -- 6828
	self.hp = self.hp - 1 -- 6829
	self:emit("actorHit", { -- 6830
		target = "player", -- 6830
		amount = 1, -- 6830
		hp = self.hp, -- 6830
		maxHp = self.maxHp, -- 6830
		enemyX = e.x -- 6830
	}) -- 6830
	self:flashSet( -- 6831
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6831
		0.7 -- 6831
	) -- 6831
	e.fireCd = FIRE_COOLDOWN -- 6832
	if self.hp <= 0 then -- 6832
		if self.room.key == "tutorial" then -- 6832
			self.hp = 1 -- 6835
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6836
		else -- 6836
			self:gateFailed() -- 6838
		end -- 6838
	end -- 6838
end -- 6796
function Play.prototype.blockedByCover(self, enemy, p) -- 6844
	local b = self:coverAt(p) -- 6845
	if b == nil then -- 6845
		return nil -- 6847
	end -- 6847
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6849
end -- 6844
function Play.prototype.gateFailed(self) -- 6853
	local ____temp_198 -- 6854
	if self.room.story == nil then -- 6854
		____temp_198 = nil -- 6854
	else -- 6854
		____temp_198 = self.room.story.gate -- 6854
	end -- 6854
	local g = ____temp_198 -- 6854
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6855
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6856
	self.gateTick = 0 -- 6857
	self.gateSpawned = 0 -- 6858
	self.enemies = {} -- 6859
	self.gateFailCount = self.gateFailCount + 1 -- 6860
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6862
	self.player.y = 0 -- 6863
	self.player.vy = 0 -- 6864
	self.player.depth = 0 -- 6865
	self.player.depthSpeed = 0 -- 6866
	self.player.onGround = true -- 6867
	self.player.crouch = false -- 6868
	self.player.h = SOLDIER_H -- 6869
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6870
	self.partner.y = 0 -- 6871
	self.partner.vy = 0 -- 6872
	self.partner.depth = 0 -- 6873
	self.partner.depthSpeed = 0 -- 6874
	self.partner.onGround = true -- 6875
	self.cam.x = self.player.x -- 6876
	self.phase = "gate-idle" -- 6877
	self.phaseTick = 0 -- 6878
	self.coverHug = false -- 6879
	self.coverBlocking = false -- 6880
	self.coverEntity = "" -- 6881
	self.gateNeedConfirm = true -- 6882
	self.gateRestartArmed = false -- 6883
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6884
end -- 6853
function Play.prototype.finishOutsideCart(self) -- 6888
	self.redCartMemoryT = 30 -- 6889
	if self.run.story ~= nil then -- 6889
		self.run.story.segments.outside_cart = true -- 6891
		self.run.story.segments.outside_memory = true -- 6892
	end -- 6892
	self.sessionDirty = true -- 6894
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6895
end -- 6888
function Play.prototype.stepInteract(self, dt, input) -- 6898
	local p = self.player -- 6899
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6900
	local calmUsed = self.calmConsumed -- 6901
	self.calmConsumed = false -- 6902
	local calming = self.escort.state == "calming" -- 6904
	self.focusCart = false -- 6905
	if self.room.key == "outside" or self.room.key == "xiaoman_journey" then -- 6905
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6907
	end -- 6907
	if not calmUsed and not calming then -- 6907
		self:stepCart(dt, input) -- 6911
	end -- 6911
	if calmUsed then -- 6911
		self:flashSet("安抚 · 敲两下", 0.8) -- 6916
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "xiaoman_journey" and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6916
		if self.knockT > 0 then -- 6916
			self.knocks = self.knocks + 1 -- 6921
		else -- 6921
			self.knocks = 1 -- 6923
		end -- 6923
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6925
		self.knockT = 1.2 -- 6926
		if self.knocks >= 2 then -- 6926
			self:flashSet("敲两下", 0.8) -- 6928
			self.knocks = 0 -- 6929
		else -- 6929
			self:flashSet("敲一下", 0.5) -- 6931
		end -- 6931
	elseif self.knockT > 0 then -- 6931
		self.knockT = self.knockT - dt -- 6934
		if self.knockT <= 0 then -- 6934
			self.knocks = 0 -- 6936
		end -- 6936
	end -- 6936
	local i = 0 -- 6941
	do -- 6941
		i = 0 -- 6942
		while i < #self.room.marks do -- 6942
			do -- 6942
				local m = self.room.marks[i + 1] -- 6943
				if m.kind ~= 0 then -- 6943
					goto __continue1163 -- 6945
				end -- 6945
				local subjects = {self.partner, self.player} -- 6947
				local k = 0 -- 6948
				do -- 6948
					k = 0 -- 6949
					while k < #subjects do -- 6949
						do -- 6949
							local s = subjects[k + 1] -- 6950
							if not s.alive then -- 6950
								goto __continue1166 -- 6952
							end -- 6952
							local dx = s.x - m.x -- 6954
							local dy = s.y - m.y -- 6955
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6955
								self.checkpoint = m.x -- 6957
								self.checkpointCartAxle = self.cartAxle -- 6958
								if self.isCampaign then -- 6958
									self:captureCheckpoint(m.x) -- 6961
								end -- 6961
								if self.room.cart.bodyW > 0 then -- 6961
									if self.cartDocked then -- 6961
										self:flashSet("检查点 · 车已落窝", 1) -- 6965
									else -- 6965
										self:flashSet("检查点 · 车还没到位", 1) -- 6967
									end -- 6967
								else -- 6967
									self:flashSet("检查点", 1) -- 6970
								end -- 6970
							end -- 6970
						end -- 6970
						::__continue1166:: -- 6970
						k = k + 1 -- 6949
					end -- 6949
				end -- 6949
			end -- 6949
			::__continue1163:: -- 6949
			i = i + 1 -- 6942
		end -- 6942
	end -- 6942
	self:checkCarryGate() -- 6976
end -- 6898
function Play.prototype.bottleAimHeld(self, input) -- 6979
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6980
end -- 6979
function Play.prototype.cancelBottleAim(self, input) -- 6984
	self.aimHold = 0 -- 6985
	self.bottleAimX = -1 -- 6986
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6987
end -- 6984
function Play.prototype.bottleOnShelf(self) -- 6990
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6991
end -- 6990
function Play.prototype.canPickUpBottle(self) -- 6994
	local bottle = self.room.bottle -- 6995
	if bottle == nil or not self:bottleOnShelf() then -- 6995
		return false -- 6996
	end -- 6996
	local dx = self.player.x - bottle.x -- 6997
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6998
	local dz = self.player.depth -- 6999
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 7000
end -- 6994
function Play.prototype.stepVillage(self, dt, input) -- 7004
	if self.room.key ~= "village" and self.room.key ~= "xiaoman_journey" and not (self.room.key == "tutorial" and self.childMode) then -- 7004
		return -- 7006
	end -- 7006
	local p = self.player -- 7008
	local scav = self.room.scavenger -- 7009
	local isWorld = self.room.key == "xiaoman_journey" -- 7010
	if input.interact.pressed and self:canPickUpBottle() then -- 7010
		self.hasBottle = true -- 7014
		self:flashSet("拾起瓶子", 0.8) -- 7015
	end -- 7015
	if self.hasBottle then -- 7015
		local kbmMouseAim = input:isKbmMode() and input.inside -- 7020
		local rawAimHeld = self:bottleAimHeld(input) -- 7021
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 7022
		if input.bottleCanceled then -- 7022
			self:cancelBottleAim(input) -- 7024
		elseif self.bottleAimCancelLatch then -- 7024
			self.bottleAimCancelLatch = rawAimHeld -- 7026
		elseif rawAimHeld then -- 7026
			self.aimHold = self.aimHold + dt -- 7028
			if self.aimHold > 1.2 then -- 7028
				self.aimHold = 1.2 -- 7030
			end -- 7030
			local cached = self:bottleEnd() -- 7034
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 7034
				local bx = self.room.basinX -- 7037
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 7038
				if dBasin <= 38 then -- 7038
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 7040
				end -- 7040
			end -- 7040
			self.bottleAimX = cached.x -- 7043
			self.bottleAimY = cached.y -- 7044
			self.bottleAimDepth = cached.depth -- 7045
			self.bottleAimHitBasin = cached.hitBasin -- 7046
		else -- 7046
			if rawAimReleased then -- 7046
				if self.aimHold < 0.12 then -- 7046
					self:flashSet( -- 7050
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 7051
						0.9 -- 7054
					) -- 7054
				else -- 7054
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 7057
					self:throwBottle(____end) -- 7060
				end -- 7060
			end -- 7060
			self:cancelBottleAim() -- 7063
		end -- 7063
	else -- 7063
		self.aimHold = 0 -- 7066
		self.bottleAimX = -1 -- 7067
		self.bottleAimCancelLatch = false -- 7068
	end -- 7068
	local fly = self.bottleFly -- 7073
	if fly ~= nil then -- 7073
		fly.t = fly.t + dt -- 7075
		fly.x = fly.x0 + fly.vx * fly.t -- 7076
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 7077
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 7078
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 7078
			self:landBottle(fly) -- 7080
		end -- 7080
	end -- 7080
	if self.bottleLandT > 0 then -- 7080
		self.bottleLandT = self.bottleLandT - dt -- 7084
	end -- 7084
	if scav ~= nil then -- 7084
		self:stepScav(dt, scav) -- 7088
	end -- 7088
	local line = self.room.passLine -- 7091
	if line ~= nil and not self.passed and p.x >= line then -- 7091
		self.passed = true -- 7093
		if isWorld and self.run.story ~= nil then -- 7093
			self.run.story.segments.village_passed = true -- 7095
			self.sessionDirty = true -- 7096
		end -- 7096
		self:flashSet(isWorld and "过了院中木桌 · 右墙砖拱暗渠在前方" or "过了第一院 · 通行线 440", 1.4) -- 7098
	end -- 7098
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 7101
	if underTable then -- 7101
		self.footHintT = self.footHintT - 1 -- 7103
		if self.footHintT <= 0 then -- 7103
			self.footHintT = 90 -- 7105
			local sdx = self.scavX - p.x -- 7106
			local sdz = self.scavDepth - p.depth -- 7107
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 7108
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 7109
			local heard = self.scavState == "chase" or near and not walkingAway -- 7110
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 7111
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = self.room.key}) -- 7112
		end -- 7112
	else -- 7112
		self.footHintT = 0 -- 7115
	end -- 7115
	if isWorld then -- 7115
		if not self.ditchHinted and p.x >= XIAOMAN_WORLD.villageOffset + 560 and p.x <= XIAOMAN_WORLD.culvertX1 then -- 7115
			self.ditchHinted = true -- 7120
			self:flashSet("右墙砖拱暗渠 · 蹲下贴右钻过", 1.5) -- 7121
			self:emit("storyBeat", {beat = "ditch", x = p.x, room = "xiaoman_journey"}) -- 7122
		end -- 7122
		if not self.passed and p.x >= XIAOMAN_WORLD.culvertX1 then -- 7122
			self.passed = true -- 7125
			if self.run.story ~= nil then -- 7125
				self.run.story.segments.village_passed = true -- 7127
			end -- 7127
			self.sessionDirty = true -- 7129
		end -- 7129
		return -- 7131
	end -- 7131
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 7131
		self.ditchHinted = true -- 7135
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 7136
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 7137
	end -- 7137
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 7140
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 7140
		self:requestRoom("forest", "蹲下钻过暗渠") -- 7143
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 7144
	end -- 7144
end -- 7004
function Play.prototype.bottleEnd(self) -- 7149
	local bMin = self.room.bottleBounds ~= nil and self.room.bottleBounds.minX or self.room.minX + 12 -- 7150
	local bMax = self.room.bottleBounds ~= nil and self.room.bottleBounds.maxX or self.room.maxX - 12 -- 7151
	if self.bottleMapper ~= nil then -- 7151
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 7153
		hit.x = math.max( -- 7154
			bMin, -- 7154
			math.min(bMax, hit.x) -- 7154
		) -- 7154
		return hit -- 7155
	end -- 7155
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7157
	local clampedX = math.max( -- 7160
		bMin, -- 7160
		math.min(bMax, aim.x) -- 7160
	) -- 7160
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 7161
	return {x = clampedX, y = g, depth = 0} -- 7162
end -- 7149
function Play.prototype.throwBottle(self, ____end) -- 7166
	local tx = ____end.x -- 7167
	local ty = ____end.y -- 7168
	local p = self.player -- 7169
	local dir = tx >= p.x and 1 or -1 -- 7171
	p.facing = dir -- 7172
	local x0 = p.x + dir * 10 -- 7173
	local y0 = p.y + p.h * 0.7 -- 7174
	self.bottleTargetX = tx -- 7175
	self.bottleTargetY = ty -- 7176
	self.bottleSurfaceY = ty -- 7177
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 7178
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 7179
	self.bottleFly = { -- 7180
		x = x0, -- 7180
		y = y0, -- 7180
		x0 = x0, -- 7180
		y0 = y0, -- 7180
		vx = vx, -- 7180
		vy = vy, -- 7180
		t = 0, -- 7180
		startDepth = p.depth, -- 7180
		target = ____end -- 7180
	} -- 7180
	self.hasBottle = false -- 7181
	self:flashSet("投出", 0.4) -- 7182
	self:emit( -- 7183
		"bottleThrown", -- 7183
		{ -- 7183
			fromX = x0, -- 7184
			fromY = y0, -- 7185
			targetX = tx, -- 7186
			targetY = ty, -- 7187
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 7188
		} -- 7188
	) -- 7188
end -- 7166
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 7193
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 7193
		return "soft" -- 7195
	end -- 7195
	local ____hitBasin_199 = hitBasin -- 7197
	if ____hitBasin_199 == nil then -- 7197
		____hitBasin_199 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 7197
	end -- 7197
	if ____hitBasin_199 then -- 7197
		return "iron" -- 7198
	end -- 7198
	return "brick" -- 7200
end -- 7193
function Play.prototype.landBottle(self, fly) -- 7204
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 7205
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 7206
	local s = self.room.scavenger -- 7207
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 7208
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 7209
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 7210
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 7211
	self.bottleFly = nil -- 7212
	self.bottleTargetX = -1 -- 7213
	self.bottleTargetY = 0 -- 7214
	self.bottleSurfaceY = -1 -- 7215
	self.bottleLandX = x -- 7216
	self.bottleLandY = y -- 7217
	self.bottleLandDepth = fly.target.depth -- 7218
	self.bottleLandSurface = surface -- 7219
	self.bottleLandT = 0.9 -- 7220
	self:emit("bottleLanded", { -- 7221
		x = x, -- 7222
		y = y, -- 7223
		surface = surface, -- 7224
		heard = heard, -- 7225
		resonance = surface == "iron", -- 7226
		stallTicks = heard and stallTicks or 0, -- 7227
		scavState = self.scavState -- 7228
	}) -- 7228
	self:hearBottle(x, surface, fly.target.depth) -- 7230
end -- 7204
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 7234
	if surface == nil then -- 7234
		surface = "brick" -- 7234
	end -- 7234
	if landDepth == nil then -- 7234
		landDepth = SCAVENGER_DEPTH -- 7234
	end -- 7234
	local s = self.room.scavenger -- 7235
	if s == nil then -- 7235
		return -- 7237
	end -- 7237
	if surface == "soft" then -- 7237
		self:flashSet("落在软土 · 没出声", 0.8) -- 7240
		return -- 7241
	end -- 7241
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 7243
	if math.abs(x - self.scavX) > effRange then -- 7243
		self:flashSet("落地 · 他没听见", 0.6) -- 7245
		return -- 7246
	end -- 7246
	self.scavChase = false -- 7249
	self.scavSee = 0 -- 7250
	self.scavVx = 0 -- 7251
	self.scavDepthSpeed = 0 -- 7252
	self.scavState = "turn" -- 7253
	self.scavT = s.hearTicks -- 7254
	resetNavState(self.scavNav) -- 7255
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 7256
	if s.territoryMinX ~= nil and self.scavTargetX < s.territoryMinX then -- 7256
		self.scavTargetX = s.territoryMinX -- 7258
	end -- 7258
	if s.territoryMaxX ~= nil and self.scavTargetX > s.territoryMaxX then -- 7258
		self.scavTargetX = s.territoryMaxX -- 7261
	end -- 7261
	if math.abs(self.scavTargetX - self.scavX) > 2 then -- 7261
		self.scavDir = self.scavTargetX >= self.scavX and 1 or -1 -- 7264
	end -- 7264
	local road = depthBoundsForRoomAt(self.room, self.scavTargetX) -- 7267
	local minD = road ~= nil and road.min + 12 or -40 -- 7268
	local maxD = self.room.key == "xiaoman_journey" and (road ~= nil and road.max - 14 or 60) or math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 7269
	self.scavTargetDepth = surface == "iron" and math.max( -- 7272
		minD, -- 7273
		math.min(maxD, 14) -- 7273
	) or math.max( -- 7273
		minD, -- 7274
		math.min(maxD, landDepth) -- 7274
	) -- 7274
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 7275
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 7276
end -- 7234
function Play.prototype.stepScav(self, dt, s) -- 7280
	if self.scavState == "chase" then -- 7280
		return -- 7283
	end -- 7283
	local isWorld = self.room.key == "xiaoman_journey" -- 7285
	self.scavVx = 0 -- 7286
	self.scavDepthSpeed = 0 -- 7287
	if self.scavState == "disengage" then -- 7287
		self.scavT = self.scavT - 1 -- 7289
		if self.scavT <= 0 then -- 7289
			self.scavState = "back" -- 7291
			self.scavReturnFlankSide = 0 -- 7292
			resetNavState(self.scavNav) -- 7293
		end -- 7293
		return -- 7295
	end -- 7295
	if self.scavState == "turn" then -- 7295
		self.scavT = self.scavT - 1 -- 7298
		if self.scavT <= 0 then -- 7298
			self.scavState = "walk" -- 7300
			resetNavState(self.scavNav) -- 7301
		end -- 7301
		return -- 7303
	end -- 7303
	if self.scavState == "walk" then -- 7303
		local moved = self:moveNpcOnPlane( -- 7306
			self.scavX, -- 7306
			self.scavDepth, -- 7306
			self.scavTargetX, -- 7306
			self.scavTargetDepth, -- 7306
			s.approachSpeed, -- 7306
			dt, -- 7306
			14, -- 7306
			9, -- 7306
			s.h, -- 7306
			self.scavNav -- 7306
		) -- 7306
		local nx = moved.x -- 7307
		if s.territoryMinX ~= nil and nx < s.territoryMinX then -- 7307
			nx = s.territoryMinX -- 7308
		end -- 7308
		if s.territoryMaxX ~= nil and nx > s.territoryMaxX then -- 7308
			nx = s.territoryMaxX -- 7309
		end -- 7309
		self.scavX = nx -- 7310
		self.scavDepth = moved.depth -- 7311
		self.scavVx = moved.vx -- 7312
		self.scavDepthSpeed = moved.depthSpeed -- 7313
		if moved.movedDirX ~= 0 then -- 7313
			self.scavDir = moved.movedDirX -- 7315
		end -- 7315
		if moved.arrived or moved.blockedHold then -- 7315
			self.scavState = "stall" -- 7318
			self.scavT = s.stallTicks + self.scavStallBonus -- 7319
			self.scavStallBonus = 0 -- 7320
			self.scavVx = 0 -- 7321
			self.scavDepthSpeed = 0 -- 7322
			resetNavState(self.scavNav) -- 7323
			return -- 7324
		end -- 7324
		return -- 7326
	end -- 7326
	if self.scavState == "stall" then -- 7326
		self.scavT = self.scavT - 1 -- 7329
		if self.scavT <= 0 then -- 7329
			self.scavState = "back" -- 7331
			self.scavReturnFlankSide = 0 -- 7332
			resetNavState(self.scavNav) -- 7333
		end -- 7333
		return -- 7335
	end -- 7335
	if self.scavState == "back" then -- 7335
		local homeX = s.homeX ~= nil and s.homeX or math.max( -- 7338
			s.x0, -- 7338
			math.min(s.x1, self.scavX) -- 7338
		) -- 7338
		local distHome = math.sqrt((self.scavX - homeX) * (self.scavX - homeX) + (self.scavDepth - SCAVENGER_DEPTH) * (self.scavDepth - SCAVENGER_DEPTH)) -- 7339
		local backSpeed = s.homeX ~= nil and (distHome > 180 and 78 or (distHome > 100 and 68 or s.approachSpeed)) or s.approachSpeed -- 7340
		local waypointX = homeX -- 7343
		local waypointD = SCAVENGER_DEPTH -- 7344
		local ____table = self:villageTableArch() -- 7345
		if isWorld and ____table ~= nil then -- 7345
			local needCrossTable = self.scavX < ____table.x0 + 10 and homeX > ____table.x1 - 10 or self.scavX > ____table.x1 - 10 and homeX < ____table.x0 + 10 -- 7347
			if needCrossTable then -- 7347
				if self.scavReturnFlankSide == 0 then -- 7347
					self.scavReturnFlankSide = self.scavDepth > 36 and 1 or -1 -- 7351
				end -- 7351
				waypointD = self.scavReturnFlankSide < 0 and -62 or 64 -- 7353
			end -- 7353
		end -- 7353
		local moved = self:moveNpcOnPlane( -- 7356
			self.scavX, -- 7356
			self.scavDepth, -- 7356
			waypointX, -- 7356
			waypointD, -- 7356
			backSpeed, -- 7356
			dt, -- 7356
			14, -- 7356
			9, -- 7356
			s.h, -- 7356
			self.scavNav -- 7356
		) -- 7356
		local nx = moved.x -- 7357
		if s.territoryMinX ~= nil and nx < s.territoryMinX then -- 7357
			nx = s.territoryMinX -- 7358
		end -- 7358
		if s.territoryMaxX ~= nil and nx > s.territoryMaxX then -- 7358
			nx = s.territoryMaxX -- 7359
		end -- 7359
		self.scavX = nx -- 7360
		self.scavDepth = moved.depth -- 7361
		self.scavVx = moved.vx -- 7362
		self.scavDepthSpeed = moved.depthSpeed -- 7363
		if moved.movedDirX ~= 0 then -- 7363
			self.scavDir = moved.movedDirX -- 7365
		end -- 7365
		local nearHome = math.abs(self.scavX - homeX) <= 8 and math.abs(self.scavDepth - SCAVENGER_DEPTH) <= 8 -- 7367
		if nearHome or not isWorld and (moved.arrived or moved.blockedHold) then -- 7367
			if nearHome or moved.arrived then -- 7367
				self.scavX = homeX -- 7370
				self.scavDepth = SCAVENGER_DEPTH -- 7371
			end -- 7371
			self.scavReturnFlankSide = 0 -- 7373
			self.scavState = "patrol" -- 7374
			resetNavState(self.scavNav) -- 7375
			return -- 7376
		end -- 7376
		if moved.blockedHold then -- 7376
			if self.scavReturnFlankSide == 0 then -- 7376
				self.scavReturnFlankSide = -1 -- 7380
				resetNavState(self.scavNav) -- 7381
			elseif self.scavReturnFlankSide == -1 then -- 7381
				self.scavReturnFlankSide = 1 -- 7383
				resetNavState(self.scavNav) -- 7384
			else -- 7384
				self.scavReturnFlankSide = 0 -- 7386
				self.scavState = "patrol" -- 7387
				resetNavState(self.scavNav) -- 7388
			end -- 7388
		end -- 7388
		return -- 7391
	end -- 7391
	local world = self:npcNavWorld(false, self.scavX) -- 7393
	local prevX = self.scavX -- 7394
	local prevD = self.scavDepth -- 7395
	local resX = moveNpcX( -- 7396
		world, -- 7396
		self.scavX, -- 7396
		0, -- 7396
		self.scavDepth, -- 7396
		28, -- 7396
		s.h, -- 7396
		9, -- 7396
		self.scavDir * s.patrolSpeed * dt -- 7396
	) -- 7396
	self.scavX = resX.x -- 7397
	if resX.blocked or self.scavX >= s.x1 then -- 7397
		if self.scavX > s.x1 then -- 7397
			self.scavX = s.x1 -- 7399
		end -- 7399
		self.scavDir = -1 -- 7400
	elseif self.scavX <= s.x0 then -- 7400
		self.scavX = s.x0 -- 7402
		self.scavDir = 1 -- 7403
	end -- 7403
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 7405
	if math.abs(depthBack) > 0.5 then -- 7405
		local maxD = s.patrolSpeed * 0.6 * dt -- 7407
		local resD = moveNpcDepth( -- 7408
			world, -- 7408
			self.scavX, -- 7408
			0, -- 7408
			self.scavDepth, -- 7408
			28, -- 7408
			s.h, -- 7408
			9, -- 7408
			math.max( -- 7408
				-maxD, -- 7408
				math.min(maxD, depthBack) -- 7408
			), -- 7408
			9 -- 7408
		) -- 7408
		self.scavDepth = resD.depth -- 7409
	end -- 7409
	self.scavVx = dt > 0 and (self.scavX - prevX) / dt or 0 -- 7411
	self.scavDepthSpeed = dt > 0 and (self.scavDepth - prevD) / dt or 0 -- 7412
end -- 7280
function Play.prototype.stepCart(self, dt, input) -- 7419
	local p = self.player -- 7420
	local c = self.room.cart -- 7421
	if self.gripping then -- 7421
		if not input.interact.held then -- 7421
			self.gripping = false -- 7425
			self:flashSet("松开车把", 0.4) -- 7426
			return -- 7427
		end -- 7427
	else -- 7427
		if not input.interact.pressed then -- 7427
			return -- 7431
		end -- 7431
		if not self:cartHandleInReach(p) then -- 7431
			return -- 7434
		end -- 7434
		local track = c.depth or 0 -- 7436
		if self:limitDepth(p, track) ~= track then -- 7436
			return -- 7438
		end -- 7438
		p.depth = track -- 7440
		p.depthSpeed = 0 -- 7441
		self.gripping = true -- 7442
		self:flashSet("握住车把", 0.4) -- 7443
		return -- 7444
	end -- 7444
	if self.cartDocked then -- 7444
		return -- 7448
	end -- 7448
	local dir = input.moveX -- 7450
	if dir == 0 then -- 7450
		return -- 7452
	end -- 7452
	local lo = math.min(c.startX, c.endX) -- 7454
	local hi = math.max(c.startX, c.endX) -- 7455
	local next = self.cartAxle + dir * CART_SPEED * dt -- 7456
	if next < lo then -- 7456
		next = lo -- 7458
	end -- 7458
	if next > hi then -- 7458
		next = hi -- 7461
	end -- 7461
	local delta = next - self.cartAxle -- 7463
	if delta == 0 then -- 7463
		return -- 7465
	end -- 7465
	self.cartAxle = next -- 7467
	p.x = p.x + delta -- 7468
	p.facing = dir > 0 and 1 or -1 -- 7469
	self:slideX(p, 0) -- 7470
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 7470
		self.gripping = false -- 7472
		self:flashSet("跟不上了，脱手", 0.6) -- 7473
		return -- 7474
	end -- 7474
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 7474
		self.cartDocked = true -- 7477
		self.gripping = false -- 7478
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 7479
		self:flashSet("车轮落窝", 1.2) -- 7480
		if self.room.key == "outside" or self.room.key == "xiaoman_journey" then -- 7480
			self:finishOutsideCart() -- 7482
		end -- 7482
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 7482
		self:flashSet("车轮回到起点", 0.5) -- 7485
	end -- 7485
end -- 7419
function Play.prototype.requestRoom(self, key, reason) -- 7493
	if self.wantRoom ~= "" then -- 7493
		return -- 7497
	end -- 7497
	self.wantRoom = key -- 7499
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 7500
end -- 7493
function Play.prototype.checkCarryGate(self) -- 7507
	if self.room.key == "checkpoint" then -- 7507
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 7507
			self.carryCartAxle = self.cartAxle -- 7510
			self.carryCartDocked = self.cartDocked -- 7511
			self:requestRoom("gate", "检查站出口") -- 7512
			self:flashSet("出检查站 · 城门", 1.2) -- 7513
		end -- 7513
		return -- 7515
	end -- 7515
	if self.room.key == "xiaoman_journey" then -- 7515
		local px = self.player.x -- 7518
		if self.cartDocked and self.checkpoint < XIAOMAN_WORLD.cpOutsideArch and px >= XIAOMAN_WORLD.cpOutsideArch and self.player.y <= 56 then -- 7518
			self.checkpoint = XIAOMAN_WORLD.cpOutsideArch -- 7520
			self.checkpointCartAxle = self.cartAxle -- 7521
			self.sessionDirty = true -- 7522
			self:flashSet("检查点 · 车已落窝", 1) -- 7523
		elseif self.checkpoint < XIAOMAN_WORLD.cpVillage and px >= XIAOMAN_WORLD.cpVillage then -- 7523
			self.checkpoint = XIAOMAN_WORLD.cpVillage -- 7525
			self.sessionDirty = true -- 7526
		elseif self.checkpoint < XIAOMAN_WORLD.cpForest and px >= XIAOMAN_WORLD.culvertX1 + 20 then -- 7526
			self.checkpoint = XIAOMAN_WORLD.cpForest -- 7528
			self.sessionDirty = true -- 7529
		elseif self.checkpoint < XIAOMAN_WORLD.cpCreekBank and px >= XIAOMAN_WORLD.cpCreekBank then -- 7529
			self.checkpoint = XIAOMAN_WORLD.cpCreekBank -- 7531
			self.sessionDirty = true -- 7532
		elseif self.checkpoint < XIAOMAN_WORLD.cpTowerPorch and px >= XIAOMAN_WORLD.cpTowerPorch then -- 7532
			self.checkpoint = XIAOMAN_WORLD.cpTowerPorch -- 7534
			self.sessionDirty = true -- 7535
		end -- 7535
		return -- 7537
	end -- 7537
	if self.room.key == "outside" then -- 7537
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 7537
			self.checkpoint = 380 -- 7542
			self.checkpointCartAxle = self.cartAxle -- 7543
			self:flashSet("检查点 · 车已落窝", 1) -- 7544
		end -- 7544
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 7544
			self.carryCartAxle = self.cartAxle -- 7549
			self.carryCartDocked = self.cartDocked -- 7550
			self:requestRoom("village", "墙根走完") -- 7551
			self:flashSet("墙根走完 · 进村口", 1.2) -- 7552
		end -- 7552
	end -- 7552
end -- 7507
function Play.prototype.aimAt(self, wx, wy) -- 7559
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 7560
	self.aimX = s.x -- 7561
	self.aimY = s.y -- 7562
end -- 7559
function Play.prototype.shoot(self, a) -- 7565
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 7565
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 7567
		return -- 7568
	end -- 7568
	local ox = a.x + a.facing * 8 -- 7570
	local muzzleY = a.y + a.h * 0.72 -- 7571
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 7572
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7574
	local dx = aim.x - ox -- 7577
	local dy = aim.y - oy -- 7578
	local len = math.sqrt(dx * dx + dy * dy) -- 7579
	if len < 0.001 then -- 7579
		dx = a.facing -- 7581
		dy = 0 -- 7582
	else -- 7582
		dx = dx / len -- 7584
		dy = dy / len -- 7585
	end -- 7585
	if dx ~= 0 then -- 7585
		a.facing = dx > 0 and 1 or -1 -- 7588
	end -- 7588
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 7591
	local hitEnemy = self:raycastEnemies(ray) -- 7592
	local tEnemy = hitEnemy.t -- 7593
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 7594
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 7595
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 7596
	local tWall = solid.t -- 7597
	local rawEffect = self:consumeReloadEffect() -- 7599
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 7600
	local reloadEffect = rawEffect -- 7601
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 7603
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 7604
	self.trace = { -- 7606
		x0 = ox, -- 7606
		y0 = oy, -- 7606
		x1 = ox + dx * t, -- 7606
		y1 = oy + dy * t, -- 7606
		hit = hit -- 7606
	} -- 7606
	self.traceT = 0.12 -- 7607
	self:applyFireDanger(ox) -- 7608
	local killed = false -- 7609
	if hit then -- 7609
		local i = hitEnemy.index -- 7611
		local e = self.enemies[i + 1] -- 7612
		local impactY = oy + dy * tEnemy -- 7613
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 7614
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 7615
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 7615
			local pushRank = self:talentRank("push_force") -- 7617
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 7618
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 7619
			e.hitT = 0.3 -- 7620
			if reloadEffect == "push" then -- 7620
				local kb = 46 + 24 * pushRank -- 7622
				self:applyEnemyKnockback(e, a.facing * kb, false) -- 7623
				if pushRank > 0 then -- 7623
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7625
				end -- 7625
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7627
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 7628
			else -- 7628
				self:flashSet( -- 7630
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 7630
					0.8 -- 7630
				) -- 7630
			end -- 7630
			self:emit("shotResolved", { -- 7632
				hit = true, -- 7633
				enemyIndex = i, -- 7633
				enemyX = e.x, -- 7633
				aimX = aim.x, -- 7633
				aimY = aim.y, -- 7633
				impactX = ox + dx * t, -- 7634
				impactY = oy + dy * t, -- 7634
				shield = true -- 7634
			}) -- 7634
			self:beginReload() -- 7636
			return -- 7637
		end -- 7637
		e.alive = false -- 7639
		e.hitT = 0.4 -- 7640
		killed = true -- 7641
		self:flashSet("命中", 0.6) -- 7642
		self:dropFor(e) -- 7643
		local lpRank = self:talentRank("lantern_pierce") -- 7644
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 7644
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 7646
			self:blindNearby(e, blindRadius, i) -- 7647
		end -- 7647
		if reloadEffect == "push" then -- 7647
			local pushRank = self:talentRank("push_force") -- 7650
			self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 7651
			if pushRank > 0 then -- 7651
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7653
			end -- 7653
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7655
		elseif reloadEffect == "echo" then -- 7655
			local echoRank = self:talentRank("echo_wide") -- 7657
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 7658
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 7659
		elseif reloadEffect == "light" then -- 7659
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 7661
		end -- 7661
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 7661
		self:damageProp(solid.box, 1) -- 7664
	else -- 7664
		self:flashSet("打空", 0.35) -- 7666
	end -- 7666
	if self.isCampaign or self:isCityExplore() then -- 7666
		self:beginReload() -- 7669
	end -- 7669
	self:emit("shotResolved", { -- 7671
		hit = hit, -- 7672
		enemyIndex = hit and hitEnemy.index or -1, -- 7673
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 7674
		aimX = aim.x, -- 7675
		aimY = aim.y, -- 7676
		impactX = ox + dx * t, -- 7677
		impactY = oy + dy * t -- 7678
	}) -- 7678
end -- 7565
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 7683
	local i = 0 -- 7684
	do -- 7684
		i = 0 -- 7685
		while i < #self.enemies do -- 7685
			do -- 7685
				if i == skipIndex then -- 7685
					goto __continue1304 -- 7687
				end -- 7687
				local e = self.enemies[i + 1] -- 7689
				if not e.alive or math.abs(e.x - center.x) > radius then -- 7689
					goto __continue1304 -- 7691
				end -- 7691
				e.warnT = 0 -- 7693
				e.attackPhase = "none" -- 7694
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 7695
				local pushDir = e.x >= center.x and 1 or -1 -- 7696
				self:applyEnemyKnockback(e, pushDir * 22, false) -- 7697
			end -- 7697
			::__continue1304:: -- 7697
			i = i + 1 -- 7685
		end -- 7685
	end -- 7685
end -- 7683
function Play.prototype.applyFireDanger(self, shotX) -- 7702
	local ____temp_205 = self.isCampaign and self.run.joined -- 7703
	if ____temp_205 then -- 7703
		local ____opt_200 = self.room.campaign -- 7703
		local ____temp_204 = (____opt_200 and ____opt_200.chapter) == "S" -- 7704
		if not ____temp_204 then -- 7704
			local ____opt_202 = self.room.campaign -- 7704
			____temp_204 = (____opt_202 and ____opt_202.chapter) == "C" -- 7704
		end -- 7704
		____temp_205 = ____temp_204 -- 7703
	end -- 7703
	local isStorySc = ____temp_205 or self:isCityExplore() and self.run.joined -- 7703
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 7703
		return -- 7707
	end -- 7707
	local dangerX = shotX -- 7709
	local best = -1 -- 7710
	local bestD = 1000000000 -- 7711
	local i = 0 -- 7712
	do -- 7712
		i = 0 -- 7713
		while i < #self.enemies do -- 7713
			do -- 7713
				local e = self.enemies[i + 1] -- 7714
				if not e.alive then -- 7714
					goto __continue1310 -- 7716
				end -- 7716
				local d = math.abs(e.x - self.partner.x) -- 7718
				if d < bestD then -- 7718
					bestD = d -- 7720
					best = i -- 7721
				end -- 7721
			end -- 7721
			::__continue1310:: -- 7721
			i = i + 1 -- 7713
		end -- 7713
	end -- 7713
	if best >= 0 then -- 7713
		dangerX = self.enemies[best + 1].x -- 7725
	end -- 7725
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 7725
		return -- 7729
	end -- 7729
	local exposed = self:childExposed(dangerX) -- 7731
	local before = self.escort.fear -- 7732
	local dangerId = self.nextDangerId -- 7733
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 7734
	self.nextDangerId = self.nextDangerId + 1 -- 7735
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 7736
	if after > before then -- 7736
		self:flashSet( -- 7738
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 7738
			1 -- 7738
		) -- 7738
	elseif not exposed then -- 7738
		self:flashSet("枪声没够到她", 0.5) -- 7740
	end -- 7740
end -- 7702
function Play.prototype.childExposed(self, dangerX) -- 7745
	local c = self.partner -- 7746
	if not c.alive then -- 7746
		return false -- 7748
	end -- 7748
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 7748
		self.boxes, -- 7751
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 7751
	) then -- 7751
		return false -- 7752
	end -- 7752
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 7752
		return false -- 7755
	end -- 7755
	local toDanger = dangerX - c.x -- 7757
	local toPlayer = self.player.x - c.x -- 7758
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 7758
		return false -- 7761
	end -- 7761
	return true -- 7763
end -- 7745
function Play.prototype.raycastEnemies(self, ray) -- 7767
	local best = -1 -- 7768
	local bestI = -1 -- 7769
	do -- 7769
		local i = 0 -- 7770
		while i < #self.enemies do -- 7770
			do -- 7770
				local e = self.enemies[i + 1] -- 7771
				if not e.alive then -- 7771
					goto __continue1325 -- 7773
				end -- 7773
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 7775
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 7776
				if t >= 0 and (best < 0 or t < best) then -- 7776
					best = t -- 7778
					bestI = i -- 7779
				end -- 7779
			end -- 7779
			::__continue1325:: -- 7779
			i = i + 1 -- 7770
		end -- 7770
	end -- 7770
	return {t = best, index = bestI} -- 7782
end -- 7767
function Play.prototype.raycastWorld(self, ray) -- 7785
	return self:raycastSolid(ray).t -- 7786
end -- 7785
function Play.prototype.raycastSolid(self, ray) -- 7790
	local best = -1 -- 7791
	local bestBox = nil -- 7792
	for ____, box in ipairs(self.boxes) do -- 7793
		do -- 7793
			if box.broken == true or box.hidden == true then -- 7793
				goto __continue1330 -- 7795
			end -- 7795
			local t = hitBox(ray, box) -- 7800
			if t > 2 and (best < 0 or t < best) then -- 7800
				best = t -- 7803
				bestBox = box -- 7804
			end -- 7804
		end -- 7804
		::__continue1330:: -- 7804
	end -- 7804
	if ray.dy < 0 then -- 7804
		local t = -ray.y / ray.dy -- 7808
		if t >= 0 and (best < 0 or t < best) then -- 7808
			best = t -- 7810
			bestBox = nil -- 7811
		end -- 7811
	end -- 7811
	return {t = best, box = bestBox} -- 7814
end -- 7790
function Play.prototype.dropFor(self, e) -- 7818
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 7818
		return -- 7820
	end -- 7820
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 7820
		return -- 7823
	end -- 7823
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 7825
	local ____self_pickups_206 = self.pickups -- 7825
	____self_pickups_206[#____self_pickups_206 + 1] = { -- 7826
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 7827
		kind = e.drop, -- 7827
		x = e.x, -- 7827
		y = e.y, -- 7827
		depth = e.depth, -- 7828
		label = label .. " ×1" -- 7828
	} -- 7828
	self:log("掉落 " .. label) -- 7830
end -- 7818
function Play.prototype.damageProp(self, b, amount) -- 7834
	if b.breakable == nil or b.broken == true then -- 7834
		return -- 7836
	end -- 7836
	local ____b_breakable_207, ____hp_208 = b.breakable, "hp" -- 7836
	____b_breakable_207[____hp_208] = ____b_breakable_207[____hp_208] - amount -- 7838
	if b.breakable.hp > 0 then -- 7838
		if b.id ~= nil then -- 7838
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 7841
			state.hp = b.breakable.hp -- 7842
			self.run.props[b.id] = state -- 7843
		end -- 7843
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 7845
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 7846
		return -- 7847
	end -- 7847
	b.broken = true -- 7849
	for ____, other in ipairs(self.boxes) do -- 7850
		if other.id ~= nil and other.id == b.id then -- 7850
			other.broken = true -- 7852
		end -- 7852
	end -- 7852
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 7855
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 7856
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 7857
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 7858
end -- 7834
function Play.prototype.slideDepth(self, a, distance) -- 7862
	a.depth = self:limitDepth(a, a.depth + distance) -- 7863
end -- 7862
function Play.prototype.limitDepth(self, a, target) -- 7866
	local road = depthBoundsForRoomAt(self.room, a.x) -- 7867
	if road == nil or target == a.depth then -- 7867
		return a.depth -- 7869
	end -- 7869
	local next = math.max( -- 7871
		road.min, -- 7871
		math.min(road.max, target) -- 7871
	) -- 7871
	local half = a.w / 2 -- 7872
	for ____, b in ipairs(self.boxes) do -- 7873
		do -- 7873
			local footprint = b.depth -- 7874
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7874
				goto __continue1349 -- 7879
			end -- 7879
			local front = footprint.min - ACTOR_DEPTH_HALF -- 7881
			local back = footprint.max + ACTOR_DEPTH_HALF -- 7882
			if a.depth <= front and next > front then -- 7882
				next = front -- 7884
			elseif a.depth >= back and next < back then -- 7884
				next = back -- 7886
			end -- 7886
		end -- 7886
		::__continue1349:: -- 7886
	end -- 7886
	return next -- 7889
end -- 7866
function Play.prototype.cartLatchBounds(self) -- 7893
	if self.room.key ~= "outside" and self.room.key ~= "xiaoman_journey" or self.cartDocked then -- 7893
		return nil -- 7894
	end -- 7894
	local arch = self.room.arch -- 7895
	local halfWidth = self.room.cart.bodyW / 2 -- 7896
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 7897
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 7898
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 7899
end -- 7893
function Play.prototype.slideX(self, a, dx) -- 7903
	local nx = a.x + dx -- 7904
	local half = a.w / 2 -- 7905
	local room = self.room -- 7906
	nx = math.max( -- 7907
		room.minX + half, -- 7907
		math.min(room.maxX - half, nx) -- 7907
	) -- 7907
	local i = 0 -- 7908
	do -- 7908
		i = 0 -- 7909
		while i < #self.boxes do -- 7909
			do -- 7909
				local b = self.boxes[i + 1] -- 7910
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7910
					goto __continue1358 -- 7912
				end -- 7912
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7912
					goto __continue1358 -- 7915
				end -- 7915
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7915
					goto __continue1358 -- 7918
				end -- 7918
				if nx + half > b.x0 and nx - half < b.x1 then -- 7918
					if a.x <= b.x0 then -- 7918
						nx = b.x0 - half -- 7922
					elseif a.x >= b.x1 then -- 7922
						nx = b.x1 + half -- 7924
					else -- 7924
						local canEscapeLeft = b.x0 - half >= room.minX -- 7926
						local canEscapeRight = b.x1 + half <= room.maxX -- 7927
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 7928
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7929
						if not movingOut then -- 7929
							nx = a.x -- 7931
						end -- 7931
					end -- 7931
				end -- 7931
			end -- 7931
			::__continue1358:: -- 7931
			i = i + 1 -- 7909
		end -- 7909
	end -- 7909
	local latch = self:cartLatchBounds() -- 7936
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 7936
		if a.x <= latch.x then -- 7936
			nx = latch.x - half -- 7941
		elseif a.x >= latch.x + latch.width then -- 7941
			nx = latch.x + latch.width + half -- 7943
		else -- 7943
			local canEscapeLeft = latch.x - half >= room.minX -- 7945
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 7946
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 7947
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7948
			if not movingOut then -- 7948
				nx = a.x -- 7950
			end -- 7950
		end -- 7950
	end -- 7950
	a.x = nx -- 7954
	if self.room.depthZones ~= nil then -- 7954
		local road = depthBoundsForRoomAt(self.room, a.x) -- 7956
		if road ~= nil then -- 7956
			if a.depth < road.min then -- 7956
				a.depth = road.min -- 7958
			end -- 7958
			if a.depth > road.max then -- 7958
				a.depth = road.max -- 7959
			end -- 7959
		end -- 7959
	end -- 7959
end -- 7903
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7965
	local gMul = 1 -- 7966
	if usePlayerFeel == true then -- 7966
		if self.jumpCutActive and a.vy > 80 then -- 7966
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7970
		end -- 7970
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7970
			gMul = 0.8 -- 7973
		elseif not a.onGround and a.vy < -55 then -- 7973
			gMul = 1.24 -- 7975
		end -- 7975
	end -- 7975
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7978
	if a.vy < -900 then -- 7978
		a.vy = -900 -- 7980
	end -- 7980
	local ny = a.y + a.vy * dt -- 7982
	local half = a.w / 2 -- 7983
	if a.vy <= 0 then -- 7983
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7986
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7987
		local ground = self:groundAt( -- 7988
			a.x, -- 7988
			a.y + 0.5 + reach, -- 7988
			half, -- 7988
			a.depth, -- 7988
			crouchRise -- 7988
		) -- 7988
		if ny <= ground then -- 7988
			ny = ground -- 7990
			a.vy = 0 -- 7991
			a.onGround = true -- 7992
		else -- 7992
			a.onGround = false -- 7994
		end -- 7994
	else -- 7994
		a.onGround = false -- 7997
		local i = 0 -- 7998
		do -- 7998
			i = 0 -- 7999
			while i < #self.boxes do -- 7999
				do -- 7999
					local b = self.boxes[i + 1] -- 8000
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 8000
						goto __continue1387 -- 8002
					end -- 8002
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 8002
						goto __continue1387 -- 8005
					end -- 8005
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 8005
						goto __continue1387 -- 8008
					end -- 8008
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 8008
						ny = b.y0 - a.h -- 8011
						a.vy = 0 -- 8012
					end -- 8012
				end -- 8012
				::__continue1387:: -- 8012
				i = i + 1 -- 7999
			end -- 7999
		end -- 7999
	end -- 7999
	a.y = ny -- 8016
end -- 7965
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 8020
	if depth == nil then -- 8020
		depth = 0 -- 8020
	end -- 8020
	if crouchRise == nil then -- 8020
		crouchRise = 0 -- 8020
	end -- 8020
	local g = -9999 -- 8021
	local i = 0 -- 8022
	do -- 8022
		i = 0 -- 8023
		while i < #self.floors do -- 8023
			local f = self.floors[i + 1] -- 8024
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 8024
				g = f.y1 -- 8027
			end -- 8027
			i = i + 1 -- 8023
		end -- 8023
	end -- 8023
	do -- 8023
		i = 0 -- 8030
		while i < #self.boxes do -- 8030
			do -- 8030
				local b = self.boxes[i + 1] -- 8031
				if b.broken == true or b.hidden == true or b.soft == true then -- 8031
					goto __continue1397 -- 8033
				end -- 8033
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 8035
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 8035
					g = b.y1 -- 8038
				end -- 8038
			end -- 8038
			::__continue1397:: -- 8038
			i = i + 1 -- 8030
		end -- 8030
	end -- 8030
	return g -- 8041
end -- 8020
function Play.prototype.updateCamera(self, dt) -- 8044
	local p = self.player -- 8045
	local tx = p.x + p.facing * 30 -- 8046
	local ty = p.y + CAM_LOOK_UP -- 8047
	local k = math.min(1, CAM_FOLLOW * dt) -- 8048
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 8049
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 8050
end -- 8044
function Play.prototype.clampCamera(self, w, h) -- 8054
	local room = self.room -- 8055
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 8056
	local spanX = room.maxX - room.minX -- 8057
	if spanX <= halfW * 2 then -- 8057
		self.cam.x = (room.minX + room.maxX) / 2 -- 8059
	else -- 8059
		self.cam.x = math.max( -- 8061
			room.minX + halfW, -- 8061
			math.min(room.maxX - halfW, self.cam.x) -- 8061
		) -- 8061
	end -- 8061
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 8064
	local spanY = room.height -- 8065
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 8066
	if spanY <= halfH * 2 then -- 8066
		self.cam.y = camY -- 8068
	else -- 8068
		self.cam.y = math.max( -- 8070
			camY, -- 8070
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 8070
		) -- 8070
	end -- 8070
end -- 8054
function Play.prototype.flashSet(self, text, t) -- 8074
	self.flash = text -- 8075
	self.flashT = t -- 8076
end -- 8074
function Play.prototype.statusText(self) -- 8080
	local p = self.player -- 8081
	local parts = {} -- 8082
	local who = self.childMode and "小满" or "周戍" -- 8083
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 8084
	if self.room.key == "prologue" then -- 8084
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8087
		if self.phase == "prologue-wake" then -- 8087
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 8089
		elseif self.phase == "prologue-shadow" then -- 8089
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 8091
		elseif self.phase == "prologue-escape" then -- 8091
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 8093
		elseif self.phase == "prologue-hide" then -- 8093
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 8095
		elseif self.phase == "prologue-wait" then -- 8095
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 8097
		elseif self.phase == "prologue-give" then -- 8097
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 8099
		else -- 8099
			parts[#parts + 1] = "跟随" -- 8101
		end -- 8101
		if self.paused then -- 8101
			parts[#parts + 1] = "已暂停" -- 8104
		end -- 8104
		return table.concat(parts, " · ") -- 8106
	end -- 8106
	if self.room.key == "street" then -- 8106
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8109
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8110
		if self.paused then -- 8110
			parts[#parts + 1] = "已暂停" -- 8112
		end -- 8112
		return table.concat(parts, " · ") -- 8114
	end -- 8114
	if self.room.key == "gate" then -- 8114
		local ____temp_209 -- 8117
		if self.room.story == nil then -- 8117
			____temp_209 = nil -- 8117
		else -- 8117
			____temp_209 = self.room.story.gate -- 8117
		end -- 8117
		local g = ____temp_209 -- 8117
		if g ~= nil then -- 8117
			parts[#parts + 1] = self:gateLabel() -- 8119
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 8120
				0, -- 8121
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 8121
			))) .. " 秒" -- 8121
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 8122
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8123
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 8124
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 8125
			if self.gateFailCount > 0 then -- 8125
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 8127
			end -- 8127
			if self.flash ~= "" then -- 8127
				parts[#parts + 1] = self.flash -- 8130
			end -- 8130
		end -- 8130
		if self.paused then -- 8130
			parts[#parts + 1] = "已暂停" -- 8134
		end -- 8134
		return table.concat(parts, " · ") -- 8136
	end -- 8136
	if self.room.key == "xiaoman_journey" then -- 8136
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8139
		if p.x >= XIAOMAN_WORLD.towerApproachX or (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 8139
			if self.phase == "tower-wait" then -- 8139
				parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 8142
			elseif self.phase == "tower-knock" then -- 8142
				parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 8144
			elseif self.phase == "tower-enter" then -- 8144
				parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - XIAOMAN_WORLD.towerThresholdX + 0.5)) -- 8146
			elseif self.phase == "tower-desk" then -- 8146
				parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 8148
			elseif self.phase == "tower-given" then -- 8148
				parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 8150
			else -- 8150
				parts[#parts + 1] = "片尾" -- 8152
			end -- 8152
		elseif p.x >= XIAOMAN_WORLD.culvertX1 then -- 8152
			parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 8155
			parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 8156
		elseif p.x >= XIAOMAN_WORLD.outsideEndX then -- 8156
			parts[#parts + 1] = self.hasBottle and "有瓶" or (self.bottleFly ~= nil and "瓶在飞" or "空手") -- 8158
			parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 8159
			if self.passed then -- 8159
				parts[#parts + 1] = "已过桌" -- 8160
			end -- 8160
		else -- 8160
			parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 8162
			parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8163
		end -- 8163
		if self.paused then -- 8163
			parts[#parts + 1] = "已暂停" -- 8165
		end -- 8165
		return table.concat(parts, " · ") -- 8166
	end -- 8166
	if self.room.key == "forest" then -- 8166
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8169
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 8170
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 8171
		if self.caughtT > 0 then -- 8171
			parts[#parts + 1] = "复位中" -- 8173
		end -- 8173
		if self.paused then -- 8173
			parts[#parts + 1] = "已暂停" -- 8176
		end -- 8176
		return table.concat(parts, " · ") -- 8178
	end -- 8178
	if self.room.key == "tower" then -- 8178
		if self.phase == "tower-wait" then -- 8178
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 8182
		elseif self.phase == "tower-knock" then -- 8182
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 8184
		elseif self.phase == "tower-enter" then -- 8184
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 8186
		elseif self.phase == "tower-desk" then -- 8186
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 8188
		elseif self.phase == "tower-given" then -- 8188
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 8190
		else -- 8190
			parts[#parts + 1] = "片尾" -- 8192
		end -- 8192
		if self.paused then -- 8192
			parts[#parts + 1] = "已暂停" -- 8195
		end -- 8195
		return table.concat(parts, " · ") -- 8197
	end -- 8197
	if self.room.key == "village" then -- 8197
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8200
		if self.hasBottle then -- 8200
			parts[#parts + 1] = "有瓶" -- 8202
		elseif self.bottleFly ~= nil then -- 8202
			parts[#parts + 1] = "瓶在飞" -- 8204
		else -- 8204
			parts[#parts + 1] = "空手" -- 8206
		end -- 8206
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 8208
		if self.scavChase then -- 8208
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 8210
		end -- 8210
		if self.passed then -- 8210
			parts[#parts + 1] = "已过通行线" -- 8213
		end -- 8213
		if self.paused then -- 8213
			parts[#parts + 1] = "已暂停" -- 8216
		end -- 8216
		return table.concat(parts, " · ") -- 8218
	end -- 8218
	local isChild = self.childMode -- 8221
	if isChild then -- 8221
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 8223
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 8224
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8225
	else -- 8225
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 8227
		if p.rollT > 0 then -- 8227
			parts[#parts + 1] = "翻滚中" -- 8229
		end -- 8229
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 8231
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 8232
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 8233
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 8234
	end -- 8234
	if self.checkpoint >= 0 then -- 8234
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 8237
	end -- 8237
	if self.paused then -- 8237
		parts[#parts + 1] = "已暂停" -- 8240
	end -- 8240
	return table.concat(parts, " · ") -- 8242
end -- 8080
function Play.prototype.aliveEnemies(self) -- 8246
	local n = 0 -- 8247
	local i = 0 -- 8248
	do -- 8248
		i = 0 -- 8249
		while i < #self.enemies do -- 8249
			if self.enemies[i + 1].alive then -- 8249
				n = n + 1 -- 8251
			end -- 8251
			i = i + 1 -- 8249
		end -- 8249
	end -- 8249
	return n -- 8254
end -- 8246
function Play.prototype.threatened(self) -- 8259
	do -- 8259
		local i = 0 -- 8260
		while i < #self.enemies do -- 8260
			local e = self.enemies[i + 1] -- 8261
			if e.alive and e.warnT > 0 then -- 8261
				return true -- 8263
			end -- 8263
			i = i + 1 -- 8260
		end -- 8260
	end -- 8260
	return false -- 8266
end -- 8259
function Play.prototype.gateSecondsLeft(self) -- 8269
	local ____temp_210 -- 8270
	if self.room.story == nil then -- 8270
		____temp_210 = nil -- 8270
	else -- 8270
		____temp_210 = self.room.story.gate -- 8270
	end -- 8270
	local g = ____temp_210 -- 8270
	if g == nil then -- 8270
		return 0 -- 8272
	end -- 8272
	return math.max( -- 8274
		0, -- 8274
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 8274
	) -- 8274
end -- 8269
function Play.prototype.gateLabel(self) -- 8277
	if self.phase == "gate-idle" then -- 8277
		return "待就位" -- 8279
	end -- 8279
	if self.phase == "gate-hold" then -- 8279
		return "守点中" -- 8282
	end -- 8282
	if self.phase == "gate-send" then -- 8282
		return "送别" -- 8285
	end -- 8285
	if self.phase == "gate-farewell" then -- 8285
		return "嘱咐 " .. tostring(self.phaseTick) -- 8288
	end -- 8288
	if self.phase == "gate-count" then -- 8288
		return "数数 " .. tostring(self.countTick) -- 8291
	end -- 8291
	return "她走" -- 8293
end -- 8277
function Play.prototype.dogLabel(self) -- 8297
	if self.dogState == "ear" then -- 8297
		return "转耳" -- 8299
	end -- 8299
	if self.dogState == "chase" then -- 8299
		return "追" -- 8302
	end -- 8302
	if self.dogState == "sniff" then -- 8302
		return "停" -- 8305
	end -- 8305
	if self.dogState == "back" then -- 8305
		return "回线" -- 8308
	end -- 8308
	return "巡逻" -- 8310
end -- 8297
function Play.prototype.doorXOf(self) -- 8313
	local ____temp_211 -- 8314
	if self.room.story == nil then -- 8314
		____temp_211 = nil -- 8314
	else -- 8314
		____temp_211 = self.room.story.tower -- 8314
	end -- 8314
	local t = ____temp_211 -- 8314
	return t == nil and 0 or t.doorX -- 8315
end -- 8313
function Play.prototype.scavLabel(self) -- 8319
	if self.scavState == "chase" then -- 8319
		return "追" -- 8321
	end -- 8321
	if self.scavState == "disengage" then -- 8321
		return "张望" -- 8324
	end -- 8324
	if self.scavState == "turn" then -- 8324
		return "转头" -- 8327
	end -- 8327
	if self.scavState == "walk" then -- 8327
		return "赶来" -- 8330
	end -- 8330
	if self.scavState == "stall" then -- 8330
		return "停住" -- 8333
	end -- 8333
	if self.scavState == "back" then -- 8333
		return "回位" -- 8336
	end -- 8336
	return "巡逻" -- 8338
end -- 8319
function Play.prototype.hintText(self) -- 8342
	if self.paused then -- 8342
		return "Esc 继续 · R 重置" -- 8344
	end -- 8344
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 8344
		if self:threatened() then -- 8344
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 8350
		end -- 8350
		if self.coverHug then -- 8350
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 8353
		end -- 8353
		if self.coverNear then -- 8353
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 8356
		end -- 8356
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 8358
	end -- 8358
	if self.flash ~= "" then -- 8358
		return self.flash -- 8361
	end -- 8361
	if self.room.key == "prologue" then -- 8361
		if self.phase == "prologue-wake" then -- 8361
			return "父亲在门外唤 · 小满睁眼" -- 8365
		end -- 8365
		if self.phase == "prologue-shadow" then -- 8365
			return "墙上两道人影 · 碗滚到脚边" -- 8368
		end -- 8368
		if self.phase == "prologue-escape" then -- 8368
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 8371
		end -- 8371
		if self.phase == "prologue-hide" then -- 8371
			return "柜门合上 · 屏住呼吸" -- 8374
		end -- 8374
		if self.phase == "prologue-wait" then -- 8374
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 8377
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 8378
		end -- 8378
		if self.phase == "prologue-give" then -- 8378
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 8381
		end -- 8381
		return "她跟着你了 · 两人一起走到门口 680" -- 8383
	end -- 8383
	if self.room.key == "street" then -- 8383
		if self:aliveEnemies() > 0 then -- 8383
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 8387
		end -- 8387
		return "清完了 · 两人一起走到右边检查站入口 900" -- 8389
	end -- 8389
	if self.room.key == "gate" then -- 8389
		local ____temp_212 -- 8392
		if self.room.story == nil then -- 8392
			____temp_212 = nil -- 8392
		else -- 8392
			____temp_212 = self.room.story.gate -- 8392
		end -- 8392
		local g = ____temp_212 -- 8392
		if g ~= nil then -- 8392
			if self.phase == "gate-idle" then -- 8392
				if self.gateNeedConfirm then -- 8392
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 8396
				end -- 8396
				if self:isGatePartnerReady() then -- 8396
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 8401
				end -- 8401
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 8405
			end -- 8405
			if self.phase == "gate-hold" then -- 8405
				if self.coveredFlash > 0 then -- 8405
					return "掩体挡下了这一枪 · 别露头" -- 8409
				end -- 8409
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 8411
			end -- 8411
			if self.phase == "gate-send" then -- 8411
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 8414
			end -- 8414
			if self.phase == "gate-farewell" then -- 8414
				return "城门送别 · 嘱咐她慢慢数到二十" -- 8417
			end -- 8417
			if self.phase == "gate-count" then -- 8417
				if self.countTick >= ____exports.GATE_COUNT_END then -- 8417
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 8421
				end -- 8421
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 8423
			end -- 8423
			return "她自己走 · 向右走出城门" -- 8425
		end -- 8425
	end -- 8425
	if self.room.key == "xiaoman_journey" then -- 8425
		local px = self.player.x -- 8429
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(self.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 8429
			if self.phase == "tower-wait" then -- 8429
				return "走到北塔门前点一次 E 敲两下" -- 8431
			end -- 8431
			if self.phase == "tower-knock" then -- 8431
				return "敲两下 · 等守卒开门" -- 8432
			end -- 8432
			if self.phase == "tower-enter" then -- 8432
				return "跨过门槛走进值夜室" -- 8433
			end -- 8433
			if self.phase == "tower-desk" then -- 8433
				return "走到值夜桌前长按 E 交出红布袋、铜腰牌与纸条" -- 8434
			end -- 8434
			if self.phase == "tower-given" then -- 8434
				return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 8435
			end -- 8435
			return "片尾 · 点 E 再玩一次，回到序章" -- 8436
		end -- 8436
		if px >= XIAOMAN_WORLD.culvertX1 then -- 8436
			if self.dogState == "chase" then -- 8436
				return "狗在追 · 蹲进树根窄洞或高草丛，或过溪上山道甩开" -- 8439
			end -- 8439
			if self.dogState == "ear" then -- 8439
				return "狗转耳朵了 · 停下或蹲下别出声" -- 8440
			end -- 8440
			if px >= XIAOMAN_WORLD.forestCreekX0 then -- 8440
				return "沿青石山道一直往右走，北塔亮着暖灯" -- 8441
			end -- 8441
			return "草后等、Shift 慢走、Ctrl 蹲 · 穿过夜林到溪湾" -- 8442
		end -- 8442
		if px >= XIAOMAN_WORLD.outsideEndX then -- 8442
			if self.bottleFly ~= nil then -- 8442
				return "等瓶子落地 · 触地才发声" -- 8445
			end -- 8445
			if self.hasBottle then -- 8445
				return "按住 F 瞄，准星圈就是落点，松手投往右侧铁盆或砖地" -- 8446
			end -- 8446
			if self.passed then -- 8446
				return "右院墙底砖拱暗渠 · 蹲下贴右钻进北塔密林" -- 8447
			end -- 8447
			return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过木桌" -- 8448
		end -- 8448
		if self.focusCart then -- 8448
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 8450
		end -- 8450
		if not self.cartDocked then -- 8450
			return "上石阶拉动红布车入窝，再下阶蹲过低拱" -- 8451
		end -- 8451
		return "车已入窝 · 蹲过低拱，翻过墙根双阶进荒村" -- 8452
	end -- 8452
	if self.room.key == "forest" then -- 8452
		if self.dogState == "chase" then -- 8452
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 8456
		end -- 8456
		if self.dogState == "ear" then -- 8456
			return "狗转耳朵了 · 停下或蹲下别出声" -- 8459
		end -- 8459
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 8461
	end -- 8461
	if self.room.key == "tower" then -- 8461
		if self.phase == "tower-wait" then -- 8461
			return "走到门前 445 点一次 E 敲两下" -- 8465
		end -- 8465
		if self.phase == "tower-knock" then -- 8465
			return "敲两下 · 等门开" -- 8468
		end -- 8468
		if self.phase == "tower-given" then -- 8468
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 8471
		end -- 8471
		return "片尾 · 点 E 再玩一次，回到序章" -- 8473
	end -- 8473
	if self.room.key == "village" then -- 8473
		if self.bottleFly ~= nil then -- 8473
			return "等瓶子落地 · 触地才发声" -- 8477
		end -- 8477
		if self.hasBottle then -- 8477
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 8480
		end -- 8480
		if self.passed then -- 8480
			return "右侧暗渠口 · 蹲下向后墙走" -- 8483
		end -- 8483
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 8485
	end -- 8485
	if self.room.key == "outside" then -- 8485
		if self.focusCart then -- 8485
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 8489
		end -- 8489
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 8491
	end -- 8491
	if self.escort.state == "frozen" then -- 8491
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 8491
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 8495
		end -- 8495
		return "小满吓住了 · 走过去，靠近再点 E" -- 8497
	end -- 8497
	if self.escort.state == "calming" then -- 8497
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 8500
	end -- 8500
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 8502
end -- 8342
__TS__SetDescriptor( -- 8342
	Play.prototype, -- 8342
	"paused", -- 8342
	{ -- 8342
		get = function(self) -- 8342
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