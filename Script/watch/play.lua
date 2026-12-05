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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 7528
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
function makeActor(room, index) -- 7528
	local sp = room.spawns -- 7529
	if index < 0 or index >= #sp then -- 7530
		return { -- 7531
			x = 0, -- 7531
			y = 0, -- 7531
			depth = 0, -- 7531
			depthSpeed = 0, -- 7531
			vx = 0, -- 7531
			vy = 0, -- 7531
			w = CHILD_W, -- 7531
			h = CHILD_H, -- 7531
			onGround = true, -- 7531
			facing = 1, -- 7531
			crouch = false, -- 7531
			rollT = 0, -- 7531
			covered = false, -- 7531
			alive = false -- 7531
		} -- 7531
	end -- 7531
	local s = sp[index + 1] -- 7533
	local child = s.h < SOLDIER_H -- 7534
	local ground = room.depth -- 7535
	local depth = ground == nil and 0 or math.max( -- 7536
		ground.min, -- 7536
		math.min(ground.max, s.depth or 0) -- 7536
	) -- 7536
	return { -- 7537
		x = s.x, -- 7538
		y = s.y, -- 7538
		depth = depth, -- 7538
		depthSpeed = 0, -- 7538
		vx = 0, -- 7538
		vy = 0, -- 7538
		w = child and CHILD_W or SOLDIER_W, -- 7539
		h = child and CHILD_H or SOLDIER_H, -- 7540
		onGround = true, -- 7541
		facing = 1, -- 7541
		crouch = false, -- 7541
		rollT = 0, -- 7541
		covered = false, -- 7541
		alive = true -- 7541
	} -- 7541
end -- 7541
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 7546
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 7547
end -- 7546
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 7554
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 7555
end -- 7554
function rayInterval(origin, direction, min, max) -- 7562
	if direction == 0 then -- 7563
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 7564
	end -- 7564
	local a = (min - origin) / direction -- 7566
	local b = (max - origin) / direction -- 7567
	return { -- 7568
		min = math.min(a, b), -- 7568
		max = math.max(a, b) -- 7568
	} -- 7568
end -- 7568
function hitBox(ray, box) -- 7572
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 7573
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 7574
	local enter = math.max(0, x.min, y.min) -- 7575
	local leave = math.min(99999, x.max, y.max) -- 7576
	if box.depth ~= nil then -- 7577
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 7578
		enter = math.max(enter, depth.min) -- 7579
		leave = math.min(leave, depth.max) -- 7580
	end -- 7580
	return leave >= enter and enter or -1 -- 7582
end -- 7582
____exports.STEP = STEP -- 39
____exports.GRAVITY = 1000 -- 40
____exports.GATE_COUNT_END = 1440 -- 41
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 43
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 45
____exports.TOWER_CONFIRM_TICKS = 480 -- 46
local TOWER_REPLY_TICK = 12 -- 47
local TOWER_NAME_TICK = 60 -- 48
local TOWER_REGISTER_TICKS = 180 -- 49
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 51
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 53
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 57
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 59
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 61
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 63
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 65
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 67
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 69
function ____exports.gateCountAtTick(tick) -- 71
	if tick >= ____exports.GATE_COUNT_END then -- 72
		return 20 -- 72
	end -- 72
	if tick >= 1260 then -- 73
		return 19 -- 73
	end -- 73
	if tick >= 1080 then -- 74
		return 18 -- 74
	end -- 74
	if tick >= 480 then -- 75
		return 11 + math.floor((tick - 480) * 7 / 600) -- 75
	end -- 75
	return 1 + math.floor(math.max(0, tick) / 48) -- 76
end -- 71
____exports.BOTTLE_FLY_TIME = 0.62 -- 86
CHILD_W = 28 -- 161
CHILD_H = 56 -- 162
local CHILD_CROUCH_H = 34 -- 163
local CHILD_SPEED = 160 -- 164
local CHILD_SLOW = 80 -- 165
local CHILD_JUMP = 320 -- 166
SOLDIER_W = 30 -- 169
SOLDIER_H = 88 -- 170
local SOLDIER_SPEED = 264 -- 171
local ROLL_TIME = 0.35 -- 172
local ROLL_SPEED = 280 -- 173
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 175
local LEDGE_RISE = 60 -- 176
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 179
____exports.LOGIC_H = 180 -- 180
____exports.UNITS_PER_PX = 2 -- 181
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 183
local CAM_FOLLOW = 9 -- 184
local CAM_LOOK_UP = 46 -- 185
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 188
--- 握把触发半径。
____exports.CART_REACH = 70 -- 190
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 193
local WARN_TICKS = 36 -- 194
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 196
local CONSUMABLE_CAP = 1 -- 197
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 199
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 201
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 203
local FIRE_COOLDOWN = 150 -- 204
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 206
local ENEMY_RANGE = 760 -- 207
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 209
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 211
local DEPTH_SPEED_RATIO = 0.55 -- 212
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 214
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 215
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 303
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 304
	if zoom < 1 then -- 305
		zoom = 1 -- 306
	end -- 306
	return { -- 308
		zoom = zoom, -- 309
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 310
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 311
	} -- 311
end -- 303
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 334
	if key == "prologue" or key == "city_night" then -- 335
		return "prologue-wait" -- 338
	end -- 338
	if key == "street" then -- 340
		return "street-run" -- 341
	end -- 341
	if key == "gate" then -- 343
		return "gate-idle" -- 344
	end -- 344
	if key == "gatepath" then -- 346
		return "gatepath-start" -- 347
	end -- 347
	if key == "forest" then -- 349
		return "forest-run" -- 350
	end -- 350
	if key == "tower" then -- 352
		return "tower-wait" -- 353
	end -- 353
	if key == "museum" then -- 355
		return "museum-cabinet" -- 356
	end -- 356
	return "run" -- 358
end -- 334
____exports.Play = __TS__Class() -- 361
local Play = ____exports.Play -- 361
Play.name = "Play" -- 361
function Play.prototype.____constructor(self, room, resume, run) -- 800
	self.enemies = {} -- 366
	self.boxes = {} -- 367
	self.floors = {} -- 368
	self.checkpoint = -1 -- 370
	self.flash = "" -- 372
	self.flashT = 0 -- 373
	self.traceT = 0 -- 376
	self.focusCart = false -- 378
	self.knocks = 0 -- 380
	self.knockT = 0 -- 381
	self.cartAxle = 0 -- 385
	self.cartDocked = false -- 387
	self.gripping = false -- 389
	self.gateOpen = false -- 391
	self.calmConsumed = false -- 393
	self.craftT = 0 -- 395
	self.nextDangerId = 1 -- 397
	self.wantRoom = "" -- 399
	self.carryCartAxle = -1 -- 401
	self.carryCartDocked = false -- 402
	self.checkpointCartAxle = -1 -- 404
	self.hasBottle = false -- 408
	self.bottleLandX = -1 -- 412
	self.bottleLandDepth = 0 -- 413
	self.bottleLandSurface = "brick" -- 414
	self.bottleTargetX = -1 -- 415
	self.bottleTargetY = 0 -- 416
	self.bottleLandT = 0 -- 417
	self.aimHold = 0 -- 419
	self.bottleAimCancelLatch = false -- 421
	self.redCartMemoryT = 0 -- 423
	self.footHintT = 0 -- 425
	self.ditchHinted = false -- 427
	self.forestPath = "" -- 429
	self.waterSeen = false -- 431
	self.scavStallBonus = 0 -- 433
	self.intentGateReunionHold = false -- 435
	self.pendingMuseumIntentTarget = "" -- 437
	self.scavX = 0 -- 439
	self.scavDepth = SCAVENGER_DEPTH -- 440
	self.scavDir = 1 -- 441
	self.scavState = "patrol" -- 442
	self.scavT = 0 -- 443
	self.scavTargetX = 0 -- 444
	self.scavTargetDepth = SCAVENGER_DEPTH -- 445
	self.passed = false -- 447
	self.childMode = false -- 451
	self.phase = "" -- 453
	self.phaseTick = 0 -- 455
	self.gateTick = 0 -- 457
	self.countTick = 0 -- 459
	self.countArmed = false -- 461
	self.countPrevMove = 0 -- 463
	self.caughtT = 0 -- 465
	self.hp = 3 -- 467
	self.maxHp = 3 -- 468
	self.invulnT = 0 -- 474
	self.partnerStuck = 0 -- 476
	self.partnerLaneIdx = 0 -- 478
	self.partnerLaneHold = 0 -- 479
	self.coveredFlash = 0 -- 481
	self.coverHug = false -- 483
	self.coverNear = false -- 485
	self.coverEntity = "" -- 487
	self.coverBlocking = false -- 489
	self.gateNeedConfirm = false -- 491
	self.gateRestartArmed = true -- 493
	self.bottleAimX = -1 -- 495
	self.bottleAimY = 0 -- 496
	self.bottleAimDepth = 0 -- 497
	self.bottleSurfaceY = -1 -- 501
	self.bottleLandY = 0 -- 503
	self.events = {} -- 505
	self.eventSeq = 0 -- 507
	self.dogX = 0 -- 509
	self.dogDepth = DOG_DEPTH -- 510
	self.dogDir = 1 -- 511
	self.dogState = "patrol" -- 512
	self.dogT = 0 -- 513
	self.dogTargetX = 0 -- 514
	self.dogTargetDepth = DOG_DEPTH -- 515
	self.inBrushCover = false -- 517
	self.scavSee = 0 -- 519
	self.scavChase = false -- 520
	self.gateSpawned = 0 -- 522
	self.gateFailCount = 0 -- 524
	self.isCampaign = false -- 528
	self.archiveDirty = false -- 536
	self.sessionDirty = false -- 538
	self.restartStory = false -- 540
	self.wellOpen = false -- 542
	self.wellX = 430 -- 544
	self.wellTaken = false -- 546
	self.museumReturn = false -- 548
	self.endingLines = {"", ""} -- 550
	self.towerDoorOpen = false -- 552
	self.towerHanded = false -- 553
	self.deskHold = 0 -- 554
	self.towerEndMustRelease = false -- 556
	self.storyDialogEnabled = false -- 558
	self.storyDialogKey = "" -- 559
	self.storyDialogIds = {} -- 560
	self.storyDialogIdx = 0 -- 561
	self.storyDialogElapsed = 0 -- 562
	self.storyDialogJustClosedT = 0 -- 563
	self.storyDialogCompleted = {} -- 564
	self.cityZone = 0 -- 566
	self.northCarryDone = false -- 568
	self.northBenchRestDone = false -- 569
	self.equippedWeapon = "standard_gun" -- 665
	self.craftBench = { -- 667
		active = false, -- 668
		firstCraftDone = false, -- 669
		justCraftedTimer = 0, -- 670
		inventory = {}, -- 671
		recipes = {}, -- 672
		equippedWeapon = "standard_gun" -- 673
	} -- 673
	self.handledCraftRequests = {} -- 676
	self.benchReach = 48 -- 678
	self.pickups = {} -- 682
	self.rejectedPickupsInReach = {} -- 683
	self.reloadT = 0 -- 685
	self.objectiveDone = false -- 689
	self.hint = "" -- 691
	self.roomStartTick = 0 -- 693
	self.cartHitT = 0 -- 695
	self.cartExposed = false -- 696
	self.storyRoute = "" -- 700
	self.storySettled = false -- 702
	self.hpAtGate = -1 -- 704
	self.maxHpAtGate = -1 -- 705
	self.gatePreviewHp = 0 -- 707
	self.gateCountDoneEmitted = false -- 709
	self.gateBarrierFlashCd = 0 -- 711
	self.handTicks = 0 -- 713
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 715
	self.handArmed = false -- 717
	self.handDone = false -- 719
	self.lineSaid = false -- 720
	self.tied = false -- 722
	self.pathDone = false -- 724
	self.carryOn = false -- 726
	self.escortDone = false -- 728
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 732
	self.escapeRemaining = 0 -- 734
	self.escapeRetryCount = 0 -- 736
	self.introTick = 0 -- 738
	self.reloadOpen = false -- 742
	self.reloadAnswerTicks = 0 -- 744
	self.reloadWorldTicks = 0 -- 746
	self.reloadPath = {RELOAD_START} -- 748
	self.reloadPendingEffect = "" -- 750
	self.reloadTryCount = 0 -- 752
	self.talentModalActive = false -- 755
	self.useEscortDeathSummary = false -- 756
	self.escortFailed = false -- 757
	self.escortFailedTicks = 0 -- 758
	self.escortSummary = nil -- 759
	self.fieldWedgeSeq = 0 -- 767
	self.coyoteT = 0 -- 770
	self.jumpBufT = 0 -- 771
	self.bufferedJumpReleased = false -- 772
	self.playerJumped = false -- 773
	self.jumpCutActive = false -- 774
	self.isPaused = false -- 776
	self.ticks = 0 -- 783
	self.view = {zoom = 1, ox = 0, oy = 0} -- 785
	self.ox = 0 -- 787
	self.aimX = 0 -- 789
	self.aimY = 0 -- 790
	self.viewW = 0 -- 792
	self.viewH = 0 -- 793
	self.ox = room.originX -- 802
	self.room = withOrigin(room) -- 803
	local wr = self.room -- 804
	self.run = run or createRun() -- 805
	self.inventory = self.run.inventory -- 806
	self.archive = self.run.archive -- 807
	local story = self.run.story -- 808
	local savedEq = story.equippedWeapon -- 809
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 810
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 811
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 812
		self.equippedWeapon = savedEq -- 813
	else -- 813
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 815
	end -- 815
	self.isCampaign = wr.campaign ~= nil -- 817
	self.storyDialogEnabled = (wr.key == "city_night" or wr.key == "north_road") and self.run.source ~= "debug" -- 818
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 819
	self:buildWorld() -- 820
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 823
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 825
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 826
	local soloRoom = wr.key == "museum" -- 828
	if wr.key == "city_night" then -- 829
		self.player = { -- 830
			x = wr.minX + 80, -- 831
			y = 0, -- 831
			depth = 0, -- 831
			depthSpeed = 0, -- 831
			vx = 0, -- 831
			vy = 0, -- 831
			w = SOLDIER_W, -- 832
			h = SOLDIER_H, -- 832
			onGround = true, -- 832
			facing = 1, -- 832
			crouch = false, -- 832
			rollT = 0, -- 832
			covered = false, -- 832
			alive = true -- 832
		} -- 832
		self.partner = { -- 834
			x = wr.minX + 300, -- 835
			y = 0, -- 835
			depth = 0, -- 835
			depthSpeed = 0, -- 835
			vx = 0, -- 835
			vy = 0, -- 835
			w = CHILD_W, -- 836
			h = CHILD_H, -- 836
			onGround = true, -- 836
			facing = 1, -- 836
			crouch = true, -- 836
			rollT = 0, -- 836
			covered = false, -- 836
			alive = true -- 836
		} -- 836
	else -- 836
		local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 839
		local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 840
		self.player = makeActor(wr, playerIdx) -- 841
		self.partner = makeActor(wr, partnerIdx) -- 842
	end -- 842
	self.phase = phaseOf(wr.key) -- 844
	if soloRoom then -- 845
		if self.run.source == "chapter" then -- 847
			self.phase = "museum-cabinet" -- 848
		else -- 848
			local mp = self.archive.museumPhase -- 851
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 852
		end -- 852
	end -- 852
	if wr.story ~= nil then -- 858
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 859
	end -- 859
	self.dogDepth = DOG_DEPTH -- 861
	self.dogTargetDepth = DOG_DEPTH -- 862
	self.cam.x = self.player.x -- 863
	self.cam.y = self.player.y + CAM_LOOK_UP -- 864
	self.cartAxle = wr.cart.startX -- 865
	self.escort = __TS__New( -- 866
		Escort, -- 866
		safeAnchorX(wr.marks) -- 866
	) -- 866
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 867
	self.scavDepth = SCAVENGER_DEPTH -- 868
	self.scavTargetDepth = SCAVENGER_DEPTH -- 869
	if self.isCampaign then -- 870
		self:setupCampaign() -- 871
	else -- 871
		self:buildEnemies() -- 873
		if wr.key == "city_night" then -- 874
			self:setupCityNightProps() -- 875
		end -- 875
	end -- 875
	if resume ~= nil and resume.checkpoint > 0 then -- 879
		self.checkpoint = resume.checkpoint -- 880
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 881
			self.cartAxle = self.room.cart.endX -- 882
			self.cartDocked = true -- 883
			self.player.x = self.ox + 380 -- 886
			self.player.y = 0 -- 887
			self.player.vy = 0 -- 888
			self.player.onGround = true -- 889
			self.cam.x = self.player.x -- 890
			self.cam.y = self.player.y + CAM_LOOK_UP -- 891
		end -- 891
	end -- 891
	self:restoreStory() -- 894
	if wr.key == "tutorial" then -- 895
		self.tutorialDirector = __TS__New(TutorialDirector) -- 896
		self.tutorialDirector:init(self) -- 897
	end -- 897
end -- 800
function Play.prototype.isPrologueLike(self) -- 571
	return self.room.key == "prologue" or self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 -- 572
end -- 571
function Play.prototype.isCityExplore(self) -- 576
	return self.room.key == "city_night" and self.phase == "city-explore" -- 577
