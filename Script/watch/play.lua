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
function makeActor(room, index) -- 8032
	local sp = room.spawns -- 8033
	if index < 0 or index >= #sp then -- 8033
		return { -- 8035
			x = 0, -- 8035
			y = 0, -- 8035
			depth = 0, -- 8035
			depthSpeed = 0, -- 8035
			vx = 0, -- 8035
			vy = 0, -- 8035
			w = CHILD_W, -- 8035
			h = CHILD_H, -- 8035
			onGround = true, -- 8035
			facing = 1, -- 8035
			crouch = false, -- 8035
			rollT = 0, -- 8035
			covered = false, -- 8035
			alive = false -- 8035
		} -- 8035
	end -- 8035
	local s = sp[index + 1] -- 8037
	local child = s.h < SOLDIER_H -- 8038
	local ground = room.depth -- 8039
	local depth = ground == nil and 0 or math.max( -- 8040
		ground.min, -- 8040
		math.min(ground.max, s.depth or 0) -- 8040
	) -- 8040
	return { -- 8041
		x = s.x, -- 8042
		y = s.y, -- 8042
		depth = depth, -- 8042
		depthSpeed = 0, -- 8042
		vx = 0, -- 8042
		vy = 0, -- 8042
		w = child and CHILD_W or SOLDIER_W, -- 8043
		h = child and CHILD_H or SOLDIER_H, -- 8044
		onGround = true, -- 8045
		facing = 1, -- 8045
		crouch = false, -- 8045
		rollT = 0, -- 8045
		covered = false, -- 8045
		alive = true -- 8045
	} -- 8045
end -- 8045
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 8050
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 8051
end -- 8050
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 8058
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 8059
end -- 8058
function rayInterval(origin, direction, min, max) -- 8066
	if direction == 0 then -- 8066
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 8068
	end -- 8068
	local a = (min - origin) / direction -- 8070
	local b = (max - origin) / direction -- 8071
	return { -- 8072
		min = math.min(a, b), -- 8072
		max = math.max(a, b) -- 8072
	} -- 8072
end -- 8072
function hitBox(ray, box) -- 8076
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 8077
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 8078
	local enter = math.max(0, x.min, y.min) -- 8079
	local leave = math.min(99999, x.max, y.max) -- 8080
	if box.depth ~= nil then -- 8080
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 8082
		enter = math.max(enter, depth.min) -- 8083
		leave = math.min(leave, depth.max) -- 8084
	end -- 8084
	return leave >= enter and enter or -1 -- 8086
end -- 8086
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
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 or math.abs(self.player.x - (self.ox + 638)) <= 104 -- 1631
	local nearLamp = self.player.x >= self.ox + 1058 and self.player.x <= self.ox + 1360 -- 1633
	if self.phase == "museum-cabinet" then -- 1633
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1633
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1636
			return true -- 1637
		end -- 1637
		if target == "enter_hall" or target == "cabinet_auto" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1637
			self.pendingMuseumIntentTarget = "cabinet" -- 1642
			return true -- 1643
		end -- 1643
	end -- 1643
	if self.phase == "museum-hall" then -- 1643
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1643
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1648
			return true -- 1649
		end -- 1649
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1649
			self.pendingMuseumIntentTarget = "hall" -- 1652
			return true -- 1653
		end -- 1653
	end -- 1653
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1653
		self.pendingMuseumIntentTarget = "lamp" -- 1659
		return true -- 1660
	end -- 1660
	if self.phase == "museum-return" then -- 1660
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1660
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1665
			return true -- 1666
		end -- 1666
	end -- 1666
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1666
		self.pendingMuseumIntentTarget = "done" -- 1670
		return true -- 1671
	end -- 1671
	return false -- 1673
end -- 1627
function Play.prototype.captureCheckpoint(self, id) -- 1677
	local inv = self.run.inventory -- 1678
	self.checkpointSnap = { -- 1679
		id = id, -- 1680
		wood = inv.wood, -- 1681
		bell = inv.bell, -- 1682
		scrap = inv.scrap, -- 1683
		wedge = inv.wedge, -- 1684
		ammo = inv.ammo, -- 1685
		shield = inv.shield, -- 1686
		pass = inv.pass, -- 1687
		quickbelt = inv.quickbelt, -- 1688
		crafted = self.run.story.craftedWeapon, -- 1689
		equipped = self.equippedWeapon, -- 1690
		carry = self.carryOn -- 1691
	} -- 1691
	self.run.story.cp = self.checkpointSnap -- 1693
end -- 1677
function Play.prototype.applyCheckpointSnap(self, id) -- 1697
	local snap = self.run.story.cp -- 1698
	if snap == nil or snap.id ~= id then -- 1698
		return false -- 1700
	end -- 1700
	self.checkpointSnap = snap -- 1702
	local inv = self.run.inventory -- 1703
	inv.wood = snap.wood -- 1704
	inv.bell = snap.bell -- 1705
	inv.scrap = snap.scrap -- 1706
	inv.wedge = snap.wedge -- 1707
	inv.ammo = snap.ammo -- 1708
	inv.shield = snap.shield -- 1709
	inv.pass = snap.pass -- 1710
	inv.quickbelt = snap.quickbelt -- 1711
	self.run.story.craftedWeapon = snap.crafted -- 1712
	self.equippedWeapon = snap.equipped -- 1713
	self.run.story.equippedWeapon = snap.equipped -- 1714
	self.carryOn = snap.carry -- 1715
	self.run.story.carry = snap.carry -- 1716
	self.craftBench.active = false -- 1717
	self:syncCraftBench() -- 1718
	return true -- 1719
end -- 1697
function Play.prototype.restoreStory(self) -- 1722
	local story = self.run.story -- 1723
	if story == nil then -- 1723
		return -- 1725
	end -- 1725
	if story.maxHp > 0 then -- 1725
		self.maxHp = story.maxHp -- 1728
		self.hp = math.max( -- 1729
			1, -- 1729
			math.min(story.hp, story.maxHp) -- 1729
		) -- 1729
	end -- 1729
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1729
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1732
	end -- 1732
	self.storyRoute = story.route -- 1734
	self.storySettled = story.settled -- 1735
	self.hpAtGate = story.hpAtGate -- 1736
	self.maxHpAtGate = story.maxHpAtGate -- 1737
	self.handDone = story.handDone -- 1738
	self.lineSaid = story.lineSaid -- 1739
	self.tied = story.handDone -- 1740
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1741
	self.museumReturn = story.museumReturn -- 1742
	story.museumReturn = false -- 1743
	self.escortDone = story.escortDone -- 1744
	self:syncCraftBench() -- 1745
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1745
		self.cartAxle = self.room.cart.endX -- 1747
		self.cartDocked = true -- 1748
	end -- 1748
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1750
	self.waterSeen = story.segments.water_lantern == true -- 1752
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1752
		self:applyCheckpointSnap(self.checkpoint) -- 1755
	end -- 1755
	if self.room.key == "gatepath" and self.carryOn then -- 1755
		self.phase = "gatepath-carry" -- 1759
		self.pathDone = true -- 1760
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1761
	end -- 1761
	if self.room.key == "tower" and story.route == "soldier" then -- 1761
		self.carryOn = false -- 1765
		self.run.story.carry = false -- 1766
		self.player.w = SOLDIER_W -- 1767
		self.player.h = SOLDIER_H -- 1768
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1769
		self.partner = { -- 1770
			x = math.max(self.ox + 408, self.player.x - 24), -- 1771
			y = 0, -- 1772
			depth = 0, -- 1773
			depthSpeed = 0, -- 1774
			vx = 0, -- 1775
			vy = 0, -- 1776
			w = CHILD_W, -- 1777
			h = CHILD_H, -- 1778
			onGround = true, -- 1779
			facing = 1, -- 1780
			crouch = false, -- 1781
			rollT = 0, -- 1782
			covered = false, -- 1783
			alive = true -- 1784
		} -- 1784
	end -- 1784
	if self.room.key == "tower" then -- 1784
		if story.segments.tower_door == true then -- 1784
			self:openTowerDoor() -- 1790
		end -- 1790
		self.towerHanded = story.segments.tower_handover == true -- 1792
		self.deskHold = 0 -- 1793
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1793
			self.phase = story.phase -- 1795
			self.phaseTick = story.phaseTick -- 1796
			if story.phase == "tower-knock" then -- 1796
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1798
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1798
				self:writeTowerNames() -- 1800
			end -- 1800
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1800
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1803
				self.player.y = 0 -- 1804
				if story.route == "soldier" and self.partner.alive then -- 1804
					self.partner.x = self.player.x - 28 -- 1806
					self.partner.y = 0 -- 1807
					self.partner.facing = 1 -- 1808
				end -- 1808
			end -- 1808
		end -- 1808
	end -- 1808
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1808
		local ph = story.phase -- 1815
		if self.room.key == "city_night" and ph == "city-explore" then -- 1815
			self.phase = "city-explore" -- 1817
			self.run.joined = true -- 1818
			self.partner.crouch = false -- 1819
			self.partner.h = CHILD_H -- 1820
			self.partner.alive = true -- 1821
			return -- 1822
		end -- 1822
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1822
			self.phase = ph -- 1825
			self.phaseTick = story.phaseTick -- 1826
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1827
			self.player.y = 0 -- 1828
			self.player.depth = 0 -- 1829
			self.player.vx = 0 -- 1830
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1832
			self.partner.y = 0 -- 1833
			self.partner.depth = 0 -- 1834
			self.partner.vx = 0 -- 1835
			self.partner.alive = true -- 1836
			if ph == "prologue-follow" then -- 1836
				self.partner.crouch = false -- 1838
				self.partner.h = CHILD_H -- 1839
			else -- 1839
				self.partner.crouch = true -- 1841
				self.partner.h = CHILD_CROUCH_H -- 1842
			end -- 1842
			self.cam.x = self.player.x -- 1844
			return -- 1845
		end -- 1845
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1845
			return -- 1848
		end -- 1848
	end -- 1848
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1848
		return -- 1852
	end -- 1852
	local ____temp_65 -- 1854
	if self.room.story == nil then -- 1854
		____temp_65 = nil -- 1854
	else -- 1854
		____temp_65 = self.room.story.gate -- 1854
	end -- 1854
	local g = ____temp_65 -- 1854
	if g == nil then -- 1854
		return -- 1856
	end -- 1856
	if story.phase == "gate-send" then -- 1856
		self.phase = "gate-send" -- 1860
		self.gateTick = g.holdTicks -- 1861
		self.gateSpawned = #GATE_WAVE_MARKS -- 1862
		self.enemies = {} -- 1863
		self.player.x = self.ox + g.doorX - 40 -- 1864
		self.player.y = 0 -- 1865
		self.player.depth = 0 -- 1866
		self.player.vx = 0 -- 1867
		self.player.vy = 0 -- 1868
		self.player.onGround = true -- 1869
		self.partner.x = self.ox + g.waitX -- 1870
		self.partner.y = 0 -- 1871
		self.partner.depth = 0 -- 1872
		self.partner.alive = true -- 1873
		self.cam.x = self.player.x -- 1874
		self.handTicks = 0 -- 1875
		self.handArmed = false -- 1876
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1877
		return -- 1878
	end -- 1878
	if not story.settled then -- 1878
		return -- 1881
	end -- 1881
	self.gateTick = g.holdTicks -- 1884
	self.gateSpawned = #GATE_WAVE_MARKS -- 1885
	self.enemies = {} -- 1886
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1886
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1888
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1889
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1890
		self:swapToChild(g.doorX + 30) -- 1891
		self.countPrevMove = 0 -- 1892
		self.countArmed = false -- 1893
		return -- 1894
	end -- 1894
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1894
		self.phase = story.phase -- 1897
		self.countTick = ____exports.GATE_COUNT_END -- 1898
		self.gateCountDoneEmitted = true -- 1899
		self.phaseTick = story.phaseTick -- 1900
		self:swapToChild(g.doorX + 30) -- 1901
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1902
			0, -- 1902
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1902
		) -- 1902
		self.handArmed = false -- 1903
	end -- 1903
end -- 1722
function Play.prototype.buildWorld(self) -- 1908
	local room = self.room -- 1909
	self.boxes = {} -- 1910
	self.floors = {} -- 1911
	local i = 0 -- 1912
	do -- 1912
		i = 0 -- 1913
		while i < #room.floors do -- 1913
			local f = room.floors[i + 1] -- 1914
			local ____self_floors_71 = self.floors -- 1915
			local ____f_x0_67 = f.x0 -- 1916
			local ____f_x1_68 = f.x1 -- 1916
			local ____f_y_69 = f.y -- 1916
			local ____f_y_70 = f.y -- 1916
			local ____temp_66 -- 1917
			if room.depth == nil then -- 1917
				____temp_66 = nil -- 1917
			else -- 1917
				____temp_66 = f.depth -- 1917
			end -- 1917
			____self_floors_71[#____self_floors_71 + 1] = { -- 1915
				x0 = ____f_x0_67, -- 1916
				x1 = ____f_x1_68, -- 1916
				y0 = ____f_y_69, -- 1916
				y1 = ____f_y_70, -- 1916
				depth = ____temp_66 -- 1917
			} -- 1917
			i = i + 1 -- 1913
		end -- 1913
	end -- 1913
	do -- 1913
		i = 0 -- 1920
		while i < #room.solids do -- 1920
			local s = room.solids[i + 1] -- 1921
			if not s.decorative then -- 1921
				local ____self_boxes_83 = self.boxes -- 1927
				local ____s_x_74 = s.x -- 1928
				local ____temp_75 = s.x + s.w -- 1928
				local ____s_y_76 = s.y -- 1928
				local ____temp_77 = s.y + s.h -- 1928
				local ____temp_72 -- 1929
				if room.depth == nil then -- 1929
					____temp_72 = nil -- 1929
				else -- 1929
					____temp_72 = s.depth -- 1929
				end -- 1929
				local ____temp_78 = s.passable == true -- 1930
				local ____s_label_79 = s.label -- 1930
				local ____s_id_80 = s.id -- 1931
				local ____temp_81 = s.soft == true -- 1931
				local ____temp_82 = s.hidden == true -- 1931
				local ____temp_73 -- 1932
				if s.breakable == nil then -- 1932
					____temp_73 = nil -- 1932
				else -- 1932
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1932
				end -- 1932
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1927
					x0 = ____s_x_74, -- 1928
					x1 = ____temp_75, -- 1928
					y0 = ____s_y_76, -- 1928
					y1 = ____temp_77, -- 1928
					depth = ____temp_72, -- 1929
					passable = ____temp_78, -- 1930
					label = ____s_label_79, -- 1930
					id = ____s_id_80, -- 1931
					soft = ____temp_81, -- 1931
					hidden = ____temp_82, -- 1931
					breakable = ____temp_73, -- 1932
					interact = s.interact -- 1933
				} -- 1933
			end -- 1933
			i = i + 1 -- 1920
		end -- 1920
	end -- 1920
	local arch = room.arch -- 1937
	if arch.h > 0 then -- 1937
		local bottom = arch.y + arch.h -- 1939
		local ____self_boxes_88 = self.boxes -- 1940
		local ____arch_x0_85 = arch.x0 -- 1941
		local ____arch_x1_86 = arch.x1 -- 1941
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1941
		local ____temp_84 -- 1942
		if room.depth == nil then -- 1942
			____temp_84 = nil -- 1942
		else -- 1942
			____temp_84 = arch.depth or room.depth -- 1942
		end -- 1942
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1940
			x0 = ____arch_x0_85, -- 1941
			x1 = ____arch_x1_86, -- 1941
			y0 = bottom, -- 1941
			y1 = ____temp_87, -- 1941
			depth = ____temp_84, -- 1942
			label = arch.label -- 1943
		} -- 1943
	end -- 1943
	do -- 1943
		i = 0 -- 1946
		while i < #room.stairs do -- 1946
			local st = room.stairs[i + 1] -- 1947
			local n = st.steps + 1 -- 1948
			local stepW = (st.x1 - st.x0) / n -- 1949
			local k = 0 -- 1950
			do -- 1950
				k = 0 -- 1951
				while k < n do -- 1951
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1952
					local x0 = st.x0 + stepW * k -- 1953
					local ____self_boxes_92 = self.boxes -- 1956
					local ____temp_90 = x0 + stepW -- 1957
					local ____temp_91 = -8 -- 1957
					local ____temp_89 -- 1958
					if room.depth == nil then -- 1958
						____temp_89 = nil -- 1958
					else -- 1958
						____temp_89 = st.depth -- 1958
					end -- 1958
					____self_boxes_92[#____self_boxes_92 + 1] = { -- 1956
						x0 = x0, -- 1957
						x1 = ____temp_90, -- 1957
						y0 = ____temp_91, -- 1957
						y1 = y, -- 1957
						depth = ____temp_89, -- 1958
						passable = true, -- 1959
						crouchStep = st.crouchStep -- 1959
					} -- 1959
					k = k + 1 -- 1951
				end -- 1951
			end -- 1951
			i = i + 1 -- 1946
		end -- 1946
	end -- 1946
end -- 1908
function Play.prototype.setupCampaign(self) -- 1969
	local wr = self.room -- 1970
	local c = wr.campaign -- 1971
	if c == nil then -- 1971
		return -- 1973
	end -- 1973
	self.roomStartTick = self.run.ticks -- 1975
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1976
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1976
		self.run.joined = true -- 1981
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1981
		local ____self_run_97 = self.run -- 1984
		local ____temp_96 -- 1984
		if wr.key == "s2-drygoods" then -- 1984
			local ____temp_95 = self.run.route ~= "drygoods" -- 1985
			if not ____temp_95 then -- 1985
				local ____opt_93 = self.run.props.s2_board -- 1985
				____temp_95 = (____opt_93 and ____opt_93.broken) == true -- 1985
			end -- 1985
			____temp_96 = ____temp_95 -- 1985
		else -- 1985
			____temp_96 = wr.key == "c1-yard" and self.run.c1Latch -- 1986
		end -- 1986
		____self_run_97.joined = ____temp_96 -- 1984
	end -- 1984
	local x = wr.minX + 60 -- 1988
	local y = 0 -- 1989
	local depth = 0 -- 1990
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1990
		x = wr.minX + 210 -- 1992
		depth = -32 -- 1993
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1993
		x = wr.minX + 40 -- 1995
		y = 32 -- 1996
		depth = 32 -- 1997
	end -- 1997
	self.player = { -- 1999
		x = x, -- 2000
		y = y, -- 2000
		depth = depth, -- 2000
		depthSpeed = 0, -- 2000
		vx = 0, -- 2000
		vy = 0, -- 2000
		w = SOLDIER_W, -- 2001
		h = SOLDIER_H, -- 2001
		onGround = y <= 0, -- 2001
		facing = 1, -- 2001
		crouch = false, -- 2001
		rollT = 0, -- 2001
		covered = false, -- 2001
		alive = true -- 2001
	} -- 2001
	resetNavState(self.partnerNav) -- 2003
	self.coyoteT = 0 -- 2004
	self.jumpBufT = 0 -- 2005
	self.playerJumped = false -- 2006
	self.jumpCutActive = false -- 2007
	self.partner = { -- 2008
		x = x + 60, -- 2009
		y = y, -- 2009
		depth = depth, -- 2009
		depthSpeed = 0, -- 2009
		vx = 0, -- 2009
		vy = 0, -- 2009
		w = CHILD_W, -- 2010
		h = CHILD_H, -- 2010
		onGround = y <= 0, -- 2010
		facing = 1, -- 2010
		crouch = false, -- 2010
		rollT = 0, -- 2010
		covered = false, -- 2010
		alive = true -- 2010
	} -- 2010
	self.cam.x = x -- 2012
	self.cam.y = y + CAM_LOOK_UP -- 2013
	self.phase = "run" -- 2014
	self.hp = self.maxHp -- 2015
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 2015
		if self.run.story.talents == nil then -- 2015
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 2018
		end -- 2018
		local st = self.run.story.talents -- 2020
		local variants = ESCORT_VARIANTS[wr.key] -- 2021
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 2021
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 2023
		else -- 2023
			st.variant = 0 -- 2025
		end -- 2025
		if wr.key == "escort3" or wr.key == "north_road" then -- 2025
			if st.room ~= wr.key then -- 2025
				st.room = wr.key -- 2031
				st.deferred = true -- 2032
				st.offers = {} -- 2033
			end -- 2033
		else -- 2033
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 2036
		end -- 2036
	end -- 2036
	self:buildEnemies() -- 2039
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2040
	local i = 0 -- 2041
	do -- 2041
		i = 0 -- 2042
		while i < #self.boxes do -- 2042
			do -- 2042
				local b = self.boxes[i + 1] -- 2043
				if b.id == nil then -- 2043
					goto __continue250 -- 2045
				end -- 2045
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2045
					b.broken = true -- 2049
					goto __continue250 -- 2050
				end -- 2050
				local st = self.run.props[b.id] -- 2052
				if st ~= nil then -- 2052
					b.broken = st.broken -- 2054
					local ____temp_98 -- 2055
					if b.breakable == nil then -- 2055
						____temp_98 = nil -- 2055
					else -- 2055
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2055
					end -- 2055
					b.breakable = ____temp_98 -- 2055
					b.hidden = b.hidden == true and st.revealed ~= true -- 2056
					if b.hidden then -- 2056
						b.broken = true -- 2058
					end -- 2058
				elseif b.hidden == true then -- 2058
					b.broken = true -- 2062
				end -- 2062
			end -- 2062
			::__continue250:: -- 2062
			i = i + 1 -- 2042
		end -- 2042
	end -- 2042
	if wr.cart.bodyW > 0 then -- 2042
		self.cartAxle = wr.cart.startX -- 2066
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2066
			self.cartAxle = wr.cart.endX -- 2068
			self.cartDocked = true -- 2069
		end -- 2069
	end -- 2069
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2072
end -- 1969
function Play.prototype.log(self, line) -- 2075
	local ____self_run_log_99 = self.run.log -- 2075
	____self_run_log_99[#____self_run_log_99 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2076
	if #self.run.log > 120 then -- 2076
		table.remove(self.run.log, 1) -- 2078
	end -- 2078
end -- 2075
function Play.prototype.setupCityNightProps(self) -- 2083
	local wr = self.room -- 2084
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2085
	local i = 0 -- 2086
	do -- 2086
		i = 0 -- 2087
		while i < #self.boxes do -- 2087
			do -- 2087
				local b = self.boxes[i + 1] -- 2088
				if b.id == nil then -- 2088
					goto __continue262 -- 2090
				end -- 2090
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2090
					b.broken = true -- 2093
					goto __continue262 -- 2094
				end -- 2094
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2094
					b.broken = true -- 2097
					goto __continue262 -- 2098
				end -- 2098
				local st = self.run.props[b.id] -- 2100
				if st ~= nil then -- 2100
					b.broken = st.broken -- 2102
					local ____temp_100 -- 2103
					if b.breakable == nil then -- 2103
						____temp_100 = nil -- 2103
					else -- 2103
						____temp_100 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2103
					end -- 2103
					b.breakable = ____temp_100 -- 2103
					b.hidden = b.hidden == true and st.revealed ~= true -- 2104
					if b.hidden then -- 2104
						b.broken = true -- 2106
					end -- 2106
				elseif b.hidden == true then -- 2106
					b.broken = true -- 2109
				end -- 2109
			end -- 2109
			::__continue262:: -- 2109
			i = i + 1 -- 2087
		end -- 2087
	end -- 2087
	if wr.cart.bodyW > 0 then -- 2087
		self.cartAxle = wr.cart.startX -- 2113
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2113
			self.cartAxle = wr.cart.endX -- 2115
			self.cartDocked = true -- 2116
		end -- 2116
	end -- 2116
end -- 2083
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2122
	if self.room.key ~= "city_night" then -- 2122
		return -- 2124
	end -- 2124
	self.cityZone = math.max( -- 2126
		0, -- 2126
		math.min(3, zoneIdx) -- 2126
	) -- 2126
	self.childMode = false -- 2127
	self.player.w = SOLDIER_W -- 2128
	self.player.h = SOLDIER_H -- 2129
	self.partner.alive = true -- 2130
	self.partner.crouch = false -- 2131
	self.partner.h = CHILD_H -- 2132
	if self.cityZone == 0 then -- 2132
		self.phase = "prologue-wait" -- 2134
		self:placeActorSafely(self.player, 260, 0, 0) -- 2135
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2136
		self.partner.crouch = true -- 2137
		self.partner.h = CHILD_CROUCH_H -- 2138
	elseif self.cityZone == 1 then -- 2138
		self.phase = "city-explore" -- 2140
		self.run.joined = true -- 2141
		self.checkpoint = 980 -- 2142
		self:placeActorSafely(self.player, 990, 0, 0) -- 2143
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2144
	elseif self.cityZone == 2 then -- 2144
		self.phase = "city-explore" -- 2146
		self.run.joined = true -- 2147
		self.checkpoint = 2780 -- 2148
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2149
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2150
		local i = 0 -- 2152
		do -- 2152
			i = 0 -- 2153
			while i < #self.enemies do -- 2153
				if self.enemies[i + 1].x < 2600 then -- 2153
					self.enemies[i + 1].alive = false -- 2155
				end -- 2155
				i = i + 1 -- 2153
			end -- 2153
		end -- 2153
	else -- 2153
		self.phase = "gate-idle" -- 2159
		self.run.joined = true -- 2160
		self.run.c1Latch = true -- 2161
		self.run.c2Latch = true -- 2162
		self.cartDocked = true -- 2163
		if self.room.cart ~= nil then -- 2163
			self.cartAxle = self.room.cart.endX -- 2165
		end -- 2165
		self.checkpoint = 5560 -- 2167
		self.enemies = {} -- 2168
		local bi = 0 -- 2169
		do -- 2169
			bi = 0 -- 2170
			while bi < #self.boxes do -- 2170
				local bid = self.boxes[bi + 1].id -- 2171
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2171
					self.boxes[bi + 1].broken = true -- 2173
				end -- 2173
				bi = bi + 1 -- 2170
			end -- 2170
		end -- 2170
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2176
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2177
	end -- 2177
	resetNavState(self.partnerNav) -- 2179
	self.cam.x = self.player.x -- 2180
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2181
end -- 2122
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2185
	if self.room.key ~= "north_road" then -- 2185
		return -- 2187
	end -- 2187
	local z = math.max( -- 2189
		0, -- 2189
		math.min(2, zoneIdx) -- 2189
	) -- 2189
	self.run.joined = true -- 2190
	self.run.story.route = "soldier" -- 2191
	self.storyRoute = "soldier" -- 2192
	self.storySettled = true -- 2193
	if z == 0 then -- 2193
		self.northCarryDone = false -- 2195
		self.northBenchRestDone = false -- 2196
		self.carryOn = false -- 2197
		self.run.story.carry = false -- 2198
		self:placeActorSafely(self.player, 80, 0, 0) -- 2199
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2200
	elseif z == 1 then -- 2200
		self.northCarryDone = true -- 2202
		self.northBenchRestDone = true -- 2203
		self.carryOn = false -- 2204
		self.run.story.carry = false -- 2205
		self.checkpoint = 2480 -- 2206
		if self.run.inventory.wood < 2 then -- 2206
			self.run.inventory.wood = 2 -- 2208
		end -- 2208
		if self.run.inventory.bell < 2 then -- 2208
			self.run.inventory.bell = 2 -- 2209
		end -- 2209
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2210
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2211
		local i = 0 -- 2212
		do -- 2212
			i = 0 -- 2213
			while i < #self.enemies do -- 2213
				if self.enemies[i + 1].x < 2200 then -- 2213
					self.enemies[i + 1].alive = false -- 2215
				end -- 2215
				i = i + 1 -- 2213
			end -- 2213
		end -- 2213
	else -- 2213
		self.northCarryDone = true -- 2219
		self.northBenchRestDone = true -- 2220
		self.carryOn = true -- 2221
		self.run.story.carry = true -- 2222
		self.checkpoint = 3420 -- 2223
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2224
		self:carryPose() -- 2225
		local i = 0 -- 2226
		do -- 2226
			i = 0 -- 2227
			while i < #self.enemies do -- 2227
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2227
					self.enemies[i + 1].alive = false -- 2229
				end -- 2229
				i = i + 1 -- 2227
			end -- 2227
		end -- 2227
	end -- 2227
	resetNavState(self.partnerNav) -- 2233
	self.cam.x = self.player.x -- 2234
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2235
end -- 2185
function Play.prototype.buildEnemies(self) -- 2238
	self.enemies = {} -- 2239
	if self.isCampaign or self.room.key == "city_night" then -- 2239
		local variants = ESCORT_VARIANTS[self.room.key] -- 2241
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2242
		local ____useVariant_104 -- 2248
		if useVariant then -- 2248
			local ____temp_103 = #variants - 1 -- 2249
			local ____opt_101 = self.run.story.talents -- 2249
			____useVariant_104 = math.max( -- 2249
				0, -- 2249
				math.min(____temp_103, ____opt_101 and ____opt_101.variant or 0) -- 2249
			) -- 2249
		else -- 2249
			____useVariant_104 = 0 -- 2250
		end -- 2250
		local vIdx = ____useVariant_104 -- 2248
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2251
		local i = 0 -- 2252
		do -- 2252
			i = 0 -- 2253
			while i < #spawnList do -- 2253
				local sp = spawnList[i + 1] -- 2254
				local kind = sp.kind or "gunner" -- 2255
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2256
				local sx = useVariant and self.ox + sp.x or sp.x -- 2257
				local ____self_enemies_105 = self.enemies -- 2257
				____self_enemies_105[#____self_enemies_105 + 1] = { -- 2258
					x = sx, -- 2259
					y = sp.y, -- 2259
					depth = sp.depth, -- 2259
					w = 26, -- 2259
					h = sp.h, -- 2259
					alive = true, -- 2259
					hitT = 0, -- 2259
					warnT = 0, -- 2259
					fireCd = 40, -- 2259
					kind = kind, -- 2260
					shieldHp = hp, -- 2260
					shieldHpMax = hp, -- 2260
					drop = sp.drop or "none", -- 2260
					homeX = sx, -- 2261
					homeDepth = sp.depth or 0, -- 2261
					facing = -1, -- 2261
					vx = 0, -- 2261
					depthSpeed = 0, -- 2261
					knockVx = 0, -- 2261
					attackPhase = "none", -- 2262
					swingT = 0, -- 2262
					awake = false, -- 2262
					squad = i, -- 2262
					nav = createNavState() -- 2262
				} -- 2262
				i = i + 1 -- 2253
			end -- 2253
		end -- 2253
		return -- 2265
	end -- 2265
	if self.room.key == "checkpoint" then -- 2265
		local ____self_enemies_106 = self.enemies -- 2265
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 2268
			x = self.ox + 430, -- 2268
			y = 0, -- 2268
			w = 26, -- 2268
			h = 84, -- 2268
			alive = true, -- 2268
			hitT = 0, -- 2268
			warnT = 0, -- 2268
			fireCd = 0 -- 2268
		} -- 2268
		local ____self_enemies_107 = self.enemies -- 2268
		____self_enemies_107[#____self_enemies_107 + 1] = { -- 2269
			x = self.ox + 505, -- 2269
			y = 0, -- 2269
			w = 26, -- 2269
			h = 84, -- 2269
			alive = true, -- 2269
			hitT = 0, -- 2269
			warnT = 0, -- 2269
			fireCd = 0 -- 2269
		} -- 2269
		return -- 2270
	end -- 2270
	if self.room.key == "street" then -- 2270
		local ____self_enemies_108 = self.enemies -- 2270
		____self_enemies_108[#____self_enemies_108 + 1] = { -- 2274
			x = self.ox + 340, -- 2274
			y = 0, -- 2274
			w = 26, -- 2274
			h = 84, -- 2274
			alive = true, -- 2274
			hitT = 0, -- 2274
			warnT = 0, -- 2274
			fireCd = 0 -- 2274
		} -- 2274
		local ____self_enemies_109 = self.enemies -- 2274
		____self_enemies_109[#____self_enemies_109 + 1] = { -- 2275
			x = self.ox + 560, -- 2275
			y = 0, -- 2275
			w = 26, -- 2275
			h = 84, -- 2275
			alive = true, -- 2275
			hitT = 0, -- 2275
			warnT = 0, -- 2275
			fireCd = 0 -- 2275
		} -- 2275
	end -- 2275
