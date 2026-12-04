-- [ts]: play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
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
function makeActor(room, index) -- 6888
	local sp = room.spawns -- 6889
	if index < 0 or index >= #sp then -- 6889
		return { -- 6891
			x = 0, -- 6891
			y = 0, -- 6891
			depth = 0, -- 6891
			depthSpeed = 0, -- 6891
			vx = 0, -- 6891
			vy = 0, -- 6891
			w = CHILD_W, -- 6891
			h = CHILD_H, -- 6891
			onGround = true, -- 6891
			facing = 1, -- 6891
			crouch = false, -- 6891
			rollT = 0, -- 6891
			covered = false, -- 6891
			alive = false -- 6891
		} -- 6891
	end -- 6891
	local s = sp[index + 1] -- 6893
	local child = s.h < SOLDIER_H -- 6894
	local ground = room.depth -- 6895
	local depth = ground == nil and 0 or math.max( -- 6896
		ground.min, -- 6896
		math.min(ground.max, s.depth or 0) -- 6896
	) -- 6896
	return { -- 6897
		x = s.x, -- 6898
		y = s.y, -- 6898
		depth = depth, -- 6898
		depthSpeed = 0, -- 6898
		vx = 0, -- 6898
		vy = 0, -- 6898
		w = child and CHILD_W or SOLDIER_W, -- 6899
		h = child and CHILD_H or SOLDIER_H, -- 6900
		onGround = true, -- 6901
		facing = 1, -- 6901
		crouch = false, -- 6901
		rollT = 0, -- 6901
		covered = false, -- 6901
		alive = true -- 6901
	} -- 6901
end -- 6901
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6906
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6907
end -- 6906
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6914
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6915
end -- 6914
function rayInterval(origin, direction, min, max) -- 6922
	if direction == 0 then -- 6922
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6924
	end -- 6924
	local a = (min - origin) / direction -- 6926
	local b = (max - origin) / direction -- 6927
	return { -- 6928
		min = math.min(a, b), -- 6928
		max = math.max(a, b) -- 6928
	} -- 6928
end -- 6928
function hitBox(ray, box) -- 6932
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6933
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6934
	local enter = math.max(0, x.min, y.min) -- 6935
	local leave = math.min(99999, x.max, y.max) -- 6936
	if box.depth ~= nil then -- 6936
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6938
		enter = math.max(enter, depth.min) -- 6939
		leave = math.min(leave, depth.max) -- 6940
	end -- 6940
	return leave >= enter and enter or -1 -- 6942
end -- 6942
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
function Play.prototype.____constructor(self, room, resume, run) -- 696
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
	self.gateCountDoneEmitted = false -- 608
	self.gateBarrierFlashCd = 0 -- 610
	self.handTicks = 0 -- 612
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 614
	self.handArmed = false -- 616
	self.handDone = false -- 618
	self.lineSaid = false -- 619
	self.tied = false -- 621
	self.pathDone = false -- 623
	self.carryOn = false -- 625
	self.escortDone = false -- 627
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 631
	self.escapeRemaining = 0 -- 633
	self.escapeRetryCount = 0 -- 635
	self.introTick = 0 -- 637
	self.reloadOpen = false -- 641
	self.reloadAnswerTicks = 0 -- 643
	self.reloadWorldTicks = 0 -- 645
	self.reloadPath = {RELOAD_START} -- 647
	self.reloadPendingEffect = "" -- 649
	self.reloadTryCount = 0 -- 651
	self.talentModalActive = false -- 654
	self.useEscortDeathSummary = false -- 655
	self.escortFailed = false -- 656
	self.escortFailedTicks = 0 -- 657
	self.escortSummary = nil -- 658
	self.fieldWedgeSeq = 0 -- 666
	self.coyoteT = 0 -- 669
	self.jumpBufT = 0 -- 670
	self.bufferedJumpReleased = false -- 671
	self.playerJumped = false -- 672
	self.jumpCutActive = false -- 673
	self.isPaused = false -- 675
	self.ticks = 0 -- 682
	self.view = {zoom = 1, ox = 0, oy = 0} -- 684
	self.ox = 0 -- 686
	self.aimX = 0 -- 688
	self.aimY = 0 -- 689
	self.viewW = 0 -- 691
	self.viewH = 0 -- 692
	self.ox = room.originX -- 698
	self.room = withOrigin(room) -- 699
	local wr = self.room -- 700
	self.run = run or createRun() -- 701
	self.inventory = self.run.inventory -- 702
	self.archive = self.run.archive -- 703
	local story = self.run.story -- 704
	local savedEq = story.equippedWeapon -- 705
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 705
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 707
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 707
		self.equippedWeapon = savedEq -- 709
	else -- 709
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 711
	end -- 711
	self.isCampaign = wr.campaign ~= nil -- 713
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 714
	self:buildWorld() -- 715
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 718
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 720
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 721
	local soloRoom = wr.key == "museum" -- 723
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 724
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 725
	self.player = makeActor(wr, playerIdx) -- 726
	self.partner = makeActor(wr, partnerIdx) -- 727
	self.phase = phaseOf(wr.key) -- 728
	if soloRoom then -- 728
		if self.run.source == "chapter" then -- 728
			self.phase = "museum-cabinet" -- 732
		else -- 732
			local mp = self.archive.museumPhase -- 735
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 736
		end -- 736
	end -- 736
	if wr.story ~= nil then -- 736
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 743
	end -- 743
	self.dogDepth = DOG_DEPTH -- 745
	self.dogTargetDepth = DOG_DEPTH -- 746
	self.cam.x = self.player.x -- 747
	self.cam.y = self.player.y + CAM_LOOK_UP -- 748
	self.cartAxle = wr.cart.startX -- 749
	self.escort = __TS__New( -- 750
		Escort, -- 750
		safeAnchorX(wr.marks) -- 750
	) -- 750
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 751
	self.scavDepth = SCAVENGER_DEPTH -- 752
	self.scavTargetDepth = SCAVENGER_DEPTH -- 753
	if self.isCampaign then -- 753
		self:setupCampaign() -- 755
	else -- 755
		self:buildEnemies() -- 757
	end -- 757
	if resume ~= nil and resume.checkpoint > 0 then -- 757
		self.checkpoint = resume.checkpoint -- 761
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 761
			self.cartAxle = self.room.cart.endX -- 763
			self.cartDocked = true -- 764
			self.player.x = self.ox + 380 -- 767
			self.player.y = 0 -- 768
			self.player.vy = 0 -- 769
			self.player.onGround = true -- 770
			self.cam.x = self.player.x -- 771
			self.cam.y = self.player.y + CAM_LOOK_UP -- 772
		end -- 772
	end -- 772
	self:restoreStory() -- 775
end -- 696
function Play.prototype.towerEndReady(self) -- 554
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 555
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 556
end -- 554
function Play.prototype.recipeViews(self) -- 788
	local out = {} -- 789
	local i = 0 -- 790
	do -- 790
		i = 0 -- 791
		while i < #CRAFT_RECIPES do -- 791
			local r = CRAFT_RECIPES[i + 1] -- 792
			local cost = {} -- 793
			if r.cost.wood ~= nil then -- 793
				cost.wood = r.cost.wood -- 795
			end -- 795
			if r.cost.bell ~= nil then -- 795
				cost.bell = r.cost.bell -- 798
			end -- 798
			out[#out + 1] = { -- 800
				id = r.id, -- 801
				name = r.name, -- 802
				desc = r.desc, -- 803
				enhancedEffect = r.enhancedEffect, -- 804
				cost = cost, -- 805
				crafted = self.run.story.craftedWeapon == r.id -- 806
			} -- 806
			i = i + 1 -- 791
		end -- 791
	end -- 791
	if self.archive.artifactOwned then -- 791
		out[#out + 1] = { -- 811
			id = ARTIFACT_WEAPON_ID, -- 812
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 813
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 814
			enhancedEffect = "light", -- 815
			cost = {}, -- 816
			crafted = true -- 817
		} -- 817
	end -- 817
	return out -- 820
end -- 788
function Play.prototype.syncCraftBench(self) -- 824
	local view = self.craftBench -- 825
	local inv = self.run.inventory -- 826
	view.inventory = { -- 827
		wood = inv.wood, -- 827
		bell = inv.bell, -- 827
		scrap = inv.scrap, -- 827
		wedge = inv.wedge, -- 827
		ammo = inv.ammo -- 827
	} -- 827
	view.recipes = self:recipeViews() -- 828
	view.equippedWeapon = self.equippedWeapon -- 829
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 830
	if view.justCraftedTimer > 0 then -- 830
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 832
	end -- 832
end -- 824
function Play.prototype.inCraftBenchReach(self) -- 836
	local x = self.player.x - self.room.minX -- 837
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 838
end -- 836
function Play.prototype.openCraftBench(self) -- 842
	if self.room.key ~= "escort3" or self.craftBench.active then -- 842
		return -- 844
	end -- 844
	self.jumpBufT = 0 -- 846
	self.craftBench.active = true -- 847
	self.carryOn = false -- 848
	self.run.story.carry = false -- 849
	self.player.vx = 0 -- 850
	self.player.vy = 0 -- 851
	self.craftBench.justCraftedTimer = 0 -- 852
	self:syncCraftBench() -- 853
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 854
	self:log("开工台") -- 855
	self:emit( -- 856
		"benchOpen", -- 856
		{ -- 856
			recipes = __TS__ArrayMap( -- 857
				self.craftBench.recipes, -- 857
				function(____, r) return r.id end -- 857
			), -- 857
			inventory = self.craftBench.inventory, -- 858
			carry = self.carryOn -- 859
		} -- 859
	) -- 859
end -- 842
function Play.prototype.closeCraftBench(self) -- 864
	if not self.craftBench.active then -- 864
		return -- 866
	end -- 866
	self.craftBench.active = false -- 868
	self.craftBench.justCraftedTimer = 0 -- 869
	self.carryOn = true -- 870
	self.run.story.carry = true -- 871
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 872
	self:log("离站背起") -- 873
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 874
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 874
		self:triggerDeferredEscort3Draft() -- 876
	end -- 876
end -- 864
function Play.prototype.triggerDeferredEscort3Draft(self) -- 881
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 881
		return false -- 883
	end -- 883
	if self.run.story.talents == nil then -- 883
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 886
	end -- 886
	local st = self.run.story.talents -- 888
	if not st.deferred and st.room == "escort3" then -- 888
		return false -- 890
	end -- 890
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 892
	if self.useEscortDeathSummary and #st.offers > 0 then -- 892
		self.jumpBufT = 0 -- 894
		self.talentModalActive = true -- 895
	end -- 895
	self.sessionDirty = true -- 897
	return #st.offers > 0 -- 898
end -- 881
function Play.prototype.openTalentDraft(self) -- 902
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 902
		self.jumpBufT = 0 -- 904
		self.talentModalActive = true -- 905
	end -- 905
end -- 902
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 913
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 913
		return false -- 915
	end -- 915
	local recipe = findRecipe(recipeId) -- 917
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 917
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 919
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 920
		return false -- 921
	end -- 921
	local missing = missingMaterials(self.run.inventory, recipe) -- 923
	if #missing > 0 then -- 923
		self:flashSet( -- 925
			"缺料 · " .. table.concat(missing, " / "), -- 925
			1.6 -- 925
		) -- 925
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 926
		return false -- 927
	end -- 927
	payMaterials(self.run.inventory, recipe) -- 929
	self.handledCraftRequests[requestId] = true -- 930
	self.run.story.craftedWeapon = recipe.id -- 931
	self.run.story.equippedWeapon = recipe.id -- 932
	self.equippedWeapon = recipe.id -- 933
	self.sessionDirty = true -- 934
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 935
	self.craftBench.firstCraftDone = true -- 936
	self:syncCraftBench() -- 937
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 938
	self:log("改制 " .. recipe.id) -- 939
	self:emit("benchCraft", { -- 940
		recipeId = recipe.id, -- 941
		weapon = recipe.id, -- 942
		effect = recipe.enhancedEffect, -- 943
		wood = self.run.inventory.wood, -- 944
		bell = self.run.inventory.bell -- 945
	}) -- 945
	return true -- 947
end -- 913
function Play.prototype.equipWeapon(self, weaponId) -- 951
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 952
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 952
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 954
		return false -- 955
	end -- 955
	self.equippedWeapon = weaponId -- 957
	self.run.story.equippedWeapon = weaponId -- 958
	self.sessionDirty = true -- 959
	self:syncCraftBench() -- 960
	self:flashSet( -- 961
		"已装备 " .. weaponNameOf(weaponId), -- 961
		1 -- 961
	) -- 961
	self:emit("benchEquip", {weapon = weaponId}) -- 962
	return true -- 963
end -- 951
function Play.prototype.toggleArtifactWeapon(self) -- 967
	if not self.archive.artifactOwned or self.childMode then -- 967
		return false -- 969
	end -- 969
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 969
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 972
		return self:equipWeapon(fallback) -- 973
	end -- 973
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 975
end -- 967
function Play.prototype.exportSession(self) -- 979
	self:syncStory() -- 980
	local story = self.run.story -- 981
	local inv = self.run.inventory -- 982
	local taken = {} -- 983
	for k in pairs(self.run.taken) do -- 984
		if self.run.taken[k] == true then -- 984
			taken[#taken + 1] = k -- 986
		end -- 986
	end -- 986
	local segments = {} -- 989
	for k in pairs(story.segments) do -- 990
		if story.segments[k] == true then -- 990
			segments[#segments + 1] = k -- 992
		end -- 992
	end -- 992
	local props = {} -- 995
	for k in pairs(self.run.props) do -- 996
		local st = self.run.props[k] -- 997
		if st ~= nil then -- 997
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 999
		end -- 999
	end -- 999
	local talentRanks = {} -- 1008
	if story.talents ~= nil then -- 1008
		local ti = 0 -- 1010
		do -- 1010
			ti = 0 -- 1011
			while ti < #ALL_TALENTS do -- 1011
				local tid = ALL_TALENTS[ti + 1] -- 1012
				local rk = story.talents.ranks[tid] or 0 -- 1013
				if rk > 0 then -- 1013
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1015
				end -- 1015
				ti = ti + 1 -- 1011
			end -- 1011
		end -- 1011
	end -- 1011
	local ____temp_7 = self.escortFailed and "escort1" or self.room.key -- 1021
	local ____temp_8 = self.escortFailed and 0 or self.checkpoint -- 1022
	local ____self_run_seed_9 = self.run.seed -- 1023
	local ____story_route_10 = story.route -- 1024
	local ____story_hp_11 = story.hp -- 1025
	local ____story_maxHp_12 = story.maxHp -- 1026
	local ____story_hpAtGate_13 = story.hpAtGate -- 1027
	local ____story_maxHpAtGate_14 = story.maxHpAtGate -- 1028
	local ____story_settled_15 = story.settled -- 1029
	local ____self_phase_16 = self.phase -- 1030
	local ____story_countTick_17 = story.countTick -- 1031
	local ____story_phaseTick_18 = story.phaseTick -- 1032
	local ____story_handTicks_19 = story.handTicks -- 1033
	local ____story_handDone_20 = story.handDone -- 1034
	local ____story_lineSaid_21 = story.lineSaid -- 1035
	local ____story_tied_22 = story.tied -- 1036
	local ____story_carry_23 = story.carry -- 1037
	local ____story_escortDone_24 = story.escortDone -- 1038
	local ____story_craftedWeapon_25 = story.craftedWeapon -- 1039
	local ____self_equippedWeapon_26 = self.equippedWeapon -- 1040
	local ____inv_wood_27 = inv.wood -- 1041
	local ____inv_bell_28 = inv.bell -- 1042
	local ____inv_scrap_29 = inv.scrap -- 1043
	local ____inv_wedge_30 = inv.wedge -- 1044
	local ____inv_ammo_31 = inv.ammo -- 1045
	local ____inv_shield_32 = inv.shield -- 1046
	local ____inv_pass_33 = inv.pass -- 1047
	local ____inv_quickbelt_34 = inv.quickbelt -- 1048
	local ____taken_35 = taken -- 1049
	local ____segments_36 = segments -- 1050
	local ____self_cartAxle_37 = self.cartAxle -- 1051
	local ____self_cartDocked_38 = self.cartDocked -- 1052
	local ____self_run_route_39 = self.run.route -- 1053
	local ____self_run_joined_40 = self.run.joined -- 1054
	local ____self_run_c1Latch_41 = self.run.c1Latch -- 1055
	local ____self_run_c2Latch_42 = self.run.c2Latch -- 1056
	local ____temp_43 = story.talents ~= nil and story.talents.randomState or 0 -- 1057
	local ____temp_44 = story.talents ~= nil and story.talents.room or "" -- 1058
	local ____temp_45 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1059
	local ____talentRanks_46 = talentRanks -- 1060
	local ____temp_47 = story.talents ~= nil and story.talents.attempt or 1 -- 1061
	local ____temp_48 = story.talents ~= nil and story.talents.variant or 0 -- 1062
	local ____temp_0 -- 1063
	if story.talents ~= nil then -- 1063
		____temp_0 = story.talents.deferred -- 1063
	else -- 1063
		____temp_0 = false -- 1063
	end -- 1063
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1064
	local ____temp_50 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1065
	local ____temp_51 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1066
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1067
	local ____props_53 = props -- 1068
	local ____table_escortFailed_1 -- 1069
	if self.escortFailed then -- 1069
		____table_escortFailed_1 = nil -- 1069
	else -- 1069
		____table_escortFailed_1 = self.player.x -- 1069
	end -- 1069
	local ____table_escortFailed_2 -- 1070
	if self.escortFailed then -- 1070
		____table_escortFailed_2 = nil -- 1070
	else -- 1070
		____table_escortFailed_2 = self.player.y -- 1070
	end -- 1070
	local ____table_escortFailed_3 -- 1071
	if self.escortFailed then -- 1071
		____table_escortFailed_3 = nil -- 1071
	else -- 1071
		____table_escortFailed_3 = self.player.depth -- 1071
	end -- 1071
	local ____temp_4 -- 1072
	if self.escortFailed or not self.partner.alive then -- 1072
		____temp_4 = nil -- 1072
	else -- 1072
		____temp_4 = self.partner.x -- 1072
	end -- 1072
	local ____temp_5 -- 1073
	if self.escortFailed or not self.partner.alive then -- 1073
		____temp_5 = nil -- 1073
	else -- 1073
		____temp_5 = self.partner.y -- 1073
	end -- 1073
	local ____temp_6 -- 1074
	if self.escortFailed or not self.partner.alive then -- 1074
		____temp_6 = nil -- 1074
	else -- 1074
		____temp_6 = self.partner.depth -- 1074
	end -- 1074
	return { -- 1019
		roomKey = ____temp_7, -- 1021
		checkpoint = ____temp_8, -- 1022
		seed = ____self_run_seed_9, -- 1023
		route = ____story_route_10, -- 1024
		hp = ____story_hp_11, -- 1025
		maxHp = ____story_maxHp_12, -- 1026
		hpAtGate = ____story_hpAtGate_13, -- 1027
		maxHpAtGate = ____story_maxHpAtGate_14, -- 1028
		settled = ____story_settled_15, -- 1029
		phase = ____self_phase_16, -- 1030
		countTick = ____story_countTick_17, -- 1031
		phaseTick = ____story_phaseTick_18, -- 1032
		handTicks = ____story_handTicks_19, -- 1033
		handDone = ____story_handDone_20, -- 1034
		lineSaid = ____story_lineSaid_21, -- 1035
		tied = ____story_tied_22, -- 1036
		carry = ____story_carry_23, -- 1037
		escortDone = ____story_escortDone_24, -- 1038
		craftedWeapon = ____story_craftedWeapon_25, -- 1039
		equippedWeapon = ____self_equippedWeapon_26, -- 1040
		wood = ____inv_wood_27, -- 1041
		bell = ____inv_bell_28, -- 1042
		scrap = ____inv_scrap_29, -- 1043
		wedge = ____inv_wedge_30, -- 1044
		ammo = ____inv_ammo_31, -- 1045
		shield = ____inv_shield_32, -- 1046
		pass = ____inv_pass_33, -- 1047
		quickbelt = ____inv_quickbelt_34, -- 1048
		taken = ____taken_35, -- 1049
		segments = ____segments_36, -- 1050
		cartAxle = ____self_cartAxle_37, -- 1051
		cartDocked = ____self_cartDocked_38, -- 1052
		campaignRoute = ____self_run_route_39, -- 1053
		joined = ____self_run_joined_40, -- 1054
		c1Latch = ____self_run_c1Latch_41, -- 1055
		c2Latch = ____self_run_c2Latch_42, -- 1056
		talentSeed = ____temp_43, -- 1057
		talentRoom = ____temp_44, -- 1058
		talentOffers = ____temp_45, -- 1059
		talentRanks = ____talentRanks_46, -- 1060
		escortAttempt = ____temp_47, -- 1061
		escortVariant = ____temp_48, -- 1062
		talentDeferred = ____temp_0, -- 1063
		talentVitality = ____temp_49, -- 1064
		talentReload = ____temp_50, -- 1065
		talentGuard = ____temp_51, -- 1066
		talentCraft = ____temp_52, -- 1067
		props = ____props_53, -- 1068
		playerX = ____table_escortFailed_1, -- 1069
		playerY = ____table_escortFailed_2, -- 1070
		playerDepth = ____table_escortFailed_3, -- 1071
		partnerX = ____temp_4, -- 1072
		partnerY = ____temp_5, -- 1073
		partnerDepth = ____temp_6, -- 1074
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1075
		gateTick = self.gateTick, -- 1076
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1077
			self.enemies, -- 1077
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1077
		) or nil, -- 1077
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1079
		gateFailCount = self.gateFailCount, -- 1080
		gateNeedConfirm = self.gateNeedConfirm, -- 1081
		hasBottle = self.hasBottle, -- 1082
		villagePassed = self.passed -- 1083
	} -- 1083
end -- 979
function Play.prototype.getGatePreviewHp(self) -- 1088
	return self.gatePreviewHp -- 1089
end -- 1088
function Play.prototype.isGatePartnerReady(self) -- 1093
	local ____opt_54 = self.room.story -- 1093
	local g = ____opt_54 and ____opt_54.gate -- 1094
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1095
end -- 1093
function Play.prototype.isNearGateWinchZone(self, a) -- 1099
	if a == nil then -- 1099
		a = self.player -- 1099
	end -- 1099
	local ____opt_56 = self.room.story -- 1099
	local g = ____opt_56 and ____opt_56.gate -- 1100
	return g ~= nil and a.x >= self.ox + 15 and a.x <= g.winchX + 64 and a.y <= 64 -- 1101
end -- 1099
function Play.prototype.isAtGateWinch(self, a) -- 1105
	if a == nil then -- 1105
		a = self.player -- 1105
	end -- 1105
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1106
end -- 1105
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1110
	local half = a.w / 2 -- 1111
	local road = self.room.depth -- 1112
	a.x = math.max( -- 1113
		self.room.minX + half, -- 1113
		math.min(self.room.maxX - half, x) -- 1113
	) -- 1113
	a.y = math.max(0, y) -- 1114
	a.depth = road == nil and 0 or math.max( -- 1115
		road.min, -- 1115
		math.min(road.max, depth) -- 1115
	) -- 1115
	a.vx = 0 -- 1116
	a.vy = 0 -- 1117
	a.depthSpeed = 0 -- 1118
	do -- 1118
		local i = 0 -- 1119
		while i < #self.floors do -- 1119
			local f = self.floors[i + 1] -- 1120
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1120
				a.y = f.y1 -- 1124
				a.onGround = true -- 1125
			end -- 1125
			i = i + 1 -- 1119
		end -- 1119
	end -- 1119
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1119
		local deskL = self.ox + TOWER_DESK.x -- 1131
		local deskR = deskL + TOWER_DESK.w -- 1132
		if a.x + half > deskL and a.x - half < deskR then -- 1132
			a.x = math.max(self.room.minX + half, deskL - half) -- 1134
		end -- 1134
	end -- 1134
	if self.room.key == "village" then -- 1134
		do -- 1134
			local i = 0 -- 1139
			while i < #CULVERT_WALLS do -- 1139
				local w = CULVERT_WALLS[i + 1] -- 1140
				local left = self.ox + w.x -- 1141
				local right = left + w.w -- 1142
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1142
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1145
					break -- 1146
				end -- 1146
				i = i + 1 -- 1139
			end -- 1139
		end -- 1139
	end -- 1139
	local function overlapsSolid(cx, cy, ch, cd) -- 1150
		do -- 1150
			local i = 0 -- 1151
			while i < #self.boxes do -- 1151
				do -- 1151
					local b = self.boxes[i + 1] -- 1152
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1152
						goto __continue92 -- 1154
					end -- 1154
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1154
						goto __continue92 -- 1157
					end -- 1157
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1157
						goto __continue92 -- 1160
					end -- 1160
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1160
						goto __continue92 -- 1163
					end -- 1163
					return b -- 1165
				end -- 1165
				::__continue92:: -- 1165
				i = i + 1 -- 1151
			end -- 1151
		end -- 1151
		return nil -- 1167
	end -- 1150
	local minX = self.room.minX + half -- 1169
	local maxX = self.room.maxX - half -- 1170
	local isChildActor = a.w == CHILD_W -- 1171
	do -- 1171
		local iter = 0 -- 1172
		while iter < 4 do -- 1172
			do -- 1172
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1173
				if b == nil then -- 1173
					break -- 1175
				end -- 1175
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1175
					a.crouch = true -- 1178
					a.h = CHILD_CROUCH_H -- 1179
					goto __continue98 -- 1180
				end -- 1180
				local candidates = {} -- 1182
				local function pushCandidate(cx, cd) -- 1183
					if cx < minX or cx > maxX then -- 1183
						return -- 1184
					end -- 1184
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1184
						return -- 1185
					end -- 1185
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1185
						return -- 1186
					end -- 1186
					candidates[#candidates + 1] = { -- 1187
						x = cx, -- 1187
						depth = cd, -- 1187
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1187
					} -- 1187
				end -- 1183
				pushCandidate(b.x0 - half, a.depth) -- 1189
				pushCandidate(b.x1 + half, a.depth) -- 1190
				if road ~= nil and b.depth ~= nil then -- 1190
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1192
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1193
				end -- 1193
				if #candidates > 0 then -- 1193
					__TS__ArraySort( -- 1196
						candidates, -- 1196
						function(____, u, v) return u.cost - v.cost end -- 1196
					) -- 1196
					a.x = candidates[1].x -- 1197
					a.depth = candidates[1].depth -- 1198
					break -- 1199
				end -- 1199
				local leftX = b.x0 - half -- 1201
				local rightX = b.x1 + half -- 1202
				local canLeft = leftX >= minX -- 1203
				local canRight = rightX <= maxX -- 1204
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1204
					a.x = leftX -- 1206
				elseif canRight then -- 1206
					a.x = rightX -- 1208
				elseif road ~= nil and b.depth ~= nil then -- 1208
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1210
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1211
					if frontD >= road.min then -- 1211
						a.depth = frontD -- 1212
					elseif backD <= road.max then -- 1212
						a.depth = backD -- 1213
					else -- 1213
						break -- 1214
					end -- 1214
				else -- 1214
					break -- 1216
				end -- 1216
			end -- 1216
			::__continue98:: -- 1216
			iter = iter + 1 -- 1172
		end -- 1172
	end -- 1172
	local ground = self:groundAt( -- 1219
		a.x, -- 1219
		a.y + 0.5, -- 1219
		half, -- 1219
		a.depth, -- 1219
		0 -- 1219
	) -- 1219
	if a.y <= ground + 0.5 then -- 1219
		a.y = math.max(0, ground) -- 1221
		a.onGround = true -- 1222
	else -- 1222
		a.onGround = false -- 1224
	end -- 1224
end -- 1110
function Play.prototype.restoreBracedShield(self, hp) -- 1229
	if not self.isCampaign or hp <= 0 then -- 1229
		return -- 1231
	end -- 1231
	local p = self.player -- 1233
	local bx = p.x + p.facing * 26 -- 1234
	self.bracedShield = { -- 1235
		x = bx, -- 1235
		y = p.y, -- 1235
		w = 30, -- 1235
		h = 64, -- 1235
		hp = hp -- 1235
	} -- 1235
	local existing = __TS__ArrayFind( -- 1236
		self.boxes, -- 1236
		function(____, b) return b.id == "braced_shield" end -- 1236
	) -- 1236
	if existing ~= nil then -- 1236
		existing.x0 = bx - 15 -- 1238
		existing.x1 = bx + 15 -- 1239
		existing.y0 = p.y -- 1240
		existing.y1 = p.y + 64 -- 1241
		existing.broken = false -- 1242
		existing.hidden = false -- 1243
	else -- 1243
		local ____self_boxes_58 = self.boxes -- 1243
		____self_boxes_58[#____self_boxes_58 + 1] = { -- 1245
			x0 = bx - 15, -- 1246
			x1 = bx + 15, -- 1246
			y0 = p.y, -- 1247
			y1 = p.y + 64, -- 1247
			depth = {min = -46, max = 46}, -- 1247
			label = "架起的残盾", -- 1247
			id = "braced_shield", -- 1247
			soft = true -- 1248
		} -- 1248
	end -- 1248
end -- 1229
function Play.prototype.protectResumeNpcOverlap(self) -- 1254
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1254
		local s = self.room.scavenger -- 1256
		if math.abs(self.player.x - self.scavX) < 110 then -- 1256
			local dist0 = math.abs(self.player.x - s.x0) -- 1258
			local dist1 = math.abs(self.player.x - s.x1) -- 1259
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1260
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1261
			self.scavDepth = SCAVENGER_DEPTH -- 1262
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1263
			self.scavState = "patrol" -- 1264
			self.scavSee = 0 -- 1265
			self.scavChase = false -- 1266
			self.scavT = 0 -- 1267
		end -- 1267
	end -- 1267
	local ____temp_61 = self.room.key == "forest" -- 1270
	if ____temp_61 then -- 1270
		local ____opt_59 = self.room.story -- 1270
		____temp_61 = (____opt_59 and ____opt_59.dog) ~= nil -- 1270
	end -- 1270
	if ____temp_61 then -- 1270
		local dog = self.room.story.dog -- 1271
		if math.abs(self.player.x - self.dogX) < 140 then -- 1271
			local dist0 = math.abs(self.player.x - dog.x0) -- 1273
			local dist1 = math.abs(self.player.x - dog.x1) -- 1274
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1275
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1276
			self.dogDepth = DOG_DEPTH -- 1277
			self.dogTargetDepth = DOG_DEPTH -- 1278
			self.dogState = "patrol" -- 1279
			self.dogT = 0 -- 1280
		end -- 1280
	end -- 1280
end -- 1254
function Play.prototype.submitFeIntent(self, intent) -- 1289
	local kind = intent == nil and "" or intent.kind -- 1290
	if kind == "gateReunionHold" then -- 1290
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1290
			return false -- 1293
		end -- 1293
		local holding = intent.holding == true -- 1295
		self.intentGateReunionHold = holding -- 1296
		if not holding and self.phase == "gate-wait" then -- 1296
			if self.handTicks > 0 then -- 1296
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1299
			end -- 1299
			self.handTicks = 0 -- 1301
			self.handArmed = true -- 1302
		end -- 1302
		return true -- 1304
	end -- 1304
	if kind == "reloadOpen" then -- 1304
		local camp = self.room.campaign -- 1307
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1307
			return false -- 1309
		end -- 1309
		self:beginReload() -- 1311
		return self.reloadOpen -- 1312
	end -- 1312
	if kind == "reloadPathPreview" then -- 1312
		local path = intent.path -- 1315
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1316
	end -- 1316
	if kind == "reloadTapNode" then -- 1316
		local node = intent.node -- 1319
		if type(node) == "number" then -- 1319
			self:reloadTapNode(node) -- 1321
			return true -- 1322
		end -- 1322
		return false -- 1324
	end -- 1324
	if kind == "reloadPathCommit" then -- 1324
		local path = intent.path -- 1327
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1327
			local list = path -- 1329
			local i = 0 -- 1330
			do -- 1330
				i = 0 -- 1331
				while i < #list do -- 1331
					do -- 1331
						if i == 0 and list[i + 1] == RELOAD_START then -- 1331
							goto __continue140 -- 1333
						end -- 1333
						self:reloadTapNode(list[i + 1]) -- 1335
					end -- 1335
					::__continue140:: -- 1335
					i = i + 1 -- 1331
				end -- 1331
			end -- 1331
			return true -- 1337
		end -- 1337
		return false -- 1339
	end -- 1339
	if kind == "reloadCancel" then -- 1339
		self:closeReloadPuzzle() -- 1342
		return true -- 1343
	end -- 1343
	if kind == "reloadUseAmmo" then -- 1343
		return self:useAmmoPack() -- 1346
	end -- 1346
	if kind == "craftSubmit" then -- 1346
		local recipeId = intent.recipeId -- 1349
		local requestId = intent.requestId -- 1350
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1350
			return self:craftAtBench(recipeId, requestId) -- 1352
		end -- 1352
		return false -- 1354
	end -- 1354
	if kind == "craftEquip" then -- 1354
		local weaponId = intent.weaponId -- 1357
		if type(weaponId) == "string" then -- 1357
			return self:equipWeapon(weaponId) -- 1359
		end -- 1359
		return false -- 1361
	end -- 1361
	if kind == "craftClose" then -- 1361
		self:closeCraftBench() -- 1364
		return true -- 1365
	end -- 1365
	if kind == "chooseTalent" then -- 1365
		local slot = intent.slot -- 1368
		if type(slot) == "number" then -- 1368
			return self:chooseTalent(slot) -- 1370
		end -- 1370
		return false -- 1372
	end -- 1372
	if kind == "wellPick" then -- 1372
		return self:pickWell() -- 1375
	end -- 1375
	if kind == "museumInteract" then -- 1375
		local target = type(intent.target) == "string" and intent.target or "" -- 1378
		if target == "well_pickup" or target == "well" then -- 1378
			return self:pickWell() -- 1380
		end -- 1380
		if self.room.key ~= "museum" then -- 1380
			return false -- 1383
		end -- 1383
		return self:triggerMuseumIntent(target) -- 1385
	end -- 1385
	return false -- 1387
end -- 1289
function Play.prototype.triggerMuseumIntent(self, target) -- 1391
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1392
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1395
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1396
	if self.phase == "museum-cabinet" then -- 1396
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1396
			self.pendingMuseumIntentTarget = "cabinet" -- 1399
			return true -- 1400
		end -- 1400
	end -- 1400
	if self.phase == "museum-hall" then -- 1400
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1400
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1405
			return true -- 1406
		end -- 1406
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1406
			self.pendingMuseumIntentTarget = "hall" -- 1409
			return true -- 1410
		end -- 1410
	end -- 1410
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1410
		self.pendingMuseumIntentTarget = "lamp" -- 1416
		return true -- 1417
	end -- 1417
	if self.phase == "museum-return" then -- 1417
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1417
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1422
			return true -- 1423
		end -- 1423
	end -- 1423
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1423
		self.pendingMuseumIntentTarget = "done" -- 1427
		return true -- 1428
	end -- 1428
	return false -- 1430
end -- 1391
function Play.prototype.captureCheckpoint(self, id) -- 1434
	local inv = self.run.inventory -- 1435
	self.checkpointSnap = { -- 1436
		id = id, -- 1437
		wood = inv.wood, -- 1438
		bell = inv.bell, -- 1439
		scrap = inv.scrap, -- 1440
		wedge = inv.wedge, -- 1441
		ammo = inv.ammo, -- 1442
		shield = inv.shield, -- 1443
		pass = inv.pass, -- 1444
		quickbelt = inv.quickbelt, -- 1445
		crafted = self.run.story.craftedWeapon, -- 1446
		equipped = self.equippedWeapon, -- 1447
		carry = self.carryOn -- 1448
	} -- 1448
	self.run.story.cp = self.checkpointSnap -- 1450
end -- 1434
function Play.prototype.applyCheckpointSnap(self, id) -- 1454
	local snap = self.run.story.cp -- 1455
	if snap == nil or snap.id ~= id then -- 1455
		return false -- 1457
	end -- 1457
	self.checkpointSnap = snap -- 1459
	local inv = self.run.inventory -- 1460
	inv.wood = snap.wood -- 1461
	inv.bell = snap.bell -- 1462
	inv.scrap = snap.scrap -- 1463
	inv.wedge = snap.wedge -- 1464
	inv.ammo = snap.ammo -- 1465
	inv.shield = snap.shield -- 1466
	inv.pass = snap.pass -- 1467
	inv.quickbelt = snap.quickbelt -- 1468
	self.run.story.craftedWeapon = snap.crafted -- 1469
	self.equippedWeapon = snap.equipped -- 1470
	self.run.story.equippedWeapon = snap.equipped -- 1471
	self.carryOn = snap.carry -- 1472
	self.run.story.carry = snap.carry -- 1473
	self.craftBench.active = false -- 1474
	self:syncCraftBench() -- 1475
	return true -- 1476
end -- 1454
function Play.prototype.restoreStory(self) -- 1479
	local story = self.run.story -- 1480
	if story == nil then -- 1480
		return -- 1482
	end -- 1482
	if story.maxHp > 0 then -- 1482
		self.maxHp = story.maxHp -- 1485
		self.hp = math.max( -- 1486
			1, -- 1486
			math.min(story.hp, story.maxHp) -- 1486
		) -- 1486
	end -- 1486
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1486
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1489
	end -- 1489
	self.storyRoute = story.route -- 1491
	self.storySettled = story.settled -- 1492
	self.hpAtGate = story.hpAtGate -- 1493
	self.maxHpAtGate = story.maxHpAtGate -- 1494
	self.handDone = story.handDone -- 1495
	self.lineSaid = story.lineSaid -- 1496
	self.tied = story.handDone -- 1497
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1498
	self.museumReturn = story.museumReturn -- 1499
	story.museumReturn = false -- 1500
	self.escortDone = story.escortDone -- 1501
	self:syncCraftBench() -- 1502
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1502
		self.cartAxle = self.room.cart.endX -- 1504
		self.cartDocked = true -- 1505
	end -- 1505
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1507
	self.waterSeen = story.segments.water_lantern == true -- 1509
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1509
		self:applyCheckpointSnap(self.checkpoint) -- 1512
	end -- 1512
	if self.room.key == "gatepath" and self.carryOn then -- 1512
		self.phase = "gatepath-carry" -- 1516
		self.pathDone = true -- 1517
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1518
	end -- 1518
	if self.room.key == "tower" and story.route == "soldier" then -- 1518
		self.carryOn = false -- 1522
		self.run.story.carry = false -- 1523
		self.player.w = SOLDIER_W -- 1524
		self.player.h = SOLDIER_H -- 1525
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1526
		self.partner = { -- 1527
			x = math.max(self.ox + 408, self.player.x - 24), -- 1528
			y = 0, -- 1529
			depth = 0, -- 1530
			depthSpeed = 0, -- 1531
			vx = 0, -- 1532
			vy = 0, -- 1533
			w = CHILD_W, -- 1534
			h = CHILD_H, -- 1535
			onGround = true, -- 1536
			facing = 1, -- 1537
			crouch = false, -- 1538
			rollT = 0, -- 1539
			covered = false, -- 1540
			alive = true -- 1541
		} -- 1541
	end -- 1541
	if self.room.key == "tower" then -- 1541
		if story.segments.tower_door == true then -- 1541
			self:openTowerDoor() -- 1547
		end -- 1547
		self.towerHanded = story.segments.tower_handover == true -- 1549
		self.deskHold = 0 -- 1550
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1550
			self.phase = story.phase -- 1552
			self.phaseTick = story.phaseTick -- 1553
			if story.phase == "tower-knock" then -- 1553
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1555
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1555
				self:writeTowerNames() -- 1557
			end -- 1557
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1557
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1560
				self.player.y = 0 -- 1561
				if story.route == "soldier" and self.partner.alive then -- 1561
					self.partner.x = self.player.x - 28 -- 1563
					self.partner.y = 0 -- 1564
					self.partner.facing = 1 -- 1565
				end -- 1565
			end -- 1565
		end -- 1565
	end -- 1565
	if self.room.key == "prologue" then -- 1565
		local ph = story.phase -- 1572
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1572
			self.phase = ph -- 1574
			self.phaseTick = story.phaseTick -- 1575
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1576
			self.player.y = 0 -- 1577
			self.player.depth = 0 -- 1578
			self.player.vx = 0 -- 1579
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1581
			self.partner.y = 0 -- 1582
			self.partner.depth = 0 -- 1583
			self.partner.vx = 0 -- 1584
			self.partner.alive = true -- 1585
			if ph == "prologue-follow" then -- 1585
				self.partner.crouch = false -- 1587
				self.partner.h = CHILD_H -- 1588
			else -- 1588
				self.partner.crouch = true -- 1590
				self.partner.h = CHILD_CROUCH_H -- 1591
			end -- 1591
			self.cam.x = self.player.x -- 1593
		end -- 1593
		return -- 1595
	end -- 1595
	if self.room.key ~= "gate" then -- 1595
		return -- 1598
	end -- 1598
	local ____temp_62 -- 1600
	if self.room.story == nil then -- 1600
		____temp_62 = nil -- 1600
	else -- 1600
		____temp_62 = self.room.story.gate -- 1600
	end -- 1600
	local g = ____temp_62 -- 1600
	if g == nil then -- 1600
		return -- 1602
	end -- 1602
	if story.phase == "gate-send" then -- 1602
		self.phase = "gate-send" -- 1606
		self.gateTick = g.holdTicks -- 1607
		self.gateSpawned = #GATE_WAVE_MARKS -- 1608
		self.enemies = {} -- 1609
		self.player.x = self.ox + g.doorX - 40 -- 1610
		self.player.y = 0 -- 1611
		self.player.depth = 0 -- 1612
		self.player.vx = 0 -- 1613
		self.player.vy = 0 -- 1614
		self.player.onGround = true -- 1615
		self.partner.x = self.ox + g.waitX -- 1616
		self.partner.y = 0 -- 1617
		self.partner.depth = 0 -- 1618
		self.partner.alive = true -- 1619
		self.cam.x = self.player.x -- 1620
		self.handTicks = 0 -- 1621
		self.handArmed = false -- 1622
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1623
		return -- 1624
	end -- 1624
	if not story.settled then -- 1624
		return -- 1627
	end -- 1627
	self.gateTick = g.holdTicks -- 1630
	self.gateSpawned = #GATE_WAVE_MARKS -- 1631
	self.enemies = {} -- 1632
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1632
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1634
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1635
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1636
		self:swapToChild(g.doorX + 30) -- 1637
		self.countPrevMove = 0 -- 1638
		self.countArmed = false -- 1639
		return -- 1640
	end -- 1640
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1640
		self.phase = story.phase -- 1643
		self.countTick = ____exports.GATE_COUNT_END -- 1644
		self.gateCountDoneEmitted = true -- 1645
		self.phaseTick = story.phaseTick -- 1646
		self:swapToChild(g.doorX + 30) -- 1647
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1648
			0, -- 1648
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1648
		) -- 1648
		self.handArmed = false -- 1649
	end -- 1649