end -- 576
function Play.prototype.isGateLike(self) -- 580
	return self.room.key == "gate" or self.room.key == "city_night" and (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 -- 581
end -- 580
function Play.prototype.isStoryDialogActive(self) -- 585
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 586
end -- 585
function Play.prototype.getCurrentStoryDialogId(self) -- 589
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 590
end -- 589
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 593
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 594
		return false -- 595
	end -- 595
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 597
		self.storyDialogCompleted[seqKey] = true -- 598
		return false -- 599
	end -- 599
	self.storyDialogKey = seqKey -- 601
	self.storyDialogIds = __TS__ArraySlice(ids) -- 602
	self.storyDialogIdx = 0 -- 603
	self.storyDialogElapsed = 0 -- 604
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 605
	return true -- 606
end -- 593
function Play.prototype.advanceStoryDialog(self) -- 609
	if not self:isStoryDialogActive() then -- 610
		return false -- 611
	end -- 611
	if self.storyDialogElapsed < 0.3 then -- 613
		return false -- 614
	end -- 614
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 616
	self.storyDialogElapsed = 0 -- 617
	if self.storyDialogIdx >= #self.storyDialogIds then -- 618
		local doneKey = self.storyDialogKey -- 619
		self.storyDialogCompleted[doneKey] = true -- 620
		self.storyDialogKey = "" -- 621
		self.storyDialogIds = {} -- 622
		self.storyDialogIdx = 0 -- 623
		self.storyDialogJustClosedT = 0.22 -- 624
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 625
		return true -- 626
	end -- 626
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 628
	return true -- 629
end -- 609
function Play.prototype.isNearTowerDoor(self) -- 633
	local ____opt_0 = self.room.story -- 634
	local t = ____opt_0 and ____opt_0.tower -- 634
	if self.room.key ~= "tower" or t == nil then -- 635
		return false -- 636
	end -- 636
	return math.abs(self.player.x - t.doorX) <= 50 and self.player.depth >= -108 and self.player.depth <= 68 -- 638
end -- 633
function Play.prototype.isNearTowerDesk(self) -- 644
	if self.room.key ~= "tower" then -- 645
		return false -- 646
	end -- 646
	local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 648
	return math.abs(self.player.x - deskX) <= 105 and math.abs(self.player.depth) <= 92 and self.player.y < 36 -- 649
end -- 644
function Play.prototype.towerEndReady(self) -- 655
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 656
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 657
end -- 655
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 902
	if self.childMode then -- 903
		self:swapToSoldier(x, partnerX) -- 904
		return -- 905
	end -- 905
	self.player.alive = true -- 907
	self.player.x = self.ox + x -- 908
	self.player.y = 0 -- 909
	self.player.depth = 0 -- 910
	self.player.vx = 0 -- 911
	self.player.vy = 0 -- 912
	self.player.onGround = true -- 913
	self.player.crouch = false -- 914
	self.player.h = SOLDIER_H -- 915
	self.player.facing = 1 -- 916
	self.partner.alive = true -- 917
	self.partner.x = self.ox + partnerX -- 918
	self.partner.y = 0 -- 919
	self.partner.depth = 0 -- 920
	self.partner.vx = 0 -- 921
	self.partner.vy = 0 -- 922
	self.partner.crouch = false -- 923
	self.partner.h = CHILD_H -- 924
	self.cam.x = self.player.x -- 925
end -- 902
function Play.prototype.enterTutorialChildStep(self, x) -- 929
	if not self.childMode then -- 930
		self:swapToChild(x) -- 931
		return -- 932
	end -- 932
	self.player.alive = true -- 934
	self.player.x = self.ox + x -- 935
	self.player.y = 0 -- 936
	self.player.depth = 0 -- 937
	self.player.vx = 0 -- 938
	self.player.vy = 0 -- 939
	self.player.onGround = true -- 940
	self.player.crouch = false -- 941
	self.player.h = CHILD_H -- 942
	self.player.facing = 1 -- 943
	self.cam.x = self.player.x -- 944
end -- 929
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 948
	local ____self_enemies_2 = self.enemies -- 949
	____self_enemies_2[#____self_enemies_2 + 1] = { -- 949
		x = self.ox + x, -- 950
		y = 0, -- 951
		depth = depth, -- 952
		w = 26, -- 953
		h = 84, -- 954
		alive = true, -- 955
		hitT = 0, -- 956
		warnT = 0, -- 957
		fireCd = kind == "gunner" and 45 or 999999, -- 958
		kind = kind -- 959
	} -- 959
end -- 948
function Play.prototype.recipeViews(self) -- 973
	local out = {} -- 974
	local i = 0 -- 975
	do -- 975
		i = 0 -- 976
		while i < #CRAFT_RECIPES do -- 976
			local r = CRAFT_RECIPES[i + 1] -- 977
			local cost = {} -- 978
			if r.cost.wood ~= nil then -- 979
				cost.wood = r.cost.wood -- 980
			end -- 980
			if r.cost.bell ~= nil then -- 982
				cost.bell = r.cost.bell -- 983
			end -- 983
			out[#out + 1] = { -- 985
				id = r.id, -- 986
				name = r.name, -- 987
				desc = r.desc, -- 988
				enhancedEffect = r.enhancedEffect, -- 989
				cost = cost, -- 990
				crafted = self.run.story.craftedWeapon == r.id -- 991
			} -- 991
			i = i + 1 -- 976
		end -- 976
	end -- 976
	if self.archive.artifactOwned then -- 995
		out[#out + 1] = { -- 996
			id = ARTIFACT_WEAPON_ID, -- 997
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 998
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 999
			enhancedEffect = "light", -- 1000
			cost = {}, -- 1001
			crafted = true -- 1002
		} -- 1002
	end -- 1002
	return out -- 1005
end -- 973
function Play.prototype.syncCraftBench(self) -- 1009
	local view = self.craftBench -- 1010
	local inv = self.run.inventory -- 1011
	view.inventory = { -- 1012
		wood = inv.wood, -- 1012
		bell = inv.bell, -- 1012
		scrap = inv.scrap, -- 1012
		wedge = inv.wedge, -- 1012
		ammo = inv.ammo -- 1012
	} -- 1012
	view.recipes = self:recipeViews() -- 1013
	view.equippedWeapon = self.equippedWeapon -- 1014
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 1015
	if view.justCraftedTimer > 0 then -- 1016
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 1017
	end -- 1017
end -- 1009
function Play.prototype.inCraftBenchReach(self) -- 1021
	local x = self.player.x - self.room.minX -- 1022
	if self.craftBench.active or self.player.y >= 60 then -- 1023
		return false -- 1024
	end -- 1024
	if self.room.key == "escort3" then -- 1026
		return x >= 472 and x <= 710 -- 1027
	end -- 1027
	if self.room.key == "north_road" then -- 1029
		return x >= 2472 and x <= 2720 -- 1030
	end -- 1030
	return false -- 1032
end -- 1021
function Play.prototype.openCraftBench(self) -- 1036
	if self.room.key ~= "escort3" and self.room.key ~= "north_road" or self.craftBench.active then -- 1037
		return -- 1038
	end -- 1038
	self.jumpBufT = 0 -- 1040
	self.craftBench.active = true -- 1041
	self.carryOn = false -- 1042
	self.run.story.carry = false -- 1043
	self.player.vx = 0 -- 1044
	self.player.vy = 0 -- 1045
	self.craftBench.justCraftedTimer = 0 -- 1046
	self:syncCraftBench() -- 1047
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 1048
	self:log("开工台") -- 1049
	self:emit( -- 1050
		"benchOpen", -- 1050
		{ -- 1050
			recipes = __TS__ArrayMap( -- 1051
				self.craftBench.recipes, -- 1051
				function(____, r) return r.id end -- 1051
			), -- 1051
			inventory = self.craftBench.inventory, -- 1052
			carry = self.carryOn -- 1053
		} -- 1053
	) -- 1053
end -- 1036
function Play.prototype.closeCraftBench(self) -- 1058
	if not self.craftBench.active then -- 1059
		return -- 1060
	end -- 1060
	self.craftBench.active = false -- 1062
	self.craftBench.justCraftedTimer = 0 -- 1063
	self.carryOn = true -- 1064
	self.run.story.carry = true -- 1065
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 1066
	self:log("离站背起") -- 1067
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1068
	if (self.room.key == "escort3" or self.room.key == "north_road") and self.storyRoute == "soldier" then -- 1069
		self:triggerDeferredEscort3Draft() -- 1070
	end -- 1070
end -- 1058
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1075
	local key = self.room.key -- 1076
	if key ~= "escort3" and key ~= "north_road" or self.storyRoute ~= "soldier" or self.run.finished then -- 1077
		return false -- 1078
	end -- 1078
	if self.run.story.talents == nil then -- 1080
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1081
	end -- 1081
	local st = self.run.story.talents -- 1083
	if not st.deferred and st.room == key then -- 1084
		return false -- 1085
	end -- 1085
	draftTalentOffers(st, key, self.equippedWeapon) -- 1087
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1088
		self.jumpBufT = 0 -- 1089
		self.talentModalActive = true -- 1090
	end -- 1090
	self.sessionDirty = true -- 1092
	return #st.offers > 0 -- 1093
end -- 1075
function Play.prototype.openTalentDraft(self) -- 1097
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1098
		self.jumpBufT = 0 -- 1099
		self.talentModalActive = true -- 1100
	end -- 1100
end -- 1097
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1108
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1109
		return false -- 1110
	end -- 1110
	local recipe = findRecipe(recipeId) -- 1112
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1113
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1114
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1115
		return false -- 1116
	end -- 1116
	local missing = missingMaterials(self.run.inventory, recipe) -- 1118
	if #missing > 0 then -- 1119
		self:flashSet( -- 1120
			"缺料 · " .. table.concat(missing, " / "), -- 1120
			1.6 -- 1120
		) -- 1120
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1121
		return false -- 1122
	end -- 1122
	payMaterials(self.run.inventory, recipe) -- 1124
	self.handledCraftRequests[requestId] = true -- 1125
	self.run.story.craftedWeapon = recipe.id -- 1126
	self.run.story.equippedWeapon = recipe.id -- 1127
	self.equippedWeapon = recipe.id -- 1128
	self.sessionDirty = true -- 1129
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1130
	self.craftBench.firstCraftDone = true -- 1131
	self:syncCraftBench() -- 1132
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1133
	self:log("改制 " .. recipe.id) -- 1134
	self:emit("benchCraft", { -- 1135
		recipeId = recipe.id, -- 1136
		weapon = recipe.id, -- 1137
		effect = recipe.enhancedEffect, -- 1138
		wood = self.run.inventory.wood, -- 1139
		bell = self.run.inventory.bell -- 1140
	}) -- 1140
	return true -- 1142
end -- 1108
function Play.prototype.equipWeapon(self, weaponId) -- 1146
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1147
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1148
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1149
		return false -- 1150
	end -- 1150
	self.equippedWeapon = weaponId -- 1152
	self.run.story.equippedWeapon = weaponId -- 1153
	self.sessionDirty = true -- 1154
	self:syncCraftBench() -- 1155
	self:flashSet( -- 1156
		"已装备 " .. weaponNameOf(weaponId), -- 1156
		1 -- 1156
	) -- 1156
	self:emit("benchEquip", {weapon = weaponId}) -- 1157
	return true -- 1158
end -- 1146
function Play.prototype.toggleArtifactWeapon(self) -- 1162
	if not self.archive.artifactOwned or self.childMode then -- 1163
		return false -- 1164
	end -- 1164
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1166
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1167
		return self:equipWeapon(fallback) -- 1168
	end -- 1168
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1170
end -- 1162
function Play.prototype.exportSession(self) -- 1174
	self:syncStory() -- 1175
	local story = self.run.story -- 1176
	local inv = self.run.inventory -- 1177
	local taken = {} -- 1178
	for k in pairs(self.run.taken) do -- 1179
		if self.run.taken[k] == true then -- 1180
			taken[#taken + 1] = k -- 1181
		end -- 1181
	end -- 1181
	local segments = {} -- 1184
	for k in pairs(story.segments) do -- 1185
		if story.segments[k] == true then -- 1186
			segments[#segments + 1] = k -- 1187
		end -- 1187
	end -- 1187
	local props = {} -- 1190
	for k in pairs(self.run.props) do -- 1191
		local st = self.run.props[k] -- 1192
		if st ~= nil then -- 1193
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1194
		end -- 1194
	end -- 1194
	local talentRanks = {} -- 1203
	if story.talents ~= nil then -- 1204
		local ti = 0 -- 1205
		do -- 1205
			ti = 0 -- 1206
			while ti < #ALL_TALENTS do -- 1206
				local tid = ALL_TALENTS[ti + 1] -- 1207
				local rk = story.talents.ranks[tid] or 0 -- 1208
				if rk > 0 then -- 1209
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1210
				end -- 1210
				ti = ti + 1 -- 1206
			end -- 1206
		end -- 1206
	end -- 1206
	local ____temp_10 = self.escortFailed and "escort1" or self.room.key -- 1216
	local ____temp_11 = self.escortFailed and 0 or self.checkpoint -- 1217
	local ____self_run_seed_12 = self.run.seed -- 1218
	local ____story_route_13 = story.route -- 1219
	local ____story_hp_14 = story.hp -- 1220
	local ____story_maxHp_15 = story.maxHp -- 1221
	local ____story_hpAtGate_16 = story.hpAtGate -- 1222
	local ____story_maxHpAtGate_17 = story.maxHpAtGate -- 1223
	local ____story_settled_18 = story.settled -- 1224
	local ____self_phase_19 = self.phase -- 1225
	local ____story_countTick_20 = story.countTick -- 1226
	local ____story_phaseTick_21 = story.phaseTick -- 1227
	local ____story_handTicks_22 = story.handTicks -- 1228
	local ____story_handDone_23 = story.handDone -- 1229
	local ____story_lineSaid_24 = story.lineSaid -- 1230
	local ____story_tied_25 = story.tied -- 1231
	local ____story_carry_26 = story.carry -- 1232
	local ____story_escortDone_27 = story.escortDone -- 1233
	local ____story_craftedWeapon_28 = story.craftedWeapon -- 1234
	local ____self_equippedWeapon_29 = self.equippedWeapon -- 1235
	local ____inv_wood_30 = inv.wood -- 1236
	local ____inv_bell_31 = inv.bell -- 1237
	local ____inv_scrap_32 = inv.scrap -- 1238
	local ____inv_wedge_33 = inv.wedge -- 1239
	local ____inv_ammo_34 = inv.ammo -- 1240
	local ____inv_shield_35 = inv.shield -- 1241
	local ____inv_pass_36 = inv.pass -- 1242
	local ____inv_quickbelt_37 = inv.quickbelt -- 1243
	local ____taken_38 = taken -- 1244
	local ____segments_39 = segments -- 1245
	local ____self_cartAxle_40 = self.cartAxle -- 1246
	local ____self_cartDocked_41 = self.cartDocked -- 1247
	local ____self_run_route_42 = self.run.route -- 1248
	local ____self_run_joined_43 = self.run.joined -- 1249
	local ____self_run_c1Latch_44 = self.run.c1Latch -- 1250
	local ____self_run_c2Latch_45 = self.run.c2Latch -- 1251
	local ____temp_46 = story.talents ~= nil and story.talents.randomState or 0 -- 1252
	local ____temp_47 = story.talents ~= nil and story.talents.room or "" -- 1253
	local ____temp_48 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1254
	local ____talentRanks_49 = talentRanks -- 1255
	local ____temp_50 = story.talents ~= nil and story.talents.attempt or 1 -- 1256
	local ____temp_51 = story.talents ~= nil and story.talents.variant or 0 -- 1257
	local ____temp_3 -- 1258
	if story.talents ~= nil then -- 1258
		____temp_3 = story.talents.deferred -- 1258
	else -- 1258
		____temp_3 = false -- 1258
	end -- 1258
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1259
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1260
	local ____temp_54 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1261
	local ____temp_55 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1262
	local ____props_56 = props -- 1263
	local ____table_escortFailed_4 -- 1264
	if self.escortFailed then -- 1264
		____table_escortFailed_4 = nil -- 1264
	else -- 1264
		____table_escortFailed_4 = self.player.x -- 1264
	end -- 1264
	local ____table_escortFailed_5 -- 1265
	if self.escortFailed then -- 1265
		____table_escortFailed_5 = nil -- 1265
	else -- 1265
		____table_escortFailed_5 = self.player.y -- 1265
	end -- 1265
	local ____table_escortFailed_6 -- 1266
	if self.escortFailed then -- 1266
		____table_escortFailed_6 = nil -- 1266
	else -- 1266
		____table_escortFailed_6 = self.player.depth -- 1266
	end -- 1266
	local ____temp_7 -- 1267
	if self.escortFailed or not self.partner.alive then -- 1267
		____temp_7 = nil -- 1267
	else -- 1267
		____temp_7 = self.partner.x -- 1267
	end -- 1267
	local ____temp_8 -- 1268
	if self.escortFailed or not self.partner.alive then -- 1268
		____temp_8 = nil -- 1268
	else -- 1268
		____temp_8 = self.partner.y -- 1268
	end -- 1268
	local ____temp_9 -- 1269
	if self.escortFailed or not self.partner.alive then -- 1269
		____temp_9 = nil -- 1269
	else -- 1269
		____temp_9 = self.partner.depth -- 1269
	end -- 1269
	return { -- 1214
		roomKey = ____temp_10, -- 1216
		checkpoint = ____temp_11, -- 1217
		seed = ____self_run_seed_12, -- 1218
		route = ____story_route_13, -- 1219
		hp = ____story_hp_14, -- 1220
		maxHp = ____story_maxHp_15, -- 1221
		hpAtGate = ____story_hpAtGate_16, -- 1222
		maxHpAtGate = ____story_maxHpAtGate_17, -- 1223
		settled = ____story_settled_18, -- 1224
		phase = ____self_phase_19, -- 1225
		countTick = ____story_countTick_20, -- 1226
		phaseTick = ____story_phaseTick_21, -- 1227
		handTicks = ____story_handTicks_22, -- 1228
		handDone = ____story_handDone_23, -- 1229
		lineSaid = ____story_lineSaid_24, -- 1230
		tied = ____story_tied_25, -- 1231
		carry = ____story_carry_26, -- 1232
		escortDone = ____story_escortDone_27, -- 1233
		craftedWeapon = ____story_craftedWeapon_28, -- 1234
		equippedWeapon = ____self_equippedWeapon_29, -- 1235
		wood = ____inv_wood_30, -- 1236
		bell = ____inv_bell_31, -- 1237
		scrap = ____inv_scrap_32, -- 1238
		wedge = ____inv_wedge_33, -- 1239
		ammo = ____inv_ammo_34, -- 1240
		shield = ____inv_shield_35, -- 1241
		pass = ____inv_pass_36, -- 1242
		quickbelt = ____inv_quickbelt_37, -- 1243
		taken = ____taken_38, -- 1244
		segments = ____segments_39, -- 1245
		cartAxle = ____self_cartAxle_40, -- 1246
		cartDocked = ____self_cartDocked_41, -- 1247
		campaignRoute = ____self_run_route_42, -- 1248
		joined = ____self_run_joined_43, -- 1249
		c1Latch = ____self_run_c1Latch_44, -- 1250
		c2Latch = ____self_run_c2Latch_45, -- 1251
		talentSeed = ____temp_46, -- 1252
		talentRoom = ____temp_47, -- 1253
		talentOffers = ____temp_48, -- 1254
		talentRanks = ____talentRanks_49, -- 1255
		escortAttempt = ____temp_50, -- 1256
		escortVariant = ____temp_51, -- 1257
		talentDeferred = ____temp_3, -- 1258
		talentVitality = ____temp_52, -- 1259
		talentReload = ____temp_53, -- 1260
		talentGuard = ____temp_54, -- 1261
		talentCraft = ____temp_55, -- 1262
		props = ____props_56, -- 1263
		playerX = ____table_escortFailed_4, -- 1264
		playerY = ____table_escortFailed_5, -- 1265
		playerDepth = ____table_escortFailed_6, -- 1266
		partnerX = ____temp_7, -- 1267
		partnerY = ____temp_8, -- 1268
		partnerDepth = ____temp_9, -- 1269
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1270
		gateTick = self.gateTick, -- 1271
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1272
			self.enemies, -- 1272
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1272
		) or nil, -- 1273
		gateInvuln = self:isGateLike() and self.invulnT or 0, -- 1274
		gateFailCount = self.gateFailCount, -- 1275
		gateNeedConfirm = self.gateNeedConfirm, -- 1276
		hasBottle = self.hasBottle, -- 1277
		villagePassed = self.passed -- 1278
	} -- 1278
end -- 1174
function Play.prototype.getGatePreviewHp(self) -- 1283
	return self.gatePreviewHp -- 1284
end -- 1283
function Play.prototype.isGatePartnerReady(self) -- 1288
	local ____opt_57 = self.room.story -- 1289
	local g = ____opt_57 and ____opt_57.gate -- 1289
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1290
end -- 1288
function Play.prototype.isNearGateWinchZone(self, a) -- 1294
	if a == nil then -- 1294
		a = self.player -- 1294
	end -- 1294
	local ____opt_59 = self.room.story -- 1295
	local g = ____opt_59 and ____opt_59.gate -- 1295
	if g == nil then -- 1296
		return false -- 1297
	end -- 1297
	local leftBound = math.max(self.ox + 15, g.winchX - 103) -- 1299
	return a.x >= leftBound and a.x <= g.winchX + 64 and a.y <= 64 -- 1300
end -- 1294
function Play.prototype.isAtGateWinch(self, a) -- 1304
	if a == nil then -- 1304
		a = self.player -- 1304
	end -- 1304
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1305
end -- 1304
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1309
	local half = a.w / 2 -- 1310
	local road = self.room.depth -- 1311
	a.x = math.max( -- 1312
		self.room.minX + half, -- 1312
		math.min(self.room.maxX - half, x) -- 1312
	) -- 1312
	a.y = math.max(0, y) -- 1313
	a.depth = road == nil and 0 or math.max( -- 1314
		road.min, -- 1314
		math.min(road.max, depth) -- 1314
	) -- 1314
	a.vx = 0 -- 1315
	a.vy = 0 -- 1316
	a.depthSpeed = 0 -- 1317
	do -- 1317
		local i = 0 -- 1318
		while i < #self.floors do -- 1318
			local f = self.floors[i + 1] -- 1319
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1320
				a.y = f.y1 -- 1323
				a.onGround = true -- 1324
			end -- 1324
			i = i + 1 -- 1318
		end -- 1318
	end -- 1318
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1328
		local deskL = self.ox + TOWER_DESK.x -- 1330
		local deskR = deskL + TOWER_DESK.w -- 1331
		if a.x + half > deskL and a.x - half < deskR then -- 1332
			a.x = math.max(self.room.minX + half, deskL - half) -- 1333
		end -- 1333
	end -- 1333
	if self.room.key == "village" then -- 1337
		do -- 1337
			local i = 0 -- 1338
			while i < #CULVERT_WALLS do -- 1338
				local w = CULVERT_WALLS[i + 1] -- 1339
				local left = self.ox + w.x -- 1340
				local right = left + w.w -- 1341
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1342
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1344
					break -- 1345
				end -- 1345
				i = i + 1 -- 1338
			end -- 1338
		end -- 1338
	end -- 1338
	local function overlapsSolid(cx, cy, ch, cd) -- 1349
		do -- 1349
			local i = 0 -- 1350
			while i < #self.boxes do -- 1350
				do -- 1350
					local b = self.boxes[i + 1] -- 1351
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1352
						goto __continue121 -- 1353
					end -- 1353
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1355
						goto __continue121 -- 1356
					end -- 1356
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1358
						goto __continue121 -- 1359
					end -- 1359
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1361
						goto __continue121 -- 1362
					end -- 1362
					return b -- 1364
				end -- 1364
				::__continue121:: -- 1364
				i = i + 1 -- 1350
			end -- 1350
		end -- 1350
		return nil -- 1366
	end -- 1349
	local minX = self.room.minX + half -- 1368
	local maxX = self.room.maxX - half -- 1369
	local isChildActor = a.w == CHILD_W -- 1370
	do -- 1370
		local iter = 0 -- 1371
		while iter < 4 do -- 1371
			do -- 1371
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1372
				if b == nil then -- 1373
					break -- 1374
				end -- 1374
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1376
					a.crouch = true -- 1377
					a.h = CHILD_CROUCH_H -- 1378
					goto __continue127 -- 1379
				end -- 1379
				local candidates = {} -- 1381
				local function pushCandidate(cx, cd) -- 1382
					if cx < minX or cx > maxX then -- 1383
						return -- 1383
					end -- 1383
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1384
						return -- 1384
					end -- 1384
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1385
						return -- 1385
					end -- 1385
					candidates[#candidates + 1] = { -- 1386
						x = cx, -- 1386
						depth = cd, -- 1386
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1386
					} -- 1386
				end -- 1382
				pushCandidate(b.x0 - half, a.depth) -- 1388
				pushCandidate(b.x1 + half, a.depth) -- 1389
				if road ~= nil and b.depth ~= nil then -- 1390
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1391
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1392
				end -- 1392
				if #candidates > 0 then -- 1394
					__TS__ArraySort( -- 1395
						candidates, -- 1395
						function(____, u, v) return u.cost - v.cost end -- 1395
					) -- 1395
					a.x = candidates[1].x -- 1396
					a.depth = candidates[1].depth -- 1397
					break -- 1398
				end -- 1398
				local leftX = b.x0 - half -- 1400
				local rightX = b.x1 + half -- 1401
				local canLeft = leftX >= minX -- 1402
				local canRight = rightX <= maxX -- 1403
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1404
					a.x = leftX -- 1405
				elseif canRight then -- 1406
					a.x = rightX -- 1407
				elseif road ~= nil and b.depth ~= nil then -- 1408
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1409
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1410
					if frontD >= road.min then -- 1411
						a.depth = frontD -- 1411
					elseif backD <= road.max then -- 1412
						a.depth = backD -- 1412
					else -- 1412
						break -- 1413
					end -- 1413
				else -- 1413
					break -- 1415
				end -- 1415
			end -- 1415
			::__continue127:: -- 1415
			iter = iter + 1 -- 1371
		end -- 1371
	end -- 1371
	local ground = self:groundAt( -- 1418
		a.x, -- 1418
		a.y + 0.5, -- 1418
		half, -- 1418
		a.depth, -- 1418
		0 -- 1418
	) -- 1418
	if a.y <= ground + 0.5 then -- 1419
		a.y = math.max(0, ground) -- 1420
		a.onGround = true -- 1421
	else -- 1421
		a.onGround = false -- 1423
	end -- 1423
end -- 1309
function Play.prototype.restoreBracedShield(self, hp) -- 1428
	if not self.isCampaign or hp <= 0 then -- 1429
		return -- 1430
	end -- 1430
	local p = self.player -- 1432
	local bx = p.x + p.facing * 26 -- 1433
	self.bracedShield = { -- 1434
		x = bx, -- 1434
		y = p.y, -- 1434
		w = 30, -- 1434
		h = 64, -- 1434
		hp = hp -- 1434
	} -- 1434
	local existing = __TS__ArrayFind( -- 1435
		self.boxes, -- 1435
		function(____, b) return b.id == "braced_shield" end -- 1435
	) -- 1435
	if existing ~= nil then -- 1436
		existing.x0 = bx - 15 -- 1437
		existing.x1 = bx + 15 -- 1438
		existing.y0 = p.y -- 1439
		existing.y1 = p.y + 64 -- 1440
		existing.broken = false -- 1441
		existing.hidden = false -- 1442
	else -- 1442
		local ____self_boxes_61 = self.boxes -- 1444
		____self_boxes_61[#____self_boxes_61 + 1] = { -- 1444
			x0 = bx - 15, -- 1445
			x1 = bx + 15, -- 1445
			y0 = p.y, -- 1446
			y1 = p.y + 64, -- 1446
			depth = {min = -46, max = 46}, -- 1446
			label = "架起的残盾", -- 1446
			id = "braced_shield", -- 1446
			soft = true -- 1447
		} -- 1447
	end -- 1447
end -- 1428
function Play.prototype.protectResumeNpcOverlap(self) -- 1453
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1454
		local s = self.room.scavenger -- 1455
		if math.abs(self.player.x - self.scavX) < 110 then -- 1456
			local dist0 = math.abs(self.player.x - s.x0) -- 1457
			local dist1 = math.abs(self.player.x - s.x1) -- 1458
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1459
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1460
			self.scavDepth = SCAVENGER_DEPTH -- 1461
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1462
			self.scavState = "patrol" -- 1463
			self.scavSee = 0 -- 1464
			self.scavChase = false -- 1465
			self.scavT = 0 -- 1466
		end -- 1466
	end -- 1466
	local ____temp_64 = self.room.key == "forest" -- 1469
	if ____temp_64 then -- 1469
		local ____opt_62 = self.room.story -- 1469
		____temp_64 = (____opt_62 and ____opt_62.dog) ~= nil -- 1469
	end -- 1469
	if ____temp_64 then -- 1469
		local dog = self.room.story.dog -- 1470
		if math.abs(self.player.x - self.dogX) < 140 then -- 1471
			local dist0 = math.abs(self.player.x - dog.x0) -- 1472
			local dist1 = math.abs(self.player.x - dog.x1) -- 1473
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1474
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1475
			self.dogDepth = DOG_DEPTH -- 1476
			self.dogTargetDepth = DOG_DEPTH -- 1477
			self.dogState = "patrol" -- 1478
			self.dogT = 0 -- 1479
		end -- 1479
	end -- 1479
end -- 1453
function Play.prototype.submitFeIntent(self, intent) -- 1488
	local kind = intent == nil and "" or intent.kind -- 1489
	if kind == "gateReunionHold" then -- 1490
		if not self:isGateLike() or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1491
			return false -- 1492
		end -- 1492
		local holding = intent.holding == true -- 1494
		self.intentGateReunionHold = holding -- 1495
		if not holding and self.phase == "gate-wait" then -- 1496
			if self.handTicks > 0 then -- 1497
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1498
			end -- 1498
			self.handTicks = 0 -- 1500
			self.handArmed = true -- 1501
		end -- 1501
		return true -- 1503
	end -- 1503
	if kind == "reloadOpen" then -- 1505
		local camp = self.room.campaign -- 1506
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1507
			return false -- 1508
		end -- 1508
		self:beginReload() -- 1510
		return self.reloadOpen -- 1511
	end -- 1511
	if kind == "reloadPathPreview" then -- 1513
		local path = intent.path -- 1514
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1515
	end -- 1515
	if kind == "reloadTapNode" then -- 1517
		local node = intent.node -- 1518
		if type(node) == "number" then -- 1519
			self:reloadTapNode(node) -- 1520
			return true -- 1521
		end -- 1521
		return false -- 1523
	end -- 1523
	if kind == "reloadPathCommit" then -- 1525
		local path = intent.path -- 1526
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1527
			local list = path -- 1528
			local i = 0 -- 1529
			do -- 1529
				i = 0 -- 1530
				while i < #list do -- 1530
					do -- 1530
						if i == 0 and list[i + 1] == RELOAD_START then -- 1531
							goto __continue169 -- 1532
						end -- 1532
						self:reloadTapNode(list[i + 1]) -- 1534
					end -- 1534
					::__continue169:: -- 1534
					i = i + 1 -- 1530
				end -- 1530
			end -- 1530
			return true -- 1536
		end -- 1536
		return false -- 1538
	end -- 1538
	if kind == "reloadCancel" then -- 1540
		self:closeReloadPuzzle() -- 1541
		return true -- 1542
	end -- 1542
	if kind == "reloadUseAmmo" then -- 1544
		return self:useAmmoPack() -- 1545
	end -- 1545
	if kind == "craftSubmit" then -- 1547
		local recipeId = intent.recipeId -- 1548
		local requestId = intent.requestId -- 1549
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1550
			return self:craftAtBench(recipeId, requestId) -- 1551
		end -- 1551
		return false -- 1553
	end -- 1553
	if kind == "craftEquip" then -- 1555
		local weaponId = intent.weaponId -- 1556
		if type(weaponId) == "string" then -- 1557
			return self:equipWeapon(weaponId) -- 1558
		end -- 1558
		return false -- 1560
	end -- 1560
	if kind == "craftClose" then -- 1562
		self:closeCraftBench() -- 1563
		return true -- 1564
	end -- 1564
	if kind == "chooseTalent" then -- 1566
		local slot = intent.slot -- 1567
		if type(slot) == "number" then -- 1568
			return self:chooseTalent(slot) -- 1569
		end -- 1569
		return false -- 1571
	end -- 1571
	if kind == "wellPick" then -- 1573
		return self:pickWell() -- 1574
	end -- 1574
	if kind == "museumInteract" then -- 1576
		local target = type(intent.target) == "string" and intent.target or "" -- 1577
		if target == "well_pickup" or target == "well" then -- 1578
			return self:pickWell() -- 1579
		end -- 1579
		if self.room.key ~= "museum" then -- 1581
			return false -- 1582
		end -- 1582
		return self:triggerMuseumIntent(target) -- 1584
	end -- 1584
	return false -- 1586
end -- 1488
function Play.prototype.triggerMuseumIntent(self, target) -- 1590
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1591
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1594
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1595
	if self.phase == "museum-cabinet" then -- 1596
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1597
			self.pendingMuseumIntentTarget = "cabinet" -- 1598
			return true -- 1599
		end -- 1599
	end -- 1599
	if self.phase == "museum-hall" then -- 1602
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1603
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1604
			return true -- 1605
		end -- 1605
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1607
			self.pendingMuseumIntentTarget = "hall" -- 1608
			return true -- 1609
		end -- 1609
	end -- 1609
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1612
		self.pendingMuseumIntentTarget = "lamp" -- 1615
		return true -- 1616
	end -- 1616
	if self.phase == "museum-return" then -- 1618
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1619
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1621
			return true -- 1622
		end -- 1622
	end -- 1622
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1625
		self.pendingMuseumIntentTarget = "done" -- 1626
		return true -- 1627
	end -- 1627
	return false -- 1629
end -- 1590
function Play.prototype.captureCheckpoint(self, id) -- 1633
	local inv = self.run.inventory -- 1634
	self.checkpointSnap = { -- 1635
		id = id, -- 1636
		wood = inv.wood, -- 1637
		bell = inv.bell, -- 1638
		scrap = inv.scrap, -- 1639
		wedge = inv.wedge, -- 1640
		ammo = inv.ammo, -- 1641
		shield = inv.shield, -- 1642
		pass = inv.pass, -- 1643
		quickbelt = inv.quickbelt, -- 1644
		crafted = self.run.story.craftedWeapon, -- 1645
		equipped = self.equippedWeapon, -- 1646
		carry = self.carryOn -- 1647
	} -- 1647
	self.run.story.cp = self.checkpointSnap -- 1649
end -- 1633
function Play.prototype.applyCheckpointSnap(self, id) -- 1653
	local snap = self.run.story.cp -- 1654
	if snap == nil or snap.id ~= id then -- 1655
		return false -- 1656
	end -- 1656
	self.checkpointSnap = snap -- 1658
	local inv = self.run.inventory -- 1659
	inv.wood = snap.wood -- 1660
	inv.bell = snap.bell -- 1661
	inv.scrap = snap.scrap -- 1662
	inv.wedge = snap.wedge -- 1663
	inv.ammo = snap.ammo -- 1664
	inv.shield = snap.shield -- 1665
	inv.pass = snap.pass -- 1666
	inv.quickbelt = snap.quickbelt -- 1667
	self.run.story.craftedWeapon = snap.crafted -- 1668
	self.equippedWeapon = snap.equipped -- 1669
	self.run.story.equippedWeapon = snap.equipped -- 1670
	self.carryOn = snap.carry -- 1671
	self.run.story.carry = snap.carry -- 1672
	self.craftBench.active = false -- 1673
	self:syncCraftBench() -- 1674
	return true -- 1675
end -- 1653
function Play.prototype.restoreStory(self) -- 1678
	local story = self.run.story -- 1679
	if story == nil then -- 1680
		return -- 1681
	end -- 1681
	if story.maxHp > 0 then -- 1683
		self.maxHp = story.maxHp -- 1684
		self.hp = math.max( -- 1685
			1, -- 1685
			math.min(story.hp, story.maxHp) -- 1685
		) -- 1685
	end -- 1685
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1687
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1688
	end -- 1688
	self.storyRoute = story.route -- 1690
	self.storySettled = story.settled -- 1691
	self.hpAtGate = story.hpAtGate -- 1692
	self.maxHpAtGate = story.maxHpAtGate -- 1693
	self.handDone = story.handDone -- 1694
	self.lineSaid = story.lineSaid -- 1695
	self.tied = story.handDone -- 1696
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1697
	self.museumReturn = story.museumReturn -- 1698
	story.museumReturn = false -- 1699
	self.escortDone = story.escortDone -- 1700
	self:syncCraftBench() -- 1701
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1702
		self.cartAxle = self.room.cart.endX -- 1703
		self.cartDocked = true -- 1704
	end -- 1704
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1706
	self.waterSeen = story.segments.water_lantern == true -- 1708
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1710
		self:applyCheckpointSnap(self.checkpoint) -- 1711
	end -- 1711
	if self.room.key == "gatepath" and self.carryOn then -- 1714
		self.phase = "gatepath-carry" -- 1715
		self.pathDone = true -- 1716
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1717
	end -- 1717
	if self.room.key == "tower" and story.route == "soldier" then -- 1720
		self.carryOn = false -- 1721
		self.run.story.carry = false -- 1722
		self.player.w = SOLDIER_W -- 1723
		self.player.h = SOLDIER_H -- 1724
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1725
		self.partner = { -- 1726
			x = math.max(self.ox + 408, self.player.x - 24), -- 1727
			y = 0, -- 1728
			depth = 0, -- 1729
			depthSpeed = 0, -- 1730
			vx = 0, -- 1731
			vy = 0, -- 1732
			w = CHILD_W, -- 1733
			h = CHILD_H, -- 1734
			onGround = true, -- 1735
			facing = 1, -- 1736
			crouch = false, -- 1737
			rollT = 0, -- 1738
			covered = false, -- 1739
			alive = true -- 1740
		} -- 1740
	end -- 1740
	if self.room.key == "tower" then -- 1744
		if story.segments.tower_door == true then -- 1745
			self:openTowerDoor() -- 1746
		end -- 1746
		self.towerHanded = story.segments.tower_handover == true -- 1748
		self.deskHold = 0 -- 1749
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1750
			self.phase = story.phase -- 1751
			self.phaseTick = story.phaseTick -- 1752
			if story.phase == "tower-knock" then -- 1753
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1754
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1755
				self:writeTowerNames() -- 1756
			end -- 1756
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1758
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1759
				self.player.y = 0 -- 1760
				if story.route == "soldier" and self.partner.alive then -- 1761
					self.partner.x = self.player.x - 28 -- 1762
					self.partner.y = 0 -- 1763
					self.partner.facing = 1 -- 1764
				end -- 1764
			end -- 1764
		end -- 1764
	end -- 1764
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1770
		local ph = story.phase -- 1771
		if self.room.key == "city_night" and ph == "city-explore" then -- 1772
			self.phase = "city-explore" -- 1773
			self.run.joined = true -- 1774
			self.partner.crouch = false -- 1775
			self.partner.h = CHILD_H -- 1776
			self.partner.alive = true -- 1777
			return -- 1778
		end -- 1778
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1780
			self.phase = ph -- 1781
			self.phaseTick = story.phaseTick -- 1782
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1783
			self.player.y = 0 -- 1784
			self.player.depth = 0 -- 1785
			self.player.vx = 0 -- 1786
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1788
			self.partner.y = 0 -- 1789
			self.partner.depth = 0 -- 1790
			self.partner.vx = 0 -- 1791
			self.partner.alive = true -- 1792
			if ph == "prologue-follow" then -- 1793
				self.partner.crouch = false -- 1794
				self.partner.h = CHILD_H -- 1795
			else -- 1795
				self.partner.crouch = true -- 1797
				self.partner.h = CHILD_CROUCH_H -- 1798
			end -- 1798
			self.cam.x = self.player.x -- 1800
			return -- 1801
		end -- 1801
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1803
			return -- 1804
		end -- 1804
	end -- 1804
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1807
		return -- 1808
	end -- 1808
	local ____temp_65 -- 1810
	if self.room.story == nil then -- 1810
		____temp_65 = nil -- 1810
	else -- 1810
		____temp_65 = self.room.story.gate -- 1810
	end -- 1810
	local g = ____temp_65 -- 1810
	if g == nil then -- 1811
		return -- 1812
	end -- 1812
	if story.phase == "gate-send" then -- 1815
		self.phase = "gate-send" -- 1816
		self.gateTick = g.holdTicks -- 1817
		self.gateSpawned = #GATE_WAVE_MARKS -- 1818
		self.enemies = {} -- 1819
		self.player.x = self.ox + g.doorX - 40 -- 1820
		self.player.y = 0 -- 1821
		self.player.depth = 0 -- 1822
		self.player.vx = 0 -- 1823
		self.player.vy = 0 -- 1824
		self.player.onGround = true -- 1825
		self.partner.x = self.ox + g.waitX -- 1826
		self.partner.y = 0 -- 1827
		self.partner.depth = 0 -- 1828
		self.partner.alive = true -- 1829
		self.cam.x = self.player.x -- 1830
		self.handTicks = 0 -- 1831
		self.handArmed = false -- 1832
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1833
		return -- 1834
	end -- 1834
	if not story.settled then -- 1836
		return -- 1837
	end -- 1837
	self.gateTick = g.holdTicks -- 1840
	self.gateSpawned = #GATE_WAVE_MARKS -- 1841
	self.enemies = {} -- 1842
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1843
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1844
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1845
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1846
		self:swapToChild(g.doorX + 30) -- 1847
		self.countPrevMove = 0 -- 1848
		self.countArmed = false -- 1849
		return -- 1850
	end -- 1850
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1852
		self.phase = story.phase -- 1853
		self.countTick = ____exports.GATE_COUNT_END -- 1854
		self.gateCountDoneEmitted = true -- 1855
		self.phaseTick = story.phaseTick -- 1856
		self:swapToChild(g.doorX + 30) -- 1857
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1858
			0, -- 1858
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1858
		) -- 1858
		self.handArmed = false -- 1859
	end -- 1859
end -- 1678
function Play.prototype.buildWorld(self) -- 1864
	local room = self.room -- 1865
	self.boxes = {} -- 1866
	self.floors = {} -- 1867
	local i = 0 -- 1868
	do -- 1868
		i = 0 -- 1869
		while i < #room.floors do -- 1869
			local f = room.floors[i + 1] -- 1870
			local ____self_floors_71 = self.floors -- 1871
			local ____f_x0_67 = f.x0 -- 1872
			local ____f_x1_68 = f.x1 -- 1872
			local ____f_y_69 = f.y -- 1872
			local ____f_y_70 = f.y -- 1872
			local ____temp_66 -- 1873
			if room.depth == nil then -- 1873
				____temp_66 = nil -- 1873
			else -- 1873
				____temp_66 = f.depth -- 1873
			end -- 1873
			____self_floors_71[#____self_floors_71 + 1] = { -- 1871
				x0 = ____f_x0_67, -- 1872
				x1 = ____f_x1_68, -- 1872
				y0 = ____f_y_69, -- 1872
				y1 = ____f_y_70, -- 1872
				depth = ____temp_66 -- 1873
			} -- 1873
			i = i + 1 -- 1869
		end -- 1869
	end -- 1869
	do -- 1869
		i = 0 -- 1876
		while i < #room.solids do -- 1876
			local s = room.solids[i + 1] -- 1877
			if not s.decorative then -- 1878
				local ____self_boxes_83 = self.boxes -- 1883
				local ____s_x_74 = s.x -- 1884
				local ____temp_75 = s.x + s.w -- 1884
				local ____s_y_76 = s.y -- 1884
				local ____temp_77 = s.y + s.h -- 1884
				local ____temp_72 -- 1885
				if room.depth == nil then -- 1885
					____temp_72 = nil -- 1885
				else -- 1885
					____temp_72 = s.depth -- 1885
				end -- 1885
				local ____temp_78 = s.passable == true -- 1886
				local ____s_label_79 = s.label -- 1886
				local ____s_id_80 = s.id -- 1887
				local ____temp_81 = s.soft == true -- 1887
				local ____temp_82 = s.hidden == true -- 1887
				local ____temp_73 -- 1888
				if s.breakable == nil then -- 1888
					____temp_73 = nil -- 1888
				else -- 1888
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1888
				end -- 1888
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1883
					x0 = ____s_x_74, -- 1884
					x1 = ____temp_75, -- 1884
					y0 = ____s_y_76, -- 1884
					y1 = ____temp_77, -- 1884
					depth = ____temp_72, -- 1885
					passable = ____temp_78, -- 1886
					label = ____s_label_79, -- 1886
					id = ____s_id_80, -- 1887
					soft = ____temp_81, -- 1887
					hidden = ____temp_82, -- 1887
					breakable = ____temp_73, -- 1888
					interact = s.interact -- 1889
				} -- 1889
			end -- 1889
			i = i + 1 -- 1876
		end -- 1876
	end -- 1876
	local arch = room.arch -- 1893
	if arch.h > 0 then -- 1894
		local bottom = arch.y + arch.h -- 1895
		local ____self_boxes_88 = self.boxes -- 1896
		local ____arch_x0_85 = arch.x0 -- 1897
		local ____arch_x1_86 = arch.x1 -- 1897
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1897
		local ____temp_84 -- 1898
		if room.depth == nil then -- 1898
			____temp_84 = nil -- 1898
		else -- 1898
			____temp_84 = arch.depth or room.depth -- 1898
		end -- 1898
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1896
			x0 = ____arch_x0_85, -- 1897
			x1 = ____arch_x1_86, -- 1897
			y0 = bottom, -- 1897
			y1 = ____temp_87, -- 1897
			depth = ____temp_84, -- 1898
			label = arch.label -- 1899
		} -- 1899
	end -- 1899
	do -- 1899
		i = 0 -- 1902
		while i < #room.stairs do -- 1902
			local st = room.stairs[i + 1] -- 1903
			local n = st.steps + 1 -- 1904
			local stepW = (st.x1 - st.x0) / n -- 1905
			local k = 0 -- 1906
			do -- 1906
				k = 0 -- 1907
				while k < n do -- 1907
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1908
					local x0 = st.x0 + stepW * k -- 1909
					local ____self_boxes_92 = self.boxes -- 1912
					local ____temp_90 = x0 + stepW -- 1913
					local ____temp_91 = -8 -- 1913
					local ____temp_89 -- 1914
					if room.depth == nil then -- 1914
						____temp_89 = nil -- 1914
					else -- 1914
						____temp_89 = st.depth -- 1914
					end -- 1914
					____self_boxes_92[#____self_boxes_92 + 1] = { -- 1912
						x0 = x0, -- 1913
						x1 = ____temp_90, -- 1913
						y0 = ____temp_91, -- 1913
						y1 = y, -- 1913
						depth = ____temp_89, -- 1914
						passable = true, -- 1915
						crouchStep = st.crouchStep -- 1915
					} -- 1915
					k = k + 1 -- 1907
				end -- 1907
			end -- 1907
			i = i + 1 -- 1902
		end -- 1902
	end -- 1902
