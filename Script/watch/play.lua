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
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 35
local TutorialDirector = ____tutorial_stage.TutorialDirector -- 35
function makeActor(room, index) -- 6972
	local sp = room.spawns -- 6973
	if index < 0 or index >= #sp then -- 6973
		return { -- 6975
			x = 0, -- 6975
			y = 0, -- 6975
			depth = 0, -- 6975
			depthSpeed = 0, -- 6975
			vx = 0, -- 6975
			vy = 0, -- 6975
			w = CHILD_W, -- 6975
			h = CHILD_H, -- 6975
			onGround = true, -- 6975
			facing = 1, -- 6975
			crouch = false, -- 6975
			rollT = 0, -- 6975
			covered = false, -- 6975
			alive = false -- 6975
		} -- 6975
	end -- 6975
	local s = sp[index + 1] -- 6977
	local child = s.h < SOLDIER_H -- 6978
	local ground = room.depth -- 6979
	local depth = ground == nil and 0 or math.max( -- 6980
		ground.min, -- 6980
		math.min(ground.max, s.depth or 0) -- 6980
	) -- 6980
	return { -- 6981
		x = s.x, -- 6982
		y = s.y, -- 6982
		depth = depth, -- 6982
		depthSpeed = 0, -- 6982
		vx = 0, -- 6982
		vy = 0, -- 6982
		w = child and CHILD_W or SOLDIER_W, -- 6983
		h = child and CHILD_H or SOLDIER_H, -- 6984
		onGround = true, -- 6985
		facing = 1, -- 6985
		crouch = false, -- 6985
		rollT = 0, -- 6985
		covered = false, -- 6985
		alive = true -- 6985
	} -- 6985
end -- 6985
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6990
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6991
end -- 6990
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6998
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6999
end -- 6998
function rayInterval(origin, direction, min, max) -- 7006
	if direction == 0 then -- 7006
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 7008
	end -- 7008
	local a = (min - origin) / direction -- 7010
	local b = (max - origin) / direction -- 7011
	return { -- 7012
		min = math.min(a, b), -- 7012
		max = math.max(a, b) -- 7012
	} -- 7012
end -- 7012
function hitBox(ray, box) -- 7016
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 7017
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 7018
	local enter = math.max(0, x.min, y.min) -- 7019
	local leave = math.min(99999, x.max, y.max) -- 7020
	if box.depth ~= nil then -- 7020
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 7022
		enter = math.max(enter, depth.min) -- 7023
		leave = math.min(leave, depth.max) -- 7024
	end -- 7024
	return leave >= enter and enter or -1 -- 7026
end -- 7026
____exports.STEP = STEP -- 38
____exports.GRAVITY = 1000 -- 39
____exports.GATE_COUNT_END = 1440 -- 40
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 42
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 44
____exports.TOWER_CONFIRM_TICKS = 480 -- 45
local TOWER_REPLY_TICK = 12 -- 46
local TOWER_NAME_TICK = 60 -- 47
local TOWER_REGISTER_TICKS = 180 -- 48
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 50
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 52
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 56
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 58
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 60
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 62
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 64
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 66
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 68
function ____exports.gateCountAtTick(tick) -- 70
	if tick >= ____exports.GATE_COUNT_END then -- 70
		return 20 -- 71
	end -- 71
	if tick >= 1260 then -- 71
		return 19 -- 72
	end -- 72
	if tick >= 1080 then -- 72
		return 18 -- 73
	end -- 73
	if tick >= 480 then -- 73
		return 11 + math.floor((tick - 480) * 7 / 600) -- 74
	end -- 74
	return 1 + math.floor(math.max(0, tick) / 48) -- 75
end -- 70
____exports.BOTTLE_FLY_TIME = 0.62 -- 85
CHILD_W = 28 -- 160
CHILD_H = 56 -- 161
local CHILD_CROUCH_H = 34 -- 162
local CHILD_SPEED = 160 -- 163
local CHILD_SLOW = 80 -- 164
local CHILD_JUMP = 320 -- 165
SOLDIER_W = 30 -- 168
SOLDIER_H = 88 -- 169
local SOLDIER_SPEED = 264 -- 170
local ROLL_TIME = 0.35 -- 171
local ROLL_SPEED = 280 -- 172
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 174
local LEDGE_RISE = 60 -- 175
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 178
____exports.LOGIC_H = 180 -- 179
____exports.UNITS_PER_PX = 2 -- 180
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 182
local CAM_FOLLOW = 9 -- 183
local CAM_LOOK_UP = 46 -- 184
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 187
--- 握把触发半径。
____exports.CART_REACH = 70 -- 189
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 192
local WARN_TICKS = 36 -- 193
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 195
local CONSUMABLE_CAP = 1 -- 196
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 198
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 200
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 202
local FIRE_COOLDOWN = 150 -- 203
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 205
local ENEMY_RANGE = 760 -- 206
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 208
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 210
local DEPTH_SPEED_RATIO = 0.55 -- 211
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 213
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 214
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 302
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 303
	if zoom < 1 then -- 303
		zoom = 1 -- 305
	end -- 305
	return { -- 307
		zoom = zoom, -- 308
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 309
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 310
	} -- 310
end -- 302
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 333
	if key == "prologue" then -- 333
		return "prologue-wait" -- 337
	end -- 337
	if key == "street" then -- 337
		return "street-run" -- 340
	end -- 340
	if key == "gate" then -- 340
		return "gate-idle" -- 343
	end -- 343
	if key == "gatepath" then -- 343
		return "gatepath-start" -- 346
	end -- 346
	if key == "forest" then -- 346
		return "forest-run" -- 349
	end -- 349
	if key == "tower" then -- 349
		return "tower-wait" -- 352
	end -- 352
	if key == "museum" then -- 352
		return "museum-cabinet" -- 355
	end -- 355
	return "run" -- 357
end -- 333
____exports.Play = __TS__Class() -- 360
local Play = ____exports.Play -- 360
Play.name = "Play" -- 360
function Play.prototype.____constructor(self, room, resume, run) -- 701
	self.enemies = {} -- 365
	self.boxes = {} -- 366
	self.floors = {} -- 367
	self.checkpoint = -1 -- 369
	self.flash = "" -- 371
	self.flashT = 0 -- 372
	self.traceT = 0 -- 375
	self.focusCart = false -- 377
	self.knocks = 0 -- 379
	self.knockT = 0 -- 380
	self.cartAxle = 0 -- 384
	self.cartDocked = false -- 386
	self.gripping = false -- 388
	self.gateOpen = false -- 390
	self.calmConsumed = false -- 392
	self.craftT = 0 -- 394
	self.nextDangerId = 1 -- 396
	self.wantRoom = "" -- 398
	self.carryCartAxle = -1 -- 400
	self.carryCartDocked = false -- 401
	self.checkpointCartAxle = -1 -- 403
	self.hasBottle = false -- 407
	self.bottleLandX = -1 -- 411
	self.bottleLandDepth = 0 -- 412
	self.bottleLandSurface = "brick" -- 413
	self.bottleTargetX = -1 -- 414
	self.bottleTargetY = 0 -- 415
	self.bottleLandT = 0 -- 416
	self.aimHold = 0 -- 418
	self.bottleAimCancelLatch = false -- 420
	self.redCartMemoryT = 0 -- 422
	self.footHintT = 0 -- 424
	self.ditchHinted = false -- 426
	self.forestPath = "" -- 428
	self.waterSeen = false -- 430
	self.scavStallBonus = 0 -- 432
	self.intentGateReunionHold = false -- 434
	self.pendingMuseumIntentTarget = "" -- 436
	self.scavX = 0 -- 438
	self.scavDepth = SCAVENGER_DEPTH -- 439
	self.scavDir = 1 -- 440
	self.scavState = "patrol" -- 441
	self.scavT = 0 -- 442
	self.scavTargetX = 0 -- 443
	self.scavTargetDepth = SCAVENGER_DEPTH -- 444
	self.passed = false -- 446
	self.childMode = false -- 450
	self.phase = "" -- 452
	self.phaseTick = 0 -- 454
	self.gateTick = 0 -- 456
	self.countTick = 0 -- 458
	self.countArmed = false -- 460
	self.countPrevMove = 0 -- 462
	self.caughtT = 0 -- 464
	self.hp = 3 -- 466
	self.maxHp = 3 -- 467
	self.invulnT = 0 -- 473
	self.partnerStuck = 0 -- 475
	self.partnerLaneIdx = 0 -- 477
	self.partnerLaneHold = 0 -- 478
	self.coveredFlash = 0 -- 480
	self.coverHug = false -- 482
	self.coverNear = false -- 484
	self.coverEntity = "" -- 486
	self.coverBlocking = false -- 488
	self.gateNeedConfirm = false -- 490
	self.gateRestartArmed = true -- 492
	self.bottleAimX = -1 -- 494
	self.bottleAimY = 0 -- 495
	self.bottleAimDepth = 0 -- 496
	self.bottleSurfaceY = -1 -- 500
	self.bottleLandY = 0 -- 502
	self.events = {} -- 504
	self.eventSeq = 0 -- 506
	self.dogX = 0 -- 508
	self.dogDepth = DOG_DEPTH -- 509
	self.dogDir = 1 -- 510
	self.dogState = "patrol" -- 511
	self.dogT = 0 -- 512
	self.dogTargetX = 0 -- 513
	self.dogTargetDepth = DOG_DEPTH -- 514
	self.scavSee = 0 -- 516
	self.scavChase = false -- 517
	self.gateSpawned = 0 -- 519
	self.gateFailCount = 0 -- 521
	self.isCampaign = false -- 525
	self.archiveDirty = false -- 533
	self.sessionDirty = false -- 535
	self.restartStory = false -- 537
	self.wellOpen = false -- 539
	self.wellX = 430 -- 541
	self.wellTaken = false -- 543
	self.museumReturn = false -- 545
	self.endingLines = {"", ""} -- 547
	self.towerDoorOpen = false -- 549
	self.towerHanded = false -- 550
	self.deskHold = 0 -- 551
	self.towerEndMustRelease = false -- 553
	self.equippedWeapon = "standard_gun" -- 566
	self.craftBench = { -- 568
		active = false, -- 569
		firstCraftDone = false, -- 570
		justCraftedTimer = 0, -- 571
		inventory = {}, -- 572
		recipes = {}, -- 573
		equippedWeapon = "standard_gun" -- 574
	} -- 574
	self.handledCraftRequests = {} -- 577
	self.benchReach = 48 -- 579
	self.pickups = {} -- 583
	self.rejectedPickupsInReach = {} -- 584
	self.reloadT = 0 -- 586
	self.objectiveDone = false -- 590
	self.hint = "" -- 592
	self.roomStartTick = 0 -- 594
	self.cartHitT = 0 -- 596
	self.cartExposed = false -- 597
	self.storyRoute = "" -- 601
	self.storySettled = false -- 603
	self.hpAtGate = -1 -- 605
	self.maxHpAtGate = -1 -- 606
	self.gatePreviewHp = 0 -- 608
	self.gateCountDoneEmitted = false -- 610
	self.gateBarrierFlashCd = 0 -- 612
	self.handTicks = 0 -- 614
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 616
	self.handArmed = false -- 618
	self.handDone = false -- 620
	self.lineSaid = false -- 621
	self.tied = false -- 623
	self.pathDone = false -- 625
	self.carryOn = false -- 627
	self.escortDone = false -- 629
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 633
	self.escapeRemaining = 0 -- 635
	self.escapeRetryCount = 0 -- 637
	self.introTick = 0 -- 639
	self.reloadOpen = false -- 643
	self.reloadAnswerTicks = 0 -- 645
	self.reloadWorldTicks = 0 -- 647
	self.reloadPath = {RELOAD_START} -- 649
	self.reloadPendingEffect = "" -- 651
	self.reloadTryCount = 0 -- 653
	self.talentModalActive = false -- 656
	self.useEscortDeathSummary = false -- 657
	self.escortFailed = false -- 658
	self.escortFailedTicks = 0 -- 659
	self.escortSummary = nil -- 660
	self.fieldWedgeSeq = 0 -- 668
	self.coyoteT = 0 -- 671
	self.jumpBufT = 0 -- 672
	self.bufferedJumpReleased = false -- 673
	self.playerJumped = false -- 674
	self.jumpCutActive = false -- 675
	self.isPaused = false -- 677
	self.ticks = 0 -- 684
	self.view = {zoom = 1, ox = 0, oy = 0} -- 686
	self.ox = 0 -- 688
	self.aimX = 0 -- 690
	self.aimY = 0 -- 691
	self.viewW = 0 -- 693
	self.viewH = 0 -- 694
	self.ox = room.originX -- 703
	self.room = withOrigin(room) -- 704
	local wr = self.room -- 705
	self.run = run or createRun() -- 706
	self.inventory = self.run.inventory -- 707
	self.archive = self.run.archive -- 708
	local story = self.run.story -- 709
	local savedEq = story.equippedWeapon -- 710
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 710
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 712
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 712
		self.equippedWeapon = savedEq -- 714
	else -- 714
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 716
	end -- 716
	self.isCampaign = wr.campaign ~= nil -- 718
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 719
	self:buildWorld() -- 720
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 723
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 725
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 726
	local soloRoom = wr.key == "museum" -- 728
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 729
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 730
	self.player = makeActor(wr, playerIdx) -- 731
	self.partner = makeActor(wr, partnerIdx) -- 732
	self.phase = phaseOf(wr.key) -- 733
	if soloRoom then -- 733
		if self.run.source == "chapter" then -- 733
			self.phase = "museum-cabinet" -- 737
		else -- 737
			local mp = self.archive.museumPhase -- 740
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 741
		end -- 741
	end -- 741
	if wr.story ~= nil then -- 741
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 748
	end -- 748
	self.dogDepth = DOG_DEPTH -- 750
	self.dogTargetDepth = DOG_DEPTH -- 751
	self.cam.x = self.player.x -- 752
	self.cam.y = self.player.y + CAM_LOOK_UP -- 753
	self.cartAxle = wr.cart.startX -- 754
	self.escort = __TS__New( -- 755
		Escort, -- 755
		safeAnchorX(wr.marks) -- 755
	) -- 755
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 756
	self.scavDepth = SCAVENGER_DEPTH -- 757
	self.scavTargetDepth = SCAVENGER_DEPTH -- 758
	if self.isCampaign then -- 758
		self:setupCampaign() -- 760
	else -- 760
		self:buildEnemies() -- 762
	end -- 762
	if resume ~= nil and resume.checkpoint > 0 then -- 762
		self.checkpoint = resume.checkpoint -- 766
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 766
			self.cartAxle = self.room.cart.endX -- 768
			self.cartDocked = true -- 769
			self.player.x = self.ox + 380 -- 772
			self.player.y = 0 -- 773
			self.player.vy = 0 -- 774
			self.player.onGround = true -- 775
			self.cam.x = self.player.x -- 776
			self.cam.y = self.player.y + CAM_LOOK_UP -- 777
		end -- 777
	end -- 777
	self:restoreStory() -- 780
	if wr.key == "tutorial" then -- 780
		self.tutorialDirector = __TS__New(TutorialDirector) -- 782
		self.tutorialDirector:init(self) -- 783
	end -- 783
end -- 701
function Play.prototype.towerEndReady(self) -- 556
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 557
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 558
end -- 556
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 788
	if self.childMode then -- 788
		self:swapToSoldier(x, partnerX) -- 790
		return -- 791
	end -- 791
	self.player.alive = true -- 793
	self.player.x = self.ox + x -- 794
	self.player.y = 0 -- 795
	self.player.depth = 0 -- 796
	self.player.vx = 0 -- 797
	self.player.vy = 0 -- 798
	self.player.onGround = true -- 799
	self.player.crouch = false -- 800
	self.player.h = SOLDIER_H -- 801
	self.player.facing = 1 -- 802
	self.partner.alive = true -- 803
	self.partner.x = self.ox + partnerX -- 804
	self.partner.y = 0 -- 805
	self.partner.depth = 0 -- 806
	self.partner.vx = 0 -- 807
	self.partner.vy = 0 -- 808
	self.partner.crouch = false -- 809
	self.partner.h = CHILD_H -- 810
	self.cam.x = self.player.x -- 811
end -- 788
function Play.prototype.enterTutorialChildStep(self, x) -- 815
	if not self.childMode then -- 815
		self:swapToChild(x) -- 817
		return -- 818
	end -- 818
	self.player.alive = true -- 820
	self.player.x = self.ox + x -- 821
	self.player.y = 0 -- 822
	self.player.depth = 0 -- 823
	self.player.vx = 0 -- 824
	self.player.vy = 0 -- 825
	self.player.onGround = true -- 826
	self.player.crouch = false -- 827
	self.player.h = CHILD_H -- 828
	self.player.facing = 1 -- 829
	self.cam.x = self.player.x -- 830
end -- 815
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 834
	local ____self_enemies_0 = self.enemies -- 834
	____self_enemies_0[#____self_enemies_0 + 1] = { -- 835
		x = self.ox + x, -- 836
		y = 0, -- 837
		depth = depth, -- 838
		w = 26, -- 839
		h = 84, -- 840
		alive = true, -- 841
		hitT = 0, -- 842
		warnT = 0, -- 843
		fireCd = kind == "gunner" and 45 or 999999, -- 844
		kind = kind -- 845
	} -- 845
end -- 834
function Play.prototype.recipeViews(self) -- 859
	local out = {} -- 860
	local i = 0 -- 861
	do -- 861
		i = 0 -- 862
		while i < #CRAFT_RECIPES do -- 862
			local r = CRAFT_RECIPES[i + 1] -- 863
			local cost = {} -- 864
			if r.cost.wood ~= nil then -- 864
				cost.wood = r.cost.wood -- 866
			end -- 866
			if r.cost.bell ~= nil then -- 866
				cost.bell = r.cost.bell -- 869
			end -- 869
			out[#out + 1] = { -- 871
				id = r.id, -- 872
				name = r.name, -- 873
				desc = r.desc, -- 874
				enhancedEffect = r.enhancedEffect, -- 875
				cost = cost, -- 876
				crafted = self.run.story.craftedWeapon == r.id -- 877
			} -- 877
			i = i + 1 -- 862
		end -- 862
	end -- 862
	if self.archive.artifactOwned then -- 862
		out[#out + 1] = { -- 882
			id = ARTIFACT_WEAPON_ID, -- 883
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 884
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 885
			enhancedEffect = "light", -- 886
			cost = {}, -- 887
			crafted = true -- 888
		} -- 888
	end -- 888
	return out -- 891
end -- 859
function Play.prototype.syncCraftBench(self) -- 895
	local view = self.craftBench -- 896
	local inv = self.run.inventory -- 897
	view.inventory = { -- 898
		wood = inv.wood, -- 898
		bell = inv.bell, -- 898
		scrap = inv.scrap, -- 898
		wedge = inv.wedge, -- 898
		ammo = inv.ammo -- 898
	} -- 898
	view.recipes = self:recipeViews() -- 899
	view.equippedWeapon = self.equippedWeapon -- 900
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 901
	if view.justCraftedTimer > 0 then -- 901
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 903
	end -- 903
end -- 895
function Play.prototype.inCraftBenchReach(self) -- 907
	local x = self.player.x - self.room.minX -- 908
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 909
end -- 907
function Play.prototype.openCraftBench(self) -- 913
	if self.room.key ~= "escort3" or self.craftBench.active then -- 913
		return -- 915
	end -- 915
	self.jumpBufT = 0 -- 917
	self.craftBench.active = true -- 918
	self.carryOn = false -- 919
	self.run.story.carry = false -- 920
	self.player.vx = 0 -- 921
	self.player.vy = 0 -- 922
	self.craftBench.justCraftedTimer = 0 -- 923
	self:syncCraftBench() -- 924
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 925
	self:log("开工台") -- 926
	self:emit( -- 927
		"benchOpen", -- 927
		{ -- 927
			recipes = __TS__ArrayMap( -- 928
				self.craftBench.recipes, -- 928
				function(____, r) return r.id end -- 928
			), -- 928
			inventory = self.craftBench.inventory, -- 929
			carry = self.carryOn -- 930
		} -- 930
	) -- 930
end -- 913
function Play.prototype.closeCraftBench(self) -- 935
	if not self.craftBench.active then -- 935
		return -- 937
	end -- 937
	self.craftBench.active = false -- 939
	self.craftBench.justCraftedTimer = 0 -- 940
	self.carryOn = true -- 941
	self.run.story.carry = true -- 942
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 943
	self:log("离站背起") -- 944
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 945
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 945
		self:triggerDeferredEscort3Draft() -- 947
	end -- 947
end -- 935
function Play.prototype.triggerDeferredEscort3Draft(self) -- 952
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 952
		return false -- 954
	end -- 954
	if self.run.story.talents == nil then -- 954
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 957
	end -- 957
	local st = self.run.story.talents -- 959
	if not st.deferred and st.room == "escort3" then -- 959
		return false -- 961
	end -- 961
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 963
	if self.useEscortDeathSummary and #st.offers > 0 then -- 963
		self.jumpBufT = 0 -- 965
		self.talentModalActive = true -- 966
	end -- 966
	self.sessionDirty = true -- 968
	return #st.offers > 0 -- 969
end -- 952
function Play.prototype.openTalentDraft(self) -- 973
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 973
		self.jumpBufT = 0 -- 975
		self.talentModalActive = true -- 976
	end -- 976
end -- 973
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 984
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 984
		return false -- 986
	end -- 986
	local recipe = findRecipe(recipeId) -- 988
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 988
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 990
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 991
		return false -- 992
	end -- 992
	local missing = missingMaterials(self.run.inventory, recipe) -- 994
	if #missing > 0 then -- 994
		self:flashSet( -- 996
			"缺料 · " .. table.concat(missing, " / "), -- 996
			1.6 -- 996
		) -- 996
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 997
		return false -- 998
	end -- 998
	payMaterials(self.run.inventory, recipe) -- 1000
	self.handledCraftRequests[requestId] = true -- 1001
	self.run.story.craftedWeapon = recipe.id -- 1002
	self.run.story.equippedWeapon = recipe.id -- 1003
	self.equippedWeapon = recipe.id -- 1004
	self.sessionDirty = true -- 1005
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1006
	self.craftBench.firstCraftDone = true -- 1007
	self:syncCraftBench() -- 1008
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1009
	self:log("改制 " .. recipe.id) -- 1010
	self:emit("benchCraft", { -- 1011
		recipeId = recipe.id, -- 1012
		weapon = recipe.id, -- 1013
		effect = recipe.enhancedEffect, -- 1014
		wood = self.run.inventory.wood, -- 1015
		bell = self.run.inventory.bell -- 1016
	}) -- 1016
	return true -- 1018
end -- 984
function Play.prototype.equipWeapon(self, weaponId) -- 1022
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1023
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1023
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1025
		return false -- 1026
	end -- 1026
	self.equippedWeapon = weaponId -- 1028
	self.run.story.equippedWeapon = weaponId -- 1029
	self.sessionDirty = true -- 1030
	self:syncCraftBench() -- 1031
	self:flashSet( -- 1032
		"已装备 " .. weaponNameOf(weaponId), -- 1032
		1 -- 1032
	) -- 1032
	self:emit("benchEquip", {weapon = weaponId}) -- 1033
	return true -- 1034
