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
function makeActor(room, index) -- 7011
	local sp = room.spawns -- 7012
	if index < 0 or index >= #sp then -- 7012
		return { -- 7014
			x = 0, -- 7014
			y = 0, -- 7014
			depth = 0, -- 7014
			depthSpeed = 0, -- 7014
			vx = 0, -- 7014
			vy = 0, -- 7014
			w = CHILD_W, -- 7014
			h = CHILD_H, -- 7014
			onGround = true, -- 7014
			facing = 1, -- 7014
			crouch = false, -- 7014
			rollT = 0, -- 7014
			covered = false, -- 7014
			alive = false -- 7014
		} -- 7014
	end -- 7014
	local s = sp[index + 1] -- 7016
	local child = s.h < SOLDIER_H -- 7017
	local ground = room.depth -- 7018
	local depth = ground == nil and 0 or math.max( -- 7019
		ground.min, -- 7019
		math.min(ground.max, s.depth or 0) -- 7019
	) -- 7019
	return { -- 7020
		x = s.x, -- 7021
		y = s.y, -- 7021
		depth = depth, -- 7021
		depthSpeed = 0, -- 7021
		vx = 0, -- 7021
		vy = 0, -- 7021
		w = child and CHILD_W or SOLDIER_W, -- 7022
		h = child and CHILD_H or SOLDIER_H, -- 7023
		onGround = true, -- 7024
		facing = 1, -- 7024
		crouch = false, -- 7024
		rollT = 0, -- 7024
		covered = false, -- 7024
		alive = true -- 7024
	} -- 7024
end -- 7024
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 7029
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 7030
end -- 7029
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 7037
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 7038
end -- 7037
function rayInterval(origin, direction, min, max) -- 7045
	if direction == 0 then -- 7045
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 7047
	end -- 7047
	local a = (min - origin) / direction -- 7049
	local b = (max - origin) / direction -- 7050
	return { -- 7051
		min = math.min(a, b), -- 7051
		max = math.max(a, b) -- 7051
	} -- 7051
end -- 7051
function hitBox(ray, box) -- 7055
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 7056
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 7057
	local enter = math.max(0, x.min, y.min) -- 7058
	local leave = math.min(99999, x.max, y.max) -- 7059
	if box.depth ~= nil then -- 7059
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 7061
		enter = math.max(enter, depth.min) -- 7062
		leave = math.min(leave, depth.max) -- 7063
	end -- 7063
	return leave >= enter and enter or -1 -- 7065
end -- 7065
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
function Play.prototype.____constructor(self, room, resume, run) -- 725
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
	self.inBrushCover = false -- 516
	self.scavSee = 0 -- 518
	self.scavChase = false -- 519
	self.gateSpawned = 0 -- 521
	self.gateFailCount = 0 -- 523
	self.isCampaign = false -- 527
	self.archiveDirty = false -- 535
	self.sessionDirty = false -- 537
	self.restartStory = false -- 539
	self.wellOpen = false -- 541
	self.wellX = 430 -- 543
	self.wellTaken = false -- 545
	self.museumReturn = false -- 547
	self.endingLines = {"", ""} -- 549
	self.towerDoorOpen = false -- 551
	self.towerHanded = false -- 552
	self.deskHold = 0 -- 553
	self.towerEndMustRelease = false -- 555
	self.equippedWeapon = "standard_gun" -- 590
	self.craftBench = { -- 592
		active = false, -- 593
		firstCraftDone = false, -- 594
		justCraftedTimer = 0, -- 595
		inventory = {}, -- 596
		recipes = {}, -- 597
		equippedWeapon = "standard_gun" -- 598
	} -- 598
	self.handledCraftRequests = {} -- 601
	self.benchReach = 48 -- 603
	self.pickups = {} -- 607
	self.rejectedPickupsInReach = {} -- 608
	self.reloadT = 0 -- 610
	self.objectiveDone = false -- 614
	self.hint = "" -- 616
	self.roomStartTick = 0 -- 618
	self.cartHitT = 0 -- 620
	self.cartExposed = false -- 621
	self.storyRoute = "" -- 625
	self.storySettled = false -- 627
	self.hpAtGate = -1 -- 629
	self.maxHpAtGate = -1 -- 630
	self.gatePreviewHp = 0 -- 632
	self.gateCountDoneEmitted = false -- 634
	self.gateBarrierFlashCd = 0 -- 636
	self.handTicks = 0 -- 638
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 640
	self.handArmed = false -- 642
	self.handDone = false -- 644
	self.lineSaid = false -- 645
	self.tied = false -- 647
	self.pathDone = false -- 649
	self.carryOn = false -- 651
	self.escortDone = false -- 653
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 657
	self.escapeRemaining = 0 -- 659
	self.escapeRetryCount = 0 -- 661
	self.introTick = 0 -- 663
	self.reloadOpen = false -- 667
	self.reloadAnswerTicks = 0 -- 669
	self.reloadWorldTicks = 0 -- 671
	self.reloadPath = {RELOAD_START} -- 673
	self.reloadPendingEffect = "" -- 675
	self.reloadTryCount = 0 -- 677
	self.talentModalActive = false -- 680
	self.useEscortDeathSummary = false -- 681
	self.escortFailed = false -- 682
	self.escortFailedTicks = 0 -- 683
	self.escortSummary = nil -- 684
	self.fieldWedgeSeq = 0 -- 692
	self.coyoteT = 0 -- 695
	self.jumpBufT = 0 -- 696
	self.bufferedJumpReleased = false -- 697
	self.playerJumped = false -- 698
	self.jumpCutActive = false -- 699
	self.isPaused = false -- 701
	self.ticks = 0 -- 708
	self.view = {zoom = 1, ox = 0, oy = 0} -- 710
	self.ox = 0 -- 712
	self.aimX = 0 -- 714
	self.aimY = 0 -- 715
	self.viewW = 0 -- 717
	self.viewH = 0 -- 718
	self.ox = room.originX -- 727
	self.room = withOrigin(room) -- 728
	local wr = self.room -- 729
	self.run = run or createRun() -- 730
	self.inventory = self.run.inventory -- 731
	self.archive = self.run.archive -- 732
	local story = self.run.story -- 733
	local savedEq = story.equippedWeapon -- 734
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 734
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 736
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 736
		self.equippedWeapon = savedEq -- 738
	else -- 738
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 740
	end -- 740
	self.isCampaign = wr.campaign ~= nil -- 742
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 743
	self:buildWorld() -- 744
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 747
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 749
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 750
	local soloRoom = wr.key == "museum" -- 752
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 753
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 754
	self.player = makeActor(wr, playerIdx) -- 755
	self.partner = makeActor(wr, partnerIdx) -- 756
	self.phase = phaseOf(wr.key) -- 757
	if soloRoom then -- 757
		if self.run.source == "chapter" then -- 757
			self.phase = "museum-cabinet" -- 761
		else -- 761
			local mp = self.archive.museumPhase -- 764
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 765
		end -- 765
	end -- 765
	if wr.story ~= nil then -- 765
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 772
	end -- 772
	self.dogDepth = DOG_DEPTH -- 774
	self.dogTargetDepth = DOG_DEPTH -- 775
	self.cam.x = self.player.x -- 776
	self.cam.y = self.player.y + CAM_LOOK_UP -- 777
	self.cartAxle = wr.cart.startX -- 778
	self.escort = __TS__New( -- 779
		Escort, -- 779
		safeAnchorX(wr.marks) -- 779
	) -- 779
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 780
	self.scavDepth = SCAVENGER_DEPTH -- 781
	self.scavTargetDepth = SCAVENGER_DEPTH -- 782
	if self.isCampaign then -- 782
		self:setupCampaign() -- 784
	else -- 784
		self:buildEnemies() -- 786
	end -- 786
	if resume ~= nil and resume.checkpoint > 0 then -- 786
		self.checkpoint = resume.checkpoint -- 790
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 790
			self.cartAxle = self.room.cart.endX -- 792
			self.cartDocked = true -- 793
			self.player.x = self.ox + 380 -- 796
			self.player.y = 0 -- 797
			self.player.vy = 0 -- 798
			self.player.onGround = true -- 799
			self.cam.x = self.player.x -- 800
			self.cam.y = self.player.y + CAM_LOOK_UP -- 801
		end -- 801
	end -- 801
	self:restoreStory() -- 804
	if wr.key == "tutorial" then -- 804
		self.tutorialDirector = __TS__New(TutorialDirector) -- 806
		self.tutorialDirector:init(self) -- 807
	end -- 807
end -- 725
function Play.prototype.isNearTowerDoor(self) -- 558
	local ____opt_0 = self.room.story -- 558
	local t = ____opt_0 and ____opt_0.tower -- 559
	if self.room.key ~= "tower" or t == nil then -- 559
		return false -- 561
	end -- 561
	return math.abs(self.player.x - t.doorX) <= 50 and self.player.depth >= -108 and self.player.depth <= 68 -- 563
end -- 558
function Play.prototype.isNearTowerDesk(self) -- 569
	if self.room.key ~= "tower" then -- 569
		return false -- 571
	end -- 571
	local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 573
	return math.abs(self.player.x - deskX) <= 105 and math.abs(self.player.depth) <= 92 and self.player.y < 36 -- 574
end -- 569
function Play.prototype.towerEndReady(self) -- 580
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 581
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 582
end -- 580
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 812
	if self.childMode then -- 812
		self:swapToSoldier(x, partnerX) -- 814
		return -- 815
	end -- 815
	self.player.alive = true -- 817
	self.player.x = self.ox + x -- 818
	self.player.y = 0 -- 819
	self.player.depth = 0 -- 820
	self.player.vx = 0 -- 821
	self.player.vy = 0 -- 822
	self.player.onGround = true -- 823
	self.player.crouch = false -- 824
	self.player.h = SOLDIER_H -- 825
	self.player.facing = 1 -- 826
	self.partner.alive = true -- 827
	self.partner.x = self.ox + partnerX -- 828
	self.partner.y = 0 -- 829
	self.partner.depth = 0 -- 830
	self.partner.vx = 0 -- 831
	self.partner.vy = 0 -- 832
	self.partner.crouch = false -- 833
	self.partner.h = CHILD_H -- 834
	self.cam.x = self.player.x -- 835
end -- 812
function Play.prototype.enterTutorialChildStep(self, x) -- 839
	if not self.childMode then -- 839
		self:swapToChild(x) -- 841
		return -- 842
	end -- 842
	self.player.alive = true -- 844
	self.player.x = self.ox + x -- 845
	self.player.y = 0 -- 846
	self.player.depth = 0 -- 847
	self.player.vx = 0 -- 848
	self.player.vy = 0 -- 849
	self.player.onGround = true -- 850
	self.player.crouch = false -- 851
	self.player.h = CHILD_H -- 852
	self.player.facing = 1 -- 853
	self.cam.x = self.player.x -- 854
end -- 839
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 858
	local ____self_enemies_2 = self.enemies -- 858
	____self_enemies_2[#____self_enemies_2 + 1] = { -- 859
		x = self.ox + x, -- 860
		y = 0, -- 861
		depth = depth, -- 862
		w = 26, -- 863
		h = 84, -- 864
		alive = true, -- 865
		hitT = 0, -- 866
		warnT = 0, -- 867
		fireCd = kind == "gunner" and 45 or 999999, -- 868
		kind = kind -- 869
	} -- 869
end -- 858
function Play.prototype.recipeViews(self) -- 883
	local out = {} -- 884
	local i = 0 -- 885
	do -- 885
		i = 0 -- 886
		while i < #CRAFT_RECIPES do -- 886
			local r = CRAFT_RECIPES[i + 1] -- 887
			local cost = {} -- 888
			if r.cost.wood ~= nil then -- 888
				cost.wood = r.cost.wood -- 890
			end -- 890
			if r.cost.bell ~= nil then -- 890
				cost.bell = r.cost.bell -- 893
			end -- 893
			out[#out + 1] = { -- 895
				id = r.id, -- 896
				name = r.name, -- 897
				desc = r.desc, -- 898
				enhancedEffect = r.enhancedEffect, -- 899
				cost = cost, -- 900
				crafted = self.run.story.craftedWeapon == r.id -- 901
			} -- 901
			i = i + 1 -- 886
		end -- 886
	end -- 886
	if self.archive.artifactOwned then -- 886
		out[#out + 1] = { -- 906
			id = ARTIFACT_WEAPON_ID, -- 907
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 908
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 909
			enhancedEffect = "light", -- 910
			cost = {}, -- 911
			crafted = true -- 912
		} -- 912
	end -- 912
	return out -- 915
end -- 883
function Play.prototype.syncCraftBench(self) -- 919
	local view = self.craftBench -- 920
	local inv = self.run.inventory -- 921
	view.inventory = { -- 922
		wood = inv.wood, -- 922
		bell = inv.bell, -- 922
		scrap = inv.scrap, -- 922
		wedge = inv.wedge, -- 922
		ammo = inv.ammo -- 922
	} -- 922
	view.recipes = self:recipeViews() -- 923
	view.equippedWeapon = self.equippedWeapon -- 924
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 925
	if view.justCraftedTimer > 0 then -- 925
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 927
	end -- 927
end -- 919
function Play.prototype.inCraftBenchReach(self) -- 931
	local x = self.player.x - self.room.minX -- 932
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 933
end -- 931
function Play.prototype.openCraftBench(self) -- 937
	if self.room.key ~= "escort3" or self.craftBench.active then -- 937
		return -- 939
	end -- 939
	self.jumpBufT = 0 -- 941
	self.craftBench.active = true -- 942
	self.carryOn = false -- 943
	self.run.story.carry = false -- 944
	self.player.vx = 0 -- 945
	self.player.vy = 0 -- 946
	self.craftBench.justCraftedTimer = 0 -- 947
	self:syncCraftBench() -- 948
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 949
	self:log("开工台") -- 950
	self:emit( -- 951
		"benchOpen", -- 951
		{ -- 951
			recipes = __TS__ArrayMap( -- 952
				self.craftBench.recipes, -- 952
				function(____, r) return r.id end -- 952
			), -- 952
			inventory = self.craftBench.inventory, -- 953
			carry = self.carryOn -- 954
		} -- 954
	) -- 954
end -- 937
function Play.prototype.closeCraftBench(self) -- 959
	if not self.craftBench.active then -- 959
		return -- 961
	end -- 961
	self.craftBench.active = false -- 963
	self.craftBench.justCraftedTimer = 0 -- 964
	self.carryOn = true -- 965
	self.run.story.carry = true -- 966
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 967
	self:log("离站背起") -- 968
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 969
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 969
		self:triggerDeferredEscort3Draft() -- 971
	end -- 971
end -- 959
function Play.prototype.triggerDeferredEscort3Draft(self) -- 976
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 976
		return false -- 978
	end -- 978
	if self.run.story.talents == nil then -- 978
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 981
	end -- 981
	local st = self.run.story.talents -- 983
	if not st.deferred and st.room == "escort3" then -- 983
		return false -- 985
	end -- 985
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 987
	if self.useEscortDeathSummary and #st.offers > 0 then -- 987
		self.jumpBufT = 0 -- 989
		self.talentModalActive = true -- 990
	end -- 990
	self.sessionDirty = true -- 992
	return #st.offers > 0 -- 993
end -- 976
function Play.prototype.openTalentDraft(self) -- 997
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 997
		self.jumpBufT = 0 -- 999
		self.talentModalActive = true -- 1000
	end -- 1000
end -- 997
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1008
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1008
		return false -- 1010
	end -- 1010
	local recipe = findRecipe(recipeId) -- 1012
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1012
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1014
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1015
		return false -- 1016
	end -- 1016
	local missing = missingMaterials(self.run.inventory, recipe) -- 1018
	if #missing > 0 then -- 1018
		self:flashSet( -- 1020
			"缺料 · " .. table.concat(missing, " / "), -- 1020
			1.6 -- 1020
		) -- 1020
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1021
		return false -- 1022
	end -- 1022
	payMaterials(self.run.inventory, recipe) -- 1024
	self.handledCraftRequests[requestId] = true -- 1025
	self.run.story.craftedWeapon = recipe.id -- 1026
	self.run.story.equippedWeapon = recipe.id -- 1027
	self.equippedWeapon = recipe.id -- 1028
	self.sessionDirty = true -- 1029
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1030
	self.craftBench.firstCraftDone = true -- 1031
	self:syncCraftBench() -- 1032
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1033
	self:log("改制 " .. recipe.id) -- 1034
	self:emit("benchCraft", { -- 1035
		recipeId = recipe.id, -- 1036
		weapon = recipe.id, -- 1037
		effect = recipe.enhancedEffect, -- 1038
		wood = self.run.inventory.wood, -- 1039
		bell = self.run.inventory.bell -- 1040
	}) -- 1040
	return true -- 1042
end -- 1008
function Play.prototype.equipWeapon(self, weaponId) -- 1046
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1047
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1047
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1049
		return false -- 1050
	end -- 1050
	self.equippedWeapon = weaponId -- 1052
	self.run.story.equippedWeapon = weaponId -- 1053
	self.sessionDirty = true -- 1054
	self:syncCraftBench() -- 1055
	self:flashSet( -- 1056
		"已装备 " .. weaponNameOf(weaponId), -- 1056
		1 -- 1056
	) -- 1056
	self:emit("benchEquip", {weapon = weaponId}) -- 1057
	return true -- 1058