end -- 1864
function Play.prototype.setupCampaign(self) -- 1925
	local wr = self.room -- 1926
	local c = wr.campaign -- 1927
	if c == nil then -- 1928
		return -- 1929
	end -- 1929
	self.roomStartTick = self.run.ticks -- 1931
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1932
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1934
		self.run.joined = true -- 1937
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1938
		local ____self_run_97 = self.run -- 1940
		local ____temp_96 -- 1940
		if wr.key == "s2-drygoods" then -- 1940
			local ____temp_95 = self.run.route ~= "drygoods" -- 1941
			if not ____temp_95 then -- 1941
				local ____opt_93 = self.run.props.s2_board -- 1941
				____temp_95 = (____opt_93 and ____opt_93.broken) == true -- 1941
			end -- 1941
			____temp_96 = ____temp_95 -- 1941
		else -- 1941
			____temp_96 = wr.key == "c1-yard" and self.run.c1Latch -- 1942
		end -- 1942
		____self_run_97.joined = ____temp_96 -- 1940
	end -- 1940
	local x = wr.minX + 60 -- 1944
	local y = 0 -- 1945
	local depth = 0 -- 1946
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1947
		x = wr.minX + 210 -- 1948
		depth = -32 -- 1949
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1950
		x = wr.minX + 40 -- 1951
		y = 32 -- 1952
		depth = 32 -- 1953
	end -- 1953
	self.player = { -- 1955
		x = x, -- 1956
		y = y, -- 1956
		depth = depth, -- 1956
		depthSpeed = 0, -- 1956
		vx = 0, -- 1956
		vy = 0, -- 1956
		w = SOLDIER_W, -- 1957
		h = SOLDIER_H, -- 1957
		onGround = y <= 0, -- 1957
		facing = 1, -- 1957
		crouch = false, -- 1957
		rollT = 0, -- 1957
		covered = false, -- 1957
		alive = true -- 1957
	} -- 1957
	self.coyoteT = 0 -- 1959
	self.jumpBufT = 0 -- 1960
	self.playerJumped = false -- 1961
	self.jumpCutActive = false -- 1962
	self.partner = { -- 1963
		x = x + 60, -- 1964
		y = y, -- 1964
		depth = depth, -- 1964
		depthSpeed = 0, -- 1964
		vx = 0, -- 1964
		vy = 0, -- 1964
		w = CHILD_W, -- 1965
		h = CHILD_H, -- 1965
		onGround = y <= 0, -- 1965
		facing = 1, -- 1965
		crouch = false, -- 1965
		rollT = 0, -- 1965
		covered = false, -- 1965
		alive = true -- 1965
	} -- 1965
	self.cam.x = x -- 1967
	self.cam.y = y + CAM_LOOK_UP -- 1968
	self.phase = "run" -- 1969
	self.hp = self.maxHp -- 1970
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1971
		if self.run.story.talents == nil then -- 1972
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1973
		end -- 1973
		local st = self.run.story.talents -- 1975
		local variants = ESCORT_VARIANTS[wr.key] -- 1976
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1977
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1978
		else -- 1978
			st.variant = 0 -- 1980
		end -- 1980
		if wr.key == "escort3" or wr.key == "north_road" then -- 1984
			if st.room ~= wr.key then -- 1985
				st.room = wr.key -- 1986
				st.deferred = true -- 1987
				st.offers = {} -- 1988
			end -- 1988
		else -- 1988
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1991
		end -- 1991
	end -- 1991
	self:buildEnemies() -- 1994
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1995
	local i = 0 -- 1996
	do -- 1996
		i = 0 -- 1997
		while i < #self.boxes do -- 1997
			do -- 1997
				local b = self.boxes[i + 1] -- 1998
				if b.id == nil then -- 1999
					goto __continue249 -- 2000
				end -- 2000
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2003
					b.broken = true -- 2004
					goto __continue249 -- 2005
				end -- 2005
				local st = self.run.props[b.id] -- 2007
				if st ~= nil then -- 2008
					b.broken = st.broken -- 2009
					local ____temp_98 -- 2010
					if b.breakable == nil then -- 2010
						____temp_98 = nil -- 2010
					else -- 2010
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2010
					end -- 2010
					b.breakable = ____temp_98 -- 2010
					b.hidden = b.hidden == true and st.revealed ~= true -- 2011
					if b.hidden then -- 2012
						b.broken = true -- 2013
					end -- 2013
				elseif b.hidden == true then -- 2015
					b.broken = true -- 2017
				end -- 2017
			end -- 2017
			::__continue249:: -- 2017
			i = i + 1 -- 1997
		end -- 1997
	end -- 1997
	if wr.cart.bodyW > 0 then -- 2020
		self.cartAxle = wr.cart.startX -- 2021
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2022
			self.cartAxle = wr.cart.endX -- 2023
			self.cartDocked = true -- 2024
		end -- 2024
	end -- 2024
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2027
end -- 1925
function Play.prototype.log(self, line) -- 2030
	local ____self_run_log_99 = self.run.log -- 2031
	____self_run_log_99[#____self_run_log_99 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2031
	if #self.run.log > 120 then -- 2032
		table.remove(self.run.log, 1) -- 2033
	end -- 2033
end -- 2030
function Play.prototype.setupCityNightProps(self) -- 2038
	local wr = self.room -- 2039
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2040
	local i = 0 -- 2041
	do -- 2041
		i = 0 -- 2042
		while i < #self.boxes do -- 2042
			do -- 2042
				local b = self.boxes[i + 1] -- 2043
				if b.id == nil then -- 2044
					goto __continue261 -- 2045
				end -- 2045
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2047
					b.broken = true -- 2048
					goto __continue261 -- 2049
				end -- 2049
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2051
					b.broken = true -- 2052
					goto __continue261 -- 2053
				end -- 2053
				local st = self.run.props[b.id] -- 2055
				if st ~= nil then -- 2056
					b.broken = st.broken -- 2057
					local ____temp_100 -- 2058
					if b.breakable == nil then -- 2058
						____temp_100 = nil -- 2058
					else -- 2058
						____temp_100 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2058
					end -- 2058
					b.breakable = ____temp_100 -- 2058
					b.hidden = b.hidden == true and st.revealed ~= true -- 2059
					if b.hidden then -- 2060
						b.broken = true -- 2061
					end -- 2061
				elseif b.hidden == true then -- 2063
					b.broken = true -- 2064
				end -- 2064
			end -- 2064
			::__continue261:: -- 2064
			i = i + 1 -- 2042
		end -- 2042
	end -- 2042
	if wr.cart.bodyW > 0 then -- 2067
		self.cartAxle = wr.cart.startX -- 2068
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2069
			self.cartAxle = wr.cart.endX -- 2070
			self.cartDocked = true -- 2071
		end -- 2071
	end -- 2071
end -- 2038
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2077
	if self.room.key ~= "city_night" then -- 2078
		return -- 2079
	end -- 2079
	self.cityZone = math.max( -- 2081
		0, -- 2081
		math.min(3, zoneIdx) -- 2081
	) -- 2081
	self.childMode = false -- 2082
	self.player.w = SOLDIER_W -- 2083
	self.player.h = SOLDIER_H -- 2084
	self.partner.alive = true -- 2085
	self.partner.crouch = false -- 2086
	self.partner.h = CHILD_H -- 2087
	if self.cityZone == 0 then -- 2088
		self.phase = "prologue-wait" -- 2089
		self:placeActorSafely(self.player, 260, 0, 0) -- 2090
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2091
		self.partner.crouch = true -- 2092
		self.partner.h = CHILD_CROUCH_H -- 2093
	elseif self.cityZone == 1 then -- 2094
		self.phase = "city-explore" -- 2095
		self.run.joined = true -- 2096
		self.checkpoint = 980 -- 2097
		self:placeActorSafely(self.player, 990, 0, 0) -- 2098
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2099
	elseif self.cityZone == 2 then -- 2100
		self.phase = "city-explore" -- 2101
		self.run.joined = true -- 2102
		self.checkpoint = 2780 -- 2103
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2104
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2105
		local i = 0 -- 2107
		do -- 2107
			i = 0 -- 2108
			while i < #self.enemies do -- 2108
				if self.enemies[i + 1].x < 2600 then -- 2109
					self.enemies[i + 1].alive = false -- 2110
				end -- 2110
				i = i + 1 -- 2108
			end -- 2108
		end -- 2108
	else -- 2108
		self.phase = "gate-idle" -- 2114
		self.run.joined = true -- 2115
		self.run.c1Latch = true -- 2116
		self.run.c2Latch = true -- 2117
		self.cartDocked = true -- 2118
		if self.room.cart ~= nil then -- 2119
			self.cartAxle = self.room.cart.endX -- 2120
		end -- 2120
		self.checkpoint = 5560 -- 2122
		self.enemies = {} -- 2123
		local bi = 0 -- 2124
		do -- 2124
			bi = 0 -- 2125
			while bi < #self.boxes do -- 2125
				local bid = self.boxes[bi + 1].id -- 2126
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2127
					self.boxes[bi + 1].broken = true -- 2128
				end -- 2128
				bi = bi + 1 -- 2125
			end -- 2125
		end -- 2125
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2131
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2132
	end -- 2132
	self.cam.x = self.player.x -- 2134
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2135
end -- 2077
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2139
	if self.room.key ~= "north_road" then -- 2140
		return -- 2141
	end -- 2141
	local z = math.max( -- 2143
		0, -- 2143
		math.min(2, zoneIdx) -- 2143
	) -- 2143
	self.run.joined = true -- 2144
	self.run.story.route = "soldier" -- 2145
	self.storyRoute = "soldier" -- 2146
	self.storySettled = true -- 2147
	if z == 0 then -- 2148
		self.northCarryDone = false -- 2149
		self.northBenchRestDone = false -- 2150
		self.carryOn = false -- 2151
		self.run.story.carry = false -- 2152
		self:placeActorSafely(self.player, 80, 0, 0) -- 2153
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2154
	elseif z == 1 then -- 2155
		self.northCarryDone = true -- 2156
		self.northBenchRestDone = true -- 2157
		self.carryOn = false -- 2158
		self.run.story.carry = false -- 2159
		self.checkpoint = 2480 -- 2160
		if self.run.inventory.wood < 2 then -- 2162
			self.run.inventory.wood = 2 -- 2162
		end -- 2162
		if self.run.inventory.bell < 2 then -- 2163
			self.run.inventory.bell = 2 -- 2163
		end -- 2163
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2164
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2165
		local i = 0 -- 2166
		do -- 2166
			i = 0 -- 2167
			while i < #self.enemies do -- 2167
				if self.enemies[i + 1].x < 2200 then -- 2168
					self.enemies[i + 1].alive = false -- 2169
				end -- 2169
				i = i + 1 -- 2167
			end -- 2167
		end -- 2167
	else -- 2167
		self.northCarryDone = true -- 2173
		self.northBenchRestDone = true -- 2174
		self.carryOn = true -- 2175
		self.run.story.carry = true -- 2176
		self.checkpoint = 3420 -- 2177
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2178
		self:carryPose() -- 2179
		local i = 0 -- 2180
		do -- 2180
			i = 0 -- 2181
			while i < #self.enemies do -- 2181
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2182
					self.enemies[i + 1].alive = false -- 2183
				end -- 2183
				i = i + 1 -- 2181
			end -- 2181
		end -- 2181
	end -- 2181
	self.cam.x = self.player.x -- 2187
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2188
end -- 2139
function Play.prototype.buildEnemies(self) -- 2191
	self.enemies = {} -- 2192
	if self.isCampaign or self.room.key == "city_night" then -- 2193
		local variants = ESCORT_VARIANTS[self.room.key] -- 2194
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2195
		local ____useVariant_104 -- 2201
		if useVariant then -- 2201
			local ____temp_103 = #variants - 1 -- 2202
			local ____opt_101 = self.run.story.talents -- 2202
			____useVariant_104 = math.max( -- 2202
				0, -- 2202
				math.min(____temp_103, ____opt_101 and ____opt_101.variant or 0) -- 2202
			) -- 2202
		else -- 2202
			____useVariant_104 = 0 -- 2203
		end -- 2203
		local vIdx = ____useVariant_104 -- 2201
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2204
		local i = 0 -- 2205
		do -- 2205
			i = 0 -- 2206
			while i < #spawnList do -- 2206
				local sp = spawnList[i + 1] -- 2207
				local kind = sp.kind or "gunner" -- 2208
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2209
				local sx = useVariant and self.ox + sp.x or sp.x -- 2210
				local ____self_enemies_105 = self.enemies -- 2211
				____self_enemies_105[#____self_enemies_105 + 1] = { -- 2211
					x = sx, -- 2212
					y = sp.y, -- 2212
					depth = sp.depth, -- 2212
					w = 26, -- 2212
					h = sp.h, -- 2212
					alive = true, -- 2212
					hitT = 0, -- 2212
					warnT = 0, -- 2212
					fireCd = 40, -- 2212
					kind = kind, -- 2213
					shieldHp = hp, -- 2213
					shieldHpMax = hp, -- 2213
					drop = sp.drop or "none", -- 2213
					homeX = sx, -- 2214
					swingT = 0, -- 2214
					awake = false, -- 2214
					squad = i -- 2214
				} -- 2214
				i = i + 1 -- 2206
			end -- 2206
		end -- 2206
		return -- 2217
	end -- 2217
	if self.room.key == "checkpoint" then -- 2219
		local ____self_enemies_106 = self.enemies -- 2220
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 2220
			x = self.ox + 430, -- 2220
			y = 0, -- 2220
			w = 26, -- 2220
			h = 84, -- 2220
			alive = true, -- 2220
			hitT = 0, -- 2220
			warnT = 0, -- 2220
			fireCd = 0 -- 2220
		} -- 2220
		local ____self_enemies_107 = self.enemies -- 2221
		____self_enemies_107[#____self_enemies_107 + 1] = { -- 2221
			x = self.ox + 505, -- 2221
			y = 0, -- 2221
			w = 26, -- 2221
			h = 84, -- 2221
			alive = true, -- 2221
			hitT = 0, -- 2221
			warnT = 0, -- 2221
			fireCd = 0 -- 2221
		} -- 2221
		return -- 2222
	end -- 2222
	if self.room.key == "street" then -- 2224
		local ____self_enemies_108 = self.enemies -- 2226
		____self_enemies_108[#____self_enemies_108 + 1] = { -- 2226
			x = self.ox + 340, -- 2226
			y = 0, -- 2226
			w = 26, -- 2226
			h = 84, -- 2226
			alive = true, -- 2226
			hitT = 0, -- 2226
			warnT = 0, -- 2226
			fireCd = 0 -- 2226
		} -- 2226
		local ____self_enemies_109 = self.enemies -- 2227
		____self_enemies_109[#____self_enemies_109 + 1] = { -- 2227
			x = self.ox + 560, -- 2227
			y = 0, -- 2227
			w = 26, -- 2227
			h = 84, -- 2227
			alive = true, -- 2227
			hitT = 0, -- 2227
			warnT = 0, -- 2227
			fireCd = 0 -- 2227
		} -- 2227
	end -- 2227
