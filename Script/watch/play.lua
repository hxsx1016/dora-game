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
function makeActor(room, index) -- 6509
	local sp = room.spawns -- 6510
	if index < 0 or index >= #sp then -- 6510
		return { -- 6512
			x = 0, -- 6512
			y = 0, -- 6512
			depth = 0, -- 6512
			depthSpeed = 0, -- 6512
			vx = 0, -- 6512
			vy = 0, -- 6512
			w = CHILD_W, -- 6512
			h = CHILD_H, -- 6512
			onGround = true, -- 6512
			facing = 1, -- 6512
			crouch = false, -- 6512
			rollT = 0, -- 6512
			covered = false, -- 6512
			alive = false -- 6512
		} -- 6512
	end -- 6512
	local s = sp[index + 1] -- 6514
	local child = s.h < SOLDIER_H -- 6515
	local ground = room.depth -- 6516
	local depth = ground == nil and 0 or math.max( -- 6517
		ground.min, -- 6517
		math.min(ground.max, s.depth or 0) -- 6517
	) -- 6517
	return { -- 6518
		x = s.x, -- 6519
		y = s.y, -- 6519
		depth = depth, -- 6519
		depthSpeed = 0, -- 6519
		vx = 0, -- 6519
		vy = 0, -- 6519
		w = child and CHILD_W or SOLDIER_W, -- 6520
		h = child and CHILD_H or SOLDIER_H, -- 6521
		onGround = true, -- 6522
		facing = 1, -- 6522
		crouch = false, -- 6522
		rollT = 0, -- 6522
		covered = false, -- 6522
		alive = true -- 6522
	} -- 6522
end -- 6522
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6527
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6528
end -- 6527
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6535
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6536
end -- 6535
function rayInterval(origin, direction, min, max) -- 6543
	if direction == 0 then -- 6543
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6545
	end -- 6545
	local a = (min - origin) / direction -- 6547
	local b = (max - origin) / direction -- 6548
	return { -- 6549
		min = math.min(a, b), -- 6549
		max = math.max(a, b) -- 6549
	} -- 6549
end -- 6549
function hitBox(ray, box) -- 6553
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6554
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6555
	local enter = math.max(0, x.min, y.min) -- 6556
	local leave = math.min(99999, x.max, y.max) -- 6557
	if box.depth ~= nil then -- 6557
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6559
		enter = math.max(enter, depth.min) -- 6560
		leave = math.min(leave, depth.max) -- 6561
	end -- 6561
	return leave >= enter and enter or -1 -- 6563
end -- 6563
____exports.STEP = STEP -- 36
____exports.GRAVITY = 1000 -- 37
____exports.GATE_COUNT_END = 1440 -- 38
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 40
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 42
____exports.TOWER_CONFIRM_TICKS = 480 -- 43
local TOWER_REPLY_TICK = 12 -- 44
local TOWER_NAME_TICK = 60 -- 45
local TOWER_REGISTER_TICKS = 180 -- 46
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 48
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 50
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 54
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 56
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 58
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 60
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 62
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 64
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 66
function ____exports.gateCountAtTick(tick) -- 68
	if tick >= ____exports.GATE_COUNT_END then -- 68
		return 20 -- 69
	end -- 69
	if tick >= 1260 then -- 69
		return 19 -- 70
	end -- 70
	if tick >= 1080 then -- 70
		return 18 -- 71
	end -- 71
	if tick >= 480 then -- 71
		return 11 + math.floor((tick - 480) * 7 / 600) -- 72
	end -- 72
	return 1 + math.floor(math.max(0, tick) / 48) -- 73
end -- 68
____exports.BOTTLE_FLY_TIME = 0.62 -- 83
CHILD_W = 28 -- 158
CHILD_H = 56 -- 159
local CHILD_CROUCH_H = 34 -- 160
local CHILD_SPEED = 160 -- 161
local CHILD_SLOW = 80 -- 162
local CHILD_JUMP = 320 -- 163
SOLDIER_W = 30 -- 166
SOLDIER_H = 88 -- 167
local SOLDIER_SPEED = 264 -- 168
local ROLL_TIME = 0.35 -- 169
local ROLL_SPEED = 280 -- 170
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 172
local LEDGE_RISE = 60 -- 173
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 176
____exports.LOGIC_H = 180 -- 177
____exports.UNITS_PER_PX = 2 -- 178
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 180
local CAM_FOLLOW = 9 -- 181
local CAM_LOOK_UP = 46 -- 182
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 185
--- 握把触发半径。
____exports.CART_REACH = 70 -- 187
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 190
local WARN_TICKS = 36 -- 191
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 193
local CONSUMABLE_CAP = 1 -- 194
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 196
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 198
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 200
local FIRE_COOLDOWN = 150 -- 201
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 203
local ENEMY_RANGE = 760 -- 204
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 206
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 208
local DEPTH_SPEED_RATIO = 0.55 -- 209
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 211
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 212
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 300
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 301
	if zoom < 1 then -- 301
		zoom = 1 -- 303
	end -- 303
	return { -- 305
		zoom = zoom, -- 306
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 307
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 308
	} -- 308
end -- 300
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 331
	if key == "prologue" then -- 331
		return "prologue-wait" -- 335
	end -- 335
	if key == "street" then -- 335
		return "street-run" -- 338
	end -- 338
	if key == "gate" then -- 338
		return "gate-idle" -- 341
	end -- 341
	if key == "gatepath" then -- 341
		return "gatepath-start" -- 344
	end -- 344
	if key == "forest" then -- 344
		return "forest-run" -- 347
	end -- 347
	if key == "tower" then -- 347
		return "tower-wait" -- 350
	end -- 350
	if key == "museum" then -- 350
		return "museum-cabinet" -- 353
	end -- 353
	return "run" -- 355
end -- 331
____exports.Play = __TS__Class() -- 358
local Play = ____exports.Play -- 358
Play.name = "Play" -- 358
function Play.prototype.____constructor(self, room, resume, run) -- 692
	self.enemies = {} -- 363
	self.boxes = {} -- 364
	self.floors = {} -- 365
	self.checkpoint = -1 -- 367
	self.flash = "" -- 369
	self.flashT = 0 -- 370
	self.traceT = 0 -- 373
	self.focusCart = false -- 375
	self.knocks = 0 -- 377
	self.knockT = 0 -- 378
	self.cartAxle = 0 -- 382
	self.cartDocked = false -- 384
	self.gripping = false -- 386
	self.gateOpen = false -- 388
	self.calmConsumed = false -- 390
	self.craftT = 0 -- 392
	self.nextDangerId = 1 -- 394
	self.wantRoom = "" -- 396
	self.carryCartAxle = -1 -- 398
	self.carryCartDocked = false -- 399
	self.checkpointCartAxle = -1 -- 401
	self.hasBottle = false -- 405
	self.bottleLandX = -1 -- 409
	self.bottleLandDepth = 0 -- 410
	self.bottleLandSurface = "brick" -- 411
	self.bottleTargetX = -1 -- 412
	self.bottleTargetY = 0 -- 413
	self.bottleLandT = 0 -- 414
	self.aimHold = 0 -- 416
	self.bottleAimCancelLatch = false -- 418
	self.redCartMemoryT = 0 -- 420
	self.footHintT = 0 -- 422
	self.ditchHinted = false -- 424
	self.forestPath = "" -- 426
	self.waterSeen = false -- 428
	self.scavStallBonus = 0 -- 430
	self.intentGateReunionHold = false -- 432
	self.pendingMuseumIntentTarget = "" -- 434
	self.scavX = 0 -- 436
	self.scavDepth = SCAVENGER_DEPTH -- 437
	self.scavDir = 1 -- 438
	self.scavState = "patrol" -- 439
	self.scavT = 0 -- 440
	self.scavTargetX = 0 -- 441
	self.scavTargetDepth = SCAVENGER_DEPTH -- 442
	self.passed = false -- 444
	self.childMode = false -- 448
	self.phase = "" -- 450
	self.phaseTick = 0 -- 452
	self.gateTick = 0 -- 454
	self.countTick = 0 -- 456
	self.countArmed = false -- 458
	self.countPrevMove = 0 -- 460
	self.caughtT = 0 -- 462
	self.hp = 3 -- 464
	self.maxHp = 3 -- 465
	self.invulnT = 0 -- 471
	self.partnerStuck = 0 -- 473
	self.partnerLaneIdx = 0 -- 475
	self.partnerLaneHold = 0 -- 476
	self.coveredFlash = 0 -- 478
	self.coverHug = false -- 480
	self.coverNear = false -- 482
	self.coverEntity = "" -- 484
	self.coverBlocking = false -- 486
	self.gateNeedConfirm = false -- 488
	self.gateRestartArmed = true -- 490
	self.bottleAimX = -1 -- 492
	self.bottleAimY = 0 -- 493
	self.bottleAimDepth = 0 -- 494
	self.bottleSurfaceY = -1 -- 498
	self.bottleLandY = 0 -- 500
	self.events = {} -- 502
	self.eventSeq = 0 -- 504
	self.dogX = 0 -- 506
	self.dogDepth = DOG_DEPTH -- 507
	self.dogDir = 1 -- 508
	self.dogState = "patrol" -- 509
	self.dogT = 0 -- 510
	self.dogTargetX = 0 -- 511
	self.dogTargetDepth = DOG_DEPTH -- 512
	self.scavSee = 0 -- 514
	self.scavChase = false -- 515
	self.gateSpawned = 0 -- 517
	self.gateFailCount = 0 -- 519
	self.isCampaign = false -- 523
	self.archiveDirty = false -- 531
	self.sessionDirty = false -- 533
	self.restartStory = false -- 535
	self.wellOpen = false -- 537
	self.wellX = 430 -- 539
	self.wellTaken = false -- 541
	self.museumReturn = false -- 543
	self.endingLines = {"", ""} -- 545
	self.towerDoorOpen = false -- 547
	self.towerHanded = false -- 548
	self.deskHold = 0 -- 549
	self.towerEndMustRelease = false -- 551
	self.equippedWeapon = "standard_gun" -- 564
	self.craftBench = { -- 566
		active = false, -- 567
		firstCraftDone = false, -- 568
		justCraftedTimer = 0, -- 569
		inventory = {}, -- 570
		recipes = {}, -- 571
		equippedWeapon = "standard_gun" -- 572
	} -- 572
	self.handledCraftRequests = {} -- 575
	self.benchReach = 48 -- 577
	self.pickups = {} -- 581
	self.rejectedPickupsInReach = {} -- 582
	self.reloadT = 0 -- 584
	self.objectiveDone = false -- 588
	self.hint = "" -- 590
	self.roomStartTick = 0 -- 592
	self.cartHitT = 0 -- 594
	self.cartExposed = false -- 595
	self.storyRoute = "" -- 599
	self.storySettled = false -- 601
	self.hpAtGate = -1 -- 603
	self.maxHpAtGate = -1 -- 604
	self.gatePreviewHp = 0 -- 606
	self.handTicks = 0 -- 608
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 610
	self.handArmed = false -- 612
	self.handDone = false -- 614
	self.lineSaid = false -- 615
	self.tied = false -- 617
	self.pathDone = false -- 619
	self.carryOn = false -- 621
	self.escortDone = false -- 623
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 627
	self.escapeRemaining = 0 -- 629
	self.escapeRetryCount = 0 -- 631
	self.introTick = 0 -- 633
	self.reloadOpen = false -- 637
	self.reloadAnswerTicks = 0 -- 639
	self.reloadWorldTicks = 0 -- 641
	self.reloadPath = {RELOAD_START} -- 643
	self.reloadPendingEffect = "" -- 645
	self.reloadTryCount = 0 -- 647
	self.talentModalActive = false -- 650
	self.useEscortDeathSummary = false -- 651
	self.escortFailed = false -- 652
	self.escortFailedTicks = 0 -- 653
	self.escortSummary = nil -- 654
	self.fieldWedgeSeq = 0 -- 662
	self.coyoteT = 0 -- 665
	self.jumpBufT = 0 -- 666
	self.bufferedJumpReleased = false -- 667
	self.playerJumped = false -- 668
	self.jumpCutActive = false -- 669
	self.isPaused = false -- 671
	self.ticks = 0 -- 678
	self.view = {zoom = 1, ox = 0, oy = 0} -- 680
	self.ox = 0 -- 682
	self.aimX = 0 -- 684
	self.aimY = 0 -- 685
	self.viewW = 0 -- 687
	self.viewH = 0 -- 688
	self.ox = room.originX -- 694
	self.room = withOrigin(room) -- 695
	local wr = self.room -- 696
	self.run = run or createRun() -- 697
	self.inventory = self.run.inventory -- 698
	self.archive = self.run.archive -- 699
	local story = self.run.story -- 700
	local savedEq = story.equippedWeapon -- 701
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 701
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 703
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 703
		self.equippedWeapon = savedEq -- 705
	else -- 705
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 707
	end -- 707
	self.isCampaign = wr.campaign ~= nil -- 709
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 710
	self:buildWorld() -- 711
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 714
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 716
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 717
	local soloRoom = wr.key == "museum" -- 719
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 720
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 721
	self.player = makeActor(wr, playerIdx) -- 722
	self.partner = makeActor(wr, partnerIdx) -- 723
	self.phase = phaseOf(wr.key) -- 724
	if soloRoom then -- 724
		if self.run.source == "chapter" then -- 724
			self.phase = "museum-cabinet" -- 728
		else -- 728
			local mp = self.archive.museumPhase -- 731
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 732
		end -- 732
	end -- 732
	if wr.story ~= nil then -- 732
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 739
	end -- 739
	self.dogDepth = DOG_DEPTH -- 741
	self.dogTargetDepth = DOG_DEPTH -- 742
	self.cam.x = self.player.x -- 743
	self.cam.y = self.player.y + CAM_LOOK_UP -- 744
	self.cartAxle = wr.cart.startX -- 745
	self.escort = __TS__New( -- 746
		Escort, -- 746
		safeAnchorX(wr.marks) -- 746
	) -- 746
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 747
	self.scavDepth = SCAVENGER_DEPTH -- 748
	self.scavTargetDepth = SCAVENGER_DEPTH -- 749
	if self.isCampaign then -- 749
		self:setupCampaign() -- 751
	else -- 751
		self:buildEnemies() -- 753
	end -- 753
	if resume ~= nil and resume.checkpoint > 0 then -- 753
		self.checkpoint = resume.checkpoint -- 757
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 757
			self.cartAxle = self.room.cart.endX -- 759
			self.cartDocked = true -- 760
			self.player.x = self.ox + 380 -- 763
			self.player.y = 0 -- 764
			self.player.vy = 0 -- 765
			self.player.onGround = true -- 766
			self.cam.x = self.player.x -- 767
			self.cam.y = self.player.y + CAM_LOOK_UP -- 768
		end -- 768
	end -- 768
	self:restoreStory() -- 771
end -- 692
function Play.prototype.towerEndReady(self) -- 554
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 555
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 556
end -- 554
function Play.prototype.recipeViews(self) -- 784
	local out = {} -- 785
	local i = 0 -- 786
	do -- 786
		i = 0 -- 787
		while i < #CRAFT_RECIPES do -- 787
			local r = CRAFT_RECIPES[i + 1] -- 788
			local cost = {} -- 789
			if r.cost.wood ~= nil then -- 789
				cost.wood = r.cost.wood -- 791
			end -- 791
			if r.cost.bell ~= nil then -- 791
				cost.bell = r.cost.bell -- 794
			end -- 794
			out[#out + 1] = { -- 796
				id = r.id, -- 797
				name = r.name, -- 798
				desc = r.desc, -- 799
				enhancedEffect = r.enhancedEffect, -- 800
				cost = cost, -- 801
				crafted = self.run.story.craftedWeapon == r.id -- 802
			} -- 802
			i = i + 1 -- 787
		end -- 787
	end -- 787
	if self.archive.artifactOwned then -- 787
		out[#out + 1] = { -- 807
			id = ARTIFACT_WEAPON_ID, -- 808
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 809
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 810
			enhancedEffect = "light", -- 811
			cost = {}, -- 812
			crafted = true -- 813
		} -- 813
	end -- 813
	return out -- 816
end -- 784
function Play.prototype.syncCraftBench(self) -- 820
	local view = self.craftBench -- 821
	local inv = self.run.inventory -- 822
	view.inventory = { -- 823
		wood = inv.wood, -- 823
		bell = inv.bell, -- 823
		scrap = inv.scrap, -- 823
		wedge = inv.wedge, -- 823
		ammo = inv.ammo -- 823
	} -- 823
	view.recipes = self:recipeViews() -- 824
	view.equippedWeapon = self.equippedWeapon -- 825
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 826
	if view.justCraftedTimer > 0 then -- 826
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 828
	end -- 828
end -- 820
function Play.prototype.inCraftBenchReach(self) -- 832
	local x = self.player.x - self.room.minX -- 833
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 834
end -- 832
function Play.prototype.openCraftBench(self) -- 838
	if self.room.key ~= "escort3" or self.craftBench.active then -- 838
		return -- 840
	end -- 840
	self.jumpBufT = 0 -- 842
	self.craftBench.active = true -- 843
	self.carryOn = false -- 844
	self.run.story.carry = false -- 845
	self.player.vx = 0 -- 846
	self.player.vy = 0 -- 847
	self.craftBench.justCraftedTimer = 0 -- 848
	self:syncCraftBench() -- 849
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 850
	self:log("开工台") -- 851
	self:emit( -- 852
		"benchOpen", -- 852
		{ -- 852
			recipes = __TS__ArrayMap( -- 853
				self.craftBench.recipes, -- 853
				function(____, r) return r.id end -- 853
			), -- 853
			inventory = self.craftBench.inventory, -- 854
			carry = self.carryOn -- 855
		} -- 855
	) -- 855
end -- 838
function Play.prototype.closeCraftBench(self) -- 860
	if not self.craftBench.active then -- 860
		return -- 862
	end -- 862
	self.craftBench.active = false -- 864
	self.craftBench.justCraftedTimer = 0 -- 865
	self.carryOn = true -- 866
	self.run.story.carry = true -- 867
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 868
	self:log("离站背起") -- 869
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 870
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 870
		self:triggerDeferredEscort3Draft() -- 872
	end -- 872
end -- 860
function Play.prototype.triggerDeferredEscort3Draft(self) -- 877
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 877
		return false -- 879
	end -- 879
	if self.run.story.talents == nil then -- 879
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 882
	end -- 882
	local st = self.run.story.talents -- 884
	if not st.deferred and st.room == "escort3" then -- 884
		return false -- 886
	end -- 886
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 888
	if self.useEscortDeathSummary and #st.offers > 0 then -- 888
		self.jumpBufT = 0 -- 890
		self.talentModalActive = true -- 891
	end -- 891
	self.sessionDirty = true -- 893
	return #st.offers > 0 -- 894
end -- 877
function Play.prototype.openTalentDraft(self) -- 898
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 898
		self.jumpBufT = 0 -- 900
		self.talentModalActive = true -- 901
	end -- 901
end -- 898
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 909
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 909
		return false -- 911
	end -- 911
	local recipe = findRecipe(recipeId) -- 913
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 913
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 915
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 916
		return false -- 917
	end -- 917
	local missing = missingMaterials(self.run.inventory, recipe) -- 919
	if #missing > 0 then -- 919
		self:flashSet( -- 921
			"缺料 · " .. table.concat(missing, " / "), -- 921
			1.6 -- 921
		) -- 921
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 922
		return false -- 923
	end -- 923
	payMaterials(self.run.inventory, recipe) -- 925
	self.handledCraftRequests[requestId] = true -- 926
	self.run.story.craftedWeapon = recipe.id -- 927
	self.run.story.equippedWeapon = recipe.id -- 928
	self.equippedWeapon = recipe.id -- 929
	self.sessionDirty = true -- 930
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 931
	self.craftBench.firstCraftDone = true -- 932
	self:syncCraftBench() -- 933
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 934
	self:log("改制 " .. recipe.id) -- 935
	self:emit("benchCraft", { -- 936
		recipeId = recipe.id, -- 937
		weapon = recipe.id, -- 938
		effect = recipe.enhancedEffect, -- 939
		wood = self.run.inventory.wood, -- 940
		bell = self.run.inventory.bell -- 941
	}) -- 941
	return true -- 943
end -- 909
function Play.prototype.equipWeapon(self, weaponId) -- 947
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 948
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 948
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 950
		return false -- 951
	end -- 951
	self.equippedWeapon = weaponId -- 953
	self.run.story.equippedWeapon = weaponId -- 954
	self.sessionDirty = true -- 955
	self:syncCraftBench() -- 956
	self:flashSet( -- 957
		"已装备 " .. weaponNameOf(weaponId), -- 957
		1 -- 957
	) -- 957
	self:emit("benchEquip", {weapon = weaponId}) -- 958
	return true -- 959
