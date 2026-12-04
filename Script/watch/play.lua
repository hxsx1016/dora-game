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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 6506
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
function makeActor(room, index) -- 6506
	local sp = room.spawns -- 6507
	if index < 0 or index >= #sp then -- 6508
		return { -- 6509
			x = 0, -- 6509
			y = 0, -- 6509
			depth = 0, -- 6509
			depthSpeed = 0, -- 6509
			vx = 0, -- 6509
			vy = 0, -- 6509
			w = CHILD_W, -- 6509
			h = CHILD_H, -- 6509
			onGround = true, -- 6509
			facing = 1, -- 6509
			crouch = false, -- 6509
			rollT = 0, -- 6509
			covered = false, -- 6509
			alive = false -- 6509
		} -- 6509
	end -- 6509
	local s = sp[index + 1] -- 6511
	local child = s.h < SOLDIER_H -- 6512
	local ground = room.depth -- 6513
	local depth = ground == nil and 0 or math.max( -- 6514
		ground.min, -- 6514
		math.min(ground.max, s.depth or 0) -- 6514
	) -- 6514
	return { -- 6515
		x = s.x, -- 6516
		y = s.y, -- 6516
		depth = depth, -- 6516
		depthSpeed = 0, -- 6516
		vx = 0, -- 6516
		vy = 0, -- 6516
		w = child and CHILD_W or SOLDIER_W, -- 6517
		h = child and CHILD_H or SOLDIER_H, -- 6518
		onGround = true, -- 6519
		facing = 1, -- 6519
		crouch = false, -- 6519
		rollT = 0, -- 6519
		covered = false, -- 6519
		alive = true -- 6519
	} -- 6519
end -- 6519
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6524
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6525
end -- 6524
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6532
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6533
end -- 6532
function rayInterval(origin, direction, min, max) -- 6540
	if direction == 0 then -- 6541
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6542
	end -- 6542
	local a = (min - origin) / direction -- 6544
	local b = (max - origin) / direction -- 6545
	return { -- 6546
		min = math.min(a, b), -- 6546
		max = math.max(a, b) -- 6546
	} -- 6546
end -- 6546
function hitBox(ray, box) -- 6550
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6551
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6552
	local enter = math.max(0, x.min, y.min) -- 6553
	local leave = math.min(99999, x.max, y.max) -- 6554
	if box.depth ~= nil then -- 6555
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6556
		enter = math.max(enter, depth.min) -- 6557
		leave = math.min(leave, depth.max) -- 6558
	end -- 6558
	return leave >= enter and enter or -1 -- 6560
end -- 6560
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
	if tick >= ____exports.GATE_COUNT_END then -- 69
		return 20 -- 69
	end -- 69
	if tick >= 1260 then -- 70
		return 19 -- 70
	end -- 70
	if tick >= 1080 then -- 71
		return 18 -- 71
	end -- 71
	if tick >= 480 then -- 72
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
	if zoom < 1 then -- 302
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
	if key == "prologue" then -- 332
		return "prologue-wait" -- 335
	end -- 335
	if key == "street" then -- 337
		return "street-run" -- 338
	end -- 338
	if key == "gate" then -- 340
		return "gate-idle" -- 341
	end -- 341
	if key == "gatepath" then -- 343
		return "gatepath-start" -- 344
	end -- 344
	if key == "forest" then -- 346
		return "forest-run" -- 347
	end -- 347
	if key == "tower" then -- 349
		return "tower-wait" -- 350
	end -- 350
	if key == "museum" then -- 352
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
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 702
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 703
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 704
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
	if soloRoom then -- 725
		if self.run.source == "chapter" then -- 727
			self.phase = "museum-cabinet" -- 728
		else -- 728
			local mp = self.archive.museumPhase -- 731
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 732
		end -- 732
	end -- 732
	if wr.story ~= nil then -- 738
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
	if self.isCampaign then -- 750
		self:setupCampaign() -- 751
	else -- 751
		self:buildEnemies() -- 753
	end -- 753
	if resume ~= nil and resume.checkpoint > 0 then -- 756
		self.checkpoint = resume.checkpoint -- 757
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 758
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
			if r.cost.wood ~= nil then -- 790
				cost.wood = r.cost.wood -- 791
			end -- 791
			if r.cost.bell ~= nil then -- 793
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
	if self.archive.artifactOwned then -- 806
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
	if view.justCraftedTimer > 0 then -- 827
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 828
	end -- 828
end -- 820
function Play.prototype.inCraftBenchReach(self) -- 832
	local x = self.player.x - self.room.minX -- 833
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 834
end -- 832
function Play.prototype.openCraftBench(self) -- 838
	if self.room.key ~= "escort3" or self.craftBench.active then -- 839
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
	if not self.craftBench.active then -- 861
		return -- 862
	end -- 862
	self.craftBench.active = false -- 864
	self.craftBench.justCraftedTimer = 0 -- 865
	self.carryOn = true -- 866
	self.run.story.carry = true -- 867
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 868
	self:log("离站背起") -- 869
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 870
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 871
		self:triggerDeferredEscort3Draft() -- 872
	end -- 872
end -- 860
function Play.prototype.triggerDeferredEscort3Draft(self) -- 877
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 878
		return false -- 879
	end -- 879
	if self.run.story.talents == nil then -- 881
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 882
	end -- 882
	local st = self.run.story.talents -- 884
	if not st.deferred and st.room == "escort3" then -- 885
		return false -- 886
	end -- 886
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 888
	if self.useEscortDeathSummary and #st.offers > 0 then -- 889
		self.jumpBufT = 0 -- 890
		self.talentModalActive = true -- 891
	end -- 891
	self.sessionDirty = true -- 893
	return #st.offers > 0 -- 894
end -- 877
function Play.prototype.openTalentDraft(self) -- 898
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 899
		self.jumpBufT = 0 -- 900
		self.talentModalActive = true -- 901
	end -- 901
end -- 898
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 909
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 910
		return false -- 911
	end -- 911
	local recipe = findRecipe(recipeId) -- 913
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 914
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 915
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 916
		return false -- 917
	end -- 917
	local missing = missingMaterials(self.run.inventory, recipe) -- 919
	if #missing > 0 then -- 920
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
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 949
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
	if not self.archive.artifactOwned or self.childMode then -- 964
		return false -- 965
	end -- 965
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 967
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
		if self.run.taken[k] == true then -- 981
			taken[#taken + 1] = k -- 982
		end -- 982
	end -- 982
	local segments = {} -- 985
	for k in pairs(story.segments) do -- 986
		if story.segments[k] == true then -- 987
			segments[#segments + 1] = k -- 988
		end -- 988
	end -- 988
	local props = {} -- 991
	for k in pairs(self.run.props) do -- 992
		local st = self.run.props[k] -- 993
		if st ~= nil then -- 994
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 995
		end -- 995
	end -- 995
	local talentRanks = {} -- 1004
	if story.talents ~= nil then -- 1005
		local ti = 0 -- 1006
		do -- 1006
			ti = 0 -- 1007
			while ti < #ALL_TALENTS do -- 1007
				local tid = ALL_TALENTS[ti + 1] -- 1008
				local rk = story.talents.ranks[tid] or 0 -- 1009
				if rk > 0 then -- 1010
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
		) or nil, -- 1070
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1071
		gateFailCount = self.gateFailCount, -- 1072
		gateNeedConfirm = self.gateNeedConfirm, -- 1073
		hasBottle = self.hasBottle, -- 1074
		villagePassed = self.passed -- 1075
	} -- 1075