end -- 2191
function Play.prototype.emit(self, name, data) -- 2233
	local ____self_events_110 = self.events -- 2234
	____self_events_110[#____self_events_110 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2234
	self.eventSeq = self.eventSeq + 1 -- 2235
	if #self.events > 256 then -- 2236
		table.remove(self.events, 1) -- 2237
	end -- 2237
end -- 2233
function Play.prototype.drainEvents(self) -- 2245
	local out = self.events -- 2246
	self.events = {} -- 2247
	return out -- 2248
end -- 2245
function Play.prototype.adoptEvents(self, events) -- 2257
	if #events == 0 then -- 2258
		return -- 2259
	end -- 2259
	local keep = {} -- 2261
	local i = 0 -- 2262
	do -- 2262
		i = 0 -- 2263
		while i < #events do -- 2263
			do -- 2263
				local e = events[i + 1] -- 2264
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2265
					goto __continue308 -- 2266
				end -- 2266
				keep[#keep + 1] = e -- 2268
			end -- 2268
			::__continue308:: -- 2268
			i = i + 1 -- 2263
		end -- 2263
	end -- 2263
	if #keep == 0 then -- 2270
		return -- 2271
	end -- 2271
	self.events = __TS__ArrayConcat(keep, self.events) -- 2273
	do -- 2273
		i = 0 -- 2274
		while i < #self.events do -- 2274
			self.events[i + 1].seq = i -- 2275
			i = i + 1 -- 2274
		end -- 2274
	end -- 2274
	self.eventSeq = #self.events -- 2277
end -- 2257
function Play.prototype.talentRank(self, talent) -- 2280
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2281
		return self.run.story.talents.ranks[talent] or 0 -- 2282
	end -- 2282
	return 0 -- 2284
end -- 2280
function Play.prototype.reloadNeedTicks(self) -- 2288
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2289
end -- 2288
function Play.prototype.getStoryTalentOffers(self) -- 2293
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2294
		return {} -- 2295
	end -- 2295
	local st = self.run.story.talents -- 2297
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2298
end -- 2293
function Play.prototype.getStoryTalentRanks(self) -- 2302
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2303
		return nil -- 2304
	end -- 2304
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2306
end -- 2302
function Play.prototype.getEscortAttempt(self) -- 2310
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2311
end -- 2310
function Play.prototype.chooseTalent(self, slot) -- 2314
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2315
		return false -- 2316
	end -- 2316
	local st = self.run.story.talents -- 2318
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2319
	if st == nil or talent == nil then -- 2320
		return false -- 2321
	end -- 2321
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2323
	st.offers = {} -- 2324
	self.talentModalActive = false -- 2325
	local extraMsg = "" -- 2326
	if talent == "vitality" then -- 2327
		self.maxHp = self.maxHp + 1 -- 2328
		self.hp = self.hp + 1 -- 2329
		self.run.story.maxHp = self.maxHp -- 2330
		self.run.story.hp = self.hp -- 2331
	elseif talent == "salvage" then -- 2332
		local inv = self.run.inventory -- 2333
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2334
			inv.wood = inv.wood + 1 -- 2335
			extraMsg = " · 得木纹筹×1" -- 2336
		else -- 2336
			inv.bell = inv.bell + 1 -- 2338
			extraMsg = " · 得铃纹筹×1" -- 2339
		end -- 2339
		self:syncCraftBench() -- 2341
	end -- 2341
	self.sessionDirty = true -- 2343
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2344
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2345
	return true -- 2346
end -- 2314
function Play.prototype.beginReload(self) -- 2353
	self.reloadT = self:reloadTicks() -- 2354
	local camp = self.room.campaign -- 2355
	if camp ~= nil and camp.reloadPuzzle == true then -- 2356
		self:openReloadPuzzle() -- 2357
	end -- 2357
end -- 2353
function Play.prototype.openReloadPuzzle(self) -- 2362
	self.jumpBufT = 0 -- 2363
	self.reloadOpen = true -- 2364
	self.reloadAnswerTicks = 0 -- 2365
	self.reloadWorldTicks = 0 -- 2366
	self.reloadPath = {RELOAD_START} -- 2367
	self.reloadPendingEffect = "" -- 2368
	self.reloadTryCount = self.reloadTryCount + 1 -- 2369
	self:emit( -- 2370
		"reloadOpen", -- 2370
		{ -- 2370
			tryCount = self.reloadTryCount, -- 2370
			needTicks = self:reloadNeedTicks() -- 2370
		} -- 2370
	) -- 2370
end -- 2362
function Play.prototype.closeReloadPuzzle(self) -- 2374
	self.reloadOpen = false -- 2375
	self.reloadAnswerTicks = 0 -- 2376
	self.reloadWorldTicks = 0 -- 2377
	self.reloadPath = {RELOAD_START} -- 2378
	self.reloadPendingEffect = "" -- 2379
end -- 2374
function Play.prototype.reloadTapNode(self, node) -- 2386
	if not self.reloadOpen then -- 2387
		return -- 2388
	end -- 2388
	local path = self.reloadPath -- 2390
	local last = path[#path] -- 2391
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2392
		self.reloadPath = {RELOAD_START} -- 2393
		self:emit("reloadInvalid", {node = node, at = last}) -- 2394
		return -- 2395
	end -- 2395
	path[#path + 1] = node -- 2397
	if node ~= RELOAD_TARGET then -- 2398
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2399
		return -- 2400
	end -- 2400
	if not reloadPathValid(path) then -- 2402
		self.reloadPath = {RELOAD_START} -- 2403
		self:emit("reloadInvalid", {node = node, at = last}) -- 2404
		return -- 2405
	end -- 2405
	self.reloadPendingEffect = reloadEffectOf(path) -- 2407
	self.reloadOpen = false -- 2408
	self.reloadT = 0 -- 2409
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2410
	self:flashSet( -- 2413
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2413
		1.4 -- 2413
	) -- 2413
end -- 2386
function Play.prototype.consumeReloadEffect(self) -- 2417
	local e = self.reloadPendingEffect -- 2418
	if e ~= "" then -- 2419
		self.reloadPendingEffect = "" -- 2420
	end -- 2420
	return e -- 2422
end -- 2417
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2429
	if count == nil then -- 2429
		count = 1 -- 2429
	end -- 2429
	if delayTicks == nil then -- 2429
		delayTicks = 60 -- 2429
	end -- 2429
	local best = -1 -- 2430
	local bestD = 1000000000 -- 2431
	local i = 0 -- 2432
	local woken = {} -- 2433
	local n = 0 -- 2434
	while n < count do -- 2435
		best = -1 -- 2436
		bestD = 1000000000 -- 2437
		do -- 2437
			i = 0 -- 2438
			while i < #self.enemies do -- 2438
				do -- 2438
					if woken[i] == true then -- 2439
						goto __continue342 -- 2440
					end -- 2440
					local e = self.enemies[i + 1] -- 2442
					if not e.alive then -- 2443
						goto __continue342 -- 2444
					end -- 2444
					local d = math.abs(e.x - from.x) -- 2446
					if d < bestD then -- 2447
						bestD = d -- 2448
						best = i -- 2449
					end -- 2449
				end -- 2449
				::__continue342:: -- 2449
				i = i + 1 -- 2438
			end -- 2438
		end -- 2438
		if best < 0 then -- 2452
			break -- 2453
		end -- 2453
		woken[best] = true -- 2455
		local e = self.enemies[best + 1] -- 2456
		e.awake = true -- 2457
		e.warnT = 0 -- 2458
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2459
		n = n + 1 -- 2460
	end -- 2460
	if n == 0 then -- 2462
		return -- 2463
	end -- 2463
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2465
end -- 2429
function Play.prototype.reloadTicks(self) -- 2468
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2469
end -- 2468
function Play.prototype.update(self, dt, input) -- 2472
	self:syncCraftBench() -- 2473
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2474
		self:closeCraftBench() -- 2475
		return -- 2476
	end -- 2476
	if input.pause.pressed then -- 2478
		self.paused = not self.paused -- 2479
	end -- 2479
	if self.flashT > 0 then -- 2481
		self.flashT = self.flashT - dt -- 2482
		if self.flashT <= 0 then -- 2483
			self.flash = "" -- 2484
		end -- 2484
	end -- 2484
	if self.traceT > 0 then -- 2487
		self.traceT = self.traceT - dt -- 2488
		if self.traceT <= 0 then -- 2489
			self.trace = nil -- 2490
		end -- 2490
	end -- 2490
	if self.paused then -- 2493
		self:updateCamera(dt) -- 2494
		return -- 2495
	end -- 2495
	if self.escortFailed then -- 2498
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2499
		self:updateCamera(dt) -- 2500
		return -- 2501
	end -- 2501
	if self.craftBench.active then -- 2505
		self:updateCamera(dt) -- 2506
		return -- 2507
	end -- 2507
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2510
		self:updateCamera(dt) -- 2511
		return -- 2512
	end -- 2512
	if self.storyDialogJustClosedT > 0 then -- 2514
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2515
	end -- 2515
	if self:isStoryDialogActive() then -- 2518
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2519
		if input.interact.pressed or input.jump.pressed or input.fire.pressed then -- 2520
			self:advanceStoryDialog() -- 2521
		end -- 2521
		self:updateCamera(dt) -- 2523
		return -- 2524
	end -- 2524
	if self.reloadOpen then -- 2529
		local needTicks = self:reloadNeedTicks() -- 2530
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2531
		if self.reloadAnswerTicks > needTicks then -- 2532
			self.reloadOpen = false -- 2533
			self.reloadPendingEffect = "" -- 2534
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2535
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2536
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2537
			self:updateCamera(dt) -- 2538
			return -- 2539
		else -- 2539
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2541
		end -- 2541
	end -- 2541
	self.ticks = self.ticks + 1 -- 2545
	if self.invulnT > 0 then -- 2548
		self.invulnT = self.invulnT - 1 -- 2549
	end -- 2549
	if self.isCampaign then -- 2551
		local ____self_run_111, ____ticks_112 = self.run, "ticks" -- 2552
		____self_run_111[____ticks_112] = ____self_run_111[____ticks_112] + 1 -- 2552
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2553
	end -- 2553
	local p = self.player -- 2555
	self:stepPlayer(p, dt, input) -- 2556
	self:refreshCover(p, input) -- 2558
	if self.carryOn then -- 2559
		self:carryPose() -- 2560
	end -- 2560
	if self.isCampaign then -- 2562
		self:stepCampaign(dt, input) -- 2563
		if not self.carryOn then -- 2564
			self:stepCampaignPartner(dt) -- 2565
		end -- 2565
	elseif self:isCityExplore() then -- 2567
		self:stepCityNight(dt, input) -- 2568
		self:stepCampaignPartner(dt) -- 2569
	end -- 2569
	self:stepEnemies(dt, input) -- 2573
	if not self.isCampaign and not self:isCityExplore() then -- 2574
		self:stepStory(dt, input) -- 2575
		self:stepEscort(dt, input) -- 2576
		self:stepVillage(dt, input) -- 2577
		self:stepChase(dt, input) -- 2578
		self:stepInteract(dt, input) -- 2579
	end -- 2579
	self:updateGate() -- 2581
	if self.tutorialDirector ~= nil then -- 2582
		self.tutorialDirector:update(self, dt) -- 2583
	end -- 2583
	self:updateCamera(dt) -- 2585
	self:syncStory() -- 2587
end -- 2472
function Play.prototype.isEnemyLineClear(self, index) -- 2591
	local e = self.enemies[index + 1] -- 2592
	if e == nil or not e.alive then -- 2593
		return false -- 2594
	end -- 2594
	if self.reloadPendingEffect == "light" then -- 2596
		return true -- 2597
	end -- 2597
	local a = self.player -- 2599
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2600
	local muzzleY = a.y + a.h * 0.72 -- 2601
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2602
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2603
	local tx = e.x -- 2604
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2605
	local targetDepth = e.depth or 0 -- 2606
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2607
	local dx = tx - ox -- 2608
	local dy = ty - oy -- 2609
	local dist = math.sqrt(dx * dx + dy * dy) -- 2610
	if dist < 1 then -- 2611
		return true -- 2612
	end -- 2612
	local ndx = dx / dist -- 2614
	local ndy = dy / dist -- 2615
	local dDepth = (targetDepth - a.depth) / dist -- 2616
	local solid = self:raycastSolid({ -- 2617
		x = ox, -- 2618
		y = muzzleY, -- 2619
		dx = ndx, -- 2620
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2621
		depth = a.depth, -- 2622
		dDepth = dDepth -- 2623
	}) -- 2623
	return solid.t < 0 or solid.t >= dist - 8 -- 2625
end -- 2591
function Play.prototype.isUnderLowCeiling(self) -- 2629
	return self.childMode and self:needsCrouch(self.player) -- 2630
end -- 2629
function Play.prototype.canUseAmmoPack(self) -- 2634
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2635
end -- 2634
function Play.prototype.useAmmoPack(self) -- 2640
	if not self:canUseAmmoPack() then -- 2641
		return false -- 2642
	end -- 2642
	local inv = self.run.inventory -- 2644
	self.reloadT = 0 -- 2645
	self:closeReloadPuzzle() -- 2646
	inv.ammo = inv.ammo - 1 -- 2647
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2648
	self:log("用备用弹包") -- 2649
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2650
	return true -- 2651
end -- 2640
function Play.prototype.needsCrouch(self, a) -- 2655
	for ____, box in ipairs(self.boxes) do -- 2656
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2657
			return true -- 2661
		end -- 2661
	end -- 2661
	return false -- 2664
end -- 2655
function Play.prototype.coverAt(self, a) -- 2671
	local best = nil -- 2672
	local bestGap = 24 -- 2673
	local half = a.w / 2 -- 2674
	local i = 0 -- 2675
	do -- 2675
		i = 0 -- 2676
		while i < #self.boxes do -- 2676
			do -- 2676
				local b = self.boxes[i + 1] -- 2677
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2678
					goto __continue389 -- 2679
				end -- 2679
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2681
					goto __continue389 -- 2682
				end -- 2682
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2684
				if gap < bestGap then -- 2685
					bestGap = gap -- 2686
					best = b -- 2687
				end -- 2687
			end -- 2687
			::__continue389:: -- 2687
			i = i + 1 -- 2676
		end -- 2676
	end -- 2676
	return best -- 2690
end -- 2671
function Play.prototype.nearCover(self, a) -- 2693
	return self:coverAt(a) ~= nil -- 2694
end -- 2693
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2698
	if enemy == nil then -- 2699
		return false -- 2700
	end -- 2700
	local fromRight = enemy.x >= a.x -- 2702
	local edge = fromRight and b.x0 or b.x1 -- 2703
	local ____fromRight_113 -- 2704
	if fromRight then -- 2704
		____fromRight_113 = edge >= a.x - 0.001 and edge <= enemy.x -- 2704
	else -- 2704
		____fromRight_113 = edge <= a.x + 0.001 and edge >= enemy.x -- 2705
	end -- 2705
	local between = ____fromRight_113 -- 2704
	local separation = enemy.x - a.x -- 2706
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2707
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2708
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2709
end -- 2698
function Play.prototype.nearestEnemy(self, a) -- 2712
	local best -- 2713
	local bestD = 1000000000 -- 2714
	local i = 0 -- 2715
	do -- 2715
		i = 0 -- 2716
		while i < #self.enemies do -- 2716
			do -- 2716
				local e = self.enemies[i + 1] -- 2717
				if not e.alive then -- 2718
					goto __continue398 -- 2719
				end -- 2719
				local d = math.abs(e.x - a.x) -- 2721
				if d < bestD then -- 2722
					bestD = d -- 2723
					best = e -- 2724
				end -- 2724
			end -- 2724
			::__continue398:: -- 2724
			i = i + 1 -- 2716
		end -- 2716
	end -- 2716
	return best -- 2727
end -- 2712
function Play.prototype.refreshCover(self, a, input) -- 2731
	if self.childMode then -- 2732
		self.coverNear = false -- 2733
		self.coverHug = false -- 2734
		self.coverEntity = "" -- 2735
		self.coverBlocking = false -- 2736
		a.covered = false -- 2737
		return -- 2738
	end -- 2738
	local b = self:coverAt(a) -- 2740
	self.coverNear = b ~= nil -- 2741
	a.covered = self.coverNear and input.cover.held -- 2742
	self.coverHug = a.covered -- 2743
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2744
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2745
		b, -- 2745
		a, -- 2745
		self:nearestEnemy(a) -- 2745
	) -- 2745
end -- 2731
function Play.prototype.cartHandleInReach(self, a) -- 2749
	if a == nil then -- 2749
		a = self.player -- 2749
	end -- 2749
	local c = self.room.cart -- 2750
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2751
		return false -- 2752
	end -- 2752
	local handleX = self.cartAxle + c.handleOffset -- 2754
	local ____table_childMode_114 -- 2755
	if self.childMode then -- 2755
		____table_childMode_114 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2756
	else -- 2756
		____table_childMode_114 = inReachDepth(a.depth, c.depth or 0) -- 2757
	end -- 2757
	local depthOk = ____table_childMode_114 -- 2755
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2758
end -- 2749
function Play.prototype.nearLowLedge(self, a, facing) -- 2763
	if facing == nil then -- 2763
		facing = a.facing -- 2763
	end -- 2763
	local reach = 26 -- 2764
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2765
	local x1 = x0 + reach -- 2766
	local i = 0 -- 2767
	do -- 2767
		i = 0 -- 2768
		while i < #self.boxes do -- 2768
			do -- 2768
				local b = self.boxes[i + 1] -- 2769
				if b.passable or b.broken or b.hidden or b.soft then -- 2770
					goto __continue407 -- 2770
				end -- 2770
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2771
					goto __continue407 -- 2772
				end -- 2772
				local rise = b.y1 - a.y -- 2774
				if rise > 0 and rise <= LEDGE_RISE then -- 2775
					return true -- 2776
				end -- 2776
			end -- 2776
			::__continue407:: -- 2776
			i = i + 1 -- 2768
		end -- 2768
	end -- 2768
	return false -- 2779
end -- 2763
function Play.prototype.stepPlayer(self, a, dt, input) -- 2782
	a.depthSpeed = 0 -- 2783
	if not a.alive then -- 2784
		return -- 2785
	end -- 2785
	local isChild = self.childMode -- 2787
	local lowArch = isChild and self:needsCrouch(a) -- 2789
	if self:storyLocked() then -- 2791
		a.vx = 0 -- 2792
		a.crouch = isChild and lowArch -- 2793
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2794
		self.coyoteT = 0 -- 2795
		self.jumpBufT = 0 -- 2796
		self.playerJumped = false -- 2797
		self.jumpCutActive = false -- 2798
		self:fallY(a, dt) -- 2799
		return -- 2800
	end -- 2800
	if not isChild and self.escort.state == "calming" then -- 2803
		a.crouch = false -- 2804
		a.h = SOLDIER_H -- 2805
		a.vx = 0 -- 2806
		self.coyoteT = 0 -- 2807
		self.jumpBufT = 0 -- 2808
		self.playerJumped = false -- 2809
		self.jumpCutActive = false -- 2810
		self:fallY(a, dt) -- 2811
		return -- 2812
	end -- 2812
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2814
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2815
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2816
	local nearCover = not isChild and self:nearCover(a) -- 2817
	a.covered = nearCover and input.cover.held -- 2818
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2820
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2821
	if a.onGround then -- 2824
		self.coyoteT = 0.09 -- 2825
		self.playerJumped = false -- 2826
		self.jumpCutActive = false -- 2827
	else -- 2827
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2829
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2830
			self.jumpCutActive = true -- 2831
		end -- 2831
	end -- 2831
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2834
		self.jumpBufT = 0 -- 2835
	elseif input.jump.pressed then -- 2836
		self.jumpBufT = 0.1 -- 2837
		self.bufferedJumpReleased = input.jump.released -- 2838
	else -- 2838
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2840
		if self.jumpBufT > 0 and input.jump.released then -- 2841
			self.bufferedJumpReleased = true -- 2841
		end -- 2841
	end -- 2841
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2846
		a.rollT = 0 -- 2846
	end -- 2846
	if a.rollT > 0 then -- 2847
		if a.rollT <= 0.075 then -- 2848
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 2849
				a.rollT = 0 -- 2850
				self.jumpBufT = 0 -- 2851
				self:shoot(a) -- 2852
				return -- 2853
			end -- 2853
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2855
				a.rollT = 0 -- 2856
				a.vy = SOLDIER_JUMP -- 2857
				a.onGround = false -- 2858
				self.coyoteT = 0 -- 2859
				self.jumpBufT = 0 -- 2860
				self.playerJumped = true -- 2861
				self.jumpCutActive = self.bufferedJumpReleased -- 2862
				self:flashSet("翻上去", 0.3) -- 2863
				return -- 2864
			end -- 2864
		end -- 2864
		local rollStep = math.min(dt, a.rollT) -- 2867
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2868
		local curveMul = 1.28 - 0.56 * progress -- 2869
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2870
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2871
		a.vx = a.facing * rollSpd * curveMul -- 2872
		self:slideX(a, a.vx * rollStep) -- 2873
		self:clampGateIdleBarrier(a) -- 2874
		self:fallY(a, dt, true) -- 2875
		if a.rollT <= 0 then -- 2876
			self:flashSet("翻滚结束", 0.5) -- 2877
		end -- 2877
		return -- 2879
	end -- 2879
	if not isChild and self.jumpBufT > 0 then -- 2882
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2883
		local vault = self:nearLowLedge(a, facing) -- 2884
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2885
		if canVault then -- 2886
			a.facing = facing -- 2887
			self.jumpBufT = 0 -- 2888
			a.vy = SOLDIER_JUMP -- 2889
			a.onGround = false -- 2890
			self.coyoteT = 0 -- 2891
			self.playerJumped = true -- 2892
			self.jumpCutActive = self.bufferedJumpReleased -- 2893
			self:flashSet("翻上去", 0.3) -- 2894
			return -- 2895
		end -- 2895
		if a.onGround then -- 2897
			a.facing = facing -- 2898
			self.jumpBufT = 0 -- 2899
			a.rollT = ROLL_TIME -- 2900
			self:flashSet("翻滚", 0.3) -- 2901
			return -- 2902
		end -- 2902
	end -- 2902
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2906
	if isChild then -- 2907
		if input.cover.held then -- 2908
			speed = CHILD_SLOW -- 2909
		end -- 2909
		if a.crouch then -- 2911
			speed = CHILD_SLOW -- 2912
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2913
			speed = CHILD_SPEED * 1.22 -- 2916
		end -- 2916
	else -- 2916
		if self:isEscortRoom() then -- 2919
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2920
		end -- 2920
		if a.covered then -- 2922
			speed = speed * 0.45 -- 2923
		end -- 2923
	end -- 2923
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2928
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2929
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2931
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2932
	if dir ~= 0 then -- 2933
		a.facing = dir > 0 and 1 or -1 -- 2934
	end -- 2934
	local targetVx = dir * speed * diagonal -- 2937
	if handsBusy then -- 2938
		a.vx = 0 -- 2939
	elseif dir ~= 0 then -- 2940
		local reversing = a.vx * targetVx < -1 -- 2941
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2942
		local maxStep = speed / rampTime * dt -- 2943
		local diffVx = targetVx - a.vx -- 2944
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2945
	else -- 2945
		local stopTime = a.onGround and 0.04 or 0.08 -- 2947
		local maxDecel = speed / stopTime * dt -- 2948
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2949
	end -- 2949
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2953
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2954
		a.vy = CHILD_JUMP -- 2955
		a.onGround = false -- 2956
		self.coyoteT = 0 -- 2957
		self.jumpBufT = 0 -- 2958
		self.playerJumped = true -- 2959
		self.jumpCutActive = self.bufferedJumpReleased -- 2960
		self:flashSet("跳", 0.25) -- 2961
	end -- 2961
	local previousDepth = a.depth -- 2965
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2966
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2967
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2968
	self:slideX(a, a.vx * dt) -- 2969
	self:clampGateIdleBarrier(a) -- 2970
	self:fallY(a, dt, true) -- 2971
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 2974
		self:shoot(a) -- 2975
	end -- 2975
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2978
	local ____temp_117 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2979
	if ____temp_117 then -- 2979
		local ____opt_115 = self.room.campaign -- 2980
		____temp_117 = (____opt_115 and ____opt_115.reloadPuzzle) == true -- 2979
	end -- 2979
	if ____temp_117 and wantManualReload then -- 2979
		input.uiRightPressed = false -- 2981
		self:beginReload() -- 2982
	end -- 2982
end -- 2782
function Play.prototype.clampGateIdleBarrier(self, a) -- 2987
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 2988
		local houseLimit = self.ox + 615 -- 2989
		if a.x > houseLimit then -- 2990
			a.x = houseLimit -- 2991
			a.vx = math.min(0, a.vx) -- 2992
		end -- 2992
		return -- 2994
	end -- 2994
	local ____opt_118 = self.room.story -- 2996
	local g = ____opt_118 and ____opt_118.gate -- 2996
	if g == nil or self.phase ~= "gate-idle" then -- 2997
		return -- 2998
	end -- 2998
	local limitX = g.doorX - 40 -- 3000
	if a.x > limitX then -- 3001
		a.x = limitX -- 3002
		a.vx = math.min(0, a.vx) -- 3003
		if self.gateBarrierFlashCd <= 0 then -- 3004
			self.gateBarrierFlashCd = 150 -- 3005
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3006
		end -- 3006
	end -- 3006
end -- 2987
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3012
	if probeDepth == nil then -- 3012
		probeDepth = a.depth -- 3012
	end -- 3012
	if dir == 0 or self.room.depth == nil then -- 3013
		return nil -- 3014
	end -- 3014
	local half = a.w / 2 -- 3016
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3017
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3018
	do -- 3018
		local i = 0 -- 3019
		while i < #self.boxes do -- 3019
			do -- 3019
				local b = self.boxes[i + 1] -- 3020
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3021
					goto __continue454 -- 3022
				end -- 3022
				if b.y1 - a.y <= 46 then -- 3024
					goto __continue454 -- 3025
				end -- 3025
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3027
					goto __continue454 -- 3028
				end -- 3028
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3030
					goto __continue454 -- 3031
				end -- 3031
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3033
					goto __continue454 -- 3034
				end -- 3034
				return b -- 3036
			end -- 3036
			::__continue454:: -- 3036
			i = i + 1 -- 3019
		end -- 3019
	end -- 3019
	return nil -- 3038
end -- 3012
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3042
	local road = self.room.depth -- 3043
	if road == nil or blocker.depth == nil then -- 3044
		return nil -- 3045
	end -- 3045
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3047
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3048
	local canFront = frontLane >= road.min -- 3049
	local canBack = backLane <= road.max -- 3050
	if not canFront and not canBack then -- 3051
		return nil -- 3052
	end -- 3052
	if canFront and canBack then -- 3054
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3055
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3056
		return frontCost <= backCost and frontLane or backLane -- 3057
	end -- 3057
	return canFront and frontLane or backLane -- 3059
end -- 3042
function Play.prototype.stepPartner(self, p, dt) -- 3063
	local a = self.partner -- 3064
	if not a.alive then -- 3065
		return -- 3066
	end -- 3066
	a.crouch = false -- 3068
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3069
	a.vx = 0 -- 3070
	a.depthSpeed = 0 -- 3071
	self:fallY(a, dt) -- 3072
end -- 3063
function Play.prototype.stepEscort(self, dt, input) -- 3079
	local a = self.partner -- 3080
	a.depthSpeed = 0 -- 3081
	if not a.alive then -- 3082
		return -- 3083
	end -- 3083
	if self.room.key == "gatepath" then -- 3085
		if self.carryOn then -- 3087
			return -- 3088
		end -- 3088
		local p = self.player -- 3091
		a.depth = p.depth -- 3092
		a.facing = p.facing -- 3093
		a.crouch = false -- 3094
		a.h = CHILD_H -- 3095
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3096
		a.y = p.y -- 3097
		a.vy = 0 -- 3098
		a.vx = p.vx -- 3099
		a.onGround = p.onGround -- 3100
		return -- 3101
	end -- 3101
	if not self:escortOn() then -- 3103
		a.vx = 0 -- 3104
		self:fallY(a, dt) -- 3105
		return -- 3106
	end -- 3106
	local p = self.player -- 3108
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3109
	local hadKnock1 = self.escort.knock1 -- 3110
	local hadKnock2 = self.escort.knock2 -- 3111
	self.calmConsumed = self.escort:update( -- 3112
		input, -- 3112
		p.x, -- 3112
		p.facing, -- 3112
		a.x, -- 3112
		dist -- 3112
	) -- 3112
	if not hadKnock1 and self.escort.knock1 then -- 3114
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3115
	end -- 3115
	if not hadKnock2 and self.escort.knock2 then -- 3117
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3118
	end -- 3118
	a.crouch = self.escort.crouchPose -- 3120
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3121
	local dir = self.escort:moveDir(a.x) -- 3122
	local ____temp_120 -- 3123
	if not self.escort.stopped and dir ~= 0 then -- 3123
		____temp_120 = self:findBlockingHighBox(a, dir) -- 3123
	else -- 3123
		____temp_120 = nil -- 3123
	end -- 3123
	local blocker = ____temp_120 -- 3123
	if not self.escort.stopped then -- 3124
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 3125
		if blocker ~= nil then -- 3126
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 3127
			if bypass ~= nil then -- 3128
				targetDepth = bypass -- 3129
			end -- 3129
		elseif dir ~= 0 then -- 3131
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 3133
			if aheadPreferred ~= nil then -- 3134
				targetDepth = a.depth -- 3135
			end -- 3135
		end -- 3135
		local previousDepth = a.depth -- 3138
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3139
		local distance = math.max( -- 3140
			-travel, -- 3140
			math.min(travel, targetDepth - previousDepth) -- 3140
		) -- 3140
		self:slideDepth(a, distance) -- 3141
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3142
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 3143
			a.vy = CHILD_JUMP -- 3144
			a.onGround = false -- 3145
		end -- 3145
	end -- 3145
	a.vx = dir * CHILD_SPEED -- 3148
	if dir ~= 0 then -- 3149
		a.facing = dir -- 3150
		local before = a.x -- 3151
		self:slideX(a, dir * CHILD_SPEED * dt) -- 3152
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 3154
			a.vy = CHILD_JUMP -- 3155
			a.onGround = false -- 3156
		end -- 3156
	end -- 3156
	self:fallY(a, dt) -- 3159
end -- 3079
function Play.prototype.escortOn(self) -- 3163
	if self.room.key == "tutorial" then -- 3164
		return not self.childMode -- 3165
	end -- 3165
	if self.room.key == "checkpoint" then -- 3167
		return true -- 3168
	end -- 3168
	if self.room.key == "gatepath" then -- 3170
		return true -- 3171
	end -- 3171
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3173
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3174
	end -- 3174
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3176
		return true -- 3178
	end -- 3178
	return self.room.key == "street" -- 3180
end -- 3163
function Play.prototype.storyLocked(self) -- 3184
	if self.caughtT > 0 then -- 3185
		return true -- 3186
	end -- 3186
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3188
		return true -- 3190
	end -- 3190
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3192
		return true -- 3193
	end -- 3193
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3195
		return true -- 3196
	end -- 3196
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3198
		return true -- 3199
	end -- 3199
	if self.craftBench.active then -- 3202
		return true -- 3203
	end -- 3203
	return false -- 3205
end -- 3184
function Play.prototype.swapToChild(self, x) -- 3209
	local tmp = self.player -- 3210
	self.player = self.partner -- 3211
	self.partner = tmp -- 3212
	self.childMode = true -- 3213
	self.player.alive = true -- 3214
	self.player.x = self.ox + x -- 3215
	self.player.y = 0 -- 3216
	self.player.depth = 0 -- 3217
	self.player.depthSpeed = 0 -- 3218
	self.player.vy = 0 -- 3219
	self.player.vx = 0 -- 3220
	self.player.onGround = true -- 3221
	self.player.crouch = false -- 3222
	self.player.h = CHILD_H -- 3223
	self.player.facing = 1 -- 3224
	self.player.rollT = 0 -- 3225
	self.coyoteT = 0 -- 3226
	self.jumpBufT = 0 -- 3227
	self.playerJumped = false -- 3228
	self.jumpCutActive = false -- 3229
	self.partner.alive = true -- 3230
	self.cam.x = self.player.x -- 3231
end -- 3209
function Play.prototype.swapToSoldier(self, x, childX) -- 3235
	local tmp = self.player -- 3236
	self.player = self.partner -- 3237
	self.partner = tmp -- 3238
	self.childMode = false -- 3239
	self.player.alive = true -- 3240
	self.player.x = self.ox + x -- 3241
	self.player.y = 0 -- 3242
	self.player.depth = 0 -- 3243
	self.player.depthSpeed = 0 -- 3244
	self.player.vy = 0 -- 3245
	self.player.vx = 0 -- 3246
	self.player.onGround = true -- 3247
	self.player.crouch = false -- 3248
	self.player.h = SOLDIER_H -- 3249
	self.player.facing = 1 -- 3250
	self.player.rollT = 0 -- 3251
	self.coyoteT = 0 -- 3252
	self.jumpBufT = 0 -- 3253
	self.playerJumped = false -- 3254
	self.jumpCutActive = false -- 3255
	self.partner.alive = true -- 3256
	self.partner.x = self.ox + childX -- 3257
	self.partner.y = 0 -- 3258
	self.partner.depth = 0 -- 3259
	self.partner.depthSpeed = 0 -- 3260
	self.partner.vx = 0 -- 3261
	self.partner.vy = 0 -- 3262
	self.partner.onGround = true -- 3263
	self.partner.crouch = true -- 3264
	self.partner.h = CHILD_CROUCH_H -- 3265
	self.cam.x = self.player.x -- 3266
end -- 3235
function Play.prototype.stepStory(self, dt, input) -- 3270
	if self.room.key == "city_night" then -- 3271
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3272
			self:stepGate(dt, input) -- 3273
		else -- 3273
			self:stepPrologue(dt, input) -- 3275
		end -- 3275
		return -- 3277
	end -- 3277
	if self.room.key == "prologue" then -- 3279
		self:stepPrologue(dt, input) -- 3280
	elseif self.room.key == "street" then -- 3281
		self:stepStreet(dt, input) -- 3282
	elseif self.room.key == "gate" then -- 3283
		self:stepGate(dt, input) -- 3284
	elseif self.room.key == "gatepath" then -- 3285
		self:stepGatePath() -- 3286
	elseif self.room.key == "tower" then -- 3287
		self:stepTower(dt, input) -- 3288
	elseif self.room.key == "museum" then -- 3289
		self:stepMuseum(dt, input) -- 3290
	end -- 3290
end -- 3270
function Play.prototype.canPersistProgress(self) -- 3296
	return not self.isCampaign and self.run.source == "official" -- 3297
end -- 3296
function Play.prototype.wellWindow(self) -- 3301
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3302
end -- 3301
function Play.prototype.nearWell(self) -- 3307
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3308
end -- 3307
function Play.prototype.pickWell(self) -- 3316
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3317
		return false -- 3318
	end -- 3318
	self.phase = "prologue-well" -- 3320
	self.phaseTick = 0 -- 3321
	self.wellOpen = false -- 3322
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3323
	self:log("旧井拾取") -- 3324
	return true -- 3325
end -- 3316
function Play.prototype.stepPrologue(self, dt, input) -- 3328
	local child = self.partner -- 3329
	if self.museumReturn then -- 3330
		self.museumReturn = false -- 3332
		self.phase = "prologue-wait" -- 3333
		self.phaseTick = 0 -- 3334
		self.player.x = self.ox + 260 -- 3335
		self.player.y = 0 -- 3336
		self.player.depth = 0 -- 3337
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3338
	end -- 3338
	if self.phase == "prologue-wake" then -- 3341
		self.introTick = self.introTick + 1 -- 3342
		if self.introTick == 60 then -- 3343
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3344
		end -- 3344
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3346
			self.phase = "prologue-shadow" -- 3347
			self.introTick = 0 -- 3348
			self:flashSet("门缝里两道影子", 1.2) -- 3349
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3350
		end -- 3350
		return -- 3352
	end -- 3352
	if self.phase == "prologue-shadow" then -- 3354
		self.introTick = self.introTick + 1 -- 3355
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3356
			self.phase = "prologue-escape" -- 3358
			self.introTick = 0 -- 3359
			self.escapeRemaining = self.escapeDuration -- 3360
			self.escapeRetryCount = 0 -- 3361
			self:swapToChild(100) -- 3362
			self:flashSet( -- 3363
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3363
				1.6 -- 3363
			) -- 3363
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3364
		end -- 3364
		return -- 3368
	end -- 3368
	if self.phase == "prologue-escape" then -- 3370
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3371
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3372
			self.phase = "prologue-hide" -- 3374
			self.introTick = 0 -- 3375
			self.player.vx = 0 -- 3376
			self.player.crouch = true -- 3377
			self.player.h = CHILD_CROUCH_H -- 3378
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3379
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3380
			return -- 3384
		end -- 3384
		if self.escapeRemaining <= 0 then -- 3386
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3388
			self.player.x = self.ox + 100 -- 3389
			self.player.y = 0 -- 3390
			self.player.depth = 0 -- 3391
			self.player.vx = 0 -- 3392
			self.player.vy = 0 -- 3393
			self.escapeRemaining = self.escapeDuration -- 3394
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3395
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3396
			return -- 3397
		end -- 3397
		return -- 3399
	end -- 3399
	if self.phase == "prologue-hide" then -- 3401
		self.introTick = self.introTick + 1 -- 3402
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3403
			self.phase = "prologue-wait" -- 3405
			self.phaseTick = 0 -- 3406
			self.introTick = 0 -- 3407
			self:swapToSoldier(260, 300) -- 3408
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3409
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3410
		end -- 3410
		return -- 3412
	end -- 3412
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3415
	if self.phase == "prologue-wait" then -- 3416
		child.crouch = true -- 3417
		child.h = CHILD_CROUCH_H -- 3418
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3419
			self:pickWell() -- 3420
			return -- 3421
		end -- 3421
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3424
			self.archive.museumPhase = "well_reflect" -- 3426
			self.archiveDirty = true -- 3427
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3428
			return -- 3429
		end -- 3429
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3431
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3433
		if near and input.interact.pressed then -- 3434
			self.phase = "prologue-give" -- 3435
			self.phaseTick = 0 -- 3436
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3437
		end -- 3437
		return -- 3439
	end -- 3439
	if self.phase == "prologue-well" then -- 3441
		self.phaseTick = self.phaseTick + 1 -- 3443
		if self.phaseTick == 12 then -- 3444
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3445
		elseif self.phaseTick >= 30 then -- 3446
			self.phase = "prologue-wait" -- 3447
			self.phaseTick = 0 -- 3448
			self.wellTaken = true -- 3449
			self.wellOpen = false -- 3450
			self.run.archive.artifactOwned = true -- 3451
			self.archiveDirty = true -- 3452
			self:emit("artifactFound", { -- 3453
				x = self.ox + self.wellX, -- 3454
				y = 0, -- 3454
				room = "prologue", -- 3454
				once = true, -- 3454
				source = self.run.source -- 3455
			}) -- 3455
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3457
			self:log("井底取到时间穿梭器") -- 3458
		end -- 3458
		return -- 3460
	end -- 3460
	if self.phase == "prologue-give" then -- 3462
		self.phaseTick = self.phaseTick + 1 -- 3463
		if self.phaseTick == 36 then -- 3464
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3465
		elseif self.phaseTick == 108 then -- 3466
			self:flashSet("托孤字条折进红布袋", 1) -- 3467
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3468
			self.phase = "prologue-follow" -- 3469
			self.phaseTick = 0 -- 3470
			child.crouch = false -- 3471
			child.h = CHILD_H -- 3472
			self:flashSet("她跟上了", 1.2) -- 3473
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3474
		end -- 3474
		return -- 3476
	end -- 3476
	if self.room.key == "city_night" then -- 3479
		if self.player.x >= self.ox + 660 then -- 3480
			self.phase = "city-explore" -- 3481
			self.phaseTick = 0 -- 3482
			self.run.joined = true -- 3483
			self.hp = self.maxHp -- 3484
			self.checkpoint = 660 -- 3485
			self.sessionDirty = true -- 3486
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3487
		end -- 3487
		return -- 3489
	end -- 3489
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3491
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3492
		self:requestRoom(next, "序章跟到门口") -- 3493
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3494
	end -- 3494
end -- 3328
function Play.prototype.stepCityNight(self, dt, input) -- 3499
	local p = self.player -- 3500
	if self.reloadT > 0 then -- 3501
		self.reloadT = self.reloadT - 1 -- 3502
	end -- 3502
	if self.bracedShield ~= nil then -- 3504
		self.bracedShield.x = p.x + p.facing * 26 -- 3505
		self.bracedShield.y = p.y -- 3506
		local shBox = __TS__ArrayFind( -- 3507
			self.boxes, -- 3507
			function(____, b) return b.id == "braced_shield" end -- 3507
		) -- 3507
		if shBox ~= nil then -- 3508
			shBox.x0 = self.bracedShield.x - 15 -- 3509
			shBox.x1 = self.bracedShield.x + 15 -- 3510
			shBox.y0 = self.bracedShield.y -- 3511
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3512
		end -- 3512
	end -- 3512
	local i = 0 -- 3516
	do -- 3516
		i = 0 -- 3517
		while i < #self.pickups do -- 3517
			do -- 3517
				local pk = self.pickups[i + 1] -- 3518
				if self.run.taken[pk.id] == true then -- 3519
					goto __continue543 -- 3520
				end -- 3520
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3522
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3523
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3524
					goto __continue543 -- 3525
				end -- 3525
				if self:addItem(pk.kind) then -- 3527
					self.run.taken[pk.id] = true -- 3528
					self:flashSet("拾取 " .. pk.label, 1) -- 3529
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3530
				end -- 3530
			end -- 3530
			::__continue543:: -- 3530
			i = i + 1 -- 3517
		end -- 3517
	end -- 3517
	self.calmConsumed = false -- 3534
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3535
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3537
		local hadK1 = self.escort.knock1 -- 3538
		local hadK2 = self.escort.knock2 -- 3539
		self.calmConsumed = self.escort:update( -- 3540
			input, -- 3540
			p.x, -- 3540
			p.facing, -- 3540
			self.partner.x, -- 3540
			dist -- 3540
		) -- 3540
		if not hadK1 and self.escort.knock1 then -- 3541
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3542
		end -- 3542
		if not hadK2 and self.escort.knock2 then -- 3544
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3545
		end -- 3545
		self.partner.crouch = self.escort.crouchPose -- 3547
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3548
	end -- 3548
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3551
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3552
		local b = self:nearbyCampaignMechanism() -- 3553
		if b ~= nil then -- 3554
			self:useInteract(b) -- 3555
		else -- 3555
			self:useTacticalItem() -- 3557
		end -- 3557
	end -- 3557
	self:stepCampaignCart(dt, input) -- 3560
	local prevZone = self.cityZone -- 3563
	if p.x >= 5340 then -- 3564
		self.cityZone = 3 -- 3565
	elseif p.x >= 2740 then -- 3566
		self.cityZone = 2 -- 3567
	elseif p.x >= 940 then -- 3568
		self.cityZone = 1 -- 3569
	else -- 3569
		self.cityZone = 0 -- 3571
	end -- 3571
	if self.cityZone ~= prevZone then -- 3573
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3574
			self.checkpoint = 980 -- 3575
			self.sessionDirty = true -- 3576
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3577
			self.checkpoint = 2780 -- 3578
			self.sessionDirty = true -- 3579
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3580
			self.checkpoint = 5520 -- 3581
			self.sessionDirty = true -- 3582
		end -- 3582
	end -- 3582
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3585
		self.checkpoint = 3940 -- 3586
		self.sessionDirty = true -- 3587
	end -- 3587
	if p.x >= 5540 then -- 3591
		self.phase = "gate-idle" -- 3592
		self.phaseTick = 0 -- 3593
		self.gateTick = 0 -- 3594
		self.gateSpawned = 0 -- 3595
		self.enemies = {} -- 3596
		self.hp = self.maxHp -- 3597
		self.checkpoint = 5540 -- 3598
		self.sessionDirty = true -- 3599
		self.escort.fear = 0 -- 3600
		self.escort.state = "follow" -- 3601
		self.partner.crouch = false -- 3602
		self.partner.h = CHILD_H -- 3603
		if self.partner.x < 5460 then -- 3604
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3605
		end -- 3605
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3607
	end -- 3607
end -- 3499
function Play.prototype.stepStreet(self, dt, input) -- 3612
	local p = self.player -- 3613
	local c = self.partner -- 3614
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3615
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3616
		self:requestRoom(next, "两人都到街尾") -- 3617
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3618
	end -- 3618
end -- 3612
function Play.prototype.spawnGateWave(self) -- 3622
	local ____self_121, ____gateSpawned_122 = self, "gateSpawned" -- 3623
	local ____self_gateSpawned_123 = ____self_121[____gateSpawned_122] -- 3623
	____self_121[____gateSpawned_122] = ____self_gateSpawned_123 + 1 -- 3623
	local idx = ____self_gateSpawned_123 -- 3623
	local ____opt_124 = self.room.story -- 3624
	local g = ____opt_124 and ____opt_124.gate -- 3624
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3625
	local enemy = { -- 3626
		x = baseSpawnX + idx * 62, -- 3627
		y = 0, -- 3627
		w = 26, -- 3627
		h = 84, -- 3627
		alive = true, -- 3628
		hitT = 0, -- 3628
		warnT = 0, -- 3628
		fireCd = 90 + idx * 45 -- 3628
	} -- 3628
	local ____self_enemies_126 = self.enemies -- 3630
	____self_enemies_126[#____self_enemies_126 + 1] = enemy -- 3630
	return enemy -- 3631
end -- 3622
function Play.prototype.restoreGateSession(self, s) -- 3635
	local ____opt_127 = self.room.story -- 3636
	local g = ____opt_127 and ____opt_127.gate -- 3636
	if g == nil then -- 3637
		return -- 3637
	end -- 3637
	self.gateFailCount = s.gateFailCount or 0 -- 3638
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3639
		return -- 3639
	end -- 3639
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3640
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3641
	self.gateRestartArmed = not self.gateNeedConfirm -- 3642
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3643
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3644
			local px = math.max( -- 3645
				self.room.minX + self.partner.w / 2, -- 3645
				math.min(g.waitX, s.partnerX) -- 3645
			) -- 3645
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3646
		end -- 3646
		return -- 3648
	end -- 3648
	self.partner.x = g.waitX -- 3650
	if s.phase ~= "gate-hold" then -- 3651
		return -- 3651
	end -- 3651
	self.phase = "gate-hold" -- 3652
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3653
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3654
		local ____opt_129 = s.gateEnemies -- 3655
		local saved = ____opt_129 and ____opt_129[self.gateSpawned + 1] -- 3655
		local enemy = self:spawnGateWave() -- 3656
		if saved ~= nil then -- 3658
			enemy.x = math.max( -- 3659
				self.room.minX, -- 3659
				math.min(self.room.maxX, saved.x) -- 3659
			) -- 3659
			enemy.alive = saved.alive -- 3660
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3661
			enemy.fireCd = saved.fireCd -- 3662
		end -- 3662
	end -- 3662
end -- 3635
function Play.prototype.stepGate(self, dt, input) -- 3668
	local ____temp_131 -- 3669
	if self.room.story == nil then -- 3669
		____temp_131 = nil -- 3669
	else -- 3669
		____temp_131 = self.room.story.gate -- 3669
	end -- 3669
	local g = ____temp_131 -- 3669
	if g == nil then -- 3670
		return -- 3671
	end -- 3671
	local p = self.player -- 3673
	if self.gateBarrierFlashCd > 0 then -- 3674
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3675
	end -- 3675
	if self.phase == "gate-idle" then -- 3677
		local a = self.partner -- 3679
		local gap = g.waitX - a.x -- 3680
		if math.abs(gap) > 3 then -- 3681
			a.facing = gap > 0 and 1 or -1 -- 3682
			a.vx = a.facing * CHILD_SPEED -- 3683
			local beforeX = a.x -- 3684
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3685
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3686
				a.vy = CHILD_JUMP -- 3687
				a.onGround = false -- 3688
			end -- 3688
			self:fallY(a, dt) -- 3690
		else -- 3690
			a.vx = 0 -- 3692
			a.x = g.waitX -- 3693
		end -- 3693
		local nearWinch = self:isNearGateWinchZone(p) -- 3696
		local atWinch = self:isAtGateWinch(p) -- 3697
		local atWait = self:isGatePartnerReady() -- 3698
		local function snapWinchIfNeeded() -- 3699
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3700
				local winchLeft = g.winchX - 78 -- 3701
				local winchRight = g.winchX - 18 -- 3702
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3703
				self:placeActorSafely(p, snapX, 0, 0) -- 3704
			end -- 3704
		end -- 3699
		if self.gateNeedConfirm then -- 3707
			if not input.interact.held then -- 3710
				self.gateRestartArmed = true -- 3711
			end -- 3711
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3713
				snapWinchIfNeeded() -- 3714
				self.gateNeedConfirm = false -- 3715
				self.gateRestartArmed = true -- 3716
				self.phase = "gate-hold" -- 3717
				self.gateTick = 0 -- 3718
				self.gateSpawned = 0 -- 3719
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3720
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3721
			end -- 3721
			return -- 3723
		end -- 3723
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3725
			snapWinchIfNeeded() -- 3726
			self.phase = "gate-hold" -- 3727
			self.gateTick = 0 -- 3728
			self.gateSpawned = 0 -- 3729
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3730
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3731
		end -- 3731
		return -- 3733
	end -- 3733
	if self.phase == "gate-hold" then -- 3735
		self.gateTick = self.gateTick + 1 -- 3736
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3738
			local idx = self.gateSpawned -- 3739
			self:spawnGateWave() -- 3740
			self:flashSet( -- 3741
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3741
				0.9 -- 3741
			) -- 3741
		end -- 3741
		if self.gateTick == 900 then -- 3743
			self:flashSet("棚布落下", 1) -- 3744
		elseif self.gateTick == 2100 then -- 3745
			self:flashSet("门底透进冷光了", 1) -- 3746
		end -- 3746
		if self.gateTick >= g.holdTicks then -- 3748
			self:captureGateBlood() -- 3751
			self.phase = "gate-send" -- 3752
			self.phaseTick = 0 -- 3753
			self.enemies = {} -- 3755
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3756
		end -- 3756
		return -- 3758
	end -- 3758
	if self.phase == "gate-send" then -- 3760
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3761
		if near and input.interact.pressed then -- 3762
			self:commitRoute() -- 3765
			self:swapToChild(g.doorX + 30) -- 3766
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3767
			self.phaseTick = 0 -- 3768
			self.countTick = 0 -- 3769
			self.gateCountDoneEmitted = false -- 3770
			self.countArmed = false -- 3772
			self.countPrevMove = input.moveX -- 3773
			self:flashSet("门开了 · 送她出去", 1.8) -- 3774
		end -- 3774
		return -- 3776
	end -- 3776
	if self.phase == "gate-farewell" then -- 3778
		self.phaseTick = self.phaseTick + 1 -- 3779
		self.countPrevMove = input.moveX -- 3780
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3781
			self.phase = "gate-count" -- 3782
			self.phaseTick = 0 -- 3783
			self.countTick = 0 -- 3784
			self.gateCountDoneEmitted = false -- 3785
			self.countArmed = false -- 3786
		end -- 3786
		return -- 3788
	end -- 3788
	if self.phase == "gate-count" then -- 3790
		self.countTick = self.countTick + 1 -- 3791
		if self.countTick == 360 then -- 3792
			self:flashSet("门关上", 0.9) -- 3793
		end -- 3793
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3795
			self.gateCountDoneEmitted = true -- 3796
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3797
			if self.storyRoute == "soldier" then -- 3801
				self.phase = "gate-wait" -- 3803
				self.phaseTick = 0 -- 3804
				self.knocks = 1 -- 3805
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3806
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3808
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3809
			else -- 3809
				self:flashSet("数到二十", 2.2) -- 3811
			end -- 3811
		end -- 3811
		local prevMove = self.countPrevMove -- 3816
		self.countPrevMove = input.moveX -- 3817
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3818
			if prevMove <= 0 and input.moveX > 0 then -- 3819
				self.countArmed = true -- 3820
			end -- 3820
			if self.countArmed and input.moveX > 0 then -- 3822
				self.phase = "gate-walk" -- 3823
				self.phaseTick = 0 -- 3824
				self:flashSet("她迈出第一步", 1.4) -- 3825
				self:emit("storyExit", { -- 3826
					route = "child", -- 3826
					via = "walk", -- 3826
					countTick = self.countTick, -- 3826
					hp = self.hp, -- 3826
					maxHp = self.maxHp -- 3826
				}) -- 3826
			end -- 3826
		end -- 3826
		return -- 3829
	end -- 3829
	if self.phase == "gate-wait" then -- 3831
		self.phaseTick = self.phaseTick + 1 -- 3833
		if self.phaseTick == 12 then -- 3834
			self.knocks = 2 -- 3835
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3836
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3837
		end -- 3837
		local held = input.interact.held or self.intentGateReunionHold -- 3839
		if not held then -- 3840
			if self.handTicks > 0 then -- 3841
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3842
			end -- 3842
			self.handTicks = 0 -- 3844
			self.handArmed = true -- 3845
			return -- 3846
		end -- 3846
		if self.handArmed then -- 3848
			self.handTicks = self.handTicks + 1 -- 3849
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3850
				self.intentGateReunionHold = false -- 3851
				self.phase = "gate-hand" -- 3852
				self.phaseTick = 0 -- 3853
				self.handDone = true -- 3854
				self.tied = true -- 3855
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3856
				if not self.lineSaid then -- 3857
					self.lineSaid = true -- 3858
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3859
				end -- 3859
				self:flashSet("我们走吧。", 3) -- 3861
			end -- 3861
		end -- 3861
		return -- 3864
	end -- 3864
	if self.phase == "gate-hand" then -- 3866
		self.phaseTick = self.phaseTick + 1 -- 3868
		if self.phaseTick == 30 then -- 3869
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3870
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3871
			self:emit("storyExit", { -- 3872
				route = "soldier", -- 3872
				via = "hand", -- 3872
				handTicks = self.handTicks, -- 3872
				hp = self.hp, -- 3872
				maxHp = self.maxHp -- 3872
			}) -- 3872
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 3873
			self:requestRoom(nextMale, "牵手同行") -- 3874
		end -- 3874
		return -- 3876
	end -- 3876
	if self.phase == "gate-walk" then -- 3879
		if self.player.x >= g.exitX then -- 3880
			self:requestRoom("outside", "走出城门") -- 3881
			self:flashSet("出城门 · 城外", 1.4) -- 3882
		end -- 3882
	end -- 3882
end -- 3668
function Play.prototype.captureGateBlood(self) -- 3891
	self.hpAtGate = self.hp -- 3892
	self.maxHpAtGate = self.maxHp -- 3893
end -- 3891
function Play.prototype.commitRoute(self) -- 3900
	if self.storySettled then -- 3901
		return -- 3902
	end -- 3902
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3904
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3905
	self.hpAtGate = hp -- 3906
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3907
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3908
	self.storySettled = true -- 3909
	self.sessionDirty = true -- 3910
	self:emit("storyRouteLocked", { -- 3911
		route = self.storyRoute, -- 3912
		hp = self.hp, -- 3912
		maxHp = self.maxHp, -- 3912
		hpAtGate = self.hpAtGate, -- 3913
		maxHpAtGate = self.maxHpAtGate -- 3913
	}) -- 3913
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3915
end -- 3900
function Play.prototype.syncStory(self) -- 3919
	local s = self.run.story -- 3920
	if s == nil then -- 3921
		return -- 3922
	end -- 3922
	s.hp = self.hp -- 3924
	s.maxHp = self.maxHp -- 3925
	s.route = self.storyRoute -- 3926
	s.settled = self.storySettled -- 3927
	s.hpAtGate = self.hpAtGate -- 3928
	s.maxHpAtGate = self.maxHpAtGate -- 3929
	s.handDone = self.handDone -- 3930
	s.lineSaid = self.lineSaid -- 3931
	s.tied = self.tied -- 3932
	s.carry = self.carryOn -- 3933
	s.museumReturn = self.museumReturn -- 3934
	s.escortDone = self.escortDone -- 3935
	s.craftedWeapon = self.run.story.craftedWeapon -- 3936
	s.equippedWeapon = self.equippedWeapon -- 3937
	s.ending = self.run.story.ending -- 3938
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 3939
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3940
			s.phase = self.phase -- 3943
			s.phaseTick = self.phaseTick -- 3944
		end -- 3944
	end -- 3944
	if self:isGateLike() then -- 3947
		s.countTick = self.countTick -- 3948
		s.handTicks = self.handTicks -- 3949
	end -- 3949
	if self.room.key == "prologue" then -- 3951
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3953
			s.phase = self.phase -- 3954
			s.phaseTick = self.phaseTick -- 3955
		end -- 3955
	end -- 3955
	if self.room.key == "tower" then -- 3958
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3960
			s.phase = self.phase -- 3961
			s.phaseTick = self.phaseTick -- 3962
		end -- 3962
	end -- 3962
end -- 3919
function Play.prototype.stepGatePath(self) -- 3968
	local ____temp_132 -- 3969
	if self.room.story == nil then -- 3969
		____temp_132 = nil -- 3969
	else -- 3969
		____temp_132 = self.room.story.gatepath -- 3969
	end -- 3969
	local gp = ____temp_132 -- 3969
	if self.phase == "gatepath-start" then -- 3970
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3971
			self.carryOn = true -- 3972
			self.phase = "gatepath-carry" -- 3973
			self.phaseTick = 0 -- 3974
			self.pathDone = true -- 3975
			self.escortDone = false -- 3976
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3977
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3978
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3979
		end -- 3979
		return -- 3981
	end -- 3981
	if self.phase == "gatepath-carry" then -- 3983
		self.phaseTick = self.phaseTick + 1 -- 3984
		if self.phaseTick == 20 then -- 3985
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3986
		end -- 3986
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3988
			self:requestRoom(gp.next, "背负进首战") -- 3989
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3990
		end -- 3990
	end -- 3990
end -- 3968
function Play.prototype.carryPose(self) -- 3999
	local p = self.player -- 4000
	local a = self.partner -- 4001
	a.alive = true -- 4002
	a.x = p.x - p.facing * 12 -- 4003
	a.y = p.y + 26 -- 4004
	a.depth = p.depth -- 4005
	a.vx = p.vx -- 4006
	a.vy = 0 -- 4007
	a.onGround = true -- 4008
	a.crouch = false -- 4009
	a.h = CHILD_CROUCH_H -- 4010
	a.facing = p.facing -- 4011
end -- 3999
function Play.prototype.stepMuseum(self, dt, input) -- 4019
	self.partner.alive = false -- 4020
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4021
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 4024
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 4025
	local intentTarget = self.pendingMuseumIntentTarget -- 4026
	self.pendingMuseumIntentTarget = "" -- 4027
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4028
	if self.phase == "museum-cabinet" then -- 4029
		if atCase and interactHit or intentTarget == "cabinet" then -- 4030
			self.phase = "museum-hall" -- 4031
			self.phaseTick = 0 -- 4032
			if self:canPersistProgress() then -- 4033
				self.archive.museumPhase = "hall_walk" -- 4034
				self.archiveDirty = true -- 4035
			end -- 4035
			self:emit( -- 4037
				"museumStep", -- 4037
				{ -- 4037
					step = "cabinet", -- 4037
					x = self.ox + mu.cabinetX, -- 4037
					persisted = self:canPersistProgress() -- 4037
				} -- 4037
			) -- 4037
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4038
		end -- 4038
		return -- 4040
	end -- 4040
	if self.phase == "museum-hall" then -- 4042
		if intentTarget == "lamp_direct" and nearLamp then -- 4043
			self:emit( -- 4044
				"museumStep", -- 4044
				{ -- 4044
					step = "hall", -- 4044
					x = self.ox + mu.hallX, -- 4044
					persisted = self:canPersistProgress() -- 4044
				} -- 4044
			) -- 4044
			self.phase = "museum-return" -- 4045
			self.phaseTick = 0 -- 4046
			if self:canPersistProgress() then -- 4047
				self.archive.museumPhase = "return_cabinet" -- 4048
				self.archiveDirty = true -- 4049
			end -- 4049
			self:emit( -- 4051
				"museumStep", -- 4051
				{ -- 4051
					step = "lamp", -- 4051
					x = self.ox + mu.lampX, -- 4051
					persisted = self:canPersistProgress() -- 4051
				} -- 4051
			) -- 4051
			self:flashSet("灯 · 转向西窗", 1.8) -- 4052
			return -- 4053
		end -- 4053
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4055
			self.phase = "museum-lamp" -- 4056
			self.phaseTick = 0 -- 4057
			if self:canPersistProgress() then -- 4058
				self.archive.museumPhase = "lamp_turn" -- 4059
				self.archiveDirty = true -- 4060
			end -- 4060
			self:emit( -- 4062
				"museumStep", -- 4062
				{ -- 4062
					step = "hall", -- 4062
					x = self.ox + mu.hallX, -- 4062
					persisted = self:canPersistProgress() -- 4062
				} -- 4062
			) -- 4062
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4063
		end -- 4063
		return -- 4065
	end -- 4065
	if self.phase == "museum-lamp" then -- 4067
		if nearLamp and interactHit then -- 4068
			self.phase = "museum-return" -- 4069
			self.phaseTick = 0 -- 4070
			if self:canPersistProgress() then -- 4071
				self.archive.museumPhase = "return_cabinet" -- 4072
				self.archiveDirty = true -- 4073
			end -- 4073
			self:emit( -- 4075
				"museumStep", -- 4075
				{ -- 4075
					step = "lamp", -- 4075
					x = self.ox + mu.lampX, -- 4075
					persisted = self:canPersistProgress() -- 4075
				} -- 4075
			) -- 4075
			self:flashSet("灯 · 转向西窗", 1.8) -- 4076
		end -- 4076
		return -- 4078
	end -- 4078
	if self.phase == "museum-return" then -- 4080
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4081
			self.phase = "museum-knock" -- 4082
			self.phaseTick = 0 -- 4083
			self:emit( -- 4084
				"museumStep", -- 4084
				{ -- 4084
					step = "knock", -- 4084
					count = 1, -- 4084
					x = self.ox + mu.cabinetX, -- 4084
					persisted = self:canPersistProgress() -- 4084
				} -- 4084
			) -- 4084
			self:flashSet("回柜边 · 第一下", 0.8) -- 4085
		end -- 4085
		return -- 4087
	end -- 4087
	if self.phase == "museum-knock" then -- 4089
		self.phaseTick = self.phaseTick + 1 -- 4090
		if self.phaseTick == 8 then -- 4091
			self:emit( -- 4092
				"museumStep", -- 4092
				{ -- 4092
					step = "knock", -- 4092
					count = 2, -- 4092
					x = self.ox + mu.cabinetX, -- 4092
					persisted = self:canPersistProgress() -- 4092
				} -- 4092
			) -- 4092
			self:flashSet("回柜边 · 第二下", 0.8) -- 4093
		elseif self.phaseTick >= 36 then -- 4094
			self.phase = "museum-done" -- 4095
			self.phaseTick = 0 -- 4096
			if self:canPersistProgress() then -- 4097
				self.archive.museumSeen = true -- 4098
				self.archive.museumPhase = "done" -- 4099
				self.archiveDirty = true -- 4100
			end -- 4100
			self:emit( -- 4102
				"museumDone", -- 4102
				{ -- 4102
					steps = 4, -- 4102
					museumSeen = self.archive.museumSeen, -- 4102
					persisted = self:canPersistProgress() -- 4102
				} -- 4102
			) -- 4102
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4103
			self:log("博物馆 · 回柜边") -- 4104
		end -- 4104
		return -- 4106
	end -- 4106
	if interactHit then -- 4108
		self.museumReturn = true -- 4109
		self:requestRoom("prologue", "回柜边") -- 4110
	end -- 4110
end -- 4019
function Play.prototype.openTowerDoor(self) -- 4114
	self.towerDoorOpen = true -- 4115
	do -- 4115
		local i = 0 -- 4116
		while i < #self.boxes do -- 4116
			if self.boxes[i + 1].id == "tower_door" then -- 4117
				self.boxes[i + 1].hidden = true -- 4118
			end -- 4118
			i = i + 1 -- 4116
		end -- 4116
	end -- 4116
	self.run.story.segments.tower_door = true -- 4121
end -- 4114
function Play.prototype.writeTowerNames(self) -- 4124
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4125
end -- 4124
function Play.prototype.stepTower(self, dt, input) -- 4128
	local ____temp_133 -- 4129
	if self.room.story == nil then -- 4129
		____temp_133 = nil -- 4129
	else -- 4129
		____temp_133 = self.room.story.tower -- 4129
	end -- 4129
	local t = ____temp_133 -- 4129
	if t == nil then -- 4130
		return -- 4131
	end -- 4131
	if self.storyRoute == "soldier" and self.partner.alive then -- 4134
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4135
		local gap = targetX - self.partner.x -- 4136
		if math.abs(gap) > 2 then -- 4137
			local dir = gap > 0 and 1 or -1 -- 4138
			local stepDist = math.min( -- 4139
				math.abs(gap), -- 4139
				SOLDIER_SPEED * dt -- 4139
			) -- 4139
			self.partner.facing = dir -- 4140
			self.partner.vx = dir * SOLDIER_SPEED -- 4141
			local ____self_partner_134, ____x_135 = self.partner, "x" -- 4142
			____self_partner_134[____x_135] = ____self_partner_134[____x_135] + dir * stepDist -- 4142
		else -- 4142
			self.partner.vx = 0 -- 4144
			self.partner.facing = 1 -- 4145
		end -- 4145
		local depthGap = self.player.depth - self.partner.depth -- 4147
		if math.abs(depthGap) > 2 then -- 4148
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4149
			self:slideDepth( -- 4150
				self.partner, -- 4150
				math.max( -- 4150
					-maxD, -- 4150
					math.min(maxD, depthGap) -- 4150
				) -- 4150
			) -- 4150
		end -- 4150
	end -- 4150
	if self.phase == "tower-wait" then -- 4153
		if self:isNearTowerDoor() and input.interact.pressed then -- 4154
			self.phase = "tower-knock" -- 4155
			self.phaseTick = 0 -- 4156
			self.knocks = 1 -- 4157
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4158
			self:flashSet("叩两下 · 第一声", 0.6) -- 4159
		end -- 4159
		return -- 4161
	end -- 4161
	if self.phase == "tower-knock" then -- 4163
		self.phaseTick = self.phaseTick + 1 -- 4164
		local replyFlashTick = math.max( -- 4165
			TOWER_REPLY_TICK + 16, -- 4165
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4165
		) -- 4165
		if self.phaseTick == TOWER_REPLY_TICK then -- 4166
			self.knocks = 2 -- 4167
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4168
			self:flashSet("叩两下 · 第二声", 0.6) -- 4169
		elseif self.phaseTick == replyFlashTick then -- 4170
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4171
		elseif self.phaseTick >= t.knockTicks then -- 4172
			self:openTowerDoor() -- 4173
			self.phase = "tower-enter" -- 4174
			self.phaseTick = 0 -- 4175
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4176
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4177
		end -- 4177
		return -- 4179
	end -- 4179
	if self.phase == "tower-enter" then -- 4181
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 4182
			self.phase = "tower-desk" -- 4183
			self.phaseTick = 0 -- 4184
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4185
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4186
		end -- 4186
		return -- 4188
	end -- 4188
	if self.phase == "tower-desk" then -- 4190
		if not self:isNearTowerDesk() or not input.interact.held then -- 4191
			self.deskHold = 0 -- 4192
			return -- 4193
		end -- 4193
		self.deskHold = self.deskHold + 1 -- 4195
		if self.deskHold == 12 then -- 4196
			self:flashSet("红布袋 · 放在桌上", 1) -- 4197
		elseif self.deskHold == 24 then -- 4198
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4199
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4200
			self.towerHanded = true -- 4201
			self.deskHold = 0 -- 4202
			self.run.story.segments.tower_handover = true -- 4203
			self.phase = "tower-given" -- 4204
			self.phaseTick = 0 -- 4205
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4206
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4211
		end -- 4211
		return -- 4213
	end -- 4213
	if self.phase == "tower-given" then -- 4215
		local soldier = self.storyRoute == "soldier" -- 4218
		self.phaseTick = self.phaseTick + 1 -- 4219
		if self.phaseTick == TOWER_NAME_TICK then -- 4220
			self:writeTowerNames() -- 4221
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4222
		elseif self.phaseTick == 120 then -- 4223
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4224
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4225
			self.phase = "tower-end" -- 4226
			self.phaseTick = 0 -- 4227
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4228
			if not self.run.finished then -- 4229
				self.run.finished = true -- 4230
				local ending = soldier and "reunion" or "lamp" -- 4231
				self.run.story.ending = ending -- 4232
				local ____soldier_136 -- 4235
				if soldier then -- 4235
					____soldier_136 = self.run.story.segments.escort5 == true -- 4236
				else -- 4236
					____soldier_136 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4237
				end -- 4237
				local played = ____soldier_136 -- 4235
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4238
				if official then -- 4240
					if soldier then -- 4241
						self.run.archive.soldierCleared = true -- 4242
					else -- 4242
						self.run.archive.childCleared = true -- 4244
					end -- 4244
					self.archiveDirty = true -- 4246
				end -- 4246
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4248
				self:emit("endingReached", { -- 4249
					route = soldier and "soldier" or "child", -- 4250
					ending = ending, -- 4251
					official = official, -- 4252
					source = self.run.source, -- 4253
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4254
					childCleared = self.run.archive.childCleared, -- 4255
					soldierCleared = self.run.archive.soldierCleared, -- 4256
					artifactOwned = self.run.archive.artifactOwned, -- 4257
					equipped = self.equippedWeapon -- 4258
				}) -- 4258
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4260
			end -- 4260
		end -- 4260
		return -- 4263
	end -- 4263
	self.phaseTick = self.phaseTick + 1 -- 4265
	local held = input.interact.held or input.retry.held -- 4266
	if self.towerEndMustRelease then -- 4267
		if not held then -- 4268
			self.towerEndMustRelease = false -- 4269
		end -- 4269
		return -- 4271
	end -- 4271
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4273
	if self.phaseTick < waitTicks then -- 4274
		if input.interact.pressed or input.retry.pressed then -- 4275
			self.towerEndMustRelease = held -- 4276
		end -- 4276
		return -- 4278
	end -- 4278
	if input.interact.pressed or input.retry.pressed then -- 4280
		self.restartStory = true -- 4282
		self:requestRoom("prologue", "片尾再玩") -- 4283
		self:flashSet("回到序章", 1.4) -- 4284
	end -- 4284
end -- 4128
function Play.prototype.stepChase(self, dt, input) -- 4289
	if self.caughtT > 0 then -- 4290
		self.caughtT = self.caughtT - dt -- 4291
		if self.caughtT <= 0 then -- 4292
			self:recoverFromCaught() -- 4293
		end -- 4293
		return -- 4295
	end -- 4295
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4297
		self:stepScavChase(dt) -- 4298
	elseif self.room.key == "forest" then -- 4299
		self:stepForestRoute() -- 4300
		self:stepDog(dt) -- 4301
		if self.player.x >= self.ox + 1450 then -- 4303
			self:requestRoom("tower", "到林缘北塔") -- 4304
			self:flashSet("林缘 · 北塔", 1.4) -- 4305
		end -- 4305
	end -- 4305
end -- 4289
function Play.prototype.isUnderVillageTable(self, p) -- 4311
	if p == nil then -- 4311
		p = self.player -- 4311
	end -- 4311
	local arch = self.room.arch -- 4312
	if self.room.key ~= "village" or arch.h <= 0 then -- 4313
		return false -- 4314
	end -- 4314
	local archDepth = arch.depth or self.room.depth -- 4316
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4317
end -- 4311
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 4323
	local dx = targetX - x -- 4334
	local dz = targetDepth - depth -- 4335
	local dist = math.sqrt(dx * dx + dz * dz) -- 4336
	local maxStep = speed * dt -- 4337
	if dist <= 0.001 then -- 4338
		return {x = x, depth = depth, arrived = true} -- 4339
	end -- 4339
	local step = math.min(dist, maxStep) -- 4341
	local vx = dx / dist * step -- 4342
	local vz = dz / dist * step -- 4343
	local road = self.room.depth -- 4345
	local minD = road ~= nil and road.min + halfD or depth -- 4346
	local maxD = road ~= nil and road.max - halfD or depth -- 4347
	local nx = math.max( -- 4350
		self.room.minX + halfW, -- 4350
		math.min(self.room.maxX - halfW, x + vx) -- 4350
	) -- 4350
	local blocker -- 4351
	do -- 4351
		local i = 0 -- 4352
		while i < #self.boxes do -- 4352
			do -- 4352
				local b = self.boxes[i + 1] -- 4353
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 4354
					goto __continue703 -- 4355
				end -- 4355
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 4357
					goto __continue703 -- 4358
				end -- 4358
				if not overlapsDepth(depth, b.depth, halfD) then -- 4360
					goto __continue703 -- 4361
				end -- 4361
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 4363
					if x <= b.x0 then -- 4364
						nx = b.x0 - halfW -- 4365
					elseif x >= b.x1 then -- 4366
						nx = b.x1 + halfW -- 4367
					else -- 4367
						nx = x -- 4369
					end -- 4369
					blocker = b -- 4371
				end -- 4371
			end -- 4371
			::__continue703:: -- 4371
			i = i + 1 -- 4352
		end -- 4352
	end -- 4352
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 4375
		local frontLane = blocker.depth.min - halfD - 4 -- 4376
		local backLane = blocker.depth.max + halfD + 4 -- 4377
		local canFront = frontLane >= minD -- 4378
		local canBack = backLane <= maxD -- 4379
		if canFront or canBack then -- 4380
			local steerDepth = depth -- 4381
			if canFront and canBack then -- 4382
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 4383
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 4384
				steerDepth = frontCost <= backCost and frontLane or backLane -- 4385
			else -- 4385
				steerDepth = canFront and frontLane or backLane -- 4387
			end -- 4387
			local sdz = steerDepth - depth -- 4389
			if math.abs(sdz) > 0.5 then -- 4390
				vz = (sdz > 0 and 1 or -1) * math.min( -- 4391
					math.abs(sdz), -- 4391
					maxStep -- 4391
				) -- 4391
			end -- 4391
		end -- 4391
	end -- 4391
	local nd = math.max( -- 4396
		minD, -- 4396
		math.min(maxD, depth + vz) -- 4396
	) -- 4396
	do -- 4396
		local i = 0 -- 4397
		while i < #self.boxes do -- 4397
			do -- 4397
				local b = self.boxes[i + 1] -- 4398
				local fp = b.depth -- 4399
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 4400
					goto __continue717 -- 4401
				end -- 4401
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 4403
					goto __continue717 -- 4404
				end -- 4404
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 4406
					goto __continue717 -- 4407
				end -- 4407
				local front = fp.min - halfD -- 4409
				local back = fp.max + halfD -- 4410
				if depth <= front and nd > front then -- 4411
					nd = front -- 4412
				elseif depth >= back and nd < back then -- 4413
					nd = back -- 4414
				end -- 4414
			end -- 4414
			::__continue717:: -- 4414
			i = i + 1 -- 4397
		end -- 4397
	end -- 4397
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 4418
	return {x = nx, depth = nd, arrived = rem < 4} -- 4419
end -- 4323
function Play.prototype.stepScavChase(self, dt) -- 4423
	local s = self.room.scavenger -- 4424
	if s == nil then -- 4425
		return -- 4426
	end -- 4426
	local p = self.player -- 4428
	if self.passed and p.x > self.ox + 440 then -- 4430
		if self.scavChase then -- 4431
			self.scavChase = false -- 4432
			self.scavState = "back" -- 4433
			self.scavT = 0 -- 4434
		end -- 4434
		return -- 4436
	end -- 4436
	local dx = p.x - self.scavX -- 4438
	local dz = p.depth - self.scavDepth -- 4439
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4440
	local arch = self.room.arch -- 4441
	local archDepth = arch.depth or self.room.depth -- 4442
	local underTable = self:isUnderVillageTable(p) -- 4443
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4445
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4450
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4451
	local ____distracted_138 = distracted -- 4452
	if ____distracted_138 then -- 4452
		local ____temp_137 -- 4452
		if lookDir > 0 then -- 4452
			____temp_137 = p.x < self.scavX - 8 -- 4452
		else -- 4452
			____temp_137 = p.x > self.scavX + 8 -- 4452
		end -- 4452
		____distracted_138 = ____temp_137 -- 4452
	end -- 4452
	local behindBack = ____distracted_138 and dist2D > 28 -- 4452
	local hidden = underTable or behindTableOrShelf or behindBack -- 4453
	local sightRange = p.crouch and 175 or 260 -- 4454
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4455
	if not self.scavChase then -- 4456
		if visible then -- 4457
			self.scavSee = self.scavSee + 1 -- 4458
			if self.scavSee >= 24 then -- 4459
				self.scavChase = true -- 4460
				self.scavState = "chase" -- 4461
				self.scavTargetX = p.x -- 4462
				self.scavTargetDepth = p.depth -- 4463
				self:flashSet("他看见你了", 1.2) -- 4464
			end -- 4464
		else -- 4464
			self.scavSee = 0 -- 4467
		end -- 4467
		return -- 4469
	end -- 4469
	if underTable or behindTableOrShelf then -- 4472
		self.scavSee = 0 -- 4473
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4474
		self.scavT = self.scavT - 1 -- 4475
		if self.scavT <= 0 then -- 4476
			self.scavChase = false -- 4477
			self.scavState = "back" -- 4478
			self:flashSet("他失去了目标", 1) -- 4479
		end -- 4479
		return -- 4481
	end -- 4481
	self.scavTargetX = p.x -- 4484
	self.scavTargetDepth = p.depth -- 4485
	local moved = self:moveNpcOnPlane( -- 4486
		self.scavX, -- 4486
		self.scavDepth, -- 4486
		p.x, -- 4486
		p.depth, -- 4486
		96, -- 4486
		dt, -- 4486
		14, -- 4486
		9, -- 4486
		s.h -- 4486
	) -- 4486
	self.scavX = moved.x -- 4487
	self.scavDepth = moved.depth -- 4488
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4489
		self:caught() -- 4490
		return -- 4491
	end -- 4491
end -- 4423
function Play.prototype.insideBurrow(self) -- 4495
	local p = self.player -- 4496
	local roof = FOREST_BURROW -- 4497
	local x = p.x - self.ox -- 4498
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4499
end -- 4495
function Play.prototype.isInBrushCover(self) -- 4505
	if self.room.key ~= "forest" then -- 4506
		return false -- 4507
	end -- 4507
	local p = self.player -- 4509
	if not p.crouch or p.y > 12 then -- 4510
		return false -- 4511
	end -- 4511
	local lx = p.x - self.ox -- 4513
	local i = 0 -- 4514
	do -- 4514
		i = 0 -- 4515
		while i < #FOREST_BUSH_ZONES do -- 4515
			local z = FOREST_BUSH_ZONES[i + 1] -- 4516
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4517
				return true -- 4518
			end -- 4518
			i = i + 1 -- 4515
		end -- 4515
	end -- 4515
	return false -- 4521
end -- 4505
function Play.prototype.stepDog(self, dt) -- 4525
	local ____temp_139 -- 4526
	if self.room.story == nil then -- 4526
		____temp_139 = nil -- 4526
	else -- 4526
		____temp_139 = self.room.story.dog -- 4526
	end -- 4526
	local dog = ____temp_139 -- 4526
	if dog == nil then -- 4527
		self.inBrushCover = false -- 4528
		return -- 4529
	end -- 4529
	local p = self.player -- 4531
	local ox = self.ox -- 4532
	local ddx = p.x - self.dogX -- 4533
	local ddz = p.depth - self.dogDepth -- 4534
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4535
	local inBurrowCover = self:insideBurrow() -- 4536
	local inBrushCover = self:isInBrushCover() -- 4537
	self.inBrushCover = inBrushCover -- 4538
	local sheltered = inBurrowCover or inBrushCover -- 4539
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4540
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4541
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4542
	if self.dogState == "patrol" then -- 4543
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 4544
		if self.dogX < dog.x0 then -- 4545
			self.dogX = dog.x0 -- 4546
			self.dogDir = 1 -- 4547
		elseif self.dogX > dog.x1 then -- 4548
			self.dogX = dog.x1 -- 4549
			self.dogDir = -1 -- 4550
		end -- 4550
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4552
		if math.abs(depthReturn) > 0.5 then -- 4553
			local maxD = dog.speed * 0.6 * dt -- 4554
			self.dogDepth = self.dogDepth + math.max( -- 4555
				-maxD, -- 4555
				math.min(maxD, depthReturn) -- 4555
			) -- 4555
		end -- 4555
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4557
		local twigOffsets = {235, 455, 865, 1115} -- 4558
		local nearTwig = false -- 4559
		local ti = 0 -- 4560
		do -- 4560
			ti = 0 -- 4561
			while ti < #twigOffsets do -- 4561
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4562
					nearTwig = true -- 4563
					break -- 4564
				end -- 4564
				ti = ti + 1 -- 4561
			end -- 4561
		end -- 4561
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4567
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4568
			self.dogState = "ear" -- 4569
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4570
			self.dogTargetX = p.x -- 4571
			self.dogTargetDepth = p.depth -- 4572
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4573
		end -- 4573
		return -- 4575
	end -- 4575
	if self.dogState == "ear" then -- 4577
		if sheltered then -- 4578
			self.dogState = "sniff" -- 4579
			self.dogT = 45 -- 4580
			self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4581
			return -- 4582
		end -- 4582
		self.dogT = self.dogT - 1 -- 4584
		if self.dogT <= 0 then -- 4585
			self.dogState = "chase" -- 4586
			self.dogTargetX = p.x -- 4587
			self.dogTargetDepth = p.depth -- 4588
			self:flashSet("狗追来了", 1.4) -- 4589
		end -- 4589
		return -- 4591
	end -- 4591
	if self.dogState == "chase" then -- 4593
		self.dogTargetX = p.x -- 4594
		self.dogTargetDepth = p.depth -- 4595
		local moved = self:moveNpcOnPlane( -- 4596
			self.dogX, -- 4596
			self.dogDepth, -- 4596
			p.x, -- 4596
			p.depth, -- 4596
			dog.speed * 1.4, -- 4596
			dt, -- 4596
			16, -- 4596
			9, -- 4596
			38 -- 4596
		) -- 4596
		self.dogX = moved.x -- 4597
		self.dogDepth = moved.depth -- 4598
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4599
			self:caught() -- 4600
			self.dogState = "sniff" -- 4601
			self.dogT = 60 -- 4602
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4603
			self.dogState = "sniff" -- 4604
			self.dogT = 60 -- 4605
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了"), 0.9) -- 4606
		end -- 4606
		return -- 4608
	end -- 4608
	if self.dogState == "sniff" then -- 4610
		self.dogT = self.dogT - 1 -- 4611
		if self.dogT <= 0 then -- 4612
			self.dogState = "back" -- 4613
		end -- 4613
		return -- 4615
	end -- 4615
	local moved = self:moveNpcOnPlane( -- 4618
		self.dogX, -- 4618
		self.dogDepth, -- 4618
		dog.x0, -- 4618
		DOG_DEPTH, -- 4618
		dog.speed, -- 4618
		dt, -- 4618
		16, -- 4618
		9, -- 4618
		38 -- 4618
	) -- 4618
	self.dogX = moved.x -- 4619
	self.dogDepth = moved.depth -- 4620
	if moved.arrived then -- 4621
		self.dogX = dog.x0 -- 4622
		self.dogDepth = DOG_DEPTH -- 4623
		self.dogState = "patrol" -- 4624
	end -- 4624
end -- 4525
function Play.prototype.stepForestRoute(self) -- 4629
	local p = self.player -- 4630
	local ox = self.ox -- 4631
	if self.forestPath == "" then -- 4632
		if self:insideBurrow() then -- 4633
			self.forestPath = "burrow" -- 4634
			self.run.story.segments.forest_burrow = true -- 4635
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4636
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4637
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4638
			self.forestPath = "ditch" -- 4639
			self.run.story.segments.forest_ditch = true -- 4640
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4641
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4642
		end -- 4642
	end -- 4642
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4645
		self.waterSeen = true -- 4646
		self.run.story.segments.water_lantern = true -- 4647
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4648
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4649
	end -- 4649
end -- 4629
function Play.prototype.caught(self) -- 4653
	self.caughtT = 1 -- 4654
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4655
end -- 4653
function Play.prototype.recoverFromCaught(self) -- 4659
	local p = self.player -- 4660
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4662
	p.y = 0 -- 4663
	p.depth = 0 -- 4664
	p.depthSpeed = 0 -- 4665
	p.vy = 0 -- 4666
	p.vx = 0 -- 4667
	p.onGround = true -- 4668
	self.bottleFly = nil -- 4669
	self.bottleLandT = 0 -- 4670
	self.bottleTargetX = -1 -- 4671
	self.bottleTargetY = 0 -- 4672
	self.bottleSurfaceY = -1 -- 4673
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4674
		self.scavX = self.room.scavenger.x0 -- 4675
		self.scavDepth = SCAVENGER_DEPTH -- 4676
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4677
		self.scavState = "patrol" -- 4678
		self.scavSee = 0 -- 4679
		self.scavChase = false -- 4680
		self.scavT = 0 -- 4681
	end -- 4681
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4683
		self.dogX = self.room.story.dog.x0 -- 4684
		self.dogDepth = DOG_DEPTH -- 4685
		self.dogTargetDepth = DOG_DEPTH -- 4686
		self.dogState = "patrol" -- 4687
		self.dogT = 0 -- 4688
		self.inBrushCover = false -- 4689
	end -- 4689
	self.cam.x = p.x -- 4691
	self.cam.y = p.y + CAM_LOOK_UP -- 4692
	self:flashSet("回到安全点", 1.2) -- 4693
end -- 4659
function Play.prototype.updateGate(self) -- 4697
	if self.room.key ~= "checkpoint" then -- 4698
		self.gateOpen = false -- 4699
		return -- 4700
	end -- 4700
	local function inZone(x) -- 4702
		return x >= self.ox + 792 -- 4702
	end -- 4702
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4703
end -- 4697
function Play.prototype.addItem(self, kind) -- 4709
	local inv = self.run.inventory -- 4710
	if kind == "shield" then -- 4711
		if inv.shield >= TOOL_CAP then -- 4712
			return false -- 4713
		end -- 4713
		inv.shield = inv.shield + 1 -- 4715
		return true -- 4716
	end -- 4716
	if kind == "wedge" then -- 4718
		if inv.wedge >= CONSUMABLE_CAP then -- 4719
			return false -- 4720
		end -- 4720
		inv.wedge = inv.wedge + 1 -- 4722
		return true -- 4723
	end -- 4723
	if kind == "ammo" then -- 4725
		if inv.ammo >= CONSUMABLE_CAP then -- 4726
			return false -- 4727
		end -- 4727
		inv.ammo = inv.ammo + 1 -- 4729
		return true -- 4730
	end -- 4730
	if kind == "scrap" then -- 4732
		inv.scrap = inv.scrap + 1 -- 4734
		return true -- 4735
	end -- 4735
	if kind == "wood" then -- 4737
		inv.wood = inv.wood + 1 -- 4738
		return true -- 4739
	end -- 4739
	if kind == "bell" then -- 4741
		inv.bell = inv.bell + 1 -- 4742
		return true -- 4743
	end -- 4743
	if kind == "pass" then -- 4745
		inv.pass = inv.pass + 1 -- 4746
		return true -- 4747
	end -- 4747
	if kind == "quickbelt" then -- 4749
		inv.quickbelt = inv.quickbelt + 1 -- 4750
		return true -- 4751
	end -- 4751
	return false -- 4753
end -- 4709
function Play.prototype.findBox(self, id) -- 4756
	local i = 0 -- 4757
	do -- 4757
		i = 0 -- 4758
		while i < #self.boxes do -- 4758
			if self.boxes[i + 1].id == id then -- 4759
				return self.boxes[i + 1] -- 4760
			end -- 4760
			i = i + 1 -- 4758
		end -- 4758
	end -- 4758
	return nil -- 4763
end -- 4756
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4767
	return math.max( -- 4768
		6, -- 4768
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4768
	) -- 4768
end -- 4767
function Play.prototype.canCraftWedgeFromScrap(self) -- 4772
	local inv = self.run.inventory -- 4773
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4774
end -- 4772
function Play.prototype.getTacticalItemAction(self) -- 4780
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4785
		return nil -- 4786
	end -- 4786
	local inv = self.run.inventory -- 4788
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4789
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4790
	end -- 4790
	if self.reloadOpen then -- 4792
		return nil -- 4793
	end -- 4793
	if inv.wedge > 0 then -- 4795
		if self:findWedgeTarget() ~= nil then -- 4796
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4797
		end -- 4797
		if self:isEscortRoom() then -- 4799
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4800
		end -- 4800
	end -- 4800
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 4803
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4807
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4808
	end -- 4808
	if inv.pass > 0 and self.run.joined == false then -- 4810
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4811
	end -- 4811
	return nil -- 4813
end -- 4780
function Play.prototype.useTacticalItem(self) -- 4817
	local action = self:getTacticalItemAction() -- 4818
	if action == nil then -- 4819
		return false -- 4820
	end -- 4820
	local inv = self.run.inventory -- 4822
	if action.kind == "ammo" then -- 4823
		return self:useAmmoPack() -- 4824
	end -- 4824
	if action.kind == "wedge_reinforce" then -- 4826
		local w = self:findWedgeTarget() -- 4827
		if w == nil then -- 4828
			return false -- 4828
		end -- 4828
		local ____opt_140 = w.breakable -- 4829
		local extraHp = (____opt_140 and ____opt_140.wedgeHp or 1) + self:talentRank("salvage") -- 4829
		if w.breakable ~= nil then -- 4830
			local ____w_breakable_142, ____hp_143 = w.breakable, "hp" -- 4831
			____w_breakable_142[____hp_143] = ____w_breakable_142[____hp_143] + extraHp -- 4831
		end -- 4831
		inv.wedge = inv.wedge - 1 -- 4833
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4834
		self:flashSet( -- 4836
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4836
			1.2 -- 4836
		) -- 4836
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4837
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4838
		return true -- 4839
	end -- 4839
	if action.kind == "wedge_place" then -- 4841
		local p = self.player -- 4842
		local wx = math.max( -- 4843
			self.room.minX + 64, -- 4843
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4843
		) -- 4843
		local hp = 1 + self:talentRank("salvage") -- 4844
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4845
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4846
		local ____self_boxes_144 = self.boxes -- 4847
		____self_boxes_144[#____self_boxes_144 + 1] = { -- 4847
			x0 = wx - 12, -- 4848
			x1 = wx + 12, -- 4849
			y0 = p.y, -- 4850
			y1 = p.y + 48, -- 4851
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4852
			label = "立起的木楔掩体", -- 4853
			id = wid, -- 4854
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4855
		} -- 4855
		inv.wedge = inv.wedge - 1 -- 4857
		self:flashSet( -- 4858
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4858
			1.2 -- 4858
		) -- 4858
		self:log("立木楔掩体") -- 4859
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4860
		return true -- 4861
	end -- 4861
	if action.kind == "shield" then -- 4863
		local p = self.player -- 4864
		local shHp = 1 + self:talentRank("salvage") -- 4865
		self.bracedShield = { -- 4866
			x = p.x + p.facing * 26, -- 4866
			y = p.y, -- 4866
			w = 30, -- 4866
			h = 64, -- 4866
			hp = shHp -- 4866
		} -- 4866
		local ____self_boxes_145 = self.boxes -- 4867
		____self_boxes_145[#____self_boxes_145 + 1] = { -- 4867
			x0 = self.bracedShield.x - 15, -- 4868
			x1 = self.bracedShield.x + 15, -- 4868
			y0 = p.y, -- 4869
			y1 = p.y + 64, -- 4869
			depth = {min = -46, max = 46}, -- 4869
			label = "架起的残盾", -- 4869
			id = "braced_shield", -- 4869
			soft = true -- 4870
		} -- 4870
		inv.shield = inv.shield - 1 -- 4872
		self:flashSet( -- 4873
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4873
			1.2 -- 4873
		) -- 4873
		self:log("架残盾") -- 4874
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4875
		return true -- 4876
	end -- 4876
	if action.kind == "pass" then -- 4878
		inv.pass = inv.pass - 1 -- 4879
		self.run.joined = true -- 4880
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4881
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4882
		return true -- 4883
	end -- 4883
	return false -- 4885
end -- 4817
function Play.prototype.findWedgeTarget(self) -- 4889
	local best = nil -- 4890
	local bestD = 0 -- 4891
	local i = 0 -- 4892
	do -- 4892
		i = 0 -- 4893
		while i < #self.boxes do -- 4893
			do -- 4893
				local b = self.boxes[i + 1] -- 4894
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4895
					goto __continue810 -- 4896
				end -- 4896
				local ____temp_148 = b.id ~= nil -- 4898
				if ____temp_148 then -- 4898
					local ____opt_146 = self.run.props[b.id] -- 4898
					____temp_148 = (____opt_146 and ____opt_146.wedge) == true -- 4898
				end -- 4898
				if ____temp_148 then -- 4898
					goto __continue810 -- 4899
				end -- 4899
				if not self:nearBox(b, 26) then -- 4901
					goto __continue810 -- 4902
				end -- 4902
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4904
				if best == nil or d < bestD then -- 4905
					best = b -- 4906
					bestD = d -- 4907
				end -- 4907
			end -- 4907
			::__continue810:: -- 4907
			i = i + 1 -- 4893
		end -- 4893
	end -- 4893
	return best -- 4910
end -- 4889
function Play.prototype.stepCraft(self, input) -- 4918
	local inv = self.run.inventory -- 4919
	local required = math.max( -- 4920
		6, -- 4920
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4920
	) -- 4920
	if self.craftT > 0 then -- 4921
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4922
			self.craftT = 0 -- 4924
			self:flashSet("制作中断", 0.8) -- 4925
			return true -- 4926
		end -- 4926
		self.craftT = self.craftT + 1 -- 4928
		if self.craftT >= required then -- 4929
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4930
				inv.scrap = inv.scrap - 1 -- 4931
				inv.wedge = inv.wedge + 1 -- 4932
				self:flashSet("制得木楔", 1.2) -- 4933
				self:log("制木楔") -- 4934
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4935
			end -- 4935
			self.craftT = 0 -- 4937
		end -- 4937
		return true -- 4939
	end -- 4939
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4941
		self.craftT = 1 -- 4942
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4943
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4944
		return true -- 4945
	end -- 4945
	return false -- 4947
end -- 4918
function Play.prototype.nearBox(self, b, reach) -- 4950
	local p = self.player -- 4951
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4952
end -- 4950
function Play.prototype.nearbyCampaignMechanism(self) -- 4958
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4959
		return nil -- 4959
	end -- 4959
	local p = self.player -- 4960
	local best = nil -- 4961
	local bestD = 1000000000 -- 4962
	local i = 0 -- 4963
	do -- 4963
		i = 0 -- 4964
		while i < #self.boxes do -- 4964
			do -- 4964
				local b = self.boxes[i + 1] -- 4965
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4966
					goto __continue825 -- 4967
				end -- 4967
				if not self:nearBox(b, b.interact.reach or 27) then -- 4969
					goto __continue825 -- 4970
				end -- 4970
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4972
				if d < bestD then -- 4973
					bestD = d -- 4974
					best = b -- 4975
				end -- 4975
			end -- 4975
			::__continue825:: -- 4975
			i = i + 1 -- 4964
		end -- 4964
	end -- 4964
	return best -- 4978
end -- 4958
function Play.prototype.stepCampaign(self, dt, input) -- 4982
	local wr = self.room -- 4983
	local p = self.player -- 4984
	if self.reloadT > 0 then -- 4985
		self.reloadT = self.reloadT - 1 -- 4986
	end -- 4986
	if self.bracedShield ~= nil then -- 4989
		self.bracedShield.x = p.x + p.facing * 26 -- 4990
		self.bracedShield.y = p.y -- 4991
		local shBox = __TS__ArrayFind( -- 4992
			self.boxes, -- 4992
			function(____, b) return b.id == "braced_shield" end -- 4992
		) -- 4992
		if shBox ~= nil then -- 4993
			shBox.x0 = self.bracedShield.x - 15 -- 4994
			shBox.x1 = self.bracedShield.x + 15 -- 4995
			shBox.y0 = self.bracedShield.y -- 4996
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4997
		end -- 4997
	end -- 4997
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5001
		self.run.route = "drygoods" -- 5003
		local ____self_run_151 = self.run -- 5004
		local ____opt_149 = self.run.props.s2_board -- 5004
		____self_run_151.joined = (____opt_149 and ____opt_149.broken) == true -- 5004
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5005
		self:log("转布行线") -- 5006
	end -- 5006
	if wr.key == "north_road" then -- 5009
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5010
			self.northCarryDone = true -- 5011
			self.carryOn = true -- 5012
			self.run.story.carry = true -- 5013
			self:carryPose() -- 5014
			self.checkpoint = 760 -- 5015
			self:captureCheckpoint(760) -- 5016
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5017
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5018
		end -- 5018
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5020
			self.northBenchRestDone = true -- 5021
			self.carryOn = false -- 5022
			self.run.story.carry = false -- 5023
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5024
			self.checkpoint = 2480 -- 5025
			self:captureCheckpoint(2480) -- 5026
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5027
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5028
		end -- 5028
		if input.interact.pressed and self:inCraftBenchReach() then -- 5030
			self:openCraftBench() -- 5031
			return -- 5032
		end -- 5032
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5034
			self.carryOn = true -- 5035
			self.run.story.carry = true -- 5036
			self:carryPose() -- 5037
			self.checkpoint = 3140 -- 5038
			self:captureCheckpoint(3140) -- 5039
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5040
			local ____temp_154 = self.storyRoute == "soldier" -- 5041
			if ____temp_154 then -- 5041
				local ____opt_152 = self.run.story.talents -- 5041
				____temp_154 = (____opt_152 and ____opt_152.deferred) == true -- 5041
			end -- 5041
			if ____temp_154 then -- 5041
				self:triggerDeferredEscort3Draft() -- 5042
			end -- 5042
		end -- 5042
	end -- 5042
	if wr.key == "escort3" then -- 5046
		if input.interact.pressed and self:inCraftBenchReach() then -- 5047
			self:openCraftBench() -- 5048
			return -- 5049
		end -- 5049
		local ____temp_157 = self.storyRoute == "soldier" -- 5051
		if ____temp_157 then -- 5051
			local ____opt_155 = self.run.story.talents -- 5051
			____temp_157 = (____opt_155 and ____opt_155.deferred) == true -- 5051
		end -- 5051
		if ____temp_157 and p.x >= wr.minX + 940 then -- 5051
			self:triggerDeferredEscort3Draft() -- 5052
		end -- 5052
	end -- 5052
	local i = 0 -- 5056
	do -- 5056
		i = 0 -- 5057
		while i < #self.pickups do -- 5057
			do -- 5057
				local pk = self.pickups[i + 1] -- 5058
				if self.run.taken[pk.id] == true then -- 5059
					goto __continue845 -- 5060
				end -- 5060
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5062
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5063
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5064
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5065
					goto __continue845 -- 5066
				end -- 5066
				if not self:addItem(pk.kind) then -- 5068
					if not self.rejectedPickupsInReach[pk.id] then -- 5070
						self.rejectedPickupsInReach[pk.id] = true -- 5071
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5072
						self:log("满包拒绝 " .. pk.kind) -- 5073
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5074
					end -- 5074
					goto __continue845 -- 5076
				end -- 5076
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5078
				self.run.taken[pk.id] = true -- 5079
				self:flashSet("拾取 " .. pk.label, 1) -- 5080
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5081
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5082
			end -- 5082
			::__continue845:: -- 5082
			i = i + 1 -- 5057
		end -- 5057
	end -- 5057
	self.calmConsumed = false -- 5085
	local ____temp_163 = self.partner.alive and self.run.joined -- 5086
	if ____temp_163 then -- 5086
		local ____opt_158 = self.room.campaign -- 5087
		local ____temp_162 = (____opt_158 and ____opt_158.chapter) == "S" -- 5087
		if not ____temp_162 then -- 5087
			local ____opt_160 = self.room.campaign -- 5087
			____temp_162 = (____opt_160 and ____opt_160.chapter) == "C" -- 5087
		end -- 5087
		____temp_163 = ____temp_162 -- 5086
	end -- 5086
	if ____temp_163 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5086
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5089
		local hadK1 = self.escort.knock1 -- 5090
		local hadK2 = self.escort.knock2 -- 5091
		self.calmConsumed = self.escort:update( -- 5092
			input, -- 5092
			p.x, -- 5092
			p.facing, -- 5092
			self.partner.x, -- 5092
			dist -- 5092
		) -- 5092
		if not hadK1 and self.escort.knock1 then -- 5093
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5094
		end -- 5094
		if not hadK2 and self.escort.knock2 then -- 5096
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5097
		end -- 5097
		self.partner.crouch = self.escort.crouchPose -- 5099
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5100
	end -- 5100
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5102
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5103
		self:campaignInteract() -- 5104
	end -- 5104
	self:stepCampaignCart(dt, input) -- 5106
	self:stepCampaignGoal() -- 5107
	self:campaignCheckpoint() -- 5108
end -- 4982
function Play.prototype.campaignCheckpoint(self) -- 5112
	local i = 0 -- 5113
	do -- 5113
		i = 0 -- 5114
		while i < #self.room.marks do -- 5114
			do -- 5114
				local m = self.room.marks[i + 1] -- 5115
				if m.kind ~= 0 then -- 5116
					goto __continue856 -- 5117
				end -- 5117
				local dx = self.player.x - m.x -- 5119
				local dy = self.player.y - m.y -- 5120
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5121
					self.checkpoint = m.x -- 5122
					self:captureCheckpoint(m.x) -- 5123
					self:flashSet("检查点", 1) -- 5124
				end -- 5124
			end -- 5124
			::__continue856:: -- 5124
			i = i + 1 -- 5114
		end -- 5114
	end -- 5114
end -- 5112
function Play.prototype.campaignInteract(self) -- 5130
	local b = self:nearbyCampaignMechanism() -- 5131
	if b ~= nil then -- 5132
		self:useInteract(b) -- 5133
		return -- 5134
	end -- 5134
	if self:useTacticalItem() then -- 5136
		return -- 5137
	end -- 5137
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5139
end -- 5130
function Play.prototype.useInteract(self, b) -- 5142
	local kind = b.interact == nil and "" or b.interact.kind -- 5143
	local wr = self.room -- 5144
	if kind == "open_board" then -- 5145
		b.broken = true -- 5146
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5147
		for ____, cover in ipairs(self.boxes) do -- 5148
			if cover.id == "s2_board_cover" then -- 5149
				cover.broken = false -- 5150
				cover.hidden = false -- 5151
			end -- 5151
		end -- 5151
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5154
		self.run.joined = true -- 5155
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5156
		self:log("放下窗板") -- 5157
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5158
		return -- 5159
	end -- 5159
	if kind == "lower_curtain" then -- 5161
		for ____, curtain in ipairs(self.boxes) do -- 5162
			if curtain.id == "c2_curtain" then -- 5163
				curtain.broken = false -- 5164
				curtain.hidden = false -- 5165
			end -- 5165
		end -- 5165
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5168
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5169
		self:log("放下木帘") -- 5170
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5171
		return -- 5172
	end -- 5172
	if kind == "raise_latch" then -- 5174
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5175
		if isGranaryLatch and not self.cartDocked then -- 5176
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5177
			return -- 5178
		end -- 5178
		b.broken = true -- 5180
		self.objectiveDone = true -- 5181
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5183
			self.run.c1Latch = true -- 5184
			self.run.joined = true -- 5185
			for ____, door in ipairs(self.boxes) do -- 5186
				if door.id == "c1_door" then -- 5187
					door.broken = true -- 5188
				end -- 5188
			end -- 5188
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5191
		else -- 5191
			self.run.c2Latch = true -- 5193
			self.run.joined = true -- 5194
			for ____, door in ipairs(self.boxes) do -- 5195
				if door.id == "c2_gate_door" then -- 5196
					door.broken = true -- 5197
				end -- 5197
			end -- 5197
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5200
		end -- 5200
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5202
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5203
		self:log("抬闩") -- 5204
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5205
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5206
	end -- 5206
end -- 5142
function Play.prototype.stepCampaignCart(self, dt, input) -- 5211
	local wr = self.room -- 5212
	local c = wr.cart -- 5213
	if c.bodyW <= 0 then -- 5214
		return -- 5215
	end -- 5215
	local p = self.player -- 5217
	local handleX = self.cartAxle + c.handleOffset -- 5218
	if not self.gripping then -- 5219
		local ____temp_164 -- 5220
		if wr.key == "city_night" then -- 5220
			____temp_164 = self.run.c2Latch == true -- 5220
		else -- 5220
			____temp_164 = self.objectiveDone -- 5220
		end -- 5220
		local cartBlocked = ____temp_164 -- 5220
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5221
			self.gripping = true -- 5223
			self:flashSet("握住车柄 · 往右推车", 1) -- 5224
		end -- 5224
		return -- 5226
	end -- 5226
	if input.interact.pressed then -- 5228
		self.gripping = false -- 5229
		self:flashSet("松手", 0.5) -- 5230
		return -- 5231
	end -- 5231
	if not self.cartDocked then -- 5233
		if input.moveX ~= 0 and not self:stuckCart() then -- 5234
			self.cartAxle = math.max( -- 5235
				c.startX, -- 5235
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5235
			) -- 5235
		end -- 5235
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5239
			self.cartExposed = true -- 5240
			local gun = nil -- 5241
			local gi = 0 -- 5242
			do -- 5242
				gi = 0 -- 5243
				while gi < #self.enemies do -- 5243
					local e = self.enemies[gi + 1] -- 5244
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5245
						gun = e -- 5246
						break -- 5247
					end -- 5247
					gi = gi + 1 -- 5243
				end -- 5243
			end -- 5243
			if gun ~= nil then -- 5250
				self:campaignEnemyFire(gun) -- 5251
			end -- 5251
		end -- 5251
		p.x = self.cartAxle + c.handleOffset -- 5254
		p.y = c.baseY -- 5255
		p.depth = c.depth or 0 -- 5256
		p.vx = 0 -- 5257
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5258
			self.cartAxle = c.endX -- 5259
			self.cartDocked = true -- 5260
			self.gripping = false -- 5261
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5262
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5263
			self:flashSet("车轮入窝", 1.2) -- 5264
			self:log("车轮入窝") -- 5265
		end -- 5265
	end -- 5265
end -- 5211
function Play.prototype.stuckCart(self) -- 5271
	local i = 0 -- 5272
	do -- 5272
		i = 0 -- 5273
		while i < #self.boxes do -- 5273
			do -- 5273
				local b = self.boxes[i + 1] -- 5274
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5275
					goto __continue896 -- 5276
				end -- 5276
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5278
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5279
					return true -- 5280
				end -- 5280
			end -- 5280
			::__continue896:: -- 5280
			i = i + 1 -- 5273
		end -- 5273
	end -- 5273
	return false -- 5283
end -- 5271
function Play.prototype.stepCampaignGoal(self) -- 5287
	local wr = self.room -- 5288
	local c = wr.campaign -- 5289
	if c == nil then -- 5290
		return -- 5291
	end -- 5291
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5293
		self.objectiveDone = true -- 5294
	end -- 5294
	if c.goal == "reach_exit" then -- 5296
		self.objectiveDone = true -- 5297
	end -- 5297
	if not self.objectiveDone then -- 5299
		return -- 5300
	end -- 5300
	local p = self.player -- 5302
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5303
	if p.x < c.exitX then -- 5304
		return -- 5305
	end -- 5305
	if not partnerOk then -- 5307
		if self.flash == "" then -- 5308
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5309
		end -- 5309
		return -- 5311
	end -- 5311
	if self.run.story.segments[wr.key] ~= true then -- 5314
		self.run.story.segments[wr.key] = true -- 5315
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5316
	end -- 5316
	if wr.key == "escort5" or wr.key == "north_road" then -- 5319
		self.run.story.segments.escort5 = true -- 5320
		self.escortDone = true -- 5321
		self.run.story.escortDone = true -- 5322
	end -- 5322
	if c.next ~= nil and c.next ~= "" then -- 5324
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5325
		self:flashSet("过关 · " .. c.next, 1.2) -- 5326
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5327
		self:requestRoom("gate", "军粮棚出口") -- 5329
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5330
	elseif not self.run.finished then -- 5331
		self.run.finished = true -- 5332
		self:flashSet( -- 5333
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5333
			2 -- 5333
		) -- 5333
		self:log("军粮棚清完 · 回城门") -- 5334
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5335
	end -- 5335
end -- 5287
function Play.prototype.stepCampaignPartner(self, dt) -- 5340
	local a = self.partner -- 5341
	local wr = self.room -- 5342
	local cp = wr.companion -- 5343
	if not a.alive then -- 5344
		return -- 5345
	end -- 5345
	local p = self.player -- 5347
	if self.craftBench.active then -- 5349
		a.vx = 0 -- 5350
		a.depthSpeed = 0 -- 5351
		return -- 5352
	end -- 5352
	if self.escort.stopped then -- 5355
		a.vx = 0 -- 5356
		a.depthSpeed = 0 -- 5357
		a.crouch = true -- 5358
		a.h = CHILD_CROUCH_H -- 5359
		self:fallY(a, dt) -- 5360
		return -- 5361
	end -- 5361
	local wait = false -- 5363
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 5364
	local targetDepth = p.depth -- 5365
	if self.run.joined == false then -- 5366
		wait = true -- 5367
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5368
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5369
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5370
		wait = true -- 5371
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5372
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5373
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5374
		wait = true -- 5375
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5376
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5377
	end -- 5377
	local bypass = cp and cp.groundBypass -- 5379
	if bypass ~= nil then -- 5380
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5382
			targetX = math.min( -- 5383
				targetX, -- 5383
				math.max(a.x, p.x - 52) -- 5383
			) -- 5383
		end -- 5383
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5385
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5388
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5389
		local lastDepth = a.depth -- 5390
		local lastX = a.x -- 5391
		a.h = CHILD_H -- 5392
		a.crouch = false -- 5393
		self:slideDepth( -- 5394
			a, -- 5394
			math.max( -- 5394
				-depthStep, -- 5394
				math.min(depthStep, walkDepth - lastDepth) -- 5394
			) -- 5394
		) -- 5394
		local dx = targetX - a.x -- 5395
		if math.abs(dx) > (wait and 18 or 74) then -- 5396
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5397
			a.facing = dx > 0 and 1 or -1 -- 5398
			self:slideX( -- 5399
				a, -- 5399
				a.facing * math.min( -- 5399
					math.abs(dx), -- 5399
					speed * dt -- 5399
				) -- 5399
			) -- 5399
		end -- 5399
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5401
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5402
		self:fallY(a, dt) -- 5403
		return -- 5404
	end -- 5404
	local dx = targetX - a.x -- 5406
	local stopTol = wait and 18 or 74 -- 5407
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 5408
	local ____temp_169 -- 5409
	if moveDir ~= 0 then -- 5409
		____temp_169 = self:findBlockingHighBox(a, moveDir) -- 5409
	else -- 5409
		____temp_169 = nil -- 5409
	end -- 5409
	local highBlocker = ____temp_169 -- 5409
	if self.partnerStuck > 0.3 then -- 5410
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 5412
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 5413
		self:slideDepth(a, laneDepth - a.depth) -- 5414
		self:slideX(a, a.facing * 12) -- 5415
		self.partnerLaneHold = 1.1 -- 5416
		self.partnerStuck = 0 -- 5417
	end -- 5417
	if self.partnerLaneHold > 0 then -- 5419
		self.partnerLaneHold = self.partnerLaneHold - dt -- 5420
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 5421
	elseif highBlocker ~= nil then -- 5422
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 5423
		if bypassDepth ~= nil then -- 5424
			targetDepth = bypassDepth -- 5425
		end -- 5425
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 5427
		targetDepth = a.depth -- 5428
	end -- 5428
	local dz = targetDepth - a.depth -- 5430
	if math.abs(dz) > 2 then -- 5431
		local prevD = a.depth -- 5432
		local step = math.max( -- 5433
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 5433
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 5433
		) -- 5433
		self:slideDepth(a, step) -- 5434
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 5435
	else -- 5435
		a.depthSpeed = 0 -- 5437
	end -- 5437
	if moveDir ~= 0 then -- 5439
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5440
		local before = a.x -- 5441
		a.vx = moveDir * speed -- 5442
		a.facing = moveDir -- 5443
		self:slideX(a, a.vx * dt) -- 5444
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 5446
			a.vy = CHILD_JUMP -- 5447
			a.onGround = false -- 5448
		end -- 5448
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 5450
	else -- 5450
		a.vx = 0 -- 5452
		self.partnerStuck = 0 -- 5453
	end -- 5453
	a.h = CHILD_H -- 5455
	a.crouch = false -- 5456
	self:fallY(a, dt) -- 5457
end -- 5340
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5461
	local p = self.player -- 5462
	local i = 0 -- 5463
	do -- 5463
		i = 0 -- 5464
		while i < #self.enemies and not self.escortFailed do -- 5464
			do -- 5464
				local e = self.enemies[i + 1] -- 5465
				if e.kind == "target" then -- 5466
					if not e.alive then -- 5468
						if e.hitT > 0 then -- 5469
							e.hitT = e.hitT - dt -- 5470
						end -- 5470
						if e.hitT <= 0 then -- 5472
							e.alive = true -- 5473
							e.hitT = 0 -- 5474
						end -- 5474
					end -- 5474
					goto __continue934 -- 5477
				end -- 5477
				if not e.alive then -- 5479
					goto __continue934 -- 5480
				end -- 5480
				if e.kind == "breaker" then -- 5482
					self:stepBreaker(e, dt) -- 5483
					goto __continue934 -- 5484
				end -- 5484
				if e.kind == "shield" then -- 5486
					self:stepShield(e, dt, input) -- 5487
					goto __continue934 -- 5488
				end -- 5488
				local dx = e.x - p.x -- 5491
				if not e.awake then -- 5492
					if math.abs(dx) > 520 then -- 5493
						goto __continue934 -- 5494
					end -- 5494
					e.awake = true -- 5496
					e.fireCd = 48 -- 5497
					goto __continue934 -- 5498
				end -- 5498
				if math.abs(dx) > ENEMY_RANGE then -- 5500
					goto __continue934 -- 5501
				end -- 5501
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5505
					goto __continue934 -- 5506
				end -- 5506
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5508
					goto __continue934 -- 5509
				end -- 5509
				if self:blockedShot(e, p) then -- 5511
					if e.warnT > 0 then -- 5514
						e.warnT = 0 -- 5515
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5516
					end -- 5516
					goto __continue934 -- 5518
				end -- 5518
				if e.warnT > 0 then -- 5520
					e.warnT = e.warnT - 1 -- 5521
					if e.warnT <= 0 then -- 5522
						self:campaignEnemyFire(e) -- 5523
					end -- 5523
				elseif e.fireCd > 0 then -- 5525
					e.fireCd = e.fireCd - 1 -- 5526
					if e.fireCd <= 0 then -- 5527
						e.warnT = WARN_TICKS -- 5528
					end -- 5528
				else -- 5528
					e.fireCd = 40 -- 5531
				end -- 5531
			end -- 5531
			::__continue934:: -- 5531
			i = i + 1 -- 5464
		end -- 5464
	end -- 5464
end -- 5461
function Play.prototype.blockedShot(self, e, p) -- 5537
	local eDepth = e.depth or 0 -- 5538
	local ex = e.x -- 5539
	local ey = e.y + e.h * 0.62 -- 5541
	local px = p.x -- 5542
	local py = p.y + p.h * 0.55 -- 5543
	local dx = px - ex -- 5544
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5545
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5546
	if len < 0.01 then -- 5547
		return false -- 5548
	end -- 5548
	local ray = { -- 5552
		x = ex, -- 5553
		y = ey, -- 5553
		dx = dx / len, -- 5554
		dy = (py - ey) / len, -- 5554
		depth = eDepth, -- 5555
		dDepth = (p.depth - eDepth) / len -- 5555
	} -- 5555
	local best = -1 -- 5557
	local j = 0 -- 5558
	do -- 5558
		j = 0 -- 5559
		while j < #self.boxes do -- 5559
			do -- 5559
				local b = self.boxes[j + 1] -- 5560
				if b.broken == true or b.passable == true or b.hidden == true then -- 5561
					goto __continue957 -- 5562
				end -- 5562
				if b.id == "braced_shield" then -- 5566
					goto __continue957 -- 5567
				end -- 5567
				local t = hitBox(ray, b) -- 5569
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5572
					best = t -- 5573
				end -- 5573
			end -- 5573
			::__continue957:: -- 5573
			j = j + 1 -- 5559
		end -- 5559
	end -- 5559
	return best >= 0 -- 5576
end -- 5537
function Play.prototype.campaignEnemyFire(self, e) -- 5579
	local p = self.player -- 5580
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5581
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5582
		local ____self_bracedShield_170, ____hp_171 = self.bracedShield, "hp" -- 5583
		____self_bracedShield_170[____hp_171] = ____self_bracedShield_170[____hp_171] - 1 -- 5583
		if self.bracedShield.hp <= 0 then -- 5584
			self.boxes = __TS__ArrayFilter( -- 5585
				self.boxes, -- 5585
				function(____, b) return b.id ~= "braced_shield" end -- 5585
			) -- 5585
			self.bracedShield = nil -- 5586
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5587
		else -- 5587
			self:flashSet( -- 5589
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5589
				1 -- 5589
			) -- 5589
		end -- 5589
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5591
		return -- 5592
	end -- 5592
	if self:blockedShot(e, p) then -- 5594
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5595
		return -- 5596
	end -- 5596
	local cover = self:blockedByCover(e, p) -- 5598
	if cover ~= nil and self.coverHug then -- 5599
		self.coveredFlash = 0.5 -- 5600
		self:flashSet("掩体挡下", 0.6) -- 5601
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5602
		return -- 5607
	end -- 5607
	if self.invulnT > 0 then -- 5609
		return -- 5610
	end -- 5610
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5612
	self.craftT = 0 -- 5613
	self.hp = self.hp - 1 -- 5614
	self:emit("actorHit", { -- 5615
		target = "player", -- 5615
		amount = 1, -- 5615
		hp = self.hp, -- 5615
		maxHp = self.maxHp, -- 5615
		enemyX = e.x -- 5615
	}) -- 5615
	self:flashSet( -- 5616
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5616
		0.8 -- 5616
	) -- 5616
	if self.hp <= 0 then -- 5617
		self:campaignFailed() -- 5618
	end -- 5618
end -- 5579
function Play.prototype.stepShield(self, e, dt, input) -- 5623
	local p = self.player -- 5624
	local dx = p.x - e.x -- 5625
	local adx = math.abs(dx) -- 5626
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5629
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5630
	if adx > 44 then -- 5631
		local before = e.x -- 5632
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5633
		local nextX = math.max( -- 5634
			self.room.minX + 16, -- 5634
			math.min(self.room.maxX - 16, e.x + stepX) -- 5634
		) -- 5634
		if not self:enemyBlockedAtX(e, nextX) then -- 5635
			e.x = nextX -- 5636
		end -- 5636
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5638
			e.depth = math.max( -- 5640
				-32, -- 5640
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5640
			) -- 5640
		end -- 5640
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5642
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5645
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5646
		if not rollDodges and self.invulnT <= 0 then -- 5647
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5648
			self.craftT = 0 -- 5649
			self.hp = self.hp - 1 -- 5650
			self:emit("actorHit", { -- 5651
				target = "player", -- 5651
				amount = 1, -- 5651
				hp = self.hp, -- 5651
				maxHp = self.maxHp, -- 5651
				enemyX = e.x -- 5651
			}) -- 5651
			self:flashSet( -- 5652
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5652
				0.8 -- 5652
			) -- 5652
			if self.hp <= 0 then -- 5653
				self:campaignFailed() -- 5654
				return -- 5655
			end -- 5655
		end -- 5655
		e.swingT = 70 -- 5658
	end -- 5658
	if (e.swingT or 0) > 0 then -- 5660
		e.swingT = (e.swingT or 0) - 1 -- 5661
	end -- 5661
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5663
		local dd = p.depth - (e.depth or 0) -- 5664
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5665
	end -- 5665
end -- 5623
function Play.prototype.stepBreaker(self, e, dt) -- 5670
	local p = self.player -- 5671
	if e.awake ~= true then -- 5672
		if math.abs(p.x - e.x) < 560 then -- 5673
			e.awake = true -- 5674
		else -- 5674
			return -- 5676
		end -- 5676
	end -- 5676
	local target = nil -- 5679
	local bestD = 1000000000 -- 5680
	local i = 0 -- 5681
	do -- 5681
		i = 0 -- 5682
		while i < #self.boxes do -- 5682
			do -- 5682
				local b = self.boxes[i + 1] -- 5683
				if b.breakable == nil or b.broken == true then -- 5684
					goto __continue984 -- 5685
				end -- 5685
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5687
				if d < bestD then -- 5688
					bestD = d -- 5689
					target = b -- 5690
				end -- 5690
			end -- 5690
			::__continue984:: -- 5690
			i = i + 1 -- 5682
		end -- 5682
	end -- 5682
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5693
	local dx = tx - e.x -- 5694
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5695
	if math.abs(dx) > reach then -- 5696
		local before = e.x -- 5697
		local nextX = math.max( -- 5698
			self.room.minX + 16, -- 5698
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5698
		) -- 5698
		if not self:enemyBlockedAtX(e, nextX) then -- 5699
			e.x = nextX -- 5700
		end -- 5700
		if math.abs(e.x - before) < 0.3 then -- 5702
			e.depth = math.max( -- 5703
				-32, -- 5703
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5703
			) -- 5703
		end -- 5703
	elseif (e.swingT or 0) <= 0 then -- 5705
		e.swingT = 64 -- 5706
		if target ~= nil then -- 5707
			self:damageProp(target, 2) -- 5708
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5709
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5711
			self.craftT = 0 -- 5712
			self.hp = self.hp - 1 -- 5713
			self:emit("actorHit", { -- 5714
				target = "player", -- 5714
				amount = 1, -- 5714
				hp = self.hp, -- 5714
				maxHp = self.maxHp, -- 5714
				enemyX = e.x -- 5714
			}) -- 5714
			self:flashSet("破障手近身", 0.8) -- 5715
			if self.hp <= 0 then -- 5716
				self:campaignFailed() -- 5717
				return -- 5718
			end -- 5718
		end -- 5718
	end -- 5718
	if (e.swingT or 0) > 0 then -- 5722
		e.swingT = (e.swingT or 0) - 1 -- 5723
	end -- 5723
end -- 5670
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5728
	local half = e.w * 0.5 -- 5729
	local d = e.depth or 0 -- 5730
	local i = 0 -- 5731
	do -- 5731
		i = 0 -- 5732
		while i < #self.boxes do -- 5732
			do -- 5732
				local b = self.boxes[i + 1] -- 5733
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5734
					goto __continue997 -- 5735
				end -- 5735
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5737
					goto __continue997 -- 5738
				end -- 5738
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5740
					return true -- 5741
				end -- 5741
			end -- 5741
			::__continue997:: -- 5741
			i = i + 1 -- 5732
		end -- 5732
	end -- 5732
	return false -- 5744
end -- 5728
function Play.prototype.campaignFailed(self) -- 5747
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 5749
		local p = self.player -- 5750
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 5751
		self.hp = self.maxHp -- 5754
		self.invulnT = INVULN_RESPAWN_TICKS -- 5755
		self.reloadT = 0 -- 5756
		self:closeReloadPuzzle() -- 5757
		self.gripping = false -- 5758
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 5759
		self:placeActorSafely(p, respawnX, 0, 0) -- 5760
		if not self.carryOn and self.partner.alive then -- 5761
			self:placeActorSafely( -- 5762
				self.partner, -- 5762
				math.max(self.room.minX + 30, respawnX - 46), -- 5762
				0, -- 5762
				0 -- 5762
			) -- 5762
		elseif self.carryOn then -- 5763
			self:carryPose() -- 5764
		end -- 5764
		self.cam.x = p.x -- 5766
		local ei = 0 -- 5767
		do -- 5767
			ei = 0 -- 5768
			while ei < #self.enemies do -- 5768
				do -- 5768
					local e = self.enemies[ei + 1] -- 5769
					if not e.alive or e.x < respawnX - 120 then -- 5770
						goto __continue1006 -- 5771
					end -- 5771
					e.x = e.homeX == nil and e.x or e.homeX -- 5773
					e.warnT = 0 -- 5774
					e.fireCd = 45 -- 5775
					e.swingT = 0 -- 5776
					e.awake = false -- 5777
				end -- 5777
				::__continue1006:: -- 5777
				ei = ei + 1 -- 5768
			end -- 5768
		end -- 5768
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5779
		return -- 5780
	end -- 5780
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5785
		if self.escortFailed then -- 5786
			return -- 5786
		end -- 5786
		if self.useEscortDeathSummary then -- 5787
			local story = self.run.story -- 5788
			local st = story.talents -- 5789
			local ranksCopy = { -- 5790
				vitality = st and st.ranks.vitality or 0, -- 5791
				guard = st and st.ranks.guard or 0, -- 5792
				stride = st and st.ranks.stride or 0, -- 5793
				focus = st and st.ranks.focus or 0, -- 5794
				push_force = st and st.ranks.push_force or 0, -- 5795
				echo_wide = st and st.ranks.echo_wide or 0, -- 5796
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5797
				salvage = st and st.ranks.salvage or 0 -- 5798
			} -- 5798
			local cleared = 0 -- 5800
			local segKeys = { -- 5801
				"escort1", -- 5801
				"escort2", -- 5801
				"escort3", -- 5801
				"escort4", -- 5801
				"escort5" -- 5801
			} -- 5801
			local si = 0 -- 5802
			do -- 5802
				si = 0 -- 5803
				while si < #segKeys do -- 5803
					if story.segments[segKeys[si + 1]] == true then -- 5804
						cleared = cleared + 1 -- 5805
					end -- 5805
					si = si + 1 -- 5803
				end -- 5803
			end -- 5803
			self.escortFailed = true -- 5808
			self.escortFailedTicks = 0 -- 5809
			self.talentModalActive = false -- 5810
			self.craftBench.active = false -- 5811
			self.reloadT = 0 -- 5812
			self:closeReloadPuzzle() -- 5813
			self.gripping = false -- 5814
			self.escortSummary = { -- 5815
				roomKey = self.room.key, -- 5816
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5817
				seed = st ~= nil and st.randomState or self.run.seed, -- 5818
				equippedWeapon = self.equippedWeapon, -- 5819
				segmentsCleared = cleared, -- 5820
				ranks = ranksCopy -- 5821
			} -- 5821
			self:resetEscortAttempt() -- 5823
			self:flashSet("折返山道 · 重整再赴", 2) -- 5824
			self:log("男主线折返 · 展示小结") -- 5825
			self:emit("campaignFailed", { -- 5826
				room = self.room.key, -- 5827
				hp = 0, -- 5827
				maxHp = self.maxHp, -- 5827
				reset = true, -- 5828
				to = "escort1", -- 5828
				route = self.storyRoute, -- 5828
				summary = true -- 5828
			}) -- 5828
			return -- 5830
		end -- 5830
		self:restartEscortRun() -- 5832
		return -- 5833
	end -- 5833
	local p = self.player -- 5835
	self.hp = self.maxHp -- 5836
	self.invulnT = INVULN_RESPAWN_TICKS -- 5837
	self.reloadT = 0 -- 5838
	self:closeReloadPuzzle() -- 5839
	self.gripping = false -- 5840
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5841
	self:log("被击倒") -- 5842
	p.x = self.room.minX + 90 -- 5843
	p.y = 0 -- 5844
	p.depth = 0 -- 5845
	p.vx = 0 -- 5846
	p.vy = 0 -- 5847
	p.onGround = true -- 5848
	p.rollT = 0 -- 5849
	self.partner.x = p.x - 50 -- 5850
	self.partner.y = 0 -- 5851
	self.partner.depth = 0 -- 5852
	self.cam.x = p.x -- 5853
	local i = 0 -- 5854
	do -- 5854
		i = 0 -- 5855
		while i < #self.enemies do -- 5855
			do -- 5855
				local e = self.enemies[i + 1] -- 5856
				if not e.alive then -- 5857
					goto __continue1015 -- 5858
				end -- 5858
				e.x = e.homeX == nil and e.x or e.homeX -- 5860
				e.warnT = 0 -- 5861
				e.fireCd = 40 -- 5862
				e.swingT = 0 -- 5863
				e.awake = false -- 5864
			end -- 5864
			::__continue1015:: -- 5864
			i = i + 1 -- 5855
		end -- 5855
	end -- 5855
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5866
end -- 5747
function Play.prototype.isEscortRoom(self) -- 5870
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5871
end -- 5870
function Play.prototype.confirmEscortRestart(self) -- 5875
	if not self.escortFailed then -- 5876
		return false -- 5877
	end -- 5877
	self:requestRoom("escort1", "男主线失败重开") -- 5879
	return true -- 5880
end -- 5875
function Play.prototype.restartEscortRun(self) -- 5884
	self:resetEscortAttempt() -- 5885
	self:requestRoom("escort1", "男主线失败重开") -- 5886
end -- 5884
function Play.prototype.resetEscortAttempt(self) -- 5894
	local story = self.run.story -- 5895
	local inv = self.run.inventory -- 5896
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5897
	local nextAttempt = prevAttempt + 1 -- 5898
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5899
	if vitBonus > 0 then -- 5900
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5901
		story.maxHp = self.maxHp -- 5902
	end -- 5902
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5904
	self.hp = self.maxHp -- 5905
	story.hp = self.maxHp -- 5906
	story.cp = nil -- 5907
	self.checkpointSnap = nil -- 5908
	story.carry = false -- 5909
	self.carryOn = false -- 5910
	story.craftedWeapon = "" -- 5911
	self.equippedWeapon = "standard_gun" -- 5912
	story.equippedWeapon = "standard_gun" -- 5913
	story.escortDone = false -- 5914
	self.escortDone = false -- 5915
	story.segments = {} -- 5916
	inv.wood = 0 -- 5917
	inv.bell = 0 -- 5918
	inv.scrap = 0 -- 5919
	inv.wedge = 0 -- 5920
	inv.ammo = 0 -- 5921
	inv.quickbelt = 0 -- 5922
	inv.shield = 0 -- 5923
	inv.pass = 0 -- 5924
	local taken = self.run.taken -- 5925
	local keys = __TS__ObjectKeys(taken) -- 5926
	local i = 0 -- 5927
	do -- 5927
		i = 0 -- 5928
		while i < #keys do -- 5928
			local k = keys[i + 1] -- 5929
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5930
				__TS__Delete(taken, k) -- 5931
			end -- 5931
			i = i + 1 -- 5928
		end -- 5928
	end -- 5928
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5934
	do -- 5934
		i = 0 -- 5935
		while i < #propKeys do -- 5935
			local pk = propKeys[i + 1] -- 5936
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5937
				__TS__Delete(self.run.props, pk) -- 5939
			end -- 5939
			i = i + 1 -- 5935
		end -- 5935
	end -- 5935
	self.bracedShield = nil -- 5942
	self.talentModalActive = false -- 5943
	self.run.joined = true -- 5944
	self.reloadT = 0 -- 5945
	self:closeReloadPuzzle() -- 5946
	self.gripping = false -- 5947
	self.sessionDirty = true -- 5948
	self:flashSet( -- 5949
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5949
		2 -- 5949
	) -- 5949
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5950
	if not self.useEscortDeathSummary then -- 5951
		self:emit("campaignFailed", { -- 5952
			room = self.room.key, -- 5953
			hp = 0, -- 5953
			maxHp = self.maxHp, -- 5953
			reset = true, -- 5954
			to = "escort1", -- 5954
			route = self.storyRoute, -- 5954
			attempt = nextAttempt -- 5954
		}) -- 5954
	end -- 5954
end -- 5894
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5960
	local i = 0 -- 5961
	do -- 5961
		i = 0 -- 5962
		while i < #self.enemies do -- 5962
			do -- 5962
				if i == skipIndex then -- 5963
					goto __continue1032 -- 5964
				end -- 5964
				local e = self.enemies[i + 1] -- 5966
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5967
					goto __continue1032 -- 5968
				end -- 5968
				e.awake = true -- 5970
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5971
				e.warnT = 0 -- 5972
			end -- 5972
			::__continue1032:: -- 5972
			i = i + 1 -- 5962
		end -- 5962
	end -- 5962
end -- 5960
function Play.prototype.stepEnemies(self, dt, input) -- 5976
	local i = 0 -- 5977
	do -- 5977
		i = 0 -- 5978
		while i < #self.enemies do -- 5978
			local e = self.enemies[i + 1] -- 5979
			if e.hitT > 0 then -- 5980
				e.hitT = e.hitT - dt -- 5981
			end -- 5981
			i = i + 1 -- 5978
		end -- 5978
	end -- 5978
	if self.coveredFlash > 0 then -- 5984
		self.coveredFlash = self.coveredFlash - dt -- 5985
	end -- 5985
	if self.isCampaign or self:isCityExplore() then -- 5987
		self:stepCampaignEnemies(dt, input) -- 5988
		return -- 5989
	end -- 5989
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5992
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5993
		return -- 5994
	end -- 5994
	do -- 5994
		i = 0 -- 5996
		while i < #self.enemies do -- 5996
			do -- 5996
				local e = self.enemies[i + 1] -- 5997
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5998
					goto __continue1043 -- 5999
				end -- 5999
				if e.warnT > 0 then -- 6001
					e.warnT = e.warnT - 1 -- 6002
					if e.warnT <= 0 then -- 6003
						self:enemyFire(e, input) -- 6004
					end -- 6004
					goto __continue1043 -- 6006
				end -- 6006
				if e.fireCd > 0 then -- 6008
					e.fireCd = e.fireCd - 1 -- 6009
					if e.fireCd <= 0 then -- 6010
						e.warnT = WARN_TICKS -- 6011
					end -- 6011
				else -- 6011
					e.warnT = WARN_TICKS -- 6015
				end -- 6015
			end -- 6015
			::__continue1043:: -- 6015
			i = i + 1 -- 5996
		end -- 5996
	end -- 5996
end -- 5976
function Play.prototype.enemyFire(self, e, input) -- 6021
	local p = self.player -- 6022
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 6023
		self:flashSet("枪声响在远处", 0.4) -- 6024
		e.fireCd = FIRE_COOLDOWN -- 6025
		return -- 6026
	end -- 6026
	if self:blockedShot(e, p) then -- 6028
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 6029
		e.fireCd = FIRE_COOLDOWN -- 6030
		return -- 6031
	end -- 6031
	local cover = self:blockedByCover(e, p) -- 6034
	local hugging = cover ~= nil -- 6035
	self.coverBlocking = hugging -- 6036
	local covered = hugging and input.cover.held -- 6037
	if covered then -- 6038
		self.coveredFlash = 0.5 -- 6039
		self:flashSet("掩体挡下", 0.5) -- 6040
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6041
		e.fireCd = FIRE_COOLDOWN -- 6046
		return -- 6047
	end -- 6047
	if self.invulnT > 0 then -- 6049
		e.fireCd = FIRE_COOLDOWN -- 6050
		return -- 6051
	end -- 6051
	self.invulnT = INVULN_HIT_TICKS -- 6053
	self.hp = self.hp - 1 -- 6054
	self:emit("actorHit", { -- 6055
		target = "player", -- 6055
		amount = 1, -- 6055
		hp = self.hp, -- 6055
		maxHp = self.maxHp, -- 6055
		enemyX = e.x -- 6055
	}) -- 6055
	self:flashSet( -- 6056
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6056
		0.7 -- 6056
	) -- 6056
	e.fireCd = FIRE_COOLDOWN -- 6057
	if self.hp <= 0 then -- 6058
		if self.room.key == "tutorial" then -- 6059
			self.hp = 1 -- 6060
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6061
		else -- 6061
			self:gateFailed() -- 6063
		end -- 6063
	end -- 6063
end -- 6021
function Play.prototype.blockedByCover(self, enemy, p) -- 6069
	local b = self:coverAt(p) -- 6070
	if b == nil then -- 6071
		return nil -- 6072
	end -- 6072
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6074
end -- 6069
function Play.prototype.gateFailed(self) -- 6078
	local ____temp_188 -- 6079
	if self.room.story == nil then -- 6079
		____temp_188 = nil -- 6079
	else -- 6079
		____temp_188 = self.room.story.gate -- 6079
	end -- 6079
	local g = ____temp_188 -- 6079
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6080
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6081
	self.gateTick = 0 -- 6082
	self.gateSpawned = 0 -- 6083
	self.enemies = {} -- 6084
	self.gateFailCount = self.gateFailCount + 1 -- 6085
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6087
	self.player.y = 0 -- 6088
	self.player.vy = 0 -- 6089
	self.player.depth = 0 -- 6090
	self.player.depthSpeed = 0 -- 6091
	self.player.onGround = true -- 6092
	self.player.crouch = false -- 6093
	self.player.h = SOLDIER_H -- 6094
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6095
	self.partner.y = 0 -- 6096
	self.partner.vy = 0 -- 6097
	self.partner.depth = 0 -- 6098
	self.partner.depthSpeed = 0 -- 6099
	self.partner.onGround = true -- 6100
	self.cam.x = self.player.x -- 6101
	self.phase = "gate-idle" -- 6102
	self.phaseTick = 0 -- 6103
	self.coverHug = false -- 6104
	self.coverBlocking = false -- 6105
	self.coverEntity = "" -- 6106
	self.gateNeedConfirm = true -- 6107
	self.gateRestartArmed = false -- 6108
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6109
end -- 6078
function Play.prototype.finishOutsideCart(self) -- 6113
	self.redCartMemoryT = 30 -- 6114
	if self.run.story ~= nil then -- 6115
		self.run.story.segments.outside_cart = true -- 6116
		self.run.story.segments.outside_memory = true -- 6117
	end -- 6117
	self.sessionDirty = true -- 6119
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6120
end -- 6113
function Play.prototype.stepInteract(self, dt, input) -- 6123
	local p = self.player -- 6124
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6125
	local calmUsed = self.calmConsumed -- 6126
	self.calmConsumed = false -- 6127
	local calming = self.escort.state == "calming" -- 6129
	self.focusCart = false -- 6130
	if self.room.key == "outside" then -- 6131
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6132
	end -- 6132
	if not calmUsed and not calming then -- 6135
		self:stepCart(dt, input) -- 6136
	end -- 6136
	if calmUsed then -- 6140
		self:flashSet("安抚 · 敲两下", 0.8) -- 6141
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6142
		if self.knockT > 0 then -- 6145
			self.knocks = self.knocks + 1 -- 6146
		else -- 6146
			self.knocks = 1 -- 6148
		end -- 6148
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6150
		self.knockT = 1.2 -- 6151
		if self.knocks >= 2 then -- 6152
			self:flashSet("敲两下", 0.8) -- 6153
			self.knocks = 0 -- 6154
		else -- 6154
			self:flashSet("敲一下", 0.5) -- 6156
		end -- 6156
	elseif self.knockT > 0 then -- 6158
		self.knockT = self.knockT - dt -- 6159
		if self.knockT <= 0 then -- 6160
			self.knocks = 0 -- 6161
		end -- 6161
	end -- 6161
	local i = 0 -- 6166
	do -- 6166
		i = 0 -- 6167
		while i < #self.room.marks do -- 6167
			do -- 6167
				local m = self.room.marks[i + 1] -- 6168
				if m.kind ~= 0 then -- 6169
					goto __continue1075 -- 6170
				end -- 6170
				local subjects = {self.partner, self.player} -- 6172
				local k = 0 -- 6173
				do -- 6173
					k = 0 -- 6174
					while k < #subjects do -- 6174
						do -- 6174
							local s = subjects[k + 1] -- 6175
							if not s.alive then -- 6176
								goto __continue1078 -- 6177
							end -- 6177
							local dx = s.x - m.x -- 6179
							local dy = s.y - m.y -- 6180
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6181
								self.checkpoint = m.x -- 6182
								self.checkpointCartAxle = self.cartAxle -- 6183
								if self.isCampaign then -- 6185
									self:captureCheckpoint(m.x) -- 6186
								end -- 6186
								if self.room.cart.bodyW > 0 then -- 6188
									if self.cartDocked then -- 6189
										self:flashSet("检查点 · 车已落窝", 1) -- 6190
									else -- 6190
										self:flashSet("检查点 · 车还没到位", 1) -- 6192
									end -- 6192
								else -- 6192
									self:flashSet("检查点", 1) -- 6195
								end -- 6195
							end -- 6195
						end -- 6195
						::__continue1078:: -- 6195
						k = k + 1 -- 6174
					end -- 6174
				end -- 6174
			end -- 6174
			::__continue1075:: -- 6174
			i = i + 1 -- 6167
		end -- 6167
	end -- 6167
	self:checkCarryGate() -- 6201
end -- 6123
function Play.prototype.bottleAimHeld(self, input) -- 6204
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6205
end -- 6204
function Play.prototype.cancelBottleAim(self, input) -- 6209
	self.aimHold = 0 -- 6210
	self.bottleAimX = -1 -- 6211
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6212
end -- 6209
function Play.prototype.bottleOnShelf(self) -- 6215
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6216
end -- 6215
function Play.prototype.canPickUpBottle(self) -- 6219
	local bottle = self.room.bottle -- 6220
	if bottle == nil or not self:bottleOnShelf() then -- 6221
		return false -- 6221
	end -- 6221
	local dx = self.player.x - bottle.x -- 6222
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6223
	local dz = self.player.depth -- 6224
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 6225
end -- 6219
function Play.prototype.stepVillage(self, dt, input) -- 6229
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 6230
		return -- 6231
	end -- 6231
	local p = self.player -- 6233
	local scav = self.room.scavenger -- 6234
	if input.interact.pressed and self:canPickUpBottle() then -- 6237
		self.hasBottle = true -- 6238
		self:flashSet("拾起瓶子", 0.8) -- 6239
	end -- 6239
	if self.hasBottle then -- 6243
		local kbmMouseAim = input:isKbmMode() and input.inside -- 6244
		local rawAimHeld = self:bottleAimHeld(input) -- 6245
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 6246
		if input.bottleCanceled then -- 6247
			self:cancelBottleAim(input) -- 6248
		elseif self.bottleAimCancelLatch then -- 6249
			self.bottleAimCancelLatch = rawAimHeld -- 6250
		elseif rawAimHeld then -- 6251
			self.aimHold = self.aimHold + dt -- 6252
			if self.aimHold > 1.2 then -- 6253
				self.aimHold = 1.2 -- 6254
			end -- 6254
			local cached = self:bottleEnd() -- 6258
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 6259
				local bx = self.room.basinX -- 6261
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 6262
				if dBasin <= 38 then -- 6263
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 6264
				end -- 6264
			end -- 6264
			self.bottleAimX = cached.x -- 6267
			self.bottleAimY = cached.y -- 6268
			self.bottleAimDepth = cached.depth -- 6269
			self.bottleAimHitBasin = cached.hitBasin -- 6270
		else -- 6270
			if rawAimReleased then -- 6272
				if self.aimHold < 0.12 then -- 6273
					self:flashSet( -- 6274
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 6275
						0.9 -- 6278
					) -- 6278
				else -- 6278
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 6281
					self:throwBottle(____end) -- 6284
				end -- 6284
			end -- 6284
			self:cancelBottleAim() -- 6287
		end -- 6287
	else -- 6287
		self.aimHold = 0 -- 6290
		self.bottleAimX = -1 -- 6291
		self.bottleAimCancelLatch = false -- 6292
	end -- 6292
	local fly = self.bottleFly -- 6297
	if fly ~= nil then -- 6298
		fly.t = fly.t + dt -- 6299
		fly.x = fly.x0 + fly.vx * fly.t -- 6300
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 6301
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 6302
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 6303
			self:landBottle(fly) -- 6304
		end -- 6304
	end -- 6304
	if self.bottleLandT > 0 then -- 6307
		self.bottleLandT = self.bottleLandT - dt -- 6308
	end -- 6308
	if scav ~= nil then -- 6311
		self:stepScav(dt, scav) -- 6312
	end -- 6312
	local line = self.room.passLine -- 6315
	if line ~= nil and not self.passed and p.x >= line then -- 6316
		self.passed = true -- 6317
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 6318
	end -- 6318
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 6321
	if underTable then -- 6322
		self.footHintT = self.footHintT - 1 -- 6323
		if self.footHintT <= 0 then -- 6324
			self.footHintT = 90 -- 6325
			local sdx = self.scavX - p.x -- 6326
			local sdz = self.scavDepth - p.depth -- 6327
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 6328
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 6329
			local heard = self.scavState == "chase" or near and not walkingAway -- 6330
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 6331
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 6332
		end -- 6332
	else -- 6332
		self.footHintT = 0 -- 6335
	end -- 6335
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 6338
		self.ditchHinted = true -- 6339
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 6340
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 6341
	end -- 6341
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 6344
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 6346
		self:requestRoom("forest", "蹲下钻过暗渠") -- 6347
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 6348
	end -- 6348
end -- 6229
function Play.prototype.bottleEnd(self) -- 6353
	if self.bottleMapper ~= nil then -- 6354
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 6355
		hit.x = math.max( -- 6356
			self.room.minX + 12, -- 6356
			math.min(self.room.maxX - 12, hit.x) -- 6356
		) -- 6356
		return hit -- 6357
	end -- 6357
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6359
	local clampedX = math.max( -- 6362
		self.room.minX + 12, -- 6362
		math.min(self.room.maxX - 12, aim.x) -- 6362
	) -- 6362
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 6363
	return {x = clampedX, y = g, depth = 0} -- 6364
end -- 6353
function Play.prototype.throwBottle(self, ____end) -- 6368
	local tx = ____end.x -- 6369
	local ty = ____end.y -- 6370
	local p = self.player -- 6371
	local dir = tx >= p.x and 1 or -1 -- 6373
	p.facing = dir -- 6374
	local x0 = p.x + dir * 10 -- 6375
	local y0 = p.y + p.h * 0.7 -- 6376
	self.bottleTargetX = tx -- 6377
	self.bottleTargetY = ty -- 6378
	self.bottleSurfaceY = ty -- 6379
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 6380
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 6381
	self.bottleFly = { -- 6382
		x = x0, -- 6382
		y = y0, -- 6382
		x0 = x0, -- 6382
		y0 = y0, -- 6382
		vx = vx, -- 6382
		vy = vy, -- 6382
		t = 0, -- 6382
		startDepth = p.depth, -- 6382
		target = ____end -- 6382
	} -- 6382
	self.hasBottle = false -- 6383
	self:flashSet("投出", 0.4) -- 6384
	self:emit( -- 6385
		"bottleThrown", -- 6385
		{ -- 6385
			fromX = x0, -- 6386
			fromY = y0, -- 6387
			targetX = tx, -- 6388
			targetY = ty, -- 6389
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 6390
		} -- 6390
	) -- 6390
end -- 6368
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 6395
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 6396
		return "soft" -- 6397
	end -- 6397
	local ____hitBasin_189 = hitBasin -- 6399
	if ____hitBasin_189 == nil then -- 6399
		____hitBasin_189 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 6399
	end -- 6399
	if ____hitBasin_189 then -- 6399
		return "iron" -- 6400
	end -- 6400
	return "brick" -- 6402
end -- 6395
function Play.prototype.landBottle(self, fly) -- 6406
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 6407
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 6408
	local s = self.room.scavenger -- 6409
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 6410
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 6411
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 6412
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 6413
	self.bottleFly = nil -- 6414
	self.bottleTargetX = -1 -- 6415
	self.bottleTargetY = 0 -- 6416
	self.bottleSurfaceY = -1 -- 6417
	self.bottleLandX = x -- 6418
	self.bottleLandY = y -- 6419
	self.bottleLandDepth = fly.target.depth -- 6420
	self.bottleLandSurface = surface -- 6421
	self.bottleLandT = 0.9 -- 6422
	self:emit("bottleLanded", { -- 6423
		x = x, -- 6424
		y = y, -- 6425
		surface = surface, -- 6426
		heard = heard, -- 6427
		resonance = surface == "iron", -- 6428
		stallTicks = heard and stallTicks or 0, -- 6429
		scavState = self.scavState -- 6430
	}) -- 6430
	self:hearBottle(x, surface, fly.target.depth) -- 6432
end -- 6406
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 6436
	if surface == nil then -- 6436
		surface = "brick" -- 6436
	end -- 6436
	if landDepth == nil then -- 6436
		landDepth = SCAVENGER_DEPTH -- 6436
	end -- 6436
	local s = self.room.scavenger -- 6437
	if s == nil then -- 6438
		return -- 6439
	end -- 6439
	if surface == "soft" then -- 6441
		self:flashSet("落在软土 · 没出声", 0.8) -- 6442
		return -- 6443
	end -- 6443
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 6445
	if math.abs(x - self.scavX) > effRange then -- 6446
		self:flashSet("落地 · 他没听见", 0.6) -- 6447
		return -- 6448
	end -- 6448
	self.scavChase = false -- 6451
	self.scavSee = 0 -- 6452
	self.scavState = "turn" -- 6453
	self.scavT = s.hearTicks -- 6454
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 6455
	local road = self.room.depth -- 6457
	local minD = road ~= nil and road.min + 12 or -40 -- 6458
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 6459
	self.scavTargetDepth = surface == "iron" and math.max( -- 6460
		minD, -- 6461
		math.min(maxD, 14) -- 6461
	) or math.max( -- 6462
		minD, -- 6462
		math.min(maxD, landDepth) -- 6462
	) -- 6462
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 6463
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 6464
end -- 6436
function Play.prototype.stepScav(self, dt, s) -- 6468
	if self.scavState == "chase" then -- 6470
		return -- 6471
	end -- 6471
	if self.scavState == "turn" then -- 6473
		self.scavT = self.scavT - 1 -- 6474
		if self.scavT <= 0 then -- 6475
			self.scavState = "walk" -- 6476
		end -- 6476
		return -- 6478
	end -- 6478
	if self.scavState == "walk" then -- 6480
		local moved = self:moveNpcOnPlane( -- 6481
			self.scavX, -- 6481
			self.scavDepth, -- 6481
			self.scavTargetX, -- 6481
			self.scavTargetDepth, -- 6481
			s.approachSpeed, -- 6481
			dt, -- 6481
			14, -- 6481
			9, -- 6481
			s.h -- 6481
		) -- 6481
		self.scavX = moved.x -- 6482
		self.scavDepth = moved.depth -- 6483
		if moved.arrived then -- 6484
			self.scavState = "stall" -- 6485
			self.scavT = s.stallTicks + self.scavStallBonus -- 6486
			self.scavStallBonus = 0 -- 6487
			return -- 6488
		end -- 6488
		return -- 6490
	end -- 6490
	if self.scavState == "stall" then -- 6492
		self.scavT = self.scavT - 1 -- 6493
		if self.scavT <= 0 then -- 6494
			self.scavState = "back" -- 6495
		end -- 6495
		return -- 6497
	end -- 6497
	if self.scavState == "back" then -- 6499
		local homeX = math.max( -- 6500
			s.x0, -- 6500
			math.min(s.x1, self.scavX) -- 6500
		) -- 6500
		local moved = self:moveNpcOnPlane( -- 6501
			self.scavX, -- 6501
			self.scavDepth, -- 6501
			homeX, -- 6501
			SCAVENGER_DEPTH, -- 6501
			s.approachSpeed, -- 6501
			dt, -- 6501
			14, -- 6501
			9, -- 6501
			s.h -- 6501
		) -- 6501
		self.scavX = moved.x -- 6502
		self.scavDepth = moved.depth -- 6503
		if moved.arrived then -- 6504
			self.scavDepth = SCAVENGER_DEPTH -- 6505
			self.scavState = "patrol" -- 6506
			return -- 6507
		end -- 6507
		return -- 6509
	end -- 6509
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 6511
	if self.scavX >= s.x1 then -- 6512
		self.scavX = s.x1 -- 6513
		self.scavDir = -1 -- 6514
	elseif self.scavX <= s.x0 then -- 6515
		self.scavX = s.x0 -- 6516
		self.scavDir = 1 -- 6517
	end -- 6517
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 6519
	if math.abs(depthBack) > 0.5 then -- 6520
		local maxD = s.patrolSpeed * 0.6 * dt -- 6521
		self.scavDepth = self.scavDepth + math.max( -- 6522
			-maxD, -- 6522
			math.min(maxD, depthBack) -- 6522
		) -- 6522
	end -- 6522
end -- 6468
function Play.prototype.stepCart(self, dt, input) -- 6530
	local p = self.player -- 6531
	local c = self.room.cart -- 6532
	if self.gripping then -- 6534
		if not input.interact.held then -- 6535
			self.gripping = false -- 6536
			self:flashSet("松开车把", 0.4) -- 6537
			return -- 6538
		end -- 6538
	else -- 6538
		if not input.interact.pressed then -- 6541
			return -- 6542
		end -- 6542
		if not self:cartHandleInReach(p) then -- 6544
			return -- 6545
		end -- 6545
		local track = c.depth or 0 -- 6547
		if self:limitDepth(p, track) ~= track then -- 6548
			return -- 6549
		end -- 6549
		p.depth = track -- 6551
		p.depthSpeed = 0 -- 6552
		self.gripping = true -- 6553
		self:flashSet("握住车把", 0.4) -- 6554
		return -- 6555
	end -- 6555
	if self.cartDocked then -- 6558
		return -- 6559
	end -- 6559
	local dir = input.moveX -- 6561
	if dir == 0 then -- 6562
		return -- 6563
	end -- 6563
	local lo = math.min(c.startX, c.endX) -- 6565
	local hi = math.max(c.startX, c.endX) -- 6566
	local next = self.cartAxle + dir * CART_SPEED * dt -- 6567
	if next < lo then -- 6568
		next = lo -- 6569
	end -- 6569
	if next > hi then -- 6571
		next = hi -- 6572
	end -- 6572
	local delta = next - self.cartAxle -- 6574
	if delta == 0 then -- 6575
		return -- 6576
	end -- 6576
	self.cartAxle = next -- 6578
	p.x = p.x + delta -- 6579
	p.facing = dir > 0 and 1 or -1 -- 6580
	self:slideX(p, 0) -- 6581
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 6582
		self.gripping = false -- 6583
		self:flashSet("跟不上了，脱手", 0.6) -- 6584
		return -- 6585
	end -- 6585
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 6587
		self.cartDocked = true -- 6588
		self.gripping = false -- 6589
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 6590
		self:flashSet("车轮落窝", 1.2) -- 6591
		if self.room.key == "outside" then -- 6592
			self:finishOutsideCart() -- 6593
		end -- 6593
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 6595
		self:flashSet("车轮回到起点", 0.5) -- 6596
	end -- 6596
end -- 6530
function Play.prototype.requestRoom(self, key, reason) -- 6604
	if self.wantRoom ~= "" then -- 6607
		return -- 6608
	end -- 6608
	self.wantRoom = key -- 6610
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 6611
end -- 6604
function Play.prototype.checkCarryGate(self) -- 6618
	if self.room.key == "checkpoint" then -- 6619
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 6620
			self.carryCartAxle = self.cartAxle -- 6621
			self.carryCartDocked = self.cartDocked -- 6622
			self:requestRoom("gate", "检查站出口") -- 6623
			self:flashSet("出检查站 · 城门", 1.2) -- 6624
		end -- 6624
		return -- 6626
	end -- 6626
	if self.room.key == "outside" then -- 6628
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 6630
			self.checkpoint = 380 -- 6631
			self.checkpointCartAxle = self.cartAxle -- 6632
			self:flashSet("检查点 · 车已落窝", 1) -- 6633
		end -- 6633
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 6637
			self.carryCartAxle = self.cartAxle -- 6638
			self.carryCartDocked = self.cartDocked -- 6639
			self:requestRoom("village", "墙根走完") -- 6640
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6641
		end -- 6641
	end -- 6641
end -- 6618
function Play.prototype.aimAt(self, wx, wy) -- 6648
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6649
	self.aimX = s.x -- 6650
	self.aimY = s.y -- 6651
end -- 6648
function Play.prototype.shoot(self, a) -- 6654
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 6655
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6656
		return -- 6657
	end -- 6657
	local ox = a.x + a.facing * 8 -- 6659
	local muzzleY = a.y + a.h * 0.72 -- 6660
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6661
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6663
	local dx = aim.x - ox -- 6666
	local dy = aim.y - oy -- 6667
	local len = math.sqrt(dx * dx + dy * dy) -- 6668
	if len < 0.001 then -- 6669
		dx = a.facing -- 6670
		dy = 0 -- 6671
	else -- 6671
		dx = dx / len -- 6673
		dy = dy / len -- 6674
	end -- 6674
	if dx ~= 0 then -- 6676
		a.facing = dx > 0 and 1 or -1 -- 6677
	end -- 6677
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6680
	local hitEnemy = self:raycastEnemies(ray) -- 6681
	local tEnemy = hitEnemy.t -- 6682
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6683
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6684
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6685
	local tWall = solid.t -- 6686
	local rawEffect = self:consumeReloadEffect() -- 6688
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6689
	local reloadEffect = rawEffect -- 6690
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6692
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6693
	self.trace = { -- 6695
		x0 = ox, -- 6695
		y0 = oy, -- 6695
		x1 = ox + dx * t, -- 6695
		y1 = oy + dy * t, -- 6695
		hit = hit -- 6695
	} -- 6695
	self.traceT = 0.12 -- 6696
	self:applyFireDanger(ox) -- 6697
	local killed = false -- 6698
	if hit then -- 6699
		local i = hitEnemy.index -- 6700
		local e = self.enemies[i + 1] -- 6701
		local impactY = oy + dy * tEnemy -- 6702
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6703
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6704
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6705
			local pushRank = self:talentRank("push_force") -- 6706
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6707
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6708
			e.hitT = 0.3 -- 6709
			if reloadEffect == "push" then -- 6710
				local kb = 46 + 24 * pushRank -- 6711
				e.x = math.max( -- 6712
					self.room.minX + 20, -- 6712
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6712
				) -- 6712
				if pushRank > 0 then -- 6713
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6714
				end -- 6714
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6716
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6717
			else -- 6717
				self:flashSet( -- 6719
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6719
					0.8 -- 6719
				) -- 6719
			end -- 6719
			self:emit("shotResolved", { -- 6721
				hit = true, -- 6722
				enemyIndex = i, -- 6722
				enemyX = e.x, -- 6722
				aimX = aim.x, -- 6722
				aimY = aim.y, -- 6722
				impactX = ox + dx * t, -- 6723
				impactY = oy + dy * t, -- 6723
				shield = true -- 6723
			}) -- 6723
			self:beginReload() -- 6725
			return -- 6726
		end -- 6726
		e.alive = false -- 6728
		e.hitT = 0.4 -- 6729
		killed = true -- 6730
		self:flashSet("命中", 0.6) -- 6731
		self:dropFor(e) -- 6732
		local lpRank = self:talentRank("lantern_pierce") -- 6733
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6734
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6735
			self:blindNearby(e, blindRadius, i) -- 6736
		end -- 6736
		if reloadEffect == "push" then -- 6738
			local pushRank = self:talentRank("push_force") -- 6739
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6740
			if pushRank > 0 then -- 6741
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6742
			end -- 6742
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6744
		elseif reloadEffect == "echo" then -- 6745
			local echoRank = self:talentRank("echo_wide") -- 6746
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6747
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6748
		elseif reloadEffect == "light" then -- 6749
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6750
		end -- 6750
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6752
		self:damageProp(solid.box, 1) -- 6753
	else -- 6753
		self:flashSet("打空", 0.35) -- 6755
	end -- 6755
	if self.isCampaign or self:isCityExplore() then -- 6757
		self:beginReload() -- 6758
	end -- 6758
	self:emit("shotResolved", { -- 6760
		hit = hit, -- 6761
		enemyIndex = hit and hitEnemy.index or -1, -- 6762
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6763
		aimX = aim.x, -- 6764
		aimY = aim.y, -- 6765
		impactX = ox + dx * t, -- 6766
		impactY = oy + dy * t -- 6767
	}) -- 6767
end -- 6654
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6772
	local i = 0 -- 6773
	do -- 6773
		i = 0 -- 6774
		while i < #self.enemies do -- 6774
			do -- 6774
				if i == skipIndex then -- 6775
					goto __continue1185 -- 6776
				end -- 6776
				local e = self.enemies[i + 1] -- 6778
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6779
					goto __continue1185 -- 6780
				end -- 6780
				e.warnT = 0 -- 6782
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6783
				local pushDir = e.x >= center.x and 1 or -1 -- 6784
				e.x = math.max( -- 6785
					self.room.minX + 20, -- 6785
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6785
				) -- 6785
			end -- 6785
			::__continue1185:: -- 6785
			i = i + 1 -- 6774
		end -- 6774
	end -- 6774
end -- 6772
function Play.prototype.applyFireDanger(self, shotX) -- 6790
	local ____temp_195 = self.isCampaign and self.run.joined -- 6791
	if ____temp_195 then -- 6791
		local ____opt_190 = self.room.campaign -- 6792
		local ____temp_194 = (____opt_190 and ____opt_190.chapter) == "S" -- 6792
		if not ____temp_194 then -- 6792
			local ____opt_192 = self.room.campaign -- 6792
			____temp_194 = (____opt_192 and ____opt_192.chapter) == "C" -- 6792
		end -- 6792
		____temp_195 = ____temp_194 -- 6791
	end -- 6791
	local isStorySc = ____temp_195 or self:isCityExplore() and self.run.joined -- 6791
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6794
		return -- 6795
	end -- 6795
	local dangerX = shotX -- 6797
	local best = -1 -- 6798
	local bestD = 1000000000 -- 6799
	local i = 0 -- 6800
	do -- 6800
		i = 0 -- 6801
		while i < #self.enemies do -- 6801
			do -- 6801
				local e = self.enemies[i + 1] -- 6802
				if not e.alive then -- 6803
					goto __continue1191 -- 6804
				end -- 6804
				local d = math.abs(e.x - self.partner.x) -- 6806
				if d < bestD then -- 6807
					bestD = d -- 6808
					best = i -- 6809
				end -- 6809
			end -- 6809
			::__continue1191:: -- 6809
			i = i + 1 -- 6801
		end -- 6801
	end -- 6801
	if best >= 0 then -- 6812
		dangerX = self.enemies[best + 1].x -- 6813
	end -- 6813
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6816
		return -- 6817
	end -- 6817
	local exposed = self:childExposed(dangerX) -- 6819
	local before = self.escort.fear -- 6820
	local dangerId = self.nextDangerId -- 6821
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6822
	self.nextDangerId = self.nextDangerId + 1 -- 6823
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6824
	if after > before then -- 6825
		self:flashSet( -- 6826
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6826
			1 -- 6826
		) -- 6826
	elseif not exposed then -- 6827
		self:flashSet("枪声没够到她", 0.5) -- 6828
	end -- 6828
end -- 6790
function Play.prototype.childExposed(self, dangerX) -- 6833
	local c = self.partner -- 6834
	if not c.alive then -- 6835
		return false -- 6836
	end -- 6836
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6838
		self.boxes, -- 6839
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6839
	) then -- 6839
		return false -- 6840
	end -- 6840
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6842
		return false -- 6843
	end -- 6843
	local toDanger = dangerX - c.x -- 6845
	local toPlayer = self.player.x - c.x -- 6846
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6847
		return false -- 6849
	end -- 6849
	return true -- 6851
end -- 6833
function Play.prototype.raycastEnemies(self, ray) -- 6855
	local best = -1 -- 6856
	local bestI = -1 -- 6857
	do -- 6857
		local i = 0 -- 6858
		while i < #self.enemies do -- 6858
			do -- 6858
				local e = self.enemies[i + 1] -- 6859
				if not e.alive then -- 6860
					goto __continue1206 -- 6861
				end -- 6861
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6863
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6864
				if t >= 0 and (best < 0 or t < best) then -- 6865
					best = t -- 6866
					bestI = i -- 6867
				end -- 6867
			end -- 6867
			::__continue1206:: -- 6867
			i = i + 1 -- 6858
		end -- 6858
	end -- 6858
	return {t = best, index = bestI} -- 6870
end -- 6855
function Play.prototype.raycastWorld(self, ray) -- 6873
	return self:raycastSolid(ray).t -- 6874
end -- 6873
function Play.prototype.raycastSolid(self, ray) -- 6878
	local best = -1 -- 6879
	local bestBox = nil -- 6880
	for ____, box in ipairs(self.boxes) do -- 6881
		do -- 6881
			if box.broken == true or box.hidden == true then -- 6882
				goto __continue1211 -- 6883
			end -- 6883
			local t = hitBox(ray, box) -- 6888
			if t > 2 and (best < 0 or t < best) then -- 6890
				best = t -- 6891
				bestBox = box -- 6892
			end -- 6892
		end -- 6892
		::__continue1211:: -- 6892
	end -- 6892
	if ray.dy < 0 then -- 6895
		local t = -ray.y / ray.dy -- 6896
		if t >= 0 and (best < 0 or t < best) then -- 6897
			best = t -- 6898
			bestBox = nil -- 6899
		end -- 6899
	end -- 6899
	return {t = best, box = bestBox} -- 6902
end -- 6878
function Play.prototype.dropFor(self, e) -- 6906
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 6907
		return -- 6908
	end -- 6908
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6910
		return -- 6911
	end -- 6911
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6913
	local ____self_pickups_196 = self.pickups -- 6914
	____self_pickups_196[#____self_pickups_196 + 1] = { -- 6914
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6915
		kind = e.drop, -- 6915
		x = e.x, -- 6915
		y = e.y, -- 6915
		depth = e.depth, -- 6916
		label = label .. " ×1" -- 6916
	} -- 6916
	self:log("掉落 " .. label) -- 6918
end -- 6906
function Play.prototype.damageProp(self, b, amount) -- 6922
	if b.breakable == nil or b.broken == true then -- 6923
		return -- 6924
	end -- 6924
	local ____b_breakable_197, ____hp_198 = b.breakable, "hp" -- 6926
	____b_breakable_197[____hp_198] = ____b_breakable_197[____hp_198] - amount -- 6926
	if b.breakable.hp > 0 then -- 6927
		if b.id ~= nil then -- 6928
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6929
			state.hp = b.breakable.hp -- 6930
			self.run.props[b.id] = state -- 6931
		end -- 6931
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6933
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6934
		return -- 6935
	end -- 6935
	b.broken = true -- 6937
	for ____, other in ipairs(self.boxes) do -- 6938
		if other.id ~= nil and other.id == b.id then -- 6939
			other.broken = true -- 6940
		end -- 6940
	end -- 6940
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6943
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6944
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6945
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6946
end -- 6922
function Play.prototype.slideDepth(self, a, distance) -- 6950
	a.depth = self:limitDepth(a, a.depth + distance) -- 6951
end -- 6950
function Play.prototype.limitDepth(self, a, target) -- 6954
	local road = self.room.depth -- 6955
	if road == nil or target == a.depth then -- 6956
		return a.depth -- 6957
	end -- 6957
	local next = math.max( -- 6959
		road.min, -- 6959
		math.min(road.max, target) -- 6959
	) -- 6959
	local half = a.w / 2 -- 6960
	for ____, b in ipairs(self.boxes) do -- 6961
		do -- 6961
			local footprint = b.depth -- 6962
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6963
				goto __continue1230 -- 6967
			end -- 6967
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6969
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6970
			if a.depth <= front and next > front then -- 6971
				next = front -- 6972
			elseif a.depth >= back and next < back then -- 6973
				next = back -- 6974
			end -- 6974
		end -- 6974
		::__continue1230:: -- 6974
	end -- 6974
	return next -- 6977
end -- 6954
function Play.prototype.cartLatchBounds(self) -- 6981
	if self.room.key ~= "outside" or self.cartDocked then -- 6982
		return nil -- 6982
	end -- 6982
	local arch = self.room.arch -- 6983
	local halfWidth = self.room.cart.bodyW / 2 -- 6984
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6985
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6986
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6987
end -- 6981
function Play.prototype.slideX(self, a, dx) -- 6991
	local nx = a.x + dx -- 6992
	local half = a.w / 2 -- 6993
	local room = self.room -- 6994
	nx = math.max( -- 6995
		room.minX + half, -- 6995
		math.min(room.maxX - half, nx) -- 6995
	) -- 6995
	local i = 0 -- 6996
	do -- 6996
		i = 0 -- 6997
		while i < #self.boxes do -- 6997
			do -- 6997
				local b = self.boxes[i + 1] -- 6998
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6999
					goto __continue1239 -- 7000
				end -- 7000
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7002
					goto __continue1239 -- 7003
				end -- 7003
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 7005
					goto __continue1239 -- 7006
				end -- 7006
				if nx + half > b.x0 and nx - half < b.x1 then -- 7008
					if a.x <= b.x0 then -- 7009
						nx = b.x0 - half -- 7010
					elseif a.x >= b.x1 then -- 7011
						nx = b.x1 + half -- 7012
					else -- 7012
						local canEscapeLeft = b.x0 - half >= room.minX -- 7014
						local canEscapeRight = b.x1 + half <= room.maxX -- 7015
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 7016
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7017
						if not movingOut then -- 7018
							nx = a.x -- 7019
						end -- 7019
					end -- 7019
				end -- 7019
			end -- 7019
			::__continue1239:: -- 7019
			i = i + 1 -- 6997
		end -- 6997
	end -- 6997
	local latch = self:cartLatchBounds() -- 7024
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 7025
		if a.x <= latch.x then -- 7028
			nx = latch.x - half -- 7029
		elseif a.x >= latch.x + latch.width then -- 7030
			nx = latch.x + latch.width + half -- 7031
		else -- 7031
			local canEscapeLeft = latch.x - half >= room.minX -- 7033
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 7034
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 7035
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 7036
			if not movingOut then -- 7037
				nx = a.x -- 7038
			end -- 7038
		end -- 7038
	end -- 7038
	a.x = nx -- 7042
end -- 6991
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7046
	local gMul = 1 -- 7047
	if usePlayerFeel == true then -- 7048
		if self.jumpCutActive and a.vy > 80 then -- 7049
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7051
		end -- 7051
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7053
			gMul = 0.8 -- 7054
		elseif not a.onGround and a.vy < -55 then -- 7055
			gMul = 1.24 -- 7056
		end -- 7056
	end -- 7056
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7059
	if a.vy < -900 then -- 7060
		a.vy = -900 -- 7061
	end -- 7061
	local ny = a.y + a.vy * dt -- 7063
	local half = a.w / 2 -- 7064
	if a.vy <= 0 then -- 7065
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7067
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7068
		local ground = self:groundAt( -- 7069
			a.x, -- 7069
			a.y + 0.5 + reach, -- 7069
			half, -- 7069
			a.depth, -- 7069
			crouchRise -- 7069
		) -- 7069
		if ny <= ground then -- 7070
			ny = ground -- 7071
			a.vy = 0 -- 7072
			a.onGround = true -- 7073
		else -- 7073
			a.onGround = false -- 7075
		end -- 7075
	else -- 7075
		a.onGround = false -- 7078
		local i = 0 -- 7079
		do -- 7079
			i = 0 -- 7080
			while i < #self.boxes do -- 7080
				do -- 7080
					local b = self.boxes[i + 1] -- 7081
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7082
						goto __continue1264 -- 7083
					end -- 7083
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7085
						goto __continue1264 -- 7086
					end -- 7086
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 7088
						goto __continue1264 -- 7089
					end -- 7089
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 7091
						ny = b.y0 - a.h -- 7092
						a.vy = 0 -- 7093
					end -- 7093
				end -- 7093
				::__continue1264:: -- 7093
				i = i + 1 -- 7080
			end -- 7080
		end -- 7080
	end -- 7080
	a.y = ny -- 7097
end -- 7046
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 7101
	if depth == nil then -- 7101
		depth = 0 -- 7101
	end -- 7101
	if crouchRise == nil then -- 7101
		crouchRise = 0 -- 7101
	end -- 7101
	local g = -9999 -- 7102
	local i = 0 -- 7103
	do -- 7103
		i = 0 -- 7104
		while i < #self.floors do -- 7104
			local f = self.floors[i + 1] -- 7105
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 7106
				g = f.y1 -- 7108
			end -- 7108
			i = i + 1 -- 7104
		end -- 7104
	end -- 7104
	do -- 7104
		i = 0 -- 7111
		while i < #self.boxes do -- 7111
			do -- 7111
				local b = self.boxes[i + 1] -- 7112
				if b.broken == true or b.hidden == true or b.soft == true then -- 7113
					goto __continue1274 -- 7114
				end -- 7114
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 7116
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 7117
					g = b.y1 -- 7119
				end -- 7119
			end -- 7119
			::__continue1274:: -- 7119
			i = i + 1 -- 7111
		end -- 7111
	end -- 7111
	return g -- 7122
end -- 7101
function Play.prototype.updateCamera(self, dt) -- 7125
	local p = self.player -- 7126
	local tx = p.x + p.facing * 30 -- 7127
	local ty = p.y + CAM_LOOK_UP -- 7128
	local k = math.min(1, CAM_FOLLOW * dt) -- 7129
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 7130
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 7131
end -- 7125
function Play.prototype.clampCamera(self, w, h) -- 7135
	local room = self.room -- 7136
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 7137
	local spanX = room.maxX - room.minX -- 7138
	if spanX <= halfW * 2 then -- 7139
		self.cam.x = (room.minX + room.maxX) / 2 -- 7140
	else -- 7140
		self.cam.x = math.max( -- 7142
			room.minX + halfW, -- 7142
			math.min(room.maxX - halfW, self.cam.x) -- 7142
		) -- 7142
	end -- 7142
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 7145
	local spanY = room.height -- 7146
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 7147
	if spanY <= halfH * 2 then -- 7148
		self.cam.y = camY -- 7149
	else -- 7149
		self.cam.y = math.max( -- 7151
			camY, -- 7151
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 7151
		) -- 7151
	end -- 7151
end -- 7135
function Play.prototype.flashSet(self, text, t) -- 7155
	self.flash = text -- 7156
	self.flashT = t -- 7157
end -- 7155
function Play.prototype.statusText(self) -- 7161
	local p = self.player -- 7162
	local parts = {} -- 7163
	local who = self.childMode and "小满" or "周戍" -- 7164
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 7165
	if self.room.key == "prologue" then -- 7167
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7168
		if self.phase == "prologue-wake" then -- 7169
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 7170
		elseif self.phase == "prologue-shadow" then -- 7171
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 7172
		elseif self.phase == "prologue-escape" then -- 7173
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 7174
		elseif self.phase == "prologue-hide" then -- 7175
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 7176
		elseif self.phase == "prologue-wait" then -- 7177
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 7178
		elseif self.phase == "prologue-give" then -- 7179
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 7180
		else -- 7180
			parts[#parts + 1] = "跟随" -- 7182
		end -- 7182
		if self.paused then -- 7184
			parts[#parts + 1] = "已暂停" -- 7185
		end -- 7185
		return table.concat(parts, " · ") -- 7187
	end -- 7187
	if self.room.key == "street" then -- 7189
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7190
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7191
		if self.paused then -- 7192
			parts[#parts + 1] = "已暂停" -- 7193
		end -- 7193
		return table.concat(parts, " · ") -- 7195
	end -- 7195
	if self.room.key == "gate" then -- 7197
		local ____temp_199 -- 7198
		if self.room.story == nil then -- 7198
			____temp_199 = nil -- 7198
		else -- 7198
			____temp_199 = self.room.story.gate -- 7198
		end -- 7198
		local g = ____temp_199 -- 7198
		if g ~= nil then -- 7199
			parts[#parts + 1] = self:gateLabel() -- 7200
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 7201
				0, -- 7202
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 7202
			))) .. " 秒" -- 7202
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7203
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7204
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 7205
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 7206
			if self.gateFailCount > 0 then -- 7207
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 7208
			end -- 7208
			if self.flash ~= "" then -- 7210
				parts[#parts + 1] = self.flash -- 7211
			end -- 7211
		end -- 7211
		if self.paused then -- 7214
			parts[#parts + 1] = "已暂停" -- 7215
		end -- 7215
		return table.concat(parts, " · ") -- 7217
	end -- 7217
	if self.room.key == "forest" then -- 7219
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7220
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 7221
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 7222
		if self.caughtT > 0 then -- 7223
			parts[#parts + 1] = "复位中" -- 7224
		end -- 7224
		if self.paused then -- 7226
			parts[#parts + 1] = "已暂停" -- 7227
		end -- 7227
		return table.concat(parts, " · ") -- 7229
	end -- 7229
	if self.room.key == "tower" then -- 7231
		if self.phase == "tower-wait" then -- 7232
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 7233
		elseif self.phase == "tower-knock" then -- 7234
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 7235
		elseif self.phase == "tower-enter" then -- 7236
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 7237
		elseif self.phase == "tower-desk" then -- 7238
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 7239
		elseif self.phase == "tower-given" then -- 7240
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 7241
		else -- 7241
			parts[#parts + 1] = "片尾" -- 7243
		end -- 7243
		if self.paused then -- 7245
			parts[#parts + 1] = "已暂停" -- 7246
		end -- 7246
		return table.concat(parts, " · ") -- 7248
	end -- 7248
	if self.room.key == "village" then -- 7250
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7251
		if self.hasBottle then -- 7252
			parts[#parts + 1] = "有瓶" -- 7253
		elseif self.bottleFly ~= nil then -- 7254
			parts[#parts + 1] = "瓶在飞" -- 7255
		else -- 7255
			parts[#parts + 1] = "空手" -- 7257
		end -- 7257
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 7259
		if self.scavChase then -- 7260
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 7261
		end -- 7261
		if self.passed then -- 7263
			parts[#parts + 1] = "已过通行线" -- 7264
		end -- 7264
		if self.paused then -- 7266
			parts[#parts + 1] = "已暂停" -- 7267
		end -- 7267
		return table.concat(parts, " · ") -- 7269
	end -- 7269
	local isChild = self.childMode -- 7272
	if isChild then -- 7273
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7274
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 7275
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7276
	else -- 7276
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 7278
		if p.rollT > 0 then -- 7279
			parts[#parts + 1] = "翻滚中" -- 7280
		end -- 7280
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7282
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7283
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 7284
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 7285
	end -- 7285
	if self.checkpoint >= 0 then -- 7287
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 7288
	end -- 7288
	if self.paused then -- 7290
		parts[#parts + 1] = "已暂停" -- 7291
	end -- 7291
	return table.concat(parts, " · ") -- 7293
end -- 7161
function Play.prototype.aliveEnemies(self) -- 7297
	local n = 0 -- 7298
	local i = 0 -- 7299
	do -- 7299
		i = 0 -- 7300
		while i < #self.enemies do -- 7300
			if self.enemies[i + 1].alive then -- 7301
				n = n + 1 -- 7302
			end -- 7302
			i = i + 1 -- 7300
		end -- 7300
	end -- 7300
	return n -- 7305
end -- 7297
function Play.prototype.threatened(self) -- 7310
	do -- 7310
		local i = 0 -- 7311
		while i < #self.enemies do -- 7311
			local e = self.enemies[i + 1] -- 7312
			if e.alive and e.warnT > 0 then -- 7313
				return true -- 7314
			end -- 7314
			i = i + 1 -- 7311
		end -- 7311
	end -- 7311
	return false -- 7317
end -- 7310
function Play.prototype.gateSecondsLeft(self) -- 7320
	local ____temp_200 -- 7321
	if self.room.story == nil then -- 7321
		____temp_200 = nil -- 7321
	else -- 7321
		____temp_200 = self.room.story.gate -- 7321
	end -- 7321
	local g = ____temp_200 -- 7321
	if g == nil then -- 7322
		return 0 -- 7323
	end -- 7323
	return math.max( -- 7325
		0, -- 7325
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 7325
	) -- 7325
end -- 7320
function Play.prototype.gateLabel(self) -- 7328
	if self.phase == "gate-idle" then -- 7329
		return "待就位" -- 7330
	end -- 7330
	if self.phase == "gate-hold" then -- 7332
		return "守点中" -- 7333
	end -- 7333
	if self.phase == "gate-send" then -- 7335
		return "送别" -- 7336
	end -- 7336
	if self.phase == "gate-farewell" then -- 7338
		return "嘱咐 " .. tostring(self.phaseTick) -- 7339
	end -- 7339
	if self.phase == "gate-count" then -- 7341
		return "数数 " .. tostring(self.countTick) -- 7342
	end -- 7342
	return "她走" -- 7344
end -- 7328
function Play.prototype.dogLabel(self) -- 7348
	if self.dogState == "ear" then -- 7349
		return "转耳" -- 7350
	end -- 7350
	if self.dogState == "chase" then -- 7352
		return "追" -- 7353
	end -- 7353
	if self.dogState == "sniff" then -- 7355
		return "停" -- 7356
	end -- 7356
	if self.dogState == "back" then -- 7358
		return "回线" -- 7359
	end -- 7359
	return "巡逻" -- 7361
end -- 7348
function Play.prototype.doorXOf(self) -- 7364
	local ____temp_201 -- 7365
	if self.room.story == nil then -- 7365
		____temp_201 = nil -- 7365
	else -- 7365
		____temp_201 = self.room.story.tower -- 7365
	end -- 7365
	local t = ____temp_201 -- 7365
	return t == nil and 0 or t.doorX -- 7366
end -- 7364
function Play.prototype.scavLabel(self) -- 7370
	if self.scavState == "chase" then -- 7371
		return "追" -- 7372
	end -- 7372
	if self.scavState == "turn" then -- 7374
		return "转头" -- 7375
	end -- 7375
	if self.scavState == "walk" then -- 7377
		return "赶来" -- 7378
	end -- 7378
	if self.scavState == "stall" then -- 7380
		return "停住" -- 7381
	end -- 7381
	if self.scavState == "back" then -- 7383
		return "回位" -- 7384
	end -- 7384
	return "巡逻" -- 7386
end -- 7370
function Play.prototype.hintText(self) -- 7390
	if self.paused then -- 7391
		return "Esc 继续 · R 重置" -- 7392
	end -- 7392
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 7396
		if self:threatened() then -- 7397
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 7398
		end -- 7398
		if self.coverHug then -- 7400
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 7401
		end -- 7401
		if self.coverNear then -- 7403
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 7404
		end -- 7404
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 7406
	end -- 7406
	if self.flash ~= "" then -- 7408
		return self.flash -- 7409
	end -- 7409
	if self.room.key == "prologue" then -- 7411
		if self.phase == "prologue-wake" then -- 7412
			return "父亲在门外唤 · 小满睁眼" -- 7413
		end -- 7413
		if self.phase == "prologue-shadow" then -- 7415
			return "墙上两道人影 · 碗滚到脚边" -- 7416
		end -- 7416
		if self.phase == "prologue-escape" then -- 7418
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 7419
		end -- 7419
		if self.phase == "prologue-hide" then -- 7421
			return "柜门合上 · 屏住呼吸" -- 7422
		end -- 7422
		if self.phase == "prologue-wait" then -- 7424
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 7425
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 7426
		end -- 7426
		if self.phase == "prologue-give" then -- 7428
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 7429
		end -- 7429
		return "她跟着你了 · 两人一起走到门口 680" -- 7431
	end -- 7431
	if self.room.key == "street" then -- 7433
		if self:aliveEnemies() > 0 then -- 7434
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 7435
		end -- 7435
		return "清完了 · 两人一起走到右边检查站入口 900" -- 7437
	end -- 7437
	if self.room.key == "gate" then -- 7439
		local ____temp_202 -- 7440
		if self.room.story == nil then -- 7440
			____temp_202 = nil -- 7440
		else -- 7440
			____temp_202 = self.room.story.gate -- 7440
		end -- 7440
		local g = ____temp_202 -- 7440
		if g ~= nil then -- 7441
			if self.phase == "gate-idle" then -- 7442
				if self.gateNeedConfirm then -- 7443
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 7444
				end -- 7444
				if self:isGatePartnerReady() then -- 7448
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 7449
				end -- 7449
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 7453
			end -- 7453
			if self.phase == "gate-hold" then -- 7455
				if self.coveredFlash > 0 then -- 7456
					return "掩体挡下了这一枪 · 别露头" -- 7457
				end -- 7457
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 7459
			end -- 7459
			if self.phase == "gate-send" then -- 7461
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 7462
			end -- 7462
			if self.phase == "gate-farewell" then -- 7464
				return "城门送别 · 嘱咐她慢慢数到二十" -- 7465
			end -- 7465
			if self.phase == "gate-count" then -- 7467
				if self.countTick >= ____exports.GATE_COUNT_END then -- 7468
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 7469
				end -- 7469
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 7471
			end -- 7471
			return "她自己走 · 向右走出城门" -- 7473
		end -- 7473
	end -- 7473
	if self.room.key == "forest" then -- 7476
		if self.dogState == "chase" then -- 7477
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 7478
		end -- 7478
		if self.dogState == "ear" then -- 7480
			return "狗转耳朵了 · 停下或蹲下别出声" -- 7481
		end -- 7481
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 7483
	end -- 7483
	if self.room.key == "tower" then -- 7485
		if self.phase == "tower-wait" then -- 7486
			return "走到门前 445 点一次 E 敲两下" -- 7487
		end -- 7487
		if self.phase == "tower-knock" then -- 7489
			return "敲两下 · 等门开" -- 7490
		end -- 7490
		if self.phase == "tower-given" then -- 7492
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 7493
		end -- 7493
		return "片尾 · 点 E 再玩一次，回到序章" -- 7495
	end -- 7495
	if self.room.key == "village" then -- 7497
		if self.bottleFly ~= nil then -- 7498
			return "等瓶子落地 · 触地才发声" -- 7499
		end -- 7499
		if self.hasBottle then -- 7501
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 7502
		end -- 7502
		if self.passed then -- 7504
			return "右侧暗渠口 · 蹲下向后墙走" -- 7505
		end -- 7505
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 7507
	end -- 7507
	if self.room.key == "outside" then -- 7509
		if self.focusCart then -- 7510
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 7511
		end -- 7511
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 7513
	end -- 7513
	if self.escort.state == "frozen" then -- 7515
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 7516
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 7517
		end -- 7517
		return "小满吓住了 · 走过去，靠近再点 E" -- 7519
	end -- 7519
	if self.escort.state == "calming" then -- 7521
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 7522
	end -- 7522
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 7524
end -- 7390
__TS__SetDescriptor( -- 7390
	Play.prototype, -- 7390
	"paused", -- 7390
	{ -- 7390
		get = function(self) -- 7390
			return self.isPaused -- 777
		end, -- 777
		set = function(self, value) -- 778
			self.isPaused = value -- 779
			if value then -- 780
				self.jumpBufT = 0 -- 780
			end -- 780
		end -- 780
	}, -- 780
	true -- 780
) -- 780
return ____exports -- 780