end -- 1022
function Play.prototype.toggleArtifactWeapon(self) -- 1038
	if not self.archive.artifactOwned or self.childMode then -- 1038
		return false -- 1040
	end -- 1040
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1040
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1043
		return self:equipWeapon(fallback) -- 1044
	end -- 1044
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1046
end -- 1038
function Play.prototype.exportSession(self) -- 1050
	self:syncStory() -- 1051
	local story = self.run.story -- 1052
	local inv = self.run.inventory -- 1053
	local taken = {} -- 1054
	for k in pairs(self.run.taken) do -- 1055
		if self.run.taken[k] == true then -- 1055
			taken[#taken + 1] = k -- 1057
		end -- 1057
	end -- 1057
	local segments = {} -- 1060
	for k in pairs(story.segments) do -- 1061
		if story.segments[k] == true then -- 1061
			segments[#segments + 1] = k -- 1063
		end -- 1063
	end -- 1063
	local props = {} -- 1066
	for k in pairs(self.run.props) do -- 1067
		local st = self.run.props[k] -- 1068
		if st ~= nil then -- 1068
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1070
		end -- 1070
	end -- 1070
	local talentRanks = {} -- 1079
	if story.talents ~= nil then -- 1079
		local ti = 0 -- 1081
		do -- 1081
			ti = 0 -- 1082
			while ti < #ALL_TALENTS do -- 1082
				local tid = ALL_TALENTS[ti + 1] -- 1083
				local rk = story.talents.ranks[tid] or 0 -- 1084
				if rk > 0 then -- 1084
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1086
				end -- 1086
				ti = ti + 1 -- 1082
			end -- 1082
		end -- 1082
	end -- 1082
	local ____temp_8 = self.escortFailed and "escort1" or self.room.key -- 1092
	local ____temp_9 = self.escortFailed and 0 or self.checkpoint -- 1093
	local ____self_run_seed_10 = self.run.seed -- 1094
	local ____story_route_11 = story.route -- 1095
	local ____story_hp_12 = story.hp -- 1096
	local ____story_maxHp_13 = story.maxHp -- 1097
	local ____story_hpAtGate_14 = story.hpAtGate -- 1098
	local ____story_maxHpAtGate_15 = story.maxHpAtGate -- 1099
	local ____story_settled_16 = story.settled -- 1100
	local ____self_phase_17 = self.phase -- 1101
	local ____story_countTick_18 = story.countTick -- 1102
	local ____story_phaseTick_19 = story.phaseTick -- 1103
	local ____story_handTicks_20 = story.handTicks -- 1104
	local ____story_handDone_21 = story.handDone -- 1105
	local ____story_lineSaid_22 = story.lineSaid -- 1106
	local ____story_tied_23 = story.tied -- 1107
	local ____story_carry_24 = story.carry -- 1108
	local ____story_escortDone_25 = story.escortDone -- 1109
	local ____story_craftedWeapon_26 = story.craftedWeapon -- 1110
	local ____self_equippedWeapon_27 = self.equippedWeapon -- 1111
	local ____inv_wood_28 = inv.wood -- 1112
	local ____inv_bell_29 = inv.bell -- 1113
	local ____inv_scrap_30 = inv.scrap -- 1114
	local ____inv_wedge_31 = inv.wedge -- 1115
	local ____inv_ammo_32 = inv.ammo -- 1116
	local ____inv_shield_33 = inv.shield -- 1117
	local ____inv_pass_34 = inv.pass -- 1118
	local ____inv_quickbelt_35 = inv.quickbelt -- 1119
	local ____taken_36 = taken -- 1120
	local ____segments_37 = segments -- 1121
	local ____self_cartAxle_38 = self.cartAxle -- 1122
	local ____self_cartDocked_39 = self.cartDocked -- 1123
	local ____self_run_route_40 = self.run.route -- 1124
	local ____self_run_joined_41 = self.run.joined -- 1125
	local ____self_run_c1Latch_42 = self.run.c1Latch -- 1126
	local ____self_run_c2Latch_43 = self.run.c2Latch -- 1127
	local ____temp_44 = story.talents ~= nil and story.talents.randomState or 0 -- 1128
	local ____temp_45 = story.talents ~= nil and story.talents.room or "" -- 1129
	local ____temp_46 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1130
	local ____talentRanks_47 = talentRanks -- 1131
	local ____temp_48 = story.talents ~= nil and story.talents.attempt or 1 -- 1132
	local ____temp_49 = story.talents ~= nil and story.talents.variant or 0 -- 1133
	local ____temp_1 -- 1134
	if story.talents ~= nil then -- 1134
		____temp_1 = story.talents.deferred -- 1134
	else -- 1134
		____temp_1 = false -- 1134
	end -- 1134
	local ____temp_50 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1135
	local ____temp_51 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1136
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1137
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1138
	local ____props_54 = props -- 1139
	local ____table_escortFailed_2 -- 1140
	if self.escortFailed then -- 1140
		____table_escortFailed_2 = nil -- 1140
	else -- 1140
		____table_escortFailed_2 = self.player.x -- 1140
	end -- 1140
	local ____table_escortFailed_3 -- 1141
	if self.escortFailed then -- 1141
		____table_escortFailed_3 = nil -- 1141
	else -- 1141
		____table_escortFailed_3 = self.player.y -- 1141
	end -- 1141
	local ____table_escortFailed_4 -- 1142
	if self.escortFailed then -- 1142
		____table_escortFailed_4 = nil -- 1142
	else -- 1142
		____table_escortFailed_4 = self.player.depth -- 1142
	end -- 1142
	local ____temp_5 -- 1143
	if self.escortFailed or not self.partner.alive then -- 1143
		____temp_5 = nil -- 1143
	else -- 1143
		____temp_5 = self.partner.x -- 1143
	end -- 1143
	local ____temp_6 -- 1144
	if self.escortFailed or not self.partner.alive then -- 1144
		____temp_6 = nil -- 1144
	else -- 1144
		____temp_6 = self.partner.y -- 1144
	end -- 1144
	local ____temp_7 -- 1145
	if self.escortFailed or not self.partner.alive then -- 1145
		____temp_7 = nil -- 1145
	else -- 1145
		____temp_7 = self.partner.depth -- 1145
	end -- 1145
	return { -- 1090
		roomKey = ____temp_8, -- 1092
		checkpoint = ____temp_9, -- 1093
		seed = ____self_run_seed_10, -- 1094
		route = ____story_route_11, -- 1095
		hp = ____story_hp_12, -- 1096
		maxHp = ____story_maxHp_13, -- 1097
		hpAtGate = ____story_hpAtGate_14, -- 1098
		maxHpAtGate = ____story_maxHpAtGate_15, -- 1099
		settled = ____story_settled_16, -- 1100
		phase = ____self_phase_17, -- 1101
		countTick = ____story_countTick_18, -- 1102
		phaseTick = ____story_phaseTick_19, -- 1103
		handTicks = ____story_handTicks_20, -- 1104
		handDone = ____story_handDone_21, -- 1105
		lineSaid = ____story_lineSaid_22, -- 1106
		tied = ____story_tied_23, -- 1107
		carry = ____story_carry_24, -- 1108
		escortDone = ____story_escortDone_25, -- 1109
		craftedWeapon = ____story_craftedWeapon_26, -- 1110
		equippedWeapon = ____self_equippedWeapon_27, -- 1111
		wood = ____inv_wood_28, -- 1112
		bell = ____inv_bell_29, -- 1113
		scrap = ____inv_scrap_30, -- 1114
		wedge = ____inv_wedge_31, -- 1115
		ammo = ____inv_ammo_32, -- 1116
		shield = ____inv_shield_33, -- 1117
		pass = ____inv_pass_34, -- 1118
		quickbelt = ____inv_quickbelt_35, -- 1119
		taken = ____taken_36, -- 1120
		segments = ____segments_37, -- 1121
		cartAxle = ____self_cartAxle_38, -- 1122
		cartDocked = ____self_cartDocked_39, -- 1123
		campaignRoute = ____self_run_route_40, -- 1124
		joined = ____self_run_joined_41, -- 1125
		c1Latch = ____self_run_c1Latch_42, -- 1126
		c2Latch = ____self_run_c2Latch_43, -- 1127
		talentSeed = ____temp_44, -- 1128
		talentRoom = ____temp_45, -- 1129
		talentOffers = ____temp_46, -- 1130
		talentRanks = ____talentRanks_47, -- 1131
		escortAttempt = ____temp_48, -- 1132
		escortVariant = ____temp_49, -- 1133
		talentDeferred = ____temp_1, -- 1134
		talentVitality = ____temp_50, -- 1135
		talentReload = ____temp_51, -- 1136
		talentGuard = ____temp_52, -- 1137
		talentCraft = ____temp_53, -- 1138
		props = ____props_54, -- 1139
		playerX = ____table_escortFailed_2, -- 1140
		playerY = ____table_escortFailed_3, -- 1141
		playerDepth = ____table_escortFailed_4, -- 1142
		partnerX = ____temp_5, -- 1143
		partnerY = ____temp_6, -- 1144
		partnerDepth = ____temp_7, -- 1145
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1146
		gateTick = self.gateTick, -- 1147
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1148
			self.enemies, -- 1148
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1148
		) or nil, -- 1148
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1150
		gateFailCount = self.gateFailCount, -- 1151
		gateNeedConfirm = self.gateNeedConfirm, -- 1152
		hasBottle = self.hasBottle, -- 1153
		villagePassed = self.passed -- 1154
	} -- 1154
end -- 1050
function Play.prototype.getGatePreviewHp(self) -- 1159
	return self.gatePreviewHp -- 1160
end -- 1159
function Play.prototype.isGatePartnerReady(self) -- 1164
	local ____opt_55 = self.room.story -- 1164
	local g = ____opt_55 and ____opt_55.gate -- 1165
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1166
end -- 1164
function Play.prototype.isNearGateWinchZone(self, a) -- 1170
	if a == nil then -- 1170
		a = self.player -- 1170
	end -- 1170
	local ____opt_57 = self.room.story -- 1170
	local g = ____opt_57 and ____opt_57.gate -- 1171
	return g ~= nil and a.x >= self.ox + 15 and a.x <= g.winchX + 64 and a.y <= 64 -- 1172
end -- 1170
function Play.prototype.isAtGateWinch(self, a) -- 1176
	if a == nil then -- 1176
		a = self.player -- 1176
	end -- 1176
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1177
end -- 1176
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1181
	local half = a.w / 2 -- 1182
	local road = self.room.depth -- 1183
	a.x = math.max( -- 1184
		self.room.minX + half, -- 1184
		math.min(self.room.maxX - half, x) -- 1184
	) -- 1184
	a.y = math.max(0, y) -- 1185
	a.depth = road == nil and 0 or math.max( -- 1186
		road.min, -- 1186
		math.min(road.max, depth) -- 1186
	) -- 1186
	a.vx = 0 -- 1187
	a.vy = 0 -- 1188
	a.depthSpeed = 0 -- 1189
	do -- 1189
		local i = 0 -- 1190
		while i < #self.floors do -- 1190
			local f = self.floors[i + 1] -- 1191
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1191
				a.y = f.y1 -- 1195
				a.onGround = true -- 1196
			end -- 1196
			i = i + 1 -- 1190
		end -- 1190
	end -- 1190
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1190
		local deskL = self.ox + TOWER_DESK.x -- 1202
		local deskR = deskL + TOWER_DESK.w -- 1203
		if a.x + half > deskL and a.x - half < deskR then -- 1203
			a.x = math.max(self.room.minX + half, deskL - half) -- 1205
		end -- 1205
	end -- 1205
	if self.room.key == "village" then -- 1205
		do -- 1205
			local i = 0 -- 1210
			while i < #CULVERT_WALLS do -- 1210
				local w = CULVERT_WALLS[i + 1] -- 1211
				local left = self.ox + w.x -- 1212
				local right = left + w.w -- 1213
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1213
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1216
					break -- 1217
				end -- 1217
				i = i + 1 -- 1210
			end -- 1210
		end -- 1210
	end -- 1210
	local function overlapsSolid(cx, cy, ch, cd) -- 1221
		do -- 1221
			local i = 0 -- 1222
			while i < #self.boxes do -- 1222
				do -- 1222
					local b = self.boxes[i + 1] -- 1223
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1223
						goto __continue98 -- 1225
					end -- 1225
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1225
						goto __continue98 -- 1228
					end -- 1228
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1228
						goto __continue98 -- 1231
					end -- 1231
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1231
						goto __continue98 -- 1234
					end -- 1234
					return b -- 1236
				end -- 1236
				::__continue98:: -- 1236
				i = i + 1 -- 1222
			end -- 1222
		end -- 1222
		return nil -- 1238
	end -- 1221
	local minX = self.room.minX + half -- 1240
	local maxX = self.room.maxX - half -- 1241
	local isChildActor = a.w == CHILD_W -- 1242
	do -- 1242
		local iter = 0 -- 1243
		while iter < 4 do -- 1243
			do -- 1243
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1244
				if b == nil then -- 1244
					break -- 1246
				end -- 1246
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1246
					a.crouch = true -- 1249
					a.h = CHILD_CROUCH_H -- 1250
					goto __continue104 -- 1251
				end -- 1251
				local candidates = {} -- 1253
				local function pushCandidate(cx, cd) -- 1254
					if cx < minX or cx > maxX then -- 1254
						return -- 1255
					end -- 1255
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1255
						return -- 1256
					end -- 1256
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1256
						return -- 1257
					end -- 1257
					candidates[#candidates + 1] = { -- 1258
						x = cx, -- 1258
						depth = cd, -- 1258
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1258
					} -- 1258
				end -- 1254
				pushCandidate(b.x0 - half, a.depth) -- 1260
				pushCandidate(b.x1 + half, a.depth) -- 1261
				if road ~= nil and b.depth ~= nil then -- 1261
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1263
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1264
				end -- 1264
				if #candidates > 0 then -- 1264
					__TS__ArraySort( -- 1267
						candidates, -- 1267
						function(____, u, v) return u.cost - v.cost end -- 1267
					) -- 1267
					a.x = candidates[1].x -- 1268
					a.depth = candidates[1].depth -- 1269
					break -- 1270
				end -- 1270
				local leftX = b.x0 - half -- 1272
				local rightX = b.x1 + half -- 1273
				local canLeft = leftX >= minX -- 1274
				local canRight = rightX <= maxX -- 1275
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1275
					a.x = leftX -- 1277
				elseif canRight then -- 1277
					a.x = rightX -- 1279
				elseif road ~= nil and b.depth ~= nil then -- 1279
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1281
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1282
					if frontD >= road.min then -- 1282
						a.depth = frontD -- 1283
					elseif backD <= road.max then -- 1283
						a.depth = backD -- 1284
					else -- 1284
						break -- 1285
					end -- 1285
				else -- 1285
					break -- 1287
				end -- 1287
			end -- 1287
			::__continue104:: -- 1287
			iter = iter + 1 -- 1243
		end -- 1243
	end -- 1243
	local ground = self:groundAt( -- 1290
		a.x, -- 1290
		a.y + 0.5, -- 1290
		half, -- 1290
		a.depth, -- 1290
		0 -- 1290
	) -- 1290
	if a.y <= ground + 0.5 then -- 1290
		a.y = math.max(0, ground) -- 1292
		a.onGround = true -- 1293
	else -- 1293
		a.onGround = false -- 1295
	end -- 1295
end -- 1181
function Play.prototype.restoreBracedShield(self, hp) -- 1300
	if not self.isCampaign or hp <= 0 then -- 1300
		return -- 1302
	end -- 1302
	local p = self.player -- 1304
	local bx = p.x + p.facing * 26 -- 1305
	self.bracedShield = { -- 1306
		x = bx, -- 1306
		y = p.y, -- 1306
		w = 30, -- 1306
		h = 64, -- 1306
		hp = hp -- 1306
	} -- 1306
	local existing = __TS__ArrayFind( -- 1307
		self.boxes, -- 1307
		function(____, b) return b.id == "braced_shield" end -- 1307
	) -- 1307
	if existing ~= nil then -- 1307
		existing.x0 = bx - 15 -- 1309
		existing.x1 = bx + 15 -- 1310
		existing.y0 = p.y -- 1311
		existing.y1 = p.y + 64 -- 1312
		existing.broken = false -- 1313
		existing.hidden = false -- 1314
	else -- 1314
		local ____self_boxes_59 = self.boxes -- 1314
		____self_boxes_59[#____self_boxes_59 + 1] = { -- 1316
			x0 = bx - 15, -- 1317
			x1 = bx + 15, -- 1317
			y0 = p.y, -- 1318
			y1 = p.y + 64, -- 1318
			depth = {min = -46, max = 46}, -- 1318
			label = "架起的残盾", -- 1318
			id = "braced_shield", -- 1318
			soft = true -- 1319
		} -- 1319
	end -- 1319
end -- 1300
function Play.prototype.protectResumeNpcOverlap(self) -- 1325
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1325
		local s = self.room.scavenger -- 1327
		if math.abs(self.player.x - self.scavX) < 110 then -- 1327
			local dist0 = math.abs(self.player.x - s.x0) -- 1329
			local dist1 = math.abs(self.player.x - s.x1) -- 1330
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1331
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1332
			self.scavDepth = SCAVENGER_DEPTH -- 1333
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1334
			self.scavState = "patrol" -- 1335
			self.scavSee = 0 -- 1336
			self.scavChase = false -- 1337
			self.scavT = 0 -- 1338
		end -- 1338
	end -- 1338
	local ____temp_62 = self.room.key == "forest" -- 1341
	if ____temp_62 then -- 1341
		local ____opt_60 = self.room.story -- 1341
		____temp_62 = (____opt_60 and ____opt_60.dog) ~= nil -- 1341
	end -- 1341
	if ____temp_62 then -- 1341
		local dog = self.room.story.dog -- 1342
		if math.abs(self.player.x - self.dogX) < 140 then -- 1342
			local dist0 = math.abs(self.player.x - dog.x0) -- 1344
			local dist1 = math.abs(self.player.x - dog.x1) -- 1345
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1346
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1347
			self.dogDepth = DOG_DEPTH -- 1348
			self.dogTargetDepth = DOG_DEPTH -- 1349
			self.dogState = "patrol" -- 1350
			self.dogT = 0 -- 1351
		end -- 1351
	end -- 1351
end -- 1325
function Play.prototype.submitFeIntent(self, intent) -- 1360
	local kind = intent == nil and "" or intent.kind -- 1361
	if kind == "gateReunionHold" then -- 1361
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1361
			return false -- 1364
		end -- 1364
		local holding = intent.holding == true -- 1366
		self.intentGateReunionHold = holding -- 1367
		if not holding and self.phase == "gate-wait" then -- 1367
			if self.handTicks > 0 then -- 1367
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1370
			end -- 1370
			self.handTicks = 0 -- 1372
			self.handArmed = true -- 1373
		end -- 1373
		return true -- 1375
	end -- 1375
	if kind == "reloadOpen" then -- 1375
		local camp = self.room.campaign -- 1378
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1378
			return false -- 1380
		end -- 1380
		self:beginReload() -- 1382
		return self.reloadOpen -- 1383
	end -- 1383
	if kind == "reloadPathPreview" then -- 1383
		local path = intent.path -- 1386
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1387
	end -- 1387
	if kind == "reloadTapNode" then -- 1387
		local node = intent.node -- 1390
		if type(node) == "number" then -- 1390
			self:reloadTapNode(node) -- 1392
			return true -- 1393
		end -- 1393
		return false -- 1395
	end -- 1395
	if kind == "reloadPathCommit" then -- 1395
		local path = intent.path -- 1398
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1398
			local list = path -- 1400
			local i = 0 -- 1401
			do -- 1401
				i = 0 -- 1402
				while i < #list do -- 1402
					do -- 1402
						if i == 0 and list[i + 1] == RELOAD_START then -- 1402
							goto __continue146 -- 1404
						end -- 1404
						self:reloadTapNode(list[i + 1]) -- 1406
					end -- 1406
					::__continue146:: -- 1406
					i = i + 1 -- 1402
				end -- 1402
			end -- 1402
			return true -- 1408
		end -- 1408
		return false -- 1410
	end -- 1410
	if kind == "reloadCancel" then -- 1410
		self:closeReloadPuzzle() -- 1413
		return true -- 1414
	end -- 1414
	if kind == "reloadUseAmmo" then -- 1414
		return self:useAmmoPack() -- 1417
	end -- 1417
	if kind == "craftSubmit" then -- 1417
		local recipeId = intent.recipeId -- 1420
		local requestId = intent.requestId -- 1421
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1421
			return self:craftAtBench(recipeId, requestId) -- 1423
		end -- 1423
		return false -- 1425
	end -- 1425
	if kind == "craftEquip" then -- 1425
		local weaponId = intent.weaponId -- 1428
		if type(weaponId) == "string" then -- 1428
			return self:equipWeapon(weaponId) -- 1430
		end -- 1430
		return false -- 1432
	end -- 1432
	if kind == "craftClose" then -- 1432
		self:closeCraftBench() -- 1435
		return true -- 1436
	end -- 1436
	if kind == "chooseTalent" then -- 1436
		local slot = intent.slot -- 1439
		if type(slot) == "number" then -- 1439
			return self:chooseTalent(slot) -- 1441
		end -- 1441
		return false -- 1443
	end -- 1443
	if kind == "wellPick" then -- 1443
		return self:pickWell() -- 1446
	end -- 1446
	if kind == "museumInteract" then -- 1446
		local target = type(intent.target) == "string" and intent.target or "" -- 1449
		if target == "well_pickup" or target == "well" then -- 1449
			return self:pickWell() -- 1451
		end -- 1451
		if self.room.key ~= "museum" then -- 1451
			return false -- 1454
		end -- 1454
		return self:triggerMuseumIntent(target) -- 1456
	end -- 1456
	return false -- 1458
end -- 1360
function Play.prototype.triggerMuseumIntent(self, target) -- 1462
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1463
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1466
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1467
	if self.phase == "museum-cabinet" then -- 1467
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1467
			self.pendingMuseumIntentTarget = "cabinet" -- 1470
			return true -- 1471
		end -- 1471
	end -- 1471
	if self.phase == "museum-hall" then -- 1471
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1471
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1476
			return true -- 1477
		end -- 1477
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1477
			self.pendingMuseumIntentTarget = "hall" -- 1480
			return true -- 1481
		end -- 1481
	end -- 1481
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1481
		self.pendingMuseumIntentTarget = "lamp" -- 1487
		return true -- 1488
	end -- 1488
	if self.phase == "museum-return" then -- 1488
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1488
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1493
			return true -- 1494
		end -- 1494
	end -- 1494
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1494
		self.pendingMuseumIntentTarget = "done" -- 1498
		return true -- 1499
	end -- 1499
	return false -- 1501
end -- 1462
function Play.prototype.captureCheckpoint(self, id) -- 1505
	local inv = self.run.inventory -- 1506
	self.checkpointSnap = { -- 1507
		id = id, -- 1508
		wood = inv.wood, -- 1509
		bell = inv.bell, -- 1510
		scrap = inv.scrap, -- 1511
		wedge = inv.wedge, -- 1512
		ammo = inv.ammo, -- 1513
		shield = inv.shield, -- 1514
		pass = inv.pass, -- 1515
		quickbelt = inv.quickbelt, -- 1516
		crafted = self.run.story.craftedWeapon, -- 1517
		equipped = self.equippedWeapon, -- 1518
		carry = self.carryOn -- 1519
	} -- 1519
	self.run.story.cp = self.checkpointSnap -- 1521
end -- 1505
function Play.prototype.applyCheckpointSnap(self, id) -- 1525
	local snap = self.run.story.cp -- 1526
	if snap == nil or snap.id ~= id then -- 1526
		return false -- 1528
	end -- 1528
	self.checkpointSnap = snap -- 1530
	local inv = self.run.inventory -- 1531
	inv.wood = snap.wood -- 1532
	inv.bell = snap.bell -- 1533
	inv.scrap = snap.scrap -- 1534
	inv.wedge = snap.wedge -- 1535
	inv.ammo = snap.ammo -- 1536
	inv.shield = snap.shield -- 1537
	inv.pass = snap.pass -- 1538
	inv.quickbelt = snap.quickbelt -- 1539
	self.run.story.craftedWeapon = snap.crafted -- 1540
	self.equippedWeapon = snap.equipped -- 1541
	self.run.story.equippedWeapon = snap.equipped -- 1542
	self.carryOn = snap.carry -- 1543
	self.run.story.carry = snap.carry -- 1544
	self.craftBench.active = false -- 1545
	self:syncCraftBench() -- 1546
	return true -- 1547
end -- 1525
function Play.prototype.restoreStory(self) -- 1550
	local story = self.run.story -- 1551
	if story == nil then -- 1551
		return -- 1553
	end -- 1553
	if story.maxHp > 0 then -- 1553
		self.maxHp = story.maxHp -- 1556
		self.hp = math.max( -- 1557
			1, -- 1557
			math.min(story.hp, story.maxHp) -- 1557
		) -- 1557
	end -- 1557
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1557
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1560
	end -- 1560
	self.storyRoute = story.route -- 1562
	self.storySettled = story.settled -- 1563
	self.hpAtGate = story.hpAtGate -- 1564
	self.maxHpAtGate = story.maxHpAtGate -- 1565
	self.handDone = story.handDone -- 1566
	self.lineSaid = story.lineSaid -- 1567
	self.tied = story.handDone -- 1568
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1569
	self.museumReturn = story.museumReturn -- 1570
	story.museumReturn = false -- 1571
	self.escortDone = story.escortDone -- 1572
	self:syncCraftBench() -- 1573
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1573
		self.cartAxle = self.room.cart.endX -- 1575
		self.cartDocked = true -- 1576
	end -- 1576
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1578
	self.waterSeen = story.segments.water_lantern == true -- 1580
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1580
		self:applyCheckpointSnap(self.checkpoint) -- 1583
	end -- 1583
	if self.room.key == "gatepath" and self.carryOn then -- 1583
		self.phase = "gatepath-carry" -- 1587
		self.pathDone = true -- 1588
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1589
	end -- 1589
	if self.room.key == "tower" and story.route == "soldier" then -- 1589
		self.carryOn = false -- 1593
		self.run.story.carry = false -- 1594
		self.player.w = SOLDIER_W -- 1595
		self.player.h = SOLDIER_H -- 1596
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1597
		self.partner = { -- 1598
			x = math.max(self.ox + 408, self.player.x - 24), -- 1599
			y = 0, -- 1600
			depth = 0, -- 1601
			depthSpeed = 0, -- 1602
			vx = 0, -- 1603
			vy = 0, -- 1604
			w = CHILD_W, -- 1605
			h = CHILD_H, -- 1606
			onGround = true, -- 1607
			facing = 1, -- 1608
			crouch = false, -- 1609
			rollT = 0, -- 1610
			covered = false, -- 1611
			alive = true -- 1612
		} -- 1612
	end -- 1612
	if self.room.key == "tower" then -- 1612
		if story.segments.tower_door == true then -- 1612
			self:openTowerDoor() -- 1618
		end -- 1618
		self.towerHanded = story.segments.tower_handover == true -- 1620
		self.deskHold = 0 -- 1621
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1621
			self.phase = story.phase -- 1623
			self.phaseTick = story.phaseTick -- 1624
			if story.phase == "tower-knock" then -- 1624
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1626
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1626
				self:writeTowerNames() -- 1628
			end -- 1628
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1628
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1631
				self.player.y = 0 -- 1632
				if story.route == "soldier" and self.partner.alive then -- 1632
					self.partner.x = self.player.x - 28 -- 1634
					self.partner.y = 0 -- 1635
					self.partner.facing = 1 -- 1636
				end -- 1636
			end -- 1636
		end -- 1636
	end -- 1636
	if self.room.key == "prologue" then -- 1636
		local ph = story.phase -- 1643
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1643
			self.phase = ph -- 1645
			self.phaseTick = story.phaseTick -- 1646
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1647
			self.player.y = 0 -- 1648
			self.player.depth = 0 -- 1649
			self.player.vx = 0 -- 1650
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1652
			self.partner.y = 0 -- 1653
			self.partner.depth = 0 -- 1654
			self.partner.vx = 0 -- 1655
			self.partner.alive = true -- 1656
			if ph == "prologue-follow" then -- 1656
				self.partner.crouch = false -- 1658
				self.partner.h = CHILD_H -- 1659
			else -- 1659
				self.partner.crouch = true -- 1661
				self.partner.h = CHILD_CROUCH_H -- 1662
			end -- 1662
			self.cam.x = self.player.x -- 1664
		end -- 1664
		return -- 1666
	end -- 1666
	if self.room.key ~= "gate" then -- 1666
		return -- 1669
	end -- 1669
	local ____temp_63 -- 1671
	if self.room.story == nil then -- 1671
		____temp_63 = nil -- 1671
	else -- 1671
		____temp_63 = self.room.story.gate -- 1671
	end -- 1671
	local g = ____temp_63 -- 1671
	if g == nil then -- 1671
		return -- 1673
	end -- 1673
	if story.phase == "gate-send" then -- 1673
		self.phase = "gate-send" -- 1677
		self.gateTick = g.holdTicks -- 1678
		self.gateSpawned = #GATE_WAVE_MARKS -- 1679
		self.enemies = {} -- 1680
		self.player.x = self.ox + g.doorX - 40 -- 1681
		self.player.y = 0 -- 1682
		self.player.depth = 0 -- 1683
		self.player.vx = 0 -- 1684
		self.player.vy = 0 -- 1685
		self.player.onGround = true -- 1686
		self.partner.x = self.ox + g.waitX -- 1687
		self.partner.y = 0 -- 1688
		self.partner.depth = 0 -- 1689
		self.partner.alive = true -- 1690
		self.cam.x = self.player.x -- 1691
		self.handTicks = 0 -- 1692
		self.handArmed = false -- 1693
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1694
		return -- 1695
	end -- 1695
	if not story.settled then -- 1695
		return -- 1698
	end -- 1698
	self.gateTick = g.holdTicks -- 1701
	self.gateSpawned = #GATE_WAVE_MARKS -- 1702
	self.enemies = {} -- 1703
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1703
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1705
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1706
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1707
		self:swapToChild(g.doorX + 30) -- 1708
		self.countPrevMove = 0 -- 1709
		self.countArmed = false -- 1710
		return -- 1711
	end -- 1711
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1711
		self.phase = story.phase -- 1714
		self.countTick = ____exports.GATE_COUNT_END -- 1715
		self.gateCountDoneEmitted = true -- 1716
		self.phaseTick = story.phaseTick -- 1717
		self:swapToChild(g.doorX + 30) -- 1718
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1719
			0, -- 1719
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1719
		) -- 1719
		self.handArmed = false -- 1720
	end -- 1720
end -- 1550
function Play.prototype.buildWorld(self) -- 1725
	local room = self.room -- 1726
	self.boxes = {} -- 1727
	self.floors = {} -- 1728
	local i = 0 -- 1729
	do -- 1729
		i = 0 -- 1730
		while i < #room.floors do -- 1730
			local f = room.floors[i + 1] -- 1731
			local ____self_floors_69 = self.floors -- 1732
			local ____f_x0_65 = f.x0 -- 1733
			local ____f_x1_66 = f.x1 -- 1733
			local ____f_y_67 = f.y -- 1733
			local ____f_y_68 = f.y -- 1733
			local ____temp_64 -- 1734
			if room.depth == nil then -- 1734
				____temp_64 = nil -- 1734
			else -- 1734
				____temp_64 = f.depth -- 1734
			end -- 1734
			____self_floors_69[#____self_floors_69 + 1] = { -- 1732
				x0 = ____f_x0_65, -- 1733
				x1 = ____f_x1_66, -- 1733
				y0 = ____f_y_67, -- 1733
				y1 = ____f_y_68, -- 1733
				depth = ____temp_64 -- 1734
			} -- 1734
			i = i + 1 -- 1730
		end -- 1730
	end -- 1730
	do -- 1730
		i = 0 -- 1737
		while i < #room.solids do -- 1737
			local s = room.solids[i + 1] -- 1738
			if not s.decorative then -- 1738
				local ____self_boxes_81 = self.boxes -- 1744
				local ____s_x_72 = s.x -- 1745
				local ____temp_73 = s.x + s.w -- 1745
				local ____s_y_74 = s.y -- 1745
				local ____temp_75 = s.y + s.h -- 1745
				local ____temp_70 -- 1746
				if room.depth == nil then -- 1746
					____temp_70 = nil -- 1746
				else -- 1746
					____temp_70 = s.depth -- 1746
				end -- 1746
				local ____temp_76 = s.passable == true -- 1747
				local ____s_label_77 = s.label -- 1747
				local ____s_id_78 = s.id -- 1748
				local ____temp_79 = s.soft == true -- 1748
				local ____temp_80 = s.hidden == true -- 1748
				local ____temp_71 -- 1749
				if s.breakable == nil then -- 1749
					____temp_71 = nil -- 1749
				else -- 1749
					____temp_71 = __TS__ObjectAssign({}, s.breakable) -- 1749
				end -- 1749
				____self_boxes_81[#____self_boxes_81 + 1] = { -- 1744
					x0 = ____s_x_72, -- 1745
					x1 = ____temp_73, -- 1745
					y0 = ____s_y_74, -- 1745
					y1 = ____temp_75, -- 1745
					depth = ____temp_70, -- 1746
					passable = ____temp_76, -- 1747
					label = ____s_label_77, -- 1747
					id = ____s_id_78, -- 1748
					soft = ____temp_79, -- 1748
					hidden = ____temp_80, -- 1748
					breakable = ____temp_71, -- 1749
					interact = s.interact -- 1750
				} -- 1750
			end -- 1750
			i = i + 1 -- 1737
		end -- 1737
	end -- 1737
	local arch = room.arch -- 1754
	if arch.h > 0 then -- 1754
		local bottom = arch.y + arch.h -- 1756
		local ____self_boxes_86 = self.boxes -- 1757
		local ____arch_x0_83 = arch.x0 -- 1758
		local ____arch_x1_84 = arch.x1 -- 1758
		local ____temp_85 = bottom + (arch.thickness or 1) -- 1758
		local ____temp_82 -- 1759
		if room.depth == nil then -- 1759
			____temp_82 = nil -- 1759
		else -- 1759
			____temp_82 = arch.depth or room.depth -- 1759
		end -- 1759
		____self_boxes_86[#____self_boxes_86 + 1] = { -- 1757
			x0 = ____arch_x0_83, -- 1758
			x1 = ____arch_x1_84, -- 1758
			y0 = bottom, -- 1758
			y1 = ____temp_85, -- 1758
			depth = ____temp_82, -- 1759
			label = arch.label -- 1760
		} -- 1760
	end -- 1760
	do -- 1760
		i = 0 -- 1763
		while i < #room.stairs do -- 1763
			local st = room.stairs[i + 1] -- 1764
			local n = st.steps + 1 -- 1765
			local stepW = (st.x1 - st.x0) / n -- 1766
			local k = 0 -- 1767
			do -- 1767
				k = 0 -- 1768
				while k < n do -- 1768
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1769
					local x0 = st.x0 + stepW * k -- 1770
					local ____self_boxes_90 = self.boxes -- 1773
					local ____temp_88 = x0 + stepW -- 1774
					local ____temp_89 = -8 -- 1774
					local ____temp_87 -- 1775
					if room.depth == nil then -- 1775
						____temp_87 = nil -- 1775
					else -- 1775
						____temp_87 = st.depth -- 1775
					end -- 1775
					____self_boxes_90[#____self_boxes_90 + 1] = { -- 1773
						x0 = x0, -- 1774
						x1 = ____temp_88, -- 1774
						y0 = ____temp_89, -- 1774
						y1 = y, -- 1774
						depth = ____temp_87, -- 1775
						passable = true, -- 1776
						crouchStep = st.crouchStep -- 1776
					} -- 1776
					k = k + 1 -- 1768
				end -- 1768
			end -- 1768
			i = i + 1 -- 1763
		end -- 1763
	end -- 1763
