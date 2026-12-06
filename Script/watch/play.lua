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
local ____dialogues = require("Script.watch.dialogues") -- 36
local INTERACTIVE_STORY_SEQUENCES = ____dialogues.INTERACTIVE_STORY_SEQUENCES -- 36
local ____npc_nav = require("Script.watch.npc_nav") -- 37
local createNavState = ____npc_nav.createNavState -- 38
local hasFullWidthBarrierBetween = ____npc_nav.hasFullWidthBarrierBetween -- 38
local moveNpcDepth = ____npc_nav.moveNpcDepth -- 39
local moveNpcX = ____npc_nav.moveNpcX -- 39
local projectSafeTarget = ____npc_nav.projectSafeTarget -- 39
local resetNavState = ____npc_nav.resetNavState -- 39
local stepNpcNav25D = ____npc_nav.stepNpcNav25D -- 39
function makeActor(room, index) -- 8011
	local sp = room.spawns -- 8012
	if index < 0 or index >= #sp then -- 8012
		return { -- 8014
			x = 0, -- 8014
			y = 0, -- 8014
			depth = 0, -- 8014
			depthSpeed = 0, -- 8014
			vx = 0, -- 8014
			vy = 0, -- 8014
			w = CHILD_W, -- 8014
			h = CHILD_H, -- 8014
			onGround = true, -- 8014
			facing = 1, -- 8014
			crouch = false, -- 8014
			rollT = 0, -- 8014
			covered = false, -- 8014
			alive = false -- 8014
		} -- 8014
	end -- 8014
	local s = sp[index + 1] -- 8016
	local child = s.h < SOLDIER_H -- 8017
	local ground = room.depth -- 8018
	local depth = ground == nil and 0 or math.max( -- 8019
		ground.min, -- 8019
		math.min(ground.max, s.depth or 0) -- 8019
	) -- 8019
	return { -- 8020
		x = s.x, -- 8021
		y = s.y, -- 8021
		depth = depth, -- 8021
		depthSpeed = 0, -- 8021
		vx = 0, -- 8021
		vy = 0, -- 8021
		w = child and CHILD_W or SOLDIER_W, -- 8022
		h = child and CHILD_H or SOLDIER_H, -- 8023
		onGround = true, -- 8024
		facing = 1, -- 8024
		crouch = false, -- 8024
		rollT = 0, -- 8024
		covered = false, -- 8024
		alive = true -- 8024
	} -- 8024
end -- 8024
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 8029
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 8030
end -- 8029
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 8037
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 8038
end -- 8037
function rayInterval(origin, direction, min, max) -- 8045
	if direction == 0 then -- 8045
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 8047
	end -- 8047
	local a = (min - origin) / direction -- 8049
	local b = (max - origin) / direction -- 8050
	return { -- 8051
		min = math.min(a, b), -- 8051
		max = math.max(a, b) -- 8051
	} -- 8051
end -- 8051
function hitBox(ray, box) -- 8055
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 8056
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 8057
	local enter = math.max(0, x.min, y.min) -- 8058
	local leave = math.min(99999, x.max, y.max) -- 8059
	if box.depth ~= nil then -- 8059
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 8061
		enter = math.max(enter, depth.min) -- 8062
		leave = math.min(leave, depth.max) -- 8063
	end -- 8063
	return leave >= enter and enter or -1 -- 8065
end -- 8065
____exports.STEP = STEP -- 43
____exports.GRAVITY = 1000 -- 44
____exports.GATE_COUNT_END = 1440 -- 45
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 47
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 49
____exports.TOWER_CONFIRM_TICKS = 480 -- 50
local TOWER_REPLY_TICK = 12 -- 51
local TOWER_NAME_TICK = 60 -- 52
local TOWER_REGISTER_TICKS = 180 -- 53
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 55
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 57
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 61
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 63
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 65
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 67
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 69
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 71
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 73
function ____exports.gateCountAtTick(tick) -- 75
	if tick >= ____exports.GATE_COUNT_END then -- 75
		return 20 -- 76
	end -- 76
	if tick >= 1260 then -- 76
		return 19 -- 77
	end -- 77
	if tick >= 1080 then -- 77
		return 18 -- 78
	end -- 78
	if tick >= 480 then -- 78
		return 11 + math.floor((tick - 480) * 7 / 600) -- 79
	end -- 79
	return 1 + math.floor(math.max(0, tick) / 48) -- 80
end -- 75
____exports.BOTTLE_FLY_TIME = 0.62 -- 90
CHILD_W = 28 -- 165
CHILD_H = 56 -- 166
local CHILD_CROUCH_H = 34 -- 167
local CHILD_SPEED = 160 -- 168
local CHILD_SLOW = 80 -- 169
local CHILD_JUMP = 320 -- 170
SOLDIER_W = 30 -- 173
SOLDIER_H = 88 -- 174
local SOLDIER_SPEED = 264 -- 175
local ROLL_TIME = 0.35 -- 176
local ROLL_SPEED = 280 -- 177
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 179
local LEDGE_RISE = 60 -- 180
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 183
____exports.LOGIC_H = 180 -- 184
____exports.UNITS_PER_PX = 2 -- 185
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 187
local CAM_FOLLOW = 9 -- 188
local CAM_LOOK_UP = 46 -- 189
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 192
--- 握把触发半径。
____exports.CART_REACH = 70 -- 194
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 197
local WARN_TICKS = 36 -- 198
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 200
local CONSUMABLE_CAP = 1 -- 201
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 203
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 205
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 207
local FIRE_COOLDOWN = 150 -- 208
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 210
local ENEMY_RANGE = 760 -- 211
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 213
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 215
local DEPTH_SPEED_RATIO = 0.55 -- 216
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 218
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 219
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 320
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 321
	if zoom < 1 then -- 321
		zoom = 1 -- 323
	end -- 323
	return { -- 325
		zoom = zoom, -- 326
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 327
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 328
	} -- 328
end -- 320
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 351
	if key == "prologue" or key == "city_night" then -- 351
		return "prologue-wait" -- 355
	end -- 355
	if key == "street" then -- 355
		return "street-run" -- 358
	end -- 358
	if key == "gate" then -- 358
		return "gate-idle" -- 361
	end -- 361
	if key == "gatepath" then -- 361
		return "gatepath-start" -- 364
	end -- 364
	if key == "forest" then -- 364
		return "forest-run" -- 367
	end -- 367
	if key == "tower" then -- 367
		return "tower-wait" -- 370
	end -- 370
	if key == "museum" then -- 370
		return "museum-cabinet" -- 373
	end -- 373
	return "run" -- 375
end -- 351
____exports.Play = __TS__Class() -- 378
local Play = ____exports.Play -- 378
Play.name = "Play" -- 378
function Play.prototype.____constructor(self, room, resume, run) -- 828
	self.enemies = {} -- 383
	self.boxes = {} -- 384
	self.floors = {} -- 385
	self.checkpoint = -1 -- 387
	self.flash = "" -- 389
	self.flashT = 0 -- 390
	self.traceT = 0 -- 393
	self.focusCart = false -- 395
	self.knocks = 0 -- 397
	self.knockT = 0 -- 398
	self.cartAxle = 0 -- 402
	self.cartDocked = false -- 404
	self.gripping = false -- 406
	self.gateOpen = false -- 408
	self.calmConsumed = false -- 410
	self.craftT = 0 -- 412
	self.nextDangerId = 1 -- 414
	self.wantRoom = "" -- 416
	self.carryCartAxle = -1 -- 418
	self.carryCartDocked = false -- 419
	self.checkpointCartAxle = -1 -- 421
	self.hasBottle = false -- 425
	self.bottleLandX = -1 -- 429
	self.bottleLandDepth = 0 -- 430
	self.bottleLandSurface = "brick" -- 431
	self.bottleTargetX = -1 -- 432
	self.bottleTargetY = 0 -- 433
	self.bottleLandT = 0 -- 434
	self.aimHold = 0 -- 436
	self.bottleAimCancelLatch = false -- 438
	self.redCartMemoryT = 0 -- 440
	self.footHintT = 0 -- 442
	self.ditchHinted = false -- 444
	self.forestPath = "" -- 446
	self.waterSeen = false -- 448
	self.scavStallBonus = 0 -- 450
	self.intentGateReunionHold = false -- 452
	self.pendingMuseumIntentTarget = "" -- 454
	self.scavX = 0 -- 456
	self.scavDepth = SCAVENGER_DEPTH -- 457
	self.scavVx = 0 -- 458
	self.scavDepthSpeed = 0 -- 459
	self.scavDir = 1 -- 460
	self.scavState = "patrol" -- 461
	self.scavT = 0 -- 462
	self.scavTargetX = 0 -- 463
	self.scavTargetDepth = SCAVENGER_DEPTH -- 464
	self.partnerNav = createNavState() -- 466
	self.scavNav = createNavState() -- 467
	self.dogNav = createNavState() -- 468
	self.partnerFollowFacing = 1 -- 470
	self.partnerFacingHold = 0 -- 471
	self.passed = false -- 473
	self.childMode = false -- 477
	self.phase = "" -- 479
	self.phaseTick = 0 -- 481
	self.gateTick = 0 -- 483
	self.countTick = 0 -- 485
	self.countArmed = false -- 487
	self.countPrevMove = 0 -- 489
	self.caughtT = 0 -- 491
	self.hp = 3 -- 493
	self.maxHp = 3 -- 494
	self.invulnT = 0 -- 500
	self.partnerStuck = 0 -- 502
	self.partnerLaneIdx = 0 -- 504
	self.partnerLaneHold = 0 -- 505
	self.coveredFlash = 0 -- 507
	self.coverHug = false -- 509
	self.coverNear = false -- 511
	self.coverEntity = "" -- 513
	self.coverBlocking = false -- 515
	self.gateNeedConfirm = false -- 517
	self.gateRestartArmed = true -- 519
	self.bottleAimX = -1 -- 521
	self.bottleAimY = 0 -- 522
	self.bottleAimDepth = 0 -- 523
	self.bottleSurfaceY = -1 -- 527
	self.bottleLandY = 0 -- 529
	self.events = {} -- 531
	self.eventSeq = 0 -- 533
	self.dogX = 0 -- 535
	self.dogDepth = DOG_DEPTH -- 536
	self.dogVx = 0 -- 537
	self.dogDepthSpeed = 0 -- 538
	self.dogDir = 1 -- 539
	self.dogState = "patrol" -- 540
	self.dogT = 0 -- 541
	self.dogTargetX = 0 -- 542
	self.dogTargetDepth = DOG_DEPTH -- 543
	self.inBrushCover = false -- 545
	self.scavSee = 0 -- 547
	self.scavChase = false -- 548
	self.gateSpawned = 0 -- 550
	self.gateFailCount = 0 -- 552
	self.isCampaign = false -- 556
	self.archiveDirty = false -- 564
	self.sessionDirty = false -- 566
	self.restartStory = false -- 568
	self.wellOpen = false -- 570
	self.wellX = 430 -- 572
	self.wellTaken = false -- 574
	self.museumReturn = false -- 576
	self.endingLines = {"", ""} -- 578
	self.towerDoorOpen = false -- 580
	self.towerHanded = false -- 581
	self.deskHold = 0 -- 582
	self.towerEndMustRelease = false -- 584
	self.storyDialogEnabled = false -- 586
	self.storyDialogKey = "" -- 587
	self.storyDialogIds = {} -- 588
	self.storyDialogIdx = 0 -- 589
	self.storyDialogElapsed = 0 -- 590
	self.storyDialogJustClosedT = 0 -- 591
	self.storyDialogCompleted = {} -- 592
	self.cityZone = 0 -- 594
	self.northCarryDone = false -- 596
	self.northBenchRestDone = false -- 597
	self.equippedWeapon = "standard_gun" -- 693
	self.craftBench = { -- 695
		active = false, -- 696
		firstCraftDone = false, -- 697
		justCraftedTimer = 0, -- 698
		inventory = {}, -- 699
		recipes = {}, -- 700
		equippedWeapon = "standard_gun" -- 701
	} -- 701
	self.handledCraftRequests = {} -- 704
	self.benchReach = 48 -- 706
	self.pickups = {} -- 710
	self.rejectedPickupsInReach = {} -- 711
	self.reloadT = 0 -- 713
	self.objectiveDone = false -- 717
	self.hint = "" -- 719
	self.roomStartTick = 0 -- 721
	self.cartHitT = 0 -- 723
	self.cartExposed = false -- 724
	self.storyRoute = "" -- 728
	self.storySettled = false -- 730
	self.hpAtGate = -1 -- 732
	self.maxHpAtGate = -1 -- 733
	self.gatePreviewHp = 0 -- 735
	self.gateCountDoneEmitted = false -- 737
	self.gateBarrierFlashCd = 0 -- 739
	self.handTicks = 0 -- 741
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 743
	self.handArmed = false -- 745
	self.handDone = false -- 747
	self.lineSaid = false -- 748
	self.tied = false -- 750
	self.pathDone = false -- 752
	self.carryOn = false -- 754
	self.escortDone = false -- 756
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 760
	self.escapeRemaining = 0 -- 762
	self.escapeRetryCount = 0 -- 764
	self.introTick = 0 -- 766
	self.reloadOpen = false -- 770
	self.reloadAnswerTicks = 0 -- 772
	self.reloadWorldTicks = 0 -- 774
	self.reloadPath = {RELOAD_START} -- 776
	self.reloadPendingEffect = "" -- 778
	self.reloadTryCount = 0 -- 780
	self.talentModalActive = false -- 783
	self.useEscortDeathSummary = false -- 784
	self.escortFailed = false -- 785
	self.escortFailedTicks = 0 -- 786
	self.escortSummary = nil -- 787
	self.fieldWedgeSeq = 0 -- 795
	self.coyoteT = 0 -- 798
	self.jumpBufT = 0 -- 799
	self.bufferedJumpReleased = false -- 800
	self.playerJumped = false -- 801
	self.jumpCutActive = false -- 802
	self.isPaused = false -- 804
	self.ticks = 0 -- 811
	self.view = {zoom = 1, ox = 0, oy = 0} -- 813
	self.ox = 0 -- 815
	self.aimX = 0 -- 817
	self.aimY = 0 -- 818
	self.viewW = 0 -- 820
	self.viewH = 0 -- 821
	self.ox = room.originX -- 830
	self.room = withOrigin(room) -- 831
	local wr = self.room -- 832
	self.run = run or createRun() -- 833
	self.inventory = self.run.inventory -- 834
	self.archive = self.run.archive -- 835
	local story = self.run.story -- 836
	local savedEq = story.equippedWeapon -- 837
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 837
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 839
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 839
		self.equippedWeapon = savedEq -- 841
	else -- 841
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 843
	end -- 843
	self.isCampaign = wr.campaign ~= nil -- 845
	self.storyDialogEnabled = (wr.key == "city_night" or wr.key == "north_road") and self.run.source ~= "debug" -- 846
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 847
	self:buildWorld() -- 848
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 851
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 853
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 854
	local soloRoom = wr.key == "museum" -- 856
	if wr.key == "city_night" then -- 856
		self.player = { -- 858
			x = wr.minX + 80, -- 859
			y = 0, -- 859
			depth = 0, -- 859
			depthSpeed = 0, -- 859
			vx = 0, -- 859
			vy = 0, -- 859
			w = SOLDIER_W, -- 860
			h = SOLDIER_H, -- 860
			onGround = true, -- 860
			facing = 1, -- 860
			crouch = false, -- 860
			rollT = 0, -- 860
			covered = false, -- 860
			alive = true -- 860
		} -- 860
		self.partner = { -- 862
			x = wr.minX + 300, -- 863
			y = 0, -- 863
			depth = 0, -- 863
			depthSpeed = 0, -- 863
			vx = 0, -- 863
			vy = 0, -- 863
			w = CHILD_W, -- 864
			h = CHILD_H, -- 864
			onGround = true, -- 864
			facing = 1, -- 864
			crouch = true, -- 864
			rollT = 0, -- 864
			covered = false, -- 864
			alive = true -- 864
		} -- 864
	else -- 864
		local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 867
		local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 868
		self.player = makeActor(wr, playerIdx) -- 869
		self.partner = makeActor(wr, partnerIdx) -- 870
	end -- 870
	self.phase = phaseOf(wr.key) -- 872
	if soloRoom then -- 872
		if self.run.source == "chapter" then -- 872
			self.phase = "museum-cabinet" -- 876
		else -- 876
			local mp = self.archive.museumPhase -- 879
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 880
		end -- 880
	end -- 880
	if wr.story ~= nil then -- 880
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 887
	end -- 887
	self.dogDepth = DOG_DEPTH -- 889
	self.dogTargetDepth = DOG_DEPTH -- 890
	self.cam.x = self.player.x -- 891
	self.cam.y = self.player.y + CAM_LOOK_UP -- 892
	self.cartAxle = wr.cart.startX -- 893
	self.escort = __TS__New( -- 894
		Escort, -- 894
		safeAnchorX(wr.marks) -- 894
	) -- 894
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 895
	self.scavDepth = SCAVENGER_DEPTH -- 896
	self.scavTargetDepth = SCAVENGER_DEPTH -- 897
	if self.isCampaign then -- 897
		self:setupCampaign() -- 899
	else -- 899
		self:buildEnemies() -- 901
		if wr.key == "city_night" then -- 901
			self:setupCityNightProps() -- 903
		end -- 903
	end -- 903
	if resume ~= nil and resume.checkpoint > 0 then -- 903
		self.checkpoint = resume.checkpoint -- 908
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 908
			self.cartAxle = self.room.cart.endX -- 910
			self.cartDocked = true -- 911
			self.player.x = self.ox + 380 -- 914
			self.player.y = 0 -- 915
			self.player.vy = 0 -- 916
			self.player.onGround = true -- 917
			self.cam.x = self.player.x -- 918
			self.cam.y = self.player.y + CAM_LOOK_UP -- 919
		end -- 919
	end -- 919
	self:restoreStory() -- 922
	if wr.key == "tutorial" then -- 922
		self.tutorialDirector = __TS__New(TutorialDirector) -- 924
		self.tutorialDirector:init(self) -- 925
	end -- 925
end -- 828
function Play.prototype.isPrologueLike(self) -- 599
	return self.room.key == "prologue" or self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 -- 600
end -- 599
function Play.prototype.isCityExplore(self) -- 604
	return self.room.key == "city_night" and self.phase == "city-explore" -- 605