end -- 1479
function Play.prototype.buildWorld(self) -- 1654
	local room = self.room -- 1655
	self.boxes = {} -- 1656
	self.floors = {} -- 1657
	local i = 0 -- 1658
	do -- 1658
		i = 0 -- 1659
		while i < #room.floors do -- 1659
			local f = room.floors[i + 1] -- 1660
			local ____self_floors_68 = self.floors -- 1661
			local ____f_x0_64 = f.x0 -- 1662
			local ____f_x1_65 = f.x1 -- 1662
			local ____f_y_66 = f.y -- 1662
			local ____f_y_67 = f.y -- 1662
			local ____temp_63 -- 1663
			if room.depth == nil then -- 1663
				____temp_63 = nil -- 1663
			else -- 1663
				____temp_63 = f.depth -- 1663
			end -- 1663
			____self_floors_68[#____self_floors_68 + 1] = { -- 1661
				x0 = ____f_x0_64, -- 1662
				x1 = ____f_x1_65, -- 1662
				y0 = ____f_y_66, -- 1662
				y1 = ____f_y_67, -- 1662
				depth = ____temp_63 -- 1663
			} -- 1663
			i = i + 1 -- 1659
		end -- 1659
	end -- 1659
	do -- 1659
		i = 0 -- 1666
		while i < #room.solids do -- 1666
			local s = room.solids[i + 1] -- 1667
			if not s.decorative then -- 1667
				local ____self_boxes_80 = self.boxes -- 1673
				local ____s_x_71 = s.x -- 1674
				local ____temp_72 = s.x + s.w -- 1674
				local ____s_y_73 = s.y -- 1674
				local ____temp_74 = s.y + s.h -- 1674
				local ____temp_69 -- 1675
				if room.depth == nil then -- 1675
					____temp_69 = nil -- 1675
				else -- 1675
					____temp_69 = s.depth -- 1675
				end -- 1675
				local ____temp_75 = s.passable == true -- 1676
				local ____s_label_76 = s.label -- 1676
				local ____s_id_77 = s.id -- 1677
				local ____temp_78 = s.soft == true -- 1677
				local ____temp_79 = s.hidden == true -- 1677
				local ____temp_70 -- 1678
				if s.breakable == nil then -- 1678
					____temp_70 = nil -- 1678
				else -- 1678
					____temp_70 = __TS__ObjectAssign({}, s.breakable) -- 1678
				end -- 1678
				____self_boxes_80[#____self_boxes_80 + 1] = { -- 1673
					x0 = ____s_x_71, -- 1674
					x1 = ____temp_72, -- 1674
					y0 = ____s_y_73, -- 1674
					y1 = ____temp_74, -- 1674
					depth = ____temp_69, -- 1675
					passable = ____temp_75, -- 1676
					label = ____s_label_76, -- 1676
					id = ____s_id_77, -- 1677
					soft = ____temp_78, -- 1677
					hidden = ____temp_79, -- 1677
					breakable = ____temp_70, -- 1678
					interact = s.interact -- 1679
				} -- 1679
			end -- 1679
			i = i + 1 -- 1666
		end -- 1666
	end -- 1666
	local arch = room.arch -- 1683
	if arch.h > 0 then -- 1683
		local bottom = arch.y + arch.h -- 1685
		local ____self_boxes_85 = self.boxes -- 1686
		local ____arch_x0_82 = arch.x0 -- 1687
		local ____arch_x1_83 = arch.x1 -- 1687
		local ____temp_84 = bottom + (arch.thickness or 1) -- 1687
		local ____temp_81 -- 1688
		if room.depth == nil then -- 1688
			____temp_81 = nil -- 1688
		else -- 1688
			____temp_81 = arch.depth or room.depth -- 1688
		end -- 1688
		____self_boxes_85[#____self_boxes_85 + 1] = { -- 1686
			x0 = ____arch_x0_82, -- 1687
			x1 = ____arch_x1_83, -- 1687
			y0 = bottom, -- 1687
			y1 = ____temp_84, -- 1687
			depth = ____temp_81, -- 1688
			label = arch.label -- 1689
		} -- 1689
	end -- 1689
	do -- 1689
		i = 0 -- 1692
		while i < #room.stairs do -- 1692
			local st = room.stairs[i + 1] -- 1693
			local n = st.steps + 1 -- 1694
			local stepW = (st.x1 - st.x0) / n -- 1695
			local k = 0 -- 1696
			do -- 1696
				k = 0 -- 1697
				while k < n do -- 1697
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1698
					local x0 = st.x0 + stepW * k -- 1699
					local ____self_boxes_89 = self.boxes -- 1702
					local ____temp_87 = x0 + stepW -- 1703
					local ____temp_88 = -8 -- 1703
					local ____temp_86 -- 1704
					if room.depth == nil then -- 1704
						____temp_86 = nil -- 1704
					else -- 1704
						____temp_86 = st.depth -- 1704
					end -- 1704
					____self_boxes_89[#____self_boxes_89 + 1] = { -- 1702
						x0 = x0, -- 1703
						x1 = ____temp_87, -- 1703
						y0 = ____temp_88, -- 1703
						y1 = y, -- 1703
						depth = ____temp_86, -- 1704
						passable = true, -- 1705
						crouchStep = st.crouchStep -- 1705
					} -- 1705
					k = k + 1 -- 1697
				end -- 1697
			end -- 1697
			i = i + 1 -- 1692
		end -- 1692
	end -- 1692
