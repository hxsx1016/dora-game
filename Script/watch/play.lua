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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 6496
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
function makeActor(room, index) -- 6496
	local sp = room.spawns -- 6497
	if index < 0 or index >= #sp then -- 6498
		return { -- 6499
			x = 0, -- 6499
			y = 0, -- 6499
			depth = 0, -- 6499
			depthSpeed = 0, -- 6499
			vx = 0, -- 6499
			vy = 0, -- 6499
			w = CHILD_W, -- 6499
			h = CHILD_H, -- 6499
			onGround = true, -- 6499
			facing = 1, -- 6499
			crouch = false, -- 6499
			rollT = 0, -- 6499
			covered = false, -- 6499
			alive = false -- 6499
		} -- 6499
	end -- 6499
	local s = sp[index + 1] -- 6501
	local child = s.h < SOLDIER_H -- 6502
	local ground = room.depth -- 6503
	local depth = ground == nil and 0 or math.max( -- 6504
		ground.min, -- 6504
		math.min(ground.max, s.depth or 0) -- 6504
	) -- 6504
	return { -- 6505
		x = s.x, -- 6506
		y = s.y, -- 6506
		depth = depth, -- 6506
		depthSpeed = 0, -- 6506
		vx = 0, -- 6506
		vy = 0, -- 6506
		w = child and CHILD_W or SOLDIER_W, -- 6507
		h = child and CHILD_H or SOLDIER_H, -- 6508
		onGround = true, -- 6509
		facing = 1, -- 6509
		crouch = false, -- 6509
		rollT = 0, -- 6509
		covered = false, -- 6509
		alive = true -- 6509
	} -- 6509
end -- 6509
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6514
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6515
end -- 6514
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6522
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6523
end -- 6522
function rayInterval(origin, direction, min, max) -- 6530
	if direction == 0 then -- 6531
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6532
	end -- 6532
	local a = (min - origin) / direction -- 6534
	local b = (max - origin) / direction -- 6535
	return { -- 6536
		min = math.min(a, b), -- 6536
		max = math.max(a, b) -- 6536
	} -- 6536
end -- 6536
function hitBox(ray, box) -- 6540
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6541
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6542
	local enter = math.max(0, x.min, y.min) -- 6543
	local leave = math.min(99999, x.max, y.max) -- 6544
	if box.depth ~= nil then -- 6545
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6546
		enter = math.max(enter, depth.min) -- 6547
		leave = math.min(leave, depth.max) -- 6548
	end -- 6548
	return leave >= enter and enter or -1 -- 6550
end -- 6550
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
function Play.prototype.____constructor(self, room, resume, run) -- 690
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
	self.handTicks = 0 -- 606
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 608
	self.handArmed = false -- 610
	self.handDone = false -- 612
	self.lineSaid = false -- 613
	self.tied = false -- 615
	self.pathDone = false -- 617
	self.carryOn = false -- 619
	self.escortDone = false -- 621
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 625
	self.escapeRemaining = 0 -- 627
	self.escapeRetryCount = 0 -- 629
	self.introTick = 0 -- 631
	self.reloadOpen = false -- 635
	self.reloadAnswerTicks = 0 -- 637
	self.reloadWorldTicks = 0 -- 639
	self.reloadPath = {RELOAD_START} -- 641
	self.reloadPendingEffect = "" -- 643
	self.reloadTryCount = 0 -- 645
	self.talentModalActive = false -- 648
	self.useEscortDeathSummary = false -- 649
	self.escortFailed = false -- 650
	self.escortFailedTicks = 0 -- 651
	self.escortSummary = nil -- 652
	self.fieldWedgeSeq = 0 -- 660
	self.coyoteT = 0 -- 663
	self.jumpBufT = 0 -- 664
	self.bufferedJumpReleased = false -- 665
	self.playerJumped = false -- 666
	self.jumpCutActive = false -- 667
	self.isPaused = false -- 669
	self.ticks = 0 -- 676
	self.view = {zoom = 1, ox = 0, oy = 0} -- 678
	self.ox = 0 -- 680
	self.aimX = 0 -- 682
	self.aimY = 0 -- 683
	self.viewW = 0 -- 685
	self.viewH = 0 -- 686
	self.ox = room.originX -- 692
	self.room = withOrigin(room) -- 693
	local wr = self.room -- 694
	self.run = run or createRun() -- 695
	self.inventory = self.run.inventory -- 696
	self.archive = self.run.archive -- 697
	local story = self.run.story -- 698
	local savedEq = story.equippedWeapon -- 699
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 700
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 701
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 702
		self.equippedWeapon = savedEq -- 703
	else -- 703
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 705
	end -- 705
	self.isCampaign = wr.campaign ~= nil -- 707
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 708
	self:buildWorld() -- 709
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 712
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 714
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 715
	local soloRoom = wr.key == "museum" -- 717
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 718
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 719
	self.player = makeActor(wr, playerIdx) -- 720
	self.partner = makeActor(wr, partnerIdx) -- 721
	self.phase = phaseOf(wr.key) -- 722
	if soloRoom then -- 723
		local mp = self.archive.museumPhase -- 725
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 726
	end -- 726
	if wr.story ~= nil then -- 731
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 732
	end -- 732
	self.dogDepth = DOG_DEPTH -- 734
	self.dogTargetDepth = DOG_DEPTH -- 735
	self.cam.x = self.player.x -- 736
	self.cam.y = self.player.y + CAM_LOOK_UP -- 737
	self.cartAxle = wr.cart.startX -- 738
	self.escort = __TS__New( -- 739
		Escort, -- 739
		safeAnchorX(wr.marks) -- 739
	) -- 739
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 740
	self.scavDepth = SCAVENGER_DEPTH -- 741
	self.scavTargetDepth = SCAVENGER_DEPTH -- 742
	if self.isCampaign then -- 743
		self:setupCampaign() -- 744
	else -- 744
		self:buildEnemies() -- 746
	end -- 746
	if resume ~= nil and resume.checkpoint > 0 then -- 749
		self.checkpoint = resume.checkpoint -- 750
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 751
			self.cartAxle = self.room.cart.endX -- 752
			self.cartDocked = true -- 753
			self.player.x = self.ox + 380 -- 756
			self.player.y = 0 -- 757
			self.player.vy = 0 -- 758
			self.player.onGround = true -- 759
			self.cam.x = self.player.x -- 760
			self.cam.y = self.player.y + CAM_LOOK_UP -- 761
		end -- 761
	end -- 761
	self:restoreStory() -- 764
end -- 690
function Play.prototype.towerEndReady(self) -- 554
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 555
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 556
end -- 554
function Play.prototype.recipeViews(self) -- 777
	local out = {} -- 778
	local i = 0 -- 779
	do -- 779
		i = 0 -- 780
		while i < #CRAFT_RECIPES do -- 780
			local r = CRAFT_RECIPES[i + 1] -- 781
			local cost = {} -- 782
			if r.cost.wood ~= nil then -- 783
				cost.wood = r.cost.wood -- 784
			end -- 784
			if r.cost.bell ~= nil then -- 786
				cost.bell = r.cost.bell -- 787
			end -- 787
			out[#out + 1] = { -- 789
				id = r.id, -- 790
				name = r.name, -- 791
				desc = r.desc, -- 792
				enhancedEffect = r.enhancedEffect, -- 793
				cost = cost, -- 794
				crafted = self.run.story.craftedWeapon == r.id -- 795
			} -- 795
			i = i + 1 -- 780
		end -- 780
	end -- 780
	if self.archive.artifactOwned then -- 799
		out[#out + 1] = { -- 800
			id = ARTIFACT_WEAPON_ID, -- 801
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 802
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 803
			enhancedEffect = "light", -- 804
			cost = {}, -- 805
			crafted = true -- 806
		} -- 806
	end -- 806
	return out -- 809
end -- 777
function Play.prototype.syncCraftBench(self) -- 813
	local view = self.craftBench -- 814
	local inv = self.run.inventory -- 815
	view.inventory = { -- 816
		wood = inv.wood, -- 816
		bell = inv.bell, -- 816
		scrap = inv.scrap, -- 816
		wedge = inv.wedge, -- 816
		ammo = inv.ammo -- 816
	} -- 816
	view.recipes = self:recipeViews() -- 817
	view.equippedWeapon = self.equippedWeapon -- 818
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 819
	if view.justCraftedTimer > 0 then -- 820
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 821
	end -- 821
end -- 813
function Play.prototype.inCraftBenchReach(self) -- 825
	local x = self.player.x - self.room.minX -- 826
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 827
end -- 825
function Play.prototype.openCraftBench(self) -- 831
	if self.room.key ~= "escort3" or self.craftBench.active then -- 832
		return -- 833
	end -- 833
	self.jumpBufT = 0 -- 835
	self.craftBench.active = true -- 836
	self.carryOn = false -- 837
	self.run.story.carry = false -- 838
	self.player.vx = 0 -- 839
	self.player.vy = 0 -- 840
	self.craftBench.justCraftedTimer = 0 -- 841
	self:syncCraftBench() -- 842
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 843
	self:log("开工台") -- 844
	self:emit( -- 845
		"benchOpen", -- 845
		{ -- 845
			recipes = __TS__ArrayMap( -- 846
				self.craftBench.recipes, -- 846
				function(____, r) return r.id end -- 846
			), -- 846
			inventory = self.craftBench.inventory, -- 847
			carry = self.carryOn -- 848
		} -- 848
	) -- 848
end -- 831
function Play.prototype.closeCraftBench(self) -- 853
	if not self.craftBench.active then -- 854
		return -- 855
	end -- 855
	self.craftBench.active = false -- 857
	self.craftBench.justCraftedTimer = 0 -- 858
	self.carryOn = true -- 859
	self.run.story.carry = true -- 860
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 861
	self:log("离站背起") -- 862
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 863
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 864
		self:triggerDeferredEscort3Draft() -- 865
	end -- 865
end -- 853
function Play.prototype.triggerDeferredEscort3Draft(self) -- 870
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 871
		return false -- 872
	end -- 872
	if self.run.story.talents == nil then -- 874
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 875
	end -- 875
	local st = self.run.story.talents -- 877
	if not st.deferred and st.room == "escort3" then -- 878
		return false -- 879
	end -- 879
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 881
	if self.useEscortDeathSummary and #st.offers > 0 then -- 882
		self.jumpBufT = 0 -- 883
		self.talentModalActive = true -- 884
	end -- 884
	self.sessionDirty = true -- 886
	return #st.offers > 0 -- 887
end -- 870
function Play.prototype.openTalentDraft(self) -- 891
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 892
		self.jumpBufT = 0 -- 893
		self.talentModalActive = true -- 894
	end -- 894
end -- 891
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 902
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 903
		return false -- 904
	end -- 904
	local recipe = findRecipe(recipeId) -- 906
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 907
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 908
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 909
		return false -- 910
	end -- 910
	local missing = missingMaterials(self.run.inventory, recipe) -- 912
	if #missing > 0 then -- 913
		self:flashSet( -- 914
			"缺料 · " .. table.concat(missing, " / "), -- 914
			1.6 -- 914
		) -- 914
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 915
		return false -- 916
	end -- 916
	payMaterials(self.run.inventory, recipe) -- 918
	self.handledCraftRequests[requestId] = true -- 919
	self.run.story.craftedWeapon = recipe.id -- 920
	self.run.story.equippedWeapon = recipe.id -- 921
	self.equippedWeapon = recipe.id -- 922
	self.sessionDirty = true -- 923
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 924
	self.craftBench.firstCraftDone = true -- 925
	self:syncCraftBench() -- 926
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 927
	self:log("改制 " .. recipe.id) -- 928
	self:emit("benchCraft", { -- 929
		recipeId = recipe.id, -- 930
		weapon = recipe.id, -- 931
		effect = recipe.enhancedEffect, -- 932
		wood = self.run.inventory.wood, -- 933
		bell = self.run.inventory.bell -- 934
	}) -- 934
	return true -- 936
end -- 902
function Play.prototype.equipWeapon(self, weaponId) -- 940
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 941
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 942
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 943
		return false -- 944
	end -- 944
	self.equippedWeapon = weaponId -- 946
	self.run.story.equippedWeapon = weaponId -- 947
	self.sessionDirty = true -- 948
	self:syncCraftBench() -- 949
	self:flashSet( -- 950
		"已装备 " .. weaponNameOf(weaponId), -- 950
		1 -- 950
	) -- 950
	self:emit("benchEquip", {weapon = weaponId}) -- 951
	return true -- 952
end -- 940
function Play.prototype.toggleArtifactWeapon(self) -- 956
	if not self.archive.artifactOwned or self.childMode then -- 957
		return false -- 958
	end -- 958
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 960
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 961
		return self:equipWeapon(fallback) -- 962
	end -- 962
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 964
end -- 956
function Play.prototype.exportSession(self) -- 968
	self:syncStory() -- 969
	local story = self.run.story -- 970
	local inv = self.run.inventory -- 971
	local taken = {} -- 972
	for k in pairs(self.run.taken) do -- 973
		if self.run.taken[k] == true then -- 974
			taken[#taken + 1] = k -- 975
		end -- 975
	end -- 975
	local segments = {} -- 978
	for k in pairs(story.segments) do -- 979
		if story.segments[k] == true then -- 980
			segments[#segments + 1] = k -- 981
		end -- 981
	end -- 981
	local props = {} -- 984
	for k in pairs(self.run.props) do -- 985
		local st = self.run.props[k] -- 986
		if st ~= nil then -- 987
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 988
		end -- 988
	end -- 988
	local talentRanks = {} -- 997
	if story.talents ~= nil then -- 998
		local ti = 0 -- 999
		do -- 999
			ti = 0 -- 1000
			while ti < #ALL_TALENTS do -- 1000
				local tid = ALL_TALENTS[ti + 1] -- 1001
				local rk = story.talents.ranks[tid] or 0 -- 1002
				if rk > 0 then -- 1003
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1004
				end -- 1004
				ti = ti + 1 -- 1000
			end -- 1000
		end -- 1000
	end -- 1000
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 1010
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 1011
	local ____self_run_seed_6 = self.run.seed -- 1012
	local ____story_route_7 = story.route -- 1013
	local ____story_hp_8 = story.hp -- 1014
	local ____story_maxHp_9 = story.maxHp -- 1015
	local ____story_hpAtGate_10 = story.hpAtGate -- 1016
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1017
	local ____story_settled_12 = story.settled -- 1018
	local ____self_phase_13 = self.phase -- 1019
	local ____story_countTick_14 = story.countTick -- 1020
	local ____story_phaseTick_15 = story.phaseTick -- 1021
	local ____story_handTicks_16 = story.handTicks -- 1022
	local ____story_handDone_17 = story.handDone -- 1023
	local ____story_lineSaid_18 = story.lineSaid -- 1024
	local ____story_tied_19 = story.tied -- 1025
	local ____story_carry_20 = story.carry -- 1026
	local ____story_escortDone_21 = story.escortDone -- 1027
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1028
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1029
	local ____inv_wood_24 = inv.wood -- 1030
	local ____inv_bell_25 = inv.bell -- 1031
	local ____inv_scrap_26 = inv.scrap -- 1032
	local ____inv_wedge_27 = inv.wedge -- 1033
	local ____inv_ammo_28 = inv.ammo -- 1034
	local ____inv_shield_29 = inv.shield -- 1035
	local ____inv_pass_30 = inv.pass -- 1036
	local ____inv_quickbelt_31 = inv.quickbelt -- 1037
	local ____taken_32 = taken -- 1038
	local ____segments_33 = segments -- 1039
	local ____self_cartAxle_34 = self.cartAxle -- 1040
	local ____self_cartDocked_35 = self.cartDocked -- 1041
	local ____self_run_route_36 = self.run.route -- 1042
	local ____self_run_joined_37 = self.run.joined -- 1043
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1044
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1045
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1046
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1047
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1048
	local ____talentRanks_43 = talentRanks -- 1049
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1050
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1051
	local ____temp_0 -- 1052
	if story.talents ~= nil then -- 1052
		____temp_0 = story.talents.deferred -- 1052
	else -- 1052
		____temp_0 = false -- 1052
	end -- 1052
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1053
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1054
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1055
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1056
	local ____props_50 = props -- 1057
	local ____table_escortFailed_1 -- 1058
	if self.escortFailed then -- 1058
		____table_escortFailed_1 = nil -- 1058
	else -- 1058
		____table_escortFailed_1 = self.player.x -- 1058
	end -- 1058
	local ____table_escortFailed_2 -- 1059
	if self.escortFailed then -- 1059
		____table_escortFailed_2 = nil -- 1059
	else -- 1059
		____table_escortFailed_2 = self.player.y -- 1059
	end -- 1059
	local ____table_escortFailed_3 -- 1060
	if self.escortFailed then -- 1060
		____table_escortFailed_3 = nil -- 1060
	else -- 1060
		____table_escortFailed_3 = self.player.depth -- 1060
	end -- 1060
	return { -- 1008
		roomKey = ____temp_4, -- 1010
		checkpoint = ____temp_5, -- 1011
		seed = ____self_run_seed_6, -- 1012
		route = ____story_route_7, -- 1013
		hp = ____story_hp_8, -- 1014
		maxHp = ____story_maxHp_9, -- 1015
		hpAtGate = ____story_hpAtGate_10, -- 1016
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1017
		settled = ____story_settled_12, -- 1018
		phase = ____self_phase_13, -- 1019
		countTick = ____story_countTick_14, -- 1020
		phaseTick = ____story_phaseTick_15, -- 1021
		handTicks = ____story_handTicks_16, -- 1022
		handDone = ____story_handDone_17, -- 1023
		lineSaid = ____story_lineSaid_18, -- 1024
		tied = ____story_tied_19, -- 1025
		carry = ____story_carry_20, -- 1026
		escortDone = ____story_escortDone_21, -- 1027
		craftedWeapon = ____story_craftedWeapon_22, -- 1028
		equippedWeapon = ____self_equippedWeapon_23, -- 1029
		wood = ____inv_wood_24, -- 1030
		bell = ____inv_bell_25, -- 1031
		scrap = ____inv_scrap_26, -- 1032
		wedge = ____inv_wedge_27, -- 1033
		ammo = ____inv_ammo_28, -- 1034
		shield = ____inv_shield_29, -- 1035
		pass = ____inv_pass_30, -- 1036
		quickbelt = ____inv_quickbelt_31, -- 1037
		taken = ____taken_32, -- 1038
		segments = ____segments_33, -- 1039
		cartAxle = ____self_cartAxle_34, -- 1040
		cartDocked = ____self_cartDocked_35, -- 1041
		campaignRoute = ____self_run_route_36, -- 1042
		joined = ____self_run_joined_37, -- 1043
		c1Latch = ____self_run_c1Latch_38, -- 1044
		c2Latch = ____self_run_c2Latch_39, -- 1045
		talentSeed = ____temp_40, -- 1046
		talentRoom = ____temp_41, -- 1047
		talentOffers = ____temp_42, -- 1048
		talentRanks = ____talentRanks_43, -- 1049
		escortAttempt = ____temp_44, -- 1050
		escortVariant = ____temp_45, -- 1051
		talentDeferred = ____temp_0, -- 1052
		talentVitality = ____temp_46, -- 1053
		talentReload = ____temp_47, -- 1054
		talentGuard = ____temp_48, -- 1055
		talentCraft = ____temp_49, -- 1056
		props = ____props_50, -- 1057
		playerX = ____table_escortFailed_1, -- 1058
		playerY = ____table_escortFailed_2, -- 1059
		playerDepth = ____table_escortFailed_3, -- 1060
		gateTick = self.gateTick, -- 1061
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1062
			self.enemies, -- 1062
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1062
		) or nil, -- 1063
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1064
		gateFailCount = self.gateFailCount, -- 1065
		gateNeedConfirm = self.gateNeedConfirm, -- 1066
		hasBottle = self.hasBottle, -- 1067
		villagePassed = self.passed -- 1068
	} -- 1068
end -- 968
function Play.prototype.submitFeIntent(self, intent) -- 1076
	local kind = intent == nil and "" or intent.kind -- 1077
	if kind == "gateReunionHold" then -- 1078
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1079
			return false -- 1080
		end -- 1080
		local holding = intent.holding == true -- 1082
		self.intentGateReunionHold = holding -- 1083
		if not holding and self.phase == "gate-wait" then -- 1084
			if self.handTicks > 0 then -- 1085
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1086
			end -- 1086
			self.handTicks = 0 -- 1088
			self.handArmed = true -- 1089
		end -- 1089
		return true -- 1091
	end -- 1091
	if kind == "reloadOpen" then -- 1093
		local camp = self.room.campaign -- 1094
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1095
			return false -- 1096
		end -- 1096
		self:beginReload() -- 1098
		return self.reloadOpen -- 1099
	end -- 1099
	if kind == "reloadPathPreview" then -- 1101
		local path = intent.path -- 1102
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1103
	end -- 1103
	if kind == "reloadTapNode" then -- 1105
		local node = intent.node -- 1106
		if type(node) == "number" then -- 1107
			self:reloadTapNode(node) -- 1108
			return true -- 1109
		end -- 1109
		return false -- 1111
	end -- 1111
	if kind == "reloadPathCommit" then -- 1113
		local path = intent.path -- 1114
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1115
			local list = path -- 1116
			local i = 0 -- 1117
			do -- 1117
				i = 0 -- 1118
				while i < #list do -- 1118
					do -- 1118
						if i == 0 and list[i + 1] == RELOAD_START then -- 1119
							goto __continue87 -- 1120
						end -- 1120
						self:reloadTapNode(list[i + 1]) -- 1122
					end -- 1122
					::__continue87:: -- 1122
					i = i + 1 -- 1118
				end -- 1118
			end -- 1118
			return true -- 1124
		end -- 1124
		return false -- 1126
	end -- 1126
	if kind == "reloadCancel" then -- 1128
		self:closeReloadPuzzle() -- 1129
		return true -- 1130
	end -- 1130
	if kind == "reloadUseAmmo" then -- 1132
		return self:useAmmoPack() -- 1133
	end -- 1133
	if kind == "craftSubmit" then -- 1135
		local recipeId = intent.recipeId -- 1136
		local requestId = intent.requestId -- 1137
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1138
			return self:craftAtBench(recipeId, requestId) -- 1139
		end -- 1139
		return false -- 1141
	end -- 1141
	if kind == "craftEquip" then -- 1143
		local weaponId = intent.weaponId -- 1144
		if type(weaponId) == "string" then -- 1145
			return self:equipWeapon(weaponId) -- 1146
		end -- 1146
		return false -- 1148
	end -- 1148
	if kind == "craftClose" then -- 1150
		self:closeCraftBench() -- 1151
		return true -- 1152
	end -- 1152
	if kind == "chooseTalent" then -- 1154
		local slot = intent.slot -- 1155
		if type(slot) == "number" then -- 1156
			return self:chooseTalent(slot) -- 1157
		end -- 1157
		return false -- 1159
	end -- 1159
	if kind == "wellPick" then -- 1161
		return self:pickWell() -- 1162
	end -- 1162
	if kind == "museumInteract" then -- 1164
		local target = type(intent.target) == "string" and intent.target or "" -- 1165
		if target == "well_pickup" or target == "well" then -- 1166
			return self:pickWell() -- 1167
		end -- 1167
		if self.room.key ~= "museum" then -- 1169
			return false -- 1170
		end -- 1170
		return self:triggerMuseumIntent(target) -- 1172
	end -- 1172
	return false -- 1174
end -- 1076
function Play.prototype.triggerMuseumIntent(self, target) -- 1178
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1179
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1182
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1183
	if self.phase == "museum-cabinet" then -- 1184
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1185
			self.pendingMuseumIntentTarget = "cabinet" -- 1186
			return true -- 1187
		end -- 1187
	end -- 1187
	if self.phase == "museum-hall" then -- 1190
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1191
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1192
			return true -- 1193
		end -- 1193
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1195
			self.pendingMuseumIntentTarget = "hall" -- 1196
			return true -- 1197
		end -- 1197
	end -- 1197
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1200
		self.pendingMuseumIntentTarget = "lamp" -- 1203
		return true -- 1204
	end -- 1204
	if self.phase == "museum-return" then -- 1206
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1207
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1209
			return true -- 1210
		end -- 1210
	end -- 1210
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1213
		self.pendingMuseumIntentTarget = "done" -- 1214
		return true -- 1215
	end -- 1215
	return false -- 1217
end -- 1178
function Play.prototype.captureCheckpoint(self, id) -- 1221
	local inv = self.run.inventory -- 1222
	self.checkpointSnap = { -- 1223
		id = id, -- 1224
		wood = inv.wood, -- 1225
		bell = inv.bell, -- 1226
		scrap = inv.scrap, -- 1227
		wedge = inv.wedge, -- 1228
		ammo = inv.ammo, -- 1229
		shield = inv.shield, -- 1230
		pass = inv.pass, -- 1231
		quickbelt = inv.quickbelt, -- 1232
		crafted = self.run.story.craftedWeapon, -- 1233
		equipped = self.equippedWeapon, -- 1234
		carry = self.carryOn -- 1235
	} -- 1235
	self.run.story.cp = self.checkpointSnap -- 1237
end -- 1221
function Play.prototype.applyCheckpointSnap(self, id) -- 1241
	local snap = self.run.story.cp -- 1242
	if snap == nil or snap.id ~= id then -- 1243
		return false -- 1244
	end -- 1244
	self.checkpointSnap = snap -- 1246
	local inv = self.run.inventory -- 1247
	inv.wood = snap.wood -- 1248
	inv.bell = snap.bell -- 1249
	inv.scrap = snap.scrap -- 1250
	inv.wedge = snap.wedge -- 1251
	inv.ammo = snap.ammo -- 1252
	inv.shield = snap.shield -- 1253
	inv.pass = snap.pass -- 1254
	inv.quickbelt = snap.quickbelt -- 1255
	self.run.story.craftedWeapon = snap.crafted -- 1256
	self.equippedWeapon = snap.equipped -- 1257
	self.run.story.equippedWeapon = snap.equipped -- 1258
	self.carryOn = snap.carry -- 1259
	self.run.story.carry = snap.carry -- 1260
	self.craftBench.active = false -- 1261
	self:syncCraftBench() -- 1262
	return true -- 1263
end -- 1241
function Play.prototype.restoreStory(self) -- 1266
	local story = self.run.story -- 1267
	if story == nil then -- 1268
		return -- 1269
	end -- 1269
	if story.maxHp > 0 then -- 1271
		self.maxHp = story.maxHp -- 1272
		self.hp = math.max( -- 1273
			1, -- 1273
			math.min(story.hp, story.maxHp) -- 1273
		) -- 1273
	end -- 1273
	self.storyRoute = story.route -- 1275
	self.storySettled = story.settled -- 1276
	self.hpAtGate = story.hpAtGate -- 1277
	self.maxHpAtGate = story.maxHpAtGate -- 1278
	self.handDone = story.handDone -- 1279
	self.lineSaid = story.lineSaid -- 1280
	self.tied = story.handDone -- 1281
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1282
	self.museumReturn = story.museumReturn -- 1283
	story.museumReturn = false -- 1284
	self.escortDone = story.escortDone -- 1285
	self:syncCraftBench() -- 1286
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1287
		self.cartAxle = self.room.cart.endX -- 1288
		self.cartDocked = true -- 1289
	end -- 1289
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1291
	self.waterSeen = story.segments.water_lantern == true -- 1293
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1295
		self:applyCheckpointSnap(self.checkpoint) -- 1296
	end -- 1296
	if self.room.key == "gatepath" and self.carryOn then -- 1299
		self.phase = "gatepath-carry" -- 1300
		self.pathDone = true -- 1301
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1302
	end -- 1302
	if self.room.key == "tower" and story.route == "soldier" then -- 1305
		self.carryOn = false -- 1306
		self.run.story.carry = false -- 1307
		self.player.w = SOLDIER_W -- 1308
		self.player.h = SOLDIER_H -- 1309
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1310
		self.partner = { -- 1311
			x = math.max(self.ox + 408, self.player.x - 24), -- 1312
			y = 0, -- 1313
			depth = 0, -- 1314
			depthSpeed = 0, -- 1315
			vx = 0, -- 1316
			vy = 0, -- 1317
			w = CHILD_W, -- 1318
			h = CHILD_H, -- 1319
			onGround = true, -- 1320
			facing = 1, -- 1321
			crouch = false, -- 1322
			rollT = 0, -- 1323
			covered = false, -- 1324
			alive = true -- 1325
		} -- 1325
	end -- 1325
	if self.room.key == "tower" then -- 1329
		if story.segments.tower_door == true then -- 1330
			self:openTowerDoor() -- 1331
		end -- 1331
		self.towerHanded = story.segments.tower_handover == true -- 1333
		self.deskHold = 0 -- 1334
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1335
			self.phase = story.phase -- 1336
			self.phaseTick = story.phaseTick -- 1337
			if story.phase == "tower-knock" then -- 1338
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1339
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1340
				self:writeTowerNames() -- 1341
			end -- 1341
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1343
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1344
				self.player.y = 0 -- 1345
				if story.route == "soldier" and self.partner.alive then -- 1346
					self.partner.x = self.player.x - 28 -- 1347
					self.partner.y = 0 -- 1348
					self.partner.facing = 1 -- 1349
				end -- 1349
			end -- 1349
		end -- 1349
	end -- 1349
	if self.room.key == "prologue" then -- 1355
		local ph = story.phase -- 1356
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1357
			self.phase = ph -- 1358
			self.phaseTick = story.phaseTick -- 1359
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1360
			self.player.y = 0 -- 1361
			self.player.depth = 0 -- 1362
			self.player.vx = 0 -- 1363
			self.partner.x = self.ox + 300 -- 1364
			self.partner.y = 0 -- 1365
			self.partner.depth = 0 -- 1366
			self.partner.vx = 0 -- 1367
			self.partner.alive = true -- 1368
			if ph == "prologue-follow" then -- 1369
				self.partner.crouch = false -- 1370
				self.partner.h = CHILD_H -- 1371
			else -- 1371
				self.partner.crouch = true -- 1373
				self.partner.h = CHILD_CROUCH_H -- 1374
			end -- 1374
			self.cam.x = self.player.x -- 1376
		end -- 1376
		return -- 1378
	end -- 1378
	if self.room.key ~= "gate" then -- 1380
		return -- 1381
	end -- 1381
	local ____temp_51 -- 1383
	if self.room.story == nil then -- 1383
		____temp_51 = nil -- 1383
	else -- 1383
		____temp_51 = self.room.story.gate -- 1383
	end -- 1383
	local g = ____temp_51 -- 1383
	if g == nil then -- 1384
		return -- 1385
	end -- 1385
	if story.phase == "gate-send" then -- 1388
		self.phase = "gate-send" -- 1389
		self.gateTick = g.holdTicks -- 1390
		self.gateSpawned = #GATE_WAVE_MARKS -- 1391
		self.enemies = {} -- 1392
		self.player.x = self.ox + g.doorX - 40 -- 1393
		self.player.y = 0 -- 1394
		self.player.depth = 0 -- 1395
		self.player.vx = 0 -- 1396
		self.player.vy = 0 -- 1397
		self.player.onGround = true -- 1398
		self.partner.x = self.ox + g.waitX -- 1399
		self.partner.y = 0 -- 1400
		self.partner.depth = 0 -- 1401
		self.partner.alive = true -- 1402
		self.cam.x = self.player.x -- 1403
		self.handTicks = 0 -- 1404
		self.handArmed = false -- 1405
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1406
		return -- 1407
	end -- 1407
	if not story.settled then -- 1409
		return -- 1410
	end -- 1410
	self.gateTick = g.holdTicks -- 1413
	self.gateSpawned = #GATE_WAVE_MARKS -- 1414
	self.enemies = {} -- 1415
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1416
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1417
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1418
		self:swapToChild(g.doorX + 30) -- 1419
		self.countPrevMove = 0 -- 1420
		self.countArmed = false -- 1421
		return -- 1422
	end -- 1422
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1424
		self.phase = story.phase -- 1425
		self.countTick = ____exports.GATE_COUNT_END -- 1426
		self.phaseTick = story.phaseTick -- 1427
		self:swapToChild(g.doorX + 30) -- 1428
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1429
			0, -- 1429
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1429
		) -- 1429
		self.handArmed = false -- 1430
	end -- 1430