end -- 604
function Play.prototype.isGateLike(self) -- 608
	return self.room.key == "gate" or self.room.key == "city_night" and (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 -- 609
end -- 608
function Play.prototype.isStoryDialogActive(self) -- 613
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 614
end -- 613
function Play.prototype.getCurrentStoryDialogId(self) -- 617
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 618
end -- 617
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 621
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 621
		return false -- 623
	end -- 623
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 623
		self.storyDialogCompleted[seqKey] = true -- 626
		return false -- 627
	end -- 627
	self.storyDialogKey = seqKey -- 629
	self.storyDialogIds = __TS__ArraySlice(ids) -- 630
	self.storyDialogIdx = 0 -- 631
	self.storyDialogElapsed = 0 -- 632
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 633
	return true -- 634
end -- 621
function Play.prototype.advanceStoryDialog(self) -- 637
	if not self:isStoryDialogActive() then -- 637
		return false -- 639
	end -- 639
	if self.storyDialogElapsed < 0.3 then -- 639
		return false -- 642
	end -- 642
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 644
	self.storyDialogElapsed = 0 -- 645
	if self.storyDialogIdx >= #self.storyDialogIds then -- 645
		local doneKey = self.storyDialogKey -- 647
		self.storyDialogCompleted[doneKey] = true -- 648
		self.storyDialogKey = "" -- 649
		self.storyDialogIds = {} -- 650
		self.storyDialogIdx = 0 -- 651
		self.storyDialogJustClosedT = 0.22 -- 652
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 653
		return true -- 654
	end -- 654
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 656
	return true -- 657
end -- 637
function Play.prototype.isNearTowerDoor(self) -- 661
	local ____opt_0 = self.room.story -- 661
	local t = ____opt_0 and ____opt_0.tower -- 662
	if self.room.key ~= "tower" or t == nil then -- 662
		return false -- 664
	end -- 664
	return math.abs(self.player.x - t.doorX) <= 50 and self.player.depth >= -108 and self.player.depth <= 68 -- 666
end -- 661
function Play.prototype.isNearTowerDesk(self) -- 672
	if self.room.key ~= "tower" then -- 672
		return false -- 674
	end -- 674
	local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 676
	return math.abs(self.player.x - deskX) <= 105 and math.abs(self.player.depth) <= 92 and self.player.y < 36 -- 677
end -- 672
function Play.prototype.towerEndReady(self) -- 683
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 684
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 685
end -- 683
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 930
	if self.childMode then -- 930
		self:swapToSoldier(x, partnerX) -- 932
		return -- 933
	end -- 933
	self.player.alive = true -- 935
	self.player.x = self.ox + x -- 936
	self.player.y = 0 -- 937
	self.player.depth = 0 -- 938
	self.player.vx = 0 -- 939
	self.player.vy = 0 -- 940
	self.player.onGround = true -- 941
	self.player.crouch = false -- 942
	self.player.h = SOLDIER_H -- 943
	self.player.facing = 1 -- 944
	self.partner.alive = true -- 945
	self.partner.x = self.ox + partnerX -- 946
	self.partner.y = 0 -- 947
	self.partner.depth = 0 -- 948
	self.partner.vx = 0 -- 949
	self.partner.vy = 0 -- 950
	self.partner.crouch = false -- 951
	self.partner.h = CHILD_H -- 952
	resetNavState(self.partnerNav) -- 953
	self.partnerFollowFacing = self.player.facing -- 954
	self.partnerFacingHold = 0 -- 955
	self.cam.x = self.player.x -- 956
end -- 930
function Play.prototype.enterTutorialChildStep(self, x) -- 960
	if not self.childMode then -- 960
		self:swapToChild(x) -- 962
		return -- 963
	end -- 963
	self.player.alive = true -- 965
	self.player.x = self.ox + x -- 966
	self.player.y = 0 -- 967
	self.player.depth = 0 -- 968
	self.player.vx = 0 -- 969
	self.player.vy = 0 -- 970
	self.player.onGround = true -- 971
	self.player.crouch = false -- 972
	self.player.h = CHILD_H -- 973
	self.player.facing = 1 -- 974
	self.cam.x = self.player.x -- 975
end -- 960
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 979
	local ____self_enemies_2 = self.enemies -- 979
	____self_enemies_2[#____self_enemies_2 + 1] = { -- 980
		x = self.ox + x, -- 981
		y = 0, -- 982
		depth = depth, -- 983
		w = 26, -- 984
		h = 84, -- 985
		alive = true, -- 986
		hitT = 0, -- 987
		warnT = 0, -- 988
		fireCd = kind == "gunner" and 45 or 999999, -- 989
		kind = kind -- 990
	} -- 990
end -- 979
function Play.prototype.recipeViews(self) -- 1004
	local out = {} -- 1005
	local i = 0 -- 1006
	do -- 1006
		i = 0 -- 1007
		while i < #CRAFT_RECIPES do -- 1007
			local r = CRAFT_RECIPES[i + 1] -- 1008
			local cost = {} -- 1009
			if r.cost.wood ~= nil then -- 1009
				cost.wood = r.cost.wood -- 1011
			end -- 1011
			if r.cost.bell ~= nil then -- 1011
				cost.bell = r.cost.bell -- 1014
			end -- 1014
			out[#out + 1] = { -- 1016
				id = r.id, -- 1017
				name = r.name, -- 1018
				desc = r.desc, -- 1019
				enhancedEffect = r.enhancedEffect, -- 1020
				cost = cost, -- 1021
				crafted = self.run.story.craftedWeapon == r.id -- 1022
			} -- 1022
			i = i + 1 -- 1007
		end -- 1007
	end -- 1007
	if self.archive.artifactOwned then -- 1007
		out[#out + 1] = { -- 1027
			id = ARTIFACT_WEAPON_ID, -- 1028
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 1029
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 1030
			enhancedEffect = "light", -- 1031
			cost = {}, -- 1032
			crafted = true -- 1033
		} -- 1033
	end -- 1033
	return out -- 1036
end -- 1004
function Play.prototype.syncCraftBench(self) -- 1040
	local view = self.craftBench -- 1041
	local inv = self.run.inventory -- 1042
	view.inventory = { -- 1043
		wood = inv.wood, -- 1043
		bell = inv.bell, -- 1043
		scrap = inv.scrap, -- 1043
		wedge = inv.wedge, -- 1043
		ammo = inv.ammo -- 1043
	} -- 1043
	view.recipes = self:recipeViews() -- 1044
	view.equippedWeapon = self.equippedWeapon -- 1045
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 1046
	if view.justCraftedTimer > 0 then -- 1046
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 1048
	end -- 1048
end -- 1040
function Play.prototype.inCraftBenchReach(self) -- 1052
	local x = self.player.x - self.room.minX -- 1053
	if self.craftBench.active or self.player.y >= 60 then -- 1053
		return false -- 1055
	end -- 1055
	if self.room.key == "escort3" then -- 1055
		return x >= 472 and x <= 710 -- 1058
	end -- 1058
	if self.room.key == "north_road" then -- 1058
		return x >= 2472 and x <= 2720 -- 1061
	end -- 1061
	return false -- 1063
end -- 1052
function Play.prototype.openCraftBench(self) -- 1067
	if self.room.key ~= "escort3" and self.room.key ~= "north_road" or self.craftBench.active then -- 1067
		return -- 1069
	end -- 1069
	self.jumpBufT = 0 -- 1071
	self.craftBench.active = true -- 1072
	self.carryOn = false -- 1073
	self.run.story.carry = false -- 1074
	self.player.vx = 0 -- 1075
	self.player.vy = 0 -- 1076
	self.craftBench.justCraftedTimer = 0 -- 1077
	self:syncCraftBench() -- 1078
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 1079
	self:log("开工台") -- 1080
	self:emit( -- 1081
		"benchOpen", -- 1081
		{ -- 1081
			recipes = __TS__ArrayMap( -- 1082
				self.craftBench.recipes, -- 1082
				function(____, r) return r.id end -- 1082
			), -- 1082
			inventory = self.craftBench.inventory, -- 1083
			carry = self.carryOn -- 1084
		} -- 1084
	) -- 1084
end -- 1067
function Play.prototype.closeCraftBench(self) -- 1089
	if not self.craftBench.active then -- 1089
		return -- 1091
	end -- 1091
	self.craftBench.active = false -- 1093
	self.craftBench.justCraftedTimer = 0 -- 1094
	self.carryOn = true -- 1095
	self.run.story.carry = true -- 1096
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 1097
	self:log("离站背起") -- 1098
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1099
	if (self.room.key == "escort3" or self.room.key == "north_road") and self.storyRoute == "soldier" then -- 1099
		self:triggerDeferredEscort3Draft() -- 1101
	end -- 1101
end -- 1089
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1106
	local key = self.room.key -- 1107
	if key ~= "escort3" and key ~= "north_road" or self.storyRoute ~= "soldier" or self.run.finished then -- 1107
		return false -- 1109
	end -- 1109
	if self.run.story.talents == nil then -- 1109
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1112
	end -- 1112
	local st = self.run.story.talents -- 1114
	if not st.deferred and st.room == key then -- 1114
		return false -- 1116
	end -- 1116
	draftTalentOffers(st, key, self.equippedWeapon) -- 1118
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1118
		self.jumpBufT = 0 -- 1120
		self.talentModalActive = true -- 1121
	end -- 1121
	self.sessionDirty = true -- 1123
	return #st.offers > 0 -- 1124
end -- 1106
function Play.prototype.openTalentDraft(self) -- 1128
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1128
		self.jumpBufT = 0 -- 1130
		self.talentModalActive = true -- 1131
	end -- 1131
end -- 1128
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1139
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1139
		return false -- 1141
	end -- 1141
	local recipe = findRecipe(recipeId) -- 1143
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1143
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1145
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1146
		return false -- 1147
	end -- 1147
	local missing = missingMaterials(self.run.inventory, recipe) -- 1149
	if #missing > 0 then -- 1149
		self:flashSet( -- 1151
			"缺料 · " .. table.concat(missing, " / "), -- 1151
			1.6 -- 1151
		) -- 1151
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1152
		return false -- 1153
	end -- 1153
	payMaterials(self.run.inventory, recipe) -- 1155
	self.handledCraftRequests[requestId] = true -- 1156
	self.run.story.craftedWeapon = recipe.id -- 1157
	self.run.story.equippedWeapon = recipe.id -- 1158
	self.equippedWeapon = recipe.id -- 1159
	self.sessionDirty = true -- 1160
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1161
	self.craftBench.firstCraftDone = true -- 1162
	self:syncCraftBench() -- 1163
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1164
	self:log("改制 " .. recipe.id) -- 1165
	self:emit("benchCraft", { -- 1166
		recipeId = recipe.id, -- 1167
		weapon = recipe.id, -- 1168
		effect = recipe.enhancedEffect, -- 1169
		wood = self.run.inventory.wood, -- 1170
		bell = self.run.inventory.bell -- 1171
	}) -- 1171
	return true -- 1173
end -- 1139
function Play.prototype.equipWeapon(self, weaponId) -- 1177
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1178
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1178
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1180
		return false -- 1181
	end -- 1181
	self.equippedWeapon = weaponId -- 1183
	self.run.story.equippedWeapon = weaponId -- 1184
	self.sessionDirty = true -- 1185
	self:syncCraftBench() -- 1186
	self:flashSet( -- 1187
		"已装备 " .. weaponNameOf(weaponId), -- 1187
		1 -- 1187
	) -- 1187
	self:emit("benchEquip", {weapon = weaponId}) -- 1188
	return true -- 1189
end -- 1177
function Play.prototype.toggleArtifactWeapon(self) -- 1193
	if not self.archive.artifactOwned or self.childMode then -- 1193
		return false -- 1195
	end -- 1195
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1195
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1198
		return self:equipWeapon(fallback) -- 1199
	end -- 1199
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1201
end -- 1193
function Play.prototype.exportSession(self) -- 1205
	self:syncStory() -- 1206
	local story = self.run.story -- 1207
	local inv = self.run.inventory -- 1208
	local taken = {} -- 1209
	for k in pairs(self.run.taken) do -- 1210
		if self.run.taken[k] == true then -- 1210
			taken[#taken + 1] = k -- 1212
		end -- 1212
	end -- 1212
	local segments = {} -- 1215
	for k in pairs(story.segments) do -- 1216
		if story.segments[k] == true then -- 1216
			segments[#segments + 1] = k -- 1218
		end -- 1218
	end -- 1218
	local props = {} -- 1221
	for k in pairs(self.run.props) do -- 1222
		local st = self.run.props[k] -- 1223
		if st ~= nil then -- 1223
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1225
		end -- 1225
	end -- 1225
	local talentRanks = {} -- 1234
	if story.talents ~= nil then -- 1234
		local ti = 0 -- 1236
		do -- 1236
			ti = 0 -- 1237
			while ti < #ALL_TALENTS do -- 1237
				local tid = ALL_TALENTS[ti + 1] -- 1238
				local rk = story.talents.ranks[tid] or 0 -- 1239
				if rk > 0 then -- 1239
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1241
				end -- 1241
				ti = ti + 1 -- 1237
			end -- 1237
		end -- 1237
	end -- 1237
	local ____temp_10 = self.escortFailed and "escort1" or self.room.key -- 1247
	local ____temp_11 = self.escortFailed and 0 or self.checkpoint -- 1248
	local ____self_run_seed_12 = self.run.seed -- 1249
	local ____story_route_13 = story.route -- 1250
	local ____story_hp_14 = story.hp -- 1251
	local ____story_maxHp_15 = story.maxHp -- 1252
	local ____story_hpAtGate_16 = story.hpAtGate -- 1253
	local ____story_maxHpAtGate_17 = story.maxHpAtGate -- 1254
	local ____story_settled_18 = story.settled -- 1255
	local ____self_phase_19 = self.phase -- 1256
	local ____story_countTick_20 = story.countTick -- 1257
	local ____story_phaseTick_21 = story.phaseTick -- 1258
	local ____story_handTicks_22 = story.handTicks -- 1259
	local ____story_handDone_23 = story.handDone -- 1260
	local ____story_lineSaid_24 = story.lineSaid -- 1261
	local ____story_tied_25 = story.tied -- 1262
	local ____story_carry_26 = story.carry -- 1263
	local ____story_escortDone_27 = story.escortDone -- 1264
	local ____story_craftedWeapon_28 = story.craftedWeapon -- 1265
	local ____self_equippedWeapon_29 = self.equippedWeapon -- 1266
	local ____inv_wood_30 = inv.wood -- 1267
	local ____inv_bell_31 = inv.bell -- 1268
	local ____inv_scrap_32 = inv.scrap -- 1269
	local ____inv_wedge_33 = inv.wedge -- 1270
	local ____inv_ammo_34 = inv.ammo -- 1271
	local ____inv_shield_35 = inv.shield -- 1272
	local ____inv_pass_36 = inv.pass -- 1273
	local ____inv_quickbelt_37 = inv.quickbelt -- 1274
	local ____taken_38 = taken -- 1275
	local ____segments_39 = segments -- 1276
	local ____self_cartAxle_40 = self.cartAxle -- 1277
	local ____self_cartDocked_41 = self.cartDocked -- 1278
	local ____self_run_route_42 = self.run.route -- 1279
	local ____self_run_joined_43 = self.run.joined -- 1280
	local ____self_run_c1Latch_44 = self.run.c1Latch -- 1281
	local ____self_run_c2Latch_45 = self.run.c2Latch -- 1282
	local ____temp_46 = story.talents ~= nil and story.talents.randomState or 0 -- 1283
	local ____temp_47 = story.talents ~= nil and story.talents.room or "" -- 1284
	local ____temp_48 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1285
	local ____talentRanks_49 = talentRanks -- 1286
	local ____temp_50 = story.talents ~= nil and story.talents.attempt or 1 -- 1287
	local ____temp_51 = story.talents ~= nil and story.talents.variant or 0 -- 1288
	local ____temp_3 -- 1289
	if story.talents ~= nil then -- 1289
		____temp_3 = story.talents.deferred -- 1289
	else -- 1289
		____temp_3 = false -- 1289
	end -- 1289
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1290
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1291
	local ____temp_54 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1292
	local ____temp_55 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1293
	local ____props_56 = props -- 1294
	local ____table_escortFailed_4 -- 1295
	if self.escortFailed then -- 1295
		____table_escortFailed_4 = nil -- 1295
	else -- 1295
		____table_escortFailed_4 = self.player.x -- 1295
	end -- 1295
	local ____table_escortFailed_5 -- 1296
	if self.escortFailed then -- 1296
		____table_escortFailed_5 = nil -- 1296
	else -- 1296
		____table_escortFailed_5 = self.player.y -- 1296
	end -- 1296
	local ____table_escortFailed_6 -- 1297
	if self.escortFailed then -- 1297
		____table_escortFailed_6 = nil -- 1297
	else -- 1297
		____table_escortFailed_6 = self.player.depth -- 1297
	end -- 1297
	local ____temp_7 -- 1298
	if self.escortFailed or not self.partner.alive then -- 1298
		____temp_7 = nil -- 1298
	else -- 1298
		____temp_7 = self.partner.x -- 1298
	end -- 1298
	local ____temp_8 -- 1299
	if self.escortFailed or not self.partner.alive then -- 1299
		____temp_8 = nil -- 1299
	else -- 1299
		____temp_8 = self.partner.y -- 1299
	end -- 1299
	local ____temp_9 -- 1300
	if self.escortFailed or not self.partner.alive then -- 1300
		____temp_9 = nil -- 1300
	else -- 1300
		____temp_9 = self.partner.depth -- 1300
	end -- 1300
	return { -- 1245
		roomKey = ____temp_10, -- 1247
		checkpoint = ____temp_11, -- 1248
		seed = ____self_run_seed_12, -- 1249
		route = ____story_route_13, -- 1250
		hp = ____story_hp_14, -- 1251
		maxHp = ____story_maxHp_15, -- 1252
		hpAtGate = ____story_hpAtGate_16, -- 1253
		maxHpAtGate = ____story_maxHpAtGate_17, -- 1254
		settled = ____story_settled_18, -- 1255
		phase = ____self_phase_19, -- 1256
		countTick = ____story_countTick_20, -- 1257
		phaseTick = ____story_phaseTick_21, -- 1258
		handTicks = ____story_handTicks_22, -- 1259
		handDone = ____story_handDone_23, -- 1260
		lineSaid = ____story_lineSaid_24, -- 1261
		tied = ____story_tied_25, -- 1262
		carry = ____story_carry_26, -- 1263
		escortDone = ____story_escortDone_27, -- 1264
		craftedWeapon = ____story_craftedWeapon_28, -- 1265
		equippedWeapon = ____self_equippedWeapon_29, -- 1266
		wood = ____inv_wood_30, -- 1267
		bell = ____inv_bell_31, -- 1268
		scrap = ____inv_scrap_32, -- 1269
		wedge = ____inv_wedge_33, -- 1270
		ammo = ____inv_ammo_34, -- 1271
		shield = ____inv_shield_35, -- 1272
		pass = ____inv_pass_36, -- 1273
		quickbelt = ____inv_quickbelt_37, -- 1274
		taken = ____taken_38, -- 1275
		segments = ____segments_39, -- 1276
		cartAxle = ____self_cartAxle_40, -- 1277
		cartDocked = ____self_cartDocked_41, -- 1278
		campaignRoute = ____self_run_route_42, -- 1279
		joined = ____self_run_joined_43, -- 1280
		c1Latch = ____self_run_c1Latch_44, -- 1281
		c2Latch = ____self_run_c2Latch_45, -- 1282
		talentSeed = ____temp_46, -- 1283
		talentRoom = ____temp_47, -- 1284
		talentOffers = ____temp_48, -- 1285
		talentRanks = ____talentRanks_49, -- 1286
		escortAttempt = ____temp_50, -- 1287
		escortVariant = ____temp_51, -- 1288
		talentDeferred = ____temp_3, -- 1289
		talentVitality = ____temp_52, -- 1290
		talentReload = ____temp_53, -- 1291
		talentGuard = ____temp_54, -- 1292
		talentCraft = ____temp_55, -- 1293
		props = ____props_56, -- 1294
		playerX = ____table_escortFailed_4, -- 1295
		playerY = ____table_escortFailed_5, -- 1296
		playerDepth = ____table_escortFailed_6, -- 1297
		partnerX = ____temp_7, -- 1298
		partnerY = ____temp_8, -- 1299
		partnerDepth = ____temp_9, -- 1300
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1301
		gateTick = self.gateTick, -- 1302
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1303
			self.enemies, -- 1303
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1303
		) or nil, -- 1303
		gateInvuln = self:isGateLike() and self.invulnT or 0, -- 1305
		gateFailCount = self.gateFailCount, -- 1306
		gateNeedConfirm = self.gateNeedConfirm, -- 1307
		hasBottle = self.hasBottle, -- 1308
		villagePassed = self.passed -- 1309
	} -- 1309
end -- 1205
function Play.prototype.getGatePreviewHp(self) -- 1314
	return self.gatePreviewHp -- 1315
end -- 1314
function Play.prototype.isGatePartnerReady(self) -- 1319
	local ____opt_57 = self.room.story -- 1319
	local g = ____opt_57 and ____opt_57.gate -- 1320
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1321
end -- 1319
function Play.prototype.isNearGateWinchZone(self, a) -- 1325
	if a == nil then -- 1325
		a = self.player -- 1325
	end -- 1325
	local ____opt_59 = self.room.story -- 1325
	local g = ____opt_59 and ____opt_59.gate -- 1326
	if g == nil then -- 1326
		return false -- 1328
	end -- 1328
	local leftBound = math.max(self.ox + 15, g.winchX - 103) -- 1330
	return a.x >= leftBound and a.x <= g.winchX + 64 and a.y <= 64 -- 1331
end -- 1325
function Play.prototype.isAtGateWinch(self, a) -- 1335
	if a == nil then -- 1335
		a = self.player -- 1335
	end -- 1335
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1336
end -- 1335
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1340
	local half = a.w / 2 -- 1341
	local road = self.room.depth -- 1342
	a.x = math.max( -- 1343
		self.room.minX + half, -- 1343
		math.min(self.room.maxX - half, x) -- 1343
	) -- 1343
	a.y = math.max(0, y) -- 1344
	a.depth = road == nil and 0 or math.max( -- 1345
		road.min, -- 1345
		math.min(road.max, depth) -- 1345
	) -- 1345
	a.vx = 0 -- 1346
	a.vy = 0 -- 1347
	a.depthSpeed = 0 -- 1348
	do -- 1348
		local i = 0 -- 1349
		while i < #self.floors do -- 1349
			local f = self.floors[i + 1] -- 1350
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1350
				a.y = f.y1 -- 1354
				a.onGround = true -- 1355
			end -- 1355
			i = i + 1 -- 1349
		end -- 1349
	end -- 1349
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1349
		local deskL = self.ox + TOWER_DESK.x -- 1361
		local deskR = deskL + TOWER_DESK.w -- 1362
		if a.x + half > deskL and a.x - half < deskR then -- 1362
			a.x = math.max(self.room.minX + half, deskL - half) -- 1364
		end -- 1364
	end -- 1364
	if self.room.key == "village" then -- 1364
		do -- 1364
			local i = 0 -- 1369
			while i < #CULVERT_WALLS do -- 1369
				local w = CULVERT_WALLS[i + 1] -- 1370
				local left = self.ox + w.x -- 1371
				local right = left + w.w -- 1372
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1372
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1375
					break -- 1376
				end -- 1376
				i = i + 1 -- 1369
			end -- 1369
		end -- 1369
	end -- 1369
	local function overlapsSolid(cx, cy, ch, cd) -- 1380
		do -- 1380
			local i = 0 -- 1381
			while i < #self.boxes do -- 1381
				do -- 1381
					local b = self.boxes[i + 1] -- 1382
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1382
						goto __continue121 -- 1384
					end -- 1384
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1384
						goto __continue121 -- 1387
					end -- 1387
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1387
						goto __continue121 -- 1390
					end -- 1390
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1390
						goto __continue121 -- 1393
					end -- 1393
					return b -- 1395
				end -- 1395
				::__continue121:: -- 1395
				i = i + 1 -- 1381
			end -- 1381
		end -- 1381
		return nil -- 1397
	end -- 1380
	local minX = self.room.minX + half -- 1399
	local maxX = self.room.maxX - half -- 1400
	local isChildActor = a.w == CHILD_W -- 1401
	do -- 1401
		local iter = 0 -- 1402
		while iter < 4 do -- 1402
			do -- 1402
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1403
				if b == nil then -- 1403
					break -- 1405
				end -- 1405
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1405
					a.crouch = true -- 1408
					a.h = CHILD_CROUCH_H -- 1409
					goto __continue127 -- 1410
				end -- 1410
				local candidates = {} -- 1412
				local function pushCandidate(cx, cd) -- 1413
					if cx < minX or cx > maxX then -- 1413
						return -- 1414
					end -- 1414
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1414
						return -- 1415
					end -- 1415
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1415
						return -- 1416
					end -- 1416
					candidates[#candidates + 1] = { -- 1417
						x = cx, -- 1417
						depth = cd, -- 1417
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1417
					} -- 1417
				end -- 1413
				pushCandidate(b.x0 - half, a.depth) -- 1419
				pushCandidate(b.x1 + half, a.depth) -- 1420
				if road ~= nil and b.depth ~= nil then -- 1420
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1422
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1423
				end -- 1423
				if #candidates > 0 then -- 1423
					__TS__ArraySort( -- 1426
						candidates, -- 1426
						function(____, u, v) return u.cost - v.cost end -- 1426
					) -- 1426
					a.x = candidates[1].x -- 1427
					a.depth = candidates[1].depth -- 1428
					break -- 1429
				end -- 1429
				local leftX = b.x0 - half -- 1431
				local rightX = b.x1 + half -- 1432
				local canLeft = leftX >= minX -- 1433
				local canRight = rightX <= maxX -- 1434
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1434
					a.x = leftX -- 1436
				elseif canRight then -- 1436
					a.x = rightX -- 1438
				elseif road ~= nil and b.depth ~= nil then -- 1438
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1440
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1441
					if frontD >= road.min then -- 1441
						a.depth = frontD -- 1442
					elseif backD <= road.max then -- 1442
						a.depth = backD -- 1443
					else -- 1443
						break -- 1444
					end -- 1444
				else -- 1444
					break -- 1446
				end -- 1446
			end -- 1446
			::__continue127:: -- 1446
			iter = iter + 1 -- 1402
		end -- 1402
	end -- 1402
	local ground = self:groundAt( -- 1449
		a.x, -- 1449
		a.y + 0.5, -- 1449
		half, -- 1449
		a.depth, -- 1449
		0 -- 1449
	) -- 1449
	if a.y <= ground + 0.5 then -- 1449
		a.y = math.max(0, ground) -- 1451
		a.onGround = true -- 1452
	else -- 1452
		a.onGround = false -- 1454
	end -- 1454
end -- 1340
function Play.prototype.restoreBracedShield(self, hp) -- 1459
	if not self.isCampaign or hp <= 0 then -- 1459
		return -- 1461
	end -- 1461
	local p = self.player -- 1463
	local bx = p.x + p.facing * 26 -- 1464
	self.bracedShield = { -- 1465
		x = bx, -- 1465
		y = p.y, -- 1465
		w = 30, -- 1465
		h = 64, -- 1465
		hp = hp -- 1465
	} -- 1465
	local existing = __TS__ArrayFind( -- 1466
		self.boxes, -- 1466
		function(____, b) return b.id == "braced_shield" end -- 1466
	) -- 1466
	if existing ~= nil then -- 1466
		existing.x0 = bx - 15 -- 1468
		existing.x1 = bx + 15 -- 1469
		existing.y0 = p.y -- 1470
		existing.y1 = p.y + 64 -- 1471
		existing.broken = false -- 1472
		existing.hidden = false -- 1473
	else -- 1473
		local ____self_boxes_61 = self.boxes -- 1473
		____self_boxes_61[#____self_boxes_61 + 1] = { -- 1475
			x0 = bx - 15, -- 1476
			x1 = bx + 15, -- 1476
			y0 = p.y, -- 1477
			y1 = p.y + 64, -- 1477
			depth = {min = -46, max = 46}, -- 1477
			label = "架起的残盾", -- 1477
			id = "braced_shield", -- 1477
			soft = true -- 1478
		} -- 1478
	end -- 1478
end -- 1459
function Play.prototype.protectResumeNpcOverlap(self) -- 1484
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1484
		local s = self.room.scavenger -- 1486
		if math.abs(self.player.x - self.scavX) < 110 then -- 1486
			local dist0 = math.abs(self.player.x - s.x0) -- 1488
			local dist1 = math.abs(self.player.x - s.x1) -- 1489
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1490
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1491
			self.scavDepth = SCAVENGER_DEPTH -- 1492
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1493
			self.scavVx = 0 -- 1494
			self.scavDepthSpeed = 0 -- 1495
			self.scavState = "patrol" -- 1496
			self.scavSee = 0 -- 1497
			self.scavChase = false -- 1498
			self.scavT = 0 -- 1499
			resetNavState(self.scavNav) -- 1500
		end -- 1500
	end -- 1500
	local ____temp_64 = self.room.key == "forest" -- 1503
	if ____temp_64 then -- 1503
		local ____opt_62 = self.room.story -- 1503
		____temp_64 = (____opt_62 and ____opt_62.dog) ~= nil -- 1503
	end -- 1503
	if ____temp_64 then -- 1503
		local dog = self.room.story.dog -- 1504
		if math.abs(self.player.x - self.dogX) < 140 then -- 1504
			local dist0 = math.abs(self.player.x - dog.x0) -- 1506
			local dist1 = math.abs(self.player.x - dog.x1) -- 1507
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1508
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1509
			self.dogDepth = DOG_DEPTH -- 1510
			self.dogTargetDepth = DOG_DEPTH -- 1511
			self.dogVx = 0 -- 1512
			self.dogDepthSpeed = 0 -- 1513
			self.dogState = "patrol" -- 1514
			self.dogT = 0 -- 1515
			resetNavState(self.dogNav) -- 1516
		end -- 1516
	end -- 1516
end -- 1484
function Play.prototype.submitFeIntent(self, intent) -- 1525
	local kind = intent == nil and "" or intent.kind -- 1526
	if kind == "gateReunionHold" then -- 1526
		if not self:isGateLike() or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1526
			return false -- 1529
		end -- 1529
		local holding = intent.holding == true -- 1531
		self.intentGateReunionHold = holding -- 1532
		if not holding and self.phase == "gate-wait" then -- 1532
			if self.handTicks > 0 then -- 1532
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1535
			end -- 1535
			self.handTicks = 0 -- 1537
			self.handArmed = true -- 1538
		end -- 1538
		return true -- 1540
	end -- 1540
	if kind == "reloadOpen" then -- 1540
		local camp = self.room.campaign -- 1543
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1543
			return false -- 1545
		end -- 1545
		self:beginReload() -- 1547
		return self.reloadOpen -- 1548
	end -- 1548
	if kind == "reloadPathPreview" then -- 1548
		local path = intent.path -- 1551
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1552
	end -- 1552
	if kind == "reloadTapNode" then -- 1552
		local node = intent.node -- 1555
		if type(node) == "number" then -- 1555
			self:reloadTapNode(node) -- 1557
			return true -- 1558
		end -- 1558
		return false -- 1560
	end -- 1560
	if kind == "reloadPathCommit" then -- 1560
		local path = intent.path -- 1563
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1563
			local list = path -- 1565
			local i = 0 -- 1566
			do -- 1566
				i = 0 -- 1567
				while i < #list do -- 1567
					do -- 1567
						if i == 0 and list[i + 1] == RELOAD_START then -- 1567
							goto __continue169 -- 1569
						end -- 1569
						self:reloadTapNode(list[i + 1]) -- 1571
					end -- 1571
					::__continue169:: -- 1571
					i = i + 1 -- 1567
				end -- 1567
			end -- 1567
			return true -- 1573
		end -- 1573
		return false -- 1575
	end -- 1575
	if kind == "reloadCancel" then -- 1575
		self:closeReloadPuzzle() -- 1578
		return true -- 1579
	end -- 1579
	if kind == "reloadUseAmmo" then -- 1579
		return self:useAmmoPack() -- 1582
	end -- 1582
	if kind == "craftSubmit" then -- 1582
		local recipeId = intent.recipeId -- 1585
		local requestId = intent.requestId -- 1586
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1586
			return self:craftAtBench(recipeId, requestId) -- 1588
		end -- 1588
		return false -- 1590
	end -- 1590
	if kind == "craftEquip" then -- 1590
		local weaponId = intent.weaponId -- 1593
		if type(weaponId) == "string" then -- 1593
			return self:equipWeapon(weaponId) -- 1595
		end -- 1595
		return false -- 1597
	end -- 1597
	if kind == "craftClose" then -- 1597
		self:closeCraftBench() -- 1600
		return true -- 1601
	end -- 1601
	if kind == "chooseTalent" then -- 1601
		local slot = intent.slot -- 1604
		if type(slot) == "number" then -- 1604
			return self:chooseTalent(slot) -- 1606
		end -- 1606
		return false -- 1608
	end -- 1608
	if kind == "wellPick" then -- 1608
		return self:pickWell() -- 1611
	end -- 1611
	if kind == "museumInteract" then -- 1611
		local target = type(intent.target) == "string" and intent.target or "" -- 1614
		if target == "well_pickup" or target == "well" then -- 1614
			return self:pickWell() -- 1616
		end -- 1616
		if self.room.key ~= "museum" then -- 1616
			return false -- 1619
		end -- 1619
		return self:triggerMuseumIntent(target) -- 1621
	end -- 1621
	return false -- 1623
end -- 1525
function Play.prototype.triggerMuseumIntent(self, target) -- 1627
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1628
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1631
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1632
	if self.phase == "museum-cabinet" then -- 1632
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1632
			self.pendingMuseumIntentTarget = "cabinet" -- 1635
			return true -- 1636
		end -- 1636
	end -- 1636
	if self.phase == "museum-hall" then -- 1636
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1636
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1641
			return true -- 1642
		end -- 1642
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1642
			self.pendingMuseumIntentTarget = "hall" -- 1645
			return true -- 1646
		end -- 1646
	end -- 1646
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1646
		self.pendingMuseumIntentTarget = "lamp" -- 1652
		return true -- 1653
	end -- 1653
	if self.phase == "museum-return" then -- 1653
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1653
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1658
			return true -- 1659
		end -- 1659
	end -- 1659
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1659
		self.pendingMuseumIntentTarget = "done" -- 1663
		return true -- 1664
	end -- 1664
	return false -- 1666
end -- 1627
function Play.prototype.captureCheckpoint(self, id) -- 1670
	local inv = self.run.inventory -- 1671
	self.checkpointSnap = { -- 1672
		id = id, -- 1673
		wood = inv.wood, -- 1674
		bell = inv.bell, -- 1675
		scrap = inv.scrap, -- 1676
		wedge = inv.wedge, -- 1677
		ammo = inv.ammo, -- 1678
		shield = inv.shield, -- 1679
		pass = inv.pass, -- 1680
		quickbelt = inv.quickbelt, -- 1681
		crafted = self.run.story.craftedWeapon, -- 1682
		equipped = self.equippedWeapon, -- 1683
		carry = self.carryOn -- 1684
	} -- 1684
	self.run.story.cp = self.checkpointSnap -- 1686
end -- 1670
function Play.prototype.applyCheckpointSnap(self, id) -- 1690
	local snap = self.run.story.cp -- 1691
	if snap == nil or snap.id ~= id then -- 1691
		return false -- 1693
	end -- 1693
	self.checkpointSnap = snap -- 1695
	local inv = self.run.inventory -- 1696
	inv.wood = snap.wood -- 1697
	inv.bell = snap.bell -- 1698
	inv.scrap = snap.scrap -- 1699
	inv.wedge = snap.wedge -- 1700
	inv.ammo = snap.ammo -- 1701
	inv.shield = snap.shield -- 1702
	inv.pass = snap.pass -- 1703
	inv.quickbelt = snap.quickbelt -- 1704
	self.run.story.craftedWeapon = snap.crafted -- 1705
	self.equippedWeapon = snap.equipped -- 1706
	self.run.story.equippedWeapon = snap.equipped -- 1707
	self.carryOn = snap.carry -- 1708
	self.run.story.carry = snap.carry -- 1709
	self.craftBench.active = false -- 1710
	self:syncCraftBench() -- 1711
	return true -- 1712
end -- 1690
function Play.prototype.restoreStory(self) -- 1715
	local story = self.run.story -- 1716
	if story == nil then -- 1716
		return -- 1718
	end -- 1718
	if story.maxHp > 0 then -- 1718
		self.maxHp = story.maxHp -- 1721
		self.hp = math.max( -- 1722
			1, -- 1722
			math.min(story.hp, story.maxHp) -- 1722
		) -- 1722
	end -- 1722
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1722
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1725
	end -- 1725
	self.storyRoute = story.route -- 1727
	self.storySettled = story.settled -- 1728
	self.hpAtGate = story.hpAtGate -- 1729
	self.maxHpAtGate = story.maxHpAtGate -- 1730
	self.handDone = story.handDone -- 1731
	self.lineSaid = story.lineSaid -- 1732
	self.tied = story.handDone -- 1733
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1734
	self.museumReturn = story.museumReturn -- 1735
	story.museumReturn = false -- 1736
	self.escortDone = story.escortDone -- 1737
	self:syncCraftBench() -- 1738
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1738
		self.cartAxle = self.room.cart.endX -- 1740
		self.cartDocked = true -- 1741
	end -- 1741
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1743
	self.waterSeen = story.segments.water_lantern == true -- 1745
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1745
		self:applyCheckpointSnap(self.checkpoint) -- 1748
	end -- 1748
	if self.room.key == "gatepath" and self.carryOn then -- 1748
		self.phase = "gatepath-carry" -- 1752
		self.pathDone = true -- 1753
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1754
	end -- 1754
	if self.room.key == "tower" and story.route == "soldier" then -- 1754
		self.carryOn = false -- 1758
		self.run.story.carry = false -- 1759
		self.player.w = SOLDIER_W -- 1760
		self.player.h = SOLDIER_H -- 1761
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1762
		self.partner = { -- 1763
			x = math.max(self.ox + 408, self.player.x - 24), -- 1764
			y = 0, -- 1765
			depth = 0, -- 1766
			depthSpeed = 0, -- 1767
			vx = 0, -- 1768
			vy = 0, -- 1769
			w = CHILD_W, -- 1770
			h = CHILD_H, -- 1771
			onGround = true, -- 1772
			facing = 1, -- 1773
			crouch = false, -- 1774
			rollT = 0, -- 1775
			covered = false, -- 1776
			alive = true -- 1777
		} -- 1777
	end -- 1777
	if self.room.key == "tower" then -- 1777
		if story.segments.tower_door == true then -- 1777
			self:openTowerDoor() -- 1783
		end -- 1783
		self.towerHanded = story.segments.tower_handover == true -- 1785
		self.deskHold = 0 -- 1786
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1786
			self.phase = story.phase -- 1788
			self.phaseTick = story.phaseTick -- 1789
			if story.phase == "tower-knock" then -- 1789
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1791
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1791
				self:writeTowerNames() -- 1793
			end -- 1793
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1793
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1796
				self.player.y = 0 -- 1797
				if story.route == "soldier" and self.partner.alive then -- 1797
					self.partner.x = self.player.x - 28 -- 1799
					self.partner.y = 0 -- 1800
					self.partner.facing = 1 -- 1801
				end -- 1801
			end -- 1801
		end -- 1801
	end -- 1801
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1801
		local ph = story.phase -- 1808
		if self.room.key == "city_night" and ph == "city-explore" then -- 1808
			self.phase = "city-explore" -- 1810
			self.run.joined = true -- 1811
			self.partner.crouch = false -- 1812
			self.partner.h = CHILD_H -- 1813
			self.partner.alive = true -- 1814
			return -- 1815
		end -- 1815
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1815
			self.phase = ph -- 1818
			self.phaseTick = story.phaseTick -- 1819
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1820
			self.player.y = 0 -- 1821
			self.player.depth = 0 -- 1822
			self.player.vx = 0 -- 1823
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1825
			self.partner.y = 0 -- 1826
			self.partner.depth = 0 -- 1827
			self.partner.vx = 0 -- 1828
			self.partner.alive = true -- 1829
			if ph == "prologue-follow" then -- 1829
				self.partner.crouch = false -- 1831
				self.partner.h = CHILD_H -- 1832
			else -- 1832
				self.partner.crouch = true -- 1834
				self.partner.h = CHILD_CROUCH_H -- 1835
			end -- 1835
			self.cam.x = self.player.x -- 1837
			return -- 1838
		end -- 1838
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1838
			return -- 1841
		end -- 1841
	end -- 1841
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1841
		return -- 1845
	end -- 1845
	local ____temp_65 -- 1847
	if self.room.story == nil then -- 1847
		____temp_65 = nil -- 1847
	else -- 1847
		____temp_65 = self.room.story.gate -- 1847
	end -- 1847
	local g = ____temp_65 -- 1847
	if g == nil then -- 1847
		return -- 1849
	end -- 1849
	if story.phase == "gate-send" then -- 1849
		self.phase = "gate-send" -- 1853
		self.gateTick = g.holdTicks -- 1854
		self.gateSpawned = #GATE_WAVE_MARKS -- 1855
		self.enemies = {} -- 1856
		self.player.x = self.ox + g.doorX - 40 -- 1857
		self.player.y = 0 -- 1858
		self.player.depth = 0 -- 1859
		self.player.vx = 0 -- 1860
		self.player.vy = 0 -- 1861
		self.player.onGround = true -- 1862
		self.partner.x = self.ox + g.waitX -- 1863
		self.partner.y = 0 -- 1864
		self.partner.depth = 0 -- 1865
		self.partner.alive = true -- 1866
		self.cam.x = self.player.x -- 1867
		self.handTicks = 0 -- 1868
		self.handArmed = false -- 1869
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1870
		return -- 1871
	end -- 1871
	if not story.settled then -- 1871
		return -- 1874
	end -- 1874
	self.gateTick = g.holdTicks -- 1877
	self.gateSpawned = #GATE_WAVE_MARKS -- 1878
	self.enemies = {} -- 1879
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1879
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1881
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1882
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1883
		self:swapToChild(g.doorX + 30) -- 1884
		self.countPrevMove = 0 -- 1885
		self.countArmed = false -- 1886
		return -- 1887
	end -- 1887
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1887
		self.phase = story.phase -- 1890
		self.countTick = ____exports.GATE_COUNT_END -- 1891
		self.gateCountDoneEmitted = true -- 1892
		self.phaseTick = story.phaseTick -- 1893
		self:swapToChild(g.doorX + 30) -- 1894
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1895
			0, -- 1895
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1895
		) -- 1895
		self.handArmed = false -- 1896
	end -- 1896
end -- 1715
function Play.prototype.buildWorld(self) -- 1901
	local room = self.room -- 1902
	self.boxes = {} -- 1903
	self.floors = {} -- 1904
	local i = 0 -- 1905
	do -- 1905
		i = 0 -- 1906
		while i < #room.floors do -- 1906
			local f = room.floors[i + 1] -- 1907
			local ____self_floors_71 = self.floors -- 1908
			local ____f_x0_67 = f.x0 -- 1909
			local ____f_x1_68 = f.x1 -- 1909
			local ____f_y_69 = f.y -- 1909
			local ____f_y_70 = f.y -- 1909
			local ____temp_66 -- 1910
			if room.depth == nil then -- 1910
				____temp_66 = nil -- 1910
			else -- 1910
				____temp_66 = f.depth -- 1910
			end -- 1910
			____self_floors_71[#____self_floors_71 + 1] = { -- 1908
				x0 = ____f_x0_67, -- 1909
				x1 = ____f_x1_68, -- 1909
				y0 = ____f_y_69, -- 1909
				y1 = ____f_y_70, -- 1909
				depth = ____temp_66 -- 1910
			} -- 1910
			i = i + 1 -- 1906
		end -- 1906
	end -- 1906
	do -- 1906
		i = 0 -- 1913
		while i < #room.solids do -- 1913
			local s = room.solids[i + 1] -- 1914
			if not s.decorative then -- 1914
				local ____self_boxes_83 = self.boxes -- 1920
				local ____s_x_74 = s.x -- 1921
				local ____temp_75 = s.x + s.w -- 1921
				local ____s_y_76 = s.y -- 1921
				local ____temp_77 = s.y + s.h -- 1921
				local ____temp_72 -- 1922
				if room.depth == nil then -- 1922
					____temp_72 = nil -- 1922
				else -- 1922
					____temp_72 = s.depth -- 1922
				end -- 1922
				local ____temp_78 = s.passable == true -- 1923
				local ____s_label_79 = s.label -- 1923
				local ____s_id_80 = s.id -- 1924
				local ____temp_81 = s.soft == true -- 1924
				local ____temp_82 = s.hidden == true -- 1924
				local ____temp_73 -- 1925
				if s.breakable == nil then -- 1925
					____temp_73 = nil -- 1925
				else -- 1925
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1925
				end -- 1925
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1920
					x0 = ____s_x_74, -- 1921
					x1 = ____temp_75, -- 1921
					y0 = ____s_y_76, -- 1921
					y1 = ____temp_77, -- 1921
					depth = ____temp_72, -- 1922
					passable = ____temp_78, -- 1923
					label = ____s_label_79, -- 1923
					id = ____s_id_80, -- 1924
					soft = ____temp_81, -- 1924
					hidden = ____temp_82, -- 1924
					breakable = ____temp_73, -- 1925
					interact = s.interact -- 1926
				} -- 1926
			end -- 1926
			i = i + 1 -- 1913
		end -- 1913
	end -- 1913
	local arch = room.arch -- 1930
	if arch.h > 0 then -- 1930
		local bottom = arch.y + arch.h -- 1932
		local ____self_boxes_88 = self.boxes -- 1933
		local ____arch_x0_85 = arch.x0 -- 1934
		local ____arch_x1_86 = arch.x1 -- 1934
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1934
		local ____temp_84 -- 1935
		if room.depth == nil then -- 1935
			____temp_84 = nil -- 1935
		else -- 1935
			____temp_84 = arch.depth or room.depth -- 1935
		end -- 1935
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1933
			x0 = ____arch_x0_85, -- 1934
			x1 = ____arch_x1_86, -- 1934
			y0 = bottom, -- 1934
			y1 = ____temp_87, -- 1934
			depth = ____temp_84, -- 1935
			label = arch.label -- 1936
		} -- 1936
	end -- 1936
	do -- 1936
		i = 0 -- 1939
		while i < #room.stairs do -- 1939
			local st = room.stairs[i + 1] -- 1940
			local n = st.steps + 1 -- 1941
			local stepW = (st.x1 - st.x0) / n -- 1942
			local k = 0 -- 1943
			do -- 1943
				k = 0 -- 1944
				while k < n do -- 1944
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1945
					local x0 = st.x0 + stepW * k -- 1946
					local ____self_boxes_92 = self.boxes -- 1949
					local ____temp_90 = x0 + stepW -- 1950
					local ____temp_91 = -8 -- 1950
					local ____temp_89 -- 1951
					if room.depth == nil then -- 1951
						____temp_89 = nil -- 1951
					else -- 1951
						____temp_89 = st.depth -- 1951
					end -- 1951
					____self_boxes_92[#____self_boxes_92 + 1] = { -- 1949
						x0 = x0, -- 1950
						x1 = ____temp_90, -- 1950
						y0 = ____temp_91, -- 1950
						y1 = y, -- 1950
						depth = ____temp_89, -- 1951
						passable = true, -- 1952
						crouchStep = st.crouchStep -- 1952
					} -- 1952
					k = k + 1 -- 1944
				end -- 1944
			end -- 1944
			i = i + 1 -- 1939
		end -- 1939
	end -- 1939