end -- 1046
function Play.prototype.toggleArtifactWeapon(self) -- 1062
	if not self.archive.artifactOwned or self.childMode then -- 1062
		return false -- 1064
	end -- 1064
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1064
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1067
		return self:equipWeapon(fallback) -- 1068
	end -- 1068
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1070
end -- 1062
function Play.prototype.exportSession(self) -- 1074
	self:syncStory() -- 1075
	local story = self.run.story -- 1076
	local inv = self.run.inventory -- 1077
	local taken = {} -- 1078
	for k in pairs(self.run.taken) do -- 1079
		if self.run.taken[k] == true then -- 1079
			taken[#taken + 1] = k -- 1081
		end -- 1081
	end -- 1081
	local segments = {} -- 1084
	for k in pairs(story.segments) do -- 1085
		if story.segments[k] == true then -- 1085
			segments[#segments + 1] = k -- 1087
		end -- 1087
	end -- 1087
	local props = {} -- 1090
	for k in pairs(self.run.props) do -- 1091
		local st = self.run.props[k] -- 1092
		if st ~= nil then -- 1092
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1094
		end -- 1094
	end -- 1094
	local talentRanks = {} -- 1103
	if story.talents ~= nil then -- 1103
		local ti = 0 -- 1105
		do -- 1105
			ti = 0 -- 1106
			while ti < #ALL_TALENTS do -- 1106
				local tid = ALL_TALENTS[ti + 1] -- 1107
				local rk = story.talents.ranks[tid] or 0 -- 1108
				if rk > 0 then -- 1108
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1110
				end -- 1110
				ti = ti + 1 -- 1106
			end -- 1106
		end -- 1106
	end -- 1106
	local ____temp_10 = self.escortFailed and "escort1" or self.room.key -- 1116
	local ____temp_11 = self.escortFailed and 0 or self.checkpoint -- 1117
	local ____self_run_seed_12 = self.run.seed -- 1118
	local ____story_route_13 = story.route -- 1119
	local ____story_hp_14 = story.hp -- 1120
	local ____story_maxHp_15 = story.maxHp -- 1121
	local ____story_hpAtGate_16 = story.hpAtGate -- 1122
	local ____story_maxHpAtGate_17 = story.maxHpAtGate -- 1123
	local ____story_settled_18 = story.settled -- 1124
	local ____self_phase_19 = self.phase -- 1125
	local ____story_countTick_20 = story.countTick -- 1126
	local ____story_phaseTick_21 = story.phaseTick -- 1127
	local ____story_handTicks_22 = story.handTicks -- 1128
	local ____story_handDone_23 = story.handDone -- 1129
	local ____story_lineSaid_24 = story.lineSaid -- 1130
	local ____story_tied_25 = story.tied -- 1131
	local ____story_carry_26 = story.carry -- 1132
	local ____story_escortDone_27 = story.escortDone -- 1133
	local ____story_craftedWeapon_28 = story.craftedWeapon -- 1134
	local ____self_equippedWeapon_29 = self.equippedWeapon -- 1135
	local ____inv_wood_30 = inv.wood -- 1136
	local ____inv_bell_31 = inv.bell -- 1137
	local ____inv_scrap_32 = inv.scrap -- 1138
	local ____inv_wedge_33 = inv.wedge -- 1139
	local ____inv_ammo_34 = inv.ammo -- 1140
	local ____inv_shield_35 = inv.shield -- 1141
	local ____inv_pass_36 = inv.pass -- 1142
	local ____inv_quickbelt_37 = inv.quickbelt -- 1143
	local ____taken_38 = taken -- 1144
	local ____segments_39 = segments -- 1145
	local ____self_cartAxle_40 = self.cartAxle -- 1146
	local ____self_cartDocked_41 = self.cartDocked -- 1147
	local ____self_run_route_42 = self.run.route -- 1148
	local ____self_run_joined_43 = self.run.joined -- 1149
	local ____self_run_c1Latch_44 = self.run.c1Latch -- 1150
	local ____self_run_c2Latch_45 = self.run.c2Latch -- 1151
	local ____temp_46 = story.talents ~= nil and story.talents.randomState or 0 -- 1152
	local ____temp_47 = story.talents ~= nil and story.talents.room or "" -- 1153
	local ____temp_48 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1154
	local ____talentRanks_49 = talentRanks -- 1155
	local ____temp_50 = story.talents ~= nil and story.talents.attempt or 1 -- 1156
	local ____temp_51 = story.talents ~= nil and story.talents.variant or 0 -- 1157
	local ____temp_3 -- 1158
	if story.talents ~= nil then -- 1158
		____temp_3 = story.talents.deferred -- 1158
	else -- 1158
		____temp_3 = false -- 1158
	end -- 1158
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1159
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1160
	local ____temp_54 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1161
	local ____temp_55 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1162
	local ____props_56 = props -- 1163
	local ____table_escortFailed_4 -- 1164
	if self.escortFailed then -- 1164
		____table_escortFailed_4 = nil -- 1164
	else -- 1164
		____table_escortFailed_4 = self.player.x -- 1164
	end -- 1164
	local ____table_escortFailed_5 -- 1165
	if self.escortFailed then -- 1165
		____table_escortFailed_5 = nil -- 1165
	else -- 1165
		____table_escortFailed_5 = self.player.y -- 1165
	end -- 1165
	local ____table_escortFailed_6 -- 1166
	if self.escortFailed then -- 1166
		____table_escortFailed_6 = nil -- 1166
	else -- 1166
		____table_escortFailed_6 = self.player.depth -- 1166
	end -- 1166
	local ____temp_7 -- 1167
	if self.escortFailed or not self.partner.alive then -- 1167
		____temp_7 = nil -- 1167
	else -- 1167
		____temp_7 = self.partner.x -- 1167
	end -- 1167
	local ____temp_8 -- 1168
	if self.escortFailed or not self.partner.alive then -- 1168
		____temp_8 = nil -- 1168
	else -- 1168
		____temp_8 = self.partner.y -- 1168
	end -- 1168
	local ____temp_9 -- 1169
	if self.escortFailed or not self.partner.alive then -- 1169
		____temp_9 = nil -- 1169
	else -- 1169
		____temp_9 = self.partner.depth -- 1169
	end -- 1169
	return { -- 1114
		roomKey = ____temp_10, -- 1116
		checkpoint = ____temp_11, -- 1117
		seed = ____self_run_seed_12, -- 1118
		route = ____story_route_13, -- 1119
		hp = ____story_hp_14, -- 1120
		maxHp = ____story_maxHp_15, -- 1121
		hpAtGate = ____story_hpAtGate_16, -- 1122
		maxHpAtGate = ____story_maxHpAtGate_17, -- 1123
		settled = ____story_settled_18, -- 1124
		phase = ____self_phase_19, -- 1125
		countTick = ____story_countTick_20, -- 1126
		phaseTick = ____story_phaseTick_21, -- 1127
		handTicks = ____story_handTicks_22, -- 1128
		handDone = ____story_handDone_23, -- 1129
		lineSaid = ____story_lineSaid_24, -- 1130
		tied = ____story_tied_25, -- 1131
		carry = ____story_carry_26, -- 1132
		escortDone = ____story_escortDone_27, -- 1133
		craftedWeapon = ____story_craftedWeapon_28, -- 1134
		equippedWeapon = ____self_equippedWeapon_29, -- 1135
		wood = ____inv_wood_30, -- 1136
		bell = ____inv_bell_31, -- 1137
		scrap = ____inv_scrap_32, -- 1138
		wedge = ____inv_wedge_33, -- 1139
		ammo = ____inv_ammo_34, -- 1140
		shield = ____inv_shield_35, -- 1141
		pass = ____inv_pass_36, -- 1142
		quickbelt = ____inv_quickbelt_37, -- 1143
		taken = ____taken_38, -- 1144
		segments = ____segments_39, -- 1145
		cartAxle = ____self_cartAxle_40, -- 1146
		cartDocked = ____self_cartDocked_41, -- 1147
		campaignRoute = ____self_run_route_42, -- 1148
		joined = ____self_run_joined_43, -- 1149
		c1Latch = ____self_run_c1Latch_44, -- 1150
		c2Latch = ____self_run_c2Latch_45, -- 1151
		talentSeed = ____temp_46, -- 1152
		talentRoom = ____temp_47, -- 1153
		talentOffers = ____temp_48, -- 1154
		talentRanks = ____talentRanks_49, -- 1155
		escortAttempt = ____temp_50, -- 1156
		escortVariant = ____temp_51, -- 1157
		talentDeferred = ____temp_3, -- 1158
		talentVitality = ____temp_52, -- 1159
		talentReload = ____temp_53, -- 1160
		talentGuard = ____temp_54, -- 1161
		talentCraft = ____temp_55, -- 1162
		props = ____props_56, -- 1163
		playerX = ____table_escortFailed_4, -- 1164
		playerY = ____table_escortFailed_5, -- 1165
		playerDepth = ____table_escortFailed_6, -- 1166
		partnerX = ____temp_7, -- 1167
		partnerY = ____temp_8, -- 1168
		partnerDepth = ____temp_9, -- 1169
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1170
		gateTick = self.gateTick, -- 1171
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1172
			self.enemies, -- 1172
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1172
		) or nil, -- 1172
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1174
		gateFailCount = self.gateFailCount, -- 1175
		gateNeedConfirm = self.gateNeedConfirm, -- 1176
		hasBottle = self.hasBottle, -- 1177
		villagePassed = self.passed -- 1178
	} -- 1178
end -- 1074
function Play.prototype.getGatePreviewHp(self) -- 1183
	return self.gatePreviewHp -- 1184
end -- 1183
function Play.prototype.isGatePartnerReady(self) -- 1188
	local ____opt_57 = self.room.story -- 1188
	local g = ____opt_57 and ____opt_57.gate -- 1189
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1190
end -- 1188
function Play.prototype.isNearGateWinchZone(self, a) -- 1194
	if a == nil then -- 1194
		a = self.player -- 1194
	end -- 1194
	local ____opt_59 = self.room.story -- 1194
	local g = ____opt_59 and ____opt_59.gate -- 1195
	return g ~= nil and a.x >= self.ox + 15 and a.x <= g.winchX + 64 and a.y <= 64 -- 1196
end -- 1194
function Play.prototype.isAtGateWinch(self, a) -- 1200
	if a == nil then -- 1200
		a = self.player -- 1200
	end -- 1200
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1201
end -- 1200
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1205
	local half = a.w / 2 -- 1206
	local road = self.room.depth -- 1207
	a.x = math.max( -- 1208
		self.room.minX + half, -- 1208
		math.min(self.room.maxX - half, x) -- 1208
	) -- 1208
	a.y = math.max(0, y) -- 1209
	a.depth = road == nil and 0 or math.max( -- 1210
		road.min, -- 1210
		math.min(road.max, depth) -- 1210
	) -- 1210
	a.vx = 0 -- 1211
	a.vy = 0 -- 1212
	a.depthSpeed = 0 -- 1213
	do -- 1213
		local i = 0 -- 1214
		while i < #self.floors do -- 1214
			local f = self.floors[i + 1] -- 1215
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1215
				a.y = f.y1 -- 1219
				a.onGround = true -- 1220
			end -- 1220
			i = i + 1 -- 1214
		end -- 1214
	end -- 1214
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1214
		local deskL = self.ox + TOWER_DESK.x -- 1226
		local deskR = deskL + TOWER_DESK.w -- 1227
		if a.x + half > deskL and a.x - half < deskR then -- 1227
			a.x = math.max(self.room.minX + half, deskL - half) -- 1229
		end -- 1229
	end -- 1229
	if self.room.key == "village" then -- 1229
		do -- 1229
			local i = 0 -- 1234
			while i < #CULVERT_WALLS do -- 1234
				local w = CULVERT_WALLS[i + 1] -- 1235
				local left = self.ox + w.x -- 1236
				local right = left + w.w -- 1237
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1237
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1240
					break -- 1241
				end -- 1241
				i = i + 1 -- 1234
			end -- 1234
		end -- 1234
	end -- 1234
	local function overlapsSolid(cx, cy, ch, cd) -- 1245
		do -- 1245
			local i = 0 -- 1246
			while i < #self.boxes do -- 1246
				do -- 1246
					local b = self.boxes[i + 1] -- 1247
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1247
						goto __continue102 -- 1249
					end -- 1249
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1249
						goto __continue102 -- 1252
					end -- 1252
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1252
						goto __continue102 -- 1255
					end -- 1255
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1255
						goto __continue102 -- 1258
					end -- 1258
					return b -- 1260
				end -- 1260
				::__continue102:: -- 1260
				i = i + 1 -- 1246
			end -- 1246
		end -- 1246
		return nil -- 1262
	end -- 1245
	local minX = self.room.minX + half -- 1264
	local maxX = self.room.maxX - half -- 1265
	local isChildActor = a.w == CHILD_W -- 1266
	do -- 1266
		local iter = 0 -- 1267
		while iter < 4 do -- 1267
			do -- 1267
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1268
				if b == nil then -- 1268
					break -- 1270
				end -- 1270
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1270
					a.crouch = true -- 1273
					a.h = CHILD_CROUCH_H -- 1274
					goto __continue108 -- 1275
				end -- 1275
				local candidates = {} -- 1277
				local function pushCandidate(cx, cd) -- 1278
					if cx < minX or cx > maxX then -- 1278
						return -- 1279
					end -- 1279
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1279
						return -- 1280
					end -- 1280
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1280
						return -- 1281
					end -- 1281
					candidates[#candidates + 1] = { -- 1282
						x = cx, -- 1282
						depth = cd, -- 1282
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1282
					} -- 1282
				end -- 1278
				pushCandidate(b.x0 - half, a.depth) -- 1284
				pushCandidate(b.x1 + half, a.depth) -- 1285
				if road ~= nil and b.depth ~= nil then -- 1285
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1287
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1288
				end -- 1288
				if #candidates > 0 then -- 1288
					__TS__ArraySort( -- 1291
						candidates, -- 1291
						function(____, u, v) return u.cost - v.cost end -- 1291
					) -- 1291
					a.x = candidates[1].x -- 1292
					a.depth = candidates[1].depth -- 1293
					break -- 1294
				end -- 1294
				local leftX = b.x0 - half -- 1296
				local rightX = b.x1 + half -- 1297
				local canLeft = leftX >= minX -- 1298
				local canRight = rightX <= maxX -- 1299
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1299
					a.x = leftX -- 1301
				elseif canRight then -- 1301
					a.x = rightX -- 1303
				elseif road ~= nil and b.depth ~= nil then -- 1303
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1305
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1306
					if frontD >= road.min then -- 1306
						a.depth = frontD -- 1307
					elseif backD <= road.max then -- 1307
						a.depth = backD -- 1308
					else -- 1308
						break -- 1309
					end -- 1309
				else -- 1309
					break -- 1311
				end -- 1311
			end -- 1311
			::__continue108:: -- 1311
			iter = iter + 1 -- 1267
		end -- 1267
	end -- 1267
	local ground = self:groundAt( -- 1314
		a.x, -- 1314
		a.y + 0.5, -- 1314
		half, -- 1314
		a.depth, -- 1314
		0 -- 1314
	) -- 1314
	if a.y <= ground + 0.5 then -- 1314
		a.y = math.max(0, ground) -- 1316
		a.onGround = true -- 1317
	else -- 1317
		a.onGround = false -- 1319
	end -- 1319
end -- 1205
function Play.prototype.restoreBracedShield(self, hp) -- 1324
	if not self.isCampaign or hp <= 0 then -- 1324
		return -- 1326
	end -- 1326
	local p = self.player -- 1328
	local bx = p.x + p.facing * 26 -- 1329
	self.bracedShield = { -- 1330
		x = bx, -- 1330
		y = p.y, -- 1330
		w = 30, -- 1330
		h = 64, -- 1330
		hp = hp -- 1330
	} -- 1330
	local existing = __TS__ArrayFind( -- 1331
		self.boxes, -- 1331
		function(____, b) return b.id == "braced_shield" end -- 1331
	) -- 1331
	if existing ~= nil then -- 1331
		existing.x0 = bx - 15 -- 1333
		existing.x1 = bx + 15 -- 1334
		existing.y0 = p.y -- 1335
		existing.y1 = p.y + 64 -- 1336
		existing.broken = false -- 1337
		existing.hidden = false -- 1338
	else -- 1338
		local ____self_boxes_61 = self.boxes -- 1338
		____self_boxes_61[#____self_boxes_61 + 1] = { -- 1340
			x0 = bx - 15, -- 1341
			x1 = bx + 15, -- 1341
			y0 = p.y, -- 1342
			y1 = p.y + 64, -- 1342
			depth = {min = -46, max = 46}, -- 1342
			label = "架起的残盾", -- 1342
			id = "braced_shield", -- 1342
			soft = true -- 1343
		} -- 1343
	end -- 1343
end -- 1324
function Play.prototype.protectResumeNpcOverlap(self) -- 1349
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1349
		local s = self.room.scavenger -- 1351
		if math.abs(self.player.x - self.scavX) < 110 then -- 1351
			local dist0 = math.abs(self.player.x - s.x0) -- 1353
			local dist1 = math.abs(self.player.x - s.x1) -- 1354
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1355
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1356
			self.scavDepth = SCAVENGER_DEPTH -- 1357
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1358
			self.scavState = "patrol" -- 1359
			self.scavSee = 0 -- 1360
			self.scavChase = false -- 1361
			self.scavT = 0 -- 1362
		end -- 1362
	end -- 1362
	local ____temp_64 = self.room.key == "forest" -- 1365
	if ____temp_64 then -- 1365
		local ____opt_62 = self.room.story -- 1365
		____temp_64 = (____opt_62 and ____opt_62.dog) ~= nil -- 1365
	end -- 1365
	if ____temp_64 then -- 1365
		local dog = self.room.story.dog -- 1366
		if math.abs(self.player.x - self.dogX) < 140 then -- 1366
			local dist0 = math.abs(self.player.x - dog.x0) -- 1368
			local dist1 = math.abs(self.player.x - dog.x1) -- 1369
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1370
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1371
			self.dogDepth = DOG_DEPTH -- 1372
			self.dogTargetDepth = DOG_DEPTH -- 1373
			self.dogState = "patrol" -- 1374
			self.dogT = 0 -- 1375
		end -- 1375
	end -- 1375
end -- 1349
function Play.prototype.submitFeIntent(self, intent) -- 1384
	local kind = intent == nil and "" or intent.kind -- 1385
	if kind == "gateReunionHold" then -- 1385
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1385
			return false -- 1388
		end -- 1388
		local holding = intent.holding == true -- 1390
		self.intentGateReunionHold = holding -- 1391
		if not holding and self.phase == "gate-wait" then -- 1391
			if self.handTicks > 0 then -- 1391
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1394
			end -- 1394
			self.handTicks = 0 -- 1396
			self.handArmed = true -- 1397
		end -- 1397
		return true -- 1399
	end -- 1399
	if kind == "reloadOpen" then -- 1399
		local camp = self.room.campaign -- 1402
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1402
			return false -- 1404
		end -- 1404
		self:beginReload() -- 1406
		return self.reloadOpen -- 1407
	end -- 1407
	if kind == "reloadPathPreview" then -- 1407
		local path = intent.path -- 1410
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1411
	end -- 1411
	if kind == "reloadTapNode" then -- 1411
		local node = intent.node -- 1414
		if type(node) == "number" then -- 1414
			self:reloadTapNode(node) -- 1416
			return true -- 1417
		end -- 1417
		return false -- 1419
	end -- 1419
	if kind == "reloadPathCommit" then -- 1419
		local path = intent.path -- 1422
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1422
			local list = path -- 1424
			local i = 0 -- 1425
			do -- 1425
				i = 0 -- 1426
				while i < #list do -- 1426
					do -- 1426
						if i == 0 and list[i + 1] == RELOAD_START then -- 1426
							goto __continue150 -- 1428
						end -- 1428
						self:reloadTapNode(list[i + 1]) -- 1430
					end -- 1430
					::__continue150:: -- 1430
					i = i + 1 -- 1426
				end -- 1426
			end -- 1426
			return true -- 1432
		end -- 1432
		return false -- 1434
	end -- 1434
	if kind == "reloadCancel" then -- 1434
		self:closeReloadPuzzle() -- 1437
		return true -- 1438
	end -- 1438
	if kind == "reloadUseAmmo" then -- 1438
		return self:useAmmoPack() -- 1441
	end -- 1441
	if kind == "craftSubmit" then -- 1441
		local recipeId = intent.recipeId -- 1444
		local requestId = intent.requestId -- 1445
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1445
			return self:craftAtBench(recipeId, requestId) -- 1447
		end -- 1447
		return false -- 1449
	end -- 1449
	if kind == "craftEquip" then -- 1449
		local weaponId = intent.weaponId -- 1452
		if type(weaponId) == "string" then -- 1452
			return self:equipWeapon(weaponId) -- 1454
		end -- 1454
		return false -- 1456
	end -- 1456
	if kind == "craftClose" then -- 1456
		self:closeCraftBench() -- 1459
		return true -- 1460
	end -- 1460
	if kind == "chooseTalent" then -- 1460
		local slot = intent.slot -- 1463
		if type(slot) == "number" then -- 1463
			return self:chooseTalent(slot) -- 1465
		end -- 1465
		return false -- 1467
	end -- 1467
	if kind == "wellPick" then -- 1467
		return self:pickWell() -- 1470
	end -- 1470
	if kind == "museumInteract" then -- 1470
		local target = type(intent.target) == "string" and intent.target or "" -- 1473
		if target == "well_pickup" or target == "well" then -- 1473
			return self:pickWell() -- 1475
		end -- 1475
		if self.room.key ~= "museum" then -- 1475
			return false -- 1478
		end -- 1478
		return self:triggerMuseumIntent(target) -- 1480
	end -- 1480
	return false -- 1482
end -- 1384
function Play.prototype.triggerMuseumIntent(self, target) -- 1486
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1487
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1490
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1491
	if self.phase == "museum-cabinet" then -- 1491
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1491
			self.pendingMuseumIntentTarget = "cabinet" -- 1494
			return true -- 1495
		end -- 1495
	end -- 1495
	if self.phase == "museum-hall" then -- 1495
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1495
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1500
			return true -- 1501
		end -- 1501
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1501
			self.pendingMuseumIntentTarget = "hall" -- 1504
			return true -- 1505
		end -- 1505
	end -- 1505
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1505
		self.pendingMuseumIntentTarget = "lamp" -- 1511
		return true -- 1512
	end -- 1512
	if self.phase == "museum-return" then -- 1512
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1512
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1517
			return true -- 1518
		end -- 1518
	end -- 1518
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1518
		self.pendingMuseumIntentTarget = "done" -- 1522
		return true -- 1523
	end -- 1523
	return false -- 1525
end -- 1486
function Play.prototype.captureCheckpoint(self, id) -- 1529
	local inv = self.run.inventory -- 1530
	self.checkpointSnap = { -- 1531
		id = id, -- 1532
		wood = inv.wood, -- 1533
		bell = inv.bell, -- 1534
		scrap = inv.scrap, -- 1535
		wedge = inv.wedge, -- 1536
		ammo = inv.ammo, -- 1537
		shield = inv.shield, -- 1538
		pass = inv.pass, -- 1539
		quickbelt = inv.quickbelt, -- 1540
		crafted = self.run.story.craftedWeapon, -- 1541
		equipped = self.equippedWeapon, -- 1542
		carry = self.carryOn -- 1543
	} -- 1543
	self.run.story.cp = self.checkpointSnap -- 1545
end -- 1529
function Play.prototype.applyCheckpointSnap(self, id) -- 1549
	local snap = self.run.story.cp -- 1550
	if snap == nil or snap.id ~= id then -- 1550
		return false -- 1552
	end -- 1552
	self.checkpointSnap = snap -- 1554
	local inv = self.run.inventory -- 1555
	inv.wood = snap.wood -- 1556
	inv.bell = snap.bell -- 1557
	inv.scrap = snap.scrap -- 1558
	inv.wedge = snap.wedge -- 1559
	inv.ammo = snap.ammo -- 1560
	inv.shield = snap.shield -- 1561
	inv.pass = snap.pass -- 1562
	inv.quickbelt = snap.quickbelt -- 1563
	self.run.story.craftedWeapon = snap.crafted -- 1564
	self.equippedWeapon = snap.equipped -- 1565
	self.run.story.equippedWeapon = snap.equipped -- 1566
	self.carryOn = snap.carry -- 1567
	self.run.story.carry = snap.carry -- 1568
	self.craftBench.active = false -- 1569
	self:syncCraftBench() -- 1570
	return true -- 1571
end -- 1549
function Play.prototype.restoreStory(self) -- 1574
	local story = self.run.story -- 1575
	if story == nil then -- 1575
		return -- 1577
	end -- 1577
	if story.maxHp > 0 then -- 1577
		self.maxHp = story.maxHp -- 1580
		self.hp = math.max( -- 1581
			1, -- 1581
			math.min(story.hp, story.maxHp) -- 1581
		) -- 1581
	end -- 1581
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1581
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1584
	end -- 1584
	self.storyRoute = story.route -- 1586
	self.storySettled = story.settled -- 1587
	self.hpAtGate = story.hpAtGate -- 1588
	self.maxHpAtGate = story.maxHpAtGate -- 1589
	self.handDone = story.handDone -- 1590
	self.lineSaid = story.lineSaid -- 1591
	self.tied = story.handDone -- 1592
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1593
	self.museumReturn = story.museumReturn -- 1594
	story.museumReturn = false -- 1595
	self.escortDone = story.escortDone -- 1596
	self:syncCraftBench() -- 1597
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1597
		self.cartAxle = self.room.cart.endX -- 1599
		self.cartDocked = true -- 1600
	end -- 1600
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1602
	self.waterSeen = story.segments.water_lantern == true -- 1604
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1604
		self:applyCheckpointSnap(self.checkpoint) -- 1607
	end -- 1607
	if self.room.key == "gatepath" and self.carryOn then -- 1607
		self.phase = "gatepath-carry" -- 1611
		self.pathDone = true -- 1612
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1613
	end -- 1613
	if self.room.key == "tower" and story.route == "soldier" then -- 1613
		self.carryOn = false -- 1617
		self.run.story.carry = false -- 1618
		self.player.w = SOLDIER_W -- 1619
		self.player.h = SOLDIER_H -- 1620
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1621
		self.partner = { -- 1622
			x = math.max(self.ox + 408, self.player.x - 24), -- 1623
			y = 0, -- 1624
			depth = 0, -- 1625
			depthSpeed = 0, -- 1626
			vx = 0, -- 1627
			vy = 0, -- 1628
			w = CHILD_W, -- 1629
			h = CHILD_H, -- 1630
			onGround = true, -- 1631
			facing = 1, -- 1632
			crouch = false, -- 1633
			rollT = 0, -- 1634
			covered = false, -- 1635
			alive = true -- 1636
		} -- 1636
	end -- 1636
	if self.room.key == "tower" then -- 1636
		if story.segments.tower_door == true then -- 1636
			self:openTowerDoor() -- 1642
		end -- 1642
		self.towerHanded = story.segments.tower_handover == true -- 1644
		self.deskHold = 0 -- 1645
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1645
			self.phase = story.phase -- 1647
			self.phaseTick = story.phaseTick -- 1648
			if story.phase == "tower-knock" then -- 1648
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1650
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1650
				self:writeTowerNames() -- 1652
			end -- 1652
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1652
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1655
				self.player.y = 0 -- 1656
				if story.route == "soldier" and self.partner.alive then -- 1656
					self.partner.x = self.player.x - 28 -- 1658
					self.partner.y = 0 -- 1659
					self.partner.facing = 1 -- 1660
				end -- 1660
			end -- 1660
		end -- 1660
	end -- 1660
	if self.room.key == "prologue" then -- 1660
		local ph = story.phase -- 1667
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1667
			self.phase = ph -- 1669
			self.phaseTick = story.phaseTick -- 1670
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1671
			self.player.y = 0 -- 1672
			self.player.depth = 0 -- 1673
			self.player.vx = 0 -- 1674
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1676
			self.partner.y = 0 -- 1677
			self.partner.depth = 0 -- 1678
			self.partner.vx = 0 -- 1679
			self.partner.alive = true -- 1680
			if ph == "prologue-follow" then -- 1680
				self.partner.crouch = false -- 1682
				self.partner.h = CHILD_H -- 1683
			else -- 1683
				self.partner.crouch = true -- 1685
				self.partner.h = CHILD_CROUCH_H -- 1686
			end -- 1686
			self.cam.x = self.player.x -- 1688
		end -- 1688
		return -- 1690
	end -- 1690
	if self.room.key ~= "gate" then -- 1690
		return -- 1693
	end -- 1693
	local ____temp_65 -- 1695
	if self.room.story == nil then -- 1695
		____temp_65 = nil -- 1695
	else -- 1695
		____temp_65 = self.room.story.gate -- 1695
	end -- 1695
	local g = ____temp_65 -- 1695
	if g == nil then -- 1695
		return -- 1697
	end -- 1697
	if story.phase == "gate-send" then -- 1697
		self.phase = "gate-send" -- 1701
		self.gateTick = g.holdTicks -- 1702
		self.gateSpawned = #GATE_WAVE_MARKS -- 1703
		self.enemies = {} -- 1704
		self.player.x = self.ox + g.doorX - 40 -- 1705
		self.player.y = 0 -- 1706
		self.player.depth = 0 -- 1707
		self.player.vx = 0 -- 1708
		self.player.vy = 0 -- 1709
		self.player.onGround = true -- 1710
		self.partner.x = self.ox + g.waitX -- 1711
		self.partner.y = 0 -- 1712
		self.partner.depth = 0 -- 1713
		self.partner.alive = true -- 1714
		self.cam.x = self.player.x -- 1715
		self.handTicks = 0 -- 1716
		self.handArmed = false -- 1717
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1718
		return -- 1719
	end -- 1719
	if not story.settled then -- 1719
		return -- 1722
	end -- 1722
	self.gateTick = g.holdTicks -- 1725
	self.gateSpawned = #GATE_WAVE_MARKS -- 1726
	self.enemies = {} -- 1727
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1727
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1729
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1730
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1731
		self:swapToChild(g.doorX + 30) -- 1732
		self.countPrevMove = 0 -- 1733
		self.countArmed = false -- 1734
		return -- 1735
	end -- 1735
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1735
		self.phase = story.phase -- 1738
		self.countTick = ____exports.GATE_COUNT_END -- 1739
		self.gateCountDoneEmitted = true -- 1740
		self.phaseTick = story.phaseTick -- 1741
		self:swapToChild(g.doorX + 30) -- 1742
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1743
			0, -- 1743
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1743
		) -- 1743
		self.handArmed = false -- 1744
	end -- 1744
end -- 1574
function Play.prototype.buildWorld(self) -- 1749
	local room = self.room -- 1750
	self.boxes = {} -- 1751
	self.floors = {} -- 1752
	local i = 0 -- 1753
	do -- 1753
		i = 0 -- 1754
		while i < #room.floors do -- 1754
			local f = room.floors[i + 1] -- 1755
			local ____self_floors_71 = self.floors -- 1756
			local ____f_x0_67 = f.x0 -- 1757
			local ____f_x1_68 = f.x1 -- 1757
			local ____f_y_69 = f.y -- 1757
			local ____f_y_70 = f.y -- 1757
			local ____temp_66 -- 1758
			if room.depth == nil then -- 1758
				____temp_66 = nil -- 1758
			else -- 1758
				____temp_66 = f.depth -- 1758
			end -- 1758
			____self_floors_71[#____self_floors_71 + 1] = { -- 1756
				x0 = ____f_x0_67, -- 1757
				x1 = ____f_x1_68, -- 1757
				y0 = ____f_y_69, -- 1757
				y1 = ____f_y_70, -- 1757
				depth = ____temp_66 -- 1758
			} -- 1758
			i = i + 1 -- 1754
		end -- 1754
	end -- 1754
	do -- 1754
		i = 0 -- 1761
		while i < #room.solids do -- 1761
			local s = room.solids[i + 1] -- 1762
			if not s.decorative then -- 1762
				local ____self_boxes_83 = self.boxes -- 1768
				local ____s_x_74 = s.x -- 1769
				local ____temp_75 = s.x + s.w -- 1769
				local ____s_y_76 = s.y -- 1769
				local ____temp_77 = s.y + s.h -- 1769
				local ____temp_72 -- 1770
				if room.depth == nil then -- 1770
					____temp_72 = nil -- 1770
				else -- 1770
					____temp_72 = s.depth -- 1770
				end -- 1770
				local ____temp_78 = s.passable == true -- 1771
				local ____s_label_79 = s.label -- 1771
				local ____s_id_80 = s.id -- 1772
				local ____temp_81 = s.soft == true -- 1772
				local ____temp_82 = s.hidden == true -- 1772
				local ____temp_73 -- 1773
				if s.breakable == nil then -- 1773
					____temp_73 = nil -- 1773
				else -- 1773
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 1773
				end -- 1773
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 1768
					x0 = ____s_x_74, -- 1769
					x1 = ____temp_75, -- 1769
					y0 = ____s_y_76, -- 1769
					y1 = ____temp_77, -- 1769
					depth = ____temp_72, -- 1770
					passable = ____temp_78, -- 1771
					label = ____s_label_79, -- 1771
					id = ____s_id_80, -- 1772
					soft = ____temp_81, -- 1772
					hidden = ____temp_82, -- 1772
					breakable = ____temp_73, -- 1773
					interact = s.interact -- 1774
				} -- 1774
			end -- 1774
			i = i + 1 -- 1761
		end -- 1761
	end -- 1761
	local arch = room.arch -- 1778
	if arch.h > 0 then -- 1778
		local bottom = arch.y + arch.h -- 1780
		local ____self_boxes_88 = self.boxes -- 1781
		local ____arch_x0_85 = arch.x0 -- 1782
		local ____arch_x1_86 = arch.x1 -- 1782
		local ____temp_87 = bottom + (arch.thickness or 1) -- 1782
		local ____temp_84 -- 1783
		if room.depth == nil then -- 1783
			____temp_84 = nil -- 1783
		else -- 1783
			____temp_84 = arch.depth or room.depth -- 1783
		end -- 1783
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 1781
			x0 = ____arch_x0_85, -- 1782
			x1 = ____arch_x1_86, -- 1782
			y0 = bottom, -- 1782
			y1 = ____temp_87, -- 1782
			depth = ____temp_84, -- 1783
			label = arch.label -- 1784
		} -- 1784
	end -- 1784
	do -- 1784
		i = 0 -- 1787
		while i < #room.stairs do -- 1787
			local st = room.stairs[i + 1] -- 1788
			local n = st.steps + 1 -- 1789
			local stepW = (st.x1 - st.x0) / n -- 1790
			local k = 0 -- 1791
			do -- 1791
				k = 0 -- 1792
				while k < n do -- 1792
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1793
					local x0 = st.x0 + stepW * k -- 1794
					local ____self_boxes_92 = self.boxes -- 1797
					local ____temp_90 = x0 + stepW -- 1798
					local ____temp_91 = -8 -- 1798
					local ____temp_89 -- 1799
					if room.depth == nil then -- 1799
						____temp_89 = nil -- 1799
					else -- 1799
						____temp_89 = st.depth -- 1799
					end -- 1799
					____self_boxes_92[#____self_boxes_92 + 1] = { -- 1797
						x0 = x0, -- 1798
						x1 = ____temp_90, -- 1798
						y0 = ____temp_91, -- 1798
						y1 = y, -- 1798
						depth = ____temp_89, -- 1799
						passable = true, -- 1800
						crouchStep = st.crouchStep -- 1800
					} -- 1800
					k = k + 1 -- 1792
				end -- 1792
			end -- 1792
			i = i + 1 -- 1787
		end -- 1787
	end -- 1787
end -- 1749
function Play.prototype.setupCampaign(self) -- 1810
	local wr = self.room -- 1811
	local c = wr.campaign -- 1812
	if c == nil then -- 1812
		return -- 1814
	end -- 1814
	self.roomStartTick = self.run.ticks -- 1816
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1817
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1817
		self.run.joined = true -- 1821
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1821
		local ____self_run_97 = self.run -- 1824
		local ____temp_96 -- 1824
		if wr.key == "s2-drygoods" then -- 1824
			local ____temp_95 = self.run.route ~= "drygoods" -- 1825
			if not ____temp_95 then -- 1825
				local ____opt_93 = self.run.props.s2_board -- 1825
				____temp_95 = (____opt_93 and ____opt_93.broken) == true -- 1825
			end -- 1825
			____temp_96 = ____temp_95 -- 1825
		else -- 1825
			____temp_96 = wr.key == "c1-yard" and self.run.c1Latch -- 1826
		end -- 1826
		____self_run_97.joined = ____temp_96 -- 1824
	end -- 1824
	local x = wr.minX + 60 -- 1828
	local y = 0 -- 1829
	local depth = 0 -- 1830
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1830
		x = wr.minX + 210 -- 1832
		depth = -32 -- 1833
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1833
		x = wr.minX + 40 -- 1835
		y = 32 -- 1836
		depth = 32 -- 1837
	end -- 1837
	self.player = { -- 1839
		x = x, -- 1840
		y = y, -- 1840
		depth = depth, -- 1840
		depthSpeed = 0, -- 1840
		vx = 0, -- 1840
		vy = 0, -- 1840
		w = SOLDIER_W, -- 1841
		h = SOLDIER_H, -- 1841
		onGround = y <= 0, -- 1841
		facing = 1, -- 1841
		crouch = false, -- 1841
		rollT = 0, -- 1841
		covered = false, -- 1841
		alive = true -- 1841
	} -- 1841
	self.coyoteT = 0 -- 1843
	self.jumpBufT = 0 -- 1844
	self.playerJumped = false -- 1845
	self.jumpCutActive = false -- 1846
	self.partner = { -- 1847
		x = x + 60, -- 1848
		y = y, -- 1848
		depth = depth, -- 1848
		depthSpeed = 0, -- 1848
		vx = 0, -- 1848
		vy = 0, -- 1848
		w = CHILD_W, -- 1849
		h = CHILD_H, -- 1849
		onGround = y <= 0, -- 1849
		facing = 1, -- 1849
		crouch = false, -- 1849
		rollT = 0, -- 1849
		covered = false, -- 1849
		alive = true -- 1849
	} -- 1849
	self.cam.x = x -- 1851
	self.cam.y = y + CAM_LOOK_UP -- 1852
	self.phase = "run" -- 1853
	self.hp = self.maxHp -- 1854
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1854
		if self.run.story.talents == nil then -- 1854
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1857
		end -- 1857
		local st = self.run.story.talents -- 1859
		local variants = ESCORT_VARIANTS[wr.key] -- 1860
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1860
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1862
		else -- 1862
			st.variant = 0 -- 1864
		end -- 1864
		if wr.key == "escort3" then -- 1864
			if st.room ~= "escort3" then -- 1864
				st.room = "escort3" -- 1870
				st.deferred = true -- 1871
				st.offers = {} -- 1872
			end -- 1872
		else -- 1872
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1875
		end -- 1875
	end -- 1875
	self:buildEnemies() -- 1878
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1879
	local i = 0 -- 1880
	do -- 1880
		i = 0 -- 1881
		while i < #self.boxes do -- 1881
			do -- 1881
				local b = self.boxes[i + 1] -- 1882
				if b.id == nil then -- 1882
					goto __continue228 -- 1884
				end -- 1884
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1884
					b.broken = true -- 1888
					goto __continue228 -- 1889
				end -- 1889
				local st = self.run.props[b.id] -- 1891
				if st ~= nil then -- 1891
					b.broken = st.broken -- 1893
					local ____temp_98 -- 1894
					if b.breakable == nil then -- 1894
						____temp_98 = nil -- 1894
					else -- 1894
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1894
					end -- 1894
					b.breakable = ____temp_98 -- 1894
					b.hidden = b.hidden == true and st.revealed ~= true -- 1895
					if b.hidden then -- 1895
						b.broken = true -- 1897
					end -- 1897
				elseif b.hidden == true then -- 1897
					b.broken = true -- 1901
				end -- 1901
			end -- 1901
			::__continue228:: -- 1901
			i = i + 1 -- 1881
		end -- 1881
	end -- 1881
	if wr.cart.bodyW > 0 then -- 1881
		self.cartAxle = wr.cart.startX -- 1905
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1905
			self.cartAxle = wr.cart.endX -- 1907
			self.cartDocked = true -- 1908
		end -- 1908
	end -- 1908
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1911
end -- 1810
function Play.prototype.log(self, line) -- 1914
	local ____self_run_log_99 = self.run.log -- 1914
	____self_run_log_99[#____self_run_log_99 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1915
	if #self.run.log > 120 then -- 1915
		table.remove(self.run.log, 1) -- 1917
	end -- 1917
end -- 1914
function Play.prototype.buildEnemies(self) -- 1921
	self.enemies = {} -- 1922
	if self.isCampaign then -- 1922
		local variants = ESCORT_VARIANTS[self.room.key] -- 1924
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1925
		local ____useVariant_103 -- 1930
		if useVariant then -- 1930
			local ____temp_102 = #variants - 1 -- 1931
			local ____opt_100 = self.run.story.talents -- 1931
			____useVariant_103 = math.max( -- 1931
				0, -- 1931
				math.min(____temp_102, ____opt_100 and ____opt_100.variant or 0) -- 1931
			) -- 1931
		else -- 1931
			____useVariant_103 = 0 -- 1932
		end -- 1932
		local vIdx = ____useVariant_103 -- 1930
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1933
		local i = 0 -- 1934
		do -- 1934
			i = 0 -- 1935
			while i < #spawnList do -- 1935
				local sp = spawnList[i + 1] -- 1936
				local kind = sp.kind or "gunner" -- 1937
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1938
				local sx = useVariant and self.ox + sp.x or sp.x -- 1939
				local ____self_enemies_104 = self.enemies -- 1939
				____self_enemies_104[#____self_enemies_104 + 1] = { -- 1940
					x = sx, -- 1941
					y = sp.y, -- 1941
					depth = sp.depth, -- 1941
					w = 26, -- 1941
					h = sp.h, -- 1941
					alive = true, -- 1941
					hitT = 0, -- 1941
					warnT = 0, -- 1941
					fireCd = 40, -- 1941
					kind = kind, -- 1942
					shieldHp = hp, -- 1942
					shieldHpMax = hp, -- 1942
					drop = sp.drop or "none", -- 1942
					homeX = sx, -- 1943
					swingT = 0, -- 1943
					awake = false, -- 1943
					squad = i -- 1943
				} -- 1943
				i = i + 1 -- 1935
			end -- 1935
		end -- 1935
		return -- 1946
	end -- 1946
	if self.room.key == "checkpoint" then -- 1946
		local ____self_enemies_105 = self.enemies -- 1946
		____self_enemies_105[#____self_enemies_105 + 1] = { -- 1949
			x = self.ox + 430, -- 1949
			y = 0, -- 1949
			w = 26, -- 1949
			h = 84, -- 1949
			alive = true, -- 1949
			hitT = 0, -- 1949
			warnT = 0, -- 1949
			fireCd = 0 -- 1949
		} -- 1949
		local ____self_enemies_106 = self.enemies -- 1949
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 1950
			x = self.ox + 505, -- 1950
			y = 0, -- 1950
			w = 26, -- 1950
			h = 84, -- 1950
			alive = true, -- 1950
			hitT = 0, -- 1950
			warnT = 0, -- 1950
			fireCd = 0 -- 1950
		} -- 1950
		return -- 1951
	end -- 1951
	if self.room.key == "street" then -- 1951
		local ____self_enemies_107 = self.enemies -- 1951
		____self_enemies_107[#____self_enemies_107 + 1] = { -- 1955
			x = self.ox + 340, -- 1955
			y = 0, -- 1955
			w = 26, -- 1955
			h = 84, -- 1955
			alive = true, -- 1955
			hitT = 0, -- 1955
			warnT = 0, -- 1955
			fireCd = 0 -- 1955
		} -- 1955
		local ____self_enemies_108 = self.enemies -- 1955
		____self_enemies_108[#____self_enemies_108 + 1] = { -- 1956
			x = self.ox + 560, -- 1956
			y = 0, -- 1956
			w = 26, -- 1956
			h = 84, -- 1956
			alive = true, -- 1956
			hitT = 0, -- 1956
			warnT = 0, -- 1956
			fireCd = 0 -- 1956
		} -- 1956
	end -- 1956
