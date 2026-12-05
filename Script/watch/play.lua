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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 7489
local ____Dora = require("Dora") -- 12
local Rect = ____Dora.Rect -- 12
local ____rooms = require("Script.watch.rooms") -- 13
local ESCORT_VARIANTS = ____rooms.ESCORT_VARIANTS -- 14
local withOrigin = ____rooms.withOrigin -- 15
local CULVERT = ____rooms.CULVERT -- 15
local CULVERT_WALLS = ____rooms.CULVERT_WALLS -- 15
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
local ____dialogues = require("Script.watch.dialogues") -- 36
local INTERACTIVE_STORY_SEQUENCES = ____dialogues.INTERACTIVE_STORY_SEQUENCES -- 36
function makeActor(room, index) -- 7489
	local sp = room.spawns -- 7490
	if index < 0 or index >= #sp then -- 7491
		return { -- 7492
			x = 0, -- 7492
			y = 0, -- 7492
			depth = 0, -- 7492
			depthSpeed = 0, -- 7492
			vx = 0, -- 7492
			vy = 0, -- 7492
			w = CHILD_W, -- 7492
			h = CHILD_H, -- 7492
			onGround = true, -- 7492
			facing = 1, -- 7492
			crouch = false, -- 7492
			rollT = 0, -- 7492
			covered = false, -- 7492
			alive = false -- 7492
		} -- 7492
	end -- 7492
	local s = sp[index + 1] -- 7494
	local child = s.h < SOLDIER_H -- 7495
	local ground = room.depth -- 7496
	local depth = ground == nil and 0 or math.max( -- 7497
		ground.min, -- 7497
		math.min(ground.max, s.depth or 0) -- 7497
	) -- 7497
	return { -- 7498
		x = s.x, -- 7499
		y = s.y, -- 7499
		depth = depth, -- 7499
		depthSpeed = 0, -- 7499
		vx = 0, -- 7499
		vy = 0, -- 7499
		w = child and CHILD_W or SOLDIER_W, -- 7500
		h = child and CHILD_H or SOLDIER_H, -- 7501
		onGround = true, -- 7502
		facing = 1, -- 7502
		crouch = false, -- 7502
		rollT = 0, -- 7502
		covered = false, -- 7502
		alive = true -- 7502
	} -- 7502
end -- 7502
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 7507
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 7508
end -- 7507
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 7515
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 7516
end -- 7515
function rayInterval(origin, direction, min, max) -- 7523
	if direction == 0 then -- 7524
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 7525
	end -- 7525
	local a = (min - origin) / direction -- 7527
	local b = (max - origin) / direction -- 7528
	return { -- 7529
		min = math.min(a, b), -- 7529
		max = math.max(a, b) -- 7529
	} -- 7529
end -- 7529
function hitBox(ray, box) -- 7533
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 7534
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 7535
	local enter = math.max(0, x.min, y.min) -- 7536
	local leave = math.min(99999, x.max, y.max) -- 7537
	if box.depth ~= nil then -- 7538
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 7539
		enter = math.max(enter, depth.min) -- 7540
		leave = math.min(leave, depth.max) -- 7541
	end -- 7541
	return leave >= enter and enter or -1 -- 7543
end -- 7543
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
function Play.prototype.____constructor(self, room, resume, run) -- 776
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
	self.scavSee = 0 -- 517
	self.scavChase = false -- 518
	self.gateSpawned = 0 -- 520
	self.gateFailCount = 0 -- 522
	self.isCampaign = false -- 526
	self.archiveDirty = false -- 534
	self.sessionDirty = false -- 536
	self.restartStory = false -- 538
	self.wellOpen = false -- 540
	self.wellX = 430 -- 542
	self.wellTaken = false -- 544
	self.museumReturn = false -- 546
	self.endingLines = {"", ""} -- 548
	self.towerDoorOpen = false -- 550
	self.towerHanded = false -- 551
	self.deskHold = 0 -- 552
	self.towerEndMustRelease = false -- 554
	self.storyDialogEnabled = false -- 556
	self.storyDialogKey = "" -- 557
	self.storyDialogIds = {} -- 558
	self.storyDialogIdx = 0 -- 559
	self.storyDialogElapsed = 0 -- 560
	self.storyDialogJustClosedT = 0 -- 561
	self.storyDialogCompleted = {} -- 562
	self.cityZone = 0 -- 564
	self.northCarryDone = false -- 566
	self.northBenchRestDone = false -- 567
	self.equippedWeapon = "standard_gun" -- 641
	self.craftBench = { -- 643
		active = false, -- 644
		firstCraftDone = false, -- 645
		justCraftedTimer = 0, -- 646
		inventory = {}, -- 647
		recipes = {}, -- 648
		equippedWeapon = "standard_gun" -- 649
	} -- 649
	self.handledCraftRequests = {} -- 652
	self.benchReach = 48 -- 654
	self.pickups = {} -- 658
	self.rejectedPickupsInReach = {} -- 659
	self.reloadT = 0 -- 661
	self.objectiveDone = false -- 665
	self.hint = "" -- 667
	self.roomStartTick = 0 -- 669
	self.cartHitT = 0 -- 671
	self.cartExposed = false -- 672
	self.storyRoute = "" -- 676
	self.storySettled = false -- 678
	self.hpAtGate = -1 -- 680
	self.maxHpAtGate = -1 -- 681
	self.gatePreviewHp = 0 -- 683
	self.gateCountDoneEmitted = false -- 685
	self.gateBarrierFlashCd = 0 -- 687
	self.handTicks = 0 -- 689
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 691
	self.handArmed = false -- 693
	self.handDone = false -- 695
	self.lineSaid = false -- 696
	self.tied = false -- 698
	self.pathDone = false -- 700
	self.carryOn = false -- 702
	self.escortDone = false -- 704
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 708
	self.escapeRemaining = 0 -- 710
	self.escapeRetryCount = 0 -- 712
	self.introTick = 0 -- 714
	self.reloadOpen = false -- 718
	self.reloadAnswerTicks = 0 -- 720
	self.reloadWorldTicks = 0 -- 722
	self.reloadPath = {RELOAD_START} -- 724
	self.reloadPendingEffect = "" -- 726
	self.reloadTryCount = 0 -- 728
	self.talentModalActive = false -- 731
	self.useEscortDeathSummary = false -- 732
	self.escortFailed = false -- 733
	self.escortFailedTicks = 0 -- 734
	self.escortSummary = nil -- 735
	self.fieldWedgeSeq = 0 -- 743
	self.coyoteT = 0 -- 746
	self.jumpBufT = 0 -- 747
	self.bufferedJumpReleased = false -- 748
	self.playerJumped = false -- 749
	self.jumpCutActive = false -- 750
	self.isPaused = false -- 752
	self.ticks = 0 -- 759
	self.view = {zoom = 1, ox = 0, oy = 0} -- 761
	self.ox = 0 -- 763
	self.aimX = 0 -- 765
	self.aimY = 0 -- 766
	self.viewW = 0 -- 768
	self.viewH = 0 -- 769
	self.ox = room.originX -- 778
	self.room = withOrigin(room) -- 779
	local wr = self.room -- 780
	self.run = run or createRun() -- 781
	self.inventory = self.run.inventory -- 782
	self.archive = self.run.archive -- 783
	local story = self.run.story -- 784
	local savedEq = story.equippedWeapon -- 785
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 786
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 787
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 788
		self.equippedWeapon = savedEq -- 789
	else -- 789
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 791
	end -- 791
	self.isCampaign = wr.campaign ~= nil -- 793
	self.storyDialogEnabled = (wr.key == "city_night" or wr.key == "north_road") and self.run.source ~= "debug" -- 794
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 795
	self:buildWorld() -- 796
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 799
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 801
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 802
	local soloRoom = wr.key == "museum" -- 804
	if wr.key == "city_night" then -- 805
		self.player = { -- 806
			x = wr.minX + 80, -- 807
			y = 0, -- 807
			depth = 0, -- 807
			depthSpeed = 0, -- 807
			vx = 0, -- 807
			vy = 0, -- 807
			w = SOLDIER_W, -- 808
			h = SOLDIER_H, -- 808
			onGround = true, -- 808
			facing = 1, -- 808
			crouch = false, -- 808
			rollT = 0, -- 808
			covered = false, -- 808
			alive = true -- 808
		} -- 808
		self.partner = { -- 810
			x = wr.minX + 300, -- 811
			y = 0, -- 811
			depth = 0, -- 811
			depthSpeed = 0, -- 811
			vx = 0, -- 811
			vy = 0, -- 811
			w = CHILD_W, -- 812
			h = CHILD_H, -- 812
			onGround = true, -- 812
			facing = 1, -- 812
			crouch = true, -- 812
			rollT = 0, -- 812
			covered = false, -- 812
			alive = true -- 812
		} -- 812
	else -- 812
		local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 815
		local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 816
		self.player = makeActor(wr, playerIdx) -- 817
		self.partner = makeActor(wr, partnerIdx) -- 818
	end -- 818
	self.phase = phaseOf(wr.key) -- 820
	if soloRoom then -- 821
		if self.run.source == "chapter" then -- 823
			self.phase = "museum-cabinet" -- 824
		else -- 824
			local mp = self.archive.museumPhase -- 827
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 828
		end -- 828
	end -- 828
	if wr.story ~= nil then -- 834
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 835
	end -- 835
	self.dogDepth = DOG_DEPTH -- 837
	self.dogTargetDepth = DOG_DEPTH -- 838
	self.cam.x = self.player.x -- 839
	self.cam.y = self.player.y + CAM_LOOK_UP -- 840
	self.cartAxle = wr.cart.startX -- 841
	self.escort = __TS__New( -- 842
		Escort, -- 842
		safeAnchorX(wr.marks) -- 842
	) -- 842
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 843
	self.scavDepth = SCAVENGER_DEPTH -- 844
	self.scavTargetDepth = SCAVENGER_DEPTH -- 845
	if self.isCampaign then -- 846
		self:setupCampaign() -- 847
	else -- 847
		self:buildEnemies() -- 849
		if wr.key == "city_night" then -- 850
			self:setupCityNightProps() -- 851
		end -- 851
	end -- 851
	if resume ~= nil and resume.checkpoint > 0 then -- 855
		self.checkpoint = resume.checkpoint -- 856
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 857
			self.cartAxle = self.room.cart.endX -- 858
			self.cartDocked = true -- 859
			self.player.x = self.ox + 380 -- 862
			self.player.y = 0 -- 863
			self.player.vy = 0 -- 864
			self.player.onGround = true -- 865
			self.cam.x = self.player.x -- 866
			self.cam.y = self.player.y + CAM_LOOK_UP -- 867
		end -- 867
	end -- 867
	self:restoreStory() -- 870
	if wr.key == "tutorial" then -- 871
		self.tutorialDirector = __TS__New(TutorialDirector) -- 872
		self.tutorialDirector:init(self) -- 873
	end -- 873
end -- 776
function Play.prototype.isPrologueLike(self) -- 569
	return self.room.key == "prologue" or self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 -- 570
end -- 569
function Play.prototype.isCityExplore(self) -- 574
	return self.room.key == "city_night" and self.phase == "city-explore" -- 575