end -- 1725
function Play.prototype.setupCampaign(self) -- 1786
	local wr = self.room -- 1787
	local c = wr.campaign -- 1788
	if c == nil then -- 1788
		return -- 1790
	end -- 1790
	self.roomStartTick = self.run.ticks -- 1792
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1793
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1793
		self.run.joined = true -- 1797
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1797
		local ____self_run_95 = self.run -- 1800
		local ____temp_94 -- 1800
		if wr.key == "s2-drygoods" then -- 1800
			local ____temp_93 = self.run.route ~= "drygoods" -- 1801
			if not ____temp_93 then -- 1801
				local ____opt_91 = self.run.props.s2_board -- 1801
				____temp_93 = (____opt_91 and ____opt_91.broken) == true -- 1801
			end -- 1801
			____temp_94 = ____temp_93 -- 1801
		else -- 1801
			____temp_94 = wr.key == "c1-yard" and self.run.c1Latch -- 1802
		end -- 1802
		____self_run_95.joined = ____temp_94 -- 1800
	end -- 1800
	local x = wr.minX + 60 -- 1804
	local y = 0 -- 1805
	local depth = 0 -- 1806
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1806
		x = wr.minX + 210 -- 1808
		depth = -32 -- 1809
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1809
		x = wr.minX + 40 -- 1811
		y = 32 -- 1812
		depth = 32 -- 1813
	end -- 1813
	self.player = { -- 1815
		x = x, -- 1816
		y = y, -- 1816
		depth = depth, -- 1816
		depthSpeed = 0, -- 1816
		vx = 0, -- 1816
		vy = 0, -- 1816
		w = SOLDIER_W, -- 1817
		h = SOLDIER_H, -- 1817
		onGround = y <= 0, -- 1817
		facing = 1, -- 1817
		crouch = false, -- 1817
		rollT = 0, -- 1817
		covered = false, -- 1817
		alive = true -- 1817
	} -- 1817
	self.coyoteT = 0 -- 1819
	self.jumpBufT = 0 -- 1820
	self.playerJumped = false -- 1821
	self.jumpCutActive = false -- 1822
	self.partner = { -- 1823
		x = x + 60, -- 1824
		y = y, -- 1824
		depth = depth, -- 1824
		depthSpeed = 0, -- 1824
		vx = 0, -- 1824
		vy = 0, -- 1824
		w = CHILD_W, -- 1825
		h = CHILD_H, -- 1825
		onGround = y <= 0, -- 1825
		facing = 1, -- 1825
		crouch = false, -- 1825
		rollT = 0, -- 1825
		covered = false, -- 1825
		alive = true -- 1825
	} -- 1825
	self.cam.x = x -- 1827
	self.cam.y = y + CAM_LOOK_UP -- 1828
	self.phase = "run" -- 1829
	self.hp = self.maxHp -- 1830
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1830
		if self.run.story.talents == nil then -- 1830
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1833
		end -- 1833
		local st = self.run.story.talents -- 1835
		local variants = ESCORT_VARIANTS[wr.key] -- 1836
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1836
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1838
		else -- 1838
			st.variant = 0 -- 1840
		end -- 1840
		if wr.key == "escort3" then -- 1840
			if st.room ~= "escort3" then -- 1840
				st.room = "escort3" -- 1846
				st.deferred = true -- 1847
				st.offers = {} -- 1848
			end -- 1848
		else -- 1848
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1851
		end -- 1851
	end -- 1851
	self:buildEnemies() -- 1854
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1855
	local i = 0 -- 1856
	do -- 1856
		i = 0 -- 1857
		while i < #self.boxes do -- 1857
			do -- 1857
				local b = self.boxes[i + 1] -- 1858
				if b.id == nil then -- 1858
					goto __continue224 -- 1860
				end -- 1860
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1860
					b.broken = true -- 1864
					goto __continue224 -- 1865
				end -- 1865
				local st = self.run.props[b.id] -- 1867
				if st ~= nil then -- 1867
					b.broken = st.broken -- 1869
					local ____temp_96 -- 1870
					if b.breakable == nil then -- 1870
						____temp_96 = nil -- 1870
					else -- 1870
						____temp_96 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1870
					end -- 1870
					b.breakable = ____temp_96 -- 1870
					b.hidden = b.hidden == true and st.revealed ~= true -- 1871
					if b.hidden then -- 1871
						b.broken = true -- 1873
					end -- 1873
				elseif b.hidden == true then -- 1873
					b.broken = true -- 1877
				end -- 1877
			end -- 1877
			::__continue224:: -- 1877
			i = i + 1 -- 1857
		end -- 1857
	end -- 1857
	if wr.cart.bodyW > 0 then -- 1857
		self.cartAxle = wr.cart.startX -- 1881
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1881
			self.cartAxle = wr.cart.endX -- 1883
			self.cartDocked = true -- 1884
		end -- 1884
	end -- 1884
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1887
end -- 1786
function Play.prototype.log(self, line) -- 1890
	local ____self_run_log_97 = self.run.log -- 1890
	____self_run_log_97[#____self_run_log_97 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1891
	if #self.run.log > 120 then -- 1891
		table.remove(self.run.log, 1) -- 1893
	end -- 1893
end -- 1890
function Play.prototype.buildEnemies(self) -- 1897
	self.enemies = {} -- 1898
	if self.isCampaign then -- 1898
		local variants = ESCORT_VARIANTS[self.room.key] -- 1900
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1901
		local ____useVariant_101 -- 1906
		if useVariant then -- 1906
			local ____temp_100 = #variants - 1 -- 1907
			local ____opt_98 = self.run.story.talents -- 1907
			____useVariant_101 = math.max( -- 1907
				0, -- 1907
				math.min(____temp_100, ____opt_98 and ____opt_98.variant or 0) -- 1907
			) -- 1907
		else -- 1907
			____useVariant_101 = 0 -- 1908
		end -- 1908
		local vIdx = ____useVariant_101 -- 1906
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1909
		local i = 0 -- 1910
		do -- 1910
			i = 0 -- 1911
			while i < #spawnList do -- 1911
				local sp = spawnList[i + 1] -- 1912
				local kind = sp.kind or "gunner" -- 1913
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1914
				local sx = useVariant and self.ox + sp.x or sp.x -- 1915
				local ____self_enemies_102 = self.enemies -- 1915
				____self_enemies_102[#____self_enemies_102 + 1] = { -- 1916
					x = sx, -- 1917
					y = sp.y, -- 1917
					depth = sp.depth, -- 1917
					w = 26, -- 1917
					h = sp.h, -- 1917
					alive = true, -- 1917
					hitT = 0, -- 1917
					warnT = 0, -- 1917
					fireCd = 40, -- 1917
					kind = kind, -- 1918
					shieldHp = hp, -- 1918
					shieldHpMax = hp, -- 1918
					drop = sp.drop or "none", -- 1918
					homeX = sx, -- 1919
					swingT = 0, -- 1919
					awake = false, -- 1919
					squad = i -- 1919
				} -- 1919
				i = i + 1 -- 1911
			end -- 1911
		end -- 1911
		return -- 1922
	end -- 1922
	if self.room.key == "checkpoint" then -- 1922
		local ____self_enemies_103 = self.enemies -- 1922
		____self_enemies_103[#____self_enemies_103 + 1] = { -- 1925
			x = self.ox + 430, -- 1925
			y = 0, -- 1925
			w = 26, -- 1925
			h = 84, -- 1925
			alive = true, -- 1925
			hitT = 0, -- 1925
			warnT = 0, -- 1925
			fireCd = 0 -- 1925
		} -- 1925
		local ____self_enemies_104 = self.enemies -- 1925
		____self_enemies_104[#____self_enemies_104 + 1] = { -- 1926
			x = self.ox + 505, -- 1926
			y = 0, -- 1926
			w = 26, -- 1926
			h = 84, -- 1926
			alive = true, -- 1926
			hitT = 0, -- 1926
			warnT = 0, -- 1926
			fireCd = 0 -- 1926
		} -- 1926
		return -- 1927
	end -- 1927
	if self.room.key == "street" then -- 1927
		local ____self_enemies_105 = self.enemies -- 1927
		____self_enemies_105[#____self_enemies_105 + 1] = { -- 1931
			x = self.ox + 340, -- 1931
			y = 0, -- 1931
			w = 26, -- 1931
			h = 84, -- 1931
			alive = true, -- 1931
			hitT = 0, -- 1931
			warnT = 0, -- 1931
			fireCd = 0 -- 1931
		} -- 1931
		local ____self_enemies_106 = self.enemies -- 1931
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 1932
			x = self.ox + 560, -- 1932
			y = 0, -- 1932
			w = 26, -- 1932
			h = 84, -- 1932
			alive = true, -- 1932
			hitT = 0, -- 1932
			warnT = 0, -- 1932
			fireCd = 0 -- 1932
		} -- 1932
	end -- 1932