end -- 1266
function Play.prototype.buildWorld(self) -- 1435
	local room = self.room -- 1436
	self.boxes = {} -- 1437
	self.floors = {} -- 1438
	local i = 0 -- 1439
	do -- 1439
		i = 0 -- 1440
		while i < #room.floors do -- 1440
			local f = room.floors[i + 1] -- 1441
			local ____self_floors_57 = self.floors -- 1442
			local ____f_x0_53 = f.x0 -- 1443
			local ____f_x1_54 = f.x1 -- 1443
			local ____f_y_55 = f.y -- 1443
			local ____f_y_56 = f.y -- 1443
			local ____temp_52 -- 1444
			if room.depth == nil then -- 1444
				____temp_52 = nil -- 1444
			else -- 1444
				____temp_52 = f.depth -- 1444
			end -- 1444
			____self_floors_57[#____self_floors_57 + 1] = { -- 1442
				x0 = ____f_x0_53, -- 1443
				x1 = ____f_x1_54, -- 1443
				y0 = ____f_y_55, -- 1443
				y1 = ____f_y_56, -- 1443
				depth = ____temp_52 -- 1444
			} -- 1444
			i = i + 1 -- 1440
		end -- 1440
	end -- 1440
	do -- 1440
		i = 0 -- 1447
		while i < #room.solids do -- 1447
			local s = room.solids[i + 1] -- 1448
			if not s.decorative then -- 1449
				local ____self_boxes_69 = self.boxes -- 1454
				local ____s_x_60 = s.x -- 1455
				local ____temp_61 = s.x + s.w -- 1455
				local ____s_y_62 = s.y -- 1455
				local ____temp_63 = s.y + s.h -- 1455
				local ____temp_58 -- 1456
				if room.depth == nil then -- 1456
					____temp_58 = nil -- 1456
				else -- 1456
					____temp_58 = s.depth -- 1456
				end -- 1456
				local ____temp_64 = s.passable == true -- 1457
				local ____s_label_65 = s.label -- 1457
				local ____s_id_66 = s.id -- 1458
				local ____temp_67 = s.soft == true -- 1458
				local ____temp_68 = s.hidden == true -- 1458
				local ____temp_59 -- 1459
				if s.breakable == nil then -- 1459
					____temp_59 = nil -- 1459
				else -- 1459
					____temp_59 = __TS__ObjectAssign({}, s.breakable) -- 1459
				end -- 1459
				____self_boxes_69[#____self_boxes_69 + 1] = { -- 1454
					x0 = ____s_x_60, -- 1455
					x1 = ____temp_61, -- 1455
					y0 = ____s_y_62, -- 1455
					y1 = ____temp_63, -- 1455
					depth = ____temp_58, -- 1456
					passable = ____temp_64, -- 1457
					label = ____s_label_65, -- 1457
					id = ____s_id_66, -- 1458
					soft = ____temp_67, -- 1458
					hidden = ____temp_68, -- 1458
					breakable = ____temp_59, -- 1459
					interact = s.interact -- 1460
				} -- 1460
			end -- 1460
			i = i + 1 -- 1447
		end -- 1447
	end -- 1447
	local arch = room.arch -- 1464
	if arch.h > 0 then -- 1465
		local bottom = arch.y + arch.h -- 1466
		local ____self_boxes_74 = self.boxes -- 1467
		local ____arch_x0_71 = arch.x0 -- 1468
		local ____arch_x1_72 = arch.x1 -- 1468
		local ____temp_73 = bottom + (arch.thickness or 1) -- 1468
		local ____temp_70 -- 1469
		if room.depth == nil then -- 1469
			____temp_70 = nil -- 1469
		else -- 1469
			____temp_70 = arch.depth or room.depth -- 1469
		end -- 1469
		____self_boxes_74[#____self_boxes_74 + 1] = { -- 1467
			x0 = ____arch_x0_71, -- 1468
			x1 = ____arch_x1_72, -- 1468
			y0 = bottom, -- 1468
			y1 = ____temp_73, -- 1468
			depth = ____temp_70, -- 1469
			label = arch.label -- 1470
		} -- 1470
	end -- 1470
	do -- 1470
		i = 0 -- 1473
		while i < #room.stairs do -- 1473
			local st = room.stairs[i + 1] -- 1474
			local n = st.steps + 1 -- 1475
			local stepW = (st.x1 - st.x0) / n -- 1476
			local k = 0 -- 1477
			do -- 1477
				k = 0 -- 1478
				while k < n do -- 1478
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1479
					local x0 = st.x0 + stepW * k -- 1480
					local ____self_boxes_78 = self.boxes -- 1483
					local ____temp_76 = x0 + stepW -- 1484
					local ____temp_77 = -8 -- 1484
					local ____temp_75 -- 1485
					if room.depth == nil then -- 1485
						____temp_75 = nil -- 1485
					else -- 1485
						____temp_75 = st.depth -- 1485
					end -- 1485
					____self_boxes_78[#____self_boxes_78 + 1] = { -- 1483
						x0 = x0, -- 1484
						x1 = ____temp_76, -- 1484
						y0 = ____temp_77, -- 1484
						y1 = y, -- 1484
						depth = ____temp_75, -- 1485
						passable = true, -- 1486
						crouchStep = st.crouchStep -- 1486
					} -- 1486
					k = k + 1 -- 1478
				end -- 1478
			end -- 1478
			i = i + 1 -- 1473
		end -- 1473
	end -- 1473