end -- 574
function Play.prototype.isGateLike(self) -- 578
	return self.room.key == "gate" or self.room.key == "city_night" and (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 -- 579
end -- 578
function Play.prototype.isStoryDialogActive(self) -- 583
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 584
end -- 583
function Play.prototype.getCurrentStoryDialogId(self) -- 587
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 588
end -- 587
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 591
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 592
		return false -- 593
	end -- 593
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 595
		self.storyDialogCompleted[seqKey] = true -- 596
		return false -- 597
	end -- 597
	self.storyDialogKey = seqKey -- 599
	self.storyDialogIds = __TS__ArraySlice(ids) -- 600
	self.storyDialogIdx = 0 -- 601
	self.storyDialogElapsed = 0 -- 602
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 603
	return true -- 604
end -- 591
function Play.prototype.advanceStoryDialog(self) -- 607
	if not self:isStoryDialogActive() then -- 608
		return false -- 609
	end -- 609
	if self.storyDialogElapsed < 0.3 then -- 611
		return false -- 612
	end -- 612
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 614
	self.storyDialogElapsed = 0 -- 615
	if self.storyDialogIdx >= #self.storyDialogIds then -- 616
		local doneKey = self.storyDialogKey -- 617
		self.storyDialogCompleted[doneKey] = true -- 618
		self.storyDialogKey = "" -- 619
		self.storyDialogIds = {} -- 620
		self.storyDialogIdx = 0 -- 621
		self.storyDialogJustClosedT = 0.22 -- 622
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 623
		return true -- 624
	end -- 624
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 626
	return true -- 627
end -- 607
function Play.prototype.towerEndReady(self) -- 631
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 632
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 633
end -- 631
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 878
	if self.childMode then -- 879
		self:swapToSoldier(x, partnerX) -- 880
		return -- 881
	end -- 881
	self.player.alive = true -- 883
	self.player.x = self.ox + x -- 884
	self.player.y = 0 -- 885
	self.player.depth = 0 -- 886
	self.player.vx = 0 -- 887
	self.player.vy = 0 -- 888
	self.player.onGround = true -- 889
	self.player.crouch = false -- 890
	self.player.h = SOLDIER_H -- 891
	self.player.facing = 1 -- 892
	self.partner.alive = true -- 893
	self.partner.x = self.ox + partnerX -- 894
	self.partner.y = 0 -- 895
	self.partner.depth = 0 -- 896
	self.partner.vx = 0 -- 897
	self.partner.vy = 0 -- 898
	self.partner.crouch = false -- 899
	self.partner.h = CHILD_H -- 900
	self.cam.x = self.player.x -- 901
end -- 878
function Play.prototype.enterTutorialChildStep(self, x) -- 905
	if not self.childMode then -- 906
		self:swapToChild(x) -- 907
		return -- 908
	end -- 908
	self.player.alive = true -- 910
	self.player.x = self.ox + x -- 911
	self.player.y = 0 -- 912
	self.player.depth = 0 -- 913
	self.player.vx = 0 -- 914
	self.player.vy = 0 -- 915
	self.player.onGround = true -- 916
	self.player.crouch = false -- 917
	self.player.h = CHILD_H -- 918
	self.player.facing = 1 -- 919
	self.cam.x = self.player.x -- 920
end -- 905
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 924
	local ____self_enemies_0 = self.enemies -- 925
	____self_enemies_0[#____self_enemies_0 + 1] = { -- 925
		x = self.ox + x, -- 926
		y = 0, -- 927
		depth = depth, -- 928
		w = 26, -- 929
		h = 84, -- 930
		alive = true, -- 931
		hitT = 0, -- 932
		warnT = 0, -- 933
		fireCd = kind == "gunner" and 45 or 999999, -- 934
		kind = kind -- 935
	} -- 935
end -- 924
function Play.prototype.recipeViews(self) -- 949
	local out = {} -- 950
	local i = 0 -- 951
	do -- 951
		i = 0 -- 952
		while i < #CRAFT_RECIPES do -- 952
			local r = CRAFT_RECIPES[i + 1] -- 953
			local cost = {} -- 954
			if r.cost.wood ~= nil then -- 955
				cost.wood = r.cost.wood -- 956
			end -- 956
			if r.cost.bell ~= nil then -- 958
				cost.bell = r.cost.bell -- 959
			end -- 959
			out[#out + 1] = { -- 961
				id = r.id, -- 962
				name = r.name, -- 963
				desc = r.desc, -- 964
				enhancedEffect = r.enhancedEffect, -- 965
				cost = cost, -- 966
				crafted = self.run.story.craftedWeapon == r.id -- 967
			} -- 967
			i = i + 1 -- 952
		end -- 952
	end -- 952
	if self.archive.artifactOwned then -- 971
		out[#out + 1] = { -- 972
			id = ARTIFACT_WEAPON_ID, -- 973
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 974
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 975
			enhancedEffect = "light", -- 976
			cost = {}, -- 977
			crafted = true -- 978
		} -- 978
	end -- 978
	return out -- 981
end -- 949
function Play.prototype.syncCraftBench(self) -- 985
	local view = self.craftBench -- 986
	local inv = self.run.inventory -- 987
	view.inventory = { -- 988
		wood = inv.wood, -- 988
		bell = inv.bell, -- 988
		scrap = inv.scrap, -- 988
		wedge = inv.wedge, -- 988
		ammo = inv.ammo -- 988
	} -- 988
	view.recipes = self:recipeViews() -- 989
	view.equippedWeapon = self.equippedWeapon -- 990
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 991
	if view.justCraftedTimer > 0 then -- 992
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 993
	end -- 993
end -- 985
function Play.prototype.inCraftBenchReach(self) -- 997
	local x = self.player.x - self.room.minX -- 998
	if self.craftBench.active or self.player.y >= 60 then -- 999
		return false -- 1000
	end -- 1000
	if self.room.key == "escort3" then -- 1002
		return x >= 472 and x <= 710 -- 1003
	end -- 1003
	if self.room.key == "north_road" then -- 1005
		return x >= 2472 and x <= 2720 -- 1006
	end -- 1006
	return false -- 1008
end -- 997
function Play.prototype.openCraftBench(self) -- 1012
	if self.room.key ~= "escort3" and self.room.key ~= "north_road" or self.craftBench.active then -- 1013
		return -- 1014
	end -- 1014
	self.jumpBufT = 0 -- 1016
	self.craftBench.active = true -- 1017
	self.carryOn = false -- 1018
	self.run.story.carry = false -- 1019
	self.player.vx = 0 -- 1020
	self.player.vy = 0 -- 1021
	self.craftBench.justCraftedTimer = 0 -- 1022
	self:syncCraftBench() -- 1023
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 1024
	self:log("开工台") -- 1025
	self:emit( -- 1026
		"benchOpen", -- 1026
		{ -- 1026
			recipes = __TS__ArrayMap( -- 1027
				self.craftBench.recipes, -- 1027
				function(____, r) return r.id end -- 1027
			), -- 1027
			inventory = self.craftBench.inventory, -- 1028
			carry = self.carryOn -- 1029
		} -- 1029
	) -- 1029
end -- 1012
function Play.prototype.closeCraftBench(self) -- 1034
	if not self.craftBench.active then -- 1035
		return -- 1036
	end -- 1036
	self.craftBench.active = false -- 1038
	self.craftBench.justCraftedTimer = 0 -- 1039
	self.carryOn = true -- 1040
	self.run.story.carry = true -- 1041
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 1042
	self:log("离站背起") -- 1043
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1044
	if (self.room.key == "escort3" or self.room.key == "north_road") and self.storyRoute == "soldier" then -- 1045
		self:triggerDeferredEscort3Draft() -- 1046
	end -- 1046
end -- 1034
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1051
	local key = self.room.key -- 1052
	if key ~= "escort3" and key ~= "north_road" or self.storyRoute ~= "soldier" or self.run.finished then -- 1053
		return false -- 1054
	end -- 1054
	if self.run.story.talents == nil then -- 1056
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1057
	end -- 1057
	local st = self.run.story.talents -- 1059
	if not st.deferred and st.room == key then -- 1060
		return false -- 1061
	end -- 1061
	draftTalentOffers(st, key, self.equippedWeapon) -- 1063
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1064
		self.jumpBufT = 0 -- 1065
		self.talentModalActive = true -- 1066
	end -- 1066
	self.sessionDirty = true -- 1068
	return #st.offers > 0 -- 1069
end -- 1051
function Play.prototype.openTalentDraft(self) -- 1073
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1074
		self.jumpBufT = 0 -- 1075
		self.talentModalActive = true -- 1076
	end -- 1076
end -- 1073
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1084
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1085
		return false -- 1086
	end -- 1086
	local recipe = findRecipe(recipeId) -- 1088
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1089
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1090
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1091
		return false -- 1092
	end -- 1092
	local missing = missingMaterials(self.run.inventory, recipe) -- 1094
	if #missing > 0 then -- 1095
		self:flashSet( -- 1096
			"缺料 · " .. table.concat(missing, " / "), -- 1096
			1.6 -- 1096
		) -- 1096
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1097
		return false -- 1098
	end -- 1098
	payMaterials(self.run.inventory, recipe) -- 1100
	self.handledCraftRequests[requestId] = true -- 1101
	self.run.story.craftedWeapon = recipe.id -- 1102
	self.run.story.equippedWeapon = recipe.id -- 1103
	self.equippedWeapon = recipe.id -- 1104
	self.sessionDirty = true -- 1105
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1106
	self.craftBench.firstCraftDone = true -- 1107
	self:syncCraftBench() -- 1108
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1109
	self:log("改制 " .. recipe.id) -- 1110
	self:emit("benchCraft", { -- 1111
		recipeId = recipe.id, -- 1112
		weapon = recipe.id, -- 1113
		effect = recipe.enhancedEffect, -- 1114
		wood = self.run.inventory.wood, -- 1115
		bell = self.run.inventory.bell -- 1116
	}) -- 1116
	return true -- 1118
end -- 1084
function Play.prototype.equipWeapon(self, weaponId) -- 1122
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1123
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1124
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1125
		return false -- 1126
	end -- 1126
	self.equippedWeapon = weaponId -- 1128
	self.run.story.equippedWeapon = weaponId -- 1129
	self.sessionDirty = true -- 1130
	self:syncCraftBench() -- 1131
	self:flashSet( -- 1132
		"已装备 " .. weaponNameOf(weaponId), -- 1132
		1 -- 1132
	) -- 1132
	self:emit("benchEquip", {weapon = weaponId}) -- 1133
	return true -- 1134
end -- 1122
function Play.prototype.toggleArtifactWeapon(self) -- 1138
	if not self.archive.artifactOwned or self.childMode then -- 1139
		return false -- 1140
	end -- 1140
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1142
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1143
		return self:equipWeapon(fallback) -- 1144
	end -- 1144
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1146
end -- 1138
function Play.prototype.exportSession(self) -- 1150
	self:syncStory() -- 1151
	local story = self.run.story -- 1152
	local inv = self.run.inventory -- 1153
	local taken = {} -- 1154
	for k in pairs(self.run.taken) do -- 1155
		if self.run.taken[k] == true then -- 1156
			taken[#taken + 1] = k -- 1157
		end -- 1157
	end -- 1157
	local segments = {} -- 1160
	for k in pairs(story.segments) do -- 1161
		if story.segments[k] == true then -- 1162
			segments[#segments + 1] = k -- 1163
		end -- 1163
	end -- 1163
	local props = {} -- 1166
	for k in pairs(self.run.props) do -- 1167
		local st = self.run.props[k] -- 1168
		if st ~= nil then -- 1169
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1170
		end -- 1170
	end -- 1170
	local talentRanks = {} -- 1179
	if story.talents ~= nil then -- 1180
		local ti = 0 -- 1181
		do -- 1181
			ti = 0 -- 1182
			while ti < #ALL_TALENTS do -- 1182
				local tid = ALL_TALENTS[ti + 1] -- 1183
				local rk = story.talents.ranks[tid] or 0 -- 1184
				if rk > 0 then -- 1185
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1186
				end -- 1186
				ti = ti + 1 -- 1182
			end -- 1182
		end -- 1182
	end -- 1182
	local ____temp_8 = self.escortFailed and "escort1" or self.room.key -- 1192
	local ____temp_9 = self.escortFailed and 0 or self.checkpoint -- 1193
	local ____self_run_seed_10 = self.run.seed -- 1194
	local ____story_route_11 = story.route -- 1195
	local ____story_hp_12 = story.hp -- 1196
	local ____story_maxHp_13 = story.maxHp -- 1197
	local ____story_hpAtGate_14 = story.hpAtGate -- 1198
	local ____story_maxHpAtGate_15 = story.maxHpAtGate -- 1199
	local ____story_settled_16 = story.settled -- 1200
	local ____self_phase_17 = self.phase -- 1201
	local ____story_countTick_18 = story.countTick -- 1202
	local ____story_phaseTick_19 = story.phaseTick -- 1203
	local ____story_handTicks_20 = story.handTicks -- 1204
	local ____story_handDone_21 = story.handDone -- 1205
	local ____story_lineSaid_22 = story.lineSaid -- 1206
	local ____story_tied_23 = story.tied -- 1207
	local ____story_carry_24 = story.carry -- 1208
	local ____story_escortDone_25 = story.escortDone -- 1209
	local ____story_craftedWeapon_26 = story.craftedWeapon -- 1210
	local ____self_equippedWeapon_27 = self.equippedWeapon -- 1211
	local ____inv_wood_28 = inv.wood -- 1212
	local ____inv_bell_29 = inv.bell -- 1213
	local ____inv_scrap_30 = inv.scrap -- 1214
	local ____inv_wedge_31 = inv.wedge -- 1215
	local ____inv_ammo_32 = inv.ammo -- 1216
	local ____inv_shield_33 = inv.shield -- 1217
	local ____inv_pass_34 = inv.pass -- 1218
	local ____inv_quickbelt_35 = inv.quickbelt -- 1219
	local ____taken_36 = taken -- 1220
	local ____segments_37 = segments -- 1221
	local ____self_cartAxle_38 = self.cartAxle -- 1222
	local ____self_cartDocked_39 = self.cartDocked -- 1223
	local ____self_run_route_40 = self.run.route -- 1224
	local ____self_run_joined_41 = self.run.joined -- 1225
	local ____self_run_c1Latch_42 = self.run.c1Latch -- 1226
	local ____self_run_c2Latch_43 = self.run.c2Latch -- 1227
	local ____temp_44 = story.talents ~= nil and story.talents.randomState or 0 -- 1228
	local ____temp_45 = story.talents ~= nil and story.talents.room or "" -- 1229
	local ____temp_46 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1230
	local ____talentRanks_47 = talentRanks -- 1231
	local ____temp_48 = story.talents ~= nil and story.talents.attempt or 1 -- 1232
	local ____temp_49 = story.talents ~= nil and story.talents.variant or 0 -- 1233
	local ____temp_1 -- 1234
	if story.talents ~= nil then -- 1234
		____temp_1 = story.talents.deferred -- 1234
	else -- 1234
		____temp_1 = false -- 1234
	end -- 1234
	local ____temp_50 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1235
	local ____temp_51 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1236
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1237
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1238
	local ____props_54 = props -- 1239
	local ____table_escortFailed_2 -- 1240
	if self.escortFailed then -- 1240
		____table_escortFailed_2 = nil -- 1240
	else -- 1240
		____table_escortFailed_2 = self.player.x -- 1240
	end -- 1240
	local ____table_escortFailed_3 -- 1241
	if self.escortFailed then -- 1241
		____table_escortFailed_3 = nil -- 1241
	else -- 1241
		____table_escortFailed_3 = self.player.y -- 1241
	end -- 1241
	local ____table_escortFailed_4 -- 1242
	if self.escortFailed then -- 1242
		____table_escortFailed_4 = nil -- 1242
	else -- 1242
		____table_escortFailed_4 = self.player.depth -- 1242
	end -- 1242
	local ____temp_5 -- 1243
	if self.escortFailed or not self.partner.alive then -- 1243
		____temp_5 = nil -- 1243
	else -- 1243
		____temp_5 = self.partner.x -- 1243
	end -- 1243
	local ____temp_6 -- 1244
	if self.escortFailed or not self.partner.alive then -- 1244
		____temp_6 = nil -- 1244
	else -- 1244
		____temp_6 = self.partner.y -- 1244
	end -- 1244
	local ____temp_7 -- 1245
	if self.escortFailed or not self.partner.alive then -- 1245
		____temp_7 = nil -- 1245
	else -- 1245
		____temp_7 = self.partner.depth -- 1245
	end -- 1245
	return { -- 1190
		roomKey = ____temp_8, -- 1192
		checkpoint = ____temp_9, -- 1193
		seed = ____self_run_seed_10, -- 1194
		route = ____story_route_11, -- 1195
		hp = ____story_hp_12, -- 1196
		maxHp = ____story_maxHp_13, -- 1197
		hpAtGate = ____story_hpAtGate_14, -- 1198
		maxHpAtGate = ____story_maxHpAtGate_15, -- 1199
		settled = ____story_settled_16, -- 1200
		phase = ____self_phase_17, -- 1201
		countTick = ____story_countTick_18, -- 1202
		phaseTick = ____story_phaseTick_19, -- 1203
		handTicks = ____story_handTicks_20, -- 1204
		handDone = ____story_handDone_21, -- 1205
		lineSaid = ____story_lineSaid_22, -- 1206
		tied = ____story_tied_23, -- 1207
		carry = ____story_carry_24, -- 1208
		escortDone = ____story_escortDone_25, -- 1209
		craftedWeapon = ____story_craftedWeapon_26, -- 1210
		equippedWeapon = ____self_equippedWeapon_27, -- 1211
		wood = ____inv_wood_28, -- 1212
		bell = ____inv_bell_29, -- 1213
		scrap = ____inv_scrap_30, -- 1214
		wedge = ____inv_wedge_31, -- 1215
		ammo = ____inv_ammo_32, -- 1216
		shield = ____inv_shield_33, -- 1217
		pass = ____inv_pass_34, -- 1218
		quickbelt = ____inv_quickbelt_35, -- 1219
		taken = ____taken_36, -- 1220
		segments = ____segments_37, -- 1221
		cartAxle = ____self_cartAxle_38, -- 1222
		cartDocked = ____self_cartDocked_39, -- 1223
		campaignRoute = ____self_run_route_40, -- 1224
		joined = ____self_run_joined_41, -- 1225
		c1Latch = ____self_run_c1Latch_42, -- 1226
		c2Latch = ____self_run_c2Latch_43, -- 1227
		talentSeed = ____temp_44, -- 1228
		talentRoom = ____temp_45, -- 1229
		talentOffers = ____temp_46, -- 1230
		talentRanks = ____talentRanks_47, -- 1231
		escortAttempt = ____temp_48, -- 1232
		escortVariant = ____temp_49, -- 1233
		talentDeferred = ____temp_1, -- 1234
		talentVitality = ____temp_50, -- 1235
		talentReload = ____temp_51, -- 1236
		talentGuard = ____temp_52, -- 1237
		talentCraft = ____temp_53, -- 1238
		props = ____props_54, -- 1239
		playerX = ____table_escortFailed_2, -- 1240
		playerY = ____table_escortFailed_3, -- 1241
		playerDepth = ____table_escortFailed_4, -- 1242
		partnerX = ____temp_5, -- 1243
		partnerY = ____temp_6, -- 1244
		partnerDepth = ____temp_7, -- 1245
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1246
		gateTick = self.gateTick, -- 1247
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1248
			self.enemies, -- 1248
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1248
		) or nil, -- 1249
		gateInvuln = self:isGateLike() and self.invulnT or 0, -- 1250
		gateFailCount = self.gateFailCount, -- 1251
		gateNeedConfirm = self.gateNeedConfirm, -- 1252
		hasBottle = self.hasBottle, -- 1253
		villagePassed = self.passed -- 1254
	} -- 1254
end -- 1150
function Play.prototype.getGatePreviewHp(self) -- 1259
	return self.gatePreviewHp -- 1260
end -- 1259
function Play.prototype.isGatePartnerReady(self) -- 1264
	local ____opt_55 = self.room.story -- 1265
	local g = ____opt_55 and ____opt_55.gate -- 1265
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1266
end -- 1264
function Play.prototype.isNearGateWinchZone(self, a) -- 1270
	if a == nil then -- 1270
		a = self.player -- 1270
	end -- 1270
	local ____opt_57 = self.room.story -- 1271
	local g = ____opt_57 and ____opt_57.gate -- 1271
	if g == nil then -- 1272
		return false -- 1273
	end -- 1273
	local leftBound = math.max(self.ox + 15, g.winchX - 103) -- 1275
	return a.x >= leftBound and a.x <= g.winchX + 64 and a.y <= 64 -- 1276
end -- 1270
function Play.prototype.isAtGateWinch(self, a) -- 1280
	if a == nil then -- 1280
		a = self.player -- 1280
	end -- 1280
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1281
end -- 1280
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1285
	local half = a.w / 2 -- 1286
	local road = self.room.depth -- 1287
	a.x = math.max( -- 1288
		self.room.minX + half, -- 1288
		math.min(self.room.maxX - half, x) -- 1288
	) -- 1288
	a.y = math.max(0, y) -- 1289
	a.depth = road == nil and 0 or math.max( -- 1290
		road.min, -- 1290
		math.min(road.max, depth) -- 1290
	) -- 1290
	a.vx = 0 -- 1291
	a.vy = 0 -- 1292
	a.depthSpeed = 0 -- 1293
	do -- 1293
		local i = 0 -- 1294
		while i < #self.floors do -- 1294
			local f = self.floors[i + 1] -- 1295
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1296
				a.y = f.y1 -- 1299
				a.onGround = true -- 1300
			end -- 1300
			i = i + 1 -- 1294
		end -- 1294
	end -- 1294
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1304
		local deskL = self.ox + TOWER_DESK.x -- 1306
		local deskR = deskL + TOWER_DESK.w -- 1307
		if a.x + half > deskL and a.x - half < deskR then -- 1308
			a.x = math.max(self.room.minX + half, deskL - half) -- 1309
		end -- 1309
	end -- 1309
	if self.room.key == "village" then -- 1313
		do -- 1313
			local i = 0 -- 1314
			while i < #CULVERT_WALLS do -- 1314
				local w = CULVERT_WALLS[i + 1] -- 1315
				local left = self.ox + w.x -- 1316
				local right = left + w.w -- 1317
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1318
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1320
					break -- 1321
				end -- 1321
				i = i + 1 -- 1314
			end -- 1314
		end -- 1314
	end -- 1314
	local function overlapsSolid(cx, cy, ch, cd) -- 1325
		do -- 1325
			local i = 0 -- 1326
			while i < #self.boxes do -- 1326
				do -- 1326
					local b = self.boxes[i + 1] -- 1327
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1328
						goto __continue117 -- 1329
					end -- 1329
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1331
						goto __continue117 -- 1332
					end -- 1332
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1334
						goto __continue117 -- 1335
					end -- 1335
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1337
						goto __continue117 -- 1338
					end -- 1338
					return b -- 1340
				end -- 1340
				::__continue117:: -- 1340
				i = i + 1 -- 1326
			end -- 1326
		end -- 1326
		return nil -- 1342
	end -- 1325
	local minX = self.room.minX + half -- 1344
	local maxX = self.room.maxX - half -- 1345
	local isChildActor = a.w == CHILD_W -- 1346
	do -- 1346
		local iter = 0 -- 1347
		while iter < 4 do -- 1347
			do -- 1347
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1348
				if b == nil then -- 1349
					break -- 1350
				end -- 1350
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1352
					a.crouch = true -- 1353
					a.h = CHILD_CROUCH_H -- 1354
					goto __continue123 -- 1355
				end -- 1355
				local candidates = {} -- 1357
				local function pushCandidate(cx, cd) -- 1358
					if cx < minX or cx > maxX then -- 1359
						return -- 1359
					end -- 1359
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1360
						return -- 1360
					end -- 1360
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1361
						return -- 1361
					end -- 1361
					candidates[#candidates + 1] = { -- 1362
						x = cx, -- 1362
						depth = cd, -- 1362
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1362
					} -- 1362
				end -- 1358
				pushCandidate(b.x0 - half, a.depth) -- 1364
				pushCandidate(b.x1 + half, a.depth) -- 1365
				if road ~= nil and b.depth ~= nil then -- 1366
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1367
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1368
				end -- 1368
				if #candidates > 0 then -- 1370
					__TS__ArraySort( -- 1371
						candidates, -- 1371
						function(____, u, v) return u.cost - v.cost end -- 1371
					) -- 1371
					a.x = candidates[1].x -- 1372
					a.depth = candidates[1].depth -- 1373
					break -- 1374
				end -- 1374
				local leftX = b.x0 - half -- 1376
				local rightX = b.x1 + half -- 1377
				local canLeft = leftX >= minX -- 1378
				local canRight = rightX <= maxX -- 1379
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1380
					a.x = leftX -- 1381
				elseif canRight then -- 1382
					a.x = rightX -- 1383
				elseif road ~= nil and b.depth ~= nil then -- 1384
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1385
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1386
					if frontD >= road.min then -- 1387
						a.depth = frontD -- 1387
					elseif backD <= road.max then -- 1388
						a.depth = backD -- 1388
					else -- 1388
						break -- 1389
					end -- 1389
				else -- 1389
					break -- 1391
				end -- 1391
			end -- 1391
			::__continue123:: -- 1391
			iter = iter + 1 -- 1347
		end -- 1347
	end -- 1347
	local ground = self:groundAt( -- 1394
		a.x, -- 1394
		a.y + 0.5, -- 1394
		half, -- 1394
		a.depth, -- 1394
		0 -- 1394
	) -- 1394
	if a.y <= ground + 0.5 then -- 1395
		a.y = math.max(0, ground) -- 1396
		a.onGround = true -- 1397
	else -- 1397
		a.onGround = false -- 1399
	end -- 1399
end -- 1285
function Play.prototype.restoreBracedShield(self, hp) -- 1404
	if not self.isCampaign or hp <= 0 then -- 1405
		return -- 1406
	end -- 1406
	local p = self.player -- 1408
	local bx = p.x + p.facing * 26 -- 1409
	self.bracedShield = { -- 1410
		x = bx, -- 1410
		y = p.y, -- 1410
		w = 30, -- 1410
		h = 64, -- 1410
		hp = hp -- 1410
	} -- 1410
	local existing = __TS__ArrayFind( -- 1411
		self.boxes, -- 1411
		function(____, b) return b.id == "braced_shield" end -- 1411
	) -- 1411
	if existing ~= nil then -- 1412
		existing.x0 = bx - 15 -- 1413
		existing.x1 = bx + 15 -- 1414
		existing.y0 = p.y -- 1415
		existing.y1 = p.y + 64 -- 1416
		existing.broken = false -- 1417
		existing.hidden = false -- 1418
	else -- 1418
		local ____self_boxes_59 = self.boxes -- 1420
		____self_boxes_59[#____self_boxes_59 + 1] = { -- 1420
			x0 = bx - 15, -- 1421
			x1 = bx + 15, -- 1421
			y0 = p.y, -- 1422
			y1 = p.y + 64, -- 1422
			depth = {min = -46, max = 46}, -- 1422
			label = "架起的残盾", -- 1422
			id = "braced_shield", -- 1422
			soft = true -- 1423
		} -- 1423
	end -- 1423
end -- 1404
function Play.prototype.protectResumeNpcOverlap(self) -- 1429
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1430
		local s = self.room.scavenger -- 1431
		if math.abs(self.player.x - self.scavX) < 110 then -- 1432
			local dist0 = math.abs(self.player.x - s.x0) -- 1433
			local dist1 = math.abs(self.player.x - s.x1) -- 1434
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1435
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1436
			self.scavDepth = SCAVENGER_DEPTH -- 1437
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1438
			self.scavState = "patrol" -- 1439
			self.scavSee = 0 -- 1440
			self.scavChase = false -- 1441
			self.scavT = 0 -- 1442
		end -- 1442
	end -- 1442
	local ____temp_62 = self.room.key == "forest" -- 1445
	if ____temp_62 then -- 1445
		local ____opt_60 = self.room.story -- 1445
		____temp_62 = (____opt_60 and ____opt_60.dog) ~= nil -- 1445
	end -- 1445
	if ____temp_62 then -- 1445
		local dog = self.room.story.dog -- 1446
		if math.abs(self.player.x - self.dogX) < 140 then -- 1447
			local dist0 = math.abs(self.player.x - dog.x0) -- 1448
			local dist1 = math.abs(self.player.x - dog.x1) -- 1449
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1450
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1451
			self.dogDepth = DOG_DEPTH -- 1452
			self.dogTargetDepth = DOG_DEPTH -- 1453
			self.dogState = "patrol" -- 1454
			self.dogT = 0 -- 1455
		end -- 1455
	end -- 1455
end -- 1429
function Play.prototype.submitFeIntent(self, intent) -- 1464
	local kind = intent == nil and "" or intent.kind -- 1465
	if kind == "gateReunionHold" then -- 1466
		if not self:isGateLike() or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1467
			return false -- 1468
		end -- 1468
		local holding = intent.holding == true -- 1470
		self.intentGateReunionHold = holding -- 1471
		if not holding and self.phase == "gate-wait" then -- 1472
			if self.handTicks > 0 then -- 1473
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1474
			end -- 1474
			self.handTicks = 0 -- 1476
			self.handArmed = true -- 1477
		end -- 1477
		return true -- 1479
	end -- 1479
	if kind == "reloadOpen" then -- 1481
		local camp = self.room.campaign -- 1482
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1483
			return false -- 1484
		end -- 1484
		self:beginReload() -- 1486
		return self.reloadOpen -- 1487
	end -- 1487
	if kind == "reloadPathPreview" then -- 1489
		local path = intent.path -- 1490
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1491
	end -- 1491
	if kind == "reloadTapNode" then -- 1493
		local node = intent.node -- 1494
		if type(node) == "number" then -- 1495
			self:reloadTapNode(node) -- 1496
			return true -- 1497
		end -- 1497
		return false -- 1499
	end -- 1499
	if kind == "reloadPathCommit" then -- 1501
		local path = intent.path -- 1502
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1503
			local list = path -- 1504
			local i = 0 -- 1505
			do -- 1505
				i = 0 -- 1506
				while i < #list do -- 1506
					do -- 1506
						if i == 0 and list[i + 1] == RELOAD_START then -- 1507
							goto __continue165 -- 1508
						end -- 1508
						self:reloadTapNode(list[i + 1]) -- 1510
					end -- 1510
					::__continue165:: -- 1510
					i = i + 1 -- 1506
				end -- 1506
			end -- 1506
			return true -- 1512
		end -- 1512
		return false -- 1514
	end -- 1514
	if kind == "reloadCancel" then -- 1516
		self:closeReloadPuzzle() -- 1517
		return true -- 1518
	end -- 1518
	if kind == "reloadUseAmmo" then -- 1520
		return self:useAmmoPack() -- 1521
	end -- 1521
	if kind == "craftSubmit" then -- 1523
		local recipeId = intent.recipeId -- 1524
		local requestId = intent.requestId -- 1525
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1526
			return self:craftAtBench(recipeId, requestId) -- 1527
		end -- 1527
		return false -- 1529
	end -- 1529
	if kind == "craftEquip" then -- 1531
		local weaponId = intent.weaponId -- 1532
		if type(weaponId) == "string" then -- 1533
			return self:equipWeapon(weaponId) -- 1534
		end -- 1534
		return false -- 1536
	end -- 1536
	if kind == "craftClose" then -- 1538
		self:closeCraftBench() -- 1539
		return true -- 1540
	end -- 1540
	if kind == "chooseTalent" then -- 1542
		local slot = intent.slot -- 1543
		if type(slot) == "number" then -- 1544
			return self:chooseTalent(slot) -- 1545
		end -- 1545
		return false -- 1547
	end -- 1547
	if kind == "wellPick" then -- 1549
		return self:pickWell() -- 1550
	end -- 1550
	if kind == "museumInteract" then -- 1552
		local target = type(intent.target) == "string" and intent.target or "" -- 1553
		if target == "well_pickup" or target == "well" then -- 1554
			return self:pickWell() -- 1555
		end -- 1555
		if self.room.key ~= "museum" then -- 1557
			return false -- 1558
		end -- 1558
		return self:triggerMuseumIntent(target) -- 1560
	end -- 1560
	return false -- 1562
end -- 1464
function Play.prototype.triggerMuseumIntent(self, target) -- 1566
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1567
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1570
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1571
	if self.phase == "museum-cabinet" then -- 1572
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1573
			self.pendingMuseumIntentTarget = "cabinet" -- 1574
			return true -- 1575
		end -- 1575
	end -- 1575
	if self.phase == "museum-hall" then -- 1578
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1579
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1580
			return true -- 1581
		end -- 1581
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1583
			self.pendingMuseumIntentTarget = "hall" -- 1584
			return true -- 1585
		end -- 1585
	end -- 1585
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1588
		self.pendingMuseumIntentTarget = "lamp" -- 1591
		return true -- 1592
	end -- 1592
	if self.phase == "museum-return" then -- 1594
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1595
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1597
			return true -- 1598
		end -- 1598
	end -- 1598
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1601
		self.pendingMuseumIntentTarget = "done" -- 1602
		return true -- 1603
	end -- 1603
	return false -- 1605
end -- 1566
function Play.prototype.captureCheckpoint(self, id) -- 1609
	local inv = self.run.inventory -- 1610
	self.checkpointSnap = { -- 1611
		id = id, -- 1612
		wood = inv.wood, -- 1613
		bell = inv.bell, -- 1614
		scrap = inv.scrap, -- 1615
		wedge = inv.wedge, -- 1616
		ammo = inv.ammo, -- 1617
		shield = inv.shield, -- 1618
		pass = inv.pass, -- 1619
		quickbelt = inv.quickbelt, -- 1620
		crafted = self.run.story.craftedWeapon, -- 1621
		equipped = self.equippedWeapon, -- 1622
		carry = self.carryOn -- 1623
	} -- 1623
	self.run.story.cp = self.checkpointSnap -- 1625
end -- 1609
function Play.prototype.applyCheckpointSnap(self, id) -- 1629
	local snap = self.run.story.cp -- 1630
	if snap == nil or snap.id ~= id then -- 1631
		return false -- 1632
	end -- 1632
	self.checkpointSnap = snap -- 1634
	local inv = self.run.inventory -- 1635
	inv.wood = snap.wood -- 1636
	inv.bell = snap.bell -- 1637
	inv.scrap = snap.scrap -- 1638
	inv.wedge = snap.wedge -- 1639
	inv.ammo = snap.ammo -- 1640
	inv.shield = snap.shield -- 1641
	inv.pass = snap.pass -- 1642
	inv.quickbelt = snap.quickbelt -- 1643
	self.run.story.craftedWeapon = snap.crafted -- 1644
	self.equippedWeapon = snap.equipped -- 1645
	self.run.story.equippedWeapon = snap.equipped -- 1646
	self.carryOn = snap.carry -- 1647
	self.run.story.carry = snap.carry -- 1648
	self.craftBench.active = false -- 1649
	self:syncCraftBench() -- 1650
	return true -- 1651
end -- 1629
function Play.prototype.restoreStory(self) -- 1654
	local story = self.run.story -- 1655
	if story == nil then -- 1656
		return -- 1657
	end -- 1657
	if story.maxHp > 0 then -- 1659
		self.maxHp = story.maxHp -- 1660
		self.hp = math.max( -- 1661
			1, -- 1661
			math.min(story.hp, story.maxHp) -- 1661
		) -- 1661
	end -- 1661
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1663
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1664
	end -- 1664
	self.storyRoute = story.route -- 1666
	self.storySettled = story.settled -- 1667
	self.hpAtGate = story.hpAtGate -- 1668
	self.maxHpAtGate = story.maxHpAtGate -- 1669
	self.handDone = story.handDone -- 1670
	self.lineSaid = story.lineSaid -- 1671
	self.tied = story.handDone -- 1672
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1673
	self.museumReturn = story.museumReturn -- 1674
	story.museumReturn = false -- 1675
	self.escortDone = story.escortDone -- 1676
	self:syncCraftBench() -- 1677
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1678
		self.cartAxle = self.room.cart.endX -- 1679
		self.cartDocked = true -- 1680
	end -- 1680
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1682
	self.waterSeen = story.segments.water_lantern == true -- 1684
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1686
		self:applyCheckpointSnap(self.checkpoint) -- 1687
	end -- 1687
	if self.room.key == "gatepath" and self.carryOn then -- 1690
		self.phase = "gatepath-carry" -- 1691
		self.pathDone = true -- 1692
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1693
	end -- 1693
	if self.room.key == "tower" and story.route == "soldier" then -- 1696
		self.carryOn = false -- 1697
		self.run.story.carry = false -- 1698
		self.player.w = SOLDIER_W -- 1699
		self.player.h = SOLDIER_H -- 1700
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1701
		self.partner = { -- 1702
			x = math.max(self.ox + 408, self.player.x - 24), -- 1703
			y = 0, -- 1704
			depth = 0, -- 1705
			depthSpeed = 0, -- 1706
			vx = 0, -- 1707
			vy = 0, -- 1708
			w = CHILD_W, -- 1709
			h = CHILD_H, -- 1710
			onGround = true, -- 1711
			facing = 1, -- 1712
			crouch = false, -- 1713
			rollT = 0, -- 1714
			covered = false, -- 1715
			alive = true -- 1716
		} -- 1716
	end -- 1716
	if self.room.key == "tower" then -- 1720
		if story.segments.tower_door == true then -- 1721
			self:openTowerDoor() -- 1722
		end -- 1722
		self.towerHanded = story.segments.tower_handover == true -- 1724
		self.deskHold = 0 -- 1725
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1726
			self.phase = story.phase -- 1727
			self.phaseTick = story.phaseTick -- 1728
			if story.phase == "tower-knock" then -- 1729
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1730
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1731
				self:writeTowerNames() -- 1732
			end -- 1732
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1734
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1735
				self.player.y = 0 -- 1736
				if story.route == "soldier" and self.partner.alive then -- 1737
					self.partner.x = self.player.x - 28 -- 1738
					self.partner.y = 0 -- 1739
					self.partner.facing = 1 -- 1740
				end -- 1740
			end -- 1740
		end -- 1740
	end -- 1740
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1746
		local ph = story.phase -- 1747
		if self.room.key == "city_night" and ph == "city-explore" then -- 1748
			self.phase = "city-explore" -- 1749
			self.run.joined = true -- 1750
			self.partner.crouch = false -- 1751
			self.partner.h = CHILD_H -- 1752
			self.partner.alive = true -- 1753
			return -- 1754
		end -- 1754
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1756
			self.phase = ph -- 1757
			self.phaseTick = story.phaseTick -- 1758
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1759
			self.player.y = 0 -- 1760
			self.player.depth = 0 -- 1761
			self.player.vx = 0 -- 1762
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1764
			self.partner.y = 0 -- 1765
			self.partner.depth = 0 -- 1766
			self.partner.vx = 0 -- 1767
			self.partner.alive = true -- 1768
			if ph == "prologue-follow" then -- 1769
				self.partner.crouch = false -- 1770
				self.partner.h = CHILD_H -- 1771
			else -- 1771
				self.partner.crouch = true -- 1773
				self.partner.h = CHILD_CROUCH_H -- 1774
			end -- 1774
			self.cam.x = self.player.x -- 1776
			return -- 1777
		end -- 1777
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1779
			return -- 1780
		end -- 1780
	end -- 1780
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1783
		return -- 1784
	end -- 1784
	local ____temp_63 -- 1786
	if self.room.story == nil then -- 1786
		____temp_63 = nil -- 1786
	else -- 1786
		____temp_63 = self.room.story.gate -- 1786
	end -- 1786
	local g = ____temp_63 -- 1786
	if g == nil then -- 1787
		return -- 1788
	end -- 1788
	if story.phase == "gate-send" then -- 1791
		self.phase = "gate-send" -- 1792
		self.gateTick = g.holdTicks -- 1793
		self.gateSpawned = #GATE_WAVE_MARKS -- 1794
		self.enemies = {} -- 1795
		self.player.x = self.ox + g.doorX - 40 -- 1796
		self.player.y = 0 -- 1797
		self.player.depth = 0 -- 1798
		self.player.vx = 0 -- 1799
		self.player.vy = 0 -- 1800
		self.player.onGround = true -- 1801
		self.partner.x = self.ox + g.waitX -- 1802
		self.partner.y = 0 -- 1803
		self.partner.depth = 0 -- 1804
		self.partner.alive = true -- 1805
		self.cam.x = self.player.x -- 1806
		self.handTicks = 0 -- 1807
		self.handArmed = false -- 1808
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1809
		return -- 1810
	end -- 1810
	if not story.settled then -- 1812
		return -- 1813
	end -- 1813
	self.gateTick = g.holdTicks -- 1816
	self.gateSpawned = #GATE_WAVE_MARKS -- 1817
	self.enemies = {} -- 1818
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1819
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1820
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1821
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1822
		self:swapToChild(g.doorX + 30) -- 1823
		self.countPrevMove = 0 -- 1824
		self.countArmed = false -- 1825
		return -- 1826
	end -- 1826
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1828
		self.phase = story.phase -- 1829
		self.countTick = ____exports.GATE_COUNT_END -- 1830
		self.gateCountDoneEmitted = true -- 1831
		self.phaseTick = story.phaseTick -- 1832
		self:swapToChild(g.doorX + 30) -- 1833
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1834
			0, -- 1834
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1834
		) -- 1834
		self.handArmed = false -- 1835
	end -- 1835
end -- 1654
function Play.prototype.buildWorld(self) -- 1840
	local room = self.room -- 1841
	self.boxes = {} -- 1842
	self.floors = {} -- 1843
	local i = 0 -- 1844
	do -- 1844
		i = 0 -- 1845
		while i < #room.floors do -- 1845
			local f = room.floors[i + 1] -- 1846
			local ____self_floors_69 = self.floors -- 1847
			local ____f_x0_65 = f.x0 -- 1848
			local ____f_x1_66 = f.x1 -- 1848
			local ____f_y_67 = f.y -- 1848
			local ____f_y_68 = f.y -- 1848
			local ____temp_64 -- 1849
			if room.depth == nil then -- 1849
				____temp_64 = nil -- 1849
			else -- 1849
				____temp_64 = f.depth -- 1849
			end -- 1849
			____self_floors_69[#____self_floors_69 + 1] = { -- 1847
				x0 = ____f_x0_65, -- 1848
				x1 = ____f_x1_66, -- 1848
				y0 = ____f_y_67, -- 1848
				y1 = ____f_y_68, -- 1848
				depth = ____temp_64 -- 1849
			} -- 1849
			i = i + 1 -- 1845
		end -- 1845
	end -- 1845
	do -- 1845
		i = 0 -- 1852
		while i < #room.solids do -- 1852
			local s = room.solids[i + 1] -- 1853
			if not s.decorative then -- 1854
				local ____self_boxes_81 = self.boxes -- 1859
				local ____s_x_72 = s.x -- 1860
				local ____temp_73 = s.x + s.w -- 1860
				local ____s_y_74 = s.y -- 1860
				local ____temp_75 = s.y + s.h -- 1860
				local ____temp_70 -- 1861
				if room.depth == nil then -- 1861
					____temp_70 = nil -- 1861
				else -- 1861
					____temp_70 = s.depth -- 1861
				end -- 1861
				local ____temp_76 = s.passable == true -- 1862
				local ____s_label_77 = s.label -- 1862
				local ____s_id_78 = s.id -- 1863
				local ____temp_79 = s.soft == true -- 1863
				local ____temp_80 = s.hidden == true -- 1863
				local ____temp_71 -- 1864
				if s.breakable == nil then -- 1864
					____temp_71 = nil -- 1864
				else -- 1864
					____temp_71 = __TS__ObjectAssign({}, s.breakable) -- 1864
				end -- 1864
				____self_boxes_81[#____self_boxes_81 + 1] = { -- 1859
					x0 = ____s_x_72, -- 1860
					x1 = ____temp_73, -- 1860
					y0 = ____s_y_74, -- 1860
					y1 = ____temp_75, -- 1860
					depth = ____temp_70, -- 1861
					passable = ____temp_76, -- 1862
					label = ____s_label_77, -- 1862
					id = ____s_id_78, -- 1863
					soft = ____temp_79, -- 1863
					hidden = ____temp_80, -- 1863
					breakable = ____temp_71, -- 1864
					interact = s.interact -- 1865
				} -- 1865
			end -- 1865
			i = i + 1 -- 1852
		end -- 1852
	end -- 1852
	local arch = room.arch -- 1869
	if arch.h > 0 then -- 1870
		local bottom = arch.y + arch.h -- 1871
		local ____self_boxes_86 = self.boxes -- 1872
		local ____arch_x0_83 = arch.x0 -- 1873
		local ____arch_x1_84 = arch.x1 -- 1873
		local ____temp_85 = bottom + (arch.thickness or 1) -- 1873
		local ____temp_82 -- 1874
		if room.depth == nil then -- 1874
			____temp_82 = nil -- 1874
		else -- 1874
			____temp_82 = arch.depth or room.depth -- 1874
		end -- 1874
		____self_boxes_86[#____self_boxes_86 + 1] = { -- 1872
			x0 = ____arch_x0_83, -- 1873
			x1 = ____arch_x1_84, -- 1873
			y0 = bottom, -- 1873
			y1 = ____temp_85, -- 1873
			depth = ____temp_82, -- 1874
			label = arch.label -- 1875
		} -- 1875
	end -- 1875
	do -- 1875
		i = 0 -- 1878
		while i < #room.stairs do -- 1878
			local st = room.stairs[i + 1] -- 1879
			local n = st.steps + 1 -- 1880
			local stepW = (st.x1 - st.x0) / n -- 1881
			local k = 0 -- 1882
			do -- 1882
				k = 0 -- 1883
				while k < n do -- 1883
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1884
					local x0 = st.x0 + stepW * k -- 1885
					local ____self_boxes_90 = self.boxes -- 1888
					local ____temp_88 = x0 + stepW -- 1889
					local ____temp_89 = -8 -- 1889
					local ____temp_87 -- 1890
					if room.depth == nil then -- 1890
						____temp_87 = nil -- 1890
					else -- 1890
						____temp_87 = st.depth -- 1890
					end -- 1890
					____self_boxes_90[#____self_boxes_90 + 1] = { -- 1888
						x0 = x0, -- 1889
						x1 = ____temp_88, -- 1889
						y0 = ____temp_89, -- 1889
						y1 = y, -- 1889
						depth = ____temp_87, -- 1890
						passable = true, -- 1891
						crouchStep = st.crouchStep -- 1891
					} -- 1891
					k = k + 1 -- 1883
				end -- 1883
			end -- 1883
			i = i + 1 -- 1878
		end -- 1878
	end -- 1878
end -- 1840
function Play.prototype.setupCampaign(self) -- 1901
	local wr = self.room -- 1902
	local c = wr.campaign -- 1903
	if c == nil then -- 1904
		return -- 1905
	end -- 1905
	self.roomStartTick = self.run.ticks -- 1907
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1908
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1910
		self.run.joined = true -- 1913
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1914
		local ____self_run_95 = self.run -- 1916
		local ____temp_94 -- 1916
		if wr.key == "s2-drygoods" then -- 1916
			local ____temp_93 = self.run.route ~= "drygoods" -- 1917
			if not ____temp_93 then -- 1917
				local ____opt_91 = self.run.props.s2_board -- 1917
				____temp_93 = (____opt_91 and ____opt_91.broken) == true -- 1917
			end -- 1917
			____temp_94 = ____temp_93 -- 1917
		else -- 1917
			____temp_94 = wr.key == "c1-yard" and self.run.c1Latch -- 1918
		end -- 1918
		____self_run_95.joined = ____temp_94 -- 1916
	end -- 1916
	local x = wr.minX + 60 -- 1920
	local y = 0 -- 1921
	local depth = 0 -- 1922
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1923
		x = wr.minX + 210 -- 1924
		depth = -32 -- 1925
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1926
		x = wr.minX + 40 -- 1927
		y = 32 -- 1928
		depth = 32 -- 1929
	end -- 1929
	self.player = { -- 1931
		x = x, -- 1932
		y = y, -- 1932
		depth = depth, -- 1932
		depthSpeed = 0, -- 1932
		vx = 0, -- 1932
		vy = 0, -- 1932
		w = SOLDIER_W, -- 1933
		h = SOLDIER_H, -- 1933
		onGround = y <= 0, -- 1933
		facing = 1, -- 1933
		crouch = false, -- 1933
		rollT = 0, -- 1933
		covered = false, -- 1933
		alive = true -- 1933
	} -- 1933
	self.coyoteT = 0 -- 1935
	self.jumpBufT = 0 -- 1936
	self.playerJumped = false -- 1937
	self.jumpCutActive = false -- 1938
	self.partner = { -- 1939
		x = x + 60, -- 1940
		y = y, -- 1940
		depth = depth, -- 1940
		depthSpeed = 0, -- 1940
		vx = 0, -- 1940
		vy = 0, -- 1940
		w = CHILD_W, -- 1941
		h = CHILD_H, -- 1941
		onGround = y <= 0, -- 1941
		facing = 1, -- 1941
		crouch = false, -- 1941
		rollT = 0, -- 1941
		covered = false, -- 1941
		alive = true -- 1941
	} -- 1941
	self.cam.x = x -- 1943
	self.cam.y = y + CAM_LOOK_UP -- 1944
	self.phase = "run" -- 1945
	self.hp = self.maxHp -- 1946
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1947
		if self.run.story.talents == nil then -- 1948
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1949
		end -- 1949
		local st = self.run.story.talents -- 1951
		local variants = ESCORT_VARIANTS[wr.key] -- 1952
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1953
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1954
		else -- 1954
			st.variant = 0 -- 1956
		end -- 1956
		if wr.key == "escort3" or wr.key == "north_road" then -- 1960
			if st.room ~= wr.key then -- 1961
				st.room = wr.key -- 1962
				st.deferred = true -- 1963
				st.offers = {} -- 1964
			end -- 1964
		else -- 1964
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1967
		end -- 1967
	end -- 1967
	self:buildEnemies() -- 1970
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1971
	local i = 0 -- 1972
	do -- 1972
		i = 0 -- 1973
		while i < #self.boxes do -- 1973
			do -- 1973
				local b = self.boxes[i + 1] -- 1974
				if b.id == nil then -- 1975
					goto __continue245 -- 1976
				end -- 1976
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1979
					b.broken = true -- 1980
					goto __continue245 -- 1981
				end -- 1981
				local st = self.run.props[b.id] -- 1983
				if st ~= nil then -- 1984
					b.broken = st.broken -- 1985
					local ____temp_96 -- 1986
					if b.breakable == nil then -- 1986
						____temp_96 = nil -- 1986
					else -- 1986
						____temp_96 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1986
					end -- 1986
					b.breakable = ____temp_96 -- 1986
					b.hidden = b.hidden == true and st.revealed ~= true -- 1987
					if b.hidden then -- 1988
						b.broken = true -- 1989
					end -- 1989
				elseif b.hidden == true then -- 1991
					b.broken = true -- 1993
				end -- 1993
			end -- 1993
			::__continue245:: -- 1993
			i = i + 1 -- 1973
		end -- 1973
	end -- 1973
	if wr.cart.bodyW > 0 then -- 1996
		self.cartAxle = wr.cart.startX -- 1997
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1998
			self.cartAxle = wr.cart.endX -- 1999
			self.cartDocked = true -- 2000
		end -- 2000
	end -- 2000
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2003
end -- 1901
function Play.prototype.log(self, line) -- 2006
	local ____self_run_log_97 = self.run.log -- 2007
	____self_run_log_97[#____self_run_log_97 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2007
	if #self.run.log > 120 then -- 2008
		table.remove(self.run.log, 1) -- 2009
	end -- 2009
end -- 2006
function Play.prototype.setupCityNightProps(self) -- 2014
	local wr = self.room -- 2015
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2016
	local i = 0 -- 2017
	do -- 2017
		i = 0 -- 2018
		while i < #self.boxes do -- 2018
			do -- 2018
				local b = self.boxes[i + 1] -- 2019
				if b.id == nil then -- 2020
					goto __continue257 -- 2021
				end -- 2021
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2023
					b.broken = true -- 2024
					goto __continue257 -- 2025
				end -- 2025
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2027
					b.broken = true -- 2028
					goto __continue257 -- 2029
				end -- 2029
				local st = self.run.props[b.id] -- 2031
				if st ~= nil then -- 2032
					b.broken = st.broken -- 2033
					local ____temp_98 -- 2034
					if b.breakable == nil then -- 2034
						____temp_98 = nil -- 2034
					else -- 2034
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2034
					end -- 2034
					b.breakable = ____temp_98 -- 2034
					b.hidden = b.hidden == true and st.revealed ~= true -- 2035
					if b.hidden then -- 2036
						b.broken = true -- 2037
					end -- 2037
				elseif b.hidden == true then -- 2039
					b.broken = true -- 2040
				end -- 2040
			end -- 2040
			::__continue257:: -- 2040
			i = i + 1 -- 2018
		end -- 2018
	end -- 2018
	if wr.cart.bodyW > 0 then -- 2043
		self.cartAxle = wr.cart.startX -- 2044
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2045
			self.cartAxle = wr.cart.endX -- 2046
			self.cartDocked = true -- 2047
		end -- 2047
	end -- 2047
end -- 2014
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2053
	if self.room.key ~= "city_night" then -- 2054
		return -- 2055
	end -- 2055
	self.cityZone = math.max( -- 2057
		0, -- 2057
		math.min(3, zoneIdx) -- 2057
	) -- 2057
	self.childMode = false -- 2058
	self.player.w = SOLDIER_W -- 2059
	self.player.h = SOLDIER_H -- 2060
	self.partner.alive = true -- 2061
	self.partner.crouch = false -- 2062
	self.partner.h = CHILD_H -- 2063
	if self.cityZone == 0 then -- 2064
		self.phase = "prologue-wait" -- 2065
		self:placeActorSafely(self.player, 260, 0, 0) -- 2066
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2067
		self.partner.crouch = true -- 2068
		self.partner.h = CHILD_CROUCH_H -- 2069
	elseif self.cityZone == 1 then -- 2070
		self.phase = "city-explore" -- 2071
		self.run.joined = true -- 2072
		self.checkpoint = 980 -- 2073
		self:placeActorSafely(self.player, 990, 0, 0) -- 2074
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2075
	elseif self.cityZone == 2 then -- 2076
		self.phase = "city-explore" -- 2077
		self.run.joined = true -- 2078
		self.checkpoint = 2780 -- 2079
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2080
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2081
		local i = 0 -- 2083
		do -- 2083
			i = 0 -- 2084
			while i < #self.enemies do -- 2084
				if self.enemies[i + 1].x < 2600 then -- 2085
					self.enemies[i + 1].alive = false -- 2086
				end -- 2086
				i = i + 1 -- 2084
			end -- 2084
		end -- 2084
	else -- 2084
		self.phase = "gate-idle" -- 2090
		self.run.joined = true -- 2091
		self.run.c1Latch = true -- 2092
		self.run.c2Latch = true -- 2093
		self.cartDocked = true -- 2094
		if self.room.cart ~= nil then -- 2095
			self.cartAxle = self.room.cart.endX -- 2096
		end -- 2096
		self.checkpoint = 5560 -- 2098
		self.enemies = {} -- 2099
		local bi = 0 -- 2100
		do -- 2100
			bi = 0 -- 2101
			while bi < #self.boxes do -- 2101
				local bid = self.boxes[bi + 1].id -- 2102
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2103
					self.boxes[bi + 1].broken = true -- 2104
				end -- 2104
				bi = bi + 1 -- 2101
			end -- 2101
		end -- 2101
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2107
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2108
	end -- 2108
	self.cam.x = self.player.x -- 2110
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2111
end -- 2053
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2115
	if self.room.key ~= "north_road" then -- 2116
		return -- 2117
	end -- 2117
	local z = math.max( -- 2119
		0, -- 2119
		math.min(2, zoneIdx) -- 2119
	) -- 2119
	self.run.joined = true -- 2120
	self.run.story.route = "soldier" -- 2121
	self.storyRoute = "soldier" -- 2122
	self.storySettled = true -- 2123
	if z == 0 then -- 2124
		self.northCarryDone = false -- 2125
		self.northBenchRestDone = false -- 2126
		self.carryOn = false -- 2127
		self.run.story.carry = false -- 2128
		self:placeActorSafely(self.player, 80, 0, 0) -- 2129
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2130
	elseif z == 1 then -- 2131
		self.northCarryDone = true -- 2132
		self.northBenchRestDone = true -- 2133
		self.carryOn = false -- 2134
		self.run.story.carry = false -- 2135
		self.checkpoint = 2480 -- 2136
		if self.run.inventory.wood < 2 then -- 2138
			self.run.inventory.wood = 2 -- 2138
		end -- 2138
		if self.run.inventory.bell < 2 then -- 2139
			self.run.inventory.bell = 2 -- 2139
		end -- 2139
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2140
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2141
		local i = 0 -- 2142
		do -- 2142
			i = 0 -- 2143
			while i < #self.enemies do -- 2143
				if self.enemies[i + 1].x < 2200 then -- 2144
					self.enemies[i + 1].alive = false -- 2145
				end -- 2145
				i = i + 1 -- 2143
			end -- 2143
		end -- 2143
	else -- 2143
		self.northCarryDone = true -- 2149
		self.northBenchRestDone = true -- 2150
		self.carryOn = true -- 2151
		self.run.story.carry = true -- 2152
		self.checkpoint = 3420 -- 2153
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2154
		self:carryPose() -- 2155
		local i = 0 -- 2156
		do -- 2156
			i = 0 -- 2157
			while i < #self.enemies do -- 2157
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2158
					self.enemies[i + 1].alive = false -- 2159
				end -- 2159
				i = i + 1 -- 2157
			end -- 2157
		end -- 2157
	end -- 2157
	self.cam.x = self.player.x -- 2163
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2164
end -- 2115
function Play.prototype.buildEnemies(self) -- 2167
	self.enemies = {} -- 2168
	if self.isCampaign or self.room.key == "city_night" then -- 2169
		local variants = ESCORT_VARIANTS[self.room.key] -- 2170
		local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2171
		local ____useVariant_102 -- 2177
		if useVariant then -- 2177
			local ____temp_101 = #variants - 1 -- 2178
			local ____opt_99 = self.run.story.talents -- 2178
			____useVariant_102 = math.max( -- 2178
				0, -- 2178
				math.min(____temp_101, ____opt_99 and ____opt_99.variant or 0) -- 2178
			) -- 2178
		else -- 2178
			____useVariant_102 = 0 -- 2179
		end -- 2179
		local vIdx = ____useVariant_102 -- 2177
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 2180
		local i = 0 -- 2181
		do -- 2181
			i = 0 -- 2182
			while i < #spawnList do -- 2182
				local sp = spawnList[i + 1] -- 2183
				local kind = sp.kind or "gunner" -- 2184
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2185
				local sx = useVariant and self.ox + sp.x or sp.x -- 2186
				local ____self_enemies_103 = self.enemies -- 2187
				____self_enemies_103[#____self_enemies_103 + 1] = { -- 2187
					x = sx, -- 2188
					y = sp.y, -- 2188
					depth = sp.depth, -- 2188
					w = 26, -- 2188
					h = sp.h, -- 2188
					alive = true, -- 2188
					hitT = 0, -- 2188
					warnT = 0, -- 2188
					fireCd = 40, -- 2188
					kind = kind, -- 2189
					shieldHp = hp, -- 2189
					shieldHpMax = hp, -- 2189
					drop = sp.drop or "none", -- 2189
					homeX = sx, -- 2190
					swingT = 0, -- 2190
					awake = false, -- 2190
					squad = i -- 2190
				} -- 2190
				i = i + 1 -- 2182
			end -- 2182
		end -- 2182
		return -- 2193
	end -- 2193
	if self.room.key == "checkpoint" then -- 2195
		local ____self_enemies_104 = self.enemies -- 2196
		____self_enemies_104[#____self_enemies_104 + 1] = { -- 2196
			x = self.ox + 430, -- 2196
			y = 0, -- 2196
			w = 26, -- 2196
			h = 84, -- 2196
			alive = true, -- 2196
			hitT = 0, -- 2196
			warnT = 0, -- 2196
			fireCd = 0 -- 2196
		} -- 2196
		local ____self_enemies_105 = self.enemies -- 2197
		____self_enemies_105[#____self_enemies_105 + 1] = { -- 2197
			x = self.ox + 505, -- 2197
			y = 0, -- 2197
			w = 26, -- 2197
			h = 84, -- 2197
			alive = true, -- 2197
			hitT = 0, -- 2197
			warnT = 0, -- 2197
			fireCd = 0 -- 2197
		} -- 2197
		return -- 2198
	end -- 2198
	if self.room.key == "street" then -- 2200
		local ____self_enemies_106 = self.enemies -- 2202
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 2202
			x = self.ox + 340, -- 2202
			y = 0, -- 2202
			w = 26, -- 2202
			h = 84, -- 2202
			alive = true, -- 2202
			hitT = 0, -- 2202
			warnT = 0, -- 2202
			fireCd = 0 -- 2202
		} -- 2202
		local ____self_enemies_107 = self.enemies -- 2203
		____self_enemies_107[#____self_enemies_107 + 1] = { -- 2203
			x = self.ox + 560, -- 2203
			y = 0, -- 2203
			w = 26, -- 2203
			h = 84, -- 2203
			alive = true, -- 2203
			hitT = 0, -- 2203
			warnT = 0, -- 2203
			fireCd = 0 -- 2203
		} -- 2203
	end -- 2203
end -- 2167
function Play.prototype.emit(self, name, data) -- 2209
	local ____self_events_108 = self.events -- 2210
	____self_events_108[#____self_events_108 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2210
	self.eventSeq = self.eventSeq + 1 -- 2211
	if #self.events > 256 then -- 2212
		table.remove(self.events, 1) -- 2213
	end -- 2213
end -- 2209
function Play.prototype.drainEvents(self) -- 2221
	local out = self.events -- 2222
	self.events = {} -- 2223
	return out -- 2224
end -- 2221
function Play.prototype.adoptEvents(self, events) -- 2233
	if #events == 0 then -- 2234
		return -- 2235
	end -- 2235
	local keep = {} -- 2237
	local i = 0 -- 2238
	do -- 2238
		i = 0 -- 2239
		while i < #events do -- 2239
			do -- 2239
				local e = events[i + 1] -- 2240
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2241
					goto __continue304 -- 2242
				end -- 2242
				keep[#keep + 1] = e -- 2244
			end -- 2244
			::__continue304:: -- 2244
			i = i + 1 -- 2239
		end -- 2239
	end -- 2239
	if #keep == 0 then -- 2246
		return -- 2247
	end -- 2247
	self.events = __TS__ArrayConcat(keep, self.events) -- 2249
	do -- 2249
		i = 0 -- 2250
		while i < #self.events do -- 2250
			self.events[i + 1].seq = i -- 2251
			i = i + 1 -- 2250
		end -- 2250
	end -- 2250
	self.eventSeq = #self.events -- 2253
end -- 2233
function Play.prototype.talentRank(self, talent) -- 2256
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2257
		return self.run.story.talents.ranks[talent] or 0 -- 2258
	end -- 2258
	return 0 -- 2260
end -- 2256
function Play.prototype.reloadNeedTicks(self) -- 2264
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2265
end -- 2264
function Play.prototype.getStoryTalentOffers(self) -- 2269
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2270
		return {} -- 2271
	end -- 2271
	local st = self.run.story.talents -- 2273
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2274
end -- 2269
function Play.prototype.getStoryTalentRanks(self) -- 2278
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2279
		return nil -- 2280
	end -- 2280
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2282
end -- 2278
function Play.prototype.getEscortAttempt(self) -- 2286
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2287
end -- 2286
function Play.prototype.chooseTalent(self, slot) -- 2290
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2291
		return false -- 2292
	end -- 2292
	local st = self.run.story.talents -- 2294
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2295
	if st == nil or talent == nil then -- 2296
		return false -- 2297
	end -- 2297
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2299
	st.offers = {} -- 2300
	self.talentModalActive = false -- 2301
	local extraMsg = "" -- 2302
	if talent == "vitality" then -- 2303
		self.maxHp = self.maxHp + 1 -- 2304
		self.hp = self.hp + 1 -- 2305
		self.run.story.maxHp = self.maxHp -- 2306
		self.run.story.hp = self.hp -- 2307
	elseif talent == "salvage" then -- 2308
		local inv = self.run.inventory -- 2309
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2310
			inv.wood = inv.wood + 1 -- 2311
			extraMsg = " · 得木纹筹×1" -- 2312
		else -- 2312
			inv.bell = inv.bell + 1 -- 2314
			extraMsg = " · 得铃纹筹×1" -- 2315
		end -- 2315
		self:syncCraftBench() -- 2317
	end -- 2317
	self.sessionDirty = true -- 2319
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2320
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2321
	return true -- 2322
end -- 2290
function Play.prototype.beginReload(self) -- 2329
	self.reloadT = self:reloadTicks() -- 2330
	local camp = self.room.campaign -- 2331
	if camp ~= nil and camp.reloadPuzzle == true then -- 2332
		self:openReloadPuzzle() -- 2333
	end -- 2333
end -- 2329
function Play.prototype.openReloadPuzzle(self) -- 2338
	self.jumpBufT = 0 -- 2339
	self.reloadOpen = true -- 2340
	self.reloadAnswerTicks = 0 -- 2341
	self.reloadWorldTicks = 0 -- 2342
	self.reloadPath = {RELOAD_START} -- 2343
	self.reloadPendingEffect = "" -- 2344
	self.reloadTryCount = self.reloadTryCount + 1 -- 2345
	self:emit( -- 2346
		"reloadOpen", -- 2346
		{ -- 2346
			tryCount = self.reloadTryCount, -- 2346
			needTicks = self:reloadNeedTicks() -- 2346
		} -- 2346
	) -- 2346
end -- 2338
function Play.prototype.closeReloadPuzzle(self) -- 2350
	self.reloadOpen = false -- 2351
	self.reloadAnswerTicks = 0 -- 2352
	self.reloadWorldTicks = 0 -- 2353
	self.reloadPath = {RELOAD_START} -- 2354
	self.reloadPendingEffect = "" -- 2355
end -- 2350
function Play.prototype.reloadTapNode(self, node) -- 2362
	if not self.reloadOpen then -- 2363
		return -- 2364
	end -- 2364
	local path = self.reloadPath -- 2366
	local last = path[#path] -- 2367
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2368
		self.reloadPath = {RELOAD_START} -- 2369
		self:emit("reloadInvalid", {node = node, at = last}) -- 2370
		return -- 2371
	end -- 2371
	path[#path + 1] = node -- 2373
	if node ~= RELOAD_TARGET then -- 2374
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2375
		return -- 2376
	end -- 2376
	if not reloadPathValid(path) then -- 2378
		self.reloadPath = {RELOAD_START} -- 2379
		self:emit("reloadInvalid", {node = node, at = last}) -- 2380
		return -- 2381
	end -- 2381
	self.reloadPendingEffect = reloadEffectOf(path) -- 2383
	self.reloadOpen = false -- 2384
	self.reloadT = 0 -- 2385
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2386
	self:flashSet( -- 2389
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2389
		1.4 -- 2389
	) -- 2389
end -- 2362
function Play.prototype.consumeReloadEffect(self) -- 2393
	local e = self.reloadPendingEffect -- 2394
	if e ~= "" then -- 2395
		self.reloadPendingEffect = "" -- 2396
	end -- 2396
	return e -- 2398
end -- 2393
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2405
	if count == nil then -- 2405
		count = 1 -- 2405
	end -- 2405
	if delayTicks == nil then -- 2405
		delayTicks = 60 -- 2405
	end -- 2405
	local best = -1 -- 2406
	local bestD = 1000000000 -- 2407
	local i = 0 -- 2408
	local woken = {} -- 2409
	local n = 0 -- 2410
	while n < count do -- 2411
		best = -1 -- 2412
		bestD = 1000000000 -- 2413
		do -- 2413
			i = 0 -- 2414
			while i < #self.enemies do -- 2414
				do -- 2414
					if woken[i] == true then -- 2415
						goto __continue338 -- 2416
					end -- 2416
					local e = self.enemies[i + 1] -- 2418
					if not e.alive then -- 2419
						goto __continue338 -- 2420
					end -- 2420
					local d = math.abs(e.x - from.x) -- 2422
					if d < bestD then -- 2423
						bestD = d -- 2424
						best = i -- 2425
					end -- 2425
				end -- 2425
				::__continue338:: -- 2425
				i = i + 1 -- 2414
			end -- 2414
		end -- 2414
		if best < 0 then -- 2428
			break -- 2429
		end -- 2429
		woken[best] = true -- 2431
		local e = self.enemies[best + 1] -- 2432
		e.awake = true -- 2433
		e.warnT = 0 -- 2434
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2435
		n = n + 1 -- 2436
	end -- 2436
	if n == 0 then -- 2438
		return -- 2439
	end -- 2439
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2441
end -- 2405
function Play.prototype.reloadTicks(self) -- 2444
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2445
end -- 2444
function Play.prototype.update(self, dt, input) -- 2448
	self:syncCraftBench() -- 2449
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2450
		self:closeCraftBench() -- 2451
		return -- 2452
	end -- 2452
	if input.pause.pressed then -- 2454
		self.paused = not self.paused -- 2455
	end -- 2455
	if self.flashT > 0 then -- 2457
		self.flashT = self.flashT - dt -- 2458
		if self.flashT <= 0 then -- 2459
			self.flash = "" -- 2460
		end -- 2460
	end -- 2460
	if self.traceT > 0 then -- 2463
		self.traceT = self.traceT - dt -- 2464
		if self.traceT <= 0 then -- 2465
			self.trace = nil -- 2466
		end -- 2466
	end -- 2466
	if self.paused then -- 2469
		self:updateCamera(dt) -- 2470
		return -- 2471
	end -- 2471
	if self.escortFailed then -- 2474
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2475
		self:updateCamera(dt) -- 2476
		return -- 2477
	end -- 2477
	if self.craftBench.active then -- 2481
		self:updateCamera(dt) -- 2482
		return -- 2483
	end -- 2483
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2486
		self:updateCamera(dt) -- 2487
		return -- 2488
	end -- 2488
	if self.storyDialogJustClosedT > 0 then -- 2490
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2491
	end -- 2491
	if self:isStoryDialogActive() then -- 2494
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2495
		if input.interact.pressed or input.jump.pressed or input.fire.pressed then -- 2496
			self:advanceStoryDialog() -- 2497
		end -- 2497
		self:updateCamera(dt) -- 2499
		return -- 2500
	end -- 2500
	if self.reloadOpen then -- 2505
		local needTicks = self:reloadNeedTicks() -- 2506
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2507
		if self.reloadAnswerTicks > needTicks then -- 2508
			self.reloadOpen = false -- 2509
			self.reloadPendingEffect = "" -- 2510
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2511
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2512
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2513
			self:updateCamera(dt) -- 2514
			return -- 2515
		else -- 2515
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2517
		end -- 2517
	end -- 2517
	self.ticks = self.ticks + 1 -- 2521
	if self.invulnT > 0 then -- 2524
		self.invulnT = self.invulnT - 1 -- 2525
	end -- 2525
	if self.isCampaign then -- 2527
		local ____self_run_109, ____ticks_110 = self.run, "ticks" -- 2528
		____self_run_109[____ticks_110] = ____self_run_109[____ticks_110] + 1 -- 2528
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2529
	end -- 2529
	local p = self.player -- 2531
	self:stepPlayer(p, dt, input) -- 2532
	self:refreshCover(p, input) -- 2534
	if self.carryOn then -- 2535
		self:carryPose() -- 2536
	end -- 2536
	if self.isCampaign then -- 2538
		self:stepCampaign(dt, input) -- 2539
		if not self.carryOn then -- 2540
			self:stepCampaignPartner(dt) -- 2541
		end -- 2541
	elseif self:isCityExplore() then -- 2543
		self:stepCityNight(dt, input) -- 2544
		self:stepCampaignPartner(dt) -- 2545
	end -- 2545
	self:stepEnemies(dt, input) -- 2549
	if not self.isCampaign and not self:isCityExplore() then -- 2550
		self:stepStory(dt, input) -- 2551
		self:stepEscort(dt, input) -- 2552
		self:stepVillage(dt, input) -- 2553
		self:stepChase(dt, input) -- 2554
		self:stepInteract(dt, input) -- 2555
	end -- 2555
	self:updateGate() -- 2557
	if self.tutorialDirector ~= nil then -- 2558
		self.tutorialDirector:update(self, dt) -- 2559
	end -- 2559
	self:updateCamera(dt) -- 2561
	self:syncStory() -- 2563
end -- 2448
function Play.prototype.isEnemyLineClear(self, index) -- 2567
	local e = self.enemies[index + 1] -- 2568
	if e == nil or not e.alive then -- 2569
		return false -- 2570
	end -- 2570
	if self.reloadPendingEffect == "light" then -- 2572
		return true -- 2573
	end -- 2573
	local a = self.player -- 2575
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2576
	local muzzleY = a.y + a.h * 0.72 -- 2577
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2578
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2579
	local tx = e.x -- 2580
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2581
	local targetDepth = e.depth or 0 -- 2582
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2583
	local dx = tx - ox -- 2584
	local dy = ty - oy -- 2585
	local dist = math.sqrt(dx * dx + dy * dy) -- 2586
	if dist < 1 then -- 2587
		return true -- 2588
	end -- 2588
	local ndx = dx / dist -- 2590
	local ndy = dy / dist -- 2591
	local dDepth = (targetDepth - a.depth) / dist -- 2592
	local solid = self:raycastSolid({ -- 2593
		x = ox, -- 2594
		y = muzzleY, -- 2595
		dx = ndx, -- 2596
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2597
		depth = a.depth, -- 2598
		dDepth = dDepth -- 2599
	}) -- 2599
	return solid.t < 0 or solid.t >= dist - 8 -- 2601
end -- 2567
function Play.prototype.isUnderLowCeiling(self) -- 2605
	return self.childMode and self:needsCrouch(self.player) -- 2606
end -- 2605
function Play.prototype.canUseAmmoPack(self) -- 2610
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2611
end -- 2610
function Play.prototype.useAmmoPack(self) -- 2616
	if not self:canUseAmmoPack() then -- 2617
		return false -- 2618
	end -- 2618
	local inv = self.run.inventory -- 2620
	self.reloadT = 0 -- 2621
	self:closeReloadPuzzle() -- 2622
	inv.ammo = inv.ammo - 1 -- 2623
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2624
	self:log("用备用弹包") -- 2625
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2626
	return true -- 2627
end -- 2616
function Play.prototype.needsCrouch(self, a) -- 2631
	for ____, box in ipairs(self.boxes) do -- 2632
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2633
			return true -- 2637
		end -- 2637
	end -- 2637
	return false -- 2640
end -- 2631
function Play.prototype.coverAt(self, a) -- 2647
	local best = nil -- 2648
	local bestGap = 24 -- 2649
	local half = a.w / 2 -- 2650
	local i = 0 -- 2651
	do -- 2651
		i = 0 -- 2652
		while i < #self.boxes do -- 2652
			do -- 2652
				local b = self.boxes[i + 1] -- 2653
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2654
					goto __continue385 -- 2655
				end -- 2655
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2657
					goto __continue385 -- 2658
				end -- 2658
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2660
				if gap < bestGap then -- 2661
					bestGap = gap -- 2662
					best = b -- 2663
				end -- 2663
			end -- 2663
			::__continue385:: -- 2663
			i = i + 1 -- 2652
		end -- 2652
	end -- 2652
	return best -- 2666
end -- 2647
function Play.prototype.nearCover(self, a) -- 2669
	return self:coverAt(a) ~= nil -- 2670
end -- 2669
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2674
	if enemy == nil then -- 2675
		return false -- 2676
	end -- 2676
	local fromRight = enemy.x >= a.x -- 2678
	local edge = fromRight and b.x0 or b.x1 -- 2679
	local ____fromRight_111 -- 2680
	if fromRight then -- 2680
		____fromRight_111 = edge >= a.x - 0.001 and edge <= enemy.x -- 2680
	else -- 2680
		____fromRight_111 = edge <= a.x + 0.001 and edge >= enemy.x -- 2681
	end -- 2681
	local between = ____fromRight_111 -- 2680
	local separation = enemy.x - a.x -- 2682
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2683
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2684
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2685
end -- 2674
function Play.prototype.nearestEnemy(self, a) -- 2688
	local best -- 2689
	local bestD = 1000000000 -- 2690
	local i = 0 -- 2691
	do -- 2691
		i = 0 -- 2692
		while i < #self.enemies do -- 2692
			do -- 2692
				local e = self.enemies[i + 1] -- 2693
				if not e.alive then -- 2694
					goto __continue394 -- 2695
				end -- 2695
				local d = math.abs(e.x - a.x) -- 2697
				if d < bestD then -- 2698
					bestD = d -- 2699
					best = e -- 2700
				end -- 2700
			end -- 2700
			::__continue394:: -- 2700
			i = i + 1 -- 2692
		end -- 2692
	end -- 2692
	return best -- 2703
end -- 2688
function Play.prototype.refreshCover(self, a, input) -- 2707
	if self.childMode then -- 2708
		self.coverNear = false -- 2709
		self.coverHug = false -- 2710
		self.coverEntity = "" -- 2711
		self.coverBlocking = false -- 2712
		a.covered = false -- 2713
		return -- 2714
	end -- 2714
	local b = self:coverAt(a) -- 2716
	self.coverNear = b ~= nil -- 2717
	a.covered = self.coverNear and input.cover.held -- 2718
	self.coverHug = a.covered -- 2719
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2720
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2721
		b, -- 2721
		a, -- 2721
		self:nearestEnemy(a) -- 2721
	) -- 2721
end -- 2707
function Play.prototype.cartHandleInReach(self, a) -- 2725
	if a == nil then -- 2725
		a = self.player -- 2725
	end -- 2725
	local c = self.room.cart -- 2726
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2727
		return false -- 2728
	end -- 2728
	local handleX = self.cartAxle + c.handleOffset -- 2730
	local ____table_childMode_112 -- 2731
	if self.childMode then -- 2731
		____table_childMode_112 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2732
	else -- 2732
		____table_childMode_112 = inReachDepth(a.depth, c.depth or 0) -- 2733
	end -- 2733
	local depthOk = ____table_childMode_112 -- 2731
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2734
end -- 2725
function Play.prototype.nearLowLedge(self, a, facing) -- 2739
	if facing == nil then -- 2739
		facing = a.facing -- 2739
	end -- 2739
	local reach = 26 -- 2740
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2741
	local x1 = x0 + reach -- 2742
	local i = 0 -- 2743
	do -- 2743
		i = 0 -- 2744
		while i < #self.boxes do -- 2744
			do -- 2744
				local b = self.boxes[i + 1] -- 2745
				if b.passable or b.broken or b.hidden or b.soft then -- 2746
					goto __continue403 -- 2746
				end -- 2746
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2747
					goto __continue403 -- 2748
				end -- 2748
				local rise = b.y1 - a.y -- 2750
				if rise > 0 and rise <= LEDGE_RISE then -- 2751
					return true -- 2752
				end -- 2752
			end -- 2752
			::__continue403:: -- 2752
			i = i + 1 -- 2744
		end -- 2744
	end -- 2744
	return false -- 2755
end -- 2739
function Play.prototype.stepPlayer(self, a, dt, input) -- 2758
	a.depthSpeed = 0 -- 2759
	if not a.alive then -- 2760
		return -- 2761
	end -- 2761
	local isChild = self.childMode -- 2763
	local lowArch = isChild and self:needsCrouch(a) -- 2765
	if self:storyLocked() then -- 2767
		a.vx = 0 -- 2768
		a.crouch = isChild and lowArch -- 2769
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2770
		self.coyoteT = 0 -- 2771
		self.jumpBufT = 0 -- 2772
		self.playerJumped = false -- 2773
		self.jumpCutActive = false -- 2774
		self:fallY(a, dt) -- 2775
		return -- 2776
	end -- 2776
	if not isChild and self.escort.state == "calming" then -- 2779
		a.crouch = false -- 2780
		a.h = SOLDIER_H -- 2781
		a.vx = 0 -- 2782
		self.coyoteT = 0 -- 2783
		self.jumpBufT = 0 -- 2784
		self.playerJumped = false -- 2785
		self.jumpCutActive = false -- 2786
		self:fallY(a, dt) -- 2787
		return -- 2788
	end -- 2788
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2790
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2791
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2792
	local nearCover = not isChild and self:nearCover(a) -- 2793
	a.covered = nearCover and input.cover.held -- 2794
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2796
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2797
	if a.onGround then -- 2800
		self.coyoteT = 0.09 -- 2801
		self.playerJumped = false -- 2802
		self.jumpCutActive = false -- 2803
	else -- 2803
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2805
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2806
			self.jumpCutActive = true -- 2807
		end -- 2807
	end -- 2807
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2810
		self.jumpBufT = 0 -- 2811
	elseif input.jump.pressed then -- 2812
		self.jumpBufT = 0.1 -- 2813
		self.bufferedJumpReleased = input.jump.released -- 2814
	else -- 2814
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2816
		if self.jumpBufT > 0 and input.jump.released then -- 2817
			self.bufferedJumpReleased = true -- 2817
		end -- 2817
	end -- 2817
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2822
		a.rollT = 0 -- 2822
	end -- 2822
	if a.rollT > 0 then -- 2823
		if a.rollT <= 0.075 then -- 2824
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 2825
				a.rollT = 0 -- 2826
				self.jumpBufT = 0 -- 2827
				self:shoot(a) -- 2828
				return -- 2829
			end -- 2829
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2831
				a.rollT = 0 -- 2832
				a.vy = SOLDIER_JUMP -- 2833
				a.onGround = false -- 2834
				self.coyoteT = 0 -- 2835
				self.jumpBufT = 0 -- 2836
				self.playerJumped = true -- 2837
				self.jumpCutActive = self.bufferedJumpReleased -- 2838
				self:flashSet("翻上去", 0.3) -- 2839
				return -- 2840
			end -- 2840
		end -- 2840
		local rollStep = math.min(dt, a.rollT) -- 2843
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2844
		local curveMul = 1.28 - 0.56 * progress -- 2845
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2846
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2847
		a.vx = a.facing * rollSpd * curveMul -- 2848
		self:slideX(a, a.vx * rollStep) -- 2849
		self:clampGateIdleBarrier(a) -- 2850
		self:fallY(a, dt, true) -- 2851
		if a.rollT <= 0 then -- 2852
			self:flashSet("翻滚结束", 0.5) -- 2853
		end -- 2853
		return -- 2855
	end -- 2855
	if not isChild and self.jumpBufT > 0 then -- 2858
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2859
		local vault = self:nearLowLedge(a, facing) -- 2860
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2861
		if canVault then -- 2862
			a.facing = facing -- 2863
			self.jumpBufT = 0 -- 2864
			a.vy = SOLDIER_JUMP -- 2865
			a.onGround = false -- 2866
			self.coyoteT = 0 -- 2867
			self.playerJumped = true -- 2868
			self.jumpCutActive = self.bufferedJumpReleased -- 2869
			self:flashSet("翻上去", 0.3) -- 2870
			return -- 2871
		end -- 2871
		if a.onGround then -- 2873
			a.facing = facing -- 2874
			self.jumpBufT = 0 -- 2875
			a.rollT = ROLL_TIME -- 2876
			self:flashSet("翻滚", 0.3) -- 2877
			return -- 2878
		end -- 2878
	end -- 2878
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2882
	if isChild then -- 2883
		if input.cover.held then -- 2884
			speed = CHILD_SLOW -- 2885
		end -- 2885
		if a.crouch then -- 2887
			speed = CHILD_SLOW -- 2888
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2889
			speed = CHILD_SPEED * 1.22 -- 2892
		end -- 2892
	else -- 2892
		if self:isEscortRoom() then -- 2895
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2896
		end -- 2896
		if a.covered then -- 2898
			speed = speed * 0.45 -- 2899
		end -- 2899
	end -- 2899
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2904
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2905
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2907
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2908
	if dir ~= 0 then -- 2909
		a.facing = dir > 0 and 1 or -1 -- 2910
	end -- 2910
	local targetVx = dir * speed * diagonal -- 2913
	if handsBusy then -- 2914
		a.vx = 0 -- 2915
	elseif dir ~= 0 then -- 2916
		local reversing = a.vx * targetVx < -1 -- 2917
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2918
		local maxStep = speed / rampTime * dt -- 2919
		local diffVx = targetVx - a.vx -- 2920
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2921
	else -- 2921
		local stopTime = a.onGround and 0.04 or 0.08 -- 2923
		local maxDecel = speed / stopTime * dt -- 2924
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2925
	end -- 2925
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2929
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2930
		a.vy = CHILD_JUMP -- 2931
		a.onGround = false -- 2932
		self.coyoteT = 0 -- 2933
		self.jumpBufT = 0 -- 2934
		self.playerJumped = true -- 2935
		self.jumpCutActive = self.bufferedJumpReleased -- 2936
		self:flashSet("跳", 0.25) -- 2937
	end -- 2937
	local previousDepth = a.depth -- 2941
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2942
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2943
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2944
	self:slideX(a, a.vx * dt) -- 2945
	self:clampGateIdleBarrier(a) -- 2946
	self:fallY(a, dt, true) -- 2947
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 2950
		self:shoot(a) -- 2951
	end -- 2951
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2954
	local ____temp_115 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2955
	if ____temp_115 then -- 2955
		local ____opt_113 = self.room.campaign -- 2956
		____temp_115 = (____opt_113 and ____opt_113.reloadPuzzle) == true -- 2955
	end -- 2955
	if ____temp_115 and wantManualReload then -- 2955
		input.uiRightPressed = false -- 2957
		self:beginReload() -- 2958
	end -- 2958
end -- 2758
function Play.prototype.clampGateIdleBarrier(self, a) -- 2963
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 2964
		local houseLimit = self.ox + 615 -- 2965
		if a.x > houseLimit then -- 2966
			a.x = houseLimit -- 2967
			a.vx = math.min(0, a.vx) -- 2968
		end -- 2968
		return -- 2970
	end -- 2970
	local ____opt_116 = self.room.story -- 2972
	local g = ____opt_116 and ____opt_116.gate -- 2972
	if g == nil or self.phase ~= "gate-idle" then -- 2973
		return -- 2974
	end -- 2974
	local limitX = g.doorX - 40 -- 2976
	if a.x > limitX then -- 2977
		a.x = limitX -- 2978
		a.vx = math.min(0, a.vx) -- 2979
		if self.gateBarrierFlashCd <= 0 then -- 2980
			self.gateBarrierFlashCd = 150 -- 2981
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 2982
		end -- 2982
	end -- 2982
end -- 2963
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 2988
	if probeDepth == nil then -- 2988
		probeDepth = a.depth -- 2988
	end -- 2988
	if dir == 0 or self.room.depth == nil then -- 2989
		return nil -- 2990
	end -- 2990
	local half = a.w / 2 -- 2992
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 2993
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 2994
	do -- 2994
		local i = 0 -- 2995
		while i < #self.boxes do -- 2995
			do -- 2995
				local b = self.boxes[i + 1] -- 2996
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 2997
					goto __continue450 -- 2998
				end -- 2998
				if b.y1 - a.y <= 46 then -- 3000
					goto __continue450 -- 3001
				end -- 3001
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3003
					goto __continue450 -- 3004
				end -- 3004
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3006
					goto __continue450 -- 3007
				end -- 3007
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3009
					goto __continue450 -- 3010
				end -- 3010
				return b -- 3012
			end -- 3012
			::__continue450:: -- 3012
			i = i + 1 -- 2995
		end -- 2995
	end -- 2995
	return nil -- 3014
end -- 2988
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3018
	local road = self.room.depth -- 3019
	if road == nil or blocker.depth == nil then -- 3020
		return nil -- 3021
	end -- 3021
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3023
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3024
	local canFront = frontLane >= road.min -- 3025
	local canBack = backLane <= road.max -- 3026
	if not canFront and not canBack then -- 3027
		return nil -- 3028
	end -- 3028
	if canFront and canBack then -- 3030
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3031
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3032
		return frontCost <= backCost and frontLane or backLane -- 3033
	end -- 3033
	return canFront and frontLane or backLane -- 3035
end -- 3018
function Play.prototype.stepPartner(self, p, dt) -- 3039
	local a = self.partner -- 3040
	if not a.alive then -- 3041
		return -- 3042
	end -- 3042
	a.crouch = false -- 3044
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3045
	a.vx = 0 -- 3046
	a.depthSpeed = 0 -- 3047
	self:fallY(a, dt) -- 3048
end -- 3039
function Play.prototype.stepEscort(self, dt, input) -- 3055
	local a = self.partner -- 3056
	a.depthSpeed = 0 -- 3057
	if not a.alive then -- 3058
		return -- 3059
	end -- 3059
	if self.room.key == "gatepath" then -- 3061
		if self.carryOn then -- 3063
			return -- 3064
		end -- 3064
		local p = self.player -- 3067
		a.depth = p.depth -- 3068
		a.facing = p.facing -- 3069
		a.crouch = false -- 3070
		a.h = CHILD_H -- 3071
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3072
		a.y = p.y -- 3073
		a.vy = 0 -- 3074
		a.vx = p.vx -- 3075
		a.onGround = p.onGround -- 3076
		return -- 3077
	end -- 3077
	if not self:escortOn() then -- 3079
		a.vx = 0 -- 3080
		self:fallY(a, dt) -- 3081
		return -- 3082
	end -- 3082
	local p = self.player -- 3084
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3085
	local hadKnock1 = self.escort.knock1 -- 3086
	local hadKnock2 = self.escort.knock2 -- 3087
	self.calmConsumed = self.escort:update( -- 3088
		input, -- 3088
		p.x, -- 3088
		p.facing, -- 3088
		a.x, -- 3088
		dist -- 3088
	) -- 3088
	if not hadKnock1 and self.escort.knock1 then -- 3090
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3091
	end -- 3091
	if not hadKnock2 and self.escort.knock2 then -- 3093
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3094
	end -- 3094
	a.crouch = self.escort.crouchPose -- 3096
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3097
	local dir = self.escort:moveDir(a.x) -- 3098
	local ____temp_118 -- 3099
	if not self.escort.stopped and dir ~= 0 then -- 3099
		____temp_118 = self:findBlockingHighBox(a, dir) -- 3099
	else -- 3099
		____temp_118 = nil -- 3099
	end -- 3099
	local blocker = ____temp_118 -- 3099
	if not self.escort.stopped then -- 3100
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 3101
		if blocker ~= nil then -- 3102
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 3103
			if bypass ~= nil then -- 3104
				targetDepth = bypass -- 3105
			end -- 3105
		elseif dir ~= 0 then -- 3107
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 3109
			if aheadPreferred ~= nil then -- 3110
				targetDepth = a.depth -- 3111
			end -- 3111
		end -- 3111
		local previousDepth = a.depth -- 3114
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 3115
		local distance = math.max( -- 3116
			-travel, -- 3116
			math.min(travel, targetDepth - previousDepth) -- 3116
		) -- 3116
		self:slideDepth(a, distance) -- 3117
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3118
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 3119
			a.vy = CHILD_JUMP -- 3120
			a.onGround = false -- 3121
		end -- 3121
	end -- 3121
	a.vx = dir * CHILD_SPEED -- 3124
	if dir ~= 0 then -- 3125
		a.facing = dir -- 3126
		local before = a.x -- 3127
		self:slideX(a, dir * CHILD_SPEED * dt) -- 3128
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 3130
			a.vy = CHILD_JUMP -- 3131
			a.onGround = false -- 3132
		end -- 3132
	end -- 3132
	self:fallY(a, dt) -- 3135
end -- 3055
function Play.prototype.escortOn(self) -- 3139
	if self.room.key == "tutorial" then -- 3140
		return not self.childMode -- 3141
	end -- 3141
	if self.room.key == "checkpoint" then -- 3143
		return true -- 3144
	end -- 3144
	if self.room.key == "gatepath" then -- 3146
		return true -- 3147
	end -- 3147
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3149
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3150
	end -- 3150
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3152
		return true -- 3154
	end -- 3154
	return self.room.key == "street" -- 3156
end -- 3139
function Play.prototype.storyLocked(self) -- 3160
	if self.caughtT > 0 then -- 3161
		return true -- 3162
	end -- 3162
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3164
		return true -- 3166
	end -- 3166
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3168
		return true -- 3169
	end -- 3169
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3171
		return true -- 3172
	end -- 3172
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3174
		return true -- 3175
	end -- 3175
	if self.craftBench.active then -- 3178
		return true -- 3179
	end -- 3179
	return false -- 3181
end -- 3160
function Play.prototype.swapToChild(self, x) -- 3185
	local tmp = self.player -- 3186
	self.player = self.partner -- 3187
	self.partner = tmp -- 3188
	self.childMode = true -- 3189
	self.player.alive = true -- 3190
	self.player.x = self.ox + x -- 3191
	self.player.y = 0 -- 3192
	self.player.depth = 0 -- 3193
	self.player.depthSpeed = 0 -- 3194
	self.player.vy = 0 -- 3195
	self.player.vx = 0 -- 3196
	self.player.onGround = true -- 3197
	self.player.crouch = false -- 3198
	self.player.h = CHILD_H -- 3199
	self.player.facing = 1 -- 3200
	self.player.rollT = 0 -- 3201
	self.coyoteT = 0 -- 3202
	self.jumpBufT = 0 -- 3203
	self.playerJumped = false -- 3204
	self.jumpCutActive = false -- 3205
	self.partner.alive = true -- 3206
	self.cam.x = self.player.x -- 3207
end -- 3185
function Play.prototype.swapToSoldier(self, x, childX) -- 3211
	local tmp = self.player -- 3212
	self.player = self.partner -- 3213
	self.partner = tmp -- 3214
	self.childMode = false -- 3215
	self.player.alive = true -- 3216
	self.player.x = self.ox + x -- 3217
	self.player.y = 0 -- 3218
	self.player.depth = 0 -- 3219
	self.player.depthSpeed = 0 -- 3220
	self.player.vy = 0 -- 3221
	self.player.vx = 0 -- 3222
	self.player.onGround = true -- 3223
	self.player.crouch = false -- 3224
	self.player.h = SOLDIER_H -- 3225
	self.player.facing = 1 -- 3226
	self.player.rollT = 0 -- 3227
	self.coyoteT = 0 -- 3228
	self.jumpBufT = 0 -- 3229
	self.playerJumped = false -- 3230
	self.jumpCutActive = false -- 3231
	self.partner.alive = true -- 3232
	self.partner.x = self.ox + childX -- 3233
	self.partner.y = 0 -- 3234
	self.partner.depth = 0 -- 3235
	self.partner.depthSpeed = 0 -- 3236
	self.partner.vx = 0 -- 3237
	self.partner.vy = 0 -- 3238
	self.partner.onGround = true -- 3239
	self.partner.crouch = true -- 3240
	self.partner.h = CHILD_CROUCH_H -- 3241
	self.cam.x = self.player.x -- 3242
end -- 3211
function Play.prototype.stepStory(self, dt, input) -- 3246
	if self.room.key == "city_night" then -- 3247
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3248
			self:stepGate(dt, input) -- 3249
		else -- 3249
			self:stepPrologue(dt, input) -- 3251
		end -- 3251
		return -- 3253
	end -- 3253
	if self.room.key == "prologue" then -- 3255
		self:stepPrologue(dt, input) -- 3256
	elseif self.room.key == "street" then -- 3257
		self:stepStreet(dt, input) -- 3258
	elseif self.room.key == "gate" then -- 3259
		self:stepGate(dt, input) -- 3260
	elseif self.room.key == "gatepath" then -- 3261
		self:stepGatePath() -- 3262
	elseif self.room.key == "tower" then -- 3263
		self:stepTower(dt, input) -- 3264
	elseif self.room.key == "museum" then -- 3265
		self:stepMuseum(dt, input) -- 3266
	end -- 3266
end -- 3246
function Play.prototype.canPersistProgress(self) -- 3272
	return not self.isCampaign and self.run.source == "official" -- 3273
end -- 3272
function Play.prototype.wellWindow(self) -- 3277
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3278
end -- 3277
function Play.prototype.nearWell(self) -- 3283
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3284
end -- 3283
function Play.prototype.pickWell(self) -- 3292
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3293
		return false -- 3294
	end -- 3294
	self.phase = "prologue-well" -- 3296
	self.phaseTick = 0 -- 3297
	self.wellOpen = false -- 3298
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3299
	self:log("旧井拾取") -- 3300
	return true -- 3301
end -- 3292
function Play.prototype.stepPrologue(self, dt, input) -- 3304
	local child = self.partner -- 3305
	if self.museumReturn then -- 3306
		self.museumReturn = false -- 3308
		self.phase = "prologue-wait" -- 3309
		self.phaseTick = 0 -- 3310
		self.player.x = self.ox + 260 -- 3311
		self.player.y = 0 -- 3312
		self.player.depth = 0 -- 3313
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3314
	end -- 3314
	if self.phase == "prologue-wake" then -- 3317
		self.introTick = self.introTick + 1 -- 3318
		if self.introTick == 60 then -- 3319
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3320
		end -- 3320
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3322
			self.phase = "prologue-shadow" -- 3323
			self.introTick = 0 -- 3324
			self:flashSet("门缝里两道影子", 1.2) -- 3325
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3326
		end -- 3326
		return -- 3328
	end -- 3328
	if self.phase == "prologue-shadow" then -- 3330
		self.introTick = self.introTick + 1 -- 3331
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3332
			self.phase = "prologue-escape" -- 3334
			self.introTick = 0 -- 3335
			self.escapeRemaining = self.escapeDuration -- 3336
			self.escapeRetryCount = 0 -- 3337
			self:swapToChild(100) -- 3338
			self:flashSet( -- 3339
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3339
				1.6 -- 3339
			) -- 3339
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3340
		end -- 3340
		return -- 3344
	end -- 3344
	if self.phase == "prologue-escape" then -- 3346
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3347
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3348
			self.phase = "prologue-hide" -- 3350
			self.introTick = 0 -- 3351
			self.player.vx = 0 -- 3352
			self.player.crouch = true -- 3353
			self.player.h = CHILD_CROUCH_H -- 3354
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3355
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3356
			return -- 3360
		end -- 3360
		if self.escapeRemaining <= 0 then -- 3362
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3364
			self.player.x = self.ox + 100 -- 3365
			self.player.y = 0 -- 3366
			self.player.depth = 0 -- 3367
			self.player.vx = 0 -- 3368
			self.player.vy = 0 -- 3369
			self.escapeRemaining = self.escapeDuration -- 3370
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3371
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3372
			return -- 3373
		end -- 3373
		return -- 3375
	end -- 3375
	if self.phase == "prologue-hide" then -- 3377
		self.introTick = self.introTick + 1 -- 3378
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3379
			self.phase = "prologue-wait" -- 3381
			self.phaseTick = 0 -- 3382
			self.introTick = 0 -- 3383
			self:swapToSoldier(260, 300) -- 3384
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3385
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3386
		end -- 3386
		return -- 3388
	end -- 3388
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3391
	if self.phase == "prologue-wait" then -- 3392
		child.crouch = true -- 3393
		child.h = CHILD_CROUCH_H -- 3394
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3395
			self:pickWell() -- 3396
			return -- 3397
		end -- 3397
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3400
			self.archive.museumPhase = "well_reflect" -- 3402
			self.archiveDirty = true -- 3403
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3404
			return -- 3405
		end -- 3405
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3407
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3409
		if near and input.interact.pressed then -- 3410
			self.phase = "prologue-give" -- 3411
			self.phaseTick = 0 -- 3412
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3413
		end -- 3413
		return -- 3415
	end -- 3415
	if self.phase == "prologue-well" then -- 3417
		self.phaseTick = self.phaseTick + 1 -- 3419
		if self.phaseTick == 12 then -- 3420
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3421
		elseif self.phaseTick >= 30 then -- 3422
			self.phase = "prologue-wait" -- 3423
			self.phaseTick = 0 -- 3424
			self.wellTaken = true -- 3425
			self.wellOpen = false -- 3426
			self.run.archive.artifactOwned = true -- 3427
			self.archiveDirty = true -- 3428
			self:emit("artifactFound", { -- 3429
				x = self.ox + self.wellX, -- 3430
				y = 0, -- 3430
				room = "prologue", -- 3430
				once = true, -- 3430
				source = self.run.source -- 3431
			}) -- 3431
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3433
			self:log("井底取到时间穿梭器") -- 3434
		end -- 3434
		return -- 3436
	end -- 3436
	if self.phase == "prologue-give" then -- 3438
		self.phaseTick = self.phaseTick + 1 -- 3439
		if self.phaseTick == 36 then -- 3440
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3441
		elseif self.phaseTick == 108 then -- 3442
			self:flashSet("托孤字条折进红布袋", 1) -- 3443
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3444
			self.phase = "prologue-follow" -- 3445
			self.phaseTick = 0 -- 3446
			child.crouch = false -- 3447
			child.h = CHILD_H -- 3448
			self:flashSet("她跟上了", 1.2) -- 3449
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3450
		end -- 3450
		return -- 3452
	end -- 3452
	if self.room.key == "city_night" then -- 3455
		if self.player.x >= self.ox + 660 then -- 3456
			self.phase = "city-explore" -- 3457
			self.phaseTick = 0 -- 3458
			self.run.joined = true -- 3459
			self.hp = self.maxHp -- 3460
			self.checkpoint = 660 -- 3461
			self.sessionDirty = true -- 3462
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3463
		end -- 3463
		return -- 3465
	end -- 3465
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3467
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3468
		self:requestRoom(next, "序章跟到门口") -- 3469
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3470
	end -- 3470
end -- 3304
function Play.prototype.stepCityNight(self, dt, input) -- 3475
	local p = self.player -- 3476
	if self.reloadT > 0 then -- 3477
		self.reloadT = self.reloadT - 1 -- 3478
	end -- 3478
	if self.bracedShield ~= nil then -- 3480
		self.bracedShield.x = p.x + p.facing * 26 -- 3481
		self.bracedShield.y = p.y -- 3482
		local shBox = __TS__ArrayFind( -- 3483
			self.boxes, -- 3483
			function(____, b) return b.id == "braced_shield" end -- 3483
		) -- 3483
		if shBox ~= nil then -- 3484
			shBox.x0 = self.bracedShield.x - 15 -- 3485
			shBox.x1 = self.bracedShield.x + 15 -- 3486
			shBox.y0 = self.bracedShield.y -- 3487
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3488
		end -- 3488
	end -- 3488
	local i = 0 -- 3492
	do -- 3492
		i = 0 -- 3493
		while i < #self.pickups do -- 3493
			do -- 3493
				local pk = self.pickups[i + 1] -- 3494
				if self.run.taken[pk.id] == true then -- 3495
					goto __continue539 -- 3496
				end -- 3496
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3498
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3499
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3500
					goto __continue539 -- 3501
				end -- 3501
				if self:addItem(pk.kind) then -- 3503
					self.run.taken[pk.id] = true -- 3504
					self:flashSet("拾取 " .. pk.label, 1) -- 3505
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3506
				end -- 3506
			end -- 3506
			::__continue539:: -- 3506
			i = i + 1 -- 3493
		end -- 3493
	end -- 3493
	self.calmConsumed = false -- 3510
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3511
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3513
		local hadK1 = self.escort.knock1 -- 3514
		local hadK2 = self.escort.knock2 -- 3515
		self.calmConsumed = self.escort:update( -- 3516
			input, -- 3516
			p.x, -- 3516
			p.facing, -- 3516
			self.partner.x, -- 3516
			dist -- 3516
		) -- 3516
		if not hadK1 and self.escort.knock1 then -- 3517
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3518
		end -- 3518
		if not hadK2 and self.escort.knock2 then -- 3520
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3521
		end -- 3521
		self.partner.crouch = self.escort.crouchPose -- 3523
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3524
	end -- 3524
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3527
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3528
		local b = self:nearbyCampaignMechanism() -- 3529
		if b ~= nil then -- 3530
			self:useInteract(b) -- 3531
		else -- 3531
			self:useTacticalItem() -- 3533
		end -- 3533
	end -- 3533
	self:stepCampaignCart(dt, input) -- 3536
	local prevZone = self.cityZone -- 3539
	if p.x >= 5340 then -- 3540
		self.cityZone = 3 -- 3541
	elseif p.x >= 2740 then -- 3542
		self.cityZone = 2 -- 3543
	elseif p.x >= 940 then -- 3544
		self.cityZone = 1 -- 3545
	else -- 3545
		self.cityZone = 0 -- 3547
	end -- 3547
	if self.cityZone ~= prevZone then -- 3549
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3550
			self.checkpoint = 980 -- 3551
			self.sessionDirty = true -- 3552
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3553
			self.checkpoint = 2780 -- 3554
			self.sessionDirty = true -- 3555
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3556
			self.checkpoint = 5520 -- 3557
			self.sessionDirty = true -- 3558
		end -- 3558
	end -- 3558
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3561
		self.checkpoint = 3940 -- 3562
		self.sessionDirty = true -- 3563
	end -- 3563
	if p.x >= 5540 then -- 3567
		self.phase = "gate-idle" -- 3568
		self.phaseTick = 0 -- 3569
		self.gateTick = 0 -- 3570
		self.gateSpawned = 0 -- 3571
		self.enemies = {} -- 3572
		self.hp = self.maxHp -- 3573
		self.checkpoint = 5540 -- 3574
		self.sessionDirty = true -- 3575
		self.escort.fear = 0 -- 3576
		self.escort.state = "follow" -- 3577
		self.partner.crouch = false -- 3578
		self.partner.h = CHILD_H -- 3579
		if self.partner.x < 5460 then -- 3580
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 3581
		end -- 3581
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 3583
	end -- 3583
end -- 3475
function Play.prototype.stepStreet(self, dt, input) -- 3588
	local p = self.player -- 3589
	local c = self.partner -- 3590
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3591
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3592
		self:requestRoom(next, "两人都到街尾") -- 3593
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3594
	end -- 3594
end -- 3588
function Play.prototype.spawnGateWave(self) -- 3598
	local ____self_119, ____gateSpawned_120 = self, "gateSpawned" -- 3599
	local ____self_gateSpawned_121 = ____self_119[____gateSpawned_120] -- 3599
	____self_119[____gateSpawned_120] = ____self_gateSpawned_121 + 1 -- 3599
	local idx = ____self_gateSpawned_121 -- 3599
	local ____opt_122 = self.room.story -- 3600
	local g = ____opt_122 and ____opt_122.gate -- 3600
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 3601
	local enemy = { -- 3602
		x = baseSpawnX + idx * 62, -- 3603
		y = 0, -- 3603
		w = 26, -- 3603
		h = 84, -- 3603
		alive = true, -- 3604
		hitT = 0, -- 3604
		warnT = 0, -- 3604
		fireCd = 90 + idx * 45 -- 3604
	} -- 3604
	local ____self_enemies_124 = self.enemies -- 3606
	____self_enemies_124[#____self_enemies_124 + 1] = enemy -- 3606
	return enemy -- 3607
end -- 3598
function Play.prototype.restoreGateSession(self, s) -- 3611
	local ____opt_125 = self.room.story -- 3612
	local g = ____opt_125 and ____opt_125.gate -- 3612
	if g == nil then -- 3613
		return -- 3613
	end -- 3613
	self.gateFailCount = s.gateFailCount or 0 -- 3614
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3615
		return -- 3615
	end -- 3615
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3616
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3617
	self.gateRestartArmed = not self.gateNeedConfirm -- 3618
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3619
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3620
			local px = math.max( -- 3621
				self.room.minX + self.partner.w / 2, -- 3621
				math.min(g.waitX, s.partnerX) -- 3621
			) -- 3621
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3622
		end -- 3622
		return -- 3624
	end -- 3624
	self.partner.x = g.waitX -- 3626
	if s.phase ~= "gate-hold" then -- 3627
		return -- 3627
	end -- 3627
	self.phase = "gate-hold" -- 3628
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3629
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3630
		local ____opt_127 = s.gateEnemies -- 3631
		local saved = ____opt_127 and ____opt_127[self.gateSpawned + 1] -- 3631
		local enemy = self:spawnGateWave() -- 3632
		if saved ~= nil then -- 3634
			enemy.x = math.max( -- 3635
				self.room.minX, -- 3635
				math.min(self.room.maxX, saved.x) -- 3635
			) -- 3635
			enemy.alive = saved.alive -- 3636
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3637
			enemy.fireCd = saved.fireCd -- 3638
		end -- 3638
	end -- 3638
end -- 3611
function Play.prototype.stepGate(self, dt, input) -- 3644
	local ____temp_129 -- 3645
	if self.room.story == nil then -- 3645
		____temp_129 = nil -- 3645
	else -- 3645
		____temp_129 = self.room.story.gate -- 3645
	end -- 3645
	local g = ____temp_129 -- 3645
	if g == nil then -- 3646
		return -- 3647
	end -- 3647
	local p = self.player -- 3649
	if self.gateBarrierFlashCd > 0 then -- 3650
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3651
	end -- 3651
	if self.phase == "gate-idle" then -- 3653
		local a = self.partner -- 3655
		local gap = g.waitX - a.x -- 3656
		if math.abs(gap) > 3 then -- 3657
			a.facing = gap > 0 and 1 or -1 -- 3658
			a.vx = a.facing * CHILD_SPEED -- 3659
			local beforeX = a.x -- 3660
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3661
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3662
				a.vy = CHILD_JUMP -- 3663
				a.onGround = false -- 3664
			end -- 3664
			self:fallY(a, dt) -- 3666
		else -- 3666
			a.vx = 0 -- 3668
			a.x = g.waitX -- 3669
		end -- 3669
		local nearWinch = self:isNearGateWinchZone(p) -- 3672
		local atWinch = self:isAtGateWinch(p) -- 3673
		local atWait = self:isGatePartnerReady() -- 3674
		local function snapWinchIfNeeded() -- 3675
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3676
				local winchLeft = g.winchX - 78 -- 3677
				local winchRight = g.winchX - 18 -- 3678
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 3679
				self:placeActorSafely(p, snapX, 0, 0) -- 3680
			end -- 3680
		end -- 3675
		if self.gateNeedConfirm then -- 3683
			if not input.interact.held then -- 3686
				self.gateRestartArmed = true -- 3687
			end -- 3687
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3689
				snapWinchIfNeeded() -- 3690
				self.gateNeedConfirm = false -- 3691
				self.gateRestartArmed = true -- 3692
				self.phase = "gate-hold" -- 3693
				self.gateTick = 0 -- 3694
				self.gateSpawned = 0 -- 3695
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3696
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3697
			end -- 3697
			return -- 3699
		end -- 3699
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3701
			snapWinchIfNeeded() -- 3702
			self.phase = "gate-hold" -- 3703
			self.gateTick = 0 -- 3704
			self.gateSpawned = 0 -- 3705
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3706
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3707
		end -- 3707
		return -- 3709
	end -- 3709
	if self.phase == "gate-hold" then -- 3711
		self.gateTick = self.gateTick + 1 -- 3712
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3714
			local idx = self.gateSpawned -- 3715
			self:spawnGateWave() -- 3716
			self:flashSet( -- 3717
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3717
				0.9 -- 3717
			) -- 3717
		end -- 3717
		if self.gateTick == 900 then -- 3719
			self:flashSet("棚布落下", 1) -- 3720
		elseif self.gateTick == 2100 then -- 3721
			self:flashSet("门底透进冷光了", 1) -- 3722
		end -- 3722
		if self.gateTick >= g.holdTicks then -- 3724
			self:captureGateBlood() -- 3727
			self.phase = "gate-send" -- 3728
			self.phaseTick = 0 -- 3729
			self.enemies = {} -- 3731
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3732
		end -- 3732
		return -- 3734
	end -- 3734
	if self.phase == "gate-send" then -- 3736
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3737
		if near and input.interact.pressed then -- 3738
			self:commitRoute() -- 3741
			self:swapToChild(g.doorX + 30) -- 3742
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3743
			self.phaseTick = 0 -- 3744
			self.countTick = 0 -- 3745
			self.gateCountDoneEmitted = false -- 3746
			self.countArmed = false -- 3748
			self.countPrevMove = input.moveX -- 3749
			self:flashSet("门开了 · 送她出去", 1.8) -- 3750
		end -- 3750
		return -- 3752
	end -- 3752
	if self.phase == "gate-farewell" then -- 3754
		self.phaseTick = self.phaseTick + 1 -- 3755
		self.countPrevMove = input.moveX -- 3756
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3757
			self.phase = "gate-count" -- 3758
			self.phaseTick = 0 -- 3759
			self.countTick = 0 -- 3760
			self.gateCountDoneEmitted = false -- 3761
			self.countArmed = false -- 3762
		end -- 3762
		return -- 3764
	end -- 3764
	if self.phase == "gate-count" then -- 3766
		self.countTick = self.countTick + 1 -- 3767
		if self.countTick == 360 then -- 3768
			self:flashSet("门关上", 0.9) -- 3769
		end -- 3769
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3771
			self.gateCountDoneEmitted = true -- 3772
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3773
			if self.storyRoute == "soldier" then -- 3777
				self.phase = "gate-wait" -- 3779
				self.phaseTick = 0 -- 3780
				self.knocks = 1 -- 3781
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3782
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3784
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3785
			else -- 3785
				self:flashSet("数到二十", 2.2) -- 3787
			end -- 3787
		end -- 3787
		local prevMove = self.countPrevMove -- 3792
		self.countPrevMove = input.moveX -- 3793
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3794
			if prevMove <= 0 and input.moveX > 0 then -- 3795
				self.countArmed = true -- 3796
			end -- 3796
			if self.countArmed and input.moveX > 0 then -- 3798
				self.phase = "gate-walk" -- 3799
				self.phaseTick = 0 -- 3800
				self:flashSet("她迈出第一步", 1.4) -- 3801
				self:emit("storyExit", { -- 3802
					route = "child", -- 3802
					via = "walk", -- 3802
					countTick = self.countTick, -- 3802
					hp = self.hp, -- 3802
					maxHp = self.maxHp -- 3802
				}) -- 3802
			end -- 3802
		end -- 3802
		return -- 3805
	end -- 3805
	if self.phase == "gate-wait" then -- 3807
		self.phaseTick = self.phaseTick + 1 -- 3809
		if self.phaseTick == 12 then -- 3810
			self.knocks = 2 -- 3811
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3812
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3813
		end -- 3813
		local held = input.interact.held or self.intentGateReunionHold -- 3815
		if not held then -- 3816
			if self.handTicks > 0 then -- 3817
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3818
			end -- 3818
			self.handTicks = 0 -- 3820
			self.handArmed = true -- 3821
			return -- 3822
		end -- 3822
		if self.handArmed then -- 3824
			self.handTicks = self.handTicks + 1 -- 3825
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3826
				self.intentGateReunionHold = false -- 3827
				self.phase = "gate-hand" -- 3828
				self.phaseTick = 0 -- 3829
				self.handDone = true -- 3830
				self.tied = true -- 3831
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3832
				if not self.lineSaid then -- 3833
					self.lineSaid = true -- 3834
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3835
				end -- 3835
				self:flashSet("我们走吧。", 3) -- 3837
			end -- 3837
		end -- 3837
		return -- 3840
	end -- 3840
	if self.phase == "gate-hand" then -- 3842
		self.phaseTick = self.phaseTick + 1 -- 3844
		if self.phaseTick == 30 then -- 3845
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3846
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3847
			self:emit("storyExit", { -- 3848
				route = "soldier", -- 3848
				via = "hand", -- 3848
				handTicks = self.handTicks, -- 3848
				hp = self.hp, -- 3848
				maxHp = self.maxHp -- 3848
			}) -- 3848
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 3849
			self:requestRoom(nextMale, "牵手同行") -- 3850
		end -- 3850
		return -- 3852
	end -- 3852
	if self.phase == "gate-walk" then -- 3855
		if self.player.x >= g.exitX then -- 3856
			self:requestRoom("outside", "走出城门") -- 3857
			self:flashSet("出城门 · 城外", 1.4) -- 3858
		end -- 3858
	end -- 3858
end -- 3644
function Play.prototype.captureGateBlood(self) -- 3867
	self.hpAtGate = self.hp -- 3868
	self.maxHpAtGate = self.maxHp -- 3869
end -- 3867
function Play.prototype.commitRoute(self) -- 3876
	if self.storySettled then -- 3877
		return -- 3878
	end -- 3878
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3880
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3881
	self.hpAtGate = hp -- 3882
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3883
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3884
	self.storySettled = true -- 3885
	self.sessionDirty = true -- 3886
	self:emit("storyRouteLocked", { -- 3887
		route = self.storyRoute, -- 3888
		hp = self.hp, -- 3888
		maxHp = self.maxHp, -- 3888
		hpAtGate = self.hpAtGate, -- 3889
		maxHpAtGate = self.maxHpAtGate -- 3889
	}) -- 3889
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3891
end -- 3876
function Play.prototype.syncStory(self) -- 3895
	local s = self.run.story -- 3896
	if s == nil then -- 3897
		return -- 3898
	end -- 3898
	s.hp = self.hp -- 3900
	s.maxHp = self.maxHp -- 3901
	s.route = self.storyRoute -- 3902
	s.settled = self.storySettled -- 3903
	s.hpAtGate = self.hpAtGate -- 3904
	s.maxHpAtGate = self.maxHpAtGate -- 3905
	s.handDone = self.handDone -- 3906
	s.lineSaid = self.lineSaid -- 3907
	s.tied = self.tied -- 3908
	s.carry = self.carryOn -- 3909
	s.museumReturn = self.museumReturn -- 3910
	s.escortDone = self.escortDone -- 3911
	s.craftedWeapon = self.run.story.craftedWeapon -- 3912
	s.equippedWeapon = self.equippedWeapon -- 3913
	s.ending = self.run.story.ending -- 3914
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 3915
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3916
			s.phase = self.phase -- 3919
			s.phaseTick = self.phaseTick -- 3920
		end -- 3920
	end -- 3920
	if self:isGateLike() then -- 3923
		s.countTick = self.countTick -- 3924
		s.handTicks = self.handTicks -- 3925
	end -- 3925
	if self.room.key == "prologue" then -- 3927
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3929
			s.phase = self.phase -- 3930
			s.phaseTick = self.phaseTick -- 3931
		end -- 3931
	end -- 3931
	if self.room.key == "tower" then -- 3934
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3936
			s.phase = self.phase -- 3937
			s.phaseTick = self.phaseTick -- 3938
		end -- 3938
	end -- 3938
end -- 3895
function Play.prototype.stepGatePath(self) -- 3944
	local ____temp_130 -- 3945
	if self.room.story == nil then -- 3945
		____temp_130 = nil -- 3945
	else -- 3945
		____temp_130 = self.room.story.gatepath -- 3945
	end -- 3945
	local gp = ____temp_130 -- 3945
	if self.phase == "gatepath-start" then -- 3946
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3947
			self.carryOn = true -- 3948
			self.phase = "gatepath-carry" -- 3949
			self.phaseTick = 0 -- 3950
			self.pathDone = true -- 3951
			self.escortDone = false -- 3952
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3953
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3954
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3955
		end -- 3955
		return -- 3957
	end -- 3957
	if self.phase == "gatepath-carry" then -- 3959
		self.phaseTick = self.phaseTick + 1 -- 3960
		if self.phaseTick == 20 then -- 3961
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3962
		end -- 3962
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3964
			self:requestRoom(gp.next, "背负进首战") -- 3965
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3966
		end -- 3966
	end -- 3966
end -- 3944
function Play.prototype.carryPose(self) -- 3975
	local p = self.player -- 3976
	local a = self.partner -- 3977
	a.alive = true -- 3978
	a.x = p.x - p.facing * 12 -- 3979
	a.y = p.y + 26 -- 3980
	a.depth = p.depth -- 3981
	a.vx = p.vx -- 3982
	a.vy = 0 -- 3983
	a.onGround = true -- 3984
	a.crouch = false -- 3985
	a.h = CHILD_CROUCH_H -- 3986
	a.facing = p.facing -- 3987
end -- 3975
function Play.prototype.stepMuseum(self, dt, input) -- 3995
	self.partner.alive = false -- 3996
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3997
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 4000
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 4001
	local intentTarget = self.pendingMuseumIntentTarget -- 4002
	self.pendingMuseumIntentTarget = "" -- 4003
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4004
	if self.phase == "museum-cabinet" then -- 4005
		if atCase and interactHit or intentTarget == "cabinet" then -- 4006
			self.phase = "museum-hall" -- 4007
			self.phaseTick = 0 -- 4008
			if self:canPersistProgress() then -- 4009
				self.archive.museumPhase = "hall_walk" -- 4010
				self.archiveDirty = true -- 4011
			end -- 4011
			self:emit( -- 4013
				"museumStep", -- 4013
				{ -- 4013
					step = "cabinet", -- 4013
					x = self.ox + mu.cabinetX, -- 4013
					persisted = self:canPersistProgress() -- 4013
				} -- 4013
			) -- 4013
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4014
		end -- 4014
		return -- 4016
	end -- 4016
	if self.phase == "museum-hall" then -- 4018
		if intentTarget == "lamp_direct" and nearLamp then -- 4019
			self:emit( -- 4020
				"museumStep", -- 4020
				{ -- 4020
					step = "hall", -- 4020
					x = self.ox + mu.hallX, -- 4020
					persisted = self:canPersistProgress() -- 4020
				} -- 4020
			) -- 4020
			self.phase = "museum-return" -- 4021
			self.phaseTick = 0 -- 4022
			if self:canPersistProgress() then -- 4023
				self.archive.museumPhase = "return_cabinet" -- 4024
				self.archiveDirty = true -- 4025
			end -- 4025
			self:emit( -- 4027
				"museumStep", -- 4027
				{ -- 4027
					step = "lamp", -- 4027
					x = self.ox + mu.lampX, -- 4027
					persisted = self:canPersistProgress() -- 4027
				} -- 4027
			) -- 4027
			self:flashSet("灯 · 转向西窗", 1.8) -- 4028
			return -- 4029
		end -- 4029
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4031
			self.phase = "museum-lamp" -- 4032
			self.phaseTick = 0 -- 4033
			if self:canPersistProgress() then -- 4034
				self.archive.museumPhase = "lamp_turn" -- 4035
				self.archiveDirty = true -- 4036
			end -- 4036
			self:emit( -- 4038
				"museumStep", -- 4038
				{ -- 4038
					step = "hall", -- 4038
					x = self.ox + mu.hallX, -- 4038
					persisted = self:canPersistProgress() -- 4038
				} -- 4038
			) -- 4038
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4039
		end -- 4039
		return -- 4041
	end -- 4041
	if self.phase == "museum-lamp" then -- 4043
		if nearLamp and interactHit then -- 4044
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
		end -- 4052
		return -- 4054
	end -- 4054
	if self.phase == "museum-return" then -- 4056
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4057
			self.phase = "museum-knock" -- 4058
			self.phaseTick = 0 -- 4059
			self:emit( -- 4060
				"museumStep", -- 4060
				{ -- 4060
					step = "knock", -- 4060
					count = 1, -- 4060
					x = self.ox + mu.cabinetX, -- 4060
					persisted = self:canPersistProgress() -- 4060
				} -- 4060
			) -- 4060
			self:flashSet("回柜边 · 第一下", 0.8) -- 4061
		end -- 4061
		return -- 4063
	end -- 4063
	if self.phase == "museum-knock" then -- 4065
		self.phaseTick = self.phaseTick + 1 -- 4066
		if self.phaseTick == 8 then -- 4067
			self:emit( -- 4068
				"museumStep", -- 4068
				{ -- 4068
					step = "knock", -- 4068
					count = 2, -- 4068
					x = self.ox + mu.cabinetX, -- 4068
					persisted = self:canPersistProgress() -- 4068
				} -- 4068
			) -- 4068
			self:flashSet("回柜边 · 第二下", 0.8) -- 4069
		elseif self.phaseTick >= 36 then -- 4070
			self.phase = "museum-done" -- 4071
			self.phaseTick = 0 -- 4072
			if self:canPersistProgress() then -- 4073
				self.archive.museumSeen = true -- 4074
				self.archive.museumPhase = "done" -- 4075
				self.archiveDirty = true -- 4076
			end -- 4076
			self:emit( -- 4078
				"museumDone", -- 4078
				{ -- 4078
					steps = 4, -- 4078
					museumSeen = self.archive.museumSeen, -- 4078
					persisted = self:canPersistProgress() -- 4078
				} -- 4078
			) -- 4078
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4079
			self:log("博物馆 · 回柜边") -- 4080
		end -- 4080
		return -- 4082
	end -- 4082
	if interactHit then -- 4084
		self.museumReturn = true -- 4085
		self:requestRoom("prologue", "回柜边") -- 4086
	end -- 4086
end -- 3995
function Play.prototype.openTowerDoor(self) -- 4090
	self.towerDoorOpen = true -- 4091
	do -- 4091
		local i = 0 -- 4092
		while i < #self.boxes do -- 4092
			if self.boxes[i + 1].id == "tower_door" then -- 4093
				self.boxes[i + 1].hidden = true -- 4094
			end -- 4094
			i = i + 1 -- 4092
		end -- 4092
	end -- 4092
	self.run.story.segments.tower_door = true -- 4097
end -- 4090
function Play.prototype.writeTowerNames(self) -- 4100
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4101
end -- 4100
function Play.prototype.stepTower(self, dt, input) -- 4104
	local ____temp_131 -- 4105
	if self.room.story == nil then -- 4105
		____temp_131 = nil -- 4105
	else -- 4105
		____temp_131 = self.room.story.tower -- 4105
	end -- 4105
	local t = ____temp_131 -- 4105
	if t == nil then -- 4106
		return -- 4107
	end -- 4107
	if self.storyRoute == "soldier" and self.partner.alive then -- 4110
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4111
		local gap = targetX - self.partner.x -- 4112
		if math.abs(gap) > 2 then -- 4113
			local dir = gap > 0 and 1 or -1 -- 4114
			local stepDist = math.min( -- 4115
				math.abs(gap), -- 4115
				SOLDIER_SPEED * dt -- 4115
			) -- 4115
			self.partner.facing = dir -- 4116
			self.partner.vx = dir * SOLDIER_SPEED -- 4117
			local ____self_partner_132, ____x_133 = self.partner, "x" -- 4118
			____self_partner_132[____x_133] = ____self_partner_132[____x_133] + dir * stepDist -- 4118
		else -- 4118
			self.partner.vx = 0 -- 4120
			self.partner.facing = 1 -- 4121
		end -- 4121
		local depthGap = self.player.depth - self.partner.depth -- 4123
		if math.abs(depthGap) > 2 then -- 4124
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4125
			self:slideDepth( -- 4126
				self.partner, -- 4126
				math.max( -- 4126
					-maxD, -- 4126
					math.min(maxD, depthGap) -- 4126
				) -- 4126
			) -- 4126
		end -- 4126
	end -- 4126
	if self.phase == "tower-wait" then -- 4129
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 4130
		if near and input.interact.pressed then -- 4131
			self.phase = "tower-knock" -- 4132
			self.phaseTick = 0 -- 4133
			self.knocks = 1 -- 4134
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4135
			self:flashSet("叩两下 · 第一声", 0.6) -- 4136
		end -- 4136
		return -- 4138
	end -- 4138
	if self.phase == "tower-knock" then -- 4140
		self.phaseTick = self.phaseTick + 1 -- 4141
		local replyFlashTick = math.max( -- 4142
			TOWER_REPLY_TICK + 16, -- 4142
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4142
		) -- 4142
		if self.phaseTick == TOWER_REPLY_TICK then -- 4143
			self.knocks = 2 -- 4144
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4145
			self:flashSet("叩两下 · 第二声", 0.6) -- 4146
		elseif self.phaseTick == replyFlashTick then -- 4147
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4148
		elseif self.phaseTick >= t.knockTicks then -- 4149
			self:openTowerDoor() -- 4150
			self.phase = "tower-enter" -- 4151
			self.phaseTick = 0 -- 4152
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4153
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4154
		end -- 4154
		return -- 4156
	end -- 4156
	if self.phase == "tower-enter" then -- 4158
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 4159
			self.phase = "tower-desk" -- 4160
			self.phaseTick = 0 -- 4161
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4162
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4163
		end -- 4163
		return -- 4165
	end -- 4165
	if self.phase == "tower-desk" then -- 4167
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 4168
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 4169
		if not near or not input.interact.held then -- 4170
			self.deskHold = 0 -- 4171
			return -- 4172
		end -- 4172
		self.deskHold = self.deskHold + 1 -- 4174
		if self.deskHold == 12 then -- 4175
			self:flashSet("红布袋 · 放在桌上", 1) -- 4176
		elseif self.deskHold == 24 then -- 4177
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 4178
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4179
			self.towerHanded = true -- 4180
			self.deskHold = 0 -- 4181
			self.run.story.segments.tower_handover = true -- 4182
			self.phase = "tower-given" -- 4183
			self.phaseTick = 0 -- 4184
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 4185
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4190
		end -- 4190
		return -- 4192
	end -- 4192
	if self.phase == "tower-given" then -- 4194
		local soldier = self.storyRoute == "soldier" -- 4197
		self.phaseTick = self.phaseTick + 1 -- 4198
		if self.phaseTick == TOWER_NAME_TICK then -- 4199
			self:writeTowerNames() -- 4200
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4201
		elseif self.phaseTick == 120 then -- 4202
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4203
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4204
			self.phase = "tower-end" -- 4205
			self.phaseTick = 0 -- 4206
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4207
			if not self.run.finished then -- 4208
				self.run.finished = true -- 4209
				local ending = soldier and "reunion" or "lamp" -- 4210
				self.run.story.ending = ending -- 4211
				local ____soldier_134 -- 4214
				if soldier then -- 4214
					____soldier_134 = self.run.story.segments.escort5 == true -- 4215
				else -- 4215
					____soldier_134 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4216
				end -- 4216
				local played = ____soldier_134 -- 4214
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4217
				if official then -- 4219
					if soldier then -- 4220
						self.run.archive.soldierCleared = true -- 4221
					else -- 4221
						self.run.archive.childCleared = true -- 4223
					end -- 4223
					self.archiveDirty = true -- 4225
				end -- 4225
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4227
				self:emit("endingReached", { -- 4228
					route = soldier and "soldier" or "child", -- 4229
					ending = ending, -- 4230
					official = official, -- 4231
					source = self.run.source, -- 4232
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4233
					childCleared = self.run.archive.childCleared, -- 4234
					soldierCleared = self.run.archive.soldierCleared, -- 4235
					artifactOwned = self.run.archive.artifactOwned, -- 4236
					equipped = self.equippedWeapon -- 4237
				}) -- 4237
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4239
			end -- 4239
		end -- 4239
		return -- 4242
	end -- 4242
	self.phaseTick = self.phaseTick + 1 -- 4244
	local held = input.interact.held or input.retry.held -- 4245
	if self.towerEndMustRelease then -- 4246
		if not held then -- 4247
			self.towerEndMustRelease = false -- 4248
		end -- 4248
		return -- 4250
	end -- 4250
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4252
	if self.phaseTick < waitTicks then -- 4253
		if input.interact.pressed or input.retry.pressed then -- 4254
			self.towerEndMustRelease = held -- 4255
		end -- 4255
		return -- 4257
	end -- 4257
	if input.interact.pressed or input.retry.pressed then -- 4259
		self.restartStory = true -- 4261
		self:requestRoom("prologue", "片尾再玩") -- 4262
		self:flashSet("回到序章", 1.4) -- 4263
	end -- 4263
end -- 4104
function Play.prototype.stepChase(self, dt, input) -- 4268
	if self.caughtT > 0 then -- 4269
		self.caughtT = self.caughtT - dt -- 4270
		if self.caughtT <= 0 then -- 4271
			self:recoverFromCaught() -- 4272
		end -- 4272
		return -- 4274
	end -- 4274
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4276
		self:stepScavChase(dt) -- 4277
	elseif self.room.key == "forest" then -- 4278
		self:stepForestRoute() -- 4279
		self:stepDog(dt) -- 4280
		if self.player.x >= self.ox + 1450 then -- 4282
			self:requestRoom("tower", "到林缘北塔") -- 4283
			self:flashSet("林缘 · 北塔", 1.4) -- 4284
		end -- 4284
	end -- 4284
end -- 4268
function Play.prototype.isUnderVillageTable(self, p) -- 4290
	if p == nil then -- 4290
		p = self.player -- 4290
	end -- 4290
	local arch = self.room.arch -- 4291
	if self.room.key ~= "village" or arch.h <= 0 then -- 4292
		return false -- 4293
	end -- 4293
	local archDepth = arch.depth or self.room.depth -- 4295
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4296
end -- 4290
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 4302
	local dx = targetX - x -- 4313
	local dz = targetDepth - depth -- 4314
	local dist = math.sqrt(dx * dx + dz * dz) -- 4315
	local maxStep = speed * dt -- 4316
	if dist <= 0.001 then -- 4317
		return {x = x, depth = depth, arrived = true} -- 4318
	end -- 4318
	local step = math.min(dist, maxStep) -- 4320
	local vx = dx / dist * step -- 4321
	local vz = dz / dist * step -- 4322
	local road = self.room.depth -- 4324
	local minD = road ~= nil and road.min + halfD or depth -- 4325
	local maxD = road ~= nil and road.max - halfD or depth -- 4326
	local nx = math.max( -- 4329
		self.room.minX + halfW, -- 4329
		math.min(self.room.maxX - halfW, x + vx) -- 4329
	) -- 4329
	local blocker -- 4330
	do -- 4330
		local i = 0 -- 4331
		while i < #self.boxes do -- 4331
			do -- 4331
				local b = self.boxes[i + 1] -- 4332
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 4333
					goto __continue699 -- 4334
				end -- 4334
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 4336
					goto __continue699 -- 4337
				end -- 4337
				if not overlapsDepth(depth, b.depth, halfD) then -- 4339
					goto __continue699 -- 4340
				end -- 4340
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 4342
					if x <= b.x0 then -- 4343
						nx = b.x0 - halfW -- 4344
					elseif x >= b.x1 then -- 4345
						nx = b.x1 + halfW -- 4346
					else -- 4346
						nx = x -- 4348
					end -- 4348
					blocker = b -- 4350
				end -- 4350
			end -- 4350
			::__continue699:: -- 4350
			i = i + 1 -- 4331
		end -- 4331
	end -- 4331
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 4354
		local frontLane = blocker.depth.min - halfD - 4 -- 4355
		local backLane = blocker.depth.max + halfD + 4 -- 4356
		local canFront = frontLane >= minD -- 4357
		local canBack = backLane <= maxD -- 4358
		if canFront or canBack then -- 4359
			local steerDepth = depth -- 4360
			if canFront and canBack then -- 4361
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 4362
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 4363
				steerDepth = frontCost <= backCost and frontLane or backLane -- 4364
			else -- 4364
				steerDepth = canFront and frontLane or backLane -- 4366
			end -- 4366
			local sdz = steerDepth - depth -- 4368
			if math.abs(sdz) > 0.5 then -- 4369
				vz = (sdz > 0 and 1 or -1) * math.min( -- 4370
					math.abs(sdz), -- 4370
					maxStep -- 4370
				) -- 4370
			end -- 4370
		end -- 4370
	end -- 4370
	local nd = math.max( -- 4375
		minD, -- 4375
		math.min(maxD, depth + vz) -- 4375
	) -- 4375
	do -- 4375
		local i = 0 -- 4376
		while i < #self.boxes do -- 4376
			do -- 4376
				local b = self.boxes[i + 1] -- 4377
				local fp = b.depth -- 4378
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 4379
					goto __continue713 -- 4380
				end -- 4380
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 4382
					goto __continue713 -- 4383
				end -- 4383
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 4385
					goto __continue713 -- 4386
				end -- 4386
				local front = fp.min - halfD -- 4388
				local back = fp.max + halfD -- 4389
				if depth <= front and nd > front then -- 4390
					nd = front -- 4391
				elseif depth >= back and nd < back then -- 4392
					nd = back -- 4393
				end -- 4393
			end -- 4393
			::__continue713:: -- 4393
			i = i + 1 -- 4376
		end -- 4376
	end -- 4376
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 4397
	return {x = nx, depth = nd, arrived = rem < 4} -- 4398
end -- 4302
function Play.prototype.stepScavChase(self, dt) -- 4402
	local s = self.room.scavenger -- 4403
	if s == nil then -- 4404
		return -- 4405
	end -- 4405
	local p = self.player -- 4407
	if self.passed and p.x > self.ox + 440 then -- 4409
		if self.scavChase then -- 4410
			self.scavChase = false -- 4411
			self.scavState = "back" -- 4412
			self.scavT = 0 -- 4413
		end -- 4413
		return -- 4415
	end -- 4415
	local dx = p.x - self.scavX -- 4417
	local dz = p.depth - self.scavDepth -- 4418
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4419
	local arch = self.room.arch -- 4420
	local archDepth = arch.depth or self.room.depth -- 4421
	local underTable = self:isUnderVillageTable(p) -- 4422
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4424
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4429
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4430
	local ____distracted_136 = distracted -- 4431
	if ____distracted_136 then -- 4431
		local ____temp_135 -- 4431
		if lookDir > 0 then -- 4431
			____temp_135 = p.x < self.scavX - 8 -- 4431
		else -- 4431
			____temp_135 = p.x > self.scavX + 8 -- 4431
		end -- 4431
		____distracted_136 = ____temp_135 -- 4431
	end -- 4431
	local behindBack = ____distracted_136 and dist2D > 28 -- 4431
	local hidden = underTable or behindTableOrShelf or behindBack -- 4432
	local sightRange = p.crouch and 175 or 260 -- 4433
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4434
	if not self.scavChase then -- 4435
		if visible then -- 4436
			self.scavSee = self.scavSee + 1 -- 4437
			if self.scavSee >= 24 then -- 4438
				self.scavChase = true -- 4439
				self.scavState = "chase" -- 4440
				self.scavTargetX = p.x -- 4441
				self.scavTargetDepth = p.depth -- 4442
				self:flashSet("他看见你了", 1.2) -- 4443
			end -- 4443
		else -- 4443
			self.scavSee = 0 -- 4446
		end -- 4446
		return -- 4448
	end -- 4448
	if underTable or behindTableOrShelf then -- 4451
		self.scavSee = 0 -- 4452
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4453
		self.scavT = self.scavT - 1 -- 4454
		if self.scavT <= 0 then -- 4455
			self.scavChase = false -- 4456
			self.scavState = "back" -- 4457
			self:flashSet("他失去了目标", 1) -- 4458
		end -- 4458
		return -- 4460
	end -- 4460
	self.scavTargetX = p.x -- 4463
	self.scavTargetDepth = p.depth -- 4464
	local moved = self:moveNpcOnPlane( -- 4465
		self.scavX, -- 4465
		self.scavDepth, -- 4465
		p.x, -- 4465
		p.depth, -- 4465
		96, -- 4465
		dt, -- 4465
		14, -- 4465
		9, -- 4465
		s.h -- 4465
	) -- 4465
	self.scavX = moved.x -- 4466
	self.scavDepth = moved.depth -- 4467
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4468
		self:caught() -- 4469
		return -- 4470
	end -- 4470
end -- 4402
function Play.prototype.insideBurrow(self) -- 4474
	local p = self.player -- 4475
	local roof = FOREST_BURROW -- 4476
	local x = p.x - self.ox -- 4477
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4478
end -- 4474
function Play.prototype.stepDog(self, dt) -- 4484
	local ____temp_137 -- 4485
	if self.room.story == nil then -- 4485
		____temp_137 = nil -- 4485
	else -- 4485
		____temp_137 = self.room.story.dog -- 4485
	end -- 4485
	local dog = ____temp_137 -- 4485
	if dog == nil then -- 4486
		return -- 4487
	end -- 4487
	local p = self.player -- 4489
	local ox = self.ox -- 4490
	local ddx = p.x - self.dogX -- 4491
	local ddz = p.depth - self.dogDepth -- 4492
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4493
	local inBurrowCover = self:insideBurrow() -- 4494
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 4496
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 4497
	local sheltered = inBurrowCover or inBrushCover -- 4501
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4502
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4503
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4504
	if self.dogState == "patrol" then -- 4505
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 4506
		if self.dogX < dog.x0 then -- 4507
			self.dogX = dog.x0 -- 4508
			self.dogDir = 1 -- 4509
		elseif self.dogX > dog.x1 then -- 4510
			self.dogX = dog.x1 -- 4511
			self.dogDir = -1 -- 4512
		end -- 4512
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4514
		if math.abs(depthReturn) > 0.5 then -- 4515
			local maxD = dog.speed * 0.6 * dt -- 4516
			self.dogDepth = self.dogDepth + math.max( -- 4517
				-maxD, -- 4517
				math.min(maxD, depthReturn) -- 4517
			) -- 4517
		end -- 4517
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4519
		local twigOffsets = {235, 455, 865, 1115} -- 4520
		local nearTwig = false -- 4521
		local ti = 0 -- 4522
		do -- 4522
			ti = 0 -- 4523
			while ti < #twigOffsets do -- 4523
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4524
					nearTwig = true -- 4525
					break -- 4526
				end -- 4526
				ti = ti + 1 -- 4523
			end -- 4523
		end -- 4523
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4529
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4530
			self.dogState = "ear" -- 4531
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4532
			self.dogTargetX = p.x -- 4533
			self.dogTargetDepth = p.depth -- 4534
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4535
		end -- 4535
		return -- 4537
	end -- 4537
	if self.dogState == "ear" then -- 4539
		if sheltered then -- 4540
			self.dogState = "sniff" -- 4541
			self.dogT = 45 -- 4542
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 4543
			return -- 4544
		end -- 4544
		self.dogT = self.dogT - 1 -- 4546
		if self.dogT <= 0 then -- 4547
			self.dogState = "chase" -- 4548
			self.dogTargetX = p.x -- 4549
			self.dogTargetDepth = p.depth -- 4550
			self:flashSet("狗追来了", 1.4) -- 4551
		end -- 4551
		return -- 4553
	end -- 4553
	if self.dogState == "chase" then -- 4555
		self.dogTargetX = p.x -- 4556
		self.dogTargetDepth = p.depth -- 4557
		local moved = self:moveNpcOnPlane( -- 4558
			self.dogX, -- 4558
			self.dogDepth, -- 4558
			p.x, -- 4558
			p.depth, -- 4558
			dog.speed * 1.4, -- 4558
			dt, -- 4558
			16, -- 4558
			9, -- 4558
			38 -- 4558
		) -- 4558
		self.dogX = moved.x -- 4559
		self.dogDepth = moved.depth -- 4560
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4561
			self:caught() -- 4562
			self.dogState = "sniff" -- 4563
			self.dogT = 60 -- 4564
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4565
			self.dogState = "sniff" -- 4566
			self.dogT = 60 -- 4567
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 4568
		end -- 4568
		return -- 4570
	end -- 4570
	if self.dogState == "sniff" then -- 4572
		self.dogT = self.dogT - 1 -- 4573
		if self.dogT <= 0 then -- 4574
			self.dogState = "back" -- 4575
		end -- 4575
		return -- 4577
	end -- 4577
	local moved = self:moveNpcOnPlane( -- 4580
		self.dogX, -- 4580
		self.dogDepth, -- 4580
		dog.x0, -- 4580
		DOG_DEPTH, -- 4580
		dog.speed, -- 4580
		dt, -- 4580
		16, -- 4580
		9, -- 4580
		38 -- 4580
	) -- 4580
	self.dogX = moved.x -- 4581
	self.dogDepth = moved.depth -- 4582
	if moved.arrived then -- 4583
		self.dogX = dog.x0 -- 4584
		self.dogDepth = DOG_DEPTH -- 4585
		self.dogState = "patrol" -- 4586
	end -- 4586
end -- 4484
function Play.prototype.stepForestRoute(self) -- 4591
	local p = self.player -- 4592
	local ox = self.ox -- 4593
	if self.forestPath == "" then -- 4594
		if self:insideBurrow() then -- 4595
			self.forestPath = "burrow" -- 4596
			self.run.story.segments.forest_burrow = true -- 4597
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4598
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4599
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4600
			self.forestPath = "ditch" -- 4601
			self.run.story.segments.forest_ditch = true -- 4602
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4603
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4604
		end -- 4604
	end -- 4604
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4607
		self.waterSeen = true -- 4608
		self.run.story.segments.water_lantern = true -- 4609
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4610
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4611
	end -- 4611
end -- 4591
function Play.prototype.caught(self) -- 4615
	self.caughtT = 1 -- 4616
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4617
end -- 4615
function Play.prototype.recoverFromCaught(self) -- 4621
	local p = self.player -- 4622
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4624
	p.y = 0 -- 4625
	p.depth = 0 -- 4626
	p.depthSpeed = 0 -- 4627
	p.vy = 0 -- 4628
	p.vx = 0 -- 4629
	p.onGround = true -- 4630
	self.bottleFly = nil -- 4631
	self.bottleLandT = 0 -- 4632
	self.bottleTargetX = -1 -- 4633
	self.bottleTargetY = 0 -- 4634
	self.bottleSurfaceY = -1 -- 4635
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4636
		self.scavX = self.room.scavenger.x0 -- 4637
		self.scavDepth = SCAVENGER_DEPTH -- 4638
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4639
		self.scavState = "patrol" -- 4640
		self.scavSee = 0 -- 4641
		self.scavChase = false -- 4642
		self.scavT = 0 -- 4643
	end -- 4643
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4645
		self.dogX = self.room.story.dog.x0 -- 4646
		self.dogDepth = DOG_DEPTH -- 4647
		self.dogTargetDepth = DOG_DEPTH -- 4648
		self.dogState = "patrol" -- 4649
		self.dogT = 0 -- 4650
	end -- 4650
	self.cam.x = p.x -- 4652
	self.cam.y = p.y + CAM_LOOK_UP -- 4653
	self:flashSet("回到安全点", 1.2) -- 4654
end -- 4621
function Play.prototype.updateGate(self) -- 4658
	if self.room.key ~= "checkpoint" then -- 4659
		self.gateOpen = false -- 4660
		return -- 4661
	end -- 4661
	local function inZone(x) -- 4663
		return x >= self.ox + 792 -- 4663
	end -- 4663
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4664
end -- 4658
function Play.prototype.addItem(self, kind) -- 4670
	local inv = self.run.inventory -- 4671
	if kind == "shield" then -- 4672
		if inv.shield >= TOOL_CAP then -- 4673
			return false -- 4674
		end -- 4674
		inv.shield = inv.shield + 1 -- 4676
		return true -- 4677
	end -- 4677
	if kind == "wedge" then -- 4679
		if inv.wedge >= CONSUMABLE_CAP then -- 4680
			return false -- 4681
		end -- 4681
		inv.wedge = inv.wedge + 1 -- 4683
		return true -- 4684
	end -- 4684
	if kind == "ammo" then -- 4686
		if inv.ammo >= CONSUMABLE_CAP then -- 4687
			return false -- 4688
		end -- 4688
		inv.ammo = inv.ammo + 1 -- 4690
		return true -- 4691
	end -- 4691
	if kind == "scrap" then -- 4693
		inv.scrap = inv.scrap + 1 -- 4695
		return true -- 4696
	end -- 4696
	if kind == "wood" then -- 4698
		inv.wood = inv.wood + 1 -- 4699
		return true -- 4700
	end -- 4700
	if kind == "bell" then -- 4702
		inv.bell = inv.bell + 1 -- 4703
		return true -- 4704
	end -- 4704
	if kind == "pass" then -- 4706
		inv.pass = inv.pass + 1 -- 4707
		return true -- 4708
	end -- 4708
	if kind == "quickbelt" then -- 4710
		inv.quickbelt = inv.quickbelt + 1 -- 4711
		return true -- 4712
	end -- 4712
	return false -- 4714
end -- 4670
function Play.prototype.findBox(self, id) -- 4717
	local i = 0 -- 4718
	do -- 4718
		i = 0 -- 4719
		while i < #self.boxes do -- 4719
			if self.boxes[i + 1].id == id then -- 4720
				return self.boxes[i + 1] -- 4721
			end -- 4721
			i = i + 1 -- 4719
		end -- 4719
	end -- 4719
	return nil -- 4724
end -- 4717
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4728
	return math.max( -- 4729
		6, -- 4729
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4729
	) -- 4729
end -- 4728
function Play.prototype.canCraftWedgeFromScrap(self) -- 4733
	local inv = self.run.inventory -- 4734
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4735
end -- 4733
function Play.prototype.getTacticalItemAction(self) -- 4741
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4746
		return nil -- 4747
	end -- 4747
	local inv = self.run.inventory -- 4749
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4750
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4751
	end -- 4751
	if self.reloadOpen then -- 4753
		return nil -- 4754
	end -- 4754
	if inv.wedge > 0 then -- 4756
		if self:findWedgeTarget() ~= nil then -- 4757
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4758
		end -- 4758
		if self:isEscortRoom() then -- 4760
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4761
		end -- 4761
	end -- 4761
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 4764
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4768
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4769
	end -- 4769
	if inv.pass > 0 and self.run.joined == false then -- 4771
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4772
	end -- 4772
	return nil -- 4774
end -- 4741
function Play.prototype.useTacticalItem(self) -- 4778
	local action = self:getTacticalItemAction() -- 4779
	if action == nil then -- 4780
		return false -- 4781
	end -- 4781
	local inv = self.run.inventory -- 4783
	if action.kind == "ammo" then -- 4784
		return self:useAmmoPack() -- 4785
	end -- 4785
	if action.kind == "wedge_reinforce" then -- 4787
		local w = self:findWedgeTarget() -- 4788
		if w == nil then -- 4789
			return false -- 4789
		end -- 4789
		local ____opt_138 = w.breakable -- 4790
		local extraHp = (____opt_138 and ____opt_138.wedgeHp or 1) + self:talentRank("salvage") -- 4790
		if w.breakable ~= nil then -- 4791
			local ____w_breakable_140, ____hp_141 = w.breakable, "hp" -- 4792
			____w_breakable_140[____hp_141] = ____w_breakable_140[____hp_141] + extraHp -- 4792
		end -- 4792
		inv.wedge = inv.wedge - 1 -- 4794
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4795
		self:flashSet( -- 4797
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4797
			1.2 -- 4797
		) -- 4797
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4798
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4799
		return true -- 4800
	end -- 4800
	if action.kind == "wedge_place" then -- 4802
		local p = self.player -- 4803
		local wx = math.max( -- 4804
			self.room.minX + 64, -- 4804
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4804
		) -- 4804
		local hp = 1 + self:talentRank("salvage") -- 4805
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4806
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4807
		local ____self_boxes_142 = self.boxes -- 4808
		____self_boxes_142[#____self_boxes_142 + 1] = { -- 4808
			x0 = wx - 12, -- 4809
			x1 = wx + 12, -- 4810
			y0 = p.y, -- 4811
			y1 = p.y + 48, -- 4812
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4813
			label = "立起的木楔掩体", -- 4814
			id = wid, -- 4815
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4816
		} -- 4816
		inv.wedge = inv.wedge - 1 -- 4818
		self:flashSet( -- 4819
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4819
			1.2 -- 4819
		) -- 4819
		self:log("立木楔掩体") -- 4820
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4821
		return true -- 4822
	end -- 4822
	if action.kind == "shield" then -- 4824
		local p = self.player -- 4825
		local shHp = 1 + self:talentRank("salvage") -- 4826
		self.bracedShield = { -- 4827
			x = p.x + p.facing * 26, -- 4827
			y = p.y, -- 4827
			w = 30, -- 4827
			h = 64, -- 4827
			hp = shHp -- 4827
		} -- 4827
		local ____self_boxes_143 = self.boxes -- 4828
		____self_boxes_143[#____self_boxes_143 + 1] = { -- 4828
			x0 = self.bracedShield.x - 15, -- 4829
			x1 = self.bracedShield.x + 15, -- 4829
			y0 = p.y, -- 4830
			y1 = p.y + 64, -- 4830
			depth = {min = -46, max = 46}, -- 4830
			label = "架起的残盾", -- 4830
			id = "braced_shield", -- 4830
			soft = true -- 4831
		} -- 4831
		inv.shield = inv.shield - 1 -- 4833
		self:flashSet( -- 4834
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4834
			1.2 -- 4834
		) -- 4834
		self:log("架残盾") -- 4835
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4836
		return true -- 4837
	end -- 4837
	if action.kind == "pass" then -- 4839
		inv.pass = inv.pass - 1 -- 4840
		self.run.joined = true -- 4841
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4842
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4843
		return true -- 4844
	end -- 4844
	return false -- 4846
end -- 4778
function Play.prototype.findWedgeTarget(self) -- 4850
	local best = nil -- 4851
	local bestD = 0 -- 4852
	local i = 0 -- 4853
	do -- 4853
		i = 0 -- 4854
		while i < #self.boxes do -- 4854
			do -- 4854
				local b = self.boxes[i + 1] -- 4855
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4856
					goto __continue800 -- 4857
				end -- 4857
				local ____temp_146 = b.id ~= nil -- 4859
				if ____temp_146 then -- 4859
					local ____opt_144 = self.run.props[b.id] -- 4859
					____temp_146 = (____opt_144 and ____opt_144.wedge) == true -- 4859
				end -- 4859
				if ____temp_146 then -- 4859
					goto __continue800 -- 4860
				end -- 4860
				if not self:nearBox(b, 26) then -- 4862
					goto __continue800 -- 4863
				end -- 4863
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4865
				if best == nil or d < bestD then -- 4866
					best = b -- 4867
					bestD = d -- 4868
				end -- 4868
			end -- 4868
			::__continue800:: -- 4868
			i = i + 1 -- 4854
		end -- 4854
	end -- 4854
	return best -- 4871
end -- 4850
function Play.prototype.stepCraft(self, input) -- 4879
	local inv = self.run.inventory -- 4880
	local required = math.max( -- 4881
		6, -- 4881
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4881
	) -- 4881
	if self.craftT > 0 then -- 4882
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4883
			self.craftT = 0 -- 4885
			self:flashSet("制作中断", 0.8) -- 4886
			return true -- 4887
		end -- 4887
		self.craftT = self.craftT + 1 -- 4889
		if self.craftT >= required then -- 4890
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4891
				inv.scrap = inv.scrap - 1 -- 4892
				inv.wedge = inv.wedge + 1 -- 4893
				self:flashSet("制得木楔", 1.2) -- 4894
				self:log("制木楔") -- 4895
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4896
			end -- 4896
			self.craftT = 0 -- 4898
		end -- 4898
		return true -- 4900
	end -- 4900
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4902
		self.craftT = 1 -- 4903
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4904
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4905
		return true -- 4906
	end -- 4906
	return false -- 4908
end -- 4879
function Play.prototype.nearBox(self, b, reach) -- 4911
	local p = self.player -- 4912
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4913
end -- 4911
function Play.prototype.nearbyCampaignMechanism(self) -- 4919
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4920
		return nil -- 4920
	end -- 4920
	local p = self.player -- 4921
	local best = nil -- 4922
	local bestD = 1000000000 -- 4923
	local i = 0 -- 4924
	do -- 4924
		i = 0 -- 4925
		while i < #self.boxes do -- 4925
			do -- 4925
				local b = self.boxes[i + 1] -- 4926
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4927
					goto __continue815 -- 4928
				end -- 4928
				if not self:nearBox(b, b.interact.reach or 27) then -- 4930
					goto __continue815 -- 4931
				end -- 4931
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4933
				if d < bestD then -- 4934
					bestD = d -- 4935
					best = b -- 4936
				end -- 4936
			end -- 4936
			::__continue815:: -- 4936
			i = i + 1 -- 4925
		end -- 4925
	end -- 4925
	return best -- 4939
end -- 4919
function Play.prototype.stepCampaign(self, dt, input) -- 4943
	local wr = self.room -- 4944
	local p = self.player -- 4945
	if self.reloadT > 0 then -- 4946
		self.reloadT = self.reloadT - 1 -- 4947
	end -- 4947
	if self.bracedShield ~= nil then -- 4950
		self.bracedShield.x = p.x + p.facing * 26 -- 4951
		self.bracedShield.y = p.y -- 4952
		local shBox = __TS__ArrayFind( -- 4953
			self.boxes, -- 4953
			function(____, b) return b.id == "braced_shield" end -- 4953
		) -- 4953
		if shBox ~= nil then -- 4954
			shBox.x0 = self.bracedShield.x - 15 -- 4955
			shBox.x1 = self.bracedShield.x + 15 -- 4956
			shBox.y0 = self.bracedShield.y -- 4957
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4958
		end -- 4958
	end -- 4958
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 4962
		self.run.route = "drygoods" -- 4964
		local ____self_run_149 = self.run -- 4965
		local ____opt_147 = self.run.props.s2_board -- 4965
		____self_run_149.joined = (____opt_147 and ____opt_147.broken) == true -- 4965
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 4966
		self:log("转布行线") -- 4967
	end -- 4967
	if wr.key == "north_road" then -- 4970
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 4971
			self.northCarryDone = true -- 4972
			self.carryOn = true -- 4973
			self.run.story.carry = true -- 4974
			self:carryPose() -- 4975
			self.checkpoint = 760 -- 4976
			self:captureCheckpoint(760) -- 4977
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 4978
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4979
		end -- 4979
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 4981
			self.northBenchRestDone = true -- 4982
			self.carryOn = false -- 4983
			self.run.story.carry = false -- 4984
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 4985
			self.checkpoint = 2480 -- 4986
			self:captureCheckpoint(2480) -- 4987
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 4988
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 4989
		end -- 4989
		if input.interact.pressed and self:inCraftBenchReach() then -- 4991
			self:openCraftBench() -- 4992
			return -- 4993
		end -- 4993
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 4995
			self.carryOn = true -- 4996
			self.run.story.carry = true -- 4997
			self:carryPose() -- 4998
			self.checkpoint = 3140 -- 4999
			self:captureCheckpoint(3140) -- 5000
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5001
			local ____temp_152 = self.storyRoute == "soldier" -- 5002
			if ____temp_152 then -- 5002
				local ____opt_150 = self.run.story.talents -- 5002
				____temp_152 = (____opt_150 and ____opt_150.deferred) == true -- 5002
			end -- 5002
			if ____temp_152 then -- 5002
				self:triggerDeferredEscort3Draft() -- 5003
			end -- 5003
		end -- 5003
	end -- 5003
	if wr.key == "escort3" then -- 5007
		if input.interact.pressed and self:inCraftBenchReach() then -- 5008
			self:openCraftBench() -- 5009
			return -- 5010
		end -- 5010
		local ____temp_155 = self.storyRoute == "soldier" -- 5012
		if ____temp_155 then -- 5012
			local ____opt_153 = self.run.story.talents -- 5012
			____temp_155 = (____opt_153 and ____opt_153.deferred) == true -- 5012
		end -- 5012
		if ____temp_155 and p.x >= wr.minX + 940 then -- 5012
			self:triggerDeferredEscort3Draft() -- 5013
		end -- 5013
	end -- 5013
	local i = 0 -- 5017
	do -- 5017
		i = 0 -- 5018
		while i < #self.pickups do -- 5018
			do -- 5018
				local pk = self.pickups[i + 1] -- 5019
				if self.run.taken[pk.id] == true then -- 5020
					goto __continue835 -- 5021
				end -- 5021
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 5023
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 5024
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 5025
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5026
					goto __continue835 -- 5027
				end -- 5027
				if not self:addItem(pk.kind) then -- 5029
					if not self.rejectedPickupsInReach[pk.id] then -- 5031
						self.rejectedPickupsInReach[pk.id] = true -- 5032
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5033
						self:log("满包拒绝 " .. pk.kind) -- 5034
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5035
					end -- 5035
					goto __continue835 -- 5037
				end -- 5037
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5039
				self.run.taken[pk.id] = true -- 5040
				self:flashSet("拾取 " .. pk.label, 1) -- 5041
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5042
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5043
			end -- 5043
			::__continue835:: -- 5043
			i = i + 1 -- 5018
		end -- 5018
	end -- 5018
	self.calmConsumed = false -- 5046
	local ____temp_161 = self.partner.alive and self.run.joined -- 5047
	if ____temp_161 then -- 5047
		local ____opt_156 = self.room.campaign -- 5048
		local ____temp_160 = (____opt_156 and ____opt_156.chapter) == "S" -- 5048
		if not ____temp_160 then -- 5048
			local ____opt_158 = self.room.campaign -- 5048
			____temp_160 = (____opt_158 and ____opt_158.chapter) == "C" -- 5048
		end -- 5048
		____temp_161 = ____temp_160 -- 5047
	end -- 5047
	if ____temp_161 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 5047
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5050
		local hadK1 = self.escort.knock1 -- 5051
		local hadK2 = self.escort.knock2 -- 5052
		self.calmConsumed = self.escort:update( -- 5053
			input, -- 5053
			p.x, -- 5053
			p.facing, -- 5053
			self.partner.x, -- 5053
			dist -- 5053
		) -- 5053
		if not hadK1 and self.escort.knock1 then -- 5054
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5055
		end -- 5055
		if not hadK2 and self.escort.knock2 then -- 5057
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5058
		end -- 5058
		self.partner.crouch = self.escort.crouchPose -- 5060
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5061
	end -- 5061
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5063
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5064
		self:campaignInteract() -- 5065
	end -- 5065
	self:stepCampaignCart(dt, input) -- 5067
	self:stepCampaignGoal() -- 5068
	self:campaignCheckpoint() -- 5069
end -- 4943
function Play.prototype.campaignCheckpoint(self) -- 5073
	local i = 0 -- 5074
	do -- 5074
		i = 0 -- 5075
		while i < #self.room.marks do -- 5075
			do -- 5075
				local m = self.room.marks[i + 1] -- 5076
				if m.kind ~= 0 then -- 5077
					goto __continue846 -- 5078
				end -- 5078
				local dx = self.player.x - m.x -- 5080
				local dy = self.player.y - m.y -- 5081
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5082
					self.checkpoint = m.x -- 5083
					self:captureCheckpoint(m.x) -- 5084
					self:flashSet("检查点", 1) -- 5085
				end -- 5085
			end -- 5085
			::__continue846:: -- 5085
			i = i + 1 -- 5075
		end -- 5075
	end -- 5075
end -- 5073
function Play.prototype.campaignInteract(self) -- 5091
	local b = self:nearbyCampaignMechanism() -- 5092
	if b ~= nil then -- 5093
		self:useInteract(b) -- 5094
		return -- 5095
	end -- 5095
	if self:useTacticalItem() then -- 5097
		return -- 5098
	end -- 5098
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5100
end -- 5091
function Play.prototype.useInteract(self, b) -- 5103
	local kind = b.interact == nil and "" or b.interact.kind -- 5104
	local wr = self.room -- 5105
	if kind == "open_board" then -- 5106
		b.broken = true -- 5107
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5108
		for ____, cover in ipairs(self.boxes) do -- 5109
			if cover.id == "s2_board_cover" then -- 5110
				cover.broken = false -- 5111
				cover.hidden = false -- 5112
			end -- 5112
		end -- 5112
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5115
		self.run.joined = true -- 5116
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5117
		self:log("放下窗板") -- 5118
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5119
		return -- 5120
	end -- 5120
	if kind == "lower_curtain" then -- 5122
		for ____, curtain in ipairs(self.boxes) do -- 5123
			if curtain.id == "c2_curtain" then -- 5124
				curtain.broken = false -- 5125
				curtain.hidden = false -- 5126
			end -- 5126
		end -- 5126
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5129
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5130
		self:log("放下木帘") -- 5131
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5132
		return -- 5133
	end -- 5133
	if kind == "raise_latch" then -- 5135
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5136
		if isGranaryLatch and not self.cartDocked then -- 5137
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5138
			return -- 5139
		end -- 5139
		b.broken = true -- 5141
		self.objectiveDone = true -- 5142
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5144
			self.run.c1Latch = true -- 5145
			self.run.joined = true -- 5146
			for ____, door in ipairs(self.boxes) do -- 5147
				if door.id == "c1_door" then -- 5148
					door.broken = true -- 5149
				end -- 5149
			end -- 5149
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5152
		else -- 5152
			self.run.c2Latch = true -- 5154
			self.run.joined = true -- 5155
			for ____, door in ipairs(self.boxes) do -- 5156
				if door.id == "c2_gate_door" then -- 5157
					door.broken = true -- 5158
				end -- 5158
			end -- 5158
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5161
		end -- 5161
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5163
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5164
		self:log("抬闩") -- 5165
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5166
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5167
	end -- 5167
end -- 5103
function Play.prototype.stepCampaignCart(self, dt, input) -- 5172
	local wr = self.room -- 5173
	local c = wr.cart -- 5174
	if c.bodyW <= 0 then -- 5175
		return -- 5176
	end -- 5176
	local p = self.player -- 5178
	local handleX = self.cartAxle + c.handleOffset -- 5179
	if not self.gripping then -- 5180
		local ____temp_162 -- 5181
		if wr.key == "city_night" then -- 5181
			____temp_162 = self.run.c2Latch == true -- 5181
		else -- 5181
			____temp_162 = self.objectiveDone -- 5181
		end -- 5181
		local cartBlocked = ____temp_162 -- 5181
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5182
			self.gripping = true -- 5184
			self:flashSet("握住车柄 · 往右推车", 1) -- 5185
		end -- 5185
		return -- 5187
	end -- 5187
	if input.interact.pressed then -- 5189
		self.gripping = false -- 5190
		self:flashSet("松手", 0.5) -- 5191
		return -- 5192
	end -- 5192
	if not self.cartDocked then -- 5194
		if input.moveX ~= 0 and not self:stuckCart() then -- 5195
			self.cartAxle = math.max( -- 5196
				c.startX, -- 5196
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5196
			) -- 5196
		end -- 5196
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 5200
			self.cartExposed = true -- 5201
			local gun = nil -- 5202
			local gi = 0 -- 5203
			do -- 5203
				gi = 0 -- 5204
				while gi < #self.enemies do -- 5204
					local e = self.enemies[gi + 1] -- 5205
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 5206
						gun = e -- 5207
						break -- 5208
					end -- 5208
					gi = gi + 1 -- 5204
				end -- 5204
			end -- 5204
			if gun ~= nil then -- 5211
				self:campaignEnemyFire(gun) -- 5212
			end -- 5212
		end -- 5212
		p.x = self.cartAxle + c.handleOffset -- 5215
		p.y = c.baseY -- 5216
		p.depth = c.depth or 0 -- 5217
		p.vx = 0 -- 5218
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5219
			self.cartAxle = c.endX -- 5220
			self.cartDocked = true -- 5221
			self.gripping = false -- 5222
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5223
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5224
			self:flashSet("车轮入窝", 1.2) -- 5225
			self:log("车轮入窝") -- 5226
		end -- 5226
	end -- 5226
end -- 5172
function Play.prototype.stuckCart(self) -- 5232
	local i = 0 -- 5233
	do -- 5233
		i = 0 -- 5234
		while i < #self.boxes do -- 5234
			do -- 5234
				local b = self.boxes[i + 1] -- 5235
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5236
					goto __continue886 -- 5237
				end -- 5237
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5239
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5240
					return true -- 5241
				end -- 5241
			end -- 5241
			::__continue886:: -- 5241
			i = i + 1 -- 5234
		end -- 5234
	end -- 5234
	return false -- 5244
end -- 5232
function Play.prototype.stepCampaignGoal(self) -- 5248
	local wr = self.room -- 5249
	local c = wr.campaign -- 5250
	if c == nil then -- 5251
		return -- 5252
	end -- 5252
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5254
		self.objectiveDone = true -- 5255
	end -- 5255
	if c.goal == "reach_exit" then -- 5257
		self.objectiveDone = true -- 5258
	end -- 5258
	if not self.objectiveDone then -- 5260
		return -- 5261
	end -- 5261
	local p = self.player -- 5263
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5264
	if p.x < c.exitX then -- 5265
		return -- 5266
	end -- 5266
	if not partnerOk then -- 5268
		if self.flash == "" then -- 5269
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5270
		end -- 5270
		return -- 5272
	end -- 5272
	if self.run.story.segments[wr.key] ~= true then -- 5275
		self.run.story.segments[wr.key] = true -- 5276
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5277
	end -- 5277
	if wr.key == "escort5" or wr.key == "north_road" then -- 5280
		self.run.story.segments.escort5 = true -- 5281
		self.escortDone = true -- 5282
		self.run.story.escortDone = true -- 5283
	end -- 5283
	if c.next ~= nil and c.next ~= "" then -- 5285
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5286
		self:flashSet("过关 · " .. c.next, 1.2) -- 5287
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5288
		self:requestRoom("gate", "军粮棚出口") -- 5290
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5291
	elseif not self.run.finished then -- 5292
		self.run.finished = true -- 5293
		self:flashSet( -- 5294
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5294
			2 -- 5294
		) -- 5294
		self:log("军粮棚清完 · 回城门") -- 5295
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5296
	end -- 5296
end -- 5248
function Play.prototype.stepCampaignPartner(self, dt) -- 5301
	local a = self.partner -- 5302
	local wr = self.room -- 5303
	local cp = wr.companion -- 5304
	if not a.alive then -- 5305
		return -- 5306
	end -- 5306
	local p = self.player -- 5308
	if self.craftBench.active then -- 5310
		a.vx = 0 -- 5311
		a.depthSpeed = 0 -- 5312
		return -- 5313
	end -- 5313
	if self.escort.stopped then -- 5316
		a.vx = 0 -- 5317
		a.depthSpeed = 0 -- 5318
		a.crouch = true -- 5319
		a.h = CHILD_CROUCH_H -- 5320
		self:fallY(a, dt) -- 5321
		return -- 5322
	end -- 5322
	local wait = false -- 5324
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 5325
	local targetDepth = p.depth -- 5326
	if self.run.joined == false then -- 5327
		wait = true -- 5328
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5329
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5330
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5331
		wait = true -- 5332
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5333
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5334
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5335
		wait = true -- 5336
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5337
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5338
	end -- 5338
	local bypass = cp and cp.groundBypass -- 5340
	if bypass ~= nil then -- 5341
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5343
			targetX = math.min( -- 5344
				targetX, -- 5344
				math.max(a.x, p.x - 52) -- 5344
			) -- 5344
		end -- 5344
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5346
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5349
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5350
		local lastDepth = a.depth -- 5351
		local lastX = a.x -- 5352
		a.h = CHILD_H -- 5353
		a.crouch = false -- 5354
		self:slideDepth( -- 5355
			a, -- 5355
			math.max( -- 5355
				-depthStep, -- 5355
				math.min(depthStep, walkDepth - lastDepth) -- 5355
			) -- 5355
		) -- 5355
		local dx = targetX - a.x -- 5356
		if math.abs(dx) > (wait and 18 or 74) then -- 5357
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5358
			a.facing = dx > 0 and 1 or -1 -- 5359
			self:slideX( -- 5360
				a, -- 5360
				a.facing * math.min( -- 5360
					math.abs(dx), -- 5360
					speed * dt -- 5360
				) -- 5360
			) -- 5360
		end -- 5360
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5362
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5363
		self:fallY(a, dt) -- 5364
		return -- 5365
	end -- 5365
	local dx = targetX - a.x -- 5367
	local stopTol = wait and 18 or 74 -- 5368
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 5369
	local ____temp_167 -- 5370
	if moveDir ~= 0 then -- 5370
		____temp_167 = self:findBlockingHighBox(a, moveDir) -- 5370
	else -- 5370
		____temp_167 = nil -- 5370
	end -- 5370
	local highBlocker = ____temp_167 -- 5370
	if self.partnerStuck > 0.3 then -- 5371
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 5373
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 5374
		self:slideDepth(a, laneDepth - a.depth) -- 5375
		self:slideX(a, a.facing * 12) -- 5376
		self.partnerLaneHold = 1.1 -- 5377
		self.partnerStuck = 0 -- 5378
	end -- 5378
	if self.partnerLaneHold > 0 then -- 5380
		self.partnerLaneHold = self.partnerLaneHold - dt -- 5381
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 5382
	elseif highBlocker ~= nil then -- 5383
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 5384
		if bypassDepth ~= nil then -- 5385
			targetDepth = bypassDepth -- 5386
		end -- 5386
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 5388
		targetDepth = a.depth -- 5389
	end -- 5389
	local dz = targetDepth - a.depth -- 5391
	if math.abs(dz) > 2 then -- 5392
		local prevD = a.depth -- 5393
		local step = math.max( -- 5394
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 5394
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 5394
		) -- 5394
		self:slideDepth(a, step) -- 5395
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 5396
	else -- 5396
		a.depthSpeed = 0 -- 5398
	end -- 5398
	if moveDir ~= 0 then -- 5400
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5401
		local before = a.x -- 5402
		a.vx = moveDir * speed -- 5403
		a.facing = moveDir -- 5404
		self:slideX(a, a.vx * dt) -- 5405
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 5407
			a.vy = CHILD_JUMP -- 5408
			a.onGround = false -- 5409
		end -- 5409
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 5411
	else -- 5411
		a.vx = 0 -- 5413
		self.partnerStuck = 0 -- 5414
	end -- 5414
	a.h = CHILD_H -- 5416
	a.crouch = false -- 5417
	self:fallY(a, dt) -- 5418
end -- 5301
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5422
	local p = self.player -- 5423
	local i = 0 -- 5424
	do -- 5424
		i = 0 -- 5425
		while i < #self.enemies and not self.escortFailed do -- 5425
			do -- 5425
				local e = self.enemies[i + 1] -- 5426
				if e.kind == "target" then -- 5427
					if not e.alive then -- 5429
						if e.hitT > 0 then -- 5430
							e.hitT = e.hitT - dt -- 5431
						end -- 5431
						if e.hitT <= 0 then -- 5433
							e.alive = true -- 5434
							e.hitT = 0 -- 5435
						end -- 5435
					end -- 5435
					goto __continue924 -- 5438
				end -- 5438
				if not e.alive then -- 5440
					goto __continue924 -- 5441
				end -- 5441
				if e.kind == "breaker" then -- 5443
					self:stepBreaker(e, dt) -- 5444
					goto __continue924 -- 5445
				end -- 5445
				if e.kind == "shield" then -- 5447
					self:stepShield(e, dt, input) -- 5448
					goto __continue924 -- 5449
				end -- 5449
				local dx = e.x - p.x -- 5452
				if not e.awake then -- 5453
					if math.abs(dx) > 520 then -- 5454
						goto __continue924 -- 5455
					end -- 5455
					e.awake = true -- 5457
					e.fireCd = 48 -- 5458
					goto __continue924 -- 5459
				end -- 5459
				if math.abs(dx) > ENEMY_RANGE then -- 5461
					goto __continue924 -- 5462
				end -- 5462
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5466
					goto __continue924 -- 5467
				end -- 5467
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5469
					goto __continue924 -- 5470
				end -- 5470
				if self:blockedShot(e, p) then -- 5472
					if e.warnT > 0 then -- 5475
						e.warnT = 0 -- 5476
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5477
					end -- 5477
					goto __continue924 -- 5479
				end -- 5479
				if e.warnT > 0 then -- 5481
					e.warnT = e.warnT - 1 -- 5482
					if e.warnT <= 0 then -- 5483
						self:campaignEnemyFire(e) -- 5484
					end -- 5484
				elseif e.fireCd > 0 then -- 5486
					e.fireCd = e.fireCd - 1 -- 5487
					if e.fireCd <= 0 then -- 5488
						e.warnT = WARN_TICKS -- 5489
					end -- 5489
				else -- 5489
					e.fireCd = 40 -- 5492
				end -- 5492
			end -- 5492
			::__continue924:: -- 5492
			i = i + 1 -- 5425
		end -- 5425
	end -- 5425
end -- 5422
function Play.prototype.blockedShot(self, e, p) -- 5498
	local eDepth = e.depth or 0 -- 5499
	local ex = e.x -- 5500
	local ey = e.y + e.h * 0.62 -- 5502
	local px = p.x -- 5503
	local py = p.y + p.h * 0.55 -- 5504
	local dx = px - ex -- 5505
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5506
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5507
	if len < 0.01 then -- 5508
		return false -- 5509
	end -- 5509
	local ray = { -- 5513
		x = ex, -- 5514
		y = ey, -- 5514
		dx = dx / len, -- 5515
		dy = (py - ey) / len, -- 5515
		depth = eDepth, -- 5516
		dDepth = (p.depth - eDepth) / len -- 5516
	} -- 5516
	local best = -1 -- 5518
	local j = 0 -- 5519
	do -- 5519
		j = 0 -- 5520
		while j < #self.boxes do -- 5520
			do -- 5520
				local b = self.boxes[j + 1] -- 5521
				if b.broken == true or b.passable == true or b.hidden == true then -- 5522
					goto __continue947 -- 5523
				end -- 5523
				if b.id == "braced_shield" then -- 5527
					goto __continue947 -- 5528
				end -- 5528
				local t = hitBox(ray, b) -- 5530
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5533
					best = t -- 5534
				end -- 5534
			end -- 5534
			::__continue947:: -- 5534
			j = j + 1 -- 5520
		end -- 5520
	end -- 5520
	return best >= 0 -- 5537
end -- 5498
function Play.prototype.campaignEnemyFire(self, e) -- 5540
	local p = self.player -- 5541
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5542
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5543
		local ____self_bracedShield_168, ____hp_169 = self.bracedShield, "hp" -- 5544
		____self_bracedShield_168[____hp_169] = ____self_bracedShield_168[____hp_169] - 1 -- 5544
		if self.bracedShield.hp <= 0 then -- 5545
			self.boxes = __TS__ArrayFilter( -- 5546
				self.boxes, -- 5546
				function(____, b) return b.id ~= "braced_shield" end -- 5546
			) -- 5546
			self.bracedShield = nil -- 5547
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5548
		else -- 5548
			self:flashSet( -- 5550
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5550
				1 -- 5550
			) -- 5550
		end -- 5550
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5552
		return -- 5553
	end -- 5553
	if self:blockedShot(e, p) then -- 5555
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5556
		return -- 5557
	end -- 5557
	local cover = self:blockedByCover(e, p) -- 5559
	if cover ~= nil and self.coverHug then -- 5560
		self.coveredFlash = 0.5 -- 5561
		self:flashSet("掩体挡下", 0.6) -- 5562
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5563
		return -- 5568
	end -- 5568
	if self.invulnT > 0 then -- 5570
		return -- 5571
	end -- 5571
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5573
	self.craftT = 0 -- 5574
	self.hp = self.hp - 1 -- 5575
	self:emit("actorHit", { -- 5576
		target = "player", -- 5576
		amount = 1, -- 5576
		hp = self.hp, -- 5576
		maxHp = self.maxHp, -- 5576
		enemyX = e.x -- 5576
	}) -- 5576
	self:flashSet( -- 5577
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5577
		0.8 -- 5577
	) -- 5577
	if self.hp <= 0 then -- 5578
		self:campaignFailed() -- 5579
	end -- 5579
end -- 5540
function Play.prototype.stepShield(self, e, dt, input) -- 5584
	local p = self.player -- 5585
	local dx = p.x - e.x -- 5586
	local adx = math.abs(dx) -- 5587
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5590
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5591
	if adx > 44 then -- 5592
		local before = e.x -- 5593
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5594
		local nextX = math.max( -- 5595
			self.room.minX + 16, -- 5595
			math.min(self.room.maxX - 16, e.x + stepX) -- 5595
		) -- 5595
		if not self:enemyBlockedAtX(e, nextX) then -- 5596
			e.x = nextX -- 5597
		end -- 5597
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5599
			e.depth = math.max( -- 5601
				-32, -- 5601
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5601
			) -- 5601
		end -- 5601
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5603
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5606
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5607
		if not rollDodges and self.invulnT <= 0 then -- 5608
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5609
			self.craftT = 0 -- 5610
			self.hp = self.hp - 1 -- 5611
			self:emit("actorHit", { -- 5612
				target = "player", -- 5612
				amount = 1, -- 5612
				hp = self.hp, -- 5612
				maxHp = self.maxHp, -- 5612
				enemyX = e.x -- 5612
			}) -- 5612
			self:flashSet( -- 5613
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5613
				0.8 -- 5613
			) -- 5613
			if self.hp <= 0 then -- 5614
				self:campaignFailed() -- 5615
				return -- 5616
			end -- 5616
		end -- 5616
		e.swingT = 70 -- 5619
	end -- 5619
	if (e.swingT or 0) > 0 then -- 5621
		e.swingT = (e.swingT or 0) - 1 -- 5622
	end -- 5622
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5624
		local dd = p.depth - (e.depth or 0) -- 5625
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5626
	end -- 5626
end -- 5584
function Play.prototype.stepBreaker(self, e, dt) -- 5631
	local p = self.player -- 5632
	if e.awake ~= true then -- 5633
		if math.abs(p.x - e.x) < 560 then -- 5634
			e.awake = true -- 5635
		else -- 5635
			return -- 5637
		end -- 5637
	end -- 5637
	local target = nil -- 5640
	local bestD = 1000000000 -- 5641
	local i = 0 -- 5642
	do -- 5642
		i = 0 -- 5643
		while i < #self.boxes do -- 5643
			do -- 5643
				local b = self.boxes[i + 1] -- 5644
				if b.breakable == nil or b.broken == true then -- 5645
					goto __continue974 -- 5646
				end -- 5646
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5648
				if d < bestD then -- 5649
					bestD = d -- 5650
					target = b -- 5651
				end -- 5651
			end -- 5651
			::__continue974:: -- 5651
			i = i + 1 -- 5643
		end -- 5643
	end -- 5643
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5654
	local dx = tx - e.x -- 5655
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5656
	if math.abs(dx) > reach then -- 5657
		local before = e.x -- 5658
		local nextX = math.max( -- 5659
			self.room.minX + 16, -- 5659
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5659
		) -- 5659
		if not self:enemyBlockedAtX(e, nextX) then -- 5660
			e.x = nextX -- 5661
		end -- 5661
		if math.abs(e.x - before) < 0.3 then -- 5663
			e.depth = math.max( -- 5664
				-32, -- 5664
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5664
			) -- 5664
		end -- 5664
	elseif (e.swingT or 0) <= 0 then -- 5666
		e.swingT = 64 -- 5667
		if target ~= nil then -- 5668
			self:damageProp(target, 2) -- 5669
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5670
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5672
			self.craftT = 0 -- 5673
			self.hp = self.hp - 1 -- 5674
			self:emit("actorHit", { -- 5675
				target = "player", -- 5675
				amount = 1, -- 5675
				hp = self.hp, -- 5675
				maxHp = self.maxHp, -- 5675
				enemyX = e.x -- 5675
			}) -- 5675
			self:flashSet("破障手近身", 0.8) -- 5676
			if self.hp <= 0 then -- 5677
				self:campaignFailed() -- 5678
				return -- 5679
			end -- 5679
		end -- 5679
	end -- 5679
	if (e.swingT or 0) > 0 then -- 5683
		e.swingT = (e.swingT or 0) - 1 -- 5684
	end -- 5684
end -- 5631
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5689
	local half = e.w * 0.5 -- 5690
	local d = e.depth or 0 -- 5691
	local i = 0 -- 5692
	do -- 5692
		i = 0 -- 5693
		while i < #self.boxes do -- 5693
			do -- 5693
				local b = self.boxes[i + 1] -- 5694
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5695
					goto __continue987 -- 5696
				end -- 5696
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5698
					goto __continue987 -- 5699
				end -- 5699
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5701
					return true -- 5702
				end -- 5702
			end -- 5702
			::__continue987:: -- 5702
			i = i + 1 -- 5693
		end -- 5693
	end -- 5693
	return false -- 5705
end -- 5689
function Play.prototype.campaignFailed(self) -- 5708
	if self.room.key == "city_night" or self.room.key == "north_road" then -- 5710
		local p = self.player -- 5711
		local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or 90)) -- 5712
		self.hp = self.maxHp -- 5715
		self.invulnT = INVULN_RESPAWN_TICKS -- 5716
		self.reloadT = 0 -- 5717
		self:closeReloadPuzzle() -- 5718
		self.gripping = false -- 5719
		self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 5720
		self:placeActorSafely(p, respawnX, 0, 0) -- 5721
		if not self.carryOn and self.partner.alive then -- 5722
			self:placeActorSafely( -- 5723
				self.partner, -- 5723
				math.max(self.room.minX + 30, respawnX - 46), -- 5723
				0, -- 5723
				0 -- 5723
			) -- 5723
		elseif self.carryOn then -- 5724
			self:carryPose() -- 5725
		end -- 5725
		self.cam.x = p.x -- 5727
		local ei = 0 -- 5728
		do -- 5728
			ei = 0 -- 5729
			while ei < #self.enemies do -- 5729
				do -- 5729
					local e = self.enemies[ei + 1] -- 5730
					if not e.alive or e.x < respawnX - 120 then -- 5731
						goto __continue996 -- 5732
					end -- 5732
					e.x = e.homeX == nil and e.x or e.homeX -- 5734
					e.warnT = 0 -- 5735
					e.fireCd = 45 -- 5736
					e.swingT = 0 -- 5737
					e.awake = false -- 5738
				end -- 5738
				::__continue996:: -- 5738
				ei = ei + 1 -- 5729
			end -- 5729
		end -- 5729
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5740
		return -- 5741
	end -- 5741
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5746
		if self.escortFailed then -- 5747
			return -- 5747
		end -- 5747
		if self.useEscortDeathSummary then -- 5748
			local story = self.run.story -- 5749
			local st = story.talents -- 5750
			local ranksCopy = { -- 5751
				vitality = st and st.ranks.vitality or 0, -- 5752
				guard = st and st.ranks.guard or 0, -- 5753
				stride = st and st.ranks.stride or 0, -- 5754
				focus = st and st.ranks.focus or 0, -- 5755
				push_force = st and st.ranks.push_force or 0, -- 5756
				echo_wide = st and st.ranks.echo_wide or 0, -- 5757
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5758
				salvage = st and st.ranks.salvage or 0 -- 5759
			} -- 5759
			local cleared = 0 -- 5761
			local segKeys = { -- 5762
				"escort1", -- 5762
				"escort2", -- 5762
				"escort3", -- 5762
				"escort4", -- 5762
				"escort5" -- 5762
			} -- 5762
			local si = 0 -- 5763
			do -- 5763
				si = 0 -- 5764
				while si < #segKeys do -- 5764
					if story.segments[segKeys[si + 1]] == true then -- 5765
						cleared = cleared + 1 -- 5766
					end -- 5766
					si = si + 1 -- 5764
				end -- 5764
			end -- 5764
			self.escortFailed = true -- 5769
			self.escortFailedTicks = 0 -- 5770
			self.talentModalActive = false -- 5771
			self.craftBench.active = false -- 5772
			self.reloadT = 0 -- 5773
			self:closeReloadPuzzle() -- 5774
			self.gripping = false -- 5775
			self.escortSummary = { -- 5776
				roomKey = self.room.key, -- 5777
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5778
				seed = st ~= nil and st.randomState or self.run.seed, -- 5779
				equippedWeapon = self.equippedWeapon, -- 5780
				segmentsCleared = cleared, -- 5781
				ranks = ranksCopy -- 5782
			} -- 5782
			self:resetEscortAttempt() -- 5784
			self:flashSet("折返山道 · 重整再赴", 2) -- 5785
			self:log("男主线折返 · 展示小结") -- 5786
			self:emit("campaignFailed", { -- 5787
				room = self.room.key, -- 5788
				hp = 0, -- 5788
				maxHp = self.maxHp, -- 5788
				reset = true, -- 5789
				to = "escort1", -- 5789
				route = self.storyRoute, -- 5789
				summary = true -- 5789
			}) -- 5789
			return -- 5791
		end -- 5791
		self:restartEscortRun() -- 5793
		return -- 5794
	end -- 5794
	local p = self.player -- 5796
	self.hp = self.maxHp -- 5797
	self.invulnT = INVULN_RESPAWN_TICKS -- 5798
	self.reloadT = 0 -- 5799
	self:closeReloadPuzzle() -- 5800
	self.gripping = false -- 5801
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5802
	self:log("被击倒") -- 5803
	p.x = self.room.minX + 90 -- 5804
	p.y = 0 -- 5805
	p.depth = 0 -- 5806
	p.vx = 0 -- 5807
	p.vy = 0 -- 5808
	p.onGround = true -- 5809
	p.rollT = 0 -- 5810
	self.partner.x = p.x - 50 -- 5811
	self.partner.y = 0 -- 5812
	self.partner.depth = 0 -- 5813
	self.cam.x = p.x -- 5814
	local i = 0 -- 5815
	do -- 5815
		i = 0 -- 5816
		while i < #self.enemies do -- 5816
			do -- 5816
				local e = self.enemies[i + 1] -- 5817
				if not e.alive then -- 5818
					goto __continue1005 -- 5819
				end -- 5819
				e.x = e.homeX == nil and e.x or e.homeX -- 5821
				e.warnT = 0 -- 5822
				e.fireCd = 40 -- 5823
				e.swingT = 0 -- 5824
				e.awake = false -- 5825
			end -- 5825
			::__continue1005:: -- 5825
			i = i + 1 -- 5816
		end -- 5816
	end -- 5816
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5827
end -- 5708
function Play.prototype.isEscortRoom(self) -- 5831
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5832
end -- 5831
function Play.prototype.confirmEscortRestart(self) -- 5836
	if not self.escortFailed then -- 5837
		return false -- 5838
	end -- 5838
	self:requestRoom("escort1", "男主线失败重开") -- 5840
	return true -- 5841
end -- 5836
function Play.prototype.restartEscortRun(self) -- 5845
	self:resetEscortAttempt() -- 5846
	self:requestRoom("escort1", "男主线失败重开") -- 5847
end -- 5845
function Play.prototype.resetEscortAttempt(self) -- 5855
	local story = self.run.story -- 5856
	local inv = self.run.inventory -- 5857
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5858
	local nextAttempt = prevAttempt + 1 -- 5859
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5860
	if vitBonus > 0 then -- 5861
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5862
		story.maxHp = self.maxHp -- 5863
	end -- 5863
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5865
	self.hp = self.maxHp -- 5866
	story.hp = self.maxHp -- 5867
	story.cp = nil -- 5868
	self.checkpointSnap = nil -- 5869
	story.carry = false -- 5870
	self.carryOn = false -- 5871
	story.craftedWeapon = "" -- 5872
	self.equippedWeapon = "standard_gun" -- 5873
	story.equippedWeapon = "standard_gun" -- 5874
	story.escortDone = false -- 5875
	self.escortDone = false -- 5876
	story.segments = {} -- 5877
	inv.wood = 0 -- 5878
	inv.bell = 0 -- 5879
	inv.scrap = 0 -- 5880
	inv.wedge = 0 -- 5881
	inv.ammo = 0 -- 5882
	inv.quickbelt = 0 -- 5883
	inv.shield = 0 -- 5884
	inv.pass = 0 -- 5885
	local taken = self.run.taken -- 5886
	local keys = __TS__ObjectKeys(taken) -- 5887
	local i = 0 -- 5888
	do -- 5888
		i = 0 -- 5889
		while i < #keys do -- 5889
			local k = keys[i + 1] -- 5890
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5891
				__TS__Delete(taken, k) -- 5892
			end -- 5892
			i = i + 1 -- 5889
		end -- 5889
	end -- 5889
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5895
	do -- 5895
		i = 0 -- 5896
		while i < #propKeys do -- 5896
			local pk = propKeys[i + 1] -- 5897
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5898
				__TS__Delete(self.run.props, pk) -- 5900
			end -- 5900
			i = i + 1 -- 5896
		end -- 5896
	end -- 5896
	self.bracedShield = nil -- 5903
	self.talentModalActive = false -- 5904
	self.run.joined = true -- 5905
	self.reloadT = 0 -- 5906
	self:closeReloadPuzzle() -- 5907
	self.gripping = false -- 5908
	self.sessionDirty = true -- 5909
	self:flashSet( -- 5910
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5910
		2 -- 5910
	) -- 5910
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5911
	if not self.useEscortDeathSummary then -- 5912
		self:emit("campaignFailed", { -- 5913
			room = self.room.key, -- 5914
			hp = 0, -- 5914
			maxHp = self.maxHp, -- 5914
			reset = true, -- 5915
			to = "escort1", -- 5915
			route = self.storyRoute, -- 5915
			attempt = nextAttempt -- 5915
		}) -- 5915
	end -- 5915
end -- 5855
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5921
	local i = 0 -- 5922
	do -- 5922
		i = 0 -- 5923
		while i < #self.enemies do -- 5923
			do -- 5923
				if i == skipIndex then -- 5924
					goto __continue1022 -- 5925
				end -- 5925
				local e = self.enemies[i + 1] -- 5927
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5928
					goto __continue1022 -- 5929
				end -- 5929
				e.awake = true -- 5931
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5932
				e.warnT = 0 -- 5933
			end -- 5933
			::__continue1022:: -- 5933
			i = i + 1 -- 5923
		end -- 5923
	end -- 5923
end -- 5921
function Play.prototype.stepEnemies(self, dt, input) -- 5937
	local i = 0 -- 5938
	do -- 5938
		i = 0 -- 5939
		while i < #self.enemies do -- 5939
			local e = self.enemies[i + 1] -- 5940
			if e.hitT > 0 then -- 5941
				e.hitT = e.hitT - dt -- 5942
			end -- 5942
			i = i + 1 -- 5939
		end -- 5939
	end -- 5939
	if self.coveredFlash > 0 then -- 5945
		self.coveredFlash = self.coveredFlash - dt -- 5946
	end -- 5946
	if self.isCampaign or self:isCityExplore() then -- 5948
		self:stepCampaignEnemies(dt, input) -- 5949
		return -- 5950
	end -- 5950
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5953
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5954
		return -- 5955
	end -- 5955
	do -- 5955
		i = 0 -- 5957
		while i < #self.enemies do -- 5957
			do -- 5957
				local e = self.enemies[i + 1] -- 5958
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5959
					goto __continue1033 -- 5960
				end -- 5960
				if e.warnT > 0 then -- 5962
					e.warnT = e.warnT - 1 -- 5963
					if e.warnT <= 0 then -- 5964
						self:enemyFire(e, input) -- 5965
					end -- 5965
					goto __continue1033 -- 5967
				end -- 5967
				if e.fireCd > 0 then -- 5969
					e.fireCd = e.fireCd - 1 -- 5970
					if e.fireCd <= 0 then -- 5971
						e.warnT = WARN_TICKS -- 5972
					end -- 5972
				else -- 5972
					e.warnT = WARN_TICKS -- 5976
				end -- 5976
			end -- 5976
			::__continue1033:: -- 5976
			i = i + 1 -- 5957
		end -- 5957
	end -- 5957
end -- 5937
function Play.prototype.enemyFire(self, e, input) -- 5982
	local p = self.player -- 5983
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5984
		self:flashSet("枪声响在远处", 0.4) -- 5985
		e.fireCd = FIRE_COOLDOWN -- 5986
		return -- 5987
	end -- 5987
	if self:blockedShot(e, p) then -- 5989
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5990
		e.fireCd = FIRE_COOLDOWN -- 5991
		return -- 5992
	end -- 5992
	local cover = self:blockedByCover(e, p) -- 5995
	local hugging = cover ~= nil -- 5996
	self.coverBlocking = hugging -- 5997
	local covered = hugging and input.cover.held -- 5998
	if covered then -- 5999
		self.coveredFlash = 0.5 -- 6000
		self:flashSet("掩体挡下", 0.5) -- 6001
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 6002
		e.fireCd = FIRE_COOLDOWN -- 6007
		return -- 6008
	end -- 6008
	if self.invulnT > 0 then -- 6010
		e.fireCd = FIRE_COOLDOWN -- 6011
		return -- 6012
	end -- 6012
	self.invulnT = INVULN_HIT_TICKS -- 6014
	self.hp = self.hp - 1 -- 6015
	self:emit("actorHit", { -- 6016
		target = "player", -- 6016
		amount = 1, -- 6016
		hp = self.hp, -- 6016
		maxHp = self.maxHp, -- 6016
		enemyX = e.x -- 6016
	}) -- 6016
	self:flashSet( -- 6017
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 6017
		0.7 -- 6017
	) -- 6017
	e.fireCd = FIRE_COOLDOWN -- 6018
	if self.hp <= 0 then -- 6019
		if self.room.key == "tutorial" then -- 6020
			self.hp = 1 -- 6021
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 6022
		else -- 6022
			self:gateFailed() -- 6024
		end -- 6024
	end -- 6024
end -- 5982
function Play.prototype.blockedByCover(self, enemy, p) -- 6030
	local b = self:coverAt(p) -- 6031
	if b == nil then -- 6032
		return nil -- 6033
	end -- 6033
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 6035
end -- 6030
function Play.prototype.gateFailed(self) -- 6039
	local ____temp_186 -- 6040
	if self.room.story == nil then -- 6040
		____temp_186 = nil -- 6040
	else -- 6040
		____temp_186 = self.room.story.gate -- 6040
	end -- 6040
	local g = ____temp_186 -- 6040
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 6041
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 6042
	self.gateTick = 0 -- 6043
	self.gateSpawned = 0 -- 6044
	self.enemies = {} -- 6045
	self.gateFailCount = self.gateFailCount + 1 -- 6046
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 6048
	self.player.y = 0 -- 6049
	self.player.vy = 0 -- 6050
	self.player.depth = 0 -- 6051
	self.player.depthSpeed = 0 -- 6052
	self.player.onGround = true -- 6053
	self.player.crouch = false -- 6054
	self.player.h = SOLDIER_H -- 6055
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 6056
	self.partner.y = 0 -- 6057
	self.partner.vy = 0 -- 6058
	self.partner.depth = 0 -- 6059
	self.partner.depthSpeed = 0 -- 6060
	self.partner.onGround = true -- 6061
	self.cam.x = self.player.x -- 6062
	self.phase = "gate-idle" -- 6063
	self.phaseTick = 0 -- 6064
	self.coverHug = false -- 6065
	self.coverBlocking = false -- 6066
	self.coverEntity = "" -- 6067
	self.gateNeedConfirm = true -- 6068
	self.gateRestartArmed = false -- 6069
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 6070
end -- 6039
function Play.prototype.finishOutsideCart(self) -- 6074
	self.redCartMemoryT = 30 -- 6075
	if self.run.story ~= nil then -- 6076
		self.run.story.segments.outside_cart = true -- 6077
		self.run.story.segments.outside_memory = true -- 6078
	end -- 6078
	self.sessionDirty = true -- 6080
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 6081
end -- 6074
function Play.prototype.stepInteract(self, dt, input) -- 6084
	local p = self.player -- 6085
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 6086
	local calmUsed = self.calmConsumed -- 6087
	self.calmConsumed = false -- 6088
	local calming = self.escort.state == "calming" -- 6090
	self.focusCart = false -- 6091
	if self.room.key == "outside" then -- 6092
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 6093
	end -- 6093
	if not calmUsed and not calming then -- 6096
		self:stepCart(dt, input) -- 6097
	end -- 6097
	if calmUsed then -- 6101
		self:flashSet("安抚 · 敲两下", 0.8) -- 6102
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 6103
		if self.knockT > 0 then -- 6106
			self.knocks = self.knocks + 1 -- 6107
		else -- 6107
			self.knocks = 1 -- 6109
		end -- 6109
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 6111
		self.knockT = 1.2 -- 6112
		if self.knocks >= 2 then -- 6113
			self:flashSet("敲两下", 0.8) -- 6114
			self.knocks = 0 -- 6115
		else -- 6115
			self:flashSet("敲一下", 0.5) -- 6117
		end -- 6117
	elseif self.knockT > 0 then -- 6119
		self.knockT = self.knockT - dt -- 6120
		if self.knockT <= 0 then -- 6121
			self.knocks = 0 -- 6122
		end -- 6122
	end -- 6122
	local i = 0 -- 6127
	do -- 6127
		i = 0 -- 6128
		while i < #self.room.marks do -- 6128
			do -- 6128
				local m = self.room.marks[i + 1] -- 6129
				if m.kind ~= 0 then -- 6130
					goto __continue1065 -- 6131
				end -- 6131
				local subjects = {self.partner, self.player} -- 6133
				local k = 0 -- 6134
				do -- 6134
					k = 0 -- 6135
					while k < #subjects do -- 6135
						do -- 6135
							local s = subjects[k + 1] -- 6136
							if not s.alive then -- 6137
								goto __continue1068 -- 6138
							end -- 6138
							local dx = s.x - m.x -- 6140
							local dy = s.y - m.y -- 6141
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 6142
								self.checkpoint = m.x -- 6143
								self.checkpointCartAxle = self.cartAxle -- 6144
								if self.isCampaign then -- 6146
									self:captureCheckpoint(m.x) -- 6147
								end -- 6147
								if self.room.cart.bodyW > 0 then -- 6149
									if self.cartDocked then -- 6150
										self:flashSet("检查点 · 车已落窝", 1) -- 6151
									else -- 6151
										self:flashSet("检查点 · 车还没到位", 1) -- 6153
									end -- 6153
								else -- 6153
									self:flashSet("检查点", 1) -- 6156
								end -- 6156
							end -- 6156
						end -- 6156
						::__continue1068:: -- 6156
						k = k + 1 -- 6135
					end -- 6135
				end -- 6135
			end -- 6135
			::__continue1065:: -- 6135
			i = i + 1 -- 6128
		end -- 6128
	end -- 6128
	self:checkCarryGate() -- 6162
end -- 6084
function Play.prototype.bottleAimHeld(self, input) -- 6165
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 6166
end -- 6165
function Play.prototype.cancelBottleAim(self, input) -- 6170
	self.aimHold = 0 -- 6171
	self.bottleAimX = -1 -- 6172
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 6173
end -- 6170
function Play.prototype.bottleOnShelf(self) -- 6176
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 6177
end -- 6176
function Play.prototype.canPickUpBottle(self) -- 6180
	local bottle = self.room.bottle -- 6181
	if bottle == nil or not self:bottleOnShelf() then -- 6182
		return false -- 6182
	end -- 6182
	local dx = self.player.x - bottle.x -- 6183
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 6184
	local dz = self.player.depth -- 6185
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 6186
end -- 6180
function Play.prototype.stepVillage(self, dt, input) -- 6190
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 6191
		return -- 6192
	end -- 6192
	local p = self.player -- 6194
	local scav = self.room.scavenger -- 6195
	if input.interact.pressed and self:canPickUpBottle() then -- 6198
		self.hasBottle = true -- 6199
		self:flashSet("拾起瓶子", 0.8) -- 6200
	end -- 6200
	if self.hasBottle then -- 6204
		local kbmMouseAim = input:isKbmMode() and input.inside -- 6205
		local rawAimHeld = self:bottleAimHeld(input) -- 6206
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 6207
		if input.bottleCanceled then -- 6208
			self:cancelBottleAim(input) -- 6209
		elseif self.bottleAimCancelLatch then -- 6210
			self.bottleAimCancelLatch = rawAimHeld -- 6211
		elseif rawAimHeld then -- 6212
			self.aimHold = self.aimHold + dt -- 6213
			if self.aimHold > 1.2 then -- 6214
				self.aimHold = 1.2 -- 6215
			end -- 6215
			local cached = self:bottleEnd() -- 6219
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 6220
				local bx = self.room.basinX -- 6222
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 6223
				if dBasin <= 38 then -- 6224
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 6225
				end -- 6225
			end -- 6225
			self.bottleAimX = cached.x -- 6228
			self.bottleAimY = cached.y -- 6229
			self.bottleAimDepth = cached.depth -- 6230
			self.bottleAimHitBasin = cached.hitBasin -- 6231
		else -- 6231
			if rawAimReleased then -- 6233
				if self.aimHold < 0.12 then -- 6234
					self:flashSet( -- 6235
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 6236
						0.9 -- 6239
					) -- 6239
				else -- 6239
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 6242
					self:throwBottle(____end) -- 6245
				end -- 6245
			end -- 6245
			self:cancelBottleAim() -- 6248
		end -- 6248
	else -- 6248
		self.aimHold = 0 -- 6251
		self.bottleAimX = -1 -- 6252
		self.bottleAimCancelLatch = false -- 6253
	end -- 6253
	local fly = self.bottleFly -- 6258
	if fly ~= nil then -- 6259
		fly.t = fly.t + dt -- 6260
		fly.x = fly.x0 + fly.vx * fly.t -- 6261
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 6262
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 6263
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 6264
			self:landBottle(fly) -- 6265
		end -- 6265
	end -- 6265
	if self.bottleLandT > 0 then -- 6268
		self.bottleLandT = self.bottleLandT - dt -- 6269
	end -- 6269
	if scav ~= nil then -- 6272
		self:stepScav(dt, scav) -- 6273
	end -- 6273
	local line = self.room.passLine -- 6276
	if line ~= nil and not self.passed and p.x >= line then -- 6277
		self.passed = true -- 6278
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 6279
	end -- 6279
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 6282
	if underTable then -- 6283
		self.footHintT = self.footHintT - 1 -- 6284
		if self.footHintT <= 0 then -- 6285
			self.footHintT = 90 -- 6286
			local sdx = self.scavX - p.x -- 6287
			local sdz = self.scavDepth - p.depth -- 6288
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 6289
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 6290
			local heard = self.scavState == "chase" or near and not walkingAway -- 6291
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 6292
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 6293
		end -- 6293
	else -- 6293
		self.footHintT = 0 -- 6296
	end -- 6296
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 6299
		self.ditchHinted = true -- 6300
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 6301
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 6302
	end -- 6302
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 6305
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 6307
		self:requestRoom("forest", "蹲下钻过暗渠") -- 6308
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 6309
	end -- 6309
end -- 6190
function Play.prototype.bottleEnd(self) -- 6314
	if self.bottleMapper ~= nil then -- 6315
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 6316
		hit.x = math.max( -- 6317
			self.room.minX + 12, -- 6317
			math.min(self.room.maxX - 12, hit.x) -- 6317
		) -- 6317
		return hit -- 6318
	end -- 6318
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6320
	local clampedX = math.max( -- 6323
		self.room.minX + 12, -- 6323
		math.min(self.room.maxX - 12, aim.x) -- 6323
	) -- 6323
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 6324
	return {x = clampedX, y = g, depth = 0} -- 6325
end -- 6314
function Play.prototype.throwBottle(self, ____end) -- 6329
	local tx = ____end.x -- 6330
	local ty = ____end.y -- 6331
	local p = self.player -- 6332
	local dir = tx >= p.x and 1 or -1 -- 6334
	p.facing = dir -- 6335
	local x0 = p.x + dir * 10 -- 6336
	local y0 = p.y + p.h * 0.7 -- 6337
	self.bottleTargetX = tx -- 6338
	self.bottleTargetY = ty -- 6339
	self.bottleSurfaceY = ty -- 6340
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 6341
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 6342
	self.bottleFly = { -- 6343
		x = x0, -- 6343
		y = y0, -- 6343
		x0 = x0, -- 6343
		y0 = y0, -- 6343
		vx = vx, -- 6343
		vy = vy, -- 6343
		t = 0, -- 6343
		startDepth = p.depth, -- 6343
		target = ____end -- 6343
	} -- 6343
	self.hasBottle = false -- 6344
	self:flashSet("投出", 0.4) -- 6345
	self:emit( -- 6346
		"bottleThrown", -- 6346
		{ -- 6346
			fromX = x0, -- 6347
			fromY = y0, -- 6348
			targetX = tx, -- 6349
			targetY = ty, -- 6350
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 6351
		} -- 6351
	) -- 6351
end -- 6329
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 6356
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 6357
		return "soft" -- 6358
	end -- 6358
	local ____hitBasin_187 = hitBasin -- 6360
	if ____hitBasin_187 == nil then -- 6360
		____hitBasin_187 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 6360
	end -- 6360
	if ____hitBasin_187 then -- 6360
		return "iron" -- 6361
	end -- 6361
	return "brick" -- 6363
end -- 6356
function Play.prototype.landBottle(self, fly) -- 6367
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 6368
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 6369
	local s = self.room.scavenger -- 6370
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 6371
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 6372
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 6373
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 6374
	self.bottleFly = nil -- 6375
	self.bottleTargetX = -1 -- 6376
	self.bottleTargetY = 0 -- 6377
	self.bottleSurfaceY = -1 -- 6378
	self.bottleLandX = x -- 6379
	self.bottleLandY = y -- 6380
	self.bottleLandDepth = fly.target.depth -- 6381
	self.bottleLandSurface = surface -- 6382
	self.bottleLandT = 0.9 -- 6383
	self:emit("bottleLanded", { -- 6384
		x = x, -- 6385
		y = y, -- 6386
		surface = surface, -- 6387
		heard = heard, -- 6388
		resonance = surface == "iron", -- 6389
		stallTicks = heard and stallTicks or 0, -- 6390
		scavState = self.scavState -- 6391
	}) -- 6391
	self:hearBottle(x, surface, fly.target.depth) -- 6393
end -- 6367
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 6397
	if surface == nil then -- 6397
		surface = "brick" -- 6397
	end -- 6397
	if landDepth == nil then -- 6397
		landDepth = SCAVENGER_DEPTH -- 6397
	end -- 6397
	local s = self.room.scavenger -- 6398
	if s == nil then -- 6399
		return -- 6400
	end -- 6400
	if surface == "soft" then -- 6402
		self:flashSet("落在软土 · 没出声", 0.8) -- 6403
		return -- 6404
	end -- 6404
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 6406
	if math.abs(x - self.scavX) > effRange then -- 6407
		self:flashSet("落地 · 他没听见", 0.6) -- 6408
		return -- 6409
	end -- 6409
	self.scavChase = false -- 6412
	self.scavSee = 0 -- 6413
	self.scavState = "turn" -- 6414
	self.scavT = s.hearTicks -- 6415
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 6416
	local road = self.room.depth -- 6418
	local minD = road ~= nil and road.min + 12 or -40 -- 6419
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 6420
	self.scavTargetDepth = surface == "iron" and math.max( -- 6421
		minD, -- 6422
		math.min(maxD, 14) -- 6422
	) or math.max( -- 6423
		minD, -- 6423
		math.min(maxD, landDepth) -- 6423
	) -- 6423
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 6424
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 6425
end -- 6397
function Play.prototype.stepScav(self, dt, s) -- 6429
	if self.scavState == "chase" then -- 6431
		return -- 6432
	end -- 6432
	if self.scavState == "turn" then -- 6434
		self.scavT = self.scavT - 1 -- 6435
		if self.scavT <= 0 then -- 6436
			self.scavState = "walk" -- 6437
		end -- 6437
		return -- 6439
	end -- 6439
	if self.scavState == "walk" then -- 6441
		local moved = self:moveNpcOnPlane( -- 6442
			self.scavX, -- 6442
			self.scavDepth, -- 6442
			self.scavTargetX, -- 6442
			self.scavTargetDepth, -- 6442
			s.approachSpeed, -- 6442
			dt, -- 6442
			14, -- 6442
			9, -- 6442
			s.h -- 6442
		) -- 6442
		self.scavX = moved.x -- 6443
		self.scavDepth = moved.depth -- 6444
		if moved.arrived then -- 6445
			self.scavState = "stall" -- 6446
			self.scavT = s.stallTicks + self.scavStallBonus -- 6447
			self.scavStallBonus = 0 -- 6448
			return -- 6449
		end -- 6449
		return -- 6451
	end -- 6451
	if self.scavState == "stall" then -- 6453
		self.scavT = self.scavT - 1 -- 6454
		if self.scavT <= 0 then -- 6455
			self.scavState = "back" -- 6456
		end -- 6456
		return -- 6458
	end -- 6458
	if self.scavState == "back" then -- 6460
		local homeX = math.max( -- 6461
			s.x0, -- 6461
			math.min(s.x1, self.scavX) -- 6461
		) -- 6461
		local moved = self:moveNpcOnPlane( -- 6462
			self.scavX, -- 6462
			self.scavDepth, -- 6462
			homeX, -- 6462
			SCAVENGER_DEPTH, -- 6462
			s.approachSpeed, -- 6462
			dt, -- 6462
			14, -- 6462
			9, -- 6462
			s.h -- 6462
		) -- 6462
		self.scavX = moved.x -- 6463
		self.scavDepth = moved.depth -- 6464
		if moved.arrived then -- 6465
			self.scavDepth = SCAVENGER_DEPTH -- 6466
			self.scavState = "patrol" -- 6467
			return -- 6468
		end -- 6468
		return -- 6470
	end -- 6470
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 6472
	if self.scavX >= s.x1 then -- 6473
		self.scavX = s.x1 -- 6474
		self.scavDir = -1 -- 6475
	elseif self.scavX <= s.x0 then -- 6476
		self.scavX = s.x0 -- 6477
		self.scavDir = 1 -- 6478
	end -- 6478
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 6480
	if math.abs(depthBack) > 0.5 then -- 6481
		local maxD = s.patrolSpeed * 0.6 * dt -- 6482
		self.scavDepth = self.scavDepth + math.max( -- 6483
			-maxD, -- 6483
			math.min(maxD, depthBack) -- 6483
		) -- 6483
	end -- 6483
end -- 6429
function Play.prototype.stepCart(self, dt, input) -- 6491
	local p = self.player -- 6492
	local c = self.room.cart -- 6493
	if self.gripping then -- 6495
		if not input.interact.held then -- 6496
			self.gripping = false -- 6497
			self:flashSet("松开车把", 0.4) -- 6498
			return -- 6499
		end -- 6499
	else -- 6499
		if not input.interact.pressed then -- 6502
			return -- 6503
		end -- 6503
		if not self:cartHandleInReach(p) then -- 6505
			return -- 6506
		end -- 6506
		local track = c.depth or 0 -- 6508
		if self:limitDepth(p, track) ~= track then -- 6509
			return -- 6510
		end -- 6510
		p.depth = track -- 6512
		p.depthSpeed = 0 -- 6513
		self.gripping = true -- 6514
		self:flashSet("握住车把", 0.4) -- 6515
		return -- 6516
	end -- 6516
	if self.cartDocked then -- 6519
		return -- 6520
	end -- 6520
	local dir = input.moveX -- 6522
	if dir == 0 then -- 6523
		return -- 6524
	end -- 6524
	local lo = math.min(c.startX, c.endX) -- 6526
	local hi = math.max(c.startX, c.endX) -- 6527
	local next = self.cartAxle + dir * CART_SPEED * dt -- 6528
	if next < lo then -- 6529
		next = lo -- 6530
	end -- 6530
	if next > hi then -- 6532
		next = hi -- 6533
	end -- 6533
	local delta = next - self.cartAxle -- 6535
	if delta == 0 then -- 6536
		return -- 6537
	end -- 6537
	self.cartAxle = next -- 6539
	p.x = p.x + delta -- 6540
	p.facing = dir > 0 and 1 or -1 -- 6541
	self:slideX(p, 0) -- 6542
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 6543
		self.gripping = false -- 6544
		self:flashSet("跟不上了，脱手", 0.6) -- 6545
		return -- 6546
	end -- 6546
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 6548
		self.cartDocked = true -- 6549
		self.gripping = false -- 6550
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 6551
		self:flashSet("车轮落窝", 1.2) -- 6552
		if self.room.key == "outside" then -- 6553
			self:finishOutsideCart() -- 6554
		end -- 6554
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 6556
		self:flashSet("车轮回到起点", 0.5) -- 6557
	end -- 6557
end -- 6491
function Play.prototype.requestRoom(self, key, reason) -- 6565
	if self.wantRoom ~= "" then -- 6568
		return -- 6569
	end -- 6569
	self.wantRoom = key -- 6571
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 6572
end -- 6565
function Play.prototype.checkCarryGate(self) -- 6579
	if self.room.key == "checkpoint" then -- 6580
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 6581
			self.carryCartAxle = self.cartAxle -- 6582
			self.carryCartDocked = self.cartDocked -- 6583
			self:requestRoom("gate", "检查站出口") -- 6584
			self:flashSet("出检查站 · 城门", 1.2) -- 6585
		end -- 6585
		return -- 6587
	end -- 6587
	if self.room.key == "outside" then -- 6589
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 6591
			self.checkpoint = 380 -- 6592
			self.checkpointCartAxle = self.cartAxle -- 6593
			self:flashSet("检查点 · 车已落窝", 1) -- 6594
		end -- 6594
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 6598
			self.carryCartAxle = self.cartAxle -- 6599
			self.carryCartDocked = self.cartDocked -- 6600
			self:requestRoom("village", "墙根走完") -- 6601
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6602
		end -- 6602
	end -- 6602
end -- 6579
function Play.prototype.aimAt(self, wx, wy) -- 6609
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6610
	self.aimX = s.x -- 6611
	self.aimY = s.y -- 6612
end -- 6609
function Play.prototype.shoot(self, a) -- 6615
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 6616
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6617
		return -- 6618
	end -- 6618
	local ox = a.x + a.facing * 8 -- 6620
	local muzzleY = a.y + a.h * 0.72 -- 6621
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6622
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6624
	local dx = aim.x - ox -- 6627
	local dy = aim.y - oy -- 6628
	local len = math.sqrt(dx * dx + dy * dy) -- 6629
	if len < 0.001 then -- 6630
		dx = a.facing -- 6631
		dy = 0 -- 6632
	else -- 6632
		dx = dx / len -- 6634
		dy = dy / len -- 6635
	end -- 6635
	if dx ~= 0 then -- 6637
		a.facing = dx > 0 and 1 or -1 -- 6638
	end -- 6638
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6641
	local hitEnemy = self:raycastEnemies(ray) -- 6642
	local tEnemy = hitEnemy.t -- 6643
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6644
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6645
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6646
	local tWall = solid.t -- 6647
	local rawEffect = self:consumeReloadEffect() -- 6649
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6650
	local reloadEffect = rawEffect -- 6651
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6653
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6654
	self.trace = { -- 6656
		x0 = ox, -- 6656
		y0 = oy, -- 6656
		x1 = ox + dx * t, -- 6656
		y1 = oy + dy * t, -- 6656
		hit = hit -- 6656
	} -- 6656
	self.traceT = 0.12 -- 6657
	self:applyFireDanger(ox) -- 6658
	local killed = false -- 6659
	if hit then -- 6660
		local i = hitEnemy.index -- 6661
		local e = self.enemies[i + 1] -- 6662
		local impactY = oy + dy * tEnemy -- 6663
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6664
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6665
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6666
			local pushRank = self:talentRank("push_force") -- 6667
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6668
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6669
			e.hitT = 0.3 -- 6670
			if reloadEffect == "push" then -- 6671
				local kb = 46 + 24 * pushRank -- 6672
				e.x = math.max( -- 6673
					self.room.minX + 20, -- 6673
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6673
				) -- 6673
				if pushRank > 0 then -- 6674
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6675
				end -- 6675
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6677
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6678
			else -- 6678
				self:flashSet( -- 6680
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6680
					0.8 -- 6680
				) -- 6680
			end -- 6680
			self:emit("shotResolved", { -- 6682
				hit = true, -- 6683
				enemyIndex = i, -- 6683
				enemyX = e.x, -- 6683
				aimX = aim.x, -- 6683
				aimY = aim.y, -- 6683
				impactX = ox + dx * t, -- 6684
				impactY = oy + dy * t, -- 6684
				shield = true -- 6684
			}) -- 6684
			self:beginReload() -- 6686
			return -- 6687
		end -- 6687
		e.alive = false -- 6689
		e.hitT = 0.4 -- 6690
		killed = true -- 6691
		self:flashSet("命中", 0.6) -- 6692
		self:dropFor(e) -- 6693
		local lpRank = self:talentRank("lantern_pierce") -- 6694
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6695
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6696
			self:blindNearby(e, blindRadius, i) -- 6697
		end -- 6697
		if reloadEffect == "push" then -- 6699
			local pushRank = self:talentRank("push_force") -- 6700
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6701
			if pushRank > 0 then -- 6702
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6703
			end -- 6703
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6705
		elseif reloadEffect == "echo" then -- 6706
			local echoRank = self:talentRank("echo_wide") -- 6707
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6708
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6709
		elseif reloadEffect == "light" then -- 6710
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6711
		end -- 6711
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6713
		self:damageProp(solid.box, 1) -- 6714
	else -- 6714
		self:flashSet("打空", 0.35) -- 6716
	end -- 6716
	if self.isCampaign or self:isCityExplore() then -- 6718
		self:beginReload() -- 6719
	end -- 6719
	self:emit("shotResolved", { -- 6721
		hit = hit, -- 6722
		enemyIndex = hit and hitEnemy.index or -1, -- 6723
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6724
		aimX = aim.x, -- 6725
		aimY = aim.y, -- 6726
		impactX = ox + dx * t, -- 6727
		impactY = oy + dy * t -- 6728
	}) -- 6728
end -- 6615
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6733
	local i = 0 -- 6734
	do -- 6734
		i = 0 -- 6735
		while i < #self.enemies do -- 6735
			do -- 6735
				if i == skipIndex then -- 6736
					goto __continue1175 -- 6737
				end -- 6737
				local e = self.enemies[i + 1] -- 6739
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6740
					goto __continue1175 -- 6741
				end -- 6741
				e.warnT = 0 -- 6743
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6744
				local pushDir = e.x >= center.x and 1 or -1 -- 6745
				e.x = math.max( -- 6746
					self.room.minX + 20, -- 6746
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6746
				) -- 6746
			end -- 6746
			::__continue1175:: -- 6746
			i = i + 1 -- 6735
		end -- 6735
	end -- 6735
end -- 6733
function Play.prototype.applyFireDanger(self, shotX) -- 6751
	local ____temp_193 = self.isCampaign and self.run.joined -- 6752
	if ____temp_193 then -- 6752
		local ____opt_188 = self.room.campaign -- 6753
		local ____temp_192 = (____opt_188 and ____opt_188.chapter) == "S" -- 6753
		if not ____temp_192 then -- 6753
			local ____opt_190 = self.room.campaign -- 6753
			____temp_192 = (____opt_190 and ____opt_190.chapter) == "C" -- 6753
		end -- 6753
		____temp_193 = ____temp_192 -- 6752
	end -- 6752
	local isStorySc = ____temp_193 or self:isCityExplore() and self.run.joined -- 6752
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6755
		return -- 6756
	end -- 6756
	local dangerX = shotX -- 6758
	local best = -1 -- 6759
	local bestD = 1000000000 -- 6760
	local i = 0 -- 6761
	do -- 6761
		i = 0 -- 6762
		while i < #self.enemies do -- 6762
			do -- 6762
				local e = self.enemies[i + 1] -- 6763
				if not e.alive then -- 6764
					goto __continue1181 -- 6765
				end -- 6765
				local d = math.abs(e.x - self.partner.x) -- 6767
				if d < bestD then -- 6768
					bestD = d -- 6769
					best = i -- 6770
				end -- 6770
			end -- 6770
			::__continue1181:: -- 6770
			i = i + 1 -- 6762
		end -- 6762
	end -- 6762
	if best >= 0 then -- 6773
		dangerX = self.enemies[best + 1].x -- 6774
	end -- 6774
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6777
		return -- 6778
	end -- 6778
	local exposed = self:childExposed(dangerX) -- 6780
	local before = self.escort.fear -- 6781
	local dangerId = self.nextDangerId -- 6782
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6783
	self.nextDangerId = self.nextDangerId + 1 -- 6784
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6785
	if after > before then -- 6786
		self:flashSet( -- 6787
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6787
			1 -- 6787
		) -- 6787
	elseif not exposed then -- 6788
		self:flashSet("枪声没够到她", 0.5) -- 6789
	end -- 6789
end -- 6751
function Play.prototype.childExposed(self, dangerX) -- 6794
	local c = self.partner -- 6795
	if not c.alive then -- 6796
		return false -- 6797
	end -- 6797
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6799
		self.boxes, -- 6800
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6800
	) then -- 6800
		return false -- 6801
	end -- 6801
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6803
		return false -- 6804
	end -- 6804
	local toDanger = dangerX - c.x -- 6806
	local toPlayer = self.player.x - c.x -- 6807
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6808
		return false -- 6810
	end -- 6810
	return true -- 6812
end -- 6794
function Play.prototype.raycastEnemies(self, ray) -- 6816
	local best = -1 -- 6817
	local bestI = -1 -- 6818
	do -- 6818
		local i = 0 -- 6819
		while i < #self.enemies do -- 6819
			do -- 6819
				local e = self.enemies[i + 1] -- 6820
				if not e.alive then -- 6821
					goto __continue1196 -- 6822
				end -- 6822
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6824
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6825
				if t >= 0 and (best < 0 or t < best) then -- 6826
					best = t -- 6827
					bestI = i -- 6828
				end -- 6828
			end -- 6828
			::__continue1196:: -- 6828
			i = i + 1 -- 6819
		end -- 6819
	end -- 6819
	return {t = best, index = bestI} -- 6831
end -- 6816
function Play.prototype.raycastWorld(self, ray) -- 6834
	return self:raycastSolid(ray).t -- 6835
end -- 6834
function Play.prototype.raycastSolid(self, ray) -- 6839
	local best = -1 -- 6840
	local bestBox = nil -- 6841
	for ____, box in ipairs(self.boxes) do -- 6842
		do -- 6842
			if box.broken == true or box.hidden == true then -- 6843
				goto __continue1201 -- 6844
			end -- 6844
			local t = hitBox(ray, box) -- 6849
			if t > 2 and (best < 0 or t < best) then -- 6851
				best = t -- 6852
				bestBox = box -- 6853
			end -- 6853
		end -- 6853
		::__continue1201:: -- 6853
	end -- 6853
	if ray.dy < 0 then -- 6856
		local t = -ray.y / ray.dy -- 6857
		if t >= 0 and (best < 0 or t < best) then -- 6858
			best = t -- 6859
			bestBox = nil -- 6860
		end -- 6860
	end -- 6860
	return {t = best, box = bestBox} -- 6863
end -- 6839
function Play.prototype.dropFor(self, e) -- 6867
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 6868
		return -- 6869
	end -- 6869
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6871
		return -- 6872
	end -- 6872
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6874
	local ____self_pickups_194 = self.pickups -- 6875
	____self_pickups_194[#____self_pickups_194 + 1] = { -- 6875
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6876
		kind = e.drop, -- 6876
		x = e.x, -- 6876
		y = e.y, -- 6876
		depth = e.depth, -- 6877
		label = label .. " ×1" -- 6877
	} -- 6877
	self:log("掉落 " .. label) -- 6879
end -- 6867
function Play.prototype.damageProp(self, b, amount) -- 6883
	if b.breakable == nil or b.broken == true then -- 6884
		return -- 6885
	end -- 6885
	local ____b_breakable_195, ____hp_196 = b.breakable, "hp" -- 6887
	____b_breakable_195[____hp_196] = ____b_breakable_195[____hp_196] - amount -- 6887
	if b.breakable.hp > 0 then -- 6888
		if b.id ~= nil then -- 6889
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6890
			state.hp = b.breakable.hp -- 6891
			self.run.props[b.id] = state -- 6892
		end -- 6892
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6894
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6895
		return -- 6896
	end -- 6896
	b.broken = true -- 6898
	for ____, other in ipairs(self.boxes) do -- 6899
		if other.id ~= nil and other.id == b.id then -- 6900
			other.broken = true -- 6901
		end -- 6901
	end -- 6901
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6904
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6905
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6906
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6907
end -- 6883
function Play.prototype.slideDepth(self, a, distance) -- 6911
	a.depth = self:limitDepth(a, a.depth + distance) -- 6912
end -- 6911
function Play.prototype.limitDepth(self, a, target) -- 6915
	local road = self.room.depth -- 6916
	if road == nil or target == a.depth then -- 6917
		return a.depth -- 6918
	end -- 6918
	local next = math.max( -- 6920
		road.min, -- 6920
		math.min(road.max, target) -- 6920
	) -- 6920
	local half = a.w / 2 -- 6921
	for ____, b in ipairs(self.boxes) do -- 6922
		do -- 6922
			local footprint = b.depth -- 6923
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6924
				goto __continue1220 -- 6928
			end -- 6928
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6930
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6931
			if a.depth <= front and next > front then -- 6932
				next = front -- 6933
			elseif a.depth >= back and next < back then -- 6934
				next = back -- 6935
			end -- 6935
		end -- 6935
		::__continue1220:: -- 6935
	end -- 6935
	return next -- 6938
end -- 6915
function Play.prototype.cartLatchBounds(self) -- 6942
	if self.room.key ~= "outside" or self.cartDocked then -- 6943
		return nil -- 6943
	end -- 6943
	local arch = self.room.arch -- 6944
	local halfWidth = self.room.cart.bodyW / 2 -- 6945
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6946
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6947
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6948
end -- 6942
function Play.prototype.slideX(self, a, dx) -- 6952
	local nx = a.x + dx -- 6953
	local half = a.w / 2 -- 6954
	local room = self.room -- 6955
	nx = math.max( -- 6956
		room.minX + half, -- 6956
		math.min(room.maxX - half, nx) -- 6956
	) -- 6956
	local i = 0 -- 6957
	do -- 6957
		i = 0 -- 6958
		while i < #self.boxes do -- 6958
			do -- 6958
				local b = self.boxes[i + 1] -- 6959
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6960
					goto __continue1229 -- 6961
				end -- 6961
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6963
					goto __continue1229 -- 6964
				end -- 6964
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6966
					goto __continue1229 -- 6967
				end -- 6967
				if nx + half > b.x0 and nx - half < b.x1 then -- 6969
					if a.x <= b.x0 then -- 6970
						nx = b.x0 - half -- 6971
					elseif a.x >= b.x1 then -- 6972
						nx = b.x1 + half -- 6973
					else -- 6973
						local canEscapeLeft = b.x0 - half >= room.minX -- 6975
						local canEscapeRight = b.x1 + half <= room.maxX -- 6976
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 6977
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6978
						if not movingOut then -- 6979
							nx = a.x -- 6980
						end -- 6980
					end -- 6980
				end -- 6980
			end -- 6980
			::__continue1229:: -- 6980
			i = i + 1 -- 6958
		end -- 6958
	end -- 6958
	local latch = self:cartLatchBounds() -- 6985
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6986
		if a.x <= latch.x then -- 6989
			nx = latch.x - half -- 6990
		elseif a.x >= latch.x + latch.width then -- 6991
			nx = latch.x + latch.width + half -- 6992
		else -- 6992
			local canEscapeLeft = latch.x - half >= room.minX -- 6994
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 6995
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 6996
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6997
			if not movingOut then -- 6998
				nx = a.x -- 6999
			end -- 6999
		end -- 6999
	end -- 6999
	a.x = nx -- 7003
end -- 6952
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 7007
	local gMul = 1 -- 7008
	if usePlayerFeel == true then -- 7009
		if self.jumpCutActive and a.vy > 80 then -- 7010
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 7012
		end -- 7012
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 7014
			gMul = 0.8 -- 7015
		elseif not a.onGround and a.vy < -55 then -- 7016
			gMul = 1.24 -- 7017
		end -- 7017
	end -- 7017
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 7020
	if a.vy < -900 then -- 7021
		a.vy = -900 -- 7022
	end -- 7022
	local ny = a.y + a.vy * dt -- 7024
	local half = a.w / 2 -- 7025
	if a.vy <= 0 then -- 7026
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 7028
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 7029
		local ground = self:groundAt( -- 7030
			a.x, -- 7030
			a.y + 0.5 + reach, -- 7030
			half, -- 7030
			a.depth, -- 7030
			crouchRise -- 7030
		) -- 7030
		if ny <= ground then -- 7031
			ny = ground -- 7032
			a.vy = 0 -- 7033
			a.onGround = true -- 7034
		else -- 7034
			a.onGround = false -- 7036
		end -- 7036
	else -- 7036
		a.onGround = false -- 7039
		local i = 0 -- 7040
		do -- 7040
			i = 0 -- 7041
			while i < #self.boxes do -- 7041
				do -- 7041
					local b = self.boxes[i + 1] -- 7042
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 7043
						goto __continue1254 -- 7044
					end -- 7044
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 7046
						goto __continue1254 -- 7047
					end -- 7047
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 7049
						goto __continue1254 -- 7050
					end -- 7050
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 7052
						ny = b.y0 - a.h -- 7053
						a.vy = 0 -- 7054
					end -- 7054
				end -- 7054
				::__continue1254:: -- 7054
				i = i + 1 -- 7041
			end -- 7041
		end -- 7041
	end -- 7041
	a.y = ny -- 7058
end -- 7007
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 7062
	if depth == nil then -- 7062
		depth = 0 -- 7062
	end -- 7062
	if crouchRise == nil then -- 7062
		crouchRise = 0 -- 7062
	end -- 7062
	local g = -9999 -- 7063
	local i = 0 -- 7064
	do -- 7064
		i = 0 -- 7065
		while i < #self.floors do -- 7065
			local f = self.floors[i + 1] -- 7066
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 7067
				g = f.y1 -- 7069
			end -- 7069
			i = i + 1 -- 7065
		end -- 7065
	end -- 7065
	do -- 7065
		i = 0 -- 7072
		while i < #self.boxes do -- 7072
			do -- 7072
				local b = self.boxes[i + 1] -- 7073
				if b.broken == true or b.hidden == true or b.soft == true then -- 7074
					goto __continue1264 -- 7075
				end -- 7075
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 7077
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 7078
					g = b.y1 -- 7080
				end -- 7080
			end -- 7080
			::__continue1264:: -- 7080
			i = i + 1 -- 7072
		end -- 7072
	end -- 7072
	return g -- 7083
end -- 7062
function Play.prototype.updateCamera(self, dt) -- 7086
	local p = self.player -- 7087
	local tx = p.x + p.facing * 30 -- 7088
	local ty = p.y + CAM_LOOK_UP -- 7089
	local k = math.min(1, CAM_FOLLOW * dt) -- 7090
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 7091
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 7092
end -- 7086
function Play.prototype.clampCamera(self, w, h) -- 7096
	local room = self.room -- 7097
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 7098
	local spanX = room.maxX - room.minX -- 7099
	if spanX <= halfW * 2 then -- 7100
		self.cam.x = (room.minX + room.maxX) / 2 -- 7101
	else -- 7101
		self.cam.x = math.max( -- 7103
			room.minX + halfW, -- 7103
			math.min(room.maxX - halfW, self.cam.x) -- 7103
		) -- 7103
	end -- 7103
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 7106
	local spanY = room.height -- 7107
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 7108
	if spanY <= halfH * 2 then -- 7109
		self.cam.y = camY -- 7110
	else -- 7110
		self.cam.y = math.max( -- 7112
			camY, -- 7112
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 7112
		) -- 7112
	end -- 7112
end -- 7096
function Play.prototype.flashSet(self, text, t) -- 7116
	self.flash = text -- 7117
	self.flashT = t -- 7118
end -- 7116
function Play.prototype.statusText(self) -- 7122
	local p = self.player -- 7123
	local parts = {} -- 7124
	local who = self.childMode and "小满" or "周戍" -- 7125
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 7126
	if self.room.key == "prologue" then -- 7128
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7129
		if self.phase == "prologue-wake" then -- 7130
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 7131
		elseif self.phase == "prologue-shadow" then -- 7132
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 7133
		elseif self.phase == "prologue-escape" then -- 7134
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 7135
		elseif self.phase == "prologue-hide" then -- 7136
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 7137
		elseif self.phase == "prologue-wait" then -- 7138
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 7139
		elseif self.phase == "prologue-give" then -- 7140
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 7141
		else -- 7141
			parts[#parts + 1] = "跟随" -- 7143
		end -- 7143
		if self.paused then -- 7145
			parts[#parts + 1] = "已暂停" -- 7146
		end -- 7146
		return table.concat(parts, " · ") -- 7148
	end -- 7148
	if self.room.key == "street" then -- 7150
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7151
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7152
		if self.paused then -- 7153
			parts[#parts + 1] = "已暂停" -- 7154
		end -- 7154
		return table.concat(parts, " · ") -- 7156
	end -- 7156
	if self.room.key == "gate" then -- 7158
		local ____temp_197 -- 7159
		if self.room.story == nil then -- 7159
			____temp_197 = nil -- 7159
		else -- 7159
			____temp_197 = self.room.story.gate -- 7159
		end -- 7159
		local g = ____temp_197 -- 7159
		if g ~= nil then -- 7160
			parts[#parts + 1] = self:gateLabel() -- 7161
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 7162
				0, -- 7163
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 7163
			))) .. " 秒" -- 7163
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 7164
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7165
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 7166
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 7167
			if self.gateFailCount > 0 then -- 7168
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 7169
			end -- 7169
			if self.flash ~= "" then -- 7171
				parts[#parts + 1] = self.flash -- 7172
			end -- 7172
		end -- 7172
		if self.paused then -- 7175
			parts[#parts + 1] = "已暂停" -- 7176
		end -- 7176
		return table.concat(parts, " · ") -- 7178
	end -- 7178
	if self.room.key == "forest" then -- 7180
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7181
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 7182
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 7183
		if self.caughtT > 0 then -- 7184
			parts[#parts + 1] = "复位中" -- 7185
		end -- 7185
		if self.paused then -- 7187
			parts[#parts + 1] = "已暂停" -- 7188
		end -- 7188
		return table.concat(parts, " · ") -- 7190
	end -- 7190
	if self.room.key == "tower" then -- 7192
		if self.phase == "tower-wait" then -- 7193
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 7194
		elseif self.phase == "tower-knock" then -- 7195
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 7196
		elseif self.phase == "tower-enter" then -- 7197
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 7198
		elseif self.phase == "tower-desk" then -- 7199
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 7200
		elseif self.phase == "tower-given" then -- 7201
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 7202
		else -- 7202
			parts[#parts + 1] = "片尾" -- 7204
		end -- 7204
		if self.paused then -- 7206
			parts[#parts + 1] = "已暂停" -- 7207
		end -- 7207
		return table.concat(parts, " · ") -- 7209
	end -- 7209
	if self.room.key == "village" then -- 7211
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7212
		if self.hasBottle then -- 7213
			parts[#parts + 1] = "有瓶" -- 7214
		elseif self.bottleFly ~= nil then -- 7215
			parts[#parts + 1] = "瓶在飞" -- 7216
		else -- 7216
			parts[#parts + 1] = "空手" -- 7218
		end -- 7218
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 7220
		if self.scavChase then -- 7221
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 7222
		end -- 7222
		if self.passed then -- 7224
			parts[#parts + 1] = "已过通行线" -- 7225
		end -- 7225
		if self.paused then -- 7227
			parts[#parts + 1] = "已暂停" -- 7228
		end -- 7228
		return table.concat(parts, " · ") -- 7230
	end -- 7230
	local isChild = self.childMode -- 7233
	if isChild then -- 7234
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 7235
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 7236
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7237
	else -- 7237
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 7239
		if p.rollT > 0 then -- 7240
			parts[#parts + 1] = "翻滚中" -- 7241
		end -- 7241
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 7243
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 7244
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 7245
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 7246
	end -- 7246
	if self.checkpoint >= 0 then -- 7248
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 7249
	end -- 7249
	if self.paused then -- 7251
		parts[#parts + 1] = "已暂停" -- 7252
	end -- 7252
	return table.concat(parts, " · ") -- 7254
end -- 7122
function Play.prototype.aliveEnemies(self) -- 7258
	local n = 0 -- 7259
	local i = 0 -- 7260
	do -- 7260
		i = 0 -- 7261
		while i < #self.enemies do -- 7261
			if self.enemies[i + 1].alive then -- 7262
				n = n + 1 -- 7263
			end -- 7263
			i = i + 1 -- 7261
		end -- 7261
	end -- 7261
	return n -- 7266
end -- 7258
function Play.prototype.threatened(self) -- 7271
	do -- 7271
		local i = 0 -- 7272
		while i < #self.enemies do -- 7272
			local e = self.enemies[i + 1] -- 7273
			if e.alive and e.warnT > 0 then -- 7274
				return true -- 7275
			end -- 7275
			i = i + 1 -- 7272
		end -- 7272
	end -- 7272
	return false -- 7278
end -- 7271
function Play.prototype.gateSecondsLeft(self) -- 7281
	local ____temp_198 -- 7282
	if self.room.story == nil then -- 7282
		____temp_198 = nil -- 7282
	else -- 7282
		____temp_198 = self.room.story.gate -- 7282
	end -- 7282
	local g = ____temp_198 -- 7282
	if g == nil then -- 7283
		return 0 -- 7284
	end -- 7284
	return math.max( -- 7286
		0, -- 7286
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 7286
	) -- 7286
end -- 7281
function Play.prototype.gateLabel(self) -- 7289
	if self.phase == "gate-idle" then -- 7290
		return "待就位" -- 7291
	end -- 7291
	if self.phase == "gate-hold" then -- 7293
		return "守点中" -- 7294
	end -- 7294
	if self.phase == "gate-send" then -- 7296
		return "送别" -- 7297
	end -- 7297
	if self.phase == "gate-farewell" then -- 7299
		return "嘱咐 " .. tostring(self.phaseTick) -- 7300
	end -- 7300
	if self.phase == "gate-count" then -- 7302
		return "数数 " .. tostring(self.countTick) -- 7303
	end -- 7303
	return "她走" -- 7305
end -- 7289
function Play.prototype.dogLabel(self) -- 7309
	if self.dogState == "ear" then -- 7310
		return "转耳" -- 7311
	end -- 7311
	if self.dogState == "chase" then -- 7313
		return "追" -- 7314
	end -- 7314
	if self.dogState == "sniff" then -- 7316
		return "停" -- 7317
	end -- 7317
	if self.dogState == "back" then -- 7319
		return "回线" -- 7320
	end -- 7320
	return "巡逻" -- 7322
end -- 7309
function Play.prototype.doorXOf(self) -- 7325
	local ____temp_199 -- 7326
	if self.room.story == nil then -- 7326
		____temp_199 = nil -- 7326
	else -- 7326
		____temp_199 = self.room.story.tower -- 7326
	end -- 7326
	local t = ____temp_199 -- 7326
	return t == nil and 0 or t.doorX -- 7327
end -- 7325
function Play.prototype.scavLabel(self) -- 7331
	if self.scavState == "chase" then -- 7332
		return "追" -- 7333
	end -- 7333
	if self.scavState == "turn" then -- 7335
		return "转头" -- 7336
	end -- 7336
	if self.scavState == "walk" then -- 7338
		return "赶来" -- 7339
	end -- 7339
	if self.scavState == "stall" then -- 7341
		return "停住" -- 7342
	end -- 7342
	if self.scavState == "back" then -- 7344
		return "回位" -- 7345
	end -- 7345
	return "巡逻" -- 7347
end -- 7331
function Play.prototype.hintText(self) -- 7351
	if self.paused then -- 7352
		return "Esc 继续 · R 重置" -- 7353
	end -- 7353
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 7357
		if self:threatened() then -- 7358
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 7359
		end -- 7359
		if self.coverHug then -- 7361
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 7362
		end -- 7362
		if self.coverNear then -- 7364
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 7365
		end -- 7365
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 7367
	end -- 7367
	if self.flash ~= "" then -- 7369
		return self.flash -- 7370
	end -- 7370
	if self.room.key == "prologue" then -- 7372
		if self.phase == "prologue-wake" then -- 7373
			return "父亲在门外唤 · 小满睁眼" -- 7374
		end -- 7374
		if self.phase == "prologue-shadow" then -- 7376
			return "墙上两道人影 · 碗滚到脚边" -- 7377
		end -- 7377
		if self.phase == "prologue-escape" then -- 7379
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 7380
		end -- 7380
		if self.phase == "prologue-hide" then -- 7382
			return "柜门合上 · 屏住呼吸" -- 7383
		end -- 7383
		if self.phase == "prologue-wait" then -- 7385
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 7386
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 7387
		end -- 7387
		if self.phase == "prologue-give" then -- 7389
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 7390
		end -- 7390
		return "她跟着你了 · 两人一起走到门口 680" -- 7392
	end -- 7392
	if self.room.key == "street" then -- 7394
		if self:aliveEnemies() > 0 then -- 7395
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 7396
		end -- 7396
		return "清完了 · 两人一起走到右边检查站入口 900" -- 7398
	end -- 7398
	if self.room.key == "gate" then -- 7400
		local ____temp_200 -- 7401
		if self.room.story == nil then -- 7401
			____temp_200 = nil -- 7401
		else -- 7401
			____temp_200 = self.room.story.gate -- 7401
		end -- 7401
		local g = ____temp_200 -- 7401
		if g ~= nil then -- 7402
			if self.phase == "gate-idle" then -- 7403
				if self.gateNeedConfirm then -- 7404
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 7405
				end -- 7405
				if self:isGatePartnerReady() then -- 7409
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 7410
				end -- 7410
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 7414
			end -- 7414
			if self.phase == "gate-hold" then -- 7416
				if self.coveredFlash > 0 then -- 7417
					return "掩体挡下了这一枪 · 别露头" -- 7418
				end -- 7418
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 7420
			end -- 7420
			if self.phase == "gate-send" then -- 7422
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 7423
			end -- 7423
			if self.phase == "gate-farewell" then -- 7425
				return "城门送别 · 嘱咐她慢慢数到二十" -- 7426
			end -- 7426
			if self.phase == "gate-count" then -- 7428
				if self.countTick >= ____exports.GATE_COUNT_END then -- 7429
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 7430
				end -- 7430
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 7432
			end -- 7432
			return "她自己走 · 向右走出城门" -- 7434
		end -- 7434
	end -- 7434
	if self.room.key == "forest" then -- 7437
		if self.dogState == "chase" then -- 7438
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 7439
		end -- 7439
		if self.dogState == "ear" then -- 7441
			return "狗转耳朵了 · 停下或蹲下别出声" -- 7442
		end -- 7442
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 7444
	end -- 7444
	if self.room.key == "tower" then -- 7446
		if self.phase == "tower-wait" then -- 7447
			return "走到门前 445 点一次 E 敲两下" -- 7448
		end -- 7448
		if self.phase == "tower-knock" then -- 7450
			return "敲两下 · 等门开" -- 7451
		end -- 7451
		if self.phase == "tower-given" then -- 7453
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 7454
		end -- 7454
		return "片尾 · 点 E 再玩一次，回到序章" -- 7456
	end -- 7456
	if self.room.key == "village" then -- 7458
		if self.bottleFly ~= nil then -- 7459
			return "等瓶子落地 · 触地才发声" -- 7460
		end -- 7460
		if self.hasBottle then -- 7462
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 7463
		end -- 7463
		if self.passed then -- 7465
			return "右侧暗渠口 · 蹲下向后墙走" -- 7466
		end -- 7466
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 7468
	end -- 7468
	if self.room.key == "outside" then -- 7470
		if self.focusCart then -- 7471
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 7472
		end -- 7472
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 7474
	end -- 7474
	if self.escort.state == "frozen" then -- 7476
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 7477
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 7478
		end -- 7478
		return "小满吓住了 · 走过去，靠近再点 E" -- 7480
	end -- 7480
	if self.escort.state == "calming" then -- 7482
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 7483
	end -- 7483
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 7485
end -- 7351
__TS__SetDescriptor( -- 7351
	Play.prototype, -- 7351
	"paused", -- 7351
	{ -- 7351
		get = function(self) -- 7351
			return self.isPaused -- 753
		end, -- 753
		set = function(self, value) -- 754
			self.isPaused = value -- 755
			if value then -- 756
				self.jumpBufT = 0 -- 756
			end -- 756
		end -- 756
	}, -- 756
	true -- 756
) -- 756
return ____exports -- 756