end -- 2238
function Play.prototype.emit(self, name, data) -- 2281
	local ____self_events_110 = self.events -- 2281
	____self_events_110[#____self_events_110 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2282
	self.eventSeq = self.eventSeq + 1 -- 2283
	if #self.events > 256 then -- 2283
		table.remove(self.events, 1) -- 2285
	end -- 2285
end -- 2281
function Play.prototype.drainEvents(self) -- 2293
	local out = self.events -- 2294
	self.events = {} -- 2295
	return out -- 2296
end -- 2293
function Play.prototype.adoptEvents(self, events) -- 2305
	if #events == 0 then -- 2305
		return -- 2307
	end -- 2307
	local keep = {} -- 2309
	local i = 0 -- 2310
	do -- 2310
		i = 0 -- 2311
		while i < #events do -- 2311
			do -- 2311
				local e = events[i + 1] -- 2312
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2312
					goto __continue309 -- 2314
				end -- 2314
				keep[#keep + 1] = e -- 2316
			end -- 2316
			::__continue309:: -- 2316
			i = i + 1 -- 2311
		end -- 2311
	end -- 2311
	if #keep == 0 then -- 2311
		return -- 2319
	end -- 2319
	self.events = __TS__ArrayConcat(keep, self.events) -- 2321
	do -- 2321
		i = 0 -- 2322
		while i < #self.events do -- 2322
			self.events[i + 1].seq = i -- 2323
			i = i + 1 -- 2322
		end -- 2322
	end -- 2322
	self.eventSeq = #self.events -- 2325
end -- 2305
function Play.prototype.talentRank(self, talent) -- 2328
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2328
		return self.run.story.talents.ranks[talent] or 0 -- 2330
	end -- 2330
	return 0 -- 2332
end -- 2328
function Play.prototype.reloadNeedTicks(self) -- 2336
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2337
end -- 2336
function Play.prototype.getStoryTalentOffers(self) -- 2341
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2341
		return {} -- 2343
	end -- 2343
	local st = self.run.story.talents -- 2345
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2346
end -- 2341
function Play.prototype.getStoryTalentRanks(self) -- 2350
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2350
		return nil -- 2352
	end -- 2352
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2354
end -- 2350
function Play.prototype.getEscortAttempt(self) -- 2358
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2359
end -- 2358
function Play.prototype.chooseTalent(self, slot) -- 2362
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2362
		return false -- 2364
	end -- 2364
	local st = self.run.story.talents -- 2366
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2367
	if st == nil or talent == nil then -- 2367
		return false -- 2369
	end -- 2369
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2371
	st.offers = {} -- 2372
	self.talentModalActive = false -- 2373
	local extraMsg = "" -- 2374
	if talent == "vitality" then -- 2374
		self.maxHp = self.maxHp + 1 -- 2376
		self.hp = self.hp + 1 -- 2377
		self.run.story.maxHp = self.maxHp -- 2378
		self.run.story.hp = self.hp -- 2379
	elseif talent == "salvage" then -- 2379
		local inv = self.run.inventory -- 2381
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2381
			inv.wood = inv.wood + 1 -- 2383
			extraMsg = " · 得木纹筹×1" -- 2384
		else -- 2384
			inv.bell = inv.bell + 1 -- 2386
			extraMsg = " · 得铃纹筹×1" -- 2387
		end -- 2387
		self:syncCraftBench() -- 2389
	end -- 2389
	self.sessionDirty = true -- 2391
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2392
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2393
	return true -- 2394
end -- 2362
function Play.prototype.beginReload(self) -- 2401
	self.reloadT = self:reloadTicks() -- 2402
	local camp = self.room.campaign -- 2403
	if camp ~= nil and camp.reloadPuzzle == true then -- 2403
		self:openReloadPuzzle() -- 2405
	end -- 2405
end -- 2401
function Play.prototype.openReloadPuzzle(self) -- 2410
	self.jumpBufT = 0 -- 2411
	self.reloadOpen = true -- 2412
	self.reloadAnswerTicks = 0 -- 2413
	self.reloadWorldTicks = 0 -- 2414
	self.reloadPath = {RELOAD_START} -- 2415
	self.reloadPendingEffect = "" -- 2416
	self.reloadTryCount = self.reloadTryCount + 1 -- 2417
	self:emit( -- 2418
		"reloadOpen", -- 2418
		{ -- 2418
			tryCount = self.reloadTryCount, -- 2418
			needTicks = self:reloadNeedTicks() -- 2418
		} -- 2418
	) -- 2418
end -- 2410
function Play.prototype.closeReloadPuzzle(self) -- 2422
	self.reloadOpen = false -- 2423
	self.reloadAnswerTicks = 0 -- 2424
	self.reloadWorldTicks = 0 -- 2425
	self.reloadPath = {RELOAD_START} -- 2426
	self.reloadPendingEffect = "" -- 2427
end -- 2422
function Play.prototype.reloadTapNode(self, node) -- 2434
	if not self.reloadOpen then -- 2434
		return -- 2436
	end -- 2436
	local path = self.reloadPath -- 2438
	local last = path[#path] -- 2439
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2439
		self.reloadPath = {RELOAD_START} -- 2441
		self:emit("reloadInvalid", {node = node, at = last}) -- 2442
		return -- 2443
	end -- 2443
	path[#path + 1] = node -- 2445
	if node ~= RELOAD_TARGET then -- 2445
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2447
		return -- 2448
	end -- 2448
	if not reloadPathValid(path) then -- 2448
		self.reloadPath = {RELOAD_START} -- 2451
		self:emit("reloadInvalid", {node = node, at = last}) -- 2452
		return -- 2453
	end -- 2453
	self.reloadPendingEffect = reloadEffectOf(path) -- 2455
	self.reloadOpen = false -- 2456
	self.reloadT = 0 -- 2457
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2458
	self:flashSet( -- 2461
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2461
		1.4 -- 2461
	) -- 2461
end -- 2434
function Play.prototype.consumeReloadEffect(self) -- 2465
	local e = self.reloadPendingEffect -- 2466
	if e ~= "" then -- 2466
		self.reloadPendingEffect = "" -- 2468
	end -- 2468
	return e -- 2470
end -- 2465
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2477
	if count == nil then -- 2477
		count = 1 -- 2477
	end -- 2477
	if delayTicks == nil then -- 2477
		delayTicks = 60 -- 2477
	end -- 2477
	local best = -1 -- 2478
	local bestD = 1000000000 -- 2479
	local i = 0 -- 2480
	local woken = {} -- 2481
	local n = 0 -- 2482
	while n < count do -- 2482
		best = -1 -- 2484
		bestD = 1000000000 -- 2485
		do -- 2485
			i = 0 -- 2486
			while i < #self.enemies do -- 2486
				do -- 2486
					if woken[i] == true then -- 2486
						goto __continue343 -- 2488
					end -- 2488
					local e = self.enemies[i + 1] -- 2490
					if not e.alive then -- 2490
						goto __continue343 -- 2492
					end -- 2492
					local d = math.abs(e.x - from.x) -- 2494
					if d < bestD then -- 2494
						bestD = d -- 2496
						best = i -- 2497
					end -- 2497
				end -- 2497
				::__continue343:: -- 2497
				i = i + 1 -- 2486
			end -- 2486
		end -- 2486
		if best < 0 then -- 2486
			break -- 2501
		end -- 2501
		woken[best] = true -- 2503
		local e = self.enemies[best + 1] -- 2504
		e.awake = true -- 2505
		e.warnT = 0 -- 2506
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2507
		n = n + 1 -- 2508
	end -- 2508
	if n == 0 then -- 2508
		return -- 2511
	end -- 2511
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2513
end -- 2477
function Play.prototype.reloadTicks(self) -- 2516
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2517
end -- 2516
function Play.prototype.update(self, dt, input) -- 2520
	self:syncCraftBench() -- 2521
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2521
		self:closeCraftBench() -- 2523
		return -- 2524
	end -- 2524
	if input.pause.pressed then -- 2524
		self.paused = not self.paused -- 2527
	end -- 2527
	if self.flashT > 0 then -- 2527
		self.flashT = self.flashT - dt -- 2530
		if self.flashT <= 0 then -- 2530
			self.flash = "" -- 2532
		end -- 2532
	end -- 2532
	if self.traceT > 0 then -- 2532
		self.traceT = self.traceT - dt -- 2536
		if self.traceT <= 0 then -- 2536
			self.trace = nil -- 2538
		end -- 2538
	end -- 2538
	if self.paused then -- 2538
		self:updateCamera(dt) -- 2542
		return -- 2543
	end -- 2543
	if self.escortFailed then -- 2543
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2547
		self:updateCamera(dt) -- 2548
		return -- 2549
	end -- 2549
	if self.craftBench.active then -- 2549
		self:updateCamera(dt) -- 2554
		return -- 2555
	end -- 2555
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2555
		self:updateCamera(dt) -- 2559
		return -- 2560
	end -- 2560
	if self.storyDialogJustClosedT > 0 then -- 2560
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2563
	end -- 2563
	if self:isStoryDialogActive() then -- 2563
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2567
		if input.interact.pressed or input.jump.pressed or input.fire.pressed or input.uiPressed or input.navConfirm then -- 2567
			self:advanceStoryDialog() -- 2569
		end -- 2569
		self:updateCamera(dt) -- 2571
		return -- 2572
	end -- 2572
	if self.reloadOpen then -- 2572
		local needTicks = self:reloadNeedTicks() -- 2578
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2579
		if self.reloadAnswerTicks > needTicks then -- 2579
			self.reloadOpen = false -- 2581
			self.reloadPendingEffect = "" -- 2582
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2583
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2584
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2584
			self:updateCamera(dt) -- 2586
			return -- 2587
		else -- 2587
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2589
		end -- 2589
	end -- 2589
	self.ticks = self.ticks + 1 -- 2593
	if self.invulnT > 0 then -- 2593
		self.invulnT = self.invulnT - 1 -- 2597
	end -- 2597
	if self.isCampaign then -- 2597
		local ____self_run_111, ____ticks_112 = self.run, "ticks" -- 2597
		____self_run_111[____ticks_112] = ____self_run_111[____ticks_112] + 1 -- 2600
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2601
	end -- 2601
	local p = self.player -- 2603
	self:stepPlayer(p, dt, input) -- 2604
	self:refreshCover(p, input) -- 2606
	if self.carryOn then -- 2606
		self:carryPose() -- 2608
	end -- 2608
	if self.isCampaign then -- 2608
		self:stepCampaign(dt, input) -- 2611
		if not self.carryOn then -- 2611
			self:stepCampaignPartner(dt) -- 2613
		end -- 2613
	elseif self:isCityExplore() then -- 2613
		self:stepCityNight(dt, input) -- 2616
		self:stepCampaignPartner(dt) -- 2617
	end -- 2617
	self:stepEnemies(dt, input) -- 2621
	if not self.isCampaign and not self:isCityExplore() then -- 2621
		self:stepStory(dt, input) -- 2623
		self:stepEscort(dt, input) -- 2624
		self:stepVillage(dt, input) -- 2625
		self:stepChase(dt, input) -- 2626
		self:stepInteract(dt, input) -- 2627
	end -- 2627
	self:updateGate() -- 2629
	if self.tutorialDirector ~= nil then -- 2629
		self.tutorialDirector:update(self, dt) -- 2631
	end -- 2631
	self:updateCamera(dt) -- 2633
	self:syncStory() -- 2635
end -- 2520
function Play.prototype.isEnemyLineClear(self, index) -- 2639
	local e = self.enemies[index + 1] -- 2640
	if e == nil or not e.alive then -- 2640
		return false -- 2642
	end -- 2642
	if self.reloadPendingEffect == "light" then -- 2642
		return true -- 2645
	end -- 2645
	local a = self.player -- 2647
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2648
	local muzzleY = a.y + a.h * 0.72 -- 2649
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2650
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2651
	local tx = e.x -- 2652
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2653
	local targetDepth = e.depth or 0 -- 2654
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2655
	local dx = tx - ox -- 2656
	local dy = ty - oy -- 2657
	local dist = math.sqrt(dx * dx + dy * dy) -- 2658
	if dist < 1 then -- 2658
		return true -- 2660
	end -- 2660
	local ndx = dx / dist -- 2662
	local ndy = dy / dist -- 2663
	local dDepth = (targetDepth - a.depth) / dist -- 2664
	local solid = self:raycastSolid({ -- 2665
		x = ox, -- 2666
		y = muzzleY, -- 2667
		dx = ndx, -- 2668
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2669
		depth = a.depth, -- 2670
		dDepth = dDepth -- 2671
	}) -- 2671
	return solid.t < 0 or solid.t >= dist - 8 -- 2673
end -- 2639
function Play.prototype.isUnderLowCeiling(self) -- 2677
	return self.childMode and self:needsCrouch(self.player) -- 2678
end -- 2677
function Play.prototype.canUseAmmoPack(self) -- 2682
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2683
end -- 2682
function Play.prototype.useAmmoPack(self) -- 2688
	if not self:canUseAmmoPack() then -- 2688
		return false -- 2690
	end -- 2690
	local inv = self.run.inventory -- 2692
	self.reloadT = 0 -- 2693
	self:closeReloadPuzzle() -- 2694
	inv.ammo = inv.ammo - 1 -- 2695
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2696
	self:log("用备用弹包") -- 2697
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2698
	return true -- 2699
end -- 2688
function Play.prototype.needsCrouch(self, a) -- 2703
	for ____, box in ipairs(self.boxes) do -- 2704
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2704
			return true -- 2709
		end -- 2709
	end -- 2709
	return false -- 2712
end -- 2703
function Play.prototype.coverAt(self, a) -- 2719
	local best = nil -- 2720
	local bestGap = 24 -- 2721
	local half = a.w / 2 -- 2722
	local i = 0 -- 2723
	do -- 2723
		i = 0 -- 2724
		while i < #self.boxes do -- 2724
			do -- 2724
				local b = self.boxes[i + 1] -- 2725
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2725
					goto __continue390 -- 2727
				end -- 2727
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2727
					goto __continue390 -- 2730
				end -- 2730
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2732
				if gap < bestGap then -- 2732
					bestGap = gap -- 2734
					best = b -- 2735
				end -- 2735
			end -- 2735
			::__continue390:: -- 2735
			i = i + 1 -- 2724
		end -- 2724
	end -- 2724
	return best -- 2738
end -- 2719
function Play.prototype.nearCover(self, a) -- 2741
	return self:coverAt(a) ~= nil -- 2742
end -- 2741
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2746
	if enemy == nil then -- 2746
		return false -- 2748
	end -- 2748
	local fromRight = enemy.x >= a.x -- 2750
	local edge = fromRight and b.x0 or b.x1 -- 2751
	local ____fromRight_113 -- 2752
	if fromRight then -- 2752
		____fromRight_113 = edge >= a.x - 0.001 and edge <= enemy.x -- 2752
	else -- 2752
		____fromRight_113 = edge <= a.x + 0.001 and edge >= enemy.x -- 2753
	end -- 2753
	local between = ____fromRight_113 -- 2752
	local separation = enemy.x - a.x -- 2754
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2755
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2756
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2757
end -- 2746
function Play.prototype.nearestEnemy(self, a) -- 2760
	local best -- 2761
	local bestD = 1000000000 -- 2762
	local i = 0 -- 2763
	do -- 2763
		i = 0 -- 2764
		while i < #self.enemies do -- 2764
			do -- 2764
				local e = self.enemies[i + 1] -- 2765
				if not e.alive then -- 2765
					goto __continue399 -- 2767
				end -- 2767
				local d = math.abs(e.x - a.x) -- 2769
				if d < bestD then -- 2769
					bestD = d -- 2771
					best = e -- 2772
				end -- 2772
			end -- 2772
			::__continue399:: -- 2772
			i = i + 1 -- 2764
		end -- 2764
	end -- 2764
	return best -- 2775
end -- 2760
function Play.prototype.refreshCover(self, a, input) -- 2779
	if self.childMode then -- 2779
		self.coverNear = false -- 2781
		self.coverHug = false -- 2782
		self.coverEntity = "" -- 2783
		self.coverBlocking = false -- 2784
		a.covered = false -- 2785
		return -- 2786
	end -- 2786
	local b = self:coverAt(a) -- 2788
	self.coverNear = b ~= nil -- 2789
	a.covered = self.coverNear and input.cover.held -- 2790
	self.coverHug = a.covered -- 2791
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2792
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2793
		b, -- 2793
		a, -- 2793
		self:nearestEnemy(a) -- 2793
	) -- 2793
end -- 2779
function Play.prototype.cartHandleInReach(self, a) -- 2797
	if a == nil then -- 2797
		a = self.player -- 2797
	end -- 2797
	local c = self.room.cart -- 2798
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2798
		return false -- 2800
	end -- 2800
	local handleX = self.cartAxle + c.handleOffset -- 2802
	local ____table_childMode_114 -- 2803
	if self.childMode then -- 2803
		____table_childMode_114 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2804
	else -- 2804
		____table_childMode_114 = inReachDepth(a.depth, c.depth or 0) -- 2805
	end -- 2805
	local depthOk = ____table_childMode_114 -- 2803
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2806
end -- 2797
function Play.prototype.nearLowLedge(self, a, facing) -- 2811
	if facing == nil then -- 2811
		facing = a.facing -- 2811
	end -- 2811
	local reach = 26 -- 2812
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2813
	local x1 = x0 + reach -- 2814
	local i = 0 -- 2815
	do -- 2815
		i = 0 -- 2816
		while i < #self.boxes do -- 2816
			do -- 2816
				local b = self.boxes[i + 1] -- 2817
				if b.passable or b.broken or b.hidden or b.soft then -- 2817
					goto __continue408 -- 2818
				end -- 2818
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2818
					goto __continue408 -- 2820
				end -- 2820
				local rise = b.y1 - a.y -- 2822
				if rise > 0 and rise <= LEDGE_RISE then -- 2822
					return true -- 2824
				end -- 2824
			end -- 2824
			::__continue408:: -- 2824
			i = i + 1 -- 2816
		end -- 2816
	end -- 2816
	return false -- 2827
end -- 2811
function Play.prototype.stepPlayer(self, a, dt, input) -- 2830
	a.depthSpeed = 0 -- 2831
	if not a.alive then -- 2831
		return -- 2833
	end -- 2833
	local isChild = self.childMode -- 2835
	local lowArch = isChild and self:needsCrouch(a) -- 2837
	if self:storyLocked() then -- 2837
		a.vx = 0 -- 2840
		a.crouch = isChild and lowArch -- 2841
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2842
		self.coyoteT = 0 -- 2843
		self.jumpBufT = 0 -- 2844
		self.playerJumped = false -- 2845
		self.jumpCutActive = false -- 2846
		self:fallY(a, dt) -- 2847
		return -- 2848
	end -- 2848
	if not isChild and self.escort.state == "calming" then -- 2848
		a.crouch = false -- 2852
		a.h = SOLDIER_H -- 2853
		a.vx = 0 -- 2854
		self.coyoteT = 0 -- 2855
		self.jumpBufT = 0 -- 2856
		self.playerJumped = false -- 2857
		self.jumpCutActive = false -- 2858
		self:fallY(a, dt) -- 2859
		return -- 2860
	end -- 2860
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2862
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2863
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2864
	local nearCover = not isChild and self:nearCover(a) -- 2865
	a.covered = nearCover and input.cover.held -- 2866
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2868
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2869
	if a.onGround then -- 2869
		self.coyoteT = 0.09 -- 2873
		self.playerJumped = false -- 2874
		self.jumpCutActive = false -- 2875
	else -- 2875
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2877
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2877
			self.jumpCutActive = true -- 2879
		end -- 2879
	end -- 2879
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2879
		self.jumpBufT = 0 -- 2883
	elseif input.jump.pressed then -- 2883
		self.jumpBufT = 0.1 -- 2885
		self.bufferedJumpReleased = input.jump.released -- 2886
	else -- 2886
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2888
		if self.jumpBufT > 0 and input.jump.released then -- 2888
			self.bufferedJumpReleased = true -- 2889
		end -- 2889
	end -- 2889
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2889
		a.rollT = 0 -- 2894
	end -- 2894
	if a.rollT > 0 then -- 2894
		if a.rollT <= 0.075 then -- 2894
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 2894
				a.rollT = 0 -- 2898
				self.jumpBufT = 0 -- 2899
				self:shoot(a) -- 2900
				return -- 2901
			end -- 2901
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2901
				a.rollT = 0 -- 2904
				a.vy = SOLDIER_JUMP -- 2905
				a.onGround = false -- 2906
				self.coyoteT = 0 -- 2907
				self.jumpBufT = 0 -- 2908
				self.playerJumped = true -- 2909
				self.jumpCutActive = self.bufferedJumpReleased -- 2910
				self:flashSet("翻上去", 0.3) -- 2911
				return -- 2912
			end -- 2912
		end -- 2912
		local rollStep = math.min(dt, a.rollT) -- 2915
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2916
		local curveMul = 1.28 - 0.56 * progress -- 2917
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2918
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2919
		a.vx = a.facing * rollSpd * curveMul -- 2920
		self:slideX(a, a.vx * rollStep) -- 2921
		self:clampGateIdleBarrier(a) -- 2922
		self:fallY(a, dt, true) -- 2923
		if a.rollT <= 0 then -- 2923
			self:flashSet("翻滚结束", 0.5) -- 2925
		end -- 2925
		return -- 2927
	end -- 2927
	if not isChild and self.jumpBufT > 0 then -- 2927
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2931
		local vault = self:nearLowLedge(a, facing) -- 2932
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2933
		if canVault then -- 2933
			a.facing = facing -- 2935
			self.jumpBufT = 0 -- 2936
			a.vy = SOLDIER_JUMP -- 2937
			a.onGround = false -- 2938
			self.coyoteT = 0 -- 2939
			self.playerJumped = true -- 2940
			self.jumpCutActive = self.bufferedJumpReleased -- 2941
			self:flashSet("翻上去", 0.3) -- 2942
			return -- 2943
		end -- 2943
		if a.onGround then -- 2943
			a.facing = facing -- 2946
			self.jumpBufT = 0 -- 2947
			a.rollT = ROLL_TIME -- 2948
			self:flashSet("翻滚", 0.3) -- 2949
			return -- 2950
		end -- 2950
	end -- 2950
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2954
	if isChild then -- 2954
		if input.cover.held then -- 2954
			speed = CHILD_SLOW -- 2957
		end -- 2957
		if a.crouch then -- 2957
			speed = CHILD_SLOW -- 2960
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2960
			speed = CHILD_SPEED * 1.22 -- 2964
		end -- 2964
	else -- 2964
		if self:isEscortRoom() then -- 2964
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2968
		end -- 2968
		if a.covered then -- 2968
			speed = speed * 0.45 -- 2971
		end -- 2971
	end -- 2971
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2976
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2977
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2979
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2980
	if dir ~= 0 then -- 2980
		a.facing = dir > 0 and 1 or -1 -- 2982
	end -- 2982
	local targetVx = dir * speed * diagonal -- 2985
	if handsBusy then -- 2985
		a.vx = 0 -- 2987
	elseif dir ~= 0 then -- 2987
		local reversing = a.vx * targetVx < -1 -- 2989
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2990
		local maxStep = speed / rampTime * dt -- 2991
		local diffVx = targetVx - a.vx -- 2992
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2993
	else -- 2993
		local stopTime = a.onGround and 0.04 or 0.08 -- 2995
		local maxDecel = speed / stopTime * dt -- 2996
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2997
	end -- 2997
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 3001
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 3001
		a.vy = CHILD_JUMP -- 3003
		a.onGround = false -- 3004
		self.coyoteT = 0 -- 3005
		self.jumpBufT = 0 -- 3006
		self.playerJumped = true -- 3007
		self.jumpCutActive = self.bufferedJumpReleased -- 3008
		self:flashSet("跳", 0.25) -- 3009
	end -- 3009
	local previousDepth = a.depth -- 3013
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 3014
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 3015
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3016
	self:slideX(a, a.vx * dt) -- 3017
	self:clampGateIdleBarrier(a) -- 3018
	self:fallY(a, dt, true) -- 3019
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 3019
		self:shoot(a) -- 3023
	end -- 3023
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 3026
	local ____temp_117 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 3027
	if ____temp_117 then -- 3027
		local ____opt_115 = self.room.campaign -- 3027
		____temp_117 = (____opt_115 and ____opt_115.reloadPuzzle) == true -- 3027
	end -- 3027
	if ____temp_117 and wantManualReload then -- 3027
		input.uiRightPressed = false -- 3029
		self:beginReload() -- 3030
	end -- 3030
end -- 2830
function Play.prototype.clampGateIdleBarrier(self, a) -- 3035
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 3035
		local houseLimit = self.ox + 615 -- 3037
		if a.x > houseLimit then -- 3037
			a.x = houseLimit -- 3039
			a.vx = math.min(0, a.vx) -- 3040
		end -- 3040
		return -- 3042
	end -- 3042
	local ____opt_118 = self.room.story -- 3042
	local g = ____opt_118 and ____opt_118.gate -- 3044
	if g == nil or self.phase ~= "gate-idle" then -- 3044
		return -- 3046
	end -- 3046
	local limitX = g.doorX - 40 -- 3048
	if a.x > limitX then -- 3048
		a.x = limitX -- 3050
		a.vx = math.min(0, a.vx) -- 3051
		if self.gateBarrierFlashCd <= 0 then -- 3051
			self.gateBarrierFlashCd = 150 -- 3053
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3054
		end -- 3054
	end -- 3054
end -- 3035
function Play.prototype.npcNavWorld(self, includeCart) -- 3060
	if includeCart == nil then -- 3060
		includeCart = true -- 3060
	end -- 3060
	local c = self.room.cart -- 3061
	local extraBoxes -- 3062
	if includeCart and c.bodyW > 0 then -- 3062
		local cd = c.depth or 0 -- 3064
		extraBoxes = {{ -- 3065
			x0 = self.cartAxle - c.bodyW * 0.5, -- 3066
			x1 = self.cartAxle + c.bodyW * 0.5, -- 3067
			y0 = c.baseY, -- 3068
			y1 = c.baseY + c.wheelR + c.bodyH, -- 3069
			depth = {min = cd - 12, max = cd + 12} -- 3070
		}} -- 3070
	end -- 3070
	return { -- 3073
		minX = self.room.minX, -- 3074
		maxX = self.room.maxX, -- 3075
		depth = self.room.depth, -- 3076
		boxes = self.boxes, -- 3077
		extraBoxes = extraBoxes -- 3078
	} -- 3078
end -- 3060
function Play.prototype.updatePartnerFollowFacing(self, dt) -- 3083
	local p = self.player -- 3084
	local pf = p.facing >= 0 and 1 or -1 -- 3085
	if math.abs(p.vx) > 20 then -- 3085
		self.partnerFollowFacing = pf -- 3087
		self.partnerFacingHold = 0 -- 3088
	elseif pf ~= self.partnerFollowFacing then -- 3088
		self.partnerFacingHold = self.partnerFacingHold + dt -- 3090
		if self.partnerFacingHold >= 0.25 then -- 3090
			self.partnerFollowFacing = pf -- 3092
			self.partnerFacingHold = 0 -- 3093
		end -- 3093
	else -- 3093
		self.partnerFacingHold = 0 -- 3096
	end -- 3096
	return self.partnerFollowFacing -- 3098
end -- 3083
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3102
	if probeDepth == nil then -- 3102
		probeDepth = a.depth -- 3102
	end -- 3102
	if dir == 0 or self.room.depth == nil then -- 3102
		return nil -- 3104
	end -- 3104
	local half = a.w / 2 -- 3106
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3107
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3108
	do -- 3108
		local i = 0 -- 3109
		while i < #self.boxes do -- 3109
			do -- 3109
				local b = self.boxes[i + 1] -- 3110
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3110
					goto __continue462 -- 3112
				end -- 3112
				if b.y1 - a.y <= 44 then -- 3112
					goto __continue462 -- 3115
				end -- 3115
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3115
					goto __continue462 -- 3118
				end -- 3118
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3118
					goto __continue462 -- 3121
				end -- 3121
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3121
					goto __continue462 -- 3124
				end -- 3124
				return b -- 3126
			end -- 3126
			::__continue462:: -- 3126
			i = i + 1 -- 3109
		end -- 3109
	end -- 3109
	return nil -- 3128
end -- 3102
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3132
	local road = self.room.depth -- 3133
	if road == nil or blocker.depth == nil then -- 3133
		return nil -- 3135
	end -- 3135
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3137
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3138
	local canFront = frontLane >= road.min -- 3139
	local canBack = backLane <= road.max -- 3140
	if not canFront and not canBack then -- 3140
		return nil -- 3142
	end -- 3142
	if canFront and canBack then -- 3142
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3145
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3146
		return frontCost <= backCost and frontLane or backLane -- 3147
	end -- 3147
	return canFront and frontLane or backLane -- 3149
end -- 3132
function Play.prototype.stepPartner(self, p, dt) -- 3153
	local a = self.partner -- 3154
	if not a.alive then -- 3154
		return -- 3156
	end -- 3156
	a.crouch = false -- 3158
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3159
	a.vx = 0 -- 3160
	a.depthSpeed = 0 -- 3161
	self:fallY(a, dt) -- 3162
end -- 3153
function Play.prototype.stepEscort(self, dt, input) -- 3169
	local a = self.partner -- 3170
	a.depthSpeed = 0 -- 3171
	if not a.alive then -- 3171
		return -- 3173
	end -- 3173
	if self.room.key == "gatepath" then -- 3173
		if self.carryOn then -- 3173
			return -- 3178
		end -- 3178
		local p = self.player -- 3181
		a.depth = p.depth -- 3182
		a.facing = p.facing -- 3183
		a.crouch = false -- 3184
		a.h = CHILD_H -- 3185
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3186
		a.y = p.y -- 3187
		a.vy = 0 -- 3188
		a.vx = p.vx -- 3189
		a.onGround = p.onGround -- 3190
		return -- 3191
	end -- 3191
	if not self:escortOn() then -- 3191
		a.vx = 0 -- 3194
		self:fallY(a, dt) -- 3195
		return -- 3196
	end -- 3196
	local p = self.player -- 3198
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3199
	local hadKnock1 = self.escort.knock1 -- 3200
	local hadKnock2 = self.escort.knock2 -- 3201
	self.calmConsumed = self.escort:update( -- 3202
		input, -- 3202
		p.x, -- 3202
		p.facing, -- 3202
		a.x, -- 3202
		dist -- 3202
	) -- 3202
	if not hadKnock1 and self.escort.knock1 then -- 3202
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3205
	end -- 3205
	if not hadKnock2 and self.escort.knock2 then -- 3205
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3208
	end -- 3208
	a.crouch = self.escort.crouchPose -- 3210
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3211
	if self.escort.stopped then -- 3211
		a.vx = 0 -- 3213
		a.depthSpeed = 0 -- 3214
		resetNavState(self.partnerNav) -- 3215
		self:fallY(a, dt) -- 3216
		return -- 3217
	end -- 3217
	local world = self:npcNavWorld(false) -- 3219
	local followFace = self:updatePartnerFollowFacing(dt) -- 3220
	local desiredX = self.escort.targetX -- 3221
	local desiredDepth = self.escort.state == "follow" and p.depth or 0 -- 3222
	if self.escort.state == "follow" then -- 3222
		local rawX = p.x - followFace * 30 -- 3224
		local safe = projectSafeTarget( -- 3225
			world, -- 3225
			rawX, -- 3225
			p.depth, -- 3225
			p.x, -- 3225
			p.depth, -- 3225
			a.y, -- 3225
			a.w, -- 3225
			a.h, -- 3225
			ACTOR_DEPTH_HALF -- 3225
		) -- 3225
		desiredX = safe.x -- 3226
		desiredDepth = safe.depth -- 3227
	end -- 3227
	local res = stepNpcNav25D(world, { -- 3229
		x = a.x, -- 3230
		y = a.y, -- 3231
		depth = a.depth, -- 3232
		w = a.w, -- 3233
		h = a.h, -- 3234
		halfD = ACTOR_DEPTH_HALF, -- 3235
		targetX = desiredX, -- 3236
		targetDepth = desiredDepth, -- 3237
		moveSpeed = CHILD_SPEED, -- 3238
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3239
		dt = dt, -- 3240
		arriveX = 6, -- 3241
		arriveDepth = 0.25, -- 3242
		jumpableMaxH = 44, -- 3243
		allowJumpBlocked = true, -- 3244
		probeDist = 28, -- 3245
		stuckThreshold = 18 -- 3246
	}, self.partnerNav) -- 3246
	a.x = res.x -- 3248
	a.depth = res.depth -- 3249
	a.vx = res.vx -- 3250
	a.depthSpeed = res.depthSpeed -- 3251
	if res.movedDirX ~= 0 then -- 3251
		a.facing = res.movedDirX -- 3253
	end -- 3253
	local canJumpDepthLow = res.blockedDepth and res.blockerDepth ~= nil and res.blockerDepth.y1 - a.y <= 44 and self.partnerNav.bypassDepth == nil -- 3256
	if a.onGround and not a.crouch and (res.canJumpBlocker or canJumpDepthLow) then -- 3256
		a.vy = CHILD_JUMP -- 3261
		a.onGround = false -- 3262
	end -- 3262
	self:fallY(a, dt) -- 3264
end -- 3169
function Play.prototype.escortOn(self) -- 3268
	if self.room.key == "tutorial" then -- 3268
		return not self.childMode -- 3270
	end -- 3270
	if self.room.key == "checkpoint" then -- 3270
		return true -- 3273
	end -- 3273
	if self.room.key == "gatepath" then -- 3273
		return true -- 3276
	end -- 3276
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3276
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3279
	end -- 3279
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3279
		return true -- 3283
	end -- 3283
	return self.room.key == "street" -- 3285
end -- 3268
function Play.prototype.storyLocked(self) -- 3289
	if self.caughtT > 0 then -- 3289
		return true -- 3291
	end -- 3291
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3291
		return true -- 3295
	end -- 3295
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3295
		return true -- 3298
	end -- 3298
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3298
		return true -- 3301
	end -- 3301
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3301
		return true -- 3304
	end -- 3304
	if self.craftBench.active then -- 3304
		return true -- 3308
	end -- 3308
	return false -- 3310
end -- 3289
function Play.prototype.swapToChild(self, x) -- 3314
	local tmp = self.player -- 3315
	self.player = self.partner -- 3316
	self.partner = tmp -- 3317
	self.childMode = true -- 3318
	self.player.alive = true -- 3319
	self.player.x = self.ox + x -- 3320
	self.player.y = 0 -- 3321
	self.player.depth = 0 -- 3322
	self.player.depthSpeed = 0 -- 3323
	self.player.vy = 0 -- 3324
	self.player.vx = 0 -- 3325
	self.player.onGround = true -- 3326
	self.player.crouch = false -- 3327
	self.player.h = CHILD_H -- 3328
	self.player.facing = 1 -- 3329
	self.player.rollT = 0 -- 3330
	self.coyoteT = 0 -- 3331
	self.jumpBufT = 0 -- 3332
	self.playerJumped = false -- 3333
	self.jumpCutActive = false -- 3334
	self.partner.alive = true -- 3335
	self.cam.x = self.player.x -- 3336
end -- 3314
function Play.prototype.swapToSoldier(self, x, childX) -- 3340
	local tmp = self.player -- 3341
	self.player = self.partner -- 3342
	self.partner = tmp -- 3343
	self.childMode = false -- 3344
	self.player.alive = true -- 3345
	self.player.x = self.ox + x -- 3346
	self.player.y = 0 -- 3347
	self.player.depth = 0 -- 3348
	self.player.depthSpeed = 0 -- 3349
	self.player.vy = 0 -- 3350
	self.player.vx = 0 -- 3351
	self.player.onGround = true -- 3352
	self.player.crouch = false -- 3353
	self.player.h = SOLDIER_H -- 3354
	self.player.facing = 1 -- 3355
	self.player.rollT = 0 -- 3356
	self.coyoteT = 0 -- 3357
	self.jumpBufT = 0 -- 3358
	self.playerJumped = false -- 3359
	self.jumpCutActive = false -- 3360
	self.partner.alive = true -- 3361
	self.partner.x = self.ox + childX -- 3362
	self.partner.y = 0 -- 3363
	self.partner.depth = 0 -- 3364
	self.partner.depthSpeed = 0 -- 3365
	self.partner.vx = 0 -- 3366
	self.partner.vy = 0 -- 3367
	self.partner.onGround = true -- 3368
	self.partner.crouch = true -- 3369
	self.partner.h = CHILD_CROUCH_H -- 3370
	self.cam.x = self.player.x -- 3371
end -- 3340
function Play.prototype.stepStory(self, dt, input) -- 3375
	if self.room.key == "city_night" then -- 3375
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3375
			self:stepGate(dt, input) -- 3378
		else -- 3378
			self:stepPrologue(dt, input) -- 3380
		end -- 3380
		return -- 3382
	end -- 3382
	if self.room.key == "prologue" then -- 3382
		self:stepPrologue(dt, input) -- 3385
	elseif self.room.key == "street" then -- 3385
		self:stepStreet(dt, input) -- 3387
	elseif self.room.key == "gate" then -- 3387
		self:stepGate(dt, input) -- 3389
	elseif self.room.key == "gatepath" then -- 3389
		self:stepGatePath() -- 3391
	elseif self.room.key == "tower" then -- 3391
		self:stepTower(dt, input) -- 3393
	elseif self.room.key == "museum" then -- 3393
		self:stepMuseum(dt, input) -- 3395
	end -- 3395
end -- 3375
function Play.prototype.canPersistProgress(self) -- 3401
	return not self.isCampaign and self.run.source == "official" -- 3402
end -- 3401
function Play.prototype.wellWindow(self) -- 3406
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3407
end -- 3406
function Play.prototype.nearWell(self) -- 3412
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3413
end -- 3412
function Play.prototype.pickWell(self) -- 3421
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3421
		return false -- 3423
	end -- 3423
	self.phase = "prologue-well" -- 3425
	self.phaseTick = 0 -- 3426
	self.wellOpen = false -- 3427
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3428
	self:log("旧井拾取") -- 3429
	return true -- 3430
end -- 3421
function Play.prototype.stepPrologue(self, dt, input) -- 3433
	local child = self.partner -- 3434
	if self.museumReturn then -- 3434
		self.museumReturn = false -- 3437
		self.phase = "prologue-wait" -- 3438
		self.phaseTick = 0 -- 3439
		self.player.x = self.ox + 260 -- 3440
		self.player.y = 0 -- 3441
		self.player.depth = 0 -- 3442
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3443
	end -- 3443
	if self.phase == "prologue-wake" then -- 3443
		self.introTick = self.introTick + 1 -- 3447
		if self.introTick == 60 then -- 3447
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3449
		end -- 3449
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3449
			self.phase = "prologue-shadow" -- 3452
			self.introTick = 0 -- 3453
			self:flashSet("门缝里两道影子", 1.2) -- 3454
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3455
		end -- 3455
		return -- 3457
	end -- 3457
	if self.phase == "prologue-shadow" then -- 3457
		self.introTick = self.introTick + 1 -- 3460
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3460
			self.phase = "prologue-escape" -- 3463
			self.introTick = 0 -- 3464
			self.escapeRemaining = self.escapeDuration -- 3465
			self.escapeRetryCount = 0 -- 3466
			self:swapToChild(100) -- 3467
			self:flashSet( -- 3468
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3468
				1.6 -- 3468
			) -- 3468
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3469
		end -- 3469
		return -- 3473
	end -- 3473
	if self.phase == "prologue-escape" then -- 3473
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3476
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3476
			self.phase = "prologue-hide" -- 3479
			self.introTick = 0 -- 3480
			self.player.vx = 0 -- 3481
			self.player.crouch = true -- 3482
			self.player.h = CHILD_CROUCH_H -- 3483
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3484
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3485
			return -- 3489
		end -- 3489
		if self.escapeRemaining <= 0 then -- 3489
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3493
			self.player.x = self.ox + 100 -- 3494
			self.player.y = 0 -- 3495
			self.player.depth = 0 -- 3496
			self.player.vx = 0 -- 3497
			self.player.vy = 0 -- 3498
			self.escapeRemaining = self.escapeDuration -- 3499
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3500
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3501
			return -- 3502
		end -- 3502
		return -- 3504
	end -- 3504
	if self.phase == "prologue-hide" then -- 3504
		self.introTick = self.introTick + 1 -- 3507
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3507
			self.phase = "prologue-wait" -- 3510
			self.phaseTick = 0 -- 3511
			self.introTick = 0 -- 3512
			self:swapToSoldier(260, 300) -- 3513
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3514
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3515
		end -- 3515
		return -- 3517
	end -- 3517
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3520
	if self.phase == "prologue-wait" then -- 3520
		child.crouch = true -- 3522
		child.h = CHILD_CROUCH_H -- 3523
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3523
			self:pickWell() -- 3525
			return -- 3526
		end -- 3526
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3526
			self.archive.museumPhase = "well_reflect" -- 3531
			self.archiveDirty = true -- 3532
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3533
			return -- 3534
		end -- 3534
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3536
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3538
		if near and input.interact.pressed then -- 3538
			self.phase = "prologue-give" -- 3540
			self.phaseTick = 0 -- 3541
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3542
		end -- 3542
		return -- 3544
	end -- 3544
	if self.phase == "prologue-well" then -- 3544
		self.phaseTick = self.phaseTick + 1 -- 3548
		if self.phaseTick == 12 then -- 3548
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3550
		elseif self.phaseTick >= 30 then -- 3550
			self.phase = "prologue-wait" -- 3552
			self.phaseTick = 0 -- 3553
			self.wellTaken = true -- 3554
			self.wellOpen = false -- 3555
			self.run.archive.artifactOwned = true -- 3556
			self.archiveDirty = true -- 3557
			self:emit("artifactFound", { -- 3558
				x = self.ox + self.wellX, -- 3559
				y = 0, -- 3559
				room = "prologue", -- 3559
				once = true, -- 3559
				source = self.run.source -- 3560
			}) -- 3560
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3562
			self:log("井底取到时间穿梭器") -- 3563
		end -- 3563
		return -- 3565
	end -- 3565
	if self.phase == "prologue-give" then -- 3565
		self.phaseTick = self.phaseTick + 1 -- 3568
		if self.phaseTick == 36 then -- 3568
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3570
		elseif self.phaseTick == 108 then -- 3570
			self:flashSet("托孤字条折进红布袋", 1) -- 3572
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3572
			self.phase = "prologue-follow" -- 3574
			self.phaseTick = 0 -- 3575
			child.crouch = false -- 3576
			child.h = CHILD_H -- 3577
			self:flashSet("她跟上了", 1.2) -- 3578
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3579
		end -- 3579
		return -- 3581
	end -- 3581
	if self.room.key == "city_night" then -- 3581
		if self.player.x >= self.ox + 660 then -- 3581
			self.phase = "city-explore" -- 3586
			self.phaseTick = 0 -- 3587
			self.run.joined = true -- 3588
			self.hp = self.maxHp -- 3589
			self.checkpoint = 660 -- 3590
			self.sessionDirty = true -- 3591
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3592
		end -- 3592
		return -- 3594
	end -- 3594
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3594
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3597
		self:requestRoom(next, "序章跟到门口") -- 3598
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3599
	end -- 3599
end -- 3433
function Play.prototype.stepCityNight(self, dt, input) -- 3604
	local p = self.player -- 3605
	if self.reloadT > 0 then -- 3605
		self.reloadT = self.reloadT - 1 -- 3607
	end -- 3607
	if self.bracedShield ~= nil then -- 3607
		self.bracedShield.x = p.x + p.facing * 26 -- 3610
		self.bracedShield.y = p.y -- 3611
		local shBox = __TS__ArrayFind( -- 3612
			self.boxes, -- 3612
			function(____, b) return b.id == "braced_shield" end -- 3612
		) -- 3612
		if shBox ~= nil then -- 3612
			shBox.x0 = self.bracedShield.x - 15 -- 3614
			shBox.x1 = self.bracedShield.x + 15 -- 3615
			shBox.y0 = self.bracedShield.y -- 3616
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3617
		end -- 3617
	end -- 3617
	local i = 0 -- 3621
	do -- 3621
		i = 0 -- 3622
		while i < #self.pickups do -- 3622
			do -- 3622
				local pk = self.pickups[i + 1] -- 3623
				if self.run.taken[pk.id] == true then -- 3623
					goto __continue547 -- 3625
				end -- 3625
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3627
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3628
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3628
					goto __continue547 -- 3630
				end -- 3630
				if self:addItem(pk.kind) then -- 3630
					self.run.taken[pk.id] = true -- 3633
					self:flashSet("拾取 " .. pk.label, 1) -- 3634
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3635
				end -- 3635
			end -- 3635
			::__continue547:: -- 3635
			i = i + 1 -- 3622
		end -- 3622
	end -- 3622
	self.calmConsumed = false -- 3639
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3639
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3642
		local hadK1 = self.escort.knock1 -- 3643
		local hadK2 = self.escort.knock2 -- 3644
		self.calmConsumed = self.escort:update( -- 3645
			input, -- 3645
			p.x, -- 3645
			p.facing, -- 3645
			self.partner.x, -- 3645
			dist -- 3645
		) -- 3645
		if not hadK1 and self.escort.knock1 then -- 3645
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3647
		end -- 3647
		if not hadK2 and self.escort.knock2 then -- 3647
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3650
		end -- 3650
		self.partner.crouch = self.escort.crouchPose -- 3652
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3653
	end -- 3653
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3656
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3656
		local b = self:nearbyCampaignMechanism() -- 3658
		if b ~= nil then -- 3658
			self:useInteract(b) -- 3660
		else -- 3660
			self:useTacticalItem() -- 3662
		end -- 3662
	end -- 3662
	self:stepCampaignCart(dt, input) -- 3665
	local prevZone = self.cityZone -- 3668
	if p.x >= 5340 then -- 3668
		self.cityZone = 3 -- 3670
	elseif p.x >= 2740 then -- 3670
		self.cityZone = 2 -- 3672
	elseif p.x >= 940 then -- 3672
		self.cityZone = 1 -- 3674
	else -- 3674
		self.cityZone = 0 -- 3676
	end -- 3676
	if self.cityZone ~= prevZone then -- 3676
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3676
			self.checkpoint = 980 -- 3680
			self.sessionDirty = true -- 3681
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3681
			self.checkpoint = 2780 -- 3683
			self.sessionDirty = true -- 3684
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3684
			self.checkpoint = 5520 -- 3686
			self.sessionDirty = true -- 3687
		end -- 3687
	end -- 3687
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3687
		self.checkpoint = 3940 -- 3691
		self.sessionDirty = true -- 3692
	end -- 3692
	if p.x >= 5540 then -- 3692
		self.phase = "gate-idle" -- 3697
		self.phaseTick = 0 -- 3698
		self.gateTick = 0 -- 3699
		self.gateSpawned = 0 -- 3700
		self.enemies = {} -- 3701
		self.hp = self.maxHp -- 3702
		self.checkpoint = 5540 -- 3703
		self.sessionDirty = true -- 3704
		self.escort.fear = 0 -- 3705
		self.escort.state = "follow" -- 3706
		self.partner.crouch = false -- 3707
		self.partner.h = CHILD_H -- 3708
		if self.partner.x < 5460 then -- 3708
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3710
		end -- 3710
		resetNavState(self.partnerNav) -- 3712
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3713
	end -- 3713
end -- 3604
function Play.prototype.stepStreet(self, dt, input) -- 3718
	local p = self.player -- 3719
	local c = self.partner -- 3720
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3720
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3722
		self:requestRoom(next, "两人都到街尾") -- 3723
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3724
	end -- 3724
end -- 3718
function Play.prototype.spawnGateWave(self) -- 3728
	local ____self_120, ____gateSpawned_121 = self, "gateSpawned" -- 3728
	local ____self_gateSpawned_122 = ____self_120[____gateSpawned_121] -- 3728
	____self_120[____gateSpawned_121] = ____self_gateSpawned_122 + 1 -- 3729
	local idx = ____self_gateSpawned_122 -- 3729
	local ____opt_123 = self.room.story -- 3729
	local g = ____opt_123 and ____opt_123.gate -- 3730
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3731
	local enemy = { -- 3732
		x = baseSpawnX + idx * 62, -- 3733
		y = 0, -- 3733
		w = 26, -- 3733
		h = 84, -- 3733
		alive = true, -- 3734
		hitT = 0, -- 3734
		warnT = 0, -- 3734
		fireCd = 90 + idx * 45 -- 3734
	} -- 3734
	local ____self_enemies_125 = self.enemies -- 3734
	____self_enemies_125[#____self_enemies_125 + 1] = enemy -- 3736
	return enemy -- 3737
end -- 3728
function Play.prototype.restoreGateSession(self, s) -- 3741
	local ____opt_126 = self.room.story -- 3741
	local g = ____opt_126 and ____opt_126.gate -- 3742
	if g == nil then -- 3742
		return -- 3743
	end -- 3743
	self.gateFailCount = s.gateFailCount or 0 -- 3744
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3744
		return -- 3745
	end -- 3745
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3746
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3747
	self.gateRestartArmed = not self.gateNeedConfirm -- 3748
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3748
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3748
			local px = math.max( -- 3751
				self.room.minX + self.partner.w / 2, -- 3751
				math.min(g.waitX, s.partnerX) -- 3751
			) -- 3751
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3752
		end -- 3752
		return -- 3754
	end -- 3754
	self.partner.x = g.waitX -- 3756
	if s.phase ~= "gate-hold" then -- 3756
		return -- 3757
	end -- 3757
	self.phase = "gate-hold" -- 3758
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3759
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3759
		local ____opt_128 = s.gateEnemies -- 3759
		local saved = ____opt_128 and ____opt_128[self.gateSpawned + 1] -- 3761
		local enemy = self:spawnGateWave() -- 3762
		if saved ~= nil then -- 3762
			enemy.x = math.max( -- 3765
				self.room.minX, -- 3765
				math.min(self.room.maxX, saved.x) -- 3765
			) -- 3765
			enemy.alive = saved.alive -- 3766
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3767
			enemy.fireCd = saved.fireCd -- 3768
		end -- 3768
	end -- 3768
end -- 3741
function Play.prototype.stepGate(self, dt, input) -- 3774
	local ____temp_130 -- 3775
	if self.room.story == nil then -- 3775
		____temp_130 = nil -- 3775
	else -- 3775
		____temp_130 = self.room.story.gate -- 3775
	end -- 3775
	local g = ____temp_130 -- 3775
	if g == nil then -- 3775
		return -- 3777
	end -- 3777
	local p = self.player -- 3779
	if self.gateBarrierFlashCd > 0 then -- 3779
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3781
	end -- 3781
	if self.phase == "gate-idle" then -- 3781
		local a = self.partner -- 3787
		local gap = g.waitX - a.x -- 3788
		if math.abs(gap) > 3 then -- 3788
			local world = self:npcNavWorld(false) -- 3790
			local res = stepNpcNav25D(world, { -- 3791
				x = a.x, -- 3792
				y = a.y, -- 3793
				depth = a.depth, -- 3794
				w = a.w, -- 3795
				h = CHILD_H, -- 3796
				halfD = ACTOR_DEPTH_HALF, -- 3797
				targetX = g.waitX, -- 3798
				targetDepth = 0, -- 3799
				moveSpeed = CHILD_SPEED, -- 3800
				depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3801
				dt = dt, -- 3802
				arriveX = 3, -- 3803
				arriveDepth = 0.5, -- 3804
				jumpableMaxH = 44, -- 3805
				allowJumpBlocked = true, -- 3806
				probeDist = 28, -- 3807
				stuckThreshold = 18 -- 3808
			}, self.partnerNav) -- 3808
			a.x = res.x -- 3810
			a.depth = res.depth -- 3811
			a.vx = res.vx -- 3812
			a.depthSpeed = res.depthSpeed -- 3813
			a.facing = res.movedDirX ~= 0 and res.movedDirX or (gap > 0 and 1 or -1) -- 3814
			if res.canJumpBlocker and a.onGround then -- 3814
				a.vy = CHILD_JUMP -- 3816
				a.onGround = false -- 3817
			end -- 3817
			self:fallY(a, dt) -- 3819
		else -- 3819
			a.vx = 0 -- 3821
			a.x = g.waitX -- 3822
			resetNavState(self.partnerNav) -- 3823
			local previousDepth = a.depth -- 3825
			local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3826
			self:slideDepth( -- 3827
				a, -- 3827
				math.max( -- 3827
					-travel, -- 3827
					math.min(travel, 0 - previousDepth) -- 3827
				) -- 3827
			) -- 3827
			a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3828
			self:fallY(a, dt) -- 3829
		end -- 3829
		local nearWinch = self:isNearGateWinchZone(p) -- 3832
		local atWinch = self:isAtGateWinch(p) -- 3833
		local atWait = self:isGatePartnerReady() -- 3834
		local function snapWinchIfNeeded() -- 3835
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3835
				local winchLeft = g.winchX - 78 -- 3837
				local winchRight = g.winchX - 18 -- 3838
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3839
				self:placeActorSafely(p, snapX, 0, 0) -- 3840
			end -- 3840
		end -- 3835
		if self.gateNeedConfirm then -- 3835
			if not input.interact.held then -- 3835
				self.gateRestartArmed = true -- 3847
			end -- 3847
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3847
				snapWinchIfNeeded() -- 3850
				self.gateNeedConfirm = false -- 3851
				self.gateRestartArmed = true -- 3852
				self.phase = "gate-hold" -- 3853
				self.gateTick = 0 -- 3854
				self.gateSpawned = 0 -- 3855
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3856
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3857
			end -- 3857
			return -- 3859
		end -- 3859
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3859
			snapWinchIfNeeded() -- 3862
			self.phase = "gate-hold" -- 3863
			self.gateTick = 0 -- 3864
			self.gateSpawned = 0 -- 3865
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3866
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3867
		end -- 3867
		return -- 3869
	end -- 3869
	if self.phase == "gate-hold" then -- 3869
		self.gateTick = self.gateTick + 1 -- 3872
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3872
			local idx = self.gateSpawned -- 3875
			self:spawnGateWave() -- 3876
			self:flashSet( -- 3877
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3877
				0.9 -- 3877
			) -- 3877
		end -- 3877
		if self.gateTick == 900 then -- 3877
			self:flashSet("棚布落下", 1) -- 3880
		elseif self.gateTick == 2100 then -- 3880
			self:flashSet("门底透进冷光了", 1) -- 3882
		end -- 3882
		if self.gateTick >= g.holdTicks then -- 3882
			self:captureGateBlood() -- 3887
			self.phase = "gate-send" -- 3888
			self.phaseTick = 0 -- 3889
			self.enemies = {} -- 3891
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3892
		end -- 3892
		return -- 3894
	end -- 3894
	if self.phase == "gate-send" then -- 3894
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3897
		if near and input.interact.pressed then -- 3897
			self:commitRoute() -- 3901
			self:swapToChild(g.doorX + 30) -- 3902
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3903
			self.phaseTick = 0 -- 3904
			self.countTick = 0 -- 3905
			self.gateCountDoneEmitted = false -- 3906
			self.countArmed = false -- 3908
			self.countPrevMove = input.moveX -- 3909
			self:flashSet("门开了 · 送她出去", 1.8) -- 3910
		end -- 3910
		return -- 3912
	end -- 3912
	if self.phase == "gate-farewell" then -- 3912
		self.phaseTick = self.phaseTick + 1 -- 3915
		self.countPrevMove = input.moveX -- 3916
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3916
			self.phase = "gate-count" -- 3918
			self.phaseTick = 0 -- 3919
			self.countTick = 0 -- 3920
			self.gateCountDoneEmitted = false -- 3921
			self.countArmed = false -- 3922
		end -- 3922
		return -- 3924
	end -- 3924
	if self.phase == "gate-count" then -- 3924
		self.countTick = self.countTick + 1 -- 3927
		if self.countTick == 360 then -- 3927
			self:flashSet("门关上", 0.9) -- 3929
		end -- 3929
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3929
			self.gateCountDoneEmitted = true -- 3932
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3933
			if self.storyRoute == "soldier" then -- 3933
				self.phase = "gate-wait" -- 3939
				self.phaseTick = 0 -- 3940
				self.knocks = 1 -- 3941
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3942
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3944
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3945
			else -- 3945
				self:flashSet("数到二十", 2.2) -- 3947
			end -- 3947
		end -- 3947
		local prevMove = self.countPrevMove -- 3952
		self.countPrevMove = input.moveX -- 3953
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3953
			if prevMove <= 0 and input.moveX > 0 then -- 3953
				self.countArmed = true -- 3956
			end -- 3956
			if self.countArmed and input.moveX > 0 then -- 3956
				self.phase = "gate-walk" -- 3959
				self.phaseTick = 0 -- 3960
				self:flashSet("她迈出第一步", 1.4) -- 3961
				self:emit("storyExit", { -- 3962
					route = "child", -- 3962
					via = "walk", -- 3962
					countTick = self.countTick, -- 3962
					hp = self.hp, -- 3962
					maxHp = self.maxHp -- 3962
				}) -- 3962
			end -- 3962
		end -- 3962
		return -- 3965
	end -- 3965
	if self.phase == "gate-wait" then -- 3965
		self.phaseTick = self.phaseTick + 1 -- 3969
		if self.phaseTick == 12 then -- 3969
			self.knocks = 2 -- 3971
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3972
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3973
		end -- 3973
		local held = input.interact.held or self.intentGateReunionHold -- 3975
		if not held then -- 3975
			if self.handTicks > 0 then -- 3975
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3978
			end -- 3978
			self.handTicks = 0 -- 3980
			self.handArmed = true -- 3981
			return -- 3982
		end -- 3982
		if self.handArmed then -- 3982
			self.handTicks = self.handTicks + 1 -- 3985
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3985
				self.intentGateReunionHold = false -- 3987
				self.phase = "gate-hand" -- 3988
				self.phaseTick = 0 -- 3989
				self.handDone = true -- 3990
				self.tied = true -- 3991
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3992
				if not self.lineSaid then -- 3992
					self.lineSaid = true -- 3994
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3995
				end -- 3995
				self:flashSet("我们走吧。", 3) -- 3997
			end -- 3997
		end -- 3997
		return -- 4000
	end -- 4000
	if self.phase == "gate-hand" then -- 4000
		self.phaseTick = self.phaseTick + 1 -- 4004
		if self.phaseTick == 30 then -- 4004
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 4006
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 4006
			self:emit("storyExit", { -- 4008
				route = "soldier", -- 4008
				via = "hand", -- 4008
				handTicks = self.handTicks, -- 4008
				hp = self.hp, -- 4008
				maxHp = self.maxHp -- 4008
			}) -- 4008
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 4009
			self:requestRoom(nextMale, "牵手同行") -- 4010
		end -- 4010
		return -- 4012
	end -- 4012
	if self.phase == "gate-walk" then -- 4012
		if self.player.x >= g.exitX then -- 4012
			self:requestRoom("outside", "走出城门") -- 4017
			self:flashSet("出城门 · 城外", 1.4) -- 4018
		end -- 4018
	end -- 4018
end -- 3774
function Play.prototype.captureGateBlood(self) -- 4027
	self.hpAtGate = self.hp -- 4028
	self.maxHpAtGate = self.maxHp -- 4029
end -- 4027
function Play.prototype.commitRoute(self) -- 4036
	if self.storySettled then -- 4036
		return -- 4038
	end -- 4038
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 4040
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 4041
	self.hpAtGate = hp -- 4042
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 4043
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 4044
	self.storySettled = true -- 4045
	self.sessionDirty = true -- 4046
	self:emit("storyRouteLocked", { -- 4047
		route = self.storyRoute, -- 4048
		hp = self.hp, -- 4048
		maxHp = self.maxHp, -- 4048
		hpAtGate = self.hpAtGate, -- 4049
		maxHpAtGate = self.maxHpAtGate -- 4049
	}) -- 4049
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 4051
end -- 4036
function Play.prototype.syncStory(self) -- 4055
	local s = self.run.story -- 4056
	if s == nil then -- 4056
		return -- 4058
	end -- 4058
	s.hp = self.hp -- 4060
	s.maxHp = self.maxHp -- 4061
	s.route = self.storyRoute -- 4062
	s.settled = self.storySettled -- 4063
	s.hpAtGate = self.hpAtGate -- 4064
	s.maxHpAtGate = self.maxHpAtGate -- 4065
	s.handDone = self.handDone -- 4066
	s.lineSaid = self.lineSaid -- 4067
	s.tied = self.tied -- 4068
	s.carry = self.carryOn -- 4069
	s.museumReturn = self.museumReturn -- 4070
	s.escortDone = self.escortDone -- 4071
	s.craftedWeapon = self.run.story.craftedWeapon -- 4072
	s.equippedWeapon = self.equippedWeapon -- 4073
	s.ending = self.run.story.ending -- 4074
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 4074
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 4074
			s.phase = self.phase -- 4079
			s.phaseTick = self.phaseTick -- 4080
		end -- 4080
	end -- 4080
	if self:isGateLike() then -- 4080
		s.countTick = self.countTick -- 4084
		s.handTicks = self.handTicks -- 4085
	end -- 4085
	if self.room.key == "prologue" then -- 4085
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 4085
			s.phase = self.phase -- 4090
			s.phaseTick = self.phaseTick -- 4091
		end -- 4091
	end -- 4091
	if self.room.key == "tower" then -- 4091
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 4091
			s.phase = self.phase -- 4097
			s.phaseTick = self.phaseTick -- 4098
		end -- 4098
	end -- 4098
end -- 4055
function Play.prototype.stepGatePath(self) -- 4104
	local ____temp_131 -- 4105
	if self.room.story == nil then -- 4105
		____temp_131 = nil -- 4105
	else -- 4105
		____temp_131 = self.room.story.gatepath -- 4105
	end -- 4105
	local gp = ____temp_131 -- 4105
	if self.phase == "gatepath-start" then -- 4105
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 4105
			self.carryOn = true -- 4108
			self.phase = "gatepath-carry" -- 4109
			self.phaseTick = 0 -- 4110
			self.pathDone = true -- 4111
			self.escortDone = false -- 4112
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 4113
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4114
			self:flashSet("蹲下 · 背起小满", 2.6) -- 4115
		end -- 4115
		return -- 4117
	end -- 4117
	if self.phase == "gatepath-carry" then -- 4117
		self.phaseTick = self.phaseTick + 1 -- 4120
		if self.phaseTick == 20 then -- 4120
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 4122
		end -- 4122
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 4122
			self:requestRoom(gp.next, "背负进首战") -- 4125
			self:flashSet("背上她 · 巷口有脚步", 2) -- 4126
		end -- 4126
	end -- 4126
end -- 4104
function Play.prototype.carryPose(self) -- 4135
	local p = self.player -- 4136
	local a = self.partner -- 4137
	a.alive = true -- 4138
	a.x = p.x - p.facing * 12 -- 4139
	a.y = p.y + 26 -- 4140
	a.depth = p.depth -- 4141
	a.vx = p.vx -- 4142
	a.vy = 0 -- 4143
	a.onGround = true -- 4144
	a.crouch = false -- 4145
	a.h = CHILD_CROUCH_H -- 4146
	a.facing = p.facing -- 4147
end -- 4135
function Play.prototype.stepMuseum(self, dt, input) -- 4155
	self.partner.alive = false -- 4156
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4157
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 or math.abs(self.player.x - (self.ox + 638)) <= 104 -- 4160
	local nearLamp = self.player.x >= self.ox + 1058 and self.player.x <= self.ox + 1360 -- 4162
	local intentTarget = self.pendingMuseumIntentTarget -- 4163
	self.pendingMuseumIntentTarget = "" -- 4164
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4165
	if self.phase == "museum-cabinet" then -- 4165
		if intentTarget == "lamp_direct" and nearLamp then -- 4165
			self:emit( -- 4168
				"museumStep", -- 4168
				{ -- 4168
					step = "cabinet", -- 4168
					x = self.ox + 638, -- 4168
					persisted = self:canPersistProgress() -- 4168
				} -- 4168
			) -- 4168
			self:emit( -- 4169
				"museumStep", -- 4169
				{ -- 4169
					step = "hall", -- 4169
					x = self.ox + mu.hallX, -- 4169
					persisted = self:canPersistProgress() -- 4169
				} -- 4169
			) -- 4169
			self.phase = "museum-return" -- 4170
			self.phaseTick = 0 -- 4171
			if self:canPersistProgress() then -- 4171
				self.archive.museumPhase = "return_cabinet" -- 4173
				self.archiveDirty = true -- 4174
			end -- 4174
			self:emit( -- 4176
				"museumStep", -- 4176
				{ -- 4176
					step = "lamp", -- 4176
					x = self.ox + 1140, -- 4176
					persisted = self:canPersistProgress() -- 4176
				} -- 4176
			) -- 4176
			self:flashSet("灯 · 转向西窗", 1.8) -- 4177
			return -- 4178
		end -- 4178
		if atCase and interactHit or intentTarget == "cabinet" then -- 4178
			self.phase = "museum-hall" -- 4181
			self.phaseTick = 0 -- 4182
			if self:canPersistProgress() then -- 4182
				self.archive.museumPhase = "hall_walk" -- 4184
				self.archiveDirty = true -- 4185
			end -- 4185
			self:emit( -- 4187
				"museumStep", -- 4187
				{ -- 4187
					step = "cabinet", -- 4187
					x = self.ox + mu.cabinetX, -- 4187
					persisted = self:canPersistProgress() -- 4187
				} -- 4187
			) -- 4187
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4188
		end -- 4188
		return -- 4190
	end -- 4190
	if self.phase == "museum-hall" then -- 4190
		if intentTarget == "lamp_direct" and nearLamp then -- 4190
			self:emit( -- 4194
				"museumStep", -- 4194
				{ -- 4194
					step = "hall", -- 4194
					x = self.ox + mu.hallX, -- 4194
					persisted = self:canPersistProgress() -- 4194
				} -- 4194
			) -- 4194
			self.phase = "museum-return" -- 4195
			self.phaseTick = 0 -- 4196
			if self:canPersistProgress() then -- 4196
				self.archive.museumPhase = "return_cabinet" -- 4198
				self.archiveDirty = true -- 4199
			end -- 4199
			self:emit( -- 4201
				"museumStep", -- 4201
				{ -- 4201
					step = "lamp", -- 4201
					x = self.ox + mu.lampX, -- 4201
					persisted = self:canPersistProgress() -- 4201
				} -- 4201
			) -- 4201
			self:flashSet("灯 · 转向西窗", 1.8) -- 4202
			return -- 4203
		end -- 4203
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4203
			self.phase = "museum-lamp" -- 4206
			self.phaseTick = 0 -- 4207
			if self:canPersistProgress() then -- 4207
				self.archive.museumPhase = "lamp_turn" -- 4209
				self.archiveDirty = true -- 4210
			end -- 4210
			self:emit( -- 4212
				"museumStep", -- 4212
				{ -- 4212
					step = "hall", -- 4212
					x = self.ox + mu.hallX, -- 4212
					persisted = self:canPersistProgress() -- 4212
				} -- 4212
			) -- 4212
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4213
		end -- 4213
		return -- 4215
	end -- 4215
	if self.phase == "museum-lamp" then -- 4215
		if nearLamp and interactHit then -- 4215
			self.phase = "museum-return" -- 4219
			self.phaseTick = 0 -- 4220
			if self:canPersistProgress() then -- 4220
				self.archive.museumPhase = "return_cabinet" -- 4222
				self.archiveDirty = true -- 4223
			end -- 4223
			self:emit( -- 4225
				"museumStep", -- 4225
				{ -- 4225
					step = "lamp", -- 4225
					x = self.ox + mu.lampX, -- 4225
					persisted = self:canPersistProgress() -- 4225
				} -- 4225
			) -- 4225
			self:flashSet("灯 · 转向西窗", 1.8) -- 4226
		end -- 4226
		return -- 4228
	end -- 4228
	if self.phase == "museum-return" then -- 4228
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4228
			self.phase = "museum-knock" -- 4232
			self.phaseTick = 0 -- 4233
			self:emit( -- 4234
				"museumStep", -- 4234
				{ -- 4234
					step = "knock", -- 4234
					count = 1, -- 4234
					x = self.ox + mu.cabinetX, -- 4234
					persisted = self:canPersistProgress() -- 4234
				} -- 4234
			) -- 4234
			self:flashSet("回柜边 · 第一下", 0.8) -- 4235
		end -- 4235
		return -- 4237
	end -- 4237
	if self.phase == "museum-knock" then -- 4237
		self.phaseTick = self.phaseTick + 1 -- 4240
		if self.phaseTick == 8 then -- 4240
			self:emit( -- 4242
				"museumStep", -- 4242
				{ -- 4242
					step = "knock", -- 4242
					count = 2, -- 4242
					x = self.ox + mu.cabinetX, -- 4242
					persisted = self:canPersistProgress() -- 4242
				} -- 4242
			) -- 4242
			self:flashSet("回柜边 · 第二下", 0.8) -- 4243
		elseif self.phaseTick >= 36 then -- 4243
			self.phase = "museum-done" -- 4245
			self.phaseTick = 0 -- 4246
			if self:canPersistProgress() then -- 4246
				self.archive.museumSeen = true -- 4248
				self.archive.museumPhase = "done" -- 4249
				self.archiveDirty = true -- 4250
			end -- 4250
			self:emit( -- 4252
				"museumDone", -- 4252
				{ -- 4252
					steps = 4, -- 4252
					museumSeen = self.archive.museumSeen, -- 4252
					persisted = self:canPersistProgress() -- 4252
				} -- 4252
			) -- 4252
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4253
			self:log("博物馆 · 回柜边") -- 4254
		end -- 4254
		return -- 4256
	end -- 4256
	if interactHit then -- 4256
		self.museumReturn = true -- 4259
		self:requestRoom("prologue", "回柜边") -- 4260
	end -- 4260
end -- 4155
function Play.prototype.openTowerDoor(self) -- 4264
	self.towerDoorOpen = true -- 4265
	do -- 4265
		local i = 0 -- 4266
		while i < #self.boxes do -- 4266
			if self.boxes[i + 1].id == "tower_door" then -- 4266
				self.boxes[i + 1].hidden = true -- 4268
			end -- 4268
			i = i + 1 -- 4266
		end -- 4266
	end -- 4266
	self.run.story.segments.tower_door = true -- 4271
end -- 4264
function Play.prototype.writeTowerNames(self) -- 4274
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4275
end -- 4274
function Play.prototype.stepTower(self, dt, input) -- 4278
	local ____temp_132 -- 4279
	if self.room.story == nil then -- 4279
		____temp_132 = nil -- 4279
	else -- 4279
		____temp_132 = self.room.story.tower -- 4279
	end -- 4279
	local t = ____temp_132 -- 4279
	if t == nil then -- 4279
		return -- 4281
	end -- 4281
	if self.storyRoute == "soldier" and self.partner.alive then -- 4281
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4285
		local gap = targetX - self.partner.x -- 4286
		if math.abs(gap) > 2 then -- 4286
			local dir = gap > 0 and 1 or -1 -- 4288
			local stepDist = math.min( -- 4289
				math.abs(gap), -- 4289
				SOLDIER_SPEED * dt -- 4289
			) -- 4289
			self.partner.facing = dir -- 4290
			self.partner.vx = dir * SOLDIER_SPEED -- 4291
			local ____self_partner_133, ____x_134 = self.partner, "x" -- 4291
			____self_partner_133[____x_134] = ____self_partner_133[____x_134] + dir * stepDist -- 4292
		else -- 4292
			self.partner.vx = 0 -- 4294
			self.partner.facing = 1 -- 4295
		end -- 4295
		local depthGap = self.player.depth - self.partner.depth -- 4297
		if math.abs(depthGap) > 2 then -- 4297
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4299
			self:slideDepth( -- 4300
				self.partner, -- 4300
				math.max( -- 4300
					-maxD, -- 4300
					math.min(maxD, depthGap) -- 4300
				) -- 4300
			) -- 4300
		end -- 4300
	end -- 4300
	if self.phase == "tower-wait" then -- 4300
		if self:isNearTowerDoor() and input.interact.pressed then -- 4300
			self.phase = "tower-knock" -- 4305
			self.phaseTick = 0 -- 4306
			self.knocks = 1 -- 4307
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4308
			self:flashSet("叩两下 · 第一声", 0.6) -- 4309
		end -- 4309
		return -- 4311
	end -- 4311
	if self.phase == "tower-knock" then -- 4311
		self.phaseTick = self.phaseTick + 1 -- 4314
		local replyFlashTick = math.max( -- 4315
			TOWER_REPLY_TICK + 16, -- 4315
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4315
		) -- 4315
		if self.phaseTick == TOWER_REPLY_TICK then -- 4315
			self.knocks = 2 -- 4317
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4318
			self:flashSet("叩两下 · 第二声", 0.6) -- 4319
		elseif self.phaseTick == replyFlashTick then -- 4319
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4321
		elseif self.phaseTick >= t.knockTicks then -- 4321
			self:openTowerDoor() -- 4323
			self.phase = "tower-enter" -- 4324
			self.phaseTick = 0 -- 4325
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4326
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4327
		end -- 4327
		return -- 4329
	end -- 4329
	if self.phase == "tower-enter" then -- 4329
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 4329
			self.phase = "tower-desk" -- 4333
			self.phaseTick = 0 -- 4334
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4335
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4336
		end -- 4336
		return -- 4338
	end -- 4338
	if self.phase == "tower-desk" then -- 4338
		if not self:isNearTowerDesk() or not input.interact.held then -- 4338
			self.deskHold = 0 -- 4342
			return -- 4343
		end -- 4343
		self.deskHold = self.deskHold + 1 -- 4345
		if self.deskHold == 12 then -- 4345
			self:flashSet("红布袋 · 放在桌上", 1) -- 4347
		elseif self.deskHold == 24 then -- 4347
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4349
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4349
			self.towerHanded = true -- 4351
			self.deskHold = 0 -- 4352
			self.run.story.segments.tower_handover = true -- 4353
			self.phase = "tower-given" -- 4354
			self.phaseTick = 0 -- 4355
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4356
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4361
		end -- 4361
		return -- 4363
	end -- 4363
	if self.phase == "tower-given" then -- 4363
		local soldier = self.storyRoute == "soldier" -- 4368
		self.phaseTick = self.phaseTick + 1 -- 4369
		if self.phaseTick == TOWER_NAME_TICK then -- 4369
			self:writeTowerNames() -- 4371
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4372
		elseif self.phaseTick == 120 then -- 4372
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4374
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4374
			self.phase = "tower-end" -- 4376
			self.phaseTick = 0 -- 4377
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4378
			if not self.run.finished then -- 4378
				self.run.finished = true -- 4380
				local ending = soldier and "reunion" or "lamp" -- 4381
				self.run.story.ending = ending -- 4382
				local ____soldier_135 -- 4385
				if soldier then -- 4385
					____soldier_135 = self.run.story.segments.escort5 == true -- 4386
				else -- 4386
					____soldier_135 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4387
				end -- 4387
				local played = ____soldier_135 -- 4385
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4388
				if official then -- 4388
					if soldier then -- 4388
						self.run.archive.soldierCleared = true -- 4392
					else -- 4392
						self.run.archive.childCleared = true -- 4394
					end -- 4394
					self.archiveDirty = true -- 4396
				end -- 4396
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4398
				self:emit("endingReached", { -- 4399
					route = soldier and "soldier" or "child", -- 4400
					ending = ending, -- 4401
					official = official, -- 4402
					source = self.run.source, -- 4403
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4404
					childCleared = self.run.archive.childCleared, -- 4405
					soldierCleared = self.run.archive.soldierCleared, -- 4406
					artifactOwned = self.run.archive.artifactOwned, -- 4407
					equipped = self.equippedWeapon -- 4408
				}) -- 4408
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4410
			end -- 4410
		end -- 4410
		return -- 4413
	end -- 4413
	self.phaseTick = self.phaseTick + 1 -- 4415
	local held = input.interact.held or input.retry.held -- 4416
	if self.towerEndMustRelease then -- 4416
		if not held then -- 4416
			self.towerEndMustRelease = false -- 4419
		end -- 4419
		return -- 4421
	end -- 4421
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4423
	if self.phaseTick < waitTicks then -- 4423
		if input.interact.pressed or input.retry.pressed then -- 4423
			self.towerEndMustRelease = held -- 4426
		end -- 4426
		return -- 4428
	end -- 4428
	if input.interact.pressed or input.retry.pressed then -- 4428
		self.restartStory = true -- 4432
		self:requestRoom("prologue", "片尾再玩") -- 4433
		self:flashSet("回到序章", 1.4) -- 4434
	end -- 4434
end -- 4278
function Play.prototype.stepChase(self, dt, input) -- 4439
	if self.caughtT > 0 then -- 4439
		self.caughtT = self.caughtT - dt -- 4441
		if self.caughtT <= 0 then -- 4441
			self:recoverFromCaught() -- 4443
		end -- 4443
		return -- 4445
	end -- 4445
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4445
		self:stepScavChase(dt) -- 4448
	elseif self.room.key == "forest" then -- 4448
		self:stepForestRoute() -- 4450
		self:stepDog(dt) -- 4451
		if self.player.x >= self.ox + 1450 then -- 4451
			self:requestRoom("tower", "到林缘北塔") -- 4454
			self:flashSet("林缘 · 北塔", 1.4) -- 4455
		end -- 4455
	end -- 4455
end -- 4439
function Play.prototype.isUnderVillageTable(self, p) -- 4461
	if p == nil then -- 4461
		p = self.player -- 4461
	end -- 4461
	local arch = self.room.arch -- 4462
	if self.room.key ~= "village" or arch.h <= 0 then -- 4462
		return false -- 4464
	end -- 4464
	local archDepth = arch.depth or self.room.depth -- 4466
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4467
end -- 4461
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height, nav) -- 4473
	local world = self:npcNavWorld(false) -- 4485
	local res = stepNpcNav25D(world, { -- 4486
		x = x, -- 4487
		y = 0, -- 4488
		depth = depth, -- 4489
		w = halfW * 2, -- 4490
		h = height, -- 4491
		halfD = halfD, -- 4492
		targetX = targetX, -- 4493
		targetDepth = targetDepth, -- 4494
		moveSpeed = speed, -- 4495
		depthSpeed = speed, -- 4496
		dt = dt, -- 4497
		arriveX = 3.5, -- 4498
		arriveDepth = 3.5, -- 4499
		roadInset = halfD, -- 4500
		jumpableMaxH = 0, -- 4501
		probeDist = 24, -- 4502
		stuckThreshold = 24, -- 4503
		normalizeDiagonal = true -- 4504
	}, nav) -- 4504
	return { -- 4506
		x = res.x, -- 4507
		depth = res.depth, -- 4508
		vx = res.vx, -- 4509
		depthSpeed = res.depthSpeed, -- 4510
		movedDirX = res.movedDirX, -- 4511
		arrived = res.arrived, -- 4512
		blockedHold = res.blockedHold -- 4513
	} -- 4513
end -- 4473
function Play.prototype.stepScavChase(self, dt) -- 4518
	local s = self.room.scavenger -- 4519
	if s == nil then -- 4519
		return -- 4521
	end -- 4521
	local p = self.player -- 4523
	if self.passed and p.x > self.ox + 440 then -- 4523
		if self.scavChase then -- 4523
			self.scavChase = false -- 4527
			self.scavState = "back" -- 4528
			self.scavT = 0 -- 4529
		end -- 4529
		return -- 4531
	end -- 4531
	local dx = p.x - self.scavX -- 4533
	local dz = p.depth - self.scavDepth -- 4534
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4535
	local arch = self.room.arch -- 4536
	local archDepth = arch.depth or self.room.depth -- 4537
	local underTable = self:isUnderVillageTable(p) -- 4538
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4540
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4545
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4546
	local ____distracted_137 = distracted -- 4547
	if ____distracted_137 then -- 4547
		local ____temp_136 -- 4547
		if lookDir > 0 then -- 4547
			____temp_136 = p.x < self.scavX - 8 -- 4547
		else -- 4547
			____temp_136 = p.x > self.scavX + 8 -- 4547
		end -- 4547
		____distracted_137 = ____temp_136 -- 4547
	end -- 4547
	local behindBack = ____distracted_137 and dist2D > 28 -- 4547
	local hidden = underTable or behindTableOrShelf or behindBack -- 4548
	local sightRange = p.crouch and 175 or 260 -- 4549
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4550
	if not self.scavChase then -- 4550
		if visible then -- 4550
			self.scavSee = self.scavSee + 1 -- 4553
			if self.scavSee >= 24 then -- 4553
				self.scavChase = true -- 4555
				self.scavState = "chase" -- 4556
				self.scavTargetX = p.x -- 4557
				self.scavTargetDepth = p.depth -- 4558
				self:flashSet("他看见你了", 1.2) -- 4559
			end -- 4559
		else -- 4559
			self.scavSee = 0 -- 4562
		end -- 4562
		return -- 4564
	end -- 4564
	if underTable or behindTableOrShelf then -- 4564
		self.scavSee = 0 -- 4568
		self.scavVx = 0 -- 4569
		self.scavDepthSpeed = 0 -- 4570
		resetNavState(self.scavNav) -- 4571
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4572
		self.scavT = self.scavT - 1 -- 4573
		if self.scavT <= 0 then -- 4573
			self.scavChase = false -- 4575
			self.scavState = "back" -- 4576
			self:flashSet("他失去了目标", 1) -- 4577
		end -- 4577
		return -- 4579
	end -- 4579
	self.scavTargetX = p.x -- 4582
	self.scavTargetDepth = p.depth -- 4583
	local moved = self:moveNpcOnPlane( -- 4584
		self.scavX, -- 4584
		self.scavDepth, -- 4584
		p.x, -- 4584
		p.depth, -- 4584
		96, -- 4584
		dt, -- 4584
		14, -- 4584
		9, -- 4584
		s.h, -- 4584
		self.scavNav -- 4584
	) -- 4584
	self.scavX = moved.x -- 4585
	self.scavDepth = moved.depth -- 4586
	self.scavVx = moved.vx -- 4587
	self.scavDepthSpeed = moved.depthSpeed -- 4588
	if moved.movedDirX ~= 0 then -- 4588
		self.scavDir = moved.movedDirX -- 4590
	end -- 4590
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4590
		self.scavVx = 0 -- 4593
		self.scavDepthSpeed = 0 -- 4594
		resetNavState(self.scavNav) -- 4595
		self:caught() -- 4596
		return -- 4597
	end -- 4597
	if moved.blockedHold then -- 4597
		self.scavT = self.scavT > 0 and self.scavT or 45 -- 4600
		self.scavT = self.scavT - 1 -- 4601
		if self.scavT <= 0 then -- 4601
			self.scavChase = false -- 4603
			self.scavState = "back" -- 4604
			self.scavVx = 0 -- 4605
			self.scavDepthSpeed = 0 -- 4606
			resetNavState(self.scavNav) -- 4607
		end -- 4607
	else -- 4607
		self.scavT = 0 -- 4610
	end -- 4610
end -- 4518
function Play.prototype.insideBurrow(self) -- 4614
	local p = self.player -- 4615
	local roof = FOREST_BURROW -- 4616
	local x = p.x - self.ox -- 4617
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4618
end -- 4614
function Play.prototype.isInBrushCover(self) -- 4624
	if self.room.key ~= "forest" then -- 4624
		return false -- 4626
	end -- 4626
	local p = self.player -- 4628
	if not p.crouch or p.y > 12 then -- 4628
		return false -- 4630
	end -- 4630
	local lx = p.x - self.ox -- 4632
	local i = 0 -- 4633
	do -- 4633
		i = 0 -- 4634
		while i < #FOREST_BUSH_ZONES do -- 4634
			local z = FOREST_BUSH_ZONES[i + 1] -- 4635
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4635
				return true -- 4637
			end -- 4637
			i = i + 1 -- 4634
		end -- 4634
	end -- 4634
	return false -- 4640
end -- 4624
function Play.prototype.stepDog(self, dt) -- 4644
	local ____temp_138 -- 4645
	if self.room.story == nil then -- 4645
		____temp_138 = nil -- 4645
	else -- 4645
		____temp_138 = self.room.story.dog -- 4645
	end -- 4645
	local dog = ____temp_138 -- 4645
	if dog == nil then -- 4645
		self.inBrushCover = false -- 4647
		return -- 4648
	end -- 4648
	local p = self.player -- 4650
	local ox = self.ox -- 4651
	local ddx = p.x - self.dogX -- 4652
	local ddz = p.depth - self.dogDepth -- 4653
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4654
	local inBurrowCover = self:insideBurrow() -- 4655
	local inBrushCover = self:isInBrushCover() -- 4656
	self.inBrushCover = inBrushCover -- 4657
	local sheltered = inBurrowCover or inBrushCover -- 4658
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4659
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4660
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4661
	if self.dogState == "patrol" then -- 4661
		local world = self:npcNavWorld(false) -- 4663
		local prevX = self.dogX -- 4664
		local prevD = self.dogDepth -- 4665
		local stepX = self.dogDir * dog.speed * dt -- 4666
		local resX = moveNpcX( -- 4667
			world, -- 4667
			self.dogX, -- 4667
			0, -- 4667
			self.dogDepth, -- 4667
			32, -- 4667
			38, -- 4667
			9, -- 4667
			stepX -- 4667
		) -- 4667
		self.dogX = resX.x -- 4668
		if resX.blocked or self.dogX <= dog.x0 then -- 4668
			if self.dogX < dog.x0 then -- 4668
				self.dogX = dog.x0 -- 4670
			end -- 4670
			self.dogDir = 1 -- 4671
		elseif self.dogX >= dog.x1 then -- 4671
			self.dogX = dog.x1 -- 4673
			self.dogDir = -1 -- 4674
		end -- 4674
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4676
		if math.abs(depthReturn) > 0.5 then -- 4676
			local maxD = dog.speed * 0.6 * dt -- 4678
			local resD = moveNpcDepth( -- 4679
				world, -- 4679
				self.dogX, -- 4679
				0, -- 4679
				self.dogDepth, -- 4679
				32, -- 4679
				38, -- 4679
				9, -- 4679
				math.max( -- 4679
					-maxD, -- 4679
					math.min(maxD, depthReturn) -- 4679
				), -- 4679
				9 -- 4679
			) -- 4679
			self.dogDepth = resD.depth -- 4680
		end -- 4680
		self.dogVx = dt > 0 and (self.dogX - prevX) / dt or 0 -- 4682
		self.dogDepthSpeed = dt > 0 and (self.dogDepth - prevD) / dt or 0 -- 4683
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4684
		local twigOffsets = {235, 455, 865, 1115} -- 4685
		local nearTwig = false -- 4686
		local ti = 0 -- 4687
		do -- 4687
			ti = 0 -- 4688
			while ti < #twigOffsets do -- 4688
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4688
					nearTwig = true -- 4690
					break -- 4691
				end -- 4691
				ti = ti + 1 -- 4688
			end -- 4688
		end -- 4688
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4694
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4694
			self.dogState = "ear" -- 4696
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4697
			self.dogTargetX = p.x -- 4698
			self.dogTargetDepth = p.depth -- 4699
			self.dogVx = 0 -- 4700
			self.dogDepthSpeed = 0 -- 4701
			resetNavState(self.dogNav) -- 4702
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4703
		end -- 4703
		return -- 4705
	end -- 4705
	if self.dogState == "ear" then -- 4705
		self.dogVx = 0 -- 4708
		self.dogDepthSpeed = 0 -- 4709
		if sheltered then -- 4709
			self.dogState = "sniff" -- 4711
			self.dogT = 45 -- 4712
			self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4713
			return -- 4714
		end -- 4714
		self.dogT = self.dogT - 1 -- 4716
		if self.dogT <= 0 then -- 4716
			self.dogState = "chase" -- 4718
			self.dogTargetX = p.x -- 4719
			self.dogTargetDepth = p.depth -- 4720
			resetNavState(self.dogNav) -- 4721
			self:flashSet("狗追来了", 1.4) -- 4722
		end -- 4722
		return -- 4724
	end -- 4724
	if self.dogState == "chase" then -- 4724
		self.dogTargetX = p.x -- 4727
		self.dogTargetDepth = p.depth -- 4728
		local moved = self:moveNpcOnPlane( -- 4729
			self.dogX, -- 4729
			self.dogDepth, -- 4729
			p.x, -- 4729
			p.depth, -- 4729
			dog.speed * 1.4, -- 4729
			dt, -- 4729
			16, -- 4729
			9, -- 4729
			38, -- 4729
			self.dogNav -- 4729
		) -- 4729
		self.dogX = moved.x -- 4730
		self.dogDepth = moved.depth -- 4731
		self.dogVx = moved.vx -- 4732
		self.dogDepthSpeed = moved.depthSpeed -- 4733
		if moved.movedDirX ~= 0 then -- 4733
			self.dogDir = moved.movedDirX -- 4735
		end -- 4735
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4735
			self:caught() -- 4738
			self.dogState = "sniff" -- 4739
			self.dogT = 60 -- 4740
			self.dogVx = 0 -- 4741
			self.dogDepthSpeed = 0 -- 4742
			resetNavState(self.dogNav) -- 4743
		elseif dist > effectiveRange * 1.5 or sheltered or moved.blockedHold and self.dogNav.stuckTicks >= 45 then -- 4743
			self.dogState = "sniff" -- 4745
			self.dogT = 60 -- 4746
			self.dogVx = 0 -- 4747
			self.dogDepthSpeed = 0 -- 4748
			resetNavState(self.dogNav) -- 4749
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了"), 0.9) -- 4750
		end -- 4750
		return -- 4752
	end -- 4752
	if self.dogState == "sniff" then -- 4752
		self.dogVx = 0 -- 4755
		self.dogDepthSpeed = 0 -- 4756
		self.dogT = self.dogT - 1 -- 4757
		if self.dogT <= 0 then -- 4757
			self.dogState = "back" -- 4759
			resetNavState(self.dogNav) -- 4760
		end -- 4760
		return -- 4762
	end -- 4762
	local moved = self:moveNpcOnPlane( -- 4765
		self.dogX, -- 4765
		self.dogDepth, -- 4765
		dog.x0, -- 4765
		DOG_DEPTH, -- 4765
		dog.speed, -- 4765
		dt, -- 4765
		16, -- 4765
		9, -- 4765
		38, -- 4765
		self.dogNav -- 4765
	) -- 4765
	self.dogX = moved.x -- 4766
	self.dogDepth = moved.depth -- 4767
	self.dogVx = moved.vx -- 4768
	self.dogDepthSpeed = moved.depthSpeed -- 4769
	if moved.movedDirX ~= 0 then -- 4769
		self.dogDir = moved.movedDirX -- 4771
	end -- 4771
	if moved.arrived or moved.blockedHold then -- 4771
		if moved.arrived then -- 4771
			self.dogX = dog.x0 -- 4775
			self.dogDepth = DOG_DEPTH -- 4776
		end -- 4776
		self.dogState = "patrol" -- 4778
		resetNavState(self.dogNav) -- 4779
	end -- 4779
end -- 4644
function Play.prototype.stepForestRoute(self) -- 4784
	local p = self.player -- 4785
	local ox = self.ox -- 4786
	if self.forestPath == "" then -- 4786
		if self:insideBurrow() then -- 4786
			self.forestPath = "burrow" -- 4789
			self.run.story.segments.forest_burrow = true -- 4790
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4791
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4792
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4792
			self.forestPath = "ditch" -- 4794
			self.run.story.segments.forest_ditch = true -- 4795
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4796
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4797
		end -- 4797
	end -- 4797
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4797
		self.waterSeen = true -- 4801
		self.run.story.segments.water_lantern = true -- 4802
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4803
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4804
	end -- 4804
end -- 4784
function Play.prototype.caught(self) -- 4808
	self.caughtT = 1 -- 4809
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4810
end -- 4808
function Play.prototype.recoverFromCaught(self) -- 4814
	local p = self.player -- 4815
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4817
	p.y = 0 -- 4818
	p.depth = 0 -- 4819
	p.depthSpeed = 0 -- 4820
	p.vy = 0 -- 4821
	p.vx = 0 -- 4822
	p.onGround = true -- 4823
	self.bottleFly = nil -- 4824
	self.bottleLandT = 0 -- 4825
	self.bottleTargetX = -1 -- 4826
	self.bottleTargetY = 0 -- 4827
	self.bottleSurfaceY = -1 -- 4828
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4828
		self.scavX = self.room.scavenger.x0 -- 4830
		self.scavDepth = SCAVENGER_DEPTH -- 4831
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4832
		self.scavVx = 0 -- 4833
		self.scavDepthSpeed = 0 -- 4834
		self.scavState = "patrol" -- 4835
		self.scavSee = 0 -- 4836
		self.scavChase = false -- 4837
		self.scavT = 0 -- 4838
		resetNavState(self.scavNav) -- 4839
	end -- 4839
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4839
		self.dogX = self.room.story.dog.x0 -- 4842
		self.dogDepth = DOG_DEPTH -- 4843
		self.dogTargetDepth = DOG_DEPTH -- 4844
		self.dogVx = 0 -- 4845
		self.dogDepthSpeed = 0 -- 4846
		self.dogState = "patrol" -- 4847
		self.dogT = 0 -- 4848
		self.inBrushCover = false -- 4849
		resetNavState(self.dogNav) -- 4850
	end -- 4850
	self.cam.x = p.x -- 4852
	self.cam.y = p.y + CAM_LOOK_UP -- 4853
	self:flashSet("回到安全点", 1.2) -- 4854
end -- 4814
function Play.prototype.updateGate(self) -- 4858
	if self.room.key ~= "checkpoint" then -- 4858
		self.gateOpen = false -- 4860
		return -- 4861
	end -- 4861
	local function inZone(x) -- 4863
		return x >= self.ox + 792 -- 4863
	end -- 4863
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4864
end -- 4858
function Play.prototype.addItem(self, kind) -- 4870
	local inv = self.run.inventory -- 4871
	if kind == "shield" then -- 4871
		if inv.shield >= TOOL_CAP then -- 4871
			return false -- 4874
		end -- 4874
		inv.shield = inv.shield + 1 -- 4876
		return true -- 4877
	end -- 4877
	if kind == "wedge" then -- 4877
		if inv.wedge >= CONSUMABLE_CAP then -- 4877
			return false -- 4881
		end -- 4881
		inv.wedge = inv.wedge + 1 -- 4883
		return true -- 4884
	end -- 4884
	if kind == "ammo" then -- 4884
		if inv.ammo >= CONSUMABLE_CAP then -- 4884
			return false -- 4888
		end -- 4888
		inv.ammo = inv.ammo + 1 -- 4890
		return true -- 4891
	end -- 4891
	if kind == "scrap" then -- 4891
		inv.scrap = inv.scrap + 1 -- 4895
		return true -- 4896
	end -- 4896
	if kind == "wood" then -- 4896
		inv.wood = inv.wood + 1 -- 4899
		return true -- 4900
	end -- 4900
	if kind == "bell" then -- 4900
		inv.bell = inv.bell + 1 -- 4903
		return true -- 4904
	end -- 4904
	if kind == "pass" then -- 4904
		inv.pass = inv.pass + 1 -- 4907
		return true -- 4908
	end -- 4908
	if kind == "quickbelt" then -- 4908
		inv.quickbelt = inv.quickbelt + 1 -- 4911
		return true -- 4912
	end -- 4912
	return false -- 4914
end -- 4870
function Play.prototype.findBox(self, id) -- 4917
	local i = 0 -- 4918
	do -- 4918
		i = 0 -- 4919
		while i < #self.boxes do -- 4919
			if self.boxes[i + 1].id == id then -- 4919
				return self.boxes[i + 1] -- 4921
			end -- 4921
			i = i + 1 -- 4919
		end -- 4919
	end -- 4919
	return nil -- 4924
end -- 4917
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4928
	return math.max( -- 4929
		6, -- 4929
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4929
	) -- 4929
end -- 4928
function Play.prototype.canCraftWedgeFromScrap(self) -- 4933
	local inv = self.run.inventory -- 4934
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4935
end -- 4933
function Play.prototype.getTacticalItemAction(self) -- 4941
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4941
		return nil -- 4947
	end -- 4947
	local inv = self.run.inventory -- 4949
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4949
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4951
	end -- 4951
	if self.reloadOpen then -- 4951
		return nil -- 4954
	end -- 4954
	if inv.wedge > 0 then -- 4954
		if self:findWedgeTarget() ~= nil then -- 4954
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4958
		end -- 4958
		if self:isEscortRoom() then -- 4958
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4961
		end -- 4961
	end -- 4961
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 4964
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4964
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4969
	end -- 4969
	if inv.pass > 0 and self.run.joined == false then -- 4969
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4972
	end -- 4972
	return nil -- 4974
end -- 4941
function Play.prototype.useTacticalItem(self) -- 4978
	local action = self:getTacticalItemAction() -- 4979
	if action == nil then -- 4979
		return false -- 4981
	end -- 4981
	local inv = self.run.inventory -- 4983
	if action.kind == "ammo" then -- 4983
		return self:useAmmoPack() -- 4985
	end -- 4985
	if action.kind == "wedge_reinforce" then -- 4985
		local w = self:findWedgeTarget() -- 4988
		if w == nil then -- 4988
			return false -- 4989
		end -- 4989
		local ____opt_139 = w.breakable -- 4989
		local extraHp = (____opt_139 and ____opt_139.wedgeHp or 1) + self:talentRank("salvage") -- 4990
		if w.breakable ~= nil then -- 4990
			local ____w_breakable_141, ____hp_142 = w.breakable, "hp" -- 4990
			____w_breakable_141[____hp_142] = ____w_breakable_141[____hp_142] + extraHp -- 4992
		end -- 4992
		inv.wedge = inv.wedge - 1 -- 4994
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4995
		self:flashSet( -- 4997
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4997
			1.2 -- 4997
		) -- 4997
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4998
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4999
		return true -- 5000
	end -- 5000
	if action.kind == "wedge_place" then -- 5000
		local p = self.player -- 5003
		local wx = math.max( -- 5004
			self.room.minX + 64, -- 5004
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 5004
		) -- 5004
		local hp = 1 + self:talentRank("salvage") -- 5005
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 5006
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 5007
		local ____self_boxes_143 = self.boxes -- 5007
		____self_boxes_143[#____self_boxes_143 + 1] = { -- 5008
			x0 = wx - 12, -- 5009
			x1 = wx + 12, -- 5010
			y0 = p.y, -- 5011
			y1 = p.y + 48, -- 5012
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 5013
			label = "立起的木楔掩体", -- 5014
			id = wid, -- 5015
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 5016
		} -- 5016
		inv.wedge = inv.wedge - 1 -- 5018
		self:flashSet( -- 5019
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 5019
			1.2 -- 5019
		) -- 5019
		self:log("立木楔掩体") -- 5020
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 5021
		return true -- 5022
	end -- 5022
	if action.kind == "shield" then -- 5022
		local p = self.player -- 5025
		local shHp = 1 + self:talentRank("salvage") -- 5026
		self.bracedShield = { -- 5027
			x = p.x + p.facing * 26, -- 5027
			y = p.y, -- 5027
			w = 30, -- 5027
			h = 64, -- 5027
			hp = shHp -- 5027
		} -- 5027
		local ____self_boxes_144 = self.boxes -- 5027
		____self_boxes_144[#____self_boxes_144 + 1] = { -- 5028
			x0 = self.bracedShield.x - 15, -- 5029
			x1 = self.bracedShield.x + 15, -- 5029
			y0 = p.y, -- 5030
			y1 = p.y + 64, -- 5030
			depth = {min = -46, max = 46}, -- 5030
			label = "架起的残盾", -- 5030
			id = "braced_shield", -- 5030
			soft = true -- 5031
		} -- 5031
		inv.shield = inv.shield - 1 -- 5033
		self:flashSet( -- 5034
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 5034
			1.2 -- 5034
		) -- 5034
		self:log("架残盾") -- 5035
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 5036
		return true -- 5037
	end -- 5037
	if action.kind == "pass" then -- 5037
		inv.pass = inv.pass - 1 -- 5040
		self.run.joined = true -- 5041
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 5042
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 5043
		return true -- 5044
	end -- 5044
	return false -- 5046
end -- 4978
function Play.prototype.findWedgeTarget(self) -- 5050
	local best = nil -- 5051
	local bestD = 0 -- 5052
	local i = 0 -- 5053
	do -- 5053
		i = 0 -- 5054
		while i < #self.boxes do -- 5054
			do -- 5054
				local b = self.boxes[i + 1] -- 5055
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 5055
					goto __continue802 -- 5057
				end -- 5057
				local ____temp_147 = b.id ~= nil -- 5059
				if ____temp_147 then -- 5059
					local ____opt_145 = self.run.props[b.id] -- 5059
					____temp_147 = (____opt_145 and ____opt_145.wedge) == true -- 5059
				end -- 5059
				if ____temp_147 then -- 5059
					goto __continue802 -- 5060
				end -- 5060
				if not self:nearBox(b, 26) then -- 5060
					goto __continue802 -- 5063
				end -- 5063
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 5065
				if best == nil or d < bestD then -- 5065
					best = b -- 5067
					bestD = d -- 5068
				end -- 5068
			end -- 5068
			::__continue802:: -- 5068
			i = i + 1 -- 5054
		end -- 5054
	end -- 5054
	return best -- 5071
end -- 5050
function Play.prototype.stepCraft(self, input) -- 5079
	local inv = self.run.inventory -- 5080
	local required = math.max( -- 5081
		6, -- 5081
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5081
	) -- 5081
	if self.craftT > 0 then -- 5081
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 5081
			self.craftT = 0 -- 5085
			self:flashSet("制作中断", 0.8) -- 5086
			return true -- 5087
		end -- 5087
		self.craftT = self.craftT + 1 -- 5089
		if self.craftT >= required then -- 5089
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 5089
				inv.scrap = inv.scrap - 1 -- 5092
				inv.wedge = inv.wedge + 1 -- 5093
				self:flashSet("制得木楔", 1.2) -- 5094
				self:log("制木楔") -- 5095
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 5096
			end -- 5096
			self.craftT = 0 -- 5098
		end -- 5098
		return true -- 5100
	end -- 5100
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 5100
		self.craftT = 1 -- 5103
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 5104
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 5105
		return true -- 5106
	end -- 5106
	return false -- 5108
end -- 5079
function Play.prototype.nearBox(self, b, reach) -- 5111
	local p = self.player -- 5112
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 5113
end -- 5111
function Play.prototype.nearbyCampaignMechanism(self) -- 5119
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 5119
		return nil -- 5120
	end -- 5120
	local p = self.player -- 5121
	local best = nil -- 5122
	local bestD = 1000000000 -- 5123
	local i = 0 -- 5124
	do -- 5124
		i = 0 -- 5125
		while i < #self.boxes do -- 5125
			do -- 5125
				local b = self.boxes[i + 1] -- 5126
				if b.interact == nil or b.broken == true or b.hidden == true then -- 5126
					goto __continue817 -- 5128
				end -- 5128
				if not self:nearBox(b, b.interact.reach or 27) then -- 5128
					goto __continue817 -- 5131
				end -- 5131
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 5133
				if d < bestD then -- 5133
					bestD = d -- 5135
					best = b -- 5136
				end -- 5136
			end -- 5136
			::__continue817:: -- 5136
			i = i + 1 -- 5125
		end -- 5125
	end -- 5125
	return best -- 5139
end -- 5119
function Play.prototype.stepCampaign(self, dt, input) -- 5143
	local wr = self.room -- 5144
	local p = self.player -- 5145
	if self.reloadT > 0 then -- 5145
		self.reloadT = self.reloadT - 1 -- 5147
	end -- 5147
	if self.bracedShield ~= nil then -- 5147
		self.bracedShield.x = p.x + p.facing * 26 -- 5151
		self.bracedShield.y = p.y -- 5152
		local shBox = __TS__ArrayFind( -- 5153
			self.boxes, -- 5153
			function(____, b) return b.id == "braced_shield" end -- 5153
		) -- 5153
		if shBox ~= nil then -- 5153
			shBox.x0 = self.bracedShield.x - 15 -- 5155
			shBox.x1 = self.bracedShield.x + 15 -- 5156
			shBox.y0 = self.bracedShield.y -- 5157
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 5158
		end -- 5158
	end -- 5158
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5158
		self.run.route = "drygoods" -- 5164
		local ____self_run_150 = self.run -- 5165
		local ____opt_148 = self.run.props.s2_board -- 5165
		____self_run_150.joined = (____opt_148 and ____opt_148.broken) == true -- 5165
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5166
		self:log("转布行线") -- 5167
	end -- 5167
	if wr.key == "north_road" then -- 5167
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5167
			self.northCarryDone = true -- 5172
			self.carryOn = true -- 5173
			self.run.story.carry = true -- 5174
			self:carryPose() -- 5175
			self.checkpoint = 760 -- 5176
			self:captureCheckpoint(760) -- 5177
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5178
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5179
		end -- 5179
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5179
			self.northBenchRestDone = true -- 5182
			self.carryOn = false -- 5183
			self.run.story.carry = false -- 5184
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5185
			self.checkpoint = 2480 -- 5186
			self:captureCheckpoint(2480) -- 5187
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5188
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5189
		end -- 5189
		if input.interact.pressed and self:inCraftBenchReach() then -- 5189
			self:openCraftBench() -- 5192
			return -- 5193
		end -- 5193
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5193
			self.carryOn = true -- 5196
			self.run.story.carry = true -- 5197
			self:carryPose() -- 5198
			self.checkpoint = 3140 -- 5199
			self:captureCheckpoint(3140) -- 5200
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5201
			local ____temp_153 = self.storyRoute == "soldier" -- 5202
			if ____temp_153 then -- 5202
				local ____opt_151 = self.run.story.talents -- 5202
				____temp_153 = (____opt_151 and ____opt_151.deferred) == true -- 5202
			end -- 5202
			if ____temp_153 then -- 5202
				self:triggerDeferredEscort3Draft() -- 5203
			end -- 5203
		end -- 5203
	end -- 5203
	if wr.key == "escort3" then -- 5203
		if input.interact.pressed and self:inCraftBenchReach() then -- 5203
			self:openCraftBench() -- 5209
			return -- 5210
		end -- 5210
		local ____temp_156 = self.storyRoute == "soldier" -- 5212
		if ____temp_156 then -- 5212
			local ____opt_154 = self.run.story.talents -- 5212
			____temp_156 = (____opt_154 and ____opt_154.deferred) == true -- 5212
		end -- 5212
		if ____temp_156 and p.x >= wr.minX + 940 then -- 5212
			self:triggerDeferredEscort3Draft() -- 5213
		end -- 5213
	end -- 5213
	local i = 0 -- 5217
	do -- 5217
		i = 0 -- 5218
		while i < #self.pickups do -- 5218
			do -- 5218
				local pk = self.pickups[i + 1] -- 5219
				if self.run.taken[pk.id] == true then -- 5219
					goto __continue837 -- 5221
				end -- 5221
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5223
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5224
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5224
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5226
					goto __continue837 -- 5227
				end -- 5227
				if not self:addItem(pk.kind) then -- 5227
					if not self.rejectedPickupsInReach[pk.id] then -- 5227
						self.rejectedPickupsInReach[pk.id] = true -- 5232
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5233
						self:log("满包拒绝 " .. pk.kind) -- 5234
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5235
					end -- 5235
					goto __continue837 -- 5237
				end -- 5237
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5239
				self.run.taken[pk.id] = true -- 5240
				self:flashSet("拾取 " .. pk.label, 1) -- 5241
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5242
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5243
			end -- 5243
			::__continue837:: -- 5243
			i = i + 1 -- 5218
		end -- 5218
	end -- 5218
	self.calmConsumed = false -- 5246
	local ____temp_162 = self.partner.alive and self.run.joined -- 5247
	if ____temp_162 then -- 5247
		local ____opt_157 = self.room.campaign -- 5247
		local ____temp_161 = (____opt_157 and ____opt_157.chapter) == "S" -- 5248
		if not ____temp_161 then -- 5248
			local ____opt_159 = self.room.campaign -- 5248
			____temp_161 = (____opt_159 and ____opt_159.chapter) == "C" -- 5248
		end -- 5248
		____temp_162 = ____temp_161 -- 5247
	end -- 5247
	if ____temp_162 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5247
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5250
		local hadK1 = self.escort.knock1 -- 5251
		local hadK2 = self.escort.knock2 -- 5252
		self.calmConsumed = self.escort:update( -- 5253
			input, -- 5253
			p.x, -- 5253
			p.facing, -- 5253
			self.partner.x, -- 5253
			dist -- 5253
		) -- 5253
		if not hadK1 and self.escort.knock1 then -- 5253
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5255
		end -- 5255
		if not hadK2 and self.escort.knock2 then -- 5255
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5258
		end -- 5258
		self.partner.crouch = self.escort.crouchPose -- 5260
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5261
	end -- 5261
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5263
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5263
		self:campaignInteract() -- 5265
	end -- 5265
	self:stepCampaignCart(dt, input) -- 5267
	self:stepCampaignGoal() -- 5268
	self:campaignCheckpoint() -- 5269
end -- 5143
function Play.prototype.campaignCheckpoint(self) -- 5273
	local i = 0 -- 5274
	do -- 5274
		i = 0 -- 5275
		while i < #self.room.marks do -- 5275
			do -- 5275
				local m = self.room.marks[i + 1] -- 5276
				if m.kind ~= 0 then -- 5276
					goto __continue848 -- 5278
				end -- 5278
				local dx = self.player.x - m.x -- 5280
				local dy = self.player.y - m.y -- 5281
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5281
					self.checkpoint = m.x -- 5283
					self:captureCheckpoint(m.x) -- 5284
					self:flashSet("检查点", 1) -- 5285
				end -- 5285
			end -- 5285
			::__continue848:: -- 5285
			i = i + 1 -- 5275
		end -- 5275
	end -- 5275
end -- 5273
function Play.prototype.campaignInteract(self) -- 5291
	local b = self:nearbyCampaignMechanism() -- 5292
	if b ~= nil then -- 5292
		self:useInteract(b) -- 5294
		return -- 5295
	end -- 5295
	if self:useTacticalItem() then -- 5295
		return -- 5298
	end -- 5298
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5300
end -- 5291
function Play.prototype.useInteract(self, b) -- 5303
	local kind = b.interact == nil and "" or b.interact.kind -- 5304
	local wr = self.room -- 5305
	if kind == "open_board" then -- 5305
		b.broken = true -- 5307
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5308
		for ____, cover in ipairs(self.boxes) do -- 5309
			if cover.id == "s2_board_cover" then -- 5309
				cover.broken = false -- 5311
				cover.hidden = false -- 5312
			end -- 5312
		end -- 5312
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5315
		self.run.joined = true -- 5316
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5317
		self:log("放下窗板") -- 5318
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5319
		return -- 5320
	end -- 5320
	if kind == "lower_curtain" then -- 5320
		for ____, curtain in ipairs(self.boxes) do -- 5323
			if curtain.id == "c2_curtain" then -- 5323
				curtain.broken = false -- 5325
				curtain.hidden = false -- 5326
			end -- 5326
		end -- 5326
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5329
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5330
		self:log("放下木帘") -- 5331
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5332
		return -- 5333
	end -- 5333
	if kind == "raise_latch" then -- 5333
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5336
		if isGranaryLatch and not self.cartDocked then -- 5336
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5338
			return -- 5339
		end -- 5339
		b.broken = true -- 5341
		self.objectiveDone = true -- 5342
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5342
			self.run.c1Latch = true -- 5345
			self.run.joined = true -- 5346
			for ____, door in ipairs(self.boxes) do -- 5347
				if door.id == "c1_door" then -- 5347
					door.broken = true -- 5349
				end -- 5349
			end -- 5349
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5352
		else -- 5352
			self.run.c2Latch = true -- 5354
			self.run.joined = true -- 5355
			for ____, door in ipairs(self.boxes) do -- 5356
				if door.id == "c2_gate_door" then -- 5356
					door.broken = true -- 5358
				end -- 5358
			end -- 5358
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5361
		end -- 5361
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5363
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5364
		self:log("抬闩") -- 5365
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5366
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5367
	end -- 5367
end -- 5303
function Play.prototype.stepCampaignCart(self, dt, input) -- 5372
	local wr = self.room -- 5373
	local c = wr.cart -- 5374
	if c.bodyW <= 0 then -- 5374
		return -- 5376
	end -- 5376
	local p = self.player -- 5378
	local handleX = self.cartAxle + c.handleOffset -- 5379
	if not self.gripping then -- 5379
		local ____temp_163 -- 5381
		if wr.key == "city_night" then -- 5381
			____temp_163 = self.run.c2Latch == true -- 5381
		else -- 5381
			____temp_163 = self.objectiveDone -- 5381
		end -- 5381
		local cartBlocked = ____temp_163 -- 5381
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5381
			self.gripping = true -- 5384
			self:flashSet("握住车柄 · 往右推车", 1) -- 5385
		end -- 5385
		return -- 5387
	end -- 5387
	if input.interact.pressed then -- 5387
		self.gripping = false -- 5390
		self:flashSet("松手", 0.5) -- 5391
		return -- 5392
	end -- 5392
	if not self.cartDocked then -- 5392
		if input.moveX ~= 0 and not self:stuckCart() then -- 5392
			self.cartAxle = math.max( -- 5396
				c.startX, -- 5396
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5396
			) -- 5396
		end -- 5396
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5396
			self.cartExposed = true -- 5401
			local gun = nil -- 5402
			local gi = 0 -- 5403
			do -- 5403
				gi = 0 -- 5404
				while gi < #self.enemies do -- 5404
					local e = self.enemies[gi + 1] -- 5405
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5405
						gun = e -- 5407
						break -- 5408
					end -- 5408
					gi = gi + 1 -- 5404
				end -- 5404
			end -- 5404
			if gun ~= nil then -- 5404
				self:campaignEnemyFire(gun) -- 5412
			end -- 5412
		end -- 5412
		p.x = self.cartAxle + c.handleOffset -- 5415
		p.y = c.baseY -- 5416
		p.depth = c.depth or 0 -- 5417
		p.vx = 0 -- 5418
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5418
			self.cartAxle = c.endX -- 5420
			self.cartDocked = true -- 5421
			self.gripping = false -- 5422
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5423
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5424
			self:flashSet("车轮入窝", 1.2) -- 5425
			self:log("车轮入窝") -- 5426
		end -- 5426
	end -- 5426
end -- 5372
function Play.prototype.stuckCart(self) -- 5432
	local i = 0 -- 5433
	do -- 5433
		i = 0 -- 5434
		while i < #self.boxes do -- 5434
			do -- 5434
				local b = self.boxes[i + 1] -- 5435
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5435
					goto __continue888 -- 5437
				end -- 5437
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5439
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5439
					return true -- 5441
				end -- 5441
			end -- 5441
			::__continue888:: -- 5441
			i = i + 1 -- 5434
		end -- 5434
	end -- 5434
	return false -- 5444
end -- 5432
function Play.prototype.stepCampaignGoal(self) -- 5448
	local wr = self.room -- 5449
	local c = wr.campaign -- 5450
	if c == nil then -- 5450
		return -- 5452
	end -- 5452
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5452
		self.objectiveDone = true -- 5455
	end -- 5455
	if c.goal == "reach_exit" then -- 5455
		self.objectiveDone = true -- 5458
	end -- 5458
	if not self.objectiveDone then -- 5458
		return -- 5461
	end -- 5461
	local p = self.player -- 5463
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5464
	if p.x < c.exitX then -- 5464
		return -- 5466
	end -- 5466
	if not partnerOk then -- 5466
		if self.flash == "" then -- 5466
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5470
		end -- 5470
		return -- 5472
	end -- 5472
	if self.run.story.segments[wr.key] ~= true then -- 5472
		self.run.story.segments[wr.key] = true -- 5476
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5477
	end -- 5477
	if wr.key == "escort5" or wr.key == "north_road" then -- 5477
		self.run.story.segments.escort5 = true -- 5481
		self.escortDone = true -- 5482
		self.run.story.escortDone = true -- 5483
	end -- 5483
	if c.next ~= nil and c.next ~= "" then -- 5483
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5486
		self:flashSet("过关 · " .. c.next, 1.2) -- 5487
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5487
		self:requestRoom("gate", "军粮棚出口") -- 5490
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5491
	elseif not self.run.finished then -- 5491
		self.run.finished = true -- 5493
		self:flashSet( -- 5494
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5494
			2 -- 5494
		) -- 5494
		self:log("军粮棚清完 · 回城门") -- 5495
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5496
	end -- 5496
end -- 5448
function Play.prototype.stepCampaignPartner(self, dt) -- 5501
	local a = self.partner -- 5502
	local wr = self.room -- 5503
	local cp = wr.companion -- 5504
	if not a.alive then -- 5504
		return -- 5506
	end -- 5506
	local p = self.player -- 5508
	if self.craftBench.active then -- 5508
		a.vx = 0 -- 5511
		a.depthSpeed = 0 -- 5512
		return -- 5513
	end -- 5513
	if self.escort.stopped then -- 5513
		a.vx = 0 -- 5517
		a.depthSpeed = 0 -- 5518
		a.crouch = true -- 5519
		a.h = CHILD_CROUCH_H -- 5520
		resetNavState(self.partnerNav) -- 5521
		self:fallY(a, dt) -- 5522
		return -- 5523
	end -- 5523
	local wait = false -- 5525
	local followFace = self:updatePartnerFollowFacing(dt) -- 5526
	local targetX = cp == nil and p.x - 70 or p.x - followFace * 70 -- 5527
	local targetDepth = p.depth -- 5528
	if self.run.joined == false then -- 5528
		wait = true -- 5530
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5531
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5532
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5532
		wait = true -- 5534
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5535
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5536
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5536
		wait = true -- 5538
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5539
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5540
	end -- 5540
	local bypass = cp and cp.groundBypass -- 5542
	if bypass ~= nil then -- 5542
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5542
			targetX = math.min( -- 5546
				targetX, -- 5546
				math.max(a.x, p.x - 52) -- 5546
			) -- 5546
		end -- 5546
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5548
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5551
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5552
		local lastDepth = a.depth -- 5553
		local lastX = a.x -- 5554
		a.h = CHILD_H -- 5555
		a.crouch = false -- 5556
		self:slideDepth( -- 5557
			a, -- 5557
			math.max( -- 5557
				-depthStep, -- 5557
				math.min(depthStep, walkDepth - lastDepth) -- 5557
			) -- 5557
		) -- 5557
		local dx = targetX - a.x -- 5558
		if math.abs(dx) > (wait and 18 or 74) then -- 5558
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5560
			a.facing = dx > 0 and 1 or -1 -- 5561
			self:slideX( -- 5562
				a, -- 5562
				a.facing * math.min( -- 5562
					math.abs(dx), -- 5562
					speed * dt -- 5562
				) -- 5562
			) -- 5562
		end -- 5562
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5564
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5565
		self:fallY(a, dt) -- 5566
		return -- 5567
	end -- 5567
	local world = self:npcNavWorld(false) -- 5569
	local stopTol = wait and 18 or 74 -- 5570
	local goalX = targetX -- 5571
	local goalDepth = targetDepth -- 5572
	if not wait then -- 5572
		local safe = projectSafeTarget( -- 5574
			world, -- 5574
			targetX, -- 5574
			targetDepth, -- 5574
			p.x, -- 5574
			p.depth, -- 5574
			a.y, -- 5574
			a.w, -- 5574
			CHILD_H, -- 5574
			ACTOR_DEPTH_HALF -- 5574
		) -- 5574
		goalX = safe.x -- 5575
		goalDepth = safe.depth -- 5576
	end -- 5576
	local dx = goalX - a.x -- 5578
	local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5579
	local res = stepNpcNav25D(world, { -- 5580
		x = a.x, -- 5581
		y = a.y, -- 5582
		depth = a.depth, -- 5583
		w = a.w, -- 5584
		h = CHILD_H, -- 5585
		halfD = ACTOR_DEPTH_HALF, -- 5586
		targetX = goalX, -- 5587
		targetDepth = goalDepth, -- 5588
		moveSpeed = speed, -- 5589
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 5590
		dt = dt, -- 5591
		arriveX = stopTol, -- 5592
		arriveDepth = 2, -- 5593
		jumpableMaxH = 44, -- 5594
		allowJumpBlocked = true, -- 5595
		probeDist = 28, -- 5596
		stuckThreshold = 18 -- 5597
	}, self.partnerNav) -- 5597
	a.x = res.x -- 5599
	a.depth = res.depth -- 5600
	a.vx = res.vx -- 5601
	a.depthSpeed = res.depthSpeed -- 5602
	if res.movedDirX ~= 0 then -- 5602
		a.facing = res.movedDirX -- 5604
	end -- 5604
	if res.canJumpBlocker and a.onGround then -- 5604
		a.vy = CHILD_JUMP -- 5607
		a.onGround = false -- 5608
	end -- 5608
	self.partnerStuck = self.partnerNav.stuckTicks * dt -- 5610
	self.partnerLaneHold = 0 -- 5611
	a.h = CHILD_H -- 5612
	a.crouch = false -- 5613
	self:fallY(a, dt) -- 5614
end -- 5501
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5618
	local p = self.player -- 5619
	local i = 0 -- 5620
	do -- 5620
		i = 0 -- 5621
		while i < #self.enemies and not self.escortFailed do -- 5621
			do -- 5621
				local e = self.enemies[i + 1] -- 5622
				if e.kind == "target" then -- 5622
					if not e.alive then -- 5622
						if e.hitT > 0 then -- 5622
							e.hitT = e.hitT - dt -- 5627
						end -- 5627
						if e.hitT <= 0 then -- 5627
							e.alive = true -- 5630
							e.hitT = 0 -- 5631
						end -- 5631
					end -- 5631
					goto __continue919 -- 5634
				end -- 5634
				if not e.alive then -- 5634
					e.vx = 0 -- 5637
					e.depthSpeed = 0 -- 5638
					e.knockVx = 0 -- 5639
					goto __continue919 -- 5640
				end -- 5640
				if e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 5640
					local kw = self:npcNavWorld(true) -- 5644
					local resK = moveNpcX( -- 5645
						kw, -- 5645
						e.x, -- 5645
						e.y, -- 5645
						e.depth or 0, -- 5645
						e.w, -- 5645
						e.h, -- 5645
						ACTOR_DEPTH_HALF, -- 5645
						e.knockVx * dt -- 5645
					) -- 5645
					e.x = resK.x -- 5646
					e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 5647
					if math.abs(e.knockVx) <= 4 then -- 5647
						e.knockVx = 0 -- 5649
					end -- 5649
				end -- 5649
				if e.kind == "breaker" then -- 5649
					self:stepBreaker(e, dt) -- 5653
					goto __continue919 -- 5654
				end -- 5654
				if e.kind == "shield" then -- 5654
					self:stepShield(e, dt, input) -- 5657
					goto __continue919 -- 5658
				end -- 5658
				e.vx = 0 -- 5660
				e.depthSpeed = 0 -- 5661
				local dx = e.x - p.x -- 5663
				if not e.awake then -- 5663
					if math.abs(dx) > 520 then -- 5663
						goto __continue919 -- 5666
					end -- 5666
					e.awake = true -- 5668
					e.fireCd = 48 -- 5669
					goto __continue919 -- 5670
				end -- 5670
				if math.abs(dx) > 10 then -- 5670
					e.facing = p.x >= e.x and 1 or -1 -- 5673
				end -- 5673
				if math.abs(dx) > ENEMY_RANGE then -- 5673
					goto __continue919 -- 5676
				end -- 5676
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5676
					goto __continue919 -- 5681
				end -- 5681
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5681
					goto __continue919 -- 5684
				end -- 5684
				if self:blockedShot(e, p) then -- 5684
					if e.warnT > 0 then -- 5684
						e.warnT = 0 -- 5690
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5691
					end -- 5691
					goto __continue919 -- 5693
				end -- 5693
				if e.warnT > 0 then -- 5693
					e.warnT = e.warnT - 1 -- 5696
					if e.warnT <= 0 then -- 5696
						self:campaignEnemyFire(e) -- 5698
					end -- 5698
				elseif e.fireCd > 0 then -- 5698
					e.fireCd = e.fireCd - 1 -- 5701
					if e.fireCd <= 0 then -- 5701
						e.warnT = WARN_TICKS -- 5703
					end -- 5703
				else -- 5703
					e.fireCd = 40 -- 5706
				end -- 5706
			end -- 5706
			::__continue919:: -- 5706
			i = i + 1 -- 5621
		end -- 5621
	end -- 5621
	if not self.escortFailed then -- 5621
		self:applyMeleeEnemySeparation(dt) -- 5710
	end -- 5710
end -- 5618
function Play.prototype.blockedShot(self, e, p) -- 5715
	local eDepth = e.depth or 0 -- 5716
	local ex = e.x -- 5717
	local ey = e.y + e.h * 0.62 -- 5719
	local px = p.x -- 5720
	local py = p.y + p.h * 0.55 -- 5721
	local dx = px - ex -- 5722
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5723
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5724
	if len < 0.01 then -- 5724
		return false -- 5726
	end -- 5726
	local ray = { -- 5730
		x = ex, -- 5731
		y = ey, -- 5731
		dx = dx / len, -- 5732
		dy = (py - ey) / len, -- 5732
		depth = eDepth, -- 5733
		dDepth = (p.depth - eDepth) / len -- 5733
	} -- 5733
	local best = -1 -- 5735
	local j = 0 -- 5736
	do -- 5736
		j = 0 -- 5737
		while j < #self.boxes do -- 5737
			do -- 5737
				local b = self.boxes[j + 1] -- 5738
				if b.broken == true or b.passable == true or b.hidden == true then -- 5738
					goto __continue946 -- 5740
				end -- 5740
				if b.id == "braced_shield" then -- 5740
					goto __continue946 -- 5745
				end -- 5745
				local t = hitBox(ray, b) -- 5747
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5747
					best = t -- 5751
				end -- 5751
			end -- 5751
			::__continue946:: -- 5751
			j = j + 1 -- 5737
		end -- 5737
	end -- 5737
	return best >= 0 -- 5754
end -- 5715
function Play.prototype.campaignEnemyFire(self, e) -- 5757
	local p = self.player -- 5758
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5759
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5759
		local ____self_bracedShield_168, ____hp_169 = self.bracedShield, "hp" -- 5759
		____self_bracedShield_168[____hp_169] = ____self_bracedShield_168[____hp_169] - 1 -- 5761
		if self.bracedShield.hp <= 0 then -- 5761
			self.boxes = __TS__ArrayFilter( -- 5763
				self.boxes, -- 5763
				function(____, b) return b.id ~= "braced_shield" end -- 5763
			) -- 5763
			self.bracedShield = nil -- 5764
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5765
		else -- 5765
			self:flashSet( -- 5767
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5767
				1 -- 5767
			) -- 5767
		end -- 5767
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5769
		return -- 5770
	end -- 5770
	if self:blockedShot(e, p) then -- 5770
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5773
		return -- 5774
	end -- 5774
	local cover = self:blockedByCover(e, p) -- 5776
	if cover ~= nil and self.coverHug then -- 5776
		self.coveredFlash = 0.5 -- 5778
		self:flashSet("掩体挡下", 0.6) -- 5779
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5780
		return -- 5785
	end -- 5785
	if self.invulnT > 0 then -- 5785
		return -- 5788
	end -- 5788
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5790
	self.craftT = 0 -- 5791
	self.hp = self.hp - 1 -- 5792
	self:emit("actorHit", { -- 5793
		target = "player", -- 5793
		amount = 1, -- 5793
		hp = self.hp, -- 5793
		maxHp = self.maxHp, -- 5793
		enemyX = e.x -- 5793
	}) -- 5793
	self:flashSet( -- 5794
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5794
		0.8 -- 5794
	) -- 5794
	if self.hp <= 0 then -- 5794
		self:campaignFailed() -- 5796
	end -- 5796
end -- 5757
function Play.prototype.stepShield(self, e, dt, input) -- 5801
	local p = self.player -- 5802
	local dx = p.x - e.x -- 5803
	local adx = math.abs(dx) -- 5804
	local world = self:npcNavWorld(true) -- 5805
	if e.nav == nil then -- 5805
		e.nav = createNavState() -- 5807
	end -- 5807
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5811
	if e.awake ~= true then -- 5811
		if adx < 540 and not hasFullWidthBarrierBetween( -- 5811
			world, -- 5815
			e.x, -- 5815
			p.x, -- 5815
			e.y, -- 5815
			e.h, -- 5815
			ACTOR_DEPTH_HALF -- 5815
		) then -- 5815
			e.awake = true -- 5816
		else -- 5816
			e.vx = 0 -- 5818
			e.depthSpeed = 0 -- 5819
			if adx > 10 then -- 5819
				e.facing = dx > 0 and 1 or -1 -- 5821
			end -- 5821
			return -- 5823
		end -- 5823
	end -- 5823
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 5823
		e.vx = 0 -- 5829
		e.depthSpeed = 0 -- 5830
		return -- 5831
	end -- 5831
	local phase = e.attackPhase or "none" -- 5834
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5835
	local sameHeight = math.abs(p.y - e.y) <= 44 -- 5836
	if phase == "windup" then -- 5836
		e.vx = 0 -- 5840
		e.depthSpeed = 0 -- 5841
		if adx > 8 then -- 5841
			e.facing = dx > 0 and 1 or -1 -- 5843
		end -- 5843
		e.warnT = math.max(0, e.warnT - 1) -- 5845
		if e.warnT <= 0 then -- 5845
			local inHit = math.abs(p.x - e.x) <= 56 and math.abs((e.depth or 0) - p.depth) <= 24 and math.abs(p.y - e.y) <= 44 -- 5847
			if inHit then -- 5847
				local fromFront = (e.x - p.x) * p.facing > 0 -- 5852
				local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5853
				if not rollDodges and self.invulnT <= 0 then -- 5853
					self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5855
					self.craftT = 0 -- 5856
					self.hp = self.hp - 1 -- 5857
					self:emit("actorHit", { -- 5858
						target = "player", -- 5858
						amount = 1, -- 5858
						hp = self.hp, -- 5858
						maxHp = self.maxHp, -- 5858
						enemyX = e.x -- 5858
					}) -- 5858
					self:flashSet( -- 5859
						(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5859
						0.8 -- 5859
					) -- 5859
					if self.hp <= 0 then -- 5859
						self:campaignFailed() -- 5861
						return -- 5862
					end -- 5862
				end -- 5862
			end -- 5862
			e.attackPhase = "recover" -- 5866
			e.swingT = 54 -- 5867
		end -- 5867
		return -- 5869
	end -- 5869
	if phase == "recover" then -- 5869
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 5873
		if e.swingT <= 0 then -- 5873
			e.attackPhase = "none" -- 5875
		end -- 5875
		if (e.swingT or 0) > 40 then -- 5875
			e.vx = 0 -- 5879
			e.depthSpeed = 0 -- 5880
			return -- 5881
		end -- 5881
	elseif (e.swingT or 0) > 0 then -- 5881
		e.swingT = (e.swingT or 0) - 1 -- 5884
	end -- 5884
	if adx <= 46 and sameLane and sameHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 5884
		e.attackPhase = "windup" -- 5889
		e.warnT = 16 -- 5890
		e.swingT = 0 -- 5891
		e.vx = 0 -- 5892
		e.depthSpeed = 0 -- 5893
		if adx > 4 then -- 5893
			e.facing = dx > 0 and 1 or -1 -- 5895
		end -- 5895
		resetNavState(e.nav) -- 5897
		return -- 5898
	end -- 5898
	local standSide = dx >= 0 and -1 or 1 -- 5902
	local goalX = p.x + standSide * 38 -- 5903
	local goalDepth = guardLane and (e.depth or 0) or p.depth -- 5904
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 5905
	local res = stepNpcNav25D(world, { -- 5906
		x = e.x, -- 5907
		y = e.y, -- 5908
		depth = e.depth or 0, -- 5909
		w = e.w, -- 5910
		h = e.h, -- 5911
		halfD = ACTOR_DEPTH_HALF, -- 5912
		targetX = goalX, -- 5913
		targetDepth = goalDepth, -- 5914
		moveSpeed = 60 * moveMul, -- 5915
		depthSpeed = 48 * moveMul, -- 5916
		dt = dt, -- 5917
		arriveX = 6, -- 5918
		arriveDepth = 10, -- 5919
		lockDepth = guardLane, -- 5920
		jumpableMaxH = 0, -- 5921
		probeDist = 26, -- 5922
		stuckThreshold = 18, -- 5923
		normalizeDiagonal = true -- 5924
	}, e.nav) -- 5924
	e.x = res.x -- 5927
	e.depth = res.depth -- 5928
	e.vx = res.vx -- 5929
	e.depthSpeed = res.depthSpeed -- 5930
	if res.movedDirX ~= 0 then -- 5930
		e.facing = res.movedDirX -- 5932
	elseif adx > 10 then -- 5932
		e.facing = dx > 0 and 1 or -1 -- 5934
	end -- 5934
end -- 5801
function Play.prototype.stepBreaker(self, e, dt) -- 5939
	local p = self.player -- 5940
	local world = self:npcNavWorld(true) -- 5941
	if e.nav == nil then -- 5941
		e.nav = createNavState() -- 5943
	end -- 5943
	if e.awake ~= true then -- 5943
		if math.abs(p.x - e.x) < 560 and not hasFullWidthBarrierBetween( -- 5943
			world, -- 5946
			e.x, -- 5946
			p.x, -- 5946
			e.y, -- 5946
			e.h, -- 5946
			ACTOR_DEPTH_HALF -- 5946
		) then -- 5946
			e.awake = true -- 5947
		else -- 5947
			e.vx = 0 -- 5949
			e.depthSpeed = 0 -- 5950
			if math.abs(p.x - e.x) > 10 then -- 5950
				e.facing = p.x >= e.x and 1 or -1 -- 5952
			end -- 5952
			return -- 5954
		end -- 5954
	end -- 5954
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 5954
		e.vx = 0 -- 5959
		e.depthSpeed = 0 -- 5960
		return -- 5961
	end -- 5961
	local target = nil -- 5965
	local bestD = 1000000000 -- 5966
	local i = 0 -- 5967
	do -- 5967
		i = 0 -- 5968
		while i < #self.boxes do -- 5968
			do -- 5968
				local b = self.boxes[i + 1] -- 5969
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 5969
					goto __continue988 -- 5971
				end -- 5971
				local cx = (b.x0 + b.x1) * 0.5 -- 5973
				local d = math.abs(cx - e.x) -- 5974
				if d > 680 or math.abs(cx - p.x) > 720 then -- 5974
					goto __continue988 -- 5976
				end -- 5976
				if hasFullWidthBarrierBetween( -- 5976
					world, -- 5978
					e.x, -- 5978
					cx, -- 5978
					e.y, -- 5978
					e.h, -- 5978
					ACTOR_DEPTH_HALF, -- 5978
					0, -- 5978
					b -- 5978
				) then -- 5978
					goto __continue988 -- 5979
				end -- 5979
				if d < bestD then -- 5979
					bestD = d -- 5982
					target = b -- 5983
				end -- 5983
			end -- 5983
			::__continue988:: -- 5983
			i = i + 1 -- 5968
		end -- 5968
	end -- 5968
	local phase = e.attackPhase or "none" -- 5987
	if phase == "windup" then -- 5987
		e.vx = 0 -- 5990
		e.depthSpeed = 0 -- 5991
		e.warnT = math.max(0, e.warnT - 1) -- 5992
		if e.warnT <= 0 then -- 5992
			local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 5994
			local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 5995
			local targetReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 42 or 60 -- 5998
			if target ~= nil and math.abs(targetCx - e.x) <= targetReachX and math.abs((e.depth or 0) - targetDepth) <= 26 then -- 5998
				self:damageProp(target, 2) -- 6000
			elseif math.abs(p.x - e.x) <= 60 and math.abs((e.depth or 0) - p.depth) <= 26 and math.abs(p.y - e.y) <= 44 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 6000
				self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 6006
				self.craftT = 0 -- 6007
				self.hp = self.hp - 1 -- 6008
				self:emit("actorHit", { -- 6009
					target = "player", -- 6009
					amount = 1, -- 6009
					hp = self.hp, -- 6009
					maxHp = self.maxHp, -- 6009
					enemyX = e.x -- 6009
				}) -- 6009
				self:flashSet("破障手近身", 0.8) -- 6010
				if self.hp <= 0 then -- 6010
					self:campaignFailed() -- 6012
					return -- 6013
				end -- 6013
			end -- 6013
			e.attackPhase = "recover" -- 6016
			e.swingT = 46 -- 6017
		end -- 6017
		return -- 6019
	end -- 6019
	if phase == "recover" then -- 6019
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6023
		if e.swingT <= 0 then -- 6023
			e.attackPhase = "none" -- 6025
		end -- 6025
		if (e.swingT or 0) > 24 then -- 6025
			e.vx = 0 -- 6029
			e.depthSpeed = 0 -- 6030
			return -- 6031
		end -- 6031
	elseif (e.swingT or 0) > 0 then -- 6031
		e.swingT = (e.swingT or 0) - 1 -- 6034
	end -- 6034
	local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6037
	local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6038
	local side = e.x >= targetCx and 1 or -1 -- 6041
	local goalX = target ~= nil and (side > 0 and target.x1 + e.w * 0.5 + 4 or target.x0 - e.w * 0.5 - 4) or p.x + side * 38 -- 6042
	local attackReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 36 or 50 -- 6045
	local inAttackX = math.abs(targetCx - e.x) <= attackReachX -- 6046
	local inAttackDepth = math.abs((e.depth or 0) - targetDepth) <= (target ~= nil and 22 or 24) -- 6047
	local inAttackHeight = target ~= nil or math.abs(p.y - e.y) <= 44 -- 6048
	if inAttackX and inAttackDepth and inAttackHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6048
		e.attackPhase = "windup" -- 6051
		e.warnT = 18 -- 6052
		e.swingT = 0 -- 6053
		e.vx = 0 -- 6054
		e.depthSpeed = 0 -- 6055
		if math.abs(targetCx - e.x) > 4 then -- 6055
			e.facing = targetCx >= e.x and 1 or -1 -- 6057
		end -- 6057
		resetNavState(e.nav) -- 6059
		return -- 6060
	end -- 6060
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6063
	local res = stepNpcNav25D(world, { -- 6064
		x = e.x, -- 6065
		y = e.y, -- 6066
		depth = e.depth or 0, -- 6067
		w = e.w, -- 6068
		h = e.h, -- 6069
		halfD = ACTOR_DEPTH_HALF, -- 6070
		targetX = goalX, -- 6071
		targetDepth = targetDepth, -- 6072
		moveSpeed = 48 * moveMul, -- 6073
		depthSpeed = 44 * moveMul, -- 6074
		dt = dt, -- 6075
		arriveX = 8, -- 6076
		arriveDepth = 12, -- 6077
		jumpableMaxH = 0, -- 6078
		probeDist = 26, -- 6079
		stuckThreshold = 18, -- 6080
		ignoreBox = target, -- 6081
		normalizeDiagonal = true -- 6082
	}, e.nav) -- 6082
	e.x = res.x -- 6085
	e.depth = res.depth -- 6086
	e.vx = res.vx -- 6087
	e.depthSpeed = res.depthSpeed -- 6088
	if res.movedDirX ~= 0 then -- 6088
		e.facing = res.movedDirX -- 6090
	elseif math.abs(targetCx - e.x) > 10 then -- 6090
		e.facing = targetCx >= e.x and 1 or -1 -- 6092
	end -- 6092
	if res.blockedX and res.blockerX ~= nil and res.blockerX.breakable ~= nil and res.blockerX.broken ~= true and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6092
		e.attackPhase = "windup" -- 6098
		e.warnT = 18 -- 6099
		e.vx = 0 -- 6100
		e.depthSpeed = 0 -- 6101
		local bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5 -- 6102
		e.facing = bcx >= e.x and 1 or -1 -- 6103
	end -- 6103
end -- 5939
function Play.prototype.applyMeleeEnemySeparation(self, dt) -- 6108
	if dt <= 0 or #self.enemies < 2 then -- 6108
		return -- 6110
	end -- 6110
	local world = self:npcNavWorld(true) -- 6112
	local step = 24 * dt -- 6113
	local i = 0 -- 6114
	local j = 0 -- 6115
	do -- 6115
		i = 0 -- 6116
		while i < #self.enemies do -- 6116
			do -- 6116
				local a = self.enemies[i + 1] -- 6117
				if not a.alive or a.awake ~= true or a.kind ~= "shield" and a.kind ~= "breaker" then -- 6117
					goto __continue1010 -- 6119
				end -- 6119
				if (a.attackPhase or "none") == "windup" then -- 6119
					goto __continue1010 -- 6122
				end -- 6122
				do -- 6122
					j = i + 1 -- 6124
					while j < #self.enemies do -- 6124
						do -- 6124
							local b = self.enemies[j + 1] -- 6125
							if not b.alive or b.awake ~= true or b.kind ~= "shield" and b.kind ~= "breaker" then -- 6125
								goto __continue1014 -- 6127
							end -- 6127
							local dx = b.x - a.x -- 6129
							local dd = (b.depth or 0) - (a.depth or 0) -- 6130
							if math.abs(dx) >= 28 or math.abs(dd) >= 14 then -- 6130
								goto __continue1014 -- 6132
							end -- 6132
							local pushDir = dx >= 0 and 1 or -1 -- 6134
							local aGuard = self.room.key == "c2-granary" and a.kind == "shield" and (a.depth or 0) >= 20 -- 6135
							local bGuard = self.room.key == "c2-granary" and b.kind == "shield" and (b.depth or 0) >= 20 -- 6136
							if not aGuard then -- 6136
								local ra = moveNpcX( -- 6138
									world, -- 6138
									a.x, -- 6138
									a.y, -- 6138
									a.depth or 0, -- 6138
									a.w, -- 6138
									a.h, -- 6138
									ACTOR_DEPTH_HALF, -- 6138
									-pushDir * step -- 6138
								) -- 6138
								a.x = ra.x -- 6139
							end -- 6139
							if not bGuard and (b.attackPhase or "none") ~= "windup" then -- 6139
								local rb = moveNpcX( -- 6142
									world, -- 6142
									b.x, -- 6142
									b.y, -- 6142
									b.depth or 0, -- 6142
									b.w, -- 6142
									b.h, -- 6142
									ACTOR_DEPTH_HALF, -- 6142
									pushDir * step -- 6142
								) -- 6142
								b.x = rb.x -- 6143
							end -- 6143
						end -- 6143
						::__continue1014:: -- 6143
						j = j + 1 -- 6124
					end -- 6124
				end -- 6124
			end -- 6124
			::__continue1010:: -- 6124
			i = i + 1 -- 6116
		end -- 6116
	end -- 6116
end -- 6108
function Play.prototype.applyEnemyKnockback(self, e, deltaX, immediateOnly) -- 6150
	if immediateOnly == nil then -- 6150
		immediateOnly = false -- 6150
	end -- 6150
	if math.abs(deltaX) <= 0.1 then -- 6150
		return -- 6152
	end -- 6152
	local world = self:npcNavWorld(true) -- 6154
	if immediateOnly or not e.alive then -- 6154
		local res = moveNpcX( -- 6156
			world, -- 6156
			e.x, -- 6156
			e.y, -- 6156
			e.depth or 0, -- 6156
			e.w, -- 6156
			e.h, -- 6156
			ACTOR_DEPTH_HALF, -- 6156
			deltaX -- 6156
		) -- 6156
		e.x = res.x -- 6157
		return -- 6158
	end -- 6158
	local sign = deltaX >= 0 and 1 or -1 -- 6160
	local instant = sign * math.min( -- 6161
		12, -- 6161
		math.abs(deltaX) -- 6161
	) -- 6161
	local res = moveNpcX( -- 6162
		world, -- 6162
		e.x, -- 6162
		e.y, -- 6162
		e.depth or 0, -- 6162
		e.w, -- 6162
		e.h, -- 6162
		ACTOR_DEPTH_HALF, -- 6162
		instant -- 6162
	) -- 6162
	e.x = res.x -- 6163
	local remain = deltaX - instant -- 6164
	if not res.blocked and math.abs(remain) > 1 then -- 6164
		e.knockVx = (e.knockVx or 0) + remain * 11 -- 6166
	end -- 6166
	if e.attackPhase == "windup" then -- 6166
		e.attackPhase = "none" -- 6170
		e.warnT = 0 -- 6171
	end -- 6171
	resetNavState(e.nav) -- 6173
end -- 6150
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 6177
	local world = self:npcNavWorld(true) -- 6178
	local res = moveNpcX( -- 6179
		world, -- 6179
		e.x, -- 6179
		e.y, -- 6179
		e.depth or 0, -- 6179
		e.w, -- 6179
		e.h, -- 6179
		ACTOR_DEPTH_HALF, -- 6179
		nextX - e.x -- 6179
	) -- 6179
	return res.blocked -- 6180
end -- 6177
function Play.prototype.campaignFailed(self) -- 6183
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 6183
		local p = self.player -- 6186
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 6187
		self.hp = self.maxHp -- 6190
		self.invulnT = INVULN_RESPAWN_TICKS -- 6191
		self.reloadT = 0 -- 6192
		self:closeReloadPuzzle() -- 6193
		self.gripping = false -- 6194
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 6195
		self:placeActorSafely(p, respawnX, 0, 0) -- 6196
		if not self.carryOn and self.partner.alive then -- 6196
			self:placeActorSafely( -- 6198
				self.partner, -- 6198
				math.max(self.room.minX + 30, respawnX - 46), -- 6198
				0, -- 6198
				0 -- 6198
			) -- 6198
		elseif self.carryOn then -- 6198
			self:carryPose() -- 6200
		end -- 6200
		self.cam.x = p.x -- 6202
		local ei = 0 -- 6203
		do -- 6203
			ei = 0 -- 6204
			while ei < #self.enemies do -- 6204
				do -- 6204
					local e = self.enemies[ei + 1] -- 6205
					if not e.alive or e.x < respawnX - 120 then -- 6205
						goto __continue1030 -- 6207
					end -- 6207
					e.x = e.homeX == nil and e.x or e.homeX -- 6209
					if e.homeDepth ~= nil then -- 6209
						e.depth = e.homeDepth -- 6211
					end -- 6211
					e.vx = 0 -- 6213
					e.depthSpeed = 0 -- 6214
					e.knockVx = 0 -- 6215
					e.attackPhase = "none" -- 6216
					e.warnT = 0 -- 6217
					e.fireCd = 45 -- 6218
					e.swingT = 0 -- 6219
					e.awake = false -- 6220
					resetNavState(e.nav) -- 6221
				end -- 6221
				::__continue1030:: -- 6221
				ei = ei + 1 -- 6204
			end -- 6204
		end -- 6204
		resetNavState(self.partnerNav) -- 6223
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6224
		return -- 6225
	end -- 6225
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 6225
		if self.escortFailed then -- 6225
			return -- 6231
		end -- 6231
		if self.useEscortDeathSummary then -- 6231
			local story = self.run.story -- 6233
			local st = story.talents -- 6234
			local ranksCopy = { -- 6235
				vitality = st and st.ranks.vitality or 0, -- 6236
				guard = st and st.ranks.guard or 0, -- 6237
				stride = st and st.ranks.stride or 0, -- 6238
				focus = st and st.ranks.focus or 0, -- 6239
				push_force = st and st.ranks.push_force or 0, -- 6240
				echo_wide = st and st.ranks.echo_wide or 0, -- 6241
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6242
				salvage = st and st.ranks.salvage or 0 -- 6243
			} -- 6243
			local cleared = 0 -- 6245
			local segKeys = { -- 6246
				"escort1", -- 6246
				"escort2", -- 6246
				"escort3", -- 6246
				"escort4", -- 6246
				"escort5" -- 6246
			} -- 6246
			local si = 0 -- 6247
			do -- 6247
				si = 0 -- 6248
				while si < #segKeys do -- 6248
					if story.segments[segKeys[si + 1]] == true then -- 6248
						cleared = cleared + 1 -- 6250
					end -- 6250
					si = si + 1 -- 6248
				end -- 6248
			end -- 6248
			self.escortFailed = true -- 6253
			self.escortFailedTicks = 0 -- 6254
			self.talentModalActive = false -- 6255
			self.craftBench.active = false -- 6256
			self.reloadT = 0 -- 6257
			self:closeReloadPuzzle() -- 6258
			self.gripping = false -- 6259
			self.escortSummary = { -- 6260
				roomKey = self.room.key, -- 6261
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6262
				seed = st ~= nil and st.randomState or self.run.seed, -- 6263
				equippedWeapon = self.equippedWeapon, -- 6264
				segmentsCleared = cleared, -- 6265
				ranks = ranksCopy -- 6266
			} -- 6266
			self:resetEscortAttempt() -- 6268
			self:flashSet("折返山道 · 重整再赴", 2) -- 6269
			self:log("男主线折返 · 展示小结") -- 6270
			self:emit("campaignFailed", { -- 6271
				room = self.room.key, -- 6272
				hp = 0, -- 6272
				maxHp = self.maxHp, -- 6272
				reset = true, -- 6273
				to = "escort1", -- 6273
				route = self.storyRoute, -- 6273
				summary = true -- 6273
			}) -- 6273
			return -- 6275
		end -- 6275
		self:restartEscortRun() -- 6277
		return -- 6278
	end -- 6278
	local p = self.player -- 6280
	self.hp = self.maxHp -- 6281
	self.invulnT = INVULN_RESPAWN_TICKS -- 6282
	self.reloadT = 0 -- 6283
	self:closeReloadPuzzle() -- 6284
	self.gripping = false -- 6285
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 6286
	self:log("被击倒") -- 6287
	p.x = self.room.minX + 90 -- 6288
	p.y = 0 -- 6289
	p.depth = 0 -- 6290
	p.vx = 0 -- 6291
	p.vy = 0 -- 6292
	p.onGround = true -- 6293
	p.rollT = 0 -- 6294
	self.partner.x = p.x - 50 -- 6295
	self.partner.y = 0 -- 6296
	self.partner.depth = 0 -- 6297
	self.cam.x = p.x -- 6298
	local i = 0 -- 6299
	do -- 6299
		i = 0 -- 6300
		while i < #self.enemies do -- 6300
			do -- 6300
				local e = self.enemies[i + 1] -- 6301
				if not e.alive then -- 6301
					goto __continue1040 -- 6303
				end -- 6303
				e.x = e.homeX == nil and e.x or e.homeX -- 6305
				if e.homeDepth ~= nil then -- 6305
					e.depth = e.homeDepth -- 6307
				end -- 6307
				e.vx = 0 -- 6309
				e.depthSpeed = 0 -- 6310
				e.knockVx = 0 -- 6311
				e.attackPhase = "none" -- 6312
				e.warnT = 0 -- 6313
				e.fireCd = 40 -- 6314
				e.swingT = 0 -- 6315
				e.awake = false -- 6316
				resetNavState(e.nav) -- 6317
			end -- 6317
			::__continue1040:: -- 6317
			i = i + 1 -- 6300
		end -- 6300
	end -- 6300
	resetNavState(self.partnerNav) -- 6319
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6320
end -- 6183
function Play.prototype.isEscortRoom(self) -- 6324
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 6325
end -- 6324
function Play.prototype.confirmEscortRestart(self) -- 6329
	if not self.escortFailed then -- 6329
		return false -- 6331
	end -- 6331
	self:requestRoom("escort1", "男主线失败重开") -- 6333
	return true -- 6334
end -- 6329
function Play.prototype.restartEscortRun(self) -- 6338
	self:resetEscortAttempt() -- 6339
	self:requestRoom("escort1", "男主线失败重开") -- 6340
end -- 6338
function Play.prototype.resetEscortAttempt(self) -- 6348
	local story = self.run.story -- 6349
	local inv = self.run.inventory -- 6350
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 6351
	local nextAttempt = prevAttempt + 1 -- 6352
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 6353
	if vitBonus > 0 then -- 6353
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 6355
		story.maxHp = self.maxHp -- 6356
	end -- 6356
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 6358
	self.hp = self.maxHp -- 6359
	story.hp = self.maxHp -- 6360
	story.cp = nil -- 6361
	self.checkpointSnap = nil -- 6362
	story.carry = false -- 6363
	self.carryOn = false -- 6364
	story.craftedWeapon = "" -- 6365
	self.equippedWeapon = "standard_gun" -- 6366
	story.equippedWeapon = "standard_gun" -- 6367
	story.escortDone = false -- 6368
	self.escortDone = false -- 6369
	story.segments = {} -- 6370
	inv.wood = 0 -- 6371
	inv.bell = 0 -- 6372
	inv.scrap = 0 -- 6373
	inv.wedge = 0 -- 6374
	inv.ammo = 0 -- 6375
	inv.quickbelt = 0 -- 6376
	inv.shield = 0 -- 6377
	inv.pass = 0 -- 6378
	local taken = self.run.taken -- 6379
	local keys = __TS__ObjectKeys(taken) -- 6380
	local i = 0 -- 6381
	do -- 6381
		i = 0 -- 6382
		while i < #keys do -- 6382
			local k = keys[i + 1] -- 6383
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 6383
				__TS__Delete(taken, k) -- 6385
			end -- 6385
			i = i + 1 -- 6382
		end -- 6382
	end -- 6382
	local propKeys = __TS__ObjectKeys(self.run.props) -- 6388
	do -- 6388
		i = 0 -- 6389
		while i < #propKeys do -- 6389
			local pk = propKeys[i + 1] -- 6390
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 6390
				__TS__Delete(self.run.props, pk) -- 6393
			end -- 6393
			i = i + 1 -- 6389
		end -- 6389
	end -- 6389
	self.bracedShield = nil -- 6396
	self.talentModalActive = false -- 6397
	self.run.joined = true -- 6398
	self.reloadT = 0 -- 6399
	self:closeReloadPuzzle() -- 6400
	self.gripping = false -- 6401
	self.sessionDirty = true -- 6402
	self:flashSet( -- 6403
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 6403
		2 -- 6403
	) -- 6403
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 6404
	if not self.useEscortDeathSummary then -- 6404
		self:emit("campaignFailed", { -- 6406
			room = self.room.key, -- 6407
			hp = 0, -- 6407
			maxHp = self.maxHp, -- 6407
			reset = true, -- 6408
			to = "escort1", -- 6408
			route = self.storyRoute, -- 6408
			attempt = nextAttempt -- 6408
		}) -- 6408
	end -- 6408
end -- 6348
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 6414
	local i = 0 -- 6415
	do -- 6415
		i = 0 -- 6416
		while i < #self.enemies do -- 6416
			do -- 6416
				if i == skipIndex then -- 6416
					goto __continue1058 -- 6418
				end -- 6418
				local e = self.enemies[i + 1] -- 6420
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6420
					goto __continue1058 -- 6422
				end -- 6422
				e.awake = true -- 6424
				e.fireCd = math.max(e.fireCd or 0, 150) -- 6425
				e.warnT = 0 -- 6426
			end -- 6426
			::__continue1058:: -- 6426
			i = i + 1 -- 6416
		end -- 6416
	end -- 6416
end -- 6414
function Play.prototype.stepEnemies(self, dt, input) -- 6430
	local i = 0 -- 6431
	do -- 6431
		i = 0 -- 6432
		while i < #self.enemies do -- 6432
			local e = self.enemies[i + 1] -- 6433
			if e.hitT > 0 then -- 6433
				e.hitT = e.hitT - dt -- 6435
			end -- 6435
			i = i + 1 -- 6432
		end -- 6432
	end -- 6432
	if self.coveredFlash > 0 then -- 6432
		self.coveredFlash = self.coveredFlash - dt -- 6439
	end -- 6439
	if self.isCampaign or self:isCityExplore() then -- 6439
		self:stepCampaignEnemies(dt, input) -- 6442
		return -- 6443
	end -- 6443
	local nonCampWorld = self:npcNavWorld(true) -- 6445
	do -- 6445
		i = 0 -- 6446
		while i < #self.enemies do -- 6446
			local e = self.enemies[i + 1] -- 6447
			e.vx = 0 -- 6448
			e.depthSpeed = 0 -- 6449
			if e.alive and e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 6449
				local resK = moveNpcX( -- 6451
					nonCampWorld, -- 6451
					e.x, -- 6451
					e.y, -- 6451
					e.depth or 0, -- 6451
					e.w, -- 6451
					e.h, -- 6451
					ACTOR_DEPTH_HALF, -- 6451
					e.knockVx * dt -- 6451
				) -- 6451
				e.x = resK.x -- 6452
				e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 6453
				if math.abs(e.knockVx) <= 4 then -- 6453
					e.knockVx = 0 -- 6455
				end -- 6455
			elseif not e.alive then -- 6455
				e.knockVx = 0 -- 6458
			end -- 6458
			i = i + 1 -- 6446
		end -- 6446
	end -- 6446
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 6462
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 6462
		return -- 6464
	end -- 6464
	do -- 6464
		i = 0 -- 6466
		while i < #self.enemies do -- 6466
			do -- 6466
				local e = self.enemies[i + 1] -- 6467
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 6467
					goto __continue1074 -- 6469
				end -- 6469
				if e.warnT > 0 then -- 6469
					e.warnT = e.warnT - 1 -- 6472
					if e.warnT <= 0 then -- 6472
						self:enemyFire(e, input) -- 6474
					end -- 6474
					goto __continue1074 -- 6476
				end -- 6476
				if e.fireCd > 0 then -- 6476
					e.fireCd = e.fireCd - 1 -- 6479
					if e.fireCd <= 0 then -- 6479
						e.warnT = WARN_TICKS -- 6481
					end -- 6481
				else -- 6481
					e.warnT = WARN_TICKS -- 6485
				end -- 6485
			end -- 6485
			::__continue1074:: -- 6485
			i = i + 1 -- 6466
		end -- 6466
	end -- 6466
end -- 6430
function Play.prototype.enemyFire(self, e, input) -- 6491
	local p = self.player -- 6492
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 6492
		self:flashSet("枪声响在远处", 0.4) -- 6494
		e.fireCd = FIRE_COOLDOWN -- 6495
		return -- 6496
	end -- 6496
	if self:blockedShot(e, p) then -- 6496
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6499
		e.fireCd = FIRE_COOLDOWN -- 6500
		return -- 6501
	end -- 6501
	local cover = self:blockedByCover(e, p) -- 6504
	local hugging = cover ~= nil -- 6505
	self.coverBlocking = hugging -- 6506
	local covered = hugging and input.cover.held -- 6507
	if covered then -- 6507
		self.coveredFlash = 0.5 -- 6509
		self:flashSet("掩体挡下", 0.5) -- 6510
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6511
		e.fireCd = FIRE_COOLDOWN -- 6516
		return -- 6517
	end -- 6517
	if self.invulnT > 0 then -- 6517
		e.fireCd = FIRE_COOLDOWN -- 6520
		return -- 6521
	end -- 6521
	self.invulnT = INVULN_HIT_TICKS -- 6523
	self.hp = self.hp - 1 -- 6524
	self:emit("actorHit", { -- 6525
		target = "player", -- 6525
		amount = 1, -- 6525
		hp = self.hp, -- 6525
		maxHp = self.maxHp, -- 6525
		enemyX = e.x -- 6525
	}) -- 6525
	self:flashSet( -- 6526
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6526
		0.7 -- 6526
	) -- 6526
	e.fireCd = FIRE_COOLDOWN -- 6527
	if self.hp <= 0 then -- 6527
		if self.room.key == "tutorial" then -- 6527
			self.hp = 1 -- 6530
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6531
		else -- 6531
			self:gateFailed() -- 6533
		end -- 6533
	end -- 6533
end -- 6491
function Play.prototype.blockedByCover(self, enemy, p) -- 6539
	local b = self:coverAt(p) -- 6540
	if b == nil then -- 6540
		return nil -- 6542
	end -- 6542
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6544
end -- 6539
function Play.prototype.gateFailed(self) -- 6548
	local ____temp_186 -- 6549
	if self.room.story == nil then -- 6549
		____temp_186 = nil -- 6549
	else -- 6549
		____temp_186 = self.room.story.gate -- 6549
	end -- 6549
	local g = ____temp_186 -- 6549
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6550
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6551
	self.gateTick = 0 -- 6552
	self.gateSpawned = 0 -- 6553
	self.enemies = {} -- 6554
	self.gateFailCount = self.gateFailCount + 1 -- 6555
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6557
	self.player.y = 0 -- 6558
	self.player.vy = 0 -- 6559
	self.player.depth = 0 -- 6560
	self.player.depthSpeed = 0 -- 6561
	self.player.onGround = true -- 6562
	self.player.crouch = false -- 6563
	self.player.h = SOLDIER_H -- 6564
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6565
	self.partner.y = 0 -- 6566
	self.partner.vy = 0 -- 6567
	self.partner.depth = 0 -- 6568
	self.partner.depthSpeed = 0 -- 6569
	self.partner.onGround = true -- 6570
	self.cam.x = self.player.x -- 6571
	self.phase = "gate-idle" -- 6572
	self.phaseTick = 0 -- 6573
	self.coverHug = false -- 6574
	self.coverBlocking = false -- 6575
	self.coverEntity = "" -- 6576
	self.gateNeedConfirm = true -- 6577
	self.gateRestartArmed = false -- 6578
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6579
end -- 6548
function Play.prototype.finishOutsideCart(self) -- 6583
	self.redCartMemoryT = 30 -- 6584
	if self.run.story ~= nil then -- 6584
		self.run.story.segments.outside_cart = true -- 6586
		self.run.story.segments.outside_memory = true -- 6587
	end -- 6587
	self.sessionDirty = true -- 6589
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6590
end -- 6583
function Play.prototype.stepInteract(self, dt, input) -- 6593
	local p = self.player -- 6594
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6595
	local calmUsed = self.calmConsumed -- 6596
	self.calmConsumed = false -- 6597
	local calming = self.escort.state == "calming" -- 6599
	self.focusCart = false -- 6600
	if self.room.key == "outside" then -- 6600
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6602
	end -- 6602
	if not calmUsed and not calming then -- 6602
		self:stepCart(dt, input) -- 6606
	end -- 6606
	if calmUsed then -- 6606
		self:flashSet("安抚 · 敲两下", 0.8) -- 6611
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6611
		if self.knockT > 0 then -- 6611
			self.knocks = self.knocks + 1 -- 6616
		else -- 6616
			self.knocks = 1 -- 6618
		end -- 6618
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6620
		self.knockT = 1.2 -- 6621
		if self.knocks >= 2 then -- 6621
			self:flashSet("敲两下", 0.8) -- 6623
			self.knocks = 0 -- 6624
		else -- 6624
			self:flashSet("敲一下", 0.5) -- 6626
		end -- 6626
	elseif self.knockT > 0 then -- 6626
		self.knockT = self.knockT - dt -- 6629
		if self.knockT <= 0 then -- 6629
			self.knocks = 0 -- 6631
		end -- 6631
	end -- 6631
	local i = 0 -- 6636
	do -- 6636
		i = 0 -- 6637
		while i < #self.room.marks do -- 6637
			do -- 6637
				local m = self.room.marks[i + 1] -- 6638
				if m.kind ~= 0 then -- 6638
					goto __continue1106 -- 6640
				end -- 6640
				local subjects = {self.partner, self.player} -- 6642
				local k = 0 -- 6643
				do -- 6643
					k = 0 -- 6644
					while k < #subjects do -- 6644
						do -- 6644
							local s = subjects[k + 1] -- 6645
							if not s.alive then -- 6645
								goto __continue1109 -- 6647
							end -- 6647
							local dx = s.x - m.x -- 6649
							local dy = s.y - m.y -- 6650
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6650
								self.checkpoint = m.x -- 6652
								self.checkpointCartAxle = self.cartAxle -- 6653
								if self.isCampaign then -- 6653
									self:captureCheckpoint(m.x) -- 6656
								end -- 6656
								if self.room.cart.bodyW > 0 then -- 6656
									if self.cartDocked then -- 6656
										self:flashSet("检查点 · 车已落窝", 1) -- 6660
									else -- 6660
										self:flashSet("检查点 · 车还没到位", 1) -- 6662
									end -- 6662
								else -- 6662
									self:flashSet("检查点", 1) -- 6665
								end -- 6665
							end -- 6665
						end -- 6665
						::__continue1109:: -- 6665
						k = k + 1 -- 6644
					end -- 6644
				end -- 6644
			end -- 6644
			::__continue1106:: -- 6644
			i = i + 1 -- 6637
		end -- 6637
	end -- 6637
	self:checkCarryGate() -- 6671
end -- 6593
function Play.prototype.bottleAimHeld(self, input) -- 6674
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6675
end -- 6674
function Play.prototype.cancelBottleAim(self, input) -- 6679
	self.aimHold = 0 -- 6680
	self.bottleAimX = -1 -- 6681
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6682
end -- 6679
function Play.prototype.bottleOnShelf(self) -- 6685
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6686
end -- 6685
function Play.prototype.canPickUpBottle(self) -- 6689
	local bottle = self.room.bottle -- 6690
	if bottle == nil or not self:bottleOnShelf() then -- 6690
		return false -- 6691
	end -- 6691
	local dx = self.player.x - bottle.x -- 6692
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6693
	local dz = self.player.depth -- 6694
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 6695
end -- 6689
function Play.prototype.stepVillage(self, dt, input) -- 6699
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 6699
		return -- 6701
	end -- 6701
	local p = self.player -- 6703
	local scav = self.room.scavenger -- 6704
	if input.interact.pressed and self:canPickUpBottle() then -- 6704
		self.hasBottle = true -- 6708
		self:flashSet("拾起瓶子", 0.8) -- 6709
	end -- 6709
	if self.hasBottle then -- 6709
		local kbmMouseAim = input:isKbmMode() and input.inside -- 6714
		local rawAimHeld = self:bottleAimHeld(input) -- 6715
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 6716
		if input.bottleCanceled then -- 6716
			self:cancelBottleAim(input) -- 6718
		elseif self.bottleAimCancelLatch then -- 6718
			self.bottleAimCancelLatch = rawAimHeld -- 6720
		elseif rawAimHeld then -- 6720
			self.aimHold = self.aimHold + dt -- 6722
			if self.aimHold > 1.2 then -- 6722
				self.aimHold = 1.2 -- 6724
			end -- 6724
			local cached = self:bottleEnd() -- 6728
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 6728
				local bx = self.room.basinX -- 6731
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 6732
				if dBasin <= 38 then -- 6732
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 6734
				end -- 6734
			end -- 6734
			self.bottleAimX = cached.x -- 6737
			self.bottleAimY = cached.y -- 6738
			self.bottleAimDepth = cached.depth -- 6739
			self.bottleAimHitBasin = cached.hitBasin -- 6740
		else -- 6740
			if rawAimReleased then -- 6740
				if self.aimHold < 0.12 then -- 6740
					self:flashSet( -- 6744
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 6745
						0.9 -- 6748
					) -- 6748
				else -- 6748
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 6751
					self:throwBottle(____end) -- 6754
				end -- 6754
			end -- 6754
			self:cancelBottleAim() -- 6757
		end -- 6757
	else -- 6757
		self.aimHold = 0 -- 6760
		self.bottleAimX = -1 -- 6761
		self.bottleAimCancelLatch = false -- 6762
	end -- 6762
	local fly = self.bottleFly -- 6767
	if fly ~= nil then -- 6767
		fly.t = fly.t + dt -- 6769
		fly.x = fly.x0 + fly.vx * fly.t -- 6770
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 6771
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 6772
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 6772
			self:landBottle(fly) -- 6774
		end -- 6774
	end -- 6774
	if self.bottleLandT > 0 then -- 6774
		self.bottleLandT = self.bottleLandT - dt -- 6778
	end -- 6778
	if scav ~= nil then -- 6778
		self:stepScav(dt, scav) -- 6782
	end -- 6782
	local line = self.room.passLine -- 6785
	if line ~= nil and not self.passed and p.x >= line then -- 6785
		self.passed = true -- 6787
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 6788
	end -- 6788
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 6791
	if underTable then -- 6791
		self.footHintT = self.footHintT - 1 -- 6793
		if self.footHintT <= 0 then -- 6793
			self.footHintT = 90 -- 6795
			local sdx = self.scavX - p.x -- 6796
			local sdz = self.scavDepth - p.depth -- 6797
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 6798
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 6799
			local heard = self.scavState == "chase" or near and not walkingAway -- 6800
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 6801
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 6802
		end -- 6802
	else -- 6802
		self.footHintT = 0 -- 6805
	end -- 6805
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 6805
		self.ditchHinted = true -- 6809
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 6810
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 6811
	end -- 6811
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 6814
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 6814
		self:requestRoom("forest", "蹲下钻过暗渠") -- 6817
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 6818
	end -- 6818
end -- 6699
function Play.prototype.bottleEnd(self) -- 6823
	if self.bottleMapper ~= nil then -- 6823
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 6825
		hit.x = math.max( -- 6826
			self.room.minX + 12, -- 6826
			math.min(self.room.maxX - 12, hit.x) -- 6826
		) -- 6826
		return hit -- 6827
	end -- 6827
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6829
	local clampedX = math.max( -- 6832
		self.room.minX + 12, -- 6832
		math.min(self.room.maxX - 12, aim.x) -- 6832
	) -- 6832
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 6833
	return {x = clampedX, y = g, depth = 0} -- 6834
end -- 6823
function Play.prototype.throwBottle(self, ____end) -- 6838
	local tx = ____end.x -- 6839
	local ty = ____end.y -- 6840
	local p = self.player -- 6841
	local dir = tx >= p.x and 1 or -1 -- 6843
	p.facing = dir -- 6844
	local x0 = p.x + dir * 10 -- 6845
	local y0 = p.y + p.h * 0.7 -- 6846
	self.bottleTargetX = tx -- 6847
	self.bottleTargetY = ty -- 6848
	self.bottleSurfaceY = ty -- 6849
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 6850
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 6851
	self.bottleFly = { -- 6852
		x = x0, -- 6852
		y = y0, -- 6852
		x0 = x0, -- 6852
		y0 = y0, -- 6852
		vx = vx, -- 6852
		vy = vy, -- 6852
		t = 0, -- 6852
		startDepth = p.depth, -- 6852
		target = ____end -- 6852
	} -- 6852
	self.hasBottle = false -- 6853
	self:flashSet("投出", 0.4) -- 6854
	self:emit( -- 6855
		"bottleThrown", -- 6855
		{ -- 6855
			fromX = x0, -- 6856
			fromY = y0, -- 6857
			targetX = tx, -- 6858
			targetY = ty, -- 6859
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 6860
		} -- 6860
	) -- 6860
end -- 6838
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 6865
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 6865
		return "soft" -- 6867
	end -- 6867
	local ____hitBasin_187 = hitBasin -- 6869
	if ____hitBasin_187 == nil then -- 6869
		____hitBasin_187 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 6869
	end -- 6869
	if ____hitBasin_187 then -- 6869
		return "iron" -- 6870
	end -- 6870
	return "brick" -- 6872
end -- 6865
function Play.prototype.landBottle(self, fly) -- 6876
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 6877
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 6878
	local s = self.room.scavenger -- 6879
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 6880
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 6881
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 6882
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 6883
	self.bottleFly = nil -- 6884
	self.bottleTargetX = -1 -- 6885
	self.bottleTargetY = 0 -- 6886
	self.bottleSurfaceY = -1 -- 6887
	self.bottleLandX = x -- 6888
	self.bottleLandY = y -- 6889
	self.bottleLandDepth = fly.target.depth -- 6890
	self.bottleLandSurface = surface -- 6891
	self.bottleLandT = 0.9 -- 6892
	self:emit("bottleLanded", { -- 6893
		x = x, -- 6894
		y = y, -- 6895
		surface = surface, -- 6896
		heard = heard, -- 6897
		resonance = surface == "iron", -- 6898
		stallTicks = heard and stallTicks or 0, -- 6899
		scavState = self.scavState -- 6900
	}) -- 6900
	self:hearBottle(x, surface, fly.target.depth) -- 6902
end -- 6876
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 6906
	if surface == nil then -- 6906
		surface = "brick" -- 6906
	end -- 6906
	if landDepth == nil then -- 6906
		landDepth = SCAVENGER_DEPTH -- 6906
	end -- 6906
	local s = self.room.scavenger -- 6907
	if s == nil then -- 6907
		return -- 6909
	end -- 6909
	if surface == "soft" then -- 6909
		self:flashSet("落在软土 · 没出声", 0.8) -- 6912
		return -- 6913
	end -- 6913
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 6915
	if math.abs(x - self.scavX) > effRange then -- 6915
		self:flashSet("落地 · 他没听见", 0.6) -- 6917
		return -- 6918
	end -- 6918
	self.scavChase = false -- 6921
	self.scavSee = 0 -- 6922
	self.scavVx = 0 -- 6923
	self.scavDepthSpeed = 0 -- 6924
	self.scavState = "turn" -- 6925
	self.scavT = s.hearTicks -- 6926
	resetNavState(self.scavNav) -- 6927
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 6928
	if math.abs(self.scavTargetX - self.scavX) > 2 then -- 6928
		self.scavDir = self.scavTargetX >= self.scavX and 1 or -1 -- 6930
	end -- 6930
	local road = self.room.depth -- 6933
	local minD = road ~= nil and road.min + 12 or -40 -- 6934
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 6935
	self.scavTargetDepth = surface == "iron" and math.max( -- 6936
		minD, -- 6937
		math.min(maxD, 14) -- 6937
	) or math.max( -- 6937
		minD, -- 6938
		math.min(maxD, landDepth) -- 6938
	) -- 6938
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 6939
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 6940
end -- 6906
function Play.prototype.stepScav(self, dt, s) -- 6944
	if self.scavState == "chase" then -- 6944
		return -- 6947
	end -- 6947
	self.scavVx = 0 -- 6949
	self.scavDepthSpeed = 0 -- 6950
	if self.scavState == "turn" then -- 6950
		self.scavT = self.scavT - 1 -- 6952
		if self.scavT <= 0 then -- 6952
			self.scavState = "walk" -- 6954
			resetNavState(self.scavNav) -- 6955
		end -- 6955
		return -- 6957
	end -- 6957
	if self.scavState == "walk" then -- 6957
		local moved = self:moveNpcOnPlane( -- 6960
			self.scavX, -- 6960
			self.scavDepth, -- 6960
			self.scavTargetX, -- 6960
			self.scavTargetDepth, -- 6960
			s.approachSpeed, -- 6960
			dt, -- 6960
			14, -- 6960
			9, -- 6960
			s.h, -- 6960
			self.scavNav -- 6960
		) -- 6960
		self.scavX = moved.x -- 6961
		self.scavDepth = moved.depth -- 6962
		self.scavVx = moved.vx -- 6963
		self.scavDepthSpeed = moved.depthSpeed -- 6964
		if moved.movedDirX ~= 0 then -- 6964
			self.scavDir = moved.movedDirX -- 6966
		end -- 6966
		if moved.arrived or moved.blockedHold then -- 6966
			self.scavState = "stall" -- 6969
			self.scavT = s.stallTicks + self.scavStallBonus -- 6970
			self.scavStallBonus = 0 -- 6971
			self.scavVx = 0 -- 6972
			self.scavDepthSpeed = 0 -- 6973
			resetNavState(self.scavNav) -- 6974
			return -- 6975
		end -- 6975
		return -- 6977
	end -- 6977
	if self.scavState == "stall" then -- 6977
		self.scavT = self.scavT - 1 -- 6980
		if self.scavT <= 0 then -- 6980
			self.scavState = "back" -- 6982
			resetNavState(self.scavNav) -- 6983
		end -- 6983
		return -- 6985
	end -- 6985
	if self.scavState == "back" then -- 6985
		local homeX = math.max( -- 6988
			s.x0, -- 6988
			math.min(s.x1, self.scavX) -- 6988
		) -- 6988
		local moved = self:moveNpcOnPlane( -- 6989
			self.scavX, -- 6989
			self.scavDepth, -- 6989
			homeX, -- 6989
			SCAVENGER_DEPTH, -- 6989
			s.approachSpeed, -- 6989
			dt, -- 6989
			14, -- 6989
			9, -- 6989
			s.h, -- 6989
			self.scavNav -- 6989
		) -- 6989
		self.scavX = moved.x -- 6990
		self.scavDepth = moved.depth -- 6991
		self.scavVx = moved.vx -- 6992
		self.scavDepthSpeed = moved.depthSpeed -- 6993
		if moved.movedDirX ~= 0 then -- 6993
			self.scavDir = moved.movedDirX -- 6995
		end -- 6995
		if moved.arrived or moved.blockedHold then -- 6995
			if moved.arrived then -- 6995
				self.scavDepth = SCAVENGER_DEPTH -- 6999
			end -- 6999
			self.scavState = "patrol" -- 7001
			resetNavState(self.scavNav) -- 7002
			return -- 7003
		end -- 7003
		return -- 7005
	end -- 7005
	local world = self:npcNavWorld(false) -- 7007
	local prevX = self.scavX -- 7008
	local prevD = self.scavDepth -- 7009
	local resX = moveNpcX( -- 7010
		world, -- 7010
		self.scavX, -- 7010
		0, -- 7010
		self.scavDepth, -- 7010
		28, -- 7010
		s.h, -- 7010
		9, -- 7010
		self.scavDir * s.patrolSpeed * dt -- 7010
	) -- 7010
	self.scavX = resX.x -- 7011
	if resX.blocked or self.scavX >= s.x1 then -- 7011
		if self.scavX > s.x1 then -- 7011
			self.scavX = s.x1 -- 7013
		end -- 7013
		self.scavDir = -1 -- 7014
	elseif self.scavX <= s.x0 then -- 7014
		self.scavX = s.x0 -- 7016
		self.scavDir = 1 -- 7017
	end -- 7017
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 7019
	if math.abs(depthBack) > 0.5 then -- 7019
		local maxD = s.patrolSpeed * 0.6 * dt -- 7021
		local resD = moveNpcDepth( -- 7022
			world, -- 7022
			self.scavX, -- 7022
			0, -- 7022
			self.scavDepth, -- 7022
			28, -- 7022
			s.h, -- 7022
			9, -- 7022
			math.max( -- 7022
				-maxD, -- 7022
				math.min(maxD, depthBack) -- 7022
			), -- 7022
			9 -- 7022
		) -- 7022
		self.scavDepth = resD.depth -- 7023
	end -- 7023
	self.scavVx = dt > 0 and (self.scavX - prevX) / dt or 0 -- 7025
	self.scavDepthSpeed = dt > 0 and (self.scavDepth - prevD) / dt or 0 -- 7026
end -- 6944
function Play.prototype.stepCart(self, dt, input) -- 7033
	local p = self.player -- 7034
	local c = self.room.cart -- 7035
	if self.gripping then -- 7035
		if not input.interact.held then -- 7035
			self.gripping = false -- 7039
			self:flashSet("松开车把", 0.4) -- 7040
			return -- 7041
		end -- 7041
	else -- 7041
		if not input.interact.pressed then -- 7041
			return -- 7045
		end -- 7045
		if not self:cartHandleInReach(p) then -- 7045
			return -- 7048
		end -- 7048
		local track = c.depth or 0 -- 7050
		if self:limitDepth(p, track) ~= track then -- 7050
			return -- 7052
		end -- 7052
		p.depth = track -- 7054
		p.depthSpeed = 0 -- 7055
		self.gripping = true -- 7056
		self:flashSet("握住车把", 0.4) -- 7057
		return -- 7058
	end -- 7058
	if self.cartDocked then -- 7058
		return -- 7062
	end -- 7062
	local dir = input.moveX -- 7064
	if dir == 0 then -- 7064
		return -- 7066
	end -- 7066
	local lo = math.min(c.startX, c.endX) -- 7068
	local hi = math.max(c.startX, c.endX) -- 7069
	local next = self.cartAxle + dir * CART_SPEED * dt -- 7070
	if next < lo then -- 7070
		next = lo -- 7072
	end -- 7072
	if next > hi then -- 7072
		next = hi -- 7075
	end -- 7075
	local delta = next - self.cartAxle -- 7077
	if delta == 0 then -- 7077
		return -- 7079
	end -- 7079
	self.cartAxle = next -- 7081
	p.x = p.x + delta -- 7082
	p.facing = dir > 0 and 1 or -1 -- 7083
	self:slideX(p, 0) -- 7084
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 7084
		self.gripping = false -- 7086
		self:flashSet("跟不上了，脱手", 0.6) -- 7087
		return -- 7088
	end -- 7088
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 7088
		self.cartDocked = true -- 7091
		self.gripping = false -- 7092
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 7093
		self:flashSet("车轮落窝", 1.2) -- 7094
		if self.room.key == "outside" then -- 7094
			self:finishOutsideCart() -- 7096
		end -- 7096
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 7096
		self:flashSet("车轮回到起点", 0.5) -- 7099
	end -- 7099
end -- 7033
function Play.prototype.requestRoom(self, key, reason) -- 7107
	if self.wantRoom ~= "" then -- 7107
		return -- 7111
	end -- 7111
	self.wantRoom = key -- 7113
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 7114
end -- 7107
function Play.prototype.checkCarryGate(self) -- 7121
	if self.room.key == "checkpoint" then -- 7121
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 7121
			self.carryCartAxle = self.cartAxle -- 7124
			self.carryCartDocked = self.cartDocked -- 7125
			self:requestRoom("gate", "检查站出口") -- 7126
			self:flashSet("出检查站 · 城门", 1.2) -- 7127
		end -- 7127
		return -- 7129
	end -- 7129
	if self.room.key == "outside" then -- 7129
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 7129
			self.checkpoint = 380 -- 7134
			self.checkpointCartAxle = self.cartAxle -- 7135
			self:flashSet("检查点 · 车已落窝", 1) -- 7136
		end -- 7136
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 7136
			self.carryCartAxle = self.cartAxle -- 7141
			self.carryCartDocked = self.cartDocked -- 7142
			self:requestRoom("village", "墙根走完") -- 7143
			self:flashSet("墙根走完 · 进村口", 1.2) -- 7144
		end -- 7144
	end -- 7144
end -- 7121
function Play.prototype.aimAt(self, wx, wy) -- 7151
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 7152
	self.aimX = s.x -- 7153
	self.aimY = s.y -- 7154
end -- 7151
function Play.prototype.shoot(self, a) -- 7157
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 7157
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 7159
		return -- 7160
	end -- 7160
	local ox = a.x + a.facing * 8 -- 7162
	local muzzleY = a.y + a.h * 0.72 -- 7163
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 7164
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7166
	local dx = aim.x - ox -- 7169
	local dy = aim.y - oy -- 7170
	local len = math.sqrt(dx * dx + dy * dy) -- 7171
	if len < 0.001 then -- 7171
		dx = a.facing -- 7173
		dy = 0 -- 7174
	else -- 7174
		dx = dx / len -- 7176
		dy = dy / len -- 7177
	end -- 7177
	if dx ~= 0 then -- 7177
		a.facing = dx > 0 and 1 or -1 -- 7180
	end -- 7180
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 7183
	local hitEnemy = self:raycastEnemies(ray) -- 7184
	local tEnemy = hitEnemy.t -- 7185
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 7186
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 7187
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 7188
	local tWall = solid.t -- 7189
	local rawEffect = self:consumeReloadEffect() -- 7191
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 7192
	local reloadEffect = rawEffect -- 7193
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 7195
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 7196
	self.trace = { -- 7198
		x0 = ox, -- 7198
		y0 = oy, -- 7198
		x1 = ox + dx * t, -- 7198
		y1 = oy + dy * t, -- 7198
		hit = hit -- 7198
	} -- 7198
	self.traceT = 0.12 -- 7199
	self:applyFireDanger(ox) -- 7200
	local killed = false -- 7201
	if hit then -- 7201
		local i = hitEnemy.index -- 7203
		local e = self.enemies[i + 1] -- 7204
		local impactY = oy + dy * tEnemy -- 7205
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 7206
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 7207
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 7207
			local pushRank = self:talentRank("push_force") -- 7209
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 7210
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 7211
			e.hitT = 0.3 -- 7212
			if reloadEffect == "push" then -- 7212
				local kb = 46 + 24 * pushRank -- 7214
				self:applyEnemyKnockback(e, a.facing * kb, false) -- 7215
				if pushRank > 0 then -- 7215
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7217
				end -- 7217
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7219
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 7220
			else -- 7220
				self:flashSet( -- 7222
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 7222
					0.8 -- 7222
				) -- 7222
			end -- 7222
			self:emit("shotResolved", { -- 7224
				hit = true, -- 7225
				enemyIndex = i, -- 7225
				enemyX = e.x, -- 7225
				aimX = aim.x, -- 7225
				aimY = aim.y, -- 7225
				impactX = ox + dx * t, -- 7226
				impactY = oy + dy * t, -- 7226
				shield = true -- 7226
			}) -- 7226
			self:beginReload() -- 7228
			return -- 7229
		end -- 7229
		e.alive = false -- 7231
		e.hitT = 0.4 -- 7232
		killed = true -- 7233
		self:flashSet("命中", 0.6) -- 7234
		self:dropFor(e) -- 7235
		local lpRank = self:talentRank("lantern_pierce") -- 7236
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 7236
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 7238
			self:blindNearby(e, blindRadius, i) -- 7239
		end -- 7239
		if reloadEffect == "push" then -- 7239
			local pushRank = self:talentRank("push_force") -- 7242
			self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 7243
			if pushRank > 0 then -- 7243
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 7245
			end -- 7245
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 7247
		elseif reloadEffect == "echo" then -- 7247
			local echoRank = self:talentRank("echo_wide") -- 7249
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 7250
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 7251
		elseif reloadEffect == "light" then -- 7251
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 7253
		end -- 7253
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 7253
		self:damageProp(solid.box, 1) -- 7256
	else -- 7256
		self:flashSet("打空", 0.35) -- 7258
	end -- 7258
	if self.isCampaign or self:isCityExplore() then -- 7258
		self:beginReload() -- 7261
	end -- 7261
	self:emit("shotResolved", { -- 7263
		hit = hit, -- 7264
		enemyIndex = hit and hitEnemy.index or -1, -- 7265
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 7266
		aimX = aim.x, -- 7267
		aimY = aim.y, -- 7268
		impactX = ox + dx * t, -- 7269
		impactY = oy + dy * t -- 7270
	}) -- 7270
end -- 7157
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 7275
	local i = 0 -- 7276
	do -- 7276
		i = 0 -- 7277
		while i < #self.enemies do -- 7277
			do -- 7277
				if i == skipIndex then -- 7277
					goto __continue1221 -- 7279
				end -- 7279
				local e = self.enemies[i + 1] -- 7281
				if not e.alive or math.abs(e.x - center.x) > radius then -- 7281
					goto __continue1221 -- 7283
				end -- 7283
				e.warnT = 0 -- 7285
				e.attackPhase = "none" -- 7286
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 7287
				local pushDir = e.x >= center.x and 1 or -1 -- 7288
				self:applyEnemyKnockback(e, pushDir * 22, false) -- 7289
			end -- 7289
			::__continue1221:: -- 7289
			i = i + 1 -- 7277
		end -- 7277
	end -- 7277
end -- 7275
function Play.prototype.applyFireDanger(self, shotX) -- 7294
	local ____temp_193 = self.isCampaign and self.run.joined -- 7295
	if ____temp_193 then -- 7295
		local ____opt_188 = self.room.campaign -- 7295
		local ____temp_192 = (____opt_188 and ____opt_188.chapter) == "S" -- 7296
		if not ____temp_192 then -- 7296
			local ____opt_190 = self.room.campaign -- 7296
			____temp_192 = (____opt_190 and ____opt_190.chapter) == "C" -- 7296
		end -- 7296
		____temp_193 = ____temp_192 -- 7295
	end -- 7295
	local isStorySc = ____temp_193 or self:isCityExplore() and self.run.joined -- 7295
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 7295
		return -- 7299
	end -- 7299
	local dangerX = shotX -- 7301
	local best = -1 -- 7302
	local bestD = 1000000000 -- 7303
	local i = 0 -- 7304
	do -- 7304
		i = 0 -- 7305
		while i < #self.enemies do -- 7305
			do -- 7305
				local e = self.enemies[i + 1] -- 7306
				if not e.alive then -- 7306
					goto __continue1227 -- 7308
				end -- 7308
				local d = math.abs(e.x - self.partner.x) -- 7310
				if d < bestD then -- 7310
					bestD = d -- 7312
					best = i -- 7313
				end -- 7313
			end -- 7313
			::__continue1227:: -- 7313
			i = i + 1 -- 7305
		end -- 7305
	end -- 7305
	if best >= 0 then -- 7305
		dangerX = self.enemies[best + 1].x -- 7317
	end -- 7317
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 7317
		return -- 7321
	end -- 7321
	local exposed = self:childExposed(dangerX) -- 7323
	local before = self.escort.fear -- 7324
	local dangerId = self.nextDangerId -- 7325
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 7326
	self.nextDangerId = self.nextDangerId + 1 -- 7327
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 7328
	if after > before then -- 7328
		self:flashSet( -- 7330
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 7330
			1 -- 7330
		) -- 7330
	elseif not exposed then -- 7330
		self:flashSet("枪声没够到她", 0.5) -- 7332
	end -- 7332
end -- 7294
function Play.prototype.childExposed(self, dangerX) -- 7337
	local c = self.partner -- 7338
	if not c.alive then -- 7338
		return false -- 7340
	end -- 7340
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 7340
		self.boxes, -- 7343
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 7343
	) then -- 7343
		return false -- 7344
	end -- 7344
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 7344
		return false -- 7347
	end -- 7347
	local toDanger = dangerX - c.x -- 7349
	local toPlayer = self.player.x - c.x -- 7350
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 7350
		return false -- 7353
	end -- 7353
	return true -- 7355
end -- 7337
function Play.prototype.raycastEnemies(self, ray) -- 7359
	local best = -1 -- 7360
	local bestI = -1 -- 7361
	do -- 7361
		local i = 0 -- 7362
		while i < #self.enemies do -- 7362
			do -- 7362
				local e = self.enemies[i + 1] -- 7363
				if not e.alive then -- 7363
					goto __continue1242 -- 7365
				end -- 7365
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 7367
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 7368
				if t >= 0 and (best < 0 or t < best) then -- 7368
					best = t -- 7370
					bestI = i -- 7371
				end -- 7371
			end -- 7371
			::__continue1242:: -- 7371
			i = i + 1 -- 7362
		end -- 7362
	end -- 7362
	return {t = best, index = bestI} -- 7374
end -- 7359
function Play.prototype.raycastWorld(self, ray) -- 7377
	return self:raycastSolid(ray).t -- 7378
end -- 7377
function Play.prototype.raycastSolid(self, ray) -- 7382
	local best = -1 -- 7383
	local bestBox = nil -- 7384
	for ____, box in ipairs(self.boxes) do -- 7385
		do -- 7385
			if box.broken == true or box.hidden == true then -- 7385
				goto __continue1247 -- 7387
			end -- 7387
			local t = hitBox(ray, box) -- 7392
			if t > 2 and (best < 0 or t < best) then -- 7392
				best = t -- 7395
				bestBox = box -- 7396
			end -- 7396
		end -- 7396
		::__continue1247:: -- 7396
	end -- 7396
	if ray.dy < 0 then -- 7396
		local t = -ray.y / ray.dy -- 7400
		if t >= 0 and (best < 0 or t < best) then -- 7400
			best = t -- 7402
			bestBox = nil -- 7403
		end -- 7403
	end -- 7403
	return {t = best, box = bestBox} -- 7406
end -- 7382
function Play.prototype.dropFor(self, e) -- 7410
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 7410
		return -- 7412
	end -- 7412
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 7412
		return -- 7415
	end -- 7415
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 7417
	local ____self_pickups_194 = self.pickups -- 7417
	____self_pickups_194[#____self_pickups_194 + 1] = { -- 7418
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 7419
		kind = e.drop, -- 7419
		x = e.x, -- 7419
		y = e.y, -- 7419
		depth = e.depth, -- 7420
		label = label .. " ×1" -- 7420
	} -- 7420
	self:log("掉落 " .. label) -- 7422
end -- 7410
function Play.prototype.damageProp(self, b, amount) -- 7426
	if b.breakable == nil or b.broken == true then -- 7426
		return -- 7428
	end -- 7428
	local ____b_breakable_195, ____hp_196 = b.breakable, "hp" -- 7428
	____b_breakable_195[____hp_196] = ____b_breakable_195[____hp_196] - amount -- 7430
	if b.breakable.hp > 0 then -- 7430
		if b.id ~= nil then -- 7430
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 7433
			state.hp = b.breakable.hp -- 7434
			self.run.props[b.id] = state -- 7435
		end -- 7435
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 7437
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 7438
		return -- 7439
	end -- 7439
	b.broken = true -- 7441
	for ____, other in ipairs(self.boxes) do -- 7442
		if other.id ~= nil and other.id == b.id then -- 7442
			other.broken = true -- 7444
		end -- 7444
	end -- 7444
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 7447
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 7448
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 7449
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 7450
end -- 7426
function Play.prototype.slideDepth(self, a, distance) -- 7454
	a.depth = self:limitDepth(a, a.depth + distance) -- 7455
end -- 7454
function Play.prototype.limitDepth(self, a, target) -- 7458
	local road = self.room.depth -- 7459
	if road == nil or target == a.depth then -- 7459
		return a.depth -- 7461
	end -- 7461
	local next = math.max( -- 7463
		road.min, -- 7463
		math.min(road.max, target) -- 7463
	) -- 7463
	local half = a.w / 2 -- 7464
	for ____, b in ipairs(self.boxes) do -- 7465
		do -- 7465
			local footprint = b.depth -- 7466
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7466
				goto __continue1266 -- 7471
			end -- 7471
			local front = footprint.min - ACTOR_DEPTH_HALF -- 7473
			local back = footprint.max + ACTOR_DEPTH_HALF -- 7474
			if a.depth <= front and next > front then -- 7474
				next = front -- 7476
			elseif a.depth >= back and next < back then -- 7476
				next = back -- 7478
			end -- 7478
		end -- 7478
		::__continue1266:: -- 7478
	end -- 7478
	return next -- 7481
end -- 7458
function Play.prototype.cartLatchBounds(self) -- 7485
	if self.room.key ~= "outside" or self.cartDocked then -- 7485
		return nil -- 7486
	end -- 7486
	local arch = self.room.arch -- 7487
	local halfWidth = self.room.cart.bodyW / 2 -- 7488
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 7489
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 7490
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 7491
end -- 7485
function Play.prototype.slideX(self, a, dx) -- 7495
	local nx = a.x + dx -- 7496
	local half = a.w / 2 -- 7497
	local room = self.room -- 7498
	nx = math.max( -- 7499
		room.minX + half, -- 7499
		math.min(room.maxX - half, nx) -- 7499
	) -- 7499
	local i = 0 -- 7500
	do -- 7500
		i = 0 -- 7501
		while i < #self.boxes do -- 7501
			do -- 7501
				local b = self.boxes[i + 1] -- 7502
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7502
					goto __continue1275 -- 7504
				end -- 7504
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7504
					goto __continue1275 -- 7507
				end -- 7507
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7507
					goto __continue1275 -- 7510
				end -- 7510
				if nx + half > b.x0 and nx - half < b.x1 then -- 7510
					if a.x <= b.x0 then -- 7510
						nx = b.x0 - half -- 7514
					elseif a.x >= b.x1 then -- 7514
						nx = b.x1 + half -- 7516
					else -- 7516
						local canEscapeLeft = b.x0 - half >= room.minX -- 7518
						local canEscapeRight = b.x1 + half <= room.maxX -- 7519
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 7520
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7521
						if not movingOut then -- 7521
							nx = a.x -- 7523
						end -- 7523
					end -- 7523
				end -- 7523
			end -- 7523
			::__continue1275:: -- 7523
			i = i + 1 -- 7501
		end -- 7501
	end -- 7501
	local latch = self:cartLatchBounds() -- 7528
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 7528
		if a.x <= latch.x then -- 7528
			nx = latch.x - half -- 7533
		elseif a.x >= latch.x + latch.width then -- 7533
			nx = latch.x + latch.width + half -- 7535
		else -- 7535
			local canEscapeLeft = latch.x - half >= room.minX -- 7537
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 7538
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 7539
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7540
			if not movingOut then -- 7540
				nx = a.x -- 7542
			end -- 7542
		end -- 7542
	end -- 7542
	a.x = nx -- 7546
end -- 7495
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7550
	local gMul = 1 -- 7551
	if usePlayerFeel == true then -- 7551
		if self.jumpCutActive and a.vy > 80 then -- 7551
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7555
		end -- 7555
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7555
			gMul = 0.8 -- 7558
		elseif not a.onGround and a.vy < -55 then -- 7558
			gMul = 1.24 -- 7560
		end -- 7560
	end -- 7560
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7563
	if a.vy < -900 then -- 7563
		a.vy = -900 -- 7565
	end -- 7565
	local ny = a.y + a.vy * dt -- 7567
	local half = a.w / 2 -- 7568
	if a.vy <= 0 then -- 7568
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7571
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7572
		local ground = self:groundAt( -- 7573
			a.x, -- 7573
			a.y + 0.5 + reach, -- 7573
			half, -- 7573
			a.depth, -- 7573
			crouchRise -- 7573
		) -- 7573
		if ny <= ground then -- 7573
			ny = ground -- 7575
			a.vy = 0 -- 7576
			a.onGround = true -- 7577
		else -- 7577
			a.onGround = false -- 7579
		end -- 7579
	else -- 7579
		a.onGround = false -- 7582
		local i = 0 -- 7583
		do -- 7583
			i = 0 -- 7584
			while i < #self.boxes do -- 7584
				do -- 7584
					local b = self.boxes[i + 1] -- 7585
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7585
						goto __continue1300 -- 7587
					end -- 7587
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7587
						goto __continue1300 -- 7590
					end -- 7590
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 7590
						goto __continue1300 -- 7593
					end -- 7593
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 7593
						ny = b.y0 - a.h -- 7596
						a.vy = 0 -- 7597
					end -- 7597
				end -- 7597
				::__continue1300:: -- 7597
				i = i + 1 -- 7584
			end -- 7584
		end -- 7584
	end -- 7584
	a.y = ny -- 7601
end -- 7550
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 7605
	if depth == nil then -- 7605
		depth = 0 -- 7605
	end -- 7605
	if crouchRise == nil then -- 7605
		crouchRise = 0 -- 7605
	end -- 7605
	local g = -9999 -- 7606
	local i = 0 -- 7607
	do -- 7607
		i = 0 -- 7608
		while i < #self.floors do -- 7608
			local f = self.floors[i + 1] -- 7609
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 7609
				g = f.y1 -- 7612
			end -- 7612
			i = i + 1 -- 7608
		end -- 7608
	end -- 7608
	do -- 7608
		i = 0 -- 7615
		while i < #self.boxes do -- 7615
			do -- 7615
				local b = self.boxes[i + 1] -- 7616
				if b.broken == true or b.hidden == true or b.soft == true then -- 7616
					goto __continue1310 -- 7618
				end -- 7618
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 7620
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 7620
					g = b.y1 -- 7623
				end -- 7623
			end -- 7623
			::__continue1310:: -- 7623
			i = i + 1 -- 7615
		end -- 7615
	end -- 7615
	return g -- 7626
end -- 7605
function Play.prototype.updateCamera(self, dt) -- 7629
	local p = self.player -- 7630
	local tx = p.x + p.facing * 30 -- 7631
	local ty = p.y + CAM_LOOK_UP -- 7632
	local k = math.min(1, CAM_FOLLOW * dt) -- 7633
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 7634
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 7635
end -- 7629
function Play.prototype.clampCamera(self, w, h) -- 7639
	local room = self.room -- 7640
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 7641
	local spanX = room.maxX - room.minX -- 7642
	if spanX <= halfW * 2 then -- 7642
		self.cam.x = (room.minX + room.maxX) / 2 -- 7644
	else -- 7644
		self.cam.x = math.max( -- 7646
			room.minX + halfW, -- 7646
			math.min(room.maxX - halfW, self.cam.x) -- 7646
		) -- 7646
	end -- 7646
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 7649
	local spanY = room.height -- 7650
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 7651
	if spanY <= halfH * 2 then -- 7651
		self.cam.y = camY -- 7653
	else -- 7653
		self.cam.y = math.max( -- 7655
			camY, -- 7655
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 7655
		) -- 7655
	end -- 7655
end -- 7639
function Play.prototype.flashSet(self, text, t) -- 7659
	self.flash = text -- 7660
	self.flashT = t -- 7661
end -- 7659
function Play.prototype.statusText(self) -- 7665
	local p = self.player -- 7666
	local parts = {} -- 7667
	local who = self.childMode and "小满" or "周戍" -- 7668
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 7669
	if self.room.key == "prologue" then -- 7669
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7672
		if self.phase == "prologue-wake" then -- 7672
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 7674
		elseif self.phase == "prologue-shadow" then -- 7674
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 7676
		elseif self.phase == "prologue-escape" then -- 7676
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 7678
		elseif self.phase == "prologue-hide" then -- 7678
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 7680
		elseif self.phase == "prologue-wait" then -- 7680
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 7682
		elseif self.phase == "prologue-give" then -- 7682
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 7684
		else -- 7684
			parts[#parts + 1] = "跟随" -- 7686
		end -- 7686
		if self.paused then -- 7686
			parts[#parts + 1] = "已暂停" -- 7689
		end -- 7689
		return table.concat(parts, " · ") -- 7691
	end -- 7691
	if self.room.key == "street" then -- 7691
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7694
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7695
		if self.paused then -- 7695
			parts[#parts + 1] = "已暂停" -- 7697
		end -- 7697
		return table.concat(parts, " · ") -- 7699
	end -- 7699
	if self.room.key == "gate" then -- 7699
		local ____temp_197 -- 7702
		if self.room.story == nil then -- 7702
			____temp_197 = nil -- 7702
		else -- 7702
			____temp_197 = self.room.story.gate -- 7702
		end -- 7702
		local g = ____temp_197 -- 7702
		if g ~= nil then -- 7702
			parts[#parts + 1] = self:gateLabel() -- 7704
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 7705
				0, -- 7706
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 7706
			))) .. " 秒" -- 7706
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7707
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7708
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 7709
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 7710
			if self.gateFailCount > 0 then -- 7710
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 7712
			end -- 7712
			if self.flash ~= "" then -- 7712
				parts[#parts + 1] = self.flash -- 7715
			end -- 7715
		end -- 7715
		if self.paused then -- 7715
			parts[#parts + 1] = "已暂停" -- 7719
		end -- 7719
		return table.concat(parts, " · ") -- 7721
	end -- 7721
	if self.room.key == "forest" then -- 7721
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7724
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 7725
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 7726
		if self.caughtT > 0 then -- 7726
			parts[#parts + 1] = "复位中" -- 7728
		end -- 7728
		if self.paused then -- 7728
			parts[#parts + 1] = "已暂停" -- 7731
		end -- 7731
		return table.concat(parts, " · ") -- 7733
	end -- 7733
	if self.room.key == "tower" then -- 7733
		if self.phase == "tower-wait" then -- 7733
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 7737
		elseif self.phase == "tower-knock" then -- 7737
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 7739
		elseif self.phase == "tower-enter" then -- 7739
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 7741
		elseif self.phase == "tower-desk" then -- 7741
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 7743
		elseif self.phase == "tower-given" then -- 7743
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 7745
		else -- 7745
			parts[#parts + 1] = "片尾" -- 7747
		end -- 7747
		if self.paused then -- 7747
			parts[#parts + 1] = "已暂停" -- 7750
		end -- 7750
		return table.concat(parts, " · ") -- 7752
	end -- 7752
	if self.room.key == "village" then -- 7752
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7755
		if self.hasBottle then -- 7755
			parts[#parts + 1] = "有瓶" -- 7757
		elseif self.bottleFly ~= nil then -- 7757
			parts[#parts + 1] = "瓶在飞" -- 7759
		else -- 7759
			parts[#parts + 1] = "空手" -- 7761
		end -- 7761
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 7763
		if self.scavChase then -- 7763
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 7765
		end -- 7765
		if self.passed then -- 7765
			parts[#parts + 1] = "已过通行线" -- 7768
		end -- 7768
		if self.paused then -- 7768
			parts[#parts + 1] = "已暂停" -- 7771
		end -- 7771
		return table.concat(parts, " · ") -- 7773
	end -- 7773
	local isChild = self.childMode -- 7776
	if isChild then -- 7776
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7778
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 7779
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7780
	else -- 7780
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 7782
		if p.rollT > 0 then -- 7782
			parts[#parts + 1] = "翻滚中" -- 7784
		end -- 7784
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7786
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7787
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 7788
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 7789
	end -- 7789
	if self.checkpoint >= 0 then -- 7789
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 7792
	end -- 7792
	if self.paused then -- 7792
		parts[#parts + 1] = "已暂停" -- 7795
	end -- 7795
	return table.concat(parts, " · ") -- 7797
end -- 7665
function Play.prototype.aliveEnemies(self) -- 7801
	local n = 0 -- 7802
	local i = 0 -- 7803
	do -- 7803
		i = 0 -- 7804
		while i < #self.enemies do -- 7804
			if self.enemies[i + 1].alive then -- 7804
				n = n + 1 -- 7806
			end -- 7806
			i = i + 1 -- 7804
		end -- 7804
	end -- 7804
	return n -- 7809
end -- 7801
function Play.prototype.threatened(self) -- 7814
	do -- 7814
		local i = 0 -- 7815
		while i < #self.enemies do -- 7815
			local e = self.enemies[i + 1] -- 7816
			if e.alive and e.warnT > 0 then -- 7816
				return true -- 7818
			end -- 7818
			i = i + 1 -- 7815
		end -- 7815
	end -- 7815
	return false -- 7821
end -- 7814
function Play.prototype.gateSecondsLeft(self) -- 7824
	local ____temp_198 -- 7825
	if self.room.story == nil then -- 7825
		____temp_198 = nil -- 7825
	else -- 7825
		____temp_198 = self.room.story.gate -- 7825
	end -- 7825
	local g = ____temp_198 -- 7825
	if g == nil then -- 7825
		return 0 -- 7827
	end -- 7827
	return math.max( -- 7829
		0, -- 7829
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 7829
	) -- 7829
end -- 7824
function Play.prototype.gateLabel(self) -- 7832
	if self.phase == "gate-idle" then -- 7832
		return "待就位" -- 7834
	end -- 7834
	if self.phase == "gate-hold" then -- 7834
		return "守点中" -- 7837
	end -- 7837
	if self.phase == "gate-send" then -- 7837
		return "送别" -- 7840
	end -- 7840
	if self.phase == "gate-farewell" then -- 7840
		return "嘱咐 " .. tostring(self.phaseTick) -- 7843
	end -- 7843
	if self.phase == "gate-count" then -- 7843
		return "数数 " .. tostring(self.countTick) -- 7846
	end -- 7846
	return "她走" -- 7848
end -- 7832
function Play.prototype.dogLabel(self) -- 7852
	if self.dogState == "ear" then -- 7852
		return "转耳" -- 7854
	end -- 7854
	if self.dogState == "chase" then -- 7854
		return "追" -- 7857
	end -- 7857
	if self.dogState == "sniff" then -- 7857
		return "停" -- 7860
	end -- 7860
	if self.dogState == "back" then -- 7860
		return "回线" -- 7863
	end -- 7863
	return "巡逻" -- 7865
end -- 7852
function Play.prototype.doorXOf(self) -- 7868
	local ____temp_199 -- 7869
	if self.room.story == nil then -- 7869
		____temp_199 = nil -- 7869
	else -- 7869
		____temp_199 = self.room.story.tower -- 7869
	end -- 7869
	local t = ____temp_199 -- 7869
	return t == nil and 0 or t.doorX -- 7870
end -- 7868
function Play.prototype.scavLabel(self) -- 7874
	if self.scavState == "chase" then -- 7874
		return "追" -- 7876
	end -- 7876
	if self.scavState == "turn" then -- 7876
		return "转头" -- 7879
	end -- 7879
	if self.scavState == "walk" then -- 7879
		return "赶来" -- 7882
	end -- 7882
	if self.scavState == "stall" then -- 7882
		return "停住" -- 7885
	end -- 7885
	if self.scavState == "back" then -- 7885
		return "回位" -- 7888
	end -- 7888
	return "巡逻" -- 7890
end -- 7874
function Play.prototype.hintText(self) -- 7894
	if self.paused then -- 7894
		return "Esc 继续 · R 重置" -- 7896
	end -- 7896
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 7896
		if self:threatened() then -- 7896
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 7902
		end -- 7902
		if self.coverHug then -- 7902
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 7905
		end -- 7905
		if self.coverNear then -- 7905
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 7908
		end -- 7908
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 7910
	end -- 7910
	if self.flash ~= "" then -- 7910
		return self.flash -- 7913
	end -- 7913
	if self.room.key == "prologue" then -- 7913
		if self.phase == "prologue-wake" then -- 7913
			return "父亲在门外唤 · 小满睁眼" -- 7917
		end -- 7917
		if self.phase == "prologue-shadow" then -- 7917
			return "墙上两道人影 · 碗滚到脚边" -- 7920
		end -- 7920
		if self.phase == "prologue-escape" then -- 7920
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 7923
		end -- 7923
		if self.phase == "prologue-hide" then -- 7923
			return "柜门合上 · 屏住呼吸" -- 7926
		end -- 7926
		if self.phase == "prologue-wait" then -- 7926
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 7929
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 7930
		end -- 7930
		if self.phase == "prologue-give" then -- 7930
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 7933
		end -- 7933
		return "她跟着你了 · 两人一起走到门口 680" -- 7935
	end -- 7935
	if self.room.key == "street" then -- 7935
		if self:aliveEnemies() > 0 then -- 7935
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 7939
		end -- 7939
		return "清完了 · 两人一起走到右边检查站入口 900" -- 7941
	end -- 7941
	if self.room.key == "gate" then -- 7941
		local ____temp_200 -- 7944
		if self.room.story == nil then -- 7944
			____temp_200 = nil -- 7944
		else -- 7944
			____temp_200 = self.room.story.gate -- 7944
		end -- 7944
		local g = ____temp_200 -- 7944
		if g ~= nil then -- 7944
			if self.phase == "gate-idle" then -- 7944
				if self.gateNeedConfirm then -- 7944
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 7948
				end -- 7948
				if self:isGatePartnerReady() then -- 7948
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 7953
				end -- 7953
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 7957
			end -- 7957
			if self.phase == "gate-hold" then -- 7957
				if self.coveredFlash > 0 then -- 7957
					return "掩体挡下了这一枪 · 别露头" -- 7961
				end -- 7961
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 7963
			end -- 7963
			if self.phase == "gate-send" then -- 7963
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 7966
			end -- 7966
			if self.phase == "gate-farewell" then -- 7966
				return "城门送别 · 嘱咐她慢慢数到二十" -- 7969
			end -- 7969
			if self.phase == "gate-count" then -- 7969
				if self.countTick >= ____exports.GATE_COUNT_END then -- 7969
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 7973
				end -- 7973
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 7975
			end -- 7975
			return "她自己走 · 向右走出城门" -- 7977
		end -- 7977
	end -- 7977
	if self.room.key == "forest" then -- 7977
		if self.dogState == "chase" then -- 7977
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 7982
		end -- 7982
		if self.dogState == "ear" then -- 7982
			return "狗转耳朵了 · 停下或蹲下别出声" -- 7985
		end -- 7985
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 7987
	end -- 7987
	if self.room.key == "tower" then -- 7987
		if self.phase == "tower-wait" then -- 7987
			return "走到门前 445 点一次 E 敲两下" -- 7991
		end -- 7991
		if self.phase == "tower-knock" then -- 7991
			return "敲两下 · 等门开" -- 7994
		end -- 7994
		if self.phase == "tower-given" then -- 7994
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 7997
		end -- 7997
		return "片尾 · 点 E 再玩一次，回到序章" -- 7999
	end -- 7999
	if self.room.key == "village" then -- 7999
		if self.bottleFly ~= nil then -- 7999
			return "等瓶子落地 · 触地才发声" -- 8003
		end -- 8003
		if self.hasBottle then -- 8003
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 8006
		end -- 8006
		if self.passed then -- 8006
			return "右侧暗渠口 · 蹲下向后墙走" -- 8009
		end -- 8009
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 8011
	end -- 8011
	if self.room.key == "outside" then -- 8011
		if self.focusCart then -- 8011
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 8015
		end -- 8015
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 8017
	end -- 8017
	if self.escort.state == "frozen" then -- 8017
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 8017
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 8021
		end -- 8021
		return "小满吓住了 · 走过去，靠近再点 E" -- 8023
	end -- 8023
	if self.escort.state == "calming" then -- 8023
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 8026
	end -- 8026
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 8028
end -- 7894
__TS__SetDescriptor( -- 7894
	Play.prototype, -- 7894
	"paused", -- 7894
	{ -- 7894
		get = function(self) -- 7894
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