end -- 947
function Play.prototype.toggleArtifactWeapon(self) -- 963
	if not self.archive.artifactOwned or self.childMode then -- 963
		return false -- 965
	end -- 965
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 965
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 968
		return self:equipWeapon(fallback) -- 969
	end -- 969
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 971
end -- 963
function Play.prototype.exportSession(self) -- 975
	self:syncStory() -- 976
	local story = self.run.story -- 977
	local inv = self.run.inventory -- 978
	local taken = {} -- 979
	for k in pairs(self.run.taken) do -- 980
		if self.run.taken[k] == true then -- 980
			taken[#taken + 1] = k -- 982
		end -- 982
	end -- 982
	local segments = {} -- 985
	for k in pairs(story.segments) do -- 986
		if story.segments[k] == true then -- 986
			segments[#segments + 1] = k -- 988
		end -- 988
	end -- 988
	local props = {} -- 991
	for k in pairs(self.run.props) do -- 992
		local st = self.run.props[k] -- 993
		if st ~= nil then -- 993
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 995
		end -- 995
	end -- 995
	local talentRanks = {} -- 1004
	if story.talents ~= nil then -- 1004
		local ti = 0 -- 1006
		do -- 1006
			ti = 0 -- 1007
			while ti < #ALL_TALENTS do -- 1007
				local tid = ALL_TALENTS[ti + 1] -- 1008
				local rk = story.talents.ranks[tid] or 0 -- 1009
				if rk > 0 then -- 1009
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1011
				end -- 1011
				ti = ti + 1 -- 1007
			end -- 1007
		end -- 1007
	end -- 1007
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 1017
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 1018
	local ____self_run_seed_6 = self.run.seed -- 1019
	local ____story_route_7 = story.route -- 1020
	local ____story_hp_8 = story.hp -- 1021
	local ____story_maxHp_9 = story.maxHp -- 1022
	local ____story_hpAtGate_10 = story.hpAtGate -- 1023
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1024
	local ____story_settled_12 = story.settled -- 1025
	local ____self_phase_13 = self.phase -- 1026
	local ____story_countTick_14 = story.countTick -- 1027
	local ____story_phaseTick_15 = story.phaseTick -- 1028
	local ____story_handTicks_16 = story.handTicks -- 1029
	local ____story_handDone_17 = story.handDone -- 1030
	local ____story_lineSaid_18 = story.lineSaid -- 1031
	local ____story_tied_19 = story.tied -- 1032
	local ____story_carry_20 = story.carry -- 1033
	local ____story_escortDone_21 = story.escortDone -- 1034
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1035
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1036
	local ____inv_wood_24 = inv.wood -- 1037
	local ____inv_bell_25 = inv.bell -- 1038
	local ____inv_scrap_26 = inv.scrap -- 1039
	local ____inv_wedge_27 = inv.wedge -- 1040
	local ____inv_ammo_28 = inv.ammo -- 1041
	local ____inv_shield_29 = inv.shield -- 1042
	local ____inv_pass_30 = inv.pass -- 1043
	local ____inv_quickbelt_31 = inv.quickbelt -- 1044
	local ____taken_32 = taken -- 1045
	local ____segments_33 = segments -- 1046
	local ____self_cartAxle_34 = self.cartAxle -- 1047
	local ____self_cartDocked_35 = self.cartDocked -- 1048
	local ____self_run_route_36 = self.run.route -- 1049
	local ____self_run_joined_37 = self.run.joined -- 1050
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1051
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1052
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1053
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1054
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1055
	local ____talentRanks_43 = talentRanks -- 1056
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1057
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1058
	local ____temp_0 -- 1059
	if story.talents ~= nil then -- 1059
		____temp_0 = story.talents.deferred -- 1059
	else -- 1059
		____temp_0 = false -- 1059
	end -- 1059
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1060
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1061
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1062
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1063
	local ____props_50 = props -- 1064
	local ____table_escortFailed_1 -- 1065
	if self.escortFailed then -- 1065
		____table_escortFailed_1 = nil -- 1065
	else -- 1065
		____table_escortFailed_1 = self.player.x -- 1065
	end -- 1065
	local ____table_escortFailed_2 -- 1066
	if self.escortFailed then -- 1066
		____table_escortFailed_2 = nil -- 1066
	else -- 1066
		____table_escortFailed_2 = self.player.y -- 1066
	end -- 1066
	local ____table_escortFailed_3 -- 1067
	if self.escortFailed then -- 1067
		____table_escortFailed_3 = nil -- 1067
	else -- 1067
		____table_escortFailed_3 = self.player.depth -- 1067
	end -- 1067
	return { -- 1015
		roomKey = ____temp_4, -- 1017
		checkpoint = ____temp_5, -- 1018
		seed = ____self_run_seed_6, -- 1019
		route = ____story_route_7, -- 1020
		hp = ____story_hp_8, -- 1021
		maxHp = ____story_maxHp_9, -- 1022
		hpAtGate = ____story_hpAtGate_10, -- 1023
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1024
		settled = ____story_settled_12, -- 1025
		phase = ____self_phase_13, -- 1026
		countTick = ____story_countTick_14, -- 1027
		phaseTick = ____story_phaseTick_15, -- 1028
		handTicks = ____story_handTicks_16, -- 1029
		handDone = ____story_handDone_17, -- 1030
		lineSaid = ____story_lineSaid_18, -- 1031
		tied = ____story_tied_19, -- 1032
		carry = ____story_carry_20, -- 1033
		escortDone = ____story_escortDone_21, -- 1034
		craftedWeapon = ____story_craftedWeapon_22, -- 1035
		equippedWeapon = ____self_equippedWeapon_23, -- 1036
		wood = ____inv_wood_24, -- 1037
		bell = ____inv_bell_25, -- 1038
		scrap = ____inv_scrap_26, -- 1039
		wedge = ____inv_wedge_27, -- 1040
		ammo = ____inv_ammo_28, -- 1041
		shield = ____inv_shield_29, -- 1042
		pass = ____inv_pass_30, -- 1043
		quickbelt = ____inv_quickbelt_31, -- 1044
		taken = ____taken_32, -- 1045
		segments = ____segments_33, -- 1046
		cartAxle = ____self_cartAxle_34, -- 1047
		cartDocked = ____self_cartDocked_35, -- 1048
		campaignRoute = ____self_run_route_36, -- 1049
		joined = ____self_run_joined_37, -- 1050
		c1Latch = ____self_run_c1Latch_38, -- 1051
		c2Latch = ____self_run_c2Latch_39, -- 1052
		talentSeed = ____temp_40, -- 1053
		talentRoom = ____temp_41, -- 1054
		talentOffers = ____temp_42, -- 1055
		talentRanks = ____talentRanks_43, -- 1056
		escortAttempt = ____temp_44, -- 1057
		escortVariant = ____temp_45, -- 1058
		talentDeferred = ____temp_0, -- 1059
		talentVitality = ____temp_46, -- 1060
		talentReload = ____temp_47, -- 1061
		talentGuard = ____temp_48, -- 1062
		talentCraft = ____temp_49, -- 1063
		props = ____props_50, -- 1064
		playerX = ____table_escortFailed_1, -- 1065
		playerY = ____table_escortFailed_2, -- 1066
		playerDepth = ____table_escortFailed_3, -- 1067
		gateTick = self.gateTick, -- 1068
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1069
			self.enemies, -- 1069
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1069
		) or nil, -- 1069
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1071
		gateFailCount = self.gateFailCount, -- 1072
		gateNeedConfirm = self.gateNeedConfirm, -- 1073
		hasBottle = self.hasBottle, -- 1074
		villagePassed = self.passed -- 1075
	} -- 1075
end -- 975
function Play.prototype.submitFeIntent(self, intent) -- 1083
	local kind = intent == nil and "" or intent.kind -- 1084
	if kind == "gateReunionHold" then -- 1084
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1084
			return false -- 1087
		end -- 1087
		local holding = intent.holding == true -- 1089
		self.intentGateReunionHold = holding -- 1090
		if not holding and self.phase == "gate-wait" then -- 1090
			if self.handTicks > 0 then -- 1090
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1093
			end -- 1093
			self.handTicks = 0 -- 1095
			self.handArmed = true -- 1096
		end -- 1096
		return true -- 1098
	end -- 1098
	if kind == "reloadOpen" then -- 1098
		local camp = self.room.campaign -- 1101
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1101
			return false -- 1103
		end -- 1103
		self:beginReload() -- 1105
		return self.reloadOpen -- 1106
	end -- 1106
	if kind == "reloadPathPreview" then -- 1106
		local path = intent.path -- 1109
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1110
	end -- 1110
	if kind == "reloadTapNode" then -- 1110
		local node = intent.node -- 1113
		if type(node) == "number" then -- 1113
			self:reloadTapNode(node) -- 1115
			return true -- 1116
		end -- 1116
		return false -- 1118
	end -- 1118
	if kind == "reloadPathCommit" then -- 1118
		local path = intent.path -- 1121
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1121
			local list = path -- 1123
			local i = 0 -- 1124
			do -- 1124
				i = 0 -- 1125
				while i < #list do -- 1125
					do -- 1125
						if i == 0 and list[i + 1] == RELOAD_START then -- 1125
							goto __continue89 -- 1127
						end -- 1127
						self:reloadTapNode(list[i + 1]) -- 1129
					end -- 1129
					::__continue89:: -- 1129
					i = i + 1 -- 1125
				end -- 1125
			end -- 1125
			return true -- 1131
		end -- 1131
		return false -- 1133
	end -- 1133
	if kind == "reloadCancel" then -- 1133
		self:closeReloadPuzzle() -- 1136
		return true -- 1137
	end -- 1137
	if kind == "reloadUseAmmo" then -- 1137
		return self:useAmmoPack() -- 1140
	end -- 1140
	if kind == "craftSubmit" then -- 1140
		local recipeId = intent.recipeId -- 1143
		local requestId = intent.requestId -- 1144
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1144
			return self:craftAtBench(recipeId, requestId) -- 1146
		end -- 1146
		return false -- 1148
	end -- 1148
	if kind == "craftEquip" then -- 1148
		local weaponId = intent.weaponId -- 1151
		if type(weaponId) == "string" then -- 1151
			return self:equipWeapon(weaponId) -- 1153
		end -- 1153
		return false -- 1155
	end -- 1155
	if kind == "craftClose" then -- 1155
		self:closeCraftBench() -- 1158
		return true -- 1159
	end -- 1159
	if kind == "chooseTalent" then -- 1159
		local slot = intent.slot -- 1162
		if type(slot) == "number" then -- 1162
			return self:chooseTalent(slot) -- 1164
		end -- 1164
		return false -- 1166
	end -- 1166
	if kind == "wellPick" then -- 1166
		return self:pickWell() -- 1169
	end -- 1169
	if kind == "museumInteract" then -- 1169
		local target = type(intent.target) == "string" and intent.target or "" -- 1172
		if target == "well_pickup" or target == "well" then -- 1172
			return self:pickWell() -- 1174
		end -- 1174
		if self.room.key ~= "museum" then -- 1174
			return false -- 1177
		end -- 1177
		return self:triggerMuseumIntent(target) -- 1179
	end -- 1179
	return false -- 1181
end -- 1083
function Play.prototype.triggerMuseumIntent(self, target) -- 1185
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1186
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1189
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1190
	if self.phase == "museum-cabinet" then -- 1190
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1190
			self.pendingMuseumIntentTarget = "cabinet" -- 1193
			return true -- 1194
		end -- 1194
	end -- 1194
	if self.phase == "museum-hall" then -- 1194
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1194
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1199
			return true -- 1200
		end -- 1200
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1200
			self.pendingMuseumIntentTarget = "hall" -- 1203
			return true -- 1204
		end -- 1204
	end -- 1204
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1204
		self.pendingMuseumIntentTarget = "lamp" -- 1210
		return true -- 1211
	end -- 1211
	if self.phase == "museum-return" then -- 1211
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1211
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1216
			return true -- 1217
		end -- 1217
	end -- 1217
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1217
		self.pendingMuseumIntentTarget = "done" -- 1221
		return true -- 1222
	end -- 1222
	return false -- 1224
end -- 1185
function Play.prototype.captureCheckpoint(self, id) -- 1228
	local inv = self.run.inventory -- 1229
	self.checkpointSnap = { -- 1230
		id = id, -- 1231
		wood = inv.wood, -- 1232
		bell = inv.bell, -- 1233
		scrap = inv.scrap, -- 1234
		wedge = inv.wedge, -- 1235
		ammo = inv.ammo, -- 1236
		shield = inv.shield, -- 1237
		pass = inv.pass, -- 1238
		quickbelt = inv.quickbelt, -- 1239
		crafted = self.run.story.craftedWeapon, -- 1240
		equipped = self.equippedWeapon, -- 1241
		carry = self.carryOn -- 1242
	} -- 1242
	self.run.story.cp = self.checkpointSnap -- 1244
end -- 1228
function Play.prototype.applyCheckpointSnap(self, id) -- 1248
	local snap = self.run.story.cp -- 1249
	if snap == nil or snap.id ~= id then -- 1249
		return false -- 1251
	end -- 1251
	self.checkpointSnap = snap -- 1253
	local inv = self.run.inventory -- 1254
	inv.wood = snap.wood -- 1255
	inv.bell = snap.bell -- 1256
	inv.scrap = snap.scrap -- 1257
	inv.wedge = snap.wedge -- 1258
	inv.ammo = snap.ammo -- 1259
	inv.shield = snap.shield -- 1260
	inv.pass = snap.pass -- 1261
	inv.quickbelt = snap.quickbelt -- 1262
	self.run.story.craftedWeapon = snap.crafted -- 1263
	self.equippedWeapon = snap.equipped -- 1264
	self.run.story.equippedWeapon = snap.equipped -- 1265
	self.carryOn = snap.carry -- 1266
	self.run.story.carry = snap.carry -- 1267
	self.craftBench.active = false -- 1268
	self:syncCraftBench() -- 1269
	return true -- 1270
end -- 1248
function Play.prototype.restoreStory(self) -- 1273
	local story = self.run.story -- 1274
	if story == nil then -- 1274
		return -- 1276
	end -- 1276
	if story.maxHp > 0 then -- 1276
		self.maxHp = story.maxHp -- 1279
		self.hp = math.max( -- 1280
			1, -- 1280
			math.min(story.hp, story.maxHp) -- 1280
		) -- 1280
	end -- 1280
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1280
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1283
	end -- 1283
	self.storyRoute = story.route -- 1285
	self.storySettled = story.settled -- 1286
	self.hpAtGate = story.hpAtGate -- 1287
	self.maxHpAtGate = story.maxHpAtGate -- 1288
	self.handDone = story.handDone -- 1289
	self.lineSaid = story.lineSaid -- 1290
	self.tied = story.handDone -- 1291
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1292
	self.museumReturn = story.museumReturn -- 1293
	story.museumReturn = false -- 1294
	self.escortDone = story.escortDone -- 1295
	self:syncCraftBench() -- 1296
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1296
		self.cartAxle = self.room.cart.endX -- 1298
		self.cartDocked = true -- 1299
	end -- 1299
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1301
	self.waterSeen = story.segments.water_lantern == true -- 1303
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1303
		self:applyCheckpointSnap(self.checkpoint) -- 1306
	end -- 1306
	if self.room.key == "gatepath" and self.carryOn then -- 1306
		self.phase = "gatepath-carry" -- 1310
		self.pathDone = true -- 1311
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1312
	end -- 1312
	if self.room.key == "tower" and story.route == "soldier" then -- 1312
		self.carryOn = false -- 1316
		self.run.story.carry = false -- 1317
		self.player.w = SOLDIER_W -- 1318
		self.player.h = SOLDIER_H -- 1319
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1320
		self.partner = { -- 1321
			x = math.max(self.ox + 408, self.player.x - 24), -- 1322
			y = 0, -- 1323
			depth = 0, -- 1324
			depthSpeed = 0, -- 1325
			vx = 0, -- 1326
			vy = 0, -- 1327
			w = CHILD_W, -- 1328
			h = CHILD_H, -- 1329
			onGround = true, -- 1330
			facing = 1, -- 1331
			crouch = false, -- 1332
			rollT = 0, -- 1333
			covered = false, -- 1334
			alive = true -- 1335
		} -- 1335
	end -- 1335
	if self.room.key == "tower" then -- 1335
		if story.segments.tower_door == true then -- 1335
			self:openTowerDoor() -- 1341
		end -- 1341
		self.towerHanded = story.segments.tower_handover == true -- 1343
		self.deskHold = 0 -- 1344
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1344
			self.phase = story.phase -- 1346
			self.phaseTick = story.phaseTick -- 1347
			if story.phase == "tower-knock" then -- 1347
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1349
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1349
				self:writeTowerNames() -- 1351
			end -- 1351
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1351
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1354
				self.player.y = 0 -- 1355
				if story.route == "soldier" and self.partner.alive then -- 1355
					self.partner.x = self.player.x - 28 -- 1357
					self.partner.y = 0 -- 1358
					self.partner.facing = 1 -- 1359
				end -- 1359
			end -- 1359
		end -- 1359
	end -- 1359
	if self.room.key == "prologue" then -- 1359
		local ph = story.phase -- 1366
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1366
			self.phase = ph -- 1368
			self.phaseTick = story.phaseTick -- 1369
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1370
			self.player.y = 0 -- 1371
			self.player.depth = 0 -- 1372
			self.player.vx = 0 -- 1373
			self.partner.x = self.ox + 300 -- 1374
			self.partner.y = 0 -- 1375
			self.partner.depth = 0 -- 1376
			self.partner.vx = 0 -- 1377
			self.partner.alive = true -- 1378
			if ph == "prologue-follow" then -- 1378
				self.partner.crouch = false -- 1380
				self.partner.h = CHILD_H -- 1381
			else -- 1381
				self.partner.crouch = true -- 1383
				self.partner.h = CHILD_CROUCH_H -- 1384
			end -- 1384
			self.cam.x = self.player.x -- 1386
		end -- 1386
		return -- 1388
	end -- 1388
	if self.room.key ~= "gate" then -- 1388
		return -- 1391
	end -- 1391
	local ____temp_51 -- 1393
	if self.room.story == nil then -- 1393
		____temp_51 = nil -- 1393
	else -- 1393
		____temp_51 = self.room.story.gate -- 1393
	end -- 1393
	local g = ____temp_51 -- 1393
	if g == nil then -- 1393
		return -- 1395
	end -- 1395
	if story.phase == "gate-send" then -- 1395
		self.phase = "gate-send" -- 1399
		self.gateTick = g.holdTicks -- 1400
		self.gateSpawned = #GATE_WAVE_MARKS -- 1401
		self.enemies = {} -- 1402
		self.player.x = self.ox + g.doorX - 40 -- 1403
		self.player.y = 0 -- 1404
		self.player.depth = 0 -- 1405
		self.player.vx = 0 -- 1406
		self.player.vy = 0 -- 1407
		self.player.onGround = true -- 1408
		self.partner.x = self.ox + g.waitX -- 1409
		self.partner.y = 0 -- 1410
		self.partner.depth = 0 -- 1411
		self.partner.alive = true -- 1412
		self.cam.x = self.player.x -- 1413
		self.handTicks = 0 -- 1414
		self.handArmed = false -- 1415
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1416
		return -- 1417
	end -- 1417
	if not story.settled then -- 1417
		return -- 1420
	end -- 1420
	self.gateTick = g.holdTicks -- 1423
	self.gateSpawned = #GATE_WAVE_MARKS -- 1424
	self.enemies = {} -- 1425
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1425
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1427
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1428
		self:swapToChild(g.doorX + 30) -- 1429
		self.countPrevMove = 0 -- 1430
		self.countArmed = false -- 1431
		return -- 1432
	end -- 1432
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1432
		self.phase = story.phase -- 1435
		self.countTick = ____exports.GATE_COUNT_END -- 1436
		self.phaseTick = story.phaseTick -- 1437
		self:swapToChild(g.doorX + 30) -- 1438
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1439
			0, -- 1439
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1439
		) -- 1439
		self.handArmed = false -- 1440
	end -- 1440
end -- 1273
function Play.prototype.buildWorld(self) -- 1445
	local room = self.room -- 1446
	self.boxes = {} -- 1447
	self.floors = {} -- 1448
	local i = 0 -- 1449
	do -- 1449
		i = 0 -- 1450
		while i < #room.floors do -- 1450
			local f = room.floors[i + 1] -- 1451
			local ____self_floors_57 = self.floors -- 1452
			local ____f_x0_53 = f.x0 -- 1453
			local ____f_x1_54 = f.x1 -- 1453
			local ____f_y_55 = f.y -- 1453
			local ____f_y_56 = f.y -- 1453
			local ____temp_52 -- 1454
			if room.depth == nil then -- 1454
				____temp_52 = nil -- 1454
			else -- 1454
				____temp_52 = f.depth -- 1454
			end -- 1454
			____self_floors_57[#____self_floors_57 + 1] = { -- 1452
				x0 = ____f_x0_53, -- 1453
				x1 = ____f_x1_54, -- 1453
				y0 = ____f_y_55, -- 1453
				y1 = ____f_y_56, -- 1453
				depth = ____temp_52 -- 1454
			} -- 1454
			i = i + 1 -- 1450
		end -- 1450
	end -- 1450
	do -- 1450
		i = 0 -- 1457
		while i < #room.solids do -- 1457
			local s = room.solids[i + 1] -- 1458
			if not s.decorative then -- 1458
				local ____self_boxes_69 = self.boxes -- 1464
				local ____s_x_60 = s.x -- 1465
				local ____temp_61 = s.x + s.w -- 1465
				local ____s_y_62 = s.y -- 1465
				local ____temp_63 = s.y + s.h -- 1465
				local ____temp_58 -- 1466
				if room.depth == nil then -- 1466
					____temp_58 = nil -- 1466
				else -- 1466
					____temp_58 = s.depth -- 1466
				end -- 1466
				local ____temp_64 = s.passable == true -- 1467
				local ____s_label_65 = s.label -- 1467
				local ____s_id_66 = s.id -- 1468
				local ____temp_67 = s.soft == true -- 1468
				local ____temp_68 = s.hidden == true -- 1468
				local ____temp_59 -- 1469
				if s.breakable == nil then -- 1469
					____temp_59 = nil -- 1469
				else -- 1469
					____temp_59 = __TS__ObjectAssign({}, s.breakable) -- 1469
				end -- 1469
				____self_boxes_69[#____self_boxes_69 + 1] = { -- 1464
					x0 = ____s_x_60, -- 1465
					x1 = ____temp_61, -- 1465
					y0 = ____s_y_62, -- 1465
					y1 = ____temp_63, -- 1465
					depth = ____temp_58, -- 1466
					passable = ____temp_64, -- 1467
					label = ____s_label_65, -- 1467
					id = ____s_id_66, -- 1468
					soft = ____temp_67, -- 1468
					hidden = ____temp_68, -- 1468
					breakable = ____temp_59, -- 1469
					interact = s.interact -- 1470
				} -- 1470
			end -- 1470
			i = i + 1 -- 1457
		end -- 1457
	end -- 1457
	local arch = room.arch -- 1474
	if arch.h > 0 then -- 1474
		local bottom = arch.y + arch.h -- 1476
		local ____self_boxes_74 = self.boxes -- 1477
		local ____arch_x0_71 = arch.x0 -- 1478
		local ____arch_x1_72 = arch.x1 -- 1478
		local ____temp_73 = bottom + (arch.thickness or 1) -- 1478
		local ____temp_70 -- 1479
		if room.depth == nil then -- 1479
			____temp_70 = nil -- 1479
		else -- 1479
			____temp_70 = arch.depth or room.depth -- 1479
		end -- 1479
		____self_boxes_74[#____self_boxes_74 + 1] = { -- 1477
			x0 = ____arch_x0_71, -- 1478
			x1 = ____arch_x1_72, -- 1478
			y0 = bottom, -- 1478
			y1 = ____temp_73, -- 1478
			depth = ____temp_70, -- 1479
			label = arch.label -- 1480
		} -- 1480
	end -- 1480
	do -- 1480
		i = 0 -- 1483
		while i < #room.stairs do -- 1483
			local st = room.stairs[i + 1] -- 1484
			local n = st.steps + 1 -- 1485
			local stepW = (st.x1 - st.x0) / n -- 1486
			local k = 0 -- 1487
			do -- 1487
				k = 0 -- 1488
				while k < n do -- 1488
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1489
					local x0 = st.x0 + stepW * k -- 1490
					local ____self_boxes_78 = self.boxes -- 1493
					local ____temp_76 = x0 + stepW -- 1494
					local ____temp_77 = -8 -- 1494
					local ____temp_75 -- 1495
					if room.depth == nil then -- 1495
						____temp_75 = nil -- 1495
					else -- 1495
						____temp_75 = st.depth -- 1495
					end -- 1495
					____self_boxes_78[#____self_boxes_78 + 1] = { -- 1493
						x0 = x0, -- 1494
						x1 = ____temp_76, -- 1494
						y0 = ____temp_77, -- 1494
						y1 = y, -- 1494
						depth = ____temp_75, -- 1495
						passable = true, -- 1496
						crouchStep = st.crouchStep -- 1496
					} -- 1496
					k = k + 1 -- 1488
				end -- 1488
			end -- 1488
			i = i + 1 -- 1483
		end -- 1483
	end -- 1483