end -- 1897
function Play.prototype.emit(self, name, data) -- 1938
	local ____self_events_107 = self.events -- 1938
	____self_events_107[#____self_events_107 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1939
	self.eventSeq = self.eventSeq + 1 -- 1940
	if #self.events > 256 then -- 1940
		table.remove(self.events, 1) -- 1942
	end -- 1942
end -- 1938
function Play.prototype.drainEvents(self) -- 1950
	local out = self.events -- 1951
	self.events = {} -- 1952
	return out -- 1953
end -- 1950
function Play.prototype.adoptEvents(self, events) -- 1962
	if #events == 0 then -- 1962
		return -- 1964
	end -- 1964
	local keep = {} -- 1966
	local i = 0 -- 1967
	do -- 1967
		i = 0 -- 1968
		while i < #events do -- 1968
			do -- 1968
				local e = events[i + 1] -- 1969
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1969
					goto __continue246 -- 1971
				end -- 1971
				keep[#keep + 1] = e -- 1973
			end -- 1973
			::__continue246:: -- 1973
			i = i + 1 -- 1968
		end -- 1968
	end -- 1968
	if #keep == 0 then -- 1968
		return -- 1976
	end -- 1976
	self.events = __TS__ArrayConcat(keep, self.events) -- 1978
	do -- 1978
		i = 0 -- 1979
		while i < #self.events do -- 1979
			self.events[i + 1].seq = i -- 1980
			i = i + 1 -- 1979
		end -- 1979
	end -- 1979
	self.eventSeq = #self.events -- 1982
end -- 1962
function Play.prototype.talentRank(self, talent) -- 1985
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1985
		return self.run.story.talents.ranks[talent] or 0 -- 1987
	end -- 1987
	return 0 -- 1989
end -- 1985
function Play.prototype.reloadNeedTicks(self) -- 1993
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1994
end -- 1993
function Play.prototype.getStoryTalentOffers(self) -- 1998
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1998
		return {} -- 2000
	end -- 2000
	local st = self.run.story.talents -- 2002
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2003
end -- 1998
function Play.prototype.getStoryTalentRanks(self) -- 2007
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2007
		return nil -- 2009
	end -- 2009
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2011
end -- 2007
function Play.prototype.getEscortAttempt(self) -- 2015
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2016
end -- 2015
function Play.prototype.chooseTalent(self, slot) -- 2019
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2019
		return false -- 2021
	end -- 2021
	local st = self.run.story.talents -- 2023
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2024
	if st == nil or talent == nil then -- 2024
		return false -- 2026
	end -- 2026
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2028
	st.offers = {} -- 2029
	self.talentModalActive = false -- 2030
	local extraMsg = "" -- 2031
	if talent == "vitality" then -- 2031
		self.maxHp = self.maxHp + 1 -- 2033
		self.hp = self.hp + 1 -- 2034
		self.run.story.maxHp = self.maxHp -- 2035
		self.run.story.hp = self.hp -- 2036
	elseif talent == "salvage" then -- 2036
		local inv = self.run.inventory -- 2038
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2038
			inv.wood = inv.wood + 1 -- 2040
			extraMsg = " · 得木纹筹×1" -- 2041
		else -- 2041
			inv.bell = inv.bell + 1 -- 2043
			extraMsg = " · 得铃纹筹×1" -- 2044
		end -- 2044
		self:syncCraftBench() -- 2046
	end -- 2046
	self.sessionDirty = true -- 2048
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2049
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2050
	return true -- 2051
end -- 2019
function Play.prototype.beginReload(self) -- 2058
	self.reloadT = self:reloadTicks() -- 2059
	local camp = self.room.campaign -- 2060
	if camp ~= nil and camp.reloadPuzzle == true then -- 2060
		self:openReloadPuzzle() -- 2062
	end -- 2062
end -- 2058
function Play.prototype.openReloadPuzzle(self) -- 2067
	self.jumpBufT = 0 -- 2068
	self.reloadOpen = true -- 2069
	self.reloadAnswerTicks = 0 -- 2070
	self.reloadWorldTicks = 0 -- 2071
	self.reloadPath = {RELOAD_START} -- 2072
	self.reloadPendingEffect = "" -- 2073
	self.reloadTryCount = self.reloadTryCount + 1 -- 2074
	self:emit( -- 2075
		"reloadOpen", -- 2075
		{ -- 2075
			tryCount = self.reloadTryCount, -- 2075
			needTicks = self:reloadNeedTicks() -- 2075
		} -- 2075
	) -- 2075
end -- 2067
function Play.prototype.closeReloadPuzzle(self) -- 2079
	self.reloadOpen = false -- 2080
	self.reloadAnswerTicks = 0 -- 2081
	self.reloadWorldTicks = 0 -- 2082
	self.reloadPath = {RELOAD_START} -- 2083
	self.reloadPendingEffect = "" -- 2084
end -- 2079
function Play.prototype.reloadTapNode(self, node) -- 2091
	if not self.reloadOpen then -- 2091
		return -- 2093
	end -- 2093
	local path = self.reloadPath -- 2095
	local last = path[#path] -- 2096
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2096
		self.reloadPath = {RELOAD_START} -- 2098
		self:emit("reloadInvalid", {node = node, at = last}) -- 2099
		return -- 2100
	end -- 2100
	path[#path + 1] = node -- 2102
	if node ~= RELOAD_TARGET then -- 2102
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2104
		return -- 2105
	end -- 2105
	if not reloadPathValid(path) then -- 2105
		self.reloadPath = {RELOAD_START} -- 2108
		self:emit("reloadInvalid", {node = node, at = last}) -- 2109
		return -- 2110
	end -- 2110
	self.reloadPendingEffect = reloadEffectOf(path) -- 2112
	self.reloadOpen = false -- 2113
	self.reloadT = 0 -- 2114
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2115
	self:flashSet( -- 2118
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2118
		1.4 -- 2118
	) -- 2118
end -- 2091
function Play.prototype.consumeReloadEffect(self) -- 2122
	local e = self.reloadPendingEffect -- 2123
	if e ~= "" then -- 2123
		self.reloadPendingEffect = "" -- 2125
	end -- 2125
	return e -- 2127
end -- 2122
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2134
	if count == nil then -- 2134
		count = 1 -- 2134
	end -- 2134
	if delayTicks == nil then -- 2134
		delayTicks = 60 -- 2134
	end -- 2134
	local best = -1 -- 2135
	local bestD = 1000000000 -- 2136
	local i = 0 -- 2137
	local woken = {} -- 2138
	local n = 0 -- 2139
	while n < count do -- 2139
		best = -1 -- 2141
		bestD = 1000000000 -- 2142
		do -- 2142
			i = 0 -- 2143
			while i < #self.enemies do -- 2143
				do -- 2143
					if woken[i] == true then -- 2143
						goto __continue280 -- 2145
					end -- 2145
					local e = self.enemies[i + 1] -- 2147
					if not e.alive then -- 2147
						goto __continue280 -- 2149
					end -- 2149
					local d = math.abs(e.x - from.x) -- 2151
					if d < bestD then -- 2151
						bestD = d -- 2153
						best = i -- 2154
					end -- 2154
				end -- 2154
				::__continue280:: -- 2154
				i = i + 1 -- 2143
			end -- 2143
		end -- 2143
		if best < 0 then -- 2143
			break -- 2158
		end -- 2158
		woken[best] = true -- 2160
		local e = self.enemies[best + 1] -- 2161
		e.awake = true -- 2162
		e.warnT = 0 -- 2163
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2164
		n = n + 1 -- 2165
	end -- 2165
	if n == 0 then -- 2165
		return -- 2168
	end -- 2168
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2170
end -- 2134
function Play.prototype.reloadTicks(self) -- 2173
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2174
end -- 2173
function Play.prototype.update(self, dt, input) -- 2177
	self:syncCraftBench() -- 2178
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2178
		self:closeCraftBench() -- 2180
		return -- 2181
	end -- 2181
	if input.pause.pressed then -- 2181
		self.paused = not self.paused -- 2184
	end -- 2184
	if self.flashT > 0 then -- 2184
		self.flashT = self.flashT - dt -- 2187
		if self.flashT <= 0 then -- 2187
			self.flash = "" -- 2189
		end -- 2189
	end -- 2189
	if self.traceT > 0 then -- 2189
		self.traceT = self.traceT - dt -- 2193
		if self.traceT <= 0 then -- 2193
			self.trace = nil -- 2195
		end -- 2195
	end -- 2195
	if self.paused then -- 2195
		self:updateCamera(dt) -- 2199
		return -- 2200
	end -- 2200
	if self.escortFailed then -- 2200
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2204
		self:updateCamera(dt) -- 2205
		return -- 2206
	end -- 2206
	if self.craftBench.active then -- 2206
		self:updateCamera(dt) -- 2211
		return -- 2212
	end -- 2212
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2212
		self:updateCamera(dt) -- 2216
		return -- 2217
	end -- 2217
	if self.reloadOpen then -- 2217
		local needTicks = self:reloadNeedTicks() -- 2223
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2224
		if self.reloadAnswerTicks > needTicks then -- 2224
			self.reloadOpen = false -- 2226
			self.reloadPendingEffect = "" -- 2227
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2228
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2229
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2229
			self:updateCamera(dt) -- 2231
			return -- 2232
		else -- 2232
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2234
		end -- 2234
	end -- 2234
	self.ticks = self.ticks + 1 -- 2238
	if self.invulnT > 0 then -- 2238
		self.invulnT = self.invulnT - 1 -- 2242
	end -- 2242
	if self.isCampaign then -- 2242
		local ____self_run_108, ____ticks_109 = self.run, "ticks" -- 2242
		____self_run_108[____ticks_109] = ____self_run_108[____ticks_109] + 1 -- 2245
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2246
	end -- 2246
	local p = self.player -- 2248
	self:stepPlayer(p, dt, input) -- 2249
	self:refreshCover(p, input) -- 2251
	if self.carryOn then -- 2251
		self:carryPose() -- 2253
	end -- 2253
	if self.isCampaign then -- 2253
		self:stepCampaign(dt, input) -- 2256
		if not self.carryOn then -- 2256
			self:stepCampaignPartner(dt) -- 2258
		end -- 2258
	end -- 2258
	self:stepEnemies(dt, input) -- 2263
	if not self.isCampaign then -- 2263
		self:stepStory(dt, input) -- 2265
		self:stepEscort(dt, input) -- 2266
		self:stepVillage(dt, input) -- 2267
		self:stepChase(dt, input) -- 2268
		self:stepInteract(dt, input) -- 2269
	end -- 2269
	self:updateGate() -- 2271
	if self.tutorialDirector ~= nil then -- 2271
		self.tutorialDirector:update(self, dt) -- 2273
	end -- 2273
	self:updateCamera(dt) -- 2275
	self:syncStory() -- 2277
end -- 2177
function Play.prototype.isEnemyLineClear(self, index) -- 2281
	local e = self.enemies[index + 1] -- 2282
	if e == nil or not e.alive then -- 2282
		return false -- 2284
	end -- 2284
	if self.reloadPendingEffect == "light" then -- 2284
		return true -- 2287
	end -- 2287
	local a = self.player -- 2289
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2290
	local muzzleY = a.y + a.h * 0.72 -- 2291
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2292
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2293
	local tx = e.x -- 2294
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2295
	local targetDepth = e.depth or 0 -- 2296
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2297
	local dx = tx - ox -- 2298
	local dy = ty - oy -- 2299
	local dist = math.sqrt(dx * dx + dy * dy) -- 2300
	if dist < 1 then -- 2300
		return true -- 2302
	end -- 2302
	local ndx = dx / dist -- 2304
	local ndy = dy / dist -- 2305
	local dDepth = (targetDepth - a.depth) / dist -- 2306
	local solid = self:raycastSolid({ -- 2307
		x = ox, -- 2308
		y = muzzleY, -- 2309
		dx = ndx, -- 2310
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2311
		depth = a.depth, -- 2312
		dDepth = dDepth -- 2313
	}) -- 2313
	return solid.t < 0 or solid.t >= dist - 8 -- 2315
end -- 2281
function Play.prototype.isUnderLowCeiling(self) -- 2319
	return self.childMode and self:needsCrouch(self.player) -- 2320
end -- 2319
function Play.prototype.canUseAmmoPack(self) -- 2324
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2325
end -- 2324
function Play.prototype.useAmmoPack(self) -- 2330
	if not self:canUseAmmoPack() then -- 2330
		return false -- 2332
	end -- 2332
	local inv = self.run.inventory -- 2334
	self.reloadT = 0 -- 2335
	self:closeReloadPuzzle() -- 2336
	inv.ammo = inv.ammo - 1 -- 2337
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2338
	self:log("用备用弹包") -- 2339
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2340
	return true -- 2341
end -- 2330
function Play.prototype.needsCrouch(self, a) -- 2345
	for ____, box in ipairs(self.boxes) do -- 2346
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2346
			return true -- 2351
		end -- 2351
	end -- 2351
	return false -- 2354
end -- 2345
function Play.prototype.coverAt(self, a) -- 2361
	local best = nil -- 2362
	local bestGap = 24 -- 2363
	local half = a.w / 2 -- 2364
	local i = 0 -- 2365
	do -- 2365
		i = 0 -- 2366
		while i < #self.boxes do -- 2366
			do -- 2366
				local b = self.boxes[i + 1] -- 2367
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2367
					goto __continue323 -- 2369
				end -- 2369
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2369
					goto __continue323 -- 2372
				end -- 2372
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2374
				if gap < bestGap then -- 2374
					bestGap = gap -- 2376
					best = b -- 2377
				end -- 2377
			end -- 2377
			::__continue323:: -- 2377
			i = i + 1 -- 2366
		end -- 2366
	end -- 2366
	return best -- 2380
end -- 2361
function Play.prototype.nearCover(self, a) -- 2383
	return self:coverAt(a) ~= nil -- 2384
end -- 2383
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2388
	if enemy == nil then -- 2388
		return false -- 2390
	end -- 2390
	local fromRight = enemy.x >= a.x -- 2392
	local edge = fromRight and b.x0 or b.x1 -- 2393
	local ____fromRight_110 -- 2394
	if fromRight then -- 2394
		____fromRight_110 = edge >= a.x - 0.001 and edge <= enemy.x -- 2394
	else -- 2394
		____fromRight_110 = edge <= a.x + 0.001 and edge >= enemy.x -- 2395
	end -- 2395
	local between = ____fromRight_110 -- 2394
	local separation = enemy.x - a.x -- 2396
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2397
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2398
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2399
end -- 2388
function Play.prototype.nearestEnemy(self, a) -- 2402
	local best -- 2403
	local bestD = 1000000000 -- 2404
	local i = 0 -- 2405
	do -- 2405
		i = 0 -- 2406
		while i < #self.enemies do -- 2406
			do -- 2406
				local e = self.enemies[i + 1] -- 2407
				if not e.alive then -- 2407
					goto __continue332 -- 2409
				end -- 2409
				local d = math.abs(e.x - a.x) -- 2411
				if d < bestD then -- 2411
					bestD = d -- 2413
					best = e -- 2414
				end -- 2414
			end -- 2414
			::__continue332:: -- 2414
			i = i + 1 -- 2406
		end -- 2406
	end -- 2406
	return best -- 2417
end -- 2402
function Play.prototype.refreshCover(self, a, input) -- 2421
	if self.childMode then -- 2421
		self.coverNear = false -- 2423
		self.coverHug = false -- 2424
		self.coverEntity = "" -- 2425
		self.coverBlocking = false -- 2426
		a.covered = false -- 2427
		return -- 2428
	end -- 2428
	local b = self:coverAt(a) -- 2430
	self.coverNear = b ~= nil -- 2431
	a.covered = self.coverNear and input.cover.held -- 2432
	self.coverHug = a.covered -- 2433
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2434
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2435
		b, -- 2435
		a, -- 2435
		self:nearestEnemy(a) -- 2435
	) -- 2435
end -- 2421
function Play.prototype.cartHandleInReach(self, a) -- 2439
	if a == nil then -- 2439
		a = self.player -- 2439
	end -- 2439
	local c = self.room.cart -- 2440
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2440
		return false -- 2442
	end -- 2442
	local handleX = self.cartAxle + c.handleOffset -- 2444
	local ____table_childMode_111 -- 2445
	if self.childMode then -- 2445
		____table_childMode_111 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2446
	else -- 2446
		____table_childMode_111 = inReachDepth(a.depth, c.depth or 0) -- 2447
	end -- 2447
	local depthOk = ____table_childMode_111 -- 2445
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2448
end -- 2439
function Play.prototype.nearLowLedge(self, a, facing) -- 2453
	if facing == nil then -- 2453
		facing = a.facing -- 2453
	end -- 2453
	local reach = 26 -- 2454
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2455
	local x1 = x0 + reach -- 2456
	local i = 0 -- 2457
	do -- 2457
		i = 0 -- 2458
		while i < #self.boxes do -- 2458
			do -- 2458
				local b = self.boxes[i + 1] -- 2459
				if b.passable or b.broken or b.hidden or b.soft then -- 2459
					goto __continue341 -- 2460
				end -- 2460
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2460
					goto __continue341 -- 2462
				end -- 2462
				local rise = b.y1 - a.y -- 2464
				if rise > 0 and rise <= LEDGE_RISE then -- 2464
					return true -- 2466
				end -- 2466
			end -- 2466
			::__continue341:: -- 2466
			i = i + 1 -- 2458
		end -- 2458
	end -- 2458
	return false -- 2469
end -- 2453
function Play.prototype.stepPlayer(self, a, dt, input) -- 2472
	a.depthSpeed = 0 -- 2473
	if not a.alive then -- 2473
		return -- 2475
	end -- 2475
	local isChild = self.childMode -- 2477
	local lowArch = isChild and self:needsCrouch(a) -- 2479
	if self:storyLocked() then -- 2479
		a.vx = 0 -- 2482
		a.crouch = isChild and lowArch -- 2483
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2484
		self.coyoteT = 0 -- 2485
		self.jumpBufT = 0 -- 2486
		self.playerJumped = false -- 2487
		self.jumpCutActive = false -- 2488
		self:fallY(a, dt) -- 2489
		return -- 2490
	end -- 2490
	if not isChild and self.escort.state == "calming" then -- 2490
		a.crouch = false -- 2494
		a.h = SOLDIER_H -- 2495
		a.vx = 0 -- 2496
		self.coyoteT = 0 -- 2497
		self.jumpBufT = 0 -- 2498
		self.playerJumped = false -- 2499
		self.jumpCutActive = false -- 2500
		self:fallY(a, dt) -- 2501
		return -- 2502
	end -- 2502
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2504
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2505
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2506
	local nearCover = not isChild and self:nearCover(a) -- 2507
	a.covered = nearCover and input.cover.held -- 2508
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2510
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2511
	if a.onGround then -- 2511
		self.coyoteT = 0.09 -- 2515
		self.playerJumped = false -- 2516
		self.jumpCutActive = false -- 2517
	else -- 2517
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2519
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2519
			self.jumpCutActive = true -- 2521
		end -- 2521
	end -- 2521
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2521
		self.jumpBufT = 0 -- 2525
	elseif input.jump.pressed then -- 2525
		self.jumpBufT = 0.1 -- 2527
		self.bufferedJumpReleased = input.jump.released -- 2528
	else -- 2528
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2530
		if self.jumpBufT > 0 and input.jump.released then -- 2530
			self.bufferedJumpReleased = true -- 2531
		end -- 2531
	end -- 2531
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2531
		a.rollT = 0 -- 2536
	end -- 2536
	if a.rollT > 0 then -- 2536
		if a.rollT <= 0.075 then -- 2536
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2536
				a.rollT = 0 -- 2540
				self.jumpBufT = 0 -- 2541
				self:shoot(a) -- 2542
				return -- 2543
			end -- 2543
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2543
				a.rollT = 0 -- 2546
				a.vy = SOLDIER_JUMP -- 2547
				a.onGround = false -- 2548
				self.coyoteT = 0 -- 2549
				self.jumpBufT = 0 -- 2550
				self.playerJumped = true -- 2551
				self.jumpCutActive = self.bufferedJumpReleased -- 2552
				self:flashSet("翻上去", 0.3) -- 2553
				return -- 2554
			end -- 2554
		end -- 2554
		local rollStep = math.min(dt, a.rollT) -- 2557
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2558
		local curveMul = 1.28 - 0.56 * progress -- 2559
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2560
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2561
		a.vx = a.facing * rollSpd * curveMul -- 2562
		self:slideX(a, a.vx * rollStep) -- 2563
		self:clampGateIdleBarrier(a) -- 2564
		self:fallY(a, dt, true) -- 2565
		if a.rollT <= 0 then -- 2565
			self:flashSet("翻滚结束", 0.5) -- 2567
		end -- 2567
		return -- 2569
	end -- 2569
	if not isChild and self.jumpBufT > 0 then -- 2569
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2573
		local vault = self:nearLowLedge(a, facing) -- 2574
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2575
		if canVault then -- 2575
			a.facing = facing -- 2577
			self.jumpBufT = 0 -- 2578
			a.vy = SOLDIER_JUMP -- 2579
			a.onGround = false -- 2580
			self.coyoteT = 0 -- 2581
			self.playerJumped = true -- 2582
			self.jumpCutActive = self.bufferedJumpReleased -- 2583
			self:flashSet("翻上去", 0.3) -- 2584
			return -- 2585
		end -- 2585
		if a.onGround then -- 2585
			a.facing = facing -- 2588
			self.jumpBufT = 0 -- 2589
			a.rollT = ROLL_TIME -- 2590
			self:flashSet("翻滚", 0.3) -- 2591
			return -- 2592
		end -- 2592
	end -- 2592
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2596
	if isChild then -- 2596
		if input.cover.held then -- 2596
			speed = CHILD_SLOW -- 2599
		end -- 2599
		if a.crouch then -- 2599
			speed = CHILD_SLOW -- 2602
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2602
			speed = CHILD_SPEED * 1.22 -- 2606
		end -- 2606
	else -- 2606
		if self:isEscortRoom() then -- 2606
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2610
		end -- 2610
		if a.covered then -- 2610
			speed = speed * 0.45 -- 2613
		end -- 2613
	end -- 2613
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2618
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2619
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2621
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2622
	if dir ~= 0 then -- 2622
		a.facing = dir > 0 and 1 or -1 -- 2624
	end -- 2624
	local targetVx = dir * speed * diagonal -- 2627
	if handsBusy then -- 2627
		a.vx = 0 -- 2629
	elseif dir ~= 0 then -- 2629
		local reversing = a.vx * targetVx < -1 -- 2631
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2632
		local maxStep = speed / rampTime * dt -- 2633
		local diffVx = targetVx - a.vx -- 2634
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2635
	else -- 2635
		local stopTime = a.onGround and 0.04 or 0.08 -- 2637
		local maxDecel = speed / stopTime * dt -- 2638
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2639
	end -- 2639
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2643
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2643
		a.vy = CHILD_JUMP -- 2645
		a.onGround = false -- 2646
		self.coyoteT = 0 -- 2647
		self.jumpBufT = 0 -- 2648
		self.playerJumped = true -- 2649
		self.jumpCutActive = self.bufferedJumpReleased -- 2650
		self:flashSet("跳", 0.25) -- 2651
	end -- 2651
	local previousDepth = a.depth -- 2655
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2656
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2657
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2658
	self:slideX(a, a.vx * dt) -- 2659
	self:clampGateIdleBarrier(a) -- 2660
	self:fallY(a, dt, true) -- 2661
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2661
		self:shoot(a) -- 2665
	end -- 2665
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2668
	local ____temp_114 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2669
	if ____temp_114 then -- 2669
		local ____opt_112 = self.room.campaign -- 2669
		____temp_114 = (____opt_112 and ____opt_112.reloadPuzzle) == true -- 2669
	end -- 2669
	if ____temp_114 and wantManualReload then -- 2669
		input.uiRightPressed = false -- 2671
		self:beginReload() -- 2672
	end -- 2672
end -- 2472
function Play.prototype.clampGateIdleBarrier(self, a) -- 2677
	if self.room.key ~= "gate" or self.phase ~= "gate-idle" then -- 2677
		return -- 2679
	end -- 2679
	local limitX = self.ox + 820 -- 2681
	if a.x > limitX then -- 2681
		a.x = limitX -- 2683
		a.vx = math.min(0, a.vx) -- 2684
		if self.gateBarrierFlashCd <= 0 then -- 2684
			self.gateBarrierFlashCd = 150 -- 2686
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 2687
		end -- 2687
	end -- 2687
end -- 2677
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 2693
	if probeDepth == nil then -- 2693
		probeDepth = a.depth -- 2693
	end -- 2693
	if dir == 0 or self.room.depth == nil then -- 2693
		return nil -- 2695
	end -- 2695
	local half = a.w / 2 -- 2697
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 2698
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 2699
	do -- 2699
		local i = 0 -- 2700
		while i < #self.boxes do -- 2700
			do -- 2700
				local b = self.boxes[i + 1] -- 2701
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 2701
					goto __continue386 -- 2703
				end -- 2703
				if b.y1 - a.y <= 46 then -- 2703
					goto __continue386 -- 2706
				end -- 2706
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2706
					goto __continue386 -- 2709
				end -- 2709
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 2709
					goto __continue386 -- 2712
				end -- 2712
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 2712
					goto __continue386 -- 2715
				end -- 2715
				return b -- 2717
			end -- 2717
			::__continue386:: -- 2717
			i = i + 1 -- 2700
		end -- 2700
	end -- 2700
	return nil -- 2719
end -- 2693
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 2723
	local road = self.room.depth -- 2724
	if road == nil or blocker.depth == nil then -- 2724
		return nil -- 2726
	end -- 2726
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 2728
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 2729
	local canFront = frontLane >= road.min -- 2730
	local canBack = backLane <= road.max -- 2731
	if not canFront and not canBack then -- 2731
		return nil -- 2733
	end -- 2733
	if canFront and canBack then -- 2733
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 2736
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 2737
		return frontCost <= backCost and frontLane or backLane -- 2738
	end -- 2738
	return canFront and frontLane or backLane -- 2740
end -- 2723
function Play.prototype.stepPartner(self, p, dt) -- 2744
	local a = self.partner -- 2745
	if not a.alive then -- 2745
		return -- 2747
	end -- 2747
	a.crouch = false -- 2749
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2750
	a.vx = 0 -- 2751
	a.depthSpeed = 0 -- 2752
	self:fallY(a, dt) -- 2753
end -- 2744
function Play.prototype.stepEscort(self, dt, input) -- 2760
	local a = self.partner -- 2761
	a.depthSpeed = 0 -- 2762
	if not a.alive then -- 2762
		return -- 2764
	end -- 2764
	if self.room.key == "gatepath" then -- 2764
		if self.carryOn then -- 2764
			return -- 2769
		end -- 2769
		local p = self.player -- 2772
		a.depth = p.depth -- 2773
		a.facing = p.facing -- 2774
		a.crouch = false -- 2775
		a.h = CHILD_H -- 2776
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2777
		a.y = p.y -- 2778
		a.vy = 0 -- 2779
		a.vx = p.vx -- 2780
		a.onGround = p.onGround -- 2781
		return -- 2782
	end -- 2782
	if not self:escortOn() then -- 2782
		a.vx = 0 -- 2785
		self:fallY(a, dt) -- 2786
		return -- 2787
	end -- 2787
	local p = self.player -- 2789
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2790
	local hadKnock1 = self.escort.knock1 -- 2791
	local hadKnock2 = self.escort.knock2 -- 2792
	self.calmConsumed = self.escort:update( -- 2793
		input, -- 2793
		p.x, -- 2793
		p.facing, -- 2793
		a.x, -- 2793
		dist -- 2793
	) -- 2793
	if not hadKnock1 and self.escort.knock1 then -- 2793
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2796
	end -- 2796
	if not hadKnock2 and self.escort.knock2 then -- 2796
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2799
	end -- 2799
	a.crouch = self.escort.crouchPose -- 2801
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2802
	local dir = self.escort:moveDir(a.x) -- 2803
	local ____temp_115 -- 2804
	if not self.escort.stopped and dir ~= 0 then -- 2804
		____temp_115 = self:findBlockingHighBox(a, dir) -- 2804
	else -- 2804
		____temp_115 = nil -- 2804
	end -- 2804
	local blocker = ____temp_115 -- 2804
	if not self.escort.stopped then -- 2804
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2806
		if blocker ~= nil then -- 2806
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 2808
			if bypass ~= nil then -- 2808
				targetDepth = bypass -- 2810
			end -- 2810
		elseif dir ~= 0 then -- 2810
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 2814
			if aheadPreferred ~= nil then -- 2814
				targetDepth = a.depth -- 2816
			end -- 2816
		end -- 2816
		local previousDepth = a.depth -- 2819
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2820
		local distance = math.max( -- 2821
			-travel, -- 2821
			math.min(travel, targetDepth - previousDepth) -- 2821
		) -- 2821
		self:slideDepth(a, distance) -- 2822
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2823
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 2823
			a.vy = CHILD_JUMP -- 2825
			a.onGround = false -- 2826
		end -- 2826
	end -- 2826
	a.vx = dir * CHILD_SPEED -- 2829
	if dir ~= 0 then -- 2829
		a.facing = dir -- 2831
		local before = a.x -- 2832
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2833
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 2833
			a.vy = CHILD_JUMP -- 2836
			a.onGround = false -- 2837
		end -- 2837
	end -- 2837
	self:fallY(a, dt) -- 2840
end -- 2760
function Play.prototype.escortOn(self) -- 2844
	if self.room.key == "tutorial" then -- 2844
		return not self.childMode -- 2846
	end -- 2846
	if self.room.key == "checkpoint" then -- 2846
		return true -- 2849
	end -- 2849
	if self.room.key == "gatepath" then -- 2849
		return true -- 2852
	end -- 2852
	if self.room.key == "prologue" then -- 2852
		return self.phase == "prologue-follow" -- 2855
	end -- 2855
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2855
		return true -- 2859
	end -- 2859
	return self.room.key == "street" -- 2861
end -- 2844
function Play.prototype.storyLocked(self) -- 2865
	if self.caughtT > 0 then -- 2865
		return true -- 2867
	end -- 2867
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2867
		return true -- 2871
	end -- 2871
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2871
		return true -- 2874
	end -- 2874
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2874
		return true -- 2877
	end -- 2877
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2877
		return true -- 2880
	end -- 2880
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2880
		return true -- 2883
	end -- 2883
	if self.craftBench.active then -- 2883
		return true -- 2887
	end -- 2887
	return false -- 2889
end -- 2865
function Play.prototype.swapToChild(self, x) -- 2893
	local tmp = self.player -- 2894
	self.player = self.partner -- 2895
	self.partner = tmp -- 2896
	self.childMode = true -- 2897
	self.player.alive = true -- 2898
	self.player.x = self.ox + x -- 2899
	self.player.y = 0 -- 2900
	self.player.depth = 0 -- 2901
	self.player.depthSpeed = 0 -- 2902
	self.player.vy = 0 -- 2903
	self.player.vx = 0 -- 2904
	self.player.onGround = true -- 2905
	self.player.crouch = false -- 2906
	self.player.h = CHILD_H -- 2907
	self.player.facing = 1 -- 2908
	self.player.rollT = 0 -- 2909
	self.coyoteT = 0 -- 2910
	self.jumpBufT = 0 -- 2911
	self.playerJumped = false -- 2912
	self.jumpCutActive = false -- 2913
	self.partner.alive = true -- 2914
	self.cam.x = self.player.x -- 2915
end -- 2893
function Play.prototype.swapToSoldier(self, x, childX) -- 2919
	local tmp = self.player -- 2920
	self.player = self.partner -- 2921
	self.partner = tmp -- 2922
	self.childMode = false -- 2923
	self.player.alive = true -- 2924
	self.player.x = self.ox + x -- 2925
	self.player.y = 0 -- 2926
	self.player.depth = 0 -- 2927
	self.player.depthSpeed = 0 -- 2928
	self.player.vy = 0 -- 2929
	self.player.vx = 0 -- 2930
	self.player.onGround = true -- 2931
	self.player.crouch = false -- 2932
	self.player.h = SOLDIER_H -- 2933
	self.player.facing = 1 -- 2934
	self.player.rollT = 0 -- 2935
	self.coyoteT = 0 -- 2936
	self.jumpBufT = 0 -- 2937
	self.playerJumped = false -- 2938
	self.jumpCutActive = false -- 2939
	self.partner.alive = true -- 2940
	self.partner.x = self.ox + childX -- 2941
	self.partner.y = 0 -- 2942
	self.partner.depth = 0 -- 2943
	self.partner.depthSpeed = 0 -- 2944
	self.partner.vx = 0 -- 2945
	self.partner.vy = 0 -- 2946
	self.partner.onGround = true -- 2947
	self.partner.crouch = true -- 2948
	self.partner.h = CHILD_CROUCH_H -- 2949
	self.cam.x = self.player.x -- 2950
end -- 2919
function Play.prototype.stepStory(self, dt, input) -- 2954
	if self.room.key == "prologue" then -- 2954
		self:stepPrologue(dt, input) -- 2956
	elseif self.room.key == "street" then -- 2956
		self:stepStreet(dt, input) -- 2958
	elseif self.room.key == "gate" then -- 2958
		self:stepGate(dt, input) -- 2960
	elseif self.room.key == "gatepath" then -- 2960
		self:stepGatePath() -- 2962
	elseif self.room.key == "tower" then -- 2962
		self:stepTower(dt, input) -- 2964
	elseif self.room.key == "museum" then -- 2964
		self:stepMuseum(dt, input) -- 2966
	end -- 2966
end -- 2954
function Play.prototype.canPersistProgress(self) -- 2972
	return not self.isCampaign and self.run.source == "official" -- 2973
end -- 2972
function Play.prototype.wellWindow(self) -- 2977
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2978
end -- 2977
function Play.prototype.nearWell(self) -- 2983
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2984
end -- 2983
function Play.prototype.pickWell(self) -- 2992
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2992
		return false -- 2994
	end -- 2994
	self.phase = "prologue-well" -- 2996
	self.phaseTick = 0 -- 2997
	self.wellOpen = false -- 2998
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2999
	self:log("旧井拾取") -- 3000
	return true -- 3001
end -- 2992
function Play.prototype.stepPrologue(self, dt, input) -- 3004
	local child = self.partner -- 3005
	if self.museumReturn then -- 3005
		self.museumReturn = false -- 3008
		self.phase = "prologue-wait" -- 3009
		self.phaseTick = 0 -- 3010
		self.player.x = self.ox + 260 -- 3011
		self.player.y = 0 -- 3012
		self.player.depth = 0 -- 3013
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3014
	end -- 3014
	if self.phase == "prologue-wake" then -- 3014
		self.introTick = self.introTick + 1 -- 3018
		if self.introTick == 60 then -- 3018
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3020
		end -- 3020
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3020
			self.phase = "prologue-shadow" -- 3023
			self.introTick = 0 -- 3024
			self:flashSet("门缝里两道影子", 1.2) -- 3025
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3026
		end -- 3026
		return -- 3028
	end -- 3028
	if self.phase == "prologue-shadow" then -- 3028
		self.introTick = self.introTick + 1 -- 3031
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3031
			self.phase = "prologue-escape" -- 3034
			self.introTick = 0 -- 3035
			self.escapeRemaining = self.escapeDuration -- 3036
			self.escapeRetryCount = 0 -- 3037
			self:swapToChild(100) -- 3038
			self:flashSet( -- 3039
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3039
				1.6 -- 3039
			) -- 3039
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3040
		end -- 3040
		return -- 3044
	end -- 3044
	if self.phase == "prologue-escape" then -- 3044
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3047
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3047
			self.phase = "prologue-hide" -- 3050
			self.introTick = 0 -- 3051
			self.player.vx = 0 -- 3052
			self.player.crouch = true -- 3053
			self.player.h = CHILD_CROUCH_H -- 3054
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3055
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3056
			return -- 3060
		end -- 3060
		if self.escapeRemaining <= 0 then -- 3060
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3064
			self.player.x = self.ox + 100 -- 3065
			self.player.y = 0 -- 3066
			self.player.depth = 0 -- 3067
			self.player.vx = 0 -- 3068
			self.player.vy = 0 -- 3069
			self.escapeRemaining = self.escapeDuration -- 3070
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3071
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3072
			return -- 3073
		end -- 3073
		return -- 3075
	end -- 3075
	if self.phase == "prologue-hide" then -- 3075
		self.introTick = self.introTick + 1 -- 3078
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3078
			self.phase = "prologue-wait" -- 3081
			self.phaseTick = 0 -- 3082
			self.introTick = 0 -- 3083
			self:swapToSoldier(260, 300) -- 3084
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 3085
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3086
		end -- 3086
		return -- 3088
	end -- 3088
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3091
	if self.phase == "prologue-wait" then -- 3091
		child.crouch = true -- 3093
		child.h = CHILD_CROUCH_H -- 3094
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3094
			self:pickWell() -- 3096
			return -- 3097
		end -- 3097
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3097
			self.archive.museumPhase = "well_reflect" -- 3102
			self.archiveDirty = true -- 3103
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3104
			return -- 3105
		end -- 3105
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3107
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3109
		if near and input.interact.pressed then -- 3109
			self.phase = "prologue-give" -- 3111
			self.phaseTick = 0 -- 3112
			self:flashSet("递出针套", 1) -- 3113
		end -- 3113
		return -- 3115
	end -- 3115
	if self.phase == "prologue-well" then -- 3115
		self.phaseTick = self.phaseTick + 1 -- 3119
		if self.phaseTick == 12 then -- 3119
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3121
		elseif self.phaseTick >= 30 then -- 3121
			self.phase = "prologue-wait" -- 3123
			self.phaseTick = 0 -- 3124
			self.wellTaken = true -- 3125
			self.wellOpen = false -- 3126
			self.run.archive.artifactOwned = true -- 3127
			self.archiveDirty = true -- 3128
			self:emit("artifactFound", { -- 3129
				x = self.ox + self.wellX, -- 3130
				y = 0, -- 3130
				room = "prologue", -- 3130
				once = true, -- 3130
				source = self.run.source -- 3131
			}) -- 3131
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3133
			self:log("井底取到时间穿梭器") -- 3134
		end -- 3134
		return -- 3136
	end -- 3136
	if self.phase == "prologue-give" then -- 3136
		self.phaseTick = self.phaseTick + 1 -- 3139
		if self.phaseTick == 36 then -- 3139
			self:flashSet("针套递过去", 0.9) -- 3141
		elseif self.phaseTick == 108 then -- 3141
			self:flashSet("纸条塞进针套", 1) -- 3143
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3143
			self.phase = "prologue-follow" -- 3145
			self.phaseTick = 0 -- 3146
			child.crouch = false -- 3147
			child.h = CHILD_H -- 3148
			self:flashSet("她跟上了", 1.2) -- 3149
		end -- 3149
		return -- 3151
	end -- 3151
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3151
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3155
		self:requestRoom(next, "序章跟到门口") -- 3156
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3157
	end -- 3157
end -- 3004
function Play.prototype.stepStreet(self, dt, input) -- 3162
	local p = self.player -- 3163
	local c = self.partner -- 3164
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3164
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3166
		self:requestRoom(next, "两人都到街尾") -- 3167
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3168
	end -- 3168
end -- 3162
function Play.prototype.spawnGateWave(self) -- 3172
	local ____self_116, ____gateSpawned_117 = self, "gateSpawned" -- 3172
	local ____self_gateSpawned_118 = ____self_116[____gateSpawned_117] -- 3172
	____self_116[____gateSpawned_117] = ____self_gateSpawned_118 + 1 -- 3173
	local idx = ____self_gateSpawned_118 -- 3173
	local enemy = { -- 3174
		x = self.ox + 620 + idx * 62, -- 3175
		y = 0, -- 3175
		w = 26, -- 3175
		h = 84, -- 3175
		alive = true, -- 3176
		hitT = 0, -- 3176
		warnT = 0, -- 3176
		fireCd = 90 + idx * 45 -- 3176
	} -- 3176
	local ____self_enemies_119 = self.enemies -- 3176
	____self_enemies_119[#____self_enemies_119 + 1] = enemy -- 3178
	return enemy -- 3179
end -- 3172
function Play.prototype.restoreGateSession(self, s) -- 3183
	local ____opt_120 = self.room.story -- 3183
	local g = ____opt_120 and ____opt_120.gate -- 3184
	if g == nil then -- 3184
		return -- 3185
	end -- 3185
	self.gateFailCount = s.gateFailCount or 0 -- 3186
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3186
		return -- 3187
	end -- 3187
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3188
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3189
	self.gateRestartArmed = not self.gateNeedConfirm -- 3190
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3190
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3190
			local px = math.max( -- 3193
				self.room.minX + self.partner.w / 2, -- 3193
				math.min(g.waitX, s.partnerX) -- 3193
			) -- 3193
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3194
		end -- 3194
		return -- 3196
	end -- 3196
	self.partner.x = g.waitX -- 3198
	if s.phase ~= "gate-hold" then -- 3198
		return -- 3199
	end -- 3199
	self.phase = "gate-hold" -- 3200
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3201
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3201
		local ____opt_122 = s.gateEnemies -- 3201
		local saved = ____opt_122 and ____opt_122[self.gateSpawned + 1] -- 3203
		local enemy = self:spawnGateWave() -- 3204
		if saved ~= nil then -- 3204
			enemy.x = math.max( -- 3207
				self.room.minX, -- 3207
				math.min(self.room.maxX, saved.x) -- 3207
			) -- 3207
			enemy.alive = saved.alive -- 3208
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3209
			enemy.fireCd = saved.fireCd -- 3210
		end -- 3210
	end -- 3210
end -- 3183
function Play.prototype.stepGate(self, dt, input) -- 3216
	local ____temp_124 -- 3217
	if self.room.story == nil then -- 3217
		____temp_124 = nil -- 3217
	else -- 3217
		____temp_124 = self.room.story.gate -- 3217
	end -- 3217
	local g = ____temp_124 -- 3217
	if g == nil then -- 3217
		return -- 3219
	end -- 3219
	local p = self.player -- 3221
	if self.gateBarrierFlashCd > 0 then -- 3221
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3223
	end -- 3223
	if self.phase == "gate-idle" then -- 3223
		local a = self.partner -- 3227
		local gap = g.waitX - a.x -- 3228
		if math.abs(gap) > 3 then -- 3228
			a.facing = gap > 0 and 1 or -1 -- 3230
			a.vx = a.facing * CHILD_SPEED -- 3231
			local beforeX = a.x -- 3232
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3233
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3233
				a.vy = CHILD_JUMP -- 3235
				a.onGround = false -- 3236
			end -- 3236
			self:fallY(a, dt) -- 3238
		else -- 3238
			a.vx = 0 -- 3240
			a.x = g.waitX -- 3241
		end -- 3241
		local nearWinch = self:isNearGateWinchZone(p) -- 3244
		local atWinch = self:isAtGateWinch(p) -- 3245
		local atWait = self:isGatePartnerReady() -- 3246
		local function snapWinchIfNeeded() -- 3247
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3247
				local snapX = p.x + p.w / 2 > self.ox + 40 and p.x - p.w / 2 < self.ox + 100 and g.winchX or p.x -- 3249
				self:placeActorSafely(p, snapX, 0, 0) -- 3250
			end -- 3250
		end -- 3247
		if self.gateNeedConfirm then -- 3247
			if not input.interact.held then -- 3247
				self.gateRestartArmed = true -- 3257
			end -- 3257
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3257
				snapWinchIfNeeded() -- 3260
				self.gateNeedConfirm = false -- 3261
				self.gateRestartArmed = true -- 3262
				self.phase = "gate-hold" -- 3263
				self.gateTick = 0 -- 3264
				self.gateSpawned = 0 -- 3265
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3266
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3267
			end -- 3267
			return -- 3269
		end -- 3269
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3269
			snapWinchIfNeeded() -- 3272
			self.phase = "gate-hold" -- 3273
			self.gateTick = 0 -- 3274
			self.gateSpawned = 0 -- 3275
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3276
		end -- 3276
		return -- 3278
	end -- 3278
	if self.phase == "gate-hold" then -- 3278
		self.gateTick = self.gateTick + 1 -- 3281
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3281
			local idx = self.gateSpawned -- 3284
			self:spawnGateWave() -- 3285
			self:flashSet( -- 3286
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3286
				0.9 -- 3286
			) -- 3286
		end -- 3286
		if self.gateTick == 900 then -- 3286
			self:flashSet("棚布落下", 1) -- 3289
		elseif self.gateTick == 2100 then -- 3289
			self:flashSet("门底透进冷光了", 1) -- 3291
		end -- 3291
		if self.gateTick >= g.holdTicks then -- 3291
			self:captureGateBlood() -- 3296
			self.phase = "gate-send" -- 3297
			self.phaseTick = 0 -- 3298
			self.enemies = {} -- 3300
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3301
		end -- 3301
		return -- 3303
	end -- 3303
	if self.phase == "gate-send" then -- 3303
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3306
		if near and input.interact.pressed then -- 3306
			self:commitRoute() -- 3310
			self:swapToChild(g.doorX + 30) -- 3311
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3312
			self.phaseTick = 0 -- 3313
			self.countTick = 0 -- 3314
			self.gateCountDoneEmitted = false -- 3315
			self.countArmed = false -- 3317
			self.countPrevMove = input.moveX -- 3318
			self:flashSet("门开了 · 送她出去", 1.8) -- 3319
		end -- 3319
		return -- 3321
	end -- 3321
	if self.phase == "gate-farewell" then -- 3321
		self.phaseTick = self.phaseTick + 1 -- 3324
		self.countPrevMove = input.moveX -- 3325
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3325
			self.phase = "gate-count" -- 3327
			self.phaseTick = 0 -- 3328
			self.countTick = 0 -- 3329
			self.gateCountDoneEmitted = false -- 3330
			self.countArmed = false -- 3331
		end -- 3331
		return -- 3333
	end -- 3333
	if self.phase == "gate-count" then -- 3333
		self.countTick = self.countTick + 1 -- 3336
		if self.countTick == 360 then -- 3336
			self:flashSet("门关上", 0.9) -- 3338
		end -- 3338
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3338
			self.gateCountDoneEmitted = true -- 3341
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3342
			if self.storyRoute == "soldier" then -- 3342
				self.phase = "gate-wait" -- 3348
				self.phaseTick = 0 -- 3349
				self.knocks = 1 -- 3350
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3351
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3353
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3354
			else -- 3354
				self:flashSet("数到二十", 2.2) -- 3356
			end -- 3356
		end -- 3356
		local prevMove = self.countPrevMove -- 3361
		self.countPrevMove = input.moveX -- 3362
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3362
			if prevMove <= 0 and input.moveX > 0 then -- 3362
				self.countArmed = true -- 3365
			end -- 3365
			if self.countArmed and input.moveX > 0 then -- 3365
				self.phase = "gate-walk" -- 3368
				self.phaseTick = 0 -- 3369
				self:flashSet("她迈出第一步", 1.4) -- 3370
				self:emit("storyExit", { -- 3371
					route = "child", -- 3371
					via = "walk", -- 3371
					countTick = self.countTick, -- 3371
					hp = self.hp, -- 3371
					maxHp = self.maxHp -- 3371
				}) -- 3371
			end -- 3371
		end -- 3371
		return -- 3374
	end -- 3374
	if self.phase == "gate-wait" then -- 3374
		self.phaseTick = self.phaseTick + 1 -- 3378
		if self.phaseTick == 12 then -- 3378
			self.knocks = 2 -- 3380
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3381
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3382
		end -- 3382
		local held = input.interact.held or self.intentGateReunionHold -- 3384
		if not held then -- 3384
			if self.handTicks > 0 then -- 3384
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3387
			end -- 3387
			self.handTicks = 0 -- 3389
			self.handArmed = true -- 3390
			return -- 3391
		end -- 3391
		if self.handArmed then -- 3391
			self.handTicks = self.handTicks + 1 -- 3394
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3394
				self.intentGateReunionHold = false -- 3396
				self.phase = "gate-hand" -- 3397
				self.phaseTick = 0 -- 3398
				self.handDone = true -- 3399
				self.tied = true -- 3400
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3401
				if not self.lineSaid then -- 3401
					self.lineSaid = true -- 3403
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3404
				end -- 3404
				self:flashSet("我们走吧。", 3) -- 3406
			end -- 3406
		end -- 3406
		return -- 3409
	end -- 3409
	if self.phase == "gate-hand" then -- 3409
		self.phaseTick = self.phaseTick + 1 -- 3413
		if self.phaseTick == 30 then -- 3413
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3415
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3415
			self:emit("storyExit", { -- 3417
				route = "soldier", -- 3417
				via = "hand", -- 3417
				handTicks = self.handTicks, -- 3417
				hp = self.hp, -- 3417
				maxHp = self.maxHp -- 3417
			}) -- 3417
			self:requestRoom("gatepath", "牵手同行") -- 3418
		end -- 3418
		return -- 3420
	end -- 3420
	if self.phase == "gate-walk" then -- 3420
		if self.player.x >= g.exitX then -- 3420
			self:requestRoom("outside", "走出城门") -- 3425
			self:flashSet("出城门 · 城外", 1.4) -- 3426
		end -- 3426
	end -- 3426
end -- 3216
function Play.prototype.captureGateBlood(self) -- 3435
	self.hpAtGate = self.hp -- 3436
	self.maxHpAtGate = self.maxHp -- 3437
end -- 3435
function Play.prototype.commitRoute(self) -- 3444
	if self.storySettled then -- 3444
		return -- 3446
	end -- 3446
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3448
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3449
	self.hpAtGate = hp -- 3450
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3451
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3452
	self.storySettled = true -- 3453
	self.sessionDirty = true -- 3454
	self:emit("storyRouteLocked", { -- 3455
		route = self.storyRoute, -- 3456
		hp = self.hp, -- 3456
		maxHp = self.maxHp, -- 3456
		hpAtGate = self.hpAtGate, -- 3457
		maxHpAtGate = self.maxHpAtGate -- 3457
	}) -- 3457
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3459
end -- 3444
function Play.prototype.syncStory(self) -- 3463
	local s = self.run.story -- 3464
	if s == nil then -- 3464
		return -- 3466
	end -- 3466
	s.hp = self.hp -- 3468
	s.maxHp = self.maxHp -- 3469
	s.route = self.storyRoute -- 3470
	s.settled = self.storySettled -- 3471
	s.hpAtGate = self.hpAtGate -- 3472
	s.maxHpAtGate = self.maxHpAtGate -- 3473
	s.handDone = self.handDone -- 3474
	s.lineSaid = self.lineSaid -- 3475
	s.tied = self.tied -- 3476
	s.carry = self.carryOn -- 3477
	s.museumReturn = self.museumReturn -- 3478
	s.escortDone = self.escortDone -- 3479
	s.craftedWeapon = self.run.story.craftedWeapon -- 3480
	s.equippedWeapon = self.equippedWeapon -- 3481
	s.ending = self.run.story.ending -- 3482
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3482
		s.phase = self.phase -- 3484
		s.phaseTick = self.phaseTick -- 3485
	end -- 3485
	if self.room.key == "gate" then -- 3485
		s.countTick = self.countTick -- 3488
		s.handTicks = self.handTicks -- 3489
	end -- 3489
	if self.room.key == "prologue" then -- 3489
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3489
			s.phase = self.phase -- 3494
			s.phaseTick = self.phaseTick -- 3495
		end -- 3495
	end -- 3495
	if self.room.key == "tower" then -- 3495
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3495
			s.phase = self.phase -- 3501
			s.phaseTick = self.phaseTick -- 3502
		end -- 3502
	end -- 3502
end -- 3463
function Play.prototype.stepGatePath(self) -- 3508
	local ____temp_125 -- 3509
	if self.room.story == nil then -- 3509
		____temp_125 = nil -- 3509
	else -- 3509
		____temp_125 = self.room.story.gatepath -- 3509
	end -- 3509
	local gp = ____temp_125 -- 3509
	if self.phase == "gatepath-start" then -- 3509
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3509
			self.carryOn = true -- 3512
			self.phase = "gatepath-carry" -- 3513
			self.phaseTick = 0 -- 3514
			self.pathDone = true -- 3515
			self.escortDone = false -- 3516
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3517
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3518
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3519
		end -- 3519
		return -- 3521
	end -- 3521
	if self.phase == "gatepath-carry" then -- 3521
		self.phaseTick = self.phaseTick + 1 -- 3524
		if self.phaseTick == 20 then -- 3524
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3526
		end -- 3526
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3526
			self:requestRoom(gp.next, "背负进首战") -- 3529
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3530
		end -- 3530
	end -- 3530
end -- 3508
function Play.prototype.carryPose(self) -- 3539
	local p = self.player -- 3540
	local a = self.partner -- 3541
	a.alive = true -- 3542
	a.x = p.x - p.facing * 12 -- 3543
	a.y = p.y + 26 -- 3544
	a.depth = p.depth -- 3545
	a.vx = p.vx -- 3546
	a.vy = 0 -- 3547
	a.onGround = true -- 3548
	a.crouch = false -- 3549
	a.h = CHILD_CROUCH_H -- 3550
	a.facing = p.facing -- 3551
end -- 3539
function Play.prototype.stepMuseum(self, dt, input) -- 3559
	self.partner.alive = false -- 3560
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3561
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3564
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3565
	local intentTarget = self.pendingMuseumIntentTarget -- 3566
	self.pendingMuseumIntentTarget = "" -- 3567
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3568
	if self.phase == "museum-cabinet" then -- 3568
		if atCase and interactHit or intentTarget == "cabinet" then -- 3568
			self.phase = "museum-hall" -- 3571
			self.phaseTick = 0 -- 3572
			if self:canPersistProgress() then -- 3572
				self.archive.museumPhase = "hall_walk" -- 3574
				self.archiveDirty = true -- 3575
			end -- 3575
			self:emit( -- 3577
				"museumStep", -- 3577
				{ -- 3577
					step = "cabinet", -- 3577
					x = self.ox + mu.cabinetX, -- 3577
					persisted = self:canPersistProgress() -- 3577
				} -- 3577
			) -- 3577
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3578
		end -- 3578
		return -- 3580
	end -- 3580
	if self.phase == "museum-hall" then -- 3580
		if intentTarget == "lamp_direct" and nearLamp then -- 3580
			self:emit( -- 3584
				"museumStep", -- 3584
				{ -- 3584
					step = "hall", -- 3584
					x = self.ox + mu.hallX, -- 3584
					persisted = self:canPersistProgress() -- 3584
				} -- 3584
			) -- 3584
			self.phase = "museum-return" -- 3585
			self.phaseTick = 0 -- 3586
			if self:canPersistProgress() then -- 3586
				self.archive.museumPhase = "return_cabinet" -- 3588
				self.archiveDirty = true -- 3589
			end -- 3589
			self:emit( -- 3591
				"museumStep", -- 3591
				{ -- 3591
					step = "lamp", -- 3591
					x = self.ox + mu.lampX, -- 3591
					persisted = self:canPersistProgress() -- 3591
				} -- 3591
			) -- 3591
			self:flashSet("灯 · 转向西窗", 1.8) -- 3592
			return -- 3593
		end -- 3593
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3593
			self.phase = "museum-lamp" -- 3596
			self.phaseTick = 0 -- 3597
			if self:canPersistProgress() then -- 3597
				self.archive.museumPhase = "lamp_turn" -- 3599
				self.archiveDirty = true -- 3600
			end -- 3600
			self:emit( -- 3602
				"museumStep", -- 3602
				{ -- 3602
					step = "hall", -- 3602
					x = self.ox + mu.hallX, -- 3602
					persisted = self:canPersistProgress() -- 3602
				} -- 3602
			) -- 3602
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3603
		end -- 3603
		return -- 3605
	end -- 3605
	if self.phase == "museum-lamp" then -- 3605
		if nearLamp and interactHit then -- 3605
			self.phase = "museum-return" -- 3609
			self.phaseTick = 0 -- 3610
			if self:canPersistProgress() then -- 3610
				self.archive.museumPhase = "return_cabinet" -- 3612
				self.archiveDirty = true -- 3613
			end -- 3613
			self:emit( -- 3615
				"museumStep", -- 3615
				{ -- 3615
					step = "lamp", -- 3615
					x = self.ox + mu.lampX, -- 3615
					persisted = self:canPersistProgress() -- 3615
				} -- 3615
			) -- 3615
			self:flashSet("灯 · 转向西窗", 1.8) -- 3616
		end -- 3616
		return -- 3618
	end -- 3618
	if self.phase == "museum-return" then -- 3618
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3618
			self.phase = "museum-knock" -- 3622
			self.phaseTick = 0 -- 3623
			self:emit( -- 3624
				"museumStep", -- 3624
				{ -- 3624
					step = "knock", -- 3624
					count = 1, -- 3624
					x = self.ox + mu.cabinetX, -- 3624
					persisted = self:canPersistProgress() -- 3624
				} -- 3624
			) -- 3624
			self:flashSet("回柜边 · 第一下", 0.8) -- 3625
		end -- 3625
		return -- 3627
	end -- 3627
	if self.phase == "museum-knock" then -- 3627
		self.phaseTick = self.phaseTick + 1 -- 3630
		if self.phaseTick == 8 then -- 3630
			self:emit( -- 3632
				"museumStep", -- 3632
				{ -- 3632
					step = "knock", -- 3632
					count = 2, -- 3632
					x = self.ox + mu.cabinetX, -- 3632
					persisted = self:canPersistProgress() -- 3632
				} -- 3632
			) -- 3632
			self:flashSet("回柜边 · 第二下", 0.8) -- 3633
		elseif self.phaseTick >= 36 then -- 3633
			self.phase = "museum-done" -- 3635
			self.phaseTick = 0 -- 3636
			if self:canPersistProgress() then -- 3636
				self.archive.museumSeen = true -- 3638
				self.archive.museumPhase = "done" -- 3639
				self.archiveDirty = true -- 3640
			end -- 3640
			self:emit( -- 3642
				"museumDone", -- 3642
				{ -- 3642
					steps = 4, -- 3642
					museumSeen = self.archive.museumSeen, -- 3642
					persisted = self:canPersistProgress() -- 3642
				} -- 3642
			) -- 3642
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3643
			self:log("博物馆 · 回柜边") -- 3644
		end -- 3644
		return -- 3646
	end -- 3646
	if interactHit then -- 3646
		self.museumReturn = true -- 3649
		self:requestRoom("prologue", "回柜边") -- 3650
	end -- 3650
end -- 3559
function Play.prototype.openTowerDoor(self) -- 3654
	self.towerDoorOpen = true -- 3655
	do -- 3655
		local i = 0 -- 3656
		while i < #self.boxes do -- 3656
			if self.boxes[i + 1].id == "tower_door" then -- 3656
				self.boxes[i + 1].hidden = true -- 3658
			end -- 3658
			i = i + 1 -- 3656
		end -- 3656
	end -- 3656
	self.run.story.segments.tower_door = true -- 3661
end -- 3654
function Play.prototype.writeTowerNames(self) -- 3664
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3665
end -- 3664
function Play.prototype.stepTower(self, dt, input) -- 3668
	local ____temp_126 -- 3669
	if self.room.story == nil then -- 3669
		____temp_126 = nil -- 3669
	else -- 3669
		____temp_126 = self.room.story.tower -- 3669
	end -- 3669
	local t = ____temp_126 -- 3669
	if t == nil then -- 3669
		return -- 3671
	end -- 3671
	if self.storyRoute == "soldier" and self.partner.alive then -- 3671
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3675
		local gap = targetX - self.partner.x -- 3676
		if math.abs(gap) > 2 then -- 3676
			local dir = gap > 0 and 1 or -1 -- 3678
			local stepDist = math.min( -- 3679
				math.abs(gap), -- 3679
				SOLDIER_SPEED * dt -- 3679
			) -- 3679
			self.partner.facing = dir -- 3680
			self.partner.vx = dir * SOLDIER_SPEED -- 3681
			local ____self_partner_127, ____x_128 = self.partner, "x" -- 3681
			____self_partner_127[____x_128] = ____self_partner_127[____x_128] + dir * stepDist -- 3682
		else -- 3682
			self.partner.vx = 0 -- 3684
			self.partner.facing = 1 -- 3685
		end -- 3685
		local depthGap = self.player.depth - self.partner.depth -- 3687
		if math.abs(depthGap) > 2 then -- 3687
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3689
			self:slideDepth( -- 3690
				self.partner, -- 3690
				math.max( -- 3690
					-maxD, -- 3690
					math.min(maxD, depthGap) -- 3690
				) -- 3690
			) -- 3690
		end -- 3690
	end -- 3690
	if self.phase == "tower-wait" then -- 3690
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3694
		if near and input.interact.pressed then -- 3694
			self.phase = "tower-knock" -- 3696
			self.phaseTick = 0 -- 3697
			self.knocks = 1 -- 3698
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3699
			self:flashSet("叩两下 · 第一声", 0.6) -- 3700
		end -- 3700
		return -- 3702
	end -- 3702
	if self.phase == "tower-knock" then -- 3702
		self.phaseTick = self.phaseTick + 1 -- 3705
		local replyFlashTick = math.max( -- 3706
			TOWER_REPLY_TICK + 16, -- 3706
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3706
		) -- 3706
		if self.phaseTick == TOWER_REPLY_TICK then -- 3706
			self.knocks = 2 -- 3708
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3709
			self:flashSet("叩两下 · 第二声", 0.6) -- 3710
		elseif self.phaseTick == replyFlashTick then -- 3710
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3712
		elseif self.phaseTick >= t.knockTicks then -- 3712
			self:openTowerDoor() -- 3714
			self.phase = "tower-enter" -- 3715
			self.phaseTick = 0 -- 3716
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3717
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3718
		end -- 3718
		return -- 3720
	end -- 3720
	if self.phase == "tower-enter" then -- 3720
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3720
			self.phase = "tower-desk" -- 3724
			self.phaseTick = 0 -- 3725
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3726
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3727
		end -- 3727
		return -- 3729
	end -- 3729
	if self.phase == "tower-desk" then -- 3729
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3732
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3733
		if not near or not input.interact.held then -- 3733
			self.deskHold = 0 -- 3735
			return -- 3736
		end -- 3736
		self.deskHold = self.deskHold + 1 -- 3738
		if self.deskHold == 12 then -- 3738
			self:flashSet("针套 · 放在桌上", 1) -- 3740
		elseif self.deskHold == 24 then -- 3740
			self:flashSet("指南针 · 压住纸条", 1) -- 3742
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3742
			self.towerHanded = true -- 3744
			self.deskHold = 0 -- 3745
			self.run.story.segments.tower_handover = true -- 3746
			self.phase = "tower-given" -- 3747
			self.phaseTick = 0 -- 3748
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3749
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3754
		end -- 3754
		return -- 3756
	end -- 3756
	if self.phase == "tower-given" then -- 3756
		local soldier = self.storyRoute == "soldier" -- 3761
		self.phaseTick = self.phaseTick + 1 -- 3762
		if self.phaseTick == TOWER_NAME_TICK then -- 3762
			self:writeTowerNames() -- 3764
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3765
		elseif self.phaseTick == 120 then -- 3765
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3767
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3767
			self.phase = "tower-end" -- 3769
			self.phaseTick = 0 -- 3770
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3771
			if not self.run.finished then -- 3771
				self.run.finished = true -- 3773
				local ending = soldier and "reunion" or "lamp" -- 3774
				self.run.story.ending = ending -- 3775
				local ____soldier_129 -- 3778
				if soldier then -- 3778
					____soldier_129 = self.run.story.segments.escort5 == true -- 3779
				else -- 3779
					____soldier_129 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3780
				end -- 3780
				local played = ____soldier_129 -- 3778
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3781
				if official then -- 3781
					if soldier then -- 3781
						self.run.archive.soldierCleared = true -- 3785
					else -- 3785
						self.run.archive.childCleared = true -- 3787
					end -- 3787
					self.archiveDirty = true -- 3789
				end -- 3789
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3791
				self:emit("endingReached", { -- 3792
					route = soldier and "soldier" or "child", -- 3793
					ending = ending, -- 3794
					official = official, -- 3795
					source = self.run.source, -- 3796
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3797
					childCleared = self.run.archive.childCleared, -- 3798
					soldierCleared = self.run.archive.soldierCleared, -- 3799
					artifactOwned = self.run.archive.artifactOwned, -- 3800
					equipped = self.equippedWeapon -- 3801
				}) -- 3801
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3803
			end -- 3803
		end -- 3803
		return -- 3806
	end -- 3806
	self.phaseTick = self.phaseTick + 1 -- 3808
	local held = input.interact.held or input.retry.held -- 3809
	if self.towerEndMustRelease then -- 3809
		if not held then -- 3809
			self.towerEndMustRelease = false -- 3812
		end -- 3812
		return -- 3814
	end -- 3814
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3816
	if self.phaseTick < waitTicks then -- 3816
		if input.interact.pressed or input.retry.pressed then -- 3816
			self.towerEndMustRelease = held -- 3819
		end -- 3819
		return -- 3821
	end -- 3821
	if input.interact.pressed or input.retry.pressed then -- 3821
		self.restartStory = true -- 3825
		self:requestRoom("prologue", "片尾再玩") -- 3826
		self:flashSet("回到序章", 1.4) -- 3827
	end -- 3827
end -- 3668
function Play.prototype.stepChase(self, dt, input) -- 3832
	if self.caughtT > 0 then -- 3832
		self.caughtT = self.caughtT - dt -- 3834
		if self.caughtT <= 0 then -- 3834
			self:recoverFromCaught() -- 3836
		end -- 3836
		return -- 3838
	end -- 3838
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 3838
		self:stepScavChase(dt) -- 3841
	elseif self.room.key == "forest" then -- 3841
		self:stepForestRoute() -- 3843
		self:stepDog(dt) -- 3844
		if self.player.x >= self.ox + 1450 then -- 3844
			self:requestRoom("tower", "到林缘北塔") -- 3847
			self:flashSet("林缘 · 北塔", 1.4) -- 3848
		end -- 3848
	end -- 3848
end -- 3832
function Play.prototype.isUnderVillageTable(self, p) -- 3854
	if p == nil then -- 3854
		p = self.player -- 3854
	end -- 3854
	local arch = self.room.arch -- 3855
	if self.room.key ~= "village" or arch.h <= 0 then -- 3855
		return false -- 3857
	end -- 3857
	local archDepth = arch.depth or self.room.depth -- 3859
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3860
end -- 3854
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3866
	local dx = targetX - x -- 3877
	local dz = targetDepth - depth -- 3878
	local dist = math.sqrt(dx * dx + dz * dz) -- 3879
	local maxStep = speed * dt -- 3880
	if dist <= 0.001 then -- 3880
		return {x = x, depth = depth, arrived = true} -- 3882
	end -- 3882
	local step = math.min(dist, maxStep) -- 3884
	local vx = dx / dist * step -- 3885
	local vz = dz / dist * step -- 3886
	local road = self.room.depth -- 3888
	local minD = road ~= nil and road.min + halfD or depth -- 3889
	local maxD = road ~= nil and road.max - halfD or depth -- 3890
	local nx = math.max( -- 3893
		self.room.minX + halfW, -- 3893
		math.min(self.room.maxX - halfW, x + vx) -- 3893
	) -- 3893
	local blocker -- 3894
	do -- 3894
		local i = 0 -- 3895
		while i < #self.boxes do -- 3895
			do -- 3895
				local b = self.boxes[i + 1] -- 3896
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3896
					goto __continue603 -- 3898
				end -- 3898
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3898
					goto __continue603 -- 3901
				end -- 3901
				if not overlapsDepth(depth, b.depth, halfD) then -- 3901
					goto __continue603 -- 3904
				end -- 3904
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3904
					if x <= b.x0 then -- 3904
						nx = b.x0 - halfW -- 3908
					elseif x >= b.x1 then -- 3908
						nx = b.x1 + halfW -- 3910
					else -- 3910
						nx = x -- 3912
					end -- 3912
					blocker = b -- 3914
				end -- 3914
			end -- 3914
			::__continue603:: -- 3914
			i = i + 1 -- 3895
		end -- 3895
	end -- 3895
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3895
		local frontLane = blocker.depth.min - halfD - 4 -- 3919
		local backLane = blocker.depth.max + halfD + 4 -- 3920
		local canFront = frontLane >= minD -- 3921
		local canBack = backLane <= maxD -- 3922
		if canFront or canBack then -- 3922
			local steerDepth = depth -- 3924
			if canFront and canBack then -- 3924
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3926
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3927
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3928
			else -- 3928
				steerDepth = canFront and frontLane or backLane -- 3930
			end -- 3930
			local sdz = steerDepth - depth -- 3932
			if math.abs(sdz) > 0.5 then -- 3932
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3934
					math.abs(sdz), -- 3934
					maxStep -- 3934
				) -- 3934
			end -- 3934
		end -- 3934
	end -- 3934
	local nd = math.max( -- 3939
		minD, -- 3939
		math.min(maxD, depth + vz) -- 3939
	) -- 3939
	do -- 3939
		local i = 0 -- 3940
		while i < #self.boxes do -- 3940
			do -- 3940
				local b = self.boxes[i + 1] -- 3941
				local fp = b.depth -- 3942
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3942
					goto __continue617 -- 3944
				end -- 3944
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3944
					goto __continue617 -- 3947
				end -- 3947
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3947
					goto __continue617 -- 3950
				end -- 3950
				local front = fp.min - halfD -- 3952
				local back = fp.max + halfD -- 3953
				if depth <= front and nd > front then -- 3953
					nd = front -- 3955
				elseif depth >= back and nd < back then -- 3955
					nd = back -- 3957
				end -- 3957
			end -- 3957
			::__continue617:: -- 3957
			i = i + 1 -- 3940
		end -- 3940
	end -- 3940
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3961
	return {x = nx, depth = nd, arrived = rem < 4} -- 3962
end -- 3866
function Play.prototype.stepScavChase(self, dt) -- 3966
	local s = self.room.scavenger -- 3967
	if s == nil then -- 3967
		return -- 3969
	end -- 3969
	local p = self.player -- 3971
	if self.passed and p.x > self.ox + 440 then -- 3971
		if self.scavChase then -- 3971
			self.scavChase = false -- 3975
			self.scavState = "back" -- 3976
			self.scavT = 0 -- 3977
		end -- 3977
		return -- 3979
	end -- 3979
	local dx = p.x - self.scavX -- 3981
	local dz = p.depth - self.scavDepth -- 3982
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 3983
	local arch = self.room.arch -- 3984
	local archDepth = arch.depth or self.room.depth -- 3985
	local underTable = self:isUnderVillageTable(p) -- 3986
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 3988
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 3993
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 3994
	local ____distracted_131 = distracted -- 3995
	if ____distracted_131 then -- 3995
		local ____temp_130 -- 3995
		if lookDir > 0 then -- 3995
			____temp_130 = p.x < self.scavX - 8 -- 3995
		else -- 3995
			____temp_130 = p.x > self.scavX + 8 -- 3995
		end -- 3995
		____distracted_131 = ____temp_130 -- 3995
	end -- 3995
	local behindBack = ____distracted_131 and dist2D > 28 -- 3995
	local hidden = underTable or behindTableOrShelf or behindBack -- 3996
	local sightRange = p.crouch and 175 or 260 -- 3997
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 3998
	if not self.scavChase then -- 3998
		if visible then -- 3998
			self.scavSee = self.scavSee + 1 -- 4001
			if self.scavSee >= 24 then -- 4001
				self.scavChase = true -- 4003
				self.scavState = "chase" -- 4004
				self.scavTargetX = p.x -- 4005
				self.scavTargetDepth = p.depth -- 4006
				self:flashSet("他看见你了", 1.2) -- 4007
			end -- 4007
		else -- 4007
			self.scavSee = 0 -- 4010
		end -- 4010
		return -- 4012
	end -- 4012
	if underTable or behindTableOrShelf then -- 4012
		self.scavSee = 0 -- 4016
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4017
		self.scavT = self.scavT - 1 -- 4018
		if self.scavT <= 0 then -- 4018
			self.scavChase = false -- 4020
			self.scavState = "back" -- 4021
			self:flashSet("他失去了目标", 1) -- 4022
		end -- 4022
		return -- 4024
	end -- 4024
	self.scavTargetX = p.x -- 4027
	self.scavTargetDepth = p.depth -- 4028
	local moved = self:moveNpcOnPlane( -- 4029
		self.scavX, -- 4029
		self.scavDepth, -- 4029
		p.x, -- 4029
		p.depth, -- 4029
		96, -- 4029
		dt, -- 4029
		14, -- 4029
		9, -- 4029
		s.h -- 4029
	) -- 4029
	self.scavX = moved.x -- 4030
	self.scavDepth = moved.depth -- 4031
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4031
		self:caught() -- 4033
		return -- 4034
	end -- 4034
end -- 3966
function Play.prototype.insideBurrow(self) -- 4038
	local p = self.player -- 4039
	local roof = FOREST_BURROW -- 4040
	local x = p.x - self.ox -- 4041
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4042
end -- 4038
function Play.prototype.stepDog(self, dt) -- 4048
	local ____temp_132 -- 4049
	if self.room.story == nil then -- 4049
		____temp_132 = nil -- 4049
	else -- 4049
		____temp_132 = self.room.story.dog -- 4049
	end -- 4049
	local dog = ____temp_132 -- 4049
	if dog == nil then -- 4049
		return -- 4051
	end -- 4051
	local p = self.player -- 4053
	local ox = self.ox -- 4054
	local ddx = p.x - self.dogX -- 4055
	local ddz = p.depth - self.dogDepth -- 4056
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4057
	local inBurrowCover = self:insideBurrow() -- 4058
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 4060
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 4061
	local sheltered = inBurrowCover or inBrushCover -- 4065
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4066
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4067
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4068
	if self.dogState == "patrol" then -- 4068
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 4070
		if self.dogX < dog.x0 then -- 4070
			self.dogX = dog.x0 -- 4072
			self.dogDir = 1 -- 4073
		elseif self.dogX > dog.x1 then -- 4073
			self.dogX = dog.x1 -- 4075
			self.dogDir = -1 -- 4076
		end -- 4076
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4078
		if math.abs(depthReturn) > 0.5 then -- 4078
			local maxD = dog.speed * 0.6 * dt -- 4080
			self.dogDepth = self.dogDepth + math.max( -- 4081
				-maxD, -- 4081
				math.min(maxD, depthReturn) -- 4081
			) -- 4081
		end -- 4081
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4083
		local twigOffsets = {235, 455, 865, 1115} -- 4084
		local nearTwig = false -- 4085
		local ti = 0 -- 4086
		do -- 4086
			ti = 0 -- 4087
			while ti < #twigOffsets do -- 4087
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4087
					nearTwig = true -- 4089
					break -- 4090
				end -- 4090
				ti = ti + 1 -- 4087
			end -- 4087
		end -- 4087
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4093
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4093
			self.dogState = "ear" -- 4095
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4096
			self.dogTargetX = p.x -- 4097
			self.dogTargetDepth = p.depth -- 4098
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4099
		end -- 4099
		return -- 4101
	end -- 4101
	if self.dogState == "ear" then -- 4101
		if sheltered then -- 4101
			self.dogState = "sniff" -- 4105
			self.dogT = 45 -- 4106
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 4107
			return -- 4108
		end -- 4108
		self.dogT = self.dogT - 1 -- 4110
		if self.dogT <= 0 then -- 4110
			self.dogState = "chase" -- 4112
			self.dogTargetX = p.x -- 4113
			self.dogTargetDepth = p.depth -- 4114
			self:flashSet("狗追来了", 1.4) -- 4115
		end -- 4115
		return -- 4117
	end -- 4117
	if self.dogState == "chase" then -- 4117
		self.dogTargetX = p.x -- 4120
		self.dogTargetDepth = p.depth -- 4121
		local moved = self:moveNpcOnPlane( -- 4122
			self.dogX, -- 4122
			self.dogDepth, -- 4122
			p.x, -- 4122
			p.depth, -- 4122
			dog.speed * 1.4, -- 4122
			dt, -- 4122
			16, -- 4122
			9, -- 4122
			38 -- 4122
		) -- 4122
		self.dogX = moved.x -- 4123
		self.dogDepth = moved.depth -- 4124
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4124
			self:caught() -- 4126
			self.dogState = "sniff" -- 4127
			self.dogT = 60 -- 4128
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4128
			self.dogState = "sniff" -- 4130
			self.dogT = 60 -- 4131
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 4132
		end -- 4132
		return -- 4134
	end -- 4134
	if self.dogState == "sniff" then -- 4134
		self.dogT = self.dogT - 1 -- 4137
		if self.dogT <= 0 then -- 4137
			self.dogState = "back" -- 4139
		end -- 4139
		return -- 4141
	end -- 4141
	local moved = self:moveNpcOnPlane( -- 4144
		self.dogX, -- 4144
		self.dogDepth, -- 4144
		dog.x0, -- 4144
		DOG_DEPTH, -- 4144
		dog.speed, -- 4144
		dt, -- 4144
		16, -- 4144
		9, -- 4144
		38 -- 4144
	) -- 4144
	self.dogX = moved.x -- 4145
	self.dogDepth = moved.depth -- 4146
	if moved.arrived then -- 4146
		self.dogX = dog.x0 -- 4148
		self.dogDepth = DOG_DEPTH -- 4149
		self.dogState = "patrol" -- 4150
	end -- 4150
end -- 4048
function Play.prototype.stepForestRoute(self) -- 4155
	local p = self.player -- 4156
	local ox = self.ox -- 4157
	if self.forestPath == "" then -- 4157
		if self:insideBurrow() then -- 4157
			self.forestPath = "burrow" -- 4160
			self.run.story.segments.forest_burrow = true -- 4161
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4162
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4163
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4163
			self.forestPath = "ditch" -- 4165
			self.run.story.segments.forest_ditch = true -- 4166
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4167
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4168
		end -- 4168
	end -- 4168
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4168
		self.waterSeen = true -- 4172
		self.run.story.segments.water_lantern = true -- 4173
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4174
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4175
	end -- 4175
end -- 4155
function Play.prototype.caught(self) -- 4179
	self.caughtT = 1 -- 4180
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4181
end -- 4179
function Play.prototype.recoverFromCaught(self) -- 4185
	local p = self.player -- 4186
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4188
	p.y = 0 -- 4189
	p.depth = 0 -- 4190
	p.depthSpeed = 0 -- 4191
	p.vy = 0 -- 4192
	p.vx = 0 -- 4193
	p.onGround = true -- 4194
	self.bottleFly = nil -- 4195
	self.bottleLandT = 0 -- 4196
	self.bottleTargetX = -1 -- 4197
	self.bottleTargetY = 0 -- 4198
	self.bottleSurfaceY = -1 -- 4199
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4199
		self.scavX = self.room.scavenger.x0 -- 4201
		self.scavDepth = SCAVENGER_DEPTH -- 4202
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4203
		self.scavState = "patrol" -- 4204
		self.scavSee = 0 -- 4205
		self.scavChase = false -- 4206
		self.scavT = 0 -- 4207
	end -- 4207
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4207
		self.dogX = self.room.story.dog.x0 -- 4210
		self.dogDepth = DOG_DEPTH -- 4211
		self.dogTargetDepth = DOG_DEPTH -- 4212
		self.dogState = "patrol" -- 4213
		self.dogT = 0 -- 4214
	end -- 4214
	self.cam.x = p.x -- 4216
	self.cam.y = p.y + CAM_LOOK_UP -- 4217
	self:flashSet("回到安全点", 1.2) -- 4218
end -- 4185
function Play.prototype.updateGate(self) -- 4222
	if self.room.key ~= "checkpoint" then -- 4222
		self.gateOpen = false -- 4224
		return -- 4225
	end -- 4225
	local function inZone(x) -- 4227
		return x >= self.ox + 792 -- 4227
	end -- 4227
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4228
end -- 4222
function Play.prototype.addItem(self, kind) -- 4234
	local inv = self.run.inventory -- 4235
	if kind == "shield" then -- 4235
		if inv.shield >= TOOL_CAP then -- 4235
			return false -- 4238
		end -- 4238
		inv.shield = inv.shield + 1 -- 4240
		return true -- 4241
	end -- 4241
	if kind == "wedge" then -- 4241
		if inv.wedge >= CONSUMABLE_CAP then -- 4241
			return false -- 4245
		end -- 4245
		inv.wedge = inv.wedge + 1 -- 4247
		return true -- 4248
	end -- 4248
	if kind == "ammo" then -- 4248
		if inv.ammo >= CONSUMABLE_CAP then -- 4248
			return false -- 4252
		end -- 4252
		inv.ammo = inv.ammo + 1 -- 4254
		return true -- 4255
	end -- 4255
	if kind == "scrap" then -- 4255
		inv.scrap = inv.scrap + 1 -- 4259
		return true -- 4260
	end -- 4260
	if kind == "wood" then -- 4260
		inv.wood = inv.wood + 1 -- 4263
		return true -- 4264
	end -- 4264
	if kind == "bell" then -- 4264
		inv.bell = inv.bell + 1 -- 4267
		return true -- 4268
	end -- 4268
	if kind == "pass" then -- 4268
		inv.pass = inv.pass + 1 -- 4271
		return true -- 4272
	end -- 4272
	if kind == "quickbelt" then -- 4272
		inv.quickbelt = inv.quickbelt + 1 -- 4275
		return true -- 4276
	end -- 4276
	return false -- 4278
end -- 4234
function Play.prototype.findBox(self, id) -- 4281
	local i = 0 -- 4282
	do -- 4282
		i = 0 -- 4283
		while i < #self.boxes do -- 4283
			if self.boxes[i + 1].id == id then -- 4283
				return self.boxes[i + 1] -- 4285
			end -- 4285
			i = i + 1 -- 4283
		end -- 4283
	end -- 4283
	return nil -- 4288
end -- 4281
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4292
	return math.max( -- 4293
		6, -- 4293
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4293
	) -- 4293
end -- 4292
function Play.prototype.canCraftWedgeFromScrap(self) -- 4297
	local inv = self.run.inventory -- 4298
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4299
end -- 4297
function Play.prototype.getTacticalItemAction(self) -- 4305
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4305
		return nil -- 4311
	end -- 4311
	local inv = self.run.inventory -- 4313
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4313
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4315
	end -- 4315
	if self.reloadOpen then -- 4315
		return nil -- 4318
	end -- 4318
	if inv.wedge > 0 then -- 4318
		if self:findWedgeTarget() ~= nil then -- 4318
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4322
		end -- 4322
		if self:isEscortRoom() then -- 4322
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4325
		end -- 4325
	end -- 4325
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 4328
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4328
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4332
	end -- 4332
	if inv.pass > 0 and self.run.joined == false then -- 4332
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4335
	end -- 4335
	return nil -- 4337
end -- 4305
function Play.prototype.useTacticalItem(self) -- 4341
	local action = self:getTacticalItemAction() -- 4342
	if action == nil then -- 4342
		return false -- 4344
	end -- 4344
	local inv = self.run.inventory -- 4346
	if action.kind == "ammo" then -- 4346
		return self:useAmmoPack() -- 4348
	end -- 4348
	if action.kind == "wedge_reinforce" then -- 4348
		local w = self:findWedgeTarget() -- 4351
		if w == nil then -- 4351
			return false -- 4352
		end -- 4352
		local ____opt_133 = w.breakable -- 4352
		local extraHp = (____opt_133 and ____opt_133.wedgeHp or 1) + self:talentRank("salvage") -- 4353
		if w.breakable ~= nil then -- 4353
			local ____w_breakable_135, ____hp_136 = w.breakable, "hp" -- 4353
			____w_breakable_135[____hp_136] = ____w_breakable_135[____hp_136] + extraHp -- 4355
		end -- 4355
		inv.wedge = inv.wedge - 1 -- 4357
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4358
		self:flashSet( -- 4360
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4360
			1.2 -- 4360
		) -- 4360
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4361
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4362
		return true -- 4363
	end -- 4363
	if action.kind == "wedge_place" then -- 4363
		local p = self.player -- 4366
		local wx = math.max( -- 4367
			self.room.minX + 64, -- 4367
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4367
		) -- 4367
		local hp = 1 + self:talentRank("salvage") -- 4368
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4369
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4370
		local ____self_boxes_137 = self.boxes -- 4370
		____self_boxes_137[#____self_boxes_137 + 1] = { -- 4371
			x0 = wx - 12, -- 4372
			x1 = wx + 12, -- 4373
			y0 = p.y, -- 4374
			y1 = p.y + 48, -- 4375
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4376
			label = "立起的木楔掩体", -- 4377
			id = wid, -- 4378
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4379
		} -- 4379
		inv.wedge = inv.wedge - 1 -- 4381
		self:flashSet( -- 4382
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4382
			1.2 -- 4382
		) -- 4382
		self:log("立木楔掩体") -- 4383
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4384
		return true -- 4385
	end -- 4385
	if action.kind == "shield" then -- 4385
		local p = self.player -- 4388
		local shHp = 1 + self:talentRank("salvage") -- 4389
		self.bracedShield = { -- 4390
			x = p.x + p.facing * 26, -- 4390
			y = p.y, -- 4390
			w = 30, -- 4390
			h = 64, -- 4390
			hp = shHp -- 4390
		} -- 4390
		local ____self_boxes_138 = self.boxes -- 4390
		____self_boxes_138[#____self_boxes_138 + 1] = { -- 4391
			x0 = self.bracedShield.x - 15, -- 4392
			x1 = self.bracedShield.x + 15, -- 4392
			y0 = p.y, -- 4393
			y1 = p.y + 64, -- 4393
			depth = {min = -46, max = 46}, -- 4393
			label = "架起的残盾", -- 4393
			id = "braced_shield", -- 4393
			soft = true -- 4394
		} -- 4394
		inv.shield = inv.shield - 1 -- 4396
		self:flashSet( -- 4397
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4397
			1.2 -- 4397
		) -- 4397
		self:log("架残盾") -- 4398
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4399
		return true -- 4400
	end -- 4400
	if action.kind == "pass" then -- 4400
		inv.pass = inv.pass - 1 -- 4403
		self.run.joined = true -- 4404
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4405
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4406
		return true -- 4407
	end -- 4407
	return false -- 4409
end -- 4341
function Play.prototype.findWedgeTarget(self) -- 4413
	local best = nil -- 4414
	local bestD = 0 -- 4415
	local i = 0 -- 4416
	do -- 4416
		i = 0 -- 4417
		while i < #self.boxes do -- 4417
			do -- 4417
				local b = self.boxes[i + 1] -- 4418
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4418
					goto __continue704 -- 4420
				end -- 4420
				local ____temp_141 = b.id ~= nil -- 4422
				if ____temp_141 then -- 4422
					local ____opt_139 = self.run.props[b.id] -- 4422
					____temp_141 = (____opt_139 and ____opt_139.wedge) == true -- 4422
				end -- 4422
				if ____temp_141 then -- 4422
					goto __continue704 -- 4423
				end -- 4423
				if not self:nearBox(b, 26) then -- 4423
					goto __continue704 -- 4426
				end -- 4426
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4428
				if best == nil or d < bestD then -- 4428
					best = b -- 4430
					bestD = d -- 4431
				end -- 4431
			end -- 4431
			::__continue704:: -- 4431
			i = i + 1 -- 4417
		end -- 4417
	end -- 4417
	return best -- 4434
end -- 4413
function Play.prototype.stepCraft(self, input) -- 4442
	local inv = self.run.inventory -- 4443
	local required = math.max( -- 4444
		6, -- 4444
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4444
	) -- 4444
	if self.craftT > 0 then -- 4444
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4444
			self.craftT = 0 -- 4448
			self:flashSet("制作中断", 0.8) -- 4449
			return true -- 4450
		end -- 4450
		self.craftT = self.craftT + 1 -- 4452
		if self.craftT >= required then -- 4452
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4452
				inv.scrap = inv.scrap - 1 -- 4455
				inv.wedge = inv.wedge + 1 -- 4456
				self:flashSet("制得木楔", 1.2) -- 4457
				self:log("制木楔") -- 4458
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4459
			end -- 4459
			self.craftT = 0 -- 4461
		end -- 4461
		return true -- 4463
	end -- 4463
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4463
		self.craftT = 1 -- 4466
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4467
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4468
		return true -- 4469
	end -- 4469
	return false -- 4471
end -- 4442
function Play.prototype.nearBox(self, b, reach) -- 4474
	local p = self.player -- 4475
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4476
end -- 4474
function Play.prototype.nearbyCampaignMechanism(self) -- 4482
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4482
		return nil -- 4483
	end -- 4483
	local p = self.player -- 4484
	local best = nil -- 4485
	local bestD = 1000000000 -- 4486
	local i = 0 -- 4487
	do -- 4487
		i = 0 -- 4488
		while i < #self.boxes do -- 4488
			do -- 4488
				local b = self.boxes[i + 1] -- 4489
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4489
					goto __continue719 -- 4491
				end -- 4491
				if not self:nearBox(b, b.interact.reach or 27) then -- 4491
					goto __continue719 -- 4494
				end -- 4494
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4496
				if d < bestD then -- 4496
					bestD = d -- 4498
					best = b -- 4499
				end -- 4499
			end -- 4499
			::__continue719:: -- 4499
			i = i + 1 -- 4488
		end -- 4488
	end -- 4488
	return best -- 4502
end -- 4482
function Play.prototype.stepCampaign(self, dt, input) -- 4506
	local wr = self.room -- 4507
	local p = self.player -- 4508
	if self.reloadT > 0 then -- 4508
		self.reloadT = self.reloadT - 1 -- 4510
	end -- 4510
	if self.bracedShield ~= nil then -- 4510
		self.bracedShield.x = p.x + p.facing * 26 -- 4514
		self.bracedShield.y = p.y -- 4515
		local shBox = __TS__ArrayFind( -- 4516
			self.boxes, -- 4516
			function(____, b) return b.id == "braced_shield" end -- 4516
		) -- 4516
		if shBox ~= nil then -- 4516
			shBox.x0 = self.bracedShield.x - 15 -- 4518
			shBox.x1 = self.bracedShield.x + 15 -- 4519
			shBox.y0 = self.bracedShield.y -- 4520
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4521
		end -- 4521
	end -- 4521
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 4521
		self.run.route = "drygoods" -- 4527
		local ____self_run_144 = self.run -- 4528
		local ____opt_142 = self.run.props.s2_board -- 4528
		____self_run_144.joined = (____opt_142 and ____opt_142.broken) == true -- 4528
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 4529
		self:log("转布行线") -- 4530
	end -- 4530
	if wr.key == "escort3" then -- 4530
		if input.interact.pressed and self:inCraftBenchReach() then -- 4530
			self:openCraftBench() -- 4536
			return -- 4537
		end -- 4537
		local ____temp_147 = self.storyRoute == "soldier" -- 4539
		if ____temp_147 then -- 4539
			local ____opt_145 = self.run.story.talents -- 4539
			____temp_147 = (____opt_145 and ____opt_145.deferred) == true -- 4539
		end -- 4539
		if ____temp_147 and p.x >= wr.minX + 940 then -- 4539
			self:triggerDeferredEscort3Draft() -- 4540
		end -- 4540
	end -- 4540
	local i = 0 -- 4544
	do -- 4544
		i = 0 -- 4545
		while i < #self.pickups do -- 4545
			do -- 4545
				local pk = self.pickups[i + 1] -- 4546
				if self.run.taken[pk.id] == true then -- 4546
					goto __continue733 -- 4548
				end -- 4548
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4550
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4551
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4551
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4553
					goto __continue733 -- 4554
				end -- 4554
				if not self:addItem(pk.kind) then -- 4554
					if not self.rejectedPickupsInReach[pk.id] then -- 4554
						self.rejectedPickupsInReach[pk.id] = true -- 4559
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4560
						self:log("满包拒绝 " .. pk.kind) -- 4561
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4562
					end -- 4562
					goto __continue733 -- 4564
				end -- 4564
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4566
				self.run.taken[pk.id] = true -- 4567
				self:flashSet("拾取 " .. pk.label, 1) -- 4568
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4569
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4570
			end -- 4570
			::__continue733:: -- 4570
			i = i + 1 -- 4545
		end -- 4545
	end -- 4545
	self.calmConsumed = false -- 4573
	local ____temp_153 = self.partner.alive and self.run.joined -- 4574
	if ____temp_153 then -- 4574
		local ____opt_148 = self.room.campaign -- 4574
		local ____temp_152 = (____opt_148 and ____opt_148.chapter) == "S" -- 4575
		if not ____temp_152 then -- 4575
			local ____opt_150 = self.room.campaign -- 4575
			____temp_152 = (____opt_150 and ____opt_150.chapter) == "C" -- 4575
		end -- 4575
		____temp_153 = ____temp_152 -- 4574
	end -- 4574
	if ____temp_153 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4574
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4577
		local hadK1 = self.escort.knock1 -- 4578
		local hadK2 = self.escort.knock2 -- 4579
		self.calmConsumed = self.escort:update( -- 4580
			input, -- 4580
			p.x, -- 4580
			p.facing, -- 4580
			self.partner.x, -- 4580
			dist -- 4580
		) -- 4580
		if not hadK1 and self.escort.knock1 then -- 4580
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4582
		end -- 4582
		if not hadK2 and self.escort.knock2 then -- 4582
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4585
		end -- 4585
		self.partner.crouch = self.escort.crouchPose -- 4587
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4588
	end -- 4588
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4590
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4590
		self:campaignInteract() -- 4592
	end -- 4592
	self:stepCampaignCart(dt, input) -- 4594
	self:stepCampaignGoal() -- 4595
	self:campaignCheckpoint() -- 4596
end -- 4506
function Play.prototype.campaignCheckpoint(self) -- 4600
	local i = 0 -- 4601
	do -- 4601
		i = 0 -- 4602
		while i < #self.room.marks do -- 4602
			do -- 4602
				local m = self.room.marks[i + 1] -- 4603
				if m.kind ~= 0 then -- 4603
					goto __continue744 -- 4605
				end -- 4605
				local dx = self.player.x - m.x -- 4607
				local dy = self.player.y - m.y -- 4608
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4608
					self.checkpoint = m.x -- 4610
					self:captureCheckpoint(m.x) -- 4611
					self:flashSet("检查点", 1) -- 4612
				end -- 4612
			end -- 4612
			::__continue744:: -- 4612
			i = i + 1 -- 4602
		end -- 4602
	end -- 4602
end -- 4600
function Play.prototype.campaignInteract(self) -- 4618
	local b = self:nearbyCampaignMechanism() -- 4619
	if b ~= nil then -- 4619
		self:useInteract(b) -- 4621
		return -- 4622
	end -- 4622
	if self:useTacticalItem() then -- 4622
		return -- 4625
	end -- 4625
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4627
end -- 4618
function Play.prototype.useInteract(self, b) -- 4630
	local kind = b.interact == nil and "" or b.interact.kind -- 4631
	local wr = self.room -- 4632
	if kind == "open_board" then -- 4632
		b.broken = true -- 4634
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4635
		for ____, cover in ipairs(self.boxes) do -- 4636
			if cover.id == "s2_board_cover" then -- 4636
				cover.broken = false -- 4638
				cover.hidden = false -- 4639
			end -- 4639
		end -- 4639
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4642
		self.run.joined = true -- 4643
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4644
		self:log("放下窗板") -- 4645
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4646
		return -- 4647
	end -- 4647
	if kind == "lower_curtain" then -- 4647
		for ____, curtain in ipairs(self.boxes) do -- 4650
			if curtain.id == "c2_curtain" then -- 4650
				curtain.broken = false -- 4652
				curtain.hidden = false -- 4653
			end -- 4653
		end -- 4653
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4656
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4657
		self:log("放下木帘") -- 4658
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4659
		return -- 4660
	end -- 4660
	if kind == "raise_latch" then -- 4660
		if wr.key == "c2-granary" and not self.cartDocked then -- 4660
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4664
			return -- 4665
		end -- 4665
		b.broken = true -- 4667
		self.objectiveDone = true -- 4668
		if wr.key == "c1-yard" then -- 4668
			self.run.c1Latch = true -- 4671
			self.run.joined = true -- 4672
			for ____, door in ipairs(self.boxes) do -- 4673
				if door.id == "c1_door" then -- 4673
					door.broken = true -- 4675
				end -- 4675
			end -- 4675
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4678
		else -- 4678
			self.run.c2Latch = true -- 4680
			self.run.joined = true -- 4681
		end -- 4681
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4683
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4684
		self:log("抬闩") -- 4685
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4686
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4687
	end -- 4687
end -- 4630
function Play.prototype.stepCampaignCart(self, dt, input) -- 4692
	local wr = self.room -- 4693
	local c = wr.cart -- 4694
	if c.bodyW <= 0 then -- 4694
		return -- 4696
	end -- 4696
	local p = self.player -- 4698
	local handleX = self.cartAxle + c.handleOffset -- 4699
	if not self.gripping then -- 4699
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4699
			self.gripping = true -- 4703
			self:flashSet("握住车柄 · 往右推车", 1) -- 4704
		end -- 4704
		return -- 4706
	end -- 4706
	if input.interact.pressed then -- 4706
		self.gripping = false -- 4709
		self:flashSet("松手", 0.5) -- 4710
		return -- 4711
	end -- 4711
	if not self.cartDocked then -- 4711
		if input.moveX ~= 0 and not self:stuckCart() then -- 4711
			self.cartAxle = math.max( -- 4715
				c.startX, -- 4715
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4715
			) -- 4715
		end -- 4715
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4715
			self.cartExposed = true -- 4720
			local gun = nil -- 4721
			local gi = 0 -- 4722
			do -- 4722
				gi = 0 -- 4723
				while gi < #self.enemies do -- 4723
					local e = self.enemies[gi + 1] -- 4724
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4724
						gun = e -- 4726
						break -- 4727
					end -- 4727
					gi = gi + 1 -- 4723
				end -- 4723
			end -- 4723
			if gun ~= nil then -- 4723
				self:campaignEnemyFire(gun) -- 4731
			end -- 4731
		end -- 4731
		p.x = self.cartAxle + c.handleOffset -- 4734
		p.y = c.baseY -- 4735
		p.depth = c.depth or 0 -- 4736
		p.vx = 0 -- 4737
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4737
			self.cartAxle = c.endX -- 4739
			self.cartDocked = true -- 4740
			self.gripping = false -- 4741
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4742
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4743
			self:flashSet("车轮入窝", 1.2) -- 4744
			self:log("车轮入窝") -- 4745
		end -- 4745
	end -- 4745
end -- 4692
function Play.prototype.stuckCart(self) -- 4751
	local i = 0 -- 4752
	do -- 4752
		i = 0 -- 4753
		while i < #self.boxes do -- 4753
			do -- 4753
				local b = self.boxes[i + 1] -- 4754
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4754
					goto __continue781 -- 4756
				end -- 4756
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4758
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4758
					return true -- 4760
				end -- 4760
			end -- 4760
			::__continue781:: -- 4760
			i = i + 1 -- 4753
		end -- 4753
	end -- 4753
	return false -- 4763
end -- 4751
function Play.prototype.stepCampaignGoal(self) -- 4767
	local wr = self.room -- 4768
	local c = wr.campaign -- 4769
	if c == nil then -- 4769
		return -- 4771
	end -- 4771
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4771
		self.objectiveDone = true -- 4774
	end -- 4774
	if c.goal == "reach_exit" then -- 4774
		self.objectiveDone = true -- 4777
	end -- 4777
	if not self.objectiveDone then -- 4777
		return -- 4780
	end -- 4780
	local p = self.player -- 4782
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4783
	if p.x < c.exitX then -- 4783
		return -- 4785
	end -- 4785
	if not partnerOk then -- 4785
		if self.flash == "" then -- 4785
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 4789
		end -- 4789
		return -- 4791
	end -- 4791
	if self.run.story.segments[wr.key] ~= true then -- 4791
		self.run.story.segments[wr.key] = true -- 4795
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4796
	end -- 4796
	if wr.key == "escort5" then -- 4796
		self.escortDone = true -- 4800
		self.run.story.escortDone = true -- 4801
	end -- 4801
	if c.next ~= nil and c.next ~= "" then -- 4801
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4804
		self:flashSet("过关 · " .. c.next, 1.2) -- 4805
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4805
		self:requestRoom("gate", "军粮棚出口") -- 4808
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4809
	elseif not self.run.finished then -- 4809
		self.run.finished = true -- 4811
		self:flashSet( -- 4812
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4812
			2 -- 4812
		) -- 4812
		self:log("军粮棚清完 · 回城门") -- 4813
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4814
	end -- 4814
end -- 4767
function Play.prototype.stepCampaignPartner(self, dt) -- 4819
	local a = self.partner -- 4820
	local wr = self.room -- 4821
	local cp = wr.companion -- 4822
	if not a.alive then -- 4822
		return -- 4824
	end -- 4824
	local p = self.player -- 4826
	if self.craftBench.active then -- 4826
		a.vx = 0 -- 4829
		a.depthSpeed = 0 -- 4830
		return -- 4831
	end -- 4831
	if self.escort.stopped then -- 4831
		a.vx = 0 -- 4835
		a.depthSpeed = 0 -- 4836
		a.crouch = true -- 4837
		a.h = CHILD_CROUCH_H -- 4838
		self:fallY(a, dt) -- 4839
		return -- 4840
	end -- 4840
	local wait = false -- 4842
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4843
	local targetDepth = p.depth -- 4844
	if self.run.joined == false then -- 4844
		wait = true -- 4846
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4847
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4848
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4848
		wait = true -- 4850
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4851
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4852
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4852
		wait = true -- 4854
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4855
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4856
	end -- 4856
	local bypass = cp and cp.groundBypass -- 4858
	if bypass ~= nil then -- 4858
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4858
			targetX = math.min( -- 4862
				targetX, -- 4862
				math.max(a.x, p.x - 52) -- 4862
			) -- 4862
		end -- 4862
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4864
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4867
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4868
		local lastDepth = a.depth -- 4869
		local lastX = a.x -- 4870
		a.h = CHILD_H -- 4871
		a.crouch = false -- 4872
		self:slideDepth( -- 4873
			a, -- 4873
			math.max( -- 4873
				-depthStep, -- 4873
				math.min(depthStep, walkDepth - lastDepth) -- 4873
			) -- 4873
		) -- 4873
		local dx = targetX - a.x -- 4874
		if math.abs(dx) > (wait and 18 or 74) then -- 4874
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4876
			a.facing = dx > 0 and 1 or -1 -- 4877
			self:slideX( -- 4878
				a, -- 4878
				a.facing * math.min( -- 4878
					math.abs(dx), -- 4878
					speed * dt -- 4878
				) -- 4878
			) -- 4878
		end -- 4878
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4880
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4881
		self:fallY(a, dt) -- 4882
		return -- 4883
	end -- 4883
	local dx = targetX - a.x -- 4885
	local stopTol = wait and 18 or 74 -- 4886
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 4887
	local ____temp_158 -- 4888
	if moveDir ~= 0 then -- 4888
		____temp_158 = self:findBlockingHighBox(a, moveDir) -- 4888
	else -- 4888
		____temp_158 = nil -- 4888
	end -- 4888
	local highBlocker = ____temp_158 -- 4888
	if self.partnerStuck > 0.3 then -- 4888
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4891
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4892
		self:slideDepth(a, laneDepth - a.depth) -- 4893
		self:slideX(a, a.facing * 12) -- 4894
		self.partnerLaneHold = 1.1 -- 4895
		self.partnerStuck = 0 -- 4896
	end -- 4896
	if self.partnerLaneHold > 0 then -- 4896
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4899
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4900
	elseif highBlocker ~= nil then -- 4900
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 4902
		if bypassDepth ~= nil then -- 4902
			targetDepth = bypassDepth -- 4904
		end -- 4904
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 4904
		targetDepth = a.depth -- 4907
	end -- 4907
	local dz = targetDepth - a.depth -- 4909
	if math.abs(dz) > 2 then -- 4909
		local prevD = a.depth -- 4911
		local step = math.max( -- 4912
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4912
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4912
		) -- 4912
		self:slideDepth(a, step) -- 4913
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 4914
	else -- 4914
		a.depthSpeed = 0 -- 4916
	end -- 4916
	if moveDir ~= 0 then -- 4916
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4919
		local before = a.x -- 4920
		a.vx = moveDir * speed -- 4921
		a.facing = moveDir -- 4922
		self:slideX(a, a.vx * dt) -- 4923
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 4923
			a.vy = CHILD_JUMP -- 4926
			a.onGround = false -- 4927
		end -- 4927
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4929
	else -- 4929
		a.vx = 0 -- 4931
		self.partnerStuck = 0 -- 4932
	end -- 4932
	a.h = CHILD_H -- 4934
	a.crouch = false -- 4935
	self:fallY(a, dt) -- 4936
end -- 4819
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4940
	local p = self.player -- 4941
	local i = 0 -- 4942
	do -- 4942
		i = 0 -- 4943
		while i < #self.enemies and not self.escortFailed do -- 4943
			do -- 4943
				local e = self.enemies[i + 1] -- 4944
				if e.kind == "target" then -- 4944
					if not e.alive then -- 4944
						if e.hitT > 0 then -- 4944
							e.hitT = e.hitT - dt -- 4949
						end -- 4949
						if e.hitT <= 0 then -- 4949
							e.alive = true -- 4952
							e.hitT = 0 -- 4953
						end -- 4953
					end -- 4953
					goto __continue819 -- 4956
				end -- 4956
				if not e.alive then -- 4956
					goto __continue819 -- 4959
				end -- 4959
				if e.kind == "breaker" then -- 4959
					self:stepBreaker(e, dt) -- 4962
					goto __continue819 -- 4963
				end -- 4963
				if e.kind == "shield" then -- 4963
					self:stepShield(e, dt, input) -- 4966
					goto __continue819 -- 4967
				end -- 4967
				local dx = e.x - p.x -- 4970
				if not e.awake then -- 4970
					if math.abs(dx) > 520 then -- 4970
						goto __continue819 -- 4973
					end -- 4973
					e.awake = true -- 4975
					e.fireCd = 48 -- 4976
					goto __continue819 -- 4977
				end -- 4977
				if math.abs(dx) > ENEMY_RANGE then -- 4977
					goto __continue819 -- 4980
				end -- 4980
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4980
					goto __continue819 -- 4985
				end -- 4985
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4985
					goto __continue819 -- 4988
				end -- 4988
				if self:blockedShot(e, p) then -- 4988
					if e.warnT > 0 then -- 4988
						e.warnT = 0 -- 4994
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4995
					end -- 4995
					goto __continue819 -- 4997
				end -- 4997
				if e.warnT > 0 then -- 4997
					e.warnT = e.warnT - 1 -- 5000
					if e.warnT <= 0 then -- 5000
						self:campaignEnemyFire(e) -- 5002
					end -- 5002
				elseif e.fireCd > 0 then -- 5002
					e.fireCd = e.fireCd - 1 -- 5005
					if e.fireCd <= 0 then -- 5005
						e.warnT = WARN_TICKS -- 5007
					end -- 5007
				else -- 5007
					e.fireCd = 40 -- 5010
				end -- 5010
			end -- 5010
			::__continue819:: -- 5010
			i = i + 1 -- 4943
		end -- 4943
	end -- 4943
end -- 4940
function Play.prototype.blockedShot(self, e, p) -- 5016
	local eDepth = e.depth or 0 -- 5017
	local ex = e.x -- 5018
	local ey = e.y + e.h * 0.62 -- 5020
	local px = p.x -- 5021
	local py = p.y + p.h * 0.55 -- 5022
	local dx = px - ex -- 5023
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5024
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5025
	if len < 0.01 then -- 5025
		return false -- 5027
	end -- 5027
	local ray = { -- 5031
		x = ex, -- 5032
		y = ey, -- 5032
		dx = dx / len, -- 5033
		dy = (py - ey) / len, -- 5033
		depth = eDepth, -- 5034
		dDepth = (p.depth - eDepth) / len -- 5034
	} -- 5034
	local best = -1 -- 5036
	local j = 0 -- 5037
	do -- 5037
		j = 0 -- 5038
		while j < #self.boxes do -- 5038
			do -- 5038
				local b = self.boxes[j + 1] -- 5039
				if b.broken == true or b.passable == true or b.hidden == true then -- 5039
					goto __continue842 -- 5041
				end -- 5041
				if b.id == "braced_shield" then -- 5041
					goto __continue842 -- 5046
				end -- 5046
				local t = hitBox(ray, b) -- 5048
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5048
					best = t -- 5052
				end -- 5052
			end -- 5052
			::__continue842:: -- 5052
			j = j + 1 -- 5038
		end -- 5038
	end -- 5038
	return best >= 0 -- 5055
end -- 5016
function Play.prototype.campaignEnemyFire(self, e) -- 5058
	local p = self.player -- 5059
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5060
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5060
		local ____self_bracedShield_159, ____hp_160 = self.bracedShield, "hp" -- 5060
		____self_bracedShield_159[____hp_160] = ____self_bracedShield_159[____hp_160] - 1 -- 5062
		if self.bracedShield.hp <= 0 then -- 5062
			self.boxes = __TS__ArrayFilter( -- 5064
				self.boxes, -- 5064
				function(____, b) return b.id ~= "braced_shield" end -- 5064
			) -- 5064
			self.bracedShield = nil -- 5065
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5066
		else -- 5066
			self:flashSet( -- 5068
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5068
				1 -- 5068
			) -- 5068
		end -- 5068
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5070
		return -- 5071
	end -- 5071
	if self:blockedShot(e, p) then -- 5071
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5074
		return -- 5075
	end -- 5075
	local cover = self:blockedByCover(e, p) -- 5077
	if cover ~= nil and self.coverHug then -- 5077
		self.coveredFlash = 0.5 -- 5079
		self:flashSet("掩体挡下", 0.6) -- 5080
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5081
		return -- 5086
	end -- 5086
	if self.invulnT > 0 then -- 5086
		return -- 5089
	end -- 5089
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5091
	self.craftT = 0 -- 5092
	self.hp = self.hp - 1 -- 5093
	self:emit("actorHit", { -- 5094
		target = "player", -- 5094
		amount = 1, -- 5094
		hp = self.hp, -- 5094
		maxHp = self.maxHp, -- 5094
		enemyX = e.x -- 5094
	}) -- 5094
	self:flashSet( -- 5095
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5095
		0.8 -- 5095
	) -- 5095
	if self.hp <= 0 then -- 5095
		self:campaignFailed() -- 5097
	end -- 5097
end -- 5058
function Play.prototype.stepShield(self, e, dt, input) -- 5102
	local p = self.player -- 5103
	local dx = p.x - e.x -- 5104
	local adx = math.abs(dx) -- 5105
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5108
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5109
	if adx > 44 then -- 5109
		local before = e.x -- 5111
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5112
		local nextX = math.max( -- 5113
			self.room.minX + 16, -- 5113
			math.min(self.room.maxX - 16, e.x + stepX) -- 5113
		) -- 5113
		if not self:enemyBlockedAtX(e, nextX) then -- 5113
			e.x = nextX -- 5115
		end -- 5115
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5115
			e.depth = math.max( -- 5119
				-32, -- 5119
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5119
			) -- 5119
		end -- 5119
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5119
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5124
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5125
		if not rollDodges and self.invulnT <= 0 then -- 5125
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5127
			self.craftT = 0 -- 5128
			self.hp = self.hp - 1 -- 5129
			self:emit("actorHit", { -- 5130
				target = "player", -- 5130
				amount = 1, -- 5130
				hp = self.hp, -- 5130
				maxHp = self.maxHp, -- 5130
				enemyX = e.x -- 5130
			}) -- 5130
			self:flashSet( -- 5131
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5131
				0.8 -- 5131
			) -- 5131
			if self.hp <= 0 then -- 5131
				self:campaignFailed() -- 5133
				return -- 5134
			end -- 5134
		end -- 5134
		e.swingT = 70 -- 5137
	end -- 5137
	if (e.swingT or 0) > 0 then -- 5137
		e.swingT = (e.swingT or 0) - 1 -- 5140
	end -- 5140
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5140
		local dd = p.depth - (e.depth or 0) -- 5143
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5144
	end -- 5144
end -- 5102
function Play.prototype.stepBreaker(self, e, dt) -- 5149
	local p = self.player -- 5150
	if e.awake ~= true then -- 5150
		if math.abs(p.x - e.x) < 560 then -- 5150
			e.awake = true -- 5153
		else -- 5153
			return -- 5155
		end -- 5155
	end -- 5155
	local target = nil -- 5158
	local bestD = 1000000000 -- 5159
	local i = 0 -- 5160
	do -- 5160
		i = 0 -- 5161
		while i < #self.boxes do -- 5161
			do -- 5161
				local b = self.boxes[i + 1] -- 5162
				if b.breakable == nil or b.broken == true then -- 5162
					goto __continue869 -- 5164
				end -- 5164
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5166
				if d < bestD then -- 5166
					bestD = d -- 5168
					target = b -- 5169
				end -- 5169
			end -- 5169
			::__continue869:: -- 5169
			i = i + 1 -- 5161
		end -- 5161
	end -- 5161
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5172
	local dx = tx - e.x -- 5173
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5174
	if math.abs(dx) > reach then -- 5174
		local before = e.x -- 5176
		local nextX = math.max( -- 5177
			self.room.minX + 16, -- 5177
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5177
		) -- 5177
		if not self:enemyBlockedAtX(e, nextX) then -- 5177
			e.x = nextX -- 5179
		end -- 5179
		if math.abs(e.x - before) < 0.3 then -- 5179
			e.depth = math.max( -- 5182
				-32, -- 5182
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5182
			) -- 5182
		end -- 5182
	elseif (e.swingT or 0) <= 0 then -- 5182
		e.swingT = 64 -- 5185
		if target ~= nil then -- 5185
			self:damageProp(target, 2) -- 5187
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5187
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5190
			self.craftT = 0 -- 5191
			self.hp = self.hp - 1 -- 5192
			self:emit("actorHit", { -- 5193
				target = "player", -- 5193
				amount = 1, -- 5193
				hp = self.hp, -- 5193
				maxHp = self.maxHp, -- 5193
				enemyX = e.x -- 5193
			}) -- 5193
			self:flashSet("破障手近身", 0.8) -- 5194
			if self.hp <= 0 then -- 5194
				self:campaignFailed() -- 5196
				return -- 5197
			end -- 5197
		end -- 5197
	end -- 5197
	if (e.swingT or 0) > 0 then -- 5197
		e.swingT = (e.swingT or 0) - 1 -- 5202
	end -- 5202
end -- 5149
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5207
	local half = e.w * 0.5 -- 5208
	local d = e.depth or 0 -- 5209
	local i = 0 -- 5210
	do -- 5210
		i = 0 -- 5211
		while i < #self.boxes do -- 5211
			do -- 5211
				local b = self.boxes[i + 1] -- 5212
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5212
					goto __continue882 -- 5214
				end -- 5214
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5214
					goto __continue882 -- 5217
				end -- 5217
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5217
					return true -- 5220
				end -- 5220
			end -- 5220
			::__continue882:: -- 5220
			i = i + 1 -- 5211
		end -- 5211
	end -- 5211
	return false -- 5223
end -- 5207
function Play.prototype.campaignFailed(self) -- 5226
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5226
		if self.escortFailed then -- 5226
			return -- 5231
		end -- 5231
		if self.useEscortDeathSummary then -- 5231
			local story = self.run.story -- 5233
			local st = story.talents -- 5234
			local ranksCopy = { -- 5235
				vitality = st and st.ranks.vitality or 0, -- 5236
				guard = st and st.ranks.guard or 0, -- 5237
				stride = st and st.ranks.stride or 0, -- 5238
				focus = st and st.ranks.focus or 0, -- 5239
				push_force = st and st.ranks.push_force or 0, -- 5240
				echo_wide = st and st.ranks.echo_wide or 0, -- 5241
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5242
				salvage = st and st.ranks.salvage or 0 -- 5243
			} -- 5243
			local cleared = 0 -- 5245
			local segKeys = { -- 5246
				"escort1", -- 5246
				"escort2", -- 5246
				"escort3", -- 5246
				"escort4", -- 5246
				"escort5" -- 5246
			} -- 5246
			local si = 0 -- 5247
			do -- 5247
				si = 0 -- 5248
				while si < #segKeys do -- 5248
					if story.segments[segKeys[si + 1]] == true then -- 5248
						cleared = cleared + 1 -- 5250
					end -- 5250
					si = si + 1 -- 5248
				end -- 5248
			end -- 5248
			self.escortFailed = true -- 5253
			self.escortFailedTicks = 0 -- 5254
			self.talentModalActive = false -- 5255
			self.craftBench.active = false -- 5256
			self.reloadT = 0 -- 5257
			self:closeReloadPuzzle() -- 5258
			self.gripping = false -- 5259
			self.escortSummary = { -- 5260
				roomKey = self.room.key, -- 5261
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5262
				seed = st ~= nil and st.randomState or self.run.seed, -- 5263
				equippedWeapon = self.equippedWeapon, -- 5264
				segmentsCleared = cleared, -- 5265
				ranks = ranksCopy -- 5266
			} -- 5266
			self:resetEscortAttempt() -- 5268
			self:flashSet("折返山道 · 重整再赴", 2) -- 5269
			self:log("男主线折返 · 展示小结") -- 5270
			self:emit("campaignFailed", { -- 5271
				room = self.room.key, -- 5272
				hp = 0, -- 5272
				maxHp = self.maxHp, -- 5272
				reset = true, -- 5273
				to = "escort1", -- 5273
				route = self.storyRoute, -- 5273
				summary = true -- 5273
			}) -- 5273
			return -- 5275
		end -- 5275
		self:restartEscortRun() -- 5277
		return -- 5278
	end -- 5278
	local p = self.player -- 5280
	self.hp = self.maxHp -- 5281
	self.invulnT = INVULN_RESPAWN_TICKS -- 5282
	self.reloadT = 0 -- 5283
	self:closeReloadPuzzle() -- 5284
	self.gripping = false -- 5285
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5286
	self:log("被击倒") -- 5287
	p.x = self.room.minX + 90 -- 5288
	p.y = 0 -- 5289
	p.depth = 0 -- 5290
	p.vx = 0 -- 5291
	p.vy = 0 -- 5292
	p.onGround = true -- 5293
	p.rollT = 0 -- 5294
	self.partner.x = p.x - 50 -- 5295
	self.partner.y = 0 -- 5296
	self.partner.depth = 0 -- 5297
	self.cam.x = p.x -- 5298
	local i = 0 -- 5299
	do -- 5299
		i = 0 -- 5300
		while i < #self.enemies do -- 5300
			do -- 5300
				local e = self.enemies[i + 1] -- 5301
				if not e.alive then -- 5301
					goto __continue894 -- 5303
				end -- 5303
				e.x = e.homeX == nil and e.x or e.homeX -- 5305
				e.warnT = 0 -- 5306
				e.fireCd = 40 -- 5307
				e.swingT = 0 -- 5308
				e.awake = false -- 5309
			end -- 5309
			::__continue894:: -- 5309
			i = i + 1 -- 5300
		end -- 5300
	end -- 5300
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5311
end -- 5226
function Play.prototype.isEscortRoom(self) -- 5315
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5316
end -- 5315
function Play.prototype.confirmEscortRestart(self) -- 5320
	if not self.escortFailed then -- 5320
		return false -- 5322
	end -- 5322
	self:requestRoom("escort1", "男主线失败重开") -- 5324
	return true -- 5325
end -- 5320
function Play.prototype.restartEscortRun(self) -- 5329
	self:resetEscortAttempt() -- 5330
	self:requestRoom("escort1", "男主线失败重开") -- 5331
end -- 5329
function Play.prototype.resetEscortAttempt(self) -- 5339
	local story = self.run.story -- 5340
	local inv = self.run.inventory -- 5341
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5342
	local nextAttempt = prevAttempt + 1 -- 5343
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5344
	if vitBonus > 0 then -- 5344
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5346
		story.maxHp = self.maxHp -- 5347
	end -- 5347
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5349
	self.hp = self.maxHp -- 5350
	story.hp = self.maxHp -- 5351
	story.cp = nil -- 5352
	self.checkpointSnap = nil -- 5353
	story.carry = false -- 5354
	self.carryOn = false -- 5355
	story.craftedWeapon = "" -- 5356
	self.equippedWeapon = "standard_gun" -- 5357
	story.equippedWeapon = "standard_gun" -- 5358
	story.escortDone = false -- 5359
	self.escortDone = false -- 5360
	story.segments = {} -- 5361
	inv.wood = 0 -- 5362
	inv.bell = 0 -- 5363
	inv.scrap = 0 -- 5364
	inv.wedge = 0 -- 5365
	inv.ammo = 0 -- 5366
	inv.quickbelt = 0 -- 5367
	inv.shield = 0 -- 5368
	inv.pass = 0 -- 5369
	local taken = self.run.taken -- 5370
	local keys = __TS__ObjectKeys(taken) -- 5371
	local i = 0 -- 5372
	do -- 5372
		i = 0 -- 5373
		while i < #keys do -- 5373
			local k = keys[i + 1] -- 5374
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5374
				__TS__Delete(taken, k) -- 5376
			end -- 5376
			i = i + 1 -- 5373
		end -- 5373
	end -- 5373
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5379
	do -- 5379
		i = 0 -- 5380
		while i < #propKeys do -- 5380
			local pk = propKeys[i + 1] -- 5381
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5381
				__TS__Delete(self.run.props, pk) -- 5384
			end -- 5384
			i = i + 1 -- 5380
		end -- 5380
	end -- 5380
	self.bracedShield = nil -- 5387
	self.talentModalActive = false -- 5388
	self.run.joined = true -- 5389
	self.reloadT = 0 -- 5390
	self:closeReloadPuzzle() -- 5391
	self.gripping = false -- 5392
	self.sessionDirty = true -- 5393
	self:flashSet( -- 5394
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5394
		2 -- 5394
	) -- 5394
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5395
	if not self.useEscortDeathSummary then -- 5395
		self:emit("campaignFailed", { -- 5397
			room = self.room.key, -- 5398
			hp = 0, -- 5398
			maxHp = self.maxHp, -- 5398
			reset = true, -- 5399
			to = "escort1", -- 5399
			route = self.storyRoute, -- 5399
			attempt = nextAttempt -- 5399
		}) -- 5399
	end -- 5399
end -- 5339
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5405
	local i = 0 -- 5406
	do -- 5406
		i = 0 -- 5407
		while i < #self.enemies do -- 5407
			do -- 5407
				if i == skipIndex then -- 5407
					goto __continue911 -- 5409
				end -- 5409
				local e = self.enemies[i + 1] -- 5411
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5411
					goto __continue911 -- 5413
				end -- 5413
				e.awake = true -- 5415
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5416
				e.warnT = 0 -- 5417
			end -- 5417
			::__continue911:: -- 5417
			i = i + 1 -- 5407
		end -- 5407
	end -- 5407
end -- 5405
function Play.prototype.stepEnemies(self, dt, input) -- 5421
	local i = 0 -- 5422
	do -- 5422
		i = 0 -- 5423
		while i < #self.enemies do -- 5423
			local e = self.enemies[i + 1] -- 5424
			if e.hitT > 0 then -- 5424
				e.hitT = e.hitT - dt -- 5426
			end -- 5426
			i = i + 1 -- 5423
		end -- 5423
	end -- 5423
	if self.coveredFlash > 0 then -- 5423
		self.coveredFlash = self.coveredFlash - dt -- 5430
	end -- 5430
	if self.isCampaign then -- 5430
		self:stepCampaignEnemies(dt, input) -- 5433
		return -- 5434
	end -- 5434
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5437
	if (self.room.key ~= "gate" or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5437
		return -- 5439
	end -- 5439
	do -- 5439
		i = 0 -- 5441
		while i < #self.enemies do -- 5441
			do -- 5441
				local e = self.enemies[i + 1] -- 5442
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5442
					goto __continue922 -- 5444
				end -- 5444
				if e.warnT > 0 then -- 5444
					e.warnT = e.warnT - 1 -- 5447
					if e.warnT <= 0 then -- 5447
						self:enemyFire(e, input) -- 5449
					end -- 5449
					goto __continue922 -- 5451
				end -- 5451
				if e.fireCd > 0 then -- 5451
					e.fireCd = e.fireCd - 1 -- 5454
					if e.fireCd <= 0 then -- 5454
						e.warnT = WARN_TICKS -- 5456
					end -- 5456
				else -- 5456
					e.warnT = WARN_TICKS -- 5460
				end -- 5460
			end -- 5460
			::__continue922:: -- 5460
			i = i + 1 -- 5441
		end -- 5441
	end -- 5441
end -- 5421
function Play.prototype.enemyFire(self, e, input) -- 5466
	local p = self.player -- 5467
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5467
		self:flashSet("枪声响在远处", 0.4) -- 5469
		e.fireCd = FIRE_COOLDOWN -- 5470
		return -- 5471
	end -- 5471
	if self:blockedShot(e, p) then -- 5471
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5474
		e.fireCd = FIRE_COOLDOWN -- 5475
		return -- 5476
	end -- 5476
	local cover = self:blockedByCover(e, p) -- 5479
	local hugging = cover ~= nil -- 5480
	self.coverBlocking = hugging -- 5481
	local covered = hugging and input.cover.held -- 5482
	if covered then -- 5482
		self.coveredFlash = 0.5 -- 5484
		self:flashSet("掩体挡下", 0.5) -- 5485
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5486
		e.fireCd = FIRE_COOLDOWN -- 5491
		return -- 5492
	end -- 5492
	if self.invulnT > 0 then -- 5492
		e.fireCd = FIRE_COOLDOWN -- 5495
		return -- 5496
	end -- 5496
	self.invulnT = INVULN_HIT_TICKS -- 5498
	self.hp = self.hp - 1 -- 5499
	self:emit("actorHit", { -- 5500
		target = "player", -- 5500
		amount = 1, -- 5500
		hp = self.hp, -- 5500
		maxHp = self.maxHp, -- 5500
		enemyX = e.x -- 5500
	}) -- 5500
	self:flashSet( -- 5501
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5501
		0.7 -- 5501
	) -- 5501
	e.fireCd = FIRE_COOLDOWN -- 5502
	if self.hp <= 0 then -- 5502
		if self.room.key == "tutorial" then -- 5502
			self.hp = 1 -- 5505
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 5506
		else -- 5506
			self:gateFailed() -- 5508
		end -- 5508
	end -- 5508
end -- 5466
function Play.prototype.blockedByCover(self, enemy, p) -- 5514
	local b = self:coverAt(p) -- 5515
	if b == nil then -- 5515
		return nil -- 5517
	end -- 5517
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5519
end -- 5514
function Play.prototype.gateFailed(self) -- 5523
	local ____temp_177 -- 5524
	if self.room.story == nil then -- 5524
		____temp_177 = nil -- 5524
	else -- 5524
		____temp_177 = self.room.story.gate -- 5524
	end -- 5524
	local g = ____temp_177 -- 5524
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5525
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5526
	self.gateTick = 0 -- 5527
	self.gateSpawned = 0 -- 5528
	self.enemies = {} -- 5529
	self.gateFailCount = self.gateFailCount + 1 -- 5530
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5532
	self.player.y = 0 -- 5533
	self.player.vy = 0 -- 5534
	self.player.depth = 0 -- 5535
	self.player.depthSpeed = 0 -- 5536
	self.player.onGround = true -- 5537
	self.player.crouch = false -- 5538
	self.player.h = SOLDIER_H -- 5539
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5540
	self.partner.y = 0 -- 5541
	self.partner.vy = 0 -- 5542
	self.partner.depth = 0 -- 5543
	self.partner.depthSpeed = 0 -- 5544
	self.partner.onGround = true -- 5545
	self.cam.x = self.player.x -- 5546
	self.phase = "gate-idle" -- 5547
	self.phaseTick = 0 -- 5548
	self.coverHug = false -- 5549
	self.coverBlocking = false -- 5550
	self.coverEntity = "" -- 5551
	self.gateNeedConfirm = true -- 5552
	self.gateRestartArmed = false -- 5553
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5554
end -- 5523
function Play.prototype.finishOutsideCart(self) -- 5558
	self.redCartMemoryT = 30 -- 5559
	if self.run.story ~= nil then -- 5559
		self.run.story.segments.outside_cart = true -- 5561
		self.run.story.segments.outside_memory = true -- 5562
	end -- 5562
	self.sessionDirty = true -- 5564
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5565
end -- 5558
function Play.prototype.stepInteract(self, dt, input) -- 5568
	local p = self.player -- 5569
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5570
	local calmUsed = self.calmConsumed -- 5571
	self.calmConsumed = false -- 5572
	local calming = self.escort.state == "calming" -- 5574
	self.focusCart = false -- 5575
	if self.room.key == "outside" then -- 5575
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5577
	end -- 5577
	if not calmUsed and not calming then -- 5577
		self:stepCart(dt, input) -- 5581
	end -- 5581
	if calmUsed then -- 5581
		self:flashSet("安抚 · 敲两下", 0.8) -- 5586
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5586
		if self.knockT > 0 then -- 5586
			self.knocks = self.knocks + 1 -- 5591
		else -- 5591
			self.knocks = 1 -- 5593
		end -- 5593
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5595
		self.knockT = 1.2 -- 5596
		if self.knocks >= 2 then -- 5596
			self:flashSet("敲两下", 0.8) -- 5598
			self.knocks = 0 -- 5599
		else -- 5599
			self:flashSet("敲一下", 0.5) -- 5601
		end -- 5601
	elseif self.knockT > 0 then -- 5601
		self.knockT = self.knockT - dt -- 5604
		if self.knockT <= 0 then -- 5604
			self.knocks = 0 -- 5606
		end -- 5606
	end -- 5606
	local i = 0 -- 5611
	do -- 5611
		i = 0 -- 5612
		while i < #self.room.marks do -- 5612
			do -- 5612
				local m = self.room.marks[i + 1] -- 5613
				if m.kind ~= 0 then -- 5613
					goto __continue954 -- 5615
				end -- 5615
				local subjects = {self.partner, self.player} -- 5617
				local k = 0 -- 5618
				do -- 5618
					k = 0 -- 5619
					while k < #subjects do -- 5619
						do -- 5619
							local s = subjects[k + 1] -- 5620
							if not s.alive then -- 5620
								goto __continue957 -- 5622
							end -- 5622
							local dx = s.x - m.x -- 5624
							local dy = s.y - m.y -- 5625
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5625
								self.checkpoint = m.x -- 5627
								self.checkpointCartAxle = self.cartAxle -- 5628
								if self.isCampaign then -- 5628
									self:captureCheckpoint(m.x) -- 5631
								end -- 5631
								if self.room.cart.bodyW > 0 then -- 5631
									if self.cartDocked then -- 5631
										self:flashSet("检查点 · 车已落窝", 1) -- 5635
									else -- 5635
										self:flashSet("检查点 · 车还没到位", 1) -- 5637
									end -- 5637
								else -- 5637
									self:flashSet("检查点", 1) -- 5640
								end -- 5640
							end -- 5640
						end -- 5640
						::__continue957:: -- 5640
						k = k + 1 -- 5619
					end -- 5619
				end -- 5619
			end -- 5619
			::__continue954:: -- 5619
			i = i + 1 -- 5612
		end -- 5612
	end -- 5612
	self:checkCarryGate() -- 5646
end -- 5568
function Play.prototype.bottleAimHeld(self, input) -- 5649
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5650
end -- 5649
function Play.prototype.cancelBottleAim(self, input) -- 5654
	self.aimHold = 0 -- 5655
	self.bottleAimX = -1 -- 5656
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5657
end -- 5654
function Play.prototype.bottleOnShelf(self) -- 5660
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5661
end -- 5660
function Play.prototype.canPickUpBottle(self) -- 5664
	local bottle = self.room.bottle -- 5665
	if bottle == nil or not self:bottleOnShelf() then -- 5665
		return false -- 5666
	end -- 5666
	local dx = self.player.x - bottle.x -- 5667
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5668
	local dz = self.player.depth -- 5669
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5670
end -- 5664
function Play.prototype.stepVillage(self, dt, input) -- 5674
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 5674
		return -- 5676
	end -- 5676
	local p = self.player -- 5678
	local scav = self.room.scavenger -- 5679
	if input.interact.pressed and self:canPickUpBottle() then -- 5679
		self.hasBottle = true -- 5683
		self:flashSet("拾起瓶子", 0.8) -- 5684
	end -- 5684
	if self.hasBottle then -- 5684
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5689
		local rawAimHeld = self:bottleAimHeld(input) -- 5690
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5691
		if input.bottleCanceled then -- 5691
			self:cancelBottleAim(input) -- 5693
		elseif self.bottleAimCancelLatch then -- 5693
			self.bottleAimCancelLatch = rawAimHeld -- 5695
		elseif rawAimHeld then -- 5695
			self.aimHold = self.aimHold + dt -- 5697
			if self.aimHold > 1.2 then -- 5697
				self.aimHold = 1.2 -- 5699
			end -- 5699
			local cached = self:bottleEnd() -- 5703
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5703
				local bx = self.room.basinX -- 5706
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5707
				if dBasin <= 38 then -- 5707
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5709
				end -- 5709
			end -- 5709
			self.bottleAimX = cached.x -- 5712
			self.bottleAimY = cached.y -- 5713
			self.bottleAimDepth = cached.depth -- 5714
			self.bottleAimHitBasin = cached.hitBasin -- 5715
		else -- 5715
			if rawAimReleased then -- 5715
				if self.aimHold < 0.12 then -- 5715
					self:flashSet( -- 5719
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5720
						0.9 -- 5723
					) -- 5723
				else -- 5723
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5726
					self:throwBottle(____end) -- 5729
				end -- 5729
			end -- 5729
			self:cancelBottleAim() -- 5732
		end -- 5732
	else -- 5732
		self.aimHold = 0 -- 5735
		self.bottleAimX = -1 -- 5736
		self.bottleAimCancelLatch = false -- 5737
	end -- 5737
	local fly = self.bottleFly -- 5742
	if fly ~= nil then -- 5742
		fly.t = fly.t + dt -- 5744
		fly.x = fly.x0 + fly.vx * fly.t -- 5745
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5746
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5747
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5747
			self:landBottle(fly) -- 5749
		end -- 5749
	end -- 5749
	if self.bottleLandT > 0 then -- 5749
		self.bottleLandT = self.bottleLandT - dt -- 5753
	end -- 5753
	if scav ~= nil then -- 5753
		self:stepScav(dt, scav) -- 5757
	end -- 5757
	local line = self.room.passLine -- 5760
	if line ~= nil and not self.passed and p.x >= line then -- 5760
		self.passed = true -- 5762
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5763
	end -- 5763
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5766
	if underTable then -- 5766
		self.footHintT = self.footHintT - 1 -- 5768
		if self.footHintT <= 0 then -- 5768
			self.footHintT = 90 -- 5770
			local sdx = self.scavX - p.x -- 5771
			local sdz = self.scavDepth - p.depth -- 5772
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5773
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5774
			local heard = self.scavState == "chase" or near and not walkingAway -- 5775
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5776
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5777
		end -- 5777
	else -- 5777
		self.footHintT = 0 -- 5780
	end -- 5780
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5780
		self.ditchHinted = true -- 5784
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5785
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5786
	end -- 5786
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5789
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5789
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5792
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5793
	end -- 5793
end -- 5674
function Play.prototype.bottleEnd(self) -- 5798
	if self.bottleMapper ~= nil then -- 5798
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5800
		hit.x = math.max( -- 5801
			self.room.minX + 12, -- 5801
			math.min(self.room.maxX - 12, hit.x) -- 5801
		) -- 5801
		return hit -- 5802
	end -- 5802
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5804
	local clampedX = math.max( -- 5807
		self.room.minX + 12, -- 5807
		math.min(self.room.maxX - 12, aim.x) -- 5807
	) -- 5807
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5808
	return {x = clampedX, y = g, depth = 0} -- 5809
end -- 5798
function Play.prototype.throwBottle(self, ____end) -- 5813
	local tx = ____end.x -- 5814
	local ty = ____end.y -- 5815
	local p = self.player -- 5816
	local dir = tx >= p.x and 1 or -1 -- 5818
	p.facing = dir -- 5819
	local x0 = p.x + dir * 10 -- 5820
	local y0 = p.y + p.h * 0.7 -- 5821
	self.bottleTargetX = tx -- 5822
	self.bottleTargetY = ty -- 5823
	self.bottleSurfaceY = ty -- 5824
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5825
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5826
	self.bottleFly = { -- 5827
		x = x0, -- 5827
		y = y0, -- 5827
		x0 = x0, -- 5827
		y0 = y0, -- 5827
		vx = vx, -- 5827
		vy = vy, -- 5827
		t = 0, -- 5827
		startDepth = p.depth, -- 5827
		target = ____end -- 5827
	} -- 5827
	self.hasBottle = false -- 5828
	self:flashSet("投出", 0.4) -- 5829
	self:emit( -- 5830
		"bottleThrown", -- 5830
		{ -- 5830
			fromX = x0, -- 5831
			fromY = y0, -- 5832
			targetX = tx, -- 5833
			targetY = ty, -- 5834
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5835
		} -- 5835
	) -- 5835
end -- 5813
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5840
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5840
		return "soft" -- 5842
	end -- 5842
	local ____hitBasin_178 = hitBasin -- 5844
	if ____hitBasin_178 == nil then -- 5844
		____hitBasin_178 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5844
	end -- 5844
	if ____hitBasin_178 then -- 5844
		return "iron" -- 5845
	end -- 5845
	return "brick" -- 5847
end -- 5840
function Play.prototype.landBottle(self, fly) -- 5851
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5852
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5853
	local s = self.room.scavenger -- 5854
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5855
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5856
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5857
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5858
	self.bottleFly = nil -- 5859
	self.bottleTargetX = -1 -- 5860
	self.bottleTargetY = 0 -- 5861
	self.bottleSurfaceY = -1 -- 5862
	self.bottleLandX = x -- 5863
	self.bottleLandY = y -- 5864
	self.bottleLandDepth = fly.target.depth -- 5865
	self.bottleLandSurface = surface -- 5866
	self.bottleLandT = 0.9 -- 5867
	self:emit("bottleLanded", { -- 5868
		x = x, -- 5869
		y = y, -- 5870
		surface = surface, -- 5871
		heard = heard, -- 5872
		resonance = surface == "iron", -- 5873
		stallTicks = heard and stallTicks or 0, -- 5874
		scavState = self.scavState -- 5875
	}) -- 5875
	self:hearBottle(x, surface, fly.target.depth) -- 5877
end -- 5851
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5881
	if surface == nil then -- 5881
		surface = "brick" -- 5881
	end -- 5881
	if landDepth == nil then -- 5881
		landDepth = SCAVENGER_DEPTH -- 5881
	end -- 5881
	local s = self.room.scavenger -- 5882
	if s == nil then -- 5882
		return -- 5884
	end -- 5884
	if surface == "soft" then -- 5884
		self:flashSet("落在软土 · 没出声", 0.8) -- 5887
		return -- 5888
	end -- 5888
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5890
	if math.abs(x - self.scavX) > effRange then -- 5890
		self:flashSet("落地 · 他没听见", 0.6) -- 5892
		return -- 5893
	end -- 5893
	self.scavChase = false -- 5896
	self.scavSee = 0 -- 5897
	self.scavState = "turn" -- 5898
	self.scavT = s.hearTicks -- 5899
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5900
	local road = self.room.depth -- 5902
	local minD = road ~= nil and road.min + 12 or -40 -- 5903
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5904
	self.scavTargetDepth = surface == "iron" and math.max( -- 5905
		minD, -- 5906
		math.min(maxD, 14) -- 5906
	) or math.max( -- 5906
		minD, -- 5907
		math.min(maxD, landDepth) -- 5907
	) -- 5907
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5908
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5909
end -- 5881
function Play.prototype.stepScav(self, dt, s) -- 5913
	if self.scavState == "chase" then -- 5913
		return -- 5916
	end -- 5916
	if self.scavState == "turn" then -- 5916
		self.scavT = self.scavT - 1 -- 5919
		if self.scavT <= 0 then -- 5919
			self.scavState = "walk" -- 5921
		end -- 5921
		return -- 5923
	end -- 5923
	if self.scavState == "walk" then -- 5923
		local moved = self:moveNpcOnPlane( -- 5926
			self.scavX, -- 5926
			self.scavDepth, -- 5926
			self.scavTargetX, -- 5926
			self.scavTargetDepth, -- 5926
			s.approachSpeed, -- 5926
			dt, -- 5926
			14, -- 5926
			9, -- 5926
			s.h -- 5926
		) -- 5926
		self.scavX = moved.x -- 5927
		self.scavDepth = moved.depth -- 5928
		if moved.arrived then -- 5928
			self.scavState = "stall" -- 5930
			self.scavT = s.stallTicks + self.scavStallBonus -- 5931
			self.scavStallBonus = 0 -- 5932
			return -- 5933
		end -- 5933
		return -- 5935
	end -- 5935
	if self.scavState == "stall" then -- 5935
		self.scavT = self.scavT - 1 -- 5938
		if self.scavT <= 0 then -- 5938
			self.scavState = "back" -- 5940
		end -- 5940
		return -- 5942
	end -- 5942
	if self.scavState == "back" then -- 5942
		local homeX = math.max( -- 5945
			s.x0, -- 5945
			math.min(s.x1, self.scavX) -- 5945
		) -- 5945
		local moved = self:moveNpcOnPlane( -- 5946
			self.scavX, -- 5946
			self.scavDepth, -- 5946
			homeX, -- 5946
			SCAVENGER_DEPTH, -- 5946
			s.approachSpeed, -- 5946
			dt, -- 5946
			14, -- 5946
			9, -- 5946
			s.h -- 5946
		) -- 5946
		self.scavX = moved.x -- 5947
		self.scavDepth = moved.depth -- 5948
		if moved.arrived then -- 5948
			self.scavDepth = SCAVENGER_DEPTH -- 5950
			self.scavState = "patrol" -- 5951
			return -- 5952
		end -- 5952
		return -- 5954
	end -- 5954
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5956
	if self.scavX >= s.x1 then -- 5956
		self.scavX = s.x1 -- 5958
		self.scavDir = -1 -- 5959
	elseif self.scavX <= s.x0 then -- 5959
		self.scavX = s.x0 -- 5961
		self.scavDir = 1 -- 5962
	end -- 5962
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 5964
	if math.abs(depthBack) > 0.5 then -- 5964
		local maxD = s.patrolSpeed * 0.6 * dt -- 5966
		self.scavDepth = self.scavDepth + math.max( -- 5967
			-maxD, -- 5967
			math.min(maxD, depthBack) -- 5967
		) -- 5967
	end -- 5967
end -- 5913
function Play.prototype.stepCart(self, dt, input) -- 5975
	local p = self.player -- 5976
	local c = self.room.cart -- 5977
	if self.gripping then -- 5977
		if not input.interact.held then -- 5977
			self.gripping = false -- 5981
			self:flashSet("松开车把", 0.4) -- 5982
			return -- 5983
		end -- 5983
	else -- 5983
		if not input.interact.pressed then -- 5983
			return -- 5987
		end -- 5987
		if not self:cartHandleInReach(p) then -- 5987
			return -- 5990
		end -- 5990
		local track = c.depth or 0 -- 5992
		if self:limitDepth(p, track) ~= track then -- 5992
			return -- 5994
		end -- 5994
		p.depth = track -- 5996
		p.depthSpeed = 0 -- 5997
		self.gripping = true -- 5998
		self:flashSet("握住车把", 0.4) -- 5999
		return -- 6000
	end -- 6000
	if self.cartDocked then -- 6000
		return -- 6004
	end -- 6004
	local dir = input.moveX -- 6006
	if dir == 0 then -- 6006
		return -- 6008
	end -- 6008
	local lo = math.min(c.startX, c.endX) -- 6010
	local hi = math.max(c.startX, c.endX) -- 6011
	local next = self.cartAxle + dir * CART_SPEED * dt -- 6012
	if next < lo then -- 6012
		next = lo -- 6014
	end -- 6014
	if next > hi then -- 6014
		next = hi -- 6017
	end -- 6017
	local delta = next - self.cartAxle -- 6019
	if delta == 0 then -- 6019
		return -- 6021
	end -- 6021
	self.cartAxle = next -- 6023
	p.x = p.x + delta -- 6024
	p.facing = dir > 0 and 1 or -1 -- 6025
	self:slideX(p, 0) -- 6026
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 6026
		self.gripping = false -- 6028
		self:flashSet("跟不上了，脱手", 0.6) -- 6029
		return -- 6030
	end -- 6030
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 6030
		self.cartDocked = true -- 6033
		self.gripping = false -- 6034
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 6035
		self:flashSet("车轮落窝", 1.2) -- 6036
		if self.room.key == "outside" then -- 6036
			self:finishOutsideCart() -- 6038
		end -- 6038
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 6038
		self:flashSet("车轮回到起点", 0.5) -- 6041
	end -- 6041
end -- 5975
function Play.prototype.requestRoom(self, key, reason) -- 6049
	if self.wantRoom ~= "" then -- 6049
		return -- 6053
	end -- 6053
	self.wantRoom = key -- 6055
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 6056
end -- 6049
function Play.prototype.checkCarryGate(self) -- 6063
	if self.room.key == "checkpoint" then -- 6063
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 6063
			self.carryCartAxle = self.cartAxle -- 6066
			self.carryCartDocked = self.cartDocked -- 6067
			self:requestRoom("gate", "检查站出口") -- 6068
			self:flashSet("出检查站 · 城门", 1.2) -- 6069
		end -- 6069
		return -- 6071
	end -- 6071
	if self.room.key == "outside" then -- 6071
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 6071
			self.checkpoint = 380 -- 6076
			self.checkpointCartAxle = self.cartAxle -- 6077
			self:flashSet("检查点 · 车已落窝", 1) -- 6078
		end -- 6078
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 6078
			self.carryCartAxle = self.cartAxle -- 6083
			self.carryCartDocked = self.cartDocked -- 6084
			self:requestRoom("village", "墙根走完") -- 6085
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6086
		end -- 6086
	end -- 6086
end -- 6063
function Play.prototype.aimAt(self, wx, wy) -- 6093
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6094
	self.aimX = s.x -- 6095
	self.aimY = s.y -- 6096
end -- 6093
function Play.prototype.shoot(self, a) -- 6099
	if self.isCampaign and self.reloadT > 0 then -- 6099
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6101
		return -- 6102
	end -- 6102
	local ox = a.x + a.facing * 8 -- 6104
	local muzzleY = a.y + a.h * 0.72 -- 6105
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6106
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6108
	local dx = aim.x - ox -- 6111
	local dy = aim.y - oy -- 6112
	local len = math.sqrt(dx * dx + dy * dy) -- 6113
	if len < 0.001 then -- 6113
		dx = a.facing -- 6115
		dy = 0 -- 6116
	else -- 6116
		dx = dx / len -- 6118
		dy = dy / len -- 6119
	end -- 6119
	if dx ~= 0 then -- 6119
		a.facing = dx > 0 and 1 or -1 -- 6122
	end -- 6122
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6125
	local hitEnemy = self:raycastEnemies(ray) -- 6126
	local tEnemy = hitEnemy.t -- 6127
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6128
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6129
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6130
	local tWall = solid.t -- 6131
	local rawEffect = self:consumeReloadEffect() -- 6133
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6134
	local reloadEffect = rawEffect -- 6135
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6137
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6138
	self.trace = { -- 6140
		x0 = ox, -- 6140
		y0 = oy, -- 6140
		x1 = ox + dx * t, -- 6140
		y1 = oy + dy * t, -- 6140
		hit = hit -- 6140
	} -- 6140
	self.traceT = 0.12 -- 6141
	self:applyFireDanger(ox) -- 6142
	local killed = false -- 6143
	if hit then -- 6143
		local i = hitEnemy.index -- 6145
		local e = self.enemies[i + 1] -- 6146
		local impactY = oy + dy * tEnemy -- 6147
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6148
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6149
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6149
			local pushRank = self:talentRank("push_force") -- 6151
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6152
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6153
			e.hitT = 0.3 -- 6154
			if reloadEffect == "push" then -- 6154
				local kb = 46 + 24 * pushRank -- 6156
				e.x = math.max( -- 6157
					self.room.minX + 20, -- 6157
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6157
				) -- 6157
				if pushRank > 0 then -- 6157
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6159
				end -- 6159
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6161
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6162
			else -- 6162
				self:flashSet( -- 6164
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6164
					0.8 -- 6164
				) -- 6164
			end -- 6164
			self:emit("shotResolved", { -- 6166
				hit = true, -- 6167
				enemyIndex = i, -- 6167
				enemyX = e.x, -- 6167
				aimX = aim.x, -- 6167
				aimY = aim.y, -- 6167
				impactX = ox + dx * t, -- 6168
				impactY = oy + dy * t, -- 6168
				shield = true -- 6168
			}) -- 6168
			self:beginReload() -- 6170
			return -- 6171
		end -- 6171
		e.alive = false -- 6173
		e.hitT = 0.4 -- 6174
		killed = true -- 6175
		self:flashSet("命中", 0.6) -- 6176
		self:dropFor(e) -- 6177
		local lpRank = self:talentRank("lantern_pierce") -- 6178
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6178
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6180
			self:blindNearby(e, blindRadius, i) -- 6181
		end -- 6181
		if reloadEffect == "push" then -- 6181
			local pushRank = self:talentRank("push_force") -- 6184
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6185
			if pushRank > 0 then -- 6185
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6187
			end -- 6187
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6189
		elseif reloadEffect == "echo" then -- 6189
			local echoRank = self:talentRank("echo_wide") -- 6191
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6192
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6193
		elseif reloadEffect == "light" then -- 6193
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6195
		end -- 6195
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6195
		self:damageProp(solid.box, 1) -- 6198
	else -- 6198
		self:flashSet("打空", 0.35) -- 6200
	end -- 6200
	if self.isCampaign then -- 6200
		self:beginReload() -- 6203
	end -- 6203
	self:emit("shotResolved", { -- 6205
		hit = hit, -- 6206
		enemyIndex = hit and hitEnemy.index or -1, -- 6207
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6208
		aimX = aim.x, -- 6209
		aimY = aim.y, -- 6210
		impactX = ox + dx * t, -- 6211
		impactY = oy + dy * t -- 6212
	}) -- 6212
end -- 6099
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6217
	local i = 0 -- 6218
	do -- 6218
		i = 0 -- 6219
		while i < #self.enemies do -- 6219
			do -- 6219
				if i == skipIndex then -- 6219
					goto __continue1064 -- 6221
				end -- 6221
				local e = self.enemies[i + 1] -- 6223
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6223
					goto __continue1064 -- 6225
				end -- 6225
				e.warnT = 0 -- 6227
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6228
				local pushDir = e.x >= center.x and 1 or -1 -- 6229
				e.x = math.max( -- 6230
					self.room.minX + 20, -- 6230
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6230
				) -- 6230
			end -- 6230
			::__continue1064:: -- 6230
			i = i + 1 -- 6219
		end -- 6219
	end -- 6219
end -- 6217
function Play.prototype.applyFireDanger(self, shotX) -- 6235
	local ____temp_184 = self.isCampaign and self.run.joined -- 6236
	if ____temp_184 then -- 6236
		local ____opt_179 = self.room.campaign -- 6236
		local ____temp_183 = (____opt_179 and ____opt_179.chapter) == "S" -- 6237
		if not ____temp_183 then -- 6237
			local ____opt_181 = self.room.campaign -- 6237
			____temp_183 = (____opt_181 and ____opt_181.chapter) == "C" -- 6237
		end -- 6237
		____temp_184 = ____temp_183 -- 6236
	end -- 6236
	local isStorySc = ____temp_184 -- 6236
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6236
		return -- 6239
	end -- 6239
	local dangerX = shotX -- 6241
	local best = -1 -- 6242
	local bestD = 1000000000 -- 6243
	local i = 0 -- 6244
	do -- 6244
		i = 0 -- 6245
		while i < #self.enemies do -- 6245
			do -- 6245
				local e = self.enemies[i + 1] -- 6246
				if not e.alive then -- 6246
					goto __continue1070 -- 6248
				end -- 6248
				local d = math.abs(e.x - self.partner.x) -- 6250
				if d < bestD then -- 6250
					bestD = d -- 6252
					best = i -- 6253
				end -- 6253
			end -- 6253
			::__continue1070:: -- 6253
			i = i + 1 -- 6245
		end -- 6245
	end -- 6245
	if best >= 0 then -- 6245
		dangerX = self.enemies[best + 1].x -- 6257
	end -- 6257
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6257
		return -- 6261
	end -- 6261
	local exposed = self:childExposed(dangerX) -- 6263
	local before = self.escort.fear -- 6264
	local dangerId = self.nextDangerId -- 6265
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6266
	self.nextDangerId = self.nextDangerId + 1 -- 6267
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6268
	if after > before then -- 6268
		self:flashSet( -- 6270
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6270
			1 -- 6270
		) -- 6270
	elseif not exposed then -- 6270
		self:flashSet("枪声没够到她", 0.5) -- 6272
	end -- 6272
end -- 6235
function Play.prototype.childExposed(self, dangerX) -- 6277
	local c = self.partner -- 6278
	if not c.alive then -- 6278
		return false -- 6280
	end -- 6280
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6280
		self.boxes, -- 6283
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6283
	) then -- 6283
		return false -- 6284
	end -- 6284
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6284
		return false -- 6287
	end -- 6287
	local toDanger = dangerX - c.x -- 6289
	local toPlayer = self.player.x - c.x -- 6290
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6290
		return false -- 6293
	end -- 6293
	return true -- 6295
end -- 6277
function Play.prototype.raycastEnemies(self, ray) -- 6299
	local best = -1 -- 6300
	local bestI = -1 -- 6301
	do -- 6301
		local i = 0 -- 6302
		while i < #self.enemies do -- 6302
			do -- 6302
				local e = self.enemies[i + 1] -- 6303
				if not e.alive then -- 6303
					goto __continue1085 -- 6305
				end -- 6305
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6307
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6308
				if t >= 0 and (best < 0 or t < best) then -- 6308
					best = t -- 6310
					bestI = i -- 6311
				end -- 6311
			end -- 6311
			::__continue1085:: -- 6311
			i = i + 1 -- 6302
		end -- 6302
	end -- 6302
	return {t = best, index = bestI} -- 6314
end -- 6299
function Play.prototype.raycastWorld(self, ray) -- 6317
	return self:raycastSolid(ray).t -- 6318
end -- 6317
function Play.prototype.raycastSolid(self, ray) -- 6322
	local best = -1 -- 6323
	local bestBox = nil -- 6324
	for ____, box in ipairs(self.boxes) do -- 6325
		do -- 6325
			if box.broken == true or box.hidden == true then -- 6325
				goto __continue1090 -- 6327
			end -- 6327
			local t = hitBox(ray, box) -- 6332
			if t > 2 and (best < 0 or t < best) then -- 6332
				best = t -- 6335
				bestBox = box -- 6336
			end -- 6336
		end -- 6336
		::__continue1090:: -- 6336
	end -- 6336
	if ray.dy < 0 then -- 6336
		local t = -ray.y / ray.dy -- 6340
		if t >= 0 and (best < 0 or t < best) then -- 6340
			best = t -- 6342
			bestBox = nil -- 6343
		end -- 6343
	end -- 6343
	return {t = best, box = bestBox} -- 6346
end -- 6322
function Play.prototype.dropFor(self, e) -- 6350
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 6350
		return -- 6352
	end -- 6352
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6352
		return -- 6355
	end -- 6355
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6357
	local ____self_pickups_185 = self.pickups -- 6357
	____self_pickups_185[#____self_pickups_185 + 1] = { -- 6358
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6359
		kind = e.drop, -- 6359
		x = e.x, -- 6359
		y = e.y, -- 6359
		depth = e.depth, -- 6360
		label = label .. " ×1" -- 6360
	} -- 6360
	self:log("掉落 " .. label) -- 6362
end -- 6350
function Play.prototype.damageProp(self, b, amount) -- 6366
	if b.breakable == nil or b.broken == true then -- 6366
		return -- 6368
	end -- 6368
	local ____b_breakable_186, ____hp_187 = b.breakable, "hp" -- 6368
	____b_breakable_186[____hp_187] = ____b_breakable_186[____hp_187] - amount -- 6370
	if b.breakable.hp > 0 then -- 6370
		if b.id ~= nil then -- 6370
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6373
			state.hp = b.breakable.hp -- 6374
			self.run.props[b.id] = state -- 6375
		end -- 6375
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6377
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6378
		return -- 6379
	end -- 6379
	b.broken = true -- 6381
	for ____, other in ipairs(self.boxes) do -- 6382
		if other.id ~= nil and other.id == b.id then -- 6382
			other.broken = true -- 6384
		end -- 6384
	end -- 6384
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6387
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6388
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6389
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6390
end -- 6366
function Play.prototype.slideDepth(self, a, distance) -- 6394
	a.depth = self:limitDepth(a, a.depth + distance) -- 6395
end -- 6394
function Play.prototype.limitDepth(self, a, target) -- 6398
	local road = self.room.depth -- 6399
	if road == nil or target == a.depth then -- 6399
		return a.depth -- 6401
	end -- 6401
	local next = math.max( -- 6403
		road.min, -- 6403
		math.min(road.max, target) -- 6403
	) -- 6403
	local half = a.w / 2 -- 6404
	for ____, b in ipairs(self.boxes) do -- 6405
		do -- 6405
			local footprint = b.depth -- 6406
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6406
				goto __continue1109 -- 6411
			end -- 6411
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6413
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6414
			if a.depth <= front and next > front then -- 6414
				next = front -- 6416
			elseif a.depth >= back and next < back then -- 6416
				next = back -- 6418
			end -- 6418
		end -- 6418
		::__continue1109:: -- 6418
	end -- 6418
	return next -- 6421
end -- 6398
function Play.prototype.cartLatchBounds(self) -- 6425
	if self.room.key ~= "outside" or self.cartDocked then -- 6425
		return nil -- 6426
	end -- 6426
	local arch = self.room.arch -- 6427
	local halfWidth = self.room.cart.bodyW / 2 -- 6428
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6429
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6430
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6431
end -- 6425
function Play.prototype.slideX(self, a, dx) -- 6435
	local nx = a.x + dx -- 6436
	local half = a.w / 2 -- 6437
	local room = self.room -- 6438
	nx = math.max( -- 6439
		room.minX + half, -- 6439
		math.min(room.maxX - half, nx) -- 6439
	) -- 6439
	local i = 0 -- 6440
	do -- 6440
		i = 0 -- 6441
		while i < #self.boxes do -- 6441
			do -- 6441
				local b = self.boxes[i + 1] -- 6442
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6442
					goto __continue1118 -- 6444
				end -- 6444
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6444
					goto __continue1118 -- 6447
				end -- 6447
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6447
					goto __continue1118 -- 6450
				end -- 6450
				if nx + half > b.x0 and nx - half < b.x1 then -- 6450
					if a.x <= b.x0 then -- 6450
						nx = b.x0 - half -- 6454
					elseif a.x >= b.x1 then -- 6454
						nx = b.x1 + half -- 6456
					else -- 6456
						local canEscapeLeft = b.x0 - half >= room.minX -- 6458
						local canEscapeRight = b.x1 + half <= room.maxX -- 6459
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 6460
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6461
						if not movingOut then -- 6461
							nx = a.x -- 6463
						end -- 6463
					end -- 6463
				end -- 6463
			end -- 6463
			::__continue1118:: -- 6463
			i = i + 1 -- 6441
		end -- 6441
	end -- 6441
	local latch = self:cartLatchBounds() -- 6468
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6468
		if a.x <= latch.x then -- 6468
			nx = latch.x - half -- 6473
		elseif a.x >= latch.x + latch.width then -- 6473
			nx = latch.x + latch.width + half -- 6475
		else -- 6475
			local canEscapeLeft = latch.x - half >= room.minX -- 6477
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 6478
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 6479
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6480
			if not movingOut then -- 6480
				nx = a.x -- 6482
			end -- 6482
		end -- 6482
	end -- 6482
	a.x = nx -- 6486
end -- 6435
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6490
	local gMul = 1 -- 6491
	if usePlayerFeel == true then -- 6491
		if self.jumpCutActive and a.vy > 80 then -- 6491
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6495
		end -- 6495
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6495
			gMul = 0.8 -- 6498
		elseif not a.onGround and a.vy < -55 then -- 6498
			gMul = 1.24 -- 6500
		end -- 6500
	end -- 6500
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6503
	if a.vy < -900 then -- 6503
		a.vy = -900 -- 6505
	end -- 6505
	local ny = a.y + a.vy * dt -- 6507
	local half = a.w / 2 -- 6508
	if a.vy <= 0 then -- 6508
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6511
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6512
		local ground = self:groundAt( -- 6513
			a.x, -- 6513
			a.y + 0.5 + reach, -- 6513
			half, -- 6513
			a.depth, -- 6513
			crouchRise -- 6513
		) -- 6513
		if ny <= ground then -- 6513
			ny = ground -- 6515
			a.vy = 0 -- 6516
			a.onGround = true -- 6517
		else -- 6517
			a.onGround = false -- 6519
		end -- 6519
	else -- 6519
		a.onGround = false -- 6522
		local i = 0 -- 6523
		do -- 6523
			i = 0 -- 6524
			while i < #self.boxes do -- 6524
				do -- 6524
					local b = self.boxes[i + 1] -- 6525
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6525
						goto __continue1143 -- 6527
					end -- 6527
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6527
						goto __continue1143 -- 6530
					end -- 6530
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6530
						goto __continue1143 -- 6533
					end -- 6533
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6533
						ny = b.y0 - a.h -- 6536
						a.vy = 0 -- 6537
					end -- 6537
				end -- 6537
				::__continue1143:: -- 6537
				i = i + 1 -- 6524
			end -- 6524
		end -- 6524
	end -- 6524
	a.y = ny -- 6541
end -- 6490
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6545
	if depth == nil then -- 6545
		depth = 0 -- 6545
	end -- 6545
	if crouchRise == nil then -- 6545
		crouchRise = 0 -- 6545
	end -- 6545
	local g = -9999 -- 6546
	local i = 0 -- 6547
	do -- 6547
		i = 0 -- 6548
		while i < #self.floors do -- 6548
			local f = self.floors[i + 1] -- 6549
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6549
				g = f.y1 -- 6552
			end -- 6552
			i = i + 1 -- 6548
		end -- 6548
	end -- 6548
	do -- 6548
		i = 0 -- 6555
		while i < #self.boxes do -- 6555
			do -- 6555
				local b = self.boxes[i + 1] -- 6556
				if b.broken == true or b.hidden == true or b.soft == true then -- 6556
					goto __continue1153 -- 6558
				end -- 6558
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6560
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6560
					g = b.y1 -- 6563
				end -- 6563
			end -- 6563
			::__continue1153:: -- 6563
			i = i + 1 -- 6555
		end -- 6555
	end -- 6555
	return g -- 6566
end -- 6545
function Play.prototype.updateCamera(self, dt) -- 6569
	local p = self.player -- 6570
	local tx = p.x + p.facing * 30 -- 6571
	local ty = p.y + CAM_LOOK_UP -- 6572
	local k = math.min(1, CAM_FOLLOW * dt) -- 6573
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6574
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6575
end -- 6569
function Play.prototype.clampCamera(self, w, h) -- 6579
	local room = self.room -- 6580
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6581
	local spanX = room.maxX - room.minX -- 6582
	if spanX <= halfW * 2 then -- 6582
		self.cam.x = (room.minX + room.maxX) / 2 -- 6584
	else -- 6584
		self.cam.x = math.max( -- 6586
			room.minX + halfW, -- 6586
			math.min(room.maxX - halfW, self.cam.x) -- 6586
		) -- 6586
	end -- 6586
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6589
	local spanY = room.height -- 6590
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6591
	if spanY <= halfH * 2 then -- 6591
		self.cam.y = camY -- 6593
	else -- 6593
		self.cam.y = math.max( -- 6595
			camY, -- 6595
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6595
		) -- 6595
	end -- 6595
end -- 6579
function Play.prototype.flashSet(self, text, t) -- 6599
	self.flash = text -- 6600
	self.flashT = t -- 6601
end -- 6599
function Play.prototype.statusText(self) -- 6605
	local p = self.player -- 6606
	local parts = {} -- 6607
	local who = self.childMode and "小满" or "周戍" -- 6608
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6609
	if self.room.key == "prologue" then -- 6609
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6612
		if self.phase == "prologue-wake" then -- 6612
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6614
		elseif self.phase == "prologue-shadow" then -- 6614
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6616
		elseif self.phase == "prologue-escape" then -- 6616
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6618
		elseif self.phase == "prologue-hide" then -- 6618
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6620
		elseif self.phase == "prologue-wait" then -- 6620
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6622
		elseif self.phase == "prologue-give" then -- 6622
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6624
		else -- 6624
			parts[#parts + 1] = "跟随" -- 6626
		end -- 6626
		if self.paused then -- 6626
			parts[#parts + 1] = "已暂停" -- 6629
		end -- 6629
		return table.concat(parts, " · ") -- 6631
	end -- 6631
	if self.room.key == "street" then -- 6631
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6634
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6635
		if self.paused then -- 6635
			parts[#parts + 1] = "已暂停" -- 6637
		end -- 6637
		return table.concat(parts, " · ") -- 6639
	end -- 6639
	if self.room.key == "gate" then -- 6639
		local ____temp_188 -- 6642
		if self.room.story == nil then -- 6642
			____temp_188 = nil -- 6642
		else -- 6642
			____temp_188 = self.room.story.gate -- 6642
		end -- 6642
		local g = ____temp_188 -- 6642
		if g ~= nil then -- 6642
			parts[#parts + 1] = self:gateLabel() -- 6644
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6645
				0, -- 6646
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6646
			))) .. " 秒" -- 6646
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6647
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6648
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6649
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6650
			if self.gateFailCount > 0 then -- 6650
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6652
			end -- 6652
			if self.flash ~= "" then -- 6652
				parts[#parts + 1] = self.flash -- 6655
			end -- 6655
		end -- 6655
		if self.paused then -- 6655
			parts[#parts + 1] = "已暂停" -- 6659
		end -- 6659
		return table.concat(parts, " · ") -- 6661
	end -- 6661
	if self.room.key == "forest" then -- 6661
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6664
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6665
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6666
		if self.caughtT > 0 then -- 6666
			parts[#parts + 1] = "复位中" -- 6668
		end -- 6668
		if self.paused then -- 6668
			parts[#parts + 1] = "已暂停" -- 6671
		end -- 6671
		return table.concat(parts, " · ") -- 6673
	end -- 6673
	if self.room.key == "tower" then -- 6673
		if self.phase == "tower-wait" then -- 6673
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6677
		elseif self.phase == "tower-knock" then -- 6677
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6679
		elseif self.phase == "tower-enter" then -- 6679
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6681
		elseif self.phase == "tower-desk" then -- 6681
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6683
		elseif self.phase == "tower-given" then -- 6683
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6685
		else -- 6685
			parts[#parts + 1] = "片尾" -- 6687
		end -- 6687
		if self.paused then -- 6687
			parts[#parts + 1] = "已暂停" -- 6690
		end -- 6690
		return table.concat(parts, " · ") -- 6692
	end -- 6692
	if self.room.key == "village" then -- 6692
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6695
		if self.hasBottle then -- 6695
			parts[#parts + 1] = "有瓶" -- 6697
		elseif self.bottleFly ~= nil then -- 6697
			parts[#parts + 1] = "瓶在飞" -- 6699
		else -- 6699
			parts[#parts + 1] = "空手" -- 6701
		end -- 6701
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6703
		if self.scavChase then -- 6703
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6705
		end -- 6705
		if self.passed then -- 6705
			parts[#parts + 1] = "已过通行线" -- 6708
		end -- 6708
		if self.paused then -- 6708
			parts[#parts + 1] = "已暂停" -- 6711
		end -- 6711
		return table.concat(parts, " · ") -- 6713
	end -- 6713
	local isChild = self.childMode -- 6716
	if isChild then -- 6716
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6718
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6719
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6720
	else -- 6720
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6722
		if p.rollT > 0 then -- 6722
			parts[#parts + 1] = "翻滚中" -- 6724
		end -- 6724
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6726
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6727
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6728
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6729
	end -- 6729
	if self.checkpoint >= 0 then -- 6729
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6732
	end -- 6732
	if self.paused then -- 6732
		parts[#parts + 1] = "已暂停" -- 6735
	end -- 6735
	return table.concat(parts, " · ") -- 6737
end -- 6605
function Play.prototype.aliveEnemies(self) -- 6741
	local n = 0 -- 6742
	local i = 0 -- 6743
	do -- 6743
		i = 0 -- 6744
		while i < #self.enemies do -- 6744
			if self.enemies[i + 1].alive then -- 6744
				n = n + 1 -- 6746
			end -- 6746
			i = i + 1 -- 6744
		end -- 6744
	end -- 6744
	return n -- 6749
end -- 6741
function Play.prototype.threatened(self) -- 6754
	do -- 6754
		local i = 0 -- 6755
		while i < #self.enemies do -- 6755
			local e = self.enemies[i + 1] -- 6756
			if e.alive and e.warnT > 0 then -- 6756
				return true -- 6758
			end -- 6758
			i = i + 1 -- 6755
		end -- 6755
	end -- 6755
	return false -- 6761
end -- 6754
function Play.prototype.gateSecondsLeft(self) -- 6764
	local ____temp_189 -- 6765
	if self.room.story == nil then -- 6765
		____temp_189 = nil -- 6765
	else -- 6765
		____temp_189 = self.room.story.gate -- 6765
	end -- 6765
	local g = ____temp_189 -- 6765
	if g == nil then -- 6765
		return 0 -- 6767
	end -- 6767
	return math.max( -- 6769
		0, -- 6769
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6769
	) -- 6769
end -- 6764
function Play.prototype.gateLabel(self) -- 6772
	if self.phase == "gate-idle" then -- 6772
		return "待就位" -- 6774
	end -- 6774
	if self.phase == "gate-hold" then -- 6774
		return "守点中" -- 6777
	end -- 6777
	if self.phase == "gate-send" then -- 6777
		return "送别" -- 6780
	end -- 6780
	if self.phase == "gate-farewell" then -- 6780
		return "嘱咐 " .. tostring(self.phaseTick) -- 6783
	end -- 6783
	if self.phase == "gate-count" then -- 6783
		return "数数 " .. tostring(self.countTick) -- 6786
	end -- 6786
	return "她走" -- 6788
end -- 6772
function Play.prototype.dogLabel(self) -- 6792
	if self.dogState == "ear" then -- 6792
		return "转耳" -- 6794
	end -- 6794
	if self.dogState == "chase" then -- 6794
		return "追" -- 6797
	end -- 6797
	if self.dogState == "sniff" then -- 6797
		return "停" -- 6800
	end -- 6800
	if self.dogState == "back" then -- 6800
		return "回线" -- 6803
	end -- 6803
	return "巡逻" -- 6805
end -- 6792
function Play.prototype.doorXOf(self) -- 6808
	local ____temp_190 -- 6809
	if self.room.story == nil then -- 6809
		____temp_190 = nil -- 6809
	else -- 6809
		____temp_190 = self.room.story.tower -- 6809
	end -- 6809
	local t = ____temp_190 -- 6809
	return t == nil and 0 or t.doorX -- 6810
end -- 6808
function Play.prototype.scavLabel(self) -- 6814
	if self.scavState == "chase" then -- 6814
		return "追" -- 6816
	end -- 6816
	if self.scavState == "turn" then -- 6816
		return "转头" -- 6819
	end -- 6819
	if self.scavState == "walk" then -- 6819
		return "赶来" -- 6822
	end -- 6822
	if self.scavState == "stall" then -- 6822
		return "停住" -- 6825
	end -- 6825
	if self.scavState == "back" then -- 6825
		return "回位" -- 6828
	end -- 6828
	return "巡逻" -- 6830
end -- 6814
function Play.prototype.hintText(self) -- 6834
	if self.paused then -- 6834
		return "Esc 继续 · R 重置" -- 6836
	end -- 6836
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6836
		if self:threatened() then -- 6836
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6842
		end -- 6842
		if self.coverHug then -- 6842
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6845
		end -- 6845
		if self.coverNear then -- 6845
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6848
		end -- 6848
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6850
	end -- 6850
	if self.flash ~= "" then -- 6850
		return self.flash -- 6853
	end -- 6853
	if self.room.key == "prologue" then -- 6853
		if self.phase == "prologue-wake" then -- 6853
			return "父亲在门外唤 · 小满睁眼" -- 6857
		end -- 6857
		if self.phase == "prologue-shadow" then -- 6857
			return "墙上两道人影 · 碗滚到脚边" -- 6860
		end -- 6860
		if self.phase == "prologue-escape" then -- 6860
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6863
		end -- 6863
		if self.phase == "prologue-hide" then -- 6863
			return "柜门合上 · 屏住呼吸" -- 6866
		end -- 6866
		if self.phase == "prologue-wait" then -- 6866
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6869
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6870
		end -- 6870
		if self.phase == "prologue-give" then -- 6870
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6873
		end -- 6873
		return "她跟着你了 · 两人一起走到门口 680" -- 6875
	end -- 6875
	if self.room.key == "street" then -- 6875
		if self:aliveEnemies() > 0 then -- 6875
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6879
		end -- 6879
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6881
	end -- 6881
	if self.room.key == "gate" then -- 6881
		local ____temp_191 -- 6884
		if self.room.story == nil then -- 6884
			____temp_191 = nil -- 6884
		else -- 6884
			____temp_191 = self.room.story.gate -- 6884
		end -- 6884
		local g = ____temp_191 -- 6884
		if g ~= nil then -- 6884
			if self.phase == "gate-idle" then -- 6884
				if self.gateNeedConfirm then -- 6884
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 6888
				end -- 6888
				if self:isGatePartnerReady() then -- 6888
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 6893
				end -- 6893
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 6897
			end -- 6897
			if self.phase == "gate-hold" then -- 6897
				if self.coveredFlash > 0 then -- 6897
					return "掩体挡下了这一枪 · 别露头" -- 6901
				end -- 6901
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6903
			end -- 6903
			if self.phase == "gate-send" then -- 6903
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6906
			end -- 6906
			if self.phase == "gate-farewell" then -- 6906
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6909
			end -- 6909
			if self.phase == "gate-count" then -- 6909
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6909
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6913
				end -- 6913
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6915
			end -- 6915
			return "她自己走 · 向右走出城门" -- 6917
		end -- 6917
	end -- 6917
	if self.room.key == "forest" then -- 6917
		if self.dogState == "chase" then -- 6917
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6922
		end -- 6922
		if self.dogState == "ear" then -- 6922
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6925
		end -- 6925
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6927
	end -- 6927
	if self.room.key == "tower" then -- 6927
		if self.phase == "tower-wait" then -- 6927
			return "走到门前 445 点一次 E 敲两下" -- 6931
		end -- 6931
		if self.phase == "tower-knock" then -- 6931
			return "敲两下 · 等门开" -- 6934
		end -- 6934
		if self.phase == "tower-given" then -- 6934
			return "递交针套和纸条 · 看登记簿最后一行" -- 6937
		end -- 6937
		return "片尾 · 点 E 再玩一次，回到序章" -- 6939
	end -- 6939
	if self.room.key == "village" then -- 6939
		if self.bottleFly ~= nil then -- 6939
			return "等瓶子落地 · 触地才发声" -- 6943
		end -- 6943
		if self.hasBottle then -- 6943
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6946
		end -- 6946
		if self.passed then -- 6946
			return "右侧暗渠口 · 蹲下向后墙走" -- 6949
		end -- 6949
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6951
	end -- 6951
	if self.room.key == "outside" then -- 6951
		if self.focusCart then -- 6951
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6955
		end -- 6955
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6957
	end -- 6957
	if self.escort.state == "frozen" then -- 6957
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6957
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6961
		end -- 6961
		return "小满吓住了 · 走过去，靠近再点 E" -- 6963
	end -- 6963
	if self.escort.state == "calming" then -- 6963
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6966
	end -- 6966
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6968
end -- 6834
__TS__SetDescriptor( -- 6834
	Play.prototype, -- 6834
	"paused", -- 6834
	{ -- 6834
		get = function(self) -- 6834
			return self.isPaused -- 678
		end, -- 678
		set = function(self, value) -- 678
			self.isPaused = value -- 680
			if value then -- 680
				self.jumpBufT = 0 -- 681
			end -- 681
		end -- 681
	}, -- 681
	true -- 681
) -- 681
return ____exports -- 681