end -- 1901
function Play.prototype.setupCampaign(self) -- 1962
	local wr = self.room -- 1963
	local c = wr.campaign -- 1964
	if c == nil then -- 1964
		return -- 1966
	end -- 1966
	self.roomStartTick = self.run.ticks -- 1968
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1969
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1969
		self.run.joined = true -- 1974
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1974
		local ____self_run_97 = self.run -- 1977
		local ____temp_96 -- 1977
		if wr.key == "s2-drygoods" then -- 1977
			local ____temp_95 = self.run.route ~= "drygoods" -- 1978
			if not ____temp_95 then -- 1978
				local ____opt_93 = self.run.props.s2_board -- 1978
				____temp_95 = (____opt_93 and ____opt_93.broken) == true -- 1978
			end -- 1978
			____temp_96 = ____temp_95 -- 1978
		else -- 1978
			____temp_96 = wr.key == "c1-yard" and self.run.c1Latch -- 1979
		end -- 1979
		____self_run_97.joined = ____temp_96 -- 1977
	end -- 1977
	local x = wr.minX + 60 -- 1981
	local y = 0 -- 1982
	local depth = 0 -- 1983
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1983
		x = wr.minX + 210 -- 1985
		depth = -32 -- 1986
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1986
		x = wr.minX + 40 -- 1988
		y = 32 -- 1989
		depth = 32 -- 1990
	end -- 1990
	self.player = { -- 1992
		x = x, -- 1993
		y = y, -- 1993
		depth = depth, -- 1993
		depthSpeed = 0, -- 1993
		vx = 0, -- 1993
		vy = 0, -- 1993
		w = SOLDIER_W, -- 1994
		h = SOLDIER_H, -- 1994
		onGround = y <= 0, -- 1994
		facing = 1, -- 1994
		crouch = false, -- 1994
		rollT = 0, -- 1994
		covered = false, -- 1994
		alive = true -- 1994
	} -- 1994
	resetNavState(self.partnerNav) -- 1996
	self.coyoteT = 0 -- 1997
	self.jumpBufT = 0 -- 1998
	self.playerJumped = false -- 1999
	self.jumpCutActive = false -- 2000
	self.partner = { -- 2001
		x = x + 60, -- 2002
		y = y, -- 2002
		depth = depth, -- 2002
		depthSpeed = 0, -- 2002
		vx = 0, -- 2002
		vy = 0, -- 2002
		w = CHILD_W, -- 2003
		h = CHILD_H, -- 2003
		onGround = y <= 0, -- 2003
		facing = 1, -- 2003
		crouch = false, -- 2003
		rollT = 0, -- 2003
		covered = false, -- 2003
		alive = true -- 2003
	} -- 2003
	self.cam.x = x -- 2005
	self.cam.y = y + CAM_LOOK_UP -- 2006
	self.phase = "run" -- 2007
	self.hp = self.maxHp -- 2008
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 2008
		if self.run.story.talents == nil then -- 2008
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 2011
		end -- 2011
		local st = self.run.story.talents -- 2013
		local variants = ESCORT_VARIANTS[wr.key] -- 2014
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 2014
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 2016
		else -- 2016
			st.variant = 0 -- 2018
		end -- 2018
		if wr.key == "escort3" or wr.key == "north_road" then -- 2018
			if st.room ~= wr.key then -- 2018
				st.room = wr.key -- 2024
				st.deferred = true -- 2025
				st.offers = {} -- 2026
			end -- 2026
		else -- 2026
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 2029
		end -- 2029
	end -- 2029
	self:buildEnemies() -- 2032
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2033
	local i = 0 -- 2034
	do -- 2034
		i = 0 -- 2035
		while i < #self.boxes do -- 2035
			do -- 2035
				local b = self.boxes[i + 1] -- 2036
				if b.id == nil then -- 2036
					goto __continue249 -- 2038
				end -- 2038
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2038
					b.broken = true -- 2042
					goto __continue249 -- 2043
				end -- 2043
				local st = self.run.props[b.id] -- 2045
				if st ~= nil then -- 2045
					b.broken = st.broken -- 2047
					local ____temp_98 -- 2048
					if b.breakable == nil then -- 2048
						____temp_98 = nil -- 2048
					else -- 2048
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2048
					end -- 2048
					b.breakable = ____temp_98 -- 2048
					b.hidden = b.hidden == true and st.revealed ~= true -- 2049
					if b.hidden then -- 2049
						b.broken = true -- 2051
					end -- 2051
				elseif b.hidden == true then -- 2051
					b.broken = true -- 2055
				end -- 2055
			end -- 2055
			::__continue249:: -- 2055
			i = i + 1 -- 2035
		end -- 2035
	end -- 2035
	if wr.cart.bodyW > 0 then -- 2035
		self.cartAxle = wr.cart.startX -- 2059
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2059
			self.cartAxle = wr.cart.endX -- 2061
			self.cartDocked = true -- 2062
		end -- 2062
	end -- 2062
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2065
end -- 1962
function Play.prototype.log(self, line) -- 2068
	local ____self_run_log_99 = self.run.log -- 2068
	____self_run_log_99[#____self_run_log_99 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2069
	if #self.run.log > 120 then -- 2069
		table.remove(self.run.log, 1) -- 2071
	end -- 2071
end -- 2068
function Play.prototype.setupCityNightProps(self) -- 2076
	local wr = self.room -- 2077
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2078
	local i = 0 -- 2079
	do -- 2079
		i = 0 -- 2080
		while i < #self.boxes do -- 2080
			do -- 2080
				local b = self.boxes[i + 1] -- 2081
				if b.id == nil then -- 2081
					goto __continue261 -- 2083
				end -- 2083
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2083
					b.broken = true -- 2086
					goto __continue261 -- 2087
				end -- 2087
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2087
					b.broken = true -- 2090
					goto __continue261 -- 2091
				end -- 2091
				local st = self.run.props[b.id] -- 2093
				if st ~= nil then -- 2093
					b.broken = st.broken -- 2095
					local ____temp_100 -- 2096
					if b.breakable == nil then -- 2096
						____temp_100 = nil -- 2096
					else -- 2096
						____temp_100 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2096
					end -- 2096
					b.breakable = ____temp_100 -- 2096
					b.hidden = b.hidden == true and st.revealed ~= true -- 2097
					if b.hidden then -- 2097
						b.broken = true -- 2099
					end -- 2099
				elseif b.hidden == true then -- 2099
					b.broken = true -- 2102
				end -- 2102
			end -- 2102
			::__continue261:: -- 2102
			i = i + 1 -- 2080
		end -- 2080
	end -- 2080
	if wr.cart.bodyW > 0 then -- 2080
		self.cartAxle = wr.cart.startX -- 2106
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2106
			self.cartAxle = wr.cart.endX -- 2108
			self.cartDocked = true -- 2109
		end -- 2109
	end -- 2109
end -- 2076
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2115
	if self.room.key ~= "city_night" then -- 2115
		return -- 2117
	end -- 2117
	self.cityZone = math.max( -- 2119
		0, -- 2119
		math.min(3, zoneIdx) -- 2119
	) -- 2119
	self.childMode = false -- 2120
	self.player.w = SOLDIER_W -- 2121
	self.player.h = SOLDIER_H -- 2122
	self.partner.alive = true -- 2123
	self.partner.crouch = false -- 2124
	self.partner.h = CHILD_H -- 2125
	if self.cityZone == 0 then -- 2125
		self.phase = "prologue-wait" -- 2127
		self:placeActorSafely(self.player, 260, 0, 0) -- 2128
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2129
		self.partner.crouch = true -- 2130
		self.partner.h = CHILD_CROUCH_H -- 2131
	elseif self.cityZone == 1 then -- 2131
		self.phase = "city-explore" -- 2133
		self.run.joined = true -- 2134
		self.checkpoint = 980 -- 2135
		self:placeActorSafely(self.player, 990, 0, 0) -- 2136
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2137
	elseif self.cityZone == 2 then -- 2137
		self.phase = "city-explore" -- 2139
		self.run.joined = true -- 2140
		self.checkpoint = 2780 -- 2141
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2142
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2143
		local i = 0 -- 2145
		do -- 2145
			i = 0 -- 2146
			while i < #self.enemies do -- 2146
				if self.enemies[i + 1].x < 2600 then -- 2146
					self.enemies[i + 1].alive = false -- 2148
				end -- 2148
				i = i + 1 -- 2146
			end -- 2146
		end -- 2146
	else -- 2146
		self.phase = "gate-idle" -- 2152
		self.run.joined = true -- 2153
		self.run.c1Latch = true -- 2154
		self.run.c2Latch = true -- 2155
		self.cartDocked = true -- 2156
		if self.room.cart ~= nil then -- 2156
			self.cartAxle = self.room.cart.endX -- 2158
		end -- 2158
		self.checkpoint = 5560 -- 2160
		self.enemies = {} -- 2161
		local bi = 0 -- 2162
		do -- 2162
			bi = 0 -- 2163
			while bi < #self.boxes do -- 2163
				local bid = self.boxes[bi + 1].id -- 2164
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2164
					self.boxes[bi + 1].broken = true -- 2166
				end -- 2166
				bi = bi + 1 -- 2163
			end -- 2163
		end -- 2163
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2169
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2170
	end -- 2170
	resetNavState(self.partnerNav) -- 2172
	self.cam.x = self.player.x -- 2173
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2174
end -- 2115
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2178
	if self.room.key ~= "north_road" then -- 2178
		return -- 2180
	end -- 2180
	local z = math.max( -- 2182
		0, -- 2182
		math.min(2, zoneIdx) -- 2182
	) -- 2182
	self.run.joined = true -- 2183
	self.run.story.route = "soldier" -- 2184
	self.storyRoute = "soldier" -- 2185
	self.storySettled = true -- 2186
	if z == 0 then -- 2186
		self.northCarryDone = false -- 2188
		self.northBenchRestDone = false -- 2189
		self.carryOn = false -- 2190
		self.run.story.carry = false -- 2191
		self:placeActorSafely(self.player, 80, 0, 0) -- 2192
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2193
	elseif z == 1 then -- 2193
		self.northCarryDone = true -- 2195
		self.northBenchRestDone = true -- 2196
		self.carryOn = false -- 2197
		self.run.story.carry = false -- 2198
		self.checkpoint = 2480 -- 2199
		if self.run.inventory.wood < 2 then -- 2199
			self.run.inventory.wood = 2 -- 2201
		end -- 2201
		if self.run.inventory.bell < 2 then -- 2201
			self.run.inventory.bell = 2 -- 2202
		end -- 2202
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2203
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2204
		local i = 0 -- 2205
		do -- 2205
			i = 0 -- 2206
			while i < #self.enemies do -- 2206
				if self.enemies[i + 1].x < 2200 then -- 2206
					self.enemies[i + 1].alive = false -- 2208
				end -- 2208
				i = i + 1 -- 2206
			end -- 2206
		end -- 2206
	else -- 2206
		self.northCarryDone = true -- 2212
		self.northBenchRestDone = true -- 2213
		self.carryOn = true -- 2214
		self.run.story.carry = true -- 2215
		self.checkpoint = 3420 -- 2216
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2217
		self:carryPose() -- 2218
		local i = 0 -- 2219
		do -- 2219
			i = 0 -- 2220
			while i < #self.enemies do -- 2220
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2220
					self.enemies[i + 1].alive = false -- 2222
				end -- 2222
				i = i + 1 -- 2220
			end -- 2220
		end -- 2220
	end -- 2220
	resetNavState(self.partnerNav) -- 2226
	self.cam.x = self.player.x -- 2227
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2228
end -- 2178
function Play.prototype.buildEnemies(self) -- 2231
	self.enemies = {} -- 2232
	if self.isCampaign or self.room.key == "city_night" then -- 2232
		local variants = ESCORT_VARIANTS[self.room.key] -- 2234
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2235
		local ____useVariant_104 -- 2241
		if useVariant then -- 2241
			local ____temp_103 = #variants - 1 -- 2242
			local ____opt_101 = self.run.story.talents -- 2242
			____useVariant_104 = math.max( -- 2242
				0, -- 2242
				math.min(____temp_103, ____opt_101 and ____opt_101.variant or 0) -- 2242
			) -- 2242
		else -- 2242
			____useVariant_104 = 0 -- 2243
		end -- 2243
		local vIdx = ____useVariant_104 -- 2241
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2244
		local i = 0 -- 2245
		do -- 2245
			i = 0 -- 2246
			while i < #spawnList do -- 2246
				local sp = spawnList[i + 1] -- 2247
				local kind = sp.kind or "gunner" -- 2248
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2249
				local sx = useVariant and self.ox + sp.x or sp.x -- 2250
				local ____self_enemies_105 = self.enemies -- 2250
				____self_enemies_105[#____self_enemies_105 + 1] = { -- 2251
					x = sx, -- 2252
					y = sp.y, -- 2252
					depth = sp.depth, -- 2252
					w = 26, -- 2252
					h = sp.h, -- 2252
					alive = true, -- 2252
					hitT = 0, -- 2252
					warnT = 0, -- 2252
					fireCd = 40, -- 2252
					kind = kind, -- 2253
					shieldHp = hp, -- 2253
					shieldHpMax = hp, -- 2253
					drop = sp.drop or "none", -- 2253
					homeX = sx, -- 2254
					homeDepth = sp.depth or 0, -- 2254
					facing = -1, -- 2254
					vx = 0, -- 2254
					depthSpeed = 0, -- 2254
					knockVx = 0, -- 2254
					attackPhase = "none", -- 2255
					swingT = 0, -- 2255
					awake = false, -- 2255
					squad = i, -- 2255
					nav = createNavState() -- 2255
				} -- 2255
				i = i + 1 -- 2246
			end -- 2246
		end -- 2246
		return -- 2258
	end -- 2258
	if self.room.key == "checkpoint" then -- 2258
		local ____self_enemies_106 = self.enemies -- 2258
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 2261
			x = self.ox + 430, -- 2261
			y = 0, -- 2261
			w = 26, -- 2261
			h = 84, -- 2261
			alive = true, -- 2261
			hitT = 0, -- 2261
			warnT = 0, -- 2261
			fireCd = 0 -- 2261
		} -- 2261
		local ____self_enemies_107 = self.enemies -- 2261
		____self_enemies_107[#____self_enemies_107 + 1] = { -- 2262
			x = self.ox + 505, -- 2262
			y = 0, -- 2262
			w = 26, -- 2262
			h = 84, -- 2262
			alive = true, -- 2262
			hitT = 0, -- 2262
			warnT = 0, -- 2262
			fireCd = 0 -- 2262
		} -- 2262
		return -- 2263
	end -- 2263
	if self.room.key == "street" then -- 2263
		local ____self_enemies_108 = self.enemies -- 2263
		____self_enemies_108[#____self_enemies_108 + 1] = { -- 2267
			x = self.ox + 340, -- 2267
			y = 0, -- 2267
			w = 26, -- 2267
			h = 84, -- 2267
			alive = true, -- 2267
			hitT = 0, -- 2267
			warnT = 0, -- 2267
			fireCd = 0 -- 2267
		} -- 2267
		local ____self_enemies_109 = self.enemies -- 2267
		____self_enemies_109[#____self_enemies_109 + 1] = { -- 2268
			x = self.ox + 560, -- 2268
			y = 0, -- 2268
			w = 26, -- 2268
			h = 84, -- 2268
			alive = true, -- 2268
			hitT = 0, -- 2268
			warnT = 0, -- 2268
			fireCd = 0 -- 2268
		} -- 2268
	end -- 2268