end -- 1921
function Play.prototype.emit(self, name, data) -- 1962
	local ____self_events_109 = self.events -- 1962
	____self_events_109[#____self_events_109 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1963
	self.eventSeq = self.eventSeq + 1 -- 1964
	if #self.events > 256 then -- 1964
		table.remove(self.events, 1) -- 1966
	end -- 1966
end -- 1962
function Play.prototype.drainEvents(self) -- 1974
	local out = self.events -- 1975
	self.events = {} -- 1976
	return out -- 1977
end -- 1974
function Play.prototype.adoptEvents(self, events) -- 1986
	if #events == 0 then -- 1986
		return -- 1988
	end -- 1988
	local keep = {} -- 1990
	local i = 0 -- 1991
	do -- 1991
		i = 0 -- 1992
		while i < #events do -- 1992
			do -- 1992
				local e = events[i + 1] -- 1993
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1993
					goto __continue250 -- 1995
				end -- 1995
				keep[#keep + 1] = e -- 1997
			end -- 1997
			::__continue250:: -- 1997
			i = i + 1 -- 1992
		end -- 1992
	end -- 1992
	if #keep == 0 then -- 1992
		return -- 2000
	end -- 2000
	self.events = __TS__ArrayConcat(keep, self.events) -- 2002
	do -- 2002
		i = 0 -- 2003
		while i < #self.events do -- 2003
			self.events[i + 1].seq = i -- 2004
			i = i + 1 -- 2003
		end -- 2003
	end -- 2003
	self.eventSeq = #self.events -- 2006
end -- 1986
function Play.prototype.talentRank(self, talent) -- 2009
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2009
		return self.run.story.talents.ranks[talent] or 0 -- 2011
	end -- 2011
	return 0 -- 2013
end -- 2009
function Play.prototype.reloadNeedTicks(self) -- 2017
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2018
end -- 2017
function Play.prototype.getStoryTalentOffers(self) -- 2022
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2022
		return {} -- 2024
	end -- 2024
	local st = self.run.story.talents -- 2026
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2027
end -- 2022
function Play.prototype.getStoryTalentRanks(self) -- 2031
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2031
		return nil -- 2033
	end -- 2033
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2035
end -- 2031
function Play.prototype.getEscortAttempt(self) -- 2039
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2040
end -- 2039
function Play.prototype.chooseTalent(self, slot) -- 2043
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2043
		return false -- 2045
	end -- 2045
	local st = self.run.story.talents -- 2047
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2048
	if st == nil or talent == nil then -- 2048
		return false -- 2050
	end -- 2050
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2052
	st.offers = {} -- 2053
	self.talentModalActive = false -- 2054
	local extraMsg = "" -- 2055
	if talent == "vitality" then -- 2055
		self.maxHp = self.maxHp + 1 -- 2057
		self.hp = self.hp + 1 -- 2058
		self.run.story.maxHp = self.maxHp -- 2059
		self.run.story.hp = self.hp -- 2060
	elseif talent == "salvage" then -- 2060
		local inv = self.run.inventory -- 2062
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2062
			inv.wood = inv.wood + 1 -- 2064
			extraMsg = " · 得木纹筹×1" -- 2065
		else -- 2065
			inv.bell = inv.bell + 1 -- 2067
			extraMsg = " · 得铃纹筹×1" -- 2068
		end -- 2068
		self:syncCraftBench() -- 2070
	end -- 2070
	self.sessionDirty = true -- 2072
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2073
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2074
	return true -- 2075
end -- 2043
function Play.prototype.beginReload(self) -- 2082
	self.reloadT = self:reloadTicks() -- 2083
	local camp = self.room.campaign -- 2084
	if camp ~= nil and camp.reloadPuzzle == true then -- 2084
		self:openReloadPuzzle() -- 2086
	end -- 2086
end -- 2082
function Play.prototype.openReloadPuzzle(self) -- 2091
	self.jumpBufT = 0 -- 2092
	self.reloadOpen = true -- 2093
	self.reloadAnswerTicks = 0 -- 2094
	self.reloadWorldTicks = 0 -- 2095
	self.reloadPath = {RELOAD_START} -- 2096
	self.reloadPendingEffect = "" -- 2097
	self.reloadTryCount = self.reloadTryCount + 1 -- 2098
	self:emit( -- 2099
		"reloadOpen", -- 2099
		{ -- 2099
			tryCount = self.reloadTryCount, -- 2099
			needTicks = self:reloadNeedTicks() -- 2099
		} -- 2099
	) -- 2099
end -- 2091
function Play.prototype.closeReloadPuzzle(self) -- 2103
	self.reloadOpen = false -- 2104
	self.reloadAnswerTicks = 0 -- 2105
	self.reloadWorldTicks = 0 -- 2106
	self.reloadPath = {RELOAD_START} -- 2107
	self.reloadPendingEffect = "" -- 2108
end -- 2103
function Play.prototype.reloadTapNode(self, node) -- 2115
	if not self.reloadOpen then -- 2115
		return -- 2117
	end -- 2117
	local path = self.reloadPath -- 2119
	local last = path[#path] -- 2120
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2120
		self.reloadPath = {RELOAD_START} -- 2122
		self:emit("reloadInvalid", {node = node, at = last}) -- 2123
		return -- 2124
	end -- 2124
	path[#path + 1] = node -- 2126
	if node ~= RELOAD_TARGET then -- 2126
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2128
		return -- 2129
	end -- 2129
	if not reloadPathValid(path) then -- 2129
		self.reloadPath = {RELOAD_START} -- 2132
		self:emit("reloadInvalid", {node = node, at = last}) -- 2133
		return -- 2134
	end -- 2134
	self.reloadPendingEffect = reloadEffectOf(path) -- 2136
	self.reloadOpen = false -- 2137
	self.reloadT = 0 -- 2138
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2139
	self:flashSet( -- 2142
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2142
		1.4 -- 2142
	) -- 2142
end -- 2115
function Play.prototype.consumeReloadEffect(self) -- 2146
	local e = self.reloadPendingEffect -- 2147
	if e ~= "" then -- 2147
		self.reloadPendingEffect = "" -- 2149
	end -- 2149
	return e -- 2151
end -- 2146
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2158
	if count == nil then -- 2158
		count = 1 -- 2158
	end -- 2158
	if delayTicks == nil then -- 2158
		delayTicks = 60 -- 2158
	end -- 2158
	local best = -1 -- 2159
	local bestD = 1000000000 -- 2160
	local i = 0 -- 2161
	local woken = {} -- 2162
	local n = 0 -- 2163
	while n < count do -- 2163
		best = -1 -- 2165
		bestD = 1000000000 -- 2166
		do -- 2166
			i = 0 -- 2167
			while i < #self.enemies do -- 2167
				do -- 2167
					if woken[i] == true then -- 2167
						goto __continue284 -- 2169
					end -- 2169
					local e = self.enemies[i + 1] -- 2171
					if not e.alive then -- 2171
						goto __continue284 -- 2173
					end -- 2173
					local d = math.abs(e.x - from.x) -- 2175
					if d < bestD then -- 2175
						bestD = d -- 2177
						best = i -- 2178
					end -- 2178
				end -- 2178
				::__continue284:: -- 2178
				i = i + 1 -- 2167
			end -- 2167
		end -- 2167
		if best < 0 then -- 2167
			break -- 2182
		end -- 2182
		woken[best] = true -- 2184
		local e = self.enemies[best + 1] -- 2185
		e.awake = true -- 2186
		e.warnT = 0 -- 2187
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2188
		n = n + 1 -- 2189
	end -- 2189
	if n == 0 then -- 2189
		return -- 2192
	end -- 2192
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2194
end -- 2158
function Play.prototype.reloadTicks(self) -- 2197
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2198
end -- 2197
function Play.prototype.update(self, dt, input) -- 2201
	self:syncCraftBench() -- 2202
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2202
		self:closeCraftBench() -- 2204
		return -- 2205
	end -- 2205
	if input.pause.pressed then -- 2205
		self.paused = not self.paused -- 2208
	end -- 2208
	if self.flashT > 0 then -- 2208
		self.flashT = self.flashT - dt -- 2211
		if self.flashT <= 0 then -- 2211
			self.flash = "" -- 2213
		end -- 2213
	end -- 2213
	if self.traceT > 0 then -- 2213
		self.traceT = self.traceT - dt -- 2217
		if self.traceT <= 0 then -- 2217
			self.trace = nil -- 2219
		end -- 2219
	end -- 2219
	if self.paused then -- 2219
		self:updateCamera(dt) -- 2223
		return -- 2224
	end -- 2224
	if self.escortFailed then -- 2224
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2228
		self:updateCamera(dt) -- 2229
		return -- 2230
	end -- 2230
	if self.craftBench.active then -- 2230
		self:updateCamera(dt) -- 2235
		return -- 2236
	end -- 2236
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2236
		self:updateCamera(dt) -- 2240
		return -- 2241
	end -- 2241
	if self.reloadOpen then -- 2241
		local needTicks = self:reloadNeedTicks() -- 2247
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2248
		if self.reloadAnswerTicks > needTicks then -- 2248
			self.reloadOpen = false -- 2250
			self.reloadPendingEffect = "" -- 2251
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2252
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2253
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2253
			self:updateCamera(dt) -- 2255
			return -- 2256
		else -- 2256
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2258
		end -- 2258
	end -- 2258
	self.ticks = self.ticks + 1 -- 2262
	if self.invulnT > 0 then -- 2262
		self.invulnT = self.invulnT - 1 -- 2266
	end -- 2266
	if self.isCampaign then -- 2266
		local ____self_run_110, ____ticks_111 = self.run, "ticks" -- 2266
		____self_run_110[____ticks_111] = ____self_run_110[____ticks_111] + 1 -- 2269
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2270
	end -- 2270
	local p = self.player -- 2272
	self:stepPlayer(p, dt, input) -- 2273
	self:refreshCover(p, input) -- 2275
	if self.carryOn then -- 2275
		self:carryPose() -- 2277
	end -- 2277
	if self.isCampaign then -- 2277
		self:stepCampaign(dt, input) -- 2280
		if not self.carryOn then -- 2280
			self:stepCampaignPartner(dt) -- 2282
		end -- 2282
	end -- 2282
	self:stepEnemies(dt, input) -- 2287
	if not self.isCampaign then -- 2287
		self:stepStory(dt, input) -- 2289
		self:stepEscort(dt, input) -- 2290
		self:stepVillage(dt, input) -- 2291
		self:stepChase(dt, input) -- 2292
		self:stepInteract(dt, input) -- 2293
	end -- 2293
	self:updateGate() -- 2295
	if self.tutorialDirector ~= nil then -- 2295
		self.tutorialDirector:update(self, dt) -- 2297
	end -- 2297
	self:updateCamera(dt) -- 2299
	self:syncStory() -- 2301
end -- 2201
function Play.prototype.isEnemyLineClear(self, index) -- 2305
	local e = self.enemies[index + 1] -- 2306
	if e == nil or not e.alive then -- 2306
		return false -- 2308
	end -- 2308
	if self.reloadPendingEffect == "light" then -- 2308
		return true -- 2311
	end -- 2311
	local a = self.player -- 2313
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2314
	local muzzleY = a.y + a.h * 0.72 -- 2315
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2316
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2317
	local tx = e.x -- 2318
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2319
	local targetDepth = e.depth or 0 -- 2320
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2321
	local dx = tx - ox -- 2322
	local dy = ty - oy -- 2323
	local dist = math.sqrt(dx * dx + dy * dy) -- 2324
	if dist < 1 then -- 2324
		return true -- 2326
	end -- 2326
	local ndx = dx / dist -- 2328
	local ndy = dy / dist -- 2329
	local dDepth = (targetDepth - a.depth) / dist -- 2330
	local solid = self:raycastSolid({ -- 2331
		x = ox, -- 2332
		y = muzzleY, -- 2333
		dx = ndx, -- 2334
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2335
		depth = a.depth, -- 2336
		dDepth = dDepth -- 2337
	}) -- 2337
	return solid.t < 0 or solid.t >= dist - 8 -- 2339
end -- 2305
function Play.prototype.isUnderLowCeiling(self) -- 2343
	return self.childMode and self:needsCrouch(self.player) -- 2344
end -- 2343
function Play.prototype.canUseAmmoPack(self) -- 2348
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2349
end -- 2348
function Play.prototype.useAmmoPack(self) -- 2354
	if not self:canUseAmmoPack() then -- 2354
		return false -- 2356
	end -- 2356
	local inv = self.run.inventory -- 2358
	self.reloadT = 0 -- 2359
	self:closeReloadPuzzle() -- 2360
	inv.ammo = inv.ammo - 1 -- 2361
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2362
	self:log("用备用弹包") -- 2363
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2364
	return true -- 2365
end -- 2354
function Play.prototype.needsCrouch(self, a) -- 2369
	for ____, box in ipairs(self.boxes) do -- 2370
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2370
			return true -- 2375
		end -- 2375
	end -- 2375
	return false -- 2378
end -- 2369
function Play.prototype.coverAt(self, a) -- 2385
	local best = nil -- 2386
	local bestGap = 24 -- 2387
	local half = a.w / 2 -- 2388
	local i = 0 -- 2389
	do -- 2389
		i = 0 -- 2390
		while i < #self.boxes do -- 2390
			do -- 2390
				local b = self.boxes[i + 1] -- 2391
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2391
					goto __continue327 -- 2393
				end -- 2393
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2393
					goto __continue327 -- 2396
				end -- 2396
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2398
				if gap < bestGap then -- 2398
					bestGap = gap -- 2400
					best = b -- 2401
				end -- 2401
			end -- 2401
			::__continue327:: -- 2401
			i = i + 1 -- 2390
		end -- 2390
	end -- 2390
	return best -- 2404
end -- 2385
function Play.prototype.nearCover(self, a) -- 2407
	return self:coverAt(a) ~= nil -- 2408
end -- 2407
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2412
	if enemy == nil then -- 2412
		return false -- 2414
	end -- 2414
	local fromRight = enemy.x >= a.x -- 2416
	local edge = fromRight and b.x0 or b.x1 -- 2417
	local ____fromRight_112 -- 2418
	if fromRight then -- 2418
		____fromRight_112 = edge >= a.x - 0.001 and edge <= enemy.x -- 2418
	else -- 2418
		____fromRight_112 = edge <= a.x + 0.001 and edge >= enemy.x -- 2419
	end -- 2419
	local between = ____fromRight_112 -- 2418
	local separation = enemy.x - a.x -- 2420
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2421
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2422
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2423
end -- 2412
function Play.prototype.nearestEnemy(self, a) -- 2426
	local best -- 2427
	local bestD = 1000000000 -- 2428
	local i = 0 -- 2429
	do -- 2429
		i = 0 -- 2430
		while i < #self.enemies do -- 2430
			do -- 2430
				local e = self.enemies[i + 1] -- 2431
				if not e.alive then -- 2431
					goto __continue336 -- 2433
				end -- 2433
				local d = math.abs(e.x - a.x) -- 2435
				if d < bestD then -- 2435
					bestD = d -- 2437
					best = e -- 2438
				end -- 2438
			end -- 2438
			::__continue336:: -- 2438
			i = i + 1 -- 2430
		end -- 2430
	end -- 2430
	return best -- 2441
end -- 2426
function Play.prototype.refreshCover(self, a, input) -- 2445
	if self.childMode then -- 2445
		self.coverNear = false -- 2447
		self.coverHug = false -- 2448
		self.coverEntity = "" -- 2449
		self.coverBlocking = false -- 2450
		a.covered = false -- 2451
		return -- 2452
	end -- 2452
	local b = self:coverAt(a) -- 2454
	self.coverNear = b ~= nil -- 2455
	a.covered = self.coverNear and input.cover.held -- 2456
	self.coverHug = a.covered -- 2457
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2458
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2459
		b, -- 2459
		a, -- 2459
		self:nearestEnemy(a) -- 2459
	) -- 2459
end -- 2445
function Play.prototype.cartHandleInReach(self, a) -- 2463
	if a == nil then -- 2463
		a = self.player -- 2463
	end -- 2463
	local c = self.room.cart -- 2464
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2464
		return false -- 2466
	end -- 2466
	local handleX = self.cartAxle + c.handleOffset -- 2468
	local ____table_childMode_113 -- 2469
	if self.childMode then -- 2469
		____table_childMode_113 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2470
	else -- 2470
		____table_childMode_113 = inReachDepth(a.depth, c.depth or 0) -- 2471
	end -- 2471
	local depthOk = ____table_childMode_113 -- 2469
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2472
end -- 2463
function Play.prototype.nearLowLedge(self, a, facing) -- 2477
	if facing == nil then -- 2477
		facing = a.facing -- 2477
	end -- 2477
	local reach = 26 -- 2478
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2479
	local x1 = x0 + reach -- 2480
	local i = 0 -- 2481
	do -- 2481
		i = 0 -- 2482
		while i < #self.boxes do -- 2482
			do -- 2482
				local b = self.boxes[i + 1] -- 2483
				if b.passable or b.broken or b.hidden or b.soft then -- 2483
					goto __continue345 -- 2484
				end -- 2484
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2484
					goto __continue345 -- 2486
				end -- 2486
				local rise = b.y1 - a.y -- 2488
				if rise > 0 and rise <= LEDGE_RISE then -- 2488
					return true -- 2490
				end -- 2490
			end -- 2490
			::__continue345:: -- 2490
			i = i + 1 -- 2482
		end -- 2482
	end -- 2482
	return false -- 2493
end -- 2477
function Play.prototype.stepPlayer(self, a, dt, input) -- 2496
	a.depthSpeed = 0 -- 2497
	if not a.alive then -- 2497
		return -- 2499
	end -- 2499
	local isChild = self.childMode -- 2501
	local lowArch = isChild and self:needsCrouch(a) -- 2503
	if self:storyLocked() then -- 2503
		a.vx = 0 -- 2506
		a.crouch = isChild and lowArch -- 2507
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2508
		self.coyoteT = 0 -- 2509
		self.jumpBufT = 0 -- 2510
		self.playerJumped = false -- 2511
		self.jumpCutActive = false -- 2512
		self:fallY(a, dt) -- 2513
		return -- 2514
	end -- 2514
	if not isChild and self.escort.state == "calming" then -- 2514
		a.crouch = false -- 2518
		a.h = SOLDIER_H -- 2519
		a.vx = 0 -- 2520
		self.coyoteT = 0 -- 2521
		self.jumpBufT = 0 -- 2522
		self.playerJumped = false -- 2523
		self.jumpCutActive = false -- 2524
		self:fallY(a, dt) -- 2525
		return -- 2526
	end -- 2526
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2528
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2529
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2530
	local nearCover = not isChild and self:nearCover(a) -- 2531
	a.covered = nearCover and input.cover.held -- 2532
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2534
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2535
	if a.onGround then -- 2535
		self.coyoteT = 0.09 -- 2539
		self.playerJumped = false -- 2540
		self.jumpCutActive = false -- 2541
	else -- 2541
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2543
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2543
			self.jumpCutActive = true -- 2545
		end -- 2545
	end -- 2545
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2545
		self.jumpBufT = 0 -- 2549
	elseif input.jump.pressed then -- 2549
		self.jumpBufT = 0.1 -- 2551
		self.bufferedJumpReleased = input.jump.released -- 2552
	else -- 2552
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2554
		if self.jumpBufT > 0 and input.jump.released then -- 2554
			self.bufferedJumpReleased = true -- 2555
		end -- 2555
	end -- 2555
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2555
		a.rollT = 0 -- 2560
	end -- 2560
	if a.rollT > 0 then -- 2560
		if a.rollT <= 0.075 then -- 2560
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2560
				a.rollT = 0 -- 2564
				self.jumpBufT = 0 -- 2565
				self:shoot(a) -- 2566
				return -- 2567
			end -- 2567
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2567
				a.rollT = 0 -- 2570
				a.vy = SOLDIER_JUMP -- 2571
				a.onGround = false -- 2572
				self.coyoteT = 0 -- 2573
				self.jumpBufT = 0 -- 2574
				self.playerJumped = true -- 2575
				self.jumpCutActive = self.bufferedJumpReleased -- 2576
				self:flashSet("翻上去", 0.3) -- 2577
				return -- 2578
			end -- 2578
		end -- 2578
		local rollStep = math.min(dt, a.rollT) -- 2581
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2582
		local curveMul = 1.28 - 0.56 * progress -- 2583
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2584
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2585
		a.vx = a.facing * rollSpd * curveMul -- 2586
		self:slideX(a, a.vx * rollStep) -- 2587
		self:clampGateIdleBarrier(a) -- 2588
		self:fallY(a, dt, true) -- 2589
		if a.rollT <= 0 then -- 2589
			self:flashSet("翻滚结束", 0.5) -- 2591
		end -- 2591
		return -- 2593
	end -- 2593
	if not isChild and self.jumpBufT > 0 then -- 2593
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2597
		local vault = self:nearLowLedge(a, facing) -- 2598
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2599
		if canVault then -- 2599
			a.facing = facing -- 2601
			self.jumpBufT = 0 -- 2602
			a.vy = SOLDIER_JUMP -- 2603
			a.onGround = false -- 2604
			self.coyoteT = 0 -- 2605
			self.playerJumped = true -- 2606
			self.jumpCutActive = self.bufferedJumpReleased -- 2607
			self:flashSet("翻上去", 0.3) -- 2608
			return -- 2609
		end -- 2609
		if a.onGround then -- 2609
			a.facing = facing -- 2612
			self.jumpBufT = 0 -- 2613
			a.rollT = ROLL_TIME -- 2614
			self:flashSet("翻滚", 0.3) -- 2615
			return -- 2616
		end -- 2616
	end -- 2616
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2620
	if isChild then -- 2620
		if input.cover.held then -- 2620
			speed = CHILD_SLOW -- 2623
		end -- 2623
		if a.crouch then -- 2623
			speed = CHILD_SLOW -- 2626
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2626
			speed = CHILD_SPEED * 1.22 -- 2630
		end -- 2630
	else -- 2630
		if self:isEscortRoom() then -- 2630
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2634
		end -- 2634
		if a.covered then -- 2634
			speed = speed * 0.45 -- 2637
		end -- 2637
	end -- 2637
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2642
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2643
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2645
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2646
	if dir ~= 0 then -- 2646
		a.facing = dir > 0 and 1 or -1 -- 2648
	end -- 2648
	local targetVx = dir * speed * diagonal -- 2651
	if handsBusy then -- 2651
		a.vx = 0 -- 2653
	elseif dir ~= 0 then -- 2653
		local reversing = a.vx * targetVx < -1 -- 2655
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2656
		local maxStep = speed / rampTime * dt -- 2657
		local diffVx = targetVx - a.vx -- 2658
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2659
	else -- 2659
		local stopTime = a.onGround and 0.04 or 0.08 -- 2661
		local maxDecel = speed / stopTime * dt -- 2662
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2663
	end -- 2663
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2667
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2667
		a.vy = CHILD_JUMP -- 2669
		a.onGround = false -- 2670
		self.coyoteT = 0 -- 2671
		self.jumpBufT = 0 -- 2672
		self.playerJumped = true -- 2673
		self.jumpCutActive = self.bufferedJumpReleased -- 2674
		self:flashSet("跳", 0.25) -- 2675
	end -- 2675
	local previousDepth = a.depth -- 2679
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2680
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2681
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2682
	self:slideX(a, a.vx * dt) -- 2683
	self:clampGateIdleBarrier(a) -- 2684
	self:fallY(a, dt, true) -- 2685
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2685
		self:shoot(a) -- 2689
	end -- 2689
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2692
	local ____temp_116 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2693
	if ____temp_116 then -- 2693
		local ____opt_114 = self.room.campaign -- 2693
		____temp_116 = (____opt_114 and ____opt_114.reloadPuzzle) == true -- 2693
	end -- 2693
	if ____temp_116 and wantManualReload then -- 2693
		input.uiRightPressed = false -- 2695
		self:beginReload() -- 2696
	end -- 2696
end -- 2496
function Play.prototype.clampGateIdleBarrier(self, a) -- 2701
	if self.room.key ~= "gate" or self.phase ~= "gate-idle" then -- 2701
		return -- 2703
	end -- 2703
	local limitX = self.ox + 820 -- 2705
	if a.x > limitX then -- 2705
		a.x = limitX -- 2707
		a.vx = math.min(0, a.vx) -- 2708
		if self.gateBarrierFlashCd <= 0 then -- 2708
			self.gateBarrierFlashCd = 150 -- 2710
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 2711
		end -- 2711
	end -- 2711
end -- 2701
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 2717
	if probeDepth == nil then -- 2717
		probeDepth = a.depth -- 2717
	end -- 2717
	if dir == 0 or self.room.depth == nil then -- 2717
		return nil -- 2719
	end -- 2719
	local half = a.w / 2 -- 2721
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 2722
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 2723
	do -- 2723
		local i = 0 -- 2724
		while i < #self.boxes do -- 2724
			do -- 2724
				local b = self.boxes[i + 1] -- 2725
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 2725
					goto __continue390 -- 2727
				end -- 2727
				if b.y1 - a.y <= 46 then -- 2727
					goto __continue390 -- 2730
				end -- 2730
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2730
					goto __continue390 -- 2733
				end -- 2733
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 2733
					goto __continue390 -- 2736
				end -- 2736
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 2736
					goto __continue390 -- 2739
				end -- 2739
				return b -- 2741
			end -- 2741
			::__continue390:: -- 2741
			i = i + 1 -- 2724
		end -- 2724
	end -- 2724
	return nil -- 2743
end -- 2717
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 2747
	local road = self.room.depth -- 2748
	if road == nil or blocker.depth == nil then -- 2748
		return nil -- 2750
	end -- 2750
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 2752
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 2753
	local canFront = frontLane >= road.min -- 2754
	local canBack = backLane <= road.max -- 2755
	if not canFront and not canBack then -- 2755
		return nil -- 2757
	end -- 2757
	if canFront and canBack then -- 2757
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 2760
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 2761
		return frontCost <= backCost and frontLane or backLane -- 2762
	end -- 2762
	return canFront and frontLane or backLane -- 2764
end -- 2747
function Play.prototype.stepPartner(self, p, dt) -- 2768
	local a = self.partner -- 2769
	if not a.alive then -- 2769
		return -- 2771
	end -- 2771
	a.crouch = false -- 2773
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2774
	a.vx = 0 -- 2775
	a.depthSpeed = 0 -- 2776
	self:fallY(a, dt) -- 2777
end -- 2768
function Play.prototype.stepEscort(self, dt, input) -- 2784
	local a = self.partner -- 2785
	a.depthSpeed = 0 -- 2786
	if not a.alive then -- 2786
		return -- 2788
	end -- 2788
	if self.room.key == "gatepath" then -- 2788
		if self.carryOn then -- 2788
			return -- 2793
		end -- 2793
		local p = self.player -- 2796
		a.depth = p.depth -- 2797
		a.facing = p.facing -- 2798
		a.crouch = false -- 2799
		a.h = CHILD_H -- 2800
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2801
		a.y = p.y -- 2802
		a.vy = 0 -- 2803
		a.vx = p.vx -- 2804
		a.onGround = p.onGround -- 2805
		return -- 2806
	end -- 2806
	if not self:escortOn() then -- 2806
		a.vx = 0 -- 2809
		self:fallY(a, dt) -- 2810
		return -- 2811
	end -- 2811
	local p = self.player -- 2813
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2814
	local hadKnock1 = self.escort.knock1 -- 2815
	local hadKnock2 = self.escort.knock2 -- 2816
	self.calmConsumed = self.escort:update( -- 2817
		input, -- 2817
		p.x, -- 2817
		p.facing, -- 2817
		a.x, -- 2817
		dist -- 2817
	) -- 2817
	if not hadKnock1 and self.escort.knock1 then -- 2817
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2820
	end -- 2820
	if not hadKnock2 and self.escort.knock2 then -- 2820
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2823
	end -- 2823
	a.crouch = self.escort.crouchPose -- 2825
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2826
	local dir = self.escort:moveDir(a.x) -- 2827
	local ____temp_117 -- 2828
	if not self.escort.stopped and dir ~= 0 then -- 2828
		____temp_117 = self:findBlockingHighBox(a, dir) -- 2828
	else -- 2828
		____temp_117 = nil -- 2828
	end -- 2828
	local blocker = ____temp_117 -- 2828
	if not self.escort.stopped then -- 2828
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2830
		if blocker ~= nil then -- 2830
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 2832
			if bypass ~= nil then -- 2832
				targetDepth = bypass -- 2834
			end -- 2834
		elseif dir ~= 0 then -- 2834
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 2838
			if aheadPreferred ~= nil then -- 2838
				targetDepth = a.depth -- 2840
			end -- 2840
		end -- 2840
		local previousDepth = a.depth -- 2843
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2844
		local distance = math.max( -- 2845
			-travel, -- 2845
			math.min(travel, targetDepth - previousDepth) -- 2845
		) -- 2845
		self:slideDepth(a, distance) -- 2846
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2847
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 2847
			a.vy = CHILD_JUMP -- 2849
			a.onGround = false -- 2850
		end -- 2850
	end -- 2850
	a.vx = dir * CHILD_SPEED -- 2853
	if dir ~= 0 then -- 2853
		a.facing = dir -- 2855
		local before = a.x -- 2856
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2857
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 2857
			a.vy = CHILD_JUMP -- 2860
			a.onGround = false -- 2861
		end -- 2861
	end -- 2861
	self:fallY(a, dt) -- 2864
end -- 2784
function Play.prototype.escortOn(self) -- 2868
	if self.room.key == "tutorial" then -- 2868
		return not self.childMode -- 2870
	end -- 2870
	if self.room.key == "checkpoint" then -- 2870
		return true -- 2873
	end -- 2873
	if self.room.key == "gatepath" then -- 2873
		return true -- 2876
	end -- 2876
	if self.room.key == "prologue" then -- 2876
		return self.phase == "prologue-follow" -- 2879
	end -- 2879
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2879
		return true -- 2883
	end -- 2883
	return self.room.key == "street" -- 2885
end -- 2868
function Play.prototype.storyLocked(self) -- 2889
	if self.caughtT > 0 then -- 2889
		return true -- 2891
	end -- 2891
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2891
		return true -- 2895
	end -- 2895
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2895
		return true -- 2898
	end -- 2898
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2898
		return true -- 2901
	end -- 2901
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2901
		return true -- 2904
	end -- 2904
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2904
		return true -- 2907
	end -- 2907
	if self.craftBench.active then -- 2907
		return true -- 2911
	end -- 2911
	return false -- 2913
end -- 2889
function Play.prototype.swapToChild(self, x) -- 2917
	local tmp = self.player -- 2918
	self.player = self.partner -- 2919
	self.partner = tmp -- 2920
	self.childMode = true -- 2921
	self.player.alive = true -- 2922
	self.player.x = self.ox + x -- 2923
	self.player.y = 0 -- 2924
	self.player.depth = 0 -- 2925
	self.player.depthSpeed = 0 -- 2926
	self.player.vy = 0 -- 2927
	self.player.vx = 0 -- 2928
	self.player.onGround = true -- 2929
	self.player.crouch = false -- 2930
	self.player.h = CHILD_H -- 2931
	self.player.facing = 1 -- 2932
	self.player.rollT = 0 -- 2933
	self.coyoteT = 0 -- 2934
	self.jumpBufT = 0 -- 2935
	self.playerJumped = false -- 2936
	self.jumpCutActive = false -- 2937
	self.partner.alive = true -- 2938
	self.cam.x = self.player.x -- 2939
end -- 2917
function Play.prototype.swapToSoldier(self, x, childX) -- 2943
	local tmp = self.player -- 2944
	self.player = self.partner -- 2945
	self.partner = tmp -- 2946
	self.childMode = false -- 2947
	self.player.alive = true -- 2948
	self.player.x = self.ox + x -- 2949
	self.player.y = 0 -- 2950
	self.player.depth = 0 -- 2951
	self.player.depthSpeed = 0 -- 2952
	self.player.vy = 0 -- 2953
	self.player.vx = 0 -- 2954
	self.player.onGround = true -- 2955
	self.player.crouch = false -- 2956
	self.player.h = SOLDIER_H -- 2957
	self.player.facing = 1 -- 2958
	self.player.rollT = 0 -- 2959
	self.coyoteT = 0 -- 2960
	self.jumpBufT = 0 -- 2961
	self.playerJumped = false -- 2962
	self.jumpCutActive = false -- 2963
	self.partner.alive = true -- 2964
	self.partner.x = self.ox + childX -- 2965
	self.partner.y = 0 -- 2966
	self.partner.depth = 0 -- 2967
	self.partner.depthSpeed = 0 -- 2968
	self.partner.vx = 0 -- 2969
	self.partner.vy = 0 -- 2970
	self.partner.onGround = true -- 2971
	self.partner.crouch = true -- 2972
	self.partner.h = CHILD_CROUCH_H -- 2973
	self.cam.x = self.player.x -- 2974
end -- 2943
function Play.prototype.stepStory(self, dt, input) -- 2978
	if self.room.key == "prologue" then -- 2978
		self:stepPrologue(dt, input) -- 2980
	elseif self.room.key == "street" then -- 2980
		self:stepStreet(dt, input) -- 2982
	elseif self.room.key == "gate" then -- 2982
		self:stepGate(dt, input) -- 2984
	elseif self.room.key == "gatepath" then -- 2984
		self:stepGatePath() -- 2986
	elseif self.room.key == "tower" then -- 2986
		self:stepTower(dt, input) -- 2988
	elseif self.room.key == "museum" then -- 2988
		self:stepMuseum(dt, input) -- 2990
	end -- 2990
end -- 2978
function Play.prototype.canPersistProgress(self) -- 2996
	return not self.isCampaign and self.run.source == "official" -- 2997
end -- 2996
function Play.prototype.wellWindow(self) -- 3001
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3002
end -- 3001
function Play.prototype.nearWell(self) -- 3007
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3008
end -- 3007
function Play.prototype.pickWell(self) -- 3016
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3016
		return false -- 3018
	end -- 3018
	self.phase = "prologue-well" -- 3020
	self.phaseTick = 0 -- 3021
	self.wellOpen = false -- 3022
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3023
	self:log("旧井拾取") -- 3024
	return true -- 3025
end -- 3016
function Play.prototype.stepPrologue(self, dt, input) -- 3028
	local child = self.partner -- 3029
	if self.museumReturn then -- 3029
		self.museumReturn = false -- 3032
		self.phase = "prologue-wait" -- 3033
		self.phaseTick = 0 -- 3034
		self.player.x = self.ox + 260 -- 3035
		self.player.y = 0 -- 3036
		self.player.depth = 0 -- 3037
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3038
	end -- 3038
	if self.phase == "prologue-wake" then -- 3038
		self.introTick = self.introTick + 1 -- 3042
		if self.introTick == 60 then -- 3042
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3044
		end -- 3044
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3044
			self.phase = "prologue-shadow" -- 3047
			self.introTick = 0 -- 3048
			self:flashSet("门缝里两道影子", 1.2) -- 3049
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3050
		end -- 3050
		return -- 3052
	end -- 3052
	if self.phase == "prologue-shadow" then -- 3052
		self.introTick = self.introTick + 1 -- 3055
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3055
			self.phase = "prologue-escape" -- 3058
			self.introTick = 0 -- 3059
			self.escapeRemaining = self.escapeDuration -- 3060
			self.escapeRetryCount = 0 -- 3061
			self:swapToChild(100) -- 3062
			self:flashSet( -- 3063
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3063
				1.6 -- 3063
			) -- 3063
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3064
		end -- 3064
		return -- 3068
	end -- 3068
	if self.phase == "prologue-escape" then -- 3068
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3071
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3071
			self.phase = "prologue-hide" -- 3074
			self.introTick = 0 -- 3075
			self.player.vx = 0 -- 3076
			self.player.crouch = true -- 3077
			self.player.h = CHILD_CROUCH_H -- 3078
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3079
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3080
			return -- 3084
		end -- 3084
		if self.escapeRemaining <= 0 then -- 3084
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3088
			self.player.x = self.ox + 100 -- 3089
			self.player.y = 0 -- 3090
			self.player.depth = 0 -- 3091
			self.player.vx = 0 -- 3092
			self.player.vy = 0 -- 3093
			self.escapeRemaining = self.escapeDuration -- 3094
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3095
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3096
			return -- 3097
		end -- 3097
		return -- 3099
	end -- 3099
	if self.phase == "prologue-hide" then -- 3099
		self.introTick = self.introTick + 1 -- 3102
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3102
			self.phase = "prologue-wait" -- 3105
			self.phaseTick = 0 -- 3106
			self.introTick = 0 -- 3107
			self:swapToSoldier(260, 300) -- 3108
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 3109
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3110
		end -- 3110
		return -- 3112
	end -- 3112
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3115
	if self.phase == "prologue-wait" then -- 3115
		child.crouch = true -- 3117
		child.h = CHILD_CROUCH_H -- 3118
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3118
			self:pickWell() -- 3120
			return -- 3121
		end -- 3121
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3121
			self.archive.museumPhase = "well_reflect" -- 3126
			self.archiveDirty = true -- 3127
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3128
			return -- 3129
		end -- 3129
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3131
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3133
		if near and input.interact.pressed then -- 3133
			self.phase = "prologue-give" -- 3135
			self.phaseTick = 0 -- 3136
			self:flashSet("递出针套", 1) -- 3137
		end -- 3137
		return -- 3139
	end -- 3139
	if self.phase == "prologue-well" then -- 3139
		self.phaseTick = self.phaseTick + 1 -- 3143
		if self.phaseTick == 12 then -- 3143
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3145
		elseif self.phaseTick >= 30 then -- 3145
			self.phase = "prologue-wait" -- 3147
			self.phaseTick = 0 -- 3148
			self.wellTaken = true -- 3149
			self.wellOpen = false -- 3150
			self.run.archive.artifactOwned = true -- 3151
			self.archiveDirty = true -- 3152
			self:emit("artifactFound", { -- 3153
				x = self.ox + self.wellX, -- 3154
				y = 0, -- 3154
				room = "prologue", -- 3154
				once = true, -- 3154
				source = self.run.source -- 3155
			}) -- 3155
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3157
			self:log("井底取到时间穿梭器") -- 3158
		end -- 3158
		return -- 3160
	end -- 3160
	if self.phase == "prologue-give" then -- 3160
		self.phaseTick = self.phaseTick + 1 -- 3163
		if self.phaseTick == 36 then -- 3163
			self:flashSet("针套递过去", 0.9) -- 3165
		elseif self.phaseTick == 108 then -- 3165
			self:flashSet("纸条塞进针套", 1) -- 3167
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3167
			self.phase = "prologue-follow" -- 3169
			self.phaseTick = 0 -- 3170
			child.crouch = false -- 3171
			child.h = CHILD_H -- 3172
			self:flashSet("她跟上了", 1.2) -- 3173
		end -- 3173
		return -- 3175
	end -- 3175
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3175
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3179
		self:requestRoom(next, "序章跟到门口") -- 3180
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3181
	end -- 3181
end -- 3028
function Play.prototype.stepStreet(self, dt, input) -- 3186
	local p = self.player -- 3187
	local c = self.partner -- 3188
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3188
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3190
		self:requestRoom(next, "两人都到街尾") -- 3191
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3192
	end -- 3192
end -- 3186
function Play.prototype.spawnGateWave(self) -- 3196
	local ____self_118, ____gateSpawned_119 = self, "gateSpawned" -- 3196
	local ____self_gateSpawned_120 = ____self_118[____gateSpawned_119] -- 3196
	____self_118[____gateSpawned_119] = ____self_gateSpawned_120 + 1 -- 3197
	local idx = ____self_gateSpawned_120 -- 3197
	local enemy = { -- 3198
		x = self.ox + 620 + idx * 62, -- 3199
		y = 0, -- 3199
		w = 26, -- 3199
		h = 84, -- 3199
		alive = true, -- 3200
		hitT = 0, -- 3200
		warnT = 0, -- 3200
		fireCd = 90 + idx * 45 -- 3200
	} -- 3200
	local ____self_enemies_121 = self.enemies -- 3200
	____self_enemies_121[#____self_enemies_121 + 1] = enemy -- 3202
	return enemy -- 3203
end -- 3196
function Play.prototype.restoreGateSession(self, s) -- 3207
	local ____opt_122 = self.room.story -- 3207
	local g = ____opt_122 and ____opt_122.gate -- 3208
	if g == nil then -- 3208
		return -- 3209
	end -- 3209
	self.gateFailCount = s.gateFailCount or 0 -- 3210
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3210
		return -- 3211
	end -- 3211
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3212
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3213
	self.gateRestartArmed = not self.gateNeedConfirm -- 3214
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3214
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3214
			local px = math.max( -- 3217
				self.room.minX + self.partner.w / 2, -- 3217
				math.min(g.waitX, s.partnerX) -- 3217
			) -- 3217
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3218
		end -- 3218
		return -- 3220
	end -- 3220
	self.partner.x = g.waitX -- 3222
	if s.phase ~= "gate-hold" then -- 3222
		return -- 3223
	end -- 3223
	self.phase = "gate-hold" -- 3224
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3225
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3225
		local ____opt_124 = s.gateEnemies -- 3225
		local saved = ____opt_124 and ____opt_124[self.gateSpawned + 1] -- 3227
		local enemy = self:spawnGateWave() -- 3228
		if saved ~= nil then -- 3228
			enemy.x = math.max( -- 3231
				self.room.minX, -- 3231
				math.min(self.room.maxX, saved.x) -- 3231
			) -- 3231
			enemy.alive = saved.alive -- 3232
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3233
			enemy.fireCd = saved.fireCd -- 3234
		end -- 3234
	end -- 3234
end -- 3207
function Play.prototype.stepGate(self, dt, input) -- 3240
	local ____temp_126 -- 3241
	if self.room.story == nil then -- 3241
		____temp_126 = nil -- 3241
	else -- 3241
		____temp_126 = self.room.story.gate -- 3241
	end -- 3241
	local g = ____temp_126 -- 3241
	if g == nil then -- 3241
		return -- 3243
	end -- 3243
	local p = self.player -- 3245
	if self.gateBarrierFlashCd > 0 then -- 3245
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3247
	end -- 3247
	if self.phase == "gate-idle" then -- 3247
		local a = self.partner -- 3251
		local gap = g.waitX - a.x -- 3252
		if math.abs(gap) > 3 then -- 3252
			a.facing = gap > 0 and 1 or -1 -- 3254
			a.vx = a.facing * CHILD_SPEED -- 3255
			local beforeX = a.x -- 3256
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3257
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3257
				a.vy = CHILD_JUMP -- 3259
				a.onGround = false -- 3260
			end -- 3260
			self:fallY(a, dt) -- 3262
		else -- 3262
			a.vx = 0 -- 3264
			a.x = g.waitX -- 3265
		end -- 3265
		local nearWinch = self:isNearGateWinchZone(p) -- 3268
		local atWinch = self:isAtGateWinch(p) -- 3269
		local atWait = self:isGatePartnerReady() -- 3270
		local function snapWinchIfNeeded() -- 3271
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3271
				local snapX = p.x + p.w / 2 > self.ox + 40 and p.x - p.w / 2 < self.ox + 100 and g.winchX or p.x -- 3273
				self:placeActorSafely(p, snapX, 0, 0) -- 3274
			end -- 3274
		end -- 3271
		if self.gateNeedConfirm then -- 3271
			if not input.interact.held then -- 3271
				self.gateRestartArmed = true -- 3281
			end -- 3281
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3281
				snapWinchIfNeeded() -- 3284
				self.gateNeedConfirm = false -- 3285
				self.gateRestartArmed = true -- 3286
				self.phase = "gate-hold" -- 3287
				self.gateTick = 0 -- 3288
				self.gateSpawned = 0 -- 3289
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3290
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3291
			end -- 3291
			return -- 3293
		end -- 3293
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3293
			snapWinchIfNeeded() -- 3296
			self.phase = "gate-hold" -- 3297
			self.gateTick = 0 -- 3298
			self.gateSpawned = 0 -- 3299
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3300
		end -- 3300
		return -- 3302
	end -- 3302
	if self.phase == "gate-hold" then -- 3302
		self.gateTick = self.gateTick + 1 -- 3305
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3305
			local idx = self.gateSpawned -- 3308
			self:spawnGateWave() -- 3309
			self:flashSet( -- 3310
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3310
				0.9 -- 3310
			) -- 3310
		end -- 3310
		if self.gateTick == 900 then -- 3310
			self:flashSet("棚布落下", 1) -- 3313
		elseif self.gateTick == 2100 then -- 3313
			self:flashSet("门底透进冷光了", 1) -- 3315
		end -- 3315
		if self.gateTick >= g.holdTicks then -- 3315
			self:captureGateBlood() -- 3320
			self.phase = "gate-send" -- 3321
			self.phaseTick = 0 -- 3322
			self.enemies = {} -- 3324
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3325
		end -- 3325
		return -- 3327
	end -- 3327
	if self.phase == "gate-send" then -- 3327
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3330
		if near and input.interact.pressed then -- 3330
			self:commitRoute() -- 3334
			self:swapToChild(g.doorX + 30) -- 3335
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3336
			self.phaseTick = 0 -- 3337
			self.countTick = 0 -- 3338
			self.gateCountDoneEmitted = false -- 3339
			self.countArmed = false -- 3341
			self.countPrevMove = input.moveX -- 3342
			self:flashSet("门开了 · 送她出去", 1.8) -- 3343
		end -- 3343
		return -- 3345
	end -- 3345
	if self.phase == "gate-farewell" then -- 3345
		self.phaseTick = self.phaseTick + 1 -- 3348
		self.countPrevMove = input.moveX -- 3349
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3349
			self.phase = "gate-count" -- 3351
			self.phaseTick = 0 -- 3352
			self.countTick = 0 -- 3353
			self.gateCountDoneEmitted = false -- 3354
			self.countArmed = false -- 3355
		end -- 3355
		return -- 3357
	end -- 3357
	if self.phase == "gate-count" then -- 3357
		self.countTick = self.countTick + 1 -- 3360
		if self.countTick == 360 then -- 3360
			self:flashSet("门关上", 0.9) -- 3362
		end -- 3362
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3362
			self.gateCountDoneEmitted = true -- 3365
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3366
			if self.storyRoute == "soldier" then -- 3366
				self.phase = "gate-wait" -- 3372
				self.phaseTick = 0 -- 3373
				self.knocks = 1 -- 3374
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3375
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3377
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3378
			else -- 3378
				self:flashSet("数到二十", 2.2) -- 3380
			end -- 3380
		end -- 3380
		local prevMove = self.countPrevMove -- 3385
		self.countPrevMove = input.moveX -- 3386
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3386
			if prevMove <= 0 and input.moveX > 0 then -- 3386
				self.countArmed = true -- 3389
			end -- 3389
			if self.countArmed and input.moveX > 0 then -- 3389
				self.phase = "gate-walk" -- 3392
				self.phaseTick = 0 -- 3393
				self:flashSet("她迈出第一步", 1.4) -- 3394
				self:emit("storyExit", { -- 3395
					route = "child", -- 3395
					via = "walk", -- 3395
					countTick = self.countTick, -- 3395
					hp = self.hp, -- 3395
					maxHp = self.maxHp -- 3395
				}) -- 3395
			end -- 3395
		end -- 3395
		return -- 3398
	end -- 3398
	if self.phase == "gate-wait" then -- 3398
		self.phaseTick = self.phaseTick + 1 -- 3402
		if self.phaseTick == 12 then -- 3402
			self.knocks = 2 -- 3404
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3405
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3406
		end -- 3406
		local held = input.interact.held or self.intentGateReunionHold -- 3408
		if not held then -- 3408
			if self.handTicks > 0 then -- 3408
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3411
			end -- 3411
			self.handTicks = 0 -- 3413
			self.handArmed = true -- 3414
			return -- 3415
		end -- 3415
		if self.handArmed then -- 3415
			self.handTicks = self.handTicks + 1 -- 3418
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3418
				self.intentGateReunionHold = false -- 3420
				self.phase = "gate-hand" -- 3421
				self.phaseTick = 0 -- 3422
				self.handDone = true -- 3423
				self.tied = true -- 3424
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3425
				if not self.lineSaid then -- 3425
					self.lineSaid = true -- 3427
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3428
				end -- 3428
				self:flashSet("我们走吧。", 3) -- 3430
			end -- 3430
		end -- 3430
		return -- 3433
	end -- 3433
	if self.phase == "gate-hand" then -- 3433
		self.phaseTick = self.phaseTick + 1 -- 3437
		if self.phaseTick == 30 then -- 3437
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3439
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3439
			self:emit("storyExit", { -- 3441
				route = "soldier", -- 3441
				via = "hand", -- 3441
				handTicks = self.handTicks, -- 3441
				hp = self.hp, -- 3441
				maxHp = self.maxHp -- 3441
			}) -- 3441
			self:requestRoom("gatepath", "牵手同行") -- 3442
		end -- 3442
		return -- 3444
	end -- 3444
	if self.phase == "gate-walk" then -- 3444
		if self.player.x >= g.exitX then -- 3444
			self:requestRoom("outside", "走出城门") -- 3449
			self:flashSet("出城门 · 城外", 1.4) -- 3450
		end -- 3450
	end -- 3450
end -- 3240
function Play.prototype.captureGateBlood(self) -- 3459
	self.hpAtGate = self.hp -- 3460
	self.maxHpAtGate = self.maxHp -- 3461
end -- 3459
function Play.prototype.commitRoute(self) -- 3468
	if self.storySettled then -- 3468
		return -- 3470
	end -- 3470
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3472
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3473
	self.hpAtGate = hp -- 3474
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3475
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3476
	self.storySettled = true -- 3477
	self.sessionDirty = true -- 3478
	self:emit("storyRouteLocked", { -- 3479
		route = self.storyRoute, -- 3480
		hp = self.hp, -- 3480
		maxHp = self.maxHp, -- 3480
		hpAtGate = self.hpAtGate, -- 3481
		maxHpAtGate = self.maxHpAtGate -- 3481
	}) -- 3481
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3483
end -- 3468
function Play.prototype.syncStory(self) -- 3487
	local s = self.run.story -- 3488
	if s == nil then -- 3488
		return -- 3490
	end -- 3490
	s.hp = self.hp -- 3492
	s.maxHp = self.maxHp -- 3493
	s.route = self.storyRoute -- 3494
	s.settled = self.storySettled -- 3495
	s.hpAtGate = self.hpAtGate -- 3496
	s.maxHpAtGate = self.maxHpAtGate -- 3497
	s.handDone = self.handDone -- 3498
	s.lineSaid = self.lineSaid -- 3499
	s.tied = self.tied -- 3500
	s.carry = self.carryOn -- 3501
	s.museumReturn = self.museumReturn -- 3502
	s.escortDone = self.escortDone -- 3503
	s.craftedWeapon = self.run.story.craftedWeapon -- 3504
	s.equippedWeapon = self.equippedWeapon -- 3505
	s.ending = self.run.story.ending -- 3506
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3506
		s.phase = self.phase -- 3508
		s.phaseTick = self.phaseTick -- 3509
	end -- 3509
	if self.room.key == "gate" then -- 3509
		s.countTick = self.countTick -- 3512
		s.handTicks = self.handTicks -- 3513
	end -- 3513
	if self.room.key == "prologue" then -- 3513
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3513
			s.phase = self.phase -- 3518
			s.phaseTick = self.phaseTick -- 3519
		end -- 3519
	end -- 3519
	if self.room.key == "tower" then -- 3519
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3519
			s.phase = self.phase -- 3525
			s.phaseTick = self.phaseTick -- 3526
		end -- 3526
	end -- 3526
end -- 3487
function Play.prototype.stepGatePath(self) -- 3532
	local ____temp_127 -- 3533
	if self.room.story == nil then -- 3533
		____temp_127 = nil -- 3533
	else -- 3533
		____temp_127 = self.room.story.gatepath -- 3533
	end -- 3533
	local gp = ____temp_127 -- 3533
	if self.phase == "gatepath-start" then -- 3533
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3533
			self.carryOn = true -- 3536
			self.phase = "gatepath-carry" -- 3537
			self.phaseTick = 0 -- 3538
			self.pathDone = true -- 3539
			self.escortDone = false -- 3540
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3541
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3542
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3543
		end -- 3543
		return -- 3545
	end -- 3545
	if self.phase == "gatepath-carry" then -- 3545
		self.phaseTick = self.phaseTick + 1 -- 3548
		if self.phaseTick == 20 then -- 3548
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3550
		end -- 3550
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3550
			self:requestRoom(gp.next, "背负进首战") -- 3553
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3554
		end -- 3554
	end -- 3554
end -- 3532
function Play.prototype.carryPose(self) -- 3563
	local p = self.player -- 3564
	local a = self.partner -- 3565
	a.alive = true -- 3566
	a.x = p.x - p.facing * 12 -- 3567
	a.y = p.y + 26 -- 3568
	a.depth = p.depth -- 3569
	a.vx = p.vx -- 3570
	a.vy = 0 -- 3571
	a.onGround = true -- 3572
	a.crouch = false -- 3573
	a.h = CHILD_CROUCH_H -- 3574
	a.facing = p.facing -- 3575
end -- 3563
function Play.prototype.stepMuseum(self, dt, input) -- 3583
	self.partner.alive = false -- 3584
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3585
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3588
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3589
	local intentTarget = self.pendingMuseumIntentTarget -- 3590
	self.pendingMuseumIntentTarget = "" -- 3591
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3592
	if self.phase == "museum-cabinet" then -- 3592
		if atCase and interactHit or intentTarget == "cabinet" then -- 3592
			self.phase = "museum-hall" -- 3595
			self.phaseTick = 0 -- 3596
			if self:canPersistProgress() then -- 3596
				self.archive.museumPhase = "hall_walk" -- 3598
				self.archiveDirty = true -- 3599
			end -- 3599
			self:emit( -- 3601
				"museumStep", -- 3601
				{ -- 3601
					step = "cabinet", -- 3601
					x = self.ox + mu.cabinetX, -- 3601
					persisted = self:canPersistProgress() -- 3601
				} -- 3601
			) -- 3601
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3602
		end -- 3602
		return -- 3604
	end -- 3604
	if self.phase == "museum-hall" then -- 3604
		if intentTarget == "lamp_direct" and nearLamp then -- 3604
			self:emit( -- 3608
				"museumStep", -- 3608
				{ -- 3608
					step = "hall", -- 3608
					x = self.ox + mu.hallX, -- 3608
					persisted = self:canPersistProgress() -- 3608
				} -- 3608
			) -- 3608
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
			return -- 3617
		end -- 3617
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3617
			self.phase = "museum-lamp" -- 3620
			self.phaseTick = 0 -- 3621
			if self:canPersistProgress() then -- 3621
				self.archive.museumPhase = "lamp_turn" -- 3623
				self.archiveDirty = true -- 3624
			end -- 3624
			self:emit( -- 3626
				"museumStep", -- 3626
				{ -- 3626
					step = "hall", -- 3626
					x = self.ox + mu.hallX, -- 3626
					persisted = self:canPersistProgress() -- 3626
				} -- 3626
			) -- 3626
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3627
		end -- 3627
		return -- 3629
	end -- 3629
	if self.phase == "museum-lamp" then -- 3629
		if nearLamp and interactHit then -- 3629
			self.phase = "museum-return" -- 3633
			self.phaseTick = 0 -- 3634
			if self:canPersistProgress() then -- 3634
				self.archive.museumPhase = "return_cabinet" -- 3636
				self.archiveDirty = true -- 3637
			end -- 3637
			self:emit( -- 3639
				"museumStep", -- 3639
				{ -- 3639
					step = "lamp", -- 3639
					x = self.ox + mu.lampX, -- 3639
					persisted = self:canPersistProgress() -- 3639
				} -- 3639
			) -- 3639
			self:flashSet("灯 · 转向西窗", 1.8) -- 3640
		end -- 3640
		return -- 3642
	end -- 3642
	if self.phase == "museum-return" then -- 3642
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3642
			self.phase = "museum-knock" -- 3646
			self.phaseTick = 0 -- 3647
			self:emit( -- 3648
				"museumStep", -- 3648
				{ -- 3648
					step = "knock", -- 3648
					count = 1, -- 3648
					x = self.ox + mu.cabinetX, -- 3648
					persisted = self:canPersistProgress() -- 3648
				} -- 3648
			) -- 3648
			self:flashSet("回柜边 · 第一下", 0.8) -- 3649
		end -- 3649
		return -- 3651
	end -- 3651
	if self.phase == "museum-knock" then -- 3651
		self.phaseTick = self.phaseTick + 1 -- 3654
		if self.phaseTick == 8 then -- 3654
			self:emit( -- 3656
				"museumStep", -- 3656
				{ -- 3656
					step = "knock", -- 3656
					count = 2, -- 3656
					x = self.ox + mu.cabinetX, -- 3656
					persisted = self:canPersistProgress() -- 3656
				} -- 3656
			) -- 3656
			self:flashSet("回柜边 · 第二下", 0.8) -- 3657
		elseif self.phaseTick >= 36 then -- 3657
			self.phase = "museum-done" -- 3659
			self.phaseTick = 0 -- 3660
			if self:canPersistProgress() then -- 3660
				self.archive.museumSeen = true -- 3662
				self.archive.museumPhase = "done" -- 3663
				self.archiveDirty = true -- 3664
			end -- 3664
			self:emit( -- 3666
				"museumDone", -- 3666
				{ -- 3666
					steps = 4, -- 3666
					museumSeen = self.archive.museumSeen, -- 3666
					persisted = self:canPersistProgress() -- 3666
				} -- 3666
			) -- 3666
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3667
			self:log("博物馆 · 回柜边") -- 3668
		end -- 3668
		return -- 3670
	end -- 3670
	if interactHit then -- 3670
		self.museumReturn = true -- 3673
		self:requestRoom("prologue", "回柜边") -- 3674
	end -- 3674
end -- 3583
function Play.prototype.openTowerDoor(self) -- 3678
	self.towerDoorOpen = true -- 3679
	do -- 3679
		local i = 0 -- 3680
		while i < #self.boxes do -- 3680
			if self.boxes[i + 1].id == "tower_door" then -- 3680
				self.boxes[i + 1].hidden = true -- 3682
			end -- 3682
			i = i + 1 -- 3680
		end -- 3680
	end -- 3680
	self.run.story.segments.tower_door = true -- 3685
end -- 3678
function Play.prototype.writeTowerNames(self) -- 3688
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3689
end -- 3688
function Play.prototype.stepTower(self, dt, input) -- 3692
	local ____temp_128 -- 3693
	if self.room.story == nil then -- 3693
		____temp_128 = nil -- 3693
	else -- 3693
		____temp_128 = self.room.story.tower -- 3693
	end -- 3693
	local t = ____temp_128 -- 3693
	if t == nil then -- 3693
		return -- 3695
	end -- 3695
	if self.storyRoute == "soldier" and self.partner.alive then -- 3695
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3699
		local gap = targetX - self.partner.x -- 3700
		if math.abs(gap) > 2 then -- 3700
			local dir = gap > 0 and 1 or -1 -- 3702
			local stepDist = math.min( -- 3703
				math.abs(gap), -- 3703
				SOLDIER_SPEED * dt -- 3703
			) -- 3703
			self.partner.facing = dir -- 3704
			self.partner.vx = dir * SOLDIER_SPEED -- 3705
			local ____self_partner_129, ____x_130 = self.partner, "x" -- 3705
			____self_partner_129[____x_130] = ____self_partner_129[____x_130] + dir * stepDist -- 3706
		else -- 3706
			self.partner.vx = 0 -- 3708
			self.partner.facing = 1 -- 3709
		end -- 3709
		local depthGap = self.player.depth - self.partner.depth -- 3711
		if math.abs(depthGap) > 2 then -- 3711
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3713
			self:slideDepth( -- 3714
				self.partner, -- 3714
				math.max( -- 3714
					-maxD, -- 3714
					math.min(maxD, depthGap) -- 3714
				) -- 3714
			) -- 3714
		end -- 3714
	end -- 3714
	if self.phase == "tower-wait" then -- 3714
		if self:isNearTowerDoor() and input.interact.pressed then -- 3714
			self.phase = "tower-knock" -- 3719
			self.phaseTick = 0 -- 3720
			self.knocks = 1 -- 3721
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3722
			self:flashSet("叩两下 · 第一声", 0.6) -- 3723
		end -- 3723
		return -- 3725
	end -- 3725
	if self.phase == "tower-knock" then -- 3725
		self.phaseTick = self.phaseTick + 1 -- 3728
		local replyFlashTick = math.max( -- 3729
			TOWER_REPLY_TICK + 16, -- 3729
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3729
		) -- 3729
		if self.phaseTick == TOWER_REPLY_TICK then -- 3729
			self.knocks = 2 -- 3731
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3732
			self:flashSet("叩两下 · 第二声", 0.6) -- 3733
		elseif self.phaseTick == replyFlashTick then -- 3733
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3735
		elseif self.phaseTick >= t.knockTicks then -- 3735
			self:openTowerDoor() -- 3737
			self.phase = "tower-enter" -- 3738
			self.phaseTick = 0 -- 3739
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3740
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3741
		end -- 3741
		return -- 3743
	end -- 3743
	if self.phase == "tower-enter" then -- 3743
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3743
			self.phase = "tower-desk" -- 3747
			self.phaseTick = 0 -- 3748
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3749
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3750
		end -- 3750
		return -- 3752
	end -- 3752
	if self.phase == "tower-desk" then -- 3752
		if not self:isNearTowerDesk() or not input.interact.held then -- 3752
			self.deskHold = 0 -- 3756
			return -- 3757
		end -- 3757
		self.deskHold = self.deskHold + 1 -- 3759
		if self.deskHold == 12 then -- 3759
			self:flashSet("针套 · 放在桌上", 1) -- 3761
		elseif self.deskHold == 24 then -- 3761
			self:flashSet("指南针 · 压住纸条", 1) -- 3763
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3763
			self.towerHanded = true -- 3765
			self.deskHold = 0 -- 3766
			self.run.story.segments.tower_handover = true -- 3767
			self.phase = "tower-given" -- 3768
			self.phaseTick = 0 -- 3769
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3770
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3775
		end -- 3775
		return -- 3777
	end -- 3777
	if self.phase == "tower-given" then -- 3777
		local soldier = self.storyRoute == "soldier" -- 3782
		self.phaseTick = self.phaseTick + 1 -- 3783
		if self.phaseTick == TOWER_NAME_TICK then -- 3783
			self:writeTowerNames() -- 3785
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3786
		elseif self.phaseTick == 120 then -- 3786
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3788
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3788
			self.phase = "tower-end" -- 3790
			self.phaseTick = 0 -- 3791
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3792
			if not self.run.finished then -- 3792
				self.run.finished = true -- 3794
				local ending = soldier and "reunion" or "lamp" -- 3795
				self.run.story.ending = ending -- 3796
				local ____soldier_131 -- 3799
				if soldier then -- 3799
					____soldier_131 = self.run.story.segments.escort5 == true -- 3800
				else -- 3800
					____soldier_131 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3801
				end -- 3801
				local played = ____soldier_131 -- 3799
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3802
				if official then -- 3802
					if soldier then -- 3802
						self.run.archive.soldierCleared = true -- 3806
					else -- 3806
						self.run.archive.childCleared = true -- 3808
					end -- 3808
					self.archiveDirty = true -- 3810
				end -- 3810
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3812
				self:emit("endingReached", { -- 3813
					route = soldier and "soldier" or "child", -- 3814
					ending = ending, -- 3815
					official = official, -- 3816
					source = self.run.source, -- 3817
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3818
					childCleared = self.run.archive.childCleared, -- 3819
					soldierCleared = self.run.archive.soldierCleared, -- 3820
					artifactOwned = self.run.archive.artifactOwned, -- 3821
					equipped = self.equippedWeapon -- 3822
				}) -- 3822
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3824
			end -- 3824
		end -- 3824
		return -- 3827
	end -- 3827
	self.phaseTick = self.phaseTick + 1 -- 3829
	local held = input.interact.held or input.retry.held -- 3830
	if self.towerEndMustRelease then -- 3830
		if not held then -- 3830
			self.towerEndMustRelease = false -- 3833
		end -- 3833
		return -- 3835
	end -- 3835
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3837
	if self.phaseTick < waitTicks then -- 3837
		if input.interact.pressed or input.retry.pressed then -- 3837
			self.towerEndMustRelease = held -- 3840
		end -- 3840
		return -- 3842
	end -- 3842
	if input.interact.pressed or input.retry.pressed then -- 3842
		self.restartStory = true -- 3846
		self:requestRoom("prologue", "片尾再玩") -- 3847
		self:flashSet("回到序章", 1.4) -- 3848
	end -- 3848
end -- 3692
function Play.prototype.stepChase(self, dt, input) -- 3853
	if self.caughtT > 0 then -- 3853
		self.caughtT = self.caughtT - dt -- 3855
		if self.caughtT <= 0 then -- 3855
			self:recoverFromCaught() -- 3857
		end -- 3857
		return -- 3859
	end -- 3859
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 3859
		self:stepScavChase(dt) -- 3862
	elseif self.room.key == "forest" then -- 3862
		self:stepForestRoute() -- 3864
		self:stepDog(dt) -- 3865
		if self.player.x >= self.ox + 1450 then -- 3865
			self:requestRoom("tower", "到林缘北塔") -- 3868
			self:flashSet("林缘 · 北塔", 1.4) -- 3869
		end -- 3869
	end -- 3869
end -- 3853
function Play.prototype.isUnderVillageTable(self, p) -- 3875
	if p == nil then -- 3875
		p = self.player -- 3875
	end -- 3875
	local arch = self.room.arch -- 3876
	if self.room.key ~= "village" or arch.h <= 0 then -- 3876
		return false -- 3878
	end -- 3878
	local archDepth = arch.depth or self.room.depth -- 3880
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3881
end -- 3875
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3887
	local dx = targetX - x -- 3898
	local dz = targetDepth - depth -- 3899
	local dist = math.sqrt(dx * dx + dz * dz) -- 3900
	local maxStep = speed * dt -- 3901
	if dist <= 0.001 then -- 3901
		return {x = x, depth = depth, arrived = true} -- 3903
	end -- 3903
	local step = math.min(dist, maxStep) -- 3905
	local vx = dx / dist * step -- 3906
	local vz = dz / dist * step -- 3907
	local road = self.room.depth -- 3909
	local minD = road ~= nil and road.min + halfD or depth -- 3910
	local maxD = road ~= nil and road.max - halfD or depth -- 3911
	local nx = math.max( -- 3914
		self.room.minX + halfW, -- 3914
		math.min(self.room.maxX - halfW, x + vx) -- 3914
	) -- 3914
	local blocker -- 3915
	do -- 3915
		local i = 0 -- 3916
		while i < #self.boxes do -- 3916
			do -- 3916
				local b = self.boxes[i + 1] -- 3917
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3917
					goto __continue607 -- 3919
				end -- 3919
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3919
					goto __continue607 -- 3922
				end -- 3922
				if not overlapsDepth(depth, b.depth, halfD) then -- 3922
					goto __continue607 -- 3925
				end -- 3925
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3925
					if x <= b.x0 then -- 3925
						nx = b.x0 - halfW -- 3929
					elseif x >= b.x1 then -- 3929
						nx = b.x1 + halfW -- 3931
					else -- 3931
						nx = x -- 3933
					end -- 3933
					blocker = b -- 3935
				end -- 3935
			end -- 3935
			::__continue607:: -- 3935
			i = i + 1 -- 3916
		end -- 3916
	end -- 3916
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3916
		local frontLane = blocker.depth.min - halfD - 4 -- 3940
		local backLane = blocker.depth.max + halfD + 4 -- 3941
		local canFront = frontLane >= minD -- 3942
		local canBack = backLane <= maxD -- 3943
		if canFront or canBack then -- 3943
			local steerDepth = depth -- 3945
			if canFront and canBack then -- 3945
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3947
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3948
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3949
			else -- 3949
				steerDepth = canFront and frontLane or backLane -- 3951
			end -- 3951
			local sdz = steerDepth - depth -- 3953
			if math.abs(sdz) > 0.5 then -- 3953
				vz = (sdz > 0 and 1 or -1) * math.min( -- 3955
					math.abs(sdz), -- 3955
					maxStep -- 3955
				) -- 3955
			end -- 3955
		end -- 3955
	end -- 3955
	local nd = math.max( -- 3960
		minD, -- 3960
		math.min(maxD, depth + vz) -- 3960
	) -- 3960
	do -- 3960
		local i = 0 -- 3961
		while i < #self.boxes do -- 3961
			do -- 3961
				local b = self.boxes[i + 1] -- 3962
				local fp = b.depth -- 3963
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3963
					goto __continue621 -- 3965
				end -- 3965
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3965
					goto __continue621 -- 3968
				end -- 3968
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 3968
					goto __continue621 -- 3971
				end -- 3971
				local front = fp.min - halfD -- 3973
				local back = fp.max + halfD -- 3974
				if depth <= front and nd > front then -- 3974
					nd = front -- 3976
				elseif depth >= back and nd < back then -- 3976
					nd = back -- 3978
				end -- 3978
			end -- 3978
			::__continue621:: -- 3978
			i = i + 1 -- 3961
		end -- 3961
	end -- 3961
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 3982
	return {x = nx, depth = nd, arrived = rem < 4} -- 3983
end -- 3887
function Play.prototype.stepScavChase(self, dt) -- 3987
	local s = self.room.scavenger -- 3988
	if s == nil then -- 3988
		return -- 3990
	end -- 3990
	local p = self.player -- 3992
	if self.passed and p.x > self.ox + 440 then -- 3992
		if self.scavChase then -- 3992
			self.scavChase = false -- 3996
			self.scavState = "back" -- 3997
			self.scavT = 0 -- 3998
		end -- 3998
		return -- 4000
	end -- 4000
	local dx = p.x - self.scavX -- 4002
	local dz = p.depth - self.scavDepth -- 4003
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4004
	local arch = self.room.arch -- 4005
	local archDepth = arch.depth or self.room.depth -- 4006
	local underTable = self:isUnderVillageTable(p) -- 4007
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4009
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4014
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4015
	local ____distracted_133 = distracted -- 4016
	if ____distracted_133 then -- 4016
		local ____temp_132 -- 4016
		if lookDir > 0 then -- 4016
			____temp_132 = p.x < self.scavX - 8 -- 4016
		else -- 4016
			____temp_132 = p.x > self.scavX + 8 -- 4016
		end -- 4016
		____distracted_133 = ____temp_132 -- 4016
	end -- 4016
	local behindBack = ____distracted_133 and dist2D > 28 -- 4016
	local hidden = underTable or behindTableOrShelf or behindBack -- 4017
	local sightRange = p.crouch and 175 or 260 -- 4018
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4019
	if not self.scavChase then -- 4019
		if visible then -- 4019
			self.scavSee = self.scavSee + 1 -- 4022
			if self.scavSee >= 24 then -- 4022
				self.scavChase = true -- 4024
				self.scavState = "chase" -- 4025
				self.scavTargetX = p.x -- 4026
				self.scavTargetDepth = p.depth -- 4027
				self:flashSet("他看见你了", 1.2) -- 4028
			end -- 4028
		else -- 4028
			self.scavSee = 0 -- 4031
		end -- 4031
		return -- 4033
	end -- 4033
	if underTable or behindTableOrShelf then -- 4033
		self.scavSee = 0 -- 4037
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4038
		self.scavT = self.scavT - 1 -- 4039
		if self.scavT <= 0 then -- 4039
			self.scavChase = false -- 4041
			self.scavState = "back" -- 4042
			self:flashSet("他失去了目标", 1) -- 4043
		end -- 4043
		return -- 4045
	end -- 4045
	self.scavTargetX = p.x -- 4048
	self.scavTargetDepth = p.depth -- 4049
	local moved = self:moveNpcOnPlane( -- 4050
		self.scavX, -- 4050
		self.scavDepth, -- 4050
		p.x, -- 4050
		p.depth, -- 4050
		96, -- 4050
		dt, -- 4050
		14, -- 4050
		9, -- 4050
		s.h -- 4050
	) -- 4050
	self.scavX = moved.x -- 4051
	self.scavDepth = moved.depth -- 4052
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4052
		self:caught() -- 4054
		return -- 4055
	end -- 4055
end -- 3987
function Play.prototype.insideBurrow(self) -- 4059
	local p = self.player -- 4060
	local roof = FOREST_BURROW -- 4061
	local x = p.x - self.ox -- 4062
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4063
end -- 4059
function Play.prototype.isInBrushCover(self) -- 4069
	if self.room.key ~= "forest" then -- 4069
		return false -- 4071
	end -- 4071
	local p = self.player -- 4073
	if not p.crouch or p.y > 12 then -- 4073
		return false -- 4075
	end -- 4075
	local lx = p.x - self.ox -- 4077
	local i = 0 -- 4078
	do -- 4078
		i = 0 -- 4079
		while i < #FOREST_BUSH_ZONES do -- 4079
			local z = FOREST_BUSH_ZONES[i + 1] -- 4080
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 4080
				return true -- 4082
			end -- 4082
			i = i + 1 -- 4079
		end -- 4079
	end -- 4079
	return false -- 4085
end -- 4069
function Play.prototype.stepDog(self, dt) -- 4089
	local ____temp_134 -- 4090
	if self.room.story == nil then -- 4090
		____temp_134 = nil -- 4090
	else -- 4090
		____temp_134 = self.room.story.dog -- 4090
	end -- 4090
	local dog = ____temp_134 -- 4090
	if dog == nil then -- 4090
		self.inBrushCover = false -- 4092
		return -- 4093
	end -- 4093
	local p = self.player -- 4095
	local ox = self.ox -- 4096
	local ddx = p.x - self.dogX -- 4097
	local ddz = p.depth - self.dogDepth -- 4098
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4099
	local inBurrowCover = self:insideBurrow() -- 4100
	local inBrushCover = self:isInBrushCover() -- 4101
	self.inBrushCover = inBrushCover -- 4102
	local sheltered = inBurrowCover or inBrushCover -- 4103
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4104
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4105
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4106
	if self.dogState == "patrol" then -- 4106
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 4108
		if self.dogX < dog.x0 then -- 4108
			self.dogX = dog.x0 -- 4110
			self.dogDir = 1 -- 4111
		elseif self.dogX > dog.x1 then -- 4111
			self.dogX = dog.x1 -- 4113
			self.dogDir = -1 -- 4114
		end -- 4114
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4116
		if math.abs(depthReturn) > 0.5 then -- 4116
			local maxD = dog.speed * 0.6 * dt -- 4118
			self.dogDepth = self.dogDepth + math.max( -- 4119
				-maxD, -- 4119
				math.min(maxD, depthReturn) -- 4119
			) -- 4119
		end -- 4119
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4121
		local twigOffsets = {235, 455, 865, 1115} -- 4122
		local nearTwig = false -- 4123
		local ti = 0 -- 4124
		do -- 4124
			ti = 0 -- 4125
			while ti < #twigOffsets do -- 4125
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4125
					nearTwig = true -- 4127
					break -- 4128
				end -- 4128
				ti = ti + 1 -- 4125
			end -- 4125
		end -- 4125
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4131
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4131
			self.dogState = "ear" -- 4133
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4134
			self.dogTargetX = p.x -- 4135
			self.dogTargetDepth = p.depth -- 4136
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4137
		end -- 4137
		return -- 4139
	end -- 4139
	if self.dogState == "ear" then -- 4139
		if sheltered then -- 4139
			self.dogState = "sniff" -- 4143
			self.dogT = 45 -- 4144
			self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 4145
			return -- 4146
		end -- 4146
		self.dogT = self.dogT - 1 -- 4148
		if self.dogT <= 0 then -- 4148
			self.dogState = "chase" -- 4150
			self.dogTargetX = p.x -- 4151
			self.dogTargetDepth = p.depth -- 4152
			self:flashSet("狗追来了", 1.4) -- 4153
		end -- 4153
		return -- 4155
	end -- 4155
	if self.dogState == "chase" then -- 4155
		self.dogTargetX = p.x -- 4158
		self.dogTargetDepth = p.depth -- 4159
		local moved = self:moveNpcOnPlane( -- 4160
			self.dogX, -- 4160
			self.dogDepth, -- 4160
			p.x, -- 4160
			p.depth, -- 4160
			dog.speed * 1.4, -- 4160
			dt, -- 4160
			16, -- 4160
			9, -- 4160
			38 -- 4160
		) -- 4160
		self.dogX = moved.x -- 4161
		self.dogDepth = moved.depth -- 4162
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4162
			self:caught() -- 4164
			self.dogState = "sniff" -- 4165
			self.dogT = 60 -- 4166
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4166
			self.dogState = "sniff" -- 4168
			self.dogT = 60 -- 4169
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了"), 0.9) -- 4170
		end -- 4170
		return -- 4172
	end -- 4172
	if self.dogState == "sniff" then -- 4172
		self.dogT = self.dogT - 1 -- 4175
		if self.dogT <= 0 then -- 4175
			self.dogState = "back" -- 4177
		end -- 4177
		return -- 4179
	end -- 4179
	local moved = self:moveNpcOnPlane( -- 4182
		self.dogX, -- 4182
		self.dogDepth, -- 4182
		dog.x0, -- 4182
		DOG_DEPTH, -- 4182
		dog.speed, -- 4182
		dt, -- 4182
		16, -- 4182
		9, -- 4182
		38 -- 4182
	) -- 4182
	self.dogX = moved.x -- 4183
	self.dogDepth = moved.depth -- 4184
	if moved.arrived then -- 4184
		self.dogX = dog.x0 -- 4186
		self.dogDepth = DOG_DEPTH -- 4187
		self.dogState = "patrol" -- 4188
	end -- 4188
end -- 4089
function Play.prototype.stepForestRoute(self) -- 4193
	local p = self.player -- 4194
	local ox = self.ox -- 4195
	if self.forestPath == "" then -- 4195
		if self:insideBurrow() then -- 4195
			self.forestPath = "burrow" -- 4198
			self.run.story.segments.forest_burrow = true -- 4199
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4200
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4201
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4201
			self.forestPath = "ditch" -- 4203
			self.run.story.segments.forest_ditch = true -- 4204
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4205
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4206
		end -- 4206
	end -- 4206
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4206
		self.waterSeen = true -- 4210
		self.run.story.segments.water_lantern = true -- 4211
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4212
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4213
	end -- 4213
end -- 4193
function Play.prototype.caught(self) -- 4217
	self.caughtT = 1 -- 4218
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4219
end -- 4217
function Play.prototype.recoverFromCaught(self) -- 4223
	local p = self.player -- 4224
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4226
	p.y = 0 -- 4227
	p.depth = 0 -- 4228
	p.depthSpeed = 0 -- 4229
	p.vy = 0 -- 4230
	p.vx = 0 -- 4231
	p.onGround = true -- 4232
	self.bottleFly = nil -- 4233
	self.bottleLandT = 0 -- 4234
	self.bottleTargetX = -1 -- 4235
	self.bottleTargetY = 0 -- 4236
	self.bottleSurfaceY = -1 -- 4237
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4237
		self.scavX = self.room.scavenger.x0 -- 4239
		self.scavDepth = SCAVENGER_DEPTH -- 4240
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4241
		self.scavState = "patrol" -- 4242
		self.scavSee = 0 -- 4243
		self.scavChase = false -- 4244
		self.scavT = 0 -- 4245
	end -- 4245
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4245
		self.dogX = self.room.story.dog.x0 -- 4248
		self.dogDepth = DOG_DEPTH -- 4249
		self.dogTargetDepth = DOG_DEPTH -- 4250
		self.dogState = "patrol" -- 4251
		self.dogT = 0 -- 4252
		self.inBrushCover = false -- 4253
	end -- 4253
	self.cam.x = p.x -- 4255
	self.cam.y = p.y + CAM_LOOK_UP -- 4256
	self:flashSet("回到安全点", 1.2) -- 4257
end -- 4223
function Play.prototype.updateGate(self) -- 4261
	if self.room.key ~= "checkpoint" then -- 4261
		self.gateOpen = false -- 4263
		return -- 4264
	end -- 4264
	local function inZone(x) -- 4266
		return x >= self.ox + 792 -- 4266
	end -- 4266
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4267
end -- 4261
function Play.prototype.addItem(self, kind) -- 4273
	local inv = self.run.inventory -- 4274
	if kind == "shield" then -- 4274
		if inv.shield >= TOOL_CAP then -- 4274
			return false -- 4277
		end -- 4277
		inv.shield = inv.shield + 1 -- 4279
		return true -- 4280
	end -- 4280
	if kind == "wedge" then -- 4280
		if inv.wedge >= CONSUMABLE_CAP then -- 4280
			return false -- 4284
		end -- 4284
		inv.wedge = inv.wedge + 1 -- 4286
		return true -- 4287
	end -- 4287
	if kind == "ammo" then -- 4287
		if inv.ammo >= CONSUMABLE_CAP then -- 4287
			return false -- 4291
		end -- 4291
		inv.ammo = inv.ammo + 1 -- 4293
		return true -- 4294
	end -- 4294
	if kind == "scrap" then -- 4294
		inv.scrap = inv.scrap + 1 -- 4298
		return true -- 4299
	end -- 4299
	if kind == "wood" then -- 4299
		inv.wood = inv.wood + 1 -- 4302
		return true -- 4303
	end -- 4303
	if kind == "bell" then -- 4303
		inv.bell = inv.bell + 1 -- 4306
		return true -- 4307
	end -- 4307
	if kind == "pass" then -- 4307
		inv.pass = inv.pass + 1 -- 4310
		return true -- 4311
	end -- 4311
	if kind == "quickbelt" then -- 4311
		inv.quickbelt = inv.quickbelt + 1 -- 4314
		return true -- 4315
	end -- 4315
	return false -- 4317
end -- 4273
function Play.prototype.findBox(self, id) -- 4320
	local i = 0 -- 4321
	do -- 4321
		i = 0 -- 4322
		while i < #self.boxes do -- 4322
			if self.boxes[i + 1].id == id then -- 4322
				return self.boxes[i + 1] -- 4324
			end -- 4324
			i = i + 1 -- 4322
		end -- 4322
	end -- 4322
	return nil -- 4327
end -- 4320
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4331
	return math.max( -- 4332
		6, -- 4332
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4332
	) -- 4332
end -- 4331
function Play.prototype.canCraftWedgeFromScrap(self) -- 4336
	local inv = self.run.inventory -- 4337
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4338
end -- 4336
function Play.prototype.getTacticalItemAction(self) -- 4344
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4344
		return nil -- 4350
	end -- 4350
	local inv = self.run.inventory -- 4352
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4352
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4354
	end -- 4354
	if self.reloadOpen then -- 4354
		return nil -- 4357
	end -- 4357
	if inv.wedge > 0 then -- 4357
		if self:findWedgeTarget() ~= nil then -- 4357
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4361
		end -- 4361
		if self:isEscortRoom() then -- 4361
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4364
		end -- 4364
	end -- 4364
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 4367
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4367
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4371
	end -- 4371
	if inv.pass > 0 and self.run.joined == false then -- 4371
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4374
	end -- 4374
	return nil -- 4376
end -- 4344
function Play.prototype.useTacticalItem(self) -- 4380
	local action = self:getTacticalItemAction() -- 4381
	if action == nil then -- 4381
		return false -- 4383
	end -- 4383
	local inv = self.run.inventory -- 4385
	if action.kind == "ammo" then -- 4385
		return self:useAmmoPack() -- 4387
	end -- 4387
	if action.kind == "wedge_reinforce" then -- 4387
		local w = self:findWedgeTarget() -- 4390
		if w == nil then -- 4390
			return false -- 4391
		end -- 4391
		local ____opt_135 = w.breakable -- 4391
		local extraHp = (____opt_135 and ____opt_135.wedgeHp or 1) + self:talentRank("salvage") -- 4392
		if w.breakable ~= nil then -- 4392
			local ____w_breakable_137, ____hp_138 = w.breakable, "hp" -- 4392
			____w_breakable_137[____hp_138] = ____w_breakable_137[____hp_138] + extraHp -- 4394
		end -- 4394
		inv.wedge = inv.wedge - 1 -- 4396
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4397
		self:flashSet( -- 4399
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4399
			1.2 -- 4399
		) -- 4399
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4400
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4401
		return true -- 4402
	end -- 4402
	if action.kind == "wedge_place" then -- 4402
		local p = self.player -- 4405
		local wx = math.max( -- 4406
			self.room.minX + 64, -- 4406
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4406
		) -- 4406
		local hp = 1 + self:talentRank("salvage") -- 4407
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4408
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4409
		local ____self_boxes_139 = self.boxes -- 4409
		____self_boxes_139[#____self_boxes_139 + 1] = { -- 4410
			x0 = wx - 12, -- 4411
			x1 = wx + 12, -- 4412
			y0 = p.y, -- 4413
			y1 = p.y + 48, -- 4414
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4415
			label = "立起的木楔掩体", -- 4416
			id = wid, -- 4417
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4418
		} -- 4418
		inv.wedge = inv.wedge - 1 -- 4420
		self:flashSet( -- 4421
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4421
			1.2 -- 4421
		) -- 4421
		self:log("立木楔掩体") -- 4422
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4423
		return true -- 4424
	end -- 4424
	if action.kind == "shield" then -- 4424
		local p = self.player -- 4427
		local shHp = 1 + self:talentRank("salvage") -- 4428
		self.bracedShield = { -- 4429
			x = p.x + p.facing * 26, -- 4429
			y = p.y, -- 4429
			w = 30, -- 4429
			h = 64, -- 4429
			hp = shHp -- 4429
		} -- 4429
		local ____self_boxes_140 = self.boxes -- 4429
		____self_boxes_140[#____self_boxes_140 + 1] = { -- 4430
			x0 = self.bracedShield.x - 15, -- 4431
			x1 = self.bracedShield.x + 15, -- 4431
			y0 = p.y, -- 4432
			y1 = p.y + 64, -- 4432
			depth = {min = -46, max = 46}, -- 4432
			label = "架起的残盾", -- 4432
			id = "braced_shield", -- 4432
			soft = true -- 4433
		} -- 4433
		inv.shield = inv.shield - 1 -- 4435
		self:flashSet( -- 4436
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4436
			1.2 -- 4436
		) -- 4436
		self:log("架残盾") -- 4437
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4438
		return true -- 4439
	end -- 4439
	if action.kind == "pass" then -- 4439
		inv.pass = inv.pass - 1 -- 4442
		self.run.joined = true -- 4443
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4444
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4445
		return true -- 4446
	end -- 4446
	return false -- 4448
end -- 4380
function Play.prototype.findWedgeTarget(self) -- 4452
	local best = nil -- 4453
	local bestD = 0 -- 4454
	local i = 0 -- 4455
	do -- 4455
		i = 0 -- 4456
		while i < #self.boxes do -- 4456
			do -- 4456
				local b = self.boxes[i + 1] -- 4457
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4457
					goto __continue714 -- 4459
				end -- 4459
				local ____temp_143 = b.id ~= nil -- 4461
				if ____temp_143 then -- 4461
					local ____opt_141 = self.run.props[b.id] -- 4461
					____temp_143 = (____opt_141 and ____opt_141.wedge) == true -- 4461
				end -- 4461
				if ____temp_143 then -- 4461
					goto __continue714 -- 4462
				end -- 4462
				if not self:nearBox(b, 26) then -- 4462
					goto __continue714 -- 4465
				end -- 4465
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4467
				if best == nil or d < bestD then -- 4467
					best = b -- 4469
					bestD = d -- 4470
				end -- 4470
			end -- 4470
			::__continue714:: -- 4470
			i = i + 1 -- 4456
		end -- 4456
	end -- 4456
	return best -- 4473
end -- 4452
function Play.prototype.stepCraft(self, input) -- 4481
	local inv = self.run.inventory -- 4482
	local required = math.max( -- 4483
		6, -- 4483
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4483
	) -- 4483
	if self.craftT > 0 then -- 4483
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4483
			self.craftT = 0 -- 4487
			self:flashSet("制作中断", 0.8) -- 4488
			return true -- 4489
		end -- 4489
		self.craftT = self.craftT + 1 -- 4491
		if self.craftT >= required then -- 4491
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4491
				inv.scrap = inv.scrap - 1 -- 4494
				inv.wedge = inv.wedge + 1 -- 4495
				self:flashSet("制得木楔", 1.2) -- 4496
				self:log("制木楔") -- 4497
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4498
			end -- 4498
			self.craftT = 0 -- 4500
		end -- 4500
		return true -- 4502
	end -- 4502
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4502
		self.craftT = 1 -- 4505
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4506
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4507
		return true -- 4508
	end -- 4508
	return false -- 4510
end -- 4481
function Play.prototype.nearBox(self, b, reach) -- 4513
	local p = self.player -- 4514
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4515
end -- 4513
function Play.prototype.nearbyCampaignMechanism(self) -- 4521
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4521
		return nil -- 4522
	end -- 4522
	local p = self.player -- 4523
	local best = nil -- 4524
	local bestD = 1000000000 -- 4525
	local i = 0 -- 4526
	do -- 4526
		i = 0 -- 4527
		while i < #self.boxes do -- 4527
			do -- 4527
				local b = self.boxes[i + 1] -- 4528
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4528
					goto __continue729 -- 4530
				end -- 4530
				if not self:nearBox(b, b.interact.reach or 27) then -- 4530
					goto __continue729 -- 4533
				end -- 4533
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4535
				if d < bestD then -- 4535
					bestD = d -- 4537
					best = b -- 4538
				end -- 4538
			end -- 4538
			::__continue729:: -- 4538
			i = i + 1 -- 4527
		end -- 4527
	end -- 4527
	return best -- 4541
end -- 4521
function Play.prototype.stepCampaign(self, dt, input) -- 4545
	local wr = self.room -- 4546
	local p = self.player -- 4547
	if self.reloadT > 0 then -- 4547
		self.reloadT = self.reloadT - 1 -- 4549
	end -- 4549
	if self.bracedShield ~= nil then -- 4549
		self.bracedShield.x = p.x + p.facing * 26 -- 4553
		self.bracedShield.y = p.y -- 4554
		local shBox = __TS__ArrayFind( -- 4555
			self.boxes, -- 4555
			function(____, b) return b.id == "braced_shield" end -- 4555
		) -- 4555
		if shBox ~= nil then -- 4555
			shBox.x0 = self.bracedShield.x - 15 -- 4557
			shBox.x1 = self.bracedShield.x + 15 -- 4558
			shBox.y0 = self.bracedShield.y -- 4559
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4560
		end -- 4560
	end -- 4560
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 4560
		self.run.route = "drygoods" -- 4566
		local ____self_run_146 = self.run -- 4567
		local ____opt_144 = self.run.props.s2_board -- 4567
		____self_run_146.joined = (____opt_144 and ____opt_144.broken) == true -- 4567
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 4568
		self:log("转布行线") -- 4569
	end -- 4569
	if wr.key == "escort3" then -- 4569
		if input.interact.pressed and self:inCraftBenchReach() then -- 4569
			self:openCraftBench() -- 4575
			return -- 4576
		end -- 4576
		local ____temp_149 = self.storyRoute == "soldier" -- 4578
		if ____temp_149 then -- 4578
			local ____opt_147 = self.run.story.talents -- 4578
			____temp_149 = (____opt_147 and ____opt_147.deferred) == true -- 4578
		end -- 4578
		if ____temp_149 and p.x >= wr.minX + 940 then -- 4578
			self:triggerDeferredEscort3Draft() -- 4579
		end -- 4579
	end -- 4579
	local i = 0 -- 4583
	do -- 4583
		i = 0 -- 4584
		while i < #self.pickups do -- 4584
			do -- 4584
				local pk = self.pickups[i + 1] -- 4585
				if self.run.taken[pk.id] == true then -- 4585
					goto __continue743 -- 4587
				end -- 4587
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4589
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4590
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4590
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4592
					goto __continue743 -- 4593
				end -- 4593
				if not self:addItem(pk.kind) then -- 4593
					if not self.rejectedPickupsInReach[pk.id] then -- 4593
						self.rejectedPickupsInReach[pk.id] = true -- 4598
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4599
						self:log("满包拒绝 " .. pk.kind) -- 4600
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4601
					end -- 4601
					goto __continue743 -- 4603
				end -- 4603
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4605
				self.run.taken[pk.id] = true -- 4606
				self:flashSet("拾取 " .. pk.label, 1) -- 4607
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4608
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4609
			end -- 4609
			::__continue743:: -- 4609
			i = i + 1 -- 4584
		end -- 4584
	end -- 4584
	self.calmConsumed = false -- 4612
	local ____temp_155 = self.partner.alive and self.run.joined -- 4613
	if ____temp_155 then -- 4613
		local ____opt_150 = self.room.campaign -- 4613
		local ____temp_154 = (____opt_150 and ____opt_150.chapter) == "S" -- 4614
		if not ____temp_154 then -- 4614
			local ____opt_152 = self.room.campaign -- 4614
			____temp_154 = (____opt_152 and ____opt_152.chapter) == "C" -- 4614
		end -- 4614
		____temp_155 = ____temp_154 -- 4613
	end -- 4613
	if ____temp_155 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4613
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4616
		local hadK1 = self.escort.knock1 -- 4617
		local hadK2 = self.escort.knock2 -- 4618
		self.calmConsumed = self.escort:update( -- 4619
			input, -- 4619
			p.x, -- 4619
			p.facing, -- 4619
			self.partner.x, -- 4619
			dist -- 4619
		) -- 4619
		if not hadK1 and self.escort.knock1 then -- 4619
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4621
		end -- 4621
		if not hadK2 and self.escort.knock2 then -- 4621
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4624
		end -- 4624
		self.partner.crouch = self.escort.crouchPose -- 4626
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4627
	end -- 4627
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4629
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4629
		self:campaignInteract() -- 4631
	end -- 4631
	self:stepCampaignCart(dt, input) -- 4633
	self:stepCampaignGoal() -- 4634
	self:campaignCheckpoint() -- 4635
end -- 4545
function Play.prototype.campaignCheckpoint(self) -- 4639
	local i = 0 -- 4640
	do -- 4640
		i = 0 -- 4641
		while i < #self.room.marks do -- 4641
			do -- 4641
				local m = self.room.marks[i + 1] -- 4642
				if m.kind ~= 0 then -- 4642
					goto __continue754 -- 4644
				end -- 4644
				local dx = self.player.x - m.x -- 4646
				local dy = self.player.y - m.y -- 4647
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4647
					self.checkpoint = m.x -- 4649
					self:captureCheckpoint(m.x) -- 4650
					self:flashSet("检查点", 1) -- 4651
				end -- 4651
			end -- 4651
			::__continue754:: -- 4651
			i = i + 1 -- 4641
		end -- 4641
	end -- 4641
end -- 4639
function Play.prototype.campaignInteract(self) -- 4657
	local b = self:nearbyCampaignMechanism() -- 4658
	if b ~= nil then -- 4658
		self:useInteract(b) -- 4660
		return -- 4661
	end -- 4661
	if self:useTacticalItem() then -- 4661
		return -- 4664
	end -- 4664
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4666
end -- 4657
function Play.prototype.useInteract(self, b) -- 4669
	local kind = b.interact == nil and "" or b.interact.kind -- 4670
	local wr = self.room -- 4671
	if kind == "open_board" then -- 4671
		b.broken = true -- 4673
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4674
		for ____, cover in ipairs(self.boxes) do -- 4675
			if cover.id == "s2_board_cover" then -- 4675
				cover.broken = false -- 4677
				cover.hidden = false -- 4678
			end -- 4678
		end -- 4678
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4681
		self.run.joined = true -- 4682
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4683
		self:log("放下窗板") -- 4684
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4685
		return -- 4686
	end -- 4686
	if kind == "lower_curtain" then -- 4686
		for ____, curtain in ipairs(self.boxes) do -- 4689
			if curtain.id == "c2_curtain" then -- 4689
				curtain.broken = false -- 4691
				curtain.hidden = false -- 4692
			end -- 4692
		end -- 4692
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4695
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4696
		self:log("放下木帘") -- 4697
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4698
		return -- 4699
	end -- 4699
	if kind == "raise_latch" then -- 4699
		if wr.key == "c2-granary" and not self.cartDocked then -- 4699
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4703
			return -- 4704
		end -- 4704
		b.broken = true -- 4706
		self.objectiveDone = true -- 4707
		if wr.key == "c1-yard" then -- 4707
			self.run.c1Latch = true -- 4710
			self.run.joined = true -- 4711
			for ____, door in ipairs(self.boxes) do -- 4712
				if door.id == "c1_door" then -- 4712
					door.broken = true -- 4714
				end -- 4714
			end -- 4714
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4717
		else -- 4717
			self.run.c2Latch = true -- 4719
			self.run.joined = true -- 4720
		end -- 4720
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4722
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4723
		self:log("抬闩") -- 4724
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4725
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4726
	end -- 4726
end -- 4669
function Play.prototype.stepCampaignCart(self, dt, input) -- 4731
	local wr = self.room -- 4732
	local c = wr.cart -- 4733
	if c.bodyW <= 0 then -- 4733
		return -- 4735
	end -- 4735
	local p = self.player -- 4737
	local handleX = self.cartAxle + c.handleOffset -- 4738
	if not self.gripping then -- 4738
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4738
			self.gripping = true -- 4742
			self:flashSet("握住车柄 · 往右推车", 1) -- 4743
		end -- 4743
		return -- 4745
	end -- 4745
	if input.interact.pressed then -- 4745
		self.gripping = false -- 4748
		self:flashSet("松手", 0.5) -- 4749
		return -- 4750
	end -- 4750
	if not self.cartDocked then -- 4750
		if input.moveX ~= 0 and not self:stuckCart() then -- 4750
			self.cartAxle = math.max( -- 4754
				c.startX, -- 4754
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4754
			) -- 4754
		end -- 4754
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4754
			self.cartExposed = true -- 4759
			local gun = nil -- 4760
			local gi = 0 -- 4761
			do -- 4761
				gi = 0 -- 4762
				while gi < #self.enemies do -- 4762
					local e = self.enemies[gi + 1] -- 4763
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4763
						gun = e -- 4765
						break -- 4766
					end -- 4766
					gi = gi + 1 -- 4762
				end -- 4762
			end -- 4762
			if gun ~= nil then -- 4762
				self:campaignEnemyFire(gun) -- 4770
			end -- 4770
		end -- 4770
		p.x = self.cartAxle + c.handleOffset -- 4773
		p.y = c.baseY -- 4774
		p.depth = c.depth or 0 -- 4775
		p.vx = 0 -- 4776
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4776
			self.cartAxle = c.endX -- 4778
			self.cartDocked = true -- 4779
			self.gripping = false -- 4780
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4781
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4782
			self:flashSet("车轮入窝", 1.2) -- 4783
			self:log("车轮入窝") -- 4784
		end -- 4784
	end -- 4784
end -- 4731
function Play.prototype.stuckCart(self) -- 4790
	local i = 0 -- 4791
	do -- 4791
		i = 0 -- 4792
		while i < #self.boxes do -- 4792
			do -- 4792
				local b = self.boxes[i + 1] -- 4793
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4793
					goto __continue791 -- 4795
				end -- 4795
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4797
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4797
					return true -- 4799
				end -- 4799
			end -- 4799
			::__continue791:: -- 4799
			i = i + 1 -- 4792
		end -- 4792
	end -- 4792
	return false -- 4802
end -- 4790
function Play.prototype.stepCampaignGoal(self) -- 4806
	local wr = self.room -- 4807
	local c = wr.campaign -- 4808
	if c == nil then -- 4808
		return -- 4810
	end -- 4810
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4810
		self.objectiveDone = true -- 4813
	end -- 4813
	if c.goal == "reach_exit" then -- 4813
		self.objectiveDone = true -- 4816
	end -- 4816
	if not self.objectiveDone then -- 4816
		return -- 4819
	end -- 4819
	local p = self.player -- 4821
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4822
	if p.x < c.exitX then -- 4822
		return -- 4824
	end -- 4824
	if not partnerOk then -- 4824
		if self.flash == "" then -- 4824
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 4828
		end -- 4828
		return -- 4830
	end -- 4830
	if self.run.story.segments[wr.key] ~= true then -- 4830
		self.run.story.segments[wr.key] = true -- 4834
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4835
	end -- 4835
	if wr.key == "escort5" then -- 4835
		self.escortDone = true -- 4839
		self.run.story.escortDone = true -- 4840
	end -- 4840
	if c.next ~= nil and c.next ~= "" then -- 4840
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4843
		self:flashSet("过关 · " .. c.next, 1.2) -- 4844
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4844
		self:requestRoom("gate", "军粮棚出口") -- 4847
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4848
	elseif not self.run.finished then -- 4848
		self.run.finished = true -- 4850
		self:flashSet( -- 4851
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4851
			2 -- 4851
		) -- 4851
		self:log("军粮棚清完 · 回城门") -- 4852
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4853
	end -- 4853
end -- 4806
function Play.prototype.stepCampaignPartner(self, dt) -- 4858
	local a = self.partner -- 4859
	local wr = self.room -- 4860
	local cp = wr.companion -- 4861
	if not a.alive then -- 4861
		return -- 4863
	end -- 4863
	local p = self.player -- 4865
	if self.craftBench.active then -- 4865
		a.vx = 0 -- 4868
		a.depthSpeed = 0 -- 4869
		return -- 4870
	end -- 4870
	if self.escort.stopped then -- 4870
		a.vx = 0 -- 4874
		a.depthSpeed = 0 -- 4875
		a.crouch = true -- 4876
		a.h = CHILD_CROUCH_H -- 4877
		self:fallY(a, dt) -- 4878
		return -- 4879
	end -- 4879
	local wait = false -- 4881
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4882
	local targetDepth = p.depth -- 4883
	if self.run.joined == false then -- 4883
		wait = true -- 4885
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4886
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4887
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4887
		wait = true -- 4889
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4890
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4891
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4891
		wait = true -- 4893
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4894
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4895
	end -- 4895
	local bypass = cp and cp.groundBypass -- 4897
	if bypass ~= nil then -- 4897
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4897
			targetX = math.min( -- 4901
				targetX, -- 4901
				math.max(a.x, p.x - 52) -- 4901
			) -- 4901
		end -- 4901
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4903
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4906
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4907
		local lastDepth = a.depth -- 4908
		local lastX = a.x -- 4909
		a.h = CHILD_H -- 4910
		a.crouch = false -- 4911
		self:slideDepth( -- 4912
			a, -- 4912
			math.max( -- 4912
				-depthStep, -- 4912
				math.min(depthStep, walkDepth - lastDepth) -- 4912
			) -- 4912
		) -- 4912
		local dx = targetX - a.x -- 4913
		if math.abs(dx) > (wait and 18 or 74) then -- 4913
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4915
			a.facing = dx > 0 and 1 or -1 -- 4916
			self:slideX( -- 4917
				a, -- 4917
				a.facing * math.min( -- 4917
					math.abs(dx), -- 4917
					speed * dt -- 4917
				) -- 4917
			) -- 4917
		end -- 4917
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4919
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4920
		self:fallY(a, dt) -- 4921
		return -- 4922
	end -- 4922
	local dx = targetX - a.x -- 4924
	local stopTol = wait and 18 or 74 -- 4925
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 4926
	local ____temp_160 -- 4927
	if moveDir ~= 0 then -- 4927
		____temp_160 = self:findBlockingHighBox(a, moveDir) -- 4927
	else -- 4927
		____temp_160 = nil -- 4927
	end -- 4927
	local highBlocker = ____temp_160 -- 4927
	if self.partnerStuck > 0.3 then -- 4927
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4930
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4931
		self:slideDepth(a, laneDepth - a.depth) -- 4932
		self:slideX(a, a.facing * 12) -- 4933
		self.partnerLaneHold = 1.1 -- 4934
		self.partnerStuck = 0 -- 4935
	end -- 4935
	if self.partnerLaneHold > 0 then -- 4935
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4938
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4939
	elseif highBlocker ~= nil then -- 4939
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 4941
		if bypassDepth ~= nil then -- 4941
			targetDepth = bypassDepth -- 4943
		end -- 4943
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 4943
		targetDepth = a.depth -- 4946
	end -- 4946
	local dz = targetDepth - a.depth -- 4948
	if math.abs(dz) > 2 then -- 4948
		local prevD = a.depth -- 4950
		local step = math.max( -- 4951
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4951
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4951
		) -- 4951
		self:slideDepth(a, step) -- 4952
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 4953
	else -- 4953
		a.depthSpeed = 0 -- 4955
	end -- 4955
	if moveDir ~= 0 then -- 4955
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4958
		local before = a.x -- 4959
		a.vx = moveDir * speed -- 4960
		a.facing = moveDir -- 4961
		self:slideX(a, a.vx * dt) -- 4962
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 4962
			a.vy = CHILD_JUMP -- 4965
			a.onGround = false -- 4966
		end -- 4966
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4968
	else -- 4968
		a.vx = 0 -- 4970
		self.partnerStuck = 0 -- 4971
	end -- 4971
	a.h = CHILD_H -- 4973
	a.crouch = false -- 4974
	self:fallY(a, dt) -- 4975
end -- 4858
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4979
	local p = self.player -- 4980
	local i = 0 -- 4981
	do -- 4981
		i = 0 -- 4982
		while i < #self.enemies and not self.escortFailed do -- 4982
			do -- 4982
				local e = self.enemies[i + 1] -- 4983
				if e.kind == "target" then -- 4983
					if not e.alive then -- 4983
						if e.hitT > 0 then -- 4983
							e.hitT = e.hitT - dt -- 4988
						end -- 4988
						if e.hitT <= 0 then -- 4988
							e.alive = true -- 4991
							e.hitT = 0 -- 4992
						end -- 4992
					end -- 4992
					goto __continue829 -- 4995
				end -- 4995
				if not e.alive then -- 4995
					goto __continue829 -- 4998
				end -- 4998
				if e.kind == "breaker" then -- 4998
					self:stepBreaker(e, dt) -- 5001
					goto __continue829 -- 5002
				end -- 5002
				if e.kind == "shield" then -- 5002
					self:stepShield(e, dt, input) -- 5005
					goto __continue829 -- 5006
				end -- 5006
				local dx = e.x - p.x -- 5009
				if not e.awake then -- 5009
					if math.abs(dx) > 520 then -- 5009
						goto __continue829 -- 5012
					end -- 5012
					e.awake = true -- 5014
					e.fireCd = 48 -- 5015
					goto __continue829 -- 5016
				end -- 5016
				if math.abs(dx) > ENEMY_RANGE then -- 5016
					goto __continue829 -- 5019
				end -- 5019
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5019
					goto __continue829 -- 5024
				end -- 5024
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5024
					goto __continue829 -- 5027
				end -- 5027
				if self:blockedShot(e, p) then -- 5027
					if e.warnT > 0 then -- 5027
						e.warnT = 0 -- 5033
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5034
					end -- 5034
					goto __continue829 -- 5036
				end -- 5036
				if e.warnT > 0 then -- 5036
					e.warnT = e.warnT - 1 -- 5039
					if e.warnT <= 0 then -- 5039
						self:campaignEnemyFire(e) -- 5041
					end -- 5041
				elseif e.fireCd > 0 then -- 5041
					e.fireCd = e.fireCd - 1 -- 5044
					if e.fireCd <= 0 then -- 5044
						e.warnT = WARN_TICKS -- 5046
					end -- 5046
				else -- 5046
					e.fireCd = 40 -- 5049
				end -- 5049
			end -- 5049
			::__continue829:: -- 5049
			i = i + 1 -- 4982
		end -- 4982
	end -- 4982
end -- 4979
function Play.prototype.blockedShot(self, e, p) -- 5055
	local eDepth = e.depth or 0 -- 5056
	local ex = e.x -- 5057
	local ey = e.y + e.h * 0.62 -- 5059
	local px = p.x -- 5060
	local py = p.y + p.h * 0.55 -- 5061
	local dx = px - ex -- 5062
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5063
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5064
	if len < 0.01 then -- 5064
		return false -- 5066
	end -- 5066
	local ray = { -- 5070
		x = ex, -- 5071
		y = ey, -- 5071
		dx = dx / len, -- 5072
		dy = (py - ey) / len, -- 5072
		depth = eDepth, -- 5073
		dDepth = (p.depth - eDepth) / len -- 5073
	} -- 5073
	local best = -1 -- 5075
	local j = 0 -- 5076
	do -- 5076
		j = 0 -- 5077
		while j < #self.boxes do -- 5077
			do -- 5077
				local b = self.boxes[j + 1] -- 5078
				if b.broken == true or b.passable == true or b.hidden == true then -- 5078
					goto __continue852 -- 5080
				end -- 5080
				if b.id == "braced_shield" then -- 5080
					goto __continue852 -- 5085
				end -- 5085
				local t = hitBox(ray, b) -- 5087
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5087
					best = t -- 5091
				end -- 5091
			end -- 5091
			::__continue852:: -- 5091
			j = j + 1 -- 5077
		end -- 5077
	end -- 5077
	return best >= 0 -- 5094
end -- 5055
function Play.prototype.campaignEnemyFire(self, e) -- 5097
	local p = self.player -- 5098
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5099
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5099
		local ____self_bracedShield_161, ____hp_162 = self.bracedShield, "hp" -- 5099
		____self_bracedShield_161[____hp_162] = ____self_bracedShield_161[____hp_162] - 1 -- 5101
		if self.bracedShield.hp <= 0 then -- 5101
			self.boxes = __TS__ArrayFilter( -- 5103
				self.boxes, -- 5103
				function(____, b) return b.id ~= "braced_shield" end -- 5103
			) -- 5103
			self.bracedShield = nil -- 5104
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5105
		else -- 5105
			self:flashSet( -- 5107
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5107
				1 -- 5107
			) -- 5107
		end -- 5107
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5109
		return -- 5110
	end -- 5110
	if self:blockedShot(e, p) then -- 5110
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5113
		return -- 5114
	end -- 5114
	local cover = self:blockedByCover(e, p) -- 5116
	if cover ~= nil and self.coverHug then -- 5116
		self.coveredFlash = 0.5 -- 5118
		self:flashSet("掩体挡下", 0.6) -- 5119
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5120
		return -- 5125
	end -- 5125
	if self.invulnT > 0 then -- 5125
		return -- 5128
	end -- 5128
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5130
	self.craftT = 0 -- 5131
	self.hp = self.hp - 1 -- 5132
	self:emit("actorHit", { -- 5133
		target = "player", -- 5133
		amount = 1, -- 5133
		hp = self.hp, -- 5133
		maxHp = self.maxHp, -- 5133
		enemyX = e.x -- 5133
	}) -- 5133
	self:flashSet( -- 5134
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5134
		0.8 -- 5134
	) -- 5134
	if self.hp <= 0 then -- 5134
		self:campaignFailed() -- 5136
	end -- 5136
end -- 5097
function Play.prototype.stepShield(self, e, dt, input) -- 5141
	local p = self.player -- 5142
	local dx = p.x - e.x -- 5143
	local adx = math.abs(dx) -- 5144
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5147
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5148
	if adx > 44 then -- 5148
		local before = e.x -- 5150
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5151
		local nextX = math.max( -- 5152
			self.room.minX + 16, -- 5152
			math.min(self.room.maxX - 16, e.x + stepX) -- 5152
		) -- 5152
		if not self:enemyBlockedAtX(e, nextX) then -- 5152
			e.x = nextX -- 5154
		end -- 5154
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5154
			e.depth = math.max( -- 5158
				-32, -- 5158
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5158
			) -- 5158
		end -- 5158
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5158
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5163
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5164
		if not rollDodges and self.invulnT <= 0 then -- 5164
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5166
			self.craftT = 0 -- 5167
			self.hp = self.hp - 1 -- 5168
			self:emit("actorHit", { -- 5169
				target = "player", -- 5169
				amount = 1, -- 5169
				hp = self.hp, -- 5169
				maxHp = self.maxHp, -- 5169
				enemyX = e.x -- 5169
			}) -- 5169
			self:flashSet( -- 5170
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5170
				0.8 -- 5170
			) -- 5170
			if self.hp <= 0 then -- 5170
				self:campaignFailed() -- 5172
				return -- 5173
			end -- 5173
		end -- 5173
		e.swingT = 70 -- 5176
	end -- 5176
	if (e.swingT or 0) > 0 then -- 5176
		e.swingT = (e.swingT or 0) - 1 -- 5179
	end -- 5179
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5179
		local dd = p.depth - (e.depth or 0) -- 5182
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5183
	end -- 5183
end -- 5141
function Play.prototype.stepBreaker(self, e, dt) -- 5188
	local p = self.player -- 5189
	if e.awake ~= true then -- 5189
		if math.abs(p.x - e.x) < 560 then -- 5189
			e.awake = true -- 5192
		else -- 5192
			return -- 5194
		end -- 5194
	end -- 5194
	local target = nil -- 5197
	local bestD = 1000000000 -- 5198
	local i = 0 -- 5199
	do -- 5199
		i = 0 -- 5200
		while i < #self.boxes do -- 5200
			do -- 5200
				local b = self.boxes[i + 1] -- 5201
				if b.breakable == nil or b.broken == true then -- 5201
					goto __continue879 -- 5203
				end -- 5203
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5205
				if d < bestD then -- 5205
					bestD = d -- 5207
					target = b -- 5208
				end -- 5208
			end -- 5208
			::__continue879:: -- 5208
			i = i + 1 -- 5200
		end -- 5200
	end -- 5200
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5211
	local dx = tx - e.x -- 5212
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5213
	if math.abs(dx) > reach then -- 5213
		local before = e.x -- 5215
		local nextX = math.max( -- 5216
			self.room.minX + 16, -- 5216
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5216
		) -- 5216
		if not self:enemyBlockedAtX(e, nextX) then -- 5216
			e.x = nextX -- 5218
		end -- 5218
		if math.abs(e.x - before) < 0.3 then -- 5218
			e.depth = math.max( -- 5221
				-32, -- 5221
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5221
			) -- 5221
		end -- 5221
	elseif (e.swingT or 0) <= 0 then -- 5221
		e.swingT = 64 -- 5224
		if target ~= nil then -- 5224
			self:damageProp(target, 2) -- 5226
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5226
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5229
			self.craftT = 0 -- 5230
			self.hp = self.hp - 1 -- 5231
			self:emit("actorHit", { -- 5232
				target = "player", -- 5232
				amount = 1, -- 5232
				hp = self.hp, -- 5232
				maxHp = self.maxHp, -- 5232
				enemyX = e.x -- 5232
			}) -- 5232
			self:flashSet("破障手近身", 0.8) -- 5233
			if self.hp <= 0 then -- 5233
				self:campaignFailed() -- 5235
				return -- 5236
			end -- 5236
		end -- 5236
	end -- 5236
	if (e.swingT or 0) > 0 then -- 5236
		e.swingT = (e.swingT or 0) - 1 -- 5241
	end -- 5241
end -- 5188
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5246
	local half = e.w * 0.5 -- 5247
	local d = e.depth or 0 -- 5248
	local i = 0 -- 5249
	do -- 5249
		i = 0 -- 5250
		while i < #self.boxes do -- 5250
			do -- 5250
				local b = self.boxes[i + 1] -- 5251
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5251
					goto __continue892 -- 5253
				end -- 5253
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5253
					goto __continue892 -- 5256
				end -- 5256
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5256
					return true -- 5259
				end -- 5259
			end -- 5259
			::__continue892:: -- 5259
			i = i + 1 -- 5250
		end -- 5250
	end -- 5250
	return false -- 5262
end -- 5246
function Play.prototype.campaignFailed(self) -- 5265
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5265
		if self.escortFailed then -- 5265
			return -- 5270
		end -- 5270
		if self.useEscortDeathSummary then -- 5270
			local story = self.run.story -- 5272
			local st = story.talents -- 5273
			local ranksCopy = { -- 5274
				vitality = st and st.ranks.vitality or 0, -- 5275
				guard = st and st.ranks.guard or 0, -- 5276
				stride = st and st.ranks.stride or 0, -- 5277
				focus = st and st.ranks.focus or 0, -- 5278
				push_force = st and st.ranks.push_force or 0, -- 5279
				echo_wide = st and st.ranks.echo_wide or 0, -- 5280
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5281
				salvage = st and st.ranks.salvage or 0 -- 5282
			} -- 5282
			local cleared = 0 -- 5284
			local segKeys = { -- 5285
				"escort1", -- 5285
				"escort2", -- 5285
				"escort3", -- 5285
				"escort4", -- 5285
				"escort5" -- 5285
			} -- 5285
			local si = 0 -- 5286
			do -- 5286
				si = 0 -- 5287
				while si < #segKeys do -- 5287
					if story.segments[segKeys[si + 1]] == true then -- 5287
						cleared = cleared + 1 -- 5289
					end -- 5289
					si = si + 1 -- 5287
				end -- 5287
			end -- 5287
			self.escortFailed = true -- 5292
			self.escortFailedTicks = 0 -- 5293
			self.talentModalActive = false -- 5294
			self.craftBench.active = false -- 5295
			self.reloadT = 0 -- 5296
			self:closeReloadPuzzle() -- 5297
			self.gripping = false -- 5298
			self.escortSummary = { -- 5299
				roomKey = self.room.key, -- 5300
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5301
				seed = st ~= nil and st.randomState or self.run.seed, -- 5302
				equippedWeapon = self.equippedWeapon, -- 5303
				segmentsCleared = cleared, -- 5304
				ranks = ranksCopy -- 5305
			} -- 5305
			self:resetEscortAttempt() -- 5307
			self:flashSet("折返山道 · 重整再赴", 2) -- 5308
			self:log("男主线折返 · 展示小结") -- 5309
			self:emit("campaignFailed", { -- 5310
				room = self.room.key, -- 5311
				hp = 0, -- 5311
				maxHp = self.maxHp, -- 5311
				reset = true, -- 5312
				to = "escort1", -- 5312
				route = self.storyRoute, -- 5312
				summary = true -- 5312
			}) -- 5312
			return -- 5314
		end -- 5314
		self:restartEscortRun() -- 5316
		return -- 5317
	end -- 5317
	local p = self.player -- 5319
	self.hp = self.maxHp -- 5320
	self.invulnT = INVULN_RESPAWN_TICKS -- 5321
	self.reloadT = 0 -- 5322
	self:closeReloadPuzzle() -- 5323
	self.gripping = false -- 5324
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5325
	self:log("被击倒") -- 5326
	p.x = self.room.minX + 90 -- 5327
	p.y = 0 -- 5328
	p.depth = 0 -- 5329
	p.vx = 0 -- 5330
	p.vy = 0 -- 5331
	p.onGround = true -- 5332
	p.rollT = 0 -- 5333
	self.partner.x = p.x - 50 -- 5334
	self.partner.y = 0 -- 5335
	self.partner.depth = 0 -- 5336
	self.cam.x = p.x -- 5337
	local i = 0 -- 5338
	do -- 5338
		i = 0 -- 5339
		while i < #self.enemies do -- 5339
			do -- 5339
				local e = self.enemies[i + 1] -- 5340
				if not e.alive then -- 5340
					goto __continue904 -- 5342
				end -- 5342
				e.x = e.homeX == nil and e.x or e.homeX -- 5344
				e.warnT = 0 -- 5345
				e.fireCd = 40 -- 5346
				e.swingT = 0 -- 5347
				e.awake = false -- 5348
			end -- 5348
			::__continue904:: -- 5348
			i = i + 1 -- 5339
		end -- 5339
	end -- 5339
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5350
end -- 5265
function Play.prototype.isEscortRoom(self) -- 5354
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5355
end -- 5354
function Play.prototype.confirmEscortRestart(self) -- 5359
	if not self.escortFailed then -- 5359
		return false -- 5361
	end -- 5361
	self:requestRoom("escort1", "男主线失败重开") -- 5363
	return true -- 5364
end -- 5359
function Play.prototype.restartEscortRun(self) -- 5368
	self:resetEscortAttempt() -- 5369
	self:requestRoom("escort1", "男主线失败重开") -- 5370
end -- 5368
function Play.prototype.resetEscortAttempt(self) -- 5378
	local story = self.run.story -- 5379
	local inv = self.run.inventory -- 5380
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5381
	local nextAttempt = prevAttempt + 1 -- 5382
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5383
	if vitBonus > 0 then -- 5383
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5385
		story.maxHp = self.maxHp -- 5386
	end -- 5386
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5388
	self.hp = self.maxHp -- 5389
	story.hp = self.maxHp -- 5390
	story.cp = nil -- 5391
	self.checkpointSnap = nil -- 5392
	story.carry = false -- 5393
	self.carryOn = false -- 5394
	story.craftedWeapon = "" -- 5395
	self.equippedWeapon = "standard_gun" -- 5396
	story.equippedWeapon = "standard_gun" -- 5397
	story.escortDone = false -- 5398
	self.escortDone = false -- 5399
	story.segments = {} -- 5400
	inv.wood = 0 -- 5401
	inv.bell = 0 -- 5402
	inv.scrap = 0 -- 5403
	inv.wedge = 0 -- 5404
	inv.ammo = 0 -- 5405
	inv.quickbelt = 0 -- 5406
	inv.shield = 0 -- 5407
	inv.pass = 0 -- 5408
	local taken = self.run.taken -- 5409
	local keys = __TS__ObjectKeys(taken) -- 5410
	local i = 0 -- 5411
	do -- 5411
		i = 0 -- 5412
		while i < #keys do -- 5412
			local k = keys[i + 1] -- 5413
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5413
				__TS__Delete(taken, k) -- 5415
			end -- 5415
			i = i + 1 -- 5412
		end -- 5412
	end -- 5412
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5418
	do -- 5418
		i = 0 -- 5419
		while i < #propKeys do -- 5419
			local pk = propKeys[i + 1] -- 5420
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5420
				__TS__Delete(self.run.props, pk) -- 5423
			end -- 5423
			i = i + 1 -- 5419
		end -- 5419
	end -- 5419
	self.bracedShield = nil -- 5426
	self.talentModalActive = false -- 5427
	self.run.joined = true -- 5428
	self.reloadT = 0 -- 5429
	self:closeReloadPuzzle() -- 5430
	self.gripping = false -- 5431
	self.sessionDirty = true -- 5432
	self:flashSet( -- 5433
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5433
		2 -- 5433
	) -- 5433
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5434
	if not self.useEscortDeathSummary then -- 5434
		self:emit("campaignFailed", { -- 5436
			room = self.room.key, -- 5437
			hp = 0, -- 5437
			maxHp = self.maxHp, -- 5437
			reset = true, -- 5438
			to = "escort1", -- 5438
			route = self.storyRoute, -- 5438
			attempt = nextAttempt -- 5438
		}) -- 5438
	end -- 5438
end -- 5378
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5444
	local i = 0 -- 5445
	do -- 5445
		i = 0 -- 5446
		while i < #self.enemies do -- 5446
			do -- 5446
				if i == skipIndex then -- 5446
					goto __continue921 -- 5448
				end -- 5448
				local e = self.enemies[i + 1] -- 5450
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5450
					goto __continue921 -- 5452
				end -- 5452
				e.awake = true -- 5454
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5455
				e.warnT = 0 -- 5456
			end -- 5456
			::__continue921:: -- 5456
			i = i + 1 -- 5446
		end -- 5446
	end -- 5446
end -- 5444
function Play.prototype.stepEnemies(self, dt, input) -- 5460
	local i = 0 -- 5461
	do -- 5461
		i = 0 -- 5462
		while i < #self.enemies do -- 5462
			local e = self.enemies[i + 1] -- 5463
			if e.hitT > 0 then -- 5463
				e.hitT = e.hitT - dt -- 5465
			end -- 5465
			i = i + 1 -- 5462
		end -- 5462
	end -- 5462
	if self.coveredFlash > 0 then -- 5462
		self.coveredFlash = self.coveredFlash - dt -- 5469
	end -- 5469
	if self.isCampaign then -- 5469
		self:stepCampaignEnemies(dt, input) -- 5472
		return -- 5473
	end -- 5473
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5476
	if (self.room.key ~= "gate" or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5476
		return -- 5478
	end -- 5478
	do -- 5478
		i = 0 -- 5480
		while i < #self.enemies do -- 5480
			do -- 5480
				local e = self.enemies[i + 1] -- 5481
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5481
					goto __continue932 -- 5483
				end -- 5483
				if e.warnT > 0 then -- 5483
					e.warnT = e.warnT - 1 -- 5486
					if e.warnT <= 0 then -- 5486
						self:enemyFire(e, input) -- 5488
					end -- 5488
					goto __continue932 -- 5490
				end -- 5490
				if e.fireCd > 0 then -- 5490
					e.fireCd = e.fireCd - 1 -- 5493
					if e.fireCd <= 0 then -- 5493
						e.warnT = WARN_TICKS -- 5495
					end -- 5495
				else -- 5495
					e.warnT = WARN_TICKS -- 5499
				end -- 5499
			end -- 5499
			::__continue932:: -- 5499
			i = i + 1 -- 5480
		end -- 5480
	end -- 5480
end -- 5460
function Play.prototype.enemyFire(self, e, input) -- 5505
	local p = self.player -- 5506
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5506
		self:flashSet("枪声响在远处", 0.4) -- 5508
		e.fireCd = FIRE_COOLDOWN -- 5509
		return -- 5510
	end -- 5510
	if self:blockedShot(e, p) then -- 5510
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5513
		e.fireCd = FIRE_COOLDOWN -- 5514
		return -- 5515
	end -- 5515
	local cover = self:blockedByCover(e, p) -- 5518
	local hugging = cover ~= nil -- 5519
	self.coverBlocking = hugging -- 5520
	local covered = hugging and input.cover.held -- 5521
	if covered then -- 5521
		self.coveredFlash = 0.5 -- 5523
		self:flashSet("掩体挡下", 0.5) -- 5524
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5525
		e.fireCd = FIRE_COOLDOWN -- 5530
		return -- 5531
	end -- 5531
	if self.invulnT > 0 then -- 5531
		e.fireCd = FIRE_COOLDOWN -- 5534
		return -- 5535
	end -- 5535
	self.invulnT = INVULN_HIT_TICKS -- 5537
	self.hp = self.hp - 1 -- 5538
	self:emit("actorHit", { -- 5539
		target = "player", -- 5539
		amount = 1, -- 5539
		hp = self.hp, -- 5539
		maxHp = self.maxHp, -- 5539
		enemyX = e.x -- 5539
	}) -- 5539
	self:flashSet( -- 5540
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5540
		0.7 -- 5540
	) -- 5540
	e.fireCd = FIRE_COOLDOWN -- 5541
	if self.hp <= 0 then -- 5541
		if self.room.key == "tutorial" then -- 5541
			self.hp = 1 -- 5544
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 5545
		else -- 5545
			self:gateFailed() -- 5547
		end -- 5547
	end -- 5547
end -- 5505
function Play.prototype.blockedByCover(self, enemy, p) -- 5553
	local b = self:coverAt(p) -- 5554
	if b == nil then -- 5554
		return nil -- 5556
	end -- 5556
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5558
end -- 5553
function Play.prototype.gateFailed(self) -- 5562
	local ____temp_179 -- 5563
	if self.room.story == nil then -- 5563
		____temp_179 = nil -- 5563
	else -- 5563
		____temp_179 = self.room.story.gate -- 5563
	end -- 5563
	local g = ____temp_179 -- 5563
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5564
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5565
	self.gateTick = 0 -- 5566
	self.gateSpawned = 0 -- 5567
	self.enemies = {} -- 5568
	self.gateFailCount = self.gateFailCount + 1 -- 5569
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5571
	self.player.y = 0 -- 5572
	self.player.vy = 0 -- 5573
	self.player.depth = 0 -- 5574
	self.player.depthSpeed = 0 -- 5575
	self.player.onGround = true -- 5576
	self.player.crouch = false -- 5577
	self.player.h = SOLDIER_H -- 5578
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5579
	self.partner.y = 0 -- 5580
	self.partner.vy = 0 -- 5581
	self.partner.depth = 0 -- 5582
	self.partner.depthSpeed = 0 -- 5583
	self.partner.onGround = true -- 5584
	self.cam.x = self.player.x -- 5585
	self.phase = "gate-idle" -- 5586
	self.phaseTick = 0 -- 5587
	self.coverHug = false -- 5588
	self.coverBlocking = false -- 5589
	self.coverEntity = "" -- 5590
	self.gateNeedConfirm = true -- 5591
	self.gateRestartArmed = false -- 5592
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5593
end -- 5562
function Play.prototype.finishOutsideCart(self) -- 5597
	self.redCartMemoryT = 30 -- 5598
	if self.run.story ~= nil then -- 5598
		self.run.story.segments.outside_cart = true -- 5600
		self.run.story.segments.outside_memory = true -- 5601
	end -- 5601
	self.sessionDirty = true -- 5603
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5604
end -- 5597
function Play.prototype.stepInteract(self, dt, input) -- 5607
	local p = self.player -- 5608
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5609
	local calmUsed = self.calmConsumed -- 5610
	self.calmConsumed = false -- 5611
	local calming = self.escort.state == "calming" -- 5613
	self.focusCart = false -- 5614
	if self.room.key == "outside" then -- 5614
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5616
	end -- 5616
	if not calmUsed and not calming then -- 5616
		self:stepCart(dt, input) -- 5620
	end -- 5620
	if calmUsed then -- 5620
		self:flashSet("安抚 · 敲两下", 0.8) -- 5625
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5625
		if self.knockT > 0 then -- 5625
			self.knocks = self.knocks + 1 -- 5630
		else -- 5630
			self.knocks = 1 -- 5632
		end -- 5632
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5634
		self.knockT = 1.2 -- 5635
		if self.knocks >= 2 then -- 5635
			self:flashSet("敲两下", 0.8) -- 5637
			self.knocks = 0 -- 5638
		else -- 5638
			self:flashSet("敲一下", 0.5) -- 5640
		end -- 5640
	elseif self.knockT > 0 then -- 5640
		self.knockT = self.knockT - dt -- 5643
		if self.knockT <= 0 then -- 5643
			self.knocks = 0 -- 5645
		end -- 5645
	end -- 5645
	local i = 0 -- 5650
	do -- 5650
		i = 0 -- 5651
		while i < #self.room.marks do -- 5651
			do -- 5651
				local m = self.room.marks[i + 1] -- 5652
				if m.kind ~= 0 then -- 5652
					goto __continue964 -- 5654
				end -- 5654
				local subjects = {self.partner, self.player} -- 5656
				local k = 0 -- 5657
				do -- 5657
					k = 0 -- 5658
					while k < #subjects do -- 5658
						do -- 5658
							local s = subjects[k + 1] -- 5659
							if not s.alive then -- 5659
								goto __continue967 -- 5661
							end -- 5661
							local dx = s.x - m.x -- 5663
							local dy = s.y - m.y -- 5664
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5664
								self.checkpoint = m.x -- 5666
								self.checkpointCartAxle = self.cartAxle -- 5667
								if self.isCampaign then -- 5667
									self:captureCheckpoint(m.x) -- 5670
								end -- 5670
								if self.room.cart.bodyW > 0 then -- 5670
									if self.cartDocked then -- 5670
										self:flashSet("检查点 · 车已落窝", 1) -- 5674
									else -- 5674
										self:flashSet("检查点 · 车还没到位", 1) -- 5676
									end -- 5676
								else -- 5676
									self:flashSet("检查点", 1) -- 5679
								end -- 5679
							end -- 5679
						end -- 5679
						::__continue967:: -- 5679
						k = k + 1 -- 5658
					end -- 5658
				end -- 5658
			end -- 5658
			::__continue964:: -- 5658
			i = i + 1 -- 5651
		end -- 5651
	end -- 5651
	self:checkCarryGate() -- 5685
end -- 5607
function Play.prototype.bottleAimHeld(self, input) -- 5688
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5689
end -- 5688
function Play.prototype.cancelBottleAim(self, input) -- 5693
	self.aimHold = 0 -- 5694
	self.bottleAimX = -1 -- 5695
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5696
end -- 5693
function Play.prototype.bottleOnShelf(self) -- 5699
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5700
end -- 5699
function Play.prototype.canPickUpBottle(self) -- 5703
	local bottle = self.room.bottle -- 5704
	if bottle == nil or not self:bottleOnShelf() then -- 5704
		return false -- 5705
	end -- 5705
	local dx = self.player.x - bottle.x -- 5706
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5707
	local dz = self.player.depth -- 5708
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5709
end -- 5703
function Play.prototype.stepVillage(self, dt, input) -- 5713
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 5713
		return -- 5715
	end -- 5715
	local p = self.player -- 5717
	local scav = self.room.scavenger -- 5718
	if input.interact.pressed and self:canPickUpBottle() then -- 5718
		self.hasBottle = true -- 5722
		self:flashSet("拾起瓶子", 0.8) -- 5723
	end -- 5723
	if self.hasBottle then -- 5723
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5728
		local rawAimHeld = self:bottleAimHeld(input) -- 5729
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5730
		if input.bottleCanceled then -- 5730
			self:cancelBottleAim(input) -- 5732
		elseif self.bottleAimCancelLatch then -- 5732
			self.bottleAimCancelLatch = rawAimHeld -- 5734
		elseif rawAimHeld then -- 5734
			self.aimHold = self.aimHold + dt -- 5736
			if self.aimHold > 1.2 then -- 5736
				self.aimHold = 1.2 -- 5738
			end -- 5738
			local cached = self:bottleEnd() -- 5742
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5742
				local bx = self.room.basinX -- 5745
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5746
				if dBasin <= 38 then -- 5746
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5748
				end -- 5748
			end -- 5748
			self.bottleAimX = cached.x -- 5751
			self.bottleAimY = cached.y -- 5752
			self.bottleAimDepth = cached.depth -- 5753
			self.bottleAimHitBasin = cached.hitBasin -- 5754
		else -- 5754
			if rawAimReleased then -- 5754
				if self.aimHold < 0.12 then -- 5754
					self:flashSet( -- 5758
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5759
						0.9 -- 5762
					) -- 5762
				else -- 5762
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5765
					self:throwBottle(____end) -- 5768
				end -- 5768
			end -- 5768
			self:cancelBottleAim() -- 5771
		end -- 5771
	else -- 5771
		self.aimHold = 0 -- 5774
		self.bottleAimX = -1 -- 5775
		self.bottleAimCancelLatch = false -- 5776
	end -- 5776
	local fly = self.bottleFly -- 5781
	if fly ~= nil then -- 5781
		fly.t = fly.t + dt -- 5783
		fly.x = fly.x0 + fly.vx * fly.t -- 5784
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5785
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5786
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5786
			self:landBottle(fly) -- 5788
		end -- 5788
	end -- 5788
	if self.bottleLandT > 0 then -- 5788
		self.bottleLandT = self.bottleLandT - dt -- 5792
	end -- 5792
	if scav ~= nil then -- 5792
		self:stepScav(dt, scav) -- 5796
	end -- 5796
	local line = self.room.passLine -- 5799
	if line ~= nil and not self.passed and p.x >= line then -- 5799
		self.passed = true -- 5801
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5802
	end -- 5802
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5805
	if underTable then -- 5805
		self.footHintT = self.footHintT - 1 -- 5807
		if self.footHintT <= 0 then -- 5807
			self.footHintT = 90 -- 5809
			local sdx = self.scavX - p.x -- 5810
			local sdz = self.scavDepth - p.depth -- 5811
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5812
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5813
			local heard = self.scavState == "chase" or near and not walkingAway -- 5814
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5815
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5816
		end -- 5816
	else -- 5816
		self.footHintT = 0 -- 5819
	end -- 5819
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5819
		self.ditchHinted = true -- 5823
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5824
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5825
	end -- 5825
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5828
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5828
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5831
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5832
	end -- 5832
end -- 5713
function Play.prototype.bottleEnd(self) -- 5837
	if self.bottleMapper ~= nil then -- 5837
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5839
		hit.x = math.max( -- 5840
			self.room.minX + 12, -- 5840
			math.min(self.room.maxX - 12, hit.x) -- 5840
		) -- 5840
		return hit -- 5841
	end -- 5841
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5843
	local clampedX = math.max( -- 5846
		self.room.minX + 12, -- 5846
		math.min(self.room.maxX - 12, aim.x) -- 5846
	) -- 5846
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5847
	return {x = clampedX, y = g, depth = 0} -- 5848
end -- 5837
function Play.prototype.throwBottle(self, ____end) -- 5852
	local tx = ____end.x -- 5853
	local ty = ____end.y -- 5854
	local p = self.player -- 5855
	local dir = tx >= p.x and 1 or -1 -- 5857
	p.facing = dir -- 5858
	local x0 = p.x + dir * 10 -- 5859
	local y0 = p.y + p.h * 0.7 -- 5860
	self.bottleTargetX = tx -- 5861
	self.bottleTargetY = ty -- 5862
	self.bottleSurfaceY = ty -- 5863
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5864
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5865
	self.bottleFly = { -- 5866
		x = x0, -- 5866
		y = y0, -- 5866
		x0 = x0, -- 5866
		y0 = y0, -- 5866
		vx = vx, -- 5866
		vy = vy, -- 5866
		t = 0, -- 5866
		startDepth = p.depth, -- 5866
		target = ____end -- 5866
	} -- 5866
	self.hasBottle = false -- 5867
	self:flashSet("投出", 0.4) -- 5868
	self:emit( -- 5869
		"bottleThrown", -- 5869
		{ -- 5869
			fromX = x0, -- 5870
			fromY = y0, -- 5871
			targetX = tx, -- 5872
			targetY = ty, -- 5873
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5874
		} -- 5874
	) -- 5874
end -- 5852
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5879
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5879
		return "soft" -- 5881
	end -- 5881
	local ____hitBasin_180 = hitBasin -- 5883
	if ____hitBasin_180 == nil then -- 5883
		____hitBasin_180 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5883
	end -- 5883
	if ____hitBasin_180 then -- 5883
		return "iron" -- 5884
	end -- 5884
	return "brick" -- 5886
end -- 5879
function Play.prototype.landBottle(self, fly) -- 5890
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5891
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5892
	local s = self.room.scavenger -- 5893
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5894
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5895
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5896
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5897
	self.bottleFly = nil -- 5898
	self.bottleTargetX = -1 -- 5899
	self.bottleTargetY = 0 -- 5900
	self.bottleSurfaceY = -1 -- 5901
	self.bottleLandX = x -- 5902
	self.bottleLandY = y -- 5903
	self.bottleLandDepth = fly.target.depth -- 5904
	self.bottleLandSurface = surface -- 5905
	self.bottleLandT = 0.9 -- 5906
	self:emit("bottleLanded", { -- 5907
		x = x, -- 5908
		y = y, -- 5909
		surface = surface, -- 5910
		heard = heard, -- 5911
		resonance = surface == "iron", -- 5912
		stallTicks = heard and stallTicks or 0, -- 5913
		scavState = self.scavState -- 5914
	}) -- 5914
	self:hearBottle(x, surface, fly.target.depth) -- 5916
end -- 5890
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5920
	if surface == nil then -- 5920
		surface = "brick" -- 5920
	end -- 5920
	if landDepth == nil then -- 5920
		landDepth = SCAVENGER_DEPTH -- 5920
	end -- 5920
	local s = self.room.scavenger -- 5921
	if s == nil then -- 5921
		return -- 5923
	end -- 5923
	if surface == "soft" then -- 5923
		self:flashSet("落在软土 · 没出声", 0.8) -- 5926
		return -- 5927
	end -- 5927
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5929
	if math.abs(x - self.scavX) > effRange then -- 5929
		self:flashSet("落地 · 他没听见", 0.6) -- 5931
		return -- 5932
	end -- 5932
	self.scavChase = false -- 5935
	self.scavSee = 0 -- 5936
	self.scavState = "turn" -- 5937
	self.scavT = s.hearTicks -- 5938
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5939
	local road = self.room.depth -- 5941
	local minD = road ~= nil and road.min + 12 or -40 -- 5942
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5943
	self.scavTargetDepth = surface == "iron" and math.max( -- 5944
		minD, -- 5945
		math.min(maxD, 14) -- 5945
	) or math.max( -- 5945
		minD, -- 5946
		math.min(maxD, landDepth) -- 5946
	) -- 5946
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5947
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5948
end -- 5920
function Play.prototype.stepScav(self, dt, s) -- 5952
	if self.scavState == "chase" then -- 5952
		return -- 5955
	end -- 5955
	if self.scavState == "turn" then -- 5955
		self.scavT = self.scavT - 1 -- 5958
		if self.scavT <= 0 then -- 5958
			self.scavState = "walk" -- 5960
		end -- 5960
		return -- 5962
	end -- 5962
	if self.scavState == "walk" then -- 5962
		local moved = self:moveNpcOnPlane( -- 5965
			self.scavX, -- 5965
			self.scavDepth, -- 5965
			self.scavTargetX, -- 5965
			self.scavTargetDepth, -- 5965
			s.approachSpeed, -- 5965
			dt, -- 5965
			14, -- 5965
			9, -- 5965
			s.h -- 5965
		) -- 5965
		self.scavX = moved.x -- 5966
		self.scavDepth = moved.depth -- 5967
		if moved.arrived then -- 5967
			self.scavState = "stall" -- 5969
			self.scavT = s.stallTicks + self.scavStallBonus -- 5970
			self.scavStallBonus = 0 -- 5971
			return -- 5972
		end -- 5972
		return -- 5974
	end -- 5974
	if self.scavState == "stall" then -- 5974
		self.scavT = self.scavT - 1 -- 5977
		if self.scavT <= 0 then -- 5977
			self.scavState = "back" -- 5979
		end -- 5979
		return -- 5981
	end -- 5981
	if self.scavState == "back" then -- 5981
		local homeX = math.max( -- 5984
			s.x0, -- 5984
			math.min(s.x1, self.scavX) -- 5984
		) -- 5984
		local moved = self:moveNpcOnPlane( -- 5985
			self.scavX, -- 5985
			self.scavDepth, -- 5985
			homeX, -- 5985
			SCAVENGER_DEPTH, -- 5985
			s.approachSpeed, -- 5985
			dt, -- 5985
			14, -- 5985
			9, -- 5985
			s.h -- 5985
		) -- 5985
		self.scavX = moved.x -- 5986
		self.scavDepth = moved.depth -- 5987
		if moved.arrived then -- 5987
			self.scavDepth = SCAVENGER_DEPTH -- 5989
			self.scavState = "patrol" -- 5990
			return -- 5991
		end -- 5991
		return -- 5993
	end -- 5993
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5995
	if self.scavX >= s.x1 then -- 5995
		self.scavX = s.x1 -- 5997
		self.scavDir = -1 -- 5998
	elseif self.scavX <= s.x0 then -- 5998
		self.scavX = s.x0 -- 6000
		self.scavDir = 1 -- 6001
	end -- 6001
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 6003
	if math.abs(depthBack) > 0.5 then -- 6003
		local maxD = s.patrolSpeed * 0.6 * dt -- 6005
		self.scavDepth = self.scavDepth + math.max( -- 6006
			-maxD, -- 6006
			math.min(maxD, depthBack) -- 6006
		) -- 6006
	end -- 6006
end -- 5952
function Play.prototype.stepCart(self, dt, input) -- 6014
	local p = self.player -- 6015
	local c = self.room.cart -- 6016
	if self.gripping then -- 6016
		if not input.interact.held then -- 6016
			self.gripping = false -- 6020
			self:flashSet("松开车把", 0.4) -- 6021
			return -- 6022
		end -- 6022
	else -- 6022
		if not input.interact.pressed then -- 6022
			return -- 6026
		end -- 6026
		if not self:cartHandleInReach(p) then -- 6026
			return -- 6029
		end -- 6029
		local track = c.depth or 0 -- 6031
		if self:limitDepth(p, track) ~= track then -- 6031
			return -- 6033
		end -- 6033
		p.depth = track -- 6035
		p.depthSpeed = 0 -- 6036
		self.gripping = true -- 6037
		self:flashSet("握住车把", 0.4) -- 6038
		return -- 6039
	end -- 6039
	if self.cartDocked then -- 6039
		return -- 6043
	end -- 6043
	local dir = input.moveX -- 6045
	if dir == 0 then -- 6045
		return -- 6047
	end -- 6047
	local lo = math.min(c.startX, c.endX) -- 6049
	local hi = math.max(c.startX, c.endX) -- 6050
	local next = self.cartAxle + dir * CART_SPEED * dt -- 6051
	if next < lo then -- 6051
		next = lo -- 6053
	end -- 6053
	if next > hi then -- 6053
		next = hi -- 6056
	end -- 6056
	local delta = next - self.cartAxle -- 6058
	if delta == 0 then -- 6058
		return -- 6060
	end -- 6060
	self.cartAxle = next -- 6062
	p.x = p.x + delta -- 6063
	p.facing = dir > 0 and 1 or -1 -- 6064
	self:slideX(p, 0) -- 6065
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 6065
		self.gripping = false -- 6067
		self:flashSet("跟不上了，脱手", 0.6) -- 6068
		return -- 6069
	end -- 6069
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 6069
		self.cartDocked = true -- 6072
		self.gripping = false -- 6073
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 6074
		self:flashSet("车轮落窝", 1.2) -- 6075
		if self.room.key == "outside" then -- 6075
			self:finishOutsideCart() -- 6077
		end -- 6077
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 6077
		self:flashSet("车轮回到起点", 0.5) -- 6080
	end -- 6080
end -- 6014
function Play.prototype.requestRoom(self, key, reason) -- 6088
	if self.wantRoom ~= "" then -- 6088
		return -- 6092
	end -- 6092
	self.wantRoom = key -- 6094
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 6095
end -- 6088
function Play.prototype.checkCarryGate(self) -- 6102
	if self.room.key == "checkpoint" then -- 6102
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 6102
			self.carryCartAxle = self.cartAxle -- 6105
			self.carryCartDocked = self.cartDocked -- 6106
			self:requestRoom("gate", "检查站出口") -- 6107
			self:flashSet("出检查站 · 城门", 1.2) -- 6108
		end -- 6108
		return -- 6110
	end -- 6110
	if self.room.key == "outside" then -- 6110
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 6110
			self.checkpoint = 380 -- 6115
			self.checkpointCartAxle = self.cartAxle -- 6116
			self:flashSet("检查点 · 车已落窝", 1) -- 6117
		end -- 6117
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 6117
			self.carryCartAxle = self.cartAxle -- 6122
			self.carryCartDocked = self.cartDocked -- 6123
			self:requestRoom("village", "墙根走完") -- 6124
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6125
		end -- 6125
	end -- 6125
end -- 6102
function Play.prototype.aimAt(self, wx, wy) -- 6132
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6133
	self.aimX = s.x -- 6134
	self.aimY = s.y -- 6135
end -- 6132
function Play.prototype.shoot(self, a) -- 6138
	if self.isCampaign and self.reloadT > 0 then -- 6138
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6140
		return -- 6141
	end -- 6141
	local ox = a.x + a.facing * 8 -- 6143
	local muzzleY = a.y + a.h * 0.72 -- 6144
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6145
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6147
	local dx = aim.x - ox -- 6150
	local dy = aim.y - oy -- 6151
	local len = math.sqrt(dx * dx + dy * dy) -- 6152
	if len < 0.001 then -- 6152
		dx = a.facing -- 6154
		dy = 0 -- 6155
	else -- 6155
		dx = dx / len -- 6157
		dy = dy / len -- 6158
	end -- 6158
	if dx ~= 0 then -- 6158
		a.facing = dx > 0 and 1 or -1 -- 6161
	end -- 6161
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6164
	local hitEnemy = self:raycastEnemies(ray) -- 6165
	local tEnemy = hitEnemy.t -- 6166
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6167
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6168
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6169
	local tWall = solid.t -- 6170
	local rawEffect = self:consumeReloadEffect() -- 6172
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6173
	local reloadEffect = rawEffect -- 6174
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6176
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6177
	self.trace = { -- 6179
		x0 = ox, -- 6179
		y0 = oy, -- 6179
		x1 = ox + dx * t, -- 6179
		y1 = oy + dy * t, -- 6179
		hit = hit -- 6179
	} -- 6179
	self.traceT = 0.12 -- 6180
	self:applyFireDanger(ox) -- 6181
	local killed = false -- 6182
	if hit then -- 6182
		local i = hitEnemy.index -- 6184
		local e = self.enemies[i + 1] -- 6185
		local impactY = oy + dy * tEnemy -- 6186
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6187
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6188
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6188
			local pushRank = self:talentRank("push_force") -- 6190
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6191
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6192
			e.hitT = 0.3 -- 6193
			if reloadEffect == "push" then -- 6193
				local kb = 46 + 24 * pushRank -- 6195
				e.x = math.max( -- 6196
					self.room.minX + 20, -- 6196
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6196
				) -- 6196
				if pushRank > 0 then -- 6196
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6198
				end -- 6198
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6200
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6201
			else -- 6201
				self:flashSet( -- 6203
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6203
					0.8 -- 6203
				) -- 6203
			end -- 6203
			self:emit("shotResolved", { -- 6205
				hit = true, -- 6206
				enemyIndex = i, -- 6206
				enemyX = e.x, -- 6206
				aimX = aim.x, -- 6206
				aimY = aim.y, -- 6206
				impactX = ox + dx * t, -- 6207
				impactY = oy + dy * t, -- 6207
				shield = true -- 6207
			}) -- 6207
			self:beginReload() -- 6209
			return -- 6210
		end -- 6210
		e.alive = false -- 6212
		e.hitT = 0.4 -- 6213
		killed = true -- 6214
		self:flashSet("命中", 0.6) -- 6215
		self:dropFor(e) -- 6216
		local lpRank = self:talentRank("lantern_pierce") -- 6217
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6217
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6219
			self:blindNearby(e, blindRadius, i) -- 6220
		end -- 6220
		if reloadEffect == "push" then -- 6220
			local pushRank = self:talentRank("push_force") -- 6223
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6224
			if pushRank > 0 then -- 6224
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6226
			end -- 6226
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6228
		elseif reloadEffect == "echo" then -- 6228
			local echoRank = self:talentRank("echo_wide") -- 6230
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6231
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6232
		elseif reloadEffect == "light" then -- 6232
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6234
		end -- 6234
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6234
		self:damageProp(solid.box, 1) -- 6237
	else -- 6237
		self:flashSet("打空", 0.35) -- 6239
	end -- 6239
	if self.isCampaign then -- 6239
		self:beginReload() -- 6242
	end -- 6242
	self:emit("shotResolved", { -- 6244
		hit = hit, -- 6245
		enemyIndex = hit and hitEnemy.index or -1, -- 6246
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6247
		aimX = aim.x, -- 6248
		aimY = aim.y, -- 6249
		impactX = ox + dx * t, -- 6250
		impactY = oy + dy * t -- 6251
	}) -- 6251
end -- 6138
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6256
	local i = 0 -- 6257
	do -- 6257
		i = 0 -- 6258
		while i < #self.enemies do -- 6258
			do -- 6258
				if i == skipIndex then -- 6258
					goto __continue1074 -- 6260
				end -- 6260
				local e = self.enemies[i + 1] -- 6262
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6262
					goto __continue1074 -- 6264
				end -- 6264
				e.warnT = 0 -- 6266
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6267
				local pushDir = e.x >= center.x and 1 or -1 -- 6268
				e.x = math.max( -- 6269
					self.room.minX + 20, -- 6269
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6269
				) -- 6269
			end -- 6269
			::__continue1074:: -- 6269
			i = i + 1 -- 6258
		end -- 6258
	end -- 6258
end -- 6256
function Play.prototype.applyFireDanger(self, shotX) -- 6274
	local ____temp_186 = self.isCampaign and self.run.joined -- 6275
	if ____temp_186 then -- 6275
		local ____opt_181 = self.room.campaign -- 6275
		local ____temp_185 = (____opt_181 and ____opt_181.chapter) == "S" -- 6276
		if not ____temp_185 then -- 6276
			local ____opt_183 = self.room.campaign -- 6276
			____temp_185 = (____opt_183 and ____opt_183.chapter) == "C" -- 6276
		end -- 6276
		____temp_186 = ____temp_185 -- 6275
	end -- 6275
	local isStorySc = ____temp_186 -- 6275
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6275
		return -- 6278
	end -- 6278
	local dangerX = shotX -- 6280
	local best = -1 -- 6281
	local bestD = 1000000000 -- 6282
	local i = 0 -- 6283
	do -- 6283
		i = 0 -- 6284
		while i < #self.enemies do -- 6284
			do -- 6284
				local e = self.enemies[i + 1] -- 6285
				if not e.alive then -- 6285
					goto __continue1080 -- 6287
				end -- 6287
				local d = math.abs(e.x - self.partner.x) -- 6289
				if d < bestD then -- 6289
					bestD = d -- 6291
					best = i -- 6292
				end -- 6292
			end -- 6292
			::__continue1080:: -- 6292
			i = i + 1 -- 6284
		end -- 6284
	end -- 6284
	if best >= 0 then -- 6284
		dangerX = self.enemies[best + 1].x -- 6296
	end -- 6296
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6296
		return -- 6300
	end -- 6300
	local exposed = self:childExposed(dangerX) -- 6302
	local before = self.escort.fear -- 6303
	local dangerId = self.nextDangerId -- 6304
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6305
	self.nextDangerId = self.nextDangerId + 1 -- 6306
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6307
	if after > before then -- 6307
		self:flashSet( -- 6309
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6309
			1 -- 6309
		) -- 6309
	elseif not exposed then -- 6309
		self:flashSet("枪声没够到她", 0.5) -- 6311
	end -- 6311
end -- 6274
function Play.prototype.childExposed(self, dangerX) -- 6316
	local c = self.partner -- 6317
	if not c.alive then -- 6317
		return false -- 6319
	end -- 6319
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6319
		self.boxes, -- 6322
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6322
	) then -- 6322
		return false -- 6323
	end -- 6323
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6323
		return false -- 6326
	end -- 6326
	local toDanger = dangerX - c.x -- 6328
	local toPlayer = self.player.x - c.x -- 6329
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6329
		return false -- 6332
	end -- 6332
	return true -- 6334
end -- 6316
function Play.prototype.raycastEnemies(self, ray) -- 6338
	local best = -1 -- 6339
	local bestI = -1 -- 6340
	do -- 6340
		local i = 0 -- 6341
		while i < #self.enemies do -- 6341
			do -- 6341
				local e = self.enemies[i + 1] -- 6342
				if not e.alive then -- 6342
					goto __continue1095 -- 6344
				end -- 6344
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6346
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6347
				if t >= 0 and (best < 0 or t < best) then -- 6347
					best = t -- 6349
					bestI = i -- 6350
				end -- 6350
			end -- 6350
			::__continue1095:: -- 6350
			i = i + 1 -- 6341
		end -- 6341
	end -- 6341
	return {t = best, index = bestI} -- 6353
end -- 6338
function Play.prototype.raycastWorld(self, ray) -- 6356
	return self:raycastSolid(ray).t -- 6357
end -- 6356
function Play.prototype.raycastSolid(self, ray) -- 6361
	local best = -1 -- 6362
	local bestBox = nil -- 6363
	for ____, box in ipairs(self.boxes) do -- 6364
		do -- 6364
			if box.broken == true or box.hidden == true then -- 6364
				goto __continue1100 -- 6366
			end -- 6366
			local t = hitBox(ray, box) -- 6371
			if t > 2 and (best < 0 or t < best) then -- 6371
				best = t -- 6374
				bestBox = box -- 6375
			end -- 6375
		end -- 6375
		::__continue1100:: -- 6375
	end -- 6375
	if ray.dy < 0 then -- 6375
		local t = -ray.y / ray.dy -- 6379
		if t >= 0 and (best < 0 or t < best) then -- 6379
			best = t -- 6381
			bestBox = nil -- 6382
		end -- 6382
	end -- 6382
	return {t = best, box = bestBox} -- 6385
end -- 6361
function Play.prototype.dropFor(self, e) -- 6389
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 6389
		return -- 6391
	end -- 6391
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6391
		return -- 6394
	end -- 6394
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6396
	local ____self_pickups_187 = self.pickups -- 6396
	____self_pickups_187[#____self_pickups_187 + 1] = { -- 6397
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6398
		kind = e.drop, -- 6398
		x = e.x, -- 6398
		y = e.y, -- 6398
		depth = e.depth, -- 6399
		label = label .. " ×1" -- 6399
	} -- 6399
	self:log("掉落 " .. label) -- 6401
end -- 6389
function Play.prototype.damageProp(self, b, amount) -- 6405
	if b.breakable == nil or b.broken == true then -- 6405
		return -- 6407
	end -- 6407
	local ____b_breakable_188, ____hp_189 = b.breakable, "hp" -- 6407
	____b_breakable_188[____hp_189] = ____b_breakable_188[____hp_189] - amount -- 6409
	if b.breakable.hp > 0 then -- 6409
		if b.id ~= nil then -- 6409
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6412
			state.hp = b.breakable.hp -- 6413
			self.run.props[b.id] = state -- 6414
		end -- 6414
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6416
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6417
		return -- 6418
	end -- 6418
	b.broken = true -- 6420
	for ____, other in ipairs(self.boxes) do -- 6421
		if other.id ~= nil and other.id == b.id then -- 6421
			other.broken = true -- 6423
		end -- 6423
	end -- 6423
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6426
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6427
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6428
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6429
end -- 6405
function Play.prototype.slideDepth(self, a, distance) -- 6433
	a.depth = self:limitDepth(a, a.depth + distance) -- 6434
end -- 6433
function Play.prototype.limitDepth(self, a, target) -- 6437
	local road = self.room.depth -- 6438
	if road == nil or target == a.depth then -- 6438
		return a.depth -- 6440
	end -- 6440
	local next = math.max( -- 6442
		road.min, -- 6442
		math.min(road.max, target) -- 6442
	) -- 6442
	local half = a.w / 2 -- 6443
	for ____, b in ipairs(self.boxes) do -- 6444
		do -- 6444
			local footprint = b.depth -- 6445
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6445
				goto __continue1119 -- 6450
			end -- 6450
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6452
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6453
			if a.depth <= front and next > front then -- 6453
				next = front -- 6455
			elseif a.depth >= back and next < back then -- 6455
				next = back -- 6457
			end -- 6457
		end -- 6457
		::__continue1119:: -- 6457
	end -- 6457
	return next -- 6460
end -- 6437
function Play.prototype.cartLatchBounds(self) -- 6464
	if self.room.key ~= "outside" or self.cartDocked then -- 6464
		return nil -- 6465
	end -- 6465
	local arch = self.room.arch -- 6466
	local halfWidth = self.room.cart.bodyW / 2 -- 6467
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6468
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6469
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6470
end -- 6464
function Play.prototype.slideX(self, a, dx) -- 6474
	local nx = a.x + dx -- 6475
	local half = a.w / 2 -- 6476
	local room = self.room -- 6477
	nx = math.max( -- 6478
		room.minX + half, -- 6478
		math.min(room.maxX - half, nx) -- 6478
	) -- 6478
	local i = 0 -- 6479
	do -- 6479
		i = 0 -- 6480
		while i < #self.boxes do -- 6480
			do -- 6480
				local b = self.boxes[i + 1] -- 6481
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6481
					goto __continue1128 -- 6483
				end -- 6483
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6483
					goto __continue1128 -- 6486
				end -- 6486
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6486
					goto __continue1128 -- 6489
				end -- 6489
				if nx + half > b.x0 and nx - half < b.x1 then -- 6489
					if a.x <= b.x0 then -- 6489
						nx = b.x0 - half -- 6493
					elseif a.x >= b.x1 then -- 6493
						nx = b.x1 + half -- 6495
					else -- 6495
						local canEscapeLeft = b.x0 - half >= room.minX -- 6497
						local canEscapeRight = b.x1 + half <= room.maxX -- 6498
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 6499
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6500
						if not movingOut then -- 6500
							nx = a.x -- 6502
						end -- 6502
					end -- 6502
				end -- 6502
			end -- 6502
			::__continue1128:: -- 6502
			i = i + 1 -- 6480
		end -- 6480
	end -- 6480
	local latch = self:cartLatchBounds() -- 6507
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6507
		if a.x <= latch.x then -- 6507
			nx = latch.x - half -- 6512
		elseif a.x >= latch.x + latch.width then -- 6512
			nx = latch.x + latch.width + half -- 6514
		else -- 6514
			local canEscapeLeft = latch.x - half >= room.minX -- 6516
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 6517
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 6518
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6519
			if not movingOut then -- 6519
				nx = a.x -- 6521
			end -- 6521
		end -- 6521
	end -- 6521
	a.x = nx -- 6525
end -- 6474
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6529
	local gMul = 1 -- 6530
	if usePlayerFeel == true then -- 6530
		if self.jumpCutActive and a.vy > 80 then -- 6530
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6534
		end -- 6534
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6534
			gMul = 0.8 -- 6537
		elseif not a.onGround and a.vy < -55 then -- 6537
			gMul = 1.24 -- 6539
		end -- 6539
	end -- 6539
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6542
	if a.vy < -900 then -- 6542
		a.vy = -900 -- 6544
	end -- 6544
	local ny = a.y + a.vy * dt -- 6546
	local half = a.w / 2 -- 6547
	if a.vy <= 0 then -- 6547
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6550
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6551
		local ground = self:groundAt( -- 6552
			a.x, -- 6552
			a.y + 0.5 + reach, -- 6552
			half, -- 6552
			a.depth, -- 6552
			crouchRise -- 6552
		) -- 6552
		if ny <= ground then -- 6552
			ny = ground -- 6554
			a.vy = 0 -- 6555
			a.onGround = true -- 6556
		else -- 6556
			a.onGround = false -- 6558
		end -- 6558
	else -- 6558
		a.onGround = false -- 6561
		local i = 0 -- 6562
		do -- 6562
			i = 0 -- 6563
			while i < #self.boxes do -- 6563
				do -- 6563
					local b = self.boxes[i + 1] -- 6564
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6564
						goto __continue1153 -- 6566
					end -- 6566
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6566
						goto __continue1153 -- 6569
					end -- 6569
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6569
						goto __continue1153 -- 6572
					end -- 6572
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6572
						ny = b.y0 - a.h -- 6575
						a.vy = 0 -- 6576
					end -- 6576
				end -- 6576
				::__continue1153:: -- 6576
				i = i + 1 -- 6563
			end -- 6563
		end -- 6563
	end -- 6563
	a.y = ny -- 6580
end -- 6529
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6584
	if depth == nil then -- 6584
		depth = 0 -- 6584
	end -- 6584
	if crouchRise == nil then -- 6584
		crouchRise = 0 -- 6584
	end -- 6584
	local g = -9999 -- 6585
	local i = 0 -- 6586
	do -- 6586
		i = 0 -- 6587
		while i < #self.floors do -- 6587
			local f = self.floors[i + 1] -- 6588
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6588
				g = f.y1 -- 6591
			end -- 6591
			i = i + 1 -- 6587
		end -- 6587
	end -- 6587
	do -- 6587
		i = 0 -- 6594
		while i < #self.boxes do -- 6594
			do -- 6594
				local b = self.boxes[i + 1] -- 6595
				if b.broken == true or b.hidden == true or b.soft == true then -- 6595
					goto __continue1163 -- 6597
				end -- 6597
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6599
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6599
					g = b.y1 -- 6602
				end -- 6602
			end -- 6602
			::__continue1163:: -- 6602
			i = i + 1 -- 6594
		end -- 6594
	end -- 6594
	return g -- 6605
end -- 6584
function Play.prototype.updateCamera(self, dt) -- 6608
	local p = self.player -- 6609
	local tx = p.x + p.facing * 30 -- 6610
	local ty = p.y + CAM_LOOK_UP -- 6611
	local k = math.min(1, CAM_FOLLOW * dt) -- 6612
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6613
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6614
end -- 6608
function Play.prototype.clampCamera(self, w, h) -- 6618
	local room = self.room -- 6619
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6620
	local spanX = room.maxX - room.minX -- 6621
	if spanX <= halfW * 2 then -- 6621
		self.cam.x = (room.minX + room.maxX) / 2 -- 6623
	else -- 6623
		self.cam.x = math.max( -- 6625
			room.minX + halfW, -- 6625
			math.min(room.maxX - halfW, self.cam.x) -- 6625
		) -- 6625
	end -- 6625
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6628
	local spanY = room.height -- 6629
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6630
	if spanY <= halfH * 2 then -- 6630
		self.cam.y = camY -- 6632
	else -- 6632
		self.cam.y = math.max( -- 6634
			camY, -- 6634
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6634
		) -- 6634
	end -- 6634
end -- 6618
function Play.prototype.flashSet(self, text, t) -- 6638
	self.flash = text -- 6639
	self.flashT = t -- 6640
end -- 6638
function Play.prototype.statusText(self) -- 6644
	local p = self.player -- 6645
	local parts = {} -- 6646
	local who = self.childMode and "小满" or "周戍" -- 6647
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6648
	if self.room.key == "prologue" then -- 6648
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6651
		if self.phase == "prologue-wake" then -- 6651
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6653
		elseif self.phase == "prologue-shadow" then -- 6653
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6655
		elseif self.phase == "prologue-escape" then -- 6655
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6657
		elseif self.phase == "prologue-hide" then -- 6657
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6659
		elseif self.phase == "prologue-wait" then -- 6659
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6661
		elseif self.phase == "prologue-give" then -- 6661
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6663
		else -- 6663
			parts[#parts + 1] = "跟随" -- 6665
		end -- 6665
		if self.paused then -- 6665
			parts[#parts + 1] = "已暂停" -- 6668
		end -- 6668
		return table.concat(parts, " · ") -- 6670
	end -- 6670
	if self.room.key == "street" then -- 6670
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6673
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6674
		if self.paused then -- 6674
			parts[#parts + 1] = "已暂停" -- 6676
		end -- 6676
		return table.concat(parts, " · ") -- 6678
	end -- 6678
	if self.room.key == "gate" then -- 6678
		local ____temp_190 -- 6681
		if self.room.story == nil then -- 6681
			____temp_190 = nil -- 6681
		else -- 6681
			____temp_190 = self.room.story.gate -- 6681
		end -- 6681
		local g = ____temp_190 -- 6681
		if g ~= nil then -- 6681
			parts[#parts + 1] = self:gateLabel() -- 6683
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6684
				0, -- 6685
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6685
			))) .. " 秒" -- 6685
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6686
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6687
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6688
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6689
			if self.gateFailCount > 0 then -- 6689
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6691
			end -- 6691
			if self.flash ~= "" then -- 6691
				parts[#parts + 1] = self.flash -- 6694
			end -- 6694
		end -- 6694
		if self.paused then -- 6694
			parts[#parts + 1] = "已暂停" -- 6698
		end -- 6698
		return table.concat(parts, " · ") -- 6700
	end -- 6700
	if self.room.key == "forest" then -- 6700
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6703
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6704
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6705
		if self.caughtT > 0 then -- 6705
			parts[#parts + 1] = "复位中" -- 6707
		end -- 6707
		if self.paused then -- 6707
			parts[#parts + 1] = "已暂停" -- 6710
		end -- 6710
		return table.concat(parts, " · ") -- 6712
	end -- 6712
	if self.room.key == "tower" then -- 6712
		if self.phase == "tower-wait" then -- 6712
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6716
		elseif self.phase == "tower-knock" then -- 6716
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6718
		elseif self.phase == "tower-enter" then -- 6718
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6720
		elseif self.phase == "tower-desk" then -- 6720
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6722
		elseif self.phase == "tower-given" then -- 6722
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6724
		else -- 6724
			parts[#parts + 1] = "片尾" -- 6726
		end -- 6726
		if self.paused then -- 6726
			parts[#parts + 1] = "已暂停" -- 6729
		end -- 6729
		return table.concat(parts, " · ") -- 6731
	end -- 6731
	if self.room.key == "village" then -- 6731
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6734
		if self.hasBottle then -- 6734
			parts[#parts + 1] = "有瓶" -- 6736
		elseif self.bottleFly ~= nil then -- 6736
			parts[#parts + 1] = "瓶在飞" -- 6738
		else -- 6738
			parts[#parts + 1] = "空手" -- 6740
		end -- 6740
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6742
		if self.scavChase then -- 6742
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6744
		end -- 6744
		if self.passed then -- 6744
			parts[#parts + 1] = "已过通行线" -- 6747
		end -- 6747
		if self.paused then -- 6747
			parts[#parts + 1] = "已暂停" -- 6750
		end -- 6750
		return table.concat(parts, " · ") -- 6752
	end -- 6752
	local isChild = self.childMode -- 6755
	if isChild then -- 6755
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6757
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6758
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6759
	else -- 6759
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6761
		if p.rollT > 0 then -- 6761
			parts[#parts + 1] = "翻滚中" -- 6763
		end -- 6763
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6765
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6766
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6767
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6768
	end -- 6768
	if self.checkpoint >= 0 then -- 6768
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6771
	end -- 6771
	if self.paused then -- 6771
		parts[#parts + 1] = "已暂停" -- 6774
	end -- 6774
	return table.concat(parts, " · ") -- 6776
end -- 6644
function Play.prototype.aliveEnemies(self) -- 6780
	local n = 0 -- 6781
	local i = 0 -- 6782
	do -- 6782
		i = 0 -- 6783
		while i < #self.enemies do -- 6783
			if self.enemies[i + 1].alive then -- 6783
				n = n + 1 -- 6785
			end -- 6785
			i = i + 1 -- 6783
		end -- 6783
	end -- 6783
	return n -- 6788
end -- 6780
function Play.prototype.threatened(self) -- 6793
	do -- 6793
		local i = 0 -- 6794
		while i < #self.enemies do -- 6794
			local e = self.enemies[i + 1] -- 6795
			if e.alive and e.warnT > 0 then -- 6795
				return true -- 6797
			end -- 6797
			i = i + 1 -- 6794
		end -- 6794
	end -- 6794
	return false -- 6800
end -- 6793
function Play.prototype.gateSecondsLeft(self) -- 6803
	local ____temp_191 -- 6804
	if self.room.story == nil then -- 6804
		____temp_191 = nil -- 6804
	else -- 6804
		____temp_191 = self.room.story.gate -- 6804
	end -- 6804
	local g = ____temp_191 -- 6804
	if g == nil then -- 6804
		return 0 -- 6806
	end -- 6806
	return math.max( -- 6808
		0, -- 6808
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6808
	) -- 6808
end -- 6803
function Play.prototype.gateLabel(self) -- 6811
	if self.phase == "gate-idle" then -- 6811
		return "待就位" -- 6813
	end -- 6813
	if self.phase == "gate-hold" then -- 6813
		return "守点中" -- 6816
	end -- 6816
	if self.phase == "gate-send" then -- 6816
		return "送别" -- 6819
	end -- 6819
	if self.phase == "gate-farewell" then -- 6819
		return "嘱咐 " .. tostring(self.phaseTick) -- 6822
	end -- 6822
	if self.phase == "gate-count" then -- 6822
		return "数数 " .. tostring(self.countTick) -- 6825
	end -- 6825
	return "她走" -- 6827
end -- 6811
function Play.prototype.dogLabel(self) -- 6831
	if self.dogState == "ear" then -- 6831
		return "转耳" -- 6833
	end -- 6833
	if self.dogState == "chase" then -- 6833
		return "追" -- 6836
	end -- 6836
	if self.dogState == "sniff" then -- 6836
		return "停" -- 6839
	end -- 6839
	if self.dogState == "back" then -- 6839
		return "回线" -- 6842
	end -- 6842
	return "巡逻" -- 6844
end -- 6831
function Play.prototype.doorXOf(self) -- 6847
	local ____temp_192 -- 6848
	if self.room.story == nil then -- 6848
		____temp_192 = nil -- 6848
	else -- 6848
		____temp_192 = self.room.story.tower -- 6848
	end -- 6848
	local t = ____temp_192 -- 6848
	return t == nil and 0 or t.doorX -- 6849
end -- 6847
function Play.prototype.scavLabel(self) -- 6853
	if self.scavState == "chase" then -- 6853
		return "追" -- 6855
	end -- 6855
	if self.scavState == "turn" then -- 6855
		return "转头" -- 6858
	end -- 6858
	if self.scavState == "walk" then -- 6858
		return "赶来" -- 6861
	end -- 6861
	if self.scavState == "stall" then -- 6861
		return "停住" -- 6864
	end -- 6864
	if self.scavState == "back" then -- 6864
		return "回位" -- 6867
	end -- 6867
	return "巡逻" -- 6869
end -- 6853
function Play.prototype.hintText(self) -- 6873
	if self.paused then -- 6873
		return "Esc 继续 · R 重置" -- 6875
	end -- 6875
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6875
		if self:threatened() then -- 6875
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6881
		end -- 6881
		if self.coverHug then -- 6881
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6884
		end -- 6884
		if self.coverNear then -- 6884
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6887
		end -- 6887
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6889
	end -- 6889
	if self.flash ~= "" then -- 6889
		return self.flash -- 6892
	end -- 6892
	if self.room.key == "prologue" then -- 6892
		if self.phase == "prologue-wake" then -- 6892
			return "父亲在门外唤 · 小满睁眼" -- 6896
		end -- 6896
		if self.phase == "prologue-shadow" then -- 6896
			return "墙上两道人影 · 碗滚到脚边" -- 6899
		end -- 6899
		if self.phase == "prologue-escape" then -- 6899
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6902
		end -- 6902
		if self.phase == "prologue-hide" then -- 6902
			return "柜门合上 · 屏住呼吸" -- 6905
		end -- 6905
		if self.phase == "prologue-wait" then -- 6905
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6908
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6909
		end -- 6909
		if self.phase == "prologue-give" then -- 6909
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6912
		end -- 6912
		return "她跟着你了 · 两人一起走到门口 680" -- 6914
	end -- 6914
	if self.room.key == "street" then -- 6914
		if self:aliveEnemies() > 0 then -- 6914
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6918
		end -- 6918
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6920
	end -- 6920
	if self.room.key == "gate" then -- 6920
		local ____temp_193 -- 6923
		if self.room.story == nil then -- 6923
			____temp_193 = nil -- 6923
		else -- 6923
			____temp_193 = self.room.story.gate -- 6923
		end -- 6923
		local g = ____temp_193 -- 6923
		if g ~= nil then -- 6923
			if self.phase == "gate-idle" then -- 6923
				if self.gateNeedConfirm then -- 6923
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 6927
				end -- 6927
				if self:isGatePartnerReady() then -- 6927
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 6932
				end -- 6932
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 6936
			end -- 6936
			if self.phase == "gate-hold" then -- 6936
				if self.coveredFlash > 0 then -- 6936
					return "掩体挡下了这一枪 · 别露头" -- 6940
				end -- 6940
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6942
			end -- 6942
			if self.phase == "gate-send" then -- 6942
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6945
			end -- 6945
			if self.phase == "gate-farewell" then -- 6945
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6948
			end -- 6948
			if self.phase == "gate-count" then -- 6948
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6948
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6952
				end -- 6952
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6954
			end -- 6954
			return "她自己走 · 向右走出城门" -- 6956
		end -- 6956
	end -- 6956
	if self.room.key == "forest" then -- 6956
		if self.dogState == "chase" then -- 6956
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6961
		end -- 6961
		if self.dogState == "ear" then -- 6961
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6964
		end -- 6964
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6966
	end -- 6966
	if self.room.key == "tower" then -- 6966
		if self.phase == "tower-wait" then -- 6966
			return "走到门前 445 点一次 E 敲两下" -- 6970
		end -- 6970
		if self.phase == "tower-knock" then -- 6970
			return "敲两下 · 等门开" -- 6973
		end -- 6973
		if self.phase == "tower-given" then -- 6973
			return "递交针套和纸条 · 看登记簿最后一行" -- 6976
		end -- 6976
		return "片尾 · 点 E 再玩一次，回到序章" -- 6978
	end -- 6978
	if self.room.key == "village" then -- 6978
		if self.bottleFly ~= nil then -- 6978
			return "等瓶子落地 · 触地才发声" -- 6982
		end -- 6982
		if self.hasBottle then -- 6982
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6985
		end -- 6985
		if self.passed then -- 6985
			return "右侧暗渠口 · 蹲下向后墙走" -- 6988
		end -- 6988
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6990
	end -- 6990
	if self.room.key == "outside" then -- 6990
		if self.focusCart then -- 6990
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6994
		end -- 6994
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6996
	end -- 6996
	if self.escort.state == "frozen" then -- 6996
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6996
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 7000
		end -- 7000
		return "小满吓住了 · 走过去，靠近再点 E" -- 7002
	end -- 7002
	if self.escort.state == "calming" then -- 7002
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 7005
	end -- 7005
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 7007
end -- 6873
__TS__SetDescriptor( -- 6873
	Play.prototype, -- 6873
	"paused", -- 6873
	{ -- 6873
		get = function(self) -- 6873
			return self.isPaused -- 702
		end, -- 702
		set = function(self, value) -- 702
			self.isPaused = value -- 704
			if value then -- 704
				self.jumpBufT = 0 -- 705
			end -- 705
		end -- 705
	}, -- 705
	true -- 705
) -- 705
return ____exports -- 705