end -- 1435
function Play.prototype.setupCampaign(self) -- 1496
	local wr = self.room -- 1497
	local c = wr.campaign -- 1498
	if c == nil then -- 1499
		return -- 1500
	end -- 1500
	self.roomStartTick = self.run.ticks -- 1502
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1503
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1505
		self.run.joined = true -- 1507
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1508
		local ____self_run_83 = self.run -- 1510
		local ____temp_82 -- 1510
		if wr.key == "s2-drygoods" then -- 1510
			local ____temp_81 = self.run.route ~= "drygoods" -- 1511
			if not ____temp_81 then -- 1511
				local ____opt_79 = self.run.props.s2_board -- 1511
				____temp_81 = (____opt_79 and ____opt_79.broken) == true -- 1511
			end -- 1511
			____temp_82 = ____temp_81 -- 1511
		else -- 1511
			____temp_82 = wr.key == "c1-yard" and self.run.c1Latch -- 1512
		end -- 1512
		____self_run_83.joined = ____temp_82 -- 1510
	end -- 1510
	local x = wr.minX + 60 -- 1514
	local y = 0 -- 1515
	local depth = 0 -- 1516
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1517
		x = wr.minX + 210 -- 1518
		depth = -32 -- 1519
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1520
		x = wr.minX + 40 -- 1521
		y = 32 -- 1522
		depth = 32 -- 1523
	end -- 1523
	self.player = { -- 1525
		x = x, -- 1526
		y = y, -- 1526
		depth = depth, -- 1526
		depthSpeed = 0, -- 1526
		vx = 0, -- 1526
		vy = 0, -- 1526
		w = SOLDIER_W, -- 1527
		h = SOLDIER_H, -- 1527
		onGround = y <= 0, -- 1527
		facing = 1, -- 1527
		crouch = false, -- 1527
		rollT = 0, -- 1527
		covered = false, -- 1527
		alive = true -- 1527
	} -- 1527
	self.coyoteT = 0 -- 1529
	self.jumpBufT = 0 -- 1530
	self.playerJumped = false -- 1531
	self.jumpCutActive = false -- 1532
	self.partner = { -- 1533
		x = x + 60, -- 1534
		y = y, -- 1534
		depth = depth, -- 1534
		depthSpeed = 0, -- 1534
		vx = 0, -- 1534
		vy = 0, -- 1534
		w = CHILD_W, -- 1535
		h = CHILD_H, -- 1535
		onGround = y <= 0, -- 1535
		facing = 1, -- 1535
		crouch = false, -- 1535
		rollT = 0, -- 1535
		covered = false, -- 1535
		alive = true -- 1535
	} -- 1535
	self.cam.x = x -- 1537
	self.cam.y = y + CAM_LOOK_UP -- 1538
	self.phase = "run" -- 1539
	self.hp = self.maxHp -- 1540
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1541
		if self.run.story.talents == nil then -- 1542
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1543
		end -- 1543
		local st = self.run.story.talents -- 1545
		local variants = ESCORT_VARIANTS[wr.key] -- 1546
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1547
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1548
		else -- 1548
			st.variant = 0 -- 1550
		end -- 1550
		if wr.key == "escort3" then -- 1554
			if st.room ~= "escort3" then -- 1555
				st.room = "escort3" -- 1556
				st.deferred = true -- 1557
				st.offers = {} -- 1558
			end -- 1558
		else -- 1558
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1561
		end -- 1561
	end -- 1561
	self:buildEnemies() -- 1564
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1565
	local i = 0 -- 1566
	do -- 1566
		i = 0 -- 1567
		while i < #self.boxes do -- 1567
			do -- 1567
				local b = self.boxes[i + 1] -- 1568
				if b.id == nil then -- 1569
					goto __continue164 -- 1570
				end -- 1570
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1573
					b.broken = true -- 1574
					goto __continue164 -- 1575
				end -- 1575
				local st = self.run.props[b.id] -- 1577
				if st ~= nil then -- 1578
					b.broken = st.broken -- 1579
					local ____temp_84 -- 1580
					if b.breakable == nil then -- 1580
						____temp_84 = nil -- 1580
					else -- 1580
						____temp_84 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1580
					end -- 1580
					b.breakable = ____temp_84 -- 1580
					b.hidden = b.hidden == true and st.revealed ~= true -- 1581
					if b.hidden then -- 1582
						b.broken = true -- 1583
					end -- 1583
				elseif b.hidden == true then -- 1585
					b.broken = true -- 1587
				end -- 1587
			end -- 1587
			::__continue164:: -- 1587
			i = i + 1 -- 1567
		end -- 1567
	end -- 1567
	if wr.cart.bodyW > 0 then -- 1590
		self.cartAxle = wr.cart.startX -- 1591
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1592
			self.cartAxle = wr.cart.endX -- 1593
			self.cartDocked = true -- 1594
		end -- 1594
	end -- 1594
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1597
end -- 1496
function Play.prototype.log(self, line) -- 1600
	local ____self_run_log_85 = self.run.log -- 1601
	____self_run_log_85[#____self_run_log_85 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1601
	if #self.run.log > 120 then -- 1602
		table.remove(self.run.log, 1) -- 1603
	end -- 1603
end -- 1600
function Play.prototype.buildEnemies(self) -- 1607
	self.enemies = {} -- 1608
	if self.isCampaign then -- 1609
		local variants = ESCORT_VARIANTS[self.room.key] -- 1610
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1611
		local ____useVariant_89 -- 1616
		if useVariant then -- 1616
			local ____temp_88 = #variants - 1 -- 1617
			local ____opt_86 = self.run.story.talents -- 1617
			____useVariant_89 = math.max( -- 1617
				0, -- 1617
				math.min(____temp_88, ____opt_86 and ____opt_86.variant or 0) -- 1617
			) -- 1617
		else -- 1617
			____useVariant_89 = 0 -- 1618
		end -- 1618
		local vIdx = ____useVariant_89 -- 1616
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1619
		local i = 0 -- 1620
		do -- 1620
			i = 0 -- 1621
			while i < #spawnList do -- 1621
				local sp = spawnList[i + 1] -- 1622
				local kind = sp.kind or "gunner" -- 1623
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1624
				local sx = useVariant and self.ox + sp.x or sp.x -- 1625
				local ____self_enemies_90 = self.enemies -- 1626
				____self_enemies_90[#____self_enemies_90 + 1] = { -- 1626
					x = sx, -- 1627
					y = sp.y, -- 1627
					depth = sp.depth, -- 1627
					w = 26, -- 1627
					h = sp.h, -- 1627
					alive = true, -- 1627
					hitT = 0, -- 1627
					warnT = 0, -- 1627
					fireCd = 40, -- 1627
					kind = kind, -- 1628
					shieldHp = hp, -- 1628
					shieldHpMax = hp, -- 1628
					drop = sp.drop or "none", -- 1628
					homeX = sx, -- 1629
					swingT = 0, -- 1629
					awake = false, -- 1629
					squad = i -- 1629
				} -- 1629
				i = i + 1 -- 1621
			end -- 1621
		end -- 1621
		return -- 1632
	end -- 1632
	if self.room.key == "checkpoint" then -- 1634
		local ____self_enemies_91 = self.enemies -- 1635
		____self_enemies_91[#____self_enemies_91 + 1] = { -- 1635
			x = self.ox + 430, -- 1635
			y = 0, -- 1635
			w = 26, -- 1635
			h = 84, -- 1635
			alive = true, -- 1635
			hitT = 0, -- 1635
			warnT = 0, -- 1635
			fireCd = 0 -- 1635
		} -- 1635
		local ____self_enemies_92 = self.enemies -- 1636
		____self_enemies_92[#____self_enemies_92 + 1] = { -- 1636
			x = self.ox + 505, -- 1636
			y = 0, -- 1636
			w = 26, -- 1636
			h = 84, -- 1636
			alive = true, -- 1636
			hitT = 0, -- 1636
			warnT = 0, -- 1636
			fireCd = 0 -- 1636
		} -- 1636
		return -- 1637
	end -- 1637
	if self.room.key == "street" then -- 1639
		local ____self_enemies_93 = self.enemies -- 1641
		____self_enemies_93[#____self_enemies_93 + 1] = { -- 1641
			x = self.ox + 340, -- 1641
			y = 0, -- 1641
			w = 26, -- 1641
			h = 84, -- 1641
			alive = true, -- 1641
			hitT = 0, -- 1641
			warnT = 0, -- 1641
			fireCd = 0 -- 1641
		} -- 1641
		local ____self_enemies_94 = self.enemies -- 1642
		____self_enemies_94[#____self_enemies_94 + 1] = { -- 1642
			x = self.ox + 560, -- 1642
			y = 0, -- 1642
			w = 26, -- 1642
			h = 84, -- 1642
			alive = true, -- 1642
			hitT = 0, -- 1642
			warnT = 0, -- 1642
			fireCd = 0 -- 1642
		} -- 1642
	end -- 1642
end -- 1607
function Play.prototype.emit(self, name, data) -- 1648
	local ____self_events_95 = self.events -- 1649
	____self_events_95[#____self_events_95 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1649
	self.eventSeq = self.eventSeq + 1 -- 1650
	if #self.events > 256 then -- 1651
		table.remove(self.events, 1) -- 1652
	end -- 1652
end -- 1648
function Play.prototype.drainEvents(self) -- 1660
	local out = self.events -- 1661
	self.events = {} -- 1662
	return out -- 1663
end -- 1660
function Play.prototype.adoptEvents(self, events) -- 1672
	if #events == 0 then -- 1673
		return -- 1674
	end -- 1674
	local keep = {} -- 1676
	local i = 0 -- 1677
	do -- 1677
		i = 0 -- 1678
		while i < #events do -- 1678
			do -- 1678
				local e = events[i + 1] -- 1679
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1680
					goto __continue186 -- 1681
				end -- 1681
				keep[#keep + 1] = e -- 1683
			end -- 1683
			::__continue186:: -- 1683
			i = i + 1 -- 1678
		end -- 1678
	end -- 1678
	if #keep == 0 then -- 1685
		return -- 1686
	end -- 1686
	self.events = __TS__ArrayConcat(keep, self.events) -- 1688
	do -- 1688
		i = 0 -- 1689
		while i < #self.events do -- 1689
			self.events[i + 1].seq = i -- 1690
			i = i + 1 -- 1689
		end -- 1689
	end -- 1689
	self.eventSeq = #self.events -- 1692
end -- 1672
function Play.prototype.talentRank(self, talent) -- 1695
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1696
		return self.run.story.talents.ranks[talent] or 0 -- 1697
	end -- 1697
	return 0 -- 1699
end -- 1695
function Play.prototype.reloadNeedTicks(self) -- 1703
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1704
end -- 1703
function Play.prototype.getStoryTalentOffers(self) -- 1708
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1709
		return {} -- 1710
	end -- 1710
	local st = self.run.story.talents -- 1712
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1713
end -- 1708
function Play.prototype.getStoryTalentRanks(self) -- 1717
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1718
		return nil -- 1719
	end -- 1719
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1721
end -- 1717
function Play.prototype.getEscortAttempt(self) -- 1725
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1726
end -- 1725
function Play.prototype.chooseTalent(self, slot) -- 1729
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1730
		return false -- 1731
	end -- 1731
	local st = self.run.story.talents -- 1733
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1734
	if st == nil or talent == nil then -- 1735
		return false -- 1736
	end -- 1736
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1738
	st.offers = {} -- 1739
	self.talentModalActive = false -- 1740
	local extraMsg = "" -- 1741
	if talent == "vitality" then -- 1742
		self.maxHp = self.maxHp + 1 -- 1743
		self.hp = self.hp + 1 -- 1744
		self.run.story.maxHp = self.maxHp -- 1745
		self.run.story.hp = self.hp -- 1746
	elseif talent == "salvage" then -- 1747
		local inv = self.run.inventory -- 1748
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1749
			inv.wood = inv.wood + 1 -- 1750
			extraMsg = " · 得木纹筹×1" -- 1751
		else -- 1751
			inv.bell = inv.bell + 1 -- 1753
			extraMsg = " · 得铃纹筹×1" -- 1754
		end -- 1754
		self:syncCraftBench() -- 1756
	end -- 1756
	self.sessionDirty = true -- 1758
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1759
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1760
	return true -- 1761
end -- 1729
function Play.prototype.beginReload(self) -- 1768
	self.reloadT = self:reloadTicks() -- 1769
	local camp = self.room.campaign -- 1770
	if camp ~= nil and camp.reloadPuzzle == true then -- 1771
		self:openReloadPuzzle() -- 1772
	end -- 1772
end -- 1768
function Play.prototype.openReloadPuzzle(self) -- 1777
	self.jumpBufT = 0 -- 1778
	self.reloadOpen = true -- 1779
	self.reloadAnswerTicks = 0 -- 1780
	self.reloadWorldTicks = 0 -- 1781
	self.reloadPath = {RELOAD_START} -- 1782
	self.reloadPendingEffect = "" -- 1783
	self.reloadTryCount = self.reloadTryCount + 1 -- 1784
	self:emit( -- 1785
		"reloadOpen", -- 1785
		{ -- 1785
			tryCount = self.reloadTryCount, -- 1785
			needTicks = self:reloadNeedTicks() -- 1785
		} -- 1785
	) -- 1785
end -- 1777
function Play.prototype.closeReloadPuzzle(self) -- 1789
	self.reloadOpen = false -- 1790
	self.reloadAnswerTicks = 0 -- 1791
	self.reloadWorldTicks = 0 -- 1792
	self.reloadPath = {RELOAD_START} -- 1793
	self.reloadPendingEffect = "" -- 1794
end -- 1789
function Play.prototype.reloadTapNode(self, node) -- 1801
	if not self.reloadOpen then -- 1802
		return -- 1803
	end -- 1803
	local path = self.reloadPath -- 1805
	local last = path[#path] -- 1806
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1807
		self.reloadPath = {RELOAD_START} -- 1808
		self:emit("reloadInvalid", {node = node, at = last}) -- 1809
		return -- 1810
	end -- 1810
	path[#path + 1] = node -- 1812
	if node ~= RELOAD_TARGET then -- 1813
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1814
		return -- 1815
	end -- 1815
	if not reloadPathValid(path) then -- 1817
		self.reloadPath = {RELOAD_START} -- 1818
		self:emit("reloadInvalid", {node = node, at = last}) -- 1819
		return -- 1820
	end -- 1820
	self.reloadPendingEffect = reloadEffectOf(path) -- 1822
	self.reloadOpen = false -- 1823
	self.reloadT = 0 -- 1824
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1825
	self:flashSet( -- 1828
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1828
		1.4 -- 1828
	) -- 1828
end -- 1801
function Play.prototype.consumeReloadEffect(self) -- 1832
	local e = self.reloadPendingEffect -- 1833
	if e ~= "" then -- 1834
		self.reloadPendingEffect = "" -- 1835
	end -- 1835
	return e -- 1837
end -- 1832
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1844
	if count == nil then -- 1844
		count = 1 -- 1844
	end -- 1844
	if delayTicks == nil then -- 1844
		delayTicks = 60 -- 1844
	end -- 1844
	local best = -1 -- 1845
	local bestD = 1000000000 -- 1846
	local i = 0 -- 1847
	local woken = {} -- 1848
	local n = 0 -- 1849
	while n < count do -- 1850
		best = -1 -- 1851
		bestD = 1000000000 -- 1852
		do -- 1852
			i = 0 -- 1853
			while i < #self.enemies do -- 1853
				do -- 1853
					if woken[i] == true then -- 1854
						goto __continue220 -- 1855
					end -- 1855
					local e = self.enemies[i + 1] -- 1857
					if not e.alive then -- 1858
						goto __continue220 -- 1859
					end -- 1859
					local d = math.abs(e.x - from.x) -- 1861
					if d < bestD then -- 1862
						bestD = d -- 1863
						best = i -- 1864
					end -- 1864
				end -- 1864
				::__continue220:: -- 1864
				i = i + 1 -- 1853
			end -- 1853
		end -- 1853
		if best < 0 then -- 1867
			break -- 1868
		end -- 1868
		woken[best] = true -- 1870
		local e = self.enemies[best + 1] -- 1871
		e.awake = true -- 1872
		e.warnT = 0 -- 1873
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1874
		n = n + 1 -- 1875
	end -- 1875
	if n == 0 then -- 1877
		return -- 1878
	end -- 1878
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1880
end -- 1844
function Play.prototype.reloadTicks(self) -- 1883
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1884
end -- 1883
function Play.prototype.update(self, dt, input) -- 1887
	self:syncCraftBench() -- 1888
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1889
		self:closeCraftBench() -- 1890
		return -- 1891
	end -- 1891
	if input.pause.pressed then -- 1893
		self.paused = not self.paused -- 1894
	end -- 1894
	if self.flashT > 0 then -- 1896
		self.flashT = self.flashT - dt -- 1897
		if self.flashT <= 0 then -- 1898
			self.flash = "" -- 1899
		end -- 1899
	end -- 1899
	if self.traceT > 0 then -- 1902
		self.traceT = self.traceT - dt -- 1903
		if self.traceT <= 0 then -- 1904
			self.trace = nil -- 1905
		end -- 1905
	end -- 1905
	if self.paused then -- 1908
		self:updateCamera(dt) -- 1909
		return -- 1910
	end -- 1910
	if self.escortFailed then -- 1913
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1914
		self:updateCamera(dt) -- 1915
		return -- 1916
	end -- 1916
	if self.craftBench.active then -- 1920
		self:updateCamera(dt) -- 1921
		return -- 1922
	end -- 1922
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1925
		self:updateCamera(dt) -- 1926
		return -- 1927
	end -- 1927
	if self.reloadOpen then -- 1932
		local needTicks = self:reloadNeedTicks() -- 1933
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1934
		if self.reloadAnswerTicks > needTicks then -- 1935
			self.reloadOpen = false -- 1936
			self.reloadPendingEffect = "" -- 1937
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1938
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1939
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1940
			self:updateCamera(dt) -- 1941
			return -- 1942
		else -- 1942
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1944
		end -- 1944
	end -- 1944
	self.ticks = self.ticks + 1 -- 1948
	if self.invulnT > 0 then -- 1951
		self.invulnT = self.invulnT - 1 -- 1952
	end -- 1952
	if self.isCampaign then -- 1954
		local ____self_run_96, ____ticks_97 = self.run, "ticks" -- 1955
		____self_run_96[____ticks_97] = ____self_run_96[____ticks_97] + 1 -- 1955
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1956
	end -- 1956
	local p = self.player -- 1958
	self:stepPlayer(p, dt, input) -- 1959
	self:refreshCover(p, input) -- 1961
	if self.carryOn then -- 1962
		self:carryPose() -- 1963
	end -- 1963
	if self.isCampaign then -- 1965
		self:stepCampaign(dt, input) -- 1966
		if not self.carryOn then -- 1967
			self:stepCampaignPartner(dt) -- 1968
		end -- 1968
	end -- 1968
	self:stepEnemies(dt, input) -- 1973
	if not self.isCampaign then -- 1974
		self:stepStory(dt, input) -- 1975
		self:stepEscort(dt, input) -- 1976
		self:stepVillage(dt, input) -- 1977
		self:stepChase(dt, input) -- 1978
		self:stepInteract(dt, input) -- 1979
	end -- 1979
	self:updateGate() -- 1981
	self:updateCamera(dt) -- 1982
	self:syncStory() -- 1984
end -- 1887
function Play.prototype.isEnemyLineClear(self, index) -- 1988
	local e = self.enemies[index + 1] -- 1989
	if e == nil or not e.alive then -- 1990
		return false -- 1991
	end -- 1991
	if self.reloadPendingEffect == "light" then -- 1993
		return true -- 1994
	end -- 1994
	local a = self.player -- 1996
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 1997
	local muzzleY = a.y + a.h * 0.72 -- 1998
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 1999
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2000
	local tx = e.x -- 2001
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2002
	local targetDepth = e.depth or 0 -- 2003
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2004
	local dx = tx - ox -- 2005
	local dy = ty - oy -- 2006
	local dist = math.sqrt(dx * dx + dy * dy) -- 2007
	if dist < 1 then -- 2008
		return true -- 2009
	end -- 2009
	local ndx = dx / dist -- 2011
	local ndy = dy / dist -- 2012
	local dDepth = (targetDepth - a.depth) / dist -- 2013
	local solid = self:raycastSolid({ -- 2014
		x = ox, -- 2015
		y = muzzleY, -- 2016
		dx = ndx, -- 2017
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2018
		depth = a.depth, -- 2019
		dDepth = dDepth -- 2020
	}) -- 2020
	return solid.t < 0 or solid.t >= dist - 8 -- 2022
end -- 1988
function Play.prototype.isUnderLowCeiling(self) -- 2026
	return self.childMode and self:needsCrouch(self.player) -- 2027
end -- 2026
function Play.prototype.canUseAmmoPack(self) -- 2031
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2032
end -- 2031
function Play.prototype.useAmmoPack(self) -- 2037
	if not self:canUseAmmoPack() then -- 2038
		return false -- 2039
	end -- 2039
	local inv = self.run.inventory -- 2041
	self.reloadT = 0 -- 2042
	self:closeReloadPuzzle() -- 2043
	inv.ammo = inv.ammo - 1 -- 2044
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2045
	self:log("用备用弹包") -- 2046
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2047
	return true -- 2048
end -- 2037
function Play.prototype.needsCrouch(self, a) -- 2052
	for ____, box in ipairs(self.boxes) do -- 2053
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2054
			return true -- 2058
		end -- 2058
	end -- 2058
	return false -- 2061
end -- 2052
function Play.prototype.coverAt(self, a) -- 2068
	local best = nil -- 2069
	local bestGap = 24 -- 2070
	local half = a.w / 2 -- 2071
	local i = 0 -- 2072
	do -- 2072
		i = 0 -- 2073
		while i < #self.boxes do -- 2073
			do -- 2073
				local b = self.boxes[i + 1] -- 2074
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2075
					goto __continue262 -- 2076
				end -- 2076
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2078
					goto __continue262 -- 2079
				end -- 2079
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2081
				if gap < bestGap then -- 2082
					bestGap = gap -- 2083
					best = b -- 2084
				end -- 2084
			end -- 2084
			::__continue262:: -- 2084
			i = i + 1 -- 2073
		end -- 2073
	end -- 2073
	return best -- 2087
end -- 2068
function Play.prototype.nearCover(self, a) -- 2090
	return self:coverAt(a) ~= nil -- 2091
end -- 2090
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2095
	if enemy == nil then -- 2096
		return false -- 2097
	end -- 2097
	local fromRight = enemy.x >= a.x -- 2099
	local edge = fromRight and b.x0 or b.x1 -- 2100
	local ____fromRight_98 -- 2101
	if fromRight then -- 2101
		____fromRight_98 = edge >= a.x - 0.001 and edge <= enemy.x -- 2101
	else -- 2101
		____fromRight_98 = edge <= a.x + 0.001 and edge >= enemy.x -- 2102
	end -- 2102
	local between = ____fromRight_98 -- 2101
	local separation = enemy.x - a.x -- 2103
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2104
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2105
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2106
end -- 2095
function Play.prototype.nearestEnemy(self, a) -- 2109
	local best -- 2110
	local bestD = 1000000000 -- 2111
	local i = 0 -- 2112
	do -- 2112
		i = 0 -- 2113
		while i < #self.enemies do -- 2113
			do -- 2113
				local e = self.enemies[i + 1] -- 2114
				if not e.alive then -- 2115
					goto __continue271 -- 2116
				end -- 2116
				local d = math.abs(e.x - a.x) -- 2118
				if d < bestD then -- 2119
					bestD = d -- 2120
					best = e -- 2121
				end -- 2121
			end -- 2121
			::__continue271:: -- 2121
			i = i + 1 -- 2113
		end -- 2113
	end -- 2113
	return best -- 2124
end -- 2109
function Play.prototype.refreshCover(self, a, input) -- 2128
	if self.childMode then -- 2129
		self.coverNear = false -- 2130
		self.coverHug = false -- 2131
		self.coverEntity = "" -- 2132
		self.coverBlocking = false -- 2133
		a.covered = false -- 2134
		return -- 2135
	end -- 2135
	local b = self:coverAt(a) -- 2137
	self.coverNear = b ~= nil -- 2138
	a.covered = self.coverNear and input.cover.held -- 2139
	self.coverHug = a.covered -- 2140
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2141
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2142
		b, -- 2142
		a, -- 2142
		self:nearestEnemy(a) -- 2142
	) -- 2142
end -- 2128
function Play.prototype.cartHandleInReach(self, a) -- 2146
	if a == nil then -- 2146
		a = self.player -- 2146
	end -- 2146
	local c = self.room.cart -- 2147
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2148
		return false -- 2149
	end -- 2149
	local handleX = self.cartAxle + c.handleOffset -- 2151
	local ____table_childMode_99 -- 2152
	if self.childMode then -- 2152
		____table_childMode_99 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2153
	else -- 2153
		____table_childMode_99 = inReachDepth(a.depth, c.depth or 0) -- 2154
	end -- 2154
	local depthOk = ____table_childMode_99 -- 2152
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2155
end -- 2146
function Play.prototype.nearLowLedge(self, a, facing) -- 2160
	if facing == nil then -- 2160
		facing = a.facing -- 2160
	end -- 2160
	local reach = 26 -- 2161
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2162
	local x1 = x0 + reach -- 2163
	local i = 0 -- 2164
	do -- 2164
		i = 0 -- 2165
		while i < #self.boxes do -- 2165
			do -- 2165
				local b = self.boxes[i + 1] -- 2166
				if b.passable or b.broken or b.hidden or b.soft then -- 2167
					goto __continue280 -- 2167
				end -- 2167
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2168
					goto __continue280 -- 2169
				end -- 2169
				local rise = b.y1 - a.y -- 2171
				if rise > 0 and rise <= LEDGE_RISE then -- 2172
					return true -- 2173
				end -- 2173
			end -- 2173
			::__continue280:: -- 2173
			i = i + 1 -- 2165
		end -- 2165
	end -- 2165
	return false -- 2176
end -- 2160
function Play.prototype.stepPlayer(self, a, dt, input) -- 2179
	a.depthSpeed = 0 -- 2180
	if not a.alive then -- 2181
		return -- 2182
	end -- 2182
	local isChild = self.childMode -- 2184
	local lowArch = isChild and self:needsCrouch(a) -- 2186
	if self:storyLocked() then -- 2188
		a.vx = 0 -- 2189
		a.crouch = isChild and lowArch -- 2190
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2191
		self.coyoteT = 0 -- 2192
		self.jumpBufT = 0 -- 2193
		self.playerJumped = false -- 2194
		self.jumpCutActive = false -- 2195
		self:fallY(a, dt) -- 2196
		return -- 2197
	end -- 2197
	if not isChild and self.escort.state == "calming" then -- 2200
		a.crouch = false -- 2201
		a.h = SOLDIER_H -- 2202
		a.vx = 0 -- 2203
		self.coyoteT = 0 -- 2204
		self.jumpBufT = 0 -- 2205
		self.playerJumped = false -- 2206
		self.jumpCutActive = false -- 2207
		self:fallY(a, dt) -- 2208
		return -- 2209
	end -- 2209
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2211
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2212
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2213
	local nearCover = not isChild and self:nearCover(a) -- 2214
	a.covered = nearCover and input.cover.held -- 2215
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2217
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2218
	if a.onGround then -- 2221
		self.coyoteT = 0.09 -- 2222
		self.playerJumped = false -- 2223
		self.jumpCutActive = false -- 2224
	else -- 2224
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2226
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2227
			self.jumpCutActive = true -- 2228
		end -- 2228
	end -- 2228
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2231
		self.jumpBufT = 0 -- 2232
	elseif input.jump.pressed then -- 2233
		self.jumpBufT = 0.1 -- 2234
		self.bufferedJumpReleased = input.jump.released -- 2235
	else -- 2235
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2237
		if self.jumpBufT > 0 and input.jump.released then -- 2238
			self.bufferedJumpReleased = true -- 2238
		end -- 2238
	end -- 2238
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2243
		a.rollT = 0 -- 2243
	end -- 2243
	if a.rollT > 0 then -- 2244
		if a.rollT <= 0.075 then -- 2245
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2246
				a.rollT = 0 -- 2247
				self.jumpBufT = 0 -- 2248
				self:shoot(a) -- 2249
				return -- 2250
			end -- 2250
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2252
				a.rollT = 0 -- 2253
				a.vy = SOLDIER_JUMP -- 2254
				a.onGround = false -- 2255
				self.coyoteT = 0 -- 2256
				self.jumpBufT = 0 -- 2257
				self.playerJumped = true -- 2258
				self.jumpCutActive = self.bufferedJumpReleased -- 2259
				self:flashSet("翻上去", 0.3) -- 2260
				return -- 2261
			end -- 2261
		end -- 2261
		local rollStep = math.min(dt, a.rollT) -- 2264
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2265
		local curveMul = 1.28 - 0.56 * progress -- 2266
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2267
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2268
		a.vx = a.facing * rollSpd * curveMul -- 2269
		self:slideX(a, a.vx * rollStep) -- 2270
		self:fallY(a, dt, true) -- 2271
		if a.rollT <= 0 then -- 2272
			self:flashSet("翻滚结束", 0.5) -- 2273
		end -- 2273
		return -- 2275
	end -- 2275
	if not isChild and self.jumpBufT > 0 then -- 2278
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2279
		local vault = self:nearLowLedge(a, facing) -- 2280
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2281
		if canVault then -- 2282
			a.facing = facing -- 2283
			self.jumpBufT = 0 -- 2284
			a.vy = SOLDIER_JUMP -- 2285
			a.onGround = false -- 2286
			self.coyoteT = 0 -- 2287
			self.playerJumped = true -- 2288
			self.jumpCutActive = self.bufferedJumpReleased -- 2289
			self:flashSet("翻上去", 0.3) -- 2290
			return -- 2291
		end -- 2291
		if a.onGround then -- 2293
			a.facing = facing -- 2294
			self.jumpBufT = 0 -- 2295
			a.rollT = ROLL_TIME -- 2296
			self:flashSet("翻滚", 0.3) -- 2297
			return -- 2298
		end -- 2298
	end -- 2298
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2302
	if isChild then -- 2303
		if input.cover.held then -- 2304
			speed = CHILD_SLOW -- 2305
		end -- 2305
		if a.crouch then -- 2307
			speed = CHILD_SLOW -- 2308
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2309
			speed = CHILD_SPEED * 1.22 -- 2312
		end -- 2312
	else -- 2312
		if self:isEscortRoom() then -- 2315
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2316
		end -- 2316
		if a.covered then -- 2318
			speed = speed * 0.45 -- 2319
		end -- 2319
	end -- 2319
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2324
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2325
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2327
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2328
	if dir ~= 0 then -- 2329
		a.facing = dir > 0 and 1 or -1 -- 2330
	end -- 2330
	local targetVx = dir * speed * diagonal -- 2333
	if handsBusy then -- 2334
		a.vx = 0 -- 2335
	elseif dir ~= 0 then -- 2336
		local reversing = a.vx * targetVx < -1 -- 2337
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2338
		local maxStep = speed / rampTime * dt -- 2339
		local diffVx = targetVx - a.vx -- 2340
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2341
	else -- 2341
		local stopTime = a.onGround and 0.04 or 0.08 -- 2343
		local maxDecel = speed / stopTime * dt -- 2344
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2345
	end -- 2345
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2349
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2350
		a.vy = CHILD_JUMP -- 2351
		a.onGround = false -- 2352
		self.coyoteT = 0 -- 2353
		self.jumpBufT = 0 -- 2354
		self.playerJumped = true -- 2355
		self.jumpCutActive = self.bufferedJumpReleased -- 2356
		self:flashSet("跳", 0.25) -- 2357
	end -- 2357
	local previousDepth = a.depth -- 2361
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2362
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2363
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2364
	self:slideX(a, a.vx * dt) -- 2365
	self:fallY(a, dt, true) -- 2366
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2369
		self:shoot(a) -- 2370
	end -- 2370
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2373
	local ____temp_102 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2374
	if ____temp_102 then -- 2374
		local ____opt_100 = self.room.campaign -- 2375
		____temp_102 = (____opt_100 and ____opt_100.reloadPuzzle) == true -- 2374
	end -- 2374
	if ____temp_102 and wantManualReload then -- 2374
		input.uiRightPressed = false -- 2376
		self:beginReload() -- 2377
	end -- 2377
end -- 2179
function Play.prototype.stepPartner(self, p, dt) -- 2382
	local a = self.partner -- 2383
	if not a.alive then -- 2384
		return -- 2385
	end -- 2385
	a.crouch = false -- 2387
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2388
	a.vx = 0 -- 2389
	a.depthSpeed = 0 -- 2390
	self:fallY(a, dt) -- 2391
end -- 2382
function Play.prototype.stepEscort(self, dt, input) -- 2398
	local a = self.partner -- 2399
	a.depthSpeed = 0 -- 2400
	if not a.alive then -- 2401
		return -- 2402
	end -- 2402
	if self.room.key == "gatepath" then -- 2404
		if self.carryOn then -- 2406
			return -- 2407
		end -- 2407
		local p = self.player -- 2410
		a.depth = p.depth -- 2411
		a.facing = p.facing -- 2412
		a.crouch = false -- 2413
		a.h = CHILD_H -- 2414
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2415
		a.y = p.y -- 2416
		a.vy = 0 -- 2417
		a.vx = p.vx -- 2418
		a.onGround = p.onGround -- 2419
		return -- 2420
	end -- 2420
	if not self:escortOn() then -- 2422
		a.vx = 0 -- 2423
		self:fallY(a, dt) -- 2424
		return -- 2425
	end -- 2425
	local p = self.player -- 2427
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2428
	local hadKnock1 = self.escort.knock1 -- 2429
	local hadKnock2 = self.escort.knock2 -- 2430
	self.calmConsumed = self.escort:update( -- 2431
		input, -- 2431
		p.x, -- 2431
		p.facing, -- 2431
		a.x, -- 2431
		dist -- 2431
	) -- 2431
	if not hadKnock1 and self.escort.knock1 then -- 2433
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2434
	end -- 2434
	if not hadKnock2 and self.escort.knock2 then -- 2436
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2437
	end -- 2437
	a.crouch = self.escort.crouchPose -- 2439
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2440
	if not self.escort.stopped then -- 2441
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2442
		local previousDepth = a.depth -- 2443
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2444
		local distance = math.max( -- 2445
			-travel, -- 2445
			math.min(travel, targetDepth - previousDepth) -- 2445
		) -- 2445
		self:slideDepth(a, distance) -- 2446
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2447
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2448
			a.vy = CHILD_JUMP -- 2449
			a.onGround = false -- 2450
		end -- 2450
	end -- 2450
	local dir = self.escort:moveDir(a.x) -- 2453
	a.vx = dir * CHILD_SPEED -- 2454
	if dir ~= 0 then -- 2455
		a.facing = dir -- 2456
		local before = a.x -- 2457
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2458
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2460
			a.vy = CHILD_JUMP -- 2461
			a.onGround = false -- 2462
		end -- 2462
	end -- 2462
	self:fallY(a, dt) -- 2465
end -- 2398
function Play.prototype.escortOn(self) -- 2469
	if self.room.key == "checkpoint" then -- 2470
		return true -- 2471
	end -- 2471
	if self.room.key == "gatepath" then -- 2473
		return true -- 2474
	end -- 2474
	if self.room.key == "prologue" then -- 2476
		return self.phase == "prologue-follow" -- 2477
	end -- 2477
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2479
		return true -- 2481
	end -- 2481
	return self.room.key == "street" -- 2483
end -- 2469
function Play.prototype.storyLocked(self) -- 2487
	if self.caughtT > 0 then -- 2488
		return true -- 2489
	end -- 2489
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2491
		return true -- 2493
	end -- 2493
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2495
		return true -- 2496
	end -- 2496
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2498
		return true -- 2499
	end -- 2499
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2501
		return true -- 2502
	end -- 2502
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2504
		return true -- 2505
	end -- 2505
	if self.craftBench.active then -- 2508
		return true -- 2509
	end -- 2509
	return false -- 2511
end -- 2487
function Play.prototype.swapToChild(self, x) -- 2515
	local tmp = self.player -- 2516
	self.player = self.partner -- 2517
	self.partner = tmp -- 2518
	self.childMode = true -- 2519
	self.player.alive = true -- 2520
	self.player.x = self.ox + x -- 2521
	self.player.y = 0 -- 2522
	self.player.depth = 0 -- 2523
	self.player.depthSpeed = 0 -- 2524
	self.player.vy = 0 -- 2525
	self.player.vx = 0 -- 2526
	self.player.onGround = true -- 2527
	self.player.crouch = false -- 2528
	self.player.h = CHILD_H -- 2529
	self.player.facing = 1 -- 2530
	self.player.rollT = 0 -- 2531
	self.coyoteT = 0 -- 2532
	self.jumpBufT = 0 -- 2533
	self.playerJumped = false -- 2534
	self.jumpCutActive = false -- 2535
	self.partner.alive = true -- 2536
	self.cam.x = self.player.x -- 2537
end -- 2515
function Play.prototype.swapToSoldier(self, x, childX) -- 2541
	local tmp = self.player -- 2542
	self.player = self.partner -- 2543
	self.partner = tmp -- 2544
	self.childMode = false -- 2545
	self.player.alive = true -- 2546
	self.player.x = self.ox + x -- 2547
	self.player.y = 0 -- 2548
	self.player.depth = 0 -- 2549
	self.player.depthSpeed = 0 -- 2550
	self.player.vy = 0 -- 2551
	self.player.vx = 0 -- 2552
	self.player.onGround = true -- 2553
	self.player.crouch = false -- 2554
	self.player.h = SOLDIER_H -- 2555
	self.player.facing = 1 -- 2556
	self.player.rollT = 0 -- 2557
	self.coyoteT = 0 -- 2558
	self.jumpBufT = 0 -- 2559
	self.playerJumped = false -- 2560
	self.jumpCutActive = false -- 2561
	self.partner.alive = true -- 2562
	self.partner.x = self.ox + childX -- 2563
	self.partner.y = 0 -- 2564
	self.partner.depth = 0 -- 2565
	self.partner.depthSpeed = 0 -- 2566
	self.partner.vx = 0 -- 2567
	self.partner.vy = 0 -- 2568
	self.partner.onGround = true -- 2569
	self.partner.crouch = true -- 2570
	self.partner.h = CHILD_CROUCH_H -- 2571
	self.cam.x = self.player.x -- 2572
end -- 2541
function Play.prototype.stepStory(self, dt, input) -- 2576
	if self.room.key == "prologue" then -- 2577
		self:stepPrologue(dt, input) -- 2578
	elseif self.room.key == "street" then -- 2579
		self:stepStreet(dt, input) -- 2580
	elseif self.room.key == "gate" then -- 2581
		self:stepGate(dt, input) -- 2582
	elseif self.room.key == "gatepath" then -- 2583
		self:stepGatePath() -- 2584
	elseif self.room.key == "tower" then -- 2585
		self:stepTower(dt, input) -- 2586
	elseif self.room.key == "museum" then -- 2587
		self:stepMuseum(dt, input) -- 2588
	end -- 2588
end -- 2576
function Play.prototype.canPersistProgress(self) -- 2594
	return not self.isCampaign and self.run.source == "official" -- 2595
end -- 2594
function Play.prototype.wellWindow(self) -- 2599
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2600
end -- 2599
function Play.prototype.nearWell(self) -- 2605
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2606
end -- 2605
function Play.prototype.pickWell(self) -- 2614
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2615
		return false -- 2616
	end -- 2616
	self.phase = "prologue-well" -- 2618
	self.phaseTick = 0 -- 2619
	self.wellOpen = false -- 2620
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2621
	self:log("旧井拾取") -- 2622
	return true -- 2623
end -- 2614
function Play.prototype.stepPrologue(self, dt, input) -- 2626
	local child = self.partner -- 2627
	if self.museumReturn then -- 2628
		self.museumReturn = false -- 2630
		self.phase = "prologue-wait" -- 2631
		self.phaseTick = 0 -- 2632
		self.player.x = self.ox + 260 -- 2633
		self.player.y = 0 -- 2634
		self.player.depth = 0 -- 2635
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2636
	end -- 2636
	if self.phase == "prologue-wake" then -- 2639
		self.introTick = self.introTick + 1 -- 2640
		if self.introTick == 60 then -- 2641
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2642
		end -- 2642
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2644
			self.phase = "prologue-shadow" -- 2645
			self.introTick = 0 -- 2646
			self:flashSet("门缝里两道影子", 1.2) -- 2647
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2648
		end -- 2648
		return -- 2650
	end -- 2650
	if self.phase == "prologue-shadow" then -- 2652
		self.introTick = self.introTick + 1 -- 2653
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2654
			self.phase = "prologue-escape" -- 2656
			self.introTick = 0 -- 2657
			self.escapeRemaining = self.escapeDuration -- 2658
			self.escapeRetryCount = 0 -- 2659
			self:swapToChild(100) -- 2660
			self:flashSet( -- 2661
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2661
				1.6 -- 2661
			) -- 2661
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2662
		end -- 2662
		return -- 2666
	end -- 2666
	if self.phase == "prologue-escape" then -- 2668
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2669
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2670
			self.phase = "prologue-hide" -- 2672
			self.introTick = 0 -- 2673
			self.player.vx = 0 -- 2674
			self.player.crouch = true -- 2675
			self.player.h = CHILD_CROUCH_H -- 2676
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2677
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2678
			return -- 2682
		end -- 2682
		if self.escapeRemaining <= 0 then -- 2684
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2686
			self.player.x = self.ox + 100 -- 2687
			self.player.y = 0 -- 2688
			self.player.depth = 0 -- 2689
			self.player.vx = 0 -- 2690
			self.player.vy = 0 -- 2691
			self.escapeRemaining = self.escapeDuration -- 2692
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2693
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2694
			return -- 2695
		end -- 2695
		return -- 2697
	end -- 2697
	if self.phase == "prologue-hide" then -- 2699
		self.introTick = self.introTick + 1 -- 2700
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2701
			self.phase = "prologue-wait" -- 2703
			self.phaseTick = 0 -- 2704
			self.introTick = 0 -- 2705
			self:swapToSoldier(260, 300) -- 2706
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2707
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2708
		end -- 2708
		return -- 2710
	end -- 2710
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2713
	if self.phase == "prologue-wait" then -- 2714
		child.crouch = true -- 2715
		child.h = CHILD_CROUCH_H -- 2716
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2717
			self:pickWell() -- 2718
			return -- 2719
		end -- 2719
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2722
			self.archive.museumPhase = "well_reflect" -- 2724
			self.archiveDirty = true -- 2725
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2726
			return -- 2727
		end -- 2727
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2729
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2731
		if near and input.interact.pressed then -- 2732
			self.phase = "prologue-give" -- 2733
			self.phaseTick = 0 -- 2734
			self:flashSet("递出针套", 1) -- 2735
		end -- 2735
		return -- 2737
	end -- 2737
	if self.phase == "prologue-well" then -- 2739
		self.phaseTick = self.phaseTick + 1 -- 2741
		if self.phaseTick == 12 then -- 2742
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2743
		elseif self.phaseTick >= 30 then -- 2744
			self.phase = "prologue-wait" -- 2745
			self.phaseTick = 0 -- 2746
			self.wellTaken = true -- 2747
			self.wellOpen = false -- 2748
			self.run.archive.artifactOwned = true -- 2749
			self.archiveDirty = true -- 2750
			self:emit("artifactFound", { -- 2751
				x = self.ox + self.wellX, -- 2752
				y = 0, -- 2752
				room = "prologue", -- 2752
				once = true, -- 2752
				source = self.run.source -- 2753
			}) -- 2753
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2755
			self:log("井底取到时间穿梭器") -- 2756
		end -- 2756
		return -- 2758
	end -- 2758
	if self.phase == "prologue-give" then -- 2760
		self.phaseTick = self.phaseTick + 1 -- 2761
		if self.phaseTick == 36 then -- 2762
			self:flashSet("针套递过去", 0.9) -- 2763
		elseif self.phaseTick == 108 then -- 2764
			self:flashSet("纸条塞进针套", 1) -- 2765
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2766
			self.phase = "prologue-follow" -- 2767
			self.phaseTick = 0 -- 2768
			child.crouch = false -- 2769
			child.h = CHILD_H -- 2770
			self:flashSet("她跟上了", 1.2) -- 2771
		end -- 2771
		return -- 2773
	end -- 2773
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2776
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2777
		self:requestRoom(next, "序章跟到门口") -- 2778
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2779
	end -- 2779
end -- 2626
function Play.prototype.stepStreet(self, dt, input) -- 2784
	local p = self.player -- 2785
	local c = self.partner -- 2786
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2787
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2788
		self:requestRoom(next, "两人都到街尾") -- 2789
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2790
	end -- 2790
end -- 2784
function Play.prototype.spawnGateWave(self) -- 2794
	local ____self_103, ____gateSpawned_104 = self, "gateSpawned" -- 2795
	local ____self_gateSpawned_105 = ____self_103[____gateSpawned_104] -- 2795
	____self_103[____gateSpawned_104] = ____self_gateSpawned_105 + 1 -- 2795
	local idx = ____self_gateSpawned_105 -- 2795
	local enemy = { -- 2796
		x = self.ox + 620 + idx * 62, -- 2797
		y = 0, -- 2797
		w = 26, -- 2797
		h = 84, -- 2797
		alive = true, -- 2798
		hitT = 0, -- 2798
		warnT = 0, -- 2798
		fireCd = 90 + idx * 45 -- 2798
	} -- 2798
	local ____self_enemies_106 = self.enemies -- 2800
	____self_enemies_106[#____self_enemies_106 + 1] = enemy -- 2800
	return enemy -- 2801
end -- 2794
function Play.prototype.restoreGateSession(self, s) -- 2805
	local ____opt_107 = self.room.story -- 2806
	local g = ____opt_107 and ____opt_107.gate -- 2806
	if g == nil then -- 2807
		return -- 2807
	end -- 2807
	self.gateFailCount = s.gateFailCount or 0 -- 2808
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2809
		return -- 2809
	end -- 2809
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2810
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2811
	self.gateRestartArmed = not self.gateNeedConfirm -- 2812
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2813
		return -- 2813
	end -- 2813
	self.partner.x = g.waitX -- 2814
	if s.phase ~= "gate-hold" then -- 2815
		return -- 2815
	end -- 2815
	self.phase = "gate-hold" -- 2816
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2817
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2818
		local ____opt_109 = s.gateEnemies -- 2819
		local saved = ____opt_109 and ____opt_109[self.gateSpawned + 1] -- 2819
		local enemy = self:spawnGateWave() -- 2820
		if saved ~= nil then -- 2822
			enemy.x = math.max( -- 2823
				self.room.minX, -- 2823
				math.min(self.room.maxX, saved.x) -- 2823
			) -- 2823
			enemy.alive = saved.alive -- 2824
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2825
			enemy.fireCd = saved.fireCd -- 2826
		end -- 2826
	end -- 2826
end -- 2805
function Play.prototype.stepGate(self, dt, input) -- 2832
	local ____temp_111 -- 2833
	if self.room.story == nil then -- 2833
		____temp_111 = nil -- 2833
	else -- 2833
		____temp_111 = self.room.story.gate -- 2833
	end -- 2833
	local g = ____temp_111 -- 2833
	if g == nil then -- 2834
		return -- 2835
	end -- 2835
	local p = self.player -- 2837
	if self.phase == "gate-idle" then -- 2838
		local a = self.partner -- 2840
		local gap = g.waitX - a.x -- 2841
		if math.abs(gap) > 3 then -- 2842
			a.facing = gap > 0 and 1 or -1 -- 2843
			a.vx = a.facing * CHILD_SPEED -- 2844
			local beforeX = a.x -- 2845
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2846
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2847
				a.vy = CHILD_JUMP -- 2848
				a.onGround = false -- 2849
			end -- 2849
			self:fallY(a, dt) -- 2851
		else -- 2851
			a.vx = 0 -- 2853
			a.x = g.waitX -- 2854
		end -- 2854
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2857
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2858
		if self.gateNeedConfirm then -- 2859
			if not input.interact.held then -- 2862
				self.gateRestartArmed = true -- 2863
			end -- 2863
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2865
				self.gateNeedConfirm = false -- 2866
				self.gateRestartArmed = true -- 2867
				self.phase = "gate-hold" -- 2868
				self.gateTick = 0 -- 2869
				self.gateSpawned = 0 -- 2870
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2871
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2872
			end -- 2872
			return -- 2874
		end -- 2874
		if atWinch and atWait then -- 2876
			self.phase = "gate-hold" -- 2877
			self.gateTick = 0 -- 2878
			self.gateSpawned = 0 -- 2879
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2880
		end -- 2880
		return -- 2882
	end -- 2882
	if self.phase == "gate-hold" then -- 2884
		self.gateTick = self.gateTick + 1 -- 2885
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2887
			local idx = self.gateSpawned -- 2888
			self:spawnGateWave() -- 2889
			self:flashSet( -- 2890
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2890
				0.9 -- 2890
			) -- 2890
		end -- 2890
		if self.gateTick == 900 then -- 2892
			self:flashSet("棚布落下", 1) -- 2893
		elseif self.gateTick == 2100 then -- 2894
			self:flashSet("门底透进冷光了", 1) -- 2895
		end -- 2895
		if self.gateTick >= g.holdTicks then -- 2897
			self:captureGateBlood() -- 2900
			self.phase = "gate-send" -- 2901
			self.phaseTick = 0 -- 2902
			self.enemies = {} -- 2904
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2905
		end -- 2905
		return -- 2907
	end -- 2907
	if self.phase == "gate-send" then -- 2909
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2910
		if near and input.interact.pressed then -- 2911
			self:commitRoute() -- 2914
			self:swapToChild(g.doorX + 30) -- 2915
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2916
			self.phaseTick = 0 -- 2917
			self.countTick = 0 -- 2918
			self.countArmed = false -- 2920
			self.countPrevMove = input.moveX -- 2921
			self:flashSet("门开了 · 送她出去", 1.8) -- 2922
		end -- 2922
		return -- 2924
	end -- 2924
	if self.phase == "gate-farewell" then -- 2926
		self.phaseTick = self.phaseTick + 1 -- 2927
		self.countPrevMove = input.moveX -- 2928
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2929
			self.phase = "gate-count" -- 2930
			self.phaseTick = 0 -- 2931
			self.countTick = 0 -- 2932
			self.countArmed = false -- 2933
		end -- 2933
		return -- 2935
	end -- 2935
	if self.phase == "gate-count" then -- 2937
		self.countTick = self.countTick + 1 -- 2938
		if self.countTick == 360 then -- 2939
			self:flashSet("门关上", 0.9) -- 2940
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2941
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2942
			if self.storyRoute == "soldier" then -- 2946
				self.phase = "gate-wait" -- 2948
				self.phaseTick = 0 -- 2949
				self.knocks = 1 -- 2950
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2951
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2953
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2954
			else -- 2954
				self:flashSet("数到二十", 2.2) -- 2956
			end -- 2956
		end -- 2956
		local prevMove = self.countPrevMove -- 2961
		self.countPrevMove = input.moveX -- 2962
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2963
			if prevMove <= 0 and input.moveX > 0 then -- 2964
				self.countArmed = true -- 2965
			end -- 2965
			if self.countArmed and input.moveX > 0 then -- 2967
				self.phase = "gate-walk" -- 2968
				self.phaseTick = 0 -- 2969
				self:flashSet("她迈出第一步", 1.4) -- 2970
				self:emit("storyExit", { -- 2971
					route = "child", -- 2971
					via = "walk", -- 2971
					countTick = self.countTick, -- 2971
					hp = self.hp, -- 2971
					maxHp = self.maxHp -- 2971
				}) -- 2971
			end -- 2971
		end -- 2971
		return -- 2974
	end -- 2974
	if self.phase == "gate-wait" then -- 2976
		self.phaseTick = self.phaseTick + 1 -- 2978
		if self.phaseTick == 12 then -- 2979
			self.knocks = 2 -- 2980
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2981
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2982
		end -- 2982
		local held = input.interact.held or self.intentGateReunionHold -- 2984
		if not held then -- 2985
			if self.handTicks > 0 then -- 2986
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2987
			end -- 2987
			self.handTicks = 0 -- 2989
			self.handArmed = true -- 2990
			return -- 2991
		end -- 2991
		if self.handArmed then -- 2993
			self.handTicks = self.handTicks + 1 -- 2994
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2995
				self.intentGateReunionHold = false -- 2996
				self.phase = "gate-hand" -- 2997
				self.phaseTick = 0 -- 2998
				self.handDone = true -- 2999
				self.tied = true -- 3000
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3001
				if not self.lineSaid then -- 3002
					self.lineSaid = true -- 3003
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3004
				end -- 3004
				self:flashSet("我们走吧。", 3) -- 3006
			end -- 3006
		end -- 3006
		return -- 3009
	end -- 3009
	if self.phase == "gate-hand" then -- 3011
		self.phaseTick = self.phaseTick + 1 -- 3013
		if self.phaseTick == 30 then -- 3014
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3015
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3016
			self:emit("storyExit", { -- 3017
				route = "soldier", -- 3017
				via = "hand", -- 3017
				handTicks = self.handTicks, -- 3017
				hp = self.hp, -- 3017
				maxHp = self.maxHp -- 3017
			}) -- 3017
			self:requestRoom("gatepath", "牵手同行") -- 3018
		end -- 3018
		return -- 3020
	end -- 3020
	if self.phase == "gate-walk" then -- 3023
		if self.player.x >= g.exitX then -- 3024
			self:requestRoom("outside", "走出城门") -- 3025
			self:flashSet("出城门 · 城外", 1.4) -- 3026
		end -- 3026
	end -- 3026
end -- 2832
function Play.prototype.captureGateBlood(self) -- 3035
	self.hpAtGate = self.hp -- 3036
	self.maxHpAtGate = self.maxHp -- 3037
end -- 3035
function Play.prototype.commitRoute(self) -- 3044
	if self.storySettled then -- 3045
		return -- 3046
	end -- 3046
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3048
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3049
	self.hpAtGate = hp -- 3050
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3051
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3052
	self.storySettled = true -- 3053
	self.sessionDirty = true -- 3054
	self:emit("storyRouteLocked", { -- 3055
		route = self.storyRoute, -- 3056
		hp = self.hp, -- 3056
		maxHp = self.maxHp, -- 3056
		hpAtGate = self.hpAtGate, -- 3057
		maxHpAtGate = self.maxHpAtGate -- 3057
	}) -- 3057
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3059
end -- 3044
function Play.prototype.syncStory(self) -- 3063
	local s = self.run.story -- 3064
	if s == nil then -- 3065
		return -- 3066
	end -- 3066
	s.hp = self.hp -- 3068
	s.maxHp = self.maxHp -- 3069
	s.route = self.storyRoute -- 3070
	s.settled = self.storySettled -- 3071
	s.hpAtGate = self.hpAtGate -- 3072
	s.maxHpAtGate = self.maxHpAtGate -- 3073
	s.handDone = self.handDone -- 3074
	s.lineSaid = self.lineSaid -- 3075
	s.tied = self.tied -- 3076
	s.carry = self.carryOn -- 3077
	s.museumReturn = self.museumReturn -- 3078
	s.escortDone = self.escortDone -- 3079
	s.craftedWeapon = self.run.story.craftedWeapon -- 3080
	s.equippedWeapon = self.equippedWeapon -- 3081
	s.ending = self.run.story.ending -- 3082
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3083
		s.phase = self.phase -- 3084
		s.phaseTick = self.phaseTick -- 3085
	end -- 3085
	if self.room.key == "gate" then -- 3087
		s.countTick = self.countTick -- 3088
		s.handTicks = self.handTicks -- 3089
	end -- 3089
	if self.room.key == "prologue" then -- 3091
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3093
			s.phase = self.phase -- 3094
			s.phaseTick = self.phaseTick -- 3095
		end -- 3095
	end -- 3095
	if self.room.key == "tower" then -- 3098
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3100
			s.phase = self.phase -- 3101
			s.phaseTick = self.phaseTick -- 3102
		end -- 3102
	end -- 3102
end -- 3063
function Play.prototype.stepGatePath(self) -- 3108
	local ____temp_112 -- 3109
	if self.room.story == nil then -- 3109
		____temp_112 = nil -- 3109
	else -- 3109
		____temp_112 = self.room.story.gatepath -- 3109
	end -- 3109
	local gp = ____temp_112 -- 3109
	if self.phase == "gatepath-start" then -- 3110
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3111
			self.carryOn = true -- 3112
			self.phase = "gatepath-carry" -- 3113
			self.phaseTick = 0 -- 3114
			self.pathDone = true -- 3115
			self.escortDone = false -- 3116
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3117
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3118
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3119
		end -- 3119
		return -- 3121
	end -- 3121
	if self.phase == "gatepath-carry" then -- 3123
		self.phaseTick = self.phaseTick + 1 -- 3124
		if self.phaseTick == 20 then -- 3125
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3126
		end -- 3126
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3128
			self:requestRoom(gp.next, "背负进首战") -- 3129
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3130
		end -- 3130
	end -- 3130
end -- 3108
function Play.prototype.carryPose(self) -- 3139
	local p = self.player -- 3140
	local a = self.partner -- 3141
	a.alive = true -- 3142
	a.x = p.x - p.facing * 12 -- 3143
	a.y = p.y + 26 -- 3144
	a.depth = p.depth -- 3145
	a.vx = p.vx -- 3146
	a.vy = 0 -- 3147
	a.onGround = true -- 3148
	a.crouch = false -- 3149
	a.h = CHILD_CROUCH_H -- 3150
	a.facing = p.facing -- 3151
end -- 3139
function Play.prototype.stepMuseum(self, dt, input) -- 3159
	self.partner.alive = false -- 3160
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3161
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3164
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3165
	local intentTarget = self.pendingMuseumIntentTarget -- 3166
	self.pendingMuseumIntentTarget = "" -- 3167
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3168
	if self.phase == "museum-cabinet" then -- 3169
		if atCase and interactHit or intentTarget == "cabinet" then -- 3170
			self.phase = "museum-hall" -- 3171
			self.phaseTick = 0 -- 3172
			if self:canPersistProgress() then -- 3173
				self.archive.museumPhase = "hall_walk" -- 3174
				self.archiveDirty = true -- 3175
			end -- 3175
			self:emit( -- 3177
				"museumStep", -- 3177
				{ -- 3177
					step = "cabinet", -- 3177
					x = self.ox + mu.cabinetX, -- 3177
					persisted = self:canPersistProgress() -- 3177
				} -- 3177
			) -- 3177
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3178
		end -- 3178
		return -- 3180
	end -- 3180
	if self.phase == "museum-hall" then -- 3182
		if intentTarget == "lamp_direct" and nearLamp then -- 3183
			self:emit( -- 3184
				"museumStep", -- 3184
				{ -- 3184
					step = "hall", -- 3184
					x = self.ox + mu.hallX, -- 3184
					persisted = self:canPersistProgress() -- 3184
				} -- 3184
			) -- 3184
			self.phase = "museum-return" -- 3185
			self.phaseTick = 0 -- 3186
			if self:canPersistProgress() then -- 3187
				self.archive.museumPhase = "return_cabinet" -- 3188
				self.archiveDirty = true -- 3189
			end -- 3189
			self:emit( -- 3191
				"museumStep", -- 3191
				{ -- 3191
					step = "lamp", -- 3191
					x = self.ox + mu.lampX, -- 3191
					persisted = self:canPersistProgress() -- 3191
				} -- 3191
			) -- 3191
			self:flashSet("灯 · 转向西窗", 1.8) -- 3192
			return -- 3193
		end -- 3193
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3195
			self.phase = "museum-lamp" -- 3196
			self.phaseTick = 0 -- 3197
			if self:canPersistProgress() then -- 3198
				self.archive.museumPhase = "lamp_turn" -- 3199
				self.archiveDirty = true -- 3200
			end -- 3200
			self:emit( -- 3202
				"museumStep", -- 3202
				{ -- 3202
					step = "hall", -- 3202
					x = self.ox + mu.hallX, -- 3202
					persisted = self:canPersistProgress() -- 3202
				} -- 3202
			) -- 3202
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3203
		end -- 3203
		return -- 3205
	end -- 3205
	if self.phase == "museum-lamp" then -- 3207
		if nearLamp and interactHit then -- 3208
			self.phase = "museum-return" -- 3209
			self.phaseTick = 0 -- 3210
			if self:canPersistProgress() then -- 3211
				self.archive.museumPhase = "return_cabinet" -- 3212
				self.archiveDirty = true -- 3213
			end -- 3213
			self:emit( -- 3215
				"museumStep", -- 3215
				{ -- 3215
					step = "lamp", -- 3215
					x = self.ox + mu.lampX, -- 3215
					persisted = self:canPersistProgress() -- 3215
				} -- 3215
			) -- 3215
			self:flashSet("灯 · 转向西窗", 1.8) -- 3216
		end -- 3216
		return -- 3218
	end -- 3218
	if self.phase == "museum-return" then -- 3220
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3221
			self.phase = "museum-knock" -- 3222
			self.phaseTick = 0 -- 3223
			self:emit( -- 3224
				"museumStep", -- 3224
				{ -- 3224
					step = "knock", -- 3224
					count = 1, -- 3224
					x = self.ox + mu.cabinetX, -- 3224
					persisted = self:canPersistProgress() -- 3224
				} -- 3224
			) -- 3224
			self:flashSet("回柜边 · 第一下", 0.8) -- 3225
		end -- 3225
		return -- 3227
	end -- 3227
	if self.phase == "museum-knock" then -- 3229
		self.phaseTick = self.phaseTick + 1 -- 3230
		if self.phaseTick == 8 then -- 3231
			self:emit( -- 3232
				"museumStep", -- 3232
				{ -- 3232
					step = "knock", -- 3232
					count = 2, -- 3232
					x = self.ox + mu.cabinetX, -- 3232
					persisted = self:canPersistProgress() -- 3232
				} -- 3232
			) -- 3232
			self:flashSet("回柜边 · 第二下", 0.8) -- 3233
		elseif self.phaseTick >= 36 then -- 3234
			self.phase = "museum-done" -- 3235
			self.phaseTick = 0 -- 3236
			if self:canPersistProgress() then -- 3237
				self.archive.museumSeen = true -- 3238
				self.archive.museumPhase = "done" -- 3239
				self.archiveDirty = true -- 3240
			end -- 3240
			self:emit( -- 3242
				"museumDone", -- 3242
				{ -- 3242
					steps = 4, -- 3242
					museumSeen = self.archive.museumSeen, -- 3242
					persisted = self:canPersistProgress() -- 3242
				} -- 3242
			) -- 3242
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3243
			self:log("博物馆 · 回柜边") -- 3244
		end -- 3244
		return -- 3246
	end -- 3246
	if interactHit then -- 3248
		self.museumReturn = true -- 3249
		self:requestRoom("prologue", "回柜边") -- 3250
	end -- 3250
end -- 3159
function Play.prototype.openTowerDoor(self) -- 3254
	self.towerDoorOpen = true -- 3255
	do -- 3255
		local i = 0 -- 3256
		while i < #self.boxes do -- 3256
			if self.boxes[i + 1].id == "tower_door" then -- 3257
				self.boxes[i + 1].hidden = true -- 3258
			end -- 3258
			i = i + 1 -- 3256
		end -- 3256
	end -- 3256
	self.run.story.segments.tower_door = true -- 3261
end -- 3254
function Play.prototype.writeTowerNames(self) -- 3264
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3265
end -- 3264
function Play.prototype.stepTower(self, dt, input) -- 3268
	local ____temp_113 -- 3269
	if self.room.story == nil then -- 3269
		____temp_113 = nil -- 3269
	else -- 3269
		____temp_113 = self.room.story.tower -- 3269
	end -- 3269
	local t = ____temp_113 -- 3269
	if t == nil then -- 3270
		return -- 3271
	end -- 3271
	if self.storyRoute == "soldier" and self.partner.alive then -- 3274
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3275
		local gap = targetX - self.partner.x -- 3276
		if math.abs(gap) > 2 then -- 3277
			local dir = gap > 0 and 1 or -1 -- 3278
			local stepDist = math.min( -- 3279
				math.abs(gap), -- 3279
				SOLDIER_SPEED * dt -- 3279
			) -- 3279
			self.partner.facing = dir -- 3280
			self.partner.vx = dir * SOLDIER_SPEED -- 3281
			local ____self_partner_114, ____x_115 = self.partner, "x" -- 3282
			____self_partner_114[____x_115] = ____self_partner_114[____x_115] + dir * stepDist -- 3282
		else -- 3282
			self.partner.vx = 0 -- 3284
			self.partner.facing = 1 -- 3285
		end -- 3285
		local depthGap = self.player.depth - self.partner.depth -- 3287
		if math.abs(depthGap) > 2 then -- 3288
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3289
			self:slideDepth( -- 3290
				self.partner, -- 3290
				math.max( -- 3290
					-maxD, -- 3290
					math.min(maxD, depthGap) -- 3290
				) -- 3290
			) -- 3290
		end -- 3290
	end -- 3290
	if self.phase == "tower-wait" then -- 3293
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3294
		if near and input.interact.pressed then -- 3295
			self.phase = "tower-knock" -- 3296
			self.phaseTick = 0 -- 3297
			self.knocks = 1 -- 3298
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3299
			self:flashSet("叩两下 · 第一声", 0.6) -- 3300
		end -- 3300
		return -- 3302
	end -- 3302
	if self.phase == "tower-knock" then -- 3304
		self.phaseTick = self.phaseTick + 1 -- 3305
		if self.phaseTick == TOWER_REPLY_TICK then -- 3306
			self.knocks = 2 -- 3307
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3308
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3309
		elseif self.phaseTick >= t.knockTicks then -- 3310
			self:openTowerDoor() -- 3311
			self.phase = "tower-enter" -- 3312
			self.phaseTick = 0 -- 3313
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3314
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3315
		end -- 3315
		return -- 3317
	end -- 3317
	if self.phase == "tower-enter" then -- 3319
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3320
			self.phase = "tower-desk" -- 3321
			self.phaseTick = 0 -- 3322
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3323
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3324
		end -- 3324
		return -- 3326
	end -- 3326
	if self.phase == "tower-desk" then -- 3328
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3329
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3330
		if not near or not input.interact.held then -- 3331
			self.deskHold = 0 -- 3332
			return -- 3333
		end -- 3333
		self.deskHold = self.deskHold + 1 -- 3335
		if self.deskHold == 12 then -- 3336
			self:flashSet("针套 · 放在桌上", 1) -- 3337
		elseif self.deskHold == 24 then -- 3338
			self:flashSet("指南针 · 压住纸条", 1) -- 3339
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3340
			self.towerHanded = true -- 3341
			self.deskHold = 0 -- 3342
			self.run.story.segments.tower_handover = true -- 3343
			self.phase = "tower-given" -- 3344
			self.phaseTick = 0 -- 3345
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3346
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3351
		end -- 3351
		return -- 3353
	end -- 3353
	if self.phase == "tower-given" then -- 3355
		local soldier = self.storyRoute == "soldier" -- 3358
		self.phaseTick = self.phaseTick + 1 -- 3359
		if self.phaseTick == TOWER_NAME_TICK then -- 3360
			self:writeTowerNames() -- 3361
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3362
		elseif self.phaseTick == 120 then -- 3363
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3364
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3365
			self.phase = "tower-end" -- 3366
			self.phaseTick = 0 -- 3367
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3368
			if not self.run.finished then -- 3369
				self.run.finished = true -- 3370
				local ending = soldier and "reunion" or "lamp" -- 3371
				self.run.story.ending = ending -- 3372
				local ____soldier_116 -- 3375
				if soldier then -- 3375
					____soldier_116 = self.run.story.segments.escort5 == true -- 3376
				else -- 3376
					____soldier_116 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3377
				end -- 3377
				local played = ____soldier_116 -- 3375
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3378
				if official then -- 3380
					if soldier then -- 3381
						self.run.archive.soldierCleared = true -- 3382
					else -- 3382
						self.run.archive.childCleared = true -- 3384
					end -- 3384
					self.archiveDirty = true -- 3386
				end -- 3386
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3388
				self:emit("endingReached", { -- 3389
					route = soldier and "soldier" or "child", -- 3390
					ending = ending, -- 3391
					official = official, -- 3392
					source = self.run.source, -- 3393
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3394
					childCleared = self.run.archive.childCleared, -- 3395
					soldierCleared = self.run.archive.soldierCleared, -- 3396
					artifactOwned = self.run.archive.artifactOwned, -- 3397
					equipped = self.equippedWeapon -- 3398
				}) -- 3398
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3400
			end -- 3400
		end -- 3400
		return -- 3403
	end -- 3403
	self.phaseTick = self.phaseTick + 1 -- 3405
	local held = input.interact.held or input.retry.held -- 3406
	if self.towerEndMustRelease then -- 3407
		if not held then -- 3408
			self.towerEndMustRelease = false -- 3409
		end -- 3409
		return -- 3411
	end -- 3411
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3413
	if self.phaseTick < waitTicks then -- 3414
		if input.interact.pressed or input.retry.pressed then -- 3415
			self.towerEndMustRelease = held -- 3416
		end -- 3416
		return -- 3418
	end -- 3418
	if input.interact.pressed or input.retry.pressed then -- 3420
		self.restartStory = true -- 3422
		self:requestRoom("prologue", "片尾再玩") -- 3423
		self:flashSet("回到序章", 1.4) -- 3424
	end -- 3424
end -- 3268
function Play.prototype.stepChase(self, dt, input) -- 3429
	if self.caughtT > 0 then -- 3430
		self.caughtT = self.caughtT - dt -- 3431
		if self.caughtT <= 0 then -- 3432
			self:recoverFromCaught() -- 3433
		end -- 3433
		return -- 3435
	end -- 3435
	if self.room.key == "village" then -- 3437
		self:stepScavChase(dt) -- 3438
	elseif self.room.key == "forest" then -- 3439
		self:stepForestRoute() -- 3440
		self:stepDog(dt) -- 3441
		if self.player.x >= self.ox + 1450 then -- 3443
			self:requestRoom("tower", "到林缘北塔") -- 3444
			self:flashSet("林缘 · 北塔", 1.4) -- 3445
		end -- 3445
	end -- 3445
end -- 3429
function Play.prototype.isUnderVillageTable(self, p) -- 3451
	if p == nil then -- 3451
		p = self.player -- 3451
	end -- 3451
	local arch = self.room.arch -- 3452
	if self.room.key ~= "village" or arch.h <= 0 then -- 3453
		return false -- 3454
	end -- 3454
	local archDepth = arch.depth or self.room.depth -- 3456
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3457
end -- 3451
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3463
	local dx = targetX - x -- 3474
	local dz = targetDepth - depth -- 3475
	local dist = math.sqrt(dx * dx + dz * dz) -- 3476
	local maxStep = speed * dt -- 3477
	if dist <= 0.001 then -- 3478
		return {x = x, depth = depth, arrived = true} -- 3479
	end -- 3479
	local step = math.min(dist, maxStep) -- 3481
	local vx = dx / dist * step -- 3482
	local vz = dz / dist * step -- 3483
	local road = self.room.depth -- 3485
	local minD = road ~= nil and road.min + halfD or depth -- 3486
	local maxD = road ~= nil and road.max - halfD or depth -- 3487
	local nx = math.max( -- 3490
		self.room.minX + halfW, -- 3490
		math.min(self.room.maxX - halfW, x + vx) -- 3490
	) -- 3490
	local blocker -- 3491
	do -- 3491
		local i = 0 -- 3492
		while i < #self.boxes do -- 3492
			do -- 3492
				local b = self.boxes[i + 1] -- 3493
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3494
					goto __continue515 -- 3495
				end -- 3495
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3497
					goto __continue515 -- 3498
				end -- 3498
				if not overlapsDepth(depth, b.depth, halfD) then -- 3500
					goto __continue515 -- 3501
				end -- 3501
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3503
					if x <= b.x0 then -- 3504
						nx = b.x0 - halfW -- 3505
					elseif x >= b.x1 then -- 3506
						nx = b.x1 + halfW -- 3507
					else -- 3507
						nx = x -- 3509
					end -- 3509
					blocker = b -- 3511
				end -- 3511
			end -- 3511
			::__continue515:: -- 3511
			i = i + 1 -- 3492
		end -- 3492
	end -- 3492
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3515
		local frontLane = blocker.depth.min - halfD - 4 -- 3516
		local backLane = blocker.depth.max + halfD + 4 -- 3517
		local canFront = frontLane >= minD -- 3518
		local canBack = backLane <= maxD -- 3519
		if canFront or canBack then -- 3520
			local steerDepth = depth -- 3521
			if canFront and canBack then -- 3522
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3523
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3524
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3525
			else -- 3525
				steerDepth = canFront and frontLane or backLane -- 3527
			end -- 3527
			local sdz = steerDepth - depth -- 3529
			if math.abs(sdz) > 0.5 then -- 3530
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3531
					math.abs(sdz), -- 3531
					maxStep -- 3531
				) -- 3531
			end -- 3531
		end -- 3531
	end -- 3531
	local nd = math.max( -- 3536
		minD, -- 3536
		math.min(maxD, depth + vz) -- 3536
	) -- 3536
	do -- 3536
		local i = 0 -- 3537
		while i < #self.boxes do -- 3537
			do -- 3537
				local b = self.boxes[i + 1] -- 3538
				local fp = b.depth -- 3539
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3540
					goto __continue529 -- 3541
				end -- 3541
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3543
					goto __continue529 -- 3544
				end -- 3544
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3546
					goto __continue529 -- 3547
				end -- 3547
				local front = fp.min - halfD -- 3549
				local back = fp.max + halfD -- 3550
				if depth <= front and nd > front then -- 3551
					nd = front -- 3552
				elseif depth >= back and nd < back then -- 3553
					nd = back -- 3554
				end -- 3554
			end -- 3554
			::__continue529:: -- 3554
			i = i + 1 -- 3537
		end -- 3537
	end -- 3537
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3558
	return {x = nx, depth = nd, arrived = rem < 4} -- 3559
end -- 3463
function Play.prototype.stepScavChase(self, dt) -- 3563
	local s = self.room.scavenger -- 3564
	if s == nil then -- 3565
		return -- 3566
	end -- 3566
	local p = self.player -- 3568
	if self.passed and p.x > self.ox + 440 then -- 3570
		if self.scavChase then -- 3571
			self.scavChase = false -- 3572
			self.scavState = "back" -- 3573
			self.scavT = 0 -- 3574
		end -- 3574
		return -- 3576
	end -- 3576
	local dx = p.x - self.scavX -- 3578
	local dz = p.depth - self.scavDepth -- 3579
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3580
	local arch = self.room.arch -- 3581
	local archDepth = arch.depth or self.room.depth -- 3582
	local underTable = self:isUnderVillageTable(p) -- 3583
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3585
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3590
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3591
	local ____distracted_118 = distracted -- 3592
	if ____distracted_118 then -- 3592
		local ____temp_117 -- 3592
		if lookDir > 0 then -- 3592
			____temp_117 = p.x < self.scavX - 8 -- 3592
		else -- 3592
			____temp_117 = p.x > self.scavX + 8 -- 3592
		end -- 3592
		____distracted_118 = ____temp_117 -- 3592
	end -- 3592
	local behindBack = ____distracted_118 and dist2D > 28 -- 3592
	local hidden = underTable or behindTableOrShelf or behindBack -- 3593
	local sightRange = p.crouch and 175 or 260 -- 3594
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3595
	if not self.scavChase then -- 3596
		if visible then -- 3597
			self.scavSee = self.scavSee + 1 -- 3598
			if self.scavSee >= 24 then -- 3599
				self.scavChase = true -- 3600
				self.scavState = "chase" -- 3601
				self.scavTargetX = p.x -- 3602
				self.scavTargetDepth = p.depth -- 3603
				self:flashSet("他看见你了", 1.2) -- 3604
			end -- 3604
		else -- 3604
			self.scavSee = 0 -- 3607
		end -- 3607
		return -- 3609
	end -- 3609
	if underTable or behindTableOrShelf then -- 3612
		self.scavSee = 0 -- 3613
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3614
		self.scavT = self.scavT - 1 -- 3615
		if self.scavT <= 0 then -- 3616
			self.scavChase = false -- 3617
			self.scavState = "back" -- 3618
			self:flashSet("他失去了目标", 1) -- 3619
		end -- 3619
		return -- 3621
	end -- 3621
	self.scavTargetX = p.x -- 3624
	self.scavTargetDepth = p.depth -- 3625
	local moved = self:moveNpcOnPlane( -- 3626
		self.scavX, -- 3626
		self.scavDepth, -- 3626
		p.x, -- 3626
		p.depth, -- 3626
		96, -- 3626
		dt, -- 3626
		14, -- 3626
		9, -- 3626
		s.h -- 3626
	) -- 3626
	self.scavX = moved.x -- 3627
	self.scavDepth = moved.depth -- 3628
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 3629
		self:caught() -- 3630
		return -- 3631
	end -- 3631
end -- 3563
function Play.prototype.insideBurrow(self) -- 3635
	local p = self.player -- 3636
	local roof = FOREST_BURROW -- 3637
	local x = p.x - self.ox -- 3638
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3639
end -- 3635
function Play.prototype.stepDog(self, dt) -- 3645
	local ____temp_119 -- 3646
	if self.room.story == nil then -- 3646
		____temp_119 = nil -- 3646
	else -- 3646
		____temp_119 = self.room.story.dog -- 3646
	end -- 3646
	local dog = ____temp_119 -- 3646
	if dog == nil then -- 3647
		return -- 3648
	end -- 3648
	local p = self.player -- 3650
	local ox = self.ox -- 3651
	local ddx = p.x - self.dogX -- 3652
	local ddz = p.depth - self.dogDepth -- 3653
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 3654
	local inBurrowCover = self:insideBurrow() -- 3655
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 3657
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3658
	local sheltered = inBurrowCover or inBrushCover -- 3662
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3663
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3664
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3665
	if self.dogState == "patrol" then -- 3666
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3667
		if self.dogX < dog.x0 then -- 3668
			self.dogX = dog.x0 -- 3669
			self.dogDir = 1 -- 3670
		elseif self.dogX > dog.x1 then -- 3671
			self.dogX = dog.x1 -- 3672
			self.dogDir = -1 -- 3673
		end -- 3673
		local depthReturn = DOG_DEPTH - self.dogDepth -- 3675
		if math.abs(depthReturn) > 0.5 then -- 3676
			local maxD = dog.speed * 0.6 * dt -- 3677
			self.dogDepth = self.dogDepth + math.max( -- 3678
				-maxD, -- 3678
				math.min(maxD, depthReturn) -- 3678
			) -- 3678
		end -- 3678
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 3680
		local twigOffsets = {235, 455, 865, 1115} -- 3681
		local nearTwig = false -- 3682
		local ti = 0 -- 3683
		do -- 3683
			ti = 0 -- 3684
			while ti < #twigOffsets do -- 3684
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 3685
					nearTwig = true -- 3686
					break -- 3687
				end -- 3687
				ti = ti + 1 -- 3684
			end -- 3684
		end -- 3684
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3690
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3691
			self.dogState = "ear" -- 3692
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3693
			self.dogTargetX = p.x -- 3694
			self.dogTargetDepth = p.depth -- 3695
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3696
		end -- 3696
		return -- 3698
	end -- 3698
	if self.dogState == "ear" then -- 3700
		if sheltered then -- 3701
			self.dogState = "sniff" -- 3702
			self.dogT = 45 -- 3703
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3704
			return -- 3705
		end -- 3705
		self.dogT = self.dogT - 1 -- 3707
		if self.dogT <= 0 then -- 3708
			self.dogState = "chase" -- 3709
			self.dogTargetX = p.x -- 3710
			self.dogTargetDepth = p.depth -- 3711
			self:flashSet("狗追来了", 1.4) -- 3712
		end -- 3712
		return -- 3714
	end -- 3714
	if self.dogState == "chase" then -- 3716
		self.dogTargetX = p.x -- 3717
		self.dogTargetDepth = p.depth -- 3718
		local moved = self:moveNpcOnPlane( -- 3719
			self.dogX, -- 3719
			self.dogDepth, -- 3719
			p.x, -- 3719
			p.depth, -- 3719
			dog.speed * 1.4, -- 3719
			dt, -- 3719
			16, -- 3719
			9, -- 3719
			38 -- 3719
		) -- 3719
		self.dogX = moved.x -- 3720
		self.dogDepth = moved.depth -- 3721
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 3722
			self:caught() -- 3723
			self.dogState = "sniff" -- 3724
			self.dogT = 60 -- 3725
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3726
			self.dogState = "sniff" -- 3727
			self.dogT = 60 -- 3728
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3729
		end -- 3729
		return -- 3731
	end -- 3731
	if self.dogState == "sniff" then -- 3733
		self.dogT = self.dogT - 1 -- 3734
		if self.dogT <= 0 then -- 3735
			self.dogState = "back" -- 3736
		end -- 3736
		return -- 3738
	end -- 3738
	local moved = self:moveNpcOnPlane( -- 3741
		self.dogX, -- 3741
		self.dogDepth, -- 3741
		dog.x0, -- 3741
		DOG_DEPTH, -- 3741
		dog.speed, -- 3741
		dt, -- 3741
		16, -- 3741
		9, -- 3741
		38 -- 3741
	) -- 3741
	self.dogX = moved.x -- 3742
	self.dogDepth = moved.depth -- 3743
	if moved.arrived then -- 3744
		self.dogX = dog.x0 -- 3745
		self.dogDepth = DOG_DEPTH -- 3746
		self.dogState = "patrol" -- 3747
	end -- 3747
end -- 3645
function Play.prototype.stepForestRoute(self) -- 3752
	local p = self.player -- 3753
	local ox = self.ox -- 3754
	if self.forestPath == "" then -- 3755
		if self:insideBurrow() then -- 3756
			self.forestPath = "burrow" -- 3757
			self.run.story.segments.forest_burrow = true -- 3758
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3759
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3760
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3761
			self.forestPath = "ditch" -- 3762
			self.run.story.segments.forest_ditch = true -- 3763
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3764
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3765
		end -- 3765
	end -- 3765
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3768
		self.waterSeen = true -- 3769
		self.run.story.segments.water_lantern = true -- 3770
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3771
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3772
	end -- 3772
end -- 3752
function Play.prototype.caught(self) -- 3776
	self.caughtT = 1 -- 3777
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3778
end -- 3776
function Play.prototype.recoverFromCaught(self) -- 3782
	local p = self.player -- 3783
	p.x = self.ox + 140 -- 3784
	p.y = 0 -- 3785
	p.depth = 0 -- 3786
	p.depthSpeed = 0 -- 3787
	p.vy = 0 -- 3788
	p.vx = 0 -- 3789
	p.onGround = true -- 3790
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3791
		self.scavX = self.room.scavenger.x0 -- 3792
		self.scavDepth = SCAVENGER_DEPTH -- 3793
		self.scavTargetDepth = SCAVENGER_DEPTH -- 3794
		self.scavState = "patrol" -- 3795
		self.scavSee = 0 -- 3796
		self.scavChase = false -- 3797
		self.scavT = 0 -- 3798
	end -- 3798
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3800
		self.dogX = self.room.story.dog.x0 -- 3801
		self.dogDepth = DOG_DEPTH -- 3802
		self.dogTargetDepth = DOG_DEPTH -- 3803
		self.dogState = "patrol" -- 3804
		self.dogT = 0 -- 3805
	end -- 3805
	self.cam.x = p.x -- 3807
	self.cam.y = p.y + CAM_LOOK_UP -- 3808
	self:flashSet("回到安全点", 1.2) -- 3809
end -- 3782
function Play.prototype.updateGate(self) -- 3813
	if self.room.key ~= "checkpoint" then -- 3814
		self.gateOpen = false -- 3815
		return -- 3816
	end -- 3816
	local function inZone(x) -- 3818
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3818
	end -- 3818
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3819
end -- 3813
function Play.prototype.addItem(self, kind) -- 3825
	local inv = self.run.inventory -- 3826
	if kind == "shield" then -- 3827
		if inv.shield >= TOOL_CAP then -- 3828
			return false -- 3829
		end -- 3829
		inv.shield = inv.shield + 1 -- 3831
		return true -- 3832
	end -- 3832
	if kind == "wedge" then -- 3834
		if inv.wedge >= CONSUMABLE_CAP then -- 3835
			return false -- 3836
		end -- 3836
		inv.wedge = inv.wedge + 1 -- 3838
		return true -- 3839
	end -- 3839
	if kind == "ammo" then -- 3841
		if inv.ammo >= CONSUMABLE_CAP then -- 3842
			return false -- 3843
		end -- 3843
		inv.ammo = inv.ammo + 1 -- 3845
		return true -- 3846
	end -- 3846
	if kind == "scrap" then -- 3848
		inv.scrap = inv.scrap + 1 -- 3850
		return true -- 3851
	end -- 3851
	if kind == "wood" then -- 3853
		inv.wood = inv.wood + 1 -- 3854
		return true -- 3855
	end -- 3855
	if kind == "bell" then -- 3857
		inv.bell = inv.bell + 1 -- 3858
		return true -- 3859
	end -- 3859
	if kind == "pass" then -- 3861
		inv.pass = inv.pass + 1 -- 3862
		return true -- 3863
	end -- 3863
	if kind == "quickbelt" then -- 3865
		inv.quickbelt = inv.quickbelt + 1 -- 3866
		return true -- 3867
	end -- 3867
	return false -- 3869
end -- 3825
function Play.prototype.findBox(self, id) -- 3872
	local i = 0 -- 3873
	do -- 3873
		i = 0 -- 3874
		while i < #self.boxes do -- 3874
			if self.boxes[i + 1].id == id then -- 3875
				return self.boxes[i + 1] -- 3876
			end -- 3876
			i = i + 1 -- 3874
		end -- 3874
	end -- 3874
	return nil -- 3879
end -- 3872
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3883
	return math.max( -- 3884
		6, -- 3884
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3884
	) -- 3884
end -- 3883
function Play.prototype.canCraftWedgeFromScrap(self) -- 3888
	local inv = self.run.inventory -- 3889
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3890
end -- 3888
function Play.prototype.getTacticalItemAction(self) -- 3896
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3901
		return nil -- 3902
	end -- 3902
	local inv = self.run.inventory -- 3904
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3905
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3906
	end -- 3906
	if self.reloadOpen then -- 3908
		return nil -- 3909
	end -- 3909
	if inv.wedge > 0 then -- 3911
		if self:findWedgeTarget() ~= nil then -- 3912
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 3913
		end -- 3913
		if self:isEscortRoom() then -- 3915
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 3916
		end -- 3916
	end -- 3916
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3919
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3922
		return {kind = "shield", label = "架盾", count = inv.shield} -- 3923
	end -- 3923
	if inv.pass > 0 and self.run.joined == false then -- 3925
		return {kind = "pass", label = "号牌", count = inv.pass} -- 3926
	end -- 3926
	return nil -- 3928
end -- 3896
function Play.prototype.useTacticalItem(self) -- 3932
	local action = self:getTacticalItemAction() -- 3933
	if action == nil then -- 3934
		return false -- 3935
	end -- 3935
	local inv = self.run.inventory -- 3937
	if action.kind == "ammo" then -- 3938
		return self:useAmmoPack() -- 3939
	end -- 3939
	if action.kind == "wedge_reinforce" then -- 3941
		local w = self:findWedgeTarget() -- 3942
		if w == nil then -- 3943
			return false -- 3943
		end -- 3943
		local ____opt_120 = w.breakable -- 3944
		local extraHp = (____opt_120 and ____opt_120.wedgeHp or 1) + self:talentRank("salvage") -- 3944
		if w.breakable ~= nil then -- 3945
			local ____w_breakable_122, ____hp_123 = w.breakable, "hp" -- 3946
			____w_breakable_122[____hp_123] = ____w_breakable_122[____hp_123] + extraHp -- 3946
		end -- 3946
		inv.wedge = inv.wedge - 1 -- 3948
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3949
		self:flashSet( -- 3951
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3951
			1.2 -- 3951
		) -- 3951
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3952
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3953
		return true -- 3954
	end -- 3954
	if action.kind == "wedge_place" then -- 3956
		local p = self.player -- 3957
		local wx = math.max( -- 3958
			self.room.minX + 64, -- 3958
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3958
		) -- 3958
		local hp = 1 + self:talentRank("salvage") -- 3959
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3960
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3961
		local ____self_boxes_124 = self.boxes -- 3962
		____self_boxes_124[#____self_boxes_124 + 1] = { -- 3962
			x0 = wx - 12, -- 3963
			x1 = wx + 12, -- 3964
			y0 = p.y, -- 3965
			y1 = p.y + 48, -- 3966
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 3967
			label = "立起的木楔掩体", -- 3968
			id = wid, -- 3969
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3970
		} -- 3970
		inv.wedge = inv.wedge - 1 -- 3972
		self:flashSet( -- 3973
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3973
			1.2 -- 3973
		) -- 3973
		self:log("立木楔掩体") -- 3974
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3975
		return true -- 3976
	end -- 3976
	if action.kind == "shield" then -- 3978
		local p = self.player -- 3979
		local shHp = 1 + self:talentRank("salvage") -- 3980
		self.bracedShield = { -- 3981
			x = p.x + p.facing * 26, -- 3981
			y = p.y, -- 3981
			w = 30, -- 3981
			h = 64, -- 3981
			hp = shHp -- 3981
		} -- 3981
		local ____self_boxes_125 = self.boxes -- 3982
		____self_boxes_125[#____self_boxes_125 + 1] = { -- 3982
			x0 = self.bracedShield.x - 15, -- 3983
			x1 = self.bracedShield.x + 15, -- 3983
			y0 = p.y, -- 3984
			y1 = p.y + 64, -- 3984
			depth = {min = -46, max = 46}, -- 3984
			label = "架起的残盾", -- 3984
			id = "braced_shield", -- 3984
			soft = true -- 3985
		} -- 3985
		inv.shield = inv.shield - 1 -- 3987
		self:flashSet( -- 3988
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3988
			1.2 -- 3988
		) -- 3988
		self:log("架残盾") -- 3989
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3990
		return true -- 3991
	end -- 3991
	if action.kind == "pass" then -- 3993
		inv.pass = inv.pass - 1 -- 3994
		self.run.joined = true -- 3995
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3996
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3997
		return true -- 3998
	end -- 3998
	return false -- 4000
end -- 3932
function Play.prototype.findWedgeTarget(self) -- 4004
	local best = nil -- 4005
	local bestD = 0 -- 4006
	local i = 0 -- 4007
	do -- 4007
		i = 0 -- 4008
		while i < #self.boxes do -- 4008
			do -- 4008
				local b = self.boxes[i + 1] -- 4009
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4010
					goto __continue616 -- 4011
				end -- 4011
				if not self:nearBox(b, 26) then -- 4013
					goto __continue616 -- 4014
				end -- 4014
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4016
				if best == nil or d < bestD then -- 4017
					best = b -- 4018
					bestD = d -- 4019
				end -- 4019
			end -- 4019
			::__continue616:: -- 4019
			i = i + 1 -- 4008
		end -- 4008
	end -- 4008
	return best -- 4022
end -- 4004
function Play.prototype.stepCraft(self, input) -- 4030
	local inv = self.run.inventory -- 4031
	local required = math.max( -- 4032
		6, -- 4032
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4032
	) -- 4032
	if self.craftT > 0 then -- 4033
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4034
			self.craftT = 0 -- 4036
			self:flashSet("制作中断", 0.8) -- 4037
			return true -- 4038
		end -- 4038
		self.craftT = self.craftT + 1 -- 4040
		if self.craftT >= required then -- 4041
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4042
				inv.scrap = inv.scrap - 1 -- 4043
				inv.wedge = inv.wedge + 1 -- 4044
				self:flashSet("制得木楔", 1.2) -- 4045
				self:log("制木楔") -- 4046
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4047
			end -- 4047
			self.craftT = 0 -- 4049
		end -- 4049
		return true -- 4051
	end -- 4051
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4053
		self.craftT = 1 -- 4054
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4055
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4056
		return true -- 4057
	end -- 4057
	return false -- 4059
end -- 4030
function Play.prototype.nearBox(self, b, reach) -- 4062
	local p = self.player -- 4063
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4064
end -- 4062
function Play.prototype.nearbyCampaignMechanism(self) -- 4070
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4071
		return nil -- 4071
	end -- 4071
	local p = self.player -- 4072
	local best = nil -- 4073
	local bestD = 1000000000 -- 4074
	local i = 0 -- 4075
	do -- 4075
		i = 0 -- 4076
		while i < #self.boxes do -- 4076
			do -- 4076
				local b = self.boxes[i + 1] -- 4077
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4078
					goto __continue630 -- 4079
				end -- 4079
				if not self:nearBox(b, b.interact.reach or 27) then -- 4081
					goto __continue630 -- 4082
				end -- 4082
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4084
				if d < bestD then -- 4085
					bestD = d -- 4086
					best = b -- 4087
				end -- 4087
			end -- 4087
			::__continue630:: -- 4087
			i = i + 1 -- 4076
		end -- 4076
	end -- 4076
	return best -- 4090
end -- 4070
function Play.prototype.stepCampaign(self, dt, input) -- 4094
	local wr = self.room -- 4095
	local p = self.player -- 4096
	if self.reloadT > 0 then -- 4097
		self.reloadT = self.reloadT - 1 -- 4098
	end -- 4098
	if self.bracedShield ~= nil then -- 4101
		self.bracedShield.x = p.x + p.facing * 26 -- 4102
		self.bracedShield.y = p.y -- 4103
		local shBox = __TS__ArrayFind( -- 4104
			self.boxes, -- 4104
			function(____, b) return b.id == "braced_shield" end -- 4104
		) -- 4104
		if shBox ~= nil then -- 4105
			shBox.x0 = self.bracedShield.x - 15 -- 4106
			shBox.x1 = self.bracedShield.x + 15 -- 4107
			shBox.y0 = self.bracedShield.y -- 4108
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4109
		end -- 4109
	end -- 4109
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 4113
		self.run.route = "drygoods" -- 4115
		local ____self_run_128 = self.run -- 4116
		local ____opt_126 = self.run.props.s2_board -- 4116
		____self_run_128.joined = (____opt_126 and ____opt_126.broken) == true -- 4116
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 4117
		self:log("转布行线") -- 4118
	end -- 4118
	if wr.key == "escort3" then -- 4122
		if input.interact.pressed and self:inCraftBenchReach() then -- 4123
			self:openCraftBench() -- 4124
			return -- 4125
		end -- 4125
		local ____temp_131 = self.storyRoute == "soldier" -- 4127
		if ____temp_131 then -- 4127
			local ____opt_129 = self.run.story.talents -- 4127
			____temp_131 = (____opt_129 and ____opt_129.deferred) == true -- 4127
		end -- 4127
		if ____temp_131 and p.x >= wr.minX + 940 then -- 4127
			self:triggerDeferredEscort3Draft() -- 4128
		end -- 4128
	end -- 4128
	local i = 0 -- 4132
	do -- 4132
		i = 0 -- 4133
		while i < #self.pickups do -- 4133
			do -- 4133
				local pk = self.pickups[i + 1] -- 4134
				if self.run.taken[pk.id] == true then -- 4135
					goto __continue644 -- 4136
				end -- 4136
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4138
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4139
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4140
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4141
					goto __continue644 -- 4142
				end -- 4142
				if not self:addItem(pk.kind) then -- 4144
					if not self.rejectedPickupsInReach[pk.id] then -- 4146
						self.rejectedPickupsInReach[pk.id] = true -- 4147
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4148
						self:log("满包拒绝 " .. pk.kind) -- 4149
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4150
					end -- 4150
					goto __continue644 -- 4152
				end -- 4152
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4154
				self.run.taken[pk.id] = true -- 4155
				self:flashSet("拾取 " .. pk.label, 1) -- 4156
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4157
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4158
			end -- 4158
			::__continue644:: -- 4158
			i = i + 1 -- 4133
		end -- 4133
	end -- 4133
	self.calmConsumed = false -- 4161
	local ____temp_137 = self.partner.alive and self.run.joined -- 4162
	if ____temp_137 then -- 4162
		local ____opt_132 = self.room.campaign -- 4163
		local ____temp_136 = (____opt_132 and ____opt_132.chapter) == "S" -- 4163
		if not ____temp_136 then -- 4163
			local ____opt_134 = self.room.campaign -- 4163
			____temp_136 = (____opt_134 and ____opt_134.chapter) == "C" -- 4163
		end -- 4163
		____temp_137 = ____temp_136 -- 4162
	end -- 4162
	if ____temp_137 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4162
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4165
		local hadK1 = self.escort.knock1 -- 4166
		local hadK2 = self.escort.knock2 -- 4167
		self.calmConsumed = self.escort:update( -- 4168
			input, -- 4168
			p.x, -- 4168
			p.facing, -- 4168
			self.partner.x, -- 4168
			dist -- 4168
		) -- 4168
		if not hadK1 and self.escort.knock1 then -- 4169
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4170
		end -- 4170
		if not hadK2 and self.escort.knock2 then -- 4172
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4173
		end -- 4173
		self.partner.crouch = self.escort.crouchPose -- 4175
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4176
	end -- 4176
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4178
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4179
		self:campaignInteract() -- 4180
	end -- 4180
	self:stepCampaignCart(dt, input) -- 4182
	self:stepCampaignGoal() -- 4183
	self:campaignCheckpoint() -- 4184
end -- 4094
function Play.prototype.campaignCheckpoint(self) -- 4188
	local i = 0 -- 4189
	do -- 4189
		i = 0 -- 4190
		while i < #self.room.marks do -- 4190
			do -- 4190
				local m = self.room.marks[i + 1] -- 4191
				if m.kind ~= 0 then -- 4192
					goto __continue655 -- 4193
				end -- 4193
				local dx = self.player.x - m.x -- 4195
				local dy = self.player.y - m.y -- 4196
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4197
					self.checkpoint = m.x -- 4198
					self:captureCheckpoint(m.x) -- 4199
					self:flashSet("检查点", 1) -- 4200
				end -- 4200
			end -- 4200
			::__continue655:: -- 4200
			i = i + 1 -- 4190
		end -- 4190
	end -- 4190
end -- 4188
function Play.prototype.campaignInteract(self) -- 4206
	local b = self:nearbyCampaignMechanism() -- 4207
	if b ~= nil then -- 4208
		self:useInteract(b) -- 4209
		return -- 4210
	end -- 4210
	if self:useTacticalItem() then -- 4212
		return -- 4213
	end -- 4213
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4215
end -- 4206
function Play.prototype.useInteract(self, b) -- 4218
	local kind = b.interact == nil and "" or b.interact.kind -- 4219
	local wr = self.room -- 4220
	if kind == "open_board" then -- 4221
		b.broken = true -- 4222
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4223
		for ____, cover in ipairs(self.boxes) do -- 4224
			if cover.id == "s2_board_cover" then -- 4225
				cover.broken = false -- 4226
				cover.hidden = false -- 4227
			end -- 4227
		end -- 4227
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4230
		self.run.joined = true -- 4231
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4232
		self:log("放下窗板") -- 4233
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4234
		return -- 4235
	end -- 4235
	if kind == "lower_curtain" then -- 4237
		for ____, curtain in ipairs(self.boxes) do -- 4238
			if curtain.id == "c2_curtain" then -- 4239
				curtain.broken = false -- 4240
				curtain.hidden = false -- 4241
			end -- 4241
		end -- 4241
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4244
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4245
		self:log("放下木帘") -- 4246
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4247
		return -- 4248
	end -- 4248
	if kind == "raise_latch" then -- 4250
		if wr.key == "c2-granary" and not self.cartDocked then -- 4251
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4252
			return -- 4253
		end -- 4253
		b.broken = true -- 4255
		self.objectiveDone = true -- 4256
		if wr.key == "c1-yard" then -- 4258
			self.run.c1Latch = true -- 4259
			self.run.joined = true -- 4260
			for ____, door in ipairs(self.boxes) do -- 4261
				if door.id == "c1_door" then -- 4262
					door.broken = true -- 4263
				end -- 4263
			end -- 4263
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4266
		else -- 4266
			self.run.c2Latch = true -- 4268
			self.run.joined = true -- 4269
		end -- 4269
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4271
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4272
		self:log("抬闩") -- 4273
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4274
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4275
	end -- 4275
end -- 4218
function Play.prototype.stepCampaignCart(self, dt, input) -- 4280
	local wr = self.room -- 4281
	local c = wr.cart -- 4282
	if c.bodyW <= 0 then -- 4283
		return -- 4284
	end -- 4284
	local p = self.player -- 4286
	local handleX = self.cartAxle + c.handleOffset -- 4287
	if not self.gripping then -- 4288
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4289
			self.gripping = true -- 4291
			self:flashSet("握住车柄 · 往右推车", 1) -- 4292
		end -- 4292
		return -- 4294
	end -- 4294
	if input.interact.pressed then -- 4296
		self.gripping = false -- 4297
		self:flashSet("松手", 0.5) -- 4298
		return -- 4299
	end -- 4299
	if not self.cartDocked then -- 4301
		if input.moveX ~= 0 and not self:stuckCart() then -- 4302
			self.cartAxle = math.max( -- 4303
				c.startX, -- 4303
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4303
			) -- 4303
		end -- 4303
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4307
			self.cartExposed = true -- 4308
			local gun = nil -- 4309
			local gi = 0 -- 4310
			do -- 4310
				gi = 0 -- 4311
				while gi < #self.enemies do -- 4311
					local e = self.enemies[gi + 1] -- 4312
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4313
						gun = e -- 4314
						break -- 4315
					end -- 4315
					gi = gi + 1 -- 4311
				end -- 4311
			end -- 4311
			if gun ~= nil then -- 4318
				self:campaignEnemyFire(gun) -- 4319
			end -- 4319
		end -- 4319
		p.x = self.cartAxle + c.handleOffset -- 4322
		p.y = c.baseY -- 4323
		p.depth = c.depth or 0 -- 4324
		p.vx = 0 -- 4325
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4326
			self.cartAxle = c.endX -- 4327
			self.cartDocked = true -- 4328
			self.gripping = false -- 4329
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4330
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4331
			self:flashSet("车轮入窝", 1.2) -- 4332
			self:log("车轮入窝") -- 4333
		end -- 4333
	end -- 4333
end -- 4280
function Play.prototype.stuckCart(self) -- 4339
	local i = 0 -- 4340
	do -- 4340
		i = 0 -- 4341
		while i < #self.boxes do -- 4341
			do -- 4341
				local b = self.boxes[i + 1] -- 4342
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4343
					goto __continue692 -- 4344
				end -- 4344
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4346
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4347
					return true -- 4348
				end -- 4348
			end -- 4348
			::__continue692:: -- 4348
			i = i + 1 -- 4341
		end -- 4341
	end -- 4341
	return false -- 4351
end -- 4339
function Play.prototype.stepCampaignGoal(self) -- 4355
	local wr = self.room -- 4356
	local c = wr.campaign -- 4357
	if c == nil then -- 4358
		return -- 4359
	end -- 4359
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4361
		self.objectiveDone = true -- 4362
	end -- 4362
	if c.goal == "reach_exit" then -- 4364
		self.objectiveDone = true -- 4365
	end -- 4365
	if not self.objectiveDone then -- 4367
		return -- 4368
	end -- 4368
	local p = self.player -- 4370
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4371
	if p.x < c.exitX or not partnerOk then -- 4372
		return -- 4373
	end -- 4373
	if self.run.story.segments[wr.key] ~= true then -- 4376
		self.run.story.segments[wr.key] = true -- 4377
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4378
	end -- 4378
	if wr.key == "escort5" then -- 4381
		self.escortDone = true -- 4382
		self.run.story.escortDone = true -- 4383
	end -- 4383
	if c.next ~= nil and c.next ~= "" then -- 4385
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4386
		self:flashSet("过关 · " .. c.next, 1.2) -- 4387
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4388
		self:requestRoom("gate", "军粮棚出口") -- 4390
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4391
	elseif not self.run.finished then -- 4392
		self.run.finished = true -- 4393
		self:flashSet( -- 4394
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4394
			2 -- 4394
		) -- 4394
		self:log("军粮棚清完 · 回城门") -- 4395
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4396
	end -- 4396
end -- 4355
function Play.prototype.stepCampaignPartner(self, dt) -- 4401
	local a = self.partner -- 4402
	local wr = self.room -- 4403
	local cp = wr.companion -- 4404
	if not a.alive then -- 4405
		return -- 4406
	end -- 4406
	local p = self.player -- 4408
	if self.craftBench.active then -- 4410
		a.vx = 0 -- 4411
		return -- 4412
	end -- 4412
	local wait = false -- 4414
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4415
	local targetDepth = p.depth -- 4416
	if self.run.joined == false then -- 4417
		wait = true -- 4418
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4419
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4420
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4421
		wait = true -- 4422
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4423
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4424
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4425
		wait = true -- 4426
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4427
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4428
	end -- 4428
	local bypass = cp and cp.groundBypass -- 4430
	if bypass ~= nil then -- 4431
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4433
			targetX = math.min( -- 4434
				targetX, -- 4434
				math.max(a.x, p.x - 52) -- 4434
			) -- 4434
		end -- 4434
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4436
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4439
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4440
		local lastDepth = a.depth -- 4441
		local lastX = a.x -- 4442
		a.h = CHILD_H -- 4443
		a.crouch = false -- 4444
		self:slideDepth( -- 4445
			a, -- 4445
			math.max( -- 4445
				-depthStep, -- 4445
				math.min(depthStep, walkDepth - lastDepth) -- 4445
			) -- 4445
		) -- 4445
		local dx = targetX - a.x -- 4446
		if math.abs(dx) > (wait and 18 or 74) then -- 4447
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4448
			a.facing = dx > 0 and 1 or -1 -- 4449
			self:slideX( -- 4450
				a, -- 4450
				a.facing * math.min( -- 4450
					math.abs(dx), -- 4450
					speed * dt -- 4450
				) -- 4450
			) -- 4450
		end -- 4450
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4452
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4453
		self:fallY(a, dt) -- 4454
		return -- 4455
	end -- 4455
	if self.partnerStuck > 0.3 then -- 4457
		a.x = a.x + a.facing * 44 -- 4459
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4460
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4461
		self.partnerLaneHold = 1.1 -- 4462
		self.partnerStuck = 0 -- 4463
	end -- 4463
	if self.partnerLaneHold > 0 then -- 4465
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4466
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4467
	end -- 4467
	local dx = targetX - a.x -- 4469
	local stopTol = wait and 18 or 74 -- 4470
	if math.abs(dx) > stopTol then -- 4471
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4472
		local before = a.x -- 4473
		a.vx = dx > 0 and speed or -speed -- 4474
		a.facing = dx > 0 and 1 or -1 -- 4475
		self:slideX(a, a.vx * dt) -- 4476
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4478
			a.vy = CHILD_JUMP -- 4479
			a.onGround = false -- 4480
		end -- 4480
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4482
	else -- 4482
		a.vx = 0 -- 4484
		self.partnerStuck = 0 -- 4485
	end -- 4485
	local dz = targetDepth - a.depth -- 4487
	if math.abs(dz) > 6 then -- 4488
		local step = math.max( -- 4489
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4489
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4489
		) -- 4489
		a.depth = a.depth + step -- 4490
	end -- 4490
	a.depthSpeed = 0 -- 4492
	a.h = CHILD_H -- 4493
	a.crouch = false -- 4494
	self:fallY(a, dt) -- 4495
end -- 4401
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4499
	local p = self.player -- 4500
	local i = 0 -- 4501
	do -- 4501
		i = 0 -- 4502
		while i < #self.enemies and not self.escortFailed do -- 4502
			do -- 4502
				local e = self.enemies[i + 1] -- 4503
				if e.kind == "target" then -- 4504
					if not e.alive then -- 4506
						if e.hitT > 0 then -- 4507
							e.hitT = e.hitT - dt -- 4508
						end -- 4508
						if e.hitT <= 0 then -- 4510
							e.alive = true -- 4511
							e.hitT = 0 -- 4512
						end -- 4512
					end -- 4512
					goto __continue723 -- 4515
				end -- 4515
				if not e.alive then -- 4517
					goto __continue723 -- 4518
				end -- 4518
				if e.kind == "breaker" then -- 4520
					self:stepBreaker(e, dt) -- 4521
					goto __continue723 -- 4522
				end -- 4522
				if e.kind == "shield" then -- 4524
					self:stepShield(e, dt, input) -- 4525
					goto __continue723 -- 4526
				end -- 4526
				local dx = e.x - p.x -- 4529
				if not e.awake then -- 4530
					if math.abs(dx) > 520 then -- 4531
						goto __continue723 -- 4532
					end -- 4532
					e.awake = true -- 4534
					e.fireCd = 48 -- 4535
					goto __continue723 -- 4536
				end -- 4536
				if math.abs(dx) > ENEMY_RANGE then -- 4538
					goto __continue723 -- 4539
				end -- 4539
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4543
					goto __continue723 -- 4544
				end -- 4544
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4546
					goto __continue723 -- 4547
				end -- 4547
				if self:blockedShot(e, p) then -- 4549
					if e.warnT > 0 then -- 4552
						e.warnT = 0 -- 4553
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4554
					end -- 4554
					goto __continue723 -- 4556
				end -- 4556
				if e.warnT > 0 then -- 4558
					e.warnT = e.warnT - 1 -- 4559
					if e.warnT <= 0 then -- 4560
						self:campaignEnemyFire(e) -- 4561
					end -- 4561
				elseif e.fireCd > 0 then -- 4563
					e.fireCd = e.fireCd - 1 -- 4564
					if e.fireCd <= 0 then -- 4565
						e.warnT = WARN_TICKS -- 4566
					end -- 4566
				else -- 4566
					e.fireCd = 40 -- 4569
				end -- 4569
			end -- 4569
			::__continue723:: -- 4569
			i = i + 1 -- 4502
		end -- 4502
	end -- 4502
end -- 4499
function Play.prototype.blockedShot(self, e, p) -- 4575
	local eDepth = e.depth or 0 -- 4576
	local ex = e.x -- 4577
	local ey = e.y + e.h * 0.62 -- 4579
	local px = p.x -- 4580
	local py = p.y + p.h * 0.55 -- 4581
	local dx = px - ex -- 4582
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4583
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4584
	if len < 0.01 then -- 4585
		return false -- 4586
	end -- 4586
	local ray = { -- 4590
		x = ex, -- 4591
		y = ey, -- 4591
		dx = dx / len, -- 4592
		dy = (py - ey) / len, -- 4592
		depth = eDepth, -- 4593
		dDepth = (p.depth - eDepth) / len -- 4593
	} -- 4593
	local best = -1 -- 4595
	local j = 0 -- 4596
	do -- 4596
		j = 0 -- 4597
		while j < #self.boxes do -- 4597
			do -- 4597
				local b = self.boxes[j + 1] -- 4598
				if b.broken == true or b.passable == true or b.hidden == true then -- 4599
					goto __continue746 -- 4600
				end -- 4600
				if b.id == "braced_shield" then -- 4604
					goto __continue746 -- 4605
				end -- 4605
				local t = hitBox(ray, b) -- 4607
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4610
					best = t -- 4611
				end -- 4611
			end -- 4611
			::__continue746:: -- 4611
			j = j + 1 -- 4597
		end -- 4597
	end -- 4597
	return best >= 0 -- 4614
end -- 4575
function Play.prototype.campaignEnemyFire(self, e) -- 4617
	local p = self.player -- 4618
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4619
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4620
		local ____self_bracedShield_142, ____hp_143 = self.bracedShield, "hp" -- 4621
		____self_bracedShield_142[____hp_143] = ____self_bracedShield_142[____hp_143] - 1 -- 4621
		if self.bracedShield.hp <= 0 then -- 4622
			self.boxes = __TS__ArrayFilter( -- 4623
				self.boxes, -- 4623
				function(____, b) return b.id ~= "braced_shield" end -- 4623
			) -- 4623
			self.bracedShield = nil -- 4624
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4625
		else -- 4625
			self:flashSet( -- 4627
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4627
				1 -- 4627
			) -- 4627
		end -- 4627
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4629
		return -- 4630
	end -- 4630
	if self:blockedShot(e, p) then -- 4632
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4633
		return -- 4634
	end -- 4634
	local cover = self:blockedByCover(e, p) -- 4636
	if cover ~= nil and self.coverHug then -- 4637
		self.coveredFlash = 0.5 -- 4638
		self:flashSet("掩体挡下", 0.6) -- 4639
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4640
		return -- 4645
	end -- 4645
	if self.invulnT > 0 then -- 4647
		return -- 4648
	end -- 4648
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4650
	self.craftT = 0 -- 4651
	self.hp = self.hp - 1 -- 4652
	self:emit("actorHit", { -- 4653
		target = "player", -- 4653
		amount = 1, -- 4653
		hp = self.hp, -- 4653
		maxHp = self.maxHp, -- 4653
		enemyX = e.x -- 4653
	}) -- 4653
	self:flashSet( -- 4654
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4654
		0.8 -- 4654
	) -- 4654
	if self.hp <= 0 then -- 4655
		self:campaignFailed() -- 4656
	end -- 4656
end -- 4617
function Play.prototype.stepShield(self, e, dt, input) -- 4661
	local p = self.player -- 4662
	local dx = p.x - e.x -- 4663
	local adx = math.abs(dx) -- 4664
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4667
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4668
	if adx > 44 then -- 4669
		local before = e.x -- 4670
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4671
		local nextX = math.max( -- 4672
			self.room.minX + 16, -- 4672
			math.min(self.room.maxX - 16, e.x + stepX) -- 4672
		) -- 4672
		if not self:enemyBlockedAtX(e, nextX) then -- 4673
			e.x = nextX -- 4674
		end -- 4674
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4676
			e.depth = math.max( -- 4678
				-32, -- 4678
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4678
			) -- 4678
		end -- 4678
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4680
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4683
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4684
		if not rollDodges and self.invulnT <= 0 then -- 4685
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4686
			self.craftT = 0 -- 4687
			self.hp = self.hp - 1 -- 4688
			self:emit("actorHit", { -- 4689
				target = "player", -- 4689
				amount = 1, -- 4689
				hp = self.hp, -- 4689
				maxHp = self.maxHp, -- 4689
				enemyX = e.x -- 4689
			}) -- 4689
			self:flashSet( -- 4690
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4690
				0.8 -- 4690
			) -- 4690
			if self.hp <= 0 then -- 4691
				self:campaignFailed() -- 4692
				return -- 4693
			end -- 4693
		end -- 4693
		e.swingT = 70 -- 4696
	end -- 4696
	if (e.swingT or 0) > 0 then -- 4698
		e.swingT = (e.swingT or 0) - 1 -- 4699
	end -- 4699
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4701
		local dd = p.depth - (e.depth or 0) -- 4702
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4703
	end -- 4703
end -- 4661
function Play.prototype.stepBreaker(self, e, dt) -- 4708
	local p = self.player -- 4709
	if e.awake ~= true then -- 4710
		if math.abs(p.x - e.x) < 560 then -- 4711
			e.awake = true -- 4712
		else -- 4712
			return -- 4714
		end -- 4714
	end -- 4714
	local target = nil -- 4717
	local bestD = 1000000000 -- 4718
	local i = 0 -- 4719
	do -- 4719
		i = 0 -- 4720
		while i < #self.boxes do -- 4720
			do -- 4720
				local b = self.boxes[i + 1] -- 4721
				if b.breakable == nil or b.broken == true then -- 4722
					goto __continue773 -- 4723
				end -- 4723
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4725
				if d < bestD then -- 4726
					bestD = d -- 4727
					target = b -- 4728
				end -- 4728
			end -- 4728
			::__continue773:: -- 4728
			i = i + 1 -- 4720
		end -- 4720
	end -- 4720
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4731
	local dx = tx - e.x -- 4732
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4733
	if math.abs(dx) > reach then -- 4734
		local before = e.x -- 4735
		local nextX = math.max( -- 4736
			self.room.minX + 16, -- 4736
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4736
		) -- 4736
		if not self:enemyBlockedAtX(e, nextX) then -- 4737
			e.x = nextX -- 4738
		end -- 4738
		if math.abs(e.x - before) < 0.3 then -- 4740
			e.depth = math.max( -- 4741
				-32, -- 4741
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4741
			) -- 4741
		end -- 4741
	elseif (e.swingT or 0) <= 0 then -- 4743
		e.swingT = 64 -- 4744
		if target ~= nil then -- 4745
			self:damageProp(target, 2) -- 4746
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4747
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4749
			self.craftT = 0 -- 4750
			self.hp = self.hp - 1 -- 4751
			self:emit("actorHit", { -- 4752
				target = "player", -- 4752
				amount = 1, -- 4752
				hp = self.hp, -- 4752
				maxHp = self.maxHp, -- 4752
				enemyX = e.x -- 4752
			}) -- 4752
			self:flashSet("破障手近身", 0.8) -- 4753
			if self.hp <= 0 then -- 4754
				self:campaignFailed() -- 4755
				return -- 4756
			end -- 4756
		end -- 4756
	end -- 4756
	if (e.swingT or 0) > 0 then -- 4760
		e.swingT = (e.swingT or 0) - 1 -- 4761
	end -- 4761
end -- 4708
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4766
	local half = e.w * 0.5 -- 4767
	local d = e.depth or 0 -- 4768
	local i = 0 -- 4769
	do -- 4769
		i = 0 -- 4770
		while i < #self.boxes do -- 4770
			do -- 4770
				local b = self.boxes[i + 1] -- 4771
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4772
					goto __continue786 -- 4773
				end -- 4773
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4775
					goto __continue786 -- 4776
				end -- 4776
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4778
					return true -- 4779
				end -- 4779
			end -- 4779
			::__continue786:: -- 4779
			i = i + 1 -- 4770
		end -- 4770
	end -- 4770
	return false -- 4782
end -- 4766
function Play.prototype.campaignFailed(self) -- 4785
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4789
		if self.escortFailed then -- 4790
			return -- 4790
		end -- 4790
		if self.useEscortDeathSummary then -- 4791
			local story = self.run.story -- 4792
			local st = story.talents -- 4793
			local ranksCopy = { -- 4794
				vitality = st and st.ranks.vitality or 0, -- 4795
				guard = st and st.ranks.guard or 0, -- 4796
				stride = st and st.ranks.stride or 0, -- 4797
				focus = st and st.ranks.focus or 0, -- 4798
				push_force = st and st.ranks.push_force or 0, -- 4799
				echo_wide = st and st.ranks.echo_wide or 0, -- 4800
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4801
				salvage = st and st.ranks.salvage or 0 -- 4802
			} -- 4802
			local cleared = 0 -- 4804
			local segKeys = { -- 4805
				"escort1", -- 4805
				"escort2", -- 4805
				"escort3", -- 4805
				"escort4", -- 4805
				"escort5" -- 4805
			} -- 4805
			local si = 0 -- 4806
			do -- 4806
				si = 0 -- 4807
				while si < #segKeys do -- 4807
					if story.segments[segKeys[si + 1]] == true then -- 4808
						cleared = cleared + 1 -- 4809
					end -- 4809
					si = si + 1 -- 4807
				end -- 4807
			end -- 4807
			self.escortFailed = true -- 4812
			self.escortFailedTicks = 0 -- 4813
			self.talentModalActive = false -- 4814
			self.craftBench.active = false -- 4815
			self.reloadT = 0 -- 4816
			self:closeReloadPuzzle() -- 4817
			self.gripping = false -- 4818
			self.escortSummary = { -- 4819
				roomKey = self.room.key, -- 4820
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4821
				seed = st ~= nil and st.randomState or self.run.seed, -- 4822
				equippedWeapon = self.equippedWeapon, -- 4823
				segmentsCleared = cleared, -- 4824
				ranks = ranksCopy -- 4825
			} -- 4825
			self:resetEscortAttempt() -- 4827
			self:flashSet("折返山道 · 重整再赴", 2) -- 4828
			self:log("男主线折返 · 展示小结") -- 4829
			self:emit("campaignFailed", { -- 4830
				room = self.room.key, -- 4831
				hp = 0, -- 4831
				maxHp = self.maxHp, -- 4831
				reset = true, -- 4832
				to = "escort1", -- 4832
				route = self.storyRoute, -- 4832
				summary = true -- 4832
			}) -- 4832
			return -- 4834
		end -- 4834
		self:restartEscortRun() -- 4836
		return -- 4837
	end -- 4837
	local p = self.player -- 4839
	self.hp = self.maxHp -- 4840
	self.invulnT = INVULN_RESPAWN_TICKS -- 4841
	self.reloadT = 0 -- 4842
	self:closeReloadPuzzle() -- 4843
	self.gripping = false -- 4844
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4845
	self:log("被击倒") -- 4846
	p.x = self.room.minX + 90 -- 4847
	p.y = 0 -- 4848
	p.depth = 0 -- 4849
	p.vx = 0 -- 4850
	p.vy = 0 -- 4851
	p.onGround = true -- 4852
	p.rollT = 0 -- 4853
	self.partner.x = p.x - 50 -- 4854
	self.partner.y = 0 -- 4855
	self.partner.depth = 0 -- 4856
	self.cam.x = p.x -- 4857
	local i = 0 -- 4858
	do -- 4858
		i = 0 -- 4859
		while i < #self.enemies do -- 4859
			do -- 4859
				local e = self.enemies[i + 1] -- 4860
				if not e.alive then -- 4861
					goto __continue798 -- 4862
				end -- 4862
				e.x = e.homeX == nil and e.x or e.homeX -- 4864
				e.warnT = 0 -- 4865
				e.fireCd = 40 -- 4866
				e.swingT = 0 -- 4867
				e.awake = false -- 4868
			end -- 4868
			::__continue798:: -- 4868
			i = i + 1 -- 4859
		end -- 4859
	end -- 4859
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4870
end -- 4785
function Play.prototype.isEscortRoom(self) -- 4874
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4875
end -- 4874
function Play.prototype.confirmEscortRestart(self) -- 4879
	if not self.escortFailed then -- 4880
		return false -- 4881
	end -- 4881
	self:requestRoom("escort1", "男主线失败重开") -- 4883
	return true -- 4884
end -- 4879
function Play.prototype.restartEscortRun(self) -- 4888
	self:resetEscortAttempt() -- 4889
	self:requestRoom("escort1", "男主线失败重开") -- 4890
end -- 4888
function Play.prototype.resetEscortAttempt(self) -- 4898
	local story = self.run.story -- 4899
	local inv = self.run.inventory -- 4900
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4901
	local nextAttempt = prevAttempt + 1 -- 4902
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4903
	if vitBonus > 0 then -- 4904
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4905
		story.maxHp = self.maxHp -- 4906
	end -- 4906
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4908
	self.hp = self.maxHp -- 4909
	story.hp = self.maxHp -- 4910
	story.cp = nil -- 4911
	self.checkpointSnap = nil -- 4912
	story.carry = false -- 4913
	self.carryOn = false -- 4914
	story.craftedWeapon = "" -- 4915
	self.equippedWeapon = "standard_gun" -- 4916
	story.equippedWeapon = "standard_gun" -- 4917
	story.escortDone = false -- 4918
	self.escortDone = false -- 4919
	story.segments = {} -- 4920
	inv.wood = 0 -- 4921
	inv.bell = 0 -- 4922
	inv.scrap = 0 -- 4923
	inv.wedge = 0 -- 4924
	inv.ammo = 0 -- 4925
	inv.quickbelt = 0 -- 4926
	inv.shield = 0 -- 4927
	inv.pass = 0 -- 4928
	local taken = self.run.taken -- 4929
	local keys = __TS__ObjectKeys(taken) -- 4930
	local i = 0 -- 4931
	do -- 4931
		i = 0 -- 4932
		while i < #keys do -- 4932
			local k = keys[i + 1] -- 4933
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4934
				__TS__Delete(taken, k) -- 4935
			end -- 4935
			i = i + 1 -- 4932
		end -- 4932
	end -- 4932
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4938
	do -- 4938
		i = 0 -- 4939
		while i < #propKeys do -- 4939
			local pk = propKeys[i + 1] -- 4940
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4941
				__TS__Delete(self.run.props, pk) -- 4943
			end -- 4943
			i = i + 1 -- 4939
		end -- 4939
	end -- 4939
	self.bracedShield = nil -- 4946
	self.talentModalActive = false -- 4947
	self.run.joined = true -- 4948
	self.reloadT = 0 -- 4949
	self:closeReloadPuzzle() -- 4950
	self.gripping = false -- 4951
	self.sessionDirty = true -- 4952
	self:flashSet( -- 4953
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4953
		2 -- 4953
	) -- 4953
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4954
	if not self.useEscortDeathSummary then -- 4955
		self:emit("campaignFailed", { -- 4956
			room = self.room.key, -- 4957
			hp = 0, -- 4957
			maxHp = self.maxHp, -- 4957
			reset = true, -- 4958
			to = "escort1", -- 4958
			route = self.storyRoute, -- 4958
			attempt = nextAttempt -- 4958
		}) -- 4958
	end -- 4958
end -- 4898
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4964
	local i = 0 -- 4965
	do -- 4965
		i = 0 -- 4966
		while i < #self.enemies do -- 4966
			do -- 4966
				if i == skipIndex then -- 4967
					goto __continue815 -- 4968
				end -- 4968
				local e = self.enemies[i + 1] -- 4970
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4971
					goto __continue815 -- 4972
				end -- 4972
				e.awake = true -- 4974
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4975
				e.warnT = 0 -- 4976
			end -- 4976
			::__continue815:: -- 4976
			i = i + 1 -- 4966
		end -- 4966
	end -- 4966
end -- 4964
function Play.prototype.stepEnemies(self, dt, input) -- 4980
	local i = 0 -- 4981
	do -- 4981
		i = 0 -- 4982
		while i < #self.enemies do -- 4982
			local e = self.enemies[i + 1] -- 4983
			if e.hitT > 0 then -- 4984
				e.hitT = e.hitT - dt -- 4985
			end -- 4985
			i = i + 1 -- 4982
		end -- 4982
	end -- 4982
	if self.coveredFlash > 0 then -- 4988
		self.coveredFlash = self.coveredFlash - dt -- 4989
	end -- 4989
	if self.isCampaign then -- 4991
		self:stepCampaignEnemies(dt, input) -- 4992
		return -- 4993
	end -- 4993
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4996
		return -- 4997
	end -- 4997
	do -- 4997
		i = 0 -- 4999
		while i < #self.enemies do -- 4999
			do -- 4999
				local e = self.enemies[i + 1] -- 5000
				if not e.alive then -- 5001
					goto __continue826 -- 5002
				end -- 5002
				if e.warnT > 0 then -- 5004
					e.warnT = e.warnT - 1 -- 5005
					if e.warnT <= 0 then -- 5006
						self:enemyFire(e, input) -- 5007
					end -- 5007
					goto __continue826 -- 5009
				end -- 5009
				if e.fireCd > 0 then -- 5011
					e.fireCd = e.fireCd - 1 -- 5012
					if e.fireCd <= 0 then -- 5013
						e.warnT = WARN_TICKS -- 5014
					end -- 5014
				else -- 5014
					e.warnT = WARN_TICKS -- 5018
				end -- 5018
			end -- 5018
			::__continue826:: -- 5018
			i = i + 1 -- 4999
		end -- 4999
	end -- 4999
end -- 4980
function Play.prototype.enemyFire(self, e, input) -- 5024
	local p = self.player -- 5025
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5026
		self:flashSet("枪声响在远处", 0.4) -- 5027
		e.fireCd = FIRE_COOLDOWN -- 5028
		return -- 5029
	end -- 5029
	if self:blockedShot(e, p) then -- 5031
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5032
		e.fireCd = FIRE_COOLDOWN -- 5033
		return -- 5034
	end -- 5034
	local cover = self:blockedByCover(e, p) -- 5037
	local hugging = cover ~= nil -- 5038
	self.coverBlocking = hugging -- 5039
	local covered = hugging and input.cover.held -- 5040
	if covered then -- 5041
		self.coveredFlash = 0.5 -- 5042
		self:flashSet("掩体挡下", 0.5) -- 5043
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5044
		e.fireCd = FIRE_COOLDOWN -- 5049
		return -- 5050
	end -- 5050
	if self.invulnT > 0 then -- 5052
		e.fireCd = FIRE_COOLDOWN -- 5053
		return -- 5054
	end -- 5054
	self.invulnT = INVULN_HIT_TICKS -- 5056
	self.hp = self.hp - 1 -- 5057
	self:emit("actorHit", { -- 5058
		target = "player", -- 5058
		amount = 1, -- 5058
		hp = self.hp, -- 5058
		maxHp = self.maxHp, -- 5058
		enemyX = e.x -- 5058
	}) -- 5058
	self:flashSet( -- 5059
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5059
		0.7 -- 5059
	) -- 5059
	e.fireCd = FIRE_COOLDOWN -- 5060
	if self.hp <= 0 then -- 5061
		self:gateFailed() -- 5062
	end -- 5062
end -- 5024
function Play.prototype.blockedByCover(self, enemy, p) -- 5067
	local b = self:coverAt(p) -- 5068
	if b == nil then -- 5069
		return nil -- 5070
	end -- 5070
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5072
end -- 5067
function Play.prototype.gateFailed(self) -- 5076
	local ____temp_160 -- 5077
	if self.room.story == nil then -- 5077
		____temp_160 = nil -- 5077
	else -- 5077
		____temp_160 = self.room.story.gate -- 5077
	end -- 5077
	local g = ____temp_160 -- 5077
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5078
	self.hp = self.maxHp -- 5079
	self.gateTick = 0 -- 5080
	self.gateSpawned = 0 -- 5081
	self.enemies = {} -- 5082
	self.gateFailCount = self.gateFailCount + 1 -- 5083
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5085
	self.player.y = 0 -- 5086
	self.player.vy = 0 -- 5087
	self.player.depth = 0 -- 5088
	self.player.depthSpeed = 0 -- 5089
	self.player.onGround = true -- 5090
	self.player.crouch = false -- 5091
	self.player.h = SOLDIER_H -- 5092
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5093
	self.partner.y = 0 -- 5094
	self.partner.vy = 0 -- 5095
	self.partner.depth = 0 -- 5096
	self.partner.depthSpeed = 0 -- 5097
	self.partner.onGround = true -- 5098
	self.cam.x = self.player.x -- 5099
	self.phase = "gate-idle" -- 5100
	self.phaseTick = 0 -- 5101
	self.coverHug = false -- 5102
	self.coverBlocking = false -- 5103
	self.coverEntity = "" -- 5104
	self.gateNeedConfirm = true -- 5105
	self.gateRestartArmed = false -- 5106
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5107
end -- 5076
function Play.prototype.finishOutsideCart(self) -- 5111
	self.redCartMemoryT = 30 -- 5112
	if self.run.story ~= nil then -- 5113
		self.run.story.segments.outside_cart = true -- 5114
		self.run.story.segments.outside_memory = true -- 5115
	end -- 5115
	self.sessionDirty = true -- 5117
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5118
end -- 5111
function Play.prototype.stepInteract(self, dt, input) -- 5121
	local p = self.player -- 5122
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5123
	local calmUsed = self.calmConsumed -- 5124
	self.calmConsumed = false -- 5125
	local calming = self.escort.state == "calming" -- 5127
	self.focusCart = false -- 5128
	if self.room.key == "outside" then -- 5129
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5130
	end -- 5130
	if not calmUsed and not calming then -- 5133
		self:stepCart(dt, input) -- 5134
	end -- 5134
	if calmUsed then -- 5138
		self:flashSet("安抚 · 敲两下", 0.8) -- 5139
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5140
		if self.knockT > 0 then -- 5142
			self.knocks = self.knocks + 1 -- 5143
		else -- 5143
			self.knocks = 1 -- 5145
		end -- 5145
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5147
		self.knockT = 1.2 -- 5148
		if self.knocks >= 2 then -- 5149
			self:flashSet("敲两下", 0.8) -- 5150
			self.knocks = 0 -- 5151
		else -- 5151
			self:flashSet("敲一下", 0.5) -- 5153
		end -- 5153
	elseif self.knockT > 0 then -- 5155
		self.knockT = self.knockT - dt -- 5156
		if self.knockT <= 0 then -- 5157
			self.knocks = 0 -- 5158
		end -- 5158
	end -- 5158
	local i = 0 -- 5163
	do -- 5163
		i = 0 -- 5164
		while i < #self.room.marks do -- 5164
			do -- 5164
				local m = self.room.marks[i + 1] -- 5165
				if m.kind ~= 0 then -- 5166
					goto __continue856 -- 5167
				end -- 5167
				local subjects = {self.partner, self.player} -- 5169
				local k = 0 -- 5170
				do -- 5170
					k = 0 -- 5171
					while k < #subjects do -- 5171
						do -- 5171
							local s = subjects[k + 1] -- 5172
							if not s.alive then -- 5173
								goto __continue859 -- 5174
							end -- 5174
							local dx = s.x - m.x -- 5176
							local dy = s.y - m.y -- 5177
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5178
								self.checkpoint = m.x -- 5179
								self.checkpointCartAxle = self.cartAxle -- 5180
								if self.isCampaign then -- 5182
									self:captureCheckpoint(m.x) -- 5183
								end -- 5183
								if self.room.cart.bodyW > 0 then -- 5185
									if self.cartDocked then -- 5186
										self:flashSet("检查点 · 车已落窝", 1) -- 5187
									else -- 5187
										self:flashSet("检查点 · 车还没到位", 1) -- 5189
									end -- 5189
								else -- 5189
									self:flashSet("检查点", 1) -- 5192
								end -- 5192
							end -- 5192
						end -- 5192
						::__continue859:: -- 5192
						k = k + 1 -- 5171
					end -- 5171
				end -- 5171
			end -- 5171
			::__continue856:: -- 5171
			i = i + 1 -- 5164
		end -- 5164
	end -- 5164
	self:checkCarryGate() -- 5198
end -- 5121
function Play.prototype.bottleAimHeld(self, input) -- 5201
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5202
end -- 5201
function Play.prototype.cancelBottleAim(self, input) -- 5206
	self.aimHold = 0 -- 5207
	self.bottleAimX = -1 -- 5208
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5209
end -- 5206
function Play.prototype.bottleOnShelf(self) -- 5212
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5213
end -- 5212
function Play.prototype.canPickUpBottle(self) -- 5216
	local bottle = self.room.bottle -- 5217
	if bottle == nil or not self:bottleOnShelf() then -- 5218
		return false -- 5218
	end -- 5218
	local dx = self.player.x - bottle.x -- 5219
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5220
	local dz = self.player.depth -- 5221
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5222
end -- 5216
function Play.prototype.stepVillage(self, dt, input) -- 5226
	if self.room.key ~= "village" then -- 5227
		return -- 5228
	end -- 5228
	local p = self.player -- 5230
	local scav = self.room.scavenger -- 5231
	if input.interact.pressed and self:canPickUpBottle() then -- 5234
		self.hasBottle = true -- 5235
		self:flashSet("拾起瓶子", 0.8) -- 5236
	end -- 5236
	if self.hasBottle then -- 5240
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5241
		local rawAimHeld = self:bottleAimHeld(input) -- 5242
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5243
		if input.bottleCanceled then -- 5244
			self:cancelBottleAim(input) -- 5245
		elseif self.bottleAimCancelLatch then -- 5246
			self.bottleAimCancelLatch = rawAimHeld -- 5247
		elseif rawAimHeld then -- 5248
			self.aimHold = self.aimHold + dt -- 5249
			if self.aimHold > 1.2 then -- 5250
				self.aimHold = 1.2 -- 5251
			end -- 5251
			local cached = self:bottleEnd() -- 5255
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5256
				local bx = self.room.basinX -- 5258
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5259
				if dBasin <= 38 then -- 5260
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5261
				end -- 5261
			end -- 5261
			self.bottleAimX = cached.x -- 5264
			self.bottleAimY = cached.y -- 5265
			self.bottleAimDepth = cached.depth -- 5266
			self.bottleAimHitBasin = cached.hitBasin -- 5267
		else -- 5267
			if rawAimReleased then -- 5269
				if self.aimHold < 0.12 then -- 5270
					self:flashSet( -- 5271
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5272
						0.9 -- 5275
					) -- 5275
				else -- 5275
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5278
					self:throwBottle(____end) -- 5281
				end -- 5281
			end -- 5281
			self:cancelBottleAim() -- 5284
		end -- 5284
	else -- 5284
		self.aimHold = 0 -- 5287
		self.bottleAimX = -1 -- 5288
		self.bottleAimCancelLatch = false -- 5289
	end -- 5289
	local fly = self.bottleFly -- 5294
	if fly ~= nil then -- 5295
		fly.t = fly.t + dt -- 5296
		fly.x = fly.x0 + fly.vx * fly.t -- 5297
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5298
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5299
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5300
			self:landBottle(fly) -- 5301
		end -- 5301
	end -- 5301
	if self.bottleLandT > 0 then -- 5304
		self.bottleLandT = self.bottleLandT - dt -- 5305
	end -- 5305
	if scav ~= nil then -- 5308
		self:stepScav(dt, scav) -- 5309
	end -- 5309
	local line = self.room.passLine -- 5312
	if line ~= nil and not self.passed and p.x >= line then -- 5313
		self.passed = true -- 5314
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5315
	end -- 5315
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5318
	if underTable then -- 5319
		self.footHintT = self.footHintT - 1 -- 5320
		if self.footHintT <= 0 then -- 5321
			self.footHintT = 90 -- 5322
			local sdx = self.scavX - p.x -- 5323
			local sdz = self.scavDepth - p.depth -- 5324
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5325
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5326
			local heard = self.scavState == "chase" or near and not walkingAway -- 5327
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5328
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5329
		end -- 5329
	else -- 5329
		self.footHintT = 0 -- 5332
	end -- 5332
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5335
		self.ditchHinted = true -- 5336
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5337
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5338
	end -- 5338
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5341
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5343
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5344
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5345
	end -- 5345
end -- 5226
function Play.prototype.bottleEnd(self) -- 5350
	if self.bottleMapper ~= nil then -- 5351
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5352
		hit.x = math.max( -- 5353
			self.room.minX + 12, -- 5353
			math.min(self.room.maxX - 12, hit.x) -- 5353
		) -- 5353
		return hit -- 5354
	end -- 5354
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5356
	local clampedX = math.max( -- 5359
		self.room.minX + 12, -- 5359
		math.min(self.room.maxX - 12, aim.x) -- 5359
	) -- 5359
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5360
	return {x = clampedX, y = g, depth = 0} -- 5361
end -- 5350
function Play.prototype.throwBottle(self, ____end) -- 5365
	local tx = ____end.x -- 5366
	local ty = ____end.y -- 5367
	local p = self.player -- 5368
	local dir = tx >= p.x and 1 or -1 -- 5370
	p.facing = dir -- 5371
	local x0 = p.x + dir * 10 -- 5372
	local y0 = p.y + p.h * 0.7 -- 5373
	self.bottleTargetX = tx -- 5374
	self.bottleTargetY = ty -- 5375
	self.bottleSurfaceY = ty -- 5376
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5377
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5378
	self.bottleFly = { -- 5379
		x = x0, -- 5379
		y = y0, -- 5379
		x0 = x0, -- 5379
		y0 = y0, -- 5379
		vx = vx, -- 5379
		vy = vy, -- 5379
		t = 0, -- 5379
		startDepth = p.depth, -- 5379
		target = ____end -- 5379
	} -- 5379
	self.hasBottle = false -- 5380
	self:flashSet("投出", 0.4) -- 5381
	self:emit( -- 5382
		"bottleThrown", -- 5382
		{ -- 5382
			fromX = x0, -- 5383
			fromY = y0, -- 5384
			targetX = tx, -- 5385
			targetY = ty, -- 5386
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5387
		} -- 5387
	) -- 5387
end -- 5365
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5392
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5393
		return "soft" -- 5394
	end -- 5394
	local ____hitBasin_161 = hitBasin -- 5396
	if ____hitBasin_161 == nil then -- 5396
		____hitBasin_161 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5396
	end -- 5396
	if ____hitBasin_161 then -- 5396
		return "iron" -- 5397
	end -- 5397
	return "brick" -- 5399
end -- 5392
function Play.prototype.landBottle(self, fly) -- 5403
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5404
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5405
	local s = self.room.scavenger -- 5406
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5407
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5408
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5409
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5410
	self.bottleFly = nil -- 5411
	self.bottleTargetX = -1 -- 5412
	self.bottleTargetY = 0 -- 5413
	self.bottleSurfaceY = -1 -- 5414
	self.bottleLandX = x -- 5415
	self.bottleLandY = y -- 5416
	self.bottleLandDepth = fly.target.depth -- 5417
	self.bottleLandSurface = surface -- 5418
	self.bottleLandT = 0.9 -- 5419
	self:emit("bottleLanded", { -- 5420
		x = x, -- 5421
		y = y, -- 5422
		surface = surface, -- 5423
		heard = heard, -- 5424
		resonance = surface == "iron", -- 5425
		stallTicks = heard and stallTicks or 0, -- 5426
		scavState = self.scavState -- 5427
	}) -- 5427
	self:hearBottle(x, surface, fly.target.depth) -- 5429
end -- 5403
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5433
	if surface == nil then -- 5433
		surface = "brick" -- 5433
	end -- 5433
	if landDepth == nil then -- 5433
		landDepth = SCAVENGER_DEPTH -- 5433
	end -- 5433
	local s = self.room.scavenger -- 5434
	if s == nil then -- 5435
		return -- 5436
	end -- 5436
	if surface == "soft" then -- 5438
		self:flashSet("落在软土 · 没出声", 0.8) -- 5439
		return -- 5440
	end -- 5440
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5442
	if math.abs(x - self.scavX) > effRange then -- 5443
		self:flashSet("落地 · 他没听见", 0.6) -- 5444
		return -- 5445
	end -- 5445
	self.scavState = "turn" -- 5447
	self.scavT = s.hearTicks -- 5448
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5449
	local road = self.room.depth -- 5451
	local minD = road ~= nil and road.min + 12 or -40 -- 5452
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5453
	self.scavTargetDepth = surface == "iron" and math.max( -- 5454
		minD, -- 5455
		math.min(maxD, 14) -- 5455
	) or math.max( -- 5456
		minD, -- 5456
		math.min(maxD, landDepth) -- 5456
	) -- 5456
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5457
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5458
end -- 5433
function Play.prototype.stepScav(self, dt, s) -- 5462
	if self.scavState == "chase" then -- 5464
		return -- 5465
	end -- 5465
	if self.scavState == "turn" then -- 5467
		self.scavT = self.scavT - 1 -- 5468
		if self.scavT <= 0 then -- 5469
			self.scavState = "walk" -- 5470
		end -- 5470
		return -- 5472
	end -- 5472
	if self.scavState == "walk" then -- 5474
		local moved = self:moveNpcOnPlane( -- 5475
			self.scavX, -- 5475
			self.scavDepth, -- 5475
			self.scavTargetX, -- 5475
			self.scavTargetDepth, -- 5475
			s.approachSpeed, -- 5475
			dt, -- 5475
			14, -- 5475
			9, -- 5475
			s.h -- 5475
		) -- 5475
		self.scavX = moved.x -- 5476
		self.scavDepth = moved.depth -- 5477
		if moved.arrived then -- 5478
			self.scavState = "stall" -- 5479
			self.scavT = s.stallTicks + self.scavStallBonus -- 5480
			self.scavStallBonus = 0 -- 5481
			return -- 5482
		end -- 5482
		return -- 5484
	end -- 5484
	if self.scavState == "stall" then -- 5486
		self.scavT = self.scavT - 1 -- 5487
		if self.scavT <= 0 then -- 5488
			self.scavState = "back" -- 5489
		end -- 5489
		return -- 5491
	end -- 5491
	if self.scavState == "back" then -- 5493
		local homeX = math.max( -- 5494
			s.x0, -- 5494
			math.min(s.x1, self.scavX) -- 5494
		) -- 5494
		local moved = self:moveNpcOnPlane( -- 5495
			self.scavX, -- 5495
			self.scavDepth, -- 5495
			homeX, -- 5495
			SCAVENGER_DEPTH, -- 5495
			s.approachSpeed, -- 5495
			dt, -- 5495
			14, -- 5495
			9, -- 5495
			s.h -- 5495
		) -- 5495
		self.scavX = moved.x -- 5496
		self.scavDepth = moved.depth -- 5497
		if moved.arrived then -- 5498
			self.scavDepth = SCAVENGER_DEPTH -- 5499
			self.scavState = "patrol" -- 5500
			return -- 5501
		end -- 5501
		return -- 5503
	end -- 5503
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5505
	if self.scavX >= s.x1 then -- 5506
		self.scavX = s.x1 -- 5507
		self.scavDir = -1 -- 5508
	elseif self.scavX <= s.x0 then -- 5509
		self.scavX = s.x0 -- 5510
		self.scavDir = 1 -- 5511
	end -- 5511
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5513
	if math.abs(depthBack) > 0.5 then -- 5514
		local maxD = s.patrolSpeed * 0.6 * dt -- 5515
		self.scavDepth = self.scavDepth + math.max( -- 5516
			-maxD, -- 5516
			math.min(maxD, depthBack) -- 5516
		) -- 5516
	end -- 5516
end -- 5462
function Play.prototype.stepCart(self, dt, input) -- 5524
	local p = self.player -- 5525
	local c = self.room.cart -- 5526
	if self.gripping then -- 5528
		if not input.interact.held then -- 5529
			self.gripping = false -- 5530
			self:flashSet("松开车把", 0.4) -- 5531
			return -- 5532
		end -- 5532
	else -- 5532
		if not input.interact.pressed then -- 5535
			return -- 5536
		end -- 5536
		if not self:cartHandleInReach(p) then -- 5538
			return -- 5539
		end -- 5539
		local track = c.depth or 0 -- 5541
		if self:limitDepth(p, track) ~= track then -- 5542
			return -- 5543
		end -- 5543
		p.depth = track -- 5545
		p.depthSpeed = 0 -- 5546
		self.gripping = true -- 5547
		self:flashSet("握住车把", 0.4) -- 5548
		return -- 5549
	end -- 5549
	if self.cartDocked then -- 5552
		return -- 5553
	end -- 5553
	local dir = input.moveX -- 5555
	if dir == 0 then -- 5556
		return -- 5557
	end -- 5557
	local lo = math.min(c.startX, c.endX) -- 5559
	local hi = math.max(c.startX, c.endX) -- 5560
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5561
	if next < lo then -- 5562
		next = lo -- 5563
	end -- 5563
	if next > hi then -- 5565
		next = hi -- 5566
	end -- 5566
	local delta = next - self.cartAxle -- 5568
	if delta == 0 then -- 5569
		return -- 5570
	end -- 5570
	self.cartAxle = next -- 5572
	p.x = p.x + delta -- 5573
	p.facing = dir > 0 and 1 or -1 -- 5574
	self:slideX(p, 0) -- 5575
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5576
		self.gripping = false -- 5577
		self:flashSet("跟不上了，脱手", 0.6) -- 5578
		return -- 5579
	end -- 5579
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5581
		self.cartDocked = true -- 5582
		self.gripping = false -- 5583
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5584
		self:flashSet("车轮落窝", 1.2) -- 5585
		if self.room.key == "outside" then -- 5586
			self:finishOutsideCart() -- 5587
		end -- 5587
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5589
		self:flashSet("车轮回到起点", 0.5) -- 5590
	end -- 5590
end -- 5524
function Play.prototype.requestRoom(self, key, reason) -- 5598
	if self.wantRoom ~= "" then -- 5601
		return -- 5602
	end -- 5602
	self.wantRoom = key -- 5604
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5605
end -- 5598
function Play.prototype.checkCarryGate(self) -- 5612
	if self.room.key == "checkpoint" then -- 5613
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5614
			self.carryCartAxle = self.cartAxle -- 5615
			self.carryCartDocked = self.cartDocked -- 5616
			self:requestRoom("gate", "检查站出口") -- 5617
			self:flashSet("出检查站 · 城门", 1.2) -- 5618
		end -- 5618
		return -- 5620
	end -- 5620
	if self.room.key == "outside" then -- 5622
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5625
			self.carryCartAxle = self.cartAxle -- 5626
			self.carryCartDocked = self.cartDocked -- 5627
			self:requestRoom("village", "墙根走完") -- 5628
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5629
		end -- 5629
	end -- 5629
end -- 5612
function Play.prototype.aimAt(self, wx, wy) -- 5636
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5637
	self.aimX = s.x -- 5638
	self.aimY = s.y -- 5639
end -- 5636
function Play.prototype.shoot(self, a) -- 5642
	if self.isCampaign and self.reloadT > 0 then -- 5643
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5644
		return -- 5645
	end -- 5645
	local ox = a.x + a.facing * 8 -- 5647
	local muzzleY = a.y + a.h * 0.72 -- 5648
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5649
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5651
	local dx = aim.x - ox -- 5654
	local dy = aim.y - oy -- 5655
	local len = math.sqrt(dx * dx + dy * dy) -- 5656
	if len < 0.001 then -- 5657
		dx = a.facing -- 5658
		dy = 0 -- 5659
	else -- 5659
		dx = dx / len -- 5661
		dy = dy / len -- 5662
	end -- 5662
	if dx ~= 0 then -- 5664
		a.facing = dx > 0 and 1 or -1 -- 5665
	end -- 5665
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5668
	local hitEnemy = self:raycastEnemies(ray) -- 5669
	local tEnemy = hitEnemy.t -- 5670
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5671
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5672
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5673
	local tWall = solid.t -- 5674
	local rawEffect = self:consumeReloadEffect() -- 5676
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5677
	local reloadEffect = rawEffect -- 5678
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5680
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5681
	self.trace = { -- 5683
		x0 = ox, -- 5683
		y0 = oy, -- 5683
		x1 = ox + dx * t, -- 5683
		y1 = oy + dy * t, -- 5683
		hit = hit -- 5683
	} -- 5683
	self.traceT = 0.12 -- 5684
	self:applyFireDanger(ox) -- 5685
	local killed = false -- 5686
	if hit then -- 5687
		local i = hitEnemy.index -- 5688
		local e = self.enemies[i + 1] -- 5689
		local impactY = oy + dy * tEnemy -- 5690
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5691
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5692
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5693
			local pushRank = self:talentRank("push_force") -- 5694
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5695
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5696
			e.hitT = 0.3 -- 5697
			if reloadEffect == "push" then -- 5698
				local kb = 46 + 24 * pushRank -- 5699
				e.x = math.max( -- 5700
					self.room.minX + 20, -- 5700
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5700
				) -- 5700
				if pushRank > 0 then -- 5701
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5702
				end -- 5702
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5704
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5705
			else -- 5705
				self:flashSet( -- 5707
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5707
					0.8 -- 5707
				) -- 5707
			end -- 5707
			self:emit("shotResolved", { -- 5709
				hit = true, -- 5710
				enemyIndex = i, -- 5710
				enemyX = e.x, -- 5710
				aimX = aim.x, -- 5710
				aimY = aim.y, -- 5710
				impactX = ox + dx * t, -- 5711
				impactY = oy + dy * t, -- 5711
				shield = true -- 5711
			}) -- 5711
			self:beginReload() -- 5713
			return -- 5714
		end -- 5714
		e.alive = false -- 5716
		e.hitT = 0.4 -- 5717
		killed = true -- 5718
		self:flashSet("命中", 0.6) -- 5719
		self:dropFor(e) -- 5720
		local lpRank = self:talentRank("lantern_pierce") -- 5721
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5722
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5723
			self:blindNearby(e, blindRadius, i) -- 5724
		end -- 5724
		if reloadEffect == "push" then -- 5726
			local pushRank = self:talentRank("push_force") -- 5727
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5728
			if pushRank > 0 then -- 5729
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5730
			end -- 5730
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5732
		elseif reloadEffect == "echo" then -- 5733
			local echoRank = self:talentRank("echo_wide") -- 5734
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5735
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5736
		elseif reloadEffect == "light" then -- 5737
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5738
		end -- 5738
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5740
		self:damageProp(solid.box, 1) -- 5741
	else -- 5741
		self:flashSet("打空", 0.35) -- 5743
	end -- 5743
	if self.isCampaign then -- 5745
		self:beginReload() -- 5746
	end -- 5746
	self:emit("shotResolved", { -- 5748
		hit = hit, -- 5749
		enemyIndex = hit and hitEnemy.index or -1, -- 5750
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5751
		aimX = aim.x, -- 5752
		aimY = aim.y, -- 5753
		impactX = ox + dx * t, -- 5754
		impactY = oy + dy * t -- 5755
	}) -- 5755
end -- 5642
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5760
	local i = 0 -- 5761
	do -- 5761
		i = 0 -- 5762
		while i < #self.enemies do -- 5762
			do -- 5762
				if i == skipIndex then -- 5763
					goto __continue965 -- 5764
				end -- 5764
				local e = self.enemies[i + 1] -- 5766
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5767
					goto __continue965 -- 5768
				end -- 5768
				e.warnT = 0 -- 5770
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5771
				local pushDir = e.x >= center.x and 1 or -1 -- 5772
				e.x = math.max( -- 5773
					self.room.minX + 20, -- 5773
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5773
				) -- 5773
			end -- 5773
			::__continue965:: -- 5773
			i = i + 1 -- 5762
		end -- 5762
	end -- 5762
end -- 5760
function Play.prototype.applyFireDanger(self, shotX) -- 5778
	local ____temp_167 = self.isCampaign and self.run.joined -- 5779
	if ____temp_167 then -- 5779
		local ____opt_162 = self.room.campaign -- 5780
		local ____temp_166 = (____opt_162 and ____opt_162.chapter) == "S" -- 5780
		if not ____temp_166 then -- 5780
			local ____opt_164 = self.room.campaign -- 5780
			____temp_166 = (____opt_164 and ____opt_164.chapter) == "C" -- 5780
		end -- 5780
		____temp_167 = ____temp_166 -- 5779
	end -- 5779
	local isStorySc = ____temp_167 -- 5779
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5781
		return -- 5782
	end -- 5782
	local dangerX = shotX -- 5784
	local best = -1 -- 5785
	local bestD = 1000000000 -- 5786
	local i = 0 -- 5787
	do -- 5787
		i = 0 -- 5788
		while i < #self.enemies do -- 5788
			do -- 5788
				local e = self.enemies[i + 1] -- 5789
				if not e.alive then -- 5790
					goto __continue971 -- 5791
				end -- 5791
				local d = math.abs(e.x - self.partner.x) -- 5793
				if d < bestD then -- 5794
					bestD = d -- 5795
					best = i -- 5796
				end -- 5796
			end -- 5796
			::__continue971:: -- 5796
			i = i + 1 -- 5788
		end -- 5788
	end -- 5788
	if best >= 0 then -- 5799
		dangerX = self.enemies[best + 1].x -- 5800
	end -- 5800
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5803
		return -- 5804
	end -- 5804
	local exposed = self:childExposed(dangerX) -- 5806
	local before = self.escort.fear -- 5807
	local dangerId = self.nextDangerId -- 5808
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5809
	self.nextDangerId = self.nextDangerId + 1 -- 5810
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5811
	if after > before then -- 5812
		self:flashSet( -- 5813
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5813
			1 -- 5813
		) -- 5813
	elseif not exposed then -- 5814
		self:flashSet("枪声没够到她", 0.5) -- 5815
	end -- 5815
end -- 5778
function Play.prototype.childExposed(self, dangerX) -- 5820
	local c = self.partner -- 5821
	if not c.alive then -- 5822
		return false -- 5823
	end -- 5823
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5825
		self.boxes, -- 5826
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5826
	) then -- 5826
		return false -- 5827
	end -- 5827
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5829
		return false -- 5830
	end -- 5830
	local toDanger = dangerX - c.x -- 5832
	local toPlayer = self.player.x - c.x -- 5833
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5834
		return false -- 5836
	end -- 5836
	return true -- 5838
end -- 5820
function Play.prototype.raycastEnemies(self, ray) -- 5842
	local best = -1 -- 5843
	local bestI = -1 -- 5844
	do -- 5844
		local i = 0 -- 5845
		while i < #self.enemies do -- 5845
			do -- 5845
				local e = self.enemies[i + 1] -- 5846
				if not e.alive then -- 5847
					goto __continue986 -- 5848
				end -- 5848
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5850
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5851
				if t >= 0 and (best < 0 or t < best) then -- 5852
					best = t -- 5853
					bestI = i -- 5854
				end -- 5854
			end -- 5854
			::__continue986:: -- 5854
			i = i + 1 -- 5845
		end -- 5845
	end -- 5845
	return {t = best, index = bestI} -- 5857
end -- 5842
function Play.prototype.raycastWorld(self, ray) -- 5860
	return self:raycastSolid(ray).t -- 5861
end -- 5860
function Play.prototype.raycastSolid(self, ray) -- 5865
	local best = -1 -- 5866
	local bestBox = nil -- 5867
	for ____, box in ipairs(self.boxes) do -- 5868
		do -- 5868
			if box.broken == true or box.hidden == true then -- 5869
				goto __continue991 -- 5870
			end -- 5870
			local t = hitBox(ray, box) -- 5875
			if t > 2 and (best < 0 or t < best) then -- 5877
				best = t -- 5878
				bestBox = box -- 5879
			end -- 5879
		end -- 5879
		::__continue991:: -- 5879
	end -- 5879
	if ray.dy < 0 then -- 5882
		local t = -ray.y / ray.dy -- 5883
		if t >= 0 and (best < 0 or t < best) then -- 5884
			best = t -- 5885
			bestBox = nil -- 5886
		end -- 5886
	end -- 5886
	return {t = best, box = bestBox} -- 5889
end -- 5865
function Play.prototype.dropFor(self, e) -- 5893
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5894
		return -- 5895
	end -- 5895
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5897
		return -- 5898
	end -- 5898
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5900
	local ____self_pickups_168 = self.pickups -- 5901
	____self_pickups_168[#____self_pickups_168 + 1] = { -- 5901
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5902
		kind = e.drop, -- 5902
		x = e.x, -- 5902
		y = e.y, -- 5902
		depth = e.depth, -- 5903
		label = label .. " ×1" -- 5903
	} -- 5903
	self:log("掉落 " .. label) -- 5905
end -- 5893
function Play.prototype.damageProp(self, b, amount) -- 5909
	if b.breakable == nil or b.broken == true then -- 5910
		return -- 5911
	end -- 5911
	local ____b_breakable_169, ____hp_170 = b.breakable, "hp" -- 5913
	____b_breakable_169[____hp_170] = ____b_breakable_169[____hp_170] - amount -- 5913
	if b.breakable.hp > 0 then -- 5914
		if b.id ~= nil then -- 5915
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5916
			state.hp = b.breakable.hp -- 5917
			self.run.props[b.id] = state -- 5918
		end -- 5918
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5920
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5921
		return -- 5922
	end -- 5922
	b.broken = true -- 5924
	for ____, other in ipairs(self.boxes) do -- 5925
		if other.id ~= nil and other.id == b.id then -- 5926
			other.broken = true -- 5927
		end -- 5927
	end -- 5927
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5930
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5931
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5932
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5933
end -- 5909
function Play.prototype.slideDepth(self, a, distance) -- 5937
	a.depth = self:limitDepth(a, a.depth + distance) -- 5938
end -- 5937
function Play.prototype.limitDepth(self, a, target) -- 5941
	local road = self.room.depth -- 5942
	if road == nil or target == a.depth then -- 5943
		return a.depth -- 5944
	end -- 5944
	local next = math.max( -- 5946
		road.min, -- 5946
		math.min(road.max, target) -- 5946
	) -- 5946
	local half = a.w / 2 -- 5947
	for ____, b in ipairs(self.boxes) do -- 5948
		do -- 5948
			local footprint = b.depth -- 5949
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5950
				goto __continue1010 -- 5954
			end -- 5954
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5956
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5957
			if a.depth <= front and next > front then -- 5958
				next = front -- 5959
			elseif a.depth >= back and next < back then -- 5960
				next = back -- 5961
			end -- 5961
		end -- 5961
		::__continue1010:: -- 5961
	end -- 5961
	return next -- 5964
end -- 5941
function Play.prototype.cartLatchBounds(self) -- 5968
	if self.room.key ~= "outside" or self.cartDocked then -- 5969
		return nil -- 5969
	end -- 5969
	local arch = self.room.arch -- 5970
	local halfWidth = self.room.cart.bodyW / 2 -- 5971
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5972
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5973
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5974
end -- 5968
function Play.prototype.slideX(self, a, dx) -- 5978
	local nx = a.x + dx -- 5979
	local half = a.w / 2 -- 5980
	local room = self.room -- 5981
	nx = math.max( -- 5982
		room.minX + half, -- 5982
		math.min(room.maxX - half, nx) -- 5982
	) -- 5982
	local i = 0 -- 5983
	do -- 5983
		i = 0 -- 5984
		while i < #self.boxes do -- 5984
			do -- 5984
				local b = self.boxes[i + 1] -- 5985
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5986
					goto __continue1019 -- 5987
				end -- 5987
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5989
					goto __continue1019 -- 5990
				end -- 5990
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5992
					goto __continue1019 -- 5993
				end -- 5993
				if nx + half > b.x0 and nx - half < b.x1 then -- 5995
					if a.x <= b.x0 then -- 5996
						nx = b.x0 - half -- 5997
					elseif a.x >= b.x1 then -- 5998
						nx = b.x1 + half -- 5999
					else -- 5999
						nx = a.x -- 6001
					end -- 6001
				end -- 6001
			end -- 6001
			::__continue1019:: -- 6001
			i = i + 1 -- 5984
		end -- 5984
	end -- 5984
	local latch = self:cartLatchBounds() -- 6005
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6006
		if a.x <= latch.x then -- 6009
			nx = latch.x - half -- 6010
		elseif a.x >= latch.x + latch.width then -- 6011
			nx = latch.x + latch.width + half -- 6012
		else -- 6012
			nx = a.x -- 6014
		end -- 6014
	end -- 6014
	a.x = nx -- 6017
end -- 5978
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6021
	local gMul = 1 -- 6022
	if usePlayerFeel == true then -- 6023
		if self.jumpCutActive and a.vy > 80 then -- 6024
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6026
		end -- 6026
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6028
			gMul = 0.8 -- 6029
		elseif not a.onGround and a.vy < -55 then -- 6030
			gMul = 1.24 -- 6031
		end -- 6031
	end -- 6031
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6034
	if a.vy < -900 then -- 6035
		a.vy = -900 -- 6036
	end -- 6036
	local ny = a.y + a.vy * dt -- 6038
	local half = a.w / 2 -- 6039
	if a.vy <= 0 then -- 6040
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6042
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6043
		local ground = self:groundAt( -- 6044
			a.x, -- 6044
			a.y + 0.5 + reach, -- 6044
			half, -- 6044
			a.depth, -- 6044
			crouchRise -- 6044
		) -- 6044
		if ny <= ground then -- 6045
			ny = ground -- 6046
			a.vy = 0 -- 6047
			a.onGround = true -- 6048
		else -- 6048
			a.onGround = false -- 6050
		end -- 6050
	else -- 6050
		a.onGround = false -- 6053
		local i = 0 -- 6054
		do -- 6054
			i = 0 -- 6055
			while i < #self.boxes do -- 6055
				do -- 6055
					local b = self.boxes[i + 1] -- 6056
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6057
						goto __continue1042 -- 6058
					end -- 6058
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6060
						goto __continue1042 -- 6061
					end -- 6061
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6063
						goto __continue1042 -- 6064
					end -- 6064
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6066
						ny = b.y0 - a.h -- 6067
						a.vy = 0 -- 6068
					end -- 6068
				end -- 6068
				::__continue1042:: -- 6068
				i = i + 1 -- 6055
			end -- 6055
		end -- 6055
	end -- 6055
	a.y = ny -- 6072
end -- 6021
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6076
	if depth == nil then -- 6076
		depth = 0 -- 6076
	end -- 6076
	if crouchRise == nil then -- 6076
		crouchRise = 0 -- 6076
	end -- 6076
	local g = -9999 -- 6077
	local i = 0 -- 6078
	do -- 6078
		i = 0 -- 6079
		while i < #self.floors do -- 6079
			local f = self.floors[i + 1] -- 6080
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6081
				g = f.y1 -- 6083
			end -- 6083
			i = i + 1 -- 6079
		end -- 6079
	end -- 6079
	do -- 6079
		i = 0 -- 6086
		while i < #self.boxes do -- 6086
			do -- 6086
				local b = self.boxes[i + 1] -- 6087
				if b.broken == true or b.hidden == true or b.soft == true then -- 6088
					goto __continue1052 -- 6089
				end -- 6089
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6091
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6092
					g = b.y1 -- 6094
				end -- 6094
			end -- 6094
			::__continue1052:: -- 6094
			i = i + 1 -- 6086
		end -- 6086
	end -- 6086
	return g -- 6097
end -- 6076
function Play.prototype.updateCamera(self, dt) -- 6100
	local p = self.player -- 6101
	local tx = p.x + p.facing * 30 -- 6102
	local ty = p.y + CAM_LOOK_UP -- 6103
	local k = math.min(1, CAM_FOLLOW * dt) -- 6104
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6105
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6106
end -- 6100
function Play.prototype.clampCamera(self, w, h) -- 6110
	local room = self.room -- 6111
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6112
	local spanX = room.maxX - room.minX -- 6113
	if spanX <= halfW * 2 then -- 6114
		self.cam.x = (room.minX + room.maxX) / 2 -- 6115
	else -- 6115
		self.cam.x = math.max( -- 6117
			room.minX + halfW, -- 6117
			math.min(room.maxX - halfW, self.cam.x) -- 6117
		) -- 6117
	end -- 6117
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6120
	local spanY = room.height -- 6121
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6122
	if spanY <= halfH * 2 then -- 6123
		self.cam.y = camY -- 6124
	else -- 6124
		self.cam.y = math.max( -- 6126
			camY, -- 6126
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6126
		) -- 6126
	end -- 6126
end -- 6110
function Play.prototype.flashSet(self, text, t) -- 6130
	self.flash = text -- 6131
	self.flashT = t -- 6132
end -- 6130
function Play.prototype.statusText(self) -- 6136
	local p = self.player -- 6137
	local parts = {} -- 6138
	local who = self.childMode and "小满" or "周戍" -- 6139
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6140
	if self.room.key == "prologue" then -- 6142
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6143
		if self.phase == "prologue-wake" then -- 6144
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6145
		elseif self.phase == "prologue-shadow" then -- 6146
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6147
		elseif self.phase == "prologue-escape" then -- 6148
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6149
		elseif self.phase == "prologue-hide" then -- 6150
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6151
		elseif self.phase == "prologue-wait" then -- 6152
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6153
		elseif self.phase == "prologue-give" then -- 6154
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6155
		else -- 6155
			parts[#parts + 1] = "跟随" -- 6157
		end -- 6157
		if self.paused then -- 6159
			parts[#parts + 1] = "已暂停" -- 6160
		end -- 6160
		return table.concat(parts, " · ") -- 6162
	end -- 6162
	if self.room.key == "street" then -- 6164
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6165
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6166
		if self.paused then -- 6167
			parts[#parts + 1] = "已暂停" -- 6168
		end -- 6168
		return table.concat(parts, " · ") -- 6170
	end -- 6170
	if self.room.key == "gate" then -- 6172
		local ____temp_171 -- 6173
		if self.room.story == nil then -- 6173
			____temp_171 = nil -- 6173
		else -- 6173
			____temp_171 = self.room.story.gate -- 6173
		end -- 6173
		local g = ____temp_171 -- 6173
		if g ~= nil then -- 6174
			parts[#parts + 1] = self:gateLabel() -- 6175
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6176
				0, -- 6177
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6177
			))) .. " 秒" -- 6177
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6178
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6179
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6180
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6181
			if self.gateFailCount > 0 then -- 6182
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6183
			end -- 6183
			if self.flash ~= "" then -- 6185
				parts[#parts + 1] = self.flash -- 6186
			end -- 6186
		end -- 6186
		if self.paused then -- 6189
			parts[#parts + 1] = "已暂停" -- 6190
		end -- 6190
		return table.concat(parts, " · ") -- 6192
	end -- 6192
	if self.room.key == "forest" then -- 6194
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6195
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6196
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6197
		if self.caughtT > 0 then -- 6198
			parts[#parts + 1] = "复位中" -- 6199
		end -- 6199
		if self.paused then -- 6201
			parts[#parts + 1] = "已暂停" -- 6202
		end -- 6202
		return table.concat(parts, " · ") -- 6204
	end -- 6204
	if self.room.key == "tower" then -- 6206
		if self.phase == "tower-wait" then -- 6207
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6208
		elseif self.phase == "tower-knock" then -- 6209
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6210
		elseif self.phase == "tower-enter" then -- 6211
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6212
		elseif self.phase == "tower-desk" then -- 6213
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6214
		elseif self.phase == "tower-given" then -- 6215
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6216
		else -- 6216
			parts[#parts + 1] = "片尾" -- 6218
		end -- 6218
		if self.paused then -- 6220
			parts[#parts + 1] = "已暂停" -- 6221
		end -- 6221
		return table.concat(parts, " · ") -- 6223
	end -- 6223
	if self.room.key == "village" then -- 6225
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6226
		if self.hasBottle then -- 6227
			parts[#parts + 1] = "有瓶" -- 6228
		elseif self.bottleFly ~= nil then -- 6229
			parts[#parts + 1] = "瓶在飞" -- 6230
		else -- 6230
			parts[#parts + 1] = "空手" -- 6232
		end -- 6232
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6234
		if self.scavChase then -- 6235
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6236
		end -- 6236
		if self.passed then -- 6238
			parts[#parts + 1] = "已过通行线" -- 6239
		end -- 6239
		if self.paused then -- 6241
			parts[#parts + 1] = "已暂停" -- 6242
		end -- 6242
		return table.concat(parts, " · ") -- 6244
	end -- 6244
	local isChild = self.childMode -- 6247
	if isChild then -- 6248
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6249
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6250
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6251
	else -- 6251
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6253
		if p.rollT > 0 then -- 6254
			parts[#parts + 1] = "翻滚中" -- 6255
		end -- 6255
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6257
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6258
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6259
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6260
	end -- 6260
	if self.checkpoint >= 0 then -- 6262
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6263
	end -- 6263
	if self.paused then -- 6265
		parts[#parts + 1] = "已暂停" -- 6266
	end -- 6266
	return table.concat(parts, " · ") -- 6268
end -- 6136
function Play.prototype.aliveEnemies(self) -- 6272
	local n = 0 -- 6273
	local i = 0 -- 6274
	do -- 6274
		i = 0 -- 6275
		while i < #self.enemies do -- 6275
			if self.enemies[i + 1].alive then -- 6276
				n = n + 1 -- 6277
			end -- 6277
			i = i + 1 -- 6275
		end -- 6275
	end -- 6275
	return n -- 6280
end -- 6272
function Play.prototype.threatened(self) -- 6285
	do -- 6285
		local i = 0 -- 6286
		while i < #self.enemies do -- 6286
			local e = self.enemies[i + 1] -- 6287
			if e.alive and e.warnT > 0 then -- 6288
				return true -- 6289
			end -- 6289
			i = i + 1 -- 6286
		end -- 6286
	end -- 6286
	return false -- 6292
end -- 6285
function Play.prototype.gateSecondsLeft(self) -- 6295
	local ____temp_172 -- 6296
	if self.room.story == nil then -- 6296
		____temp_172 = nil -- 6296
	else -- 6296
		____temp_172 = self.room.story.gate -- 6296
	end -- 6296
	local g = ____temp_172 -- 6296
	if g == nil then -- 6297
		return 0 -- 6298
	end -- 6298
	return math.max( -- 6300
		0, -- 6300
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6300
	) -- 6300
end -- 6295
function Play.prototype.gateLabel(self) -- 6303
	if self.phase == "gate-idle" then -- 6304
		return "待就位" -- 6305
	end -- 6305
	if self.phase == "gate-hold" then -- 6307
		return "守点中" -- 6308
	end -- 6308
	if self.phase == "gate-send" then -- 6310
		return "送别" -- 6311
	end -- 6311
	if self.phase == "gate-farewell" then -- 6313
		return "嘱咐 " .. tostring(self.phaseTick) -- 6314
	end -- 6314
	if self.phase == "gate-count" then -- 6316
		return "数数 " .. tostring(self.countTick) -- 6317
	end -- 6317
	return "她走" -- 6319
end -- 6303
function Play.prototype.dogLabel(self) -- 6323
	if self.dogState == "ear" then -- 6324
		return "转耳" -- 6325
	end -- 6325
	if self.dogState == "chase" then -- 6327
		return "追" -- 6328
	end -- 6328
	if self.dogState == "sniff" then -- 6330
		return "停" -- 6331
	end -- 6331
	if self.dogState == "back" then -- 6333
		return "回线" -- 6334
	end -- 6334
	return "巡逻" -- 6336
end -- 6323
function Play.prototype.doorXOf(self) -- 6339
	local ____temp_173 -- 6340
	if self.room.story == nil then -- 6340
		____temp_173 = nil -- 6340
	else -- 6340
		____temp_173 = self.room.story.tower -- 6340
	end -- 6340
	local t = ____temp_173 -- 6340
	return t == nil and 0 or t.doorX -- 6341
end -- 6339
function Play.prototype.scavLabel(self) -- 6345
	if self.scavState == "chase" then -- 6346
		return "追" -- 6347
	end -- 6347
	if self.scavState == "turn" then -- 6349
		return "转头" -- 6350
	end -- 6350
	if self.scavState == "walk" then -- 6352
		return "赶来" -- 6353
	end -- 6353
	if self.scavState == "stall" then -- 6355
		return "停住" -- 6356
	end -- 6356
	if self.scavState == "back" then -- 6358
		return "回位" -- 6359
	end -- 6359
	return "巡逻" -- 6361
end -- 6345
function Play.prototype.hintText(self) -- 6365
	if self.paused then -- 6366
		return "Esc 继续 · R 重置" -- 6367
	end -- 6367
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6371
		if self:threatened() then -- 6372
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6373
		end -- 6373
		if self.coverHug then -- 6375
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6376
		end -- 6376
		if self.coverNear then -- 6378
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6379
		end -- 6379
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6381
	end -- 6381
	if self.flash ~= "" then -- 6383
		return self.flash -- 6384
	end -- 6384
	if self.room.key == "prologue" then -- 6386
		if self.phase == "prologue-wake" then -- 6387
			return "父亲在门外唤 · 小满睁眼" -- 6388
		end -- 6388
		if self.phase == "prologue-shadow" then -- 6390
			return "墙上两道人影 · 碗滚到脚边" -- 6391
		end -- 6391
		if self.phase == "prologue-escape" then -- 6393
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6394
		end -- 6394
		if self.phase == "prologue-hide" then -- 6396
			return "柜门合上 · 屏住呼吸" -- 6397
		end -- 6397
		if self.phase == "prologue-wait" then -- 6399
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6400
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6401
		end -- 6401
		if self.phase == "prologue-give" then -- 6403
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6404
		end -- 6404
		return "她跟着你了 · 两人一起走到门口 680" -- 6406
	end -- 6406
	if self.room.key == "street" then -- 6408
		if self:aliveEnemies() > 0 then -- 6409
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6410
		end -- 6410
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6412
	end -- 6412
	if self.room.key == "gate" then -- 6414
		local ____temp_174 -- 6415
		if self.room.story == nil then -- 6415
			____temp_174 = nil -- 6415
		else -- 6415
			____temp_174 = self.room.story.gate -- 6415
		end -- 6415
		local g = ____temp_174 -- 6415
		if g ~= nil then -- 6416
			if self.phase == "gate-idle" then -- 6417
				if self.gateNeedConfirm then -- 6418
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6419
				end -- 6419
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6421
			end -- 6421
			if self.phase == "gate-hold" then -- 6423
				if self.coveredFlash > 0 then -- 6424
					return "掩体挡下了这一枪 · 别露头" -- 6425
				end -- 6425
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6427
			end -- 6427
			if self.phase == "gate-send" then -- 6429
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6430
			end -- 6430
			if self.phase == "gate-farewell" then -- 6432
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6433
			end -- 6433
			if self.phase == "gate-count" then -- 6435
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6436
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6437
				end -- 6437
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6439
			end -- 6439
			return "她自己走 · 跟着出城门 1120" -- 6441
		end -- 6441
	end -- 6441
	if self.room.key == "forest" then -- 6444
		if self.dogState == "chase" then -- 6445
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6446
		end -- 6446
		if self.dogState == "ear" then -- 6448
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6449
		end -- 6449
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6451
	end -- 6451
	if self.room.key == "tower" then -- 6453
		if self.phase == "tower-wait" then -- 6454
			return "走到门前 445 点一次 E 敲两下" -- 6455
		end -- 6455
		if self.phase == "tower-knock" then -- 6457
			return "敲两下 · 等门开" -- 6458
		end -- 6458
		if self.phase == "tower-given" then -- 6460
			return "递交针套和纸条 · 看登记簿最后一行" -- 6461
		end -- 6461
		return "片尾 · 点 E 再玩一次，回到序章" -- 6463
	end -- 6463
	if self.room.key == "village" then -- 6465
		if self.bottleFly ~= nil then -- 6466
			return "等瓶子落地 · 触地才发声" -- 6467
		end -- 6467
		if self.hasBottle then -- 6469
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6470
		end -- 6470
		if self.passed then -- 6472
			return "右侧暗渠口 · 蹲下向后墙走" -- 6473
		end -- 6473
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6475
	end -- 6475
	if self.room.key == "outside" then -- 6477
		if self.focusCart then -- 6478
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6479
		end -- 6479
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6481
	end -- 6481
	if self.escort.state == "frozen" then -- 6483
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6484
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6485
		end -- 6485
		return "小满吓住了 · 走过去，靠近再点 E" -- 6487
	end -- 6487
	if self.escort.state == "calming" then -- 6489
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6490
	end -- 6490
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6492
end -- 6365
__TS__SetDescriptor( -- 6365
	Play.prototype, -- 6365
	"paused", -- 6365
	{ -- 6365
		get = function(self) -- 6365
			return self.isPaused -- 670
		end, -- 670
		set = function(self, value) -- 671
			self.isPaused = value -- 672
			if value then -- 673
				self.jumpBufT = 0 -- 673
			end -- 673
		end -- 673
	}, -- 673
	true -- 673
) -- 673
return ____exports -- 673