end -- 1654
function Play.prototype.setupCampaign(self) -- 1715
	local wr = self.room -- 1716
	local c = wr.campaign -- 1717
	if c == nil then -- 1717
		return -- 1719
	end -- 1719
	self.roomStartTick = self.run.ticks -- 1721
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1722
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1722
		self.run.joined = true -- 1726
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1726
		local ____self_run_94 = self.run -- 1729
		local ____temp_93 -- 1729
		if wr.key == "s2-drygoods" then -- 1729
			local ____temp_92 = self.run.route ~= "drygoods" -- 1730
			if not ____temp_92 then -- 1730
				local ____opt_90 = self.run.props.s2_board -- 1730
				____temp_92 = (____opt_90 and ____opt_90.broken) == true -- 1730
			end -- 1730
			____temp_93 = ____temp_92 -- 1730
		else -- 1730
			____temp_93 = wr.key == "c1-yard" and self.run.c1Latch -- 1731
		end -- 1731
		____self_run_94.joined = ____temp_93 -- 1729
	end -- 1729
	local x = wr.minX + 60 -- 1733
	local y = 0 -- 1734
	local depth = 0 -- 1735
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1735
		x = wr.minX + 210 -- 1737
		depth = -32 -- 1738
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1738
		x = wr.minX + 40 -- 1740
		y = 32 -- 1741
		depth = 32 -- 1742
	end -- 1742
	self.player = { -- 1744
		x = x, -- 1745
		y = y, -- 1745
		depth = depth, -- 1745
		depthSpeed = 0, -- 1745
		vx = 0, -- 1745
		vy = 0, -- 1745
		w = SOLDIER_W, -- 1746
		h = SOLDIER_H, -- 1746
		onGround = y <= 0, -- 1746
		facing = 1, -- 1746
		crouch = false, -- 1746
		rollT = 0, -- 1746
		covered = false, -- 1746
		alive = true -- 1746
	} -- 1746
	self.coyoteT = 0 -- 1748
	self.jumpBufT = 0 -- 1749
	self.playerJumped = false -- 1750
	self.jumpCutActive = false -- 1751
	self.partner = { -- 1752
		x = x + 60, -- 1753
		y = y, -- 1753
		depth = depth, -- 1753
		depthSpeed = 0, -- 1753
		vx = 0, -- 1753
		vy = 0, -- 1753
		w = CHILD_W, -- 1754
		h = CHILD_H, -- 1754
		onGround = y <= 0, -- 1754
		facing = 1, -- 1754
		crouch = false, -- 1754
		rollT = 0, -- 1754
		covered = false, -- 1754
		alive = true -- 1754
	} -- 1754
	self.cam.x = x -- 1756
	self.cam.y = y + CAM_LOOK_UP -- 1757
	self.phase = "run" -- 1758
	self.hp = self.maxHp -- 1759
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1759
		if self.run.story.talents == nil then -- 1759
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1762
		end -- 1762
		local st = self.run.story.talents -- 1764
		local variants = ESCORT_VARIANTS[wr.key] -- 1765
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1765
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1767
		else -- 1767
			st.variant = 0 -- 1769
		end -- 1769
		if wr.key == "escort3" then -- 1769
			if st.room ~= "escort3" then -- 1769
				st.room = "escort3" -- 1775
				st.deferred = true -- 1776
				st.offers = {} -- 1777
			end -- 1777
		else -- 1777
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1780
		end -- 1780
	end -- 1780
	self:buildEnemies() -- 1783
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1784
	local i = 0 -- 1785
	do -- 1785
		i = 0 -- 1786
		while i < #self.boxes do -- 1786
			do -- 1786
				local b = self.boxes[i + 1] -- 1787
				if b.id == nil then -- 1787
					goto __continue218 -- 1789
				end -- 1789
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1789
					b.broken = true -- 1793
					goto __continue218 -- 1794
				end -- 1794
				local st = self.run.props[b.id] -- 1796
				if st ~= nil then -- 1796
					b.broken = st.broken -- 1798
					local ____temp_95 -- 1799
					if b.breakable == nil then -- 1799
						____temp_95 = nil -- 1799
					else -- 1799
						____temp_95 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1799
					end -- 1799
					b.breakable = ____temp_95 -- 1799
					b.hidden = b.hidden == true and st.revealed ~= true -- 1800
					if b.hidden then -- 1800
						b.broken = true -- 1802
					end -- 1802
				elseif b.hidden == true then -- 1802
					b.broken = true -- 1806
				end -- 1806
			end -- 1806
			::__continue218:: -- 1806
			i = i + 1 -- 1786
		end -- 1786
	end -- 1786
	if wr.cart.bodyW > 0 then -- 1786
		self.cartAxle = wr.cart.startX -- 1810
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1810
			self.cartAxle = wr.cart.endX -- 1812
			self.cartDocked = true -- 1813
		end -- 1813
	end -- 1813
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1816
end -- 1715
function Play.prototype.log(self, line) -- 1819
	local ____self_run_log_96 = self.run.log -- 1819
	____self_run_log_96[#____self_run_log_96 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1820
	if #self.run.log > 120 then -- 1820
		table.remove(self.run.log, 1) -- 1822
	end -- 1822
end -- 1819
function Play.prototype.buildEnemies(self) -- 1826
	self.enemies = {} -- 1827
	if self.isCampaign then -- 1827
		local variants = ESCORT_VARIANTS[self.room.key] -- 1829
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1830
		local ____useVariant_100 -- 1835
		if useVariant then -- 1835
			local ____temp_99 = #variants - 1 -- 1836
			local ____opt_97 = self.run.story.talents -- 1836
			____useVariant_100 = math.max( -- 1836
				0, -- 1836
				math.min(____temp_99, ____opt_97 and ____opt_97.variant or 0) -- 1836
			) -- 1836
		else -- 1836
			____useVariant_100 = 0 -- 1837
		end -- 1837
		local vIdx = ____useVariant_100 -- 1835
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1838
		local i = 0 -- 1839
		do -- 1839
			i = 0 -- 1840
			while i < #spawnList do -- 1840
				local sp = spawnList[i + 1] -- 1841
				local kind = sp.kind or "gunner" -- 1842
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1843
				local sx = useVariant and self.ox + sp.x or sp.x -- 1844
				local ____self_enemies_101 = self.enemies -- 1844
				____self_enemies_101[#____self_enemies_101 + 1] = { -- 1845
					x = sx, -- 1846
					y = sp.y, -- 1846
					depth = sp.depth, -- 1846
					w = 26, -- 1846
					h = sp.h, -- 1846
					alive = true, -- 1846
					hitT = 0, -- 1846
					warnT = 0, -- 1846
					fireCd = 40, -- 1846
					kind = kind, -- 1847
					shieldHp = hp, -- 1847
					shieldHpMax = hp, -- 1847
					drop = sp.drop or "none", -- 1847
					homeX = sx, -- 1848
					swingT = 0, -- 1848
					awake = false, -- 1848
					squad = i -- 1848
				} -- 1848
				i = i + 1 -- 1840
			end -- 1840
		end -- 1840
		return -- 1851
	end -- 1851
	if self.room.key == "checkpoint" then -- 1851
		local ____self_enemies_102 = self.enemies -- 1851
		____self_enemies_102[#____self_enemies_102 + 1] = { -- 1854
			x = self.ox + 430, -- 1854
			y = 0, -- 1854
			w = 26, -- 1854
			h = 84, -- 1854
			alive = true, -- 1854
			hitT = 0, -- 1854
			warnT = 0, -- 1854
			fireCd = 0 -- 1854
		} -- 1854
		local ____self_enemies_103 = self.enemies -- 1854
		____self_enemies_103[#____self_enemies_103 + 1] = { -- 1855
			x = self.ox + 505, -- 1855
			y = 0, -- 1855
			w = 26, -- 1855
			h = 84, -- 1855
			alive = true, -- 1855
			hitT = 0, -- 1855
			warnT = 0, -- 1855
			fireCd = 0 -- 1855
		} -- 1855
		return -- 1856
	end -- 1856
	if self.room.key == "street" then -- 1856
		local ____self_enemies_104 = self.enemies -- 1856
		____self_enemies_104[#____self_enemies_104 + 1] = { -- 1860
			x = self.ox + 340, -- 1860
			y = 0, -- 1860
			w = 26, -- 1860
			h = 84, -- 1860
			alive = true, -- 1860
			hitT = 0, -- 1860
			warnT = 0, -- 1860
			fireCd = 0 -- 1860
		} -- 1860
		local ____self_enemies_105 = self.enemies -- 1860
		____self_enemies_105[#____self_enemies_105 + 1] = { -- 1861
			x = self.ox + 560, -- 1861
			y = 0, -- 1861
			w = 26, -- 1861
			h = 84, -- 1861
			alive = true, -- 1861
			hitT = 0, -- 1861
			warnT = 0, -- 1861
			fireCd = 0 -- 1861
		} -- 1861
	end -- 1861
end -- 1826
function Play.prototype.emit(self, name, data) -- 1867
	local ____self_events_106 = self.events -- 1867
	____self_events_106[#____self_events_106 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1868
	self.eventSeq = self.eventSeq + 1 -- 1869
	if #self.events > 256 then -- 1869
		table.remove(self.events, 1) -- 1871
	end -- 1871
end -- 1867
function Play.prototype.drainEvents(self) -- 1879
	local out = self.events -- 1880
	self.events = {} -- 1881
	return out -- 1882
end -- 1879
function Play.prototype.adoptEvents(self, events) -- 1891
	if #events == 0 then -- 1891
		return -- 1893
	end -- 1893
	local keep = {} -- 1895
	local i = 0 -- 1896
	do -- 1896
		i = 0 -- 1897
		while i < #events do -- 1897
			do -- 1897
				local e = events[i + 1] -- 1898
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1898
					goto __continue240 -- 1900
				end -- 1900
				keep[#keep + 1] = e -- 1902
			end -- 1902
			::__continue240:: -- 1902
			i = i + 1 -- 1897
		end -- 1897
	end -- 1897
	if #keep == 0 then -- 1897
		return -- 1905
	end -- 1905
	self.events = __TS__ArrayConcat(keep, self.events) -- 1907
	do -- 1907
		i = 0 -- 1908
		while i < #self.events do -- 1908
			self.events[i + 1].seq = i -- 1909
			i = i + 1 -- 1908
		end -- 1908
	end -- 1908
	self.eventSeq = #self.events -- 1911
end -- 1891
function Play.prototype.talentRank(self, talent) -- 1914
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1914
		return self.run.story.talents.ranks[talent] or 0 -- 1916
	end -- 1916
	return 0 -- 1918
end -- 1914
function Play.prototype.reloadNeedTicks(self) -- 1922
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1923
end -- 1922
function Play.prototype.getStoryTalentOffers(self) -- 1927
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1927
		return {} -- 1929
	end -- 1929
	local st = self.run.story.talents -- 1931
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1932
end -- 1927
function Play.prototype.getStoryTalentRanks(self) -- 1936
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1936
		return nil -- 1938
	end -- 1938
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1940
end -- 1936
function Play.prototype.getEscortAttempt(self) -- 1944
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1945
end -- 1944
function Play.prototype.chooseTalent(self, slot) -- 1948
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1948
		return false -- 1950
	end -- 1950
	local st = self.run.story.talents -- 1952
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1953
	if st == nil or talent == nil then -- 1953
		return false -- 1955
	end -- 1955
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1957
	st.offers = {} -- 1958
	self.talentModalActive = false -- 1959
	local extraMsg = "" -- 1960
	if talent == "vitality" then -- 1960
		self.maxHp = self.maxHp + 1 -- 1962
		self.hp = self.hp + 1 -- 1963
		self.run.story.maxHp = self.maxHp -- 1964
		self.run.story.hp = self.hp -- 1965
	elseif talent == "salvage" then -- 1965
		local inv = self.run.inventory -- 1967
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1967
			inv.wood = inv.wood + 1 -- 1969
			extraMsg = " · 得木纹筹×1" -- 1970
		else -- 1970
			inv.bell = inv.bell + 1 -- 1972
			extraMsg = " · 得铃纹筹×1" -- 1973
		end -- 1973
		self:syncCraftBench() -- 1975
	end -- 1975
	self.sessionDirty = true -- 1977
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1978
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1979
	return true -- 1980
end -- 1948
function Play.prototype.beginReload(self) -- 1987
	self.reloadT = self:reloadTicks() -- 1988
	local camp = self.room.campaign -- 1989
	if camp ~= nil and camp.reloadPuzzle == true then -- 1989
		self:openReloadPuzzle() -- 1991
	end -- 1991
end -- 1987
function Play.prototype.openReloadPuzzle(self) -- 1996
	self.jumpBufT = 0 -- 1997
	self.reloadOpen = true -- 1998
	self.reloadAnswerTicks = 0 -- 1999
	self.reloadWorldTicks = 0 -- 2000
	self.reloadPath = {RELOAD_START} -- 2001
	self.reloadPendingEffect = "" -- 2002
	self.reloadTryCount = self.reloadTryCount + 1 -- 2003
	self:emit( -- 2004
		"reloadOpen", -- 2004
		{ -- 2004
			tryCount = self.reloadTryCount, -- 2004
			needTicks = self:reloadNeedTicks() -- 2004
		} -- 2004
	) -- 2004
end -- 1996
function Play.prototype.closeReloadPuzzle(self) -- 2008
	self.reloadOpen = false -- 2009
	self.reloadAnswerTicks = 0 -- 2010
	self.reloadWorldTicks = 0 -- 2011
	self.reloadPath = {RELOAD_START} -- 2012
	self.reloadPendingEffect = "" -- 2013
end -- 2008
function Play.prototype.reloadTapNode(self, node) -- 2020
	if not self.reloadOpen then -- 2020
		return -- 2022
	end -- 2022
	local path = self.reloadPath -- 2024
	local last = path[#path] -- 2025
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2025
		self.reloadPath = {RELOAD_START} -- 2027
		self:emit("reloadInvalid", {node = node, at = last}) -- 2028
		return -- 2029
	end -- 2029
	path[#path + 1] = node -- 2031
	if node ~= RELOAD_TARGET then -- 2031
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2033
		return -- 2034
	end -- 2034
	if not reloadPathValid(path) then -- 2034
		self.reloadPath = {RELOAD_START} -- 2037
		self:emit("reloadInvalid", {node = node, at = last}) -- 2038
		return -- 2039
	end -- 2039
	self.reloadPendingEffect = reloadEffectOf(path) -- 2041
	self.reloadOpen = false -- 2042
	self.reloadT = 0 -- 2043
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2044
	self:flashSet( -- 2047
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2047
		1.4 -- 2047
	) -- 2047
end -- 2020
function Play.prototype.consumeReloadEffect(self) -- 2051
	local e = self.reloadPendingEffect -- 2052
	if e ~= "" then -- 2052
		self.reloadPendingEffect = "" -- 2054
	end -- 2054
	return e -- 2056
end -- 2051
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2063
	if count == nil then -- 2063
		count = 1 -- 2063
	end -- 2063
	if delayTicks == nil then -- 2063
		delayTicks = 60 -- 2063
	end -- 2063
	local best = -1 -- 2064
	local bestD = 1000000000 -- 2065
	local i = 0 -- 2066
	local woken = {} -- 2067
	local n = 0 -- 2068
	while n < count do -- 2068
		best = -1 -- 2070
		bestD = 1000000000 -- 2071
		do -- 2071
			i = 0 -- 2072
			while i < #self.enemies do -- 2072
				do -- 2072
					if woken[i] == true then -- 2072
						goto __continue274 -- 2074
					end -- 2074
					local e = self.enemies[i + 1] -- 2076
					if not e.alive then -- 2076
						goto __continue274 -- 2078
					end -- 2078
					local d = math.abs(e.x - from.x) -- 2080
					if d < bestD then -- 2080
						bestD = d -- 2082
						best = i -- 2083
					end -- 2083
				end -- 2083
				::__continue274:: -- 2083
				i = i + 1 -- 2072
			end -- 2072
		end -- 2072
		if best < 0 then -- 2072
			break -- 2087
		end -- 2087
		woken[best] = true -- 2089
		local e = self.enemies[best + 1] -- 2090
		e.awake = true -- 2091
		e.warnT = 0 -- 2092
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2093
		n = n + 1 -- 2094
	end -- 2094
	if n == 0 then -- 2094
		return -- 2097
	end -- 2097
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2099
end -- 2063
function Play.prototype.reloadTicks(self) -- 2102
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2103
end -- 2102
function Play.prototype.update(self, dt, input) -- 2106
	self:syncCraftBench() -- 2107
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2107
		self:closeCraftBench() -- 2109
		return -- 2110
	end -- 2110
	if input.pause.pressed then -- 2110
		self.paused = not self.paused -- 2113
	end -- 2113
	if self.flashT > 0 then -- 2113
		self.flashT = self.flashT - dt -- 2116
		if self.flashT <= 0 then -- 2116
			self.flash = "" -- 2118
		end -- 2118
	end -- 2118
	if self.traceT > 0 then -- 2118
		self.traceT = self.traceT - dt -- 2122
		if self.traceT <= 0 then -- 2122
			self.trace = nil -- 2124
		end -- 2124
	end -- 2124
	if self.paused then -- 2124
		self:updateCamera(dt) -- 2128
		return -- 2129
	end -- 2129
	if self.escortFailed then -- 2129
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2133
		self:updateCamera(dt) -- 2134
		return -- 2135
	end -- 2135
	if self.craftBench.active then -- 2135
		self:updateCamera(dt) -- 2140
		return -- 2141
	end -- 2141
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2141
		self:updateCamera(dt) -- 2145
		return -- 2146
	end -- 2146
	if self.reloadOpen then -- 2146
		local needTicks = self:reloadNeedTicks() -- 2152
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2153
		if self.reloadAnswerTicks > needTicks then -- 2153
			self.reloadOpen = false -- 2155
			self.reloadPendingEffect = "" -- 2156
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2157
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2158
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2158
			self:updateCamera(dt) -- 2160
			return -- 2161
		else -- 2161
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2163
		end -- 2163
	end -- 2163
	self.ticks = self.ticks + 1 -- 2167
	if self.invulnT > 0 then -- 2167
		self.invulnT = self.invulnT - 1 -- 2171
	end -- 2171
	if self.isCampaign then -- 2171
		local ____self_run_107, ____ticks_108 = self.run, "ticks" -- 2171
		____self_run_107[____ticks_108] = ____self_run_107[____ticks_108] + 1 -- 2174
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2175
	end -- 2175
	local p = self.player -- 2177
	self:stepPlayer(p, dt, input) -- 2178
	self:refreshCover(p, input) -- 2180
	if self.carryOn then -- 2180
		self:carryPose() -- 2182
	end -- 2182
	if self.isCampaign then -- 2182
		self:stepCampaign(dt, input) -- 2185
		if not self.carryOn then -- 2185
			self:stepCampaignPartner(dt) -- 2187
		end -- 2187
	end -- 2187
	self:stepEnemies(dt, input) -- 2192
	if not self.isCampaign then -- 2192
		self:stepStory(dt, input) -- 2194
		self:stepEscort(dt, input) -- 2195
		self:stepVillage(dt, input) -- 2196
		self:stepChase(dt, input) -- 2197
		self:stepInteract(dt, input) -- 2198
	end -- 2198
	self:updateGate() -- 2200
	self:updateCamera(dt) -- 2201
	self:syncStory() -- 2203
end -- 2106
function Play.prototype.isEnemyLineClear(self, index) -- 2207
	local e = self.enemies[index + 1] -- 2208
	if e == nil or not e.alive then -- 2208
		return false -- 2210
	end -- 2210
	if self.reloadPendingEffect == "light" then -- 2210
		return true -- 2213
	end -- 2213
	local a = self.player -- 2215
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2216
	local muzzleY = a.y + a.h * 0.72 -- 2217
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2218
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2219
	local tx = e.x -- 2220
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2221
	local targetDepth = e.depth or 0 -- 2222
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2223
	local dx = tx - ox -- 2224
	local dy = ty - oy -- 2225
	local dist = math.sqrt(dx * dx + dy * dy) -- 2226
	if dist < 1 then -- 2226
		return true -- 2228
	end -- 2228
	local ndx = dx / dist -- 2230
	local ndy = dy / dist -- 2231
	local dDepth = (targetDepth - a.depth) / dist -- 2232
	local solid = self:raycastSolid({ -- 2233
		x = ox, -- 2234
		y = muzzleY, -- 2235
		dx = ndx, -- 2236
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2237
		depth = a.depth, -- 2238
		dDepth = dDepth -- 2239
	}) -- 2239
	return solid.t < 0 or solid.t >= dist - 8 -- 2241
end -- 2207
function Play.prototype.isUnderLowCeiling(self) -- 2245
	return self.childMode and self:needsCrouch(self.player) -- 2246
end -- 2245
function Play.prototype.canUseAmmoPack(self) -- 2250
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2251
end -- 2250
function Play.prototype.useAmmoPack(self) -- 2256
	if not self:canUseAmmoPack() then -- 2256
		return false -- 2258
	end -- 2258
	local inv = self.run.inventory -- 2260
	self.reloadT = 0 -- 2261
	self:closeReloadPuzzle() -- 2262
	inv.ammo = inv.ammo - 1 -- 2263
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2264
	self:log("用备用弹包") -- 2265
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2266
	return true -- 2267
end -- 2256
function Play.prototype.needsCrouch(self, a) -- 2271
	for ____, box in ipairs(self.boxes) do -- 2272
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2272
			return true -- 2277
		end -- 2277
	end -- 2277
	return false -- 2280
end -- 2271
function Play.prototype.coverAt(self, a) -- 2287
	local best = nil -- 2288
	local bestGap = 24 -- 2289
	local half = a.w / 2 -- 2290
	local i = 0 -- 2291
	do -- 2291
		i = 0 -- 2292
		while i < #self.boxes do -- 2292
			do -- 2292
				local b = self.boxes[i + 1] -- 2293
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2293
					goto __continue316 -- 2295
				end -- 2295
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2295
					goto __continue316 -- 2298
				end -- 2298
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2300
				if gap < bestGap then -- 2300
					bestGap = gap -- 2302
					best = b -- 2303
				end -- 2303
			end -- 2303
			::__continue316:: -- 2303
			i = i + 1 -- 2292
		end -- 2292
	end -- 2292
	return best -- 2306
end -- 2287
function Play.prototype.nearCover(self, a) -- 2309
	return self:coverAt(a) ~= nil -- 2310
end -- 2309
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2314
	if enemy == nil then -- 2314
		return false -- 2316
	end -- 2316
	local fromRight = enemy.x >= a.x -- 2318
	local edge = fromRight and b.x0 or b.x1 -- 2319
	local ____fromRight_109 -- 2320
	if fromRight then -- 2320
		____fromRight_109 = edge >= a.x - 0.001 and edge <= enemy.x -- 2320
	else -- 2320
		____fromRight_109 = edge <= a.x + 0.001 and edge >= enemy.x -- 2321
	end -- 2321
	local between = ____fromRight_109 -- 2320
	local separation = enemy.x - a.x -- 2322
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2323
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2324
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2325
end -- 2314
function Play.prototype.nearestEnemy(self, a) -- 2328
	local best -- 2329
	local bestD = 1000000000 -- 2330
	local i = 0 -- 2331
	do -- 2331
		i = 0 -- 2332
		while i < #self.enemies do -- 2332
			do -- 2332
				local e = self.enemies[i + 1] -- 2333
				if not e.alive then -- 2333
					goto __continue325 -- 2335
				end -- 2335
				local d = math.abs(e.x - a.x) -- 2337
				if d < bestD then -- 2337
					bestD = d -- 2339
					best = e -- 2340
				end -- 2340
			end -- 2340
			::__continue325:: -- 2340
			i = i + 1 -- 2332
		end -- 2332
	end -- 2332
	return best -- 2343
end -- 2328
function Play.prototype.refreshCover(self, a, input) -- 2347
	if self.childMode then -- 2347
		self.coverNear = false -- 2349
		self.coverHug = false -- 2350
		self.coverEntity = "" -- 2351
		self.coverBlocking = false -- 2352
		a.covered = false -- 2353
		return -- 2354
	end -- 2354
	local b = self:coverAt(a) -- 2356
	self.coverNear = b ~= nil -- 2357
	a.covered = self.coverNear and input.cover.held -- 2358
	self.coverHug = a.covered -- 2359
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2360
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2361
		b, -- 2361
		a, -- 2361
		self:nearestEnemy(a) -- 2361
	) -- 2361
end -- 2347
function Play.prototype.cartHandleInReach(self, a) -- 2365
	if a == nil then -- 2365
		a = self.player -- 2365
	end -- 2365
	local c = self.room.cart -- 2366
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2366
		return false -- 2368
	end -- 2368
	local handleX = self.cartAxle + c.handleOffset -- 2370
	local ____table_childMode_110 -- 2371
	if self.childMode then -- 2371
		____table_childMode_110 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2372
	else -- 2372
		____table_childMode_110 = inReachDepth(a.depth, c.depth or 0) -- 2373
	end -- 2373
	local depthOk = ____table_childMode_110 -- 2371
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2374
end -- 2365
function Play.prototype.nearLowLedge(self, a, facing) -- 2379
	if facing == nil then -- 2379
		facing = a.facing -- 2379
	end -- 2379
	local reach = 26 -- 2380
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2381
	local x1 = x0 + reach -- 2382
	local i = 0 -- 2383
	do -- 2383
		i = 0 -- 2384
		while i < #self.boxes do -- 2384
			do -- 2384
				local b = self.boxes[i + 1] -- 2385
				if b.passable or b.broken or b.hidden or b.soft then -- 2385
					goto __continue334 -- 2386
				end -- 2386
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2386
					goto __continue334 -- 2388
				end -- 2388
				local rise = b.y1 - a.y -- 2390
				if rise > 0 and rise <= LEDGE_RISE then -- 2390
					return true -- 2392
				end -- 2392
			end -- 2392
			::__continue334:: -- 2392
			i = i + 1 -- 2384
		end -- 2384
	end -- 2384
	return false -- 2395
end -- 2379
function Play.prototype.stepPlayer(self, a, dt, input) -- 2398
	a.depthSpeed = 0 -- 2399
	if not a.alive then -- 2399
		return -- 2401
	end -- 2401
	local isChild = self.childMode -- 2403
	local lowArch = isChild and self:needsCrouch(a) -- 2405
	if self:storyLocked() then -- 2405
		a.vx = 0 -- 2408
		a.crouch = isChild and lowArch -- 2409
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2410
		self.coyoteT = 0 -- 2411
		self.jumpBufT = 0 -- 2412
		self.playerJumped = false -- 2413
		self.jumpCutActive = false -- 2414
		self:fallY(a, dt) -- 2415
		return -- 2416
	end -- 2416
	if not isChild and self.escort.state == "calming" then -- 2416
		a.crouch = false -- 2420
		a.h = SOLDIER_H -- 2421
		a.vx = 0 -- 2422
		self.coyoteT = 0 -- 2423
		self.jumpBufT = 0 -- 2424
		self.playerJumped = false -- 2425
		self.jumpCutActive = false -- 2426
		self:fallY(a, dt) -- 2427
		return -- 2428
	end -- 2428
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2430
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2431
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2432
	local nearCover = not isChild and self:nearCover(a) -- 2433
	a.covered = nearCover and input.cover.held -- 2434
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2436
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2437
	if a.onGround then -- 2437
		self.coyoteT = 0.09 -- 2441
		self.playerJumped = false -- 2442
		self.jumpCutActive = false -- 2443
	else -- 2443
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2445
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2445
			self.jumpCutActive = true -- 2447
		end -- 2447
	end -- 2447
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2447
		self.jumpBufT = 0 -- 2451
	elseif input.jump.pressed then -- 2451
		self.jumpBufT = 0.1 -- 2453
		self.bufferedJumpReleased = input.jump.released -- 2454
	else -- 2454
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2456
		if self.jumpBufT > 0 and input.jump.released then -- 2456
			self.bufferedJumpReleased = true -- 2457
		end -- 2457
	end -- 2457
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2457
		a.rollT = 0 -- 2462
	end -- 2462
	if a.rollT > 0 then -- 2462
		if a.rollT <= 0.075 then -- 2462
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2462
				a.rollT = 0 -- 2466
				self.jumpBufT = 0 -- 2467
				self:shoot(a) -- 2468
				return -- 2469
			end -- 2469
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2469
				a.rollT = 0 -- 2472
				a.vy = SOLDIER_JUMP -- 2473
				a.onGround = false -- 2474
				self.coyoteT = 0 -- 2475
				self.jumpBufT = 0 -- 2476
				self.playerJumped = true -- 2477
				self.jumpCutActive = self.bufferedJumpReleased -- 2478
				self:flashSet("翻上去", 0.3) -- 2479
				return -- 2480
			end -- 2480
		end -- 2480
		local rollStep = math.min(dt, a.rollT) -- 2483
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2484
		local curveMul = 1.28 - 0.56 * progress -- 2485
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2486
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2487
		a.vx = a.facing * rollSpd * curveMul -- 2488
		self:slideX(a, a.vx * rollStep) -- 2489
		self:clampGateIdleBarrier(a) -- 2490
		self:fallY(a, dt, true) -- 2491
		if a.rollT <= 0 then -- 2491
			self:flashSet("翻滚结束", 0.5) -- 2493
		end -- 2493
		return -- 2495
	end -- 2495
	if not isChild and self.jumpBufT > 0 then -- 2495
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2499
		local vault = self:nearLowLedge(a, facing) -- 2500
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2501
		if canVault then -- 2501
			a.facing = facing -- 2503
			self.jumpBufT = 0 -- 2504
			a.vy = SOLDIER_JUMP -- 2505
			a.onGround = false -- 2506
			self.coyoteT = 0 -- 2507
			self.playerJumped = true -- 2508
			self.jumpCutActive = self.bufferedJumpReleased -- 2509
			self:flashSet("翻上去", 0.3) -- 2510
			return -- 2511
		end -- 2511
		if a.onGround then -- 2511
			a.facing = facing -- 2514
			self.jumpBufT = 0 -- 2515
			a.rollT = ROLL_TIME -- 2516
			self:flashSet("翻滚", 0.3) -- 2517
			return -- 2518
		end -- 2518
	end -- 2518
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2522
	if isChild then -- 2522
		if input.cover.held then -- 2522
			speed = CHILD_SLOW -- 2525
		end -- 2525
		if a.crouch then -- 2525
			speed = CHILD_SLOW -- 2528
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2528
			speed = CHILD_SPEED * 1.22 -- 2532
		end -- 2532
	else -- 2532
		if self:isEscortRoom() then -- 2532
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2536
		end -- 2536
		if a.covered then -- 2536
			speed = speed * 0.45 -- 2539
		end -- 2539
	end -- 2539
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2544
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2545
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2547
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2548
	if dir ~= 0 then -- 2548
		a.facing = dir > 0 and 1 or -1 -- 2550
	end -- 2550
	local targetVx = dir * speed * diagonal -- 2553
	if handsBusy then -- 2553
		a.vx = 0 -- 2555
	elseif dir ~= 0 then -- 2555
		local reversing = a.vx * targetVx < -1 -- 2557
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2558
		local maxStep = speed / rampTime * dt -- 2559
		local diffVx = targetVx - a.vx -- 2560
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2561
	else -- 2561
		local stopTime = a.onGround and 0.04 or 0.08 -- 2563
		local maxDecel = speed / stopTime * dt -- 2564
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2565
	end -- 2565
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2569
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2569
		a.vy = CHILD_JUMP -- 2571
		a.onGround = false -- 2572
		self.coyoteT = 0 -- 2573
		self.jumpBufT = 0 -- 2574
		self.playerJumped = true -- 2575
		self.jumpCutActive = self.bufferedJumpReleased -- 2576
		self:flashSet("跳", 0.25) -- 2577
	end -- 2577
	local previousDepth = a.depth -- 2581
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2582
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2583
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2584
	self:slideX(a, a.vx * dt) -- 2585
	self:clampGateIdleBarrier(a) -- 2586
	self:fallY(a, dt, true) -- 2587
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2587
		self:shoot(a) -- 2591
	end -- 2591
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2594
	local ____temp_113 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2595
	if ____temp_113 then -- 2595
		local ____opt_111 = self.room.campaign -- 2595
		____temp_113 = (____opt_111 and ____opt_111.reloadPuzzle) == true -- 2595
	end -- 2595
	if ____temp_113 and wantManualReload then -- 2595
		input.uiRightPressed = false -- 2597
		self:beginReload() -- 2598
	end -- 2598
end -- 2398
function Play.prototype.clampGateIdleBarrier(self, a) -- 2603
	if self.room.key ~= "gate" or self.phase ~= "gate-idle" then -- 2603
		return -- 2605
	end -- 2605
	local limitX = self.ox + 820 -- 2607
	if a.x > limitX then -- 2607
		a.x = limitX -- 2609
		a.vx = math.min(0, a.vx) -- 2610
		if self.gateBarrierFlashCd <= 0 then -- 2610
			self.gateBarrierFlashCd = 150 -- 2612
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 2613
		end -- 2613
	end -- 2613
end -- 2603
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 2619
	if probeDepth == nil then -- 2619
		probeDepth = a.depth -- 2619
	end -- 2619
	if dir == 0 or self.room.depth == nil then -- 2619
		return nil -- 2621
	end -- 2621
	local half = a.w / 2 -- 2623
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 2624
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 2625
	do -- 2625
		local i = 0 -- 2626
		while i < #self.boxes do -- 2626
			do -- 2626
				local b = self.boxes[i + 1] -- 2627
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 2627
					goto __continue379 -- 2629
				end -- 2629
				if b.y1 - a.y <= 46 then -- 2629
					goto __continue379 -- 2632
				end -- 2632
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2632
					goto __continue379 -- 2635
				end -- 2635
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 2635
					goto __continue379 -- 2638
				end -- 2638
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 2638
					goto __continue379 -- 2641
				end -- 2641
				return b -- 2643
			end -- 2643
			::__continue379:: -- 2643
			i = i + 1 -- 2626
		end -- 2626
	end -- 2626
	return nil -- 2645
end -- 2619
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 2649
	local road = self.room.depth -- 2650
	if road == nil or blocker.depth == nil then -- 2650
		return nil -- 2652
	end -- 2652
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 2654
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 2655
	local canFront = frontLane >= road.min -- 2656
	local canBack = backLane <= road.max -- 2657
	if not canFront and not canBack then -- 2657
		return nil -- 2659
	end -- 2659
	if canFront and canBack then -- 2659
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 2662
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 2663
		return frontCost <= backCost and frontLane or backLane -- 2664
	end -- 2664
	return canFront and frontLane or backLane -- 2666
end -- 2649
function Play.prototype.stepPartner(self, p, dt) -- 2670
	local a = self.partner -- 2671
	if not a.alive then -- 2671
		return -- 2673
	end -- 2673
	a.crouch = false -- 2675
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2676
	a.vx = 0 -- 2677
	a.depthSpeed = 0 -- 2678
	self:fallY(a, dt) -- 2679
end -- 2670
function Play.prototype.stepEscort(self, dt, input) -- 2686
	local a = self.partner -- 2687
	a.depthSpeed = 0 -- 2688
	if not a.alive then -- 2688
		return -- 2690
	end -- 2690
	if self.room.key == "gatepath" then -- 2690
		if self.carryOn then -- 2690
			return -- 2695
		end -- 2695
		local p = self.player -- 2698
		a.depth = p.depth -- 2699
		a.facing = p.facing -- 2700
		a.crouch = false -- 2701
		a.h = CHILD_H -- 2702
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2703
		a.y = p.y -- 2704
		a.vy = 0 -- 2705
		a.vx = p.vx -- 2706
		a.onGround = p.onGround -- 2707
		return -- 2708
	end -- 2708
	if not self:escortOn() then -- 2708
		a.vx = 0 -- 2711
		self:fallY(a, dt) -- 2712
		return -- 2713
	end -- 2713
	local p = self.player -- 2715
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2716
	local hadKnock1 = self.escort.knock1 -- 2717
	local hadKnock2 = self.escort.knock2 -- 2718
	self.calmConsumed = self.escort:update( -- 2719
		input, -- 2719
		p.x, -- 2719
		p.facing, -- 2719
		a.x, -- 2719
		dist -- 2719
	) -- 2719
	if not hadKnock1 and self.escort.knock1 then -- 2719
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2722
	end -- 2722
	if not hadKnock2 and self.escort.knock2 then -- 2722
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2725
	end -- 2725
	a.crouch = self.escort.crouchPose -- 2727
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2728
	local dir = self.escort:moveDir(a.x) -- 2729
	local ____temp_114 -- 2730
	if not self.escort.stopped and dir ~= 0 then -- 2730
		____temp_114 = self:findBlockingHighBox(a, dir) -- 2730
	else -- 2730
		____temp_114 = nil -- 2730
	end -- 2730
	local blocker = ____temp_114 -- 2730
	if not self.escort.stopped then -- 2730
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2732
		if blocker ~= nil then -- 2732
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 2734
			if bypass ~= nil then -- 2734
				targetDepth = bypass -- 2736
			end -- 2736
		elseif dir ~= 0 then -- 2736
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 2740
			if aheadPreferred ~= nil then -- 2740
				targetDepth = a.depth -- 2742
			end -- 2742
		end -- 2742
		local previousDepth = a.depth -- 2745
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2746
		local distance = math.max( -- 2747
			-travel, -- 2747
			math.min(travel, targetDepth - previousDepth) -- 2747
		) -- 2747
		self:slideDepth(a, distance) -- 2748
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2749
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 2749
			a.vy = CHILD_JUMP -- 2751
			a.onGround = false -- 2752
		end -- 2752
	end -- 2752
	a.vx = dir * CHILD_SPEED -- 2755
	if dir ~= 0 then -- 2755
		a.facing = dir -- 2757
		local before = a.x -- 2758
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2759
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 2759
			a.vy = CHILD_JUMP -- 2762
			a.onGround = false -- 2763
		end -- 2763
	end -- 2763
	self:fallY(a, dt) -- 2766
end -- 2686
function Play.prototype.escortOn(self) -- 2770
	if self.room.key == "checkpoint" then -- 2770
		return true -- 2772
	end -- 2772
	if self.room.key == "gatepath" then -- 2772
		return true -- 2775
	end -- 2775
	if self.room.key == "prologue" then -- 2775
		return self.phase == "prologue-follow" -- 2778
	end -- 2778
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2778
		return true -- 2782
	end -- 2782
	return self.room.key == "street" -- 2784
end -- 2770
function Play.prototype.storyLocked(self) -- 2788
	if self.caughtT > 0 then -- 2788
		return true -- 2790
	end -- 2790
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2790
		return true -- 2794
	end -- 2794
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2794
		return true -- 2797
	end -- 2797
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2797
		return true -- 2800
	end -- 2800
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2800
		return true -- 2803
	end -- 2803
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2803
		return true -- 2806
	end -- 2806
	if self.craftBench.active then -- 2806
		return true -- 2810
	end -- 2810
	return false -- 2812
end -- 2788
function Play.prototype.swapToChild(self, x) -- 2816
	local tmp = self.player -- 2817
	self.player = self.partner -- 2818
	self.partner = tmp -- 2819
	self.childMode = true -- 2820
	self.player.alive = true -- 2821
	self.player.x = self.ox + x -- 2822
	self.player.y = 0 -- 2823
	self.player.depth = 0 -- 2824
	self.player.depthSpeed = 0 -- 2825
	self.player.vy = 0 -- 2826
	self.player.vx = 0 -- 2827
	self.player.onGround = true -- 2828
	self.player.crouch = false -- 2829
	self.player.h = CHILD_H -- 2830
	self.player.facing = 1 -- 2831
	self.player.rollT = 0 -- 2832
	self.coyoteT = 0 -- 2833
	self.jumpBufT = 0 -- 2834
	self.playerJumped = false -- 2835
	self.jumpCutActive = false -- 2836
	self.partner.alive = true -- 2837
	self.cam.x = self.player.x -- 2838
end -- 2816
function Play.prototype.swapToSoldier(self, x, childX) -- 2842
	local tmp = self.player -- 2843
	self.player = self.partner -- 2844
	self.partner = tmp -- 2845
	self.childMode = false -- 2846
	self.player.alive = true -- 2847
	self.player.x = self.ox + x -- 2848
	self.player.y = 0 -- 2849
	self.player.depth = 0 -- 2850
	self.player.depthSpeed = 0 -- 2851
	self.player.vy = 0 -- 2852
	self.player.vx = 0 -- 2853
	self.player.onGround = true -- 2854
	self.player.crouch = false -- 2855
	self.player.h = SOLDIER_H -- 2856
	self.player.facing = 1 -- 2857
	self.player.rollT = 0 -- 2858
	self.coyoteT = 0 -- 2859
	self.jumpBufT = 0 -- 2860
	self.playerJumped = false -- 2861
	self.jumpCutActive = false -- 2862
	self.partner.alive = true -- 2863
	self.partner.x = self.ox + childX -- 2864
	self.partner.y = 0 -- 2865
	self.partner.depth = 0 -- 2866
	self.partner.depthSpeed = 0 -- 2867
	self.partner.vx = 0 -- 2868
	self.partner.vy = 0 -- 2869
	self.partner.onGround = true -- 2870
	self.partner.crouch = true -- 2871
	self.partner.h = CHILD_CROUCH_H -- 2872
	self.cam.x = self.player.x -- 2873
end -- 2842
function Play.prototype.stepStory(self, dt, input) -- 2877
	if self.room.key == "prologue" then -- 2877
		self:stepPrologue(dt, input) -- 2879
	elseif self.room.key == "street" then -- 2879
		self:stepStreet(dt, input) -- 2881
	elseif self.room.key == "gate" then -- 2881
		self:stepGate(dt, input) -- 2883
	elseif self.room.key == "gatepath" then -- 2883
		self:stepGatePath() -- 2885
	elseif self.room.key == "tower" then -- 2885
		self:stepTower(dt, input) -- 2887
	elseif self.room.key == "museum" then -- 2887
		self:stepMuseum(dt, input) -- 2889
	end -- 2889
end -- 2877
function Play.prototype.canPersistProgress(self) -- 2895
	return not self.isCampaign and self.run.source == "official" -- 2896
end -- 2895
function Play.prototype.wellWindow(self) -- 2900
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2901
end -- 2900
function Play.prototype.nearWell(self) -- 2906
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2907
end -- 2906
function Play.prototype.pickWell(self) -- 2915
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2915
		return false -- 2917
	end -- 2917
	self.phase = "prologue-well" -- 2919
	self.phaseTick = 0 -- 2920
	self.wellOpen = false -- 2921
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2922
	self:log("旧井拾取") -- 2923
	return true -- 2924
end -- 2915
function Play.prototype.stepPrologue(self, dt, input) -- 2927
	local child = self.partner -- 2928
	if self.museumReturn then -- 2928
		self.museumReturn = false -- 2931
		self.phase = "prologue-wait" -- 2932
		self.phaseTick = 0 -- 2933
		self.player.x = self.ox + 260 -- 2934
		self.player.y = 0 -- 2935
		self.player.depth = 0 -- 2936
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2937
	end -- 2937
	if self.phase == "prologue-wake" then -- 2937
		self.introTick = self.introTick + 1 -- 2941
		if self.introTick == 60 then -- 2941
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2943
		end -- 2943
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2943
			self.phase = "prologue-shadow" -- 2946
			self.introTick = 0 -- 2947
			self:flashSet("门缝里两道影子", 1.2) -- 2948
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2949
		end -- 2949
		return -- 2951
	end -- 2951
	if self.phase == "prologue-shadow" then -- 2951
		self.introTick = self.introTick + 1 -- 2954
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2954
			self.phase = "prologue-escape" -- 2957
			self.introTick = 0 -- 2958
			self.escapeRemaining = self.escapeDuration -- 2959
			self.escapeRetryCount = 0 -- 2960
			self:swapToChild(100) -- 2961
			self:flashSet( -- 2962
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2962
				1.6 -- 2962
			) -- 2962
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2963
		end -- 2963
		return -- 2967
	end -- 2967
	if self.phase == "prologue-escape" then -- 2967
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2970
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2970
			self.phase = "prologue-hide" -- 2973
			self.introTick = 0 -- 2974
			self.player.vx = 0 -- 2975
			self.player.crouch = true -- 2976
			self.player.h = CHILD_CROUCH_H -- 2977
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2978
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2979
			return -- 2983
		end -- 2983
		if self.escapeRemaining <= 0 then -- 2983
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2987
			self.player.x = self.ox + 100 -- 2988
			self.player.y = 0 -- 2989
			self.player.depth = 0 -- 2990
			self.player.vx = 0 -- 2991
			self.player.vy = 0 -- 2992
			self.escapeRemaining = self.escapeDuration -- 2993
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2994
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2995
			return -- 2996
		end -- 2996
		return -- 2998
	end -- 2998
	if self.phase == "prologue-hide" then -- 2998
		self.introTick = self.introTick + 1 -- 3001
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3001
			self.phase = "prologue-wait" -- 3004
			self.phaseTick = 0 -- 3005
			self.introTick = 0 -- 3006
			self:swapToSoldier(260, 300) -- 3007
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 3008
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3009
		end -- 3009
		return -- 3011
	end -- 3011
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3014
	if self.phase == "prologue-wait" then -- 3014
		child.crouch = true -- 3016
		child.h = CHILD_CROUCH_H -- 3017
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3017
			self:pickWell() -- 3019
			return -- 3020
		end -- 3020
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3020
			self.archive.museumPhase = "well_reflect" -- 3025
			self.archiveDirty = true -- 3026
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3027
			return -- 3028
		end -- 3028
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3030
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3032
		if near and input.interact.pressed then -- 3032
			self.phase = "prologue-give" -- 3034
			self.phaseTick = 0 -- 3035
			self:flashSet("递出针套", 1) -- 3036
		end -- 3036
		return -- 3038
	end -- 3038
	if self.phase == "prologue-well" then -- 3038
		self.phaseTick = self.phaseTick + 1 -- 3042
		if self.phaseTick == 12 then -- 3042
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3044
		elseif self.phaseTick >= 30 then -- 3044
			self.phase = "prologue-wait" -- 3046
			self.phaseTick = 0 -- 3047
			self.wellTaken = true -- 3048
			self.wellOpen = false -- 3049
			self.run.archive.artifactOwned = true -- 3050
			self.archiveDirty = true -- 3051
			self:emit("artifactFound", { -- 3052
				x = self.ox + self.wellX, -- 3053
				y = 0, -- 3053
				room = "prologue", -- 3053
				once = true, -- 3053
				source = self.run.source -- 3054
			}) -- 3054
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3056
			self:log("井底取到时间穿梭器") -- 3057
		end -- 3057
		return -- 3059
	end -- 3059
	if self.phase == "prologue-give" then -- 3059
		self.phaseTick = self.phaseTick + 1 -- 3062
		if self.phaseTick == 36 then -- 3062
			self:flashSet("针套递过去", 0.9) -- 3064
		elseif self.phaseTick == 108 then -- 3064
			self:flashSet("纸条塞进针套", 1) -- 3066
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3066
			self.phase = "prologue-follow" -- 3068
			self.phaseTick = 0 -- 3069
			child.crouch = false -- 3070
			child.h = CHILD_H -- 3071
			self:flashSet("她跟上了", 1.2) -- 3072
		end -- 3072
		return -- 3074
	end -- 3074
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3074
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3078
		self:requestRoom(next, "序章跟到门口") -- 3079
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3080
	end -- 3080
end -- 2927
function Play.prototype.stepStreet(self, dt, input) -- 3085
	local p = self.player -- 3086
	local c = self.partner -- 3087
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3087
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3089
		self:requestRoom(next, "两人都到街尾") -- 3090
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3091
	end -- 3091
end -- 3085
function Play.prototype.spawnGateWave(self) -- 3095
	local ____self_115, ____gateSpawned_116 = self, "gateSpawned" -- 3095
	local ____self_gateSpawned_117 = ____self_115[____gateSpawned_116] -- 3095
	____self_115[____gateSpawned_116] = ____self_gateSpawned_117 + 1 -- 3096
	local idx = ____self_gateSpawned_117 -- 3096
	local enemy = { -- 3097
		x = self.ox + 620 + idx * 62, -- 3098
		y = 0, -- 3098
		w = 26, -- 3098
		h = 84, -- 3098
		alive = true, -- 3099
		hitT = 0, -- 3099
		warnT = 0, -- 3099
		fireCd = 90 + idx * 45 -- 3099
	} -- 3099
	local ____self_enemies_118 = self.enemies -- 3099
	____self_enemies_118[#____self_enemies_118 + 1] = enemy -- 3101
	return enemy -- 3102
end -- 3095
function Play.prototype.restoreGateSession(self, s) -- 3106
	local ____opt_119 = self.room.story -- 3106
	local g = ____opt_119 and ____opt_119.gate -- 3107
	if g == nil then -- 3107
		return -- 3108
	end -- 3108
	self.gateFailCount = s.gateFailCount or 0 -- 3109
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3109
		return -- 3110
	end -- 3110
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3111
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3112
	self.gateRestartArmed = not self.gateNeedConfirm -- 3113
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3113
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3113
			local px = math.max( -- 3116
				self.room.minX + self.partner.w / 2, -- 3116
				math.min(g.waitX, s.partnerX) -- 3116
			) -- 3116
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3117
		end -- 3117
		return -- 3119
	end -- 3119
	self.partner.x = g.waitX -- 3121
	if s.phase ~= "gate-hold" then -- 3121
		return -- 3122
	end -- 3122
	self.phase = "gate-hold" -- 3123
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3124
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3124
		local ____opt_121 = s.gateEnemies -- 3124
		local saved = ____opt_121 and ____opt_121[self.gateSpawned + 1] -- 3126
		local enemy = self:spawnGateWave() -- 3127
		if saved ~= nil then -- 3127
			enemy.x = math.max( -- 3130
				self.room.minX, -- 3130
				math.min(self.room.maxX, saved.x) -- 3130
			) -- 3130
			enemy.alive = saved.alive -- 3131
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3132
			enemy.fireCd = saved.fireCd -- 3133
		end -- 3133
	end -- 3133
end -- 3106
function Play.prototype.stepGate(self, dt, input) -- 3139
	local ____temp_123 -- 3140
	if self.room.story == nil then -- 3140
		____temp_123 = nil -- 3140
	else -- 3140
		____temp_123 = self.room.story.gate -- 3140
	end -- 3140
	local g = ____temp_123 -- 3140
	if g == nil then -- 3140
		return -- 3142
	end -- 3142
	local p = self.player -- 3144
	if self.gateBarrierFlashCd > 0 then -- 3144
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3146
	end -- 3146
	if self.phase == "gate-idle" then -- 3146
		local a = self.partner -- 3150
		local gap = g.waitX - a.x -- 3151
		if math.abs(gap) > 3 then -- 3151
			a.facing = gap > 0 and 1 or -1 -- 3153
			a.vx = a.facing * CHILD_SPEED -- 3154
			local beforeX = a.x -- 3155
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3156
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3156
				a.vy = CHILD_JUMP -- 3158
				a.onGround = false -- 3159
			end -- 3159
			self:fallY(a, dt) -- 3161
		else -- 3161
			a.vx = 0 -- 3163
			a.x = g.waitX -- 3164
		end -- 3164
		local nearWinch = self:isNearGateWinchZone(p) -- 3167
		local atWinch = self:isAtGateWinch(p) -- 3168
		local atWait = self:isGatePartnerReady() -- 3169
		local function snapWinchIfNeeded() -- 3170
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3170
				local snapX = p.x + p.w / 2 > self.ox + 40 and p.x - p.w / 2 < self.ox + 100 and g.winchX or p.x -- 3172
				self:placeActorSafely(p, snapX, 0, 0) -- 3173
			end -- 3173
		end -- 3170
		if self.gateNeedConfirm then -- 3170
			if not input.interact.held then -- 3170
				self.gateRestartArmed = true -- 3180
			end -- 3180
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3180
				snapWinchIfNeeded() -- 3183
				self.gateNeedConfirm = false -- 3184
				self.gateRestartArmed = true -- 3185
				self.phase = "gate-hold" -- 3186
				self.gateTick = 0 -- 3187
				self.gateSpawned = 0 -- 3188
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3189
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3190
			end -- 3190
			return -- 3192
		end -- 3192
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3192
			snapWinchIfNeeded() -- 3195
			self.phase = "gate-hold" -- 3196
			self.gateTick = 0 -- 3197
			self.gateSpawned = 0 -- 3198
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3199
		end -- 3199
		return -- 3201
	end -- 3201
	if self.phase == "gate-hold" then -- 3201
		self.gateTick = self.gateTick + 1 -- 3204
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3204
			local idx = self.gateSpawned -- 3207
			self:spawnGateWave() -- 3208
			self:flashSet( -- 3209
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3209
				0.9 -- 3209
			) -- 3209
		end -- 3209
		if self.gateTick == 900 then -- 3209
			self:flashSet("棚布落下", 1) -- 3212
		elseif self.gateTick == 2100 then -- 3212
			self:flashSet("门底透进冷光了", 1) -- 3214
		end -- 3214
		if self.gateTick >= g.holdTicks then -- 3214
			self:captureGateBlood() -- 3219
			self.phase = "gate-send" -- 3220
			self.phaseTick = 0 -- 3221
			self.enemies = {} -- 3223
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3224
		end -- 3224
		return -- 3226
	end -- 3226
	if self.phase == "gate-send" then -- 3226
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3229
		if near and input.interact.pressed then -- 3229
			self:commitRoute() -- 3233
			self:swapToChild(g.doorX + 30) -- 3234
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3235
			self.phaseTick = 0 -- 3236
			self.countTick = 0 -- 3237
			self.gateCountDoneEmitted = false -- 3238
			self.countArmed = false -- 3240
			self.countPrevMove = input.moveX -- 3241
			self:flashSet("门开了 · 送她出去", 1.8) -- 3242
		end -- 3242
		return -- 3244
	end -- 3244
	if self.phase == "gate-farewell" then -- 3244
		self.phaseTick = self.phaseTick + 1 -- 3247
		self.countPrevMove = input.moveX -- 3248
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3248
			self.phase = "gate-count" -- 3250
			self.phaseTick = 0 -- 3251
			self.countTick = 0 -- 3252
			self.gateCountDoneEmitted = false -- 3253
			self.countArmed = false -- 3254
		end -- 3254
		return -- 3256
	end -- 3256
	if self.phase == "gate-count" then -- 3256
		self.countTick = self.countTick + 1 -- 3259
		if self.countTick == 360 then -- 3259
			self:flashSet("门关上", 0.9) -- 3261
		end -- 3261
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3261
			self.gateCountDoneEmitted = true -- 3264
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3265
			if self.storyRoute == "soldier" then -- 3265
				self.phase = "gate-wait" -- 3271
				self.phaseTick = 0 -- 3272
				self.knocks = 1 -- 3273
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3274
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3276
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3277
			else -- 3277
				self:flashSet("数到二十", 2.2) -- 3279
			end -- 3279
		end -- 3279
		local prevMove = self.countPrevMove -- 3284
		self.countPrevMove = input.moveX -- 3285
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3285
			if prevMove <= 0 and input.moveX > 0 then -- 3285
				self.countArmed = true -- 3288
			end -- 3288
			if self.countArmed and input.moveX > 0 then -- 3288
				self.phase = "gate-walk" -- 3291
				self.phaseTick = 0 -- 3292
				self:flashSet("她迈出第一步", 1.4) -- 3293
				self:emit("storyExit", { -- 3294
					route = "child", -- 3294
					via = "walk", -- 3294
					countTick = self.countTick, -- 3294
					hp = self.hp, -- 3294
					maxHp = self.maxHp -- 3294
				}) -- 3294
			end -- 3294
		end -- 3294
		return -- 3297
	end -- 3297
	if self.phase == "gate-wait" then -- 3297
		self.phaseTick = self.phaseTick + 1 -- 3301
		if self.phaseTick == 12 then -- 3301
			self.knocks = 2 -- 3303
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3304
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3305
		end -- 3305
		local held = input.interact.held or self.intentGateReunionHold -- 3307
		if not held then -- 3307
			if self.handTicks > 0 then -- 3307
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3310
			end -- 3310
			self.handTicks = 0 -- 3312
			self.handArmed = true -- 3313
			return -- 3314
		end -- 3314
		if self.handArmed then -- 3314
			self.handTicks = self.handTicks + 1 -- 3317
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3317
				self.intentGateReunionHold = false -- 3319
				self.phase = "gate-hand" -- 3320
				self.phaseTick = 0 -- 3321
				self.handDone = true -- 3322
				self.tied = true -- 3323
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3324
				if not self.lineSaid then -- 3324
					self.lineSaid = true -- 3326
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3327
				end -- 3327
				self:flashSet("我们走吧。", 3) -- 3329
			end -- 3329
		end -- 3329
		return -- 3332
	end -- 3332
	if self.phase == "gate-hand" then -- 3332
		self.phaseTick = self.phaseTick + 1 -- 3336
		if self.phaseTick == 30 then -- 3336
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3338
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3338
			self:emit("storyExit", { -- 3340
				route = "soldier", -- 3340
				via = "hand", -- 3340
				handTicks = self.handTicks, -- 3340
				hp = self.hp, -- 3340
				maxHp = self.maxHp -- 3340
			}) -- 3340
			self:requestRoom("gatepath", "牵手同行") -- 3341
		end -- 3341
		return -- 3343
	end -- 3343
	if self.phase == "gate-walk" then -- 3343
		if self.player.x >= g.exitX then -- 3343
			self:requestRoom("outside", "走出城门") -- 3348
			self:flashSet("出城门 · 城外", 1.4) -- 3349
		end -- 3349
	end -- 3349
end -- 3139
function Play.prototype.captureGateBlood(self) -- 3358
	self.hpAtGate = self.hp -- 3359
	self.maxHpAtGate = self.maxHp -- 3360
end -- 3358
function Play.prototype.commitRoute(self) -- 3367
	if self.storySettled then -- 3367
		return -- 3369
	end -- 3369
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3371
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3372
	self.hpAtGate = hp -- 3373
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3374
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3375
	self.storySettled = true -- 3376
	self.sessionDirty = true -- 3377
	self:emit("storyRouteLocked", { -- 3378
		route = self.storyRoute, -- 3379
		hp = self.hp, -- 3379
		maxHp = self.maxHp, -- 3379
		hpAtGate = self.hpAtGate, -- 3380
		maxHpAtGate = self.maxHpAtGate -- 3380
	}) -- 3380
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3382
end -- 3367
function Play.prototype.syncStory(self) -- 3386
	local s = self.run.story -- 3387
	if s == nil then -- 3387
		return -- 3389
	end -- 3389
	s.hp = self.hp -- 3391
	s.maxHp = self.maxHp -- 3392
	s.route = self.storyRoute -- 3393
	s.settled = self.storySettled -- 3394
	s.hpAtGate = self.hpAtGate -- 3395
	s.maxHpAtGate = self.maxHpAtGate -- 3396
	s.handDone = self.handDone -- 3397
	s.lineSaid = self.lineSaid -- 3398
	s.tied = self.tied -- 3399
	s.carry = self.carryOn -- 3400
	s.museumReturn = self.museumReturn -- 3401
	s.escortDone = self.escortDone -- 3402
	s.craftedWeapon = self.run.story.craftedWeapon -- 3403
	s.equippedWeapon = self.equippedWeapon -- 3404
	s.ending = self.run.story.ending -- 3405
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3405
		s.phase = self.phase -- 3407
		s.phaseTick = self.phaseTick -- 3408
	end -- 3408
	if self.room.key == "gate" then -- 3408
		s.countTick = self.countTick -- 3411
		s.handTicks = self.handTicks -- 3412
	end -- 3412
	if self.room.key == "prologue" then -- 3412
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3412
			s.phase = self.phase -- 3417
			s.phaseTick = self.phaseTick -- 3418
		end -- 3418
	end -- 3418
	if self.room.key == "tower" then -- 3418
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3418
			s.phase = self.phase -- 3424
			s.phaseTick = self.phaseTick -- 3425
		end -- 3425
	end -- 3425
end -- 3386
function Play.prototype.stepGatePath(self) -- 3431
	local ____temp_124 -- 3432
	if self.room.story == nil then -- 3432
		____temp_124 = nil -- 3432
	else -- 3432
		____temp_124 = self.room.story.gatepath -- 3432
	end -- 3432
	local gp = ____temp_124 -- 3432
	if self.phase == "gatepath-start" then -- 3432
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3432
			self.carryOn = true -- 3435
			self.phase = "gatepath-carry" -- 3436
			self.phaseTick = 0 -- 3437
			self.pathDone = true -- 3438
			self.escortDone = false -- 3439
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3440
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3441
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3442
		end -- 3442
		return -- 3444
	end -- 3444
	if self.phase == "gatepath-carry" then -- 3444
		self.phaseTick = self.phaseTick + 1 -- 3447
		if self.phaseTick == 20 then -- 3447
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3449
		end -- 3449
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3449
			self:requestRoom(gp.next, "背负进首战") -- 3452
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3453
		end -- 3453
	end -- 3453
end -- 3431
function Play.prototype.carryPose(self) -- 3462
	local p = self.player -- 3463
	local a = self.partner -- 3464
	a.alive = true -- 3465
	a.x = p.x - p.facing * 12 -- 3466
	a.y = p.y + 26 -- 3467
	a.depth = p.depth -- 3468
	a.vx = p.vx -- 3469
	a.vy = 0 -- 3470
	a.onGround = true -- 3471
	a.crouch = false -- 3472
	a.h = CHILD_CROUCH_H -- 3473
	a.facing = p.facing -- 3474
end -- 3462
function Play.prototype.stepMuseum(self, dt, input) -- 3482
	self.partner.alive = false -- 3483
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3484
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3487
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3488
	local intentTarget = self.pendingMuseumIntentTarget -- 3489
	self.pendingMuseumIntentTarget = "" -- 3490
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3491
	if self.phase == "museum-cabinet" then -- 3491
		if atCase and interactHit or intentTarget == "cabinet" then -- 3491
			self.phase = "museum-hall" -- 3494
			self.phaseTick = 0 -- 3495
			if self:canPersistProgress() then -- 3495
				self.archive.museumPhase = "hall_walk" -- 3497
				self.archiveDirty = true -- 3498
			end -- 3498
			self:emit( -- 3500
				"museumStep", -- 3500
				{ -- 3500
					step = "cabinet", -- 3500
					x = self.ox + mu.cabinetX, -- 3500
					persisted = self:canPersistProgress() -- 3500
				} -- 3500
			) -- 3500
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3501
		end -- 3501
		return -- 3503
	end -- 3503
	if self.phase == "museum-hall" then -- 3503
		if intentTarget == "lamp_direct" and nearLamp then -- 3503
			self:emit( -- 3507
				"museumStep", -- 3507
				{ -- 3507
					step = "hall", -- 3507
					x = self.ox + mu.hallX, -- 3507
					persisted = self:canPersistProgress() -- 3507
				} -- 3507
			) -- 3507
			self.phase = "museum-return" -- 3508
			self.phaseTick = 0 -- 3509
			if self:canPersistProgress() then -- 3509
				self.archive.museumPhase = "return_cabinet" -- 3511
				self.archiveDirty = true -- 3512
			end -- 3512
			self:emit( -- 3514
				"museumStep", -- 3514
				{ -- 3514
					step = "lamp", -- 3514
					x = self.ox + mu.lampX, -- 3514
					persisted = self:canPersistProgress() -- 3514
				} -- 3514
			) -- 3514
			self:flashSet("灯 · 转向西窗", 1.8) -- 3515
			return -- 3516
		end -- 3516
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3516
			self.phase = "museum-lamp" -- 3519
			self.phaseTick = 0 -- 3520
			if self:canPersistProgress() then -- 3520
				self.archive.museumPhase = "lamp_turn" -- 3522
				self.archiveDirty = true -- 3523
			end -- 3523
			self:emit( -- 3525
				"museumStep", -- 3525
				{ -- 3525
					step = "hall", -- 3525
					x = self.ox + mu.hallX, -- 3525
					persisted = self:canPersistProgress() -- 3525
				} -- 3525
			) -- 3525
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3526
		end -- 3526
		return -- 3528
	end -- 3528
	if self.phase == "museum-lamp" then -- 3528
		if nearLamp and interactHit then -- 3528
			self.phase = "museum-return" -- 3532
			self.phaseTick = 0 -- 3533
			if self:canPersistProgress() then -- 3533
				self.archive.museumPhase = "return_cabinet" -- 3535
				self.archiveDirty = true -- 3536
			end -- 3536
			self:emit( -- 3538
				"museumStep", -- 3538
				{ -- 3538
					step = "lamp", -- 3538
					x = self.ox + mu.lampX, -- 3538
					persisted = self:canPersistProgress() -- 3538
				} -- 3538
			) -- 3538
			self:flashSet("灯 · 转向西窗", 1.8) -- 3539
		end -- 3539
		return -- 3541
	end -- 3541
	if self.phase == "museum-return" then -- 3541
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3541
			self.phase = "museum-knock" -- 3545
			self.phaseTick = 0 -- 3546
			self:emit( -- 3547
				"museumStep", -- 3547
				{ -- 3547
					step = "knock", -- 3547
					count = 1, -- 3547
					x = self.ox + mu.cabinetX, -- 3547
					persisted = self:canPersistProgress() -- 3547
				} -- 3547
			) -- 3547
			self:flashSet("回柜边 · 第一下", 0.8) -- 3548
		end -- 3548
		return -- 3550
	end -- 3550
	if self.phase == "museum-knock" then -- 3550
		self.phaseTick = self.phaseTick + 1 -- 3553
		if self.phaseTick == 8 then -- 3553
			self:emit( -- 3555
				"museumStep", -- 3555
				{ -- 3555
					step = "knock", -- 3555
					count = 2, -- 3555
					x = self.ox + mu.cabinetX, -- 3555
					persisted = self:canPersistProgress() -- 3555
				} -- 3555
			) -- 3555
			self:flashSet("回柜边 · 第二下", 0.8) -- 3556
		elseif self.phaseTick >= 36 then -- 3556
			self.phase = "museum-done" -- 3558
			self.phaseTick = 0 -- 3559
			if self:canPersistProgress() then -- 3559
				self.archive.museumSeen = true -- 3561
				self.archive.museumPhase = "done" -- 3562
				self.archiveDirty = true -- 3563
			end -- 3563
			self:emit( -- 3565
				"museumDone", -- 3565
				{ -- 3565
					steps = 4, -- 3565
					museumSeen = self.archive.museumSeen, -- 3565
					persisted = self:canPersistProgress() -- 3565
				} -- 3565
			) -- 3565
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3566
			self:log("博物馆 · 回柜边") -- 3567
		end -- 3567
		return -- 3569
	end -- 3569
	if interactHit then -- 3569
		self.museumReturn = true -- 3572
		self:requestRoom("prologue", "回柜边") -- 3573
	end -- 3573
end -- 3482
function Play.prototype.openTowerDoor(self) -- 3577
	self.towerDoorOpen = true -- 3578
	do -- 3578
		local i = 0 -- 3579
		while i < #self.boxes do -- 3579
			if self.boxes[i + 1].id == "tower_door" then -- 3579
				self.boxes[i + 1].hidden = true -- 3581
			end -- 3581
			i = i + 1 -- 3579
		end -- 3579
	end -- 3579
	self.run.story.segments.tower_door = true -- 3584
end -- 3577
function Play.prototype.writeTowerNames(self) -- 3587
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3588
end -- 3587
function Play.prototype.stepTower(self, dt, input) -- 3591
	local ____temp_125 -- 3592
	if self.room.story == nil then -- 3592
		____temp_125 = nil -- 3592
	else -- 3592
		____temp_125 = self.room.story.tower -- 3592
	end -- 3592
	local t = ____temp_125 -- 3592
	if t == nil then -- 3592
		return -- 3594
	end -- 3594
	if self.storyRoute == "soldier" and self.partner.alive then -- 3594
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3598
		local gap = targetX - self.partner.x -- 3599
		if math.abs(gap) > 2 then -- 3599
			local dir = gap > 0 and 1 or -1 -- 3601
			local stepDist = math.min( -- 3602
				math.abs(gap), -- 3602
				SOLDIER_SPEED * dt -- 3602
			) -- 3602
			self.partner.facing = dir -- 3603
			self.partner.vx = dir * SOLDIER_SPEED -- 3604
			local ____self_partner_126, ____x_127 = self.partner, "x" -- 3604
			____self_partner_126[____x_127] = ____self_partner_126[____x_127] + dir * stepDist -- 3605
		else -- 3605
			self.partner.vx = 0 -- 3607
			self.partner.facing = 1 -- 3608
		end -- 3608
		local depthGap = self.player.depth - self.partner.depth -- 3610
		if math.abs(depthGap) > 2 then -- 3610
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3612
			self:slideDepth( -- 3613
				self.partner, -- 3613
				math.max( -- 3613
					-maxD, -- 3613
					math.min(maxD, depthGap) -- 3613
				) -- 3613
			) -- 3613
		end -- 3613
	end -- 3613
	if self.phase == "tower-wait" then -- 3613
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3617
		if near and input.interact.pressed then -- 3617
			self.phase = "tower-knock" -- 3619
			self.phaseTick = 0 -- 3620
			self.knocks = 1 -- 3621
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3622
			self:flashSet("叩两下 · 第一声", 0.6) -- 3623
		end -- 3623
		return -- 3625
	end -- 3625
	if self.phase == "tower-knock" then -- 3625
		self.phaseTick = self.phaseTick + 1 -- 3628
		local replyFlashTick = math.max( -- 3629
			TOWER_REPLY_TICK + 16, -- 3629
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3629
		) -- 3629
		if self.phaseTick == TOWER_REPLY_TICK then -- 3629
			self.knocks = 2 -- 3631
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3632
			self:flashSet("叩两下 · 第二声", 0.6) -- 3633
		elseif self.phaseTick == replyFlashTick then -- 3633
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3635
		elseif self.phaseTick >= t.knockTicks then -- 3635
			self:openTowerDoor() -- 3637
			self.phase = "tower-enter" -- 3638
			self.phaseTick = 0 -- 3639
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3640
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3641
		end -- 3641
		return -- 3643
	end -- 3643
	if self.phase == "tower-enter" then -- 3643
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3643
			self.phase = "tower-desk" -- 3647
			self.phaseTick = 0 -- 3648
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3649
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3650
		end -- 3650
		return -- 3652
	end -- 3652
	if self.phase == "tower-desk" then -- 3652
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3655
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3656
		if not near or not input.interact.held then -- 3656
			self.deskHold = 0 -- 3658
			return -- 3659
		end -- 3659
		self.deskHold = self.deskHold + 1 -- 3661
		if self.deskHold == 12 then -- 3661
			self:flashSet("针套 · 放在桌上", 1) -- 3663
		elseif self.deskHold == 24 then -- 3663
			self:flashSet("指南针 · 压住纸条", 1) -- 3665
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3665
			self.towerHanded = true -- 3667
			self.deskHold = 0 -- 3668
			self.run.story.segments.tower_handover = true -- 3669
			self.phase = "tower-given" -- 3670
			self.phaseTick = 0 -- 3671
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3672
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3677
		end -- 3677
		return -- 3679
	end -- 3679
	if self.phase == "tower-given" then -- 3679
		local soldier = self.storyRoute == "soldier" -- 3684
		self.phaseTick = self.phaseTick + 1 -- 3685
		if self.phaseTick == TOWER_NAME_TICK then -- 3685
			self:writeTowerNames() -- 3687
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3688
		elseif self.phaseTick == 120 then -- 3688
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3690
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3690
			self.phase = "tower-end" -- 3692
			self.phaseTick = 0 -- 3693
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3694
			if not self.run.finished then -- 3694
				self.run.finished = true -- 3696
				local ending = soldier and "reunion" or "lamp" -- 3697
				self.run.story.ending = ending -- 3698
				local ____soldier_128 -- 3701
				if soldier then -- 3701
					____soldier_128 = self.run.story.segments.escort5 == true -- 3702
				else -- 3702
					____soldier_128 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3703
				end -- 3703
				local played = ____soldier_128 -- 3701
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3704
				if official then -- 3704
					if soldier then -- 3704
						self.run.archive.soldierCleared = true -- 3708
					else -- 3708
						self.run.archive.childCleared = true -- 3710
					end -- 3710
					self.archiveDirty = true -- 3712
				end -- 3712
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3714
				self:emit("endingReached", { -- 3715
					route = soldier and "soldier" or "child", -- 3716
					ending = ending, -- 3717
					official = official, -- 3718
					source = self.run.source, -- 3719
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3720
					childCleared = self.run.archive.childCleared, -- 3721
					soldierCleared = self.run.archive.soldierCleared, -- 3722
					artifactOwned = self.run.archive.artifactOwned, -- 3723
					equipped = self.equippedWeapon -- 3724
				}) -- 3724
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3726
			end -- 3726
		end -- 3726
		return -- 3729
	end -- 3729
	self.phaseTick = self.phaseTick + 1 -- 3731
	local held = input.interact.held or input.retry.held -- 3732
	if self.towerEndMustRelease then -- 3732
		if not held then -- 3732
			self.towerEndMustRelease = false -- 3735
		end -- 3735
		return -- 3737
	end -- 3737
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3739
	if self.phaseTick < waitTicks then -- 3739
		if input.interact.pressed or input.retry.pressed then -- 3739
			self.towerEndMustRelease = held -- 3742
		end -- 3742
		return -- 3744
	end -- 3744
	if input.interact.pressed or input.retry.pressed then -- 3744
		self.restartStory = true -- 3748
		self:requestRoom("prologue", "片尾再玩") -- 3749
		self:flashSet("回到序章", 1.4) -- 3750
	end -- 3750
end -- 3591
function Play.prototype.stepChase(self, dt, input) -- 3755
	if self.caughtT > 0 then -- 3755
		self.caughtT = self.caughtT - dt -- 3757
		if self.caughtT <= 0 then -- 3757
			self:recoverFromCaught() -- 3759
		end -- 3759
		return -- 3761
	end -- 3761
	if self.room.key == "village" then -- 3761
		self:stepScavChase(dt) -- 3764
	elseif self.room.key == "forest" then -- 3764
		self:stepForestRoute() -- 3766
		self:stepDog(dt) -- 3767
		if self.player.x >= self.ox + 1450 then -- 3767
			self:requestRoom("tower", "到林缘北塔") -- 3770
			self:flashSet("林缘 · 北塔", 1.4) -- 3771
		end -- 3771
	end -- 3771
end -- 3755
function Play.prototype.isUnderVillageTable(self, p) -- 3777
	if p == nil then -- 3777
		p = self.player -- 3777
	end -- 3777
	local arch = self.room.arch -- 3778
	if self.room.key ~= "village" or arch.h <= 0 then -- 3778
		return false -- 3780
	end -- 3780
	local archDepth = arch.depth or self.room.depth -- 3782
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3783
end -- 3777
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3789
	local dx = targetX - x -- 3800
	local dz = targetDepth - depth -- 3801
	local dist = math.sqrt(dx * dx + dz * dz) -- 3802
	local maxStep = speed * dt -- 3803
	if dist <= 0.001 then -- 3803
		return {x = x, depth = depth, arrived = true} -- 3805
	end -- 3805
	local step = math.min(dist, maxStep) -- 3807
	local vx = dx / dist * step -- 3808
	local vz = dz / dist * step -- 3809
	local road = self.room.depth -- 3811
	local minD = road ~= nil and road.min + halfD or depth -- 3812
	local maxD = road ~= nil and road.max - halfD or depth -- 3813
	local nx = math.max( -- 3816
		self.room.minX + halfW, -- 3816
		math.min(self.room.maxX - halfW, x + vx) -- 3816
	) -- 3816
	local blocker -- 3817
	do -- 3817
		local i = 0 -- 3818
		while i < #self.boxes do -- 3818
			do -- 3818
				local b = self.boxes[i + 1] -- 3819
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3819
					goto __continue595 -- 3821
				end -- 3821
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3821
					goto __continue595 -- 3824
				end -- 3824
				if not overlapsDepth(depth, b.depth, halfD) then -- 3824
					goto __continue595 -- 3827
				end -- 3827
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3827
					if x <= b.x0 then -- 3827
						nx = b.x0 - halfW -- 3831
					elseif x >= b.x1 then -- 3831
						nx = b.x1 + halfW -- 3833
					else -- 3833
						nx = x -- 3835
					end -- 3835
					blocker = b -- 3837
				end -- 3837
			end -- 3837
			::__continue595:: -- 3837
			i = i + 1 -- 3818
		end -- 3818
	end -- 3818
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3818
		local frontLane = blocker.depth.min - halfD - 4 -- 3842
		local backLane = blocker.depth.max + halfD + 4 -- 3843
		local canFront = frontLane >= minD -- 3844
		local canBack = backLane <= maxD -- 3845
		if canFront or canBack then -- 3845
			local steerDepth = depth -- 3847
			if canFront and canBack then -- 3847
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3849
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3850
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3851
			else -- 3851
				steerDepth = canFront and frontLane or backLane -- 3853
			end -- 3853
			local sdz = steerDepth - depth -- 3855
			if math.abs(sdz) > 0.5 then -- 3855
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3857
					math.abs(sdz), -- 3857
					maxStep -- 3857
				) -- 3857
			end -- 3857
		end -- 3857
	end -- 3857
	local nd = math.max( -- 3862
		minD, -- 3862
		math.min(maxD, depth + vz) -- 3862
	) -- 3862
	do -- 3862
		local i = 0 -- 3863
		while i < #self.boxes do -- 3863
			do -- 3863
				local b = self.boxes[i + 1] -- 3864
				local fp = b.depth -- 3865
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3865
					goto __continue609 -- 3867
				end -- 3867
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3867
					goto __continue609 -- 3870
				end -- 3870
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3870
					goto __continue609 -- 3873
				end -- 3873
				local front = fp.min - halfD -- 3875
				local back = fp.max + halfD -- 3876
				if depth <= front and nd > front then -- 3876
					nd = front -- 3878
				elseif depth >= back and nd < back then -- 3878
					nd = back -- 3880
				end -- 3880
			end -- 3880
			::__continue609:: -- 3880
			i = i + 1 -- 3863
		end -- 3863
	end -- 3863
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3884
	return {x = nx, depth = nd, arrived = rem < 4} -- 3885
end -- 3789
function Play.prototype.stepScavChase(self, dt) -- 3889
	local s = self.room.scavenger -- 3890
	if s == nil then -- 3890
		return -- 3892
	end -- 3892
	local p = self.player -- 3894
	if self.passed and p.x > self.ox + 440 then -- 3894
		if self.scavChase then -- 3894
			self.scavChase = false -- 3898
			self.scavState = "back" -- 3899
			self.scavT = 0 -- 3900
		end -- 3900
		return -- 3902
	end -- 3902
	local dx = p.x - self.scavX -- 3904
	local dz = p.depth - self.scavDepth -- 3905
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3906
	local arch = self.room.arch -- 3907
	local archDepth = arch.depth or self.room.depth -- 3908
	local underTable = self:isUnderVillageTable(p) -- 3909
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3911
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3916
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3917
	local ____distracted_130 = distracted -- 3918
	if ____distracted_130 then -- 3918
		local ____temp_129 -- 3918
		if lookDir > 0 then -- 3918
			____temp_129 = p.x < self.scavX - 8 -- 3918
		else -- 3918
			____temp_129 = p.x > self.scavX + 8 -- 3918
		end -- 3918
		____distracted_130 = ____temp_129 -- 3918
	end -- 3918
	local behindBack = ____distracted_130 and dist2D > 28 -- 3918
	local hidden = underTable or behindTableOrShelf or behindBack -- 3919
	local sightRange = p.crouch and 175 or 260 -- 3920
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3921
	if not self.scavChase then -- 3921
		if visible then -- 3921
			self.scavSee = self.scavSee + 1 -- 3924
			if self.scavSee >= 24 then -- 3924
				self.scavChase = true -- 3926
				self.scavState = "chase" -- 3927
				self.scavTargetX = p.x -- 3928
				self.scavTargetDepth = p.depth -- 3929
				self:flashSet("他看见你了", 1.2) -- 3930
			end -- 3930
		else -- 3930
			self.scavSee = 0 -- 3933
		end -- 3933
		return -- 3935
	end -- 3935
	if underTable or behindTableOrShelf then -- 3935
		self.scavSee = 0 -- 3939
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3940
		self.scavT = self.scavT - 1 -- 3941
		if self.scavT <= 0 then -- 3941
			self.scavChase = false -- 3943
			self.scavState = "back" -- 3944
			self:flashSet("他失去了目标", 1) -- 3945
		end -- 3945
		return -- 3947
	end -- 3947
	self.scavTargetX = p.x -- 3950
	self.scavTargetDepth = p.depth -- 3951
	local moved = self:moveNpcOnPlane( -- 3952
		self.scavX, -- 3952
		self.scavDepth, -- 3952
		p.x, -- 3952
		p.depth, -- 3952
		96, -- 3952
		dt, -- 3952
		14, -- 3952
		9, -- 3952
		s.h -- 3952
	) -- 3952
	self.scavX = moved.x -- 3953
	self.scavDepth = moved.depth -- 3954
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 3954
		self:caught() -- 3956
		return -- 3957
	end -- 3957
end -- 3889
function Play.prototype.insideBurrow(self) -- 3961
	local p = self.player -- 3962
	local roof = FOREST_BURROW -- 3963
	local x = p.x - self.ox -- 3964
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3965
end -- 3961
function Play.prototype.stepDog(self, dt) -- 3971
	local ____temp_131 -- 3972
	if self.room.story == nil then -- 3972
		____temp_131 = nil -- 3972
	else -- 3972
		____temp_131 = self.room.story.dog -- 3972
	end -- 3972
	local dog = ____temp_131 -- 3972
	if dog == nil then -- 3972
		return -- 3974
	end -- 3974
	local p = self.player -- 3976
	local ox = self.ox -- 3977
	local ddx = p.x - self.dogX -- 3978
	local ddz = p.depth - self.dogDepth -- 3979
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 3980
	local inBurrowCover = self:insideBurrow() -- 3981
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 3983
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3984
	local sheltered = inBurrowCover or inBrushCover -- 3988
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3989
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3990
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3991
	if self.dogState == "patrol" then -- 3991
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3993
		if self.dogX < dog.x0 then -- 3993
			self.dogX = dog.x0 -- 3995
			self.dogDir = 1 -- 3996
		elseif self.dogX > dog.x1 then -- 3996
			self.dogX = dog.x1 -- 3998
			self.dogDir = -1 -- 3999
		end -- 3999
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4001
		if math.abs(depthReturn) > 0.5 then -- 4001
			local maxD = dog.speed * 0.6 * dt -- 4003
			self.dogDepth = self.dogDepth + math.max( -- 4004
				-maxD, -- 4004
				math.min(maxD, depthReturn) -- 4004
			) -- 4004
		end -- 4004
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4006
		local twigOffsets = {235, 455, 865, 1115} -- 4007
		local nearTwig = false -- 4008
		local ti = 0 -- 4009
		do -- 4009
			ti = 0 -- 4010
			while ti < #twigOffsets do -- 4010
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4010
					nearTwig = true -- 4012
					break -- 4013
				end -- 4013
				ti = ti + 1 -- 4010
			end -- 4010
		end -- 4010
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4016
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4016
			self.dogState = "ear" -- 4018
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4019
			self.dogTargetX = p.x -- 4020
			self.dogTargetDepth = p.depth -- 4021
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4022
		end -- 4022
		return -- 4024
	end -- 4024
	if self.dogState == "ear" then -- 4024
		if sheltered then -- 4024
			self.dogState = "sniff" -- 4028
			self.dogT = 45 -- 4029
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 4030
			return -- 4031
		end -- 4031
		self.dogT = self.dogT - 1 -- 4033
		if self.dogT <= 0 then -- 4033
			self.dogState = "chase" -- 4035
			self.dogTargetX = p.x -- 4036
			self.dogTargetDepth = p.depth -- 4037
			self:flashSet("狗追来了", 1.4) -- 4038
		end -- 4038
		return -- 4040
	end -- 4040
	if self.dogState == "chase" then -- 4040
		self.dogTargetX = p.x -- 4043
		self.dogTargetDepth = p.depth -- 4044
		local moved = self:moveNpcOnPlane( -- 4045
			self.dogX, -- 4045
			self.dogDepth, -- 4045
			p.x, -- 4045
			p.depth, -- 4045
			dog.speed * 1.4, -- 4045
			dt, -- 4045
			16, -- 4045
			9, -- 4045
			38 -- 4045
		) -- 4045
		self.dogX = moved.x -- 4046
		self.dogDepth = moved.depth -- 4047
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4047
			self:caught() -- 4049
			self.dogState = "sniff" -- 4050
			self.dogT = 60 -- 4051
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4051
			self.dogState = "sniff" -- 4053
			self.dogT = 60 -- 4054
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 4055
		end -- 4055
		return -- 4057
	end -- 4057
	if self.dogState == "sniff" then -- 4057
		self.dogT = self.dogT - 1 -- 4060
		if self.dogT <= 0 then -- 4060
			self.dogState = "back" -- 4062
		end -- 4062
		return -- 4064
	end -- 4064
	local moved = self:moveNpcOnPlane( -- 4067
		self.dogX, -- 4067
		self.dogDepth, -- 4067
		dog.x0, -- 4067
		DOG_DEPTH, -- 4067
		dog.speed, -- 4067
		dt, -- 4067
		16, -- 4067
		9, -- 4067
		38 -- 4067
	) -- 4067
	self.dogX = moved.x -- 4068
	self.dogDepth = moved.depth -- 4069
	if moved.arrived then -- 4069
		self.dogX = dog.x0 -- 4071
		self.dogDepth = DOG_DEPTH -- 4072
		self.dogState = "patrol" -- 4073
	end -- 4073
end -- 3971
function Play.prototype.stepForestRoute(self) -- 4078
	local p = self.player -- 4079
	local ox = self.ox -- 4080
	if self.forestPath == "" then -- 4080
		if self:insideBurrow() then -- 4080
			self.forestPath = "burrow" -- 4083
			self.run.story.segments.forest_burrow = true -- 4084
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4085
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4086
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4086
			self.forestPath = "ditch" -- 4088
			self.run.story.segments.forest_ditch = true -- 4089
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4090
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4091
		end -- 4091
	end -- 4091
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4091
		self.waterSeen = true -- 4095
		self.run.story.segments.water_lantern = true -- 4096
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4097
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4098
	end -- 4098
end -- 4078
function Play.prototype.caught(self) -- 4102
	self.caughtT = 1 -- 4103
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4104
end -- 4102
function Play.prototype.recoverFromCaught(self) -- 4108
	local p = self.player -- 4109
	p.x = self.ox + 150 -- 4111
	p.y = 0 -- 4112
	p.depth = 0 -- 4113
	p.depthSpeed = 0 -- 4114
	p.vy = 0 -- 4115
	p.vx = 0 -- 4116
	p.onGround = true -- 4117
	self.bottleFly = nil -- 4118
	self.bottleLandT = 0 -- 4119
	self.bottleTargetX = -1 -- 4120
	self.bottleTargetY = 0 -- 4121
	self.bottleSurfaceY = -1 -- 4122
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 4122
		self.scavX = self.room.scavenger.x0 -- 4124
		self.scavDepth = SCAVENGER_DEPTH -- 4125
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4126
		self.scavState = "patrol" -- 4127
		self.scavSee = 0 -- 4128
		self.scavChase = false -- 4129
		self.scavT = 0 -- 4130
	end -- 4130
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4130
		self.dogX = self.room.story.dog.x0 -- 4133
		self.dogDepth = DOG_DEPTH -- 4134
		self.dogTargetDepth = DOG_DEPTH -- 4135
		self.dogState = "patrol" -- 4136
		self.dogT = 0 -- 4137
	end -- 4137
	self.cam.x = p.x -- 4139
	self.cam.y = p.y + CAM_LOOK_UP -- 4140
	self:flashSet("回到安全点", 1.2) -- 4141
end -- 4108
function Play.prototype.updateGate(self) -- 4145
	if self.room.key ~= "checkpoint" then -- 4145
		self.gateOpen = false -- 4147
		return -- 4148
	end -- 4148
	local function inZone(x) -- 4150
		return x >= self.ox + 792 -- 4150
	end -- 4150
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4151
end -- 4145
function Play.prototype.addItem(self, kind) -- 4157
	local inv = self.run.inventory -- 4158
	if kind == "shield" then -- 4158
		if inv.shield >= TOOL_CAP then -- 4158
			return false -- 4161
		end -- 4161
		inv.shield = inv.shield + 1 -- 4163
		return true -- 4164
	end -- 4164
	if kind == "wedge" then -- 4164
		if inv.wedge >= CONSUMABLE_CAP then -- 4164
			return false -- 4168
		end -- 4168
		inv.wedge = inv.wedge + 1 -- 4170
		return true -- 4171
	end -- 4171
	if kind == "ammo" then -- 4171
		if inv.ammo >= CONSUMABLE_CAP then -- 4171
			return false -- 4175
		end -- 4175
		inv.ammo = inv.ammo + 1 -- 4177
		return true -- 4178
	end -- 4178
	if kind == "scrap" then -- 4178
		inv.scrap = inv.scrap + 1 -- 4182
		return true -- 4183
	end -- 4183
	if kind == "wood" then -- 4183
		inv.wood = inv.wood + 1 -- 4186
		return true -- 4187
	end -- 4187
	if kind == "bell" then -- 4187
		inv.bell = inv.bell + 1 -- 4190
		return true -- 4191
	end -- 4191
	if kind == "pass" then -- 4191
		inv.pass = inv.pass + 1 -- 4194
		return true -- 4195
	end -- 4195
	if kind == "quickbelt" then -- 4195
		inv.quickbelt = inv.quickbelt + 1 -- 4198
		return true -- 4199
	end -- 4199
	return false -- 4201
end -- 4157
function Play.prototype.findBox(self, id) -- 4204
	local i = 0 -- 4205
	do -- 4205
		i = 0 -- 4206
		while i < #self.boxes do -- 4206
			if self.boxes[i + 1].id == id then -- 4206
				return self.boxes[i + 1] -- 4208
			end -- 4208
			i = i + 1 -- 4206
		end -- 4206
	end -- 4206
	return nil -- 4211
end -- 4204
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4215
	return math.max( -- 4216
		6, -- 4216
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4216
	) -- 4216
end -- 4215
function Play.prototype.canCraftWedgeFromScrap(self) -- 4220
	local inv = self.run.inventory -- 4221
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4222
end -- 4220
function Play.prototype.getTacticalItemAction(self) -- 4228
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4228
		return nil -- 4234
	end -- 4234
	local inv = self.run.inventory -- 4236
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4236
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4238
	end -- 4238
	if self.reloadOpen then -- 4238
		return nil -- 4241
	end -- 4241
	if inv.wedge > 0 then -- 4241
		if self:findWedgeTarget() ~= nil then -- 4241
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4245
		end -- 4245
		if self:isEscortRoom() then -- 4245
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4248
		end -- 4248
	end -- 4248
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 4251
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4251
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4255
	end -- 4255
	if inv.pass > 0 and self.run.joined == false then -- 4255
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4258
	end -- 4258
	return nil -- 4260
end -- 4228
function Play.prototype.useTacticalItem(self) -- 4264
	local action = self:getTacticalItemAction() -- 4265
	if action == nil then -- 4265
		return false -- 4267
	end -- 4267
	local inv = self.run.inventory -- 4269
	if action.kind == "ammo" then -- 4269
		return self:useAmmoPack() -- 4271
	end -- 4271
	if action.kind == "wedge_reinforce" then -- 4271
		local w = self:findWedgeTarget() -- 4274
		if w == nil then -- 4274
			return false -- 4275
		end -- 4275
		local ____opt_132 = w.breakable -- 4275
		local extraHp = (____opt_132 and ____opt_132.wedgeHp or 1) + self:talentRank("salvage") -- 4276
		if w.breakable ~= nil then -- 4276
			local ____w_breakable_134, ____hp_135 = w.breakable, "hp" -- 4276
			____w_breakable_134[____hp_135] = ____w_breakable_134[____hp_135] + extraHp -- 4278
		end -- 4278
		inv.wedge = inv.wedge - 1 -- 4280
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4281
		self:flashSet( -- 4283
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4283
			1.2 -- 4283
		) -- 4283
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4284
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4285
		return true -- 4286
	end -- 4286
	if action.kind == "wedge_place" then -- 4286
		local p = self.player -- 4289
		local wx = math.max( -- 4290
			self.room.minX + 64, -- 4290
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4290
		) -- 4290
		local hp = 1 + self:talentRank("salvage") -- 4291
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4292
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4293
		local ____self_boxes_136 = self.boxes -- 4293
		____self_boxes_136[#____self_boxes_136 + 1] = { -- 4294
			x0 = wx - 12, -- 4295
			x1 = wx + 12, -- 4296
			y0 = p.y, -- 4297
			y1 = p.y + 48, -- 4298
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4299
			label = "立起的木楔掩体", -- 4300
			id = wid, -- 4301
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4302
		} -- 4302
		inv.wedge = inv.wedge - 1 -- 4304
		self:flashSet( -- 4305
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4305
			1.2 -- 4305
		) -- 4305
		self:log("立木楔掩体") -- 4306
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4307
		return true -- 4308
	end -- 4308
	if action.kind == "shield" then -- 4308
		local p = self.player -- 4311
		local shHp = 1 + self:talentRank("salvage") -- 4312
		self.bracedShield = { -- 4313
			x = p.x + p.facing * 26, -- 4313
			y = p.y, -- 4313
			w = 30, -- 4313
			h = 64, -- 4313
			hp = shHp -- 4313
		} -- 4313
		local ____self_boxes_137 = self.boxes -- 4313
		____self_boxes_137[#____self_boxes_137 + 1] = { -- 4314
			x0 = self.bracedShield.x - 15, -- 4315
			x1 = self.bracedShield.x + 15, -- 4315
			y0 = p.y, -- 4316
			y1 = p.y + 64, -- 4316
			depth = {min = -46, max = 46}, -- 4316
			label = "架起的残盾", -- 4316
			id = "braced_shield", -- 4316
			soft = true -- 4317
		} -- 4317
		inv.shield = inv.shield - 1 -- 4319
		self:flashSet( -- 4320
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4320
			1.2 -- 4320
		) -- 4320
		self:log("架残盾") -- 4321
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4322
		return true -- 4323
	end -- 4323
	if action.kind == "pass" then -- 4323
		inv.pass = inv.pass - 1 -- 4326
		self.run.joined = true -- 4327
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4328
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4329
		return true -- 4330
	end -- 4330
	return false -- 4332
end -- 4264
function Play.prototype.findWedgeTarget(self) -- 4336
	local best = nil -- 4337
	local bestD = 0 -- 4338
	local i = 0 -- 4339
	do -- 4339
		i = 0 -- 4340
		while i < #self.boxes do -- 4340
			do -- 4340
				local b = self.boxes[i + 1] -- 4341
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4341
					goto __continue696 -- 4343
				end -- 4343
				local ____temp_140 = b.id ~= nil -- 4345
				if ____temp_140 then -- 4345
					local ____opt_138 = self.run.props[b.id] -- 4345
					____temp_140 = (____opt_138 and ____opt_138.wedge) == true -- 4345
				end -- 4345
				if ____temp_140 then -- 4345
					goto __continue696 -- 4346
				end -- 4346
				if not self:nearBox(b, 26) then -- 4346
					goto __continue696 -- 4349
				end -- 4349
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4351
				if best == nil or d < bestD then -- 4351
					best = b -- 4353
					bestD = d -- 4354
				end -- 4354
			end -- 4354
			::__continue696:: -- 4354
			i = i + 1 -- 4340
		end -- 4340
	end -- 4340
	return best -- 4357
end -- 4336
function Play.prototype.stepCraft(self, input) -- 4365
	local inv = self.run.inventory -- 4366
	local required = math.max( -- 4367
		6, -- 4367
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4367
	) -- 4367
	if self.craftT > 0 then -- 4367
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4367
			self.craftT = 0 -- 4371
			self:flashSet("制作中断", 0.8) -- 4372
			return true -- 4373
		end -- 4373
		self.craftT = self.craftT + 1 -- 4375
		if self.craftT >= required then -- 4375
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4375
				inv.scrap = inv.scrap - 1 -- 4378
				inv.wedge = inv.wedge + 1 -- 4379
				self:flashSet("制得木楔", 1.2) -- 4380
				self:log("制木楔") -- 4381
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4382
			end -- 4382
			self.craftT = 0 -- 4384
		end -- 4384
		return true -- 4386
	end -- 4386
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4386
		self.craftT = 1 -- 4389
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4390
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4391
		return true -- 4392
	end -- 4392
	return false -- 4394
end -- 4365
function Play.prototype.nearBox(self, b, reach) -- 4397
	local p = self.player -- 4398
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4399
end -- 4397
function Play.prototype.nearbyCampaignMechanism(self) -- 4405
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4405
		return nil -- 4406
	end -- 4406
	local p = self.player -- 4407
	local best = nil -- 4408
	local bestD = 1000000000 -- 4409
	local i = 0 -- 4410
	do -- 4410
		i = 0 -- 4411
		while i < #self.boxes do -- 4411
			do -- 4411
				local b = self.boxes[i + 1] -- 4412
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4412
					goto __continue711 -- 4414
				end -- 4414
				if not self:nearBox(b, b.interact.reach or 27) then -- 4414
					goto __continue711 -- 4417
				end -- 4417
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4419
				if d < bestD then -- 4419
					bestD = d -- 4421
					best = b -- 4422
				end -- 4422
			end -- 4422
			::__continue711:: -- 4422
			i = i + 1 -- 4411
		end -- 4411
	end -- 4411
	return best -- 4425
end -- 4405
function Play.prototype.stepCampaign(self, dt, input) -- 4429
	local wr = self.room -- 4430
	local p = self.player -- 4431
	if self.reloadT > 0 then -- 4431
		self.reloadT = self.reloadT - 1 -- 4433
	end -- 4433
	if self.bracedShield ~= nil then -- 4433
		self.bracedShield.x = p.x + p.facing * 26 -- 4437
		self.bracedShield.y = p.y -- 4438
		local shBox = __TS__ArrayFind( -- 4439
			self.boxes, -- 4439
			function(____, b) return b.id == "braced_shield" end -- 4439
		) -- 4439
		if shBox ~= nil then -- 4439
			shBox.x0 = self.bracedShield.x - 15 -- 4441
			shBox.x1 = self.bracedShield.x + 15 -- 4442
			shBox.y0 = self.bracedShield.y -- 4443
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4444
		end -- 4444
	end -- 4444
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 4444
		self.run.route = "drygoods" -- 4450
		local ____self_run_143 = self.run -- 4451
		local ____opt_141 = self.run.props.s2_board -- 4451
		____self_run_143.joined = (____opt_141 and ____opt_141.broken) == true -- 4451
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 4452
		self:log("转布行线") -- 4453
	end -- 4453
	if wr.key == "escort3" then -- 4453
		if input.interact.pressed and self:inCraftBenchReach() then -- 4453
			self:openCraftBench() -- 4459
			return -- 4460
		end -- 4460
		local ____temp_146 = self.storyRoute == "soldier" -- 4462
		if ____temp_146 then -- 4462
			local ____opt_144 = self.run.story.talents -- 4462
			____temp_146 = (____opt_144 and ____opt_144.deferred) == true -- 4462
		end -- 4462
		if ____temp_146 and p.x >= wr.minX + 940 then -- 4462
			self:triggerDeferredEscort3Draft() -- 4463
		end -- 4463
	end -- 4463
	local i = 0 -- 4467
	do -- 4467
		i = 0 -- 4468
		while i < #self.pickups do -- 4468
			do -- 4468
				local pk = self.pickups[i + 1] -- 4469
				if self.run.taken[pk.id] == true then -- 4469
					goto __continue725 -- 4471
				end -- 4471
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4473
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4474
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4474
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4476
					goto __continue725 -- 4477
				end -- 4477
				if not self:addItem(pk.kind) then -- 4477
					if not self.rejectedPickupsInReach[pk.id] then -- 4477
						self.rejectedPickupsInReach[pk.id] = true -- 4482
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4483
						self:log("满包拒绝 " .. pk.kind) -- 4484
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4485
					end -- 4485
					goto __continue725 -- 4487
				end -- 4487
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4489
				self.run.taken[pk.id] = true -- 4490
				self:flashSet("拾取 " .. pk.label, 1) -- 4491
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4492
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4493
			end -- 4493
			::__continue725:: -- 4493
			i = i + 1 -- 4468
		end -- 4468
	end -- 4468
	self.calmConsumed = false -- 4496
	local ____temp_152 = self.partner.alive and self.run.joined -- 4497
	if ____temp_152 then -- 4497
		local ____opt_147 = self.room.campaign -- 4497
		local ____temp_151 = (____opt_147 and ____opt_147.chapter) == "S" -- 4498
		if not ____temp_151 then -- 4498
			local ____opt_149 = self.room.campaign -- 4498
			____temp_151 = (____opt_149 and ____opt_149.chapter) == "C" -- 4498
		end -- 4498
		____temp_152 = ____temp_151 -- 4497
	end -- 4497
	if ____temp_152 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4497
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4500
		local hadK1 = self.escort.knock1 -- 4501
		local hadK2 = self.escort.knock2 -- 4502
		self.calmConsumed = self.escort:update( -- 4503
			input, -- 4503
			p.x, -- 4503
			p.facing, -- 4503
			self.partner.x, -- 4503
			dist -- 4503
		) -- 4503
		if not hadK1 and self.escort.knock1 then -- 4503
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4505
		end -- 4505
		if not hadK2 and self.escort.knock2 then -- 4505
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4508
		end -- 4508
		self.partner.crouch = self.escort.crouchPose -- 4510
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4511
	end -- 4511
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4513
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4513
		self:campaignInteract() -- 4515
	end -- 4515
	self:stepCampaignCart(dt, input) -- 4517
	self:stepCampaignGoal() -- 4518
	self:campaignCheckpoint() -- 4519
end -- 4429
function Play.prototype.campaignCheckpoint(self) -- 4523
	local i = 0 -- 4524
	do -- 4524
		i = 0 -- 4525
		while i < #self.room.marks do -- 4525
			do -- 4525
				local m = self.room.marks[i + 1] -- 4526
				if m.kind ~= 0 then -- 4526
					goto __continue736 -- 4528
				end -- 4528
				local dx = self.player.x - m.x -- 4530
				local dy = self.player.y - m.y -- 4531
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4531
					self.checkpoint = m.x -- 4533
					self:captureCheckpoint(m.x) -- 4534
					self:flashSet("检查点", 1) -- 4535
				end -- 4535
			end -- 4535
			::__continue736:: -- 4535
			i = i + 1 -- 4525
		end -- 4525
	end -- 4525
end -- 4523
function Play.prototype.campaignInteract(self) -- 4541
	local b = self:nearbyCampaignMechanism() -- 4542
	if b ~= nil then -- 4542
		self:useInteract(b) -- 4544
		return -- 4545
	end -- 4545
	if self:useTacticalItem() then -- 4545
		return -- 4548
	end -- 4548
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4550
end -- 4541
function Play.prototype.useInteract(self, b) -- 4553
	local kind = b.interact == nil and "" or b.interact.kind -- 4554
	local wr = self.room -- 4555
	if kind == "open_board" then -- 4555
		b.broken = true -- 4557
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4558
		for ____, cover in ipairs(self.boxes) do -- 4559
			if cover.id == "s2_board_cover" then -- 4559
				cover.broken = false -- 4561
				cover.hidden = false -- 4562
			end -- 4562
		end -- 4562
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4565
		self.run.joined = true -- 4566
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4567
		self:log("放下窗板") -- 4568
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4569
		return -- 4570
	end -- 4570
	if kind == "lower_curtain" then -- 4570
		for ____, curtain in ipairs(self.boxes) do -- 4573
			if curtain.id == "c2_curtain" then -- 4573
				curtain.broken = false -- 4575
				curtain.hidden = false -- 4576
			end -- 4576
		end -- 4576
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4579
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4580
		self:log("放下木帘") -- 4581
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4582
		return -- 4583
	end -- 4583
	if kind == "raise_latch" then -- 4583
		if wr.key == "c2-granary" and not self.cartDocked then -- 4583
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4587
			return -- 4588
		end -- 4588
		b.broken = true -- 4590
		self.objectiveDone = true -- 4591
		if wr.key == "c1-yard" then -- 4591
			self.run.c1Latch = true -- 4594
			self.run.joined = true -- 4595
			for ____, door in ipairs(self.boxes) do -- 4596
				if door.id == "c1_door" then -- 4596
					door.broken = true -- 4598
				end -- 4598
			end -- 4598
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4601
		else -- 4601
			self.run.c2Latch = true -- 4603
			self.run.joined = true -- 4604
		end -- 4604
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4606
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4607
		self:log("抬闩") -- 4608
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4609
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4610
	end -- 4610
end -- 4553
function Play.prototype.stepCampaignCart(self, dt, input) -- 4615
	local wr = self.room -- 4616
	local c = wr.cart -- 4617
	if c.bodyW <= 0 then -- 4617
		return -- 4619
	end -- 4619
	local p = self.player -- 4621
	local handleX = self.cartAxle + c.handleOffset -- 4622
	if not self.gripping then -- 4622
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4622
			self.gripping = true -- 4626
			self:flashSet("握住车柄 · 往右推车", 1) -- 4627
		end -- 4627
		return -- 4629
	end -- 4629
	if input.interact.pressed then -- 4629
		self.gripping = false -- 4632
		self:flashSet("松手", 0.5) -- 4633
		return -- 4634
	end -- 4634
	if not self.cartDocked then -- 4634
		if input.moveX ~= 0 and not self:stuckCart() then -- 4634
			self.cartAxle = math.max( -- 4638
				c.startX, -- 4638
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4638
			) -- 4638
		end -- 4638
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4638
			self.cartExposed = true -- 4643
			local gun = nil -- 4644
			local gi = 0 -- 4645
			do -- 4645
				gi = 0 -- 4646
				while gi < #self.enemies do -- 4646
					local e = self.enemies[gi + 1] -- 4647
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4647
						gun = e -- 4649
						break -- 4650
					end -- 4650
					gi = gi + 1 -- 4646
				end -- 4646
			end -- 4646
			if gun ~= nil then -- 4646
				self:campaignEnemyFire(gun) -- 4654
			end -- 4654
		end -- 4654
		p.x = self.cartAxle + c.handleOffset -- 4657
		p.y = c.baseY -- 4658
		p.depth = c.depth or 0 -- 4659
		p.vx = 0 -- 4660
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4660
			self.cartAxle = c.endX -- 4662
			self.cartDocked = true -- 4663
			self.gripping = false -- 4664
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4665
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4666
			self:flashSet("车轮入窝", 1.2) -- 4667
			self:log("车轮入窝") -- 4668
		end -- 4668
	end -- 4668
end -- 4615
function Play.prototype.stuckCart(self) -- 4674
	local i = 0 -- 4675
	do -- 4675
		i = 0 -- 4676
		while i < #self.boxes do -- 4676
			do -- 4676
				local b = self.boxes[i + 1] -- 4677
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4677
					goto __continue773 -- 4679
				end -- 4679
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4681
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4681
					return true -- 4683
				end -- 4683
			end -- 4683
			::__continue773:: -- 4683
			i = i + 1 -- 4676
		end -- 4676
	end -- 4676
	return false -- 4686
end -- 4674
function Play.prototype.stepCampaignGoal(self) -- 4690
	local wr = self.room -- 4691
	local c = wr.campaign -- 4692
	if c == nil then -- 4692
		return -- 4694
	end -- 4694
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4694
		self.objectiveDone = true -- 4697
	end -- 4697
	if c.goal == "reach_exit" then -- 4697
		self.objectiveDone = true -- 4700
	end -- 4700
	if not self.objectiveDone then -- 4700
		return -- 4703
	end -- 4703
	local p = self.player -- 4705
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4706
	if p.x < c.exitX then -- 4706
		return -- 4708
	end -- 4708
	if not partnerOk then -- 4708
		if self.flash == "" then -- 4708
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 4712
		end -- 4712
		return -- 4714
	end -- 4714
	if self.run.story.segments[wr.key] ~= true then -- 4714
		self.run.story.segments[wr.key] = true -- 4718
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4719
	end -- 4719
	if wr.key == "escort5" then -- 4719
		self.escortDone = true -- 4723
		self.run.story.escortDone = true -- 4724
	end -- 4724
	if c.next ~= nil and c.next ~= "" then -- 4724
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4727
		self:flashSet("过关 · " .. c.next, 1.2) -- 4728
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4728
		self:requestRoom("gate", "军粮棚出口") -- 4731
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4732
	elseif not self.run.finished then -- 4732
		self.run.finished = true -- 4734
		self:flashSet( -- 4735
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4735
			2 -- 4735
		) -- 4735
		self:log("军粮棚清完 · 回城门") -- 4736
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4737
	end -- 4737
end -- 4690
function Play.prototype.stepCampaignPartner(self, dt) -- 4742
	local a = self.partner -- 4743
	local wr = self.room -- 4744
	local cp = wr.companion -- 4745
	if not a.alive then -- 4745
		return -- 4747
	end -- 4747
	local p = self.player -- 4749
	if self.craftBench.active then -- 4749
		a.vx = 0 -- 4752
		a.depthSpeed = 0 -- 4753
		return -- 4754
	end -- 4754
	if self.escort.stopped then -- 4754
		a.vx = 0 -- 4758
		a.depthSpeed = 0 -- 4759
		a.crouch = true -- 4760
		a.h = CHILD_CROUCH_H -- 4761
		self:fallY(a, dt) -- 4762
		return -- 4763
	end -- 4763
	local wait = false -- 4765
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4766
	local targetDepth = p.depth -- 4767
	if self.run.joined == false then -- 4767
		wait = true -- 4769
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4770
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4771
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4771
		wait = true -- 4773
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4774
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4775
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4775
		wait = true -- 4777
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4778
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4779
	end -- 4779
	local bypass = cp and cp.groundBypass -- 4781
	if bypass ~= nil then -- 4781
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4781
			targetX = math.min( -- 4785
				targetX, -- 4785
				math.max(a.x, p.x - 52) -- 4785
			) -- 4785
		end -- 4785
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4787
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4790
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4791
		local lastDepth = a.depth -- 4792
		local lastX = a.x -- 4793
		a.h = CHILD_H -- 4794
		a.crouch = false -- 4795
		self:slideDepth( -- 4796
			a, -- 4796
			math.max( -- 4796
				-depthStep, -- 4796
				math.min(depthStep, walkDepth - lastDepth) -- 4796
			) -- 4796
		) -- 4796
		local dx = targetX - a.x -- 4797
		if math.abs(dx) > (wait and 18 or 74) then -- 4797
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4799
			a.facing = dx > 0 and 1 or -1 -- 4800
			self:slideX( -- 4801
				a, -- 4801
				a.facing * math.min( -- 4801
					math.abs(dx), -- 4801
					speed * dt -- 4801
				) -- 4801
			) -- 4801
		end -- 4801
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4803
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4804
		self:fallY(a, dt) -- 4805
		return -- 4806
	end -- 4806
	local dx = targetX - a.x -- 4808
	local stopTol = wait and 18 or 74 -- 4809
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 4810
	local ____temp_157 -- 4811
	if moveDir ~= 0 then -- 4811
		____temp_157 = self:findBlockingHighBox(a, moveDir) -- 4811
	else -- 4811
		____temp_157 = nil -- 4811
	end -- 4811
	local highBlocker = ____temp_157 -- 4811
	if self.partnerStuck > 0.3 then -- 4811
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4814
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4815
		self:slideDepth(a, laneDepth - a.depth) -- 4816
		self:slideX(a, a.facing * 12) -- 4817
		self.partnerLaneHold = 1.1 -- 4818
		self.partnerStuck = 0 -- 4819
	end -- 4819
	if self.partnerLaneHold > 0 then -- 4819
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4822
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4823
	elseif highBlocker ~= nil then -- 4823
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 4825
		if bypassDepth ~= nil then -- 4825
			targetDepth = bypassDepth -- 4827
		end -- 4827
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 4827
		targetDepth = a.depth -- 4830
	end -- 4830
	local dz = targetDepth - a.depth -- 4832
	if math.abs(dz) > 2 then -- 4832
		local prevD = a.depth -- 4834
		local step = math.max( -- 4835
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4835
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4835
		) -- 4835
		self:slideDepth(a, step) -- 4836
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 4837
	else -- 4837
		a.depthSpeed = 0 -- 4839
	end -- 4839
	if moveDir ~= 0 then -- 4839
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4842
		local before = a.x -- 4843
		a.vx = moveDir * speed -- 4844
		a.facing = moveDir -- 4845
		self:slideX(a, a.vx * dt) -- 4846
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 4846
			a.vy = CHILD_JUMP -- 4849
			a.onGround = false -- 4850
		end -- 4850
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4852
	else -- 4852
		a.vx = 0 -- 4854
		self.partnerStuck = 0 -- 4855
	end -- 4855
	a.h = CHILD_H -- 4857
	a.crouch = false -- 4858
	self:fallY(a, dt) -- 4859
end -- 4742
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4863
	local p = self.player -- 4864
	local i = 0 -- 4865
	do -- 4865
		i = 0 -- 4866
		while i < #self.enemies and not self.escortFailed do -- 4866
			do -- 4866
				local e = self.enemies[i + 1] -- 4867
				if e.kind == "target" then -- 4867
					if not e.alive then -- 4867
						if e.hitT > 0 then -- 4867
							e.hitT = e.hitT - dt -- 4872
						end -- 4872
						if e.hitT <= 0 then -- 4872
							e.alive = true -- 4875
							e.hitT = 0 -- 4876
						end -- 4876
					end -- 4876
					goto __continue811 -- 4879
				end -- 4879
				if not e.alive then -- 4879
					goto __continue811 -- 4882
				end -- 4882
				if e.kind == "breaker" then -- 4882
					self:stepBreaker(e, dt) -- 4885
					goto __continue811 -- 4886
				end -- 4886
				if e.kind == "shield" then -- 4886
					self:stepShield(e, dt, input) -- 4889
					goto __continue811 -- 4890
				end -- 4890
				local dx = e.x - p.x -- 4893
				if not e.awake then -- 4893
					if math.abs(dx) > 520 then -- 4893
						goto __continue811 -- 4896
					end -- 4896
					e.awake = true -- 4898
					e.fireCd = 48 -- 4899
					goto __continue811 -- 4900
				end -- 4900
				if math.abs(dx) > ENEMY_RANGE then -- 4900
					goto __continue811 -- 4903
				end -- 4903
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4903
					goto __continue811 -- 4908
				end -- 4908
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4908
					goto __continue811 -- 4911
				end -- 4911
				if self:blockedShot(e, p) then -- 4911
					if e.warnT > 0 then -- 4911
						e.warnT = 0 -- 4917
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4918
					end -- 4918
					goto __continue811 -- 4920
				end -- 4920
				if e.warnT > 0 then -- 4920
					e.warnT = e.warnT - 1 -- 4923
					if e.warnT <= 0 then -- 4923
						self:campaignEnemyFire(e) -- 4925
					end -- 4925
				elseif e.fireCd > 0 then -- 4925
					e.fireCd = e.fireCd - 1 -- 4928
					if e.fireCd <= 0 then -- 4928
						e.warnT = WARN_TICKS -- 4930
					end -- 4930
				else -- 4930
					e.fireCd = 40 -- 4933
				end -- 4933
			end -- 4933
			::__continue811:: -- 4933
			i = i + 1 -- 4866
		end -- 4866
	end -- 4866
end -- 4863
function Play.prototype.blockedShot(self, e, p) -- 4939
	local eDepth = e.depth or 0 -- 4940
	local ex = e.x -- 4941
	local ey = e.y + e.h * 0.62 -- 4943
	local px = p.x -- 4944
	local py = p.y + p.h * 0.55 -- 4945
	local dx = px - ex -- 4946
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4947
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4948
	if len < 0.01 then -- 4948
		return false -- 4950
	end -- 4950
	local ray = { -- 4954
		x = ex, -- 4955
		y = ey, -- 4955
		dx = dx / len, -- 4956
		dy = (py - ey) / len, -- 4956
		depth = eDepth, -- 4957
		dDepth = (p.depth - eDepth) / len -- 4957
	} -- 4957
	local best = -1 -- 4959
	local j = 0 -- 4960
	do -- 4960
		j = 0 -- 4961
		while j < #self.boxes do -- 4961
			do -- 4961
				local b = self.boxes[j + 1] -- 4962
				if b.broken == true or b.passable == true or b.hidden == true then -- 4962
					goto __continue834 -- 4964
				end -- 4964
				if b.id == "braced_shield" then -- 4964
					goto __continue834 -- 4969
				end -- 4969
				local t = hitBox(ray, b) -- 4971
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4971
					best = t -- 4975
				end -- 4975
			end -- 4975
			::__continue834:: -- 4975
			j = j + 1 -- 4961
		end -- 4961
	end -- 4961
	return best >= 0 -- 4978
end -- 4939
function Play.prototype.campaignEnemyFire(self, e) -- 4981
	local p = self.player -- 4982
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4983
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4983
		local ____self_bracedShield_158, ____hp_159 = self.bracedShield, "hp" -- 4983
		____self_bracedShield_158[____hp_159] = ____self_bracedShield_158[____hp_159] - 1 -- 4985
		if self.bracedShield.hp <= 0 then -- 4985
			self.boxes = __TS__ArrayFilter( -- 4987
				self.boxes, -- 4987
				function(____, b) return b.id ~= "braced_shield" end -- 4987
			) -- 4987
			self.bracedShield = nil -- 4988
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4989
		else -- 4989
			self:flashSet( -- 4991
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4991
				1 -- 4991
			) -- 4991
		end -- 4991
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4993
		return -- 4994
	end -- 4994
	if self:blockedShot(e, p) then -- 4994
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4997
		return -- 4998
	end -- 4998
	local cover = self:blockedByCover(e, p) -- 5000
	if cover ~= nil and self.coverHug then -- 5000
		self.coveredFlash = 0.5 -- 5002
		self:flashSet("掩体挡下", 0.6) -- 5003
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5004
		return -- 5009
	end -- 5009
	if self.invulnT > 0 then -- 5009
		return -- 5012
	end -- 5012
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5014
	self.craftT = 0 -- 5015
	self.hp = self.hp - 1 -- 5016
	self:emit("actorHit", { -- 5017
		target = "player", -- 5017
		amount = 1, -- 5017
		hp = self.hp, -- 5017
		maxHp = self.maxHp, -- 5017
		enemyX = e.x -- 5017
	}) -- 5017
	self:flashSet( -- 5018
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5018
		0.8 -- 5018
	) -- 5018
	if self.hp <= 0 then -- 5018
		self:campaignFailed() -- 5020
	end -- 5020
end -- 4981
function Play.prototype.stepShield(self, e, dt, input) -- 5025
	local p = self.player -- 5026
	local dx = p.x - e.x -- 5027
	local adx = math.abs(dx) -- 5028
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5031
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5032
	if adx > 44 then -- 5032
		local before = e.x -- 5034
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5035
		local nextX = math.max( -- 5036
			self.room.minX + 16, -- 5036
			math.min(self.room.maxX - 16, e.x + stepX) -- 5036
		) -- 5036
		if not self:enemyBlockedAtX(e, nextX) then -- 5036
			e.x = nextX -- 5038
		end -- 5038
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5038
			e.depth = math.max( -- 5042
				-32, -- 5042
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5042
			) -- 5042
		end -- 5042
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5042
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5047
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5048
		if not rollDodges and self.invulnT <= 0 then -- 5048
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5050
			self.craftT = 0 -- 5051
			self.hp = self.hp - 1 -- 5052
			self:emit("actorHit", { -- 5053
				target = "player", -- 5053
				amount = 1, -- 5053
				hp = self.hp, -- 5053
				maxHp = self.maxHp, -- 5053
				enemyX = e.x -- 5053
			}) -- 5053
			self:flashSet( -- 5054
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5054
				0.8 -- 5054
			) -- 5054
			if self.hp <= 0 then -- 5054
				self:campaignFailed() -- 5056
				return -- 5057
			end -- 5057
		end -- 5057
		e.swingT = 70 -- 5060
	end -- 5060
	if (e.swingT or 0) > 0 then -- 5060
		e.swingT = (e.swingT or 0) - 1 -- 5063
	end -- 5063
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5063
		local dd = p.depth - (e.depth or 0) -- 5066
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5067
	end -- 5067
end -- 5025
function Play.prototype.stepBreaker(self, e, dt) -- 5072
	local p = self.player -- 5073
	if e.awake ~= true then -- 5073
		if math.abs(p.x - e.x) < 560 then -- 5073
			e.awake = true -- 5076
		else -- 5076
			return -- 5078
		end -- 5078
	end -- 5078
	local target = nil -- 5081
	local bestD = 1000000000 -- 5082
	local i = 0 -- 5083
	do -- 5083
		i = 0 -- 5084
		while i < #self.boxes do -- 5084
			do -- 5084
				local b = self.boxes[i + 1] -- 5085
				if b.breakable == nil or b.broken == true then -- 5085
					goto __continue861 -- 5087
				end -- 5087
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5089
				if d < bestD then -- 5089
					bestD = d -- 5091
					target = b -- 5092
				end -- 5092
			end -- 5092
			::__continue861:: -- 5092
			i = i + 1 -- 5084
		end -- 5084
	end -- 5084
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5095
	local dx = tx - e.x -- 5096
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5097
	if math.abs(dx) > reach then -- 5097
		local before = e.x -- 5099
		local nextX = math.max( -- 5100
			self.room.minX + 16, -- 5100
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5100
		) -- 5100
		if not self:enemyBlockedAtX(e, nextX) then -- 5100
			e.x = nextX -- 5102
		end -- 5102
		if math.abs(e.x - before) < 0.3 then -- 5102
			e.depth = math.max( -- 5105
				-32, -- 5105
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5105
			) -- 5105
		end -- 5105
	elseif (e.swingT or 0) <= 0 then -- 5105
		e.swingT = 64 -- 5108
		if target ~= nil then -- 5108
			self:damageProp(target, 2) -- 5110
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5110
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5113
			self.craftT = 0 -- 5114
			self.hp = self.hp - 1 -- 5115
			self:emit("actorHit", { -- 5116
				target = "player", -- 5116
				amount = 1, -- 5116
				hp = self.hp, -- 5116
				maxHp = self.maxHp, -- 5116
				enemyX = e.x -- 5116
			}) -- 5116
			self:flashSet("破障手近身", 0.8) -- 5117
			if self.hp <= 0 then -- 5117
				self:campaignFailed() -- 5119
				return -- 5120
			end -- 5120
		end -- 5120
	end -- 5120
	if (e.swingT or 0) > 0 then -- 5120
		e.swingT = (e.swingT or 0) - 1 -- 5125
	end -- 5125
end -- 5072
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5130
	local half = e.w * 0.5 -- 5131
	local d = e.depth or 0 -- 5132
	local i = 0 -- 5133
	do -- 5133
		i = 0 -- 5134
		while i < #self.boxes do -- 5134
			do -- 5134
				local b = self.boxes[i + 1] -- 5135
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5135
					goto __continue874 -- 5137
				end -- 5137
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5137
					goto __continue874 -- 5140
				end -- 5140
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5140
					return true -- 5143
				end -- 5143
			end -- 5143
			::__continue874:: -- 5143
			i = i + 1 -- 5134
		end -- 5134
	end -- 5134
	return false -- 5146
end -- 5130
function Play.prototype.campaignFailed(self) -- 5149
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5149
		if self.escortFailed then -- 5149
			return -- 5154
		end -- 5154
		if self.useEscortDeathSummary then -- 5154
			local story = self.run.story -- 5156
			local st = story.talents -- 5157
			local ranksCopy = { -- 5158
				vitality = st and st.ranks.vitality or 0, -- 5159
				guard = st and st.ranks.guard or 0, -- 5160
				stride = st and st.ranks.stride or 0, -- 5161
				focus = st and st.ranks.focus or 0, -- 5162
				push_force = st and st.ranks.push_force or 0, -- 5163
				echo_wide = st and st.ranks.echo_wide or 0, -- 5164
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5165
				salvage = st and st.ranks.salvage or 0 -- 5166
			} -- 5166
			local cleared = 0 -- 5168
			local segKeys = { -- 5169
				"escort1", -- 5169
				"escort2", -- 5169
				"escort3", -- 5169
				"escort4", -- 5169
				"escort5" -- 5169
			} -- 5169
			local si = 0 -- 5170
			do -- 5170
				si = 0 -- 5171
				while si < #segKeys do -- 5171
					if story.segments[segKeys[si + 1]] == true then -- 5171
						cleared = cleared + 1 -- 5173
					end -- 5173
					si = si + 1 -- 5171
				end -- 5171
			end -- 5171
			self.escortFailed = true -- 5176
			self.escortFailedTicks = 0 -- 5177
			self.talentModalActive = false -- 5178
			self.craftBench.active = false -- 5179
			self.reloadT = 0 -- 5180
			self:closeReloadPuzzle() -- 5181
			self.gripping = false -- 5182
			self.escortSummary = { -- 5183
				roomKey = self.room.key, -- 5184
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5185
				seed = st ~= nil and st.randomState or self.run.seed, -- 5186
				equippedWeapon = self.equippedWeapon, -- 5187
				segmentsCleared = cleared, -- 5188
				ranks = ranksCopy -- 5189
			} -- 5189
			self:resetEscortAttempt() -- 5191
			self:flashSet("折返山道 · 重整再赴", 2) -- 5192
			self:log("男主线折返 · 展示小结") -- 5193
			self:emit("campaignFailed", { -- 5194
				room = self.room.key, -- 5195
				hp = 0, -- 5195
				maxHp = self.maxHp, -- 5195
				reset = true, -- 5196
				to = "escort1", -- 5196
				route = self.storyRoute, -- 5196
				summary = true -- 5196
			}) -- 5196
			return -- 5198
		end -- 5198
		self:restartEscortRun() -- 5200
		return -- 5201
	end -- 5201
	local p = self.player -- 5203
	self.hp = self.maxHp -- 5204
	self.invulnT = INVULN_RESPAWN_TICKS -- 5205
	self.reloadT = 0 -- 5206
	self:closeReloadPuzzle() -- 5207
	self.gripping = false -- 5208
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5209
	self:log("被击倒") -- 5210
	p.x = self.room.minX + 90 -- 5211
	p.y = 0 -- 5212
	p.depth = 0 -- 5213
	p.vx = 0 -- 5214
	p.vy = 0 -- 5215
	p.onGround = true -- 5216
	p.rollT = 0 -- 5217
	self.partner.x = p.x - 50 -- 5218
	self.partner.y = 0 -- 5219
	self.partner.depth = 0 -- 5220
	self.cam.x = p.x -- 5221
	local i = 0 -- 5222
	do -- 5222
		i = 0 -- 5223
		while i < #self.enemies do -- 5223
			do -- 5223
				local e = self.enemies[i + 1] -- 5224
				if not e.alive then -- 5224
					goto __continue886 -- 5226
				end -- 5226
				e.x = e.homeX == nil and e.x or e.homeX -- 5228
				e.warnT = 0 -- 5229
				e.fireCd = 40 -- 5230
				e.swingT = 0 -- 5231
				e.awake = false -- 5232
			end -- 5232
			::__continue886:: -- 5232
			i = i + 1 -- 5223
		end -- 5223
	end -- 5223
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5234
end -- 5149
function Play.prototype.isEscortRoom(self) -- 5238
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5239
end -- 5238
function Play.prototype.confirmEscortRestart(self) -- 5243
	if not self.escortFailed then -- 5243
		return false -- 5245
	end -- 5245
	self:requestRoom("escort1", "男主线失败重开") -- 5247
	return true -- 5248
end -- 5243
function Play.prototype.restartEscortRun(self) -- 5252
	self:resetEscortAttempt() -- 5253
	self:requestRoom("escort1", "男主线失败重开") -- 5254
end -- 5252
function Play.prototype.resetEscortAttempt(self) -- 5262
	local story = self.run.story -- 5263
	local inv = self.run.inventory -- 5264
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5265
	local nextAttempt = prevAttempt + 1 -- 5266
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5267
	if vitBonus > 0 then -- 5267
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5269
		story.maxHp = self.maxHp -- 5270
	end -- 5270
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5272
	self.hp = self.maxHp -- 5273
	story.hp = self.maxHp -- 5274
	story.cp = nil -- 5275
	self.checkpointSnap = nil -- 5276
	story.carry = false -- 5277
	self.carryOn = false -- 5278
	story.craftedWeapon = "" -- 5279
	self.equippedWeapon = "standard_gun" -- 5280
	story.equippedWeapon = "standard_gun" -- 5281
	story.escortDone = false -- 5282
	self.escortDone = false -- 5283
	story.segments = {} -- 5284
	inv.wood = 0 -- 5285
	inv.bell = 0 -- 5286
	inv.scrap = 0 -- 5287
	inv.wedge = 0 -- 5288
	inv.ammo = 0 -- 5289
	inv.quickbelt = 0 -- 5290
	inv.shield = 0 -- 5291
	inv.pass = 0 -- 5292
	local taken = self.run.taken -- 5293
	local keys = __TS__ObjectKeys(taken) -- 5294
	local i = 0 -- 5295
	do -- 5295
		i = 0 -- 5296
		while i < #keys do -- 5296
			local k = keys[i + 1] -- 5297
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5297
				__TS__Delete(taken, k) -- 5299
			end -- 5299
			i = i + 1 -- 5296
		end -- 5296
	end -- 5296
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5302
	do -- 5302
		i = 0 -- 5303
		while i < #propKeys do -- 5303
			local pk = propKeys[i + 1] -- 5304
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5304
				__TS__Delete(self.run.props, pk) -- 5307
			end -- 5307
			i = i + 1 -- 5303
		end -- 5303
	end -- 5303
	self.bracedShield = nil -- 5310
	self.talentModalActive = false -- 5311
	self.run.joined = true -- 5312
	self.reloadT = 0 -- 5313
	self:closeReloadPuzzle() -- 5314
	self.gripping = false -- 5315
	self.sessionDirty = true -- 5316
	self:flashSet( -- 5317
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5317
		2 -- 5317
	) -- 5317
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5318
	if not self.useEscortDeathSummary then -- 5318
		self:emit("campaignFailed", { -- 5320
			room = self.room.key, -- 5321
			hp = 0, -- 5321
			maxHp = self.maxHp, -- 5321
			reset = true, -- 5322
			to = "escort1", -- 5322
			route = self.storyRoute, -- 5322
			attempt = nextAttempt -- 5322
		}) -- 5322
	end -- 5322
end -- 5262
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5328
	local i = 0 -- 5329
	do -- 5329
		i = 0 -- 5330
		while i < #self.enemies do -- 5330
			do -- 5330
				if i == skipIndex then -- 5330
					goto __continue903 -- 5332
				end -- 5332
				local e = self.enemies[i + 1] -- 5334
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5334
					goto __continue903 -- 5336
				end -- 5336
				e.awake = true -- 5338
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5339
				e.warnT = 0 -- 5340
			end -- 5340
			::__continue903:: -- 5340
			i = i + 1 -- 5330
		end -- 5330
	end -- 5330
end -- 5328
function Play.prototype.stepEnemies(self, dt, input) -- 5344
	local i = 0 -- 5345
	do -- 5345
		i = 0 -- 5346
		while i < #self.enemies do -- 5346
			local e = self.enemies[i + 1] -- 5347
			if e.hitT > 0 then -- 5347
				e.hitT = e.hitT - dt -- 5349
			end -- 5349
			i = i + 1 -- 5346
		end -- 5346
	end -- 5346
	if self.coveredFlash > 0 then -- 5346
		self.coveredFlash = self.coveredFlash - dt -- 5353
	end -- 5353
	if self.isCampaign then -- 5353
		self:stepCampaignEnemies(dt, input) -- 5356
		return -- 5357
	end -- 5357
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 5357
		return -- 5361
	end -- 5361
	do -- 5361
		i = 0 -- 5363
		while i < #self.enemies do -- 5363
			do -- 5363
				local e = self.enemies[i + 1] -- 5364
				if not e.alive then -- 5364
					goto __continue914 -- 5366
				end -- 5366
				if e.warnT > 0 then -- 5366
					e.warnT = e.warnT - 1 -- 5369
					if e.warnT <= 0 then -- 5369
						self:enemyFire(e, input) -- 5371
					end -- 5371
					goto __continue914 -- 5373
				end -- 5373
				if e.fireCd > 0 then -- 5373
					e.fireCd = e.fireCd - 1 -- 5376
					if e.fireCd <= 0 then -- 5376
						e.warnT = WARN_TICKS -- 5378
					end -- 5378
				else -- 5378
					e.warnT = WARN_TICKS -- 5382
				end -- 5382
			end -- 5382
			::__continue914:: -- 5382
			i = i + 1 -- 5363
		end -- 5363
	end -- 5363
end -- 5344
function Play.prototype.enemyFire(self, e, input) -- 5388
	local p = self.player -- 5389
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5389
		self:flashSet("枪声响在远处", 0.4) -- 5391
		e.fireCd = FIRE_COOLDOWN -- 5392
		return -- 5393
	end -- 5393
	if self:blockedShot(e, p) then -- 5393
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5396
		e.fireCd = FIRE_COOLDOWN -- 5397
		return -- 5398
	end -- 5398
	local cover = self:blockedByCover(e, p) -- 5401
	local hugging = cover ~= nil -- 5402
	self.coverBlocking = hugging -- 5403
	local covered = hugging and input.cover.held -- 5404
	if covered then -- 5404
		self.coveredFlash = 0.5 -- 5406
		self:flashSet("掩体挡下", 0.5) -- 5407
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5408
		e.fireCd = FIRE_COOLDOWN -- 5413
		return -- 5414
	end -- 5414
	if self.invulnT > 0 then -- 5414
		e.fireCd = FIRE_COOLDOWN -- 5417
		return -- 5418
	end -- 5418
	self.invulnT = INVULN_HIT_TICKS -- 5420
	self.hp = self.hp - 1 -- 5421
	self:emit("actorHit", { -- 5422
		target = "player", -- 5422
		amount = 1, -- 5422
		hp = self.hp, -- 5422
		maxHp = self.maxHp, -- 5422
		enemyX = e.x -- 5422
	}) -- 5422
	self:flashSet( -- 5423
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5423
		0.7 -- 5423
	) -- 5423
	e.fireCd = FIRE_COOLDOWN -- 5424
	if self.hp <= 0 then -- 5424
		self:gateFailed() -- 5426
	end -- 5426
end -- 5388
function Play.prototype.blockedByCover(self, enemy, p) -- 5431
	local b = self:coverAt(p) -- 5432
	if b == nil then -- 5432
		return nil -- 5434
	end -- 5434
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5436
end -- 5431
function Play.prototype.gateFailed(self) -- 5440
	local ____temp_176 -- 5441
	if self.room.story == nil then -- 5441
		____temp_176 = nil -- 5441
	else -- 5441
		____temp_176 = self.room.story.gate -- 5441
	end -- 5441
	local g = ____temp_176 -- 5441
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5442
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5443
	self.gateTick = 0 -- 5444
	self.gateSpawned = 0 -- 5445
	self.enemies = {} -- 5446
	self.gateFailCount = self.gateFailCount + 1 -- 5447
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5449
	self.player.y = 0 -- 5450
	self.player.vy = 0 -- 5451
	self.player.depth = 0 -- 5452
	self.player.depthSpeed = 0 -- 5453
	self.player.onGround = true -- 5454
	self.player.crouch = false -- 5455
	self.player.h = SOLDIER_H -- 5456
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5457
	self.partner.y = 0 -- 5458
	self.partner.vy = 0 -- 5459
	self.partner.depth = 0 -- 5460
	self.partner.depthSpeed = 0 -- 5461
	self.partner.onGround = true -- 5462
	self.cam.x = self.player.x -- 5463
	self.phase = "gate-idle" -- 5464
	self.phaseTick = 0 -- 5465
	self.coverHug = false -- 5466
	self.coverBlocking = false -- 5467
	self.coverEntity = "" -- 5468
	self.gateNeedConfirm = true -- 5469
	self.gateRestartArmed = false -- 5470
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5471
end -- 5440
function Play.prototype.finishOutsideCart(self) -- 5475
	self.redCartMemoryT = 30 -- 5476
	if self.run.story ~= nil then -- 5476
		self.run.story.segments.outside_cart = true -- 5478
		self.run.story.segments.outside_memory = true -- 5479
	end -- 5479
	self.sessionDirty = true -- 5481
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5482
end -- 5475
function Play.prototype.stepInteract(self, dt, input) -- 5485
	local p = self.player -- 5486
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5487
	local calmUsed = self.calmConsumed -- 5488
	self.calmConsumed = false -- 5489
	local calming = self.escort.state == "calming" -- 5491
	self.focusCart = false -- 5492
	if self.room.key == "outside" then -- 5492
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5494
	end -- 5494
	if not calmUsed and not calming then -- 5494
		self:stepCart(dt, input) -- 5498
	end -- 5498
	if calmUsed then -- 5498
		self:flashSet("安抚 · 敲两下", 0.8) -- 5503
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5503
		if self.knockT > 0 then -- 5503
			self.knocks = self.knocks + 1 -- 5507
		else -- 5507
			self.knocks = 1 -- 5509
		end -- 5509
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5511
		self.knockT = 1.2 -- 5512
		if self.knocks >= 2 then -- 5512
			self:flashSet("敲两下", 0.8) -- 5514
			self.knocks = 0 -- 5515
		else -- 5515
			self:flashSet("敲一下", 0.5) -- 5517
		end -- 5517
	elseif self.knockT > 0 then -- 5517
		self.knockT = self.knockT - dt -- 5520
		if self.knockT <= 0 then -- 5520
			self.knocks = 0 -- 5522
		end -- 5522
	end -- 5522
	local i = 0 -- 5527
	do -- 5527
		i = 0 -- 5528
		while i < #self.room.marks do -- 5528
			do -- 5528
				local m = self.room.marks[i + 1] -- 5529
				if m.kind ~= 0 then -- 5529
					goto __continue944 -- 5531
				end -- 5531
				local subjects = {self.partner, self.player} -- 5533
				local k = 0 -- 5534
				do -- 5534
					k = 0 -- 5535
					while k < #subjects do -- 5535
						do -- 5535
							local s = subjects[k + 1] -- 5536
							if not s.alive then -- 5536
								goto __continue947 -- 5538
							end -- 5538
							local dx = s.x - m.x -- 5540
							local dy = s.y - m.y -- 5541
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5541
								self.checkpoint = m.x -- 5543
								self.checkpointCartAxle = self.cartAxle -- 5544
								if self.isCampaign then -- 5544
									self:captureCheckpoint(m.x) -- 5547
								end -- 5547
								if self.room.cart.bodyW > 0 then -- 5547
									if self.cartDocked then -- 5547
										self:flashSet("检查点 · 车已落窝", 1) -- 5551
									else -- 5551
										self:flashSet("检查点 · 车还没到位", 1) -- 5553
									end -- 5553
								else -- 5553
									self:flashSet("检查点", 1) -- 5556
								end -- 5556
							end -- 5556
						end -- 5556
						::__continue947:: -- 5556
						k = k + 1 -- 5535
					end -- 5535
				end -- 5535
			end -- 5535
			::__continue944:: -- 5535
			i = i + 1 -- 5528
		end -- 5528
	end -- 5528
	self:checkCarryGate() -- 5562
end -- 5485
function Play.prototype.bottleAimHeld(self, input) -- 5565
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5566
end -- 5565
function Play.prototype.cancelBottleAim(self, input) -- 5570
	self.aimHold = 0 -- 5571
	self.bottleAimX = -1 -- 5572
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5573
end -- 5570
function Play.prototype.bottleOnShelf(self) -- 5576
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5577
end -- 5576
function Play.prototype.canPickUpBottle(self) -- 5580
	local bottle = self.room.bottle -- 5581
	if bottle == nil or not self:bottleOnShelf() then -- 5581
		return false -- 5582
	end -- 5582
	local dx = self.player.x - bottle.x -- 5583
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5584
	local dz = self.player.depth -- 5585
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5586
end -- 5580
function Play.prototype.stepVillage(self, dt, input) -- 5590
	if self.room.key ~= "village" then -- 5590
		return -- 5592
	end -- 5592
	local p = self.player -- 5594
	local scav = self.room.scavenger -- 5595
	if input.interact.pressed and self:canPickUpBottle() then -- 5595
		self.hasBottle = true -- 5599
		self:flashSet("拾起瓶子", 0.8) -- 5600
	end -- 5600
	if self.hasBottle then -- 5600
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5605
		local rawAimHeld = self:bottleAimHeld(input) -- 5606
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5607
		if input.bottleCanceled then -- 5607
			self:cancelBottleAim(input) -- 5609
		elseif self.bottleAimCancelLatch then -- 5609
			self.bottleAimCancelLatch = rawAimHeld -- 5611
		elseif rawAimHeld then -- 5611
			self.aimHold = self.aimHold + dt -- 5613
			if self.aimHold > 1.2 then -- 5613
				self.aimHold = 1.2 -- 5615
			end -- 5615
			local cached = self:bottleEnd() -- 5619
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5619
				local bx = self.room.basinX -- 5622
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5623
				if dBasin <= 38 then -- 5623
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5625
				end -- 5625
			end -- 5625
			self.bottleAimX = cached.x -- 5628
			self.bottleAimY = cached.y -- 5629
			self.bottleAimDepth = cached.depth -- 5630
			self.bottleAimHitBasin = cached.hitBasin -- 5631
		else -- 5631
			if rawAimReleased then -- 5631
				if self.aimHold < 0.12 then -- 5631
					self:flashSet( -- 5635
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5636
						0.9 -- 5639
					) -- 5639
				else -- 5639
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5642
					self:throwBottle(____end) -- 5645
				end -- 5645
			end -- 5645
			self:cancelBottleAim() -- 5648
		end -- 5648
	else -- 5648
		self.aimHold = 0 -- 5651
		self.bottleAimX = -1 -- 5652
		self.bottleAimCancelLatch = false -- 5653
	end -- 5653
	local fly = self.bottleFly -- 5658
	if fly ~= nil then -- 5658
		fly.t = fly.t + dt -- 5660
		fly.x = fly.x0 + fly.vx * fly.t -- 5661
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5662
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5663
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5663
			self:landBottle(fly) -- 5665
		end -- 5665
	end -- 5665
	if self.bottleLandT > 0 then -- 5665
		self.bottleLandT = self.bottleLandT - dt -- 5669
	end -- 5669
	if scav ~= nil then -- 5669
		self:stepScav(dt, scav) -- 5673
	end -- 5673
	local line = self.room.passLine -- 5676
	if line ~= nil and not self.passed and p.x >= line then -- 5676
		self.passed = true -- 5678
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5679
	end -- 5679
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5682
	if underTable then -- 5682
		self.footHintT = self.footHintT - 1 -- 5684
		if self.footHintT <= 0 then -- 5684
			self.footHintT = 90 -- 5686
			local sdx = self.scavX - p.x -- 5687
			local sdz = self.scavDepth - p.depth -- 5688
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5689
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5690
			local heard = self.scavState == "chase" or near and not walkingAway -- 5691
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5692
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5693
		end -- 5693
	else -- 5693
		self.footHintT = 0 -- 5696
	end -- 5696
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5696
		self.ditchHinted = true -- 5700
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5701
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5702
	end -- 5702
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5705
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5705
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5708
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5709
	end -- 5709
end -- 5590
function Play.prototype.bottleEnd(self) -- 5714
	if self.bottleMapper ~= nil then -- 5714
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5716
		hit.x = math.max( -- 5717
			self.room.minX + 12, -- 5717
			math.min(self.room.maxX - 12, hit.x) -- 5717
		) -- 5717
		return hit -- 5718
	end -- 5718
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5720
	local clampedX = math.max( -- 5723
		self.room.minX + 12, -- 5723
		math.min(self.room.maxX - 12, aim.x) -- 5723
	) -- 5723
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5724
	return {x = clampedX, y = g, depth = 0} -- 5725
end -- 5714
function Play.prototype.throwBottle(self, ____end) -- 5729
	local tx = ____end.x -- 5730
	local ty = ____end.y -- 5731
	local p = self.player -- 5732
	local dir = tx >= p.x and 1 or -1 -- 5734
	p.facing = dir -- 5735
	local x0 = p.x + dir * 10 -- 5736
	local y0 = p.y + p.h * 0.7 -- 5737
	self.bottleTargetX = tx -- 5738
	self.bottleTargetY = ty -- 5739
	self.bottleSurfaceY = ty -- 5740
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5741
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5742
	self.bottleFly = { -- 5743
		x = x0, -- 5743
		y = y0, -- 5743
		x0 = x0, -- 5743
		y0 = y0, -- 5743
		vx = vx, -- 5743
		vy = vy, -- 5743
		t = 0, -- 5743
		startDepth = p.depth, -- 5743
		target = ____end -- 5743
	} -- 5743
	self.hasBottle = false -- 5744
	self:flashSet("投出", 0.4) -- 5745
	self:emit( -- 5746
		"bottleThrown", -- 5746
		{ -- 5746
			fromX = x0, -- 5747
			fromY = y0, -- 5748
			targetX = tx, -- 5749
			targetY = ty, -- 5750
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5751
		} -- 5751
	) -- 5751
end -- 5729
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5756
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5756
		return "soft" -- 5758
	end -- 5758
	local ____hitBasin_177 = hitBasin -- 5760
	if ____hitBasin_177 == nil then -- 5760
		____hitBasin_177 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5760
	end -- 5760
	if ____hitBasin_177 then -- 5760
		return "iron" -- 5761
	end -- 5761
	return "brick" -- 5763
end -- 5756
function Play.prototype.landBottle(self, fly) -- 5767
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5768
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5769
	local s = self.room.scavenger -- 5770
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5771
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5772
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5773
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5774
	self.bottleFly = nil -- 5775
	self.bottleTargetX = -1 -- 5776
	self.bottleTargetY = 0 -- 5777
	self.bottleSurfaceY = -1 -- 5778
	self.bottleLandX = x -- 5779
	self.bottleLandY = y -- 5780
	self.bottleLandDepth = fly.target.depth -- 5781
	self.bottleLandSurface = surface -- 5782
	self.bottleLandT = 0.9 -- 5783
	self:emit("bottleLanded", { -- 5784
		x = x, -- 5785
		y = y, -- 5786
		surface = surface, -- 5787
		heard = heard, -- 5788
		resonance = surface == "iron", -- 5789
		stallTicks = heard and stallTicks or 0, -- 5790
		scavState = self.scavState -- 5791
	}) -- 5791
	self:hearBottle(x, surface, fly.target.depth) -- 5793
end -- 5767
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5797
	if surface == nil then -- 5797
		surface = "brick" -- 5797
	end -- 5797
	if landDepth == nil then -- 5797
		landDepth = SCAVENGER_DEPTH -- 5797
	end -- 5797
	local s = self.room.scavenger -- 5798
	if s == nil then -- 5798
		return -- 5800
	end -- 5800
	if surface == "soft" then -- 5800
		self:flashSet("落在软土 · 没出声", 0.8) -- 5803
		return -- 5804
	end -- 5804
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5806
	if math.abs(x - self.scavX) > effRange then -- 5806
		self:flashSet("落地 · 他没听见", 0.6) -- 5808
		return -- 5809
	end -- 5809
	self.scavChase = false -- 5812
	self.scavSee = 0 -- 5813
	self.scavState = "turn" -- 5814
	self.scavT = s.hearTicks -- 5815
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5816
	local road = self.room.depth -- 5818
	local minD = road ~= nil and road.min + 12 or -40 -- 5819
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5820
	self.scavTargetDepth = surface == "iron" and math.max( -- 5821
		minD, -- 5822
		math.min(maxD, 14) -- 5822
	) or math.max( -- 5822
		minD, -- 5823
		math.min(maxD, landDepth) -- 5823
	) -- 5823
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5824
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5825
end -- 5797
function Play.prototype.stepScav(self, dt, s) -- 5829
	if self.scavState == "chase" then -- 5829
		return -- 5832
	end -- 5832
	if self.scavState == "turn" then -- 5832
		self.scavT = self.scavT - 1 -- 5835
		if self.scavT <= 0 then -- 5835
			self.scavState = "walk" -- 5837
		end -- 5837
		return -- 5839
	end -- 5839
	if self.scavState == "walk" then -- 5839
		local moved = self:moveNpcOnPlane( -- 5842
			self.scavX, -- 5842
			self.scavDepth, -- 5842
			self.scavTargetX, -- 5842
			self.scavTargetDepth, -- 5842
			s.approachSpeed, -- 5842
			dt, -- 5842
			14, -- 5842
			9, -- 5842
			s.h -- 5842
		) -- 5842
		self.scavX = moved.x -- 5843
		self.scavDepth = moved.depth -- 5844
		if moved.arrived then -- 5844
			self.scavState = "stall" -- 5846
			self.scavT = s.stallTicks + self.scavStallBonus -- 5847
			self.scavStallBonus = 0 -- 5848
			return -- 5849
		end -- 5849
		return -- 5851
	end -- 5851
	if self.scavState == "stall" then -- 5851
		self.scavT = self.scavT - 1 -- 5854
		if self.scavT <= 0 then -- 5854
			self.scavState = "back" -- 5856
		end -- 5856
		return -- 5858
	end -- 5858
	if self.scavState == "back" then -- 5858
		local homeX = math.max( -- 5861
			s.x0, -- 5861
			math.min(s.x1, self.scavX) -- 5861
		) -- 5861
		local moved = self:moveNpcOnPlane( -- 5862
			self.scavX, -- 5862
			self.scavDepth, -- 5862
			homeX, -- 5862
			SCAVENGER_DEPTH, -- 5862
			s.approachSpeed, -- 5862
			dt, -- 5862
			14, -- 5862
			9, -- 5862
			s.h -- 5862
		) -- 5862
		self.scavX = moved.x -- 5863
		self.scavDepth = moved.depth -- 5864
		if moved.arrived then -- 5864
			self.scavDepth = SCAVENGER_DEPTH -- 5866
			self.scavState = "patrol" -- 5867
			return -- 5868
		end -- 5868
		return -- 5870
	end -- 5870
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5872
	if self.scavX >= s.x1 then -- 5872
		self.scavX = s.x1 -- 5874
		self.scavDir = -1 -- 5875
	elseif self.scavX <= s.x0 then -- 5875
		self.scavX = s.x0 -- 5877
		self.scavDir = 1 -- 5878
	end -- 5878
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5880
	if math.abs(depthBack) > 0.5 then -- 5880
		local maxD = s.patrolSpeed * 0.6 * dt -- 5882
		self.scavDepth = self.scavDepth + math.max( -- 5883
			-maxD, -- 5883
			math.min(maxD, depthBack) -- 5883
		) -- 5883
	end -- 5883
end -- 5829
function Play.prototype.stepCart(self, dt, input) -- 5891
	local p = self.player -- 5892
	local c = self.room.cart -- 5893
	if self.gripping then -- 5893
		if not input.interact.held then -- 5893
			self.gripping = false -- 5897
			self:flashSet("松开车把", 0.4) -- 5898
			return -- 5899
		end -- 5899
	else -- 5899
		if not input.interact.pressed then -- 5899
			return -- 5903
		end -- 5903
		if not self:cartHandleInReach(p) then -- 5903
			return -- 5906
		end -- 5906
		local track = c.depth or 0 -- 5908
		if self:limitDepth(p, track) ~= track then -- 5908
			return -- 5910
		end -- 5910
		p.depth = track -- 5912
		p.depthSpeed = 0 -- 5913
		self.gripping = true -- 5914
		self:flashSet("握住车把", 0.4) -- 5915
		return -- 5916
	end -- 5916
	if self.cartDocked then -- 5916
		return -- 5920
	end -- 5920
	local dir = input.moveX -- 5922
	if dir == 0 then -- 5922
		return -- 5924
	end -- 5924
	local lo = math.min(c.startX, c.endX) -- 5926
	local hi = math.max(c.startX, c.endX) -- 5927
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5928
	if next < lo then -- 5928
		next = lo -- 5930
	end -- 5930
	if next > hi then -- 5930
		next = hi -- 5933
	end -- 5933
	local delta = next - self.cartAxle -- 5935
	if delta == 0 then -- 5935
		return -- 5937
	end -- 5937
	self.cartAxle = next -- 5939
	p.x = p.x + delta -- 5940
	p.facing = dir > 0 and 1 or -1 -- 5941
	self:slideX(p, 0) -- 5942
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5942
		self.gripping = false -- 5944
		self:flashSet("跟不上了，脱手", 0.6) -- 5945
		return -- 5946
	end -- 5946
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5946
		self.cartDocked = true -- 5949
		self.gripping = false -- 5950
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5951
		self:flashSet("车轮落窝", 1.2) -- 5952
		if self.room.key == "outside" then -- 5952
			self:finishOutsideCart() -- 5954
		end -- 5954
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5954
		self:flashSet("车轮回到起点", 0.5) -- 5957
	end -- 5957
end -- 5891
function Play.prototype.requestRoom(self, key, reason) -- 5965
	if self.wantRoom ~= "" then -- 5965
		return -- 5969
	end -- 5969
	self.wantRoom = key -- 5971
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5972
end -- 5965
function Play.prototype.checkCarryGate(self) -- 5979
	if self.room.key == "checkpoint" then -- 5979
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5979
			self.carryCartAxle = self.cartAxle -- 5982
			self.carryCartDocked = self.cartDocked -- 5983
			self:requestRoom("gate", "检查站出口") -- 5984
			self:flashSet("出检查站 · 城门", 1.2) -- 5985
		end -- 5985
		return -- 5987
	end -- 5987
	if self.room.key == "outside" then -- 5987
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 5987
			self.checkpoint = 380 -- 5992
			self.checkpointCartAxle = self.cartAxle -- 5993
			self:flashSet("检查点 · 车已落窝", 1) -- 5994
		end -- 5994
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5994
			self.carryCartAxle = self.cartAxle -- 5999
			self.carryCartDocked = self.cartDocked -- 6000
			self:requestRoom("village", "墙根走完") -- 6001
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6002
		end -- 6002
	end -- 6002
end -- 5979
function Play.prototype.aimAt(self, wx, wy) -- 6009
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6010
	self.aimX = s.x -- 6011
	self.aimY = s.y -- 6012
end -- 6009
function Play.prototype.shoot(self, a) -- 6015
	if self.isCampaign and self.reloadT > 0 then -- 6015
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6017
		return -- 6018
	end -- 6018
	local ox = a.x + a.facing * 8 -- 6020
	local muzzleY = a.y + a.h * 0.72 -- 6021
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6022
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6024
	local dx = aim.x - ox -- 6027
	local dy = aim.y - oy -- 6028
	local len = math.sqrt(dx * dx + dy * dy) -- 6029
	if len < 0.001 then -- 6029
		dx = a.facing -- 6031
		dy = 0 -- 6032
	else -- 6032
		dx = dx / len -- 6034
		dy = dy / len -- 6035
	end -- 6035
	if dx ~= 0 then -- 6035
		a.facing = dx > 0 and 1 or -1 -- 6038
	end -- 6038
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6041
	local hitEnemy = self:raycastEnemies(ray) -- 6042
	local tEnemy = hitEnemy.t -- 6043
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6044
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6045
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6046
	local tWall = solid.t -- 6047
	local rawEffect = self:consumeReloadEffect() -- 6049
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6050
	local reloadEffect = rawEffect -- 6051
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6053
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6054
	self.trace = { -- 6056
		x0 = ox, -- 6056
		y0 = oy, -- 6056
		x1 = ox + dx * t, -- 6056
		y1 = oy + dy * t, -- 6056
		hit = hit -- 6056
	} -- 6056
	self.traceT = 0.12 -- 6057
	self:applyFireDanger(ox) -- 6058
	local killed = false -- 6059
	if hit then -- 6059
		local i = hitEnemy.index -- 6061
		local e = self.enemies[i + 1] -- 6062
		local impactY = oy + dy * tEnemy -- 6063
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6064
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6065
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6065
			local pushRank = self:talentRank("push_force") -- 6067
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6068
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6069
			e.hitT = 0.3 -- 6070
			if reloadEffect == "push" then -- 6070
				local kb = 46 + 24 * pushRank -- 6072
				e.x = math.max( -- 6073
					self.room.minX + 20, -- 6073
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6073
				) -- 6073
				if pushRank > 0 then -- 6073
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6075
				end -- 6075
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6077
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6078
			else -- 6078
				self:flashSet( -- 6080
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6080
					0.8 -- 6080
				) -- 6080
			end -- 6080
			self:emit("shotResolved", { -- 6082
				hit = true, -- 6083
				enemyIndex = i, -- 6083
				enemyX = e.x, -- 6083
				aimX = aim.x, -- 6083
				aimY = aim.y, -- 6083
				impactX = ox + dx * t, -- 6084
				impactY = oy + dy * t, -- 6084
				shield = true -- 6084
			}) -- 6084
			self:beginReload() -- 6086
			return -- 6087
		end -- 6087
		e.alive = false -- 6089
		e.hitT = 0.4 -- 6090
		killed = true -- 6091
		self:flashSet("命中", 0.6) -- 6092
		self:dropFor(e) -- 6093
		local lpRank = self:talentRank("lantern_pierce") -- 6094
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6094
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6096
			self:blindNearby(e, blindRadius, i) -- 6097
		end -- 6097
		if reloadEffect == "push" then -- 6097
			local pushRank = self:talentRank("push_force") -- 6100
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6101
			if pushRank > 0 then -- 6101
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6103
			end -- 6103
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6105
		elseif reloadEffect == "echo" then -- 6105
			local echoRank = self:talentRank("echo_wide") -- 6107
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6108
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6109
		elseif reloadEffect == "light" then -- 6109
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6111
		end -- 6111
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6111
		self:damageProp(solid.box, 1) -- 6114
	else -- 6114
		self:flashSet("打空", 0.35) -- 6116
	end -- 6116
	if self.isCampaign then -- 6116
		self:beginReload() -- 6119
	end -- 6119
	self:emit("shotResolved", { -- 6121
		hit = hit, -- 6122
		enemyIndex = hit and hitEnemy.index or -1, -- 6123
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6124
		aimX = aim.x, -- 6125
		aimY = aim.y, -- 6126
		impactX = ox + dx * t, -- 6127
		impactY = oy + dy * t -- 6128
	}) -- 6128
end -- 6015
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6133
	local i = 0 -- 6134
	do -- 6134
		i = 0 -- 6135
		while i < #self.enemies do -- 6135
			do -- 6135
				if i == skipIndex then -- 6135
					goto __continue1054 -- 6137
				end -- 6137
				local e = self.enemies[i + 1] -- 6139
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6139
					goto __continue1054 -- 6141
				end -- 6141
				e.warnT = 0 -- 6143
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6144
				local pushDir = e.x >= center.x and 1 or -1 -- 6145
				e.x = math.max( -- 6146
					self.room.minX + 20, -- 6146
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6146
				) -- 6146
			end -- 6146
			::__continue1054:: -- 6146
			i = i + 1 -- 6135
		end -- 6135
	end -- 6135
end -- 6133
function Play.prototype.applyFireDanger(self, shotX) -- 6151
	local ____temp_183 = self.isCampaign and self.run.joined -- 6152
	if ____temp_183 then -- 6152
		local ____opt_178 = self.room.campaign -- 6152
		local ____temp_182 = (____opt_178 and ____opt_178.chapter) == "S" -- 6153
		if not ____temp_182 then -- 6153
			local ____opt_180 = self.room.campaign -- 6153
			____temp_182 = (____opt_180 and ____opt_180.chapter) == "C" -- 6153
		end -- 6153
		____temp_183 = ____temp_182 -- 6152
	end -- 6152
	local isStorySc = ____temp_183 -- 6152
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6152
		return -- 6155
	end -- 6155
	local dangerX = shotX -- 6157
	local best = -1 -- 6158
	local bestD = 1000000000 -- 6159
	local i = 0 -- 6160
	do -- 6160
		i = 0 -- 6161
		while i < #self.enemies do -- 6161
			do -- 6161
				local e = self.enemies[i + 1] -- 6162
				if not e.alive then -- 6162
					goto __continue1060 -- 6164
				end -- 6164
				local d = math.abs(e.x - self.partner.x) -- 6166
				if d < bestD then -- 6166
					bestD = d -- 6168
					best = i -- 6169
				end -- 6169
			end -- 6169
			::__continue1060:: -- 6169
			i = i + 1 -- 6161
		end -- 6161
	end -- 6161
	if best >= 0 then -- 6161
		dangerX = self.enemies[best + 1].x -- 6173
	end -- 6173
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6173
		return -- 6177
	end -- 6177
	local exposed = self:childExposed(dangerX) -- 6179
	local before = self.escort.fear -- 6180
	local dangerId = self.nextDangerId -- 6181
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6182
	self.nextDangerId = self.nextDangerId + 1 -- 6183
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6184
	if after > before then -- 6184
		self:flashSet( -- 6186
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6186
			1 -- 6186
		) -- 6186
	elseif not exposed then -- 6186
		self:flashSet("枪声没够到她", 0.5) -- 6188
	end -- 6188
end -- 6151
function Play.prototype.childExposed(self, dangerX) -- 6193
	local c = self.partner -- 6194
	if not c.alive then -- 6194
		return false -- 6196
	end -- 6196
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6196
		self.boxes, -- 6199
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6199
	) then -- 6199
		return false -- 6200
	end -- 6200
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6200
		return false -- 6203
	end -- 6203
	local toDanger = dangerX - c.x -- 6205
	local toPlayer = self.player.x - c.x -- 6206
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6206
		return false -- 6209
	end -- 6209
	return true -- 6211
end -- 6193
function Play.prototype.raycastEnemies(self, ray) -- 6215
	local best = -1 -- 6216
	local bestI = -1 -- 6217
	do -- 6217
		local i = 0 -- 6218
		while i < #self.enemies do -- 6218
			do -- 6218
				local e = self.enemies[i + 1] -- 6219
				if not e.alive then -- 6219
					goto __continue1075 -- 6221
				end -- 6221
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6223
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6224
				if t >= 0 and (best < 0 or t < best) then -- 6224
					best = t -- 6226
					bestI = i -- 6227
				end -- 6227
			end -- 6227
			::__continue1075:: -- 6227
			i = i + 1 -- 6218
		end -- 6218
	end -- 6218
	return {t = best, index = bestI} -- 6230
end -- 6215
function Play.prototype.raycastWorld(self, ray) -- 6233
	return self:raycastSolid(ray).t -- 6234
end -- 6233
function Play.prototype.raycastSolid(self, ray) -- 6238
	local best = -1 -- 6239
	local bestBox = nil -- 6240
	for ____, box in ipairs(self.boxes) do -- 6241
		do -- 6241
			if box.broken == true or box.hidden == true then -- 6241
				goto __continue1080 -- 6243
			end -- 6243
			local t = hitBox(ray, box) -- 6248
			if t > 2 and (best < 0 or t < best) then -- 6248
				best = t -- 6251
				bestBox = box -- 6252
			end -- 6252
		end -- 6252
		::__continue1080:: -- 6252
	end -- 6252
	if ray.dy < 0 then -- 6252
		local t = -ray.y / ray.dy -- 6256
		if t >= 0 and (best < 0 or t < best) then -- 6256
			best = t -- 6258
			bestBox = nil -- 6259
		end -- 6259
	end -- 6259
	return {t = best, box = bestBox} -- 6262
end -- 6238
function Play.prototype.dropFor(self, e) -- 6266
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 6266
		return -- 6268
	end -- 6268
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6268
		return -- 6271
	end -- 6271
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6273
	local ____self_pickups_184 = self.pickups -- 6273
	____self_pickups_184[#____self_pickups_184 + 1] = { -- 6274
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6275
		kind = e.drop, -- 6275
		x = e.x, -- 6275
		y = e.y, -- 6275
		depth = e.depth, -- 6276
		label = label .. " ×1" -- 6276
	} -- 6276
	self:log("掉落 " .. label) -- 6278
end -- 6266
function Play.prototype.damageProp(self, b, amount) -- 6282
	if b.breakable == nil or b.broken == true then -- 6282
		return -- 6284
	end -- 6284
	local ____b_breakable_185, ____hp_186 = b.breakable, "hp" -- 6284
	____b_breakable_185[____hp_186] = ____b_breakable_185[____hp_186] - amount -- 6286
	if b.breakable.hp > 0 then -- 6286
		if b.id ~= nil then -- 6286
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6289
			state.hp = b.breakable.hp -- 6290
			self.run.props[b.id] = state -- 6291
		end -- 6291
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6293
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6294
		return -- 6295
	end -- 6295
	b.broken = true -- 6297
	for ____, other in ipairs(self.boxes) do -- 6298
		if other.id ~= nil and other.id == b.id then -- 6298
			other.broken = true -- 6300
		end -- 6300
	end -- 6300
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6303
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6304
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6305
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6306
end -- 6282
function Play.prototype.slideDepth(self, a, distance) -- 6310
	a.depth = self:limitDepth(a, a.depth + distance) -- 6311
end -- 6310
function Play.prototype.limitDepth(self, a, target) -- 6314
	local road = self.room.depth -- 6315
	if road == nil or target == a.depth then -- 6315
		return a.depth -- 6317
	end -- 6317
	local next = math.max( -- 6319
		road.min, -- 6319
		math.min(road.max, target) -- 6319
	) -- 6319
	local half = a.w / 2 -- 6320
	for ____, b in ipairs(self.boxes) do -- 6321
		do -- 6321
			local footprint = b.depth -- 6322
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6322
				goto __continue1099 -- 6327
			end -- 6327
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6329
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6330
			if a.depth <= front and next > front then -- 6330
				next = front -- 6332
			elseif a.depth >= back and next < back then -- 6332
				next = back -- 6334
			end -- 6334
		end -- 6334
		::__continue1099:: -- 6334
	end -- 6334
	return next -- 6337
end -- 6314
function Play.prototype.cartLatchBounds(self) -- 6341
	if self.room.key ~= "outside" or self.cartDocked then -- 6341
		return nil -- 6342
	end -- 6342
	local arch = self.room.arch -- 6343
	local halfWidth = self.room.cart.bodyW / 2 -- 6344
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6345
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6346
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6347
end -- 6341
function Play.prototype.slideX(self, a, dx) -- 6351
	local nx = a.x + dx -- 6352
	local half = a.w / 2 -- 6353
	local room = self.room -- 6354
	nx = math.max( -- 6355
		room.minX + half, -- 6355
		math.min(room.maxX - half, nx) -- 6355
	) -- 6355
	local i = 0 -- 6356
	do -- 6356
		i = 0 -- 6357
		while i < #self.boxes do -- 6357
			do -- 6357
				local b = self.boxes[i + 1] -- 6358
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6358
					goto __continue1108 -- 6360
				end -- 6360
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6360
					goto __continue1108 -- 6363
				end -- 6363
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6363
					goto __continue1108 -- 6366
				end -- 6366
				if nx + half > b.x0 and nx - half < b.x1 then -- 6366
					if a.x <= b.x0 then -- 6366
						nx = b.x0 - half -- 6370
					elseif a.x >= b.x1 then -- 6370
						nx = b.x1 + half -- 6372
					else -- 6372
						local canEscapeLeft = b.x0 - half >= room.minX -- 6374
						local canEscapeRight = b.x1 + half <= room.maxX -- 6375
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 6376
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6377
						if not movingOut then -- 6377
							nx = a.x -- 6379
						end -- 6379
					end -- 6379
				end -- 6379
			end -- 6379
			::__continue1108:: -- 6379
			i = i + 1 -- 6357
		end -- 6357
	end -- 6357
	local latch = self:cartLatchBounds() -- 6384
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6384
		if a.x <= latch.x then -- 6384
			nx = latch.x - half -- 6389
		elseif a.x >= latch.x + latch.width then -- 6389
			nx = latch.x + latch.width + half -- 6391
		else -- 6391
			local canEscapeLeft = latch.x - half >= room.minX -- 6393
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 6394
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 6395
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6396
			if not movingOut then -- 6396
				nx = a.x -- 6398
			end -- 6398
		end -- 6398
	end -- 6398
	a.x = nx -- 6402
end -- 6351
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6406
	local gMul = 1 -- 6407
	if usePlayerFeel == true then -- 6407
		if self.jumpCutActive and a.vy > 80 then -- 6407
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6411
		end -- 6411
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6411
			gMul = 0.8 -- 6414
		elseif not a.onGround and a.vy < -55 then -- 6414
			gMul = 1.24 -- 6416
		end -- 6416
	end -- 6416
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6419
	if a.vy < -900 then -- 6419
		a.vy = -900 -- 6421
	end -- 6421
	local ny = a.y + a.vy * dt -- 6423
	local half = a.w / 2 -- 6424
	if a.vy <= 0 then -- 6424
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6427
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6428
		local ground = self:groundAt( -- 6429
			a.x, -- 6429
			a.y + 0.5 + reach, -- 6429
			half, -- 6429
			a.depth, -- 6429
			crouchRise -- 6429
		) -- 6429
		if ny <= ground then -- 6429
			ny = ground -- 6431
			a.vy = 0 -- 6432
			a.onGround = true -- 6433
		else -- 6433
			a.onGround = false -- 6435
		end -- 6435
	else -- 6435
		a.onGround = false -- 6438
		local i = 0 -- 6439
		do -- 6439
			i = 0 -- 6440
			while i < #self.boxes do -- 6440
				do -- 6440
					local b = self.boxes[i + 1] -- 6441
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6441
						goto __continue1133 -- 6443
					end -- 6443
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6443
						goto __continue1133 -- 6446
					end -- 6446
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6446
						goto __continue1133 -- 6449
					end -- 6449
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6449
						ny = b.y0 - a.h -- 6452
						a.vy = 0 -- 6453
					end -- 6453
				end -- 6453
				::__continue1133:: -- 6453
				i = i + 1 -- 6440
			end -- 6440
		end -- 6440
	end -- 6440
	a.y = ny -- 6457
end -- 6406
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6461
	if depth == nil then -- 6461
		depth = 0 -- 6461
	end -- 6461
	if crouchRise == nil then -- 6461
		crouchRise = 0 -- 6461
	end -- 6461
	local g = -9999 -- 6462
	local i = 0 -- 6463
	do -- 6463
		i = 0 -- 6464
		while i < #self.floors do -- 6464
			local f = self.floors[i + 1] -- 6465
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6465
				g = f.y1 -- 6468
			end -- 6468
			i = i + 1 -- 6464
		end -- 6464
	end -- 6464
	do -- 6464
		i = 0 -- 6471
		while i < #self.boxes do -- 6471
			do -- 6471
				local b = self.boxes[i + 1] -- 6472
				if b.broken == true or b.hidden == true or b.soft == true then -- 6472
					goto __continue1143 -- 6474
				end -- 6474
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6476
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6476
					g = b.y1 -- 6479
				end -- 6479
			end -- 6479
			::__continue1143:: -- 6479
			i = i + 1 -- 6471
		end -- 6471
	end -- 6471
	return g -- 6482
end -- 6461
function Play.prototype.updateCamera(self, dt) -- 6485
	local p = self.player -- 6486
	local tx = p.x + p.facing * 30 -- 6487
	local ty = p.y + CAM_LOOK_UP -- 6488
	local k = math.min(1, CAM_FOLLOW * dt) -- 6489
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6490
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6491
end -- 6485
function Play.prototype.clampCamera(self, w, h) -- 6495
	local room = self.room -- 6496
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6497
	local spanX = room.maxX - room.minX -- 6498
	if spanX <= halfW * 2 then -- 6498
		self.cam.x = (room.minX + room.maxX) / 2 -- 6500
	else -- 6500
		self.cam.x = math.max( -- 6502
			room.minX + halfW, -- 6502
			math.min(room.maxX - halfW, self.cam.x) -- 6502
		) -- 6502
	end -- 6502
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6505
	local spanY = room.height -- 6506
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6507
	if spanY <= halfH * 2 then -- 6507
		self.cam.y = camY -- 6509
	else -- 6509
		self.cam.y = math.max( -- 6511
			camY, -- 6511
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6511
		) -- 6511
	end -- 6511
end -- 6495
function Play.prototype.flashSet(self, text, t) -- 6515
	self.flash = text -- 6516
	self.flashT = t -- 6517
end -- 6515
function Play.prototype.statusText(self) -- 6521
	local p = self.player -- 6522
	local parts = {} -- 6523
	local who = self.childMode and "小满" or "周戍" -- 6524
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6525
	if self.room.key == "prologue" then -- 6525
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6528
		if self.phase == "prologue-wake" then -- 6528
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6530
		elseif self.phase == "prologue-shadow" then -- 6530
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6532
		elseif self.phase == "prologue-escape" then -- 6532
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6534
		elseif self.phase == "prologue-hide" then -- 6534
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6536
		elseif self.phase == "prologue-wait" then -- 6536
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6538
		elseif self.phase == "prologue-give" then -- 6538
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6540
		else -- 6540
			parts[#parts + 1] = "跟随" -- 6542
		end -- 6542
		if self.paused then -- 6542
			parts[#parts + 1] = "已暂停" -- 6545
		end -- 6545
		return table.concat(parts, " · ") -- 6547
	end -- 6547
	if self.room.key == "street" then -- 6547
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6550
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6551
		if self.paused then -- 6551
			parts[#parts + 1] = "已暂停" -- 6553
		end -- 6553
		return table.concat(parts, " · ") -- 6555
	end -- 6555
	if self.room.key == "gate" then -- 6555
		local ____temp_187 -- 6558
		if self.room.story == nil then -- 6558
			____temp_187 = nil -- 6558
		else -- 6558
			____temp_187 = self.room.story.gate -- 6558
		end -- 6558
		local g = ____temp_187 -- 6558
		if g ~= nil then -- 6558
			parts[#parts + 1] = self:gateLabel() -- 6560
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6561
				0, -- 6562
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6562
			))) .. " 秒" -- 6562
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6563
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6564
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6565
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6566
			if self.gateFailCount > 0 then -- 6566
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6568
			end -- 6568
			if self.flash ~= "" then -- 6568
				parts[#parts + 1] = self.flash -- 6571
			end -- 6571
		end -- 6571
		if self.paused then -- 6571
			parts[#parts + 1] = "已暂停" -- 6575
		end -- 6575
		return table.concat(parts, " · ") -- 6577
	end -- 6577
	if self.room.key == "forest" then -- 6577
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6580
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6581
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6582
		if self.caughtT > 0 then -- 6582
			parts[#parts + 1] = "复位中" -- 6584
		end -- 6584
		if self.paused then -- 6584
			parts[#parts + 1] = "已暂停" -- 6587
		end -- 6587
		return table.concat(parts, " · ") -- 6589
	end -- 6589
	if self.room.key == "tower" then -- 6589
		if self.phase == "tower-wait" then -- 6589
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6593
		elseif self.phase == "tower-knock" then -- 6593
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6595
		elseif self.phase == "tower-enter" then -- 6595
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6597
		elseif self.phase == "tower-desk" then -- 6597
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6599
		elseif self.phase == "tower-given" then -- 6599
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6601
		else -- 6601
			parts[#parts + 1] = "片尾" -- 6603
		end -- 6603
		if self.paused then -- 6603
			parts[#parts + 1] = "已暂停" -- 6606
		end -- 6606
		return table.concat(parts, " · ") -- 6608
	end -- 6608
	if self.room.key == "village" then -- 6608
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6611
		if self.hasBottle then -- 6611
			parts[#parts + 1] = "有瓶" -- 6613
		elseif self.bottleFly ~= nil then -- 6613
			parts[#parts + 1] = "瓶在飞" -- 6615
		else -- 6615
			parts[#parts + 1] = "空手" -- 6617
		end -- 6617
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6619
		if self.scavChase then -- 6619
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6621
		end -- 6621
		if self.passed then -- 6621
			parts[#parts + 1] = "已过通行线" -- 6624
		end -- 6624
		if self.paused then -- 6624
			parts[#parts + 1] = "已暂停" -- 6627
		end -- 6627
		return table.concat(parts, " · ") -- 6629
	end -- 6629
	local isChild = self.childMode -- 6632
	if isChild then -- 6632
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6634
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6635
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6636
	else -- 6636
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6638
		if p.rollT > 0 then -- 6638
			parts[#parts + 1] = "翻滚中" -- 6640
		end -- 6640
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6642
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6643
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6644
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6645
	end -- 6645
	if self.checkpoint >= 0 then -- 6645
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6648
	end -- 6648
	if self.paused then -- 6648
		parts[#parts + 1] = "已暂停" -- 6651
	end -- 6651
	return table.concat(parts, " · ") -- 6653
end -- 6521
function Play.prototype.aliveEnemies(self) -- 6657
	local n = 0 -- 6658
	local i = 0 -- 6659
	do -- 6659
		i = 0 -- 6660
		while i < #self.enemies do -- 6660
			if self.enemies[i + 1].alive then -- 6660
				n = n + 1 -- 6662
			end -- 6662
			i = i + 1 -- 6660
		end -- 6660
	end -- 6660
	return n -- 6665
end -- 6657
function Play.prototype.threatened(self) -- 6670
	do -- 6670
		local i = 0 -- 6671
		while i < #self.enemies do -- 6671
			local e = self.enemies[i + 1] -- 6672
			if e.alive and e.warnT > 0 then -- 6672
				return true -- 6674
			end -- 6674
			i = i + 1 -- 6671
		end -- 6671
	end -- 6671
	return false -- 6677
end -- 6670
function Play.prototype.gateSecondsLeft(self) -- 6680
	local ____temp_188 -- 6681
	if self.room.story == nil then -- 6681
		____temp_188 = nil -- 6681
	else -- 6681
		____temp_188 = self.room.story.gate -- 6681
	end -- 6681
	local g = ____temp_188 -- 6681
	if g == nil then -- 6681
		return 0 -- 6683
	end -- 6683
	return math.max( -- 6685
		0, -- 6685
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6685
	) -- 6685
end -- 6680
function Play.prototype.gateLabel(self) -- 6688
	if self.phase == "gate-idle" then -- 6688
		return "待就位" -- 6690
	end -- 6690
	if self.phase == "gate-hold" then -- 6690
		return "守点中" -- 6693
	end -- 6693
	if self.phase == "gate-send" then -- 6693
		return "送别" -- 6696
	end -- 6696
	if self.phase == "gate-farewell" then -- 6696
		return "嘱咐 " .. tostring(self.phaseTick) -- 6699
	end -- 6699
	if self.phase == "gate-count" then -- 6699
		return "数数 " .. tostring(self.countTick) -- 6702
	end -- 6702
	return "她走" -- 6704
end -- 6688
function Play.prototype.dogLabel(self) -- 6708
	if self.dogState == "ear" then -- 6708
		return "转耳" -- 6710
	end -- 6710
	if self.dogState == "chase" then -- 6710
		return "追" -- 6713
	end -- 6713
	if self.dogState == "sniff" then -- 6713
		return "停" -- 6716
	end -- 6716
	if self.dogState == "back" then -- 6716
		return "回线" -- 6719
	end -- 6719
	return "巡逻" -- 6721
end -- 6708
function Play.prototype.doorXOf(self) -- 6724
	local ____temp_189 -- 6725
	if self.room.story == nil then -- 6725
		____temp_189 = nil -- 6725
	else -- 6725
		____temp_189 = self.room.story.tower -- 6725
	end -- 6725
	local t = ____temp_189 -- 6725
	return t == nil and 0 or t.doorX -- 6726
end -- 6724
function Play.prototype.scavLabel(self) -- 6730
	if self.scavState == "chase" then -- 6730
		return "追" -- 6732
	end -- 6732
	if self.scavState == "turn" then -- 6732
		return "转头" -- 6735
	end -- 6735
	if self.scavState == "walk" then -- 6735
		return "赶来" -- 6738
	end -- 6738
	if self.scavState == "stall" then -- 6738
		return "停住" -- 6741
	end -- 6741
	if self.scavState == "back" then -- 6741
		return "回位" -- 6744
	end -- 6744
	return "巡逻" -- 6746
end -- 6730
function Play.prototype.hintText(self) -- 6750
	if self.paused then -- 6750
		return "Esc 继续 · R 重置" -- 6752
	end -- 6752
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6752
		if self:threatened() then -- 6752
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6758
		end -- 6758
		if self.coverHug then -- 6758
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6761
		end -- 6761
		if self.coverNear then -- 6761
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6764
		end -- 6764
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6766
	end -- 6766
	if self.flash ~= "" then -- 6766
		return self.flash -- 6769
	end -- 6769
	if self.room.key == "prologue" then -- 6769
		if self.phase == "prologue-wake" then -- 6769
			return "父亲在门外唤 · 小满睁眼" -- 6773
		end -- 6773
		if self.phase == "prologue-shadow" then -- 6773
			return "墙上两道人影 · 碗滚到脚边" -- 6776
		end -- 6776
		if self.phase == "prologue-escape" then -- 6776
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6779
		end -- 6779
		if self.phase == "prologue-hide" then -- 6779
			return "柜门合上 · 屏住呼吸" -- 6782
		end -- 6782
		if self.phase == "prologue-wait" then -- 6782
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6785
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6786
		end -- 6786
		if self.phase == "prologue-give" then -- 6786
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6789
		end -- 6789
		return "她跟着你了 · 两人一起走到门口 680" -- 6791
	end -- 6791
	if self.room.key == "street" then -- 6791
		if self:aliveEnemies() > 0 then -- 6791
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6795
		end -- 6795
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6797
	end -- 6797
	if self.room.key == "gate" then -- 6797
		local ____temp_190 -- 6800
		if self.room.story == nil then -- 6800
			____temp_190 = nil -- 6800
		else -- 6800
			____temp_190 = self.room.story.gate -- 6800
		end -- 6800
		local g = ____temp_190 -- 6800
		if g ~= nil then -- 6800
			if self.phase == "gate-idle" then -- 6800
				if self.gateNeedConfirm then -- 6800
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 6804
				end -- 6804
				if self:isGatePartnerReady() then -- 6804
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 6809
				end -- 6809
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 6813
			end -- 6813
			if self.phase == "gate-hold" then -- 6813
				if self.coveredFlash > 0 then -- 6813
					return "掩体挡下了这一枪 · 别露头" -- 6817
				end -- 6817
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6819
			end -- 6819
			if self.phase == "gate-send" then -- 6819
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6822
			end -- 6822
			if self.phase == "gate-farewell" then -- 6822
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6825
			end -- 6825
			if self.phase == "gate-count" then -- 6825
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6825
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6829
				end -- 6829
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6831
			end -- 6831
			return "她自己走 · 向右走出城门" -- 6833
		end -- 6833
	end -- 6833
	if self.room.key == "forest" then -- 6833
		if self.dogState == "chase" then -- 6833
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6838
		end -- 6838
		if self.dogState == "ear" then -- 6838
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6841
		end -- 6841
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6843
	end -- 6843
	if self.room.key == "tower" then -- 6843
		if self.phase == "tower-wait" then -- 6843
			return "走到门前 445 点一次 E 敲两下" -- 6847
		end -- 6847
		if self.phase == "tower-knock" then -- 6847
			return "敲两下 · 等门开" -- 6850
		end -- 6850
		if self.phase == "tower-given" then -- 6850
			return "递交针套和纸条 · 看登记簿最后一行" -- 6853
		end -- 6853
		return "片尾 · 点 E 再玩一次，回到序章" -- 6855
	end -- 6855
	if self.room.key == "village" then -- 6855
		if self.bottleFly ~= nil then -- 6855
			return "等瓶子落地 · 触地才发声" -- 6859
		end -- 6859
		if self.hasBottle then -- 6859
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6862
		end -- 6862
		if self.passed then -- 6862
			return "右侧暗渠口 · 蹲下向后墙走" -- 6865
		end -- 6865
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6867
	end -- 6867
	if self.room.key == "outside" then -- 6867
		if self.focusCart then -- 6867
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6871
		end -- 6871
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6873
	end -- 6873
	if self.escort.state == "frozen" then -- 6873
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6873
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6877
		end -- 6877
		return "小满吓住了 · 走过去，靠近再点 E" -- 6879
	end -- 6879
	if self.escort.state == "calming" then -- 6879
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6882
	end -- 6882
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6884
end -- 6750
__TS__SetDescriptor( -- 6750
	Play.prototype, -- 6750
	"paused", -- 6750
	{ -- 6750
		get = function(self) -- 6750
			return self.isPaused -- 676
		end, -- 676
		set = function(self, value) -- 676
			self.isPaused = value -- 678
			if value then -- 678
				self.jumpBufT = 0 -- 679
			end -- 679
		end -- 679
	}, -- 679
	true -- 679
) -- 679
return ____exports -- 679