end -- 2231
function Play.prototype.emit(self, name, data) -- 2274
	local ____self_events_110 = self.events -- 2274
	____self_events_110[#____self_events_110 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2275
	self.eventSeq = self.eventSeq + 1 -- 2276
	if #self.events > 256 then -- 2276
		table.remove(self.events, 1) -- 2278
	end -- 2278
end -- 2274
function Play.prototype.drainEvents(self) -- 2286
	local out = self.events -- 2287
	self.events = {} -- 2288
	return out -- 2289
end -- 2286
function Play.prototype.adoptEvents(self, events) -- 2298
	if #events == 0 then -- 2298
		return -- 2300
	end -- 2300
	local keep = {} -- 2302
	local i = 0 -- 2303
	do -- 2303
		i = 0 -- 2304
		while i < #events do -- 2304
			do -- 2304
				local e = events[i + 1] -- 2305
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2305
					goto __continue308 -- 2307
				end -- 2307
				keep[#keep + 1] = e -- 2309
			end -- 2309
			::__continue308:: -- 2309
			i = i + 1 -- 2304
		end -- 2304
	end -- 2304
	if #keep == 0 then -- 2304
		return -- 2312
	end -- 2312
	self.events = __TS__ArrayConcat(keep, self.events) -- 2314
	do -- 2314
		i = 0 -- 2315
		while i < #self.events do -- 2315
			self.events[i + 1].seq = i -- 2316
			i = i + 1 -- 2315
		end -- 2315
	end -- 2315
	self.eventSeq = #self.events -- 2318
end -- 2298
function Play.prototype.talentRank(self, talent) -- 2321
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2321
		return self.run.story.talents.ranks[talent] or 0 -- 2323
	end -- 2323
	return 0 -- 2325
end -- 2321
function Play.prototype.reloadNeedTicks(self) -- 2329
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2330
end -- 2329
function Play.prototype.getStoryTalentOffers(self) -- 2334
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2334
		return {} -- 2336
	end -- 2336
	local st = self.run.story.talents -- 2338
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2339
end -- 2334
function Play.prototype.getStoryTalentRanks(self) -- 2343
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2343
		return nil -- 2345
	end -- 2345
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2347
end -- 2343
function Play.prototype.getEscortAttempt(self) -- 2351
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2352
end -- 2351
function Play.prototype.chooseTalent(self, slot) -- 2355
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2355
		return false -- 2357
	end -- 2357
	local st = self.run.story.talents -- 2359
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2360
	if st == nil or talent == nil then -- 2360
		return false -- 2362
	end -- 2362
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2364
	st.offers = {} -- 2365
	self.talentModalActive = false -- 2366
	local extraMsg = "" -- 2367
	if talent == "vitality" then -- 2367
		self.maxHp = self.maxHp + 1 -- 2369
		self.hp = self.hp + 1 -- 2370
		self.run.story.maxHp = self.maxHp -- 2371
		self.run.story.hp = self.hp -- 2372
	elseif talent == "salvage" then -- 2372
		local inv = self.run.inventory -- 2374
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2374
			inv.wood = inv.wood + 1 -- 2376
			extraMsg = " · 得木纹筹×1" -- 2377
		else -- 2377
			inv.bell = inv.bell + 1 -- 2379
			extraMsg = " · 得铃纹筹×1" -- 2380
		end -- 2380
		self:syncCraftBench() -- 2382
	end -- 2382
	self.sessionDirty = true -- 2384
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2385
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2386
	return true -- 2387
end -- 2355
function Play.prototype.beginReload(self) -- 2394
	self.reloadT = self:reloadTicks() -- 2395
	local camp = self.room.campaign -- 2396
	if camp ~= nil and camp.reloadPuzzle == true then -- 2396
		self:openReloadPuzzle() -- 2398
	end -- 2398
end -- 2394
function Play.prototype.openReloadPuzzle(self) -- 2403
	self.jumpBufT = 0 -- 2404
	self.reloadOpen = true -- 2405
	self.reloadAnswerTicks = 0 -- 2406
	self.reloadWorldTicks = 0 -- 2407
	self.reloadPath = {RELOAD_START} -- 2408
	self.reloadPendingEffect = "" -- 2409
	self.reloadTryCount = self.reloadTryCount + 1 -- 2410
	self:emit( -- 2411
		"reloadOpen", -- 2411
		{ -- 2411
			tryCount = self.reloadTryCount, -- 2411
			needTicks = self:reloadNeedTicks() -- 2411
		} -- 2411
	) -- 2411
end -- 2403
function Play.prototype.closeReloadPuzzle(self) -- 2415
	self.reloadOpen = false -- 2416
	self.reloadAnswerTicks = 0 -- 2417
	self.reloadWorldTicks = 0 -- 2418
	self.reloadPath = {RELOAD_START} -- 2419
	self.reloadPendingEffect = "" -- 2420
end -- 2415
function Play.prototype.reloadTapNode(self, node) -- 2427
	if not self.reloadOpen then -- 2427
		return -- 2429
	end -- 2429
	local path = self.reloadPath -- 2431
	local last = path[#path] -- 2432
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2432
		self.reloadPath = {RELOAD_START} -- 2434
		self:emit("reloadInvalid", {node = node, at = last}) -- 2435
		return -- 2436
	end -- 2436
	path[#path + 1] = node -- 2438
	if node ~= RELOAD_TARGET then -- 2438
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2440
		return -- 2441
	end -- 2441
	if not reloadPathValid(path) then -- 2441
		self.reloadPath = {RELOAD_START} -- 2444
		self:emit("reloadInvalid", {node = node, at = last}) -- 2445
		return -- 2446
	end -- 2446
	self.reloadPendingEffect = reloadEffectOf(path) -- 2448
	self.reloadOpen = false -- 2449
	self.reloadT = 0 -- 2450
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2451
	self:flashSet( -- 2454
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2454
		1.4 -- 2454
	) -- 2454
end -- 2427
function Play.prototype.consumeReloadEffect(self) -- 2458
	local e = self.reloadPendingEffect -- 2459
	if e ~= "" then -- 2459
		self.reloadPendingEffect = "" -- 2461
	end -- 2461
	return e -- 2463
end -- 2458
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2470
	if count == nil then -- 2470
		count = 1 -- 2470
	end -- 2470
	if delayTicks == nil then -- 2470
		delayTicks = 60 -- 2470
	end -- 2470
	local best = -1 -- 2471
	local bestD = 1000000000 -- 2472
	local i = 0 -- 2473
	local woken = {} -- 2474
	local n = 0 -- 2475
	while n < count do -- 2475
		best = -1 -- 2477
		bestD = 1000000000 -- 2478
		do -- 2478
			i = 0 -- 2479
			while i < #self.enemies do -- 2479
				do -- 2479
					if woken[i] == true then -- 2479
						goto __continue342 -- 2481
					end -- 2481
					local e = self.enemies[i + 1] -- 2483
					if not e.alive then -- 2483
						goto __continue342 -- 2485
					end -- 2485
					local d = math.abs(e.x - from.x) -- 2487
					if d < bestD then -- 2487
						bestD = d -- 2489
						best = i -- 2490
					end -- 2490
				end -- 2490
				::__continue342:: -- 2490
				i = i + 1 -- 2479
			end -- 2479
		end -- 2479
		if best < 0 then -- 2479
			break -- 2494
		end -- 2494
		woken[best] = true -- 2496
		local e = self.enemies[best + 1] -- 2497
		e.awake = true -- 2498
		e.warnT = 0 -- 2499
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2500
		n = n + 1 -- 2501
	end -- 2501
	if n == 0 then -- 2501
		return -- 2504
	end -- 2504
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2506
end -- 2470
function Play.prototype.reloadTicks(self) -- 2509
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2510
end -- 2509
function Play.prototype.update(self, dt, input) -- 2513
	self:syncCraftBench() -- 2514
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2514
		self:closeCraftBench() -- 2516
		return -- 2517
	end -- 2517
	if input.pause.pressed then -- 2517
		self.paused = not self.paused -- 2520
	end -- 2520
	if self.flashT > 0 then -- 2520
		self.flashT = self.flashT - dt -- 2523
		if self.flashT <= 0 then -- 2523
			self.flash = "" -- 2525
		end -- 2525
	end -- 2525
	if self.traceT > 0 then -- 2525
		self.traceT = self.traceT - dt -- 2529
		if self.traceT <= 0 then -- 2529
			self.trace = nil -- 2531
		end -- 2531
	end -- 2531
	if self.paused then -- 2531
		self:updateCamera(dt) -- 2535
		return -- 2536
	end -- 2536
	if self.escortFailed then -- 2536
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2540
		self:updateCamera(dt) -- 2541
		return -- 2542
	end -- 2542
	if self.craftBench.active then -- 2542
		self:updateCamera(dt) -- 2547
		return -- 2548
	end -- 2548
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2548
		self:updateCamera(dt) -- 2552
		return -- 2553
	end -- 2553
	if self.storyDialogJustClosedT > 0 then -- 2553
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2556
	end -- 2556
	if self:isStoryDialogActive() then -- 2556
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2560
		if input.interact.pressed or input.jump.pressed or input.fire.pressed or input.uiPressed or input.navConfirm then -- 2560
			self:advanceStoryDialog() -- 2562
		end -- 2562
		self:updateCamera(dt) -- 2564
		return -- 2565
	end -- 2565
	if self.reloadOpen then -- 2565
		local needTicks = self:reloadNeedTicks() -- 2571
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2572
		if self.reloadAnswerTicks > needTicks then -- 2572
			self.reloadOpen = false -- 2574
			self.reloadPendingEffect = "" -- 2575
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2576
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2577
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2577
			self:updateCamera(dt) -- 2579
			return -- 2580
		else -- 2580
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2582
		end -- 2582
	end -- 2582
	self.ticks = self.ticks + 1 -- 2586
	if self.invulnT > 0 then -- 2586
		self.invulnT = self.invulnT - 1 -- 2590
	end -- 2590
	if self.isCampaign then -- 2590
		local ____self_run_111, ____ticks_112 = self.run, "ticks" -- 2590
		____self_run_111[____ticks_112] = ____self_run_111[____ticks_112] + 1 -- 2593
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2594
	end -- 2594
	local p = self.player -- 2596
	self:stepPlayer(p, dt, input) -- 2597
	self:refreshCover(p, input) -- 2599
	if self.carryOn then -- 2599
		self:carryPose() -- 2601
	end -- 2601
	if self.isCampaign then -- 2601
		self:stepCampaign(dt, input) -- 2604
		if not self.carryOn then -- 2604
			self:stepCampaignPartner(dt) -- 2606
		end -- 2606
	elseif self:isCityExplore() then -- 2606
		self:stepCityNight(dt, input) -- 2609
		self:stepCampaignPartner(dt) -- 2610
	end -- 2610
	self:stepEnemies(dt, input) -- 2614
	if not self.isCampaign and not self:isCityExplore() then -- 2614
		self:stepStory(dt, input) -- 2616
		self:stepEscort(dt, input) -- 2617
		self:stepVillage(dt, input) -- 2618
		self:stepChase(dt, input) -- 2619
		self:stepInteract(dt, input) -- 2620
	end -- 2620
	self:updateGate() -- 2622
	if self.tutorialDirector ~= nil then -- 2622
		self.tutorialDirector:update(self, dt) -- 2624
	end -- 2624
	self:updateCamera(dt) -- 2626
	self:syncStory() -- 2628
end -- 2513
function Play.prototype.isEnemyLineClear(self, index) -- 2632
	local e = self.enemies[index + 1] -- 2633
	if e == nil or not e.alive then -- 2633
		return false -- 2635
	end -- 2635
	if self.reloadPendingEffect == "light" then -- 2635
		return true -- 2638
	end -- 2638
	local a = self.player -- 2640
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2641
	local muzzleY = a.y + a.h * 0.72 -- 2642
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2643
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2644
	local tx = e.x -- 2645
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2646
	local targetDepth = e.depth or 0 -- 2647
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2648
	local dx = tx - ox -- 2649
	local dy = ty - oy -- 2650
	local dist = math.sqrt(dx * dx + dy * dy) -- 2651
	if dist < 1 then -- 2651
		return true -- 2653
	end -- 2653
	local ndx = dx / dist -- 2655
	local ndy = dy / dist -- 2656
	local dDepth = (targetDepth - a.depth) / dist -- 2657
	local solid = self:raycastSolid({ -- 2658
		x = ox, -- 2659
		y = muzzleY, -- 2660
		dx = ndx, -- 2661
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2662
		depth = a.depth, -- 2663
		dDepth = dDepth -- 2664
	}) -- 2664
	return solid.t < 0 or solid.t >= dist - 8 -- 2666
end -- 2632
function Play.prototype.isUnderLowCeiling(self) -- 2670
	return self.childMode and self:needsCrouch(self.player) -- 2671
end -- 2670
function Play.prototype.canUseAmmoPack(self) -- 2675
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2676
end -- 2675
function Play.prototype.useAmmoPack(self) -- 2681
	if not self:canUseAmmoPack() then -- 2681
		return false -- 2683
	end -- 2683
	local inv = self.run.inventory -- 2685
	self.reloadT = 0 -- 2686
	self:closeReloadPuzzle() -- 2687
	inv.ammo = inv.ammo - 1 -- 2688
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2689
	self:log("用备用弹包") -- 2690
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2691
	return true -- 2692
end -- 2681
function Play.prototype.needsCrouch(self, a) -- 2696
	for ____, box in ipairs(self.boxes) do -- 2697
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2697
			return true -- 2702
		end -- 2702
	end -- 2702
	return false -- 2705
end -- 2696
function Play.prototype.coverAt(self, a) -- 2712
	local best = nil -- 2713
	local bestGap = 24 -- 2714
	local half = a.w / 2 -- 2715
	local i = 0 -- 2716
	do -- 2716
		i = 0 -- 2717
		while i < #self.boxes do -- 2717
			do -- 2717
				local b = self.boxes[i + 1] -- 2718
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2718
					goto __continue389 -- 2720
				end -- 2720
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2720
					goto __continue389 -- 2723
				end -- 2723
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2725
				if gap < bestGap then -- 2725
					bestGap = gap -- 2727
					best = b -- 2728
				end -- 2728
			end -- 2728
			::__continue389:: -- 2728
			i = i + 1 -- 2717
		end -- 2717
	end -- 2717
	return best -- 2731
end -- 2712
function Play.prototype.nearCover(self, a) -- 2734
	return self:coverAt(a) ~= nil -- 2735
end -- 2734
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2739
	if enemy == nil then -- 2739
		return false -- 2741
	end -- 2741
	local fromRight = enemy.x >= a.x -- 2743
	local edge = fromRight and b.x0 or b.x1 -- 2744
	local ____fromRight_113 -- 2745
	if fromRight then -- 2745
		____fromRight_113 = edge >= a.x - 0.001 and edge <= enemy.x -- 2745
	else -- 2745
		____fromRight_113 = edge <= a.x + 0.001 and edge >= enemy.x -- 2746
	end -- 2746
	local between = ____fromRight_113 -- 2745
	local separation = enemy.x - a.x -- 2747
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2748
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2749
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2750
end -- 2739
function Play.prototype.nearestEnemy(self, a) -- 2753
	local best -- 2754
	local bestD = 1000000000 -- 2755
	local i = 0 -- 2756
	do -- 2756
		i = 0 -- 2757
		while i < #self.enemies do -- 2757
			do -- 2757
				local e = self.enemies[i + 1] -- 2758
				if not e.alive then -- 2758
					goto __continue398 -- 2760
				end -- 2760
				local d = math.abs(e.x - a.x) -- 2762
				if d < bestD then -- 2762
					bestD = d -- 2764
					best = e -- 2765
				end -- 2765
			end -- 2765
			::__continue398:: -- 2765
			i = i + 1 -- 2757
		end -- 2757
	end -- 2757
	return best -- 2768
end -- 2753
function Play.prototype.refreshCover(self, a, input) -- 2772
	if self.childMode then -- 2772
		self.coverNear = false -- 2774
		self.coverHug = false -- 2775
		self.coverEntity = "" -- 2776
		self.coverBlocking = false -- 2777
		a.covered = false -- 2778
		return -- 2779
	end -- 2779
	local b = self:coverAt(a) -- 2781
	self.coverNear = b ~= nil -- 2782
	a.covered = self.coverNear and input.cover.held -- 2783
	self.coverHug = a.covered -- 2784
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2785
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2786
		b, -- 2786
		a, -- 2786
		self:nearestEnemy(a) -- 2786
	) -- 2786
end -- 2772
function Play.prototype.cartHandleInReach(self, a) -- 2790
	if a == nil then -- 2790
		a = self.player -- 2790
	end -- 2790
	local c = self.room.cart -- 2791
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2791
		return false -- 2793
	end -- 2793
	local handleX = self.cartAxle + c.handleOffset -- 2795
	local ____table_childMode_114 -- 2796
	if self.childMode then -- 2796
		____table_childMode_114 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2797
	else -- 2797
		____table_childMode_114 = inReachDepth(a.depth, c.depth or 0) -- 2798
	end -- 2798
	local depthOk = ____table_childMode_114 -- 2796
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2799
end -- 2790
function Play.prototype.nearLowLedge(self, a, facing) -- 2804
	if facing == nil then -- 2804
		facing = a.facing -- 2804
	end -- 2804
	local reach = 26 -- 2805
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2806
	local x1 = x0 + reach -- 2807
	local i = 0 -- 2808
	do -- 2808
		i = 0 -- 2809
		while i < #self.boxes do -- 2809
			do -- 2809
				local b = self.boxes[i + 1] -- 2810
				if b.passable or b.broken or b.hidden or b.soft then -- 2810
					goto __continue407 -- 2811
				end -- 2811
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2811
					goto __continue407 -- 2813
				end -- 2813
				local rise = b.y1 - a.y -- 2815
				if rise > 0 and rise <= LEDGE_RISE then -- 2815
					return true -- 2817
				end -- 2817
			end -- 2817
			::__continue407:: -- 2817
			i = i + 1 -- 2809
		end -- 2809
	end -- 2809
	return false -- 2820
end -- 2804
function Play.prototype.stepPlayer(self, a, dt, input) -- 2823
	a.depthSpeed = 0 -- 2824
	if not a.alive then -- 2824
		return -- 2826
	end -- 2826
	local isChild = self.childMode -- 2828
	local lowArch = isChild and self:needsCrouch(a) -- 2830
	if self:storyLocked() then -- 2830
		a.vx = 0 -- 2833
		a.crouch = isChild and lowArch -- 2834
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2835
		self.coyoteT = 0 -- 2836
		self.jumpBufT = 0 -- 2837
		self.playerJumped = false -- 2838
		self.jumpCutActive = false -- 2839
		self:fallY(a, dt) -- 2840
		return -- 2841
	end -- 2841
	if not isChild and self.escort.state == "calming" then -- 2841
		a.crouch = false -- 2845
		a.h = SOLDIER_H -- 2846
		a.vx = 0 -- 2847
		self.coyoteT = 0 -- 2848
		self.jumpBufT = 0 -- 2849
		self.playerJumped = false -- 2850
		self.jumpCutActive = false -- 2851
		self:fallY(a, dt) -- 2852
		return -- 2853
	end -- 2853
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2855
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2856
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2857
	local nearCover = not isChild and self:nearCover(a) -- 2858
	a.covered = nearCover and input.cover.held -- 2859
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2861
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2862
	if a.onGround then -- 2862
		self.coyoteT = 0.09 -- 2866
		self.playerJumped = false -- 2867
		self.jumpCutActive = false -- 2868
	else -- 2868
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2870
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2870
			self.jumpCutActive = true -- 2872
		end -- 2872
	end -- 2872
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2872
		self.jumpBufT = 0 -- 2876
	elseif input.jump.pressed then -- 2876
		self.jumpBufT = 0.1 -- 2878
		self.bufferedJumpReleased = input.jump.released -- 2879
	else -- 2879
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2881
		if self.jumpBufT > 0 and input.jump.released then -- 2881
			self.bufferedJumpReleased = true -- 2882
		end -- 2882
	end -- 2882
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2882
		a.rollT = 0 -- 2887
	end -- 2887
	if a.rollT > 0 then -- 2887
		if a.rollT <= 0.075 then -- 2887
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 2887
				a.rollT = 0 -- 2891
				self.jumpBufT = 0 -- 2892
				self:shoot(a) -- 2893
				return -- 2894
			end -- 2894
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2894
				a.rollT = 0 -- 2897
				a.vy = SOLDIER_JUMP -- 2898
				a.onGround = false -- 2899
				self.coyoteT = 0 -- 2900
				self.jumpBufT = 0 -- 2901
				self.playerJumped = true -- 2902
				self.jumpCutActive = self.bufferedJumpReleased -- 2903
				self:flashSet("翻上去", 0.3) -- 2904
				return -- 2905
			end -- 2905
		end -- 2905
		local rollStep = math.min(dt, a.rollT) -- 2908
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2909
		local curveMul = 1.28 - 0.56 * progress -- 2910
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2911
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2912
		a.vx = a.facing * rollSpd * curveMul -- 2913
		self:slideX(a, a.vx * rollStep) -- 2914
		self:clampGateIdleBarrier(a) -- 2915
		self:fallY(a, dt, true) -- 2916
		if a.rollT <= 0 then -- 2916
			self:flashSet("翻滚结束", 0.5) -- 2918
		end -- 2918
		return -- 2920
	end -- 2920
	if not isChild and self.jumpBufT > 0 then -- 2920
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2924
		local vault = self:nearLowLedge(a, facing) -- 2925
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2926
		if canVault then -- 2926
			a.facing = facing -- 2928
			self.jumpBufT = 0 -- 2929
			a.vy = SOLDIER_JUMP -- 2930
			a.onGround = false -- 2931
			self.coyoteT = 0 -- 2932
			self.playerJumped = true -- 2933
			self.jumpCutActive = self.bufferedJumpReleased -- 2934
			self:flashSet("翻上去", 0.3) -- 2935
			return -- 2936
		end -- 2936
		if a.onGround then -- 2936
			a.facing = facing -- 2939
			self.jumpBufT = 0 -- 2940
			a.rollT = ROLL_TIME -- 2941
			self:flashSet("翻滚", 0.3) -- 2942
			return -- 2943
		end -- 2943
	end -- 2943
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2947
	if isChild then -- 2947
		if input.cover.held then -- 2947
			speed = CHILD_SLOW -- 2950
		end -- 2950
		if a.crouch then -- 2950
			speed = CHILD_SLOW -- 2953
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2953
			speed = CHILD_SPEED * 1.22 -- 2957
		end -- 2957
	else -- 2957
		if self:isEscortRoom() then -- 2957
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2961
		end -- 2961
		if a.covered then -- 2961
			speed = speed * 0.45 -- 2964
		end -- 2964
	end -- 2964
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2969
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2970
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2972
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2973
	if dir ~= 0 then -- 2973
		a.facing = dir > 0 and 1 or -1 -- 2975
	end -- 2975
	local targetVx = dir * speed * diagonal -- 2978
	if handsBusy then -- 2978
		a.vx = 0 -- 2980
	elseif dir ~= 0 then -- 2980
		local reversing = a.vx * targetVx < -1 -- 2982
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2983
		local maxStep = speed / rampTime * dt -- 2984
		local diffVx = targetVx - a.vx -- 2985
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2986
	else -- 2986
		local stopTime = a.onGround and 0.04 or 0.08 -- 2988
		local maxDecel = speed / stopTime * dt -- 2989
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2990
	end -- 2990
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2994
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2994
		a.vy = CHILD_JUMP -- 2996
		a.onGround = false -- 2997
		self.coyoteT = 0 -- 2998
		self.jumpBufT = 0 -- 2999
		self.playerJumped = true -- 3000
		self.jumpCutActive = self.bufferedJumpReleased -- 3001
		self:flashSet("跳", 0.25) -- 3002
	end -- 3002
	local previousDepth = a.depth -- 3006
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 3007
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 3008
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3009
	self:slideX(a, a.vx * dt) -- 3010
	self:clampGateIdleBarrier(a) -- 3011
	self:fallY(a, dt, true) -- 3012
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 3012
		self:shoot(a) -- 3016
	end -- 3016
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 3019
	local ____temp_117 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 3020
	if ____temp_117 then -- 3020
		local ____opt_115 = self.room.campaign -- 3020
		____temp_117 = (____opt_115 and ____opt_115.reloadPuzzle) == true -- 3020
	end -- 3020
	if ____temp_117 and wantManualReload then -- 3020
		input.uiRightPressed = false -- 3022
		self:beginReload() -- 3023
	end -- 3023
end -- 2823
function Play.prototype.clampGateIdleBarrier(self, a) -- 3028
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 3028
		local houseLimit = self.ox + 615 -- 3030
		if a.x > houseLimit then -- 3030
			a.x = houseLimit -- 3032
			a.vx = math.min(0, a.vx) -- 3033
		end -- 3033
		return -- 3035
	end -- 3035
	local ____opt_118 = self.room.story -- 3035
	local g = ____opt_118 and ____opt_118.gate -- 3037
	if g == nil or self.phase ~= "gate-idle" then -- 3037
		return -- 3039
	end -- 3039
	local limitX = g.doorX - 40 -- 3041
	if a.x > limitX then -- 3041
		a.x = limitX -- 3043
		a.vx = math.min(0, a.vx) -- 3044
		if self.gateBarrierFlashCd <= 0 then -- 3044
			self.gateBarrierFlashCd = 150 -- 3046
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3047
		end -- 3047
	end -- 3047
end -- 3028
function Play.prototype.npcNavWorld(self, includeCart) -- 3053
	if includeCart == nil then -- 3053
		includeCart = true -- 3053
	end -- 3053
	local c = self.room.cart -- 3054
	local extraBoxes -- 3055
	if includeCart and c.bodyW > 0 then -- 3055
		local cd = c.depth or 0 -- 3057
		extraBoxes = {{ -- 3058
			x0 = self.cartAxle - c.bodyW * 0.5, -- 3059
			x1 = self.cartAxle + c.bodyW * 0.5, -- 3060
			y0 = c.baseY, -- 3061
			y1 = c.baseY + c.wheelR + c.bodyH, -- 3062
			depth = {min = cd - 12, max = cd + 12} -- 3063
		}} -- 3063
	end -- 3063
	return { -- 3066
		minX = self.room.minX, -- 3067
		maxX = self.room.maxX, -- 3068
		depth = self.room.depth, -- 3069
		boxes = self.boxes, -- 3070
		extraBoxes = extraBoxes -- 3071
	} -- 3071
end -- 3053
function Play.prototype.updatePartnerFollowFacing(self, dt) -- 3076
	local p = self.player -- 3077
	local pf = p.facing >= 0 and 1 or -1 -- 3078
	if math.abs(p.vx) > 20 then -- 3078
		self.partnerFollowFacing = pf -- 3080
		self.partnerFacingHold = 0 -- 3081
	elseif pf ~= self.partnerFollowFacing then -- 3081
		self.partnerFacingHold = self.partnerFacingHold + dt -- 3083
		if self.partnerFacingHold >= 0.25 then -- 3083
			self.partnerFollowFacing = pf -- 3085
			self.partnerFacingHold = 0 -- 3086
		end -- 3086
	else -- 3086
		self.partnerFacingHold = 0 -- 3089
	end -- 3089
	return self.partnerFollowFacing -- 3091
end -- 3076
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3095
	if probeDepth == nil then -- 3095
		probeDepth = a.depth -- 3095
	end -- 3095
	if dir == 0 or self.room.depth == nil then -- 3095
		return nil -- 3097
	end -- 3097
	local half = a.w / 2 -- 3099
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3100
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3101
	do -- 3101
		local i = 0 -- 3102
		while i < #self.boxes do -- 3102
			do -- 3102
				local b = self.boxes[i + 1] -- 3103
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3103
					goto __continue461 -- 3105
				end -- 3105
				if b.y1 - a.y <= 44 then -- 3105
					goto __continue461 -- 3108
				end -- 3108
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3108
					goto __continue461 -- 3111
				end -- 3111
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3111
					goto __continue461 -- 3114
				end -- 3114
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3114
					goto __continue461 -- 3117
				end -- 3117
				return b -- 3119
			end -- 3119
			::__continue461:: -- 3119
			i = i + 1 -- 3102
		end -- 3102
	end -- 3102
	return nil -- 3121
end -- 3095
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3125
	local road = self.room.depth -- 3126
	if road == nil or blocker.depth == nil then -- 3126
		return nil -- 3128
	end -- 3128
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3130
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3131
	local canFront = frontLane >= road.min -- 3132
	local canBack = backLane <= road.max -- 3133
	if not canFront and not canBack then -- 3133
		return nil -- 3135
	end -- 3135
	if canFront and canBack then -- 3135
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3138
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3139
		return frontCost <= backCost and frontLane or backLane -- 3140
	end -- 3140
	return canFront and frontLane or backLane -- 3142
end -- 3125
function Play.prototype.stepPartner(self, p, dt) -- 3146
	local a = self.partner -- 3147
	if not a.alive then -- 3147
		return -- 3149
	end -- 3149
	a.crouch = false -- 3151
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3152
	a.vx = 0 -- 3153
	a.depthSpeed = 0 -- 3154
	self:fallY(a, dt) -- 3155
end -- 3146
function Play.prototype.stepEscort(self, dt, input) -- 3162
	local a = self.partner -- 3163
	a.depthSpeed = 0 -- 3164
	if not a.alive then -- 3164
		return -- 3166
	end -- 3166
	if self.room.key == "gatepath" then -- 3166
		if self.carryOn then -- 3166
			return -- 3171
		end -- 3171
		local p = self.player -- 3174
		a.depth = p.depth -- 3175
		a.facing = p.facing -- 3176
		a.crouch = false -- 3177
		a.h = CHILD_H -- 3178
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3179
		a.y = p.y -- 3180
		a.vy = 0 -- 3181
		a.vx = p.vx -- 3182
		a.onGround = p.onGround -- 3183
		return -- 3184
	end -- 3184
	if not self:escortOn() then -- 3184
		a.vx = 0 -- 3187
		self:fallY(a, dt) -- 3188
		return -- 3189
	end -- 3189
	local p = self.player -- 3191
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3192
	local hadKnock1 = self.escort.knock1 -- 3193
	local hadKnock2 = self.escort.knock2 -- 3194
	self.calmConsumed = self.escort:update( -- 3195
		input, -- 3195
		p.x, -- 3195
		p.facing, -- 3195
		a.x, -- 3195
		dist -- 3195
	) -- 3195
	if not hadKnock1 and self.escort.knock1 then -- 3195
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3198
	end -- 3198
	if not hadKnock2 and self.escort.knock2 then -- 3198
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3201
	end -- 3201
	a.crouch = self.escort.crouchPose -- 3203
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3204
	if self.escort.stopped then -- 3204
		a.vx = 0 -- 3206
		a.depthSpeed = 0 -- 3207
		resetNavState(self.partnerNav) -- 3208
		self:fallY(a, dt) -- 3209
		return -- 3210
	end -- 3210
	local world = self:npcNavWorld(false) -- 3212
	local followFace = self:updatePartnerFollowFacing(dt) -- 3213
	local desiredX = self.escort.targetX -- 3214
	local desiredDepth = self.escort.state == "follow" and p.depth or 0 -- 3215
	if self.escort.state == "follow" then -- 3215
		local rawX = p.x - followFace * 30 -- 3217
		local safe = projectSafeTarget( -- 3218
			world, -- 3218
			rawX, -- 3218
			p.depth, -- 3218
			p.x, -- 3218
			p.depth, -- 3218
			a.y, -- 3218
			a.w, -- 3218
			a.h, -- 3218
			ACTOR_DEPTH_HALF -- 3218
		) -- 3218
		desiredX = safe.x -- 3219
		desiredDepth = safe.depth -- 3220
	end -- 3220
	local res = stepNpcNav25D(world, { -- 3222
		x = a.x, -- 3223
		y = a.y, -- 3224
		depth = a.depth, -- 3225
		w = a.w, -- 3226
		h = a.h, -- 3227
		halfD = ACTOR_DEPTH_HALF, -- 3228
		targetX = desiredX, -- 3229
		targetDepth = desiredDepth, -- 3230
		moveSpeed = CHILD_SPEED, -- 3231
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3232
		dt = dt, -- 3233
		arriveX = 6, -- 3234
		arriveDepth = 0.25, -- 3235
		jumpableMaxH = 44, -- 3236
		allowJumpBlocked = true, -- 3237
		probeDist = 28, -- 3238
		stuckThreshold = 18 -- 3239
	}, self.partnerNav) -- 3239
	a.x = res.x -- 3241
	a.depth = res.depth -- 3242
	a.vx = res.vx -- 3243
	a.depthSpeed = res.depthSpeed -- 3244
	if res.movedDirX ~= 0 then -- 3244
		a.facing = res.movedDirX -- 3246
	end -- 3246
	local canJumpDepthLow = res.blockedDepth and res.blockerDepth ~= nil and res.blockerDepth.y1 - a.y <= 44 and self.partnerNav.bypassDepth == nil -- 3249
	if a.onGround and not a.crouch and (res.canJumpBlocker or canJumpDepthLow) then -- 3249
		a.vy = CHILD_JUMP -- 3254
		a.onGround = false -- 3255
	end -- 3255
	self:fallY(a, dt) -- 3257
end -- 3162
function Play.prototype.escortOn(self) -- 3261
	if self.room.key == "tutorial" then -- 3261
		return not self.childMode -- 3263
	end -- 3263
	if self.room.key == "checkpoint" then -- 3263
		return true -- 3266
	end -- 3266
	if self.room.key == "gatepath" then -- 3266
		return true -- 3269
	end -- 3269
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3269
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3272
	end -- 3272
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3272
		return true -- 3276
	end -- 3276
	return self.room.key == "street" -- 3278
end -- 3261
function Play.prototype.storyLocked(self) -- 3282
	if self.caughtT > 0 then -- 3282
		return true -- 3284
	end -- 3284
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3284
		return true -- 3288
	end -- 3288
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3288
		return true -- 3291
	end -- 3291
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3291
		return true -- 3294
	end -- 3294
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3294
		return true -- 3297
	end -- 3297
	if self.craftBench.active then -- 3297
		return true -- 3301
	end -- 3301
	return false -- 3303
end -- 3282
function Play.prototype.swapToChild(self, x) -- 3307
	local tmp = self.player -- 3308
	self.player = self.partner -- 3309
	self.partner = tmp -- 3310
	self.childMode = true -- 3311
	self.player.alive = true -- 3312
	self.player.x = self.ox + x -- 3313
	self.player.y = 0 -- 3314
	self.player.depth = 0 -- 3315
	self.player.depthSpeed = 0 -- 3316
	self.player.vy = 0 -- 3317
	self.player.vx = 0 -- 3318
	self.player.onGround = true -- 3319
	self.player.crouch = false -- 3320
	self.player.h = CHILD_H -- 3321
	self.player.facing = 1 -- 3322
	self.player.rollT = 0 -- 3323
	self.coyoteT = 0 -- 3324
	self.jumpBufT = 0 -- 3325
	self.playerJumped = false -- 3326
	self.jumpCutActive = false -- 3327
	self.partner.alive = true -- 3328
	self.cam.x = self.player.x -- 3329
end -- 3307
function Play.prototype.swapToSoldier(self, x, childX) -- 3333
	local tmp = self.player -- 3334
	self.player = self.partner -- 3335
	self.partner = tmp -- 3336
	self.childMode = false -- 3337
	self.player.alive = true -- 3338
	self.player.x = self.ox + x -- 3339
	self.player.y = 0 -- 3340
	self.player.depth = 0 -- 3341
	self.player.depthSpeed = 0 -- 3342
	self.player.vy = 0 -- 3343
	self.player.vx = 0 -- 3344
	self.player.onGround = true -- 3345
	self.player.crouch = false -- 3346
	self.player.h = SOLDIER_H -- 3347
	self.player.facing = 1 -- 3348
	self.player.rollT = 0 -- 3349
	self.coyoteT = 0 -- 3350
	self.jumpBufT = 0 -- 3351
	self.playerJumped = false -- 3352
	self.jumpCutActive = false -- 3353
	self.partner.alive = true -- 3354
	self.partner.x = self.ox + childX -- 3355
	self.partner.y = 0 -- 3356
	self.partner.depth = 0 -- 3357
	self.partner.depthSpeed = 0 -- 3358
	self.partner.vx = 0 -- 3359
	self.partner.vy = 0 -- 3360
	self.partner.onGround = true -- 3361
	self.partner.crouch = true -- 3362
	self.partner.h = CHILD_CROUCH_H -- 3363
	self.cam.x = self.player.x -- 3364
end -- 3333
function Play.prototype.stepStory(self, dt, input) -- 3368
	if self.room.key == "city_night" then -- 3368
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3368
			self:stepGate(dt, input) -- 3371
		else -- 3371
			self:stepPrologue(dt, input) -- 3373
		end -- 3373
		return -- 3375
	end -- 3375
	if self.room.key == "prologue" then -- 3375
		self:stepPrologue(dt, input) -- 3378
	elseif self.room.key == "street" then -- 3378
		self:stepStreet(dt, input) -- 3380
	elseif self.room.key == "gate" then -- 3380
		self:stepGate(dt, input) -- 3382
	elseif self.room.key == "gatepath" then -- 3382
		self:stepGatePath() -- 3384
	elseif self.room.key == "tower" then -- 3384
		self:stepTower(dt, input) -- 3386
	elseif self.room.key == "museum" then -- 3386
		self:stepMuseum(dt, input) -- 3388
	end -- 3388
end -- 3368
function Play.prototype.canPersistProgress(self) -- 3394
	return not self.isCampaign and self.run.source == "official" -- 3395
end -- 3394
function Play.prototype.wellWindow(self) -- 3399
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3400
end -- 3399
function Play.prototype.nearWell(self) -- 3405
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3406
end -- 3405
function Play.prototype.pickWell(self) -- 3414
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3414
		return false -- 3416
	end -- 3416
	self.phase = "prologue-well" -- 3418
	self.phaseTick = 0 -- 3419
	self.wellOpen = false -- 3420
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3421
	self:log("旧井拾取") -- 3422
	return true -- 3423
end -- 3414
function Play.prototype.stepPrologue(self, dt, input) -- 3426
	local child = self.partner -- 3427
	if self.museumReturn then -- 3427
		self.museumReturn = false -- 3430
		self.phase = "prologue-wait" -- 3431
		self.phaseTick = 0 -- 3432
		self.player.x = self.ox + 260 -- 3433
		self.player.y = 0 -- 3434
		self.player.depth = 0 -- 3435
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3436
	end -- 3436
	if self.phase == "prologue-wake" then -- 3436
		self.introTick = self.introTick + 1 -- 3440
		if self.introTick == 60 then -- 3440
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3442
		end -- 3442
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3442
			self.phase = "prologue-shadow" -- 3445
			self.introTick = 0 -- 3446
			self:flashSet("门缝里两道影子", 1.2) -- 3447
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3448
		end -- 3448
		return -- 3450
	end -- 3450
	if self.phase == "prologue-shadow" then -- 3450
		self.introTick = self.introTick + 1 -- 3453
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3453
			self.phase = "prologue-escape" -- 3456
			self.introTick = 0 -- 3457
			self.escapeRemaining = self.escapeDuration -- 3458
			self.escapeRetryCount = 0 -- 3459
			self:swapToChild(100) -- 3460
			self:flashSet( -- 3461
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3461
				1.6 -- 3461
			) -- 3461
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3462
		end -- 3462
		return -- 3466
	end -- 3466
	if self.phase == "prologue-escape" then -- 3466
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3469
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3469
			self.phase = "prologue-hide" -- 3472
			self.introTick = 0 -- 3473
			self.player.vx = 0 -- 3474
			self.player.crouch = true -- 3475
			self.player.h = CHILD_CROUCH_H -- 3476
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3477
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3478
			return -- 3482
		end -- 3482
		if self.escapeRemaining <= 0 then -- 3482
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3486
			self.player.x = self.ox + 100 -- 3487
			self.player.y = 0 -- 3488
			self.player.depth = 0 -- 3489
			self.player.vx = 0 -- 3490
			self.player.vy = 0 -- 3491
			self.escapeRemaining = self.escapeDuration -- 3492
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3493
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3494
			return -- 3495
		end -- 3495
		return -- 3497
	end -- 3497
	if self.phase == "prologue-hide" then -- 3497
		self.introTick = self.introTick + 1 -- 3500
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3500
			self.phase = "prologue-wait" -- 3503
			self.phaseTick = 0 -- 3504
			self.introTick = 0 -- 3505
			self:swapToSoldier(260, 300) -- 3506
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3507
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3508
		end -- 3508
		return -- 3510
	end -- 3510
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3513
	if self.phase == "prologue-wait" then -- 3513
		child.crouch = true -- 3515
		child.h = CHILD_CROUCH_H -- 3516
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3516
			self:pickWell() -- 3518
			return -- 3519
		end -- 3519
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3519
			self.archive.museumPhase = "well_reflect" -- 3524
			self.archiveDirty = true -- 3525
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3526
			return -- 3527
		end -- 3527
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3529
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3531
		if near and input.interact.pressed then -- 3531
			self.phase = "prologue-give" -- 3533
			self.phaseTick = 0 -- 3534
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3535
		end -- 3535
		return -- 3537
	end -- 3537
	if self.phase == "prologue-well" then -- 3537
		self.phaseTick = self.phaseTick + 1 -- 3541
		if self.phaseTick == 12 then -- 3541
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3543
		elseif self.phaseTick >= 30 then -- 3543
			self.phase = "prologue-wait" -- 3545
			self.phaseTick = 0 -- 3546
			self.wellTaken = true -- 3547
			self.wellOpen = false -- 3548
			self.run.archive.artifactOwned = true -- 3549
			self.archiveDirty = true -- 3550
			self:emit("artifactFound", { -- 3551
				x = self.ox + self.wellX, -- 3552
				y = 0, -- 3552
				room = "prologue", -- 3552
				once = true, -- 3552
				source = self.run.source -- 3553
			}) -- 3553
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3555
			self:log("井底取到时间穿梭器") -- 3556
		end -- 3556
		return -- 3558
	end -- 3558
	if self.phase == "prologue-give" then -- 3558
		self.phaseTick = self.phaseTick + 1 -- 3561
		if self.phaseTick == 36 then -- 3561
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3563
		elseif self.phaseTick == 108 then -- 3563
			self:flashSet("托孤字条折进红布袋", 1) -- 3565
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3565
			self.phase = "prologue-follow" -- 3567
			self.phaseTick = 0 -- 3568
			child.crouch = false -- 3569
			child.h = CHILD_H -- 3570
			self:flashSet("她跟上了", 1.2) -- 3571
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3572
		end -- 3572
		return -- 3574
	end -- 3574
	if self.room.key == "city_night" then -- 3574
		if self.player.x >= self.ox + 660 then -- 3574
			self.phase = "city-explore" -- 3579
			self.phaseTick = 0 -- 3580
			self.run.joined = true -- 3581
			self.hp = self.maxHp -- 3582
			self.checkpoint = 660 -- 3583
			self.sessionDirty = true -- 3584
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3585
		end -- 3585
		return -- 3587
	end -- 3587
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3587
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3590
		self:requestRoom(next, "序章跟到门口") -- 3591
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3592
	end -- 3592
end -- 3426
function Play.prototype.stepCityNight(self, dt, input) -- 3597
	local p = self.player -- 3598
	if self.reloadT > 0 then -- 3598
		self.reloadT = self.reloadT - 1 -- 3600
	end -- 3600
	if self.bracedShield ~= nil then -- 3600
		self.bracedShield.x = p.x + p.facing * 26 -- 3603
		self.bracedShield.y = p.y -- 3604
		local shBox = __TS__ArrayFind( -- 3605
			self.boxes, -- 3605
			function(____, b) return b.id == "braced_shield" end -- 3605
		) -- 3605
		if shBox ~= nil then -- 3605
			shBox.x0 = self.bracedShield.x - 15 -- 3607
			shBox.x1 = self.bracedShield.x + 15 -- 3608
			shBox.y0 = self.bracedShield.y -- 3609
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3610
		end -- 3610
	end -- 3610
	local i = 0 -- 3614
	do -- 3614
		i = 0 -- 3615
		while i < #self.pickups do -- 3615
			do -- 3615
				local pk = self.pickups[i + 1] -- 3616
				if self.run.taken[pk.id] == true then -- 3616
					goto __continue546 -- 3618
				end -- 3618
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3620
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3621
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3621
					goto __continue546 -- 3623
				end -- 3623
				if self:addItem(pk.kind) then -- 3623
					self.run.taken[pk.id] = true -- 3626
					self:flashSet("拾取 " .. pk.label, 1) -- 3627
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3628
				end -- 3628
			end -- 3628
			::__continue546:: -- 3628
			i = i + 1 -- 3615
		end -- 3615
	end -- 3615
	self.calmConsumed = false -- 3632
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3632
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3635
		local hadK1 = self.escort.knock1 -- 3636
		local hadK2 = self.escort.knock2 -- 3637
		self.calmConsumed = self.escort:update( -- 3638
			input, -- 3638
			p.x, -- 3638
			p.facing, -- 3638
			self.partner.x, -- 3638
			dist -- 3638
		) -- 3638
		if not hadK1 and self.escort.knock1 then -- 3638
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3640
		end -- 3640
		if not hadK2 and self.escort.knock2 then -- 3640
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3643
		end -- 3643
		self.partner.crouch = self.escort.crouchPose -- 3645
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3646
	end -- 3646
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3649
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3649
		local b = self:nearbyCampaignMechanism() -- 3651
		if b ~= nil then -- 3651
			self:useInteract(b) -- 3653
		else -- 3653
			self:useTacticalItem() -- 3655
		end -- 3655
	end -- 3655
	self:stepCampaignCart(dt, input) -- 3658
	local prevZone = self.cityZone -- 3661
	if p.x >= 5340 then -- 3661
		self.cityZone = 3 -- 3663
	elseif p.x >= 2740 then -- 3663
		self.cityZone = 2 -- 3665
	elseif p.x >= 940 then -- 3665
		self.cityZone = 1 -- 3667
	else -- 3667
		self.cityZone = 0 -- 3669
	end -- 3669
	if self.cityZone ~= prevZone then -- 3669
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3669
			self.checkpoint = 980 -- 3673
			self.sessionDirty = true -- 3674
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3674
			self.checkpoint = 2780 -- 3676
			self.sessionDirty = true -- 3677
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3677
			self.checkpoint = 5520 -- 3679
			self.sessionDirty = true -- 3680
		end -- 3680
	end -- 3680
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3680
		self.checkpoint = 3940 -- 3684
		self.sessionDirty = true -- 3685
	end -- 3685
	if p.x >= 5540 then -- 3685
		self.phase = "gate-idle" -- 3690
		self.phaseTick = 0 -- 3691
		self.gateTick = 0 -- 3692
		self.gateSpawned = 0 -- 3693
		self.enemies = {} -- 3694
		self.hp = self.maxHp -- 3695
		self.checkpoint = 5540 -- 3696
		self.sessionDirty = true -- 3697
		self.escort.fear = 0 -- 3698
		self.escort.state = "follow" -- 3699
		self.partner.crouch = false -- 3700
		self.partner.h = CHILD_H -- 3701
		if self.partner.x < 5460 then -- 3701
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3703
		end -- 3703
		resetNavState(self.partnerNav) -- 3705
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3706
	end -- 3706
end -- 3597
function Play.prototype.stepStreet(self, dt, input) -- 3711
	local p = self.player -- 3712
	local c = self.partner -- 3713
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3713
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3715
		self:requestRoom(next, "两人都到街尾") -- 3716
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3717
	end -- 3717
end -- 3711
function Play.prototype.spawnGateWave(self) -- 3721
	local ____self_120, ____gateSpawned_121 = self, "gateSpawned" -- 3721
	local ____self_gateSpawned_122 = ____self_120[____gateSpawned_121] -- 3721
	____self_120[____gateSpawned_121] = ____self_gateSpawned_122 + 1 -- 3722
	local idx = ____self_gateSpawned_122 -- 3722
	local ____opt_123 = self.room.story -- 3722
	local g = ____opt_123 and ____opt_123.gate -- 3723
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3724
	local enemy = { -- 3725
		x = baseSpawnX + idx * 62, -- 3726
		y = 0, -- 3726
		w = 26, -- 3726
		h = 84, -- 3726
		alive = true, -- 3727
		hitT = 0, -- 3727
		warnT = 0, -- 3727
		fireCd = 90 + idx * 45 -- 3727
	} -- 3727
	local ____self_enemies_125 = self.enemies -- 3727
	____self_enemies_125[#____self_enemies_125 + 1] = enemy -- 3729
	return enemy -- 3730
end -- 3721
function Play.prototype.restoreGateSession(self, s) -- 3734
	local ____opt_126 = self.room.story -- 3734
	local g = ____opt_126 and ____opt_126.gate -- 3735
	if g == nil then -- 3735
		return -- 3736
	end -- 3736
	self.gateFailCount = s.gateFailCount or 0 -- 3737
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3737
		return -- 3738
	end -- 3738
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3739
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3740
	self.gateRestartArmed = not self.gateNeedConfirm -- 3741
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3741
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3741
			local px = math.max( -- 3744
				self.room.minX + self.partner.w / 2, -- 3744
				math.min(g.waitX, s.partnerX) -- 3744
			) -- 3744
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3745
		end -- 3745
		return -- 3747
	end -- 3747
	self.partner.x = g.waitX -- 3749
	if s.phase ~= "gate-hold" then -- 3749
		return -- 3750
	end -- 3750
	self.phase = "gate-hold" -- 3751
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3752
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3752
		local ____opt_128 = s.gateEnemies -- 3752
		local saved = ____opt_128 and ____opt_128[self.gateSpawned + 1] -- 3754
		local enemy = self:spawnGateWave() -- 3755
		if saved ~= nil then -- 3755
			enemy.x = math.max( -- 3758
				self.room.minX, -- 3758
				math.min(self.room.maxX, saved.x) -- 3758
			) -- 3758
			enemy.alive = saved.alive -- 3759
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3760
			enemy.fireCd = saved.fireCd -- 3761
		end -- 3761
	end -- 3761
end -- 3734
function Play.prototype.stepGate(self, dt, input) -- 3767
	local ____temp_130 -- 3768
	if self.room.story == nil then -- 3768
		____temp_130 = nil -- 3768
	else -- 3768
		____temp_130 = self.room.story.gate -- 3768
	end -- 3768
	local g = ____temp_130 -- 3768
	if g == nil then -- 3768
		return -- 3770
	end -- 3770
	local p = self.player -- 3772
	if self.gateBarrierFlashCd > 0 then -- 3772
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3774
	end -- 3774
	if self.phase == "gate-idle" then -- 3774
		local a = self.partner -- 3780
		local gap = g.waitX - a.x -- 3781
		if math.abs(gap) > 3 then -- 3781
			local world = self:npcNavWorld(false) -- 3783
			local res = stepNpcNav25D(world, { -- 3784
				x = a.x, -- 3785
				y = a.y, -- 3786
				depth = a.depth, -- 3787
				w = a.w, -- 3788
				h = CHILD_H, -- 3789
				halfD = ACTOR_DEPTH_HALF, -- 3790
				targetX = g.waitX, -- 3791
				targetDepth = 0, -- 3792
				moveSpeed = CHILD_SPEED, -- 3793
				depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3794
				dt = dt, -- 3795
				arriveX = 3, -- 3796
				arriveDepth = 0.5, -- 3797
				jumpableMaxH = 44, -- 3798
				allowJumpBlocked = true, -- 3799
				probeDist = 28, -- 3800
				stuckThreshold = 18 -- 3801
			}, self.partnerNav) -- 3801
			a.x = res.x -- 3803
			a.depth = res.depth -- 3804
			a.vx = res.vx -- 3805
			a.depthSpeed = res.depthSpeed -- 3806
			a.facing = res.movedDirX ~= 0 and res.movedDirX or (gap > 0 and 1 or -1) -- 3807
			if res.canJumpBlocker and a.onGround then -- 3807
				a.vy = CHILD_JUMP -- 3809
				a.onGround = false -- 3810
			end -- 3810
			self:fallY(a, dt) -- 3812
		else -- 3812
			a.vx = 0 -- 3814
			a.x = g.waitX -- 3815
			resetNavState(self.partnerNav) -- 3816
			local previousDepth = a.depth -- 3818
			local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3819
			self:slideDepth( -- 3820
				a, -- 3820
				math.max( -- 3820
					-travel, -- 3820
					math.min(travel, 0 - previousDepth) -- 3820
				) -- 3820
			) -- 3820
			a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3821
			self:fallY(a, dt) -- 3822
		end -- 3822
		local nearWinch = self:isNearGateWinchZone(p) -- 3825
		local atWinch = self:isAtGateWinch(p) -- 3826
		local atWait = self:isGatePartnerReady() -- 3827
		local function snapWinchIfNeeded() -- 3828
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3828
				local winchLeft = g.winchX - 78 -- 3830
				local winchRight = g.winchX - 18 -- 3831
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3832
				self:placeActorSafely(p, snapX, 0, 0) -- 3833
			end -- 3833
		end -- 3828
		if self.gateNeedConfirm then -- 3828
			if not input.interact.held then -- 3828
				self.gateRestartArmed = true -- 3840
			end -- 3840
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3840
				snapWinchIfNeeded() -- 3843
				self.gateNeedConfirm = false -- 3844
				self.gateRestartArmed = true -- 3845
				self.phase = "gate-hold" -- 3846
				self.gateTick = 0 -- 3847
				self.gateSpawned = 0 -- 3848
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3849
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3850
			end -- 3850
			return -- 3852
		end -- 3852
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3852
			snapWinchIfNeeded() -- 3855
			self.phase = "gate-hold" -- 3856
			self.gateTick = 0 -- 3857
			self.gateSpawned = 0 -- 3858
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3859
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3860
		end -- 3860
		return -- 3862
	end -- 3862
	if self.phase == "gate-hold" then -- 3862
		self.gateTick = self.gateTick + 1 -- 3865
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3865
			local idx = self.gateSpawned -- 3868
			self:spawnGateWave() -- 3869
			self:flashSet( -- 3870
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3870
				0.9 -- 3870
			) -- 3870
		end -- 3870
		if self.gateTick == 900 then -- 3870
			self:flashSet("棚布落下", 1) -- 3873
		elseif self.gateTick == 2100 then -- 3873
			self:flashSet("门底透进冷光了", 1) -- 3875
		end -- 3875
		if self.gateTick >= g.holdTicks then -- 3875
			self:captureGateBlood() -- 3880
			self.phase = "gate-send" -- 3881
			self.phaseTick = 0 -- 3882
			self.enemies = {} -- 3884
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3885
		end -- 3885
		return -- 3887
	end -- 3887
	if self.phase == "gate-send" then -- 3887
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3890
		if near and input.interact.pressed then -- 3890
			self:commitRoute() -- 3894
			self:swapToChild(g.doorX + 30) -- 3895
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3896
			self.phaseTick = 0 -- 3897
			self.countTick = 0 -- 3898
			self.gateCountDoneEmitted = false -- 3899
			self.countArmed = false -- 3901
			self.countPrevMove = input.moveX -- 3902
			self:flashSet("门开了 · 送她出去", 1.8) -- 3903
		end -- 3903
		return -- 3905
	end -- 3905
	if self.phase == "gate-farewell" then -- 3905
		self.phaseTick = self.phaseTick + 1 -- 3908
		self.countPrevMove = input.moveX -- 3909
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3909
			self.phase = "gate-count" -- 3911
			self.phaseTick = 0 -- 3912
			self.countTick = 0 -- 3913
			self.gateCountDoneEmitted = false -- 3914
			self.countArmed = false -- 3915
		end -- 3915
		return -- 3917
	end -- 3917
	if self.phase == "gate-count" then -- 3917
		self.countTick = self.countTick + 1 -- 3920
		if self.countTick == 360 then -- 3920
			self:flashSet("门关上", 0.9) -- 3922
		end -- 3922
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3922
			self.gateCountDoneEmitted = true -- 3925
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3926
			if self.storyRoute == "soldier" then -- 3926
				self.phase = "gate-wait" -- 3932
				self.phaseTick = 0 -- 3933
				self.knocks = 1 -- 3934
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3935
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3937
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3938
			else -- 3938
				self:flashSet("数到二十", 2.2) -- 3940
			end -- 3940
		end -- 3940
		local prevMove = self.countPrevMove -- 3945
		self.countPrevMove = input.moveX -- 3946
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3946
			if prevMove <= 0 and input.moveX > 0 then -- 3946
				self.countArmed = true -- 3949
			end -- 3949
			if self.countArmed and input.moveX > 0 then -- 3949
				self.phase = "gate-walk" -- 3952
				self.phaseTick = 0 -- 3953
				self:flashSet("她迈出第一步", 1.4) -- 3954
				self:emit("storyExit", { -- 3955
					route = "child", -- 3955
					via = "walk", -- 3955
					countTick = self.countTick, -- 3955
					hp = self.hp, -- 3955
					maxHp = self.maxHp -- 3955
				}) -- 3955
			end -- 3955
		end -- 3955
		return -- 3958
	end -- 3958
	if self.phase == "gate-wait" then -- 3958
		self.phaseTick = self.phaseTick + 1 -- 3962
		if self.phaseTick == 12 then -- 3962
			self.knocks = 2 -- 3964
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3965
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3966
		end -- 3966
		local held = input.interact.held or self.intentGateReunionHold -- 3968
		if not held then -- 3968
			if self.handTicks > 0 then -- 3968
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3971
			end -- 3971
			self.handTicks = 0 -- 3973
			self.handArmed = true -- 3974
			return -- 3975
		end -- 3975
		if self.handArmed then -- 3975
			self.handTicks = self.handTicks + 1 -- 3978
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3978
				self.intentGateReunionHold = false -- 3980
				self.phase = "gate-hand" -- 3981
				self.phaseTick = 0 -- 3982
				self.handDone = true -- 3983
				self.tied = true -- 3984
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3985
				if not self.lineSaid then -- 3985
					self.lineSaid = true -- 3987
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3988
				end -- 3988
				self:flashSet("我们走吧。", 3) -- 3990
			end -- 3990
		end -- 3990
		return -- 3993
	end -- 3993
	if self.phase == "gate-hand" then -- 3993
		self.phaseTick = self.phaseTick + 1 -- 3997
		if self.phaseTick == 30 then -- 3997
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3999
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3999
			self:emit("storyExit", { -- 4001
				route = "soldier", -- 4001
				via = "hand", -- 4001
				handTicks = self.handTicks, -- 4001
				hp = self.hp, -- 4001
				maxHp = self.maxHp -- 4001
			}) -- 4001
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 4002
			self:requestRoom(nextMale, "牵手同行") -- 4003
		end -- 4003
		return -- 4005
	end -- 4005
	if self.phase == "gate-walk" then -- 4005
		if self.player.x >= g.exitX then -- 4005
			self:requestRoom("outside", "走出城门") -- 4010
			self:flashSet("出城门 · 城外", 1.4) -- 4011
		end -- 4011
	end -- 4011
end -- 3767
function Play.prototype.captureGateBlood(self) -- 4020
	self.hpAtGate = self.hp -- 4021
	self.maxHpAtGate = self.maxHp -- 4022
end -- 4020
function Play.prototype.commitRoute(self) -- 4029
	if self.storySettled then -- 4029
		return -- 4031
	end -- 4031
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 4033
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 4034
	self.hpAtGate = hp -- 4035
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 4036
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 4037
	self.storySettled = true -- 4038
	self.sessionDirty = true -- 4039
	self:emit("storyRouteLocked", { -- 4040
		route = self.storyRoute, -- 4041
		hp = self.hp, -- 4041
		maxHp = self.maxHp, -- 4041
		hpAtGate = self.hpAtGate, -- 4042
		maxHpAtGate = self.maxHpAtGate -- 4042
	}) -- 4042
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 4044
end -- 4029
function Play.prototype.syncStory(self) -- 4048
	local s = self.run.story -- 4049
	if s == nil then -- 4049
		return -- 4051
	end -- 4051
	s.hp = self.hp -- 4053
	s.maxHp = self.maxHp -- 4054
	s.route = self.storyRoute -- 4055
	s.settled = self.storySettled -- 4056
	s.hpAtGate = self.hpAtGate -- 4057
	s.maxHpAtGate = self.maxHpAtGate -- 4058
	s.handDone = self.handDone -- 4059
	s.lineSaid = self.lineSaid -- 4060
	s.tied = self.tied -- 4061
	s.carry = self.carryOn -- 4062
	s.museumReturn = self.museumReturn -- 4063
	s.escortDone = self.escortDone -- 4064
	s.craftedWeapon = self.run.story.craftedWeapon -- 4065
	s.equippedWeapon = self.equippedWeapon -- 4066
	s.ending = self.run.story.ending -- 4067
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 4067
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 4067
			s.phase = self.phase -- 4072
			s.phaseTick = self.phaseTick -- 4073
		end -- 4073
	end -- 4073
	if self:isGateLike() then -- 4073
		s.countTick = self.countTick -- 4077
		s.handTicks = self.handTicks -- 4078
	end -- 4078
	if self.room.key == "prologue" then -- 4078
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 4078
			s.phase = self.phase -- 4083
			s.phaseTick = self.phaseTick -- 4084
		end -- 4084
	end -- 4084
	if self.room.key == "tower" then -- 4084
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 4084
			s.phase = self.phase -- 4090
			s.phaseTick = self.phaseTick -- 4091
		end -- 4091
	end -- 4091
end -- 4048
function Play.prototype.stepGatePath(self) -- 4097
	local ____temp_131 -- 4098
	if self.room.story == nil then -- 4098
		____temp_131 = nil -- 4098
	else -- 4098
		____temp_131 = self.room.story.gatepath -- 4098
	end -- 4098
	local gp = ____temp_131 -- 4098
	if self.phase == "gatepath-start" then -- 4098
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 4098
			self.carryOn = true -- 4101
			self.phase = "gatepath-carry" -- 4102
			self.phaseTick = 0 -- 4103
			self.pathDone = true -- 4104
			self.escortDone = false -- 4105
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 4106
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4107
			self:flashSet("蹲下 · 背起小满", 2.6) -- 4108
		end -- 4108
		return -- 4110
	end -- 4110
	if self.phase == "gatepath-carry" then -- 4110
		self.phaseTick = self.phaseTick + 1 -- 4113
		if self.phaseTick == 20 then -- 4113
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 4115
		end -- 4115
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 4115
			self:requestRoom(gp.next, "背负进首战") -- 4118
			self:flashSet("背上她 · 巷口有脚步", 2) -- 4119
		end -- 4119
	end -- 4119
end -- 4097
function Play.prototype.carryPose(self) -- 4128
	local p = self.player -- 4129
	local a = self.partner -- 4130
	a.alive = true -- 4131
	a.x = p.x - p.facing * 12 -- 4132
	a.y = p.y + 26 -- 4133
	a.depth = p.depth -- 4134
	a.vx = p.vx -- 4135
	a.vy = 0 -- 4136
	a.onGround = true -- 4137
	a.crouch = false -- 4138
	a.h = CHILD_CROUCH_H -- 4139
	a.facing = p.facing -- 4140
end -- 4128
function Play.prototype.stepMuseum(self, dt, input) -- 4148
	self.partner.alive = false -- 4149
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4150
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 4153
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 4154
	local intentTarget = self.pendingMuseumIntentTarget -- 4155
	self.pendingMuseumIntentTarget = "" -- 4156
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4157
	if self.phase == "museum-cabinet" then -- 4157
		if atCase and interactHit or intentTarget == "cabinet" then -- 4157
			self.phase = "museum-hall" -- 4160
			self.phaseTick = 0 -- 4161
			if self:canPersistProgress() then -- 4161
				self.archive.museumPhase = "hall_walk" -- 4163
				self.archiveDirty = true -- 4164
			end -- 4164
			self:emit( -- 4166
				"museumStep", -- 4166
				{ -- 4166
					step = "cabinet", -- 4166
					x = self.ox + mu.cabinetX, -- 4166
					persisted = self:canPersistProgress() -- 4166
				} -- 4166
			) -- 4166
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4167
		end -- 4167
		return -- 4169
	end -- 4169
	if self.phase == "museum-hall" then -- 4169
		if intentTarget == "lamp_direct" and nearLamp then -- 4169
			self:emit( -- 4173
				"museumStep", -- 4173
				{ -- 4173
					step = "hall", -- 4173
					x = self.ox + mu.hallX, -- 4173
					persisted = self:canPersistProgress() -- 4173
				} -- 4173
			) -- 4173
			self.phase = "museum-return" -- 4174
			self.phaseTick = 0 -- 4175
			if self:canPersistProgress() then -- 4175
				self.archive.museumPhase = "return_cabinet" -- 4177
				self.archiveDirty = true -- 4178
			end -- 4178
			self:emit( -- 4180
				"museumStep", -- 4180
				{ -- 4180
					step = "lamp", -- 4180
					x = self.ox + mu.lampX, -- 4180
					persisted = self:canPersistProgress() -- 4180
				} -- 4180
			) -- 4180
			self:flashSet("灯 · 转向西窗", 1.8) -- 4181
			return -- 4182
		end -- 4182
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4182
			self.phase = "museum-lamp" -- 4185
			self.phaseTick = 0 -- 4186
			if self:canPersistProgress() then -- 4186
				self.archive.museumPhase = "lamp_turn" -- 4188
				self.archiveDirty = true -- 4189
			end -- 4189
			self:emit( -- 4191
				"museumStep", -- 4191
				{ -- 4191
					step = "hall", -- 4191
					x = self.ox + mu.hallX, -- 4191
					persisted = self:canPersistProgress() -- 4191
				} -- 4191
			) -- 4191
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4192
		end -- 4192
		return -- 4194
	end -- 4194
	if self.phase == "museum-lamp" then -- 4194
		if nearLamp and interactHit then -- 4194
			self.phase = "museum-return" -- 4198
			self.phaseTick = 0 -- 4199
			if self:canPersistProgress() then -- 4199
				self.archive.museumPhase = "return_cabinet" -- 4201
				self.archiveDirty = true -- 4202
			end -- 4202
			self:emit( -- 4204
				"museumStep", -- 4204
				{ -- 4204
					step = "lamp", -- 4204
					x = self.ox + mu.lampX, -- 4204
					persisted = self:canPersistProgress() -- 4204
				} -- 4204
			) -- 4204
			self:flashSet("灯 · 转向西窗", 1.8) -- 4205
		end -- 4205
		return -- 4207
	end -- 4207
	if self.phase == "museum-return" then -- 4207
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4207
			self.phase = "museum-knock" -- 4211
			self.phaseTick = 0 -- 4212
			self:emit( -- 4213
				"museumStep", -- 4213
				{ -- 4213
					step = "knock", -- 4213
					count = 1, -- 4213
					x = self.ox + mu.cabinetX, -- 4213
					persisted = self:canPersistProgress() -- 4213
				} -- 4213
			) -- 4213
			self:flashSet("回柜边 · 第一下", 0.8) -- 4214
		end -- 4214
		return -- 4216
	end -- 4216
	if self.phase == "museum-knock" then -- 4216
		self.phaseTick = self.phaseTick + 1 -- 4219
		if self.phaseTick == 8 then -- 4219
			self:emit( -- 4221
				"museumStep", -- 4221
				{ -- 4221
					step = "knock", -- 4221
					count = 2, -- 4221
					x = self.ox + mu.cabinetX, -- 4221
					persisted = self:canPersistProgress() -- 4221
				} -- 4221
			) -- 4221
			self:flashSet("回柜边 · 第二下", 0.8) -- 4222
		elseif self.phaseTick >= 36 then -- 4222
			self.phase = "museum-done" -- 4224
			self.phaseTick = 0 -- 4225
			if self:canPersistProgress() then -- 4225
				self.archive.museumSeen = true -- 4227
				self.archive.museumPhase = "done" -- 4228
				self.archiveDirty = true -- 4229
			end -- 4229
			self:emit( -- 4231
				"museumDone", -- 4231
				{ -- 4231
					steps = 4, -- 4231
					museumSeen = self.archive.museumSeen, -- 4231
					persisted = self:canPersistProgress() -- 4231
				} -- 4231
			) -- 4231
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4232
			self:log("博物馆 · 回柜边") -- 4233
		end -- 4233
		return -- 4235
	end -- 4235
	if interactHit then -- 4235
		self.museumReturn = true -- 4238
		self:requestRoom("prologue", "回柜边") -- 4239
	end -- 4239
end -- 4148
function Play.prototype.openTowerDoor(self) -- 4243
	self.towerDoorOpen = true -- 4244
	do -- 4244
		local i = 0 -- 4245
		while i < #self.boxes do -- 4245
			if self.boxes[i + 1].id == "tower_door" then -- 4245
				self.boxes[i + 1].hidden = true -- 4247
			end -- 4247
			i = i + 1 -- 4245
		end -- 4245
	end -- 4245
	self.run.story.segments.tower_door = true -- 4250
end -- 4243
function Play.prototype.writeTowerNames(self) -- 4253
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4254
end -- 4253
function Play.prototype.stepTower(self, dt, input) -- 4257
	local ____temp_132 -- 4258
	if self.room.story == nil then -- 4258
		____temp_132 = nil -- 4258
	else -- 4258
		____temp_132 = self.room.story.tower -- 4258
	end -- 4258
	local t = ____temp_132 -- 4258
	if t == nil then -- 4258
		return -- 4260
	end -- 4260
	if self.storyRoute == "soldier" and self.partner.alive then -- 4260
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4264
		local gap = targetX - self.partner.x -- 4265
		if math.abs(gap) > 2 then -- 4265
			local dir = gap > 0 and 1 or -1 -- 4267
			local stepDist = math.min( -- 4268
				math.abs(gap), -- 4268
				SOLDIER_SPEED * dt -- 4268
			) -- 4268
			self.partner.facing = dir -- 4269
			self.partner.vx = dir * SOLDIER_SPEED -- 4270
			local ____self_partner_133, ____x_134 = self.partner, "x" -- 4270
			____self_partner_133[____x_134] = ____self_partner_133[____x_134] + dir * stepDist -- 4271
		else -- 4271
			self.partner.vx = 0 -- 4273
			self.partner.facing = 1 -- 4274
		end -- 4274
		local depthGap = self.player.depth - self.partner.depth -- 4276
		if math.abs(depthGap) > 2 then -- 4276
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4278
			self:slideDepth( -- 4279
				self.partner, -- 4279
				math.max( -- 4279
					-maxD, -- 4279
					math.min(maxD, depthGap) -- 4279
				) -- 4279
			) -- 4279
		end -- 4279
	end -- 4279
	if self.phase == "tower-wait" then -- 4279
		if self:isNearTowerDoor() and input.interact.pressed then -- 4279
			self.phase = "tower-knock" -- 4284
			self.phaseTick = 0 -- 4285
			self.knocks = 1 -- 4286
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4287
			self:flashSet("叩两下 · 第一声", 0.6) -- 4288
		end -- 4288
		return -- 4290
	end -- 4290
	if self.phase == "tower-knock" then -- 4290
		self.phaseTick = self.phaseTick + 1 -- 4293
		local replyFlashTick = math.max( -- 4294
			TOWER_REPLY_TICK + 16, -- 4294
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4294
		) -- 4294
		if self.phaseTick == TOWER_REPLY_TICK then -- 4294
			self.knocks = 2 -- 4296
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4297
			self:flashSet("叩两下 · 第二声", 0.6) -- 4298
		elseif self.phaseTick == replyFlashTick then -- 4298
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4300
		elseif self.phaseTick >= t.knockTicks then -- 4300
			self:openTowerDoor() -- 4302
			self.phase = "tower-enter" -- 4303
			self.phaseTick = 0 -- 4304
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4305
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4306
		end -- 4306
		return -- 4308
	end -- 4308
	if self.phase == "tower-enter" then -- 4308
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 4308
			self.phase = "tower-desk" -- 4312
			self.phaseTick = 0 -- 4313
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4314
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4315
		end -- 4315
		return -- 4317
	end -- 4317
	if self.phase == "tower-desk" then -- 4317
		if not self:isNearTowerDesk() or not input.interact.held then -- 4317
			self.deskHold = 0 -- 4321
			return -- 4322
		end -- 4322
		self.deskHold = self.deskHold + 1 -- 4324
		if self.deskHold == 12 then -- 4324
			self:flashSet("红布袋 · 放在桌上", 1) -- 4326
		elseif self.deskHold == 24 then -- 4326
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4328
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4328
			self.towerHanded = true -- 4330
			self.deskHold = 0 -- 4331
			self.run.story.segments.tower_handover = true -- 4332
			self.phase = "tower-given" -- 4333
			self.phaseTick = 0 -- 4334
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4335
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4340
		end -- 4340
		return -- 4342
	end -- 4342
	if self.phase == "tower-given" then -- 4342
		local soldier = self.storyRoute == "soldier" -- 4347
		self.phaseTick = self.phaseTick + 1 -- 4348
		if self.phaseTick == TOWER_NAME_TICK then -- 4348
			self:writeTowerNames() -- 4350
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4351
		elseif self.phaseTick == 120 then -- 4351
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4353
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4353
			self.phase = "tower-end" -- 4355
			self.phaseTick = 0 -- 4356
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4357
			if not self.run.finished then -- 4357
				self.run.finished = true -- 4359
				local ending = soldier and "reunion" or "lamp" -- 4360
				self.run.story.ending = ending -- 4361
				local ____soldier_135 -- 4364
				if soldier then -- 4364
					____soldier_135 = self.run.story.segments.escort5 == true -- 4365
				else -- 4365
					____soldier_135 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4366
				end -- 4366
				local played = ____soldier_135 -- 4364
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4367
				if official then -- 4367
					if soldier then -- 4367
						self.run.archive.soldierCleared = true -- 4371
					else -- 4371
						self.run.archive.childCleared = true -- 4373
					end -- 4373
					self.archiveDirty = true -- 4375
				end -- 4375
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4377
				self:emit("endingReached", { -- 4378
					route = soldier and "soldier" or "child", -- 4379
					ending = ending, -- 4380
					official = official, -- 4381
					source = self.run.source, -- 4382
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4383
					childCleared = self.run.archive.childCleared, -- 4384
					soldierCleared = self.run.archive.soldierCleared, -- 4385
					artifactOwned = self.run.archive.artifactOwned, -- 4386
					equipped = self.equippedWeapon -- 4387
				}) -- 4387
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4389
			end -- 4389
		end -- 4389
		return -- 4392
	end -- 4392
	self.phaseTick = self.phaseTick + 1 -- 4394
	local held = input.interact.held or input.retry.held -- 4395
	if self.towerEndMustRelease then -- 4395
		if not held then -- 4395
			self.towerEndMustRelease = false -- 4398
		end -- 4398
		return -- 4400
	end -- 4400
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4402
	if self.phaseTick < waitTicks then -- 4402
		if input.interact.pressed or input.retry.pressed then -- 4402
			self.towerEndMustRelease = held -- 4405
		end -- 4405
		return -- 4407
	end -- 4407
	if input.interact.pressed or input.retry.pressed then -- 4407
		self.restartStory = true -- 4411
		self:requestRoom("prologue", "片尾再玩") -- 4412
		self:flashSet("回到序章", 1.4) -- 4413
	end -- 4413
end -- 4257
function Play.prototype.stepChase(self, dt, input) -- 4418
	if self.caughtT > 0 then -- 4418
		self.caughtT = self.caughtT - dt -- 4420
		if self.caughtT <= 0 then -- 4420
			self:recoverFromCaught() -- 4422
		end -- 4422
		return -- 4424
	end -- 4424
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4424
		self:stepScavChase(dt) -- 4427
	elseif self.room.key == "forest" then -- 4427
		self:stepForestRoute() -- 4429
		self:stepDog(dt) -- 4430
		if self.player.x >= self.ox + 1450 then -- 4430
			self:requestRoom("tower", "到林缘北塔") -- 4433
			self:flashSet("林缘 · 北塔", 1.4) -- 4434
		end -- 4434
	end -- 4434
end -- 4418
function Play.prototype.isUnderVillageTable(self, p) -- 4440
	if p == nil then -- 4440
		p = self.player -- 4440
	end -- 4440
	local arch = self.room.arch -- 4441
	if self.room.key ~= "village" or arch.h <= 0 then -- 4441
		return false -- 4443
	end -- 4443
	local archDepth = arch.depth or self.room.depth -- 4445
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4446
end -- 4440
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height, nav) -- 4452
	local world = self:npcNavWorld(false) -- 4464
	local res = stepNpcNav25D(world, { -- 4465
		x = x, -- 4466
		y = 0, -- 4467
		depth = depth, -- 4468
		w = halfW * 2, -- 4469
		h = height, -- 4470
		halfD = halfD, -- 4471
		targetX = targetX, -- 4472
		targetDepth = targetDepth, -- 4473
		moveSpeed = speed, -- 4474
		depthSpeed = speed, -- 4475
		dt = dt, -- 4476
		arriveX = 3.5, -- 4477
		arriveDepth = 3.5, -- 4478
		roadInset = halfD, -- 4479
		jumpableMaxH = 0, -- 4480
		probeDist = 24, -- 4481
		stuckThreshold = 24, -- 4482
		normalizeDiagonal = true -- 4483
	}, nav) -- 4483
	return { -- 4485
		x = res.x, -- 4486
		depth = res.depth, -- 4487
		vx = res.vx, -- 4488
		depthSpeed = res.depthSpeed, -- 4489
		movedDirX = res.movedDirX, -- 4490
		arrived = res.arrived, -- 4491
		blockedHold = res.blockedHold -- 4492
	} -- 4492
end -- 4452
function Play.prototype.stepScavChase(self, dt) -- 4497
	local s = self.room.scavenger -- 4498
	if s == nil then -- 4498
		return -- 4500
	end -- 4500
	local p = self.player -- 4502
	if self.passed and p.x > self.ox + 440 then -- 4502
		if self.scavChase then -- 4502
			self.scavChase = false -- 4506
			self.scavState = "back" -- 4507
			self.scavT = 0 -- 4508
		end -- 4508
		return -- 4510
	end -- 4510
	local dx = p.x - self.scavX -- 4512
	local dz = p.depth - self.scavDepth -- 4513
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4514
	local arch = self.room.arch -- 4515
	local archDepth = arch.depth or self.room.depth -- 4516
	local underTable = self:isUnderVillageTable(p) -- 4517
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4519
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4524
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4525
	local ____distracted_137 = distracted -- 4526
	if ____distracted_137 then -- 4526
		local ____temp_136 -- 4526
		if lookDir > 0 then -- 4526
			____temp_136 = p.x < self.scavX - 8 -- 4526
		else -- 4526
			____temp_136 = p.x > self.scavX + 8 -- 4526
		end -- 4526
		____distracted_137 = ____temp_136 -- 4526
	end -- 4526
	local behindBack = ____distracted_137 and dist2D > 28 -- 4526
	local hidden = underTable or behindTableOrShelf or behindBack -- 4527
	local sightRange = p.crouch and 175 or 260 -- 4528
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4529
	if not self.scavChase then -- 4529
		if visible then -- 4529
			self.scavSee = self.scavSee + 1 -- 4532
			if self.scavSee >= 24 then -- 4532
				self.scavChase = true -- 4534
				self.scavState = "chase" -- 4535
				self.scavTargetX = p.x -- 4536
				self.scavTargetDepth = p.depth -- 4537
				self:flashSet("他看见你了", 1.2) -- 4538
			end -- 4538
		else -- 4538
			self.scavSee = 0 -- 4541
		end -- 4541
		return -- 4543
	end -- 4543
	if underTable or behindTableOrShelf then -- 4543
		self.scavSee = 0 -- 4547
		self.scavVx = 0 -- 4548
		self.scavDepthSpeed = 0 -- 4549
		resetNavState(self.scavNav) -- 4550
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4551
		self.scavT = self.scavT - 1 -- 4552
		if self.scavT <= 0 then -- 4552
			self.scavChase = false -- 4554
			self.scavState = "back" -- 4555
			self:flashSet("他失去了目标", 1) -- 4556
		end -- 4556
		return -- 4558
	end -- 4558
	self.scavTargetX = p.x -- 4561
	self.scavTargetDepth = p.depth -- 4562
	local moved = self:moveNpcOnPlane( -- 4563
		self.scavX, -- 4563
		self.scavDepth, -- 4563
		p.x, -- 4563
		p.depth, -- 4563
		96, -- 4563
		dt, -- 4563
		14, -- 4563
		9, -- 4563
		s.h, -- 4563
		self.scavNav -- 4563
	) -- 4563
	self.scavX = moved.x -- 4564
	self.scavDepth = moved.depth -- 4565
	self.scavVx = moved.vx -- 4566
	self.scavDepthSpeed = moved.depthSpeed -- 4567
	if moved.movedDirX ~= 0 then -- 4567
		self.scavDir = moved.movedDirX -- 4569
	end -- 4569
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4569
		self.scavVx = 0 -- 4572
		self.scavDepthSpeed = 0 -- 4573
		resetNavState(self.scavNav) -- 4574
		self:caught() -- 4575
		return -- 4576
	end -- 4576
	if moved.blockedHold then -- 4576
		self.scavT = self.scavT > 0 and self.scavT or 45 -- 4579
		self.scavT = self.scavT - 1 -- 4580
		if self.scavT <= 0 then -- 4580
			self.scavChase = false -- 4582
			self.scavState = "back" -- 4583
			self.scavVx = 0 -- 4584
			self.scavDepthSpeed = 0 -- 4585
			resetNavState(self.scavNav) -- 4586
		end -- 4586
	else -- 4586
		self.scavT = 0 -- 4589
	end -- 4589
end -- 4497
function Play.prototype.insideBurrow(self) -- 4593
	local p = self.player -- 4594
	local roof = FOREST_BURROW -- 4595
	local x = p.x - self.ox -- 4596
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4597
end -- 4593
function Play.prototype.isInBrushCover(self) -- 4603
	if self.room.key ~= "forest" then -- 4603
		return false -- 4605
	end -- 4605
	local p = self.player -- 4607
	if not p.crouch or p.y > 12 then -- 4607
		return false -- 4609
	end -- 4609
	local lx = p.x - self.ox -- 4611
	local i = 0 -- 4612
	do -- 4612
		i = 0 -- 4613
		while i < #FOREST_BUSH_ZONES do -- 4613
			local z = FOREST_BUSH_ZONES[i + 1] -- 4614
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4614
				return true -- 4616
			end -- 4616
			i = i + 1 -- 4613
		end -- 4613
	end -- 4613
	return false -- 4619
end -- 4603
function Play.prototype.stepDog(self, dt) -- 4623
	local ____temp_138 -- 4624
	if self.room.story == nil then -- 4624
		____temp_138 = nil -- 4624
	else -- 4624
		____temp_138 = self.room.story.dog -- 4624
	end -- 4624
	local dog = ____temp_138 -- 4624
	if dog == nil then -- 4624
		self.inBrushCover = false -- 4626
		return -- 4627
	end -- 4627
	local p = self.player -- 4629
	local ox = self.ox -- 4630
	local ddx = p.x - self.dogX -- 4631
	local ddz = p.depth - self.dogDepth -- 4632
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4633
	local inBurrowCover = self:insideBurrow() -- 4634
	local inBrushCover = self:isInBrushCover() -- 4635
	self.inBrushCover = inBrushCover -- 4636
	local sheltered = inBurrowCover or inBrushCover -- 4637
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4638
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4639
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4640
	if self.dogState == "patrol" then -- 4640
		local world = self:npcNavWorld(false) -- 4642
		local prevX = self.dogX -- 4643
		local prevD = self.dogDepth -- 4644
		local stepX = self.dogDir * dog.speed * dt -- 4645
		local resX = moveNpcX( -- 4646
			world, -- 4646
			self.dogX, -- 4646
			0, -- 4646
			self.dogDepth, -- 4646
			32, -- 4646
			38, -- 4646
			9, -- 4646
			stepX -- 4646
		) -- 4646
		self.dogX = resX.x -- 4647
		if resX.blocked or self.dogX <= dog.x0 then -- 4647
			if self.dogX < dog.x0 then -- 4647
				self.dogX = dog.x0 -- 4649
			end -- 4649
			self.dogDir = 1 -- 4650
		elseif self.dogX >= dog.x1 then -- 4650
			self.dogX = dog.x1 -- 4652
			self.dogDir = -1 -- 4653
		end -- 4653
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4655
		if math.abs(depthReturn) > 0.5 then -- 4655
			local maxD = dog.speed * 0.6 * dt -- 4657
			local resD = moveNpcDepth( -- 4658
				world, -- 4658
				self.dogX, -- 4658
				0, -- 4658
				self.dogDepth, -- 4658
				32, -- 4658
				38, -- 4658
				9, -- 4658
				math.max( -- 4658
					-maxD, -- 4658
					math.min(maxD, depthReturn) -- 4658
				), -- 4658
				9 -- 4658
			) -- 4658
			self.dogDepth = resD.depth -- 4659
		end -- 4659
		self.dogVx = dt > 0 and (self.dogX - prevX) / dt or 0 -- 4661
		self.dogDepthSpeed = dt > 0 and (self.dogDepth - prevD) / dt or 0 -- 4662
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4663
		local twigOffsets = {235, 455, 865, 1115} -- 4664
		local nearTwig = false -- 4665
		local ti = 0 -- 4666
		do -- 4666
			ti = 0 -- 4667
			while ti < #twigOffsets do -- 4667
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4667
					nearTwig = true -- 4669
					break -- 4670
				end -- 4670
				ti = ti + 1 -- 4667
			end -- 4667
		end -- 4667
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4673
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4673
			self.dogState = "ear" -- 4675
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4676
			self.dogTargetX = p.x -- 4677
			self.dogTargetDepth = p.depth -- 4678
			self.dogVx = 0 -- 4679
			self.dogDepthSpeed = 0 -- 4680
			resetNavState(self.dogNav) -- 4681
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4682
		end -- 4682
		return -- 4684
	end -- 4684
	if self.dogState == "ear" then -- 4684
		self.dogVx = 0 -- 4687
		self.dogDepthSpeed = 0 -- 4688
		if sheltered then -- 4688
			self.dogState = "sniff" -- 4690
			self.dogT = 45 -- 4691
			self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4692
			return -- 4693
		end -- 4693
		self.dogT = self.dogT - 1 -- 4695
		if self.dogT <= 0 then -- 4695
			self.dogState = "chase" -- 4697
			self.dogTargetX = p.x -- 4698
			self.dogTargetDepth = p.depth -- 4699
			resetNavState(self.dogNav) -- 4700
			self:flashSet("狗追来了", 1.4) -- 4701
		end -- 4701
		return -- 4703
	end -- 4703
	if self.dogState == "chase" then -- 4703
		self.dogTargetX = p.x -- 4706
		self.dogTargetDepth = p.depth -- 4707
		local moved = self:moveNpcOnPlane( -- 4708
			self.dogX, -- 4708
			self.dogDepth, -- 4708
			p.x, -- 4708
			p.depth, -- 4708
			dog.speed * 1.4, -- 4708
			dt, -- 4708
			16, -- 4708
			9, -- 4708
			38, -- 4708
			self.dogNav -- 4708
		) -- 4708
		self.dogX = moved.x -- 4709
		self.dogDepth = moved.depth -- 4710
		self.dogVx = moved.vx -- 4711
		self.dogDepthSpeed = moved.depthSpeed -- 4712
		if moved.movedDirX ~= 0 then -- 4712
			self.dogDir = moved.movedDirX -- 4714
		end -- 4714
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4714
			self:caught() -- 4717
			self.dogState = "sniff" -- 4718
			self.dogT = 60 -- 4719
			self.dogVx = 0 -- 4720
			self.dogDepthSpeed = 0 -- 4721
			resetNavState(self.dogNav) -- 4722
		elseif dist > effectiveRange * 1.5 or sheltered or moved.blockedHold and self.dogNav.stuckTicks >= 45 then -- 4722
			self.dogState = "sniff" -- 4724
			self.dogT = 60 -- 4725
			self.dogVx = 0 -- 4726
			self.dogDepthSpeed = 0 -- 4727
			resetNavState(self.dogNav) -- 4728
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了"), 0.9) -- 4729
		end -- 4729
		return -- 4731
	end -- 4731
	if self.dogState == "sniff" then -- 4731
		self.dogVx = 0 -- 4734
		self.dogDepthSpeed = 0 -- 4735
		self.dogT = self.dogT - 1 -- 4736
		if self.dogT <= 0 then -- 4736
			self.dogState = "back" -- 4738
			resetNavState(self.dogNav) -- 4739
		end -- 4739
		return -- 4741
	end -- 4741
	local moved = self:moveNpcOnPlane( -- 4744
		self.dogX, -- 4744
		self.dogDepth, -- 4744
		dog.x0, -- 4744
		DOG_DEPTH, -- 4744
		dog.speed, -- 4744
		dt, -- 4744
		16, -- 4744
		9, -- 4744
		38, -- 4744
		self.dogNav -- 4744
	) -- 4744
	self.dogX = moved.x -- 4745
	self.dogDepth = moved.depth -- 4746
	self.dogVx = moved.vx -- 4747
	self.dogDepthSpeed = moved.depthSpeed -- 4748
	if moved.movedDirX ~= 0 then -- 4748
		self.dogDir = moved.movedDirX -- 4750
	end -- 4750
	if moved.arrived or moved.blockedHold then -- 4750
		if moved.arrived then -- 4750
			self.dogX = dog.x0 -- 4754
			self.dogDepth = DOG_DEPTH -- 4755
		end -- 4755
		self.dogState = "patrol" -- 4757
		resetNavState(self.dogNav) -- 4758
	end -- 4758
end -- 4623
function Play.prototype.stepForestRoute(self) -- 4763
	local p = self.player -- 4764
	local ox = self.ox -- 4765
	if self.forestPath == "" then -- 4765
		if self:insideBurrow() then -- 4765
			self.forestPath = "burrow" -- 4768
			self.run.story.segments.forest_burrow = true -- 4769
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4770
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4771
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4771
			self.forestPath = "ditch" -- 4773
			self.run.story.segments.forest_ditch = true -- 4774
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4775
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4776
		end -- 4776
	end -- 4776
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4776
		self.waterSeen = true -- 4780
		self.run.story.segments.water_lantern = true -- 4781
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4782
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4783
	end -- 4783
end -- 4763
function Play.prototype.caught(self) -- 4787
	self.caughtT = 1 -- 4788
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4789
end -- 4787
function Play.prototype.recoverFromCaught(self) -- 4793
	local p = self.player -- 4794
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4796
	p.y = 0 -- 4797
	p.depth = 0 -- 4798
	p.depthSpeed = 0 -- 4799
	p.vy = 0 -- 4800
	p.vx = 0 -- 4801
	p.onGround = true -- 4802
	self.bottleFly = nil -- 4803
	self.bottleLandT = 0 -- 4804
	self.bottleTargetX = -1 -- 4805
	self.bottleTargetY = 0 -- 4806
	self.bottleSurfaceY = -1 -- 4807
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4807
		self.scavX = self.room.scavenger.x0 -- 4809
		self.scavDepth = SCAVENGER_DEPTH -- 4810
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4811
		self.scavVx = 0 -- 4812
		self.scavDepthSpeed = 0 -- 4813
		self.scavState = "patrol" -- 4814
		self.scavSee = 0 -- 4815
		self.scavChase = false -- 4816
		self.scavT = 0 -- 4817
		resetNavState(self.scavNav) -- 4818
	end -- 4818
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4818
		self.dogX = self.room.story.dog.x0 -- 4821
		self.dogDepth = DOG_DEPTH -- 4822
		self.dogTargetDepth = DOG_DEPTH -- 4823
		self.dogVx = 0 -- 4824
		self.dogDepthSpeed = 0 -- 4825
		self.dogState = "patrol" -- 4826
		self.dogT = 0 -- 4827
		self.inBrushCover = false -- 4828
		resetNavState(self.dogNav) -- 4829
	end -- 4829
	self.cam.x = p.x -- 4831
	self.cam.y = p.y + CAM_LOOK_UP -- 4832
	self:flashSet("回到安全点", 1.2) -- 4833
end -- 4793
function Play.prototype.updateGate(self) -- 4837
	if self.room.key ~= "checkpoint" then -- 4837
		self.gateOpen = false -- 4839
		return -- 4840
	end -- 4840
	local function inZone(x) -- 4842
		return x >= self.ox + 792 -- 4842
	end -- 4842
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4843
end -- 4837
function Play.prototype.addItem(self, kind) -- 4849
	local inv = self.run.inventory -- 4850
	if kind == "shield" then -- 4850
		if inv.shield >= TOOL_CAP then -- 4850
			return false -- 4853
		end -- 4853
		inv.shield = inv.shield + 1 -- 4855
		return true -- 4856
	end -- 4856
	if kind == "wedge" then -- 4856
		if inv.wedge >= CONSUMABLE_CAP then -- 4856
			return false -- 4860
		end -- 4860
		inv.wedge = inv.wedge + 1 -- 4862
		return true -- 4863
	end -- 4863
	if kind == "ammo" then -- 4863
		if inv.ammo >= CONSUMABLE_CAP then -- 4863
			return false -- 4867
		end -- 4867
		inv.ammo = inv.ammo + 1 -- 4869
		return true -- 4870
	end -- 4870
	if kind == "scrap" then -- 4870
		inv.scrap = inv.scrap + 1 -- 4874
		return true -- 4875
	end -- 4875
	if kind == "wood" then -- 4875
		inv.wood = inv.wood + 1 -- 4878
		return true -- 4879
	end -- 4879
	if kind == "bell" then -- 4879
		inv.bell = inv.bell + 1 -- 4882
		return true -- 4883
	end -- 4883
	if kind == "pass" then -- 4883
		inv.pass = inv.pass + 1 -- 4886
		return true -- 4887
	end -- 4887
	if kind == "quickbelt" then -- 4887
		inv.quickbelt = inv.quickbelt + 1 -- 4890
		return true -- 4891
	end -- 4891
	return false -- 4893
end -- 4849
function Play.prototype.findBox(self, id) -- 4896
	local i = 0 -- 4897
	do -- 4897
		i = 0 -- 4898
		while i < #self.boxes do -- 4898
			if self.boxes[i + 1].id == id then -- 4898
				return self.boxes[i + 1] -- 4900
			end -- 4900
			i = i + 1 -- 4898
		end -- 4898
	end -- 4898
	return nil -- 4903
end -- 4896
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4907
	return math.max( -- 4908
		6, -- 4908
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4908
	) -- 4908
end -- 4907
function Play.prototype.canCraftWedgeFromScrap(self) -- 4912
	local inv = self.run.inventory -- 4913
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4914
end -- 4912
function Play.prototype.getTacticalItemAction(self) -- 4920
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4920
		return nil -- 4926
	end -- 4926
	local inv = self.run.inventory -- 4928
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4928
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4930
	end -- 4930
	if self.reloadOpen then -- 4930
		return nil -- 4933
	end -- 4933
	if inv.wedge > 0 then -- 4933
		if self:findWedgeTarget() ~= nil then -- 4933
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4937
		end -- 4937
		if self:isEscortRoom() then -- 4937
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4940
		end -- 4940
	end -- 4940
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 4943
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4943
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4948
	end -- 4948
	if inv.pass > 0 and self.run.joined == false then -- 4948
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4951
	end -- 4951
	return nil -- 4953
end -- 4920
function Play.prototype.useTacticalItem(self) -- 4957
	local action = self:getTacticalItemAction() -- 4958
	if action == nil then -- 4958
		return false -- 4960
	end -- 4960
	local inv = self.run.inventory -- 4962
	if action.kind == "ammo" then -- 4962
		return self:useAmmoPack() -- 4964
	end -- 4964
	if action.kind == "wedge_reinforce" then -- 4964
		local w = self:findWedgeTarget() -- 4967
		if w == nil then -- 4967
			return false -- 4968
		end -- 4968
		local ____opt_139 = w.breakable -- 4968
		local extraHp = (____opt_139 and ____opt_139.wedgeHp or 1) + self:talentRank("salvage") -- 4969
		if w.breakable ~= nil then -- 4969
			local ____w_breakable_141, ____hp_142 = w.breakable, "hp" -- 4969
			____w_breakable_141[____hp_142] = ____w_breakable_141[____hp_142] + extraHp -- 4971
		end -- 4971
		inv.wedge = inv.wedge - 1 -- 4973
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4974
		self:flashSet( -- 4976
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4976
			1.2 -- 4976
		) -- 4976
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4977
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4978
		return true -- 4979
	end -- 4979
	if action.kind == "wedge_place" then -- 4979
		local p = self.player -- 4982
		local wx = math.max( -- 4983
			self.room.minX + 64, -- 4983
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4983
		) -- 4983
		local hp = 1 + self:talentRank("salvage") -- 4984
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4985
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4986
		local ____self_boxes_143 = self.boxes -- 4986
		____self_boxes_143[#____self_boxes_143 + 1] = { -- 4987
			x0 = wx - 12, -- 4988
			x1 = wx + 12, -- 4989
			y0 = p.y, -- 4990
			y1 = p.y + 48, -- 4991
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4992
			label = "立起的木楔掩体", -- 4993
			id = wid, -- 4994
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4995
		} -- 4995
		inv.wedge = inv.wedge - 1 -- 4997
		self:flashSet( -- 4998
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4998
			1.2 -- 4998
		) -- 4998
		self:log("立木楔掩体") -- 4999
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 5000
		return true -- 5001
	end -- 5001
	if action.kind == "shield" then -- 5001
		local p = self.player -- 5004
		local shHp = 1 + self:talentRank("salvage") -- 5005
		self.bracedShield = { -- 5006
			x = p.x + p.facing * 26, -- 5006
			y = p.y, -- 5006
			w = 30, -- 5006
			h = 64, -- 5006
			hp = shHp -- 5006
		} -- 5006
		local ____self_boxes_144 = self.boxes -- 5006
		____self_boxes_144[#____self_boxes_144 + 1] = { -- 5007
			x0 = self.bracedShield.x - 15, -- 5008
			x1 = self.bracedShield.x + 15, -- 5008
			y0 = p.y, -- 5009
			y1 = p.y + 64, -- 5009
			depth = {min = -46, max = 46}, -- 5009
			label = "架起的残盾", -- 5009
			id = "braced_shield", -- 5009
			soft = true -- 5010
		} -- 5010
		inv.shield = inv.shield - 1 -- 5012
		self:flashSet( -- 5013
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 5013
			1.2 -- 5013
		) -- 5013
		self:log("架残盾") -- 5014
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 5015
		return true -- 5016
	end -- 5016
	if action.kind == "pass" then -- 5016
		inv.pass = inv.pass - 1 -- 5019
		self.run.joined = true -- 5020
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 5021
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 5022
		return true -- 5023
	end -- 5023
	return false -- 5025
end -- 4957
function Play.prototype.findWedgeTarget(self) -- 5029
	local best = nil -- 5030
	local bestD = 0 -- 5031
	local i = 0 -- 5032
	do -- 5032
		i = 0 -- 5033
		while i < #self.boxes do -- 5033
			do -- 5033
				local b = self.boxes[i + 1] -- 5034
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 5034
					goto __continue799 -- 5036
				end -- 5036
				local ____temp_147 = b.id ~= nil -- 5038
				if ____temp_147 then -- 5038
					local ____opt_145 = self.run.props[b.id] -- 5038
					____temp_147 = (____opt_145 and ____opt_145.wedge) == true -- 5038
				end -- 5038
				if ____temp_147 then -- 5038
					goto __continue799 -- 5039
				end -- 5039
				if not self:nearBox(b, 26) then -- 5039
					goto __continue799 -- 5042
				end -- 5042
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 5044
				if best == nil or d < bestD then -- 5044
					best = b -- 5046
					bestD = d -- 5047
				end -- 5047
			end -- 5047
			::__continue799:: -- 5047
			i = i + 1 -- 5033
		end -- 5033
	end -- 5033
	return best -- 5050
end -- 5029
function Play.prototype.stepCraft(self, input) -- 5058
	local inv = self.run.inventory -- 5059
	local required = math.max( -- 5060
		6, -- 5060
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5060
	) -- 5060
	if self.craftT > 0 then -- 5060
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 5060
			self.craftT = 0 -- 5064
			self:flashSet("制作中断", 0.8) -- 5065
			return true -- 5066
		end -- 5066
		self.craftT = self.craftT + 1 -- 5068
		if self.craftT >= required then -- 5068
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 5068
				inv.scrap = inv.scrap - 1 -- 5071
				inv.wedge = inv.wedge + 1 -- 5072
				self:flashSet("制得木楔", 1.2) -- 5073
				self:log("制木楔") -- 5074
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 5075
			end -- 5075
			self.craftT = 0 -- 5077
		end -- 5077
		return true -- 5079
	end -- 5079
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 5079
		self.craftT = 1 -- 5082
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 5083
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 5084
		return true -- 5085
	end -- 5085
	return false -- 5087
end -- 5058
function Play.prototype.nearBox(self, b, reach) -- 5090
	local p = self.player -- 5091
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 5092
end -- 5090
function Play.prototype.nearbyCampaignMechanism(self) -- 5098
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 5098
		return nil -- 5099
	end -- 5099
	local p = self.player -- 5100
	local best = nil -- 5101
	local bestD = 1000000000 -- 5102
	local i = 0 -- 5103
	do -- 5103
		i = 0 -- 5104
		while i < #self.boxes do -- 5104
			do -- 5104
				local b = self.boxes[i + 1] -- 5105
				if b.interact == nil or b.broken == true or b.hidden == true then -- 5105
					goto __continue814 -- 5107
				end -- 5107
				if not self:nearBox(b, b.interact.reach or 27) then -- 5107
					goto __continue814 -- 5110
				end -- 5110
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 5112
				if d < bestD then -- 5112
					bestD = d -- 5114
					best = b -- 5115
				end -- 5115
			end -- 5115
			::__continue814:: -- 5115
			i = i + 1 -- 5104
		end -- 5104
	end -- 5104
	return best -- 5118
end -- 5098
function Play.prototype.stepCampaign(self, dt, input) -- 5122
	local wr = self.room -- 5123
	local p = self.player -- 5124
	if self.reloadT > 0 then -- 5124
		self.reloadT = self.reloadT - 1 -- 5126
	end -- 5126
	if self.bracedShield ~= nil then -- 5126
		self.bracedShield.x = p.x + p.facing * 26 -- 5130
		self.bracedShield.y = p.y -- 5131
		local shBox = __TS__ArrayFind( -- 5132
			self.boxes, -- 5132
			function(____, b) return b.id == "braced_shield" end -- 5132
		) -- 5132
		if shBox ~= nil then -- 5132
			shBox.x0 = self.bracedShield.x - 15 -- 5134
			shBox.x1 = self.bracedShield.x + 15 -- 5135
			shBox.y0 = self.bracedShield.y -- 5136
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 5137
		end -- 5137
	end -- 5137
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5137
		self.run.route = "drygoods" -- 5143
		local ____self_run_150 = self.run -- 5144
		local ____opt_148 = self.run.props.s2_board -- 5144
		____self_run_150.joined = (____opt_148 and ____opt_148.broken) == true -- 5144
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5145
		self:log("转布行线") -- 5146
	end -- 5146
	if wr.key == "north_road" then -- 5146
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5146
			self.northCarryDone = true -- 5151
			self.carryOn = true -- 5152
			self.run.story.carry = true -- 5153
			self:carryPose() -- 5154
			self.checkpoint = 760 -- 5155
			self:captureCheckpoint(760) -- 5156
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5157
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5158
		end -- 5158
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5158
			self.northBenchRestDone = true -- 5161
			self.carryOn = false -- 5162
			self.run.story.carry = false -- 5163
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5164
			self.checkpoint = 2480 -- 5165
			self:captureCheckpoint(2480) -- 5166
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5167
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5168
		end -- 5168
		if input.interact.pressed and self:inCraftBenchReach() then -- 5168
			self:openCraftBench() -- 5171
			return -- 5172
		end -- 5172
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5172
			self.carryOn = true -- 5175
			self.run.story.carry = true -- 5176
			self:carryPose() -- 5177
			self.checkpoint = 3140 -- 5178
			self:captureCheckpoint(3140) -- 5179
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5180
			local ____temp_153 = self.storyRoute == "soldier" -- 5181
			if ____temp_153 then -- 5181
				local ____opt_151 = self.run.story.talents -- 5181
				____temp_153 = (____opt_151 and ____opt_151.deferred) == true -- 5181
			end -- 5181
			if ____temp_153 then -- 5181
				self:triggerDeferredEscort3Draft() -- 5182
			end -- 5182
		end -- 5182
	end -- 5182
	if wr.key == "escort3" then -- 5182
		if input.interact.pressed and self:inCraftBenchReach() then -- 5182
			self:openCraftBench() -- 5188
			return -- 5189
		end -- 5189
		local ____temp_156 = self.storyRoute == "soldier" -- 5191
		if ____temp_156 then -- 5191
			local ____opt_154 = self.run.story.talents -- 5191
			____temp_156 = (____opt_154 and ____opt_154.deferred) == true -- 5191
		end -- 5191
		if ____temp_156 and p.x >= wr.minX + 940 then -- 5191
			self:triggerDeferredEscort3Draft() -- 5192
		end -- 5192
	end -- 5192
	local i = 0 -- 5196
	do -- 5196
		i = 0 -- 5197
		while i < #self.pickups do -- 5197
			do -- 5197
				local pk = self.pickups[i + 1] -- 5198
				if self.run.taken[pk.id] == true then -- 5198
					goto __continue834 -- 5200
				end -- 5200
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5202
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5203
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5203
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5205
					goto __continue834 -- 5206
				end -- 5206
				if not self:addItem(pk.kind) then -- 5206
					if not self.rejectedPickupsInReach[pk.id] then -- 5206
						self.rejectedPickupsInReach[pk.id] = true -- 5211
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5212
						self:log("满包拒绝 " .. pk.kind) -- 5213
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5214
					end -- 5214
					goto __continue834 -- 5216
				end -- 5216
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5218
				self.run.taken[pk.id] = true -- 5219
				self:flashSet("拾取 " .. pk.label, 1) -- 5220
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5221
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5222
			end -- 5222
			::__continue834:: -- 5222
			i = i + 1 -- 5197
		end -- 5197
	end -- 5197
	self.calmConsumed = false -- 5225
	local ____temp_162 = self.partner.alive and self.run.joined -- 5226
	if ____temp_162 then -- 5226
		local ____opt_157 = self.room.campaign -- 5226
		local ____temp_161 = (____opt_157 and ____opt_157.chapter) == "S" -- 5227
		if not ____temp_161 then -- 5227
			local ____opt_159 = self.room.campaign -- 5227
			____temp_161 = (____opt_159 and ____opt_159.chapter) == "C" -- 5227
		end -- 5227
		____temp_162 = ____temp_161 -- 5226
	end -- 5226
	if ____temp_162 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5226
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5229
		local hadK1 = self.escort.knock1 -- 5230
		local hadK2 = self.escort.knock2 -- 5231
		self.calmConsumed = self.escort:update( -- 5232
			input, -- 5232
			p.x, -- 5232
			p.facing, -- 5232
			self.partner.x, -- 5232
			dist -- 5232
		) -- 5232
		if not hadK1 and self.escort.knock1 then -- 5232
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5234
		end -- 5234
		if not hadK2 and self.escort.knock2 then -- 5234
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5237
		end -- 5237
		self.partner.crouch = self.escort.crouchPose -- 5239
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5240
	end -- 5240
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5242
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5242
		self:campaignInteract() -- 5244
	end -- 5244
	self:stepCampaignCart(dt, input) -- 5246
	self:stepCampaignGoal() -- 5247
	self:campaignCheckpoint() -- 5248
end -- 5122
function Play.prototype.campaignCheckpoint(self) -- 5252
	local i = 0 -- 5253
	do -- 5253
		i = 0 -- 5254
		while i < #self.room.marks do -- 5254
			do -- 5254
				local m = self.room.marks[i + 1] -- 5255
				if m.kind ~= 0 then -- 5255
					goto __continue845 -- 5257
				end -- 5257
				local dx = self.player.x - m.x -- 5259
				local dy = self.player.y - m.y -- 5260
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5260
					self.checkpoint = m.x -- 5262
					self:captureCheckpoint(m.x) -- 5263
					self:flashSet("检查点", 1) -- 5264
				end -- 5264
			end -- 5264
			::__continue845:: -- 5264
			i = i + 1 -- 5254
		end -- 5254
	end -- 5254
end -- 5252
function Play.prototype.campaignInteract(self) -- 5270
	local b = self:nearbyCampaignMechanism() -- 5271
	if b ~= nil then -- 5271
		self:useInteract(b) -- 5273
		return -- 5274
	end -- 5274
	if self:useTacticalItem() then -- 5274
		return -- 5277
	end -- 5277
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5279
end -- 5270
function Play.prototype.useInteract(self, b) -- 5282
	local kind = b.interact == nil and "" or b.interact.kind -- 5283
	local wr = self.room -- 5284
	if kind == "open_board" then -- 5284
		b.broken = true -- 5286
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5287
		for ____, cover in ipairs(self.boxes) do -- 5288
			if cover.id == "s2_board_cover" then -- 5288
				cover.broken = false -- 5290
				cover.hidden = false -- 5291
			end -- 5291
		end -- 5291
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5294
		self.run.joined = true -- 5295
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5296
		self:log("放下窗板") -- 5297
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5298
		return -- 5299
	end -- 5299
	if kind == "lower_curtain" then -- 5299
		for ____, curtain in ipairs(self.boxes) do -- 5302
			if curtain.id == "c2_curtain" then -- 5302
				curtain.broken = false -- 5304
				curtain.hidden = false -- 5305
			end -- 5305
		end -- 5305
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5308
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5309
		self:log("放下木帘") -- 5310
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5311
		return -- 5312
	end -- 5312
	if kind == "raise_latch" then -- 5312
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5315
		if isGranaryLatch and not self.cartDocked then -- 5315
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5317
			return -- 5318
		end -- 5318
		b.broken = true -- 5320
		self.objectiveDone = true -- 5321
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5321
			self.run.c1Latch = true -- 5324
			self.run.joined = true -- 5325
			for ____, door in ipairs(self.boxes) do -- 5326
				if door.id == "c1_door" then -- 5326
					door.broken = true -- 5328
				end -- 5328
			end -- 5328
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5331
		else -- 5331
			self.run.c2Latch = true -- 5333
			self.run.joined = true -- 5334
			for ____, door in ipairs(self.boxes) do -- 5335
				if door.id == "c2_gate_door" then -- 5335
					door.broken = true -- 5337
				end -- 5337
			end -- 5337
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5340
		end -- 5340
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5342
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5343
		self:log("抬闩") -- 5344
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5345
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5346
	end -- 5346
end -- 5282
function Play.prototype.stepCampaignCart(self, dt, input) -- 5351
	local wr = self.room -- 5352
	local c = wr.cart -- 5353
	if c.bodyW <= 0 then -- 5353
		return -- 5355
	end -- 5355
	local p = self.player -- 5357
	local handleX = self.cartAxle + c.handleOffset -- 5358
	if not self.gripping then -- 5358
		local ____temp_163 -- 5360
		if wr.key == "city_night" then -- 5360
			____temp_163 = self.run.c2Latch == true -- 5360
		else -- 5360
			____temp_163 = self.objectiveDone -- 5360
		end -- 5360
		local cartBlocked = ____temp_163 -- 5360
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5360
			self.gripping = true -- 5363
			self:flashSet("握住车柄 · 往右推车", 1) -- 5364
		end -- 5364
		return -- 5366
	end -- 5366
	if input.interact.pressed then -- 5366
		self.gripping = false -- 5369
		self:flashSet("松手", 0.5) -- 5370
		return -- 5371
	end -- 5371
	if not self.cartDocked then -- 5371
		if input.moveX ~= 0 and not self:stuckCart() then -- 5371
			self.cartAxle = math.max( -- 5375
				c.startX, -- 5375
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5375
			) -- 5375
		end -- 5375
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5375
			self.cartExposed = true -- 5380
			local gun = nil -- 5381
			local gi = 0 -- 5382
			do -- 5382
				gi = 0 -- 5383
				while gi < #self.enemies do -- 5383
					local e = self.enemies[gi + 1] -- 5384
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5384
						gun = e -- 5386
						break -- 5387
					end -- 5387
					gi = gi + 1 -- 5383
				end -- 5383
			end -- 5383
			if gun ~= nil then -- 5383
				self:campaignEnemyFire(gun) -- 5391
			end -- 5391
		end -- 5391
		p.x = self.cartAxle + c.handleOffset -- 5394
		p.y = c.baseY -- 5395
		p.depth = c.depth or 0 -- 5396
		p.vx = 0 -- 5397
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5397
			self.cartAxle = c.endX -- 5399
			self.cartDocked = true -- 5400
			self.gripping = false -- 5401
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5402
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5403
			self:flashSet("车轮入窝", 1.2) -- 5404
			self:log("车轮入窝") -- 5405
		end -- 5405
	end -- 5405
end -- 5351
function Play.prototype.stuckCart(self) -- 5411
	local i = 0 -- 5412
	do -- 5412
		i = 0 -- 5413
		while i < #self.boxes do -- 5413
			do -- 5413
				local b = self.boxes[i + 1] -- 5414
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5414
					goto __continue885 -- 5416
				end -- 5416
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5418
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5418
					return true -- 5420
				end -- 5420
			end -- 5420
			::__continue885:: -- 5420
			i = i + 1 -- 5413
		end -- 5413
	end -- 5413
	return false -- 5423
end -- 5411
function Play.prototype.stepCampaignGoal(self) -- 5427
	local wr = self.room -- 5428
	local c = wr.campaign -- 5429
	if c == nil then -- 5429
		return -- 5431
	end -- 5431
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5431
		self.objectiveDone = true -- 5434
	end -- 5434
	if c.goal == "reach_exit" then -- 5434
		self.objectiveDone = true -- 5437
	end -- 5437
	if not self.objectiveDone then -- 5437
		return -- 5440
	end -- 5440
	local p = self.player -- 5442
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5443
	if p.x < c.exitX then -- 5443
		return -- 5445
	end -- 5445
	if not partnerOk then -- 5445
		if self.flash == "" then -- 5445
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5449
		end -- 5449
		return -- 5451
	end -- 5451
	if self.run.story.segments[wr.key] ~= true then -- 5451
		self.run.story.segments[wr.key] = true -- 5455
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5456
	end -- 5456
	if wr.key == "escort5" or wr.key == "north_road" then -- 5456
		self.run.story.segments.escort5 = true -- 5460
		self.escortDone = true -- 5461
		self.run.story.escortDone = true -- 5462
	end -- 5462
	if c.next ~= nil and c.next ~= "" then -- 5462
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5465
		self:flashSet("过关 · " .. c.next, 1.2) -- 5466
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5466
		self:requestRoom("gate", "军粮棚出口") -- 5469
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5470
	elseif not self.run.finished then -- 5470
		self.run.finished = true -- 5472
		self:flashSet( -- 5473
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5473
			2 -- 5473
		) -- 5473
		self:log("军粮棚清完 · 回城门") -- 5474
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5475
	end -- 5475
end -- 5427
function Play.prototype.stepCampaignPartner(self, dt) -- 5480
	local a = self.partner -- 5481
	local wr = self.room -- 5482
	local cp = wr.companion -- 5483
	if not a.alive then -- 5483
		return -- 5485
	end -- 5485
	local p = self.player -- 5487
	if self.craftBench.active then -- 5487
		a.vx = 0 -- 5490
		a.depthSpeed = 0 -- 5491
		return -- 5492
	end -- 5492
	if self.escort.stopped then -- 5492
		a.vx = 0 -- 5496
		a.depthSpeed = 0 -- 5497
		a.crouch = true -- 5498
		a.h = CHILD_CROUCH_H -- 5499
		resetNavState(self.partnerNav) -- 5500
		self:fallY(a, dt) -- 5501
		return -- 5502
	end -- 5502
	local wait = false -- 5504
	local followFace = self:updatePartnerFollowFacing(dt) -- 5505
	local targetX = cp == nil and p.x - 70 or p.x - followFace * 70 -- 5506
	local targetDepth = p.depth -- 5507
	if self.run.joined == false then -- 5507
		wait = true -- 5509
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5510
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5511
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5511
		wait = true -- 5513
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5514
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5515
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5515
		wait = true -- 5517
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5518
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5519
	end -- 5519
	local bypass = cp and cp.groundBypass -- 5521
	if bypass ~= nil then -- 5521
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5521
			targetX = math.min( -- 5525
				targetX, -- 5525
				math.max(a.x, p.x - 52) -- 5525
			) -- 5525
		end -- 5525
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5527
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5530
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5531
		local lastDepth = a.depth -- 5532
		local lastX = a.x -- 5533
		a.h = CHILD_H -- 5534
		a.crouch = false -- 5535
		self:slideDepth( -- 5536
			a, -- 5536
			math.max( -- 5536
				-depthStep, -- 5536
				math.min(depthStep, walkDepth - lastDepth) -- 5536
			) -- 5536
		) -- 5536
		local dx = targetX - a.x -- 5537
		if math.abs(dx) > (wait and 18 or 74) then -- 5537
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5539
			a.facing = dx > 0 and 1 or -1 -- 5540
			self:slideX( -- 5541
				a, -- 5541
				a.facing * math.min( -- 5541
					math.abs(dx), -- 5541
					speed * dt -- 5541
				) -- 5541
			) -- 5541
		end -- 5541
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5543
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5544
		self:fallY(a, dt) -- 5545
		return -- 5546
	end -- 5546
	local world = self:npcNavWorld(false) -- 5548
	local stopTol = wait and 18 or 74 -- 5549
	local goalX = targetX -- 5550
	local goalDepth = targetDepth -- 5551
	if not wait then -- 5551
		local safe = projectSafeTarget( -- 5553
			world, -- 5553
			targetX, -- 5553
			targetDepth, -- 5553
			p.x, -- 5553
			p.depth, -- 5553
			a.y, -- 5553
			a.w, -- 5553
			CHILD_H, -- 5553
			ACTOR_DEPTH_HALF -- 5553
		) -- 5553
		goalX = safe.x -- 5554
		goalDepth = safe.depth -- 5555
	end -- 5555
	local dx = goalX - a.x -- 5557
	local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5558
	local res = stepNpcNav25D(world, { -- 5559
		x = a.x, -- 5560
		y = a.y, -- 5561
		depth = a.depth, -- 5562
		w = a.w, -- 5563
		h = CHILD_H, -- 5564
		halfD = ACTOR_DEPTH_HALF, -- 5565
		targetX = goalX, -- 5566
		targetDepth = goalDepth, -- 5567
		moveSpeed = speed, -- 5568
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 5569
		dt = dt, -- 5570
		arriveX = stopTol, -- 5571
		arriveDepth = 2, -- 5572
		jumpableMaxH = 44, -- 5573
		allowJumpBlocked = true, -- 5574
		probeDist = 28, -- 5575
		stuckThreshold = 18 -- 5576
	}, self.partnerNav) -- 5576
	a.x = res.x -- 5578
	a.depth = res.depth -- 5579
	a.vx = res.vx -- 5580
	a.depthSpeed = res.depthSpeed -- 5581
	if res.movedDirX ~= 0 then -- 5581
		a.facing = res.movedDirX -- 5583
	end -- 5583
	if res.canJumpBlocker and a.onGround then -- 5583
		a.vy = CHILD_JUMP -- 5586
		a.onGround = false -- 5587
	end -- 5587
	self.partnerStuck = self.partnerNav.stuckTicks * dt -- 5589
	self.partnerLaneHold = 0 -- 5590
	a.h = CHILD_H -- 5591
	a.crouch = false -- 5592
	self:fallY(a, dt) -- 5593
end -- 5480
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5597
	local p = self.player -- 5598
	local i = 0 -- 5599
	do -- 5599
		i = 0 -- 5600
		while i < #self.enemies and not self.escortFailed do -- 5600
			do -- 5600
				local e = self.enemies[i + 1] -- 5601
				if e.kind == "target" then -- 5601
					if not e.alive then -- 5601
						if e.hitT > 0 then -- 5601
							e.hitT = e.hitT - dt -- 5606
						end -- 5606
						if e.hitT <= 0 then -- 5606
							e.alive = true -- 5609
							e.hitT = 0 -- 5610
						end -- 5610
					end -- 5610
					goto __continue916 -- 5613
				end -- 5613
				if not e.alive then -- 5613
					e.vx = 0 -- 5616
					e.depthSpeed = 0 -- 5617
					e.knockVx = 0 -- 5618
					goto __continue916 -- 5619
				end -- 5619
				if e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 5619
					local kw = self:npcNavWorld(true) -- 5623
					local resK = moveNpcX( -- 5624
						kw, -- 5624
						e.x, -- 5624
						e.y, -- 5624
						e.depth or 0, -- 5624
						e.w, -- 5624
						e.h, -- 5624
						ACTOR_DEPTH_HALF, -- 5624
						e.knockVx * dt -- 5624
					) -- 5624
					e.x = resK.x -- 5625
					e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 5626
					if math.abs(e.knockVx) <= 4 then -- 5626
						e.knockVx = 0 -- 5628
					end -- 5628
				end -- 5628
				if e.kind == "breaker" then -- 5628
					self:stepBreaker(e, dt) -- 5632
					goto __continue916 -- 5633
				end -- 5633
				if e.kind == "shield" then -- 5633
					self:stepShield(e, dt, input) -- 5636
					goto __continue916 -- 5637
				end -- 5637
				e.vx = 0 -- 5639
				e.depthSpeed = 0 -- 5640
				local dx = e.x - p.x -- 5642
				if not e.awake then -- 5642
					if math.abs(dx) > 520 then -- 5642
						goto __continue916 -- 5645
					end -- 5645
					e.awake = true -- 5647
					e.fireCd = 48 -- 5648
					goto __continue916 -- 5649
				end -- 5649
				if math.abs(dx) > 10 then -- 5649
					e.facing = p.x >= e.x and 1 or -1 -- 5652
				end -- 5652
				if math.abs(dx) > ENEMY_RANGE then -- 5652
					goto __continue916 -- 5655
				end -- 5655
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5655
					goto __continue916 -- 5660
				end -- 5660
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5660
					goto __continue916 -- 5663
				end -- 5663
				if self:blockedShot(e, p) then -- 5663
					if e.warnT > 0 then -- 5663
						e.warnT = 0 -- 5669
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5670
					end -- 5670
					goto __continue916 -- 5672
				end -- 5672
				if e.warnT > 0 then -- 5672
					e.warnT = e.warnT - 1 -- 5675
					if e.warnT <= 0 then -- 5675
						self:campaignEnemyFire(e) -- 5677
					end -- 5677
				elseif e.fireCd > 0 then -- 5677
					e.fireCd = e.fireCd - 1 -- 5680
					if e.fireCd <= 0 then -- 5680
						e.warnT = WARN_TICKS -- 5682
					end -- 5682
				else -- 5682
					e.fireCd = 40 -- 5685
				end -- 5685
			end -- 5685
			::__continue916:: -- 5685
			i = i + 1 -- 5600
		end -- 5600
	end -- 5600
	if not self.escortFailed then -- 5600
		self:applyMeleeEnemySeparation(dt) -- 5689
	end -- 5689
end -- 5597
function Play.prototype.blockedShot(self, e, p) -- 5694
	local eDepth = e.depth or 0 -- 5695
	local ex = e.x -- 5696
	local ey = e.y + e.h * 0.62 -- 5698
	local px = p.x -- 5699
	local py = p.y + p.h * 0.55 -- 5700
	local dx = px - ex -- 5701
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5702
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5703
	if len < 0.01 then -- 5703
		return false -- 5705
	end -- 5705
	local ray = { -- 5709
		x = ex, -- 5710
		y = ey, -- 5710
		dx = dx / len, -- 5711
		dy = (py - ey) / len, -- 5711
		depth = eDepth, -- 5712
		dDepth = (p.depth - eDepth) / len -- 5712
	} -- 5712
	local best = -1 -- 5714
	local j = 0 -- 5715
	do -- 5715
		j = 0 -- 5716
		while j < #self.boxes do -- 5716
			do -- 5716
				local b = self.boxes[j + 1] -- 5717
				if b.broken == true or b.passable == true or b.hidden == true then -- 5717
					goto __continue943 -- 5719
				end -- 5719
				if b.id == "braced_shield" then -- 5719
					goto __continue943 -- 5724
				end -- 5724
				local t = hitBox(ray, b) -- 5726
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5726
					best = t -- 5730
				end -- 5730
			end -- 5730
			::__continue943:: -- 5730
			j = j + 1 -- 5716
		end -- 5716
	end -- 5716
	return best >= 0 -- 5733
end -- 5694
function Play.prototype.campaignEnemyFire(self, e) -- 5736
	local p = self.player -- 5737
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5738
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5738
		local ____self_bracedShield_168, ____hp_169 = self.bracedShield, "hp" -- 5738
		____self_bracedShield_168[____hp_169] = ____self_bracedShield_168[____hp_169] - 1 -- 5740
		if self.bracedShield.hp <= 0 then -- 5740
			self.boxes = __TS__ArrayFilter( -- 5742
				self.boxes, -- 5742
				function(____, b) return b.id ~= "braced_shield" end -- 5742
			) -- 5742
			self.bracedShield = nil -- 5743
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5744
		else -- 5744
			self:flashSet( -- 5746
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5746
				1 -- 5746
			) -- 5746
		end -- 5746
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5748
		return -- 5749
	end -- 5749
	if self:blockedShot(e, p) then -- 5749
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5752
		return -- 5753
	end -- 5753
	local cover = self:blockedByCover(e, p) -- 5755
	if cover ~= nil and self.coverHug then -- 5755
		self.coveredFlash = 0.5 -- 5757
		self:flashSet("掩体挡下", 0.6) -- 5758
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5759
		return -- 5764
	end -- 5764
	if self.invulnT > 0 then -- 5764
		return -- 5767
	end -- 5767
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5769
	self.craftT = 0 -- 5770
	self.hp = self.hp - 1 -- 5771
	self:emit("actorHit", { -- 5772
		target = "player", -- 5772
		amount = 1, -- 5772
		hp = self.hp, -- 5772
		maxHp = self.maxHp, -- 5772
		enemyX = e.x -- 5772
	}) -- 5772
	self:flashSet( -- 5773
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5773
		0.8 -- 5773
	) -- 5773
	if self.hp <= 0 then -- 5773
		self:campaignFailed() -- 5775
	end -- 5775
end -- 5736
function Play.prototype.stepShield(self, e, dt, input) -- 5780
	local p = self.player -- 5781
	local dx = p.x - e.x -- 5782
	local adx = math.abs(dx) -- 5783
	local world = self:npcNavWorld(true) -- 5784
	if e.nav == nil then -- 5784
		e.nav = createNavState() -- 5786
	end -- 5786
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5790
	if e.awake ~= true then -- 5790
		if adx < 540 and not hasFullWidthBarrierBetween( -- 5790
			world, -- 5794
			e.x, -- 5794
			p.x, -- 5794
			e.y, -- 5794
			e.h, -- 5794
			ACTOR_DEPTH_HALF -- 5794
		) then -- 5794
			e.awake = true -- 5795
		else -- 5795
			e.vx = 0 -- 5797
			e.depthSpeed = 0 -- 5798
			if adx > 10 then -- 5798
				e.facing = dx > 0 and 1 or -1 -- 5800
			end -- 5800
			return -- 5802
		end -- 5802
	end -- 5802
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 5802
		e.vx = 0 -- 5808
		e.depthSpeed = 0 -- 5809
		return -- 5810
	end -- 5810
	local phase = e.attackPhase or "none" -- 5813
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5814
	local sameHeight = math.abs(p.y - e.y) <= 44 -- 5815
	if phase == "windup" then -- 5815
		e.vx = 0 -- 5819
		e.depthSpeed = 0 -- 5820
		if adx > 8 then -- 5820
			e.facing = dx > 0 and 1 or -1 -- 5822
		end -- 5822
		e.warnT = math.max(0, e.warnT - 1) -- 5824
		if e.warnT <= 0 then -- 5824
			local inHit = math.abs(p.x - e.x) <= 56 and math.abs((e.depth or 0) - p.depth) <= 24 and math.abs(p.y - e.y) <= 44 -- 5826
			if inHit then -- 5826
				local fromFront = (e.x - p.x) * p.facing > 0 -- 5831
				local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5832
				if not rollDodges and self.invulnT <= 0 then -- 5832
					self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5834
					self.craftT = 0 -- 5835
					self.hp = self.hp - 1 -- 5836
					self:emit("actorHit", { -- 5837
						target = "player", -- 5837
						amount = 1, -- 5837
						hp = self.hp, -- 5837
						maxHp = self.maxHp, -- 5837
						enemyX = e.x -- 5837
					}) -- 5837
					self:flashSet( -- 5838
						(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5838
						0.8 -- 5838
					) -- 5838
					if self.hp <= 0 then -- 5838
						self:campaignFailed() -- 5840
						return -- 5841
					end -- 5841
				end -- 5841
			end -- 5841
			e.attackPhase = "recover" -- 5845
			e.swingT = 54 -- 5846
		end -- 5846
		return -- 5848
	end -- 5848
	if phase == "recover" then -- 5848
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 5852
		if e.swingT <= 0 then -- 5852
			e.attackPhase = "none" -- 5854
		end -- 5854
		if (e.swingT or 0) > 40 then -- 5854
			e.vx = 0 -- 5858
			e.depthSpeed = 0 -- 5859
			return -- 5860
		end -- 5860
	elseif (e.swingT or 0) > 0 then -- 5860
		e.swingT = (e.swingT or 0) - 1 -- 5863
	end -- 5863
	if adx <= 46 and sameLane and sameHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 5863
		e.attackPhase = "windup" -- 5868
		e.warnT = 16 -- 5869
		e.swingT = 0 -- 5870
		e.vx = 0 -- 5871
		e.depthSpeed = 0 -- 5872
		if adx > 4 then -- 5872
			e.facing = dx > 0 and 1 or -1 -- 5874
		end -- 5874
		resetNavState(e.nav) -- 5876
		return -- 5877
	end -- 5877
	local standSide = dx >= 0 and -1 or 1 -- 5881
	local goalX = p.x + standSide * 38 -- 5882
	local goalDepth = guardLane and (e.depth or 0) or p.depth -- 5883
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 5884
	local res = stepNpcNav25D(world, { -- 5885
		x = e.x, -- 5886
		y = e.y, -- 5887
		depth = e.depth or 0, -- 5888
		w = e.w, -- 5889
		h = e.h, -- 5890
		halfD = ACTOR_DEPTH_HALF, -- 5891
		targetX = goalX, -- 5892
		targetDepth = goalDepth, -- 5893
		moveSpeed = 60 * moveMul, -- 5894
		depthSpeed = 48 * moveMul, -- 5895
		dt = dt, -- 5896
		arriveX = 6, -- 5897
		arriveDepth = 10, -- 5898
		lockDepth = guardLane, -- 5899
		jumpableMaxH = 0, -- 5900
		probeDist = 26, -- 5901
		stuckThreshold = 18, -- 5902
		normalizeDiagonal = true -- 5903
	}, e.nav) -- 5903
	e.x = res.x -- 5906
	e.depth = res.depth -- 5907
	e.vx = res.vx -- 5908
	e.depthSpeed = res.depthSpeed -- 5909
	if res.movedDirX ~= 0 then -- 5909
		e.facing = res.movedDirX -- 5911
	elseif adx > 10 then -- 5911
		e.facing = dx > 0 and 1 or -1 -- 5913
	end -- 5913
end -- 5780
function Play.prototype.stepBreaker(self, e, dt) -- 5918
	local p = self.player -- 5919
	local world = self:npcNavWorld(true) -- 5920
	if e.nav == nil then -- 5920
		e.nav = createNavState() -- 5922
	end -- 5922
	if e.awake ~= true then -- 5922
		if math.abs(p.x - e.x) < 560 and not hasFullWidthBarrierBetween( -- 5922
			world, -- 5925
			e.x, -- 5925
			p.x, -- 5925
			e.y, -- 5925
			e.h, -- 5925
			ACTOR_DEPTH_HALF -- 5925
		) then -- 5925
			e.awake = true -- 5926
		else -- 5926
			e.vx = 0 -- 5928
			e.depthSpeed = 0 -- 5929
			if math.abs(p.x - e.x) > 10 then -- 5929
				e.facing = p.x >= e.x and 1 or -1 -- 5931
			end -- 5931
			return -- 5933
		end -- 5933
	end -- 5933
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 5933
		e.vx = 0 -- 5938
		e.depthSpeed = 0 -- 5939
		return -- 5940
	end -- 5940
	local target = nil -- 5944
	local bestD = 1000000000 -- 5945
	local i = 0 -- 5946
	do -- 5946
		i = 0 -- 5947
		while i < #self.boxes do -- 5947
			do -- 5947
				local b = self.boxes[i + 1] -- 5948
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 5948
					goto __continue985 -- 5950
				end -- 5950
				local cx = (b.x0 + b.x1) * 0.5 -- 5952
				local d = math.abs(cx - e.x) -- 5953
				if d > 680 or math.abs(cx - p.x) > 720 then -- 5953
					goto __continue985 -- 5955
				end -- 5955
				if hasFullWidthBarrierBetween( -- 5955
					world, -- 5957
					e.x, -- 5957
					cx, -- 5957
					e.y, -- 5957
					e.h, -- 5957
					ACTOR_DEPTH_HALF, -- 5957
					0, -- 5957
					b -- 5957
				) then -- 5957
					goto __continue985 -- 5958
				end -- 5958
				if d < bestD then -- 5958
					bestD = d -- 5961
					target = b -- 5962
				end -- 5962
			end -- 5962
			::__continue985:: -- 5962
			i = i + 1 -- 5947
		end -- 5947
	end -- 5947
	local phase = e.attackPhase or "none" -- 5966
	if phase == "windup" then -- 5966
		e.vx = 0 -- 5969
		e.depthSpeed = 0 -- 5970
		e.warnT = math.max(0, e.warnT - 1) -- 5971
		if e.warnT <= 0 then -- 5971
			local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 5973
			local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 5974
			local targetReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 42 or 60 -- 5977
			if target ~= nil and math.abs(targetCx - e.x) <= targetReachX and math.abs((e.depth or 0) - targetDepth) <= 26 then -- 5977
				self:damageProp(target, 2) -- 5979
			elseif math.abs(p.x - e.x) <= 60 and math.abs((e.depth or 0) - p.depth) <= 26 and math.abs(p.y - e.y) <= 44 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5979
				self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5985
				self.craftT = 0 -- 5986
				self.hp = self.hp - 1 -- 5987
				self:emit("actorHit", { -- 5988
					target = "player", -- 5988
					amount = 1, -- 5988
					hp = self.hp, -- 5988
					maxHp = self.maxHp, -- 5988
					enemyX = e.x -- 5988
				}) -- 5988
				self:flashSet("破障手近身", 0.8) -- 5989
				if self.hp <= 0 then -- 5989
					self:campaignFailed() -- 5991
					return -- 5992
				end -- 5992
			end -- 5992
			e.attackPhase = "recover" -- 5995
			e.swingT = 46 -- 5996
		end -- 5996
		return -- 5998
	end -- 5998
	if phase == "recover" then -- 5998
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6002
		if e.swingT <= 0 then -- 6002
			e.attackPhase = "none" -- 6004
		end -- 6004
		if (e.swingT or 0) > 24 then -- 6004
			e.vx = 0 -- 6008
			e.depthSpeed = 0 -- 6009
			return -- 6010
		end -- 6010
	elseif (e.swingT or 0) > 0 then -- 6010
		e.swingT = (e.swingT or 0) - 1 -- 6013
	end -- 6013
	local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6016
	local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6017
	local side = e.x >= targetCx and 1 or -1 -- 6020
	local goalX = target ~= nil and (side > 0 and target.x1 + e.w * 0.5 + 4 or target.x0 - e.w * 0.5 - 4) or p.x + side * 38 -- 6021
	local attackReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 36 or 50 -- 6024
	local inAttackX = math.abs(targetCx - e.x) <= attackReachX -- 6025
	local inAttackDepth = math.abs((e.depth or 0) - targetDepth) <= (target ~= nil and 22 or 24) -- 6026
	local inAttackHeight = target ~= nil or math.abs(p.y - e.y) <= 44 -- 6027
	if inAttackX and inAttackDepth and inAttackHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6027
		e.attackPhase = "windup" -- 6030
		e.warnT = 18 -- 6031
		e.swingT = 0 -- 6032
		e.vx = 0 -- 6033
		e.depthSpeed = 0 -- 6034
		if math.abs(targetCx - e.x) > 4 then -- 6034
			e.facing = targetCx >= e.x and 1 or -1 -- 6036
		end -- 6036
		resetNavState(e.nav) -- 6038
		return -- 6039
	end -- 6039
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6042
	local res = stepNpcNav25D(world, { -- 6043
		x = e.x, -- 6044
		y = e.y, -- 6045
		depth = e.depth or 0, -- 6046
		w = e.w, -- 6047
		h = e.h, -- 6048
		halfD = ACTOR_DEPTH_HALF, -- 6049
		targetX = goalX, -- 6050
		targetDepth = targetDepth, -- 6051
		moveSpeed = 48 * moveMul, -- 6052
		depthSpeed = 44 * moveMul, -- 6053
		dt = dt, -- 6054
		arriveX = 8, -- 6055
		arriveDepth = 12, -- 6056
		jumpableMaxH = 0, -- 6057
		probeDist = 26, -- 6058
		stuckThreshold = 18, -- 6059
		ignoreBox = target, -- 6060
		normalizeDiagonal = true -- 6061
	}, e.nav) -- 6061
	e.x = res.x -- 6064
	e.depth = res.depth -- 6065
	e.vx = res.vx -- 6066
	e.depthSpeed = res.depthSpeed -- 6067
	if res.movedDirX ~= 0 then -- 6067
		e.facing = res.movedDirX -- 6069
	elseif math.abs(targetCx - e.x) > 10 then -- 6069
		e.facing = targetCx >= e.x and 1 or -1 -- 6071
	end -- 6071
	if res.blockedX and res.blockerX ~= nil and res.blockerX.breakable ~= nil and res.blockerX.broken ~= true and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6071
		e.attackPhase = "windup" -- 6077
		e.warnT = 18 -- 6078
		e.vx = 0 -- 6079
		e.depthSpeed = 0 -- 6080
		local bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5 -- 6081
		e.facing = bcx >= e.x and 1 or -1 -- 6082
	end -- 6082
end -- 5918
function Play.prototype.applyMeleeEnemySeparation(self, dt) -- 6087
	if dt <= 0 or #self.enemies < 2 then -- 6087
		return -- 6089
	end -- 6089
	local world = self:npcNavWorld(true) -- 6091
	local step = 24 * dt -- 6092
	local i = 0 -- 6093
	local j = 0 -- 6094
	do -- 6094
		i = 0 -- 6095
		while i < #self.enemies do -- 6095
			do -- 6095
				local a = self.enemies[i + 1] -- 6096
				if not a.alive or a.awake ~= true or a.kind ~= "shield" and a.kind ~= "breaker" then -- 6096
					goto __continue1007 -- 6098
				end -- 6098
				if (a.attackPhase or "none") == "windup" then -- 6098
					goto __continue1007 -- 6101
				end -- 6101
				do -- 6101
					j = i + 1 -- 6103
					while j < #self.enemies do -- 6103
						do -- 6103
							local b = self.enemies[j + 1] -- 6104
							if not b.alive or b.awake ~= true or b.kind ~= "shield" and b.kind ~= "breaker" then -- 6104
								goto __continue1011 -- 6106
							end -- 6106
							local dx = b.x - a.x -- 6108
							local dd = (b.depth or 0) - (a.depth or 0) -- 6109
							if math.abs(dx) >= 28 or math.abs(dd) >= 14 then -- 6109
								goto __continue1011 -- 6111
							end -- 6111
							local pushDir = dx >= 0 and 1 or -1 -- 6113
							local aGuard = self.room.key == "c2-granary" and a.kind == "shield" and (a.depth or 0) >= 20 -- 6114
							local bGuard = self.room.key == "c2-granary" and b.kind == "shield" and (b.depth or 0) >= 20 -- 6115
							if not aGuard then -- 6115
								local ra = moveNpcX( -- 6117
									world, -- 6117
									a.x, -- 6117
									a.y, -- 6117
									a.depth or 0, -- 6117
									a.w, -- 6117
									a.h, -- 6117
									ACTOR_DEPTH_HALF, -- 6117
									-pushDir * step -- 6117
								) -- 6117
								a.x = ra.x -- 6118
							end -- 6118
							if not bGuard and (b.attackPhase or "none") ~= "windup" then -- 6118
								local rb = moveNpcX( -- 6121
									world, -- 6121
									b.x, -- 6121
									b.y, -- 6121
									b.depth or 0, -- 6121
									b.w, -- 6121
									b.h, -- 6121
									ACTOR_DEPTH_HALF, -- 6121
									pushDir * step -- 6121
								) -- 6121
								b.x = rb.x -- 6122
							end -- 6122
						end -- 6122
						::__continue1011:: -- 6122
						j = j + 1 -- 6103
					end -- 6103
				end -- 6103
			end -- 6103
			::__continue1007:: -- 6103
			i = i + 1 -- 6095
		end -- 6095
	end -- 6095
end -- 6087
function Play.prototype.applyEnemyKnockback(self, e, deltaX, immediateOnly) -- 6129
	if immediateOnly == nil then -- 6129
		immediateOnly = false -- 6129
	end -- 6129
	if math.abs(deltaX) <= 0.1 then -- 6129
		return -- 6131
	end -- 6131
	local world = self:npcNavWorld(true) -- 6133
	if immediateOnly or not e.alive then -- 6133
		local res = moveNpcX( -- 6135
			world, -- 6135
			e.x, -- 6135
			e.y, -- 6135
			e.depth or 0, -- 6135
			e.w, -- 6135
			e.h, -- 6135
			ACTOR_DEPTH_HALF, -- 6135
			deltaX -- 6135
		) -- 6135
		e.x = res.x -- 6136
		return -- 6137
	end -- 6137
	local sign = deltaX >= 0 and 1 or -1 -- 6139
	local instant = sign * math.min( -- 6140
		12, -- 6140
		math.abs(deltaX) -- 6140
	) -- 6140
	local res = moveNpcX( -- 6141
		world, -- 6141
		e.x, -- 6141
		e.y, -- 6141
		e.depth or 0, -- 6141
		e.w, -- 6141
		e.h, -- 6141
		ACTOR_DEPTH_HALF, -- 6141
		instant -- 6141
	) -- 6141
	e.x = res.x -- 6142
	local remain = deltaX - instant -- 6143
	if not res.blocked and math.abs(remain) > 1 then -- 6143
		e.knockVx = (e.knockVx or 0) + remain * 11 -- 6145
	end -- 6145
	if e.attackPhase == "windup" then -- 6145
		e.attackPhase = "none" -- 6149
		e.warnT = 0 -- 6150
	end -- 6150
	resetNavState(e.nav) -- 6152
end -- 6129
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 6156
	local world = self:npcNavWorld(true) -- 6157
	local res = moveNpcX( -- 6158
		world, -- 6158
		e.x, -- 6158
		e.y, -- 6158
		e.depth or 0, -- 6158
		e.w, -- 6158
		e.h, -- 6158
		ACTOR_DEPTH_HALF, -- 6158
		nextX - e.x -- 6158
	) -- 6158
	return res.blocked -- 6159
end -- 6156
function Play.prototype.campaignFailed(self) -- 6162
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 6162
		local p = self.player -- 6165
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 6166
		self.hp = self.maxHp -- 6169
		self.invulnT = INVULN_RESPAWN_TICKS -- 6170
		self.reloadT = 0 -- 6171
		self:closeReloadPuzzle() -- 6172
		self.gripping = false -- 6173
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 6174
		self:placeActorSafely(p, respawnX, 0, 0) -- 6175
		if not self.carryOn and self.partner.alive then -- 6175
			self:placeActorSafely( -- 6177
				self.partner, -- 6177
				math.max(self.room.minX + 30, respawnX - 46), -- 6177
				0, -- 6177
				0 -- 6177
			) -- 6177
		elseif self.carryOn then -- 6177
			self:carryPose() -- 6179
		end -- 6179
		self.cam.x = p.x -- 6181
		local ei = 0 -- 6182
		do -- 6182
			ei = 0 -- 6183
			while ei < #self.enemies do -- 6183
				do -- 6183
					local e = self.enemies[ei + 1] -- 6184
					if not e.alive or e.x < respawnX - 120 then -- 6184
						goto __continue1027 -- 6186
					end -- 6186
					e.x = e.homeX == nil and e.x or e.homeX -- 6188
					if e.homeDepth ~= nil then -- 6188
						e.depth = e.homeDepth -- 6190
					end -- 6190
					e.vx = 0 -- 6192
					e.depthSpeed = 0 -- 6193
					e.knockVx = 0 -- 6194
					e.attackPhase = "none" -- 6195
					e.warnT = 0 -- 6196
					e.fireCd = 45 -- 6197
					e.swingT = 0 -- 6198
					e.awake = false -- 6199
					resetNavState(e.nav) -- 6200
				end -- 6200
				::__continue1027:: -- 6200
				ei = ei + 1 -- 6183
			end -- 6183
		end -- 6183
		resetNavState(self.partnerNav) -- 6202
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6203
		return -- 6204
	end -- 6204
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 6204
		if self.escortFailed then -- 6204
			return -- 6210
		end -- 6210
		if self.useEscortDeathSummary then -- 6210
			local story = self.run.story -- 6212
			local st = story.talents -- 6213
			local ranksCopy = { -- 6214
				vitality = st and st.ranks.vitality or 0, -- 6215
				guard = st and st.ranks.guard or 0, -- 6216
				stride = st and st.ranks.stride or 0, -- 6217
				focus = st and st.ranks.focus or 0, -- 6218
				push_force = st and st.ranks.push_force or 0, -- 6219
				echo_wide = st and st.ranks.echo_wide or 0, -- 6220
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6221
				salvage = st and st.ranks.salvage or 0 -- 6222
			} -- 6222
			local cleared = 0 -- 6224
			local segKeys = { -- 6225
				"escort1", -- 6225
				"escort2", -- 6225
				"escort3", -- 6225
				"escort4", -- 6225
				"escort5" -- 6225
			} -- 6225
			local si = 0 -- 6226
			do -- 6226
				si = 0 -- 6227
				while si < #segKeys do -- 6227
					if story.segments[segKeys[si + 1]] == true then -- 6227
						cleared = cleared + 1 -- 6229
					end -- 6229
					si = si + 1 -- 6227
				end -- 6227
			end -- 6227
			self.escortFailed = true -- 6232
			self.escortFailedTicks = 0 -- 6233
			self.talentModalActive = false -- 6234
			self.craftBench.active = false -- 6235
			self.reloadT = 0 -- 6236
			self:closeReloadPuzzle() -- 6237
			self.gripping = false -- 6238
			self.escortSummary = { -- 6239
				roomKey = self.room.key, -- 6240
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6241
				seed = st ~= nil and st.randomState or self.run.seed, -- 6242
				equippedWeapon = self.equippedWeapon, -- 6243
				segmentsCleared = cleared, -- 6244
				ranks = ranksCopy -- 6245
			} -- 6245
			self:resetEscortAttempt() -- 6247
			self:flashSet("折返山道 · 重整再赴", 2) -- 6248
			self:log("男主线折返 · 展示小结") -- 6249
			self:emit("campaignFailed", { -- 6250
				room = self.room.key, -- 6251
				hp = 0, -- 6251
				maxHp = self.maxHp, -- 6251
				reset = true, -- 6252
				to = "escort1", -- 6252
				route = self.storyRoute, -- 6252
				summary = true -- 6252
			}) -- 6252
			return -- 6254
		end -- 6254
		self:restartEscortRun() -- 6256
		return -- 6257
	end -- 6257
	local p = self.player -- 6259
	self.hp = self.maxHp -- 6260
	self.invulnT = INVULN_RESPAWN_TICKS -- 6261
	self.reloadT = 0 -- 6262
	self:closeReloadPuzzle() -- 6263
	self.gripping = false -- 6264
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 6265
	self:log("被击倒") -- 6266
	p.x = self.room.minX + 90 -- 6267
	p.y = 0 -- 6268
	p.depth = 0 -- 6269
	p.vx = 0 -- 6270
	p.vy = 0 -- 6271
	p.onGround = true -- 6272
	p.rollT = 0 -- 6273
	self.partner.x = p.x - 50 -- 6274
	self.partner.y = 0 -- 6275
	self.partner.depth = 0 -- 6276
	self.cam.x = p.x -- 6277
	local i = 0 -- 6278
	do -- 6278
		i = 0 -- 6279
		while i < #self.enemies do -- 6279
			do -- 6279
				local e = self.enemies[i + 1] -- 6280
				if not e.alive then -- 6280
					goto __continue1037 -- 6282
				end -- 6282
				e.x = e.homeX == nil and e.x or e.homeX -- 6284
				if e.homeDepth ~= nil then -- 6284
					e.depth = e.homeDepth -- 6286
				end -- 6286
				e.vx = 0 -- 6288
				e.depthSpeed = 0 -- 6289
				e.knockVx = 0 -- 6290
				e.attackPhase = "none" -- 6291
				e.warnT = 0 -- 6292
				e.fireCd = 40 -- 6293
				e.swingT = 0 -- 6294
				e.awake = false -- 6295
				resetNavState(e.nav) -- 6296
			end -- 6296
			::__continue1037:: -- 6296
			i = i + 1 -- 6279
		end -- 6279
	end -- 6279
	resetNavState(self.partnerNav) -- 6298
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6299
end -- 6162
function Play.prototype.isEscortRoom(self) -- 6303
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 6304
end -- 6303
function Play.prototype.confirmEscortRestart(self) -- 6308
	if not self.escortFailed then -- 6308
		return false -- 6310
	end -- 6310
	self:requestRoom("escort1", "男主线失败重开") -- 6312
	return true -- 6313
end -- 6308
function Play.prototype.restartEscortRun(self) -- 6317
	self:resetEscortAttempt() -- 6318
	self:requestRoom("escort1", "男主线失败重开") -- 6319
end -- 6317
function Play.prototype.resetEscortAttempt(self) -- 6327
	local story = self.run.story -- 6328
	local inv = self.run.inventory -- 6329
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 6330
	local nextAttempt = prevAttempt + 1 -- 6331
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 6332
	if vitBonus > 0 then -- 6332
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 6334
		story.maxHp = self.maxHp -- 6335
	end -- 6335
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 6337
	self.hp = self.maxHp -- 6338
	story.hp = self.maxHp -- 6339
	story.cp = nil -- 6340
	self.checkpointSnap = nil -- 6341
	story.carry = false -- 6342
	self.carryOn = false -- 6343
	story.craftedWeapon = "" -- 6344
	self.equippedWeapon = "standard_gun" -- 6345
	story.equippedWeapon = "standard_gun" -- 6346
	story.escortDone = false -- 6347
	self.escortDone = false -- 6348
	story.segments = {} -- 6349
	inv.wood = 0 -- 6350
	inv.bell = 0 -- 6351
	inv.scrap = 0 -- 6352
	inv.wedge = 0 -- 6353
	inv.ammo = 0 -- 6354
	inv.quickbelt = 0 -- 6355
	inv.shield = 0 -- 6356
	inv.pass = 0 -- 6357
	local taken = self.run.taken -- 6358
	local keys = __TS__ObjectKeys(taken) -- 6359
	local i = 0 -- 6360
	do -- 6360
		i = 0 -- 6361
		while i < #keys do -- 6361
			local k = keys[i + 1] -- 6362
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 6362
				__TS__Delete(taken, k) -- 6364
			end -- 6364
			i = i + 1 -- 6361
		end -- 6361
	end -- 6361
	local propKeys = __TS__ObjectKeys(self.run.props) -- 6367
	do -- 6367
		i = 0 -- 6368
		while i < #propKeys do -- 6368
			local pk = propKeys[i + 1] -- 6369
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 6369
				__TS__Delete(self.run.props, pk) -- 6372
			end -- 6372
			i = i + 1 -- 6368
		end -- 6368
	end -- 6368
	self.bracedShield = nil -- 6375
	self.talentModalActive = false -- 6376
	self.run.joined = true -- 6377
	self.reloadT = 0 -- 6378
	self:closeReloadPuzzle() -- 6379
	self.gripping = false -- 6380
	self.sessionDirty = true -- 6381
	self:flashSet( -- 6382
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 6382
		2 -- 6382
	) -- 6382
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 6383
	if not self.useEscortDeathSummary then -- 6383
		self:emit("campaignFailed", { -- 6385
			room = self.room.key, -- 6386
			hp = 0, -- 6386
			maxHp = self.maxHp, -- 6386
			reset = true, -- 6387
			to = "escort1", -- 6387
			route = self.storyRoute, -- 6387
			attempt = nextAttempt -- 6387
		}) -- 6387
	end -- 6387
end -- 6327
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 6393
	local i = 0 -- 6394
	do -- 6394
		i = 0 -- 6395
		while i < #self.enemies do -- 6395
			do -- 6395
				if i == skipIndex then -- 6395
					goto __continue1055 -- 6397
				end -- 6397
				local e = self.enemies[i + 1] -- 6399
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6399
					goto __continue1055 -- 6401
				end -- 6401
				e.awake = true -- 6403
				e.fireCd = math.max(e.fireCd or 0, 150) -- 6404
				e.warnT = 0 -- 6405
			end -- 6405
			::__continue1055:: -- 6405
			i = i + 1 -- 6395
		end -- 6395
	end -- 6395
end -- 6393
function Play.prototype.stepEnemies(self, dt, input) -- 6409
	local i = 0 -- 6410
	do -- 6410
		i = 0 -- 6411
		while i < #self.enemies do -- 6411
			local e = self.enemies[i + 1] -- 6412
			if e.hitT > 0 then -- 6412
				e.hitT = e.hitT - dt -- 6414
			end -- 6414
			i = i + 1 -- 6411
		end -- 6411
	end -- 6411
	if self.coveredFlash > 0 then -- 6411
		self.coveredFlash = self.coveredFlash - dt -- 6418
	end -- 6418
	if self.isCampaign or self:isCityExplore() then -- 6418
		self:stepCampaignEnemies(dt, input) -- 6421
		return -- 6422
	end -- 6422
	local nonCampWorld = self:npcNavWorld(true) -- 6424
	do -- 6424
		i = 0 -- 6425
		while i < #self.enemies do -- 6425
			local e = self.enemies[i + 1] -- 6426
			e.vx = 0 -- 6427
			e.depthSpeed = 0 -- 6428
			if e.alive and e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 6428
				local resK = moveNpcX( -- 6430
					nonCampWorld, -- 6430
					e.x, -- 6430
					e.y, -- 6430
					e.depth or 0, -- 6430
					e.w, -- 6430
					e.h, -- 6430
					ACTOR_DEPTH_HALF, -- 6430
					e.knockVx * dt -- 6430
				) -- 6430
				e.x = resK.x -- 6431
				e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 6432
				if math.abs(e.knockVx) <= 4 then -- 6432
					e.knockVx = 0 -- 6434
				end -- 6434
			elseif not e.alive then -- 6434
				e.knockVx = 0 -- 6437
			end -- 6437
			i = i + 1 -- 6425
		end -- 6425
	end -- 6425
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 6441
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 6441
		return -- 6443
	end -- 6443
	do -- 6443
		i = 0 -- 6445
		while i < #self.enemies do -- 6445
			do -- 6445
				local e = self.enemies[i + 1] -- 6446
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 6446
					goto __continue1071 -- 6448
				end -- 6448
				if e.warnT > 0 then -- 6448
					e.warnT = e.warnT - 1 -- 6451
					if e.warnT <= 0 then -- 6451
						self:enemyFire(e, input) -- 6453
					end -- 6453
					goto __continue1071 -- 6455
				end -- 6455
				if e.fireCd > 0 then -- 6455
					e.fireCd = e.fireCd - 1 -- 6458
					if e.fireCd <= 0 then -- 6458
						e.warnT = WARN_TICKS -- 6460
					end -- 6460
				else -- 6460
					e.warnT = WARN_TICKS -- 6464
				end -- 6464
			end -- 6464
			::__continue1071:: -- 6464
			i = i + 1 -- 6445
		end -- 6445
	end -- 6445
end -- 6409
function Play.prototype.enemyFire(self, e, input) -- 6470
	local p = self.player -- 6471
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 6471
		self:flashSet("枪声响在远处", 0.4) -- 6473
		e.fireCd = FIRE_COOLDOWN -- 6474
		return -- 6475
	end -- 6475
	if self:blockedShot(e, p) then -- 6475
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6478
		e.fireCd = FIRE_COOLDOWN -- 6479
		return -- 6480
	end -- 6480
	local cover = self:blockedByCover(e, p) -- 6483
	local hugging = cover ~= nil -- 6484
	self.coverBlocking = hugging -- 6485
	local covered = hugging and input.cover.held -- 6486
	if covered then -- 6486
		self.coveredFlash = 0.5 -- 6488
		self:flashSet("掩体挡下", 0.5) -- 6489
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6490
		e.fireCd = FIRE_COOLDOWN -- 6495
		return -- 6496
	end -- 6496
	if self.invulnT > 0 then -- 6496
		e.fireCd = FIRE_COOLDOWN -- 6499
		return -- 6500
	end -- 6500
	self.invulnT = INVULN_HIT_TICKS -- 6502
	self.hp = self.hp - 1 -- 6503
	self:emit("actorHit", { -- 6504
		target = "player", -- 6504
		amount = 1, -- 6504
		hp = self.hp, -- 6504
		maxHp = self.maxHp, -- 6504
		enemyX = e.x -- 6504
	}) -- 6504
	self:flashSet( -- 6505
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6505
		0.7 -- 6505
	) -- 6505
	e.fireCd = FIRE_COOLDOWN -- 6506
	if self.hp <= 0 then -- 6506
		if self.room.key == "tutorial" then -- 6506
			self.hp = 1 -- 6509
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6510
		else -- 6510
			self:gateFailed() -- 6512
		end -- 6512
	end -- 6512
end -- 6470
function Play.prototype.blockedByCover(self, enemy, p) -- 6518
	local b = self:coverAt(p) -- 6519
	if b == nil then -- 6519
		return nil -- 6521
	end -- 6521
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6523
end -- 6518
function Play.prototype.gateFailed(self) -- 6527
	local ____temp_186 -- 6528
	if self.room.story == nil then -- 6528
		____temp_186 = nil -- 6528
	else -- 6528
		____temp_186 = self.room.story.gate -- 6528
	end -- 6528
	local g = ____temp_186 -- 6528
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6529
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6530
	self.gateTick = 0 -- 6531
	self.gateSpawned = 0 -- 6532
	self.enemies = {} -- 6533
	self.gateFailCount = self.gateFailCount + 1 -- 6534
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6536
	self.player.y = 0 -- 6537
	self.player.vy = 0 -- 6538
	self.player.depth = 0 -- 6539
	self.player.depthSpeed = 0 -- 6540
	self.player.onGround = true -- 6541
	self.player.crouch = false -- 6542
	self.player.h = SOLDIER_H -- 6543
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6544
	self.partner.y = 0 -- 6545
	self.partner.vy = 0 -- 6546
	self.partner.depth = 0 -- 6547
	self.partner.depthSpeed = 0 -- 6548
	self.partner.onGround = true -- 6549
	self.cam.x = self.player.x -- 6550
	self.phase = "gate-idle" -- 6551
	self.phaseTick = 0 -- 6552
	self.coverHug = false -- 6553
	self.coverBlocking = false -- 6554
	self.coverEntity = "" -- 6555
	self.gateNeedConfirm = true -- 6556
	self.gateRestartArmed = false -- 6557
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6558
end -- 6527
function Play.prototype.finishOutsideCart(self) -- 6562
	self.redCartMemoryT = 30 -- 6563
	if self.run.story ~= nil then -- 6563
		self.run.story.segments.outside_cart = true -- 6565
		self.run.story.segments.outside_memory = true -- 6566
	end -- 6566
	self.sessionDirty = true -- 6568
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6569
end -- 6562
function Play.prototype.stepInteract(self, dt, input) -- 6572
	local p = self.player -- 6573
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6574
	local calmUsed = self.calmConsumed -- 6575
	self.calmConsumed = false -- 6576
	local calming = self.escort.state == "calming" -- 6578
	self.focusCart = false -- 6579
	if self.room.key == "outside" then -- 6579
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6581
	end -- 6581
	if not calmUsed and not calming then -- 6581
		self:stepCart(dt, input) -- 6585
	end -- 6585
	if calmUsed then -- 6585
		self:flashSet("安抚 · 敲两下", 0.8) -- 6590
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6590
		if self.knockT > 0 then -- 6590
			self.knocks = self.knocks + 1 -- 6595
		else -- 6595
			self.knocks = 1 -- 6597
		end -- 6597
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6599
		self.knockT = 1.2 -- 6600
		if self.knocks >= 2 then -- 6600
			self:flashSet("敲两下", 0.8) -- 6602
			self.knocks = 0 -- 6603
		else -- 6603
			self:flashSet("敲一下", 0.5) -- 6605
		end -- 6605
	elseif self.knockT > 0 then -- 6605
		self.knockT = self.knockT - dt -- 6608
		if self.knockT <= 0 then -- 6608
			self.knocks = 0 -- 6610
		end -- 6610
	end -- 6610
	local i = 0 -- 6615
	do -- 6615
		i = 0 -- 6616
		while i < #self.room.marks do -- 6616
			do -- 6616
				local m = self.room.marks[i + 1] -- 6617
				if m.kind ~= 0 then -- 6617
					goto __continue1103 -- 6619
				end -- 6619
				local subjects = {self.partner, self.player} -- 6621
				local k = 0 -- 6622
				do -- 6622
					k = 0 -- 6623
					while k < #subjects do -- 6623
						do -- 6623
							local s = subjects[k + 1] -- 6624
							if not s.alive then -- 6624
								goto __continue1106 -- 6626
							end -- 6626
							local dx = s.x - m.x -- 6628
							local dy = s.y - m.y -- 6629
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6629
								self.checkpoint = m.x -- 6631
								self.checkpointCartAxle = self.cartAxle -- 6632
								if self.isCampaign then -- 6632
									self:captureCheckpoint(m.x) -- 6635
								end -- 6635
								if self.room.cart.bodyW > 0 then -- 6635
									if self.cartDocked then -- 6635
										self:flashSet("检查点 · 车已落窝", 1) -- 6639
									else -- 6639
										self:flashSet("检查点 · 车还没到位", 1) -- 6641
									end -- 6641
								else -- 6641
									self:flashSet("检查点", 1) -- 6644
								end -- 6644
							end -- 6644
						end -- 6644
						::__continue1106:: -- 6644
						k = k + 1 -- 6623
					end -- 6623
				end -- 6623
			end -- 6623
			::__continue1103:: -- 6623
			i = i + 1 -- 6616
		end -- 6616
	end -- 6616
	self:checkCarryGate() -- 6650
end -- 6572
function Play.prototype.bottleAimHeld(self, input) -- 6653
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6654
end -- 6653
function Play.prototype.cancelBottleAim(self, input) -- 6658
	self.aimHold = 0 -- 6659
	self.bottleAimX = -1 -- 6660
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6661
end -- 6658
function Play.prototype.bottleOnShelf(self) -- 6664
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6665
end -- 6664
function Play.prototype.canPickUpBottle(self) -- 6668
	local bottle = self.room.bottle -- 6669
	if bottle == nil or not self:bottleOnShelf() then -- 6669
		return false -- 6670
	end -- 6670
	local dx = self.player.x - bottle.x -- 6671
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6672
	local dz = self.player.depth -- 6673
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 6674
end -- 6668
function Play.prototype.stepVillage(self, dt, input) -- 6678
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 6678
		return -- 6680
	end -- 6680
	local p = self.player -- 6682
	local scav = self.room.scavenger -- 6683
	if input.interact.pressed and self:canPickUpBottle() then -- 6683
		self.hasBottle = true -- 6687
		self:flashSet("拾起瓶子", 0.8) -- 6688
	end -- 6688
	if self.hasBottle then -- 6688
		local kbmMouseAim = input:isKbmMode() and input.inside -- 6693
		local rawAimHeld = self:bottleAimHeld(input) -- 6694
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 6695
		if input.bottleCanceled then -- 6695
			self:cancelBottleAim(input) -- 6697
		elseif self.bottleAimCancelLatch then -- 6697
			self.bottleAimCancelLatch = rawAimHeld -- 6699
		elseif rawAimHeld then -- 6699
			self.aimHold = self.aimHold + dt -- 6701
			if self.aimHold > 1.2 then -- 6701
				self.aimHold = 1.2 -- 6703
			end -- 6703
			local cached = self:bottleEnd() -- 6707
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 6707
				local bx = self.room.basinX -- 6710
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 6711
				if dBasin <= 38 then -- 6711
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 6713
				end -- 6713
			end -- 6713
			self.bottleAimX = cached.x -- 6716
			self.bottleAimY = cached.y -- 6717
			self.bottleAimDepth = cached.depth -- 6718
			self.bottleAimHitBasin = cached.hitBasin -- 6719
		else -- 6719
			if rawAimReleased then -- 6719
				if self.aimHold < 0.12 then -- 6719
					self:flashSet( -- 6723
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 6724
						0.9 -- 6727
					) -- 6727
				else -- 6727
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 6730
					self:throwBottle(____end) -- 6733
				end -- 6733
			end -- 6733
			self:cancelBottleAim() -- 6736
		end -- 6736
	else -- 6736
		self.aimHold = 0 -- 6739
		self.bottleAimX = -1 -- 6740
		self.bottleAimCancelLatch = false -- 6741
	end -- 6741
	local fly = self.bottleFly -- 6746
	if fly ~= nil then -- 6746
		fly.t = fly.t + dt -- 6748
		fly.x = fly.x0 + fly.vx * fly.t -- 6749
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 6750
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 6751
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 6751
			self:landBottle(fly) -- 6753
		end -- 6753
	end -- 6753
	if self.bottleLandT > 0 then -- 6753
		self.bottleLandT = self.bottleLandT - dt -- 6757
	end -- 6757
	if scav ~= nil then -- 6757
		self:stepScav(dt, scav) -- 6761
	end -- 6761
	local line = self.room.passLine -- 6764
	if line ~= nil and not self.passed and p.x >= line then -- 6764
		self.passed = true -- 6766
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 6767
	end -- 6767
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 6770
	if underTable then -- 6770
		self.footHintT = self.footHintT - 1 -- 6772
		if self.footHintT <= 0 then -- 6772
			self.footHintT = 90 -- 6774
			local sdx = self.scavX - p.x -- 6775
			local sdz = self.scavDepth - p.depth -- 6776
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 6777
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 6778
			local heard = self.scavState == "chase" or near and not walkingAway -- 6779
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 6780
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 6781
		end -- 6781
	else -- 6781
		self.footHintT = 0 -- 6784
	end -- 6784
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 6784
		self.ditchHinted = true -- 6788
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 6789
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 6790
	end -- 6790
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 6793
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 6793
		self:requestRoom("forest", "蹲下钻过暗渠") -- 6796
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 6797
	end -- 6797
end -- 6678
function Play.prototype.bottleEnd(self) -- 6802
	if self.bottleMapper ~= nil then -- 6802
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 6804
		hit.x = math.max( -- 6805
			self.room.minX + 12, -- 6805
			math.min(self.room.maxX - 12, hit.x) -- 6805
		) -- 6805
		return hit -- 6806
	end -- 6806
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6808
	local clampedX = math.max( -- 6811
		self.room.minX + 12, -- 6811
		math.min(self.room.maxX - 12, aim.x) -- 6811
	) -- 6811
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 6812
	return {x = clampedX, y = g, depth = 0} -- 6813
end -- 6802
function Play.prototype.throwBottle(self, ____end) -- 6817
	local tx = ____end.x -- 6818
	local ty = ____end.y -- 6819
	local p = self.player -- 6820
	local dir = tx >= p.x and 1 or -1 -- 6822
	p.facing = dir -- 6823
	local x0 = p.x + dir * 10 -- 6824
	local y0 = p.y + p.h * 0.7 -- 6825
	self.bottleTargetX = tx -- 6826
	self.bottleTargetY = ty -- 6827
	self.bottleSurfaceY = ty -- 6828
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 6829
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 6830
	self.bottleFly = { -- 6831
		x = x0, -- 6831
		y = y0, -- 6831
		x0 = x0, -- 6831
		y0 = y0, -- 6831
		vx = vx, -- 6831
		vy = vy, -- 6831
		t = 0, -- 6831
		startDepth = p.depth, -- 6831
		target = ____end -- 6831
	} -- 6831
	self.hasBottle = false -- 6832
	self:flashSet("投出", 0.4) -- 6833
	self:emit( -- 6834
		"bottleThrown", -- 6834
		{ -- 6834
			fromX = x0, -- 6835
			fromY = y0, -- 6836
			targetX = tx, -- 6837
			targetY = ty, -- 6838
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 6839
		} -- 6839
	) -- 6839
end -- 6817
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 6844
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 6844
		return "soft" -- 6846
	end -- 6846
	local ____hitBasin_187 = hitBasin -- 6848
	if ____hitBasin_187 == nil then -- 6848
		____hitBasin_187 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 6848
	end -- 6848
	if ____hitBasin_187 then -- 6848
		return "iron" -- 6849
	end -- 6849
	return "brick" -- 6851
end -- 6844
function Play.prototype.landBottle(self, fly) -- 6855
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 6856
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 6857
	local s = self.room.scavenger -- 6858
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 6859
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 6860
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 6861
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 6862
	self.bottleFly = nil -- 6863
	self.bottleTargetX = -1 -- 6864
	self.bottleTargetY = 0 -- 6865
	self.bottleSurfaceY = -1 -- 6866
	self.bottleLandX = x -- 6867
	self.bottleLandY = y -- 6868
	self.bottleLandDepth = fly.target.depth -- 6869
	self.bottleLandSurface = surface -- 6870
	self.bottleLandT = 0.9 -- 6871
	self:emit("bottleLanded", { -- 6872
		x = x, -- 6873
		y = y, -- 6874
		surface = surface, -- 6875
		heard = heard, -- 6876
		resonance = surface == "iron", -- 6877
		stallTicks = heard and stallTicks or 0, -- 6878
		scavState = self.scavState -- 6879
	}) -- 6879
	self:hearBottle(x, surface, fly.target.depth) -- 6881
end -- 6855
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 6885
	if surface == nil then -- 6885
		surface = "brick" -- 6885
	end -- 6885
	if landDepth == nil then -- 6885
		landDepth = SCAVENGER_DEPTH -- 6885
	end -- 6885
	local s = self.room.scavenger -- 6886
	if s == nil then -- 6886
		return -- 6888
	end -- 6888
	if surface == "soft" then -- 6888
		self:flashSet("落在软土 · 没出声", 0.8) -- 6891
		return -- 6892
	end -- 6892
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 6894
	if math.abs(x - self.scavX) > effRange then -- 6894
		self:flashSet("落地 · 他没听见", 0.6) -- 6896
		return -- 6897
	end -- 6897
	self.scavChase = false -- 6900
	self.scavSee = 0 -- 6901
	self.scavVx = 0 -- 6902
	self.scavDepthSpeed = 0 -- 6903
	self.scavState = "turn" -- 6904
	self.scavT = s.hearTicks -- 6905
	resetNavState(self.scavNav) -- 6906
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 6907
	if math.abs(self.scavTargetX - self.scavX) > 2 then -- 6907
		self.scavDir = self.scavTargetX >= self.scavX and 1 or -1 -- 6909
	end -- 6909
	local road = self.room.depth -- 6912
	local minD = road ~= nil and road.min + 12 or -40 -- 6913
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 6914
	self.scavTargetDepth = surface == "iron" and math.max( -- 6915
		minD, -- 6916
		math.min(maxD, 14) -- 6916
	) or math.max( -- 6916
		minD, -- 6917
		math.min(maxD, landDepth) -- 6917
	) -- 6917
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 6918
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 6919
end -- 6885
function Play.prototype.stepScav(self, dt, s) -- 6923
	if self.scavState == "chase" then -- 6923
		return -- 6926
	end -- 6926
	self.scavVx = 0 -- 6928
	self.scavDepthSpeed = 0 -- 6929
	if self.scavState == "turn" then -- 6929
		self.scavT = self.scavT - 1 -- 6931
		if self.scavT <= 0 then -- 6931
			self.scavState = "walk" -- 6933
			resetNavState(self.scavNav) -- 6934
		end -- 6934
		return -- 6936
	end -- 6936
	if self.scavState == "walk" then -- 6936
		local moved = self:moveNpcOnPlane( -- 6939
			self.scavX, -- 6939
			self.scavDepth, -- 6939
			self.scavTargetX, -- 6939
			self.scavTargetDepth, -- 6939
			s.approachSpeed, -- 6939
			dt, -- 6939
			14, -- 6939
			9, -- 6939
			s.h, -- 6939
			self.scavNav -- 6939
		) -- 6939
		self.scavX = moved.x -- 6940
		self.scavDepth = moved.depth -- 6941
		self.scavVx = moved.vx -- 6942
		self.scavDepthSpeed = moved.depthSpeed -- 6943
		if moved.movedDirX ~= 0 then -- 6943
			self.scavDir = moved.movedDirX -- 6945
		end -- 6945
		if moved.arrived or moved.blockedHold then -- 6945
			self.scavState = "stall" -- 6948
			self.scavT = s.stallTicks + self.scavStallBonus -- 6949
			self.scavStallBonus = 0 -- 6950
			self.scavVx = 0 -- 6951
			self.scavDepthSpeed = 0 -- 6952
			resetNavState(self.scavNav) -- 6953
			return -- 6954
		end -- 6954
		return -- 6956
	end -- 6956
	if self.scavState == "stall" then -- 6956
		self.scavT = self.scavT - 1 -- 6959
		if self.scavT <= 0 then -- 6959
			self.scavState = "back" -- 6961
			resetNavState(self.scavNav) -- 6962
		end -- 6962
		return -- 6964
	end -- 6964
	if self.scavState == "back" then -- 6964
		local homeX = math.max( -- 6967
			s.x0, -- 6967
			math.min(s.x1, self.scavX) -- 6967
		) -- 6967
		local moved = self:moveNpcOnPlane( -- 6968
			self.scavX, -- 6968
			self.scavDepth, -- 6968
			homeX, -- 6968
			SCAVENGER_DEPTH, -- 6968
			s.approachSpeed, -- 6968
			dt, -- 6968
			14, -- 6968
			9, -- 6968
			s.h, -- 6968
			self.scavNav -- 6968
		) -- 6968
		self.scavX = moved.x -- 6969
		self.scavDepth = moved.depth -- 6970
		self.scavVx = moved.vx -- 6971
		self.scavDepthSpeed = moved.depthSpeed -- 6972
		if moved.movedDirX ~= 0 then -- 6972
			self.scavDir = moved.movedDirX -- 6974
		end -- 6974
		if moved.arrived or moved.blockedHold then -- 6974
			if moved.arrived then -- 6974
				self.scavDepth = SCAVENGER_DEPTH -- 6978
			end -- 6978
			self.scavState = "patrol" -- 6980
			resetNavState(self.scavNav) -- 6981
			return -- 6982
		end -- 6982
		return -- 6984
	end -- 6984
	local world = self:npcNavWorld(false) -- 6986
	local prevX = self.scavX -- 6987
	local prevD = self.scavDepth -- 6988
	local resX = moveNpcX( -- 6989
		world, -- 6989
		self.scavX, -- 6989
		0, -- 6989
		self.scavDepth, -- 6989
		28, -- 6989
		s.h, -- 6989
		9, -- 6989
		self.scavDir * s.patrolSpeed * dt -- 6989
	) -- 6989
	self.scavX = resX.x -- 6990
	if resX.blocked or self.scavX >= s.x1 then -- 6990
		if self.scavX > s.x1 then -- 6990
			self.scavX = s.x1 -- 6992
		end -- 6992
		self.scavDir = -1 -- 6993
	elseif self.scavX <= s.x0 then -- 6993
		self.scavX = s.x0 -- 6995
		self.scavDir = 1 -- 6996
	end -- 6996
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 6998
	if math.abs(depthBack) > 0.5 then -- 6998
		local maxD = s.patrolSpeed * 0.6 * dt -- 7000
		local resD = moveNpcDepth( -- 7001
			world, -- 7001
			self.scavX, -- 7001
			0, -- 7001
			self.scavDepth, -- 7001
			28, -- 7001
			s.h, -- 7001
			9, -- 7001
			math.max( -- 7001
				-maxD, -- 7001
				math.min(maxD, depthBack) -- 7001
			), -- 7001
			9 -- 7001
		) -- 7001
		self.scavDepth = resD.depth -- 7002
	end -- 7002
	self.scavVx = dt > 0 and (self.scavX - prevX) / dt or 0 -- 7004
	self.scavDepthSpeed = dt > 0 and (self.scavDepth - prevD) / dt or 0 -- 7005
end -- 6923
function Play.prototype.stepCart(self, dt, input) -- 7012
	local p = self.player -- 7013
	local c = self.room.cart -- 7014
	if self.gripping then -- 7014
		if not input.interact.held then -- 7014
			self.gripping = false -- 7018
			self:flashSet("松开车把", 0.4) -- 7019
			return -- 7020
		end -- 7020
	else -- 7020
		if not input.interact.pressed then -- 7020
			return -- 7024
		end -- 7024
		if not self:cartHandleInReach(p) then -- 7024
			return -- 7027
		end -- 7027
		local track = c.depth or 0 -- 7029
		if self:limitDepth(p, track) ~= track then -- 7029
			return -- 7031
		end -- 7031
		p.depth = track -- 7033
		p.depthSpeed = 0 -- 7034
		self.gripping = true -- 7035
		self:flashSet("握住车把", 0.4) -- 7036
		return -- 7037
	end -- 7037
	if self.cartDocked then -- 7037
		return -- 7041
	end -- 7041
	local dir = input.moveX -- 7043
	if dir == 0 then -- 7043
		return -- 7045
	end -- 7045
	local lo = math.min(c.startX, c.endX) -- 7047
	local hi = math.max(c.startX, c.endX) -- 7048
	local next = self.cartAxle + dir * CART_SPEED * dt -- 7049
	if next < lo then -- 7049
		next = lo -- 7051
	end -- 7051
	if next > hi then -- 7051
		next = hi -- 7054
	end -- 7054
	local delta = next - self.cartAxle -- 7056
	if delta == 0 then -- 7056
		return -- 7058
	end -- 7058
	self.cartAxle = next -- 7060
	p.x = p.x + delta -- 7061
	p.facing = dir > 0 and 1 or -1 -- 7062
	self:slideX(p, 0) -- 7063
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 7063
		self.gripping = false -- 7065
		self:flashSet("跟不上了，脱手", 0.6) -- 7066
		return -- 7067
	end -- 7067
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 7067
		self.cartDocked = true -- 7070
		self.gripping = false -- 7071
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 7072
		self:flashSet("车轮落窝", 1.2) -- 7073
		if self.room.key == "outside" then -- 7073
			self:finishOutsideCart() -- 7075
		end -- 7075
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 7075
		self:flashSet("车轮回到起点", 0.5) -- 7078
	end -- 7078
end -- 7012
function Play.prototype.requestRoom(self, key, reason) -- 7086
	if self.wantRoom ~= "" then -- 7086
		return -- 7090
	end -- 7090
	self.wantRoom = key -- 7092
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 7093
end -- 7086
function Play.prototype.checkCarryGate(self) -- 7100
	if self.room.key == "checkpoint" then -- 7100
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 7100
			self.carryCartAxle = self.cartAxle -- 7103
			self.carryCartDocked = self.cartDocked -- 7104
			self:requestRoom("gate", "检查站出口") -- 7105
			self:flashSet("出检查站 · 城门", 1.2) -- 7106
		end -- 7106
		return -- 7108
	end -- 7108
	if self.room.key == "outside" then -- 7108
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 7108
			self.checkpoint = 380 -- 7113
			self.checkpointCartAxle = self.cartAxle -- 7114
			self:flashSet("检查点 · 车已落窝", 1) -- 7115
		end -- 7115
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 7115
			self.carryCartAxle = self.cartAxle -- 7120
			self.carryCartDocked = self.cartDocked -- 7121
			self:requestRoom("village", "墙根走完") -- 7122
			self:flashSet("墙根走完 · 进村口", 1.2) -- 7123
		end -- 7123
	end -- 7123
end -- 7100
function Play.prototype.aimAt(self, wx, wy) -- 7130
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 7131
	self.aimX = s.x -- 7132
	self.aimY = s.y -- 7133
end -- 7130
function Play.prototype.shoot(self, a) -- 7136
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 7136
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 7138
		return -- 7139
	end -- 7139
	local ox = a.x + a.facing * 8 -- 7141
	local muzzleY = a.y + a.h * 0.72 -- 7142
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 7143
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7145
	local dx = aim.x - ox -- 7148
	local dy = aim.y - oy -- 7149
	local len = math.sqrt(dx * dx + dy * dy) -- 7150
	if len < 0.001 then -- 7150
		dx = a.facing -- 7152
		dy = 0 -- 7153
	else -- 7153
		dx = dx / len -- 7155
		dy = dy / len -- 7156
	end -- 7156
	if dx ~= 0 then -- 7156
		a.facing = dx > 0 and 1 or -1 -- 7159
	end -- 7159
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 7162
	local hitEnemy = self:raycastEnemies(ray) -- 7163
	local tEnemy = hitEnemy.t -- 7164
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 7165
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 7166
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 7167
	local tWall = solid.t -- 7168
	local rawEffect = self:consumeReloadEffect() -- 7170
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 7171
	local reloadEffect = rawEffect -- 7172
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 7174
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 7175
	self.trace = { -- 7177
		x0 = ox, -- 7177
		y0 = oy, -- 7177
		x1 = ox + dx * t, -- 7177
		y1 = oy + dy * t, -- 7177
		hit = hit -- 7177
	} -- 7177
	self.traceT = 0.12 -- 7178
	self:applyFireDanger(ox) -- 7179
	local killed = false -- 7180
	if hit then -- 7180
		local i = hitEnemy.index -- 7182
		local e = self.enemies[i + 1] -- 7183
		local impactY = oy + dy * tEnemy -- 7184
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 7185
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 7186
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 7186
			local pushRank = self:talentRank("push_force") -- 7188
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 7189
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 7190
			e.hitT = 0.3 -- 7191
			if reloadEffect == "push" then -- 7191
				local kb = 46 + 24 * pushRank -- 7193
				self:applyEnemyKnockback(e, a.facing * kb, false) -- 7194
				if pushRank > 0 then -- 7194
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7196
				end -- 7196
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7198
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 7199
			else -- 7199
				self:flashSet( -- 7201
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 7201
					0.8 -- 7201
				) -- 7201
			end -- 7201
			self:emit("shotResolved", { -- 7203
				hit = true, -- 7204
				enemyIndex = i, -- 7204
				enemyX = e.x, -- 7204
				aimX = aim.x, -- 7204
				aimY = aim.y, -- 7204
				impactX = ox + dx * t, -- 7205
				impactY = oy + dy * t, -- 7205
				shield = true -- 7205
			}) -- 7205
			self:beginReload() -- 7207
			return -- 7208
		end -- 7208
		e.alive = false -- 7210
		e.hitT = 0.4 -- 7211
		killed = true -- 7212
		self:flashSet("命中", 0.6) -- 7213
		self:dropFor(e) -- 7214
		local lpRank = self:talentRank("lantern_pierce") -- 7215
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 7215
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 7217
			self:blindNearby(e, blindRadius, i) -- 7218
		end -- 7218
		if reloadEffect == "push" then -- 7218
			local pushRank = self:talentRank("push_force") -- 7221
			self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 7222
			if pushRank > 0 then -- 7222
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7224
			end -- 7224
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7226
		elseif reloadEffect == "echo" then -- 7226
			local echoRank = self:talentRank("echo_wide") -- 7228
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 7229
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 7230
		elseif reloadEffect == "light" then -- 7230
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 7232
		end -- 7232
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 7232
		self:damageProp(solid.box, 1) -- 7235
	else -- 7235
		self:flashSet("打空", 0.35) -- 7237
	end -- 7237
	if self.isCampaign or self:isCityExplore() then -- 7237
		self:beginReload() -- 7240
	end -- 7240
	self:emit("shotResolved", { -- 7242
		hit = hit, -- 7243
		enemyIndex = hit and hitEnemy.index or -1, -- 7244
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 7245
		aimX = aim.x, -- 7246
		aimY = aim.y, -- 7247
		impactX = ox + dx * t, -- 7248
		impactY = oy + dy * t -- 7249
	}) -- 7249
end -- 7136
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 7254
	local i = 0 -- 7255
	do -- 7255
		i = 0 -- 7256
		while i < #self.enemies do -- 7256
			do -- 7256
				if i == skipIndex then -- 7256
					goto __continue1218 -- 7258
				end -- 7258
				local e = self.enemies[i + 1] -- 7260
				if not e.alive or math.abs(e.x - center.x) > radius then -- 7260
					goto __continue1218 -- 7262
				end -- 7262
				e.warnT = 0 -- 7264
				e.attackPhase = "none" -- 7265
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 7266
				local pushDir = e.x >= center.x and 1 or -1 -- 7267
				self:applyEnemyKnockback(e, pushDir * 22, false) -- 7268
			end -- 7268
			::__continue1218:: -- 7268
			i = i + 1 -- 7256
		end -- 7256
	end -- 7256
end -- 7254
function Play.prototype.applyFireDanger(self, shotX) -- 7273
	local ____temp_193 = self.isCampaign and self.run.joined -- 7274
	if ____temp_193 then -- 7274
		local ____opt_188 = self.room.campaign -- 7274
		local ____temp_192 = (____opt_188 and ____opt_188.chapter) == "S" -- 7275
		if not ____temp_192 then -- 7275
			local ____opt_190 = self.room.campaign -- 7275
			____temp_192 = (____opt_190 and ____opt_190.chapter) == "C" -- 7275
		end -- 7275
		____temp_193 = ____temp_192 -- 7274
	end -- 7274
	local isStorySc = ____temp_193 or self:isCityExplore() and self.run.joined -- 7274
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 7274
		return -- 7278
	end -- 7278
	local dangerX = shotX -- 7280
	local best = -1 -- 7281
	local bestD = 1000000000 -- 7282
	local i = 0 -- 7283
	do -- 7283
		i = 0 -- 7284
		while i < #self.enemies do -- 7284
			do -- 7284
				local e = self.enemies[i + 1] -- 7285
				if not e.alive then -- 7285
					goto __continue1224 -- 7287
				end -- 7287
				local d = math.abs(e.x - self.partner.x) -- 7289
				if d < bestD then -- 7289
					bestD = d -- 7291
					best = i -- 7292
				end -- 7292
			end -- 7292
			::__continue1224:: -- 7292
			i = i + 1 -- 7284
		end -- 7284
	end -- 7284
	if best >= 0 then -- 7284
		dangerX = self.enemies[best + 1].x -- 7296
	end -- 7296
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 7296
		return -- 7300
	end -- 7300
	local exposed = self:childExposed(dangerX) -- 7302
	local before = self.escort.fear -- 7303
	local dangerId = self.nextDangerId -- 7304
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 7305
	self.nextDangerId = self.nextDangerId + 1 -- 7306
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 7307
	if after > before then -- 7307
		self:flashSet( -- 7309
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 7309
			1 -- 7309
		) -- 7309
	elseif not exposed then -- 7309
		self:flashSet("枪声没够到她", 0.5) -- 7311
	end -- 7311
end -- 7273
function Play.prototype.childExposed(self, dangerX) -- 7316
	local c = self.partner -- 7317
	if not c.alive then -- 7317
		return false -- 7319
	end -- 7319
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 7319
		self.boxes, -- 7322
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 7322
	) then -- 7322
		return false -- 7323
	end -- 7323
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 7323
		return false -- 7326
	end -- 7326
	local toDanger = dangerX - c.x -- 7328
	local toPlayer = self.player.x - c.x -- 7329
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 7329
		return false -- 7332
	end -- 7332
	return true -- 7334
end -- 7316
function Play.prototype.raycastEnemies(self, ray) -- 7338
	local best = -1 -- 7339
	local bestI = -1 -- 7340
	do -- 7340
		local i = 0 -- 7341
		while i < #self.enemies do -- 7341
			do -- 7341
				local e = self.enemies[i + 1] -- 7342
				if not e.alive then -- 7342
					goto __continue1239 -- 7344
				end -- 7344
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 7346
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 7347
				if t >= 0 and (best < 0 or t < best) then -- 7347
					best = t -- 7349
					bestI = i -- 7350
				end -- 7350
			end -- 7350
			::__continue1239:: -- 7350
			i = i + 1 -- 7341
		end -- 7341
	end -- 7341
	return {t = best, index = bestI} -- 7353
end -- 7338
function Play.prototype.raycastWorld(self, ray) -- 7356
	return self:raycastSolid(ray).t -- 7357
end -- 7356
function Play.prototype.raycastSolid(self, ray) -- 7361
	local best = -1 -- 7362
	local bestBox = nil -- 7363
	for ____, box in ipairs(self.boxes) do -- 7364
		do -- 7364
			if box.broken == true or box.hidden == true then -- 7364
				goto __continue1244 -- 7366
			end -- 7366
			local t = hitBox(ray, box) -- 7371
			if t > 2 and (best < 0 or t < best) then -- 7371
				best = t -- 7374
				bestBox = box -- 7375
			end -- 7375
		end -- 7375
		::__continue1244:: -- 7375
	end -- 7375
	if ray.dy < 0 then -- 7375
		local t = -ray.y / ray.dy -- 7379
		if t >= 0 and (best < 0 or t < best) then -- 7379
			best = t -- 7381
			bestBox = nil -- 7382
		end -- 7382
	end -- 7382
	return {t = best, box = bestBox} -- 7385
end -- 7361
function Play.prototype.dropFor(self, e) -- 7389
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 7389
		return -- 7391
	end -- 7391
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 7391
		return -- 7394
	end -- 7394
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 7396
	local ____self_pickups_194 = self.pickups -- 7396
	____self_pickups_194[#____self_pickups_194 + 1] = { -- 7397
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 7398
		kind = e.drop, -- 7398
		x = e.x, -- 7398
		y = e.y, -- 7398
		depth = e.depth, -- 7399
		label = label .. " ×1" -- 7399
	} -- 7399
	self:log("掉落 " .. label) -- 7401
end -- 7389
function Play.prototype.damageProp(self, b, amount) -- 7405
	if b.breakable == nil or b.broken == true then -- 7405
		return -- 7407
	end -- 7407
	local ____b_breakable_195, ____hp_196 = b.breakable, "hp" -- 7407
	____b_breakable_195[____hp_196] = ____b_breakable_195[____hp_196] - amount -- 7409
	if b.breakable.hp > 0 then -- 7409
		if b.id ~= nil then -- 7409
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 7412
			state.hp = b.breakable.hp -- 7413
			self.run.props[b.id] = state -- 7414
		end -- 7414
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 7416
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 7417
		return -- 7418
	end -- 7418
	b.broken = true -- 7420
	for ____, other in ipairs(self.boxes) do -- 7421
		if other.id ~= nil and other.id == b.id then -- 7421
			other.broken = true -- 7423
		end -- 7423
	end -- 7423
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 7426
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 7427
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 7428
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 7429
end -- 7405
function Play.prototype.slideDepth(self, a, distance) -- 7433
	a.depth = self:limitDepth(a, a.depth + distance) -- 7434
end -- 7433
function Play.prototype.limitDepth(self, a, target) -- 7437
	local road = self.room.depth -- 7438
	if road == nil or target == a.depth then -- 7438
		return a.depth -- 7440
	end -- 7440
	local next = math.max( -- 7442
		road.min, -- 7442
		math.min(road.max, target) -- 7442
	) -- 7442
	local half = a.w / 2 -- 7443
	for ____, b in ipairs(self.boxes) do -- 7444
		do -- 7444
			local footprint = b.depth -- 7445
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7445
				goto __continue1263 -- 7450
			end -- 7450
			local front = footprint.min - ACTOR_DEPTH_HALF -- 7452
			local back = footprint.max + ACTOR_DEPTH_HALF -- 7453
			if a.depth <= front and next > front then -- 7453
				next = front -- 7455
			elseif a.depth >= back and next < back then -- 7455
				next = back -- 7457
			end -- 7457
		end -- 7457
		::__continue1263:: -- 7457
	end -- 7457
	return next -- 7460
end -- 7437
function Play.prototype.cartLatchBounds(self) -- 7464
	if self.room.key ~= "outside" or self.cartDocked then -- 7464
		return nil -- 7465
	end -- 7465
	local arch = self.room.arch -- 7466
	local halfWidth = self.room.cart.bodyW / 2 -- 7467
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 7468
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 7469
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 7470
end -- 7464
function Play.prototype.slideX(self, a, dx) -- 7474
	local nx = a.x + dx -- 7475
	local half = a.w / 2 -- 7476
	local room = self.room -- 7477
	nx = math.max( -- 7478
		room.minX + half, -- 7478
		math.min(room.maxX - half, nx) -- 7478
	) -- 7478
	local i = 0 -- 7479
	do -- 7479
		i = 0 -- 7480
		while i < #self.boxes do -- 7480
			do -- 7480
				local b = self.boxes[i + 1] -- 7481
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7481
					goto __continue1272 -- 7483
				end -- 7483
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7483
					goto __continue1272 -- 7486
				end -- 7486
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7486
					goto __continue1272 -- 7489
				end -- 7489
				if nx + half > b.x0 and nx - half < b.x1 then -- 7489
					if a.x <= b.x0 then -- 7489
						nx = b.x0 - half -- 7493
					elseif a.x >= b.x1 then -- 7493
						nx = b.x1 + half -- 7495
					else -- 7495
						local canEscapeLeft = b.x0 - half >= room.minX -- 7497
						local canEscapeRight = b.x1 + half <= room.maxX -- 7498
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 7499
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7500
						if not movingOut then -- 7500
							nx = a.x -- 7502
						end -- 7502
					end -- 7502
				end -- 7502
			end -- 7502
			::__continue1272:: -- 7502
			i = i + 1 -- 7480
		end -- 7480
	end -- 7480
	local latch = self:cartLatchBounds() -- 7507
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 7507
		if a.x <= latch.x then -- 7507
			nx = latch.x - half -- 7512
		elseif a.x >= latch.x + latch.width then -- 7512
			nx = latch.x + latch.width + half -- 7514
		else -- 7514
			local canEscapeLeft = latch.x - half >= room.minX -- 7516
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 7517
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 7518
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7519
			if not movingOut then -- 7519
				nx = a.x -- 7521
			end -- 7521
		end -- 7521
	end -- 7521
	a.x = nx -- 7525
end -- 7474
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7529
	local gMul = 1 -- 7530
	if usePlayerFeel == true then -- 7530
		if self.jumpCutActive and a.vy > 80 then -- 7530
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7534
		end -- 7534
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7534
			gMul = 0.8 -- 7537
		elseif not a.onGround and a.vy < -55 then -- 7537
			gMul = 1.24 -- 7539
		end -- 7539
	end -- 7539
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7542
	if a.vy < -900 then -- 7542
		a.vy = -900 -- 7544
	end -- 7544
	local ny = a.y + a.vy * dt -- 7546
	local half = a.w / 2 -- 7547
	if a.vy <= 0 then -- 7547
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7550
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7551
		local ground = self:groundAt( -- 7552
			a.x, -- 7552
			a.y + 0.5 + reach, -- 7552
			half, -- 7552
			a.depth, -- 7552
			crouchRise -- 7552
		) -- 7552
		if ny <= ground then -- 7552
			ny = ground -- 7554
			a.vy = 0 -- 7555
			a.onGround = true -- 7556
		else -- 7556
			a.onGround = false -- 7558
		end -- 7558
	else -- 7558
		a.onGround = false -- 7561
		local i = 0 -- 7562
		do -- 7562
			i = 0 -- 7563
			while i < #self.boxes do -- 7563
				do -- 7563
					local b = self.boxes[i + 1] -- 7564
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7564
						goto __continue1297 -- 7566
					end -- 7566
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7566
						goto __continue1297 -- 7569
					end -- 7569
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 7569
						goto __continue1297 -- 7572
					end -- 7572
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 7572
						ny = b.y0 - a.h -- 7575
						a.vy = 0 -- 7576
					end -- 7576
				end -- 7576
				::__continue1297:: -- 7576
				i = i + 1 -- 7563
			end -- 7563
		end -- 7563
	end -- 7563
	a.y = ny -- 7580
end -- 7529
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 7584
	if depth == nil then -- 7584
		depth = 0 -- 7584
	end -- 7584
	if crouchRise == nil then -- 7584
		crouchRise = 0 -- 7584
	end -- 7584
	local g = -9999 -- 7585
	local i = 0 -- 7586
	do -- 7586
		i = 0 -- 7587
		while i < #self.floors do -- 7587
			local f = self.floors[i + 1] -- 7588
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 7588
				g = f.y1 -- 7591
			end -- 7591
			i = i + 1 -- 7587
		end -- 7587
	end -- 7587
	do -- 7587
		i = 0 -- 7594
		while i < #self.boxes do -- 7594
			do -- 7594
				local b = self.boxes[i + 1] -- 7595
				if b.broken == true or b.hidden == true or b.soft == true then -- 7595
					goto __continue1307 -- 7597
				end -- 7597
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 7599
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 7599
					g = b.y1 -- 7602
				end -- 7602
			end -- 7602
			::__continue1307:: -- 7602
			i = i + 1 -- 7594
		end -- 7594
	end -- 7594
	return g -- 7605
end -- 7584
function Play.prototype.updateCamera(self, dt) -- 7608
	local p = self.player -- 7609
	local tx = p.x + p.facing * 30 -- 7610
	local ty = p.y + CAM_LOOK_UP -- 7611
	local k = math.min(1, CAM_FOLLOW * dt) -- 7612
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 7613
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 7614
end -- 7608
function Play.prototype.clampCamera(self, w, h) -- 7618
	local room = self.room -- 7619
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 7620
	local spanX = room.maxX - room.minX -- 7621
	if spanX <= halfW * 2 then -- 7621
		self.cam.x = (room.minX + room.maxX) / 2 -- 7623
	else -- 7623
		self.cam.x = math.max( -- 7625
			room.minX + halfW, -- 7625
			math.min(room.maxX - halfW, self.cam.x) -- 7625
		) -- 7625
	end -- 7625
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 7628
	local spanY = room.height -- 7629
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 7630
	if spanY <= halfH * 2 then -- 7630
		self.cam.y = camY -- 7632
	else -- 7632
		self.cam.y = math.max( -- 7634
			camY, -- 7634
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 7634
		) -- 7634
	end -- 7634
end -- 7618
function Play.prototype.flashSet(self, text, t) -- 7638
	self.flash = text -- 7639
	self.flashT = t -- 7640
end -- 7638
function Play.prototype.statusText(self) -- 7644
	local p = self.player -- 7645
	local parts = {} -- 7646
	local who = self.childMode and "小满" or "周戍" -- 7647
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 7648
	if self.room.key == "prologue" then -- 7648
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7651
		if self.phase == "prologue-wake" then -- 7651
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 7653
		elseif self.phase == "prologue-shadow" then -- 7653
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 7655
		elseif self.phase == "prologue-escape" then -- 7655
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 7657
		elseif self.phase == "prologue-hide" then -- 7657
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 7659
		elseif self.phase == "prologue-wait" then -- 7659
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 7661
		elseif self.phase == "prologue-give" then -- 7661
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 7663
		else -- 7663
			parts[#parts + 1] = "跟随" -- 7665
		end -- 7665
		if self.paused then -- 7665
			parts[#parts + 1] = "已暂停" -- 7668
		end -- 7668
		return table.concat(parts, " · ") -- 7670
	end -- 7670
	if self.room.key == "street" then -- 7670
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7673
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7674
		if self.paused then -- 7674
			parts[#parts + 1] = "已暂停" -- 7676
		end -- 7676
		return table.concat(parts, " · ") -- 7678
	end -- 7678
	if self.room.key == "gate" then -- 7678
		local ____temp_197 -- 7681
		if self.room.story == nil then -- 7681
			____temp_197 = nil -- 7681
		else -- 7681
			____temp_197 = self.room.story.gate -- 7681
		end -- 7681
		local g = ____temp_197 -- 7681
		if g ~= nil then -- 7681
			parts[#parts + 1] = self:gateLabel() -- 7683
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 7684
				0, -- 7685
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 7685
			))) .. " 秒" -- 7685
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7686
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7687
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 7688
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 7689
			if self.gateFailCount > 0 then -- 7689
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 7691
			end -- 7691
			if self.flash ~= "" then -- 7691
				parts[#parts + 1] = self.flash -- 7694
			end -- 7694
		end -- 7694
		if self.paused then -- 7694
			parts[#parts + 1] = "已暂停" -- 7698
		end -- 7698
		return table.concat(parts, " · ") -- 7700
	end -- 7700
	if self.room.key == "forest" then -- 7700
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7703
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 7704
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 7705
		if self.caughtT > 0 then -- 7705
			parts[#parts + 1] = "复位中" -- 7707
		end -- 7707
		if self.paused then -- 7707
			parts[#parts + 1] = "已暂停" -- 7710
		end -- 7710
		return table.concat(parts, " · ") -- 7712
	end -- 7712
	if self.room.key == "tower" then -- 7712
		if self.phase == "tower-wait" then -- 7712
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 7716
		elseif self.phase == "tower-knock" then -- 7716
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 7718
		elseif self.phase == "tower-enter" then -- 7718
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 7720
		elseif self.phase == "tower-desk" then -- 7720
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 7722
		elseif self.phase == "tower-given" then -- 7722
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 7724
		else -- 7724
			parts[#parts + 1] = "片尾" -- 7726
		end -- 7726
		if self.paused then -- 7726
			parts[#parts + 1] = "已暂停" -- 7729
		end -- 7729
		return table.concat(parts, " · ") -- 7731
	end -- 7731
	if self.room.key == "village" then -- 7731
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7734
		if self.hasBottle then -- 7734
			parts[#parts + 1] = "有瓶" -- 7736
		elseif self.bottleFly ~= nil then -- 7736
			parts[#parts + 1] = "瓶在飞" -- 7738
		else -- 7738
			parts[#parts + 1] = "空手" -- 7740
		end -- 7740
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 7742
		if self.scavChase then -- 7742
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 7744
		end -- 7744
		if self.passed then -- 7744
			parts[#parts + 1] = "已过通行线" -- 7747
		end -- 7747
		if self.paused then -- 7747
			parts[#parts + 1] = "已暂停" -- 7750
		end -- 7750
		return table.concat(parts, " · ") -- 7752
	end -- 7752
	local isChild = self.childMode -- 7755
	if isChild then -- 7755
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7757
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 7758
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7759
	else -- 7759
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 7761
		if p.rollT > 0 then -- 7761
			parts[#parts + 1] = "翻滚中" -- 7763
		end -- 7763
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7765
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7766
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 7767
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 7768
	end -- 7768
	if self.checkpoint >= 0 then -- 7768
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 7771
	end -- 7771
	if self.paused then -- 7771
		parts[#parts + 1] = "已暂停" -- 7774
	end -- 7774
	return table.concat(parts, " · ") -- 7776
end -- 7644
function Play.prototype.aliveEnemies(self) -- 7780
	local n = 0 -- 7781
	local i = 0 -- 7782
	do -- 7782
		i = 0 -- 7783
		while i < #self.enemies do -- 7783
			if self.enemies[i + 1].alive then -- 7783
				n = n + 1 -- 7785
			end -- 7785
			i = i + 1 -- 7783
		end -- 7783
	end -- 7783
	return n -- 7788
end -- 7780
function Play.prototype.threatened(self) -- 7793
	do -- 7793
		local i = 0 -- 7794
		while i < #self.enemies do -- 7794
			local e = self.enemies[i + 1] -- 7795
			if e.alive and e.warnT > 0 then -- 7795
				return true -- 7797
			end -- 7797
			i = i + 1 -- 7794
		end -- 7794
	end -- 7794
	return false -- 7800
end -- 7793
function Play.prototype.gateSecondsLeft(self) -- 7803
	local ____temp_198 -- 7804
	if self.room.story == nil then -- 7804
		____temp_198 = nil -- 7804
	else -- 7804
		____temp_198 = self.room.story.gate -- 7804
	end -- 7804
	local g = ____temp_198 -- 7804
	if g == nil then -- 7804
		return 0 -- 7806
	end -- 7806
	return math.max( -- 7808
		0, -- 7808
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 7808
	) -- 7808
end -- 7803
function Play.prototype.gateLabel(self) -- 7811
	if self.phase == "gate-idle" then -- 7811
		return "待就位" -- 7813
	end -- 7813
	if self.phase == "gate-hold" then -- 7813
		return "守点中" -- 7816
	end -- 7816
	if self.phase == "gate-send" then -- 7816
		return "送别" -- 7819
	end -- 7819
	if self.phase == "gate-farewell" then -- 7819
		return "嘱咐 " .. tostring(self.phaseTick) -- 7822
	end -- 7822
	if self.phase == "gate-count" then -- 7822
		return "数数 " .. tostring(self.countTick) -- 7825
	end -- 7825
	return "她走" -- 7827
end -- 7811
function Play.prototype.dogLabel(self) -- 7831
	if self.dogState == "ear" then -- 7831
		return "转耳" -- 7833
	end -- 7833
	if self.dogState == "chase" then -- 7833
		return "追" -- 7836
	end -- 7836
	if self.dogState == "sniff" then -- 7836
		return "停" -- 7839
	end -- 7839
	if self.dogState == "back" then -- 7839
		return "回线" -- 7842
	end -- 7842
	return "巡逻" -- 7844
end -- 7831
function Play.prototype.doorXOf(self) -- 7847
	local ____temp_199 -- 7848
	if self.room.story == nil then -- 7848
		____temp_199 = nil -- 7848
	else -- 7848
		____temp_199 = self.room.story.tower -- 7848
	end -- 7848
	local t = ____temp_199 -- 7848
	return t == nil and 0 or t.doorX -- 7849
end -- 7847
function Play.prototype.scavLabel(self) -- 7853
	if self.scavState == "chase" then -- 7853
		return "追" -- 7855
	end -- 7855
	if self.scavState == "turn" then -- 7855
		return "转头" -- 7858
	end -- 7858
	if self.scavState == "walk" then -- 7858
		return "赶来" -- 7861
	end -- 7861
	if self.scavState == "stall" then -- 7861
		return "停住" -- 7864
	end -- 7864
	if self.scavState == "back" then -- 7864
		return "回位" -- 7867
	end -- 7867
	return "巡逻" -- 7869
end -- 7853
function Play.prototype.hintText(self) -- 7873
	if self.paused then -- 7873
		return "Esc 继续 · R 重置" -- 7875
	end -- 7875
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 7875
		if self:threatened() then -- 7875
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 7881
		end -- 7881
		if self.coverHug then -- 7881
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 7884
		end -- 7884
		if self.coverNear then -- 7884
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 7887
		end -- 7887
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 7889
	end -- 7889
	if self.flash ~= "" then -- 7889
		return self.flash -- 7892
	end -- 7892
	if self.room.key == "prologue" then -- 7892
		if self.phase == "prologue-wake" then -- 7892
			return "父亲在门外唤 · 小满睁眼" -- 7896
		end -- 7896
		if self.phase == "prologue-shadow" then -- 7896
			return "墙上两道人影 · 碗滚到脚边" -- 7899
		end -- 7899
		if self.phase == "prologue-escape" then -- 7899
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 7902
		end -- 7902
		if self.phase == "prologue-hide" then -- 7902
			return "柜门合上 · 屏住呼吸" -- 7905
		end -- 7905
		if self.phase == "prologue-wait" then -- 7905
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 7908
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 7909
		end -- 7909
		if self.phase == "prologue-give" then -- 7909
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 7912
		end -- 7912
		return "她跟着你了 · 两人一起走到门口 680" -- 7914
	end -- 7914
	if self.room.key == "street" then -- 7914
		if self:aliveEnemies() > 0 then -- 7914
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 7918
		end -- 7918
		return "清完了 · 两人一起走到右边检查站入口 900" -- 7920
	end -- 7920
	if self.room.key == "gate" then -- 7920
		local ____temp_200 -- 7923
		if self.room.story == nil then -- 7923
			____temp_200 = nil -- 7923
		else -- 7923
			____temp_200 = self.room.story.gate -- 7923
		end -- 7923
		local g = ____temp_200 -- 7923
		if g ~= nil then -- 7923
			if self.phase == "gate-idle" then -- 7923
				if self.gateNeedConfirm then -- 7923
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 7927
				end -- 7927
				if self:isGatePartnerReady() then -- 7927
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 7932
				end -- 7932
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 7936
			end -- 7936
			if self.phase == "gate-hold" then -- 7936
				if self.coveredFlash > 0 then -- 7936
					return "掩体挡下了这一枪 · 别露头" -- 7940
				end -- 7940
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 7942
			end -- 7942
			if self.phase == "gate-send" then -- 7942
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 7945
			end -- 7945
			if self.phase == "gate-farewell" then -- 7945
				return "城门送别 · 嘱咐她慢慢数到二十" -- 7948
			end -- 7948
			if self.phase == "gate-count" then -- 7948
				if self.countTick >= ____exports.GATE_COUNT_END then -- 7948
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 7952
				end -- 7952
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 7954
			end -- 7954
			return "她自己走 · 向右走出城门" -- 7956
		end -- 7956
	end -- 7956
	if self.room.key == "forest" then -- 7956
		if self.dogState == "chase" then -- 7956
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 7961
		end -- 7961
		if self.dogState == "ear" then -- 7961
			return "狗转耳朵了 · 停下或蹲下别出声" -- 7964
		end -- 7964
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 7966
	end -- 7966
	if self.room.key == "tower" then -- 7966
		if self.phase == "tower-wait" then -- 7966
			return "走到门前 445 点一次 E 敲两下" -- 7970
		end -- 7970
		if self.phase == "tower-knock" then -- 7970
			return "敲两下 · 等门开" -- 7973
		end -- 7973
		if self.phase == "tower-given" then -- 7973
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 7976
		end -- 7976
		return "片尾 · 点 E 再玩一次，回到序章" -- 7978
	end -- 7978
	if self.room.key == "village" then -- 7978
		if self.bottleFly ~= nil then -- 7978
			return "等瓶子落地 · 触地才发声" -- 7982
		end -- 7982
		if self.hasBottle then -- 7982
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 7985
		end -- 7985
		if self.passed then -- 7985
			return "右侧暗渠口 · 蹲下向后墙走" -- 7988
		end -- 7988
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 7990
	end -- 7990
	if self.room.key == "outside" then -- 7990
		if self.focusCart then -- 7990
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 7994
		end -- 7994
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 7996
	end -- 7996
	if self.escort.state == "frozen" then -- 7996
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 7996
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 8000
		end -- 8000
		return "小满吓住了 · 走过去，靠近再点 E" -- 8002
	end -- 8002
	if self.escort.state == "calming" then -- 8002
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 8005
	end -- 8005
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 8007
end -- 7873
__TS__SetDescriptor( -- 7873
	Play.prototype, -- 7873
	"paused", -- 7873
	{ -- 7873
		get = function(self) -- 7873
			return self.isPaused -- 805
		end, -- 805
		set = function(self, value) -- 805
			self.isPaused = value -- 807
			if value then -- 807
				self.jumpBufT = 0 -- 808
			end -- 808
		end -- 808
	}, -- 808
	true -- 808
) -- 808
return ____exports -- 808