end -- 975
function Play.prototype.submitFeIntent(self, intent) -- 1083
	local kind = intent == nil and "" or intent.kind -- 1084
	if kind == "gateReunionHold" then -- 1085
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1086
			return false -- 1087
		end -- 1087
		local holding = intent.holding == true -- 1089
		self.intentGateReunionHold = holding -- 1090
		if not holding and self.phase == "gate-wait" then -- 1091
			if self.handTicks > 0 then -- 1092
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1093
			end -- 1093
			self.handTicks = 0 -- 1095
			self.handArmed = true -- 1096
		end -- 1096
		return true -- 1098
	end -- 1098
	if kind == "reloadOpen" then -- 1100
		local camp = self.room.campaign -- 1101
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1102
			return false -- 1103
		end -- 1103
		self:beginReload() -- 1105
		return self.reloadOpen -- 1106
	end -- 1106
	if kind == "reloadPathPreview" then -- 1108
		local path = intent.path -- 1109
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1110
	end -- 1110
	if kind == "reloadTapNode" then -- 1112
		local node = intent.node -- 1113
		if type(node) == "number" then -- 1114
			self:reloadTapNode(node) -- 1115
			return true -- 1116
		end -- 1116
		return false -- 1118
	end -- 1118
	if kind == "reloadPathCommit" then -- 1120
		local path = intent.path -- 1121
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1122
			local list = path -- 1123
			local i = 0 -- 1124
			do -- 1124
				i = 0 -- 1125
				while i < #list do -- 1125
					do -- 1125
						if i == 0 and list[i + 1] == RELOAD_START then -- 1126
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
	if kind == "reloadCancel" then -- 1135
		self:closeReloadPuzzle() -- 1136
		return true -- 1137
	end -- 1137
	if kind == "reloadUseAmmo" then -- 1139
		return self:useAmmoPack() -- 1140
	end -- 1140
	if kind == "craftSubmit" then -- 1142
		local recipeId = intent.recipeId -- 1143
		local requestId = intent.requestId -- 1144
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1145
			return self:craftAtBench(recipeId, requestId) -- 1146
		end -- 1146
		return false -- 1148
	end -- 1148
	if kind == "craftEquip" then -- 1150
		local weaponId = intent.weaponId -- 1151
		if type(weaponId) == "string" then -- 1152
			return self:equipWeapon(weaponId) -- 1153
		end -- 1153
		return false -- 1155
	end -- 1155
	if kind == "craftClose" then -- 1157
		self:closeCraftBench() -- 1158
		return true -- 1159
	end -- 1159
	if kind == "chooseTalent" then -- 1161
		local slot = intent.slot -- 1162
		if type(slot) == "number" then -- 1163
			return self:chooseTalent(slot) -- 1164
		end -- 1164
		return false -- 1166
	end -- 1166
	if kind == "wellPick" then -- 1168
		return self:pickWell() -- 1169
	end -- 1169
	if kind == "museumInteract" then -- 1171
		local target = type(intent.target) == "string" and intent.target or "" -- 1172
		if target == "well_pickup" or target == "well" then -- 1173
			return self:pickWell() -- 1174
		end -- 1174
		if self.room.key ~= "museum" then -- 1176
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
	if self.phase == "museum-cabinet" then -- 1191
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1192
			self.pendingMuseumIntentTarget = "cabinet" -- 1193
			return true -- 1194
		end -- 1194
	end -- 1194
	if self.phase == "museum-hall" then -- 1197
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1198
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1199
			return true -- 1200
		end -- 1200
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1202
			self.pendingMuseumIntentTarget = "hall" -- 1203
			return true -- 1204
		end -- 1204
	end -- 1204
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1207
		self.pendingMuseumIntentTarget = "lamp" -- 1210
		return true -- 1211
	end -- 1211
	if self.phase == "museum-return" then -- 1213
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1214
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1216
			return true -- 1217
		end -- 1217
	end -- 1217
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1220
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
	if snap == nil or snap.id ~= id then -- 1250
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
	if story == nil then -- 1275
		return -- 1276
	end -- 1276
	if story.maxHp > 0 then -- 1278
		self.maxHp = story.maxHp -- 1279
		self.hp = math.max( -- 1280
			1, -- 1280
			math.min(story.hp, story.maxHp) -- 1280
		) -- 1280
	end -- 1280
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1282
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
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1297
		self.cartAxle = self.room.cart.endX -- 1298
		self.cartDocked = true -- 1299
	end -- 1299
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1301
	self.waterSeen = story.segments.water_lantern == true -- 1303
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1305
		self:applyCheckpointSnap(self.checkpoint) -- 1306
	end -- 1306
	if self.room.key == "gatepath" and self.carryOn then -- 1309
		self.phase = "gatepath-carry" -- 1310
		self.pathDone = true -- 1311
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1312
	end -- 1312
	if self.room.key == "tower" and story.route == "soldier" then -- 1315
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
	if self.room.key == "tower" then -- 1339
		if story.segments.tower_door == true then -- 1340
			self:openTowerDoor() -- 1341
		end -- 1341
		self.towerHanded = story.segments.tower_handover == true -- 1343
		self.deskHold = 0 -- 1344
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1345
			self.phase = story.phase -- 1346
			self.phaseTick = story.phaseTick -- 1347
			if story.phase == "tower-knock" then -- 1348
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1349
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1350
				self:writeTowerNames() -- 1351
			end -- 1351
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1353
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1354
				self.player.y = 0 -- 1355
				if story.route == "soldier" and self.partner.alive then -- 1356
					self.partner.x = self.player.x - 28 -- 1357
					self.partner.y = 0 -- 1358
					self.partner.facing = 1 -- 1359
				end -- 1359
			end -- 1359
		end -- 1359
	end -- 1359
	if self.room.key == "prologue" then -- 1365
		local ph = story.phase -- 1366
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1367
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
			if ph == "prologue-follow" then -- 1379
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
	if self.room.key ~= "gate" then -- 1390
		return -- 1391
	end -- 1391
	local ____temp_51 -- 1393
	if self.room.story == nil then -- 1393
		____temp_51 = nil -- 1393
	else -- 1393
		____temp_51 = self.room.story.gate -- 1393
	end -- 1393
	local g = ____temp_51 -- 1393
	if g == nil then -- 1394
		return -- 1395
	end -- 1395
	if story.phase == "gate-send" then -- 1398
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
	if not story.settled then -- 1419
		return -- 1420
	end -- 1420
	self.gateTick = g.holdTicks -- 1423
	self.gateSpawned = #GATE_WAVE_MARKS -- 1424
	self.enemies = {} -- 1425
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1426
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1427
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1428
		self:swapToChild(g.doorX + 30) -- 1429
		self.countPrevMove = 0 -- 1430
		self.countArmed = false -- 1431
		return -- 1432
	end -- 1432
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1434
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
			if not s.decorative then -- 1459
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
	if arch.h > 0 then -- 1475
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
	if c == nil then -- 1509
		return -- 1510
	end -- 1510
	self.roomStartTick = self.run.ticks -- 1512
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1513
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1515
		self.run.joined = true -- 1517
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1518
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
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1527
		x = wr.minX + 210 -- 1528
		depth = -32 -- 1529
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1530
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
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1551
		if self.run.story.talents == nil then -- 1552
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1553
		end -- 1553
		local st = self.run.story.talents -- 1555
		local variants = ESCORT_VARIANTS[wr.key] -- 1556
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1557
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1558
		else -- 1558
			st.variant = 0 -- 1560
		end -- 1560
		if wr.key == "escort3" then -- 1564
			if st.room ~= "escort3" then -- 1565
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
				if b.id == nil then -- 1579
					goto __continue167 -- 1580
				end -- 1580
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1583
					b.broken = true -- 1584
					goto __continue167 -- 1585
				end -- 1585
				local st = self.run.props[b.id] -- 1587
				if st ~= nil then -- 1588
					b.broken = st.broken -- 1589
					local ____temp_84 -- 1590
					if b.breakable == nil then -- 1590
						____temp_84 = nil -- 1590
					else -- 1590
						____temp_84 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1590
					end -- 1590
					b.breakable = ____temp_84 -- 1590
					b.hidden = b.hidden == true and st.revealed ~= true -- 1591
					if b.hidden then -- 1592
						b.broken = true -- 1593
					end -- 1593
				elseif b.hidden == true then -- 1595
					b.broken = true -- 1597
				end -- 1597
			end -- 1597
			::__continue167:: -- 1597
			i = i + 1 -- 1577
		end -- 1577
	end -- 1577
	if wr.cart.bodyW > 0 then -- 1600
		self.cartAxle = wr.cart.startX -- 1601
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1602
			self.cartAxle = wr.cart.endX -- 1603
			self.cartDocked = true -- 1604
		end -- 1604
	end -- 1604
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1607
end -- 1506
function Play.prototype.log(self, line) -- 1610
	local ____self_run_log_85 = self.run.log -- 1611
	____self_run_log_85[#____self_run_log_85 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1611
	if #self.run.log > 120 then -- 1612
		table.remove(self.run.log, 1) -- 1613
	end -- 1613
end -- 1610
function Play.prototype.buildEnemies(self) -- 1617
	self.enemies = {} -- 1618
	if self.isCampaign then -- 1619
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
				local ____self_enemies_90 = self.enemies -- 1636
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
	if self.room.key == "checkpoint" then -- 1644
		local ____self_enemies_91 = self.enemies -- 1645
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
		local ____self_enemies_92 = self.enemies -- 1646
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
	if self.room.key == "street" then -- 1649
		local ____self_enemies_93 = self.enemies -- 1651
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
		local ____self_enemies_94 = self.enemies -- 1652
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
	local ____self_events_95 = self.events -- 1659
	____self_events_95[#____self_events_95 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1659
	self.eventSeq = self.eventSeq + 1 -- 1660
	if #self.events > 256 then -- 1661
		table.remove(self.events, 1) -- 1662
	end -- 1662
end -- 1658
function Play.prototype.drainEvents(self) -- 1670
	local out = self.events -- 1671
	self.events = {} -- 1672
	return out -- 1673
end -- 1670
function Play.prototype.adoptEvents(self, events) -- 1682
	if #events == 0 then -- 1683
		return -- 1684
	end -- 1684
	local keep = {} -- 1686
	local i = 0 -- 1687
	do -- 1687
		i = 0 -- 1688
		while i < #events do -- 1688
			do -- 1688
				local e = events[i + 1] -- 1689
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1690
					goto __continue189 -- 1691
				end -- 1691
				keep[#keep + 1] = e -- 1693
			end -- 1693
			::__continue189:: -- 1693
			i = i + 1 -- 1688
		end -- 1688
	end -- 1688
	if #keep == 0 then -- 1695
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
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1706
		return self.run.story.talents.ranks[talent] or 0 -- 1707
	end -- 1707
	return 0 -- 1709
end -- 1705
function Play.prototype.reloadNeedTicks(self) -- 1713
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1714
end -- 1713
function Play.prototype.getStoryTalentOffers(self) -- 1718
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1719
		return {} -- 1720
	end -- 1720
	local st = self.run.story.talents -- 1722
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1723
end -- 1718
function Play.prototype.getStoryTalentRanks(self) -- 1727
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1728
		return nil -- 1729
	end -- 1729
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1731
end -- 1727
function Play.prototype.getEscortAttempt(self) -- 1735
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1736
end -- 1735
function Play.prototype.chooseTalent(self, slot) -- 1739
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1740
		return false -- 1741
	end -- 1741
	local st = self.run.story.talents -- 1743
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1744
	if st == nil or talent == nil then -- 1745
		return false -- 1746
	end -- 1746
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1748
	st.offers = {} -- 1749
	self.talentModalActive = false -- 1750
	local extraMsg = "" -- 1751
	if talent == "vitality" then -- 1752
		self.maxHp = self.maxHp + 1 -- 1753
		self.hp = self.hp + 1 -- 1754
		self.run.story.maxHp = self.maxHp -- 1755
		self.run.story.hp = self.hp -- 1756
	elseif talent == "salvage" then -- 1757
		local inv = self.run.inventory -- 1758
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1759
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
	if camp ~= nil and camp.reloadPuzzle == true then -- 1781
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
	if not self.reloadOpen then -- 1812
		return -- 1813
	end -- 1813
	local path = self.reloadPath -- 1815
	local last = path[#path] -- 1816
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1817
		self.reloadPath = {RELOAD_START} -- 1818
		self:emit("reloadInvalid", {node = node, at = last}) -- 1819
		return -- 1820
	end -- 1820
	path[#path + 1] = node -- 1822
	if node ~= RELOAD_TARGET then -- 1823
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1824
		return -- 1825
	end -- 1825
	if not reloadPathValid(path) then -- 1827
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
	if e ~= "" then -- 1844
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
	while n < count do -- 1860
		best = -1 -- 1861
		bestD = 1000000000 -- 1862
		do -- 1862
			i = 0 -- 1863
			while i < #self.enemies do -- 1863
				do -- 1863
					if woken[i] == true then -- 1864
						goto __continue223 -- 1865
					end -- 1865
					local e = self.enemies[i + 1] -- 1867
					if not e.alive then -- 1868
						goto __continue223 -- 1869
					end -- 1869
					local d = math.abs(e.x - from.x) -- 1871
					if d < bestD then -- 1872
						bestD = d -- 1873
						best = i -- 1874
					end -- 1874
				end -- 1874
				::__continue223:: -- 1874
				i = i + 1 -- 1863
			end -- 1863
		end -- 1863
		if best < 0 then -- 1877
			break -- 1878
		end -- 1878
		woken[best] = true -- 1880
		local e = self.enemies[best + 1] -- 1881
		e.awake = true -- 1882
		e.warnT = 0 -- 1883
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1884
		n = n + 1 -- 1885
	end -- 1885
	if n == 0 then -- 1887
		return -- 1888
	end -- 1888
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1890
end -- 1854
function Play.prototype.reloadTicks(self) -- 1893
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1894
end -- 1893
function Play.prototype.update(self, dt, input) -- 1897
	self:syncCraftBench() -- 1898
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1899
		self:closeCraftBench() -- 1900
		return -- 1901
	end -- 1901
	if input.pause.pressed then -- 1903
		self.paused = not self.paused -- 1904
	end -- 1904
	if self.flashT > 0 then -- 1906
		self.flashT = self.flashT - dt -- 1907
		if self.flashT <= 0 then -- 1908
			self.flash = "" -- 1909
		end -- 1909
	end -- 1909
	if self.traceT > 0 then -- 1912
		self.traceT = self.traceT - dt -- 1913
		if self.traceT <= 0 then -- 1914
			self.trace = nil -- 1915
		end -- 1915
	end -- 1915
	if self.paused then -- 1918
		self:updateCamera(dt) -- 1919
		return -- 1920
	end -- 1920
	if self.escortFailed then -- 1923
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1924
		self:updateCamera(dt) -- 1925
		return -- 1926
	end -- 1926
	if self.craftBench.active then -- 1930
		self:updateCamera(dt) -- 1931
		return -- 1932
	end -- 1932
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1935
		self:updateCamera(dt) -- 1936
		return -- 1937
	end -- 1937
	if self.reloadOpen then -- 1942
		local needTicks = self:reloadNeedTicks() -- 1943
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1944
		if self.reloadAnswerTicks > needTicks then -- 1945
			self.reloadOpen = false -- 1946
			self.reloadPendingEffect = "" -- 1947
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1948
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1949
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1950
			self:updateCamera(dt) -- 1951
			return -- 1952
		else -- 1952
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1954
		end -- 1954
	end -- 1954
	self.ticks = self.ticks + 1 -- 1958
	if self.invulnT > 0 then -- 1961
		self.invulnT = self.invulnT - 1 -- 1962
	end -- 1962
	if self.isCampaign then -- 1964
		local ____self_run_96, ____ticks_97 = self.run, "ticks" -- 1965
		____self_run_96[____ticks_97] = ____self_run_96[____ticks_97] + 1 -- 1965
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1966
	end -- 1966
	local p = self.player -- 1968
	self:stepPlayer(p, dt, input) -- 1969
	self:refreshCover(p, input) -- 1971
	if self.carryOn then -- 1972
		self:carryPose() -- 1973
	end -- 1973
	if self.isCampaign then -- 1975
		self:stepCampaign(dt, input) -- 1976
		if not self.carryOn then -- 1977
			self:stepCampaignPartner(dt) -- 1978
		end -- 1978
	end -- 1978
	self:stepEnemies(dt, input) -- 1983
	if not self.isCampaign then -- 1984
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
	if e == nil or not e.alive then -- 2000
		return false -- 2001
	end -- 2001
	if self.reloadPendingEffect == "light" then -- 2003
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
	if dist < 1 then -- 2018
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
	if not self:canUseAmmoPack() then -- 2048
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
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2064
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
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2085
					goto __continue265 -- 2086
				end -- 2086
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2088
					goto __continue265 -- 2089
				end -- 2089
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2091
				if gap < bestGap then -- 2092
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
	if enemy == nil then -- 2106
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
				if not e.alive then -- 2125
					goto __continue274 -- 2126
				end -- 2126
				local d = math.abs(e.x - a.x) -- 2128
				if d < bestD then -- 2129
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
	if self.childMode then -- 2139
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
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2158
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
				if b.passable or b.broken or b.hidden or b.soft then -- 2177
					goto __continue283 -- 2177
				end -- 2177
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2178
					goto __continue283 -- 2179
				end -- 2179
				local rise = b.y1 - a.y -- 2181
				if rise > 0 and rise <= LEDGE_RISE then -- 2182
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
	if not a.alive then -- 2191
		return -- 2192
	end -- 2192
	local isChild = self.childMode -- 2194
	local lowArch = isChild and self:needsCrouch(a) -- 2196
	if self:storyLocked() then -- 2198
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
	if not isChild and self.escort.state == "calming" then -- 2210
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
	if a.onGround then -- 2231
		self.coyoteT = 0.09 -- 2232
		self.playerJumped = false -- 2233
		self.jumpCutActive = false -- 2234
	else -- 2234
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2236
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2237
			self.jumpCutActive = true -- 2238
		end -- 2238
	end -- 2238
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2241
		self.jumpBufT = 0 -- 2242
	elseif input.jump.pressed then -- 2243
		self.jumpBufT = 0.1 -- 2244
		self.bufferedJumpReleased = input.jump.released -- 2245
	else -- 2245
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2247
		if self.jumpBufT > 0 and input.jump.released then -- 2248
			self.bufferedJumpReleased = true -- 2248
		end -- 2248
	end -- 2248
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2253
		a.rollT = 0 -- 2253
	end -- 2253
	if a.rollT > 0 then -- 2254
		if a.rollT <= 0.075 then -- 2255
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2256
				a.rollT = 0 -- 2257
				self.jumpBufT = 0 -- 2258
				self:shoot(a) -- 2259
				return -- 2260
			end -- 2260
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2262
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
		if a.rollT <= 0 then -- 2282
			self:flashSet("翻滚结束", 0.5) -- 2283
		end -- 2283
		return -- 2285
	end -- 2285
	if not isChild and self.jumpBufT > 0 then -- 2288
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2289
		local vault = self:nearLowLedge(a, facing) -- 2290
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2291
		if canVault then -- 2292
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
		if a.onGround then -- 2303
			a.facing = facing -- 2304
			self.jumpBufT = 0 -- 2305
			a.rollT = ROLL_TIME -- 2306
			self:flashSet("翻滚", 0.3) -- 2307
			return -- 2308
		end -- 2308
	end -- 2308
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2312
	if isChild then -- 2313
		if input.cover.held then -- 2314
			speed = CHILD_SLOW -- 2315
		end -- 2315
		if a.crouch then -- 2317
			speed = CHILD_SLOW -- 2318
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2319
			speed = CHILD_SPEED * 1.22 -- 2322
		end -- 2322
	else -- 2322
		if self:isEscortRoom() then -- 2325
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2326
		end -- 2326
		if a.covered then -- 2328
			speed = speed * 0.45 -- 2329
		end -- 2329
	end -- 2329
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2334
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2335
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2337
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2338
	if dir ~= 0 then -- 2339
		a.facing = dir > 0 and 1 or -1 -- 2340
	end -- 2340
	local targetVx = dir * speed * diagonal -- 2343
	if handsBusy then -- 2344
		a.vx = 0 -- 2345
	elseif dir ~= 0 then -- 2346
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
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2360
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
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2379
		self:shoot(a) -- 2380
	end -- 2380
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2383
	local ____temp_102 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2384
	if ____temp_102 then -- 2384
		local ____opt_100 = self.room.campaign -- 2385
		____temp_102 = (____opt_100 and ____opt_100.reloadPuzzle) == true -- 2384
	end -- 2384
	if ____temp_102 and wantManualReload then -- 2384
		input.uiRightPressed = false -- 2386
		self:beginReload() -- 2387
	end -- 2387
end -- 2189
function Play.prototype.stepPartner(self, p, dt) -- 2392
	local a = self.partner -- 2393
	if not a.alive then -- 2394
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
	if not a.alive then -- 2411
		return -- 2412
	end -- 2412
	if self.room.key == "gatepath" then -- 2414
		if self.carryOn then -- 2416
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
	if not self:escortOn() then -- 2432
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
	if not hadKnock1 and self.escort.knock1 then -- 2443
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2444
	end -- 2444
	if not hadKnock2 and self.escort.knock2 then -- 2446
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2447
	end -- 2447
	a.crouch = self.escort.crouchPose -- 2449
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2450
	if not self.escort.stopped then -- 2451
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2452
		local previousDepth = a.depth -- 2453
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2454
		local distance = math.max( -- 2455
			-travel, -- 2455
			math.min(travel, targetDepth - previousDepth) -- 2455
		) -- 2455
		self:slideDepth(a, distance) -- 2456
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2457
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2458
			a.vy = CHILD_JUMP -- 2459
			a.onGround = false -- 2460
		end -- 2460
	end -- 2460
	local dir = self.escort:moveDir(a.x) -- 2463
	a.vx = dir * CHILD_SPEED -- 2464
	if dir ~= 0 then -- 2465
		a.facing = dir -- 2466
		local before = a.x -- 2467
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2468
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2470
			a.vy = CHILD_JUMP -- 2471
			a.onGround = false -- 2472
		end -- 2472
	end -- 2472
	self:fallY(a, dt) -- 2475
end -- 2408
function Play.prototype.escortOn(self) -- 2479
	if self.room.key == "checkpoint" then -- 2480
		return true -- 2481
	end -- 2481
	if self.room.key == "gatepath" then -- 2483
		return true -- 2484
	end -- 2484
	if self.room.key == "prologue" then -- 2486
		return self.phase == "prologue-follow" -- 2487
	end -- 2487
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2489
		return true -- 2491
	end -- 2491
	return self.room.key == "street" -- 2493
end -- 2479
function Play.prototype.storyLocked(self) -- 2497
	if self.caughtT > 0 then -- 2498
		return true -- 2499
	end -- 2499
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2501
		return true -- 2503
	end -- 2503
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2505
		return true -- 2506
	end -- 2506
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2508
		return true -- 2509
	end -- 2509
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2511
		return true -- 2512
	end -- 2512
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2514
		return true -- 2515
	end -- 2515
	if self.craftBench.active then -- 2518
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
	if self.room.key == "prologue" then -- 2587
		self:stepPrologue(dt, input) -- 2588
	elseif self.room.key == "street" then -- 2589
		self:stepStreet(dt, input) -- 2590
	elseif self.room.key == "gate" then -- 2591
		self:stepGate(dt, input) -- 2592
	elseif self.room.key == "gatepath" then -- 2593
		self:stepGatePath() -- 2594
	elseif self.room.key == "tower" then -- 2595
		self:stepTower(dt, input) -- 2596
	elseif self.room.key == "museum" then -- 2597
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
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2625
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
	if self.museumReturn then -- 2638
		self.museumReturn = false -- 2640
		self.phase = "prologue-wait" -- 2641
		self.phaseTick = 0 -- 2642
		self.player.x = self.ox + 260 -- 2643
		self.player.y = 0 -- 2644
		self.player.depth = 0 -- 2645
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2646
	end -- 2646
	if self.phase == "prologue-wake" then -- 2649
		self.introTick = self.introTick + 1 -- 2650
		if self.introTick == 60 then -- 2651
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2652
		end -- 2652
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2654
			self.phase = "prologue-shadow" -- 2655
			self.introTick = 0 -- 2656
			self:flashSet("门缝里两道影子", 1.2) -- 2657
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2658
		end -- 2658
		return -- 2660
	end -- 2660
	if self.phase == "prologue-shadow" then -- 2662
		self.introTick = self.introTick + 1 -- 2663
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2664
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
	if self.phase == "prologue-escape" then -- 2678
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2679
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2680
			self.phase = "prologue-hide" -- 2682
			self.introTick = 0 -- 2683
			self.player.vx = 0 -- 2684
			self.player.crouch = true -- 2685
			self.player.h = CHILD_CROUCH_H -- 2686
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2687
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2688
			return -- 2692
		end -- 2692
		if self.escapeRemaining <= 0 then -- 2694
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
	if self.phase == "prologue-hide" then -- 2709
		self.introTick = self.introTick + 1 -- 2710
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2711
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
	if self.phase == "prologue-wait" then -- 2724
		child.crouch = true -- 2725
		child.h = CHILD_CROUCH_H -- 2726
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2727
			self:pickWell() -- 2728
			return -- 2729
		end -- 2729
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2732
			self.archive.museumPhase = "well_reflect" -- 2734
			self.archiveDirty = true -- 2735
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2736
			return -- 2737
		end -- 2737
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2739
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2741
		if near and input.interact.pressed then -- 2742
			self.phase = "prologue-give" -- 2743
			self.phaseTick = 0 -- 2744
			self:flashSet("递出针套", 1) -- 2745
		end -- 2745
		return -- 2747
	end -- 2747
	if self.phase == "prologue-well" then -- 2749
		self.phaseTick = self.phaseTick + 1 -- 2751
		if self.phaseTick == 12 then -- 2752
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2753
		elseif self.phaseTick >= 30 then -- 2754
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
	if self.phase == "prologue-give" then -- 2770
		self.phaseTick = self.phaseTick + 1 -- 2771
		if self.phaseTick == 36 then -- 2772
			self:flashSet("针套递过去", 0.9) -- 2773
		elseif self.phaseTick == 108 then -- 2774
			self:flashSet("纸条塞进针套", 1) -- 2775
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2776
			self.phase = "prologue-follow" -- 2777
			self.phaseTick = 0 -- 2778
			child.crouch = false -- 2779
			child.h = CHILD_H -- 2780
			self:flashSet("她跟上了", 1.2) -- 2781
		end -- 2781
		return -- 2783
	end -- 2783
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2786
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2787
		self:requestRoom(next, "序章跟到门口") -- 2788
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2789
	end -- 2789
end -- 2636
function Play.prototype.stepStreet(self, dt, input) -- 2794
	local p = self.player -- 2795
	local c = self.partner -- 2796
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2797
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2798
		self:requestRoom(next, "两人都到街尾") -- 2799
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2800
	end -- 2800
end -- 2794
function Play.prototype.spawnGateWave(self) -- 2804
	local ____self_103, ____gateSpawned_104 = self, "gateSpawned" -- 2805
	local ____self_gateSpawned_105 = ____self_103[____gateSpawned_104] -- 2805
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
	local ____self_enemies_106 = self.enemies -- 2810
	____self_enemies_106[#____self_enemies_106 + 1] = enemy -- 2810
	return enemy -- 2811
end -- 2804
function Play.prototype.restoreGateSession(self, s) -- 2815
	local ____opt_107 = self.room.story -- 2816
	local g = ____opt_107 and ____opt_107.gate -- 2816
	if g == nil then -- 2817
		return -- 2817
	end -- 2817
	self.gateFailCount = s.gateFailCount or 0 -- 2818
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2819
		return -- 2819
	end -- 2819
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2820
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2821
	self.gateRestartArmed = not self.gateNeedConfirm -- 2822
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2823
		return -- 2823
	end -- 2823
	self.partner.x = g.waitX -- 2824
	if s.phase ~= "gate-hold" then -- 2825
		return -- 2825
	end -- 2825
	self.phase = "gate-hold" -- 2826
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2827
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2828
		local ____opt_109 = s.gateEnemies -- 2829
		local saved = ____opt_109 and ____opt_109[self.gateSpawned + 1] -- 2829
		local enemy = self:spawnGateWave() -- 2830
		if saved ~= nil then -- 2832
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
	if g == nil then -- 2844
		return -- 2845
	end -- 2845
	local p = self.player -- 2847
	if self.phase == "gate-idle" then -- 2848
		local a = self.partner -- 2850
		local gap = g.waitX - a.x -- 2851
		if math.abs(gap) > 3 then -- 2852
			a.facing = gap > 0 and 1 or -1 -- 2853
			a.vx = a.facing * CHILD_SPEED -- 2854
			local beforeX = a.x -- 2855
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2856
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2857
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
		if self.gateNeedConfirm then -- 2869
			if not input.interact.held then -- 2872
				self.gateRestartArmed = true -- 2873
			end -- 2873
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2875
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
		if atWinch and atWait then -- 2886
			self.phase = "gate-hold" -- 2887
			self.gateTick = 0 -- 2888
			self.gateSpawned = 0 -- 2889
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2890
		end -- 2890
		return -- 2892
	end -- 2892
	if self.phase == "gate-hold" then -- 2894
		self.gateTick = self.gateTick + 1 -- 2895
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2897
			local idx = self.gateSpawned -- 2898
			self:spawnGateWave() -- 2899
			self:flashSet( -- 2900
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2900
				0.9 -- 2900
			) -- 2900
		end -- 2900
		if self.gateTick == 900 then -- 2902
			self:flashSet("棚布落下", 1) -- 2903
		elseif self.gateTick == 2100 then -- 2904
			self:flashSet("门底透进冷光了", 1) -- 2905
		end -- 2905
		if self.gateTick >= g.holdTicks then -- 2907
			self:captureGateBlood() -- 2910
			self.phase = "gate-send" -- 2911
			self.phaseTick = 0 -- 2912
			self.enemies = {} -- 2914
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2915
		end -- 2915
		return -- 2917
	end -- 2917
	if self.phase == "gate-send" then -- 2919
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2920
		if near and input.interact.pressed then -- 2921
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
	if self.phase == "gate-farewell" then -- 2936
		self.phaseTick = self.phaseTick + 1 -- 2937
		self.countPrevMove = input.moveX -- 2938
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2939
			self.phase = "gate-count" -- 2940
			self.phaseTick = 0 -- 2941
			self.countTick = 0 -- 2942
			self.countArmed = false -- 2943
		end -- 2943
		return -- 2945
	end -- 2945
	if self.phase == "gate-count" then -- 2947
		self.countTick = self.countTick + 1 -- 2948
		if self.countTick == 360 then -- 2949
			self:flashSet("门关上", 0.9) -- 2950
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2951
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2952
			if self.storyRoute == "soldier" then -- 2956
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
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2973
			if prevMove <= 0 and input.moveX > 0 then -- 2974
				self.countArmed = true -- 2975
			end -- 2975
			if self.countArmed and input.moveX > 0 then -- 2977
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
	if self.phase == "gate-wait" then -- 2986
		self.phaseTick = self.phaseTick + 1 -- 2988
		if self.phaseTick == 12 then -- 2989
			self.knocks = 2 -- 2990
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2991
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2992
		end -- 2992
		local held = input.interact.held or self.intentGateReunionHold -- 2994
		if not held then -- 2995
			if self.handTicks > 0 then -- 2996
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2997
			end -- 2997
			self.handTicks = 0 -- 2999
			self.handArmed = true -- 3000
			return -- 3001
		end -- 3001
		if self.handArmed then -- 3003
			self.handTicks = self.handTicks + 1 -- 3004
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3005
				self.intentGateReunionHold = false -- 3006
				self.phase = "gate-hand" -- 3007
				self.phaseTick = 0 -- 3008
				self.handDone = true -- 3009
				self.tied = true -- 3010
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3011
				if not self.lineSaid then -- 3012
					self.lineSaid = true -- 3013
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3014
				end -- 3014
				self:flashSet("我们走吧。", 3) -- 3016
			end -- 3016
		end -- 3016
		return -- 3019
	end -- 3019
	if self.phase == "gate-hand" then -- 3021
		self.phaseTick = self.phaseTick + 1 -- 3023
		if self.phaseTick == 30 then -- 3024
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3025
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3026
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
	if self.phase == "gate-walk" then -- 3033
		if self.player.x >= g.exitX then -- 3034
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
	if self.storySettled then -- 3055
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
	if s == nil then -- 3075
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
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3093
		s.phase = self.phase -- 3094
		s.phaseTick = self.phaseTick -- 3095
	end -- 3095
	if self.room.key == "gate" then -- 3097
		s.countTick = self.countTick -- 3098
		s.handTicks = self.handTicks -- 3099
	end -- 3099
	if self.room.key == "prologue" then -- 3101
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3103
			s.phase = self.phase -- 3104
			s.phaseTick = self.phaseTick -- 3105
		end -- 3105
	end -- 3105
	if self.room.key == "tower" then -- 3108
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3110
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
	if self.phase == "gatepath-start" then -- 3120
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3121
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
	if self.phase == "gatepath-carry" then -- 3133
		self.phaseTick = self.phaseTick + 1 -- 3134
		if self.phaseTick == 20 then -- 3135
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3136
		end -- 3136
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3138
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
	if self.phase == "museum-cabinet" then -- 3179
		if atCase and interactHit or intentTarget == "cabinet" then -- 3180
			self.phase = "museum-hall" -- 3181
			self.phaseTick = 0 -- 3182
			if self:canPersistProgress() then -- 3183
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
	if self.phase == "museum-hall" then -- 3192
		if intentTarget == "lamp_direct" and nearLamp then -- 3193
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
			if self:canPersistProgress() then -- 3197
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
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3205
			self.phase = "museum-lamp" -- 3206
			self.phaseTick = 0 -- 3207
			if self:canPersistProgress() then -- 3208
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
	if self.phase == "museum-lamp" then -- 3217
		if nearLamp and interactHit then -- 3218
			self.phase = "museum-return" -- 3219
			self.phaseTick = 0 -- 3220
			if self:canPersistProgress() then -- 3221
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
	if self.phase == "museum-return" then -- 3230
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3231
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
	if self.phase == "museum-knock" then -- 3239
		self.phaseTick = self.phaseTick + 1 -- 3240
		if self.phaseTick == 8 then -- 3241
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
		elseif self.phaseTick >= 36 then -- 3244
			self.phase = "museum-done" -- 3245
			self.phaseTick = 0 -- 3246
			if self:canPersistProgress() then -- 3247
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
	if interactHit then -- 3258
		self.museumReturn = true -- 3259
		self:requestRoom("prologue", "回柜边") -- 3260
	end -- 3260
end -- 3169
function Play.prototype.openTowerDoor(self) -- 3264
	self.towerDoorOpen = true -- 3265
	do -- 3265
		local i = 0 -- 3266
		while i < #self.boxes do -- 3266
			if self.boxes[i + 1].id == "tower_door" then -- 3267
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
	if t == nil then -- 3280
		return -- 3281
	end -- 3281
	if self.storyRoute == "soldier" and self.partner.alive then -- 3284
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3285
		local gap = targetX - self.partner.x -- 3286
		if math.abs(gap) > 2 then -- 3287
			local dir = gap > 0 and 1 or -1 -- 3288
			local stepDist = math.min( -- 3289
				math.abs(gap), -- 3289
				SOLDIER_SPEED * dt -- 3289
			) -- 3289
			self.partner.facing = dir -- 3290
			self.partner.vx = dir * SOLDIER_SPEED -- 3291
			local ____self_partner_114, ____x_115 = self.partner, "x" -- 3292
			____self_partner_114[____x_115] = ____self_partner_114[____x_115] + dir * stepDist -- 3292
		else -- 3292
			self.partner.vx = 0 -- 3294
			self.partner.facing = 1 -- 3295
		end -- 3295
		local depthGap = self.player.depth - self.partner.depth -- 3297
		if math.abs(depthGap) > 2 then -- 3298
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
	if self.phase == "tower-wait" then -- 3303
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3304
		if near and input.interact.pressed then -- 3305
			self.phase = "tower-knock" -- 3306
			self.phaseTick = 0 -- 3307
			self.knocks = 1 -- 3308
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3309
			self:flashSet("叩两下 · 第一声", 0.6) -- 3310
		end -- 3310
		return -- 3312
	end -- 3312
	if self.phase == "tower-knock" then -- 3314
		self.phaseTick = self.phaseTick + 1 -- 3315
		if self.phaseTick == TOWER_REPLY_TICK then -- 3316
			self.knocks = 2 -- 3317
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3318
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3319
		elseif self.phaseTick >= t.knockTicks then -- 3320
			self:openTowerDoor() -- 3321
			self.phase = "tower-enter" -- 3322
			self.phaseTick = 0 -- 3323
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3324
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3325
		end -- 3325
		return -- 3327
	end -- 3327
	if self.phase == "tower-enter" then -- 3329
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3330
			self.phase = "tower-desk" -- 3331
			self.phaseTick = 0 -- 3332
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3333
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3334
		end -- 3334
		return -- 3336
	end -- 3336
	if self.phase == "tower-desk" then -- 3338
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3339
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3340
		if not near or not input.interact.held then -- 3341
			self.deskHold = 0 -- 3342
			return -- 3343
		end -- 3343
		self.deskHold = self.deskHold + 1 -- 3345
		if self.deskHold == 12 then -- 3346
			self:flashSet("针套 · 放在桌上", 1) -- 3347
		elseif self.deskHold == 24 then -- 3348
			self:flashSet("指南针 · 压住纸条", 1) -- 3349
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3350
			self.towerHanded = true -- 3351
			self.deskHold = 0 -- 3352
			self.run.story.segments.tower_handover = true -- 3353
			self.phase = "tower-given" -- 3354
			self.phaseTick = 0 -- 3355
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3356
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3361
		end -- 3361
		return -- 3363
	end -- 3363
	if self.phase == "tower-given" then -- 3365
		local soldier = self.storyRoute == "soldier" -- 3368
		self.phaseTick = self.phaseTick + 1 -- 3369
		if self.phaseTick == TOWER_NAME_TICK then -- 3370
			self:writeTowerNames() -- 3371
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3372
		elseif self.phaseTick == 120 then -- 3373
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3374
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3375
			self.phase = "tower-end" -- 3376
			self.phaseTick = 0 -- 3377
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3378
			if not self.run.finished then -- 3379
				self.run.finished = true -- 3380
				local ending = soldier and "reunion" or "lamp" -- 3381
				self.run.story.ending = ending -- 3382
				local ____soldier_116 -- 3385
				if soldier then -- 3385
					____soldier_116 = self.run.story.segments.escort5 == true -- 3386
				else -- 3386
					____soldier_116 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3387
				end -- 3387
				local played = ____soldier_116 -- 3385
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3388
				if official then -- 3390
					if soldier then -- 3391
						self.run.archive.soldierCleared = true -- 3392
					else -- 3392
						self.run.archive.childCleared = true -- 3394
					end -- 3394
					self.archiveDirty = true -- 3396
				end -- 3396
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3398
				self:emit("endingReached", { -- 3399
					route = soldier and "soldier" or "child", -- 3400
					ending = ending, -- 3401
					official = official, -- 3402
					source = self.run.source, -- 3403
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3404
					childCleared = self.run.archive.childCleared, -- 3405
					soldierCleared = self.run.archive.soldierCleared, -- 3406
					artifactOwned = self.run.archive.artifactOwned, -- 3407
					equipped = self.equippedWeapon -- 3408
				}) -- 3408
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3410
			end -- 3410
		end -- 3410
		return -- 3413
	end -- 3413
	self.phaseTick = self.phaseTick + 1 -- 3415
	local held = input.interact.held or input.retry.held -- 3416
	if self.towerEndMustRelease then -- 3417
		if not held then -- 3418
			self.towerEndMustRelease = false -- 3419
		end -- 3419
		return -- 3421
	end -- 3421
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3423
	if self.phaseTick < waitTicks then -- 3424
		if input.interact.pressed or input.retry.pressed then -- 3425
			self.towerEndMustRelease = held -- 3426
		end -- 3426
		return -- 3428
	end -- 3428
	if input.interact.pressed or input.retry.pressed then -- 3430
		self.restartStory = true -- 3432
		self:requestRoom("prologue", "片尾再玩") -- 3433
		self:flashSet("回到序章", 1.4) -- 3434
	end -- 3434
end -- 3278
function Play.prototype.stepChase(self, dt, input) -- 3439
	if self.caughtT > 0 then -- 3440
		self.caughtT = self.caughtT - dt -- 3441
		if self.caughtT <= 0 then -- 3442
			self:recoverFromCaught() -- 3443
		end -- 3443
		return -- 3445
	end -- 3445
	if self.room.key == "village" then -- 3447
		self:stepScavChase(dt) -- 3448
	elseif self.room.key == "forest" then -- 3449
		self:stepForestRoute() -- 3450
		self:stepDog(dt) -- 3451
		if self.player.x >= self.ox + 1450 then -- 3453
			self:requestRoom("tower", "到林缘北塔") -- 3454
			self:flashSet("林缘 · 北塔", 1.4) -- 3455
		end -- 3455
	end -- 3455
end -- 3439
function Play.prototype.isUnderVillageTable(self, p) -- 3461
	if p == nil then -- 3461
		p = self.player -- 3461
	end -- 3461
	local arch = self.room.arch -- 3462
	if self.room.key ~= "village" or arch.h <= 0 then -- 3463
		return false -- 3464
	end -- 3464
	local archDepth = arch.depth or self.room.depth -- 3466
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3467
end -- 3461
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3473
	local dx = targetX - x -- 3484
	local dz = targetDepth - depth -- 3485
	local dist = math.sqrt(dx * dx + dz * dz) -- 3486
	local maxStep = speed * dt -- 3487
	if dist <= 0.001 then -- 3488
		return {x = x, depth = depth, arrived = true} -- 3489
	end -- 3489
	local step = math.min(dist, maxStep) -- 3491
	local vx = dx / dist * step -- 3492
	local vz = dz / dist * step -- 3493
	local road = self.room.depth -- 3495
	local minD = road ~= nil and road.min + halfD or depth -- 3496
	local maxD = road ~= nil and road.max - halfD or depth -- 3497
	local nx = math.max( -- 3500
		self.room.minX + halfW, -- 3500
		math.min(self.room.maxX - halfW, x + vx) -- 3500
	) -- 3500
	local blocker -- 3501
	do -- 3501
		local i = 0 -- 3502
		while i < #self.boxes do -- 3502
			do -- 3502
				local b = self.boxes[i + 1] -- 3503
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3504
					goto __continue518 -- 3505
				end -- 3505
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3507
					goto __continue518 -- 3508
				end -- 3508
				if not overlapsDepth(depth, b.depth, halfD) then -- 3510
					goto __continue518 -- 3511
				end -- 3511
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3513
					if x <= b.x0 then -- 3514
						nx = b.x0 - halfW -- 3515
					elseif x >= b.x1 then -- 3516
						nx = b.x1 + halfW -- 3517
					else -- 3517
						nx = x -- 3519
					end -- 3519
					blocker = b -- 3521
				end -- 3521
			end -- 3521
			::__continue518:: -- 3521
			i = i + 1 -- 3502
		end -- 3502
	end -- 3502
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3525
		local frontLane = blocker.depth.min - halfD - 4 -- 3526
		local backLane = blocker.depth.max + halfD + 4 -- 3527
		local canFront = frontLane >= minD -- 3528
		local canBack = backLane <= maxD -- 3529
		if canFront or canBack then -- 3530
			local steerDepth = depth -- 3531
			if canFront and canBack then -- 3532
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3533
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3534
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3535
			else -- 3535
				steerDepth = canFront and frontLane or backLane -- 3537
			end -- 3537
			local sdz = steerDepth - depth -- 3539
			if math.abs(sdz) > 0.5 then -- 3540
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3541
					math.abs(sdz), -- 3541
					maxStep -- 3541
				) -- 3541
			end -- 3541
		end -- 3541
	end -- 3541
	local nd = math.max( -- 3546
		minD, -- 3546
		math.min(maxD, depth + vz) -- 3546
	) -- 3546
	do -- 3546
		local i = 0 -- 3547
		while i < #self.boxes do -- 3547
			do -- 3547
				local b = self.boxes[i + 1] -- 3548
				local fp = b.depth -- 3549
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3550
					goto __continue532 -- 3551
				end -- 3551
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3553
					goto __continue532 -- 3554
				end -- 3554
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3556
					goto __continue532 -- 3557
				end -- 3557
				local front = fp.min - halfD -- 3559
				local back = fp.max + halfD -- 3560
				if depth <= front and nd > front then -- 3561
					nd = front -- 3562
				elseif depth >= back and nd < back then -- 3563
					nd = back -- 3564
				end -- 3564
			end -- 3564
			::__continue532:: -- 3564
			i = i + 1 -- 3547
		end -- 3547
	end -- 3547
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3568
	return {x = nx, depth = nd, arrived = rem < 4} -- 3569
end -- 3473
function Play.prototype.stepScavChase(self, dt) -- 3573
	local s = self.room.scavenger -- 3574
	if s == nil then -- 3575
		return -- 3576
	end -- 3576
	local p = self.player -- 3578
	if self.passed and p.x > self.ox + 440 then -- 3580
		if self.scavChase then -- 3581
			self.scavChase = false -- 3582
			self.scavState = "back" -- 3583
			self.scavT = 0 -- 3584
		end -- 3584
		return -- 3586
	end -- 3586
	local dx = p.x - self.scavX -- 3588
	local dz = p.depth - self.scavDepth -- 3589
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3590
	local arch = self.room.arch -- 3591
	local archDepth = arch.depth or self.room.depth -- 3592
	local underTable = self:isUnderVillageTable(p) -- 3593
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3595
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3600
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3601
	local ____distracted_118 = distracted -- 3602
	if ____distracted_118 then -- 3602
		local ____temp_117 -- 3602
		if lookDir > 0 then -- 3602
			____temp_117 = p.x < self.scavX - 8 -- 3602
		else -- 3602
			____temp_117 = p.x > self.scavX + 8 -- 3602
		end -- 3602
		____distracted_118 = ____temp_117 -- 3602
	end -- 3602
	local behindBack = ____distracted_118 and dist2D > 28 -- 3602
	local hidden = underTable or behindTableOrShelf or behindBack -- 3603
	local sightRange = p.crouch and 175 or 260 -- 3604
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3605
	if not self.scavChase then -- 3606
		if visible then -- 3607
			self.scavSee = self.scavSee + 1 -- 3608
			if self.scavSee >= 24 then -- 3609
				self.scavChase = true -- 3610
				self.scavState = "chase" -- 3611
				self.scavTargetX = p.x -- 3612
				self.scavTargetDepth = p.depth -- 3613
				self:flashSet("他看见你了", 1.2) -- 3614
			end -- 3614
		else -- 3614
			self.scavSee = 0 -- 3617
		end -- 3617
		return -- 3619
	end -- 3619
	if underTable or behindTableOrShelf then -- 3622
		self.scavSee = 0 -- 3623
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3624
		self.scavT = self.scavT - 1 -- 3625
		if self.scavT <= 0 then -- 3626
			self.scavChase = false -- 3627
			self.scavState = "back" -- 3628
			self:flashSet("他失去了目标", 1) -- 3629
		end -- 3629
		return -- 3631
	end -- 3631
	self.scavTargetX = p.x -- 3634
	self.scavTargetDepth = p.depth -- 3635
	local moved = self:moveNpcOnPlane( -- 3636
		self.scavX, -- 3636
		self.scavDepth, -- 3636
		p.x, -- 3636
		p.depth, -- 3636
		96, -- 3636
		dt, -- 3636
		14, -- 3636
		9, -- 3636
		s.h -- 3636
	) -- 3636
	self.scavX = moved.x -- 3637
	self.scavDepth = moved.depth -- 3638
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 3639
		self:caught() -- 3640
		return -- 3641
	end -- 3641
end -- 3573
function Play.prototype.insideBurrow(self) -- 3645
	local p = self.player -- 3646
	local roof = FOREST_BURROW -- 3647
	local x = p.x - self.ox -- 3648
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3649
end -- 3645
function Play.prototype.stepDog(self, dt) -- 3655
	local ____temp_119 -- 3656
	if self.room.story == nil then -- 3656
		____temp_119 = nil -- 3656
	else -- 3656
		____temp_119 = self.room.story.dog -- 3656
	end -- 3656
	local dog = ____temp_119 -- 3656
	if dog == nil then -- 3657
		return -- 3658
	end -- 3658
	local p = self.player -- 3660
	local ox = self.ox -- 3661
	local ddx = p.x - self.dogX -- 3662
	local ddz = p.depth - self.dogDepth -- 3663
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 3664
	local inBurrowCover = self:insideBurrow() -- 3665
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 3667
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3668
	local sheltered = inBurrowCover or inBrushCover -- 3672
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3673
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3674
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3675
	if self.dogState == "patrol" then -- 3676
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3677
		if self.dogX < dog.x0 then -- 3678
			self.dogX = dog.x0 -- 3679
			self.dogDir = 1 -- 3680
		elseif self.dogX > dog.x1 then -- 3681
			self.dogX = dog.x1 -- 3682
			self.dogDir = -1 -- 3683
		end -- 3683
		local depthReturn = DOG_DEPTH - self.dogDepth -- 3685
		if math.abs(depthReturn) > 0.5 then -- 3686
			local maxD = dog.speed * 0.6 * dt -- 3687
			self.dogDepth = self.dogDepth + math.max( -- 3688
				-maxD, -- 3688
				math.min(maxD, depthReturn) -- 3688
			) -- 3688
		end -- 3688
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 3690
		local twigOffsets = {235, 455, 865, 1115} -- 3691
		local nearTwig = false -- 3692
		local ti = 0 -- 3693
		do -- 3693
			ti = 0 -- 3694
			while ti < #twigOffsets do -- 3694
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 3695
					nearTwig = true -- 3696
					break -- 3697
				end -- 3697
				ti = ti + 1 -- 3694
			end -- 3694
		end -- 3694
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3700
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3701
			self.dogState = "ear" -- 3702
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3703
			self.dogTargetX = p.x -- 3704
			self.dogTargetDepth = p.depth -- 3705
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3706
		end -- 3706
		return -- 3708
	end -- 3708
	if self.dogState == "ear" then -- 3710
		if sheltered then -- 3711
			self.dogState = "sniff" -- 3712
			self.dogT = 45 -- 3713
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3714
			return -- 3715
		end -- 3715
		self.dogT = self.dogT - 1 -- 3717
		if self.dogT <= 0 then -- 3718
			self.dogState = "chase" -- 3719
			self.dogTargetX = p.x -- 3720
			self.dogTargetDepth = p.depth -- 3721
			self:flashSet("狗追来了", 1.4) -- 3722
		end -- 3722
		return -- 3724
	end -- 3724
	if self.dogState == "chase" then -- 3726
		self.dogTargetX = p.x -- 3727
		self.dogTargetDepth = p.depth -- 3728
		local moved = self:moveNpcOnPlane( -- 3729
			self.dogX, -- 3729
			self.dogDepth, -- 3729
			p.x, -- 3729
			p.depth, -- 3729
			dog.speed * 1.4, -- 3729
			dt, -- 3729
			16, -- 3729
			9, -- 3729
			38 -- 3729
		) -- 3729
		self.dogX = moved.x -- 3730
		self.dogDepth = moved.depth -- 3731
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 3732
			self:caught() -- 3733
			self.dogState = "sniff" -- 3734
			self.dogT = 60 -- 3735
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3736
			self.dogState = "sniff" -- 3737
			self.dogT = 60 -- 3738
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3739
		end -- 3739
		return -- 3741
	end -- 3741
	if self.dogState == "sniff" then -- 3743
		self.dogT = self.dogT - 1 -- 3744
		if self.dogT <= 0 then -- 3745
			self.dogState = "back" -- 3746
		end -- 3746
		return -- 3748
	end -- 3748
	local moved = self:moveNpcOnPlane( -- 3751
		self.dogX, -- 3751
		self.dogDepth, -- 3751
		dog.x0, -- 3751
		DOG_DEPTH, -- 3751
		dog.speed, -- 3751
		dt, -- 3751
		16, -- 3751
		9, -- 3751
		38 -- 3751
	) -- 3751
	self.dogX = moved.x -- 3752
	self.dogDepth = moved.depth -- 3753
	if moved.arrived then -- 3754
		self.dogX = dog.x0 -- 3755
		self.dogDepth = DOG_DEPTH -- 3756
		self.dogState = "patrol" -- 3757
	end -- 3757
end -- 3655
function Play.prototype.stepForestRoute(self) -- 3762
	local p = self.player -- 3763
	local ox = self.ox -- 3764
	if self.forestPath == "" then -- 3765
		if self:insideBurrow() then -- 3766
			self.forestPath = "burrow" -- 3767
			self.run.story.segments.forest_burrow = true -- 3768
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3769
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3770
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3771
			self.forestPath = "ditch" -- 3772
			self.run.story.segments.forest_ditch = true -- 3773
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3774
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3775
		end -- 3775
	end -- 3775
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3778
		self.waterSeen = true -- 3779
		self.run.story.segments.water_lantern = true -- 3780
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3781
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3782
	end -- 3782
end -- 3762
function Play.prototype.caught(self) -- 3786
	self.caughtT = 1 -- 3787
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3788
end -- 3786
function Play.prototype.recoverFromCaught(self) -- 3792
	local p = self.player -- 3793
	p.x = self.ox + 140 -- 3794
	p.y = 0 -- 3795
	p.depth = 0 -- 3796
	p.depthSpeed = 0 -- 3797
	p.vy = 0 -- 3798
	p.vx = 0 -- 3799
	p.onGround = true -- 3800
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3801
		self.scavX = self.room.scavenger.x0 -- 3802
		self.scavDepth = SCAVENGER_DEPTH -- 3803
		self.scavTargetDepth = SCAVENGER_DEPTH -- 3804
		self.scavState = "patrol" -- 3805
		self.scavSee = 0 -- 3806
		self.scavChase = false -- 3807
		self.scavT = 0 -- 3808
	end -- 3808
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3810
		self.dogX = self.room.story.dog.x0 -- 3811
		self.dogDepth = DOG_DEPTH -- 3812
		self.dogTargetDepth = DOG_DEPTH -- 3813
		self.dogState = "patrol" -- 3814
		self.dogT = 0 -- 3815
	end -- 3815
	self.cam.x = p.x -- 3817
	self.cam.y = p.y + CAM_LOOK_UP -- 3818
	self:flashSet("回到安全点", 1.2) -- 3819
end -- 3792
function Play.prototype.updateGate(self) -- 3823
	if self.room.key ~= "checkpoint" then -- 3824
		self.gateOpen = false -- 3825
		return -- 3826
	end -- 3826
	local function inZone(x) -- 3828
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3828
	end -- 3828
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3829
end -- 3823
function Play.prototype.addItem(self, kind) -- 3835
	local inv = self.run.inventory -- 3836
	if kind == "shield" then -- 3837
		if inv.shield >= TOOL_CAP then -- 3838
			return false -- 3839
		end -- 3839
		inv.shield = inv.shield + 1 -- 3841
		return true -- 3842
	end -- 3842
	if kind == "wedge" then -- 3844
		if inv.wedge >= CONSUMABLE_CAP then -- 3845
			return false -- 3846
		end -- 3846
		inv.wedge = inv.wedge + 1 -- 3848
		return true -- 3849
	end -- 3849
	if kind == "ammo" then -- 3851
		if inv.ammo >= CONSUMABLE_CAP then -- 3852
			return false -- 3853
		end -- 3853
		inv.ammo = inv.ammo + 1 -- 3855
		return true -- 3856
	end -- 3856
	if kind == "scrap" then -- 3858
		inv.scrap = inv.scrap + 1 -- 3860
		return true -- 3861
	end -- 3861
	if kind == "wood" then -- 3863
		inv.wood = inv.wood + 1 -- 3864
		return true -- 3865
	end -- 3865
	if kind == "bell" then -- 3867
		inv.bell = inv.bell + 1 -- 3868
		return true -- 3869
	end -- 3869
	if kind == "pass" then -- 3871
		inv.pass = inv.pass + 1 -- 3872
		return true -- 3873
	end -- 3873
	if kind == "quickbelt" then -- 3875
		inv.quickbelt = inv.quickbelt + 1 -- 3876
		return true -- 3877
	end -- 3877
	return false -- 3879
end -- 3835
function Play.prototype.findBox(self, id) -- 3882
	local i = 0 -- 3883
	do -- 3883
		i = 0 -- 3884
		while i < #self.boxes do -- 3884
			if self.boxes[i + 1].id == id then -- 3885
				return self.boxes[i + 1] -- 3886
			end -- 3886
			i = i + 1 -- 3884
		end -- 3884
	end -- 3884
	return nil -- 3889
end -- 3882
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3893
	return math.max( -- 3894
		6, -- 3894
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3894
	) -- 3894
end -- 3893
function Play.prototype.canCraftWedgeFromScrap(self) -- 3898
	local inv = self.run.inventory -- 3899
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3900
end -- 3898
function Play.prototype.getTacticalItemAction(self) -- 3906
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3911
		return nil -- 3912
	end -- 3912
	local inv = self.run.inventory -- 3914
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3915
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3916
	end -- 3916
	if self.reloadOpen then -- 3918
		return nil -- 3919
	end -- 3919
	if inv.wedge > 0 then -- 3921
		if self:findWedgeTarget() ~= nil then -- 3922
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 3923
		end -- 3923
		if self:isEscortRoom() then -- 3925
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 3926
		end -- 3926
	end -- 3926
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3929
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3932
		return {kind = "shield", label = "架盾", count = inv.shield} -- 3933
	end -- 3933
	if inv.pass > 0 and self.run.joined == false then -- 3935
		return {kind = "pass", label = "号牌", count = inv.pass} -- 3936
	end -- 3936
	return nil -- 3938
end -- 3906
function Play.prototype.useTacticalItem(self) -- 3942
	local action = self:getTacticalItemAction() -- 3943
	if action == nil then -- 3944
		return false -- 3945
	end -- 3945
	local inv = self.run.inventory -- 3947
	if action.kind == "ammo" then -- 3948
		return self:useAmmoPack() -- 3949
	end -- 3949
	if action.kind == "wedge_reinforce" then -- 3951
		local w = self:findWedgeTarget() -- 3952
		if w == nil then -- 3953
			return false -- 3953
		end -- 3953
		local ____opt_120 = w.breakable -- 3954
		local extraHp = (____opt_120 and ____opt_120.wedgeHp or 1) + self:talentRank("salvage") -- 3954
		if w.breakable ~= nil then -- 3955
			local ____w_breakable_122, ____hp_123 = w.breakable, "hp" -- 3956
			____w_breakable_122[____hp_123] = ____w_breakable_122[____hp_123] + extraHp -- 3956
		end -- 3956
		inv.wedge = inv.wedge - 1 -- 3958
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3959
		self:flashSet( -- 3961
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3961
			1.2 -- 3961
		) -- 3961
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3962
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3963
		return true -- 3964
	end -- 3964
	if action.kind == "wedge_place" then -- 3966
		local p = self.player -- 3967
		local wx = math.max( -- 3968
			self.room.minX + 64, -- 3968
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3968
		) -- 3968
		local hp = 1 + self:talentRank("salvage") -- 3969
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3970
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3971
		local ____self_boxes_124 = self.boxes -- 3972
		____self_boxes_124[#____self_boxes_124 + 1] = { -- 3972
			x0 = wx - 12, -- 3973
			x1 = wx + 12, -- 3974
			y0 = p.y, -- 3975
			y1 = p.y + 48, -- 3976
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 3977
			label = "立起的木楔掩体", -- 3978
			id = wid, -- 3979
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3980
		} -- 3980
		inv.wedge = inv.wedge - 1 -- 3982
		self:flashSet( -- 3983
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3983
			1.2 -- 3983
		) -- 3983
		self:log("立木楔掩体") -- 3984
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3985
		return true -- 3986
	end -- 3986
	if action.kind == "shield" then -- 3988
		local p = self.player -- 3989
		local shHp = 1 + self:talentRank("salvage") -- 3990
		self.bracedShield = { -- 3991
			x = p.x + p.facing * 26, -- 3991
			y = p.y, -- 3991
			w = 30, -- 3991
			h = 64, -- 3991
			hp = shHp -- 3991
		} -- 3991
		local ____self_boxes_125 = self.boxes -- 3992
		____self_boxes_125[#____self_boxes_125 + 1] = { -- 3992
			x0 = self.bracedShield.x - 15, -- 3993
			x1 = self.bracedShield.x + 15, -- 3993
			y0 = p.y, -- 3994
			y1 = p.y + 64, -- 3994
			depth = {min = -46, max = 46}, -- 3994
			label = "架起的残盾", -- 3994
			id = "braced_shield", -- 3994
			soft = true -- 3995
		} -- 3995
		inv.shield = inv.shield - 1 -- 3997
		self:flashSet( -- 3998
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3998
			1.2 -- 3998
		) -- 3998
		self:log("架残盾") -- 3999
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4000
		return true -- 4001
	end -- 4001
	if action.kind == "pass" then -- 4003
		inv.pass = inv.pass - 1 -- 4004
		self.run.joined = true -- 4005
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4006
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4007
		return true -- 4008
	end -- 4008
	return false -- 4010
end -- 3942
function Play.prototype.findWedgeTarget(self) -- 4014
	local best = nil -- 4015
	local bestD = 0 -- 4016
	local i = 0 -- 4017
	do -- 4017
		i = 0 -- 4018
		while i < #self.boxes do -- 4018
			do -- 4018
				local b = self.boxes[i + 1] -- 4019
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4020
					goto __continue619 -- 4021
				end -- 4021
				if not self:nearBox(b, 26) then -- 4023
					goto __continue619 -- 4024
				end -- 4024
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4026
				if best == nil or d < bestD then -- 4027
					best = b -- 4028
					bestD = d -- 4029
				end -- 4029
			end -- 4029
			::__continue619:: -- 4029
			i = i + 1 -- 4018
		end -- 4018
	end -- 4018
	return best -- 4032
end -- 4014
function Play.prototype.stepCraft(self, input) -- 4040
	local inv = self.run.inventory -- 4041
	local required = math.max( -- 4042
		6, -- 4042
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4042
	) -- 4042
	if self.craftT > 0 then -- 4043
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4044
			self.craftT = 0 -- 4046
			self:flashSet("制作中断", 0.8) -- 4047
			return true -- 4048
		end -- 4048
		self.craftT = self.craftT + 1 -- 4050
		if self.craftT >= required then -- 4051
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4052
				inv.scrap = inv.scrap - 1 -- 4053
				inv.wedge = inv.wedge + 1 -- 4054
				self:flashSet("制得木楔", 1.2) -- 4055
				self:log("制木楔") -- 4056
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4057
			end -- 4057
			self.craftT = 0 -- 4059
		end -- 4059
		return true -- 4061
	end -- 4061
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4063
		self.craftT = 1 -- 4064
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4065
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4066
		return true -- 4067
	end -- 4067
	return false -- 4069
end -- 4040
function Play.prototype.nearBox(self, b, reach) -- 4072
	local p = self.player -- 4073
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4074
end -- 4072
function Play.prototype.nearbyCampaignMechanism(self) -- 4080
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4081
		return nil -- 4081
	end -- 4081
	local p = self.player -- 4082
	local best = nil -- 4083
	local bestD = 1000000000 -- 4084
	local i = 0 -- 4085
	do -- 4085
		i = 0 -- 4086
		while i < #self.boxes do -- 4086
			do -- 4086
				local b = self.boxes[i + 1] -- 4087
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4088
					goto __continue633 -- 4089
				end -- 4089
				if not self:nearBox(b, b.interact.reach or 27) then -- 4091
					goto __continue633 -- 4092
				end -- 4092
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4094
				if d < bestD then -- 4095
					bestD = d -- 4096
					best = b -- 4097
				end -- 4097
			end -- 4097
			::__continue633:: -- 4097
			i = i + 1 -- 4086
		end -- 4086
	end -- 4086
	return best -- 4100
end -- 4080
function Play.prototype.stepCampaign(self, dt, input) -- 4104
	local wr = self.room -- 4105
	local p = self.player -- 4106
	if self.reloadT > 0 then -- 4107
		self.reloadT = self.reloadT - 1 -- 4108
	end -- 4108
	if self.bracedShield ~= nil then -- 4111
		self.bracedShield.x = p.x + p.facing * 26 -- 4112
		self.bracedShield.y = p.y -- 4113
		local shBox = __TS__ArrayFind( -- 4114
			self.boxes, -- 4114
			function(____, b) return b.id == "braced_shield" end -- 4114
		) -- 4114
		if shBox ~= nil then -- 4115
			shBox.x0 = self.bracedShield.x - 15 -- 4116
			shBox.x1 = self.bracedShield.x + 15 -- 4117
			shBox.y0 = self.bracedShield.y -- 4118
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4119
		end -- 4119
	end -- 4119
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 4123
		self.run.route = "drygoods" -- 4125
		local ____self_run_128 = self.run -- 4126
		local ____opt_126 = self.run.props.s2_board -- 4126
		____self_run_128.joined = (____opt_126 and ____opt_126.broken) == true -- 4126
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 4127
		self:log("转布行线") -- 4128
	end -- 4128
	if wr.key == "escort3" then -- 4132
		if input.interact.pressed and self:inCraftBenchReach() then -- 4133
			self:openCraftBench() -- 4134
			return -- 4135
		end -- 4135
		local ____temp_131 = self.storyRoute == "soldier" -- 4137
		if ____temp_131 then -- 4137
			local ____opt_129 = self.run.story.talents -- 4137
			____temp_131 = (____opt_129 and ____opt_129.deferred) == true -- 4137
		end -- 4137
		if ____temp_131 and p.x >= wr.minX + 940 then -- 4137
			self:triggerDeferredEscort3Draft() -- 4138
		end -- 4138
	end -- 4138
	local i = 0 -- 4142
	do -- 4142
		i = 0 -- 4143
		while i < #self.pickups do -- 4143
			do -- 4143
				local pk = self.pickups[i + 1] -- 4144
				if self.run.taken[pk.id] == true then -- 4145
					goto __continue647 -- 4146
				end -- 4146
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4148
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4149
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4150
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4151
					goto __continue647 -- 4152
				end -- 4152
				if not self:addItem(pk.kind) then -- 4154
					if not self.rejectedPickupsInReach[pk.id] then -- 4156
						self.rejectedPickupsInReach[pk.id] = true -- 4157
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4158
						self:log("满包拒绝 " .. pk.kind) -- 4159
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4160
					end -- 4160
					goto __continue647 -- 4162
				end -- 4162
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4164
				self.run.taken[pk.id] = true -- 4165
				self:flashSet("拾取 " .. pk.label, 1) -- 4166
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4167
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4168
			end -- 4168
			::__continue647:: -- 4168
			i = i + 1 -- 4143
		end -- 4143
	end -- 4143
	self.calmConsumed = false -- 4171
	local ____temp_137 = self.partner.alive and self.run.joined -- 4172
	if ____temp_137 then -- 4172
		local ____opt_132 = self.room.campaign -- 4173
		local ____temp_136 = (____opt_132 and ____opt_132.chapter) == "S" -- 4173
		if not ____temp_136 then -- 4173
			local ____opt_134 = self.room.campaign -- 4173
			____temp_136 = (____opt_134 and ____opt_134.chapter) == "C" -- 4173
		end -- 4173
		____temp_137 = ____temp_136 -- 4172
	end -- 4172
	if ____temp_137 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4172
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4175
		local hadK1 = self.escort.knock1 -- 4176
		local hadK2 = self.escort.knock2 -- 4177
		self.calmConsumed = self.escort:update( -- 4178
			input, -- 4178
			p.x, -- 4178
			p.facing, -- 4178
			self.partner.x, -- 4178
			dist -- 4178
		) -- 4178
		if not hadK1 and self.escort.knock1 then -- 4179
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4180
		end -- 4180
		if not hadK2 and self.escort.knock2 then -- 4182
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4183
		end -- 4183
		self.partner.crouch = self.escort.crouchPose -- 4185
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4186
	end -- 4186
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4188
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4189
		self:campaignInteract() -- 4190
	end -- 4190
	self:stepCampaignCart(dt, input) -- 4192
	self:stepCampaignGoal() -- 4193
	self:campaignCheckpoint() -- 4194
end -- 4104
function Play.prototype.campaignCheckpoint(self) -- 4198
	local i = 0 -- 4199
	do -- 4199
		i = 0 -- 4200
		while i < #self.room.marks do -- 4200
			do -- 4200
				local m = self.room.marks[i + 1] -- 4201
				if m.kind ~= 0 then -- 4202
					goto __continue658 -- 4203
				end -- 4203
				local dx = self.player.x - m.x -- 4205
				local dy = self.player.y - m.y -- 4206
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4207
					self.checkpoint = m.x -- 4208
					self:captureCheckpoint(m.x) -- 4209
					self:flashSet("检查点", 1) -- 4210
				end -- 4210
			end -- 4210
			::__continue658:: -- 4210
			i = i + 1 -- 4200
		end -- 4200
	end -- 4200
end -- 4198
function Play.prototype.campaignInteract(self) -- 4216
	local b = self:nearbyCampaignMechanism() -- 4217
	if b ~= nil then -- 4218
		self:useInteract(b) -- 4219
		return -- 4220
	end -- 4220
	if self:useTacticalItem() then -- 4222
		return -- 4223
	end -- 4223
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4225
end -- 4216
function Play.prototype.useInteract(self, b) -- 4228
	local kind = b.interact == nil and "" or b.interact.kind -- 4229
	local wr = self.room -- 4230
	if kind == "open_board" then -- 4231
		b.broken = true -- 4232
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4233
		for ____, cover in ipairs(self.boxes) do -- 4234
			if cover.id == "s2_board_cover" then -- 4235
				cover.broken = false -- 4236
				cover.hidden = false -- 4237
			end -- 4237
		end -- 4237
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4240
		self.run.joined = true -- 4241
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4242
		self:log("放下窗板") -- 4243
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4244
		return -- 4245
	end -- 4245
	if kind == "lower_curtain" then -- 4247
		for ____, curtain in ipairs(self.boxes) do -- 4248
			if curtain.id == "c2_curtain" then -- 4249
				curtain.broken = false -- 4250
				curtain.hidden = false -- 4251
			end -- 4251
		end -- 4251
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4254
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4255
		self:log("放下木帘") -- 4256
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4257
		return -- 4258
	end -- 4258
	if kind == "raise_latch" then -- 4260
		if wr.key == "c2-granary" and not self.cartDocked then -- 4261
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4262
			return -- 4263
		end -- 4263
		b.broken = true -- 4265
		self.objectiveDone = true -- 4266
		if wr.key == "c1-yard" then -- 4268
			self.run.c1Latch = true -- 4269
			self.run.joined = true -- 4270
			for ____, door in ipairs(self.boxes) do -- 4271
				if door.id == "c1_door" then -- 4272
					door.broken = true -- 4273
				end -- 4273
			end -- 4273
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4276
		else -- 4276
			self.run.c2Latch = true -- 4278
			self.run.joined = true -- 4279
		end -- 4279
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4281
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4282
		self:log("抬闩") -- 4283
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4284
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4285
	end -- 4285
end -- 4228
function Play.prototype.stepCampaignCart(self, dt, input) -- 4290
	local wr = self.room -- 4291
	local c = wr.cart -- 4292
	if c.bodyW <= 0 then -- 4293
		return -- 4294
	end -- 4294
	local p = self.player -- 4296
	local handleX = self.cartAxle + c.handleOffset -- 4297
	if not self.gripping then -- 4298
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4299
			self.gripping = true -- 4301
			self:flashSet("握住车柄 · 往右推车", 1) -- 4302
		end -- 4302
		return -- 4304
	end -- 4304
	if input.interact.pressed then -- 4306
		self.gripping = false -- 4307
		self:flashSet("松手", 0.5) -- 4308
		return -- 4309
	end -- 4309
	if not self.cartDocked then -- 4311
		if input.moveX ~= 0 and not self:stuckCart() then -- 4312
			self.cartAxle = math.max( -- 4313
				c.startX, -- 4313
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4313
			) -- 4313
		end -- 4313
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4317
			self.cartExposed = true -- 4318
			local gun = nil -- 4319
			local gi = 0 -- 4320
			do -- 4320
				gi = 0 -- 4321
				while gi < #self.enemies do -- 4321
					local e = self.enemies[gi + 1] -- 4322
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4323
						gun = e -- 4324
						break -- 4325
					end -- 4325
					gi = gi + 1 -- 4321
				end -- 4321
			end -- 4321
			if gun ~= nil then -- 4328
				self:campaignEnemyFire(gun) -- 4329
			end -- 4329
		end -- 4329
		p.x = self.cartAxle + c.handleOffset -- 4332
		p.y = c.baseY -- 4333
		p.depth = c.depth or 0 -- 4334
		p.vx = 0 -- 4335
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4336
			self.cartAxle = c.endX -- 4337
			self.cartDocked = true -- 4338
			self.gripping = false -- 4339
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4340
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4341
			self:flashSet("车轮入窝", 1.2) -- 4342
			self:log("车轮入窝") -- 4343
		end -- 4343
	end -- 4343
end -- 4290
function Play.prototype.stuckCart(self) -- 4349
	local i = 0 -- 4350
	do -- 4350
		i = 0 -- 4351
		while i < #self.boxes do -- 4351
			do -- 4351
				local b = self.boxes[i + 1] -- 4352
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4353
					goto __continue695 -- 4354
				end -- 4354
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4356
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4357
					return true -- 4358
				end -- 4358
			end -- 4358
			::__continue695:: -- 4358
			i = i + 1 -- 4351
		end -- 4351
	end -- 4351
	return false -- 4361
end -- 4349
function Play.prototype.stepCampaignGoal(self) -- 4365
	local wr = self.room -- 4366
	local c = wr.campaign -- 4367
	if c == nil then -- 4368
		return -- 4369
	end -- 4369
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4371
		self.objectiveDone = true -- 4372
	end -- 4372
	if c.goal == "reach_exit" then -- 4374
		self.objectiveDone = true -- 4375
	end -- 4375
	if not self.objectiveDone then -- 4377
		return -- 4378
	end -- 4378
	local p = self.player -- 4380
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4381
	if p.x < c.exitX or not partnerOk then -- 4382
		return -- 4383
	end -- 4383
	if self.run.story.segments[wr.key] ~= true then -- 4386
		self.run.story.segments[wr.key] = true -- 4387
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4388
	end -- 4388
	if wr.key == "escort5" then -- 4391
		self.escortDone = true -- 4392
		self.run.story.escortDone = true -- 4393
	end -- 4393
	if c.next ~= nil and c.next ~= "" then -- 4395
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4396
		self:flashSet("过关 · " .. c.next, 1.2) -- 4397
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4398
		self:requestRoom("gate", "军粮棚出口") -- 4400
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4401
	elseif not self.run.finished then -- 4402
		self.run.finished = true -- 4403
		self:flashSet( -- 4404
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4404
			2 -- 4404
		) -- 4404
		self:log("军粮棚清完 · 回城门") -- 4405
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4406
	end -- 4406
end -- 4365
function Play.prototype.stepCampaignPartner(self, dt) -- 4411
	local a = self.partner -- 4412
	local wr = self.room -- 4413
	local cp = wr.companion -- 4414
	if not a.alive then -- 4415
		return -- 4416
	end -- 4416
	local p = self.player -- 4418
	if self.craftBench.active then -- 4420
		a.vx = 0 -- 4421
		return -- 4422
	end -- 4422
	local wait = false -- 4424
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4425
	local targetDepth = p.depth -- 4426
	if self.run.joined == false then -- 4427
		wait = true -- 4428
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4429
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4430
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4431
		wait = true -- 4432
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4433
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4434
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4435
		wait = true -- 4436
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4437
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4438
	end -- 4438
	local bypass = cp and cp.groundBypass -- 4440
	if bypass ~= nil then -- 4441
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4443
			targetX = math.min( -- 4444
				targetX, -- 4444
				math.max(a.x, p.x - 52) -- 4444
			) -- 4444
		end -- 4444
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4446
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4449
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4450
		local lastDepth = a.depth -- 4451
		local lastX = a.x -- 4452
		a.h = CHILD_H -- 4453
		a.crouch = false -- 4454
		self:slideDepth( -- 4455
			a, -- 4455
			math.max( -- 4455
				-depthStep, -- 4455
				math.min(depthStep, walkDepth - lastDepth) -- 4455
			) -- 4455
		) -- 4455
		local dx = targetX - a.x -- 4456
		if math.abs(dx) > (wait and 18 or 74) then -- 4457
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4458
			a.facing = dx > 0 and 1 or -1 -- 4459
			self:slideX( -- 4460
				a, -- 4460
				a.facing * math.min( -- 4460
					math.abs(dx), -- 4460
					speed * dt -- 4460
				) -- 4460
			) -- 4460
		end -- 4460
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4462
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4463
		self:fallY(a, dt) -- 4464
		return -- 4465
	end -- 4465
	if self.partnerStuck > 0.3 then -- 4467
		a.x = a.x + a.facing * 44 -- 4469
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4470
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4471
		self.partnerLaneHold = 1.1 -- 4472
		self.partnerStuck = 0 -- 4473
	end -- 4473
	if self.partnerLaneHold > 0 then -- 4475
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4476
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4477
	end -- 4477
	local dx = targetX - a.x -- 4479
	local stopTol = wait and 18 or 74 -- 4480
	if math.abs(dx) > stopTol then -- 4481
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4482
		local before = a.x -- 4483
		a.vx = dx > 0 and speed or -speed -- 4484
		a.facing = dx > 0 and 1 or -1 -- 4485
		self:slideX(a, a.vx * dt) -- 4486
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4488
			a.vy = CHILD_JUMP -- 4489
			a.onGround = false -- 4490
		end -- 4490
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4492
	else -- 4492
		a.vx = 0 -- 4494
		self.partnerStuck = 0 -- 4495
	end -- 4495
	local dz = targetDepth - a.depth -- 4497
	if math.abs(dz) > 6 then -- 4498
		local step = math.max( -- 4499
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4499
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4499
		) -- 4499
		a.depth = a.depth + step -- 4500
	end -- 4500
	a.depthSpeed = 0 -- 4502
	a.h = CHILD_H -- 4503
	a.crouch = false -- 4504
	self:fallY(a, dt) -- 4505
end -- 4411
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4509
	local p = self.player -- 4510
	local i = 0 -- 4511
	do -- 4511
		i = 0 -- 4512
		while i < #self.enemies and not self.escortFailed do -- 4512
			do -- 4512
				local e = self.enemies[i + 1] -- 4513
				if e.kind == "target" then -- 4514
					if not e.alive then -- 4516
						if e.hitT > 0 then -- 4517
							e.hitT = e.hitT - dt -- 4518
						end -- 4518
						if e.hitT <= 0 then -- 4520
							e.alive = true -- 4521
							e.hitT = 0 -- 4522
						end -- 4522
					end -- 4522
					goto __continue726 -- 4525
				end -- 4525
				if not e.alive then -- 4527
					goto __continue726 -- 4528
				end -- 4528
				if e.kind == "breaker" then -- 4530
					self:stepBreaker(e, dt) -- 4531
					goto __continue726 -- 4532
				end -- 4532
				if e.kind == "shield" then -- 4534
					self:stepShield(e, dt, input) -- 4535
					goto __continue726 -- 4536
				end -- 4536
				local dx = e.x - p.x -- 4539
				if not e.awake then -- 4540
					if math.abs(dx) > 520 then -- 4541
						goto __continue726 -- 4542
					end -- 4542
					e.awake = true -- 4544
					e.fireCd = 48 -- 4545
					goto __continue726 -- 4546
				end -- 4546
				if math.abs(dx) > ENEMY_RANGE then -- 4548
					goto __continue726 -- 4549
				end -- 4549
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4553
					goto __continue726 -- 4554
				end -- 4554
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4556
					goto __continue726 -- 4557
				end -- 4557
				if self:blockedShot(e, p) then -- 4559
					if e.warnT > 0 then -- 4562
						e.warnT = 0 -- 4563
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4564
					end -- 4564
					goto __continue726 -- 4566
				end -- 4566
				if e.warnT > 0 then -- 4568
					e.warnT = e.warnT - 1 -- 4569
					if e.warnT <= 0 then -- 4570
						self:campaignEnemyFire(e) -- 4571
					end -- 4571
				elseif e.fireCd > 0 then -- 4573
					e.fireCd = e.fireCd - 1 -- 4574
					if e.fireCd <= 0 then -- 4575
						e.warnT = WARN_TICKS -- 4576
					end -- 4576
				else -- 4576
					e.fireCd = 40 -- 4579
				end -- 4579
			end -- 4579
			::__continue726:: -- 4579
			i = i + 1 -- 4512
		end -- 4512
	end -- 4512
end -- 4509
function Play.prototype.blockedShot(self, e, p) -- 4585
	local eDepth = e.depth or 0 -- 4586
	local ex = e.x -- 4587
	local ey = e.y + e.h * 0.62 -- 4589
	local px = p.x -- 4590
	local py = p.y + p.h * 0.55 -- 4591
	local dx = px - ex -- 4592
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4593
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4594
	if len < 0.01 then -- 4595
		return false -- 4596
	end -- 4596
	local ray = { -- 4600
		x = ex, -- 4601
		y = ey, -- 4601
		dx = dx / len, -- 4602
		dy = (py - ey) / len, -- 4602
		depth = eDepth, -- 4603
		dDepth = (p.depth - eDepth) / len -- 4603
	} -- 4603
	local best = -1 -- 4605
	local j = 0 -- 4606
	do -- 4606
		j = 0 -- 4607
		while j < #self.boxes do -- 4607
			do -- 4607
				local b = self.boxes[j + 1] -- 4608
				if b.broken == true or b.passable == true or b.hidden == true then -- 4609
					goto __continue749 -- 4610
				end -- 4610
				if b.id == "braced_shield" then -- 4614
					goto __continue749 -- 4615
				end -- 4615
				local t = hitBox(ray, b) -- 4617
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4620
					best = t -- 4621
				end -- 4621
			end -- 4621
			::__continue749:: -- 4621
			j = j + 1 -- 4607
		end -- 4607
	end -- 4607
	return best >= 0 -- 4624
end -- 4585
function Play.prototype.campaignEnemyFire(self, e) -- 4627
	local p = self.player -- 4628
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4629
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4630
		local ____self_bracedShield_142, ____hp_143 = self.bracedShield, "hp" -- 4631
		____self_bracedShield_142[____hp_143] = ____self_bracedShield_142[____hp_143] - 1 -- 4631
		if self.bracedShield.hp <= 0 then -- 4632
			self.boxes = __TS__ArrayFilter( -- 4633
				self.boxes, -- 4633
				function(____, b) return b.id ~= "braced_shield" end -- 4633
			) -- 4633
			self.bracedShield = nil -- 4634
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4635
		else -- 4635
			self:flashSet( -- 4637
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4637
				1 -- 4637
			) -- 4637
		end -- 4637
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4639
		return -- 4640
	end -- 4640
	if self:blockedShot(e, p) then -- 4642
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4643
		return -- 4644
	end -- 4644
	local cover = self:blockedByCover(e, p) -- 4646
	if cover ~= nil and self.coverHug then -- 4647
		self.coveredFlash = 0.5 -- 4648
		self:flashSet("掩体挡下", 0.6) -- 4649
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4650
		return -- 4655
	end -- 4655
	if self.invulnT > 0 then -- 4657
		return -- 4658
	end -- 4658
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4660
	self.craftT = 0 -- 4661
	self.hp = self.hp - 1 -- 4662
	self:emit("actorHit", { -- 4663
		target = "player", -- 4663
		amount = 1, -- 4663
		hp = self.hp, -- 4663
		maxHp = self.maxHp, -- 4663
		enemyX = e.x -- 4663
	}) -- 4663
	self:flashSet( -- 4664
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4664
		0.8 -- 4664
	) -- 4664
	if self.hp <= 0 then -- 4665
		self:campaignFailed() -- 4666
	end -- 4666
end -- 4627
function Play.prototype.stepShield(self, e, dt, input) -- 4671
	local p = self.player -- 4672
	local dx = p.x - e.x -- 4673
	local adx = math.abs(dx) -- 4674
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4677
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4678
	if adx > 44 then -- 4679
		local before = e.x -- 4680
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4681
		local nextX = math.max( -- 4682
			self.room.minX + 16, -- 4682
			math.min(self.room.maxX - 16, e.x + stepX) -- 4682
		) -- 4682
		if not self:enemyBlockedAtX(e, nextX) then -- 4683
			e.x = nextX -- 4684
		end -- 4684
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4686
			e.depth = math.max( -- 4688
				-32, -- 4688
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4688
			) -- 4688
		end -- 4688
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4690
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4693
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4694
		if not rollDodges and self.invulnT <= 0 then -- 4695
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4696
			self.craftT = 0 -- 4697
			self.hp = self.hp - 1 -- 4698
			self:emit("actorHit", { -- 4699
				target = "player", -- 4699
				amount = 1, -- 4699
				hp = self.hp, -- 4699
				maxHp = self.maxHp, -- 4699
				enemyX = e.x -- 4699
			}) -- 4699
			self:flashSet( -- 4700
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4700
				0.8 -- 4700
			) -- 4700
			if self.hp <= 0 then -- 4701
				self:campaignFailed() -- 4702
				return -- 4703
			end -- 4703
		end -- 4703
		e.swingT = 70 -- 4706
	end -- 4706
	if (e.swingT or 0) > 0 then -- 4708
		e.swingT = (e.swingT or 0) - 1 -- 4709
	end -- 4709
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4711
		local dd = p.depth - (e.depth or 0) -- 4712
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4713
	end -- 4713
end -- 4671
function Play.prototype.stepBreaker(self, e, dt) -- 4718
	local p = self.player -- 4719
	if e.awake ~= true then -- 4720
		if math.abs(p.x - e.x) < 560 then -- 4721
			e.awake = true -- 4722
		else -- 4722
			return -- 4724
		end -- 4724
	end -- 4724
	local target = nil -- 4727
	local bestD = 1000000000 -- 4728
	local i = 0 -- 4729
	do -- 4729
		i = 0 -- 4730
		while i < #self.boxes do -- 4730
			do -- 4730
				local b = self.boxes[i + 1] -- 4731
				if b.breakable == nil or b.broken == true then -- 4732
					goto __continue776 -- 4733
				end -- 4733
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4735
				if d < bestD then -- 4736
					bestD = d -- 4737
					target = b -- 4738
				end -- 4738
			end -- 4738
			::__continue776:: -- 4738
			i = i + 1 -- 4730
		end -- 4730
	end -- 4730
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4741
	local dx = tx - e.x -- 4742
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4743
	if math.abs(dx) > reach then -- 4744
		local before = e.x -- 4745
		local nextX = math.max( -- 4746
			self.room.minX + 16, -- 4746
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4746
		) -- 4746
		if not self:enemyBlockedAtX(e, nextX) then -- 4747
			e.x = nextX -- 4748
		end -- 4748
		if math.abs(e.x - before) < 0.3 then -- 4750
			e.depth = math.max( -- 4751
				-32, -- 4751
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4751
			) -- 4751
		end -- 4751
	elseif (e.swingT or 0) <= 0 then -- 4753
		e.swingT = 64 -- 4754
		if target ~= nil then -- 4755
			self:damageProp(target, 2) -- 4756
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4757
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4759
			self.craftT = 0 -- 4760
			self.hp = self.hp - 1 -- 4761
			self:emit("actorHit", { -- 4762
				target = "player", -- 4762
				amount = 1, -- 4762
				hp = self.hp, -- 4762
				maxHp = self.maxHp, -- 4762
				enemyX = e.x -- 4762
			}) -- 4762
			self:flashSet("破障手近身", 0.8) -- 4763
			if self.hp <= 0 then -- 4764
				self:campaignFailed() -- 4765
				return -- 4766
			end -- 4766
		end -- 4766
	end -- 4766
	if (e.swingT or 0) > 0 then -- 4770
		e.swingT = (e.swingT or 0) - 1 -- 4771
	end -- 4771
end -- 4718
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4776
	local half = e.w * 0.5 -- 4777
	local d = e.depth or 0 -- 4778
	local i = 0 -- 4779
	do -- 4779
		i = 0 -- 4780
		while i < #self.boxes do -- 4780
			do -- 4780
				local b = self.boxes[i + 1] -- 4781
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4782
					goto __continue789 -- 4783
				end -- 4783
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4785
					goto __continue789 -- 4786
				end -- 4786
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4788
					return true -- 4789
				end -- 4789
			end -- 4789
			::__continue789:: -- 4789
			i = i + 1 -- 4780
		end -- 4780
	end -- 4780
	return false -- 4792
end -- 4776
function Play.prototype.campaignFailed(self) -- 4795
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4799
		if self.escortFailed then -- 4800
			return -- 4800
		end -- 4800
		if self.useEscortDeathSummary then -- 4801
			local story = self.run.story -- 4802
			local st = story.talents -- 4803
			local ranksCopy = { -- 4804
				vitality = st and st.ranks.vitality or 0, -- 4805
				guard = st and st.ranks.guard or 0, -- 4806
				stride = st and st.ranks.stride or 0, -- 4807
				focus = st and st.ranks.focus or 0, -- 4808
				push_force = st and st.ranks.push_force or 0, -- 4809
				echo_wide = st and st.ranks.echo_wide or 0, -- 4810
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4811
				salvage = st and st.ranks.salvage or 0 -- 4812
			} -- 4812
			local cleared = 0 -- 4814
			local segKeys = { -- 4815
				"escort1", -- 4815
				"escort2", -- 4815
				"escort3", -- 4815
				"escort4", -- 4815
				"escort5" -- 4815
			} -- 4815
			local si = 0 -- 4816
			do -- 4816
				si = 0 -- 4817
				while si < #segKeys do -- 4817
					if story.segments[segKeys[si + 1]] == true then -- 4818
						cleared = cleared + 1 -- 4819
					end -- 4819
					si = si + 1 -- 4817
				end -- 4817
			end -- 4817
			self.escortFailed = true -- 4822
			self.escortFailedTicks = 0 -- 4823
			self.talentModalActive = false -- 4824
			self.craftBench.active = false -- 4825
			self.reloadT = 0 -- 4826
			self:closeReloadPuzzle() -- 4827
			self.gripping = false -- 4828
			self.escortSummary = { -- 4829
				roomKey = self.room.key, -- 4830
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4831
				seed = st ~= nil and st.randomState or self.run.seed, -- 4832
				equippedWeapon = self.equippedWeapon, -- 4833
				segmentsCleared = cleared, -- 4834
				ranks = ranksCopy -- 4835
			} -- 4835
			self:resetEscortAttempt() -- 4837
			self:flashSet("折返山道 · 重整再赴", 2) -- 4838
			self:log("男主线折返 · 展示小结") -- 4839
			self:emit("campaignFailed", { -- 4840
				room = self.room.key, -- 4841
				hp = 0, -- 4841
				maxHp = self.maxHp, -- 4841
				reset = true, -- 4842
				to = "escort1", -- 4842
				route = self.storyRoute, -- 4842
				summary = true -- 4842
			}) -- 4842
			return -- 4844
		end -- 4844
		self:restartEscortRun() -- 4846
		return -- 4847
	end -- 4847
	local p = self.player -- 4849
	self.hp = self.maxHp -- 4850
	self.invulnT = INVULN_RESPAWN_TICKS -- 4851
	self.reloadT = 0 -- 4852
	self:closeReloadPuzzle() -- 4853
	self.gripping = false -- 4854
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4855
	self:log("被击倒") -- 4856
	p.x = self.room.minX + 90 -- 4857
	p.y = 0 -- 4858
	p.depth = 0 -- 4859
	p.vx = 0 -- 4860
	p.vy = 0 -- 4861
	p.onGround = true -- 4862
	p.rollT = 0 -- 4863
	self.partner.x = p.x - 50 -- 4864
	self.partner.y = 0 -- 4865
	self.partner.depth = 0 -- 4866
	self.cam.x = p.x -- 4867
	local i = 0 -- 4868
	do -- 4868
		i = 0 -- 4869
		while i < #self.enemies do -- 4869
			do -- 4869
				local e = self.enemies[i + 1] -- 4870
				if not e.alive then -- 4871
					goto __continue801 -- 4872
				end -- 4872
				e.x = e.homeX == nil and e.x or e.homeX -- 4874
				e.warnT = 0 -- 4875
				e.fireCd = 40 -- 4876
				e.swingT = 0 -- 4877
				e.awake = false -- 4878
			end -- 4878
			::__continue801:: -- 4878
			i = i + 1 -- 4869
		end -- 4869
	end -- 4869
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4880
end -- 4795
function Play.prototype.isEscortRoom(self) -- 4884
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4885
end -- 4884
function Play.prototype.confirmEscortRestart(self) -- 4889
	if not self.escortFailed then -- 4890
		return false -- 4891
	end -- 4891
	self:requestRoom("escort1", "男主线失败重开") -- 4893
	return true -- 4894
end -- 4889
function Play.prototype.restartEscortRun(self) -- 4898
	self:resetEscortAttempt() -- 4899
	self:requestRoom("escort1", "男主线失败重开") -- 4900
end -- 4898
function Play.prototype.resetEscortAttempt(self) -- 4908
	local story = self.run.story -- 4909
	local inv = self.run.inventory -- 4910
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4911
	local nextAttempt = prevAttempt + 1 -- 4912
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4913
	if vitBonus > 0 then -- 4914
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4915
		story.maxHp = self.maxHp -- 4916
	end -- 4916
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4918
	self.hp = self.maxHp -- 4919
	story.hp = self.maxHp -- 4920
	story.cp = nil -- 4921
	self.checkpointSnap = nil -- 4922
	story.carry = false -- 4923
	self.carryOn = false -- 4924
	story.craftedWeapon = "" -- 4925
	self.equippedWeapon = "standard_gun" -- 4926
	story.equippedWeapon = "standard_gun" -- 4927
	story.escortDone = false -- 4928
	self.escortDone = false -- 4929
	story.segments = {} -- 4930
	inv.wood = 0 -- 4931
	inv.bell = 0 -- 4932
	inv.scrap = 0 -- 4933
	inv.wedge = 0 -- 4934
	inv.ammo = 0 -- 4935
	inv.quickbelt = 0 -- 4936
	inv.shield = 0 -- 4937
	inv.pass = 0 -- 4938
	local taken = self.run.taken -- 4939
	local keys = __TS__ObjectKeys(taken) -- 4940
	local i = 0 -- 4941
	do -- 4941
		i = 0 -- 4942
		while i < #keys do -- 4942
			local k = keys[i + 1] -- 4943
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4944
				__TS__Delete(taken, k) -- 4945
			end -- 4945
			i = i + 1 -- 4942
		end -- 4942
	end -- 4942
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4948
	do -- 4948
		i = 0 -- 4949
		while i < #propKeys do -- 4949
			local pk = propKeys[i + 1] -- 4950
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4951
				__TS__Delete(self.run.props, pk) -- 4953
			end -- 4953
			i = i + 1 -- 4949
		end -- 4949
	end -- 4949
	self.bracedShield = nil -- 4956
	self.talentModalActive = false -- 4957
	self.run.joined = true -- 4958
	self.reloadT = 0 -- 4959
	self:closeReloadPuzzle() -- 4960
	self.gripping = false -- 4961
	self.sessionDirty = true -- 4962
	self:flashSet( -- 4963
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4963
		2 -- 4963
	) -- 4963
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4964
	if not self.useEscortDeathSummary then -- 4965
		self:emit("campaignFailed", { -- 4966
			room = self.room.key, -- 4967
			hp = 0, -- 4967
			maxHp = self.maxHp, -- 4967
			reset = true, -- 4968
			to = "escort1", -- 4968
			route = self.storyRoute, -- 4968
			attempt = nextAttempt -- 4968
		}) -- 4968
	end -- 4968
end -- 4908
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4974
	local i = 0 -- 4975
	do -- 4975
		i = 0 -- 4976
		while i < #self.enemies do -- 4976
			do -- 4976
				if i == skipIndex then -- 4977
					goto __continue818 -- 4978
				end -- 4978
				local e = self.enemies[i + 1] -- 4980
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4981
					goto __continue818 -- 4982
				end -- 4982
				e.awake = true -- 4984
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4985
				e.warnT = 0 -- 4986
			end -- 4986
			::__continue818:: -- 4986
			i = i + 1 -- 4976
		end -- 4976
	end -- 4976
end -- 4974
function Play.prototype.stepEnemies(self, dt, input) -- 4990
	local i = 0 -- 4991
	do -- 4991
		i = 0 -- 4992
		while i < #self.enemies do -- 4992
			local e = self.enemies[i + 1] -- 4993
			if e.hitT > 0 then -- 4994
				e.hitT = e.hitT - dt -- 4995
			end -- 4995
			i = i + 1 -- 4992
		end -- 4992
	end -- 4992
	if self.coveredFlash > 0 then -- 4998
		self.coveredFlash = self.coveredFlash - dt -- 4999
	end -- 4999
	if self.isCampaign then -- 5001
		self:stepCampaignEnemies(dt, input) -- 5002
		return -- 5003
	end -- 5003
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 5006
		return -- 5007
	end -- 5007
	do -- 5007
		i = 0 -- 5009
		while i < #self.enemies do -- 5009
			do -- 5009
				local e = self.enemies[i + 1] -- 5010
				if not e.alive then -- 5011
					goto __continue829 -- 5012
				end -- 5012
				if e.warnT > 0 then -- 5014
					e.warnT = e.warnT - 1 -- 5015
					if e.warnT <= 0 then -- 5016
						self:enemyFire(e, input) -- 5017
					end -- 5017
					goto __continue829 -- 5019
				end -- 5019
				if e.fireCd > 0 then -- 5021
					e.fireCd = e.fireCd - 1 -- 5022
					if e.fireCd <= 0 then -- 5023
						e.warnT = WARN_TICKS -- 5024
					end -- 5024
				else -- 5024
					e.warnT = WARN_TICKS -- 5028
				end -- 5028
			end -- 5028
			::__continue829:: -- 5028
			i = i + 1 -- 5009
		end -- 5009
	end -- 5009
end -- 4990
function Play.prototype.enemyFire(self, e, input) -- 5034
	local p = self.player -- 5035
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5036
		self:flashSet("枪声响在远处", 0.4) -- 5037
		e.fireCd = FIRE_COOLDOWN -- 5038
		return -- 5039
	end -- 5039
	if self:blockedShot(e, p) then -- 5041
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5042
		e.fireCd = FIRE_COOLDOWN -- 5043
		return -- 5044
	end -- 5044
	local cover = self:blockedByCover(e, p) -- 5047
	local hugging = cover ~= nil -- 5048
	self.coverBlocking = hugging -- 5049
	local covered = hugging and input.cover.held -- 5050
	if covered then -- 5051
		self.coveredFlash = 0.5 -- 5052
		self:flashSet("掩体挡下", 0.5) -- 5053
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5054
		e.fireCd = FIRE_COOLDOWN -- 5059
		return -- 5060
	end -- 5060
	if self.invulnT > 0 then -- 5062
		e.fireCd = FIRE_COOLDOWN -- 5063
		return -- 5064
	end -- 5064
	self.invulnT = INVULN_HIT_TICKS -- 5066
	self.hp = self.hp - 1 -- 5067
	self:emit("actorHit", { -- 5068
		target = "player", -- 5068
		amount = 1, -- 5068
		hp = self.hp, -- 5068
		maxHp = self.maxHp, -- 5068
		enemyX = e.x -- 5068
	}) -- 5068
	self:flashSet( -- 5069
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5069
		0.7 -- 5069
	) -- 5069
	e.fireCd = FIRE_COOLDOWN -- 5070
	if self.hp <= 0 then -- 5071
		self:gateFailed() -- 5072
	end -- 5072
end -- 5034
function Play.prototype.blockedByCover(self, enemy, p) -- 5077
	local b = self:coverAt(p) -- 5078
	if b == nil then -- 5079
		return nil -- 5080
	end -- 5080
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5082
end -- 5077
function Play.prototype.gateFailed(self) -- 5086
	local ____temp_160 -- 5087
	if self.room.story == nil then -- 5087
		____temp_160 = nil -- 5087
	else -- 5087
		____temp_160 = self.room.story.gate -- 5087
	end -- 5087
	local g = ____temp_160 -- 5087
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5088
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5089
	self.gateTick = 0 -- 5090
	self.gateSpawned = 0 -- 5091
	self.enemies = {} -- 5092
	self.gateFailCount = self.gateFailCount + 1 -- 5093
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5095
	self.player.y = 0 -- 5096
	self.player.vy = 0 -- 5097
	self.player.depth = 0 -- 5098
	self.player.depthSpeed = 0 -- 5099
	self.player.onGround = true -- 5100
	self.player.crouch = false -- 5101
	self.player.h = SOLDIER_H -- 5102
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5103
	self.partner.y = 0 -- 5104
	self.partner.vy = 0 -- 5105
	self.partner.depth = 0 -- 5106
	self.partner.depthSpeed = 0 -- 5107
	self.partner.onGround = true -- 5108
	self.cam.x = self.player.x -- 5109
	self.phase = "gate-idle" -- 5110
	self.phaseTick = 0 -- 5111
	self.coverHug = false -- 5112
	self.coverBlocking = false -- 5113
	self.coverEntity = "" -- 5114
	self.gateNeedConfirm = true -- 5115
	self.gateRestartArmed = false -- 5116
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5117
end -- 5086
function Play.prototype.finishOutsideCart(self) -- 5121
	self.redCartMemoryT = 30 -- 5122
	if self.run.story ~= nil then -- 5123
		self.run.story.segments.outside_cart = true -- 5124
		self.run.story.segments.outside_memory = true -- 5125
	end -- 5125
	self.sessionDirty = true -- 5127
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5128
end -- 5121
function Play.prototype.stepInteract(self, dt, input) -- 5131
	local p = self.player -- 5132
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5133
	local calmUsed = self.calmConsumed -- 5134
	self.calmConsumed = false -- 5135
	local calming = self.escort.state == "calming" -- 5137
	self.focusCart = false -- 5138
	if self.room.key == "outside" then -- 5139
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5140
	end -- 5140
	if not calmUsed and not calming then -- 5143
		self:stepCart(dt, input) -- 5144
	end -- 5144
	if calmUsed then -- 5148
		self:flashSet("安抚 · 敲两下", 0.8) -- 5149
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5150
		if self.knockT > 0 then -- 5152
			self.knocks = self.knocks + 1 -- 5153
		else -- 5153
			self.knocks = 1 -- 5155
		end -- 5155
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5157
		self.knockT = 1.2 -- 5158
		if self.knocks >= 2 then -- 5159
			self:flashSet("敲两下", 0.8) -- 5160
			self.knocks = 0 -- 5161
		else -- 5161
			self:flashSet("敲一下", 0.5) -- 5163
		end -- 5163
	elseif self.knockT > 0 then -- 5165
		self.knockT = self.knockT - dt -- 5166
		if self.knockT <= 0 then -- 5167
			self.knocks = 0 -- 5168
		end -- 5168
	end -- 5168
	local i = 0 -- 5173
	do -- 5173
		i = 0 -- 5174
		while i < #self.room.marks do -- 5174
			do -- 5174
				local m = self.room.marks[i + 1] -- 5175
				if m.kind ~= 0 then -- 5176
					goto __continue859 -- 5177
				end -- 5177
				local subjects = {self.partner, self.player} -- 5179
				local k = 0 -- 5180
				do -- 5180
					k = 0 -- 5181
					while k < #subjects do -- 5181
						do -- 5181
							local s = subjects[k + 1] -- 5182
							if not s.alive then -- 5183
								goto __continue862 -- 5184
							end -- 5184
							local dx = s.x - m.x -- 5186
							local dy = s.y - m.y -- 5187
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5188
								self.checkpoint = m.x -- 5189
								self.checkpointCartAxle = self.cartAxle -- 5190
								if self.isCampaign then -- 5192
									self:captureCheckpoint(m.x) -- 5193
								end -- 5193
								if self.room.cart.bodyW > 0 then -- 5195
									if self.cartDocked then -- 5196
										self:flashSet("检查点 · 车已落窝", 1) -- 5197
									else -- 5197
										self:flashSet("检查点 · 车还没到位", 1) -- 5199
									end -- 5199
								else -- 5199
									self:flashSet("检查点", 1) -- 5202
								end -- 5202
							end -- 5202
						end -- 5202
						::__continue862:: -- 5202
						k = k + 1 -- 5181
					end -- 5181
				end -- 5181
			end -- 5181
			::__continue859:: -- 5181
			i = i + 1 -- 5174
		end -- 5174
	end -- 5174
	self:checkCarryGate() -- 5208
end -- 5131
function Play.prototype.bottleAimHeld(self, input) -- 5211
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5212
end -- 5211
function Play.prototype.cancelBottleAim(self, input) -- 5216
	self.aimHold = 0 -- 5217
	self.bottleAimX = -1 -- 5218
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5219
end -- 5216
function Play.prototype.bottleOnShelf(self) -- 5222
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5223
end -- 5222
function Play.prototype.canPickUpBottle(self) -- 5226
	local bottle = self.room.bottle -- 5227
	if bottle == nil or not self:bottleOnShelf() then -- 5228
		return false -- 5228
	end -- 5228
	local dx = self.player.x - bottle.x -- 5229
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5230
	local dz = self.player.depth -- 5231
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5232
end -- 5226
function Play.prototype.stepVillage(self, dt, input) -- 5236
	if self.room.key ~= "village" then -- 5237
		return -- 5238
	end -- 5238
	local p = self.player -- 5240
	local scav = self.room.scavenger -- 5241
	if input.interact.pressed and self:canPickUpBottle() then -- 5244
		self.hasBottle = true -- 5245
		self:flashSet("拾起瓶子", 0.8) -- 5246
	end -- 5246
	if self.hasBottle then -- 5250
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5251
		local rawAimHeld = self:bottleAimHeld(input) -- 5252
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5253
		if input.bottleCanceled then -- 5254
			self:cancelBottleAim(input) -- 5255
		elseif self.bottleAimCancelLatch then -- 5256
			self.bottleAimCancelLatch = rawAimHeld -- 5257
		elseif rawAimHeld then -- 5258
			self.aimHold = self.aimHold + dt -- 5259
			if self.aimHold > 1.2 then -- 5260
				self.aimHold = 1.2 -- 5261
			end -- 5261
			local cached = self:bottleEnd() -- 5265
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5266
				local bx = self.room.basinX -- 5268
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5269
				if dBasin <= 38 then -- 5270
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5271
				end -- 5271
			end -- 5271
			self.bottleAimX = cached.x -- 5274
			self.bottleAimY = cached.y -- 5275
			self.bottleAimDepth = cached.depth -- 5276
			self.bottleAimHitBasin = cached.hitBasin -- 5277
		else -- 5277
			if rawAimReleased then -- 5279
				if self.aimHold < 0.12 then -- 5280
					self:flashSet( -- 5281
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5282
						0.9 -- 5285
					) -- 5285
				else -- 5285
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5288
					self:throwBottle(____end) -- 5291
				end -- 5291
			end -- 5291
			self:cancelBottleAim() -- 5294
		end -- 5294
	else -- 5294
		self.aimHold = 0 -- 5297
		self.bottleAimX = -1 -- 5298
		self.bottleAimCancelLatch = false -- 5299
	end -- 5299
	local fly = self.bottleFly -- 5304
	if fly ~= nil then -- 5305
		fly.t = fly.t + dt -- 5306
		fly.x = fly.x0 + fly.vx * fly.t -- 5307
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5308
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5309
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5310
			self:landBottle(fly) -- 5311
		end -- 5311
	end -- 5311
	if self.bottleLandT > 0 then -- 5314
		self.bottleLandT = self.bottleLandT - dt -- 5315
	end -- 5315
	if scav ~= nil then -- 5318
		self:stepScav(dt, scav) -- 5319
	end -- 5319
	local line = self.room.passLine -- 5322
	if line ~= nil and not self.passed and p.x >= line then -- 5323
		self.passed = true -- 5324
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5325
	end -- 5325
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5328
	if underTable then -- 5329
		self.footHintT = self.footHintT - 1 -- 5330
		if self.footHintT <= 0 then -- 5331
			self.footHintT = 90 -- 5332
			local sdx = self.scavX - p.x -- 5333
			local sdz = self.scavDepth - p.depth -- 5334
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5335
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5336
			local heard = self.scavState == "chase" or near and not walkingAway -- 5337
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5338
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5339
		end -- 5339
	else -- 5339
		self.footHintT = 0 -- 5342
	end -- 5342
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5345
		self.ditchHinted = true -- 5346
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5347
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5348
	end -- 5348
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5351
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5353
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5354
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5355
	end -- 5355
end -- 5236
function Play.prototype.bottleEnd(self) -- 5360
	if self.bottleMapper ~= nil then -- 5361
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5362
		hit.x = math.max( -- 5363
			self.room.minX + 12, -- 5363
			math.min(self.room.maxX - 12, hit.x) -- 5363
		) -- 5363
		return hit -- 5364
	end -- 5364
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5366
	local clampedX = math.max( -- 5369
		self.room.minX + 12, -- 5369
		math.min(self.room.maxX - 12, aim.x) -- 5369
	) -- 5369
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5370
	return {x = clampedX, y = g, depth = 0} -- 5371
end -- 5360
function Play.prototype.throwBottle(self, ____end) -- 5375
	local tx = ____end.x -- 5376
	local ty = ____end.y -- 5377
	local p = self.player -- 5378
	local dir = tx >= p.x and 1 or -1 -- 5380
	p.facing = dir -- 5381
	local x0 = p.x + dir * 10 -- 5382
	local y0 = p.y + p.h * 0.7 -- 5383
	self.bottleTargetX = tx -- 5384
	self.bottleTargetY = ty -- 5385
	self.bottleSurfaceY = ty -- 5386
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5387
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5388
	self.bottleFly = { -- 5389
		x = x0, -- 5389
		y = y0, -- 5389
		x0 = x0, -- 5389
		y0 = y0, -- 5389
		vx = vx, -- 5389
		vy = vy, -- 5389
		t = 0, -- 5389
		startDepth = p.depth, -- 5389
		target = ____end -- 5389
	} -- 5389
	self.hasBottle = false -- 5390
	self:flashSet("投出", 0.4) -- 5391
	self:emit( -- 5392
		"bottleThrown", -- 5392
		{ -- 5392
			fromX = x0, -- 5393
			fromY = y0, -- 5394
			targetX = tx, -- 5395
			targetY = ty, -- 5396
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5397
		} -- 5397
	) -- 5397
end -- 5375
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5402
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5403
		return "soft" -- 5404
	end -- 5404
	local ____hitBasin_161 = hitBasin -- 5406
	if ____hitBasin_161 == nil then -- 5406
		____hitBasin_161 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5406
	end -- 5406
	if ____hitBasin_161 then -- 5406
		return "iron" -- 5407
	end -- 5407
	return "brick" -- 5409
end -- 5402
function Play.prototype.landBottle(self, fly) -- 5413
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5414
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5415
	local s = self.room.scavenger -- 5416
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5417
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5418
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5419
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5420
	self.bottleFly = nil -- 5421
	self.bottleTargetX = -1 -- 5422
	self.bottleTargetY = 0 -- 5423
	self.bottleSurfaceY = -1 -- 5424
	self.bottleLandX = x -- 5425
	self.bottleLandY = y -- 5426
	self.bottleLandDepth = fly.target.depth -- 5427
	self.bottleLandSurface = surface -- 5428
	self.bottleLandT = 0.9 -- 5429
	self:emit("bottleLanded", { -- 5430
		x = x, -- 5431
		y = y, -- 5432
		surface = surface, -- 5433
		heard = heard, -- 5434
		resonance = surface == "iron", -- 5435
		stallTicks = heard and stallTicks or 0, -- 5436
		scavState = self.scavState -- 5437
	}) -- 5437
	self:hearBottle(x, surface, fly.target.depth) -- 5439
end -- 5413
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5443
	if surface == nil then -- 5443
		surface = "brick" -- 5443
	end -- 5443
	if landDepth == nil then -- 5443
		landDepth = SCAVENGER_DEPTH -- 5443
	end -- 5443
	local s = self.room.scavenger -- 5444
	if s == nil then -- 5445
		return -- 5446
	end -- 5446
	if surface == "soft" then -- 5448
		self:flashSet("落在软土 · 没出声", 0.8) -- 5449
		return -- 5450
	end -- 5450
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5452
	if math.abs(x - self.scavX) > effRange then -- 5453
		self:flashSet("落地 · 他没听见", 0.6) -- 5454
		return -- 5455
	end -- 5455
	self.scavState = "turn" -- 5457
	self.scavT = s.hearTicks -- 5458
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5459
	local road = self.room.depth -- 5461
	local minD = road ~= nil and road.min + 12 or -40 -- 5462
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5463
	self.scavTargetDepth = surface == "iron" and math.max( -- 5464
		minD, -- 5465
		math.min(maxD, 14) -- 5465
	) or math.max( -- 5466
		minD, -- 5466
		math.min(maxD, landDepth) -- 5466
	) -- 5466
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5467
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5468
end -- 5443
function Play.prototype.stepScav(self, dt, s) -- 5472
	if self.scavState == "chase" then -- 5474
		return -- 5475
	end -- 5475
	if self.scavState == "turn" then -- 5477
		self.scavT = self.scavT - 1 -- 5478
		if self.scavT <= 0 then -- 5479
			self.scavState = "walk" -- 5480
		end -- 5480
		return -- 5482
	end -- 5482
	if self.scavState == "walk" then -- 5484
		local moved = self:moveNpcOnPlane( -- 5485
			self.scavX, -- 5485
			self.scavDepth, -- 5485
			self.scavTargetX, -- 5485
			self.scavTargetDepth, -- 5485
			s.approachSpeed, -- 5485
			dt, -- 5485
			14, -- 5485
			9, -- 5485
			s.h -- 5485
		) -- 5485
		self.scavX = moved.x -- 5486
		self.scavDepth = moved.depth -- 5487
		if moved.arrived then -- 5488
			self.scavState = "stall" -- 5489
			self.scavT = s.stallTicks + self.scavStallBonus -- 5490
			self.scavStallBonus = 0 -- 5491
			return -- 5492
		end -- 5492
		return -- 5494
	end -- 5494
	if self.scavState == "stall" then -- 5496
		self.scavT = self.scavT - 1 -- 5497
		if self.scavT <= 0 then -- 5498
			self.scavState = "back" -- 5499
		end -- 5499
		return -- 5501
	end -- 5501
	if self.scavState == "back" then -- 5503
		local homeX = math.max( -- 5504
			s.x0, -- 5504
			math.min(s.x1, self.scavX) -- 5504
		) -- 5504
		local moved = self:moveNpcOnPlane( -- 5505
			self.scavX, -- 5505
			self.scavDepth, -- 5505
			homeX, -- 5505
			SCAVENGER_DEPTH, -- 5505
			s.approachSpeed, -- 5505
			dt, -- 5505
			14, -- 5505
			9, -- 5505
			s.h -- 5505
		) -- 5505
		self.scavX = moved.x -- 5506
		self.scavDepth = moved.depth -- 5507
		if moved.arrived then -- 5508
			self.scavDepth = SCAVENGER_DEPTH -- 5509
			self.scavState = "patrol" -- 5510
			return -- 5511
		end -- 5511
		return -- 5513
	end -- 5513
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5515
	if self.scavX >= s.x1 then -- 5516
		self.scavX = s.x1 -- 5517
		self.scavDir = -1 -- 5518
	elseif self.scavX <= s.x0 then -- 5519
		self.scavX = s.x0 -- 5520
		self.scavDir = 1 -- 5521
	end -- 5521
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5523
	if math.abs(depthBack) > 0.5 then -- 5524
		local maxD = s.patrolSpeed * 0.6 * dt -- 5525
		self.scavDepth = self.scavDepth + math.max( -- 5526
			-maxD, -- 5526
			math.min(maxD, depthBack) -- 5526
		) -- 5526
	end -- 5526
end -- 5472
function Play.prototype.stepCart(self, dt, input) -- 5534
	local p = self.player -- 5535
	local c = self.room.cart -- 5536
	if self.gripping then -- 5538
		if not input.interact.held then -- 5539
			self.gripping = false -- 5540
			self:flashSet("松开车把", 0.4) -- 5541
			return -- 5542
		end -- 5542
	else -- 5542
		if not input.interact.pressed then -- 5545
			return -- 5546
		end -- 5546
		if not self:cartHandleInReach(p) then -- 5548
			return -- 5549
		end -- 5549
		local track = c.depth or 0 -- 5551
		if self:limitDepth(p, track) ~= track then -- 5552
			return -- 5553
		end -- 5553
		p.depth = track -- 5555
		p.depthSpeed = 0 -- 5556
		self.gripping = true -- 5557
		self:flashSet("握住车把", 0.4) -- 5558
		return -- 5559
	end -- 5559
	if self.cartDocked then -- 5562
		return -- 5563
	end -- 5563
	local dir = input.moveX -- 5565
	if dir == 0 then -- 5566
		return -- 5567
	end -- 5567
	local lo = math.min(c.startX, c.endX) -- 5569
	local hi = math.max(c.startX, c.endX) -- 5570
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5571
	if next < lo then -- 5572
		next = lo -- 5573
	end -- 5573
	if next > hi then -- 5575
		next = hi -- 5576
	end -- 5576
	local delta = next - self.cartAxle -- 5578
	if delta == 0 then -- 5579
		return -- 5580
	end -- 5580
	self.cartAxle = next -- 5582
	p.x = p.x + delta -- 5583
	p.facing = dir > 0 and 1 or -1 -- 5584
	self:slideX(p, 0) -- 5585
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5586
		self.gripping = false -- 5587
		self:flashSet("跟不上了，脱手", 0.6) -- 5588
		return -- 5589
	end -- 5589
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5591
		self.cartDocked = true -- 5592
		self.gripping = false -- 5593
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5594
		self:flashSet("车轮落窝", 1.2) -- 5595
		if self.room.key == "outside" then -- 5596
			self:finishOutsideCart() -- 5597
		end -- 5597
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5599
		self:flashSet("车轮回到起点", 0.5) -- 5600
	end -- 5600
end -- 5534
function Play.prototype.requestRoom(self, key, reason) -- 5608
	if self.wantRoom ~= "" then -- 5611
		return -- 5612
	end -- 5612
	self.wantRoom = key -- 5614
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5615
end -- 5608
function Play.prototype.checkCarryGate(self) -- 5622
	if self.room.key == "checkpoint" then -- 5623
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5624
			self.carryCartAxle = self.cartAxle -- 5625
			self.carryCartDocked = self.cartDocked -- 5626
			self:requestRoom("gate", "检查站出口") -- 5627
			self:flashSet("出检查站 · 城门", 1.2) -- 5628
		end -- 5628
		return -- 5630
	end -- 5630
	if self.room.key == "outside" then -- 5632
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5635
			self.carryCartAxle = self.cartAxle -- 5636
			self.carryCartDocked = self.cartDocked -- 5637
			self:requestRoom("village", "墙根走完") -- 5638
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5639
		end -- 5639
	end -- 5639
end -- 5622
function Play.prototype.aimAt(self, wx, wy) -- 5646
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5647
	self.aimX = s.x -- 5648
	self.aimY = s.y -- 5649
end -- 5646
function Play.prototype.shoot(self, a) -- 5652
	if self.isCampaign and self.reloadT > 0 then -- 5653
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5654
		return -- 5655
	end -- 5655
	local ox = a.x + a.facing * 8 -- 5657
	local muzzleY = a.y + a.h * 0.72 -- 5658
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5659
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5661
	local dx = aim.x - ox -- 5664
	local dy = aim.y - oy -- 5665
	local len = math.sqrt(dx * dx + dy * dy) -- 5666
	if len < 0.001 then -- 5667
		dx = a.facing -- 5668
		dy = 0 -- 5669
	else -- 5669
		dx = dx / len -- 5671
		dy = dy / len -- 5672
	end -- 5672
	if dx ~= 0 then -- 5674
		a.facing = dx > 0 and 1 or -1 -- 5675
	end -- 5675
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5678
	local hitEnemy = self:raycastEnemies(ray) -- 5679
	local tEnemy = hitEnemy.t -- 5680
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5681
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5682
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5683
	local tWall = solid.t -- 5684
	local rawEffect = self:consumeReloadEffect() -- 5686
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5687
	local reloadEffect = rawEffect -- 5688
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5690
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5691
	self.trace = { -- 5693
		x0 = ox, -- 5693
		y0 = oy, -- 5693
		x1 = ox + dx * t, -- 5693
		y1 = oy + dy * t, -- 5693
		hit = hit -- 5693
	} -- 5693
	self.traceT = 0.12 -- 5694
	self:applyFireDanger(ox) -- 5695
	local killed = false -- 5696
	if hit then -- 5697
		local i = hitEnemy.index -- 5698
		local e = self.enemies[i + 1] -- 5699
		local impactY = oy + dy * tEnemy -- 5700
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5701
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5702
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5703
			local pushRank = self:talentRank("push_force") -- 5704
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5705
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5706
			e.hitT = 0.3 -- 5707
			if reloadEffect == "push" then -- 5708
				local kb = 46 + 24 * pushRank -- 5709
				e.x = math.max( -- 5710
					self.room.minX + 20, -- 5710
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5710
				) -- 5710
				if pushRank > 0 then -- 5711
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5712
				end -- 5712
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5714
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5715
			else -- 5715
				self:flashSet( -- 5717
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5717
					0.8 -- 5717
				) -- 5717
			end -- 5717
			self:emit("shotResolved", { -- 5719
				hit = true, -- 5720
				enemyIndex = i, -- 5720
				enemyX = e.x, -- 5720
				aimX = aim.x, -- 5720
				aimY = aim.y, -- 5720
				impactX = ox + dx * t, -- 5721
				impactY = oy + dy * t, -- 5721
				shield = true -- 5721
			}) -- 5721
			self:beginReload() -- 5723
			return -- 5724
		end -- 5724
		e.alive = false -- 5726
		e.hitT = 0.4 -- 5727
		killed = true -- 5728
		self:flashSet("命中", 0.6) -- 5729
		self:dropFor(e) -- 5730
		local lpRank = self:talentRank("lantern_pierce") -- 5731
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5732
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5733
			self:blindNearby(e, blindRadius, i) -- 5734
		end -- 5734
		if reloadEffect == "push" then -- 5736
			local pushRank = self:talentRank("push_force") -- 5737
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5738
			if pushRank > 0 then -- 5739
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5740
			end -- 5740
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5742
		elseif reloadEffect == "echo" then -- 5743
			local echoRank = self:talentRank("echo_wide") -- 5744
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5745
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5746
		elseif reloadEffect == "light" then -- 5747
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5748
		end -- 5748
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5750
		self:damageProp(solid.box, 1) -- 5751
	else -- 5751
		self:flashSet("打空", 0.35) -- 5753
	end -- 5753
	if self.isCampaign then -- 5755
		self:beginReload() -- 5756
	end -- 5756
	self:emit("shotResolved", { -- 5758
		hit = hit, -- 5759
		enemyIndex = hit and hitEnemy.index or -1, -- 5760
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5761
		aimX = aim.x, -- 5762
		aimY = aim.y, -- 5763
		impactX = ox + dx * t, -- 5764
		impactY = oy + dy * t -- 5765
	}) -- 5765
end -- 5652
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5770
	local i = 0 -- 5771
	do -- 5771
		i = 0 -- 5772
		while i < #self.enemies do -- 5772
			do -- 5772
				if i == skipIndex then -- 5773
					goto __continue968 -- 5774
				end -- 5774
				local e = self.enemies[i + 1] -- 5776
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5777
					goto __continue968 -- 5778
				end -- 5778
				e.warnT = 0 -- 5780
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5781
				local pushDir = e.x >= center.x and 1 or -1 -- 5782
				e.x = math.max( -- 5783
					self.room.minX + 20, -- 5783
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5783
				) -- 5783
			end -- 5783
			::__continue968:: -- 5783
			i = i + 1 -- 5772
		end -- 5772
	end -- 5772
end -- 5770
function Play.prototype.applyFireDanger(self, shotX) -- 5788
	local ____temp_167 = self.isCampaign and self.run.joined -- 5789
	if ____temp_167 then -- 5789
		local ____opt_162 = self.room.campaign -- 5790
		local ____temp_166 = (____opt_162 and ____opt_162.chapter) == "S" -- 5790
		if not ____temp_166 then -- 5790
			local ____opt_164 = self.room.campaign -- 5790
			____temp_166 = (____opt_164 and ____opt_164.chapter) == "C" -- 5790
		end -- 5790
		____temp_167 = ____temp_166 -- 5789
	end -- 5789
	local isStorySc = ____temp_167 -- 5789
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5791
		return -- 5792
	end -- 5792
	local dangerX = shotX -- 5794
	local best = -1 -- 5795
	local bestD = 1000000000 -- 5796
	local i = 0 -- 5797
	do -- 5797
		i = 0 -- 5798
		while i < #self.enemies do -- 5798
			do -- 5798
				local e = self.enemies[i + 1] -- 5799
				if not e.alive then -- 5800
					goto __continue974 -- 5801
				end -- 5801
				local d = math.abs(e.x - self.partner.x) -- 5803
				if d < bestD then -- 5804
					bestD = d -- 5805
					best = i -- 5806
				end -- 5806
			end -- 5806
			::__continue974:: -- 5806
			i = i + 1 -- 5798
		end -- 5798
	end -- 5798
	if best >= 0 then -- 5809
		dangerX = self.enemies[best + 1].x -- 5810
	end -- 5810
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5813
		return -- 5814
	end -- 5814
	local exposed = self:childExposed(dangerX) -- 5816
	local before = self.escort.fear -- 5817
	local dangerId = self.nextDangerId -- 5818
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5819
	self.nextDangerId = self.nextDangerId + 1 -- 5820
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5821
	if after > before then -- 5822
		self:flashSet( -- 5823
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5823
			1 -- 5823
		) -- 5823
	elseif not exposed then -- 5824
		self:flashSet("枪声没够到她", 0.5) -- 5825
	end -- 5825
end -- 5788
function Play.prototype.childExposed(self, dangerX) -- 5830
	local c = self.partner -- 5831
	if not c.alive then -- 5832
		return false -- 5833
	end -- 5833
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5835
		self.boxes, -- 5836
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5836
	) then -- 5836
		return false -- 5837
	end -- 5837
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5839
		return false -- 5840
	end -- 5840
	local toDanger = dangerX - c.x -- 5842
	local toPlayer = self.player.x - c.x -- 5843
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5844
		return false -- 5846
	end -- 5846
	return true -- 5848
end -- 5830
function Play.prototype.raycastEnemies(self, ray) -- 5852
	local best = -1 -- 5853
	local bestI = -1 -- 5854
	do -- 5854
		local i = 0 -- 5855
		while i < #self.enemies do -- 5855
			do -- 5855
				local e = self.enemies[i + 1] -- 5856
				if not e.alive then -- 5857
					goto __continue989 -- 5858
				end -- 5858
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5860
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5861
				if t >= 0 and (best < 0 or t < best) then -- 5862
					best = t -- 5863
					bestI = i -- 5864
				end -- 5864
			end -- 5864
			::__continue989:: -- 5864
			i = i + 1 -- 5855
		end -- 5855
	end -- 5855
	return {t = best, index = bestI} -- 5867
end -- 5852
function Play.prototype.raycastWorld(self, ray) -- 5870
	return self:raycastSolid(ray).t -- 5871
end -- 5870
function Play.prototype.raycastSolid(self, ray) -- 5875
	local best = -1 -- 5876
	local bestBox = nil -- 5877
	for ____, box in ipairs(self.boxes) do -- 5878
		do -- 5878
			if box.broken == true or box.hidden == true then -- 5879
				goto __continue994 -- 5880
			end -- 5880
			local t = hitBox(ray, box) -- 5885
			if t > 2 and (best < 0 or t < best) then -- 5887
				best = t -- 5888
				bestBox = box -- 5889
			end -- 5889
		end -- 5889
		::__continue994:: -- 5889
	end -- 5889
	if ray.dy < 0 then -- 5892
		local t = -ray.y / ray.dy -- 5893
		if t >= 0 and (best < 0 or t < best) then -- 5894
			best = t -- 5895
			bestBox = nil -- 5896
		end -- 5896
	end -- 5896
	return {t = best, box = bestBox} -- 5899
end -- 5875
function Play.prototype.dropFor(self, e) -- 5903
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5904
		return -- 5905
	end -- 5905
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5907
		return -- 5908
	end -- 5908
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5910
	local ____self_pickups_168 = self.pickups -- 5911
	____self_pickups_168[#____self_pickups_168 + 1] = { -- 5911
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5912
		kind = e.drop, -- 5912
		x = e.x, -- 5912
		y = e.y, -- 5912
		depth = e.depth, -- 5913
		label = label .. " ×1" -- 5913
	} -- 5913
	self:log("掉落 " .. label) -- 5915
end -- 5903
function Play.prototype.damageProp(self, b, amount) -- 5919
	if b.breakable == nil or b.broken == true then -- 5920
		return -- 5921
	end -- 5921
	local ____b_breakable_169, ____hp_170 = b.breakable, "hp" -- 5923
	____b_breakable_169[____hp_170] = ____b_breakable_169[____hp_170] - amount -- 5923
	if b.breakable.hp > 0 then -- 5924
		if b.id ~= nil then -- 5925
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5926
			state.hp = b.breakable.hp -- 5927
			self.run.props[b.id] = state -- 5928
		end -- 5928
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5930
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5931
		return -- 5932
	end -- 5932
	b.broken = true -- 5934
	for ____, other in ipairs(self.boxes) do -- 5935
		if other.id ~= nil and other.id == b.id then -- 5936
			other.broken = true -- 5937
		end -- 5937
	end -- 5937
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5940
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5941
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5942
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5943
end -- 5919
function Play.prototype.slideDepth(self, a, distance) -- 5947
	a.depth = self:limitDepth(a, a.depth + distance) -- 5948
end -- 5947
function Play.prototype.limitDepth(self, a, target) -- 5951
	local road = self.room.depth -- 5952
	if road == nil or target == a.depth then -- 5953
		return a.depth -- 5954
	end -- 5954
	local next = math.max( -- 5956
		road.min, -- 5956
		math.min(road.max, target) -- 5956
	) -- 5956
	local half = a.w / 2 -- 5957
	for ____, b in ipairs(self.boxes) do -- 5958
		do -- 5958
			local footprint = b.depth -- 5959
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5960
				goto __continue1013 -- 5964
			end -- 5964
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5966
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5967
			if a.depth <= front and next > front then -- 5968
				next = front -- 5969
			elseif a.depth >= back and next < back then -- 5970
				next = back -- 5971
			end -- 5971
		end -- 5971
		::__continue1013:: -- 5971
	end -- 5971
	return next -- 5974
end -- 5951
function Play.prototype.cartLatchBounds(self) -- 5978
	if self.room.key ~= "outside" or self.cartDocked then -- 5979
		return nil -- 5979
	end -- 5979
	local arch = self.room.arch -- 5980
	local halfWidth = self.room.cart.bodyW / 2 -- 5981
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5982
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5983
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5984
end -- 5978
function Play.prototype.slideX(self, a, dx) -- 5988
	local nx = a.x + dx -- 5989
	local half = a.w / 2 -- 5990
	local room = self.room -- 5991
	nx = math.max( -- 5992
		room.minX + half, -- 5992
		math.min(room.maxX - half, nx) -- 5992
	) -- 5992
	local i = 0 -- 5993
	do -- 5993
		i = 0 -- 5994
		while i < #self.boxes do -- 5994
			do -- 5994
				local b = self.boxes[i + 1] -- 5995
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5996
					goto __continue1022 -- 5997
				end -- 5997
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5999
					goto __continue1022 -- 6000
				end -- 6000
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6002
					goto __continue1022 -- 6003
				end -- 6003
				if nx + half > b.x0 and nx - half < b.x1 then -- 6005
					if a.x <= b.x0 then -- 6006
						nx = b.x0 - half -- 6007
					elseif a.x >= b.x1 then -- 6008
						nx = b.x1 + half -- 6009
					else -- 6009
						nx = a.x -- 6011
					end -- 6011
				end -- 6011
			end -- 6011
			::__continue1022:: -- 6011
			i = i + 1 -- 5994
		end -- 5994
	end -- 5994
	local latch = self:cartLatchBounds() -- 6015
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6016
		if a.x <= latch.x then -- 6019
			nx = latch.x - half -- 6020
		elseif a.x >= latch.x + latch.width then -- 6021
			nx = latch.x + latch.width + half -- 6022
		else -- 6022
			nx = a.x -- 6024
		end -- 6024
	end -- 6024
	a.x = nx -- 6027
end -- 5988
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6031
	local gMul = 1 -- 6032
	if usePlayerFeel == true then -- 6033
		if self.jumpCutActive and a.vy > 80 then -- 6034
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6036
		end -- 6036
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6038
			gMul = 0.8 -- 6039
		elseif not a.onGround and a.vy < -55 then -- 6040
			gMul = 1.24 -- 6041
		end -- 6041
	end -- 6041
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6044
	if a.vy < -900 then -- 6045
		a.vy = -900 -- 6046
	end -- 6046
	local ny = a.y + a.vy * dt -- 6048
	local half = a.w / 2 -- 6049
	if a.vy <= 0 then -- 6050
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6052
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6053
		local ground = self:groundAt( -- 6054
			a.x, -- 6054
			a.y + 0.5 + reach, -- 6054
			half, -- 6054
			a.depth, -- 6054
			crouchRise -- 6054
		) -- 6054
		if ny <= ground then -- 6055
			ny = ground -- 6056
			a.vy = 0 -- 6057
			a.onGround = true -- 6058
		else -- 6058
			a.onGround = false -- 6060
		end -- 6060
	else -- 6060
		a.onGround = false -- 6063
		local i = 0 -- 6064
		do -- 6064
			i = 0 -- 6065
			while i < #self.boxes do -- 6065
				do -- 6065
					local b = self.boxes[i + 1] -- 6066
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6067
						goto __continue1045 -- 6068
					end -- 6068
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6070
						goto __continue1045 -- 6071
					end -- 6071
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6073
						goto __continue1045 -- 6074
					end -- 6074
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6076
						ny = b.y0 - a.h -- 6077
						a.vy = 0 -- 6078
					end -- 6078
				end -- 6078
				::__continue1045:: -- 6078
				i = i + 1 -- 6065
			end -- 6065
		end -- 6065
	end -- 6065
	a.y = ny -- 6082
end -- 6031
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6086
	if depth == nil then -- 6086
		depth = 0 -- 6086
	end -- 6086
	if crouchRise == nil then -- 6086
		crouchRise = 0 -- 6086
	end -- 6086
	local g = -9999 -- 6087
	local i = 0 -- 6088
	do -- 6088
		i = 0 -- 6089
		while i < #self.floors do -- 6089
			local f = self.floors[i + 1] -- 6090
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6091
				g = f.y1 -- 6093
			end -- 6093
			i = i + 1 -- 6089
		end -- 6089
	end -- 6089
	do -- 6089
		i = 0 -- 6096
		while i < #self.boxes do -- 6096
			do -- 6096
				local b = self.boxes[i + 1] -- 6097
				if b.broken == true or b.hidden == true or b.soft == true then -- 6098
					goto __continue1055 -- 6099
				end -- 6099
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6101
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6102
					g = b.y1 -- 6104
				end -- 6104
			end -- 6104
			::__continue1055:: -- 6104
			i = i + 1 -- 6096
		end -- 6096
	end -- 6096
	return g -- 6107
end -- 6086
function Play.prototype.updateCamera(self, dt) -- 6110
	local p = self.player -- 6111
	local tx = p.x + p.facing * 30 -- 6112
	local ty = p.y + CAM_LOOK_UP -- 6113
	local k = math.min(1, CAM_FOLLOW * dt) -- 6114
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6115
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6116
end -- 6110
function Play.prototype.clampCamera(self, w, h) -- 6120
	local room = self.room -- 6121
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6122
	local spanX = room.maxX - room.minX -- 6123
	if spanX <= halfW * 2 then -- 6124
		self.cam.x = (room.minX + room.maxX) / 2 -- 6125
	else -- 6125
		self.cam.x = math.max( -- 6127
			room.minX + halfW, -- 6127
			math.min(room.maxX - halfW, self.cam.x) -- 6127
		) -- 6127
	end -- 6127
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6130
	local spanY = room.height -- 6131
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6132
	if spanY <= halfH * 2 then -- 6133
		self.cam.y = camY -- 6134
	else -- 6134
		self.cam.y = math.max( -- 6136
			camY, -- 6136
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6136
		) -- 6136
	end -- 6136
end -- 6120
function Play.prototype.flashSet(self, text, t) -- 6140
	self.flash = text -- 6141
	self.flashT = t -- 6142
end -- 6140
function Play.prototype.statusText(self) -- 6146
	local p = self.player -- 6147
	local parts = {} -- 6148
	local who = self.childMode and "小满" or "周戍" -- 6149
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6150
	if self.room.key == "prologue" then -- 6152
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6153
		if self.phase == "prologue-wake" then -- 6154
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6155
		elseif self.phase == "prologue-shadow" then -- 6156
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6157
		elseif self.phase == "prologue-escape" then -- 6158
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6159
		elseif self.phase == "prologue-hide" then -- 6160
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6161
		elseif self.phase == "prologue-wait" then -- 6162
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6163
		elseif self.phase == "prologue-give" then -- 6164
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6165
		else -- 6165
			parts[#parts + 1] = "跟随" -- 6167
		end -- 6167
		if self.paused then -- 6169
			parts[#parts + 1] = "已暂停" -- 6170
		end -- 6170
		return table.concat(parts, " · ") -- 6172
	end -- 6172
	if self.room.key == "street" then -- 6174
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6175
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6176
		if self.paused then -- 6177
			parts[#parts + 1] = "已暂停" -- 6178
		end -- 6178
		return table.concat(parts, " · ") -- 6180
	end -- 6180
	if self.room.key == "gate" then -- 6182
		local ____temp_171 -- 6183
		if self.room.story == nil then -- 6183
			____temp_171 = nil -- 6183
		else -- 6183
			____temp_171 = self.room.story.gate -- 6183
		end -- 6183
		local g = ____temp_171 -- 6183
		if g ~= nil then -- 6184
			parts[#parts + 1] = self:gateLabel() -- 6185
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6186
				0, -- 6187
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6187
			))) .. " 秒" -- 6187
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6188
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6189
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6190
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6191
			if self.gateFailCount > 0 then -- 6192
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6193
			end -- 6193
			if self.flash ~= "" then -- 6195
				parts[#parts + 1] = self.flash -- 6196
			end -- 6196
		end -- 6196
		if self.paused then -- 6199
			parts[#parts + 1] = "已暂停" -- 6200
		end -- 6200
		return table.concat(parts, " · ") -- 6202
	end -- 6202
	if self.room.key == "forest" then -- 6204
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6205
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6206
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6207
		if self.caughtT > 0 then -- 6208
			parts[#parts + 1] = "复位中" -- 6209
		end -- 6209
		if self.paused then -- 6211
			parts[#parts + 1] = "已暂停" -- 6212
		end -- 6212
		return table.concat(parts, " · ") -- 6214
	end -- 6214
	if self.room.key == "tower" then -- 6216
		if self.phase == "tower-wait" then -- 6217
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6218
		elseif self.phase == "tower-knock" then -- 6219
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6220
		elseif self.phase == "tower-enter" then -- 6221
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6222
		elseif self.phase == "tower-desk" then -- 6223
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6224
		elseif self.phase == "tower-given" then -- 6225
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6226
		else -- 6226
			parts[#parts + 1] = "片尾" -- 6228
		end -- 6228
		if self.paused then -- 6230
			parts[#parts + 1] = "已暂停" -- 6231
		end -- 6231
		return table.concat(parts, " · ") -- 6233
	end -- 6233
	if self.room.key == "village" then -- 6235
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6236
		if self.hasBottle then -- 6237
			parts[#parts + 1] = "有瓶" -- 6238
		elseif self.bottleFly ~= nil then -- 6239
			parts[#parts + 1] = "瓶在飞" -- 6240
		else -- 6240
			parts[#parts + 1] = "空手" -- 6242
		end -- 6242
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6244
		if self.scavChase then -- 6245
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6246
		end -- 6246
		if self.passed then -- 6248
			parts[#parts + 1] = "已过通行线" -- 6249
		end -- 6249
		if self.paused then -- 6251
			parts[#parts + 1] = "已暂停" -- 6252
		end -- 6252
		return table.concat(parts, " · ") -- 6254
	end -- 6254
	local isChild = self.childMode -- 6257
	if isChild then -- 6258
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6259
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6260
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6261
	else -- 6261
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6263
		if p.rollT > 0 then -- 6264
			parts[#parts + 1] = "翻滚中" -- 6265
		end -- 6265
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6267
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6268
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6269
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6270
	end -- 6270
	if self.checkpoint >= 0 then -- 6272
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6273
	end -- 6273
	if self.paused then -- 6275
		parts[#parts + 1] = "已暂停" -- 6276
	end -- 6276
	return table.concat(parts, " · ") -- 6278
end -- 6146
function Play.prototype.aliveEnemies(self) -- 6282
	local n = 0 -- 6283
	local i = 0 -- 6284
	do -- 6284
		i = 0 -- 6285
		while i < #self.enemies do -- 6285
			if self.enemies[i + 1].alive then -- 6286
				n = n + 1 -- 6287
			end -- 6287
			i = i + 1 -- 6285
		end -- 6285
	end -- 6285
	return n -- 6290
end -- 6282
function Play.prototype.threatened(self) -- 6295
	do -- 6295
		local i = 0 -- 6296
		while i < #self.enemies do -- 6296
			local e = self.enemies[i + 1] -- 6297
			if e.alive and e.warnT > 0 then -- 6298
				return true -- 6299
			end -- 6299
			i = i + 1 -- 6296
		end -- 6296
	end -- 6296
	return false -- 6302
end -- 6295
function Play.prototype.gateSecondsLeft(self) -- 6305
	local ____temp_172 -- 6306
	if self.room.story == nil then -- 6306
		____temp_172 = nil -- 6306
	else -- 6306
		____temp_172 = self.room.story.gate -- 6306
	end -- 6306
	local g = ____temp_172 -- 6306
	if g == nil then -- 6307
		return 0 -- 6308
	end -- 6308
	return math.max( -- 6310
		0, -- 6310
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6310
	) -- 6310
end -- 6305
function Play.prototype.gateLabel(self) -- 6313
	if self.phase == "gate-idle" then -- 6314
		return "待就位" -- 6315
	end -- 6315
	if self.phase == "gate-hold" then -- 6317
		return "守点中" -- 6318
	end -- 6318
	if self.phase == "gate-send" then -- 6320
		return "送别" -- 6321
	end -- 6321
	if self.phase == "gate-farewell" then -- 6323
		return "嘱咐 " .. tostring(self.phaseTick) -- 6324
	end -- 6324
	if self.phase == "gate-count" then -- 6326
		return "数数 " .. tostring(self.countTick) -- 6327
	end -- 6327
	return "她走" -- 6329
end -- 6313
function Play.prototype.dogLabel(self) -- 6333
	if self.dogState == "ear" then -- 6334
		return "转耳" -- 6335
	end -- 6335
	if self.dogState == "chase" then -- 6337
		return "追" -- 6338
	end -- 6338
	if self.dogState == "sniff" then -- 6340
		return "停" -- 6341
	end -- 6341
	if self.dogState == "back" then -- 6343
		return "回线" -- 6344
	end -- 6344
	return "巡逻" -- 6346
end -- 6333
function Play.prototype.doorXOf(self) -- 6349
	local ____temp_173 -- 6350
	if self.room.story == nil then -- 6350
		____temp_173 = nil -- 6350
	else -- 6350
		____temp_173 = self.room.story.tower -- 6350
	end -- 6350
	local t = ____temp_173 -- 6350
	return t == nil and 0 or t.doorX -- 6351
end -- 6349
function Play.prototype.scavLabel(self) -- 6355
	if self.scavState == "chase" then -- 6356
		return "追" -- 6357
	end -- 6357
	if self.scavState == "turn" then -- 6359
		return "转头" -- 6360
	end -- 6360
	if self.scavState == "walk" then -- 6362
		return "赶来" -- 6363
	end -- 6363
	if self.scavState == "stall" then -- 6365
		return "停住" -- 6366
	end -- 6366
	if self.scavState == "back" then -- 6368
		return "回位" -- 6369
	end -- 6369
	return "巡逻" -- 6371
end -- 6355
function Play.prototype.hintText(self) -- 6375
	if self.paused then -- 6376
		return "Esc 继续 · R 重置" -- 6377
	end -- 6377
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6381
		if self:threatened() then -- 6382
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6383
		end -- 6383
		if self.coverHug then -- 6385
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6386
		end -- 6386
		if self.coverNear then -- 6388
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6389
		end -- 6389
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6391
	end -- 6391
	if self.flash ~= "" then -- 6393
		return self.flash -- 6394
	end -- 6394
	if self.room.key == "prologue" then -- 6396
		if self.phase == "prologue-wake" then -- 6397
			return "父亲在门外唤 · 小满睁眼" -- 6398
		end -- 6398
		if self.phase == "prologue-shadow" then -- 6400
			return "墙上两道人影 · 碗滚到脚边" -- 6401
		end -- 6401
		if self.phase == "prologue-escape" then -- 6403
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6404
		end -- 6404
		if self.phase == "prologue-hide" then -- 6406
			return "柜门合上 · 屏住呼吸" -- 6407
		end -- 6407
		if self.phase == "prologue-wait" then -- 6409
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6410
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6411
		end -- 6411
		if self.phase == "prologue-give" then -- 6413
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6414
		end -- 6414
		return "她跟着你了 · 两人一起走到门口 680" -- 6416
	end -- 6416
	if self.room.key == "street" then -- 6418
		if self:aliveEnemies() > 0 then -- 6419
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6420
		end -- 6420
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6422
	end -- 6422
	if self.room.key == "gate" then -- 6424
		local ____temp_174 -- 6425
		if self.room.story == nil then -- 6425
			____temp_174 = nil -- 6425
		else -- 6425
			____temp_174 = self.room.story.gate -- 6425
		end -- 6425
		local g = ____temp_174 -- 6425
		if g ~= nil then -- 6426
			if self.phase == "gate-idle" then -- 6427
				if self.gateNeedConfirm then -- 6428
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6429
				end -- 6429
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6431
			end -- 6431
			if self.phase == "gate-hold" then -- 6433
				if self.coveredFlash > 0 then -- 6434
					return "掩体挡下了这一枪 · 别露头" -- 6435
				end -- 6435
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6437
			end -- 6437
			if self.phase == "gate-send" then -- 6439
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6440
			end -- 6440
			if self.phase == "gate-farewell" then -- 6442
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6443
			end -- 6443
			if self.phase == "gate-count" then -- 6445
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6446
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6447
				end -- 6447
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6449
			end -- 6449
			return "她自己走 · 跟着出城门 1120" -- 6451
		end -- 6451
	end -- 6451
	if self.room.key == "forest" then -- 6454
		if self.dogState == "chase" then -- 6455
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6456
		end -- 6456
		if self.dogState == "ear" then -- 6458
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6459
		end -- 6459
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6461
	end -- 6461
	if self.room.key == "tower" then -- 6463
		if self.phase == "tower-wait" then -- 6464
			return "走到门前 445 点一次 E 敲两下" -- 6465
		end -- 6465
		if self.phase == "tower-knock" then -- 6467
			return "敲两下 · 等门开" -- 6468
		end -- 6468
		if self.phase == "tower-given" then -- 6470
			return "递交针套和纸条 · 看登记簿最后一行" -- 6471
		end -- 6471
		return "片尾 · 点 E 再玩一次，回到序章" -- 6473
	end -- 6473
	if self.room.key == "village" then -- 6475
		if self.bottleFly ~= nil then -- 6476
			return "等瓶子落地 · 触地才发声" -- 6477
		end -- 6477
		if self.hasBottle then -- 6479
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6480
		end -- 6480
		if self.passed then -- 6482
			return "右侧暗渠口 · 蹲下向后墙走" -- 6483
		end -- 6483
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6485
	end -- 6485
	if self.room.key == "outside" then -- 6487
		if self.focusCart then -- 6488
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6489
		end -- 6489
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6491
	end -- 6491
	if self.escort.state == "frozen" then -- 6493
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6494
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6495
		end -- 6495
		return "小满吓住了 · 走过去，靠近再点 E" -- 6497
	end -- 6497
	if self.escort.state == "calming" then -- 6499
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6500
	end -- 6500
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6502
end -- 6375
__TS__SetDescriptor( -- 6375
	Play.prototype, -- 6375
	"paused", -- 6375
	{ -- 6375
		get = function(self) -- 6375
			return self.isPaused -- 672
		end, -- 672
		set = function(self, value) -- 673
			self.isPaused = value -- 674
			if value then -- 675
				self.jumpBufT = 0 -- 675
			end -- 675
		end -- 675
	}, -- 675
	true -- 675
) -- 675
return ____exports -- 675