end -- 1445
function Play.prototype.setupCampaign(self) -- 1506
	local wr = self.room -- 1507
	local c = wr.campaign -- 1508
	if c == nil then -- 1508
		return -- 1510
	end -- 1510
	self.roomStartTick = self.run.ticks -- 1512
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1513
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1513
		self.run.joined = true -- 1517
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1517
		local ____self_run_83 = self.run -- 1520
		local ____temp_82 -- 1520
		if wr.key == "s2-drygoods" then -- 1520
			local ____temp_81 = self.run.route ~= "drygoods" -- 1521
			if not ____temp_81 then -- 1521
				local ____opt_79 = self.run.props.s2_board -- 1521
				____temp_81 = (____opt_79 and ____opt_79.broken) == true -- 1521
			end -- 1521
			____temp_82 = ____temp_81 -- 1521
		else -- 1521
			____temp_82 = wr.key == "c1-yard" and self.run.c1Latch -- 1522
		end -- 1522
		____self_run_83.joined = ____temp_82 -- 1520
	end -- 1520
	local x = wr.minX + 60 -- 1524
	local y = 0 -- 1525
	local depth = 0 -- 1526
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1526
		x = wr.minX + 210 -- 1528
		depth = -32 -- 1529
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1529
		x = wr.minX + 40 -- 1531
		y = 32 -- 1532
		depth = 32 -- 1533
	end -- 1533
	self.player = { -- 1535
		x = x, -- 1536
		y = y, -- 1536
		depth = depth, -- 1536
		depthSpeed = 0, -- 1536
		vx = 0, -- 1536
		vy = 0, -- 1536
		w = SOLDIER_W, -- 1537
		h = SOLDIER_H, -- 1537
		onGround = y <= 0, -- 1537
		facing = 1, -- 1537
		crouch = false, -- 1537
		rollT = 0, -- 1537
		covered = false, -- 1537
		alive = true -- 1537
	} -- 1537
	self.coyoteT = 0 -- 1539
	self.jumpBufT = 0 -- 1540
	self.playerJumped = false -- 1541
	self.jumpCutActive = false -- 1542
	self.partner = { -- 1543
		x = x + 60, -- 1544
		y = y, -- 1544
		depth = depth, -- 1544
		depthSpeed = 0, -- 1544
		vx = 0, -- 1544
		vy = 0, -- 1544
		w = CHILD_W, -- 1545
		h = CHILD_H, -- 1545
		onGround = y <= 0, -- 1545
		facing = 1, -- 1545
		crouch = false, -- 1545
		rollT = 0, -- 1545
		covered = false, -- 1545
		alive = true -- 1545
	} -- 1545
	self.cam.x = x -- 1547
	self.cam.y = y + CAM_LOOK_UP -- 1548
	self.phase = "run" -- 1549
	self.hp = self.maxHp -- 1550
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1550
		if self.run.story.talents == nil then -- 1550
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1553
		end -- 1553
		local st = self.run.story.talents -- 1555
		local variants = ESCORT_VARIANTS[wr.key] -- 1556
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1556
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1558
		else -- 1558
			st.variant = 0 -- 1560
		end -- 1560
		if wr.key == "escort3" then -- 1560
			if st.room ~= "escort3" then -- 1560
				st.room = "escort3" -- 1566
				st.deferred = true -- 1567
				st.offers = {} -- 1568
			end -- 1568
		else -- 1568
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1571
		end -- 1571
	end -- 1571
	self:buildEnemies() -- 1574
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1575
	local i = 0 -- 1576
	do -- 1576
		i = 0 -- 1577
		while i < #self.boxes do -- 1577
			do -- 1577
				local b = self.boxes[i + 1] -- 1578
				if b.id == nil then -- 1578
					goto __continue167 -- 1580
				end -- 1580
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1580
					b.broken = true -- 1584
					goto __continue167 -- 1585
				end -- 1585
				local st = self.run.props[b.id] -- 1587
				if st ~= nil then -- 1587
					b.broken = st.broken -- 1589
					local ____temp_84 -- 1590
					if b.breakable == nil then -- 1590
						____temp_84 = nil -- 1590
					else -- 1590
						____temp_84 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1590
					end -- 1590
					b.breakable = ____temp_84 -- 1590
					b.hidden = b.hidden == true and st.revealed ~= true -- 1591
					if b.hidden then -- 1591
						b.broken = true -- 1593
					end -- 1593
				elseif b.hidden == true then -- 1593
					b.broken = true -- 1597
				end -- 1597
			end -- 1597
			::__continue167:: -- 1597
			i = i + 1 -- 1577
		end -- 1577
	end -- 1577
	if wr.cart.bodyW > 0 then -- 1577
		self.cartAxle = wr.cart.startX -- 1601
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1601
			self.cartAxle = wr.cart.endX -- 1603
			self.cartDocked = true -- 1604
		end -- 1604
	end -- 1604
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1607
end -- 1506
function Play.prototype.log(self, line) -- 1610
	local ____self_run_log_85 = self.run.log -- 1610
	____self_run_log_85[#____self_run_log_85 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1611
	if #self.run.log > 120 then -- 1611
		table.remove(self.run.log, 1) -- 1613
	end -- 1613
end -- 1610
function Play.prototype.buildEnemies(self) -- 1617
	self.enemies = {} -- 1618
	if self.isCampaign then -- 1618
		local variants = ESCORT_VARIANTS[self.room.key] -- 1620
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1621
		local ____useVariant_89 -- 1626
		if useVariant then -- 1626
			local ____temp_88 = #variants - 1 -- 1627
			local ____opt_86 = self.run.story.talents -- 1627
			____useVariant_89 = math.max( -- 1627
				0, -- 1627
				math.min(____temp_88, ____opt_86 and ____opt_86.variant or 0) -- 1627
			) -- 1627
		else -- 1627
			____useVariant_89 = 0 -- 1628
		end -- 1628
		local vIdx = ____useVariant_89 -- 1626
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1629
		local i = 0 -- 1630
		do -- 1630
			i = 0 -- 1631
			while i < #spawnList do -- 1631
				local sp = spawnList[i + 1] -- 1632
				local kind = sp.kind or "gunner" -- 1633
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1634
				local sx = useVariant and self.ox + sp.x or sp.x -- 1635
				local ____self_enemies_90 = self.enemies -- 1635
				____self_enemies_90[#____self_enemies_90 + 1] = { -- 1636
					x = sx, -- 1637
					y = sp.y, -- 1637
					depth = sp.depth, -- 1637
					w = 26, -- 1637
					h = sp.h, -- 1637
					alive = true, -- 1637
					hitT = 0, -- 1637
					warnT = 0, -- 1637
					fireCd = 40, -- 1637
					kind = kind, -- 1638
					shieldHp = hp, -- 1638
					shieldHpMax = hp, -- 1638
					drop = sp.drop or "none", -- 1638
					homeX = sx, -- 1639
					swingT = 0, -- 1639
					awake = false, -- 1639
					squad = i -- 1639
				} -- 1639
				i = i + 1 -- 1631
			end -- 1631
		end -- 1631
		return -- 1642
	end -- 1642
	if self.room.key == "checkpoint" then -- 1642
		local ____self_enemies_91 = self.enemies -- 1642
		____self_enemies_91[#____self_enemies_91 + 1] = { -- 1645
			x = self.ox + 430, -- 1645
			y = 0, -- 1645
			w = 26, -- 1645
			h = 84, -- 1645
			alive = true, -- 1645
			hitT = 0, -- 1645
			warnT = 0, -- 1645
			fireCd = 0 -- 1645
		} -- 1645
		local ____self_enemies_92 = self.enemies -- 1645
		____self_enemies_92[#____self_enemies_92 + 1] = { -- 1646
			x = self.ox + 505, -- 1646
			y = 0, -- 1646
			w = 26, -- 1646
			h = 84, -- 1646
			alive = true, -- 1646
			hitT = 0, -- 1646
			warnT = 0, -- 1646
			fireCd = 0 -- 1646
		} -- 1646
		return -- 1647
	end -- 1647
	if self.room.key == "street" then -- 1647
		local ____self_enemies_93 = self.enemies -- 1647
		____self_enemies_93[#____self_enemies_93 + 1] = { -- 1651
			x = self.ox + 340, -- 1651
			y = 0, -- 1651
			w = 26, -- 1651
			h = 84, -- 1651
			alive = true, -- 1651
			hitT = 0, -- 1651
			warnT = 0, -- 1651
			fireCd = 0 -- 1651
		} -- 1651
		local ____self_enemies_94 = self.enemies -- 1651
		____self_enemies_94[#____self_enemies_94 + 1] = { -- 1652
			x = self.ox + 560, -- 1652
			y = 0, -- 1652
			w = 26, -- 1652
			h = 84, -- 1652
			alive = true, -- 1652
			hitT = 0, -- 1652
			warnT = 0, -- 1652
			fireCd = 0 -- 1652
		} -- 1652
	end -- 1652
end -- 1617
function Play.prototype.emit(self, name, data) -- 1658
	local ____self_events_95 = self.events -- 1658
	____self_events_95[#____self_events_95 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1659
	self.eventSeq = self.eventSeq + 1 -- 1660
	if #self.events > 256 then -- 1660
		table.remove(self.events, 1) -- 1662
	end -- 1662
end -- 1658
function Play.prototype.drainEvents(self) -- 1670
	local out = self.events -- 1671
	self.events = {} -- 1672
	return out -- 1673
end -- 1670
function Play.prototype.adoptEvents(self, events) -- 1682
	if #events == 0 then -- 1682
		return -- 1684
	end -- 1684
	local keep = {} -- 1686
	local i = 0 -- 1687
	do -- 1687
		i = 0 -- 1688
		while i < #events do -- 1688
			do -- 1688
				local e = events[i + 1] -- 1689
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1689
					goto __continue189 -- 1691
				end -- 1691
				keep[#keep + 1] = e -- 1693
			end -- 1693
			::__continue189:: -- 1693
			i = i + 1 -- 1688
		end -- 1688
	end -- 1688
	if #keep == 0 then -- 1688
		return -- 1696
	end -- 1696
	self.events = __TS__ArrayConcat(keep, self.events) -- 1698
	do -- 1698
		i = 0 -- 1699
		while i < #self.events do -- 1699
			self.events[i + 1].seq = i -- 1700
			i = i + 1 -- 1699
		end -- 1699
	end -- 1699
	self.eventSeq = #self.events -- 1702
end -- 1682
function Play.prototype.talentRank(self, talent) -- 1705
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1705
		return self.run.story.talents.ranks[talent] or 0 -- 1707
	end -- 1707
	return 0 -- 1709
end -- 1705
function Play.prototype.reloadNeedTicks(self) -- 1713
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1714
end -- 1713
function Play.prototype.getStoryTalentOffers(self) -- 1718
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1718
		return {} -- 1720
	end -- 1720
	local st = self.run.story.talents -- 1722
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1723
end -- 1718
function Play.prototype.getStoryTalentRanks(self) -- 1727
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1727
		return nil -- 1729
	end -- 1729
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1731
end -- 1727
function Play.prototype.getEscortAttempt(self) -- 1735
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1736
end -- 1735
function Play.prototype.chooseTalent(self, slot) -- 1739
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1739
		return false -- 1741
	end -- 1741
	local st = self.run.story.talents -- 1743
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1744
	if st == nil or talent == nil then -- 1744
		return false -- 1746
	end -- 1746
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1748
	st.offers = {} -- 1749
	self.talentModalActive = false -- 1750
	local extraMsg = "" -- 1751
	if talent == "vitality" then -- 1751
		self.maxHp = self.maxHp + 1 -- 1753
		self.hp = self.hp + 1 -- 1754
		self.run.story.maxHp = self.maxHp -- 1755
		self.run.story.hp = self.hp -- 1756
	elseif talent == "salvage" then -- 1756
		local inv = self.run.inventory -- 1758
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1758
			inv.wood = inv.wood + 1 -- 1760
			extraMsg = " · 得木纹筹×1" -- 1761
		else -- 1761
			inv.bell = inv.bell + 1 -- 1763
			extraMsg = " · 得铃纹筹×1" -- 1764
		end -- 1764
		self:syncCraftBench() -- 1766
	end -- 1766
	self.sessionDirty = true -- 1768
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1769
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1770
	return true -- 1771
end -- 1739
function Play.prototype.beginReload(self) -- 1778
	self.reloadT = self:reloadTicks() -- 1779
	local camp = self.room.campaign -- 1780
	if camp ~= nil and camp.reloadPuzzle == true then -- 1780
		self:openReloadPuzzle() -- 1782
	end -- 1782
end -- 1778
function Play.prototype.openReloadPuzzle(self) -- 1787
	self.jumpBufT = 0 -- 1788
	self.reloadOpen = true -- 1789
	self.reloadAnswerTicks = 0 -- 1790
	self.reloadWorldTicks = 0 -- 1791
	self.reloadPath = {RELOAD_START} -- 1792
	self.reloadPendingEffect = "" -- 1793
	self.reloadTryCount = self.reloadTryCount + 1 -- 1794
	self:emit( -- 1795
		"reloadOpen", -- 1795
		{ -- 1795
			tryCount = self.reloadTryCount, -- 1795
			needTicks = self:reloadNeedTicks() -- 1795
		} -- 1795
	) -- 1795
end -- 1787
function Play.prototype.closeReloadPuzzle(self) -- 1799
	self.reloadOpen = false -- 1800
	self.reloadAnswerTicks = 0 -- 1801
	self.reloadWorldTicks = 0 -- 1802
	self.reloadPath = {RELOAD_START} -- 1803
	self.reloadPendingEffect = "" -- 1804
end -- 1799
function Play.prototype.reloadTapNode(self, node) -- 1811
	if not self.reloadOpen then -- 1811
		return -- 1813
	end -- 1813
	local path = self.reloadPath -- 1815
	local last = path[#path] -- 1816
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1816
		self.reloadPath = {RELOAD_START} -- 1818
		self:emit("reloadInvalid", {node = node, at = last}) -- 1819
		return -- 1820
	end -- 1820
	path[#path + 1] = node -- 1822
	if node ~= RELOAD_TARGET then -- 1822
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1824
		return -- 1825
	end -- 1825
	if not reloadPathValid(path) then -- 1825
		self.reloadPath = {RELOAD_START} -- 1828
		self:emit("reloadInvalid", {node = node, at = last}) -- 1829
		return -- 1830
	end -- 1830
	self.reloadPendingEffect = reloadEffectOf(path) -- 1832
	self.reloadOpen = false -- 1833
	self.reloadT = 0 -- 1834
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1835
	self:flashSet( -- 1838
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1838
		1.4 -- 1838
	) -- 1838
end -- 1811
function Play.prototype.consumeReloadEffect(self) -- 1842
	local e = self.reloadPendingEffect -- 1843
	if e ~= "" then -- 1843
		self.reloadPendingEffect = "" -- 1845
	end -- 1845
	return e -- 1847
end -- 1842
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1854
	if count == nil then -- 1854
		count = 1 -- 1854
	end -- 1854
	if delayTicks == nil then -- 1854
		delayTicks = 60 -- 1854
	end -- 1854
	local best = -1 -- 1855
	local bestD = 1000000000 -- 1856
	local i = 0 -- 1857
	local woken = {} -- 1858
	local n = 0 -- 1859
	while n < count do -- 1859
		best = -1 -- 1861
		bestD = 1000000000 -- 1862
		do -- 1862
			i = 0 -- 1863
			while i < #self.enemies do -- 1863
				do -- 1863
					if woken[i] == true then -- 1863
						goto __continue223 -- 1865
					end -- 1865
					local e = self.enemies[i + 1] -- 1867
					if not e.alive then -- 1867
						goto __continue223 -- 1869
					end -- 1869
					local d = math.abs(e.x - from.x) -- 1871
					if d < bestD then -- 1871
						bestD = d -- 1873
						best = i -- 1874
					end -- 1874
				end -- 1874
				::__continue223:: -- 1874
				i = i + 1 -- 1863
			end -- 1863
		end -- 1863
		if best < 0 then -- 1863
			break -- 1878
		end -- 1878
		woken[best] = true -- 1880
		local e = self.enemies[best + 1] -- 1881
		e.awake = true -- 1882
		e.warnT = 0 -- 1883
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1884
		n = n + 1 -- 1885
	end -- 1885
	if n == 0 then -- 1885
		return -- 1888
	end -- 1888
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1890
end -- 1854
function Play.prototype.reloadTicks(self) -- 1893
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1894
end -- 1893
function Play.prototype.update(self, dt, input) -- 1897
	self:syncCraftBench() -- 1898
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1898
		self:closeCraftBench() -- 1900
		return -- 1901
	end -- 1901
	if input.pause.pressed then -- 1901
		self.paused = not self.paused -- 1904
	end -- 1904
	if self.flashT > 0 then -- 1904
		self.flashT = self.flashT - dt -- 1907
		if self.flashT <= 0 then -- 1907
			self.flash = "" -- 1909
		end -- 1909
	end -- 1909
	if self.traceT > 0 then -- 1909
		self.traceT = self.traceT - dt -- 1913
		if self.traceT <= 0 then -- 1913
			self.trace = nil -- 1915
		end -- 1915
	end -- 1915
	if self.paused then -- 1915
		self:updateCamera(dt) -- 1919
		return -- 1920
	end -- 1920
	if self.escortFailed then -- 1920
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1924
		self:updateCamera(dt) -- 1925
		return -- 1926
	end -- 1926
	if self.craftBench.active then -- 1926
		self:updateCamera(dt) -- 1931
		return -- 1932
	end -- 1932
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1932
		self:updateCamera(dt) -- 1936
		return -- 1937
	end -- 1937
	if self.reloadOpen then -- 1937
		local needTicks = self:reloadNeedTicks() -- 1943
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1944
		if self.reloadAnswerTicks > needTicks then -- 1944
			self.reloadOpen = false -- 1946
			self.reloadPendingEffect = "" -- 1947
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1948
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1949
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1949
			self:updateCamera(dt) -- 1951
			return -- 1952
		else -- 1952
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1954
		end -- 1954
	end -- 1954
	self.ticks = self.ticks + 1 -- 1958
	if self.invulnT > 0 then -- 1958
		self.invulnT = self.invulnT - 1 -- 1962
	end -- 1962
	if self.isCampaign then -- 1962
		local ____self_run_96, ____ticks_97 = self.run, "ticks" -- 1962
		____self_run_96[____ticks_97] = ____self_run_96[____ticks_97] + 1 -- 1965
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1966
	end -- 1966
	local p = self.player -- 1968
	self:stepPlayer(p, dt, input) -- 1969
	self:refreshCover(p, input) -- 1971
	if self.carryOn then -- 1971
		self:carryPose() -- 1973
	end -- 1973
	if self.isCampaign then -- 1973
		self:stepCampaign(dt, input) -- 1976
		if not self.carryOn then -- 1976
			self:stepCampaignPartner(dt) -- 1978
		end -- 1978
	end -- 1978
	self:stepEnemies(dt, input) -- 1983
	if not self.isCampaign then -- 1983
		self:stepStory(dt, input) -- 1985
		self:stepEscort(dt, input) -- 1986
		self:stepVillage(dt, input) -- 1987
		self:stepChase(dt, input) -- 1988
		self:stepInteract(dt, input) -- 1989
	end -- 1989
	self:updateGate() -- 1991
	self:updateCamera(dt) -- 1992
	self:syncStory() -- 1994
end -- 1897
function Play.prototype.isEnemyLineClear(self, index) -- 1998
	local e = self.enemies[index + 1] -- 1999
	if e == nil or not e.alive then -- 1999
		return false -- 2001
	end -- 2001
	if self.reloadPendingEffect == "light" then -- 2001
		return true -- 2004
	end -- 2004
	local a = self.player -- 2006
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2007
	local muzzleY = a.y + a.h * 0.72 -- 2008
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2009
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2010
	local tx = e.x -- 2011
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2012
	local targetDepth = e.depth or 0 -- 2013
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2014
	local dx = tx - ox -- 2015
	local dy = ty - oy -- 2016
	local dist = math.sqrt(dx * dx + dy * dy) -- 2017
	if dist < 1 then -- 2017
		return true -- 2019
	end -- 2019
	local ndx = dx / dist -- 2021
	local ndy = dy / dist -- 2022
	local dDepth = (targetDepth - a.depth) / dist -- 2023
	local solid = self:raycastSolid({ -- 2024
		x = ox, -- 2025
		y = muzzleY, -- 2026
		dx = ndx, -- 2027
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2028
		depth = a.depth, -- 2029
		dDepth = dDepth -- 2030
	}) -- 2030
	return solid.t < 0 or solid.t >= dist - 8 -- 2032
end -- 1998
function Play.prototype.isUnderLowCeiling(self) -- 2036
	return self.childMode and self:needsCrouch(self.player) -- 2037
end -- 2036
function Play.prototype.canUseAmmoPack(self) -- 2041
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2042
end -- 2041
function Play.prototype.useAmmoPack(self) -- 2047
	if not self:canUseAmmoPack() then -- 2047
		return false -- 2049
	end -- 2049
	local inv = self.run.inventory -- 2051
	self.reloadT = 0 -- 2052
	self:closeReloadPuzzle() -- 2053
	inv.ammo = inv.ammo - 1 -- 2054
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2055
	self:log("用备用弹包") -- 2056
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2057
	return true -- 2058
end -- 2047
function Play.prototype.needsCrouch(self, a) -- 2062
	for ____, box in ipairs(self.boxes) do -- 2063
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2063
			return true -- 2068
		end -- 2068
	end -- 2068
	return false -- 2071
end -- 2062
function Play.prototype.coverAt(self, a) -- 2078
	local best = nil -- 2079
	local bestGap = 24 -- 2080
	local half = a.w / 2 -- 2081
	local i = 0 -- 2082
	do -- 2082
		i = 0 -- 2083
		while i < #self.boxes do -- 2083
			do -- 2083
				local b = self.boxes[i + 1] -- 2084
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2084
					goto __continue265 -- 2086
				end -- 2086
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2086
					goto __continue265 -- 2089
				end -- 2089
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2091
				if gap < bestGap then -- 2091
					bestGap = gap -- 2093
					best = b -- 2094
				end -- 2094
			end -- 2094
			::__continue265:: -- 2094
			i = i + 1 -- 2083
		end -- 2083
	end -- 2083
	return best -- 2097
end -- 2078
function Play.prototype.nearCover(self, a) -- 2100
	return self:coverAt(a) ~= nil -- 2101
end -- 2100
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2105
	if enemy == nil then -- 2105
		return false -- 2107
	end -- 2107
	local fromRight = enemy.x >= a.x -- 2109
	local edge = fromRight and b.x0 or b.x1 -- 2110
	local ____fromRight_98 -- 2111
	if fromRight then -- 2111
		____fromRight_98 = edge >= a.x - 0.001 and edge <= enemy.x -- 2111
	else -- 2111
		____fromRight_98 = edge <= a.x + 0.001 and edge >= enemy.x -- 2112
	end -- 2112
	local between = ____fromRight_98 -- 2111
	local separation = enemy.x - a.x -- 2113
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2114
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2115
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2116
end -- 2105
function Play.prototype.nearestEnemy(self, a) -- 2119
	local best -- 2120
	local bestD = 1000000000 -- 2121
	local i = 0 -- 2122
	do -- 2122
		i = 0 -- 2123
		while i < #self.enemies do -- 2123
			do -- 2123
				local e = self.enemies[i + 1] -- 2124
				if not e.alive then -- 2124
					goto __continue274 -- 2126
				end -- 2126
				local d = math.abs(e.x - a.x) -- 2128
				if d < bestD then -- 2128
					bestD = d -- 2130
					best = e -- 2131
				end -- 2131
			end -- 2131
			::__continue274:: -- 2131
			i = i + 1 -- 2123
		end -- 2123
	end -- 2123
	return best -- 2134
end -- 2119
function Play.prototype.refreshCover(self, a, input) -- 2138
	if self.childMode then -- 2138
		self.coverNear = false -- 2140
		self.coverHug = false -- 2141
		self.coverEntity = "" -- 2142
		self.coverBlocking = false -- 2143
		a.covered = false -- 2144
		return -- 2145
	end -- 2145
	local b = self:coverAt(a) -- 2147
	self.coverNear = b ~= nil -- 2148
	a.covered = self.coverNear and input.cover.held -- 2149
	self.coverHug = a.covered -- 2150
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2151
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2152
		b, -- 2152
		a, -- 2152
		self:nearestEnemy(a) -- 2152
	) -- 2152
end -- 2138
function Play.prototype.cartHandleInReach(self, a) -- 2156
	if a == nil then -- 2156
		a = self.player -- 2156
	end -- 2156
	local c = self.room.cart -- 2157
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2157
		return false -- 2159
	end -- 2159
	local handleX = self.cartAxle + c.handleOffset -- 2161
	local ____table_childMode_99 -- 2162
	if self.childMode then -- 2162
		____table_childMode_99 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2163
	else -- 2163
		____table_childMode_99 = inReachDepth(a.depth, c.depth or 0) -- 2164
	end -- 2164
	local depthOk = ____table_childMode_99 -- 2162
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2165
end -- 2156
function Play.prototype.nearLowLedge(self, a, facing) -- 2170
	if facing == nil then -- 2170
		facing = a.facing -- 2170
	end -- 2170
	local reach = 26 -- 2171
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2172
	local x1 = x0 + reach -- 2173
	local i = 0 -- 2174
	do -- 2174
		i = 0 -- 2175
		while i < #self.boxes do -- 2175
			do -- 2175
				local b = self.boxes[i + 1] -- 2176
				if b.passable or b.broken or b.hidden or b.soft then -- 2176
					goto __continue283 -- 2177
				end -- 2177
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2177
					goto __continue283 -- 2179
				end -- 2179
				local rise = b.y1 - a.y -- 2181
				if rise > 0 and rise <= LEDGE_RISE then -- 2181
					return true -- 2183
				end -- 2183
			end -- 2183
			::__continue283:: -- 2183
			i = i + 1 -- 2175
		end -- 2175
	end -- 2175
	return false -- 2186
end -- 2170
function Play.prototype.stepPlayer(self, a, dt, input) -- 2189
	a.depthSpeed = 0 -- 2190
	if not a.alive then -- 2190
		return -- 2192
	end -- 2192
	local isChild = self.childMode -- 2194
	local lowArch = isChild and self:needsCrouch(a) -- 2196
	if self:storyLocked() then -- 2196
		a.vx = 0 -- 2199
		a.crouch = isChild and lowArch -- 2200
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2201
		self.coyoteT = 0 -- 2202
		self.jumpBufT = 0 -- 2203
		self.playerJumped = false -- 2204
		self.jumpCutActive = false -- 2205
		self:fallY(a, dt) -- 2206
		return -- 2207
	end -- 2207
	if not isChild and self.escort.state == "calming" then -- 2207
		a.crouch = false -- 2211
		a.h = SOLDIER_H -- 2212
		a.vx = 0 -- 2213
		self.coyoteT = 0 -- 2214
		self.jumpBufT = 0 -- 2215
		self.playerJumped = false -- 2216
		self.jumpCutActive = false -- 2217
		self:fallY(a, dt) -- 2218
		return -- 2219
	end -- 2219
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2221
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2222
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2223
	local nearCover = not isChild and self:nearCover(a) -- 2224
	a.covered = nearCover and input.cover.held -- 2225
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2227
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2228
	if a.onGround then -- 2228
		self.coyoteT = 0.09 -- 2232
		self.playerJumped = false -- 2233
		self.jumpCutActive = false -- 2234
	else -- 2234
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2236
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2236
			self.jumpCutActive = true -- 2238
		end -- 2238
	end -- 2238
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2238
		self.jumpBufT = 0 -- 2242
	elseif input.jump.pressed then -- 2242
		self.jumpBufT = 0.1 -- 2244
		self.bufferedJumpReleased = input.jump.released -- 2245
	else -- 2245
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2247
		if self.jumpBufT > 0 and input.jump.released then -- 2247
			self.bufferedJumpReleased = true -- 2248
		end -- 2248
	end -- 2248
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2248
		a.rollT = 0 -- 2253
	end -- 2253
	if a.rollT > 0 then -- 2253
		if a.rollT <= 0.075 then -- 2253
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2253
				a.rollT = 0 -- 2257
				self.jumpBufT = 0 -- 2258
				self:shoot(a) -- 2259
				return -- 2260
			end -- 2260
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2260
				a.rollT = 0 -- 2263
				a.vy = SOLDIER_JUMP -- 2264
				a.onGround = false -- 2265
				self.coyoteT = 0 -- 2266
				self.jumpBufT = 0 -- 2267
				self.playerJumped = true -- 2268
				self.jumpCutActive = self.bufferedJumpReleased -- 2269
				self:flashSet("翻上去", 0.3) -- 2270
				return -- 2271
			end -- 2271
		end -- 2271
		local rollStep = math.min(dt, a.rollT) -- 2274
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2275
		local curveMul = 1.28 - 0.56 * progress -- 2276
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2277
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2278
		a.vx = a.facing * rollSpd * curveMul -- 2279
		self:slideX(a, a.vx * rollStep) -- 2280
		self:fallY(a, dt, true) -- 2281
		if a.rollT <= 0 then -- 2281
			self:flashSet("翻滚结束", 0.5) -- 2283
		end -- 2283
		return -- 2285
	end -- 2285
	if not isChild and self.jumpBufT > 0 then -- 2285
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2289
		local vault = self:nearLowLedge(a, facing) -- 2290
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2291
		if canVault then -- 2291
			a.facing = facing -- 2293
			self.jumpBufT = 0 -- 2294
			a.vy = SOLDIER_JUMP -- 2295
			a.onGround = false -- 2296
			self.coyoteT = 0 -- 2297
			self.playerJumped = true -- 2298
			self.jumpCutActive = self.bufferedJumpReleased -- 2299
			self:flashSet("翻上去", 0.3) -- 2300
			return -- 2301
		end -- 2301
		if a.onGround then -- 2301
			a.facing = facing -- 2304
			self.jumpBufT = 0 -- 2305
			a.rollT = ROLL_TIME -- 2306
			self:flashSet("翻滚", 0.3) -- 2307
			return -- 2308
		end -- 2308
	end -- 2308
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2312
	if isChild then -- 2312
		if input.cover.held then -- 2312
			speed = CHILD_SLOW -- 2315
		end -- 2315
		if a.crouch then -- 2315
			speed = CHILD_SLOW -- 2318
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2318
			speed = CHILD_SPEED * 1.22 -- 2322
		end -- 2322
	else -- 2322
		if self:isEscortRoom() then -- 2322
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2326
		end -- 2326
		if a.covered then -- 2326
			speed = speed * 0.45 -- 2329
		end -- 2329
	end -- 2329
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2334
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2335
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2337
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2338
	if dir ~= 0 then -- 2338
		a.facing = dir > 0 and 1 or -1 -- 2340
	end -- 2340
	local targetVx = dir * speed * diagonal -- 2343
	if handsBusy then -- 2343
		a.vx = 0 -- 2345
	elseif dir ~= 0 then -- 2345
		local reversing = a.vx * targetVx < -1 -- 2347
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2348
		local maxStep = speed / rampTime * dt -- 2349
		local diffVx = targetVx - a.vx -- 2350
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2351
	else -- 2351
		local stopTime = a.onGround and 0.04 or 0.08 -- 2353
		local maxDecel = speed / stopTime * dt -- 2354
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2355
	end -- 2355
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2359
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2359
		a.vy = CHILD_JUMP -- 2361
		a.onGround = false -- 2362
		self.coyoteT = 0 -- 2363
		self.jumpBufT = 0 -- 2364
		self.playerJumped = true -- 2365
		self.jumpCutActive = self.bufferedJumpReleased -- 2366
		self:flashSet("跳", 0.25) -- 2367
	end -- 2367
	local previousDepth = a.depth -- 2371
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2372
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2373
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2374
	self:slideX(a, a.vx * dt) -- 2375
	self:fallY(a, dt, true) -- 2376
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2376
		self:shoot(a) -- 2380
	end -- 2380
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2383
	local ____temp_102 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2384
	if ____temp_102 then -- 2384
		local ____opt_100 = self.room.campaign -- 2384
		____temp_102 = (____opt_100 and ____opt_100.reloadPuzzle) == true -- 2384
	end -- 2384
	if ____temp_102 and wantManualReload then -- 2384
		input.uiRightPressed = false -- 2386
		self:beginReload() -- 2387
	end -- 2387
end -- 2189
function Play.prototype.stepPartner(self, p, dt) -- 2392
	local a = self.partner -- 2393
	if not a.alive then -- 2393
		return -- 2395
	end -- 2395
	a.crouch = false -- 2397
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2398
	a.vx = 0 -- 2399
	a.depthSpeed = 0 -- 2400
	self:fallY(a, dt) -- 2401
end -- 2392
function Play.prototype.stepEscort(self, dt, input) -- 2408
	local a = self.partner -- 2409
	a.depthSpeed = 0 -- 2410
	if not a.alive then -- 2410
		return -- 2412
	end -- 2412
	if self.room.key == "gatepath" then -- 2412
		if self.carryOn then -- 2412
			return -- 2417
		end -- 2417
		local p = self.player -- 2420
		a.depth = p.depth -- 2421
		a.facing = p.facing -- 2422
		a.crouch = false -- 2423
		a.h = CHILD_H -- 2424
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2425
		a.y = p.y -- 2426
		a.vy = 0 -- 2427
		a.vx = p.vx -- 2428
		a.onGround = p.onGround -- 2429
		return -- 2430
	end -- 2430
	if not self:escortOn() then -- 2430
		a.vx = 0 -- 2433
		self:fallY(a, dt) -- 2434
		return -- 2435
	end -- 2435
	local p = self.player -- 2437
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2438
	local hadKnock1 = self.escort.knock1 -- 2439
	local hadKnock2 = self.escort.knock2 -- 2440
	self.calmConsumed = self.escort:update( -- 2441
		input, -- 2441
		p.x, -- 2441
		p.facing, -- 2441
		a.x, -- 2441
		dist -- 2441
	) -- 2441
	if not hadKnock1 and self.escort.knock1 then -- 2441
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2444
	end -- 2444
	if not hadKnock2 and self.escort.knock2 then -- 2444
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2447
	end -- 2447
	a.crouch = self.escort.crouchPose -- 2449
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2450
	if not self.escort.stopped then -- 2450
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2452
		local previousDepth = a.depth -- 2453
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2454
		local distance = math.max( -- 2455
			-travel, -- 2455
			math.min(travel, targetDepth - previousDepth) -- 2455
		) -- 2455
		self:slideDepth(a, distance) -- 2456
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2457
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2457
			a.vy = CHILD_JUMP -- 2459
			a.onGround = false -- 2460
		end -- 2460
	end -- 2460
	local dir = self.escort:moveDir(a.x) -- 2463
	a.vx = dir * CHILD_SPEED -- 2464
	if dir ~= 0 then -- 2464
		a.facing = dir -- 2466
		local before = a.x -- 2467
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2468
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2468
			a.vy = CHILD_JUMP -- 2471
			a.onGround = false -- 2472
		end -- 2472
	end -- 2472
	self:fallY(a, dt) -- 2475
end -- 2408
function Play.prototype.escortOn(self) -- 2479
	if self.room.key == "checkpoint" then -- 2479
		return true -- 2481
	end -- 2481
	if self.room.key == "gatepath" then -- 2481
		return true -- 2484
	end -- 2484
	if self.room.key == "prologue" then -- 2484
		return self.phase == "prologue-follow" -- 2487
	end -- 2487
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2487
		return true -- 2491
	end -- 2491
	return self.room.key == "street" -- 2493
end -- 2479
function Play.prototype.storyLocked(self) -- 2497
	if self.caughtT > 0 then -- 2497
		return true -- 2499
	end -- 2499
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2499
		return true -- 2503
	end -- 2503
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2503
		return true -- 2506
	end -- 2506
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2506
		return true -- 2509
	end -- 2509
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2509
		return true -- 2512
	end -- 2512
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2512
		return true -- 2515
	end -- 2515
	if self.craftBench.active then -- 2515
		return true -- 2519
	end -- 2519
	return false -- 2521
end -- 2497
function Play.prototype.swapToChild(self, x) -- 2525
	local tmp = self.player -- 2526
	self.player = self.partner -- 2527
	self.partner = tmp -- 2528
	self.childMode = true -- 2529
	self.player.alive = true -- 2530
	self.player.x = self.ox + x -- 2531
	self.player.y = 0 -- 2532
	self.player.depth = 0 -- 2533
	self.player.depthSpeed = 0 -- 2534
	self.player.vy = 0 -- 2535
	self.player.vx = 0 -- 2536
	self.player.onGround = true -- 2537
	self.player.crouch = false -- 2538
	self.player.h = CHILD_H -- 2539
	self.player.facing = 1 -- 2540
	self.player.rollT = 0 -- 2541
	self.coyoteT = 0 -- 2542
	self.jumpBufT = 0 -- 2543
	self.playerJumped = false -- 2544
	self.jumpCutActive = false -- 2545
	self.partner.alive = true -- 2546
	self.cam.x = self.player.x -- 2547
end -- 2525
function Play.prototype.swapToSoldier(self, x, childX) -- 2551
	local tmp = self.player -- 2552
	self.player = self.partner -- 2553
	self.partner = tmp -- 2554
	self.childMode = false -- 2555
	self.player.alive = true -- 2556
	self.player.x = self.ox + x -- 2557
	self.player.y = 0 -- 2558
	self.player.depth = 0 -- 2559
	self.player.depthSpeed = 0 -- 2560
	self.player.vy = 0 -- 2561
	self.player.vx = 0 -- 2562
	self.player.onGround = true -- 2563
	self.player.crouch = false -- 2564
	self.player.h = SOLDIER_H -- 2565
	self.player.facing = 1 -- 2566
	self.player.rollT = 0 -- 2567
	self.coyoteT = 0 -- 2568
	self.jumpBufT = 0 -- 2569
	self.playerJumped = false -- 2570
	self.jumpCutActive = false -- 2571
	self.partner.alive = true -- 2572
	self.partner.x = self.ox + childX -- 2573
	self.partner.y = 0 -- 2574
	self.partner.depth = 0 -- 2575
	self.partner.depthSpeed = 0 -- 2576
	self.partner.vx = 0 -- 2577
	self.partner.vy = 0 -- 2578
	self.partner.onGround = true -- 2579
	self.partner.crouch = true -- 2580
	self.partner.h = CHILD_CROUCH_H -- 2581
	self.cam.x = self.player.x -- 2582
end -- 2551
function Play.prototype.stepStory(self, dt, input) -- 2586
	if self.room.key == "prologue" then -- 2586
		self:stepPrologue(dt, input) -- 2588
	elseif self.room.key == "street" then -- 2588
		self:stepStreet(dt, input) -- 2590
	elseif self.room.key == "gate" then -- 2590
		self:stepGate(dt, input) -- 2592
	elseif self.room.key == "gatepath" then -- 2592
		self:stepGatePath() -- 2594
	elseif self.room.key == "tower" then -- 2594
		self:stepTower(dt, input) -- 2596
	elseif self.room.key == "museum" then -- 2596
		self:stepMuseum(dt, input) -- 2598
	end -- 2598
end -- 2586
function Play.prototype.canPersistProgress(self) -- 2604
	return not self.isCampaign and self.run.source == "official" -- 2605
end -- 2604
function Play.prototype.wellWindow(self) -- 2609
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2610
end -- 2609
function Play.prototype.nearWell(self) -- 2615
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2616
end -- 2615
function Play.prototype.pickWell(self) -- 2624
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2624
		return false -- 2626
	end -- 2626
	self.phase = "prologue-well" -- 2628
	self.phaseTick = 0 -- 2629
	self.wellOpen = false -- 2630
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2631
	self:log("旧井拾取") -- 2632
	return true -- 2633
end -- 2624
function Play.prototype.stepPrologue(self, dt, input) -- 2636
	local child = self.partner -- 2637
	if self.museumReturn then -- 2637
		self.museumReturn = false -- 2640
		self.phase = "prologue-wait" -- 2641
		self.phaseTick = 0 -- 2642
		self.player.x = self.ox + 260 -- 2643
		self.player.y = 0 -- 2644
		self.player.depth = 0 -- 2645
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2646
	end -- 2646
	if self.phase == "prologue-wake" then -- 2646
		self.introTick = self.introTick + 1 -- 2650
		if self.introTick == 60 then -- 2650
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2652
		end -- 2652
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2652
			self.phase = "prologue-shadow" -- 2655
			self.introTick = 0 -- 2656
			self:flashSet("门缝里两道影子", 1.2) -- 2657
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2658
		end -- 2658
		return -- 2660
	end -- 2660
	if self.phase == "prologue-shadow" then -- 2660
		self.introTick = self.introTick + 1 -- 2663
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2663
			self.phase = "prologue-escape" -- 2666
			self.introTick = 0 -- 2667
			self.escapeRemaining = self.escapeDuration -- 2668
			self.escapeRetryCount = 0 -- 2669
			self:swapToChild(100) -- 2670
			self:flashSet( -- 2671
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2671
				1.6 -- 2671
			) -- 2671
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2672
		end -- 2672
		return -- 2676
	end -- 2676
	if self.phase == "prologue-escape" then -- 2676
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2679
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2679
			self.phase = "prologue-hide" -- 2682
			self.introTick = 0 -- 2683
			self.player.vx = 0 -- 2684
			self.player.crouch = true -- 2685
			self.player.h = CHILD_CROUCH_H -- 2686
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2687
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2688
			return -- 2692
		end -- 2692
		if self.escapeRemaining <= 0 then -- 2692
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2696
			self.player.x = self.ox + 100 -- 2697
			self.player.y = 0 -- 2698
			self.player.depth = 0 -- 2699
			self.player.vx = 0 -- 2700
			self.player.vy = 0 -- 2701
			self.escapeRemaining = self.escapeDuration -- 2702
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2703
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2704
			return -- 2705
		end -- 2705
		return -- 2707
	end -- 2707
	if self.phase == "prologue-hide" then -- 2707
		self.introTick = self.introTick + 1 -- 2710
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2710
			self.phase = "prologue-wait" -- 2713
			self.phaseTick = 0 -- 2714
			self.introTick = 0 -- 2715
			self:swapToSoldier(260, 300) -- 2716
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2717
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2718
		end -- 2718
		return -- 2720
	end -- 2720
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2723
	if self.phase == "prologue-wait" then -- 2723
		child.crouch = true -- 2725
		child.h = CHILD_CROUCH_H -- 2726
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2726
			self:pickWell() -- 2728
			return -- 2729
		end -- 2729
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2729
			self.archive.museumPhase = "well_reflect" -- 2734
			self.archiveDirty = true -- 2735
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2736
			return -- 2737
		end -- 2737
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2739
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2741
		if near and input.interact.pressed then -- 2741
			self.phase = "prologue-give" -- 2743
			self.phaseTick = 0 -- 2744
			self:flashSet("递出针套", 1) -- 2745
		end -- 2745
		return -- 2747
	end -- 2747
	if self.phase == "prologue-well" then -- 2747
		self.phaseTick = self.phaseTick + 1 -- 2751
		if self.phaseTick == 12 then -- 2751
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2753
		elseif self.phaseTick >= 30 then -- 2753
			self.phase = "prologue-wait" -- 2755
			self.phaseTick = 0 -- 2756
			self.wellTaken = true -- 2757
			self.wellOpen = false -- 2758
			self.run.archive.artifactOwned = true -- 2759
			self.archiveDirty = true -- 2760
			self:emit("artifactFound", { -- 2761
				x = self.ox + self.wellX, -- 2762
				y = 0, -- 2762
				room = "prologue", -- 2762
				once = true, -- 2762
				source = self.run.source -- 2763
			}) -- 2763
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2765
			self:log("井底取到时间穿梭器") -- 2766
		end -- 2766
		return -- 2768
	end -- 2768
	if self.phase == "prologue-give" then -- 2768
		self.phaseTick = self.phaseTick + 1 -- 2771
		if self.phaseTick == 36 then -- 2771
			self:flashSet("针套递过去", 0.9) -- 2773
		elseif self.phaseTick == 108 then -- 2773
			self:flashSet("纸条塞进针套", 1) -- 2775
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2775
			self.phase = "prologue-follow" -- 2777
			self.phaseTick = 0 -- 2778
			child.crouch = false -- 2779
			child.h = CHILD_H -- 2780
			self:flashSet("她跟上了", 1.2) -- 2781
		end -- 2781
		return -- 2783
	end -- 2783
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2783
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2787
		self:requestRoom(next, "序章跟到门口") -- 2788
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2789
	end -- 2789
end -- 2636
function Play.prototype.stepStreet(self, dt, input) -- 2794
	local p = self.player -- 2795
	local c = self.partner -- 2796
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2796
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2798
		self:requestRoom(next, "两人都到街尾") -- 2799
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2800
	end -- 2800
end -- 2794
function Play.prototype.spawnGateWave(self) -- 2804
	local ____self_103, ____gateSpawned_104 = self, "gateSpawned" -- 2804
	local ____self_gateSpawned_105 = ____self_103[____gateSpawned_104] -- 2804
	____self_103[____gateSpawned_104] = ____self_gateSpawned_105 + 1 -- 2805
	local idx = ____self_gateSpawned_105 -- 2805
	local enemy = { -- 2806
		x = self.ox + 620 + idx * 62, -- 2807
		y = 0, -- 2807
		w = 26, -- 2807
		h = 84, -- 2807
		alive = true, -- 2808
		hitT = 0, -- 2808
		warnT = 0, -- 2808
		fireCd = 90 + idx * 45 -- 2808
	} -- 2808
	local ____self_enemies_106 = self.enemies -- 2808
	____self_enemies_106[#____self_enemies_106 + 1] = enemy -- 2810
	return enemy -- 2811
end -- 2804
function Play.prototype.restoreGateSession(self, s) -- 2815
	local ____opt_107 = self.room.story -- 2815
	local g = ____opt_107 and ____opt_107.gate -- 2816
	if g == nil then -- 2816
		return -- 2817
	end -- 2817
	self.gateFailCount = s.gateFailCount or 0 -- 2818
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2818
		return -- 2819
	end -- 2819
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2820
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2821
	self.gateRestartArmed = not self.gateNeedConfirm -- 2822
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2822
		return -- 2823
	end -- 2823
	self.partner.x = g.waitX -- 2824
	if s.phase ~= "gate-hold" then -- 2824
		return -- 2825
	end -- 2825
	self.phase = "gate-hold" -- 2826
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2827
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2827
		local ____opt_109 = s.gateEnemies -- 2827
		local saved = ____opt_109 and ____opt_109[self.gateSpawned + 1] -- 2829
		local enemy = self:spawnGateWave() -- 2830
		if saved ~= nil then -- 2830
			enemy.x = math.max( -- 2833
				self.room.minX, -- 2833
				math.min(self.room.maxX, saved.x) -- 2833
			) -- 2833
			enemy.alive = saved.alive -- 2834
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2835
			enemy.fireCd = saved.fireCd -- 2836
		end -- 2836
	end -- 2836
end -- 2815
function Play.prototype.stepGate(self, dt, input) -- 2842
	local ____temp_111 -- 2843
	if self.room.story == nil then -- 2843
		____temp_111 = nil -- 2843
	else -- 2843
		____temp_111 = self.room.story.gate -- 2843
	end -- 2843
	local g = ____temp_111 -- 2843
	if g == nil then -- 2843
		return -- 2845
	end -- 2845
	local p = self.player -- 2847
	if self.phase == "gate-idle" then -- 2847
		local a = self.partner -- 2850
		local gap = g.waitX - a.x -- 2851
		if math.abs(gap) > 3 then -- 2851
			a.facing = gap > 0 and 1 or -1 -- 2853
			a.vx = a.facing * CHILD_SPEED -- 2854
			local beforeX = a.x -- 2855
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2856
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2856
				a.vy = CHILD_JUMP -- 2858
				a.onGround = false -- 2859
			end -- 2859
			self:fallY(a, dt) -- 2861
		else -- 2861
			a.vx = 0 -- 2863
			a.x = g.waitX -- 2864
		end -- 2864
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2867
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2868
		if self.gateNeedConfirm then -- 2868
			if not input.interact.held then -- 2868
				self.gateRestartArmed = true -- 2873
			end -- 2873
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2873
				self.gateNeedConfirm = false -- 2876
				self.gateRestartArmed = true -- 2877
				self.phase = "gate-hold" -- 2878
				self.gateTick = 0 -- 2879
				self.gateSpawned = 0 -- 2880
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2881
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2882
			end -- 2882
			return -- 2884
		end -- 2884
		if atWinch and atWait then -- 2884
			self.phase = "gate-hold" -- 2887
			self.gateTick = 0 -- 2888
			self.gateSpawned = 0 -- 2889
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2890
		end -- 2890
		return -- 2892
	end -- 2892
	if self.phase == "gate-hold" then -- 2892
		self.gateTick = self.gateTick + 1 -- 2895
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2895
			local idx = self.gateSpawned -- 2898
			self:spawnGateWave() -- 2899
			self:flashSet( -- 2900
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2900
				0.9 -- 2900
			) -- 2900
		end -- 2900
		if self.gateTick == 900 then -- 2900
			self:flashSet("棚布落下", 1) -- 2903
		elseif self.gateTick == 2100 then -- 2903
			self:flashSet("门底透进冷光了", 1) -- 2905
		end -- 2905
		if self.gateTick >= g.holdTicks then -- 2905
			self:captureGateBlood() -- 2910
			self.phase = "gate-send" -- 2911
			self.phaseTick = 0 -- 2912
			self.enemies = {} -- 2914
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2915
		end -- 2915
		return -- 2917
	end -- 2917
	if self.phase == "gate-send" then -- 2917
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2920
		if near and input.interact.pressed then -- 2920
			self:commitRoute() -- 2924
			self:swapToChild(g.doorX + 30) -- 2925
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2926
			self.phaseTick = 0 -- 2927
			self.countTick = 0 -- 2928
			self.countArmed = false -- 2930
			self.countPrevMove = input.moveX -- 2931
			self:flashSet("门开了 · 送她出去", 1.8) -- 2932
		end -- 2932
		return -- 2934
	end -- 2934
	if self.phase == "gate-farewell" then -- 2934
		self.phaseTick = self.phaseTick + 1 -- 2937
		self.countPrevMove = input.moveX -- 2938
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2938
			self.phase = "gate-count" -- 2940
			self.phaseTick = 0 -- 2941
			self.countTick = 0 -- 2942
			self.countArmed = false -- 2943
		end -- 2943
		return -- 2945
	end -- 2945
	if self.phase == "gate-count" then -- 2945
		self.countTick = self.countTick + 1 -- 2948
		if self.countTick == 360 then -- 2948
			self:flashSet("门关上", 0.9) -- 2950
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2950
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2952
			if self.storyRoute == "soldier" then -- 2952
				self.phase = "gate-wait" -- 2958
				self.phaseTick = 0 -- 2959
				self.knocks = 1 -- 2960
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2961
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2963
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2964
			else -- 2964
				self:flashSet("数到二十", 2.2) -- 2966
			end -- 2966
		end -- 2966
		local prevMove = self.countPrevMove -- 2971
		self.countPrevMove = input.moveX -- 2972
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2972
			if prevMove <= 0 and input.moveX > 0 then -- 2972
				self.countArmed = true -- 2975
			end -- 2975
			if self.countArmed and input.moveX > 0 then -- 2975
				self.phase = "gate-walk" -- 2978
				self.phaseTick = 0 -- 2979
				self:flashSet("她迈出第一步", 1.4) -- 2980
				self:emit("storyExit", { -- 2981
					route = "child", -- 2981
					via = "walk", -- 2981
					countTick = self.countTick, -- 2981
					hp = self.hp, -- 2981
					maxHp = self.maxHp -- 2981
				}) -- 2981
			end -- 2981
		end -- 2981
		return -- 2984
	end -- 2984
	if self.phase == "gate-wait" then -- 2984
		self.phaseTick = self.phaseTick + 1 -- 2988
		if self.phaseTick == 12 then -- 2988
			self.knocks = 2 -- 2990
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2991
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2992
		end -- 2992
		local held = input.interact.held or self.intentGateReunionHold -- 2994
		if not held then -- 2994
			if self.handTicks > 0 then -- 2994
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2997
			end -- 2997
			self.handTicks = 0 -- 2999
			self.handArmed = true -- 3000
			return -- 3001
		end -- 3001
		if self.handArmed then -- 3001
			self.handTicks = self.handTicks + 1 -- 3004
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3004
				self.intentGateReunionHold = false -- 3006
				self.phase = "gate-hand" -- 3007
				self.phaseTick = 0 -- 3008
				self.handDone = true -- 3009
				self.tied = true -- 3010
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3011
				if not self.lineSaid then -- 3011
					self.lineSaid = true -- 3013
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3014
				end -- 3014
				self:flashSet("我们走吧。", 3) -- 3016
			end -- 3016
		end -- 3016
		return -- 3019
	end -- 3019
	if self.phase == "gate-hand" then -- 3019
		self.phaseTick = self.phaseTick + 1 -- 3023
		if self.phaseTick == 30 then -- 3023
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3025
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3025
			self:emit("storyExit", { -- 3027
				route = "soldier", -- 3027
				via = "hand", -- 3027
				handTicks = self.handTicks, -- 3027
				hp = self.hp, -- 3027
				maxHp = self.maxHp -- 3027
			}) -- 3027
			self:requestRoom("gatepath", "牵手同行") -- 3028
		end -- 3028
		return -- 3030
	end -- 3030
	if self.phase == "gate-walk" then -- 3030
		if self.player.x >= g.exitX then -- 3030
			self:requestRoom("outside", "走出城门") -- 3035
			self:flashSet("出城门 · 城外", 1.4) -- 3036
		end -- 3036
	end -- 3036
end -- 2842
function Play.prototype.captureGateBlood(self) -- 3045
	self.hpAtGate = self.hp -- 3046
	self.maxHpAtGate = self.maxHp -- 3047
end -- 3045
function Play.prototype.commitRoute(self) -- 3054
	if self.storySettled then -- 3054
		return -- 3056
	end -- 3056
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3058
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3059
	self.hpAtGate = hp -- 3060
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3061
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3062
	self.storySettled = true -- 3063
	self.sessionDirty = true -- 3064
	self:emit("storyRouteLocked", { -- 3065
		route = self.storyRoute, -- 3066
		hp = self.hp, -- 3066
		maxHp = self.maxHp, -- 3066
		hpAtGate = self.hpAtGate, -- 3067
		maxHpAtGate = self.maxHpAtGate -- 3067
	}) -- 3067
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3069
end -- 3054
function Play.prototype.syncStory(self) -- 3073
	local s = self.run.story -- 3074
	if s == nil then -- 3074
		return -- 3076
	end -- 3076
	s.hp = self.hp -- 3078
	s.maxHp = self.maxHp -- 3079
	s.route = self.storyRoute -- 3080
	s.settled = self.storySettled -- 3081
	s.hpAtGate = self.hpAtGate -- 3082
	s.maxHpAtGate = self.maxHpAtGate -- 3083
	s.handDone = self.handDone -- 3084
	s.lineSaid = self.lineSaid -- 3085
	s.tied = self.tied -- 3086
	s.carry = self.carryOn -- 3087
	s.museumReturn = self.museumReturn -- 3088
	s.escortDone = self.escortDone -- 3089
	s.craftedWeapon = self.run.story.craftedWeapon -- 3090
	s.equippedWeapon = self.equippedWeapon -- 3091
	s.ending = self.run.story.ending -- 3092
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3092
		s.phase = self.phase -- 3094
		s.phaseTick = self.phaseTick -- 3095
	end -- 3095
	if self.room.key == "gate" then -- 3095
		s.countTick = self.countTick -- 3098
		s.handTicks = self.handTicks -- 3099
	end -- 3099
	if self.room.key == "prologue" then -- 3099
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3099
			s.phase = self.phase -- 3104
			s.phaseTick = self.phaseTick -- 3105
		end -- 3105
	end -- 3105
	if self.room.key == "tower" then -- 3105
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3105
			s.phase = self.phase -- 3111
			s.phaseTick = self.phaseTick -- 3112
		end -- 3112
	end -- 3112
end -- 3073
function Play.prototype.stepGatePath(self) -- 3118
	local ____temp_112 -- 3119
	if self.room.story == nil then -- 3119
		____temp_112 = nil -- 3119
	else -- 3119
		____temp_112 = self.room.story.gatepath -- 3119
	end -- 3119
	local gp = ____temp_112 -- 3119
	if self.phase == "gatepath-start" then -- 3119
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3119
			self.carryOn = true -- 3122
			self.phase = "gatepath-carry" -- 3123
			self.phaseTick = 0 -- 3124
			self.pathDone = true -- 3125
			self.escortDone = false -- 3126
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3127
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3128
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3129
		end -- 3129
		return -- 3131
	end -- 3131
	if self.phase == "gatepath-carry" then -- 3131
		self.phaseTick = self.phaseTick + 1 -- 3134
		if self.phaseTick == 20 then -- 3134
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3136
		end -- 3136
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3136
			self:requestRoom(gp.next, "背负进首战") -- 3139
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3140
		end -- 3140
	end -- 3140
end -- 3118
function Play.prototype.carryPose(self) -- 3149
	local p = self.player -- 3150
	local a = self.partner -- 3151
	a.alive = true -- 3152
	a.x = p.x - p.facing * 12 -- 3153
	a.y = p.y + 26 -- 3154
	a.depth = p.depth -- 3155
	a.vx = p.vx -- 3156
	a.vy = 0 -- 3157
	a.onGround = true -- 3158
	a.crouch = false -- 3159
	a.h = CHILD_CROUCH_H -- 3160
	a.facing = p.facing -- 3161
end -- 3149
function Play.prototype.stepMuseum(self, dt, input) -- 3169
	self.partner.alive = false -- 3170
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3171
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3174
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3175
	local intentTarget = self.pendingMuseumIntentTarget -- 3176
	self.pendingMuseumIntentTarget = "" -- 3177
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3178
	if self.phase == "museum-cabinet" then -- 3178
		if atCase and interactHit or intentTarget == "cabinet" then -- 3178
			self.phase = "museum-hall" -- 3181
			self.phaseTick = 0 -- 3182
			if self:canPersistProgress() then -- 3182
				self.archive.museumPhase = "hall_walk" -- 3184
				self.archiveDirty = true -- 3185
			end -- 3185
			self:emit( -- 3187
				"museumStep", -- 3187
				{ -- 3187
					step = "cabinet", -- 3187
					x = self.ox + mu.cabinetX, -- 3187
					persisted = self:canPersistProgress() -- 3187
				} -- 3187
			) -- 3187
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3188
		end -- 3188
		return -- 3190
	end -- 3190
	if self.phase == "museum-hall" then -- 3190
		if intentTarget == "lamp_direct" and nearLamp then -- 3190
			self:emit( -- 3194
				"museumStep", -- 3194
				{ -- 3194
					step = "hall", -- 3194
					x = self.ox + mu.hallX, -- 3194
					persisted = self:canPersistProgress() -- 3194
				} -- 3194
			) -- 3194
			self.phase = "museum-return" -- 3195
			self.phaseTick = 0 -- 3196
			if self:canPersistProgress() then -- 3196
				self.archive.museumPhase = "return_cabinet" -- 3198
				self.archiveDirty = true -- 3199
			end -- 3199
			self:emit( -- 3201
				"museumStep", -- 3201
				{ -- 3201
					step = "lamp", -- 3201
					x = self.ox + mu.lampX, -- 3201
					persisted = self:canPersistProgress() -- 3201
				} -- 3201
			) -- 3201
			self:flashSet("灯 · 转向西窗", 1.8) -- 3202
			return -- 3203
		end -- 3203
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3203
			self.phase = "museum-lamp" -- 3206
			self.phaseTick = 0 -- 3207
			if self:canPersistProgress() then -- 3207
				self.archive.museumPhase = "lamp_turn" -- 3209
				self.archiveDirty = true -- 3210
			end -- 3210
			self:emit( -- 3212
				"museumStep", -- 3212
				{ -- 3212
					step = "hall", -- 3212
					x = self.ox + mu.hallX, -- 3212
					persisted = self:canPersistProgress() -- 3212
				} -- 3212
			) -- 3212
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3213
		end -- 3213
		return -- 3215
	end -- 3215
	if self.phase == "museum-lamp" then -- 3215
		if nearLamp and interactHit then -- 3215
			self.phase = "museum-return" -- 3219
			self.phaseTick = 0 -- 3220
			if self:canPersistProgress() then -- 3220
				self.archive.museumPhase = "return_cabinet" -- 3222
				self.archiveDirty = true -- 3223
			end -- 3223
			self:emit( -- 3225
				"museumStep", -- 3225
				{ -- 3225
					step = "lamp", -- 3225
					x = self.ox + mu.lampX, -- 3225
					persisted = self:canPersistProgress() -- 3225
				} -- 3225
			) -- 3225
			self:flashSet("灯 · 转向西窗", 1.8) -- 3226
		end -- 3226
		return -- 3228
	end -- 3228
	if self.phase == "museum-return" then -- 3228
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3228
			self.phase = "museum-knock" -- 3232
			self.phaseTick = 0 -- 3233
			self:emit( -- 3234
				"museumStep", -- 3234
				{ -- 3234
					step = "knock", -- 3234
					count = 1, -- 3234
					x = self.ox + mu.cabinetX, -- 3234
					persisted = self:canPersistProgress() -- 3234
				} -- 3234
			) -- 3234
			self:flashSet("回柜边 · 第一下", 0.8) -- 3235
		end -- 3235
		return -- 3237
	end -- 3237
	if self.phase == "museum-knock" then -- 3237
		self.phaseTick = self.phaseTick + 1 -- 3240
		if self.phaseTick == 8 then -- 3240
			self:emit( -- 3242
				"museumStep", -- 3242
				{ -- 3242
					step = "knock", -- 3242
					count = 2, -- 3242
					x = self.ox + mu.cabinetX, -- 3242
					persisted = self:canPersistProgress() -- 3242
				} -- 3242
			) -- 3242
			self:flashSet("回柜边 · 第二下", 0.8) -- 3243
		elseif self.phaseTick >= 36 then -- 3243
			self.phase = "museum-done" -- 3245
			self.phaseTick = 0 -- 3246
			if self:canPersistProgress() then -- 3246
				self.archive.museumSeen = true -- 3248
				self.archive.museumPhase = "done" -- 3249
				self.archiveDirty = true -- 3250
			end -- 3250
			self:emit( -- 3252
				"museumDone", -- 3252
				{ -- 3252
					steps = 4, -- 3252
					museumSeen = self.archive.museumSeen, -- 3252
					persisted = self:canPersistProgress() -- 3252
				} -- 3252
			) -- 3252
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3253
			self:log("博物馆 · 回柜边") -- 3254
		end -- 3254
		return -- 3256
	end -- 3256
	if interactHit then -- 3256
		self.museumReturn = true -- 3259
		self:requestRoom("prologue", "回柜边") -- 3260
	end -- 3260
end -- 3169
function Play.prototype.openTowerDoor(self) -- 3264
	self.towerDoorOpen = true -- 3265
	do -- 3265
		local i = 0 -- 3266
		while i < #self.boxes do -- 3266
			if self.boxes[i + 1].id == "tower_door" then -- 3266
				self.boxes[i + 1].hidden = true -- 3268
			end -- 3268
			i = i + 1 -- 3266
		end -- 3266
	end -- 3266
	self.run.story.segments.tower_door = true -- 3271
end -- 3264
function Play.prototype.writeTowerNames(self) -- 3274
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3275
end -- 3274
function Play.prototype.stepTower(self, dt, input) -- 3278
	local ____temp_113 -- 3279
	if self.room.story == nil then -- 3279
		____temp_113 = nil -- 3279
	else -- 3279
		____temp_113 = self.room.story.tower -- 3279
	end -- 3279
	local t = ____temp_113 -- 3279
	if t == nil then -- 3279
		return -- 3281
	end -- 3281
	if self.storyRoute == "soldier" and self.partner.alive then -- 3281
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3285
		local gap = targetX - self.partner.x -- 3286
		if math.abs(gap) > 2 then -- 3286
			local dir = gap > 0 and 1 or -1 -- 3288
			local stepDist = math.min( -- 3289
				math.abs(gap), -- 3289
				SOLDIER_SPEED * dt -- 3289
			) -- 3289
			self.partner.facing = dir -- 3290
			self.partner.vx = dir * SOLDIER_SPEED -- 3291
			local ____self_partner_114, ____x_115 = self.partner, "x" -- 3291
			____self_partner_114[____x_115] = ____self_partner_114[____x_115] + dir * stepDist -- 3292
		else -- 3292
			self.partner.vx = 0 -- 3294
			self.partner.facing = 1 -- 3295
		end -- 3295
		local depthGap = self.player.depth - self.partner.depth -- 3297
		if math.abs(depthGap) > 2 then -- 3297
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3299
			self:slideDepth( -- 3300
				self.partner, -- 3300
				math.max( -- 3300
					-maxD, -- 3300
					math.min(maxD, depthGap) -- 3300
				) -- 3300
			) -- 3300
		end -- 3300
	end -- 3300
	if self.phase == "tower-wait" then -- 3300
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3304
		if near and input.interact.pressed then -- 3304
			self.phase = "tower-knock" -- 3306
			self.phaseTick = 0 -- 3307
			self.knocks = 1 -- 3308
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3309
			self:flashSet("叩两下 · 第一声", 0.6) -- 3310
		end -- 3310
		return -- 3312
	end -- 3312
	if self.phase == "tower-knock" then -- 3312
		self.phaseTick = self.phaseTick + 1 -- 3315
		local replyFlashTick = math.max( -- 3316
			TOWER_REPLY_TICK + 16, -- 3316
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3316
		) -- 3316
		if self.phaseTick == TOWER_REPLY_TICK then -- 3316
			self.knocks = 2 -- 3318
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3319
			self:flashSet("叩两下 · 第二声", 0.6) -- 3320
		elseif self.phaseTick == replyFlashTick then -- 3320
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3322
		elseif self.phaseTick >= t.knockTicks then -- 3322
			self:openTowerDoor() -- 3324
			self.phase = "tower-enter" -- 3325
			self.phaseTick = 0 -- 3326
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3327
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3328
		end -- 3328
		return -- 3330
	end -- 3330
	if self.phase == "tower-enter" then -- 3330
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3330
			self.phase = "tower-desk" -- 3334
			self.phaseTick = 0 -- 3335
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3336
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3337
		end -- 3337
		return -- 3339
	end -- 3339
	if self.phase == "tower-desk" then -- 3339
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3342
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3343
		if not near or not input.interact.held then -- 3343
			self.deskHold = 0 -- 3345
			return -- 3346
		end -- 3346
		self.deskHold = self.deskHold + 1 -- 3348
		if self.deskHold == 12 then -- 3348
			self:flashSet("针套 · 放在桌上", 1) -- 3350
		elseif self.deskHold == 24 then -- 3350
			self:flashSet("指南针 · 压住纸条", 1) -- 3352
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3352
			self.towerHanded = true -- 3354
			self.deskHold = 0 -- 3355
			self.run.story.segments.tower_handover = true -- 3356
			self.phase = "tower-given" -- 3357
			self.phaseTick = 0 -- 3358
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3359
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3364
		end -- 3364
		return -- 3366
	end -- 3366
	if self.phase == "tower-given" then -- 3366
		local soldier = self.storyRoute == "soldier" -- 3371
		self.phaseTick = self.phaseTick + 1 -- 3372
		if self.phaseTick == TOWER_NAME_TICK then -- 3372
			self:writeTowerNames() -- 3374
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3375
		elseif self.phaseTick == 120 then -- 3375
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3377
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3377
			self.phase = "tower-end" -- 3379
			self.phaseTick = 0 -- 3380
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3381
			if not self.run.finished then -- 3381
				self.run.finished = true -- 3383
				local ending = soldier and "reunion" or "lamp" -- 3384
				self.run.story.ending = ending -- 3385
				local ____soldier_116 -- 3388
				if soldier then -- 3388
					____soldier_116 = self.run.story.segments.escort5 == true -- 3389
				else -- 3389
					____soldier_116 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3390
				end -- 3390
				local played = ____soldier_116 -- 3388
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3391
				if official then -- 3391
					if soldier then -- 3391
						self.run.archive.soldierCleared = true -- 3395
					else -- 3395
						self.run.archive.childCleared = true -- 3397
					end -- 3397
					self.archiveDirty = true -- 3399
				end -- 3399
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3401
				self:emit("endingReached", { -- 3402
					route = soldier and "soldier" or "child", -- 3403
					ending = ending, -- 3404
					official = official, -- 3405
					source = self.run.source, -- 3406
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3407
					childCleared = self.run.archive.childCleared, -- 3408
					soldierCleared = self.run.archive.soldierCleared, -- 3409
					artifactOwned = self.run.archive.artifactOwned, -- 3410
					equipped = self.equippedWeapon -- 3411
				}) -- 3411
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3413
			end -- 3413
		end -- 3413
		return -- 3416
	end -- 3416
	self.phaseTick = self.phaseTick + 1 -- 3418
	local held = input.interact.held or input.retry.held -- 3419
	if self.towerEndMustRelease then -- 3419
		if not held then -- 3419
			self.towerEndMustRelease = false -- 3422
		end -- 3422
		return -- 3424
	end -- 3424
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3426
	if self.phaseTick < waitTicks then -- 3426
		if input.interact.pressed or input.retry.pressed then -- 3426
			self.towerEndMustRelease = held -- 3429
		end -- 3429
		return -- 3431
	end -- 3431
	if input.interact.pressed or input.retry.pressed then -- 3431
		self.restartStory = true -- 3435
		self:requestRoom("prologue", "片尾再玩") -- 3436
		self:flashSet("回到序章", 1.4) -- 3437
	end -- 3437
end -- 3278
function Play.prototype.stepChase(self, dt, input) -- 3442
	if self.caughtT > 0 then -- 3442
		self.caughtT = self.caughtT - dt -- 3444
		if self.caughtT <= 0 then -- 3444
			self:recoverFromCaught() -- 3446
		end -- 3446
		return -- 3448
	end -- 3448
	if self.room.key == "village" then -- 3448
		self:stepScavChase(dt) -- 3451
	elseif self.room.key == "forest" then -- 3451
		self:stepForestRoute() -- 3453
		self:stepDog(dt) -- 3454
		if self.player.x >= self.ox + 1450 then -- 3454
			self:requestRoom("tower", "到林缘北塔") -- 3457
			self:flashSet("林缘 · 北塔", 1.4) -- 3458
		end -- 3458
	end -- 3458
end -- 3442
function Play.prototype.isUnderVillageTable(self, p) -- 3464
	if p == nil then -- 3464
		p = self.player -- 3464
	end -- 3464
	local arch = self.room.arch -- 3465
	if self.room.key ~= "village" or arch.h <= 0 then -- 3465
		return false -- 3467
	end -- 3467
	local archDepth = arch.depth or self.room.depth -- 3469
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3470
end -- 3464
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3476
	local dx = targetX - x -- 3487
	local dz = targetDepth - depth -- 3488
	local dist = math.sqrt(dx * dx + dz * dz) -- 3489
	local maxStep = speed * dt -- 3490
	if dist <= 0.001 then -- 3490
		return {x = x, depth = depth, arrived = true} -- 3492
	end -- 3492
	local step = math.min(dist, maxStep) -- 3494
	local vx = dx / dist * step -- 3495
	local vz = dz / dist * step -- 3496
	local road = self.room.depth -- 3498
	local minD = road ~= nil and road.min + halfD or depth -- 3499
	local maxD = road ~= nil and road.max - halfD or depth -- 3500
	local nx = math.max( -- 3503
		self.room.minX + halfW, -- 3503
		math.min(self.room.maxX - halfW, x + vx) -- 3503
	) -- 3503
	local blocker -- 3504
	do -- 3504
		local i = 0 -- 3505
		while i < #self.boxes do -- 3505
			do -- 3505
				local b = self.boxes[i + 1] -- 3506
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3506
					goto __continue519 -- 3508
				end -- 3508
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3508
					goto __continue519 -- 3511
				end -- 3511
				if not overlapsDepth(depth, b.depth, halfD) then -- 3511
					goto __continue519 -- 3514
				end -- 3514
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3514
					if x <= b.x0 then -- 3514
						nx = b.x0 - halfW -- 3518
					elseif x >= b.x1 then -- 3518
						nx = b.x1 + halfW -- 3520
					else -- 3520
						nx = x -- 3522
					end -- 3522
					blocker = b -- 3524
				end -- 3524
			end -- 3524
			::__continue519:: -- 3524
			i = i + 1 -- 3505
		end -- 3505
	end -- 3505
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3505
		local frontLane = blocker.depth.min - halfD - 4 -- 3529
		local backLane = blocker.depth.max + halfD + 4 -- 3530
		local canFront = frontLane >= minD -- 3531
		local canBack = backLane <= maxD -- 3532
		if canFront or canBack then -- 3532
			local steerDepth = depth -- 3534
			if canFront and canBack then -- 3534
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3536
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3537
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3538
			else -- 3538
				steerDepth = canFront and frontLane or backLane -- 3540
			end -- 3540
			local sdz = steerDepth - depth -- 3542
			if math.abs(sdz) > 0.5 then -- 3542
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3544
					math.abs(sdz), -- 3544
					maxStep -- 3544
				) -- 3544
			end -- 3544
		end -- 3544
	end -- 3544
	local nd = math.max( -- 3549
		minD, -- 3549
		math.min(maxD, depth + vz) -- 3549
	) -- 3549
	do -- 3549
		local i = 0 -- 3550
		while i < #self.boxes do -- 3550
			do -- 3550
				local b = self.boxes[i + 1] -- 3551
				local fp = b.depth -- 3552
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3552
					goto __continue533 -- 3554
				end -- 3554
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3554
					goto __continue533 -- 3557
				end -- 3557
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3557
					goto __continue533 -- 3560
				end -- 3560
				local front = fp.min - halfD -- 3562
				local back = fp.max + halfD -- 3563
				if depth <= front and nd > front then -- 3563
					nd = front -- 3565
				elseif depth >= back and nd < back then -- 3565
					nd = back -- 3567
				end -- 3567
			end -- 3567
			::__continue533:: -- 3567
			i = i + 1 -- 3550
		end -- 3550
	end -- 3550
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3571
	return {x = nx, depth = nd, arrived = rem < 4} -- 3572
end -- 3476
function Play.prototype.stepScavChase(self, dt) -- 3576
	local s = self.room.scavenger -- 3577
	if s == nil then -- 3577
		return -- 3579
	end -- 3579
	local p = self.player -- 3581
	if self.passed and p.x > self.ox + 440 then -- 3581
		if self.scavChase then -- 3581
			self.scavChase = false -- 3585
			self.scavState = "back" -- 3586
			self.scavT = 0 -- 3587
		end -- 3587
		return -- 3589
	end -- 3589
	local dx = p.x - self.scavX -- 3591
	local dz = p.depth - self.scavDepth -- 3592
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3593
	local arch = self.room.arch -- 3594
	local archDepth = arch.depth or self.room.depth -- 3595
	local underTable = self:isUnderVillageTable(p) -- 3596
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3598
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3603
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3604
	local ____distracted_118 = distracted -- 3605
	if ____distracted_118 then -- 3605
		local ____temp_117 -- 3605
		if lookDir > 0 then -- 3605
			____temp_117 = p.x < self.scavX - 8 -- 3605
		else -- 3605
			____temp_117 = p.x > self.scavX + 8 -- 3605
		end -- 3605
		____distracted_118 = ____temp_117 -- 3605
	end -- 3605
	local behindBack = ____distracted_118 and dist2D > 28 -- 3605
	local hidden = underTable or behindTableOrShelf or behindBack -- 3606
	local sightRange = p.crouch and 175 or 260 -- 3607
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3608
	if not self.scavChase then -- 3608
		if visible then -- 3608
			self.scavSee = self.scavSee + 1 -- 3611
			if self.scavSee >= 24 then -- 3611
				self.scavChase = true -- 3613
				self.scavState = "chase" -- 3614
				self.scavTargetX = p.x -- 3615
				self.scavTargetDepth = p.depth -- 3616
				self:flashSet("他看见你了", 1.2) -- 3617
			end -- 3617
		else -- 3617
			self.scavSee = 0 -- 3620
		end -- 3620
		return -- 3622
	end -- 3622
	if underTable or behindTableOrShelf then -- 3622
		self.scavSee = 0 -- 3626
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3627
		self.scavT = self.scavT - 1 -- 3628
		if self.scavT <= 0 then -- 3628
			self.scavChase = false -- 3630
			self.scavState = "back" -- 3631
			self:flashSet("他失去了目标", 1) -- 3632
		end -- 3632
		return -- 3634
	end -- 3634
	self.scavTargetX = p.x -- 3637
	self.scavTargetDepth = p.depth -- 3638
	local moved = self:moveNpcOnPlane( -- 3639
		self.scavX, -- 3639
		self.scavDepth, -- 3639
		p.x, -- 3639
		p.depth, -- 3639
		96, -- 3639
		dt, -- 3639
		14, -- 3639
		9, -- 3639
		s.h -- 3639
	) -- 3639
	self.scavX = moved.x -- 3640
	self.scavDepth = moved.depth -- 3641
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 3641
		self:caught() -- 3643
		return -- 3644
	end -- 3644
end -- 3576
function Play.prototype.insideBurrow(self) -- 3648
	local p = self.player -- 3649
	local roof = FOREST_BURROW -- 3650
	local x = p.x - self.ox -- 3651
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3652
end -- 3648
function Play.prototype.stepDog(self, dt) -- 3658
	local ____temp_119 -- 3659
	if self.room.story == nil then -- 3659
		____temp_119 = nil -- 3659
	else -- 3659
		____temp_119 = self.room.story.dog -- 3659
	end -- 3659
	local dog = ____temp_119 -- 3659
	if dog == nil then -- 3659
		return -- 3661
	end -- 3661
	local p = self.player -- 3663
	local ox = self.ox -- 3664
	local ddx = p.x - self.dogX -- 3665
	local ddz = p.depth - self.dogDepth -- 3666
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 3667
	local inBurrowCover = self:insideBurrow() -- 3668
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 3670
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3671
	local sheltered = inBurrowCover or inBrushCover -- 3675
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3676
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3677
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3678
	if self.dogState == "patrol" then -- 3678
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3680
		if self.dogX < dog.x0 then -- 3680
			self.dogX = dog.x0 -- 3682
			self.dogDir = 1 -- 3683
		elseif self.dogX > dog.x1 then -- 3683
			self.dogX = dog.x1 -- 3685
			self.dogDir = -1 -- 3686
		end -- 3686
		local depthReturn = DOG_DEPTH - self.dogDepth -- 3688
		if math.abs(depthReturn) > 0.5 then -- 3688
			local maxD = dog.speed * 0.6 * dt -- 3690
			self.dogDepth = self.dogDepth + math.max( -- 3691
				-maxD, -- 3691
				math.min(maxD, depthReturn) -- 3691
			) -- 3691
		end -- 3691
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 3693
		local twigOffsets = {235, 455, 865, 1115} -- 3694
		local nearTwig = false -- 3695
		local ti = 0 -- 3696
		do -- 3696
			ti = 0 -- 3697
			while ti < #twigOffsets do -- 3697
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 3697
					nearTwig = true -- 3699
					break -- 3700
				end -- 3700
				ti = ti + 1 -- 3697
			end -- 3697
		end -- 3697
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3703
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3703
			self.dogState = "ear" -- 3705
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3706
			self.dogTargetX = p.x -- 3707
			self.dogTargetDepth = p.depth -- 3708
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3709
		end -- 3709
		return -- 3711
	end -- 3711
	if self.dogState == "ear" then -- 3711
		if sheltered then -- 3711
			self.dogState = "sniff" -- 3715
			self.dogT = 45 -- 3716
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3717
			return -- 3718
		end -- 3718
		self.dogT = self.dogT - 1 -- 3720
		if self.dogT <= 0 then -- 3720
			self.dogState = "chase" -- 3722
			self.dogTargetX = p.x -- 3723
			self.dogTargetDepth = p.depth -- 3724
			self:flashSet("狗追来了", 1.4) -- 3725
		end -- 3725
		return -- 3727
	end -- 3727
	if self.dogState == "chase" then -- 3727
		self.dogTargetX = p.x -- 3730
		self.dogTargetDepth = p.depth -- 3731
		local moved = self:moveNpcOnPlane( -- 3732
			self.dogX, -- 3732
			self.dogDepth, -- 3732
			p.x, -- 3732
			p.depth, -- 3732
			dog.speed * 1.4, -- 3732
			dt, -- 3732
			16, -- 3732
			9, -- 3732
			38 -- 3732
		) -- 3732
		self.dogX = moved.x -- 3733
		self.dogDepth = moved.depth -- 3734
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 3734
			self:caught() -- 3736
			self.dogState = "sniff" -- 3737
			self.dogT = 60 -- 3738
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3738
			self.dogState = "sniff" -- 3740
			self.dogT = 60 -- 3741
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3742
		end -- 3742
		return -- 3744
	end -- 3744
	if self.dogState == "sniff" then -- 3744
		self.dogT = self.dogT - 1 -- 3747
		if self.dogT <= 0 then -- 3747
			self.dogState = "back" -- 3749
		end -- 3749
		return -- 3751
	end -- 3751
	local moved = self:moveNpcOnPlane( -- 3754
		self.dogX, -- 3754
		self.dogDepth, -- 3754
		dog.x0, -- 3754
		DOG_DEPTH, -- 3754
		dog.speed, -- 3754
		dt, -- 3754
		16, -- 3754
		9, -- 3754
		38 -- 3754
	) -- 3754
	self.dogX = moved.x -- 3755
	self.dogDepth = moved.depth -- 3756
	if moved.arrived then -- 3756
		self.dogX = dog.x0 -- 3758
		self.dogDepth = DOG_DEPTH -- 3759
		self.dogState = "patrol" -- 3760
	end -- 3760
end -- 3658
function Play.prototype.stepForestRoute(self) -- 3765
	local p = self.player -- 3766
	local ox = self.ox -- 3767
	if self.forestPath == "" then -- 3767
		if self:insideBurrow() then -- 3767
			self.forestPath = "burrow" -- 3770
			self.run.story.segments.forest_burrow = true -- 3771
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3772
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3773
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3773
			self.forestPath = "ditch" -- 3775
			self.run.story.segments.forest_ditch = true -- 3776
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3777
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3778
		end -- 3778
	end -- 3778
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3778
		self.waterSeen = true -- 3782
		self.run.story.segments.water_lantern = true -- 3783
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3784
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3785
	end -- 3785
end -- 3765
function Play.prototype.caught(self) -- 3789
	self.caughtT = 1 -- 3790
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3791
end -- 3789
function Play.prototype.recoverFromCaught(self) -- 3795
	local p = self.player -- 3796
	p.x = self.ox + 140 -- 3797
	p.y = 0 -- 3798
	p.depth = 0 -- 3799
	p.depthSpeed = 0 -- 3800
	p.vy = 0 -- 3801
	p.vx = 0 -- 3802
	p.onGround = true -- 3803
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3803
		self.scavX = self.room.scavenger.x0 -- 3805
		self.scavDepth = SCAVENGER_DEPTH -- 3806
		self.scavTargetDepth = SCAVENGER_DEPTH -- 3807
		self.scavState = "patrol" -- 3808
		self.scavSee = 0 -- 3809
		self.scavChase = false -- 3810
		self.scavT = 0 -- 3811
	end -- 3811
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3811
		self.dogX = self.room.story.dog.x0 -- 3814
		self.dogDepth = DOG_DEPTH -- 3815
		self.dogTargetDepth = DOG_DEPTH -- 3816
		self.dogState = "patrol" -- 3817
		self.dogT = 0 -- 3818
	end -- 3818
	self.cam.x = p.x -- 3820
	self.cam.y = p.y + CAM_LOOK_UP -- 3821
	self:flashSet("回到安全点", 1.2) -- 3822
end -- 3795
function Play.prototype.updateGate(self) -- 3826
	if self.room.key ~= "checkpoint" then -- 3826
		self.gateOpen = false -- 3828
		return -- 3829
	end -- 3829
	local function inZone(x) -- 3831
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3831
	end -- 3831
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3832
end -- 3826
function Play.prototype.addItem(self, kind) -- 3838
	local inv = self.run.inventory -- 3839
	if kind == "shield" then -- 3839
		if inv.shield >= TOOL_CAP then -- 3839
			return false -- 3842
		end -- 3842
		inv.shield = inv.shield + 1 -- 3844
		return true -- 3845
	end -- 3845
	if kind == "wedge" then -- 3845
		if inv.wedge >= CONSUMABLE_CAP then -- 3845
			return false -- 3849
		end -- 3849
		inv.wedge = inv.wedge + 1 -- 3851
		return true -- 3852
	end -- 3852
	if kind == "ammo" then -- 3852
		if inv.ammo >= CONSUMABLE_CAP then -- 3852
			return false -- 3856
		end -- 3856
		inv.ammo = inv.ammo + 1 -- 3858
		return true -- 3859
	end -- 3859
	if kind == "scrap" then -- 3859
		inv.scrap = inv.scrap + 1 -- 3863
		return true -- 3864
	end -- 3864
	if kind == "wood" then -- 3864
		inv.wood = inv.wood + 1 -- 3867
		return true -- 3868
	end -- 3868
	if kind == "bell" then -- 3868
		inv.bell = inv.bell + 1 -- 3871
		return true -- 3872
	end -- 3872
	if kind == "pass" then -- 3872
		inv.pass = inv.pass + 1 -- 3875
		return true -- 3876
	end -- 3876
	if kind == "quickbelt" then -- 3876
		inv.quickbelt = inv.quickbelt + 1 -- 3879
		return true -- 3880
	end -- 3880
	return false -- 3882
end -- 3838
function Play.prototype.findBox(self, id) -- 3885
	local i = 0 -- 3886
	do -- 3886
		i = 0 -- 3887
		while i < #self.boxes do -- 3887
			if self.boxes[i + 1].id == id then -- 3887
				return self.boxes[i + 1] -- 3889
			end -- 3889
			i = i + 1 -- 3887
		end -- 3887
	end -- 3887
	return nil -- 3892
end -- 3885
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3896
	return math.max( -- 3897
		6, -- 3897
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3897
	) -- 3897
end -- 3896
function Play.prototype.canCraftWedgeFromScrap(self) -- 3901
	local inv = self.run.inventory -- 3902
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3903
end -- 3901
function Play.prototype.getTacticalItemAction(self) -- 3909
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3909
		return nil -- 3915
	end -- 3915
	local inv = self.run.inventory -- 3917
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3917
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3919
	end -- 3919
	if self.reloadOpen then -- 3919
		return nil -- 3922
	end -- 3922
	if inv.wedge > 0 then -- 3922
		if self:findWedgeTarget() ~= nil then -- 3922
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 3926
		end -- 3926
		if self:isEscortRoom() then -- 3926
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 3929
		end -- 3929
	end -- 3929
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3932
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3932
		return {kind = "shield", label = "架盾", count = inv.shield} -- 3936
	end -- 3936
	if inv.pass > 0 and self.run.joined == false then -- 3936
		return {kind = "pass", label = "号牌", count = inv.pass} -- 3939
	end -- 3939
	return nil -- 3941
end -- 3909
function Play.prototype.useTacticalItem(self) -- 3945
	local action = self:getTacticalItemAction() -- 3946
	if action == nil then -- 3946
		return false -- 3948
	end -- 3948
	local inv = self.run.inventory -- 3950
	if action.kind == "ammo" then -- 3950
		return self:useAmmoPack() -- 3952
	end -- 3952
	if action.kind == "wedge_reinforce" then -- 3952
		local w = self:findWedgeTarget() -- 3955
		if w == nil then -- 3955
			return false -- 3956
		end -- 3956
		local ____opt_120 = w.breakable -- 3956
		local extraHp = (____opt_120 and ____opt_120.wedgeHp or 1) + self:talentRank("salvage") -- 3957
		if w.breakable ~= nil then -- 3957
			local ____w_breakable_122, ____hp_123 = w.breakable, "hp" -- 3957
			____w_breakable_122[____hp_123] = ____w_breakable_122[____hp_123] + extraHp -- 3959
		end -- 3959
		inv.wedge = inv.wedge - 1 -- 3961
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3962
		self:flashSet( -- 3964
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3964
			1.2 -- 3964
		) -- 3964
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3965
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3966
		return true -- 3967
	end -- 3967
	if action.kind == "wedge_place" then -- 3967
		local p = self.player -- 3970
		local wx = math.max( -- 3971
			self.room.minX + 64, -- 3971
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3971
		) -- 3971
		local hp = 1 + self:talentRank("salvage") -- 3972
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3973
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3974
		local ____self_boxes_124 = self.boxes -- 3974
		____self_boxes_124[#____self_boxes_124 + 1] = { -- 3975
			x0 = wx - 12, -- 3976
			x1 = wx + 12, -- 3977
			y0 = p.y, -- 3978
			y1 = p.y + 48, -- 3979
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 3980
			label = "立起的木楔掩体", -- 3981
			id = wid, -- 3982
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3983
		} -- 3983
		inv.wedge = inv.wedge - 1 -- 3985
		self:flashSet( -- 3986
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3986
			1.2 -- 3986
		) -- 3986
		self:log("立木楔掩体") -- 3987
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3988
		return true -- 3989
	end -- 3989
	if action.kind == "shield" then -- 3989
		local p = self.player -- 3992
		local shHp = 1 + self:talentRank("salvage") -- 3993
		self.bracedShield = { -- 3994
			x = p.x + p.facing * 26, -- 3994
			y = p.y, -- 3994
			w = 30, -- 3994
			h = 64, -- 3994
			hp = shHp -- 3994
		} -- 3994
		local ____self_boxes_125 = self.boxes -- 3994
		____self_boxes_125[#____self_boxes_125 + 1] = { -- 3995
			x0 = self.bracedShield.x - 15, -- 3996
			x1 = self.bracedShield.x + 15, -- 3996
			y0 = p.y, -- 3997
			y1 = p.y + 64, -- 3997
			depth = {min = -46, max = 46}, -- 3997
			label = "架起的残盾", -- 3997
			id = "braced_shield", -- 3997
			soft = true -- 3998
		} -- 3998
		inv.shield = inv.shield - 1 -- 4000
		self:flashSet( -- 4001
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4001
			1.2 -- 4001
		) -- 4001
		self:log("架残盾") -- 4002
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4003
		return true -- 4004
	end -- 4004
	if action.kind == "pass" then -- 4004
		inv.pass = inv.pass - 1 -- 4007
		self.run.joined = true -- 4008
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4009
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4010
		return true -- 4011
	end -- 4011
	return false -- 4013
end -- 3945
function Play.prototype.findWedgeTarget(self) -- 4017
	local best = nil -- 4018
	local bestD = 0 -- 4019
	local i = 0 -- 4020
	do -- 4020
		i = 0 -- 4021
		while i < #self.boxes do -- 4021
			do -- 4021
				local b = self.boxes[i + 1] -- 4022
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4022
					goto __continue620 -- 4024
				end -- 4024
				if not self:nearBox(b, 26) then -- 4024
					goto __continue620 -- 4027
				end -- 4027
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4029
				if best == nil or d < bestD then -- 4029
					best = b -- 4031
					bestD = d -- 4032
				end -- 4032
			end -- 4032
			::__continue620:: -- 4032
			i = i + 1 -- 4021
		end -- 4021
	end -- 4021
	return best -- 4035
end -- 4017
function Play.prototype.stepCraft(self, input) -- 4043
	local inv = self.run.inventory -- 4044
	local required = math.max( -- 4045
		6, -- 4045
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4045
	) -- 4045
	if self.craftT > 0 then -- 4045
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4045
			self.craftT = 0 -- 4049
			self:flashSet("制作中断", 0.8) -- 4050
			return true -- 4051
		end -- 4051
		self.craftT = self.craftT + 1 -- 4053
		if self.craftT >= required then -- 4053
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4053
				inv.scrap = inv.scrap - 1 -- 4056
				inv.wedge = inv.wedge + 1 -- 4057
				self:flashSet("制得木楔", 1.2) -- 4058
				self:log("制木楔") -- 4059
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4060
			end -- 4060
			self.craftT = 0 -- 4062
		end -- 4062
		return true -- 4064
	end -- 4064
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4064
		self.craftT = 1 -- 4067
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4068
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4069
		return true -- 4070
	end -- 4070
	return false -- 4072
end -- 4043
function Play.prototype.nearBox(self, b, reach) -- 4075
	local p = self.player -- 4076
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4077
end -- 4075
function Play.prototype.nearbyCampaignMechanism(self) -- 4083
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4083
		return nil -- 4084
	end -- 4084
	local p = self.player -- 4085
	local best = nil -- 4086
	local bestD = 1000000000 -- 4087
	local i = 0 -- 4088
	do -- 4088
		i = 0 -- 4089
		while i < #self.boxes do -- 4089
			do -- 4089
				local b = self.boxes[i + 1] -- 4090
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4090
					goto __continue634 -- 4092
				end -- 4092
				if not self:nearBox(b, b.interact.reach or 27) then -- 4092
					goto __continue634 -- 4095
				end -- 4095
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4097
				if d < bestD then -- 4097
					bestD = d -- 4099
					best = b -- 4100
				end -- 4100
			end -- 4100
			::__continue634:: -- 4100
			i = i + 1 -- 4089
		end -- 4089
	end -- 4089
	return best -- 4103
end -- 4083
function Play.prototype.stepCampaign(self, dt, input) -- 4107
	local wr = self.room -- 4108
	local p = self.player -- 4109
	if self.reloadT > 0 then -- 4109
		self.reloadT = self.reloadT - 1 -- 4111
	end -- 4111
	if self.bracedShield ~= nil then -- 4111
		self.bracedShield.x = p.x + p.facing * 26 -- 4115
		self.bracedShield.y = p.y -- 4116
		local shBox = __TS__ArrayFind( -- 4117
			self.boxes, -- 4117
			function(____, b) return b.id == "braced_shield" end -- 4117
		) -- 4117
		if shBox ~= nil then -- 4117
			shBox.x0 = self.bracedShield.x - 15 -- 4119
			shBox.x1 = self.bracedShield.x + 15 -- 4120
			shBox.y0 = self.bracedShield.y -- 4121
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4122
		end -- 4122
	end -- 4122
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 4122
		self.run.route = "drygoods" -- 4128
		local ____self_run_128 = self.run -- 4129
		local ____opt_126 = self.run.props.s2_board -- 4129
		____self_run_128.joined = (____opt_126 and ____opt_126.broken) == true -- 4129
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 4130
		self:log("转布行线") -- 4131
	end -- 4131
	if wr.key == "escort3" then -- 4131
		if input.interact.pressed and self:inCraftBenchReach() then -- 4131
			self:openCraftBench() -- 4137
			return -- 4138
		end -- 4138
		local ____temp_131 = self.storyRoute == "soldier" -- 4140
		if ____temp_131 then -- 4140
			local ____opt_129 = self.run.story.talents -- 4140
			____temp_131 = (____opt_129 and ____opt_129.deferred) == true -- 4140
		end -- 4140
		if ____temp_131 and p.x >= wr.minX + 940 then -- 4140
			self:triggerDeferredEscort3Draft() -- 4141
		end -- 4141
	end -- 4141
	local i = 0 -- 4145
	do -- 4145
		i = 0 -- 4146
		while i < #self.pickups do -- 4146
			do -- 4146
				local pk = self.pickups[i + 1] -- 4147
				if self.run.taken[pk.id] == true then -- 4147
					goto __continue648 -- 4149
				end -- 4149
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4151
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4152
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4152
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4154
					goto __continue648 -- 4155
				end -- 4155
				if not self:addItem(pk.kind) then -- 4155
					if not self.rejectedPickupsInReach[pk.id] then -- 4155
						self.rejectedPickupsInReach[pk.id] = true -- 4160
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4161
						self:log("满包拒绝 " .. pk.kind) -- 4162
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4163
					end -- 4163
					goto __continue648 -- 4165
				end -- 4165
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4167
				self.run.taken[pk.id] = true -- 4168
				self:flashSet("拾取 " .. pk.label, 1) -- 4169
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4170
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4171
			end -- 4171
			::__continue648:: -- 4171
			i = i + 1 -- 4146
		end -- 4146
	end -- 4146
	self.calmConsumed = false -- 4174
	local ____temp_137 = self.partner.alive and self.run.joined -- 4175
	if ____temp_137 then -- 4175
		local ____opt_132 = self.room.campaign -- 4175
		local ____temp_136 = (____opt_132 and ____opt_132.chapter) == "S" -- 4176
		if not ____temp_136 then -- 4176
			local ____opt_134 = self.room.campaign -- 4176
			____temp_136 = (____opt_134 and ____opt_134.chapter) == "C" -- 4176
		end -- 4176
		____temp_137 = ____temp_136 -- 4175
	end -- 4175
	if ____temp_137 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4175
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4178
		local hadK1 = self.escort.knock1 -- 4179
		local hadK2 = self.escort.knock2 -- 4180
		self.calmConsumed = self.escort:update( -- 4181
			input, -- 4181
			p.x, -- 4181
			p.facing, -- 4181
			self.partner.x, -- 4181
			dist -- 4181
		) -- 4181
		if not hadK1 and self.escort.knock1 then -- 4181
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4183
		end -- 4183
		if not hadK2 and self.escort.knock2 then -- 4183
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4186
		end -- 4186
		self.partner.crouch = self.escort.crouchPose -- 4188
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4189
	end -- 4189
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4191
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4191
		self:campaignInteract() -- 4193
	end -- 4193
	self:stepCampaignCart(dt, input) -- 4195
	self:stepCampaignGoal() -- 4196
	self:campaignCheckpoint() -- 4197
end -- 4107
function Play.prototype.campaignCheckpoint(self) -- 4201
	local i = 0 -- 4202
	do -- 4202
		i = 0 -- 4203
		while i < #self.room.marks do -- 4203
			do -- 4203
				local m = self.room.marks[i + 1] -- 4204
				if m.kind ~= 0 then -- 4204
					goto __continue659 -- 4206
				end -- 4206
				local dx = self.player.x - m.x -- 4208
				local dy = self.player.y - m.y -- 4209
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4209
					self.checkpoint = m.x -- 4211
					self:captureCheckpoint(m.x) -- 4212
					self:flashSet("检查点", 1) -- 4213
				end -- 4213
			end -- 4213
			::__continue659:: -- 4213
			i = i + 1 -- 4203
		end -- 4203
	end -- 4203
end -- 4201
function Play.prototype.campaignInteract(self) -- 4219
	local b = self:nearbyCampaignMechanism() -- 4220
	if b ~= nil then -- 4220
		self:useInteract(b) -- 4222
		return -- 4223
	end -- 4223
	if self:useTacticalItem() then -- 4223
		return -- 4226
	end -- 4226
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4228
end -- 4219
function Play.prototype.useInteract(self, b) -- 4231
	local kind = b.interact == nil and "" or b.interact.kind -- 4232
	local wr = self.room -- 4233
	if kind == "open_board" then -- 4233
		b.broken = true -- 4235
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4236
		for ____, cover in ipairs(self.boxes) do -- 4237
			if cover.id == "s2_board_cover" then -- 4237
				cover.broken = false -- 4239
				cover.hidden = false -- 4240
			end -- 4240
		end -- 4240
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4243
		self.run.joined = true -- 4244
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4245
		self:log("放下窗板") -- 4246
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4247
		return -- 4248
	end -- 4248
	if kind == "lower_curtain" then -- 4248
		for ____, curtain in ipairs(self.boxes) do -- 4251
			if curtain.id == "c2_curtain" then -- 4251
				curtain.broken = false -- 4253
				curtain.hidden = false -- 4254
			end -- 4254
		end -- 4254
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4257
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4258
		self:log("放下木帘") -- 4259
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4260
		return -- 4261
	end -- 4261
	if kind == "raise_latch" then -- 4261
		if wr.key == "c2-granary" and not self.cartDocked then -- 4261
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4265
			return -- 4266
		end -- 4266
		b.broken = true -- 4268
		self.objectiveDone = true -- 4269
		if wr.key == "c1-yard" then -- 4269
			self.run.c1Latch = true -- 4272
			self.run.joined = true -- 4273
			for ____, door in ipairs(self.boxes) do -- 4274
				if door.id == "c1_door" then -- 4274
					door.broken = true -- 4276
				end -- 4276
			end -- 4276
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4279
		else -- 4279
			self.run.c2Latch = true -- 4281
			self.run.joined = true -- 4282
		end -- 4282
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4284
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4285
		self:log("抬闩") -- 4286
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4287
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4288
	end -- 4288
end -- 4231
function Play.prototype.stepCampaignCart(self, dt, input) -- 4293
	local wr = self.room -- 4294
	local c = wr.cart -- 4295
	if c.bodyW <= 0 then -- 4295
		return -- 4297
	end -- 4297
	local p = self.player -- 4299
	local handleX = self.cartAxle + c.handleOffset -- 4300
	if not self.gripping then -- 4300
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4300
			self.gripping = true -- 4304
			self:flashSet("握住车柄 · 往右推车", 1) -- 4305
		end -- 4305
		return -- 4307
	end -- 4307
	if input.interact.pressed then -- 4307
		self.gripping = false -- 4310
		self:flashSet("松手", 0.5) -- 4311
		return -- 4312
	end -- 4312
	if not self.cartDocked then -- 4312
		if input.moveX ~= 0 and not self:stuckCart() then -- 4312
			self.cartAxle = math.max( -- 4316
				c.startX, -- 4316
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4316
			) -- 4316
		end -- 4316
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4316
			self.cartExposed = true -- 4321
			local gun = nil -- 4322
			local gi = 0 -- 4323
			do -- 4323
				gi = 0 -- 4324
				while gi < #self.enemies do -- 4324
					local e = self.enemies[gi + 1] -- 4325
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4325
						gun = e -- 4327
						break -- 4328
					end -- 4328
					gi = gi + 1 -- 4324
				end -- 4324
			end -- 4324
			if gun ~= nil then -- 4324
				self:campaignEnemyFire(gun) -- 4332
			end -- 4332
		end -- 4332
		p.x = self.cartAxle + c.handleOffset -- 4335
		p.y = c.baseY -- 4336
		p.depth = c.depth or 0 -- 4337
		p.vx = 0 -- 4338
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4338
			self.cartAxle = c.endX -- 4340
			self.cartDocked = true -- 4341
			self.gripping = false -- 4342
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4343
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4344
			self:flashSet("车轮入窝", 1.2) -- 4345
			self:log("车轮入窝") -- 4346
		end -- 4346
	end -- 4346
end -- 4293
function Play.prototype.stuckCart(self) -- 4352
	local i = 0 -- 4353
	do -- 4353
		i = 0 -- 4354
		while i < #self.boxes do -- 4354
			do -- 4354
				local b = self.boxes[i + 1] -- 4355
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4355
					goto __continue696 -- 4357
				end -- 4357
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4359
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4359
					return true -- 4361
				end -- 4361
			end -- 4361
			::__continue696:: -- 4361
			i = i + 1 -- 4354
		end -- 4354
	end -- 4354
	return false -- 4364
end -- 4352
function Play.prototype.stepCampaignGoal(self) -- 4368
	local wr = self.room -- 4369
	local c = wr.campaign -- 4370
	if c == nil then -- 4370
		return -- 4372
	end -- 4372
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4372
		self.objectiveDone = true -- 4375
	end -- 4375
	if c.goal == "reach_exit" then -- 4375
		self.objectiveDone = true -- 4378
	end -- 4378
	if not self.objectiveDone then -- 4378
		return -- 4381
	end -- 4381
	local p = self.player -- 4383
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4384
	if p.x < c.exitX or not partnerOk then -- 4384
		return -- 4386
	end -- 4386
	if self.run.story.segments[wr.key] ~= true then -- 4386
		self.run.story.segments[wr.key] = true -- 4390
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4391
	end -- 4391
	if wr.key == "escort5" then -- 4391
		self.escortDone = true -- 4395
		self.run.story.escortDone = true -- 4396
	end -- 4396
	if c.next ~= nil and c.next ~= "" then -- 4396
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4399
		self:flashSet("过关 · " .. c.next, 1.2) -- 4400
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4400
		self:requestRoom("gate", "军粮棚出口") -- 4403
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4404
	elseif not self.run.finished then -- 4404
		self.run.finished = true -- 4406
		self:flashSet( -- 4407
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4407
			2 -- 4407
		) -- 4407
		self:log("军粮棚清完 · 回城门") -- 4408
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4409
	end -- 4409
end -- 4368
function Play.prototype.stepCampaignPartner(self, dt) -- 4414
	local a = self.partner -- 4415
	local wr = self.room -- 4416
	local cp = wr.companion -- 4417
	if not a.alive then -- 4417
		return -- 4419
	end -- 4419
	local p = self.player -- 4421
	if self.craftBench.active then -- 4421
		a.vx = 0 -- 4424
		return -- 4425
	end -- 4425
	local wait = false -- 4427
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4428
	local targetDepth = p.depth -- 4429
	if self.run.joined == false then -- 4429
		wait = true -- 4431
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4432
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4433
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4433
		wait = true -- 4435
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4436
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4437
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4437
		wait = true -- 4439
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4440
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4441
	end -- 4441
	local bypass = cp and cp.groundBypass -- 4443
	if bypass ~= nil then -- 4443
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4443
			targetX = math.min( -- 4447
				targetX, -- 4447
				math.max(a.x, p.x - 52) -- 4447
			) -- 4447
		end -- 4447
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4449
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4452
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4453
		local lastDepth = a.depth -- 4454
		local lastX = a.x -- 4455
		a.h = CHILD_H -- 4456
		a.crouch = false -- 4457
		self:slideDepth( -- 4458
			a, -- 4458
			math.max( -- 4458
				-depthStep, -- 4458
				math.min(depthStep, walkDepth - lastDepth) -- 4458
			) -- 4458
		) -- 4458
		local dx = targetX - a.x -- 4459
		if math.abs(dx) > (wait and 18 or 74) then -- 4459
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4461
			a.facing = dx > 0 and 1 or -1 -- 4462
			self:slideX( -- 4463
				a, -- 4463
				a.facing * math.min( -- 4463
					math.abs(dx), -- 4463
					speed * dt -- 4463
				) -- 4463
			) -- 4463
		end -- 4463
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4465
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4466
		self:fallY(a, dt) -- 4467
		return -- 4468
	end -- 4468
	if self.partnerStuck > 0.3 then -- 4468
		a.x = a.x + a.facing * 44 -- 4472
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4473
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4474
		self.partnerLaneHold = 1.1 -- 4475
		self.partnerStuck = 0 -- 4476
	end -- 4476
	if self.partnerLaneHold > 0 then -- 4476
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4479
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4480
	end -- 4480
	local dx = targetX - a.x -- 4482
	local stopTol = wait and 18 or 74 -- 4483
	if math.abs(dx) > stopTol then -- 4483
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4485
		local before = a.x -- 4486
		a.vx = dx > 0 and speed or -speed -- 4487
		a.facing = dx > 0 and 1 or -1 -- 4488
		self:slideX(a, a.vx * dt) -- 4489
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4489
			a.vy = CHILD_JUMP -- 4492
			a.onGround = false -- 4493
		end -- 4493
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4495
	else -- 4495
		a.vx = 0 -- 4497
		self.partnerStuck = 0 -- 4498
	end -- 4498
	local dz = targetDepth - a.depth -- 4500
	if math.abs(dz) > 6 then -- 4500
		local step = math.max( -- 4502
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4502
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4502
		) -- 4502
		a.depth = a.depth + step -- 4503
	end -- 4503
	a.depthSpeed = 0 -- 4505
	a.h = CHILD_H -- 4506
	a.crouch = false -- 4507
	self:fallY(a, dt) -- 4508
end -- 4414
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4512
	local p = self.player -- 4513
	local i = 0 -- 4514
	do -- 4514
		i = 0 -- 4515
		while i < #self.enemies and not self.escortFailed do -- 4515
			do -- 4515
				local e = self.enemies[i + 1] -- 4516
				if e.kind == "target" then -- 4516
					if not e.alive then -- 4516
						if e.hitT > 0 then -- 4516
							e.hitT = e.hitT - dt -- 4521
						end -- 4521
						if e.hitT <= 0 then -- 4521
							e.alive = true -- 4524
							e.hitT = 0 -- 4525
						end -- 4525
					end -- 4525
					goto __continue727 -- 4528
				end -- 4528
				if not e.alive then -- 4528
					goto __continue727 -- 4531
				end -- 4531
				if e.kind == "breaker" then -- 4531
					self:stepBreaker(e, dt) -- 4534
					goto __continue727 -- 4535
				end -- 4535
				if e.kind == "shield" then -- 4535
					self:stepShield(e, dt, input) -- 4538
					goto __continue727 -- 4539
				end -- 4539
				local dx = e.x - p.x -- 4542
				if not e.awake then -- 4542
					if math.abs(dx) > 520 then -- 4542
						goto __continue727 -- 4545
					end -- 4545
					e.awake = true -- 4547
					e.fireCd = 48 -- 4548
					goto __continue727 -- 4549
				end -- 4549
				if math.abs(dx) > ENEMY_RANGE then -- 4549
					goto __continue727 -- 4552
				end -- 4552
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4552
					goto __continue727 -- 4557
				end -- 4557
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4557
					goto __continue727 -- 4560
				end -- 4560
				if self:blockedShot(e, p) then -- 4560
					if e.warnT > 0 then -- 4560
						e.warnT = 0 -- 4566
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4567
					end -- 4567
					goto __continue727 -- 4569
				end -- 4569
				if e.warnT > 0 then -- 4569
					e.warnT = e.warnT - 1 -- 4572
					if e.warnT <= 0 then -- 4572
						self:campaignEnemyFire(e) -- 4574
					end -- 4574
				elseif e.fireCd > 0 then -- 4574
					e.fireCd = e.fireCd - 1 -- 4577
					if e.fireCd <= 0 then -- 4577
						e.warnT = WARN_TICKS -- 4579
					end -- 4579
				else -- 4579
					e.fireCd = 40 -- 4582
				end -- 4582
			end -- 4582
			::__continue727:: -- 4582
			i = i + 1 -- 4515
		end -- 4515
	end -- 4515
end -- 4512
function Play.prototype.blockedShot(self, e, p) -- 4588
	local eDepth = e.depth or 0 -- 4589
	local ex = e.x -- 4590
	local ey = e.y + e.h * 0.62 -- 4592
	local px = p.x -- 4593
	local py = p.y + p.h * 0.55 -- 4594
	local dx = px - ex -- 4595
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4596
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4597
	if len < 0.01 then -- 4597
		return false -- 4599
	end -- 4599
	local ray = { -- 4603
		x = ex, -- 4604
		y = ey, -- 4604
		dx = dx / len, -- 4605
		dy = (py - ey) / len, -- 4605
		depth = eDepth, -- 4606
		dDepth = (p.depth - eDepth) / len -- 4606
	} -- 4606
	local best = -1 -- 4608
	local j = 0 -- 4609
	do -- 4609
		j = 0 -- 4610
		while j < #self.boxes do -- 4610
			do -- 4610
				local b = self.boxes[j + 1] -- 4611
				if b.broken == true or b.passable == true or b.hidden == true then -- 4611
					goto __continue750 -- 4613
				end -- 4613
				if b.id == "braced_shield" then -- 4613
					goto __continue750 -- 4618
				end -- 4618
				local t = hitBox(ray, b) -- 4620
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4620
					best = t -- 4624
				end -- 4624
			end -- 4624
			::__continue750:: -- 4624
			j = j + 1 -- 4610
		end -- 4610
	end -- 4610
	return best >= 0 -- 4627
end -- 4588
function Play.prototype.campaignEnemyFire(self, e) -- 4630
	local p = self.player -- 4631
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4632
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4632
		local ____self_bracedShield_142, ____hp_143 = self.bracedShield, "hp" -- 4632
		____self_bracedShield_142[____hp_143] = ____self_bracedShield_142[____hp_143] - 1 -- 4634
		if self.bracedShield.hp <= 0 then -- 4634
			self.boxes = __TS__ArrayFilter( -- 4636
				self.boxes, -- 4636
				function(____, b) return b.id ~= "braced_shield" end -- 4636
			) -- 4636
			self.bracedShield = nil -- 4637
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4638
		else -- 4638
			self:flashSet( -- 4640
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4640
				1 -- 4640
			) -- 4640
		end -- 4640
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4642
		return -- 4643
	end -- 4643
	if self:blockedShot(e, p) then -- 4643
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4646
		return -- 4647
	end -- 4647
	local cover = self:blockedByCover(e, p) -- 4649
	if cover ~= nil and self.coverHug then -- 4649
		self.coveredFlash = 0.5 -- 4651
		self:flashSet("掩体挡下", 0.6) -- 4652
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4653
		return -- 4658
	end -- 4658
	if self.invulnT > 0 then -- 4658
		return -- 4661
	end -- 4661
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4663
	self.craftT = 0 -- 4664
	self.hp = self.hp - 1 -- 4665
	self:emit("actorHit", { -- 4666
		target = "player", -- 4666
		amount = 1, -- 4666
		hp = self.hp, -- 4666
		maxHp = self.maxHp, -- 4666
		enemyX = e.x -- 4666
	}) -- 4666
	self:flashSet( -- 4667
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4667
		0.8 -- 4667
	) -- 4667
	if self.hp <= 0 then -- 4667
		self:campaignFailed() -- 4669
	end -- 4669
end -- 4630
function Play.prototype.stepShield(self, e, dt, input) -- 4674
	local p = self.player -- 4675
	local dx = p.x - e.x -- 4676
	local adx = math.abs(dx) -- 4677
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4680
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4681
	if adx > 44 then -- 4681
		local before = e.x -- 4683
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4684
		local nextX = math.max( -- 4685
			self.room.minX + 16, -- 4685
			math.min(self.room.maxX - 16, e.x + stepX) -- 4685
		) -- 4685
		if not self:enemyBlockedAtX(e, nextX) then -- 4685
			e.x = nextX -- 4687
		end -- 4687
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4687
			e.depth = math.max( -- 4691
				-32, -- 4691
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4691
			) -- 4691
		end -- 4691
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4691
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4696
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4697
		if not rollDodges and self.invulnT <= 0 then -- 4697
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4699
			self.craftT = 0 -- 4700
			self.hp = self.hp - 1 -- 4701
			self:emit("actorHit", { -- 4702
				target = "player", -- 4702
				amount = 1, -- 4702
				hp = self.hp, -- 4702
				maxHp = self.maxHp, -- 4702
				enemyX = e.x -- 4702
			}) -- 4702
			self:flashSet( -- 4703
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4703
				0.8 -- 4703
			) -- 4703
			if self.hp <= 0 then -- 4703
				self:campaignFailed() -- 4705
				return -- 4706
			end -- 4706
		end -- 4706
		e.swingT = 70 -- 4709
	end -- 4709
	if (e.swingT or 0) > 0 then -- 4709
		e.swingT = (e.swingT or 0) - 1 -- 4712
	end -- 4712
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4712
		local dd = p.depth - (e.depth or 0) -- 4715
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4716
	end -- 4716
end -- 4674
function Play.prototype.stepBreaker(self, e, dt) -- 4721
	local p = self.player -- 4722
	if e.awake ~= true then -- 4722
		if math.abs(p.x - e.x) < 560 then -- 4722
			e.awake = true -- 4725
		else -- 4725
			return -- 4727
		end -- 4727
	end -- 4727
	local target = nil -- 4730
	local bestD = 1000000000 -- 4731
	local i = 0 -- 4732
	do -- 4732
		i = 0 -- 4733
		while i < #self.boxes do -- 4733
			do -- 4733
				local b = self.boxes[i + 1] -- 4734
				if b.breakable == nil or b.broken == true then -- 4734
					goto __continue777 -- 4736
				end -- 4736
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4738
				if d < bestD then -- 4738
					bestD = d -- 4740
					target = b -- 4741
				end -- 4741
			end -- 4741
			::__continue777:: -- 4741
			i = i + 1 -- 4733
		end -- 4733
	end -- 4733
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4744
	local dx = tx - e.x -- 4745
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4746
	if math.abs(dx) > reach then -- 4746
		local before = e.x -- 4748
		local nextX = math.max( -- 4749
			self.room.minX + 16, -- 4749
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4749
		) -- 4749
		if not self:enemyBlockedAtX(e, nextX) then -- 4749
			e.x = nextX -- 4751
		end -- 4751
		if math.abs(e.x - before) < 0.3 then -- 4751
			e.depth = math.max( -- 4754
				-32, -- 4754
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4754
			) -- 4754
		end -- 4754
	elseif (e.swingT or 0) <= 0 then -- 4754
		e.swingT = 64 -- 4757
		if target ~= nil then -- 4757
			self:damageProp(target, 2) -- 4759
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4759
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4762
			self.craftT = 0 -- 4763
			self.hp = self.hp - 1 -- 4764
			self:emit("actorHit", { -- 4765
				target = "player", -- 4765
				amount = 1, -- 4765
				hp = self.hp, -- 4765
				maxHp = self.maxHp, -- 4765
				enemyX = e.x -- 4765
			}) -- 4765
			self:flashSet("破障手近身", 0.8) -- 4766
			if self.hp <= 0 then -- 4766
				self:campaignFailed() -- 4768
				return -- 4769
			end -- 4769
		end -- 4769
	end -- 4769
	if (e.swingT or 0) > 0 then -- 4769
		e.swingT = (e.swingT or 0) - 1 -- 4774
	end -- 4774
end -- 4721
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4779
	local half = e.w * 0.5 -- 4780
	local d = e.depth or 0 -- 4781
	local i = 0 -- 4782
	do -- 4782
		i = 0 -- 4783
		while i < #self.boxes do -- 4783
			do -- 4783
				local b = self.boxes[i + 1] -- 4784
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4784
					goto __continue790 -- 4786
				end -- 4786
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4786
					goto __continue790 -- 4789
				end -- 4789
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4789
					return true -- 4792
				end -- 4792
			end -- 4792
			::__continue790:: -- 4792
			i = i + 1 -- 4783
		end -- 4783
	end -- 4783
	return false -- 4795
end -- 4779
function Play.prototype.campaignFailed(self) -- 4798
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4798
		if self.escortFailed then -- 4798
			return -- 4803
		end -- 4803
		if self.useEscortDeathSummary then -- 4803
			local story = self.run.story -- 4805
			local st = story.talents -- 4806
			local ranksCopy = { -- 4807
				vitality = st and st.ranks.vitality or 0, -- 4808
				guard = st and st.ranks.guard or 0, -- 4809
				stride = st and st.ranks.stride or 0, -- 4810
				focus = st and st.ranks.focus or 0, -- 4811
				push_force = st and st.ranks.push_force or 0, -- 4812
				echo_wide = st and st.ranks.echo_wide or 0, -- 4813
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4814
				salvage = st and st.ranks.salvage or 0 -- 4815
			} -- 4815
			local cleared = 0 -- 4817
			local segKeys = { -- 4818
				"escort1", -- 4818
				"escort2", -- 4818
				"escort3", -- 4818
				"escort4", -- 4818
				"escort5" -- 4818
			} -- 4818
			local si = 0 -- 4819
			do -- 4819
				si = 0 -- 4820
				while si < #segKeys do -- 4820
					if story.segments[segKeys[si + 1]] == true then -- 4820
						cleared = cleared + 1 -- 4822
					end -- 4822
					si = si + 1 -- 4820
				end -- 4820
			end -- 4820
			self.escortFailed = true -- 4825
			self.escortFailedTicks = 0 -- 4826
			self.talentModalActive = false -- 4827
			self.craftBench.active = false -- 4828
			self.reloadT = 0 -- 4829
			self:closeReloadPuzzle() -- 4830
			self.gripping = false -- 4831
			self.escortSummary = { -- 4832
				roomKey = self.room.key, -- 4833
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4834
				seed = st ~= nil and st.randomState or self.run.seed, -- 4835
				equippedWeapon = self.equippedWeapon, -- 4836
				segmentsCleared = cleared, -- 4837
				ranks = ranksCopy -- 4838
			} -- 4838
			self:resetEscortAttempt() -- 4840
			self:flashSet("折返山道 · 重整再赴", 2) -- 4841
			self:log("男主线折返 · 展示小结") -- 4842
			self:emit("campaignFailed", { -- 4843
				room = self.room.key, -- 4844
				hp = 0, -- 4844
				maxHp = self.maxHp, -- 4844
				reset = true, -- 4845
				to = "escort1", -- 4845
				route = self.storyRoute, -- 4845
				summary = true -- 4845
			}) -- 4845
			return -- 4847
		end -- 4847
		self:restartEscortRun() -- 4849
		return -- 4850
	end -- 4850
	local p = self.player -- 4852
	self.hp = self.maxHp -- 4853
	self.invulnT = INVULN_RESPAWN_TICKS -- 4854
	self.reloadT = 0 -- 4855
	self:closeReloadPuzzle() -- 4856
	self.gripping = false -- 4857
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4858
	self:log("被击倒") -- 4859
	p.x = self.room.minX + 90 -- 4860
	p.y = 0 -- 4861
	p.depth = 0 -- 4862
	p.vx = 0 -- 4863
	p.vy = 0 -- 4864
	p.onGround = true -- 4865
	p.rollT = 0 -- 4866
	self.partner.x = p.x - 50 -- 4867
	self.partner.y = 0 -- 4868
	self.partner.depth = 0 -- 4869
	self.cam.x = p.x -- 4870
	local i = 0 -- 4871
	do -- 4871
		i = 0 -- 4872
		while i < #self.enemies do -- 4872
			do -- 4872
				local e = self.enemies[i + 1] -- 4873
				if not e.alive then -- 4873
					goto __continue802 -- 4875
				end -- 4875
				e.x = e.homeX == nil and e.x or e.homeX -- 4877
				e.warnT = 0 -- 4878
				e.fireCd = 40 -- 4879
				e.swingT = 0 -- 4880
				e.awake = false -- 4881
			end -- 4881
			::__continue802:: -- 4881
			i = i + 1 -- 4872
		end -- 4872
	end -- 4872
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4883
end -- 4798
function Play.prototype.isEscortRoom(self) -- 4887
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4888
end -- 4887
function Play.prototype.confirmEscortRestart(self) -- 4892
	if not self.escortFailed then -- 4892
		return false -- 4894
	end -- 4894
	self:requestRoom("escort1", "男主线失败重开") -- 4896
	return true -- 4897
end -- 4892
function Play.prototype.restartEscortRun(self) -- 4901
	self:resetEscortAttempt() -- 4902
	self:requestRoom("escort1", "男主线失败重开") -- 4903
end -- 4901
function Play.prototype.resetEscortAttempt(self) -- 4911
	local story = self.run.story -- 4912
	local inv = self.run.inventory -- 4913
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4914
	local nextAttempt = prevAttempt + 1 -- 4915
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4916
	if vitBonus > 0 then -- 4916
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4918
		story.maxHp = self.maxHp -- 4919
	end -- 4919
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4921
	self.hp = self.maxHp -- 4922
	story.hp = self.maxHp -- 4923
	story.cp = nil -- 4924
	self.checkpointSnap = nil -- 4925
	story.carry = false -- 4926
	self.carryOn = false -- 4927
	story.craftedWeapon = "" -- 4928
	self.equippedWeapon = "standard_gun" -- 4929
	story.equippedWeapon = "standard_gun" -- 4930
	story.escortDone = false -- 4931
	self.escortDone = false -- 4932
	story.segments = {} -- 4933
	inv.wood = 0 -- 4934
	inv.bell = 0 -- 4935
	inv.scrap = 0 -- 4936
	inv.wedge = 0 -- 4937
	inv.ammo = 0 -- 4938
	inv.quickbelt = 0 -- 4939
	inv.shield = 0 -- 4940
	inv.pass = 0 -- 4941
	local taken = self.run.taken -- 4942
	local keys = __TS__ObjectKeys(taken) -- 4943
	local i = 0 -- 4944
	do -- 4944
		i = 0 -- 4945
		while i < #keys do -- 4945
			local k = keys[i + 1] -- 4946
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4946
				__TS__Delete(taken, k) -- 4948
			end -- 4948
			i = i + 1 -- 4945
		end -- 4945
	end -- 4945
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4951
	do -- 4951
		i = 0 -- 4952
		while i < #propKeys do -- 4952
			local pk = propKeys[i + 1] -- 4953
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4953
				__TS__Delete(self.run.props, pk) -- 4956
			end -- 4956
			i = i + 1 -- 4952
		end -- 4952
	end -- 4952
	self.bracedShield = nil -- 4959
	self.talentModalActive = false -- 4960
	self.run.joined = true -- 4961
	self.reloadT = 0 -- 4962
	self:closeReloadPuzzle() -- 4963
	self.gripping = false -- 4964
	self.sessionDirty = true -- 4965
	self:flashSet( -- 4966
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4966
		2 -- 4966
	) -- 4966
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4967
	if not self.useEscortDeathSummary then -- 4967
		self:emit("campaignFailed", { -- 4969
			room = self.room.key, -- 4970
			hp = 0, -- 4970
			maxHp = self.maxHp, -- 4970
			reset = true, -- 4971
			to = "escort1", -- 4971
			route = self.storyRoute, -- 4971
			attempt = nextAttempt -- 4971
		}) -- 4971
	end -- 4971
end -- 4911
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4977
	local i = 0 -- 4978
	do -- 4978
		i = 0 -- 4979
		while i < #self.enemies do -- 4979
			do -- 4979
				if i == skipIndex then -- 4979
					goto __continue819 -- 4981
				end -- 4981
				local e = self.enemies[i + 1] -- 4983
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4983
					goto __continue819 -- 4985
				end -- 4985
				e.awake = true -- 4987
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4988
				e.warnT = 0 -- 4989
			end -- 4989
			::__continue819:: -- 4989
			i = i + 1 -- 4979
		end -- 4979
	end -- 4979
end -- 4977
function Play.prototype.stepEnemies(self, dt, input) -- 4993
	local i = 0 -- 4994
	do -- 4994
		i = 0 -- 4995
		while i < #self.enemies do -- 4995
			local e = self.enemies[i + 1] -- 4996
			if e.hitT > 0 then -- 4996
				e.hitT = e.hitT - dt -- 4998
			end -- 4998
			i = i + 1 -- 4995
		end -- 4995
	end -- 4995
	if self.coveredFlash > 0 then -- 4995
		self.coveredFlash = self.coveredFlash - dt -- 5002
	end -- 5002
	if self.isCampaign then -- 5002
		self:stepCampaignEnemies(dt, input) -- 5005
		return -- 5006
	end -- 5006
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 5006
		return -- 5010
	end -- 5010
	do -- 5010
		i = 0 -- 5012
		while i < #self.enemies do -- 5012
			do -- 5012
				local e = self.enemies[i + 1] -- 5013
				if not e.alive then -- 5013
					goto __continue830 -- 5015
				end -- 5015
				if e.warnT > 0 then -- 5015
					e.warnT = e.warnT - 1 -- 5018
					if e.warnT <= 0 then -- 5018
						self:enemyFire(e, input) -- 5020
					end -- 5020
					goto __continue830 -- 5022
				end -- 5022
				if e.fireCd > 0 then -- 5022
					e.fireCd = e.fireCd - 1 -- 5025
					if e.fireCd <= 0 then -- 5025
						e.warnT = WARN_TICKS -- 5027
					end -- 5027
				else -- 5027
					e.warnT = WARN_TICKS -- 5031
				end -- 5031
			end -- 5031
			::__continue830:: -- 5031
			i = i + 1 -- 5012
		end -- 5012
	end -- 5012
end -- 4993
function Play.prototype.enemyFire(self, e, input) -- 5037
	local p = self.player -- 5038
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5038
		self:flashSet("枪声响在远处", 0.4) -- 5040
		e.fireCd = FIRE_COOLDOWN -- 5041
		return -- 5042
	end -- 5042
	if self:blockedShot(e, p) then -- 5042
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5045
		e.fireCd = FIRE_COOLDOWN -- 5046
		return -- 5047
	end -- 5047
	local cover = self:blockedByCover(e, p) -- 5050
	local hugging = cover ~= nil -- 5051
	self.coverBlocking = hugging -- 5052
	local covered = hugging and input.cover.held -- 5053
	if covered then -- 5053
		self.coveredFlash = 0.5 -- 5055
		self:flashSet("掩体挡下", 0.5) -- 5056
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5057
		e.fireCd = FIRE_COOLDOWN -- 5062
		return -- 5063
	end -- 5063
	if self.invulnT > 0 then -- 5063
		e.fireCd = FIRE_COOLDOWN -- 5066
		return -- 5067
	end -- 5067
	self.invulnT = INVULN_HIT_TICKS -- 5069
	self.hp = self.hp - 1 -- 5070
	self:emit("actorHit", { -- 5071
		target = "player", -- 5071
		amount = 1, -- 5071
		hp = self.hp, -- 5071
		maxHp = self.maxHp, -- 5071
		enemyX = e.x -- 5071
	}) -- 5071
	self:flashSet( -- 5072
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5072
		0.7 -- 5072
	) -- 5072
	e.fireCd = FIRE_COOLDOWN -- 5073
	if self.hp <= 0 then -- 5073
		self:gateFailed() -- 5075
	end -- 5075
end -- 5037
function Play.prototype.blockedByCover(self, enemy, p) -- 5080
	local b = self:coverAt(p) -- 5081
	if b == nil then -- 5081
		return nil -- 5083
	end -- 5083
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5085
end -- 5080
function Play.prototype.gateFailed(self) -- 5089
	local ____temp_160 -- 5090
	if self.room.story == nil then -- 5090
		____temp_160 = nil -- 5090
	else -- 5090
		____temp_160 = self.room.story.gate -- 5090
	end -- 5090
	local g = ____temp_160 -- 5090
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5091
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5092
	self.gateTick = 0 -- 5093
	self.gateSpawned = 0 -- 5094
	self.enemies = {} -- 5095
	self.gateFailCount = self.gateFailCount + 1 -- 5096
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5098
	self.player.y = 0 -- 5099
	self.player.vy = 0 -- 5100
	self.player.depth = 0 -- 5101
	self.player.depthSpeed = 0 -- 5102
	self.player.onGround = true -- 5103
	self.player.crouch = false -- 5104
	self.player.h = SOLDIER_H -- 5105
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5106
	self.partner.y = 0 -- 5107
	self.partner.vy = 0 -- 5108
	self.partner.depth = 0 -- 5109
	self.partner.depthSpeed = 0 -- 5110
	self.partner.onGround = true -- 5111
	self.cam.x = self.player.x -- 5112
	self.phase = "gate-idle" -- 5113
	self.phaseTick = 0 -- 5114
	self.coverHug = false -- 5115
	self.coverBlocking = false -- 5116
	self.coverEntity = "" -- 5117
	self.gateNeedConfirm = true -- 5118
	self.gateRestartArmed = false -- 5119
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5120
end -- 5089
function Play.prototype.finishOutsideCart(self) -- 5124
	self.redCartMemoryT = 30 -- 5125
	if self.run.story ~= nil then -- 5125
		self.run.story.segments.outside_cart = true -- 5127
		self.run.story.segments.outside_memory = true -- 5128
	end -- 5128
	self.sessionDirty = true -- 5130
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5131
end -- 5124
function Play.prototype.stepInteract(self, dt, input) -- 5134
	local p = self.player -- 5135
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5136
	local calmUsed = self.calmConsumed -- 5137
	self.calmConsumed = false -- 5138
	local calming = self.escort.state == "calming" -- 5140
	self.focusCart = false -- 5141
	if self.room.key == "outside" then -- 5141
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5143
	end -- 5143
	if not calmUsed and not calming then -- 5143
		self:stepCart(dt, input) -- 5147
	end -- 5147
	if calmUsed then -- 5147
		self:flashSet("安抚 · 敲两下", 0.8) -- 5152
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5152
		if self.knockT > 0 then -- 5152
			self.knocks = self.knocks + 1 -- 5156
		else -- 5156
			self.knocks = 1 -- 5158
		end -- 5158
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5160
		self.knockT = 1.2 -- 5161
		if self.knocks >= 2 then -- 5161
			self:flashSet("敲两下", 0.8) -- 5163
			self.knocks = 0 -- 5164
		else -- 5164
			self:flashSet("敲一下", 0.5) -- 5166
		end -- 5166
	elseif self.knockT > 0 then -- 5166
		self.knockT = self.knockT - dt -- 5169
		if self.knockT <= 0 then -- 5169
			self.knocks = 0 -- 5171
		end -- 5171
	end -- 5171
	local i = 0 -- 5176
	do -- 5176
		i = 0 -- 5177
		while i < #self.room.marks do -- 5177
			do -- 5177
				local m = self.room.marks[i + 1] -- 5178
				if m.kind ~= 0 then -- 5178
					goto __continue860 -- 5180
				end -- 5180
				local subjects = {self.partner, self.player} -- 5182
				local k = 0 -- 5183
				do -- 5183
					k = 0 -- 5184
					while k < #subjects do -- 5184
						do -- 5184
							local s = subjects[k + 1] -- 5185
							if not s.alive then -- 5185
								goto __continue863 -- 5187
							end -- 5187
							local dx = s.x - m.x -- 5189
							local dy = s.y - m.y -- 5190
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5190
								self.checkpoint = m.x -- 5192
								self.checkpointCartAxle = self.cartAxle -- 5193
								if self.isCampaign then -- 5193
									self:captureCheckpoint(m.x) -- 5196
								end -- 5196
								if self.room.cart.bodyW > 0 then -- 5196
									if self.cartDocked then -- 5196
										self:flashSet("检查点 · 车已落窝", 1) -- 5200
									else -- 5200
										self:flashSet("检查点 · 车还没到位", 1) -- 5202
									end -- 5202
								else -- 5202
									self:flashSet("检查点", 1) -- 5205
								end -- 5205
							end -- 5205
						end -- 5205
						::__continue863:: -- 5205
						k = k + 1 -- 5184
					end -- 5184
				end -- 5184
			end -- 5184
			::__continue860:: -- 5184
			i = i + 1 -- 5177
		end -- 5177
	end -- 5177
	self:checkCarryGate() -- 5211
end -- 5134
function Play.prototype.bottleAimHeld(self, input) -- 5214
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5215
end -- 5214
function Play.prototype.cancelBottleAim(self, input) -- 5219
	self.aimHold = 0 -- 5220
	self.bottleAimX = -1 -- 5221
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5222
end -- 5219
function Play.prototype.bottleOnShelf(self) -- 5225
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5226
end -- 5225
function Play.prototype.canPickUpBottle(self) -- 5229
	local bottle = self.room.bottle -- 5230
	if bottle == nil or not self:bottleOnShelf() then -- 5230
		return false -- 5231
	end -- 5231
	local dx = self.player.x - bottle.x -- 5232
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5233
	local dz = self.player.depth -- 5234
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5235
end -- 5229
function Play.prototype.stepVillage(self, dt, input) -- 5239
	if self.room.key ~= "village" then -- 5239
		return -- 5241
	end -- 5241
	local p = self.player -- 5243
	local scav = self.room.scavenger -- 5244
	if input.interact.pressed and self:canPickUpBottle() then -- 5244
		self.hasBottle = true -- 5248
		self:flashSet("拾起瓶子", 0.8) -- 5249
	end -- 5249
	if self.hasBottle then -- 5249
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5254
		local rawAimHeld = self:bottleAimHeld(input) -- 5255
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5256
		if input.bottleCanceled then -- 5256
			self:cancelBottleAim(input) -- 5258
		elseif self.bottleAimCancelLatch then -- 5258
			self.bottleAimCancelLatch = rawAimHeld -- 5260
		elseif rawAimHeld then -- 5260
			self.aimHold = self.aimHold + dt -- 5262
			if self.aimHold > 1.2 then -- 5262
				self.aimHold = 1.2 -- 5264
			end -- 5264
			local cached = self:bottleEnd() -- 5268
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5268
				local bx = self.room.basinX -- 5271
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5272
				if dBasin <= 38 then -- 5272
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5274
				end -- 5274
			end -- 5274
			self.bottleAimX = cached.x -- 5277
			self.bottleAimY = cached.y -- 5278
			self.bottleAimDepth = cached.depth -- 5279
			self.bottleAimHitBasin = cached.hitBasin -- 5280
		else -- 5280
			if rawAimReleased then -- 5280
				if self.aimHold < 0.12 then -- 5280
					self:flashSet( -- 5284
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5285
						0.9 -- 5288
					) -- 5288
				else -- 5288
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5291
					self:throwBottle(____end) -- 5294
				end -- 5294
			end -- 5294
			self:cancelBottleAim() -- 5297
		end -- 5297
	else -- 5297
		self.aimHold = 0 -- 5300
		self.bottleAimX = -1 -- 5301
		self.bottleAimCancelLatch = false -- 5302
	end -- 5302
	local fly = self.bottleFly -- 5307
	if fly ~= nil then -- 5307
		fly.t = fly.t + dt -- 5309
		fly.x = fly.x0 + fly.vx * fly.t -- 5310
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5311
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5312
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5312
			self:landBottle(fly) -- 5314
		end -- 5314
	end -- 5314
	if self.bottleLandT > 0 then -- 5314
		self.bottleLandT = self.bottleLandT - dt -- 5318
	end -- 5318
	if scav ~= nil then -- 5318
		self:stepScav(dt, scav) -- 5322
	end -- 5322
	local line = self.room.passLine -- 5325
	if line ~= nil and not self.passed and p.x >= line then -- 5325
		self.passed = true -- 5327
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5328
	end -- 5328
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5331
	if underTable then -- 5331
		self.footHintT = self.footHintT - 1 -- 5333
		if self.footHintT <= 0 then -- 5333
			self.footHintT = 90 -- 5335
			local sdx = self.scavX - p.x -- 5336
			local sdz = self.scavDepth - p.depth -- 5337
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5338
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5339
			local heard = self.scavState == "chase" or near and not walkingAway -- 5340
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5341
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5342
		end -- 5342
	else -- 5342
		self.footHintT = 0 -- 5345
	end -- 5345
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5345
		self.ditchHinted = true -- 5349
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5350
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5351
	end -- 5351
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5354
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5354
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5357
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5358
	end -- 5358
end -- 5239
function Play.prototype.bottleEnd(self) -- 5363
	if self.bottleMapper ~= nil then -- 5363
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5365
		hit.x = math.max( -- 5366
			self.room.minX + 12, -- 5366
			math.min(self.room.maxX - 12, hit.x) -- 5366
		) -- 5366
		return hit -- 5367
	end -- 5367
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5369
	local clampedX = math.max( -- 5372
		self.room.minX + 12, -- 5372
		math.min(self.room.maxX - 12, aim.x) -- 5372
	) -- 5372
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5373
	return {x = clampedX, y = g, depth = 0} -- 5374
end -- 5363
function Play.prototype.throwBottle(self, ____end) -- 5378
	local tx = ____end.x -- 5379
	local ty = ____end.y -- 5380
	local p = self.player -- 5381
	local dir = tx >= p.x and 1 or -1 -- 5383
	p.facing = dir -- 5384
	local x0 = p.x + dir * 10 -- 5385
	local y0 = p.y + p.h * 0.7 -- 5386
	self.bottleTargetX = tx -- 5387
	self.bottleTargetY = ty -- 5388
	self.bottleSurfaceY = ty -- 5389
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5390
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5391
	self.bottleFly = { -- 5392
		x = x0, -- 5392
		y = y0, -- 5392
		x0 = x0, -- 5392
		y0 = y0, -- 5392
		vx = vx, -- 5392
		vy = vy, -- 5392
		t = 0, -- 5392
		startDepth = p.depth, -- 5392
		target = ____end -- 5392
	} -- 5392
	self.hasBottle = false -- 5393
	self:flashSet("投出", 0.4) -- 5394
	self:emit( -- 5395
		"bottleThrown", -- 5395
		{ -- 5395
			fromX = x0, -- 5396
			fromY = y0, -- 5397
			targetX = tx, -- 5398
			targetY = ty, -- 5399
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5400
		} -- 5400
	) -- 5400
end -- 5378
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5405
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5405
		return "soft" -- 5407
	end -- 5407
	local ____hitBasin_161 = hitBasin -- 5409
	if ____hitBasin_161 == nil then -- 5409
		____hitBasin_161 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5409
	end -- 5409
	if ____hitBasin_161 then -- 5409
		return "iron" -- 5410
	end -- 5410
	return "brick" -- 5412
end -- 5405
function Play.prototype.landBottle(self, fly) -- 5416
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5417
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5418
	local s = self.room.scavenger -- 5419
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5420
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5421
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5422
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5423
	self.bottleFly = nil -- 5424
	self.bottleTargetX = -1 -- 5425
	self.bottleTargetY = 0 -- 5426
	self.bottleSurfaceY = -1 -- 5427
	self.bottleLandX = x -- 5428
	self.bottleLandY = y -- 5429
	self.bottleLandDepth = fly.target.depth -- 5430
	self.bottleLandSurface = surface -- 5431
	self.bottleLandT = 0.9 -- 5432
	self:emit("bottleLanded", { -- 5433
		x = x, -- 5434
		y = y, -- 5435
		surface = surface, -- 5436
		heard = heard, -- 5437
		resonance = surface == "iron", -- 5438
		stallTicks = heard and stallTicks or 0, -- 5439
		scavState = self.scavState -- 5440
	}) -- 5440
	self:hearBottle(x, surface, fly.target.depth) -- 5442
end -- 5416
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5446
	if surface == nil then -- 5446
		surface = "brick" -- 5446
	end -- 5446
	if landDepth == nil then -- 5446
		landDepth = SCAVENGER_DEPTH -- 5446
	end -- 5446
	local s = self.room.scavenger -- 5447
	if s == nil then -- 5447
		return -- 5449
	end -- 5449
	if surface == "soft" then -- 5449
		self:flashSet("落在软土 · 没出声", 0.8) -- 5452
		return -- 5453
	end -- 5453
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5455
	if math.abs(x - self.scavX) > effRange then -- 5455
		self:flashSet("落地 · 他没听见", 0.6) -- 5457
		return -- 5458
	end -- 5458
	self.scavState = "turn" -- 5460
	self.scavT = s.hearTicks -- 5461
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5462
	local road = self.room.depth -- 5464
	local minD = road ~= nil and road.min + 12 or -40 -- 5465
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5466
	self.scavTargetDepth = surface == "iron" and math.max( -- 5467
		minD, -- 5468
		math.min(maxD, 14) -- 5468
	) or math.max( -- 5468
		minD, -- 5469
		math.min(maxD, landDepth) -- 5469
	) -- 5469
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5470
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5471
end -- 5446
function Play.prototype.stepScav(self, dt, s) -- 5475
	if self.scavState == "chase" then -- 5475
		return -- 5478
	end -- 5478
	if self.scavState == "turn" then -- 5478
		self.scavT = self.scavT - 1 -- 5481
		if self.scavT <= 0 then -- 5481
			self.scavState = "walk" -- 5483
		end -- 5483
		return -- 5485
	end -- 5485
	if self.scavState == "walk" then -- 5485
		local moved = self:moveNpcOnPlane( -- 5488
			self.scavX, -- 5488
			self.scavDepth, -- 5488
			self.scavTargetX, -- 5488
			self.scavTargetDepth, -- 5488
			s.approachSpeed, -- 5488
			dt, -- 5488
			14, -- 5488
			9, -- 5488
			s.h -- 5488
		) -- 5488
		self.scavX = moved.x -- 5489
		self.scavDepth = moved.depth -- 5490
		if moved.arrived then -- 5490
			self.scavState = "stall" -- 5492
			self.scavT = s.stallTicks + self.scavStallBonus -- 5493
			self.scavStallBonus = 0 -- 5494
			return -- 5495
		end -- 5495
		return -- 5497
	end -- 5497
	if self.scavState == "stall" then -- 5497
		self.scavT = self.scavT - 1 -- 5500
		if self.scavT <= 0 then -- 5500
			self.scavState = "back" -- 5502
		end -- 5502
		return -- 5504
	end -- 5504
	if self.scavState == "back" then -- 5504
		local homeX = math.max( -- 5507
			s.x0, -- 5507
			math.min(s.x1, self.scavX) -- 5507
		) -- 5507
		local moved = self:moveNpcOnPlane( -- 5508
			self.scavX, -- 5508
			self.scavDepth, -- 5508
			homeX, -- 5508
			SCAVENGER_DEPTH, -- 5508
			s.approachSpeed, -- 5508
			dt, -- 5508
			14, -- 5508
			9, -- 5508
			s.h -- 5508
		) -- 5508
		self.scavX = moved.x -- 5509
		self.scavDepth = moved.depth -- 5510
		if moved.arrived then -- 5510
			self.scavDepth = SCAVENGER_DEPTH -- 5512
			self.scavState = "patrol" -- 5513
			return -- 5514
		end -- 5514
		return -- 5516
	end -- 5516
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5518
	if self.scavX >= s.x1 then -- 5518
		self.scavX = s.x1 -- 5520
		self.scavDir = -1 -- 5521
	elseif self.scavX <= s.x0 then -- 5521
		self.scavX = s.x0 -- 5523
		self.scavDir = 1 -- 5524
	end -- 5524
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5526
	if math.abs(depthBack) > 0.5 then -- 5526
		local maxD = s.patrolSpeed * 0.6 * dt -- 5528
		self.scavDepth = self.scavDepth + math.max( -- 5529
			-maxD, -- 5529
			math.min(maxD, depthBack) -- 5529
		) -- 5529
	end -- 5529
end -- 5475
function Play.prototype.stepCart(self, dt, input) -- 5537
	local p = self.player -- 5538
	local c = self.room.cart -- 5539
	if self.gripping then -- 5539
		if not input.interact.held then -- 5539
			self.gripping = false -- 5543
			self:flashSet("松开车把", 0.4) -- 5544
			return -- 5545
		end -- 5545
	else -- 5545
		if not input.interact.pressed then -- 5545
			return -- 5549
		end -- 5549
		if not self:cartHandleInReach(p) then -- 5549
			return -- 5552
		end -- 5552
		local track = c.depth or 0 -- 5554
		if self:limitDepth(p, track) ~= track then -- 5554
			return -- 5556
		end -- 5556
		p.depth = track -- 5558
		p.depthSpeed = 0 -- 5559
		self.gripping = true -- 5560
		self:flashSet("握住车把", 0.4) -- 5561
		return -- 5562
	end -- 5562
	if self.cartDocked then -- 5562
		return -- 5566
	end -- 5566
	local dir = input.moveX -- 5568
	if dir == 0 then -- 5568
		return -- 5570
	end -- 5570
	local lo = math.min(c.startX, c.endX) -- 5572
	local hi = math.max(c.startX, c.endX) -- 5573
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5574
	if next < lo then -- 5574
		next = lo -- 5576
	end -- 5576
	if next > hi then -- 5576
		next = hi -- 5579
	end -- 5579
	local delta = next - self.cartAxle -- 5581
	if delta == 0 then -- 5581
		return -- 5583
	end -- 5583
	self.cartAxle = next -- 5585
	p.x = p.x + delta -- 5586
	p.facing = dir > 0 and 1 or -1 -- 5587
	self:slideX(p, 0) -- 5588
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5588
		self.gripping = false -- 5590
		self:flashSet("跟不上了，脱手", 0.6) -- 5591
		return -- 5592
	end -- 5592
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5592
		self.cartDocked = true -- 5595
		self.gripping = false -- 5596
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5597
		self:flashSet("车轮落窝", 1.2) -- 5598
		if self.room.key == "outside" then -- 5598
			self:finishOutsideCart() -- 5600
		end -- 5600
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5600
		self:flashSet("车轮回到起点", 0.5) -- 5603
	end -- 5603
end -- 5537
function Play.prototype.requestRoom(self, key, reason) -- 5611
	if self.wantRoom ~= "" then -- 5611
		return -- 5615
	end -- 5615
	self.wantRoom = key -- 5617
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5618
end -- 5611
function Play.prototype.checkCarryGate(self) -- 5625
	if self.room.key == "checkpoint" then -- 5625
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5625
			self.carryCartAxle = self.cartAxle -- 5628
			self.carryCartDocked = self.cartDocked -- 5629
			self:requestRoom("gate", "检查站出口") -- 5630
			self:flashSet("出检查站 · 城门", 1.2) -- 5631
		end -- 5631
		return -- 5633
	end -- 5633
	if self.room.key == "outside" then -- 5633
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5633
			self.carryCartAxle = self.cartAxle -- 5639
			self.carryCartDocked = self.cartDocked -- 5640
			self:requestRoom("village", "墙根走完") -- 5641
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5642
		end -- 5642
	end -- 5642
end -- 5625
function Play.prototype.aimAt(self, wx, wy) -- 5649
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5650
	self.aimX = s.x -- 5651
	self.aimY = s.y -- 5652
end -- 5649
function Play.prototype.shoot(self, a) -- 5655
	if self.isCampaign and self.reloadT > 0 then -- 5655
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5657
		return -- 5658
	end -- 5658
	local ox = a.x + a.facing * 8 -- 5660
	local muzzleY = a.y + a.h * 0.72 -- 5661
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5662
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5664
	local dx = aim.x - ox -- 5667
	local dy = aim.y - oy -- 5668
	local len = math.sqrt(dx * dx + dy * dy) -- 5669
	if len < 0.001 then -- 5669
		dx = a.facing -- 5671
		dy = 0 -- 5672
	else -- 5672
		dx = dx / len -- 5674
		dy = dy / len -- 5675
	end -- 5675
	if dx ~= 0 then -- 5675
		a.facing = dx > 0 and 1 or -1 -- 5678
	end -- 5678
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5681
	local hitEnemy = self:raycastEnemies(ray) -- 5682
	local tEnemy = hitEnemy.t -- 5683
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5684
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5685
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5686
	local tWall = solid.t -- 5687
	local rawEffect = self:consumeReloadEffect() -- 5689
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5690
	local reloadEffect = rawEffect -- 5691
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5693
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5694
	self.trace = { -- 5696
		x0 = ox, -- 5696
		y0 = oy, -- 5696
		x1 = ox + dx * t, -- 5696
		y1 = oy + dy * t, -- 5696
		hit = hit -- 5696
	} -- 5696
	self.traceT = 0.12 -- 5697
	self:applyFireDanger(ox) -- 5698
	local killed = false -- 5699
	if hit then -- 5699
		local i = hitEnemy.index -- 5701
		local e = self.enemies[i + 1] -- 5702
		local impactY = oy + dy * tEnemy -- 5703
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5704
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5705
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5705
			local pushRank = self:talentRank("push_force") -- 5707
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5708
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5709
			e.hitT = 0.3 -- 5710
			if reloadEffect == "push" then -- 5710
				local kb = 46 + 24 * pushRank -- 5712
				e.x = math.max( -- 5713
					self.room.minX + 20, -- 5713
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5713
				) -- 5713
				if pushRank > 0 then -- 5713
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5715
				end -- 5715
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5717
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5718
			else -- 5718
				self:flashSet( -- 5720
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5720
					0.8 -- 5720
				) -- 5720
			end -- 5720
			self:emit("shotResolved", { -- 5722
				hit = true, -- 5723
				enemyIndex = i, -- 5723
				enemyX = e.x, -- 5723
				aimX = aim.x, -- 5723
				aimY = aim.y, -- 5723
				impactX = ox + dx * t, -- 5724
				impactY = oy + dy * t, -- 5724
				shield = true -- 5724
			}) -- 5724
			self:beginReload() -- 5726
			return -- 5727
		end -- 5727
		e.alive = false -- 5729
		e.hitT = 0.4 -- 5730
		killed = true -- 5731
		self:flashSet("命中", 0.6) -- 5732
		self:dropFor(e) -- 5733
		local lpRank = self:talentRank("lantern_pierce") -- 5734
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5734
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5736
			self:blindNearby(e, blindRadius, i) -- 5737
		end -- 5737
		if reloadEffect == "push" then -- 5737
			local pushRank = self:talentRank("push_force") -- 5740
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5741
			if pushRank > 0 then -- 5741
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5743
			end -- 5743
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5745
		elseif reloadEffect == "echo" then -- 5745
			local echoRank = self:talentRank("echo_wide") -- 5747
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5748
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5749
		elseif reloadEffect == "light" then -- 5749
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5751
		end -- 5751
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5751
		self:damageProp(solid.box, 1) -- 5754
	else -- 5754
		self:flashSet("打空", 0.35) -- 5756
	end -- 5756
	if self.isCampaign then -- 5756
		self:beginReload() -- 5759
	end -- 5759
	self:emit("shotResolved", { -- 5761
		hit = hit, -- 5762
		enemyIndex = hit and hitEnemy.index or -1, -- 5763
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5764
		aimX = aim.x, -- 5765
		aimY = aim.y, -- 5766
		impactX = ox + dx * t, -- 5767
		impactY = oy + dy * t -- 5768
	}) -- 5768
end -- 5655
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5773
	local i = 0 -- 5774
	do -- 5774
		i = 0 -- 5775
		while i < #self.enemies do -- 5775
			do -- 5775
				if i == skipIndex then -- 5775
					goto __continue969 -- 5777
				end -- 5777
				local e = self.enemies[i + 1] -- 5779
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5779
					goto __continue969 -- 5781
				end -- 5781
				e.warnT = 0 -- 5783
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5784
				local pushDir = e.x >= center.x and 1 or -1 -- 5785
				e.x = math.max( -- 5786
					self.room.minX + 20, -- 5786
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5786
				) -- 5786
			end -- 5786
			::__continue969:: -- 5786
			i = i + 1 -- 5775
		end -- 5775
	end -- 5775
end -- 5773
function Play.prototype.applyFireDanger(self, shotX) -- 5791
	local ____temp_167 = self.isCampaign and self.run.joined -- 5792
	if ____temp_167 then -- 5792
		local ____opt_162 = self.room.campaign -- 5792
		local ____temp_166 = (____opt_162 and ____opt_162.chapter) == "S" -- 5793
		if not ____temp_166 then -- 5793
			local ____opt_164 = self.room.campaign -- 5793
			____temp_166 = (____opt_164 and ____opt_164.chapter) == "C" -- 5793
		end -- 5793
		____temp_167 = ____temp_166 -- 5792
	end -- 5792
	local isStorySc = ____temp_167 -- 5792
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5792
		return -- 5795
	end -- 5795
	local dangerX = shotX -- 5797
	local best = -1 -- 5798
	local bestD = 1000000000 -- 5799
	local i = 0 -- 5800
	do -- 5800
		i = 0 -- 5801
		while i < #self.enemies do -- 5801
			do -- 5801
				local e = self.enemies[i + 1] -- 5802
				if not e.alive then -- 5802
					goto __continue975 -- 5804
				end -- 5804
				local d = math.abs(e.x - self.partner.x) -- 5806
				if d < bestD then -- 5806
					bestD = d -- 5808
					best = i -- 5809
				end -- 5809
			end -- 5809
			::__continue975:: -- 5809
			i = i + 1 -- 5801
		end -- 5801
	end -- 5801
	if best >= 0 then -- 5801
		dangerX = self.enemies[best + 1].x -- 5813
	end -- 5813
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5813
		return -- 5817
	end -- 5817
	local exposed = self:childExposed(dangerX) -- 5819
	local before = self.escort.fear -- 5820
	local dangerId = self.nextDangerId -- 5821
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5822
	self.nextDangerId = self.nextDangerId + 1 -- 5823
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5824
	if after > before then -- 5824
		self:flashSet( -- 5826
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5826
			1 -- 5826
		) -- 5826
	elseif not exposed then -- 5826
		self:flashSet("枪声没够到她", 0.5) -- 5828
	end -- 5828
end -- 5791
function Play.prototype.childExposed(self, dangerX) -- 5833
	local c = self.partner -- 5834
	if not c.alive then -- 5834
		return false -- 5836
	end -- 5836
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5836
		self.boxes, -- 5839
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5839
	) then -- 5839
		return false -- 5840
	end -- 5840
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5840
		return false -- 5843
	end -- 5843
	local toDanger = dangerX - c.x -- 5845
	local toPlayer = self.player.x - c.x -- 5846
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5846
		return false -- 5849
	end -- 5849
	return true -- 5851
end -- 5833
function Play.prototype.raycastEnemies(self, ray) -- 5855
	local best = -1 -- 5856
	local bestI = -1 -- 5857
	do -- 5857
		local i = 0 -- 5858
		while i < #self.enemies do -- 5858
			do -- 5858
				local e = self.enemies[i + 1] -- 5859
				if not e.alive then -- 5859
					goto __continue990 -- 5861
				end -- 5861
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5863
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5864
				if t >= 0 and (best < 0 or t < best) then -- 5864
					best = t -- 5866
					bestI = i -- 5867
				end -- 5867
			end -- 5867
			::__continue990:: -- 5867
			i = i + 1 -- 5858
		end -- 5858
	end -- 5858
	return {t = best, index = bestI} -- 5870
end -- 5855
function Play.prototype.raycastWorld(self, ray) -- 5873
	return self:raycastSolid(ray).t -- 5874
end -- 5873
function Play.prototype.raycastSolid(self, ray) -- 5878
	local best = -1 -- 5879
	local bestBox = nil -- 5880
	for ____, box in ipairs(self.boxes) do -- 5881
		do -- 5881
			if box.broken == true or box.hidden == true then -- 5881
				goto __continue995 -- 5883
			end -- 5883
			local t = hitBox(ray, box) -- 5888
			if t > 2 and (best < 0 or t < best) then -- 5888
				best = t -- 5891
				bestBox = box -- 5892
			end -- 5892
		end -- 5892
		::__continue995:: -- 5892
	end -- 5892
	if ray.dy < 0 then -- 5892
		local t = -ray.y / ray.dy -- 5896
		if t >= 0 and (best < 0 or t < best) then -- 5896
			best = t -- 5898
			bestBox = nil -- 5899
		end -- 5899
	end -- 5899
	return {t = best, box = bestBox} -- 5902
end -- 5878
function Play.prototype.dropFor(self, e) -- 5906
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5906
		return -- 5908
	end -- 5908
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5908
		return -- 5911
	end -- 5911
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5913
	local ____self_pickups_168 = self.pickups -- 5913
	____self_pickups_168[#____self_pickups_168 + 1] = { -- 5914
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5915
		kind = e.drop, -- 5915
		x = e.x, -- 5915
		y = e.y, -- 5915
		depth = e.depth, -- 5916
		label = label .. " ×1" -- 5916
	} -- 5916
	self:log("掉落 " .. label) -- 5918
end -- 5906
function Play.prototype.damageProp(self, b, amount) -- 5922
	if b.breakable == nil or b.broken == true then -- 5922
		return -- 5924
	end -- 5924
	local ____b_breakable_169, ____hp_170 = b.breakable, "hp" -- 5924
	____b_breakable_169[____hp_170] = ____b_breakable_169[____hp_170] - amount -- 5926
	if b.breakable.hp > 0 then -- 5926
		if b.id ~= nil then -- 5926
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5929
			state.hp = b.breakable.hp -- 5930
			self.run.props[b.id] = state -- 5931
		end -- 5931
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5933
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5934
		return -- 5935
	end -- 5935
	b.broken = true -- 5937
	for ____, other in ipairs(self.boxes) do -- 5938
		if other.id ~= nil and other.id == b.id then -- 5938
			other.broken = true -- 5940
		end -- 5940
	end -- 5940
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5943
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5944
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5945
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5946
end -- 5922
function Play.prototype.slideDepth(self, a, distance) -- 5950
	a.depth = self:limitDepth(a, a.depth + distance) -- 5951
end -- 5950
function Play.prototype.limitDepth(self, a, target) -- 5954
	local road = self.room.depth -- 5955
	if road == nil or target == a.depth then -- 5955
		return a.depth -- 5957
	end -- 5957
	local next = math.max( -- 5959
		road.min, -- 5959
		math.min(road.max, target) -- 5959
	) -- 5959
	local half = a.w / 2 -- 5960
	for ____, b in ipairs(self.boxes) do -- 5961
		do -- 5961
			local footprint = b.depth -- 5962
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5962
				goto __continue1014 -- 5967
			end -- 5967
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5969
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5970
			if a.depth <= front and next > front then -- 5970
				next = front -- 5972
			elseif a.depth >= back and next < back then -- 5972
				next = back -- 5974
			end -- 5974
		end -- 5974
		::__continue1014:: -- 5974
	end -- 5974
	return next -- 5977
end -- 5954
function Play.prototype.cartLatchBounds(self) -- 5981
	if self.room.key ~= "outside" or self.cartDocked then -- 5981
		return nil -- 5982
	end -- 5982
	local arch = self.room.arch -- 5983
	local halfWidth = self.room.cart.bodyW / 2 -- 5984
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5985
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5986
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5987
end -- 5981
function Play.prototype.slideX(self, a, dx) -- 5991
	local nx = a.x + dx -- 5992
	local half = a.w / 2 -- 5993
	local room = self.room -- 5994
	nx = math.max( -- 5995
		room.minX + half, -- 5995
		math.min(room.maxX - half, nx) -- 5995
	) -- 5995
	local i = 0 -- 5996
	do -- 5996
		i = 0 -- 5997
		while i < #self.boxes do -- 5997
			do -- 5997
				local b = self.boxes[i + 1] -- 5998
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5998
					goto __continue1023 -- 6000
				end -- 6000
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6000
					goto __continue1023 -- 6003
				end -- 6003
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6003
					goto __continue1023 -- 6006
				end -- 6006
				if nx + half > b.x0 and nx - half < b.x1 then -- 6006
					if a.x <= b.x0 then -- 6006
						nx = b.x0 - half -- 6010
					elseif a.x >= b.x1 then -- 6010
						nx = b.x1 + half -- 6012
					else -- 6012
						nx = a.x -- 6014
					end -- 6014
				end -- 6014
			end -- 6014
			::__continue1023:: -- 6014
			i = i + 1 -- 5997
		end -- 5997
	end -- 5997
	local latch = self:cartLatchBounds() -- 6018
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6018
		if a.x <= latch.x then -- 6018
			nx = latch.x - half -- 6023
		elseif a.x >= latch.x + latch.width then -- 6023
			nx = latch.x + latch.width + half -- 6025
		else -- 6025
			nx = a.x -- 6027
		end -- 6027
	end -- 6027
	a.x = nx -- 6030
end -- 5991
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6034
	local gMul = 1 -- 6035
	if usePlayerFeel == true then -- 6035
		if self.jumpCutActive and a.vy > 80 then -- 6035
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6039
		end -- 6039
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6039
			gMul = 0.8 -- 6042
		elseif not a.onGround and a.vy < -55 then -- 6042
			gMul = 1.24 -- 6044
		end -- 6044
	end -- 6044
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6047
	if a.vy < -900 then -- 6047
		a.vy = -900 -- 6049
	end -- 6049
	local ny = a.y + a.vy * dt -- 6051
	local half = a.w / 2 -- 6052
	if a.vy <= 0 then -- 6052
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6055
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6056
		local ground = self:groundAt( -- 6057
			a.x, -- 6057
			a.y + 0.5 + reach, -- 6057
			half, -- 6057
			a.depth, -- 6057
			crouchRise -- 6057
		) -- 6057
		if ny <= ground then -- 6057
			ny = ground -- 6059
			a.vy = 0 -- 6060
			a.onGround = true -- 6061
		else -- 6061
			a.onGround = false -- 6063
		end -- 6063
	else -- 6063
		a.onGround = false -- 6066
		local i = 0 -- 6067
		do -- 6067
			i = 0 -- 6068
			while i < #self.boxes do -- 6068
				do -- 6068
					local b = self.boxes[i + 1] -- 6069
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6069
						goto __continue1046 -- 6071
					end -- 6071
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6071
						goto __continue1046 -- 6074
					end -- 6074
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6074
						goto __continue1046 -- 6077
					end -- 6077
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6077
						ny = b.y0 - a.h -- 6080
						a.vy = 0 -- 6081
					end -- 6081
				end -- 6081
				::__continue1046:: -- 6081
				i = i + 1 -- 6068
			end -- 6068
		end -- 6068
	end -- 6068
	a.y = ny -- 6085
end -- 6034
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6089
	if depth == nil then -- 6089
		depth = 0 -- 6089
	end -- 6089
	if crouchRise == nil then -- 6089
		crouchRise = 0 -- 6089
	end -- 6089
	local g = -9999 -- 6090
	local i = 0 -- 6091
	do -- 6091
		i = 0 -- 6092
		while i < #self.floors do -- 6092
			local f = self.floors[i + 1] -- 6093
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6093
				g = f.y1 -- 6096
			end -- 6096
			i = i + 1 -- 6092
		end -- 6092
	end -- 6092
	do -- 6092
		i = 0 -- 6099
		while i < #self.boxes do -- 6099
			do -- 6099
				local b = self.boxes[i + 1] -- 6100
				if b.broken == true or b.hidden == true or b.soft == true then -- 6100
					goto __continue1056 -- 6102
				end -- 6102
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6104
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6104
					g = b.y1 -- 6107
				end -- 6107
			end -- 6107
			::__continue1056:: -- 6107
			i = i + 1 -- 6099
		end -- 6099
	end -- 6099
	return g -- 6110
end -- 6089
function Play.prototype.updateCamera(self, dt) -- 6113
	local p = self.player -- 6114
	local tx = p.x + p.facing * 30 -- 6115
	local ty = p.y + CAM_LOOK_UP -- 6116
	local k = math.min(1, CAM_FOLLOW * dt) -- 6117
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6118
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6119
end -- 6113
function Play.prototype.clampCamera(self, w, h) -- 6123
	local room = self.room -- 6124
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6125
	local spanX = room.maxX - room.minX -- 6126
	if spanX <= halfW * 2 then -- 6126
		self.cam.x = (room.minX + room.maxX) / 2 -- 6128
	else -- 6128
		self.cam.x = math.max( -- 6130
			room.minX + halfW, -- 6130
			math.min(room.maxX - halfW, self.cam.x) -- 6130
		) -- 6130
	end -- 6130
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6133
	local spanY = room.height -- 6134
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6135
	if spanY <= halfH * 2 then -- 6135
		self.cam.y = camY -- 6137
	else -- 6137
		self.cam.y = math.max( -- 6139
			camY, -- 6139
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6139
		) -- 6139
	end -- 6139
end -- 6123
function Play.prototype.flashSet(self, text, t) -- 6143
	self.flash = text -- 6144
	self.flashT = t -- 6145
end -- 6143
function Play.prototype.statusText(self) -- 6149
	local p = self.player -- 6150
	local parts = {} -- 6151
	local who = self.childMode and "小满" or "周戍" -- 6152
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6153
	if self.room.key == "prologue" then -- 6153
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6156
		if self.phase == "prologue-wake" then -- 6156
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6158
		elseif self.phase == "prologue-shadow" then -- 6158
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6160
		elseif self.phase == "prologue-escape" then -- 6160
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6162
		elseif self.phase == "prologue-hide" then -- 6162
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6164
		elseif self.phase == "prologue-wait" then -- 6164
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6166
		elseif self.phase == "prologue-give" then -- 6166
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6168
		else -- 6168
			parts[#parts + 1] = "跟随" -- 6170
		end -- 6170
		if self.paused then -- 6170
			parts[#parts + 1] = "已暂停" -- 6173
		end -- 6173
		return table.concat(parts, " · ") -- 6175
	end -- 6175
	if self.room.key == "street" then -- 6175
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6178
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6179
		if self.paused then -- 6179
			parts[#parts + 1] = "已暂停" -- 6181
		end -- 6181
		return table.concat(parts, " · ") -- 6183
	end -- 6183
	if self.room.key == "gate" then -- 6183
		local ____temp_171 -- 6186
		if self.room.story == nil then -- 6186
			____temp_171 = nil -- 6186
		else -- 6186
			____temp_171 = self.room.story.gate -- 6186
		end -- 6186
		local g = ____temp_171 -- 6186
		if g ~= nil then -- 6186
			parts[#parts + 1] = self:gateLabel() -- 6188
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6189
				0, -- 6190
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6190
			))) .. " 秒" -- 6190
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6191
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6192
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6193
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6194
			if self.gateFailCount > 0 then -- 6194
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6196
			end -- 6196
			if self.flash ~= "" then -- 6196
				parts[#parts + 1] = self.flash -- 6199
			end -- 6199
		end -- 6199
		if self.paused then -- 6199
			parts[#parts + 1] = "已暂停" -- 6203
		end -- 6203
		return table.concat(parts, " · ") -- 6205
	end -- 6205
	if self.room.key == "forest" then -- 6205
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6208
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6209
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6210
		if self.caughtT > 0 then -- 6210
			parts[#parts + 1] = "复位中" -- 6212
		end -- 6212
		if self.paused then -- 6212
			parts[#parts + 1] = "已暂停" -- 6215
		end -- 6215
		return table.concat(parts, " · ") -- 6217
	end -- 6217
	if self.room.key == "tower" then -- 6217
		if self.phase == "tower-wait" then -- 6217
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6221
		elseif self.phase == "tower-knock" then -- 6221
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6223
		elseif self.phase == "tower-enter" then -- 6223
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6225
		elseif self.phase == "tower-desk" then -- 6225
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6227
		elseif self.phase == "tower-given" then -- 6227
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6229
		else -- 6229
			parts[#parts + 1] = "片尾" -- 6231
		end -- 6231
		if self.paused then -- 6231
			parts[#parts + 1] = "已暂停" -- 6234
		end -- 6234
		return table.concat(parts, " · ") -- 6236
	end -- 6236
	if self.room.key == "village" then -- 6236
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6239
		if self.hasBottle then -- 6239
			parts[#parts + 1] = "有瓶" -- 6241
		elseif self.bottleFly ~= nil then -- 6241
			parts[#parts + 1] = "瓶在飞" -- 6243
		else -- 6243
			parts[#parts + 1] = "空手" -- 6245
		end -- 6245
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6247
		if self.scavChase then -- 6247
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6249
		end -- 6249
		if self.passed then -- 6249
			parts[#parts + 1] = "已过通行线" -- 6252
		end -- 6252
		if self.paused then -- 6252
			parts[#parts + 1] = "已暂停" -- 6255
		end -- 6255
		return table.concat(parts, " · ") -- 6257
	end -- 6257
	local isChild = self.childMode -- 6260
	if isChild then -- 6260
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6262
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6263
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6264
	else -- 6264
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6266
		if p.rollT > 0 then -- 6266
			parts[#parts + 1] = "翻滚中" -- 6268
		end -- 6268
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6270
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6271
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6272
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6273
	end -- 6273
	if self.checkpoint >= 0 then -- 6273
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6276
	end -- 6276
	if self.paused then -- 6276
		parts[#parts + 1] = "已暂停" -- 6279
	end -- 6279
	return table.concat(parts, " · ") -- 6281
end -- 6149
function Play.prototype.aliveEnemies(self) -- 6285
	local n = 0 -- 6286
	local i = 0 -- 6287
	do -- 6287
		i = 0 -- 6288
		while i < #self.enemies do -- 6288
			if self.enemies[i + 1].alive then -- 6288
				n = n + 1 -- 6290
			end -- 6290
			i = i + 1 -- 6288
		end -- 6288
	end -- 6288
	return n -- 6293
end -- 6285
function Play.prototype.threatened(self) -- 6298
	do -- 6298
		local i = 0 -- 6299
		while i < #self.enemies do -- 6299
			local e = self.enemies[i + 1] -- 6300
			if e.alive and e.warnT > 0 then -- 6300
				return true -- 6302
			end -- 6302
			i = i + 1 -- 6299
		end -- 6299
	end -- 6299
	return false -- 6305
end -- 6298
function Play.prototype.gateSecondsLeft(self) -- 6308
	local ____temp_172 -- 6309
	if self.room.story == nil then -- 6309
		____temp_172 = nil -- 6309
	else -- 6309
		____temp_172 = self.room.story.gate -- 6309
	end -- 6309
	local g = ____temp_172 -- 6309
	if g == nil then -- 6309
		return 0 -- 6311
	end -- 6311
	return math.max( -- 6313
		0, -- 6313
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6313
	) -- 6313
end -- 6308
function Play.prototype.gateLabel(self) -- 6316
	if self.phase == "gate-idle" then -- 6316
		return "待就位" -- 6318
	end -- 6318
	if self.phase == "gate-hold" then -- 6318
		return "守点中" -- 6321
	end -- 6321
	if self.phase == "gate-send" then -- 6321
		return "送别" -- 6324
	end -- 6324
	if self.phase == "gate-farewell" then -- 6324
		return "嘱咐 " .. tostring(self.phaseTick) -- 6327
	end -- 6327
	if self.phase == "gate-count" then -- 6327
		return "数数 " .. tostring(self.countTick) -- 6330
	end -- 6330
	return "她走" -- 6332
end -- 6316
function Play.prototype.dogLabel(self) -- 6336
	if self.dogState == "ear" then -- 6336
		return "转耳" -- 6338
	end -- 6338
	if self.dogState == "chase" then -- 6338
		return "追" -- 6341
	end -- 6341
	if self.dogState == "sniff" then -- 6341
		return "停" -- 6344
	end -- 6344
	if self.dogState == "back" then -- 6344
		return "回线" -- 6347
	end -- 6347
	return "巡逻" -- 6349
end -- 6336
function Play.prototype.doorXOf(self) -- 6352
	local ____temp_173 -- 6353
	if self.room.story == nil then -- 6353
		____temp_173 = nil -- 6353
	else -- 6353
		____temp_173 = self.room.story.tower -- 6353
	end -- 6353
	local t = ____temp_173 -- 6353
	return t == nil and 0 or t.doorX -- 6354
end -- 6352
function Play.prototype.scavLabel(self) -- 6358
	if self.scavState == "chase" then -- 6358
		return "追" -- 6360
	end -- 6360
	if self.scavState == "turn" then -- 6360
		return "转头" -- 6363
	end -- 6363
	if self.scavState == "walk" then -- 6363
		return "赶来" -- 6366
	end -- 6366
	if self.scavState == "stall" then -- 6366
		return "停住" -- 6369
	end -- 6369
	if self.scavState == "back" then -- 6369
		return "回位" -- 6372
	end -- 6372
	return "巡逻" -- 6374
end -- 6358
function Play.prototype.hintText(self) -- 6378
	if self.paused then -- 6378
		return "Esc 继续 · R 重置" -- 6380
	end -- 6380
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6380
		if self:threatened() then -- 6380
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6386
		end -- 6386
		if self.coverHug then -- 6386
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6389
		end -- 6389
		if self.coverNear then -- 6389
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6392
		end -- 6392
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6394
	end -- 6394
	if self.flash ~= "" then -- 6394
		return self.flash -- 6397
	end -- 6397
	if self.room.key == "prologue" then -- 6397
		if self.phase == "prologue-wake" then -- 6397
			return "父亲在门外唤 · 小满睁眼" -- 6401
		end -- 6401
		if self.phase == "prologue-shadow" then -- 6401
			return "墙上两道人影 · 碗滚到脚边" -- 6404
		end -- 6404
		if self.phase == "prologue-escape" then -- 6404
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6407
		end -- 6407
		if self.phase == "prologue-hide" then -- 6407
			return "柜门合上 · 屏住呼吸" -- 6410
		end -- 6410
		if self.phase == "prologue-wait" then -- 6410
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6413
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6414
		end -- 6414
		if self.phase == "prologue-give" then -- 6414
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6417
		end -- 6417
		return "她跟着你了 · 两人一起走到门口 680" -- 6419
	end -- 6419
	if self.room.key == "street" then -- 6419
		if self:aliveEnemies() > 0 then -- 6419
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6423
		end -- 6423
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6425
	end -- 6425
	if self.room.key == "gate" then -- 6425
		local ____temp_174 -- 6428
		if self.room.story == nil then -- 6428
			____temp_174 = nil -- 6428
		else -- 6428
			____temp_174 = self.room.story.gate -- 6428
		end -- 6428
		local g = ____temp_174 -- 6428
		if g ~= nil then -- 6428
			if self.phase == "gate-idle" then -- 6428
				if self.gateNeedConfirm then -- 6428
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6432
				end -- 6432
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6434
			end -- 6434
			if self.phase == "gate-hold" then -- 6434
				if self.coveredFlash > 0 then -- 6434
					return "掩体挡下了这一枪 · 别露头" -- 6438
				end -- 6438
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6440
			end -- 6440
			if self.phase == "gate-send" then -- 6440
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6443
			end -- 6443
			if self.phase == "gate-farewell" then -- 6443
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6446
			end -- 6446
			if self.phase == "gate-count" then -- 6446
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6446
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6450
				end -- 6450
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6452
			end -- 6452
			return "她自己走 · 跟着出城门 1120" -- 6454
		end -- 6454
	end -- 6454
	if self.room.key == "forest" then -- 6454
		if self.dogState == "chase" then -- 6454
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6459
		end -- 6459
		if self.dogState == "ear" then -- 6459
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6462
		end -- 6462
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6464
	end -- 6464
	if self.room.key == "tower" then -- 6464
		if self.phase == "tower-wait" then -- 6464
			return "走到门前 445 点一次 E 敲两下" -- 6468
		end -- 6468
		if self.phase == "tower-knock" then -- 6468
			return "敲两下 · 等门开" -- 6471
		end -- 6471
		if self.phase == "tower-given" then -- 6471
			return "递交针套和纸条 · 看登记簿最后一行" -- 6474
		end -- 6474
		return "片尾 · 点 E 再玩一次，回到序章" -- 6476
	end -- 6476
	if self.room.key == "village" then -- 6476
		if self.bottleFly ~= nil then -- 6476
			return "等瓶子落地 · 触地才发声" -- 6480
		end -- 6480
		if self.hasBottle then -- 6480
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6483
		end -- 6483
		if self.passed then -- 6483
			return "右侧暗渠口 · 蹲下向后墙走" -- 6486
		end -- 6486
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6488
	end -- 6488
	if self.room.key == "outside" then -- 6488
		if self.focusCart then -- 6488
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6492
		end -- 6492
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6494
	end -- 6494
	if self.escort.state == "frozen" then -- 6494
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6494
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6498
		end -- 6498
		return "小满吓住了 · 走过去，靠近再点 E" -- 6500
	end -- 6500
	if self.escort.state == "calming" then -- 6500
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6503
	end -- 6503
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6505
end -- 6378
__TS__SetDescriptor( -- 6378
	Play.prototype, -- 6378
	"paused", -- 6378
	{ -- 6378
		get = function(self) -- 6378
			return self.isPaused -- 672
		end, -- 672
		set = function(self, value) -- 672
			self.isPaused = value -- 674
			if value then -- 674
				self.jumpBufT = 0 -- 675
			end -- 675
		end -- 675
	}, -- 675
	true -- 675
) -- 675
return ____exports -- 675