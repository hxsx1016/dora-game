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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 7042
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
function makeActor(room, index) -- 7042
	local sp = room.spawns -- 7043
	if index < 0 or index >= #sp then -- 7044
		return { -- 7045
			x = 0, -- 7045
			y = 0, -- 7045
			depth = 0, -- 7045
			depthSpeed = 0, -- 7045
			vx = 0, -- 7045
			vy = 0, -- 7045
			w = CHILD_W, -- 7045
			h = CHILD_H, -- 7045
			onGround = true, -- 7045
			facing = 1, -- 7045
			crouch = false, -- 7045
			rollT = 0, -- 7045
			covered = false, -- 7045
			alive = false -- 7045
		} -- 7045
	end -- 7045
	local s = sp[index + 1] -- 7047
	local child = s.h < SOLDIER_H -- 7048
	local ground = room.depth -- 7049
	local depth = ground == nil and 0 or math.max( -- 7050
		ground.min, -- 7050
		math.min(ground.max, s.depth or 0) -- 7050
	) -- 7050
	return { -- 7051
		x = s.x, -- 7052
		y = s.y, -- 7052
		depth = depth, -- 7052
		depthSpeed = 0, -- 7052
		vx = 0, -- 7052
		vy = 0, -- 7052
		w = child and CHILD_W or SOLDIER_W, -- 7053
		h = child and CHILD_H or SOLDIER_H, -- 7054
		onGround = true, -- 7055
		facing = 1, -- 7055
		crouch = false, -- 7055
		rollT = 0, -- 7055
		covered = false, -- 7055
		alive = true -- 7055
	} -- 7055
end -- 7055
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 7060
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 7061
end -- 7060
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 7068
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 7069
end -- 7068
function rayInterval(origin, direction, min, max) -- 7076
	if direction == 0 then -- 7077
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 7078
	end -- 7078
	local a = (min - origin) / direction -- 7080
	local b = (max - origin) / direction -- 7081
	return { -- 7082
		min = math.min(a, b), -- 7082
		max = math.max(a, b) -- 7082
	} -- 7082
end -- 7082
function hitBox(ray, box) -- 7086
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 7087
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 7088
	local enter = math.max(0, x.min, y.min) -- 7089
	local leave = math.min(99999, x.max, y.max) -- 7090
	if box.depth ~= nil then -- 7091
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 7092
		enter = math.max(enter, depth.min) -- 7093
		leave = math.min(leave, depth.max) -- 7094
	end -- 7094
	return leave >= enter and enter or -1 -- 7096
end -- 7096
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
	if key == "prologue" then -- 335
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
function Play.prototype.____constructor(self, room, resume, run) -- 757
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
	self.equippedWeapon = "standard_gun" -- 622
	self.craftBench = { -- 624
		active = false, -- 625
		firstCraftDone = false, -- 626
		justCraftedTimer = 0, -- 627
		inventory = {}, -- 628
		recipes = {}, -- 629
		equippedWeapon = "standard_gun" -- 630
	} -- 630
	self.handledCraftRequests = {} -- 633
	self.benchReach = 48 -- 635
	self.pickups = {} -- 639
	self.rejectedPickupsInReach = {} -- 640
	self.reloadT = 0 -- 642
	self.objectiveDone = false -- 646
	self.hint = "" -- 648
	self.roomStartTick = 0 -- 650
	self.cartHitT = 0 -- 652
	self.cartExposed = false -- 653
	self.storyRoute = "" -- 657
	self.storySettled = false -- 659
	self.hpAtGate = -1 -- 661
	self.maxHpAtGate = -1 -- 662
	self.gatePreviewHp = 0 -- 664
	self.gateCountDoneEmitted = false -- 666
	self.gateBarrierFlashCd = 0 -- 668
	self.handTicks = 0 -- 670
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 672
	self.handArmed = false -- 674
	self.handDone = false -- 676
	self.lineSaid = false -- 677
	self.tied = false -- 679
	self.pathDone = false -- 681
	self.carryOn = false -- 683
	self.escortDone = false -- 685
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 689
	self.escapeRemaining = 0 -- 691
	self.escapeRetryCount = 0 -- 693
	self.introTick = 0 -- 695
	self.reloadOpen = false -- 699
	self.reloadAnswerTicks = 0 -- 701
	self.reloadWorldTicks = 0 -- 703
	self.reloadPath = {RELOAD_START} -- 705
	self.reloadPendingEffect = "" -- 707
	self.reloadTryCount = 0 -- 709
	self.talentModalActive = false -- 712
	self.useEscortDeathSummary = false -- 713
	self.escortFailed = false -- 714
	self.escortFailedTicks = 0 -- 715
	self.escortSummary = nil -- 716
	self.fieldWedgeSeq = 0 -- 724
	self.coyoteT = 0 -- 727
	self.jumpBufT = 0 -- 728
	self.bufferedJumpReleased = false -- 729
	self.playerJumped = false -- 730
	self.jumpCutActive = false -- 731
	self.isPaused = false -- 733
	self.ticks = 0 -- 740
	self.view = {zoom = 1, ox = 0, oy = 0} -- 742
	self.ox = 0 -- 744
	self.aimX = 0 -- 746
	self.aimY = 0 -- 747
	self.viewW = 0 -- 749
	self.viewH = 0 -- 750
	self.ox = room.originX -- 759
	self.room = withOrigin(room) -- 760
	local wr = self.room -- 761
	self.run = run or createRun() -- 762
	self.inventory = self.run.inventory -- 763
	self.archive = self.run.archive -- 764
	local story = self.run.story -- 765
	local savedEq = story.equippedWeapon -- 766
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 767
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 768
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 769
		self.equippedWeapon = savedEq -- 770
	else -- 770
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 772
	end -- 772
	self.isCampaign = wr.campaign ~= nil -- 774
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 775
	self:buildWorld() -- 776
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 779
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 781
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 782
	local soloRoom = wr.key == "museum" -- 784
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 785
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 786
	self.player = makeActor(wr, playerIdx) -- 787
	self.partner = makeActor(wr, partnerIdx) -- 788
	self.phase = phaseOf(wr.key) -- 789
	if soloRoom then -- 790
		if self.run.source == "chapter" then -- 792
			self.phase = "museum-cabinet" -- 793
		else -- 793
			local mp = self.archive.museumPhase -- 796
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 797
		end -- 797
	end -- 797
	if wr.story ~= nil then -- 803
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 804
	end -- 804
	self.dogDepth = DOG_DEPTH -- 806
	self.dogTargetDepth = DOG_DEPTH -- 807
	self.cam.x = self.player.x -- 808
	self.cam.y = self.player.y + CAM_LOOK_UP -- 809
	self.cartAxle = wr.cart.startX -- 810
	self.escort = __TS__New( -- 811
		Escort, -- 811
		safeAnchorX(wr.marks) -- 811
	) -- 811
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 812
	self.scavDepth = SCAVENGER_DEPTH -- 813
	self.scavTargetDepth = SCAVENGER_DEPTH -- 814
	if self.isCampaign then -- 815
		self:setupCampaign() -- 816
	else -- 816
		self:buildEnemies() -- 818
	end -- 818
	if resume ~= nil and resume.checkpoint > 0 then -- 821
		self.checkpoint = resume.checkpoint -- 822
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 823
			self.cartAxle = self.room.cart.endX -- 824
			self.cartDocked = true -- 825
			self.player.x = self.ox + 380 -- 828
			self.player.y = 0 -- 829
			self.player.vy = 0 -- 830
			self.player.onGround = true -- 831
			self.cam.x = self.player.x -- 832
			self.cam.y = self.player.y + CAM_LOOK_UP -- 833
		end -- 833
	end -- 833
	self:restoreStory() -- 836
	if wr.key == "tutorial" then -- 837
		self.tutorialDirector = __TS__New(TutorialDirector) -- 838
		self.tutorialDirector:init(self) -- 839
	end -- 839
end -- 757
function Play.prototype.isStoryDialogActive(self) -- 564
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 565
end -- 564
function Play.prototype.getCurrentStoryDialogId(self) -- 568
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 569
end -- 568
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 572
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 573
		return false -- 574
	end -- 574
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 576
		self.storyDialogCompleted[seqKey] = true -- 577
		return false -- 578
	end -- 578
	self.storyDialogKey = seqKey -- 580
	self.storyDialogIds = __TS__ArraySlice(ids) -- 581
	self.storyDialogIdx = 0 -- 582
	self.storyDialogElapsed = 0 -- 583
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 584
	return true -- 585
end -- 572
function Play.prototype.advanceStoryDialog(self) -- 588
	if not self:isStoryDialogActive() then -- 589
		return false -- 590
	end -- 590
	if self.storyDialogElapsed < 0.3 then -- 592
		return false -- 593
	end -- 593
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 595
	self.storyDialogElapsed = 0 -- 596
	if self.storyDialogIdx >= #self.storyDialogIds then -- 597
		local doneKey = self.storyDialogKey -- 598
		self.storyDialogCompleted[doneKey] = true -- 599
		self.storyDialogKey = "" -- 600
		self.storyDialogIds = {} -- 601
		self.storyDialogIdx = 0 -- 602
		self.storyDialogJustClosedT = 0.22 -- 603
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 604
		return true -- 605
	end -- 605
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 607
	return true -- 608
end -- 588
function Play.prototype.towerEndReady(self) -- 612
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 613
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 614
end -- 612
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 844
	if self.childMode then -- 845
		self:swapToSoldier(x, partnerX) -- 846
		return -- 847
	end -- 847
	self.player.alive = true -- 849
	self.player.x = self.ox + x -- 850
	self.player.y = 0 -- 851
	self.player.depth = 0 -- 852
	self.player.vx = 0 -- 853
	self.player.vy = 0 -- 854
	self.player.onGround = true -- 855
	self.player.crouch = false -- 856
	self.player.h = SOLDIER_H -- 857
	self.player.facing = 1 -- 858
	self.partner.alive = true -- 859
	self.partner.x = self.ox + partnerX -- 860
	self.partner.y = 0 -- 861
	self.partner.depth = 0 -- 862
	self.partner.vx = 0 -- 863
	self.partner.vy = 0 -- 864
	self.partner.crouch = false -- 865
	self.partner.h = CHILD_H -- 866
	self.cam.x = self.player.x -- 867
end -- 844
function Play.prototype.enterTutorialChildStep(self, x) -- 871
	if not self.childMode then -- 872
		self:swapToChild(x) -- 873
		return -- 874
	end -- 874
	self.player.alive = true -- 876
	self.player.x = self.ox + x -- 877
	self.player.y = 0 -- 878
	self.player.depth = 0 -- 879
	self.player.vx = 0 -- 880
	self.player.vy = 0 -- 881
	self.player.onGround = true -- 882
	self.player.crouch = false -- 883
	self.player.h = CHILD_H -- 884
	self.player.facing = 1 -- 885
	self.cam.x = self.player.x -- 886
end -- 871
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 890
	local ____self_enemies_0 = self.enemies -- 891
	____self_enemies_0[#____self_enemies_0 + 1] = { -- 891
		x = self.ox + x, -- 892
		y = 0, -- 893
		depth = depth, -- 894
		w = 26, -- 895
		h = 84, -- 896
		alive = true, -- 897
		hitT = 0, -- 898
		warnT = 0, -- 899
		fireCd = kind == "gunner" and 45 or 999999, -- 900
		kind = kind -- 901
	} -- 901
end -- 890
function Play.prototype.recipeViews(self) -- 915
	local out = {} -- 916
	local i = 0 -- 917
	do -- 917
		i = 0 -- 918
		while i < #CRAFT_RECIPES do -- 918
			local r = CRAFT_RECIPES[i + 1] -- 919
			local cost = {} -- 920
			if r.cost.wood ~= nil then -- 921
				cost.wood = r.cost.wood -- 922
			end -- 922
			if r.cost.bell ~= nil then -- 924
				cost.bell = r.cost.bell -- 925
			end -- 925
			out[#out + 1] = { -- 927
				id = r.id, -- 928
				name = r.name, -- 929
				desc = r.desc, -- 930
				enhancedEffect = r.enhancedEffect, -- 931
				cost = cost, -- 932
				crafted = self.run.story.craftedWeapon == r.id -- 933
			} -- 933
			i = i + 1 -- 918
		end -- 918
	end -- 918
	if self.archive.artifactOwned then -- 937
		out[#out + 1] = { -- 938
			id = ARTIFACT_WEAPON_ID, -- 939
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 940
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 941
			enhancedEffect = "light", -- 942
			cost = {}, -- 943
			crafted = true -- 944
		} -- 944
	end -- 944
	return out -- 947
end -- 915
function Play.prototype.syncCraftBench(self) -- 951
	local view = self.craftBench -- 952
	local inv = self.run.inventory -- 953
	view.inventory = { -- 954
		wood = inv.wood, -- 954
		bell = inv.bell, -- 954
		scrap = inv.scrap, -- 954
		wedge = inv.wedge, -- 954
		ammo = inv.ammo -- 954
	} -- 954
	view.recipes = self:recipeViews() -- 955
	view.equippedWeapon = self.equippedWeapon -- 956
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 957
	if view.justCraftedTimer > 0 then -- 958
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 959
	end -- 959
end -- 951
function Play.prototype.inCraftBenchReach(self) -- 963
	local x = self.player.x - self.room.minX -- 964
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 965
end -- 963
function Play.prototype.openCraftBench(self) -- 969
	if self.room.key ~= "escort3" or self.craftBench.active then -- 970
		return -- 971
	end -- 971
	self.jumpBufT = 0 -- 973
	self.craftBench.active = true -- 974
	self.carryOn = false -- 975
	self.run.story.carry = false -- 976
	self.player.vx = 0 -- 977
	self.player.vy = 0 -- 978
	self.craftBench.justCraftedTimer = 0 -- 979
	self:syncCraftBench() -- 980
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 981
	self:log("开工台") -- 982
	self:emit( -- 983
		"benchOpen", -- 983
		{ -- 983
			recipes = __TS__ArrayMap( -- 984
				self.craftBench.recipes, -- 984
				function(____, r) return r.id end -- 984
			), -- 984
			inventory = self.craftBench.inventory, -- 985
			carry = self.carryOn -- 986
		} -- 986
	) -- 986
end -- 969
function Play.prototype.closeCraftBench(self) -- 991
	if not self.craftBench.active then -- 992
		return -- 993
	end -- 993
	self.craftBench.active = false -- 995
	self.craftBench.justCraftedTimer = 0 -- 996
	self.carryOn = true -- 997
	self.run.story.carry = true -- 998
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 999
	self:log("离站背起") -- 1000
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1001
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 1002
		self:triggerDeferredEscort3Draft() -- 1003
	end -- 1003
end -- 991
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1008
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 1009
		return false -- 1010
	end -- 1010
	if self.run.story.talents == nil then -- 1012
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1013
	end -- 1013
	local st = self.run.story.talents -- 1015
	if not st.deferred and st.room == "escort3" then -- 1016
		return false -- 1017
	end -- 1017
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 1019
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1020
		self.jumpBufT = 0 -- 1021
		self.talentModalActive = true -- 1022
	end -- 1022
	self.sessionDirty = true -- 1024
	return #st.offers > 0 -- 1025
end -- 1008
function Play.prototype.openTalentDraft(self) -- 1029
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1030
		self.jumpBufT = 0 -- 1031
		self.talentModalActive = true -- 1032
	end -- 1032
end -- 1029
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1040
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1041
		return false -- 1042
	end -- 1042
	local recipe = findRecipe(recipeId) -- 1044
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1045
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1046
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1047
		return false -- 1048
	end -- 1048
	local missing = missingMaterials(self.run.inventory, recipe) -- 1050
	if #missing > 0 then -- 1051
		self:flashSet( -- 1052
			"缺料 · " .. table.concat(missing, " / "), -- 1052
			1.6 -- 1052
		) -- 1052
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1053
		return false -- 1054
	end -- 1054
	payMaterials(self.run.inventory, recipe) -- 1056
	self.handledCraftRequests[requestId] = true -- 1057
	self.run.story.craftedWeapon = recipe.id -- 1058
	self.run.story.equippedWeapon = recipe.id -- 1059
	self.equippedWeapon = recipe.id -- 1060
	self.sessionDirty = true -- 1061
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1062
	self.craftBench.firstCraftDone = true -- 1063
	self:syncCraftBench() -- 1064
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1065
	self:log("改制 " .. recipe.id) -- 1066
	self:emit("benchCraft", { -- 1067
		recipeId = recipe.id, -- 1068
		weapon = recipe.id, -- 1069
		effect = recipe.enhancedEffect, -- 1070
		wood = self.run.inventory.wood, -- 1071
		bell = self.run.inventory.bell -- 1072
	}) -- 1072
	return true -- 1074
end -- 1040
function Play.prototype.equipWeapon(self, weaponId) -- 1078
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 1079
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 1080
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1081
		return false -- 1082
	end -- 1082
	self.equippedWeapon = weaponId -- 1084
	self.run.story.equippedWeapon = weaponId -- 1085
	self.sessionDirty = true -- 1086
	self:syncCraftBench() -- 1087
	self:flashSet( -- 1088
		"已装备 " .. weaponNameOf(weaponId), -- 1088
		1 -- 1088
	) -- 1088
	self:emit("benchEquip", {weapon = weaponId}) -- 1089
	return true -- 1090
end -- 1078
function Play.prototype.toggleArtifactWeapon(self) -- 1094
	if not self.archive.artifactOwned or self.childMode then -- 1095
		return false -- 1096
	end -- 1096
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1098
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1099
		return self:equipWeapon(fallback) -- 1100
	end -- 1100
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1102
end -- 1094
function Play.prototype.exportSession(self) -- 1106
	self:syncStory() -- 1107
	local story = self.run.story -- 1108
	local inv = self.run.inventory -- 1109
	local taken = {} -- 1110
	for k in pairs(self.run.taken) do -- 1111
		if self.run.taken[k] == true then -- 1112
			taken[#taken + 1] = k -- 1113
		end -- 1113
	end -- 1113
	local segments = {} -- 1116
	for k in pairs(story.segments) do -- 1117
		if story.segments[k] == true then -- 1118
			segments[#segments + 1] = k -- 1119
		end -- 1119
	end -- 1119
	local props = {} -- 1122
	for k in pairs(self.run.props) do -- 1123
		local st = self.run.props[k] -- 1124
		if st ~= nil then -- 1125
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1126
		end -- 1126
	end -- 1126
	local talentRanks = {} -- 1135
	if story.talents ~= nil then -- 1136
		local ti = 0 -- 1137
		do -- 1137
			ti = 0 -- 1138
			while ti < #ALL_TALENTS do -- 1138
				local tid = ALL_TALENTS[ti + 1] -- 1139
				local rk = story.talents.ranks[tid] or 0 -- 1140
				if rk > 0 then -- 1141
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1142
				end -- 1142
				ti = ti + 1 -- 1138
			end -- 1138
		end -- 1138
	end -- 1138
	local ____temp_8 = self.escortFailed and "escort1" or self.room.key -- 1148
	local ____temp_9 = self.escortFailed and 0 or self.checkpoint -- 1149
	local ____self_run_seed_10 = self.run.seed -- 1150
	local ____story_route_11 = story.route -- 1151
	local ____story_hp_12 = story.hp -- 1152
	local ____story_maxHp_13 = story.maxHp -- 1153
	local ____story_hpAtGate_14 = story.hpAtGate -- 1154
	local ____story_maxHpAtGate_15 = story.maxHpAtGate -- 1155
	local ____story_settled_16 = story.settled -- 1156
	local ____self_phase_17 = self.phase -- 1157
	local ____story_countTick_18 = story.countTick -- 1158
	local ____story_phaseTick_19 = story.phaseTick -- 1159
	local ____story_handTicks_20 = story.handTicks -- 1160
	local ____story_handDone_21 = story.handDone -- 1161
	local ____story_lineSaid_22 = story.lineSaid -- 1162
	local ____story_tied_23 = story.tied -- 1163
	local ____story_carry_24 = story.carry -- 1164
	local ____story_escortDone_25 = story.escortDone -- 1165
	local ____story_craftedWeapon_26 = story.craftedWeapon -- 1166
	local ____self_equippedWeapon_27 = self.equippedWeapon -- 1167
	local ____inv_wood_28 = inv.wood -- 1168
	local ____inv_bell_29 = inv.bell -- 1169
	local ____inv_scrap_30 = inv.scrap -- 1170
	local ____inv_wedge_31 = inv.wedge -- 1171
	local ____inv_ammo_32 = inv.ammo -- 1172
	local ____inv_shield_33 = inv.shield -- 1173
	local ____inv_pass_34 = inv.pass -- 1174
	local ____inv_quickbelt_35 = inv.quickbelt -- 1175
	local ____taken_36 = taken -- 1176
	local ____segments_37 = segments -- 1177
	local ____self_cartAxle_38 = self.cartAxle -- 1178
	local ____self_cartDocked_39 = self.cartDocked -- 1179
	local ____self_run_route_40 = self.run.route -- 1180
	local ____self_run_joined_41 = self.run.joined -- 1181
	local ____self_run_c1Latch_42 = self.run.c1Latch -- 1182
	local ____self_run_c2Latch_43 = self.run.c2Latch -- 1183
	local ____temp_44 = story.talents ~= nil and story.talents.randomState or 0 -- 1184
	local ____temp_45 = story.talents ~= nil and story.talents.room or "" -- 1185
	local ____temp_46 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1186
	local ____talentRanks_47 = talentRanks -- 1187
	local ____temp_48 = story.talents ~= nil and story.talents.attempt or 1 -- 1188
	local ____temp_49 = story.talents ~= nil and story.talents.variant or 0 -- 1189
	local ____temp_1 -- 1190
	if story.talents ~= nil then -- 1190
		____temp_1 = story.talents.deferred -- 1190
	else -- 1190
		____temp_1 = false -- 1190
	end -- 1190
	local ____temp_50 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1191
	local ____temp_51 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1192
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1193
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1194
	local ____props_54 = props -- 1195
	local ____table_escortFailed_2 -- 1196
	if self.escortFailed then -- 1196
		____table_escortFailed_2 = nil -- 1196
	else -- 1196
		____table_escortFailed_2 = self.player.x -- 1196
	end -- 1196
	local ____table_escortFailed_3 -- 1197
	if self.escortFailed then -- 1197
		____table_escortFailed_3 = nil -- 1197
	else -- 1197
		____table_escortFailed_3 = self.player.y -- 1197
	end -- 1197
	local ____table_escortFailed_4 -- 1198
	if self.escortFailed then -- 1198
		____table_escortFailed_4 = nil -- 1198
	else -- 1198
		____table_escortFailed_4 = self.player.depth -- 1198
	end -- 1198
	local ____temp_5 -- 1199
	if self.escortFailed or not self.partner.alive then -- 1199
		____temp_5 = nil -- 1199
	else -- 1199
		____temp_5 = self.partner.x -- 1199
	end -- 1199
	local ____temp_6 -- 1200
	if self.escortFailed or not self.partner.alive then -- 1200
		____temp_6 = nil -- 1200
	else -- 1200
		____temp_6 = self.partner.y -- 1200
	end -- 1200
	local ____temp_7 -- 1201
	if self.escortFailed or not self.partner.alive then -- 1201
		____temp_7 = nil -- 1201
	else -- 1201
		____temp_7 = self.partner.depth -- 1201
	end -- 1201
	return { -- 1146
		roomKey = ____temp_8, -- 1148
		checkpoint = ____temp_9, -- 1149
		seed = ____self_run_seed_10, -- 1150
		route = ____story_route_11, -- 1151
		hp = ____story_hp_12, -- 1152
		maxHp = ____story_maxHp_13, -- 1153
		hpAtGate = ____story_hpAtGate_14, -- 1154
		maxHpAtGate = ____story_maxHpAtGate_15, -- 1155
		settled = ____story_settled_16, -- 1156
		phase = ____self_phase_17, -- 1157
		countTick = ____story_countTick_18, -- 1158
		phaseTick = ____story_phaseTick_19, -- 1159
		handTicks = ____story_handTicks_20, -- 1160
		handDone = ____story_handDone_21, -- 1161
		lineSaid = ____story_lineSaid_22, -- 1162
		tied = ____story_tied_23, -- 1163
		carry = ____story_carry_24, -- 1164
		escortDone = ____story_escortDone_25, -- 1165
		craftedWeapon = ____story_craftedWeapon_26, -- 1166
		equippedWeapon = ____self_equippedWeapon_27, -- 1167
		wood = ____inv_wood_28, -- 1168
		bell = ____inv_bell_29, -- 1169
		scrap = ____inv_scrap_30, -- 1170
		wedge = ____inv_wedge_31, -- 1171
		ammo = ____inv_ammo_32, -- 1172
		shield = ____inv_shield_33, -- 1173
		pass = ____inv_pass_34, -- 1174
		quickbelt = ____inv_quickbelt_35, -- 1175
		taken = ____taken_36, -- 1176
		segments = ____segments_37, -- 1177
		cartAxle = ____self_cartAxle_38, -- 1178
		cartDocked = ____self_cartDocked_39, -- 1179
		campaignRoute = ____self_run_route_40, -- 1180
		joined = ____self_run_joined_41, -- 1181
		c1Latch = ____self_run_c1Latch_42, -- 1182
		c2Latch = ____self_run_c2Latch_43, -- 1183
		talentSeed = ____temp_44, -- 1184
		talentRoom = ____temp_45, -- 1185
		talentOffers = ____temp_46, -- 1186
		talentRanks = ____talentRanks_47, -- 1187
		escortAttempt = ____temp_48, -- 1188
		escortVariant = ____temp_49, -- 1189
		talentDeferred = ____temp_1, -- 1190
		talentVitality = ____temp_50, -- 1191
		talentReload = ____temp_51, -- 1192
		talentGuard = ____temp_52, -- 1193
		talentCraft = ____temp_53, -- 1194
		props = ____props_54, -- 1195
		playerX = ____table_escortFailed_2, -- 1196
		playerY = ____table_escortFailed_3, -- 1197
		playerDepth = ____table_escortFailed_4, -- 1198
		partnerX = ____temp_5, -- 1199
		partnerY = ____temp_6, -- 1200
		partnerDepth = ____temp_7, -- 1201
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1202
		gateTick = self.gateTick, -- 1203
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1204
			self.enemies, -- 1204
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1204
		) or nil, -- 1205
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1206
		gateFailCount = self.gateFailCount, -- 1207
		gateNeedConfirm = self.gateNeedConfirm, -- 1208
		hasBottle = self.hasBottle, -- 1209
		villagePassed = self.passed -- 1210
	} -- 1210
end -- 1106
function Play.prototype.getGatePreviewHp(self) -- 1215
	return self.gatePreviewHp -- 1216
end -- 1215
function Play.prototype.isGatePartnerReady(self) -- 1220
	local ____opt_55 = self.room.story -- 1221
	local g = ____opt_55 and ____opt_55.gate -- 1221
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1222
end -- 1220
function Play.prototype.isNearGateWinchZone(self, a) -- 1226
	if a == nil then -- 1226
		a = self.player -- 1226
	end -- 1226
	local ____opt_57 = self.room.story -- 1227
	local g = ____opt_57 and ____opt_57.gate -- 1227
	return g ~= nil and a.x >= self.ox + 15 and a.x <= g.winchX + 64 and a.y <= 64 -- 1228
end -- 1226
function Play.prototype.isAtGateWinch(self, a) -- 1232
	if a == nil then -- 1232
		a = self.player -- 1232
	end -- 1232
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1233
end -- 1232
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1237
	local half = a.w / 2 -- 1238
	local road = self.room.depth -- 1239
	a.x = math.max( -- 1240
		self.room.minX + half, -- 1240
		math.min(self.room.maxX - half, x) -- 1240
	) -- 1240
	a.y = math.max(0, y) -- 1241
	a.depth = road == nil and 0 or math.max( -- 1242
		road.min, -- 1242
		math.min(road.max, depth) -- 1242
	) -- 1242
	a.vx = 0 -- 1243
	a.vy = 0 -- 1244
	a.depthSpeed = 0 -- 1245
	do -- 1245
		local i = 0 -- 1246
		while i < #self.floors do -- 1246
			local f = self.floors[i + 1] -- 1247
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1248
				a.y = f.y1 -- 1251
				a.onGround = true -- 1252
			end -- 1252
			i = i + 1 -- 1246
		end -- 1246
	end -- 1246
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1256
		local deskL = self.ox + TOWER_DESK.x -- 1258
		local deskR = deskL + TOWER_DESK.w -- 1259
		if a.x + half > deskL and a.x - half < deskR then -- 1260
			a.x = math.max(self.room.minX + half, deskL - half) -- 1261
		end -- 1261
	end -- 1261
	if self.room.key == "village" then -- 1265
		do -- 1265
			local i = 0 -- 1266
			while i < #CULVERT_WALLS do -- 1266
				local w = CULVERT_WALLS[i + 1] -- 1267
				local left = self.ox + w.x -- 1268
				local right = left + w.w -- 1269
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1270
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1272
					break -- 1273
				end -- 1273
				i = i + 1 -- 1266
			end -- 1266
		end -- 1266
	end -- 1266
	local function overlapsSolid(cx, cy, ch, cd) -- 1277
		do -- 1277
			local i = 0 -- 1278
			while i < #self.boxes do -- 1278
				do -- 1278
					local b = self.boxes[i + 1] -- 1279
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1280
						goto __continue107 -- 1281
					end -- 1281
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1283
						goto __continue107 -- 1284
					end -- 1284
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1286
						goto __continue107 -- 1287
					end -- 1287
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1289
						goto __continue107 -- 1290
					end -- 1290
					return b -- 1292
				end -- 1292
				::__continue107:: -- 1292
				i = i + 1 -- 1278
			end -- 1278
		end -- 1278
		return nil -- 1294
	end -- 1277
	local minX = self.room.minX + half -- 1296
	local maxX = self.room.maxX - half -- 1297
	local isChildActor = a.w == CHILD_W -- 1298
	do -- 1298
		local iter = 0 -- 1299
		while iter < 4 do -- 1299
			do -- 1299
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1300
				if b == nil then -- 1301
					break -- 1302
				end -- 1302
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1304
					a.crouch = true -- 1305
					a.h = CHILD_CROUCH_H -- 1306
					goto __continue113 -- 1307
				end -- 1307
				local candidates = {} -- 1309
				local function pushCandidate(cx, cd) -- 1310
					if cx < minX or cx > maxX then -- 1311
						return -- 1311
					end -- 1311
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1312
						return -- 1312
					end -- 1312
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1313
						return -- 1313
					end -- 1313
					candidates[#candidates + 1] = { -- 1314
						x = cx, -- 1314
						depth = cd, -- 1314
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1314
					} -- 1314
				end -- 1310
				pushCandidate(b.x0 - half, a.depth) -- 1316
				pushCandidate(b.x1 + half, a.depth) -- 1317
				if road ~= nil and b.depth ~= nil then -- 1318
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1319
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1320
				end -- 1320
				if #candidates > 0 then -- 1322
					__TS__ArraySort( -- 1323
						candidates, -- 1323
						function(____, u, v) return u.cost - v.cost end -- 1323
					) -- 1323
					a.x = candidates[1].x -- 1324
					a.depth = candidates[1].depth -- 1325
					break -- 1326
				end -- 1326
				local leftX = b.x0 - half -- 1328
				local rightX = b.x1 + half -- 1329
				local canLeft = leftX >= minX -- 1330
				local canRight = rightX <= maxX -- 1331
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1332
					a.x = leftX -- 1333
				elseif canRight then -- 1334
					a.x = rightX -- 1335
				elseif road ~= nil and b.depth ~= nil then -- 1336
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1337
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1338
					if frontD >= road.min then -- 1339
						a.depth = frontD -- 1339
					elseif backD <= road.max then -- 1340
						a.depth = backD -- 1340
					else -- 1340
						break -- 1341
					end -- 1341
				else -- 1341
					break -- 1343
				end -- 1343
			end -- 1343
			::__continue113:: -- 1343
			iter = iter + 1 -- 1299
		end -- 1299
	end -- 1299
	local ground = self:groundAt( -- 1346
		a.x, -- 1346
		a.y + 0.5, -- 1346
		half, -- 1346
		a.depth, -- 1346
		0 -- 1346
	) -- 1346
	if a.y <= ground + 0.5 then -- 1347
		a.y = math.max(0, ground) -- 1348
		a.onGround = true -- 1349
	else -- 1349
		a.onGround = false -- 1351
	end -- 1351
end -- 1237
function Play.prototype.restoreBracedShield(self, hp) -- 1356
	if not self.isCampaign or hp <= 0 then -- 1357
		return -- 1358
	end -- 1358
	local p = self.player -- 1360
	local bx = p.x + p.facing * 26 -- 1361
	self.bracedShield = { -- 1362
		x = bx, -- 1362
		y = p.y, -- 1362
		w = 30, -- 1362
		h = 64, -- 1362
		hp = hp -- 1362
	} -- 1362
	local existing = __TS__ArrayFind( -- 1363
		self.boxes, -- 1363
		function(____, b) return b.id == "braced_shield" end -- 1363
	) -- 1363
	if existing ~= nil then -- 1364
		existing.x0 = bx - 15 -- 1365
		existing.x1 = bx + 15 -- 1366
		existing.y0 = p.y -- 1367
		existing.y1 = p.y + 64 -- 1368
		existing.broken = false -- 1369
		existing.hidden = false -- 1370
	else -- 1370
		local ____self_boxes_59 = self.boxes -- 1372
		____self_boxes_59[#____self_boxes_59 + 1] = { -- 1372
			x0 = bx - 15, -- 1373
			x1 = bx + 15, -- 1373
			y0 = p.y, -- 1374
			y1 = p.y + 64, -- 1374
			depth = {min = -46, max = 46}, -- 1374
			label = "架起的残盾", -- 1374
			id = "braced_shield", -- 1374
			soft = true -- 1375
		} -- 1375
	end -- 1375
end -- 1356
function Play.prototype.protectResumeNpcOverlap(self) -- 1381
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1382
		local s = self.room.scavenger -- 1383
		if math.abs(self.player.x - self.scavX) < 110 then -- 1384
			local dist0 = math.abs(self.player.x - s.x0) -- 1385
			local dist1 = math.abs(self.player.x - s.x1) -- 1386
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1387
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1388
			self.scavDepth = SCAVENGER_DEPTH -- 1389
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1390
			self.scavState = "patrol" -- 1391
			self.scavSee = 0 -- 1392
			self.scavChase = false -- 1393
			self.scavT = 0 -- 1394
		end -- 1394
	end -- 1394
	local ____temp_62 = self.room.key == "forest" -- 1397
	if ____temp_62 then -- 1397
		local ____opt_60 = self.room.story -- 1397
		____temp_62 = (____opt_60 and ____opt_60.dog) ~= nil -- 1397
	end -- 1397
	if ____temp_62 then -- 1397
		local dog = self.room.story.dog -- 1398
		if math.abs(self.player.x - self.dogX) < 140 then -- 1399
			local dist0 = math.abs(self.player.x - dog.x0) -- 1400
			local dist1 = math.abs(self.player.x - dog.x1) -- 1401
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1402
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1403
			self.dogDepth = DOG_DEPTH -- 1404
			self.dogTargetDepth = DOG_DEPTH -- 1405
			self.dogState = "patrol" -- 1406
			self.dogT = 0 -- 1407
		end -- 1407
	end -- 1407
end -- 1381
function Play.prototype.submitFeIntent(self, intent) -- 1416
	local kind = intent == nil and "" or intent.kind -- 1417
	if kind == "gateReunionHold" then -- 1418
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1419
			return false -- 1420
		end -- 1420
		local holding = intent.holding == true -- 1422
		self.intentGateReunionHold = holding -- 1423
		if not holding and self.phase == "gate-wait" then -- 1424
			if self.handTicks > 0 then -- 1425
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1426
			end -- 1426
			self.handTicks = 0 -- 1428
			self.handArmed = true -- 1429
		end -- 1429
		return true -- 1431
	end -- 1431
	if kind == "reloadOpen" then -- 1433
		local camp = self.room.campaign -- 1434
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1435
			return false -- 1436
		end -- 1436
		self:beginReload() -- 1438
		return self.reloadOpen -- 1439
	end -- 1439
	if kind == "reloadPathPreview" then -- 1441
		local path = intent.path -- 1442
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1443
	end -- 1443
	if kind == "reloadTapNode" then -- 1445
		local node = intent.node -- 1446
		if type(node) == "number" then -- 1447
			self:reloadTapNode(node) -- 1448
			return true -- 1449
		end -- 1449
		return false -- 1451
	end -- 1451
	if kind == "reloadPathCommit" then -- 1453
		local path = intent.path -- 1454
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1455
			local list = path -- 1456
			local i = 0 -- 1457
			do -- 1457
				i = 0 -- 1458
				while i < #list do -- 1458
					do -- 1458
						if i == 0 and list[i + 1] == RELOAD_START then -- 1459
							goto __continue155 -- 1460
						end -- 1460
						self:reloadTapNode(list[i + 1]) -- 1462
					end -- 1462
					::__continue155:: -- 1462
					i = i + 1 -- 1458
				end -- 1458
			end -- 1458
			return true -- 1464
		end -- 1464
		return false -- 1466
	end -- 1466
	if kind == "reloadCancel" then -- 1468
		self:closeReloadPuzzle() -- 1469
		return true -- 1470
	end -- 1470
	if kind == "reloadUseAmmo" then -- 1472
		return self:useAmmoPack() -- 1473
	end -- 1473
	if kind == "craftSubmit" then -- 1475
		local recipeId = intent.recipeId -- 1476
		local requestId = intent.requestId -- 1477
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1478
			return self:craftAtBench(recipeId, requestId) -- 1479
		end -- 1479
		return false -- 1481
	end -- 1481
	if kind == "craftEquip" then -- 1483
		local weaponId = intent.weaponId -- 1484
		if type(weaponId) == "string" then -- 1485
			return self:equipWeapon(weaponId) -- 1486
		end -- 1486
		return false -- 1488
	end -- 1488
	if kind == "craftClose" then -- 1490
		self:closeCraftBench() -- 1491
		return true -- 1492
	end -- 1492
	if kind == "chooseTalent" then -- 1494
		local slot = intent.slot -- 1495
		if type(slot) == "number" then -- 1496
			return self:chooseTalent(slot) -- 1497
		end -- 1497
		return false -- 1499
	end -- 1499
	if kind == "wellPick" then -- 1501
		return self:pickWell() -- 1502
	end -- 1502
	if kind == "museumInteract" then -- 1504
		local target = type(intent.target) == "string" and intent.target or "" -- 1505
		if target == "well_pickup" or target == "well" then -- 1506
			return self:pickWell() -- 1507
		end -- 1507
		if self.room.key ~= "museum" then -- 1509
			return false -- 1510
		end -- 1510
		return self:triggerMuseumIntent(target) -- 1512
	end -- 1512
	return false -- 1514
end -- 1416
function Play.prototype.triggerMuseumIntent(self, target) -- 1518
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1519
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1522
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1523
	if self.phase == "museum-cabinet" then -- 1524
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1525
			self.pendingMuseumIntentTarget = "cabinet" -- 1526
			return true -- 1527
		end -- 1527
	end -- 1527
	if self.phase == "museum-hall" then -- 1530
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1531
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1532
			return true -- 1533
		end -- 1533
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1535
			self.pendingMuseumIntentTarget = "hall" -- 1536
			return true -- 1537
		end -- 1537
	end -- 1537
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1540
		self.pendingMuseumIntentTarget = "lamp" -- 1543
		return true -- 1544
	end -- 1544
	if self.phase == "museum-return" then -- 1546
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1547
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1549
			return true -- 1550
		end -- 1550
	end -- 1550
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1553
		self.pendingMuseumIntentTarget = "done" -- 1554
		return true -- 1555
	end -- 1555
	return false -- 1557
end -- 1518
function Play.prototype.captureCheckpoint(self, id) -- 1561
	local inv = self.run.inventory -- 1562
	self.checkpointSnap = { -- 1563
		id = id, -- 1564
		wood = inv.wood, -- 1565
		bell = inv.bell, -- 1566
		scrap = inv.scrap, -- 1567
		wedge = inv.wedge, -- 1568
		ammo = inv.ammo, -- 1569
		shield = inv.shield, -- 1570
		pass = inv.pass, -- 1571
		quickbelt = inv.quickbelt, -- 1572
		crafted = self.run.story.craftedWeapon, -- 1573
		equipped = self.equippedWeapon, -- 1574
		carry = self.carryOn -- 1575
	} -- 1575
	self.run.story.cp = self.checkpointSnap -- 1577
end -- 1561
function Play.prototype.applyCheckpointSnap(self, id) -- 1581
	local snap = self.run.story.cp -- 1582
	if snap == nil or snap.id ~= id then -- 1583
		return false -- 1584
	end -- 1584
	self.checkpointSnap = snap -- 1586
	local inv = self.run.inventory -- 1587
	inv.wood = snap.wood -- 1588
	inv.bell = snap.bell -- 1589
	inv.scrap = snap.scrap -- 1590
	inv.wedge = snap.wedge -- 1591
	inv.ammo = snap.ammo -- 1592
	inv.shield = snap.shield -- 1593
	inv.pass = snap.pass -- 1594
	inv.quickbelt = snap.quickbelt -- 1595
	self.run.story.craftedWeapon = snap.crafted -- 1596
	self.equippedWeapon = snap.equipped -- 1597
	self.run.story.equippedWeapon = snap.equipped -- 1598
	self.carryOn = snap.carry -- 1599
	self.run.story.carry = snap.carry -- 1600
	self.craftBench.active = false -- 1601
	self:syncCraftBench() -- 1602
	return true -- 1603
end -- 1581
function Play.prototype.restoreStory(self) -- 1606
	local story = self.run.story -- 1607
	if story == nil then -- 1608
		return -- 1609
	end -- 1609
	if story.maxHp > 0 then -- 1611
		self.maxHp = story.maxHp -- 1612
		self.hp = math.max( -- 1613
			1, -- 1613
			math.min(story.hp, story.maxHp) -- 1613
		) -- 1613
	end -- 1613
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1615
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1616
	end -- 1616
	self.storyRoute = story.route -- 1618
	self.storySettled = story.settled -- 1619
	self.hpAtGate = story.hpAtGate -- 1620
	self.maxHpAtGate = story.maxHpAtGate -- 1621
	self.handDone = story.handDone -- 1622
	self.lineSaid = story.lineSaid -- 1623
	self.tied = story.handDone -- 1624
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1625
	self.museumReturn = story.museumReturn -- 1626
	story.museumReturn = false -- 1627
	self.escortDone = story.escortDone -- 1628
	self:syncCraftBench() -- 1629
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1630
		self.cartAxle = self.room.cart.endX -- 1631
		self.cartDocked = true -- 1632
	end -- 1632
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1634
	self.waterSeen = story.segments.water_lantern == true -- 1636
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1638
		self:applyCheckpointSnap(self.checkpoint) -- 1639
	end -- 1639
	if self.room.key == "gatepath" and self.carryOn then -- 1642
		self.phase = "gatepath-carry" -- 1643
		self.pathDone = true -- 1644
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1645
	end -- 1645
	if self.room.key == "tower" and story.route == "soldier" then -- 1648
		self.carryOn = false -- 1649
		self.run.story.carry = false -- 1650
		self.player.w = SOLDIER_W -- 1651
		self.player.h = SOLDIER_H -- 1652
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1653
		self.partner = { -- 1654
			x = math.max(self.ox + 408, self.player.x - 24), -- 1655
			y = 0, -- 1656
			depth = 0, -- 1657
			depthSpeed = 0, -- 1658
			vx = 0, -- 1659
			vy = 0, -- 1660
			w = CHILD_W, -- 1661
			h = CHILD_H, -- 1662
			onGround = true, -- 1663
			facing = 1, -- 1664
			crouch = false, -- 1665
			rollT = 0, -- 1666
			covered = false, -- 1667
			alive = true -- 1668
		} -- 1668
	end -- 1668
	if self.room.key == "tower" then -- 1672
		if story.segments.tower_door == true then -- 1673
			self:openTowerDoor() -- 1674
		end -- 1674
		self.towerHanded = story.segments.tower_handover == true -- 1676
		self.deskHold = 0 -- 1677
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1678
			self.phase = story.phase -- 1679
			self.phaseTick = story.phaseTick -- 1680
			if story.phase == "tower-knock" then -- 1681
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1682
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1683
				self:writeTowerNames() -- 1684
			end -- 1684
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1686
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1687
				self.player.y = 0 -- 1688
				if story.route == "soldier" and self.partner.alive then -- 1689
					self.partner.x = self.player.x - 28 -- 1690
					self.partner.y = 0 -- 1691
					self.partner.facing = 1 -- 1692
				end -- 1692
			end -- 1692
		end -- 1692
	end -- 1692
	if self.room.key == "prologue" then -- 1698
		local ph = story.phase -- 1699
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1700
			self.phase = ph -- 1701
			self.phaseTick = story.phaseTick -- 1702
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1703
			self.player.y = 0 -- 1704
			self.player.depth = 0 -- 1705
			self.player.vx = 0 -- 1706
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1708
			self.partner.y = 0 -- 1709
			self.partner.depth = 0 -- 1710
			self.partner.vx = 0 -- 1711
			self.partner.alive = true -- 1712
			if ph == "prologue-follow" then -- 1713
				self.partner.crouch = false -- 1714
				self.partner.h = CHILD_H -- 1715
			else -- 1715
				self.partner.crouch = true -- 1717
				self.partner.h = CHILD_CROUCH_H -- 1718
			end -- 1718
			self.cam.x = self.player.x -- 1720
		end -- 1720
		return -- 1722
	end -- 1722
	if self.room.key ~= "gate" then -- 1724
		return -- 1725
	end -- 1725
	local ____temp_63 -- 1727
	if self.room.story == nil then -- 1727
		____temp_63 = nil -- 1727
	else -- 1727
		____temp_63 = self.room.story.gate -- 1727
	end -- 1727
	local g = ____temp_63 -- 1727
	if g == nil then -- 1728
		return -- 1729
	end -- 1729
	if story.phase == "gate-send" then -- 1732
		self.phase = "gate-send" -- 1733
		self.gateTick = g.holdTicks -- 1734
		self.gateSpawned = #GATE_WAVE_MARKS -- 1735
		self.enemies = {} -- 1736
		self.player.x = self.ox + g.doorX - 40 -- 1737
		self.player.y = 0 -- 1738
		self.player.depth = 0 -- 1739
		self.player.vx = 0 -- 1740
		self.player.vy = 0 -- 1741
		self.player.onGround = true -- 1742
		self.partner.x = self.ox + g.waitX -- 1743
		self.partner.y = 0 -- 1744
		self.partner.depth = 0 -- 1745
		self.partner.alive = true -- 1746
		self.cam.x = self.player.x -- 1747
		self.handTicks = 0 -- 1748
		self.handArmed = false -- 1749
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1750
		return -- 1751
	end -- 1751
	if not story.settled then -- 1753
		return -- 1754
	end -- 1754
	self.gateTick = g.holdTicks -- 1757
	self.gateSpawned = #GATE_WAVE_MARKS -- 1758
	self.enemies = {} -- 1759
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1760
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1761
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1762
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 1763
		self:swapToChild(g.doorX + 30) -- 1764
		self.countPrevMove = 0 -- 1765
		self.countArmed = false -- 1766
		return -- 1767
	end -- 1767
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1769
		self.phase = story.phase -- 1770
		self.countTick = ____exports.GATE_COUNT_END -- 1771
		self.gateCountDoneEmitted = true -- 1772
		self.phaseTick = story.phaseTick -- 1773
		self:swapToChild(g.doorX + 30) -- 1774
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1775
			0, -- 1775
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1775
		) -- 1775
		self.handArmed = false -- 1776
	end -- 1776
end -- 1606
function Play.prototype.buildWorld(self) -- 1781
	local room = self.room -- 1782
	self.boxes = {} -- 1783
	self.floors = {} -- 1784
	local i = 0 -- 1785
	do -- 1785
		i = 0 -- 1786
		while i < #room.floors do -- 1786
			local f = room.floors[i + 1] -- 1787
			local ____self_floors_69 = self.floors -- 1788
			local ____f_x0_65 = f.x0 -- 1789
			local ____f_x1_66 = f.x1 -- 1789
			local ____f_y_67 = f.y -- 1789
			local ____f_y_68 = f.y -- 1789
			local ____temp_64 -- 1790
			if room.depth == nil then -- 1790
				____temp_64 = nil -- 1790
			else -- 1790
				____temp_64 = f.depth -- 1790
			end -- 1790
			____self_floors_69[#____self_floors_69 + 1] = { -- 1788
				x0 = ____f_x0_65, -- 1789
				x1 = ____f_x1_66, -- 1789
				y0 = ____f_y_67, -- 1789
				y1 = ____f_y_68, -- 1789
				depth = ____temp_64 -- 1790
			} -- 1790
			i = i + 1 -- 1786
		end -- 1786
	end -- 1786
	do -- 1786
		i = 0 -- 1793
		while i < #room.solids do -- 1793
			local s = room.solids[i + 1] -- 1794
			if not s.decorative then -- 1795
				local ____self_boxes_81 = self.boxes -- 1800
				local ____s_x_72 = s.x -- 1801
				local ____temp_73 = s.x + s.w -- 1801
				local ____s_y_74 = s.y -- 1801
				local ____temp_75 = s.y + s.h -- 1801
				local ____temp_70 -- 1802
				if room.depth == nil then -- 1802
					____temp_70 = nil -- 1802
				else -- 1802
					____temp_70 = s.depth -- 1802
				end -- 1802
				local ____temp_76 = s.passable == true -- 1803
				local ____s_label_77 = s.label -- 1803
				local ____s_id_78 = s.id -- 1804
				local ____temp_79 = s.soft == true -- 1804
				local ____temp_80 = s.hidden == true -- 1804
				local ____temp_71 -- 1805
				if s.breakable == nil then -- 1805
					____temp_71 = nil -- 1805
				else -- 1805
					____temp_71 = __TS__ObjectAssign({}, s.breakable) -- 1805
				end -- 1805
				____self_boxes_81[#____self_boxes_81 + 1] = { -- 1800
					x0 = ____s_x_72, -- 1801
					x1 = ____temp_73, -- 1801
					y0 = ____s_y_74, -- 1801
					y1 = ____temp_75, -- 1801
					depth = ____temp_70, -- 1802
					passable = ____temp_76, -- 1803
					label = ____s_label_77, -- 1803
					id = ____s_id_78, -- 1804
					soft = ____temp_79, -- 1804
					hidden = ____temp_80, -- 1804
					breakable = ____temp_71, -- 1805
					interact = s.interact -- 1806
				} -- 1806
			end -- 1806
			i = i + 1 -- 1793
		end -- 1793
	end -- 1793
	local arch = room.arch -- 1810
	if arch.h > 0 then -- 1811
		local bottom = arch.y + arch.h -- 1812
		local ____self_boxes_86 = self.boxes -- 1813
		local ____arch_x0_83 = arch.x0 -- 1814
		local ____arch_x1_84 = arch.x1 -- 1814
		local ____temp_85 = bottom + (arch.thickness or 1) -- 1814
		local ____temp_82 -- 1815
		if room.depth == nil then -- 1815
			____temp_82 = nil -- 1815
		else -- 1815
			____temp_82 = arch.depth or room.depth -- 1815
		end -- 1815
		____self_boxes_86[#____self_boxes_86 + 1] = { -- 1813
			x0 = ____arch_x0_83, -- 1814
			x1 = ____arch_x1_84, -- 1814
			y0 = bottom, -- 1814
			y1 = ____temp_85, -- 1814
			depth = ____temp_82, -- 1815
			label = arch.label -- 1816
		} -- 1816
	end -- 1816
	do -- 1816
		i = 0 -- 1819
		while i < #room.stairs do -- 1819
			local st = room.stairs[i + 1] -- 1820
			local n = st.steps + 1 -- 1821
			local stepW = (st.x1 - st.x0) / n -- 1822
			local k = 0 -- 1823
			do -- 1823
				k = 0 -- 1824
				while k < n do -- 1824
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1825
					local x0 = st.x0 + stepW * k -- 1826
					local ____self_boxes_90 = self.boxes -- 1829
					local ____temp_88 = x0 + stepW -- 1830
					local ____temp_89 = -8 -- 1830
					local ____temp_87 -- 1831
					if room.depth == nil then -- 1831
						____temp_87 = nil -- 1831
					else -- 1831
						____temp_87 = st.depth -- 1831
					end -- 1831
					____self_boxes_90[#____self_boxes_90 + 1] = { -- 1829
						x0 = x0, -- 1830
						x1 = ____temp_88, -- 1830
						y0 = ____temp_89, -- 1830
						y1 = y, -- 1830
						depth = ____temp_87, -- 1831
						passable = true, -- 1832
						crouchStep = st.crouchStep -- 1832
					} -- 1832
					k = k + 1 -- 1824
				end -- 1824
			end -- 1824
			i = i + 1 -- 1819
		end -- 1819
	end -- 1819
end -- 1781
function Play.prototype.setupCampaign(self) -- 1842
	local wr = self.room -- 1843
	local c = wr.campaign -- 1844
	if c == nil then -- 1845
		return -- 1846
	end -- 1846
	self.roomStartTick = self.run.ticks -- 1848
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1849
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1851
		self.run.joined = true -- 1853
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1854
		local ____self_run_95 = self.run -- 1856
		local ____temp_94 -- 1856
		if wr.key == "s2-drygoods" then -- 1856
			local ____temp_93 = self.run.route ~= "drygoods" -- 1857
			if not ____temp_93 then -- 1857
				local ____opt_91 = self.run.props.s2_board -- 1857
				____temp_93 = (____opt_91 and ____opt_91.broken) == true -- 1857
			end -- 1857
			____temp_94 = ____temp_93 -- 1857
		else -- 1857
			____temp_94 = wr.key == "c1-yard" and self.run.c1Latch -- 1858
		end -- 1858
		____self_run_95.joined = ____temp_94 -- 1856
	end -- 1856
	local x = wr.minX + 60 -- 1860
	local y = 0 -- 1861
	local depth = 0 -- 1862
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1863
		x = wr.minX + 210 -- 1864
		depth = -32 -- 1865
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1866
		x = wr.minX + 40 -- 1867
		y = 32 -- 1868
		depth = 32 -- 1869
	end -- 1869
	self.player = { -- 1871
		x = x, -- 1872
		y = y, -- 1872
		depth = depth, -- 1872
		depthSpeed = 0, -- 1872
		vx = 0, -- 1872
		vy = 0, -- 1872
		w = SOLDIER_W, -- 1873
		h = SOLDIER_H, -- 1873
		onGround = y <= 0, -- 1873
		facing = 1, -- 1873
		crouch = false, -- 1873
		rollT = 0, -- 1873
		covered = false, -- 1873
		alive = true -- 1873
	} -- 1873
	self.coyoteT = 0 -- 1875
	self.jumpBufT = 0 -- 1876
	self.playerJumped = false -- 1877
	self.jumpCutActive = false -- 1878
	self.partner = { -- 1879
		x = x + 60, -- 1880
		y = y, -- 1880
		depth = depth, -- 1880
		depthSpeed = 0, -- 1880
		vx = 0, -- 1880
		vy = 0, -- 1880
		w = CHILD_W, -- 1881
		h = CHILD_H, -- 1881
		onGround = y <= 0, -- 1881
		facing = 1, -- 1881
		crouch = false, -- 1881
		rollT = 0, -- 1881
		covered = false, -- 1881
		alive = true -- 1881
	} -- 1881
	self.cam.x = x -- 1883
	self.cam.y = y + CAM_LOOK_UP -- 1884
	self.phase = "run" -- 1885
	self.hp = self.maxHp -- 1886
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1887
		if self.run.story.talents == nil then -- 1888
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1889
		end -- 1889
		local st = self.run.story.talents -- 1891
		local variants = ESCORT_VARIANTS[wr.key] -- 1892
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1893
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1894
		else -- 1894
			st.variant = 0 -- 1896
		end -- 1896
		if wr.key == "escort3" then -- 1900
			if st.room ~= "escort3" then -- 1901
				st.room = "escort3" -- 1902
				st.deferred = true -- 1903
				st.offers = {} -- 1904
			end -- 1904
		else -- 1904
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1907
		end -- 1907
	end -- 1907
	self:buildEnemies() -- 1910
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1911
	local i = 0 -- 1912
	do -- 1912
		i = 0 -- 1913
		while i < #self.boxes do -- 1913
			do -- 1913
				local b = self.boxes[i + 1] -- 1914
				if b.id == nil then -- 1915
					goto __continue233 -- 1916
				end -- 1916
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1919
					b.broken = true -- 1920
					goto __continue233 -- 1921
				end -- 1921
				local st = self.run.props[b.id] -- 1923
				if st ~= nil then -- 1924
					b.broken = st.broken -- 1925
					local ____temp_96 -- 1926
					if b.breakable == nil then -- 1926
						____temp_96 = nil -- 1926
					else -- 1926
						____temp_96 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1926
					end -- 1926
					b.breakable = ____temp_96 -- 1926
					b.hidden = b.hidden == true and st.revealed ~= true -- 1927
					if b.hidden then -- 1928
						b.broken = true -- 1929
					end -- 1929
				elseif b.hidden == true then -- 1931
					b.broken = true -- 1933
				end -- 1933
			end -- 1933
			::__continue233:: -- 1933
			i = i + 1 -- 1913
		end -- 1913
	end -- 1913
	if wr.cart.bodyW > 0 then -- 1936
		self.cartAxle = wr.cart.startX -- 1937
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1938
			self.cartAxle = wr.cart.endX -- 1939
			self.cartDocked = true -- 1940
		end -- 1940
	end -- 1940
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1943
end -- 1842
function Play.prototype.log(self, line) -- 1946
	local ____self_run_log_97 = self.run.log -- 1947
	____self_run_log_97[#____self_run_log_97 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1947
	if #self.run.log > 120 then -- 1948
		table.remove(self.run.log, 1) -- 1949
	end -- 1949
end -- 1946
function Play.prototype.buildEnemies(self) -- 1953
	self.enemies = {} -- 1954
	if self.isCampaign then -- 1955
		local variants = ESCORT_VARIANTS[self.room.key] -- 1956
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1957
		local ____useVariant_101 -- 1962
		if useVariant then -- 1962
			local ____temp_100 = #variants - 1 -- 1963
			local ____opt_98 = self.run.story.talents -- 1963
			____useVariant_101 = math.max( -- 1963
				0, -- 1963
				math.min(____temp_100, ____opt_98 and ____opt_98.variant or 0) -- 1963
			) -- 1963
		else -- 1963
			____useVariant_101 = 0 -- 1964
		end -- 1964
		local vIdx = ____useVariant_101 -- 1962
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1965
		local i = 0 -- 1966
		do -- 1966
			i = 0 -- 1967
			while i < #spawnList do -- 1967
				local sp = spawnList[i + 1] -- 1968
				local kind = sp.kind or "gunner" -- 1969
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1970
				local sx = useVariant and self.ox + sp.x or sp.x -- 1971
				local ____self_enemies_102 = self.enemies -- 1972
				____self_enemies_102[#____self_enemies_102 + 1] = { -- 1972
					x = sx, -- 1973
					y = sp.y, -- 1973
					depth = sp.depth, -- 1973
					w = 26, -- 1973
					h = sp.h, -- 1973
					alive = true, -- 1973
					hitT = 0, -- 1973
					warnT = 0, -- 1973
					fireCd = 40, -- 1973
					kind = kind, -- 1974
					shieldHp = hp, -- 1974
					shieldHpMax = hp, -- 1974
					drop = sp.drop or "none", -- 1974
					homeX = sx, -- 1975
					swingT = 0, -- 1975
					awake = false, -- 1975
					squad = i -- 1975
				} -- 1975
				i = i + 1 -- 1967
			end -- 1967
		end -- 1967
		return -- 1978
	end -- 1978
	if self.room.key == "checkpoint" then -- 1980
		local ____self_enemies_103 = self.enemies -- 1981
		____self_enemies_103[#____self_enemies_103 + 1] = { -- 1981
			x = self.ox + 430, -- 1981
			y = 0, -- 1981
			w = 26, -- 1981
			h = 84, -- 1981
			alive = true, -- 1981
			hitT = 0, -- 1981
			warnT = 0, -- 1981
			fireCd = 0 -- 1981
		} -- 1981
		local ____self_enemies_104 = self.enemies -- 1982
		____self_enemies_104[#____self_enemies_104 + 1] = { -- 1982
			x = self.ox + 505, -- 1982
			y = 0, -- 1982
			w = 26, -- 1982
			h = 84, -- 1982
			alive = true, -- 1982
			hitT = 0, -- 1982
			warnT = 0, -- 1982
			fireCd = 0 -- 1982
		} -- 1982
		return -- 1983
	end -- 1983
	if self.room.key == "street" then -- 1985
		local ____self_enemies_105 = self.enemies -- 1987
		____self_enemies_105[#____self_enemies_105 + 1] = { -- 1987
			x = self.ox + 340, -- 1987
			y = 0, -- 1987
			w = 26, -- 1987
			h = 84, -- 1987
			alive = true, -- 1987
			hitT = 0, -- 1987
			warnT = 0, -- 1987
			fireCd = 0 -- 1987
		} -- 1987
		local ____self_enemies_106 = self.enemies -- 1988
		____self_enemies_106[#____self_enemies_106 + 1] = { -- 1988
			x = self.ox + 560, -- 1988
			y = 0, -- 1988
			w = 26, -- 1988
			h = 84, -- 1988
			alive = true, -- 1988
			hitT = 0, -- 1988
			warnT = 0, -- 1988
			fireCd = 0 -- 1988
		} -- 1988
	end -- 1988
end -- 1953
function Play.prototype.emit(self, name, data) -- 1994
	local ____self_events_107 = self.events -- 1995
	____self_events_107[#____self_events_107 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1995
	self.eventSeq = self.eventSeq + 1 -- 1996
	if #self.events > 256 then -- 1997
		table.remove(self.events, 1) -- 1998
	end -- 1998
end -- 1994
function Play.prototype.drainEvents(self) -- 2006
	local out = self.events -- 2007
	self.events = {} -- 2008
	return out -- 2009
end -- 2006
function Play.prototype.adoptEvents(self, events) -- 2018
	if #events == 0 then -- 2019
		return -- 2020
	end -- 2020
	local keep = {} -- 2022
	local i = 0 -- 2023
	do -- 2023
		i = 0 -- 2024
		while i < #events do -- 2024
			do -- 2024
				local e = events[i + 1] -- 2025
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2026
					goto __continue255 -- 2027
				end -- 2027
				keep[#keep + 1] = e -- 2029
			end -- 2029
			::__continue255:: -- 2029
			i = i + 1 -- 2024
		end -- 2024
	end -- 2024
	if #keep == 0 then -- 2031
		return -- 2032
	end -- 2032
	self.events = __TS__ArrayConcat(keep, self.events) -- 2034
	do -- 2034
		i = 0 -- 2035
		while i < #self.events do -- 2035
			self.events[i + 1].seq = i -- 2036
			i = i + 1 -- 2035
		end -- 2035
	end -- 2035
	self.eventSeq = #self.events -- 2038
end -- 2018
function Play.prototype.talentRank(self, talent) -- 2041
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2042
		return self.run.story.talents.ranks[talent] or 0 -- 2043
	end -- 2043
	return 0 -- 2045
end -- 2041
function Play.prototype.reloadNeedTicks(self) -- 2049
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2050
end -- 2049
function Play.prototype.getStoryTalentOffers(self) -- 2054
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2055
		return {} -- 2056
	end -- 2056
	local st = self.run.story.talents -- 2058
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 2059
end -- 2054
function Play.prototype.getStoryTalentRanks(self) -- 2063
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2064
		return nil -- 2065
	end -- 2065
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2067
end -- 2063
function Play.prototype.getEscortAttempt(self) -- 2071
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2072
end -- 2071
function Play.prototype.chooseTalent(self, slot) -- 2075
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2076
		return false -- 2077
	end -- 2077
	local st = self.run.story.talents -- 2079
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2080
	if st == nil or talent == nil then -- 2081
		return false -- 2082
	end -- 2082
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2084
	st.offers = {} -- 2085
	self.talentModalActive = false -- 2086
	local extraMsg = "" -- 2087
	if talent == "vitality" then -- 2088
		self.maxHp = self.maxHp + 1 -- 2089
		self.hp = self.hp + 1 -- 2090
		self.run.story.maxHp = self.maxHp -- 2091
		self.run.story.hp = self.hp -- 2092
	elseif talent == "salvage" then -- 2093
		local inv = self.run.inventory -- 2094
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2095
			inv.wood = inv.wood + 1 -- 2096
			extraMsg = " · 得木纹筹×1" -- 2097
		else -- 2097
			inv.bell = inv.bell + 1 -- 2099
			extraMsg = " · 得铃纹筹×1" -- 2100
		end -- 2100
		self:syncCraftBench() -- 2102
	end -- 2102
	self.sessionDirty = true -- 2104
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2105
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2106
	return true -- 2107
end -- 2075
function Play.prototype.beginReload(self) -- 2114
	self.reloadT = self:reloadTicks() -- 2115
	local camp = self.room.campaign -- 2116
	if camp ~= nil and camp.reloadPuzzle == true then -- 2117
		self:openReloadPuzzle() -- 2118
	end -- 2118
end -- 2114
function Play.prototype.openReloadPuzzle(self) -- 2123
	self.jumpBufT = 0 -- 2124
	self.reloadOpen = true -- 2125
	self.reloadAnswerTicks = 0 -- 2126
	self.reloadWorldTicks = 0 -- 2127
	self.reloadPath = {RELOAD_START} -- 2128
	self.reloadPendingEffect = "" -- 2129
	self.reloadTryCount = self.reloadTryCount + 1 -- 2130
	self:emit( -- 2131
		"reloadOpen", -- 2131
		{ -- 2131
			tryCount = self.reloadTryCount, -- 2131
			needTicks = self:reloadNeedTicks() -- 2131
		} -- 2131
	) -- 2131
end -- 2123
function Play.prototype.closeReloadPuzzle(self) -- 2135
	self.reloadOpen = false -- 2136
	self.reloadAnswerTicks = 0 -- 2137
	self.reloadWorldTicks = 0 -- 2138
	self.reloadPath = {RELOAD_START} -- 2139
	self.reloadPendingEffect = "" -- 2140
end -- 2135
function Play.prototype.reloadTapNode(self, node) -- 2147
	if not self.reloadOpen then -- 2148
		return -- 2149
	end -- 2149
	local path = self.reloadPath -- 2151
	local last = path[#path] -- 2152
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2153
		self.reloadPath = {RELOAD_START} -- 2154
		self:emit("reloadInvalid", {node = node, at = last}) -- 2155
		return -- 2156
	end -- 2156
	path[#path + 1] = node -- 2158
	if node ~= RELOAD_TARGET then -- 2159
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2160
		return -- 2161
	end -- 2161
	if not reloadPathValid(path) then -- 2163
		self.reloadPath = {RELOAD_START} -- 2164
		self:emit("reloadInvalid", {node = node, at = last}) -- 2165
		return -- 2166
	end -- 2166
	self.reloadPendingEffect = reloadEffectOf(path) -- 2168
	self.reloadOpen = false -- 2169
	self.reloadT = 0 -- 2170
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2171
	self:flashSet( -- 2174
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2174
		1.4 -- 2174
	) -- 2174
end -- 2147
function Play.prototype.consumeReloadEffect(self) -- 2178
	local e = self.reloadPendingEffect -- 2179
	if e ~= "" then -- 2180
		self.reloadPendingEffect = "" -- 2181
	end -- 2181
	return e -- 2183
end -- 2178
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2190
	if count == nil then -- 2190
		count = 1 -- 2190
	end -- 2190
	if delayTicks == nil then -- 2190
		delayTicks = 60 -- 2190
	end -- 2190
	local best = -1 -- 2191
	local bestD = 1000000000 -- 2192
	local i = 0 -- 2193
	local woken = {} -- 2194
	local n = 0 -- 2195
	while n < count do -- 2196
		best = -1 -- 2197
		bestD = 1000000000 -- 2198
		do -- 2198
			i = 0 -- 2199
			while i < #self.enemies do -- 2199
				do -- 2199
					if woken[i] == true then -- 2200
						goto __continue289 -- 2201
					end -- 2201
					local e = self.enemies[i + 1] -- 2203
					if not e.alive then -- 2204
						goto __continue289 -- 2205
					end -- 2205
					local d = math.abs(e.x - from.x) -- 2207
					if d < bestD then -- 2208
						bestD = d -- 2209
						best = i -- 2210
					end -- 2210
				end -- 2210
				::__continue289:: -- 2210
				i = i + 1 -- 2199
			end -- 2199
		end -- 2199
		if best < 0 then -- 2213
			break -- 2214
		end -- 2214
		woken[best] = true -- 2216
		local e = self.enemies[best + 1] -- 2217
		e.awake = true -- 2218
		e.warnT = 0 -- 2219
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2220
		n = n + 1 -- 2221
	end -- 2221
	if n == 0 then -- 2223
		return -- 2224
	end -- 2224
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2226
end -- 2190
function Play.prototype.reloadTicks(self) -- 2229
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2230
end -- 2229
function Play.prototype.update(self, dt, input) -- 2233
	self:syncCraftBench() -- 2234
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2235
		self:closeCraftBench() -- 2236
		return -- 2237
	end -- 2237
	if input.pause.pressed then -- 2239
		self.paused = not self.paused -- 2240
	end -- 2240
	if self.flashT > 0 then -- 2242
		self.flashT = self.flashT - dt -- 2243
		if self.flashT <= 0 then -- 2244
			self.flash = "" -- 2245
		end -- 2245
	end -- 2245
	if self.traceT > 0 then -- 2248
		self.traceT = self.traceT - dt -- 2249
		if self.traceT <= 0 then -- 2250
			self.trace = nil -- 2251
		end -- 2251
	end -- 2251
	if self.paused then -- 2254
		self:updateCamera(dt) -- 2255
		return -- 2256
	end -- 2256
	if self.escortFailed then -- 2259
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2260
		self:updateCamera(dt) -- 2261
		return -- 2262
	end -- 2262
	if self.craftBench.active then -- 2266
		self:updateCamera(dt) -- 2267
		return -- 2268
	end -- 2268
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2271
		self:updateCamera(dt) -- 2272
		return -- 2273
	end -- 2273
	if self.storyDialogJustClosedT > 0 then -- 2275
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2276
	end -- 2276
	if self:isStoryDialogActive() then -- 2279
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2280
		if input.interact.pressed or input.jump.pressed or input.fire.pressed then -- 2281
			self:advanceStoryDialog() -- 2282
		end -- 2282
		self:updateCamera(dt) -- 2284
		return -- 2285
	end -- 2285
	if self.reloadOpen then -- 2290
		local needTicks = self:reloadNeedTicks() -- 2291
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2292
		if self.reloadAnswerTicks > needTicks then -- 2293
			self.reloadOpen = false -- 2294
			self.reloadPendingEffect = "" -- 2295
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2296
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2297
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2298
			self:updateCamera(dt) -- 2299
			return -- 2300
		else -- 2300
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2302
		end -- 2302
	end -- 2302
	self.ticks = self.ticks + 1 -- 2306
	if self.invulnT > 0 then -- 2309
		self.invulnT = self.invulnT - 1 -- 2310
	end -- 2310
	if self.isCampaign then -- 2312
		local ____self_run_108, ____ticks_109 = self.run, "ticks" -- 2313
		____self_run_108[____ticks_109] = ____self_run_108[____ticks_109] + 1 -- 2313
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2314
	end -- 2314
	local p = self.player -- 2316
	self:stepPlayer(p, dt, input) -- 2317
	self:refreshCover(p, input) -- 2319
	if self.carryOn then -- 2320
		self:carryPose() -- 2321
	end -- 2321
	if self.isCampaign then -- 2323
		self:stepCampaign(dt, input) -- 2324
		if not self.carryOn then -- 2325
			self:stepCampaignPartner(dt) -- 2326
		end -- 2326
	end -- 2326
	self:stepEnemies(dt, input) -- 2331
	if not self.isCampaign then -- 2332
		self:stepStory(dt, input) -- 2333
		self:stepEscort(dt, input) -- 2334
		self:stepVillage(dt, input) -- 2335
		self:stepChase(dt, input) -- 2336
		self:stepInteract(dt, input) -- 2337
	end -- 2337
	self:updateGate() -- 2339
	if self.tutorialDirector ~= nil then -- 2340
		self.tutorialDirector:update(self, dt) -- 2341
	end -- 2341
	self:updateCamera(dt) -- 2343
	self:syncStory() -- 2345
end -- 2233
function Play.prototype.isEnemyLineClear(self, index) -- 2349
	local e = self.enemies[index + 1] -- 2350
	if e == nil or not e.alive then -- 2351
		return false -- 2352
	end -- 2352
	if self.reloadPendingEffect == "light" then -- 2354
		return true -- 2355
	end -- 2355
	local a = self.player -- 2357
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2358
	local muzzleY = a.y + a.h * 0.72 -- 2359
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 2360
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2361
	local tx = e.x -- 2362
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 2363
	local targetDepth = e.depth or 0 -- 2364
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 2365
	local dx = tx - ox -- 2366
	local dy = ty - oy -- 2367
	local dist = math.sqrt(dx * dx + dy * dy) -- 2368
	if dist < 1 then -- 2369
		return true -- 2370
	end -- 2370
	local ndx = dx / dist -- 2372
	local ndy = dy / dist -- 2373
	local dDepth = (targetDepth - a.depth) / dist -- 2374
	local solid = self:raycastSolid({ -- 2375
		x = ox, -- 2376
		y = muzzleY, -- 2377
		dx = ndx, -- 2378
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2379
		depth = a.depth, -- 2380
		dDepth = dDepth -- 2381
	}) -- 2381
	return solid.t < 0 or solid.t >= dist - 8 -- 2383
end -- 2349
function Play.prototype.isUnderLowCeiling(self) -- 2387
	return self.childMode and self:needsCrouch(self.player) -- 2388
end -- 2387
function Play.prototype.canUseAmmoPack(self) -- 2392
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2393
end -- 2392
function Play.prototype.useAmmoPack(self) -- 2398
	if not self:canUseAmmoPack() then -- 2399
		return false -- 2400
	end -- 2400
	local inv = self.run.inventory -- 2402
	self.reloadT = 0 -- 2403
	self:closeReloadPuzzle() -- 2404
	inv.ammo = inv.ammo - 1 -- 2405
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2406
	self:log("用备用弹包") -- 2407
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2408
	return true -- 2409
end -- 2398
function Play.prototype.needsCrouch(self, a) -- 2413
	for ____, box in ipairs(self.boxes) do -- 2414
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2415
			return true -- 2419
		end -- 2419
	end -- 2419
	return false -- 2422
end -- 2413
function Play.prototype.coverAt(self, a) -- 2429
	local best = nil -- 2430
	local bestGap = 24 -- 2431
	local half = a.w / 2 -- 2432
	local i = 0 -- 2433
	do -- 2433
		i = 0 -- 2434
		while i < #self.boxes do -- 2434
			do -- 2434
				local b = self.boxes[i + 1] -- 2435
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2436
					goto __continue335 -- 2437
				end -- 2437
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2439
					goto __continue335 -- 2440
				end -- 2440
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2442
				if gap < bestGap then -- 2443
					bestGap = gap -- 2444
					best = b -- 2445
				end -- 2445
			end -- 2445
			::__continue335:: -- 2445
			i = i + 1 -- 2434
		end -- 2434
	end -- 2434
	return best -- 2448
end -- 2429
function Play.prototype.nearCover(self, a) -- 2451
	return self:coverAt(a) ~= nil -- 2452
end -- 2451
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2456
	if enemy == nil then -- 2457
		return false -- 2458
	end -- 2458
	local fromRight = enemy.x >= a.x -- 2460
	local edge = fromRight and b.x0 or b.x1 -- 2461
	local ____fromRight_110 -- 2462
	if fromRight then -- 2462
		____fromRight_110 = edge >= a.x - 0.001 and edge <= enemy.x -- 2462
	else -- 2462
		____fromRight_110 = edge <= a.x + 0.001 and edge >= enemy.x -- 2463
	end -- 2463
	local between = ____fromRight_110 -- 2462
	local separation = enemy.x - a.x -- 2464
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2465
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2466
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2467
end -- 2456
function Play.prototype.nearestEnemy(self, a) -- 2470
	local best -- 2471
	local bestD = 1000000000 -- 2472
	local i = 0 -- 2473
	do -- 2473
		i = 0 -- 2474
		while i < #self.enemies do -- 2474
			do -- 2474
				local e = self.enemies[i + 1] -- 2475
				if not e.alive then -- 2476
					goto __continue344 -- 2477
				end -- 2477
				local d = math.abs(e.x - a.x) -- 2479
				if d < bestD then -- 2480
					bestD = d -- 2481
					best = e -- 2482
				end -- 2482
			end -- 2482
			::__continue344:: -- 2482
			i = i + 1 -- 2474
		end -- 2474
	end -- 2474
	return best -- 2485
end -- 2470
function Play.prototype.refreshCover(self, a, input) -- 2489
	if self.childMode then -- 2490
		self.coverNear = false -- 2491
		self.coverHug = false -- 2492
		self.coverEntity = "" -- 2493
		self.coverBlocking = false -- 2494
		a.covered = false -- 2495
		return -- 2496
	end -- 2496
	local b = self:coverAt(a) -- 2498
	self.coverNear = b ~= nil -- 2499
	a.covered = self.coverNear and input.cover.held -- 2500
	self.coverHug = a.covered -- 2501
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2502
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2503
		b, -- 2503
		a, -- 2503
		self:nearestEnemy(a) -- 2503
	) -- 2503
end -- 2489
function Play.prototype.cartHandleInReach(self, a) -- 2507
	if a == nil then -- 2507
		a = self.player -- 2507
	end -- 2507
	local c = self.room.cart -- 2508
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2509
		return false -- 2510
	end -- 2510
	local handleX = self.cartAxle + c.handleOffset -- 2512
	local ____table_childMode_111 -- 2513
	if self.childMode then -- 2513
		____table_childMode_111 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2514
	else -- 2514
		____table_childMode_111 = inReachDepth(a.depth, c.depth or 0) -- 2515
	end -- 2515
	local depthOk = ____table_childMode_111 -- 2513
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2516
end -- 2507
function Play.prototype.nearLowLedge(self, a, facing) -- 2521
	if facing == nil then -- 2521
		facing = a.facing -- 2521
	end -- 2521
	local reach = 26 -- 2522
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2523
	local x1 = x0 + reach -- 2524
	local i = 0 -- 2525
	do -- 2525
		i = 0 -- 2526
		while i < #self.boxes do -- 2526
			do -- 2526
				local b = self.boxes[i + 1] -- 2527
				if b.passable or b.broken or b.hidden or b.soft then -- 2528
					goto __continue353 -- 2528
				end -- 2528
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2529
					goto __continue353 -- 2530
				end -- 2530
				local rise = b.y1 - a.y -- 2532
				if rise > 0 and rise <= LEDGE_RISE then -- 2533
					return true -- 2534
				end -- 2534
			end -- 2534
			::__continue353:: -- 2534
			i = i + 1 -- 2526
		end -- 2526
	end -- 2526
	return false -- 2537
end -- 2521
function Play.prototype.stepPlayer(self, a, dt, input) -- 2540
	a.depthSpeed = 0 -- 2541
	if not a.alive then -- 2542
		return -- 2543
	end -- 2543
	local isChild = self.childMode -- 2545
	local lowArch = isChild and self:needsCrouch(a) -- 2547
	if self:storyLocked() then -- 2549
		a.vx = 0 -- 2550
		a.crouch = isChild and lowArch -- 2551
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2552
		self.coyoteT = 0 -- 2553
		self.jumpBufT = 0 -- 2554
		self.playerJumped = false -- 2555
		self.jumpCutActive = false -- 2556
		self:fallY(a, dt) -- 2557
		return -- 2558
	end -- 2558
	if not isChild and self.escort.state == "calming" then -- 2561
		a.crouch = false -- 2562
		a.h = SOLDIER_H -- 2563
		a.vx = 0 -- 2564
		self.coyoteT = 0 -- 2565
		self.jumpBufT = 0 -- 2566
		self.playerJumped = false -- 2567
		self.jumpCutActive = false -- 2568
		self:fallY(a, dt) -- 2569
		return -- 2570
	end -- 2570
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2572
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2573
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2574
	local nearCover = not isChild and self:nearCover(a) -- 2575
	a.covered = nearCover and input.cover.held -- 2576
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2578
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2579
	if a.onGround then -- 2582
		self.coyoteT = 0.09 -- 2583
		self.playerJumped = false -- 2584
		self.jumpCutActive = false -- 2585
	else -- 2585
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2587
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2588
			self.jumpCutActive = true -- 2589
		end -- 2589
	end -- 2589
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2592
		self.jumpBufT = 0 -- 2593
	elseif input.jump.pressed then -- 2594
		self.jumpBufT = 0.1 -- 2595
		self.bufferedJumpReleased = input.jump.released -- 2596
	else -- 2596
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2598
		if self.jumpBufT > 0 and input.jump.released then -- 2599
			self.bufferedJumpReleased = true -- 2599
		end -- 2599
	end -- 2599
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2604
		a.rollT = 0 -- 2604
	end -- 2604
	if a.rollT > 0 then -- 2605
		if a.rollT <= 0.075 then -- 2606
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 2607
				a.rollT = 0 -- 2608
				self.jumpBufT = 0 -- 2609
				self:shoot(a) -- 2610
				return -- 2611
			end -- 2611
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2613
				a.rollT = 0 -- 2614
				a.vy = SOLDIER_JUMP -- 2615
				a.onGround = false -- 2616
				self.coyoteT = 0 -- 2617
				self.jumpBufT = 0 -- 2618
				self.playerJumped = true -- 2619
				self.jumpCutActive = self.bufferedJumpReleased -- 2620
				self:flashSet("翻上去", 0.3) -- 2621
				return -- 2622
			end -- 2622
		end -- 2622
		local rollStep = math.min(dt, a.rollT) -- 2625
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2626
		local curveMul = 1.28 - 0.56 * progress -- 2627
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2628
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2629
		a.vx = a.facing * rollSpd * curveMul -- 2630
		self:slideX(a, a.vx * rollStep) -- 2631
		self:clampGateIdleBarrier(a) -- 2632
		self:fallY(a, dt, true) -- 2633
		if a.rollT <= 0 then -- 2634
			self:flashSet("翻滚结束", 0.5) -- 2635
		end -- 2635
		return -- 2637
	end -- 2637
	if not isChild and self.jumpBufT > 0 then -- 2640
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2641
		local vault = self:nearLowLedge(a, facing) -- 2642
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2643
		if canVault then -- 2644
			a.facing = facing -- 2645
			self.jumpBufT = 0 -- 2646
			a.vy = SOLDIER_JUMP -- 2647
			a.onGround = false -- 2648
			self.coyoteT = 0 -- 2649
			self.playerJumped = true -- 2650
			self.jumpCutActive = self.bufferedJumpReleased -- 2651
			self:flashSet("翻上去", 0.3) -- 2652
			return -- 2653
		end -- 2653
		if a.onGround then -- 2655
			a.facing = facing -- 2656
			self.jumpBufT = 0 -- 2657
			a.rollT = ROLL_TIME -- 2658
			self:flashSet("翻滚", 0.3) -- 2659
			return -- 2660
		end -- 2660
	end -- 2660
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2664
	if isChild then -- 2665
		if input.cover.held then -- 2666
			speed = CHILD_SLOW -- 2667
		end -- 2667
		if a.crouch then -- 2669
			speed = CHILD_SLOW -- 2670
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2671
			speed = CHILD_SPEED * 1.22 -- 2674
		end -- 2674
	else -- 2674
		if self:isEscortRoom() then -- 2677
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2678
		end -- 2678
		if a.covered then -- 2680
			speed = speed * 0.45 -- 2681
		end -- 2681
	end -- 2681
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2686
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2687
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2689
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2690
	if dir ~= 0 then -- 2691
		a.facing = dir > 0 and 1 or -1 -- 2692
	end -- 2692
	local targetVx = dir * speed * diagonal -- 2695
	if handsBusy then -- 2696
		a.vx = 0 -- 2697
	elseif dir ~= 0 then -- 2698
		local reversing = a.vx * targetVx < -1 -- 2699
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2700
		local maxStep = speed / rampTime * dt -- 2701
		local diffVx = targetVx - a.vx -- 2702
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2703
	else -- 2703
		local stopTime = a.onGround and 0.04 or 0.08 -- 2705
		local maxDecel = speed / stopTime * dt -- 2706
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2707
	end -- 2707
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2711
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2712
		a.vy = CHILD_JUMP -- 2713
		a.onGround = false -- 2714
		self.coyoteT = 0 -- 2715
		self.jumpBufT = 0 -- 2716
		self.playerJumped = true -- 2717
		self.jumpCutActive = self.bufferedJumpReleased -- 2718
		self:flashSet("跳", 0.25) -- 2719
	end -- 2719
	local previousDepth = a.depth -- 2723
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 2724
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 2725
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2726
	self:slideX(a, a.vx * dt) -- 2727
	self:clampGateIdleBarrier(a) -- 2728
	self:fallY(a, dt, true) -- 2729
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 2732
		self:shoot(a) -- 2733
	end -- 2733
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2736
	local ____temp_114 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2737
	if ____temp_114 then -- 2737
		local ____opt_112 = self.room.campaign -- 2738
		____temp_114 = (____opt_112 and ____opt_112.reloadPuzzle) == true -- 2737
	end -- 2737
	if ____temp_114 and wantManualReload then -- 2737
		input.uiRightPressed = false -- 2739
		self:beginReload() -- 2740
	end -- 2740
end -- 2540
function Play.prototype.clampGateIdleBarrier(self, a) -- 2745
	if self.room.key ~= "gate" or self.phase ~= "gate-idle" then -- 2746
		return -- 2747
	end -- 2747
	local limitX = self.ox + 820 -- 2749
	if a.x > limitX then -- 2750
		a.x = limitX -- 2751
		a.vx = math.min(0, a.vx) -- 2752
		if self.gateBarrierFlashCd <= 0 then -- 2753
			self.gateBarrierFlashCd = 150 -- 2754
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 2755
		end -- 2755
	end -- 2755
end -- 2745
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 2761
	if probeDepth == nil then -- 2761
		probeDepth = a.depth -- 2761
	end -- 2761
	if dir == 0 or self.room.depth == nil then -- 2762
		return nil -- 2763
	end -- 2763
	local half = a.w / 2 -- 2765
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 2766
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 2767
	do -- 2767
		local i = 0 -- 2768
		while i < #self.boxes do -- 2768
			do -- 2768
				local b = self.boxes[i + 1] -- 2769
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 2770
					goto __continue398 -- 2771
				end -- 2771
				if b.y1 - a.y <= 46 then -- 2773
					goto __continue398 -- 2774
				end -- 2774
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2776
					goto __continue398 -- 2777
				end -- 2777
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 2779
					goto __continue398 -- 2780
				end -- 2780
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 2782
					goto __continue398 -- 2783
				end -- 2783
				return b -- 2785
			end -- 2785
			::__continue398:: -- 2785
			i = i + 1 -- 2768
		end -- 2768
	end -- 2768
	return nil -- 2787
end -- 2761
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 2791
	local road = self.room.depth -- 2792
	if road == nil or blocker.depth == nil then -- 2793
		return nil -- 2794
	end -- 2794
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 2796
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 2797
	local canFront = frontLane >= road.min -- 2798
	local canBack = backLane <= road.max -- 2799
	if not canFront and not canBack then -- 2800
		return nil -- 2801
	end -- 2801
	if canFront and canBack then -- 2803
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 2804
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 2805
		return frontCost <= backCost and frontLane or backLane -- 2806
	end -- 2806
	return canFront and frontLane or backLane -- 2808
end -- 2791
function Play.prototype.stepPartner(self, p, dt) -- 2812
	local a = self.partner -- 2813
	if not a.alive then -- 2814
		return -- 2815
	end -- 2815
	a.crouch = false -- 2817
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2818
	a.vx = 0 -- 2819
	a.depthSpeed = 0 -- 2820
	self:fallY(a, dt) -- 2821
end -- 2812
function Play.prototype.stepEscort(self, dt, input) -- 2828
	local a = self.partner -- 2829
	a.depthSpeed = 0 -- 2830
	if not a.alive then -- 2831
		return -- 2832
	end -- 2832
	if self.room.key == "gatepath" then -- 2834
		if self.carryOn then -- 2836
			return -- 2837
		end -- 2837
		local p = self.player -- 2840
		a.depth = p.depth -- 2841
		a.facing = p.facing -- 2842
		a.crouch = false -- 2843
		a.h = CHILD_H -- 2844
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2845
		a.y = p.y -- 2846
		a.vy = 0 -- 2847
		a.vx = p.vx -- 2848
		a.onGround = p.onGround -- 2849
		return -- 2850
	end -- 2850
	if not self:escortOn() then -- 2852
		a.vx = 0 -- 2853
		self:fallY(a, dt) -- 2854
		return -- 2855
	end -- 2855
	local p = self.player -- 2857
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2858
	local hadKnock1 = self.escort.knock1 -- 2859
	local hadKnock2 = self.escort.knock2 -- 2860
	self.calmConsumed = self.escort:update( -- 2861
		input, -- 2861
		p.x, -- 2861
		p.facing, -- 2861
		a.x, -- 2861
		dist -- 2861
	) -- 2861
	if not hadKnock1 and self.escort.knock1 then -- 2863
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2864
	end -- 2864
	if not hadKnock2 and self.escort.knock2 then -- 2866
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2867
	end -- 2867
	a.crouch = self.escort.crouchPose -- 2869
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2870
	local dir = self.escort:moveDir(a.x) -- 2871
	local ____temp_115 -- 2872
	if not self.escort.stopped and dir ~= 0 then -- 2872
		____temp_115 = self:findBlockingHighBox(a, dir) -- 2872
	else -- 2872
		____temp_115 = nil -- 2872
	end -- 2872
	local blocker = ____temp_115 -- 2872
	if not self.escort.stopped then -- 2873
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2874
		if blocker ~= nil then -- 2875
			local bypass = self:chooseBypassDepth(a, blocker, targetDepth) -- 2876
			if bypass ~= nil then -- 2877
				targetDepth = bypass -- 2878
			end -- 2878
		elseif dir ~= 0 then -- 2880
			local aheadPreferred = self:findBlockingHighBox(a, dir, targetDepth) -- 2882
			if aheadPreferred ~= nil then -- 2883
				targetDepth = a.depth -- 2884
			end -- 2884
		end -- 2884
		local previousDepth = a.depth -- 2887
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2888
		local distance = math.max( -- 2889
			-travel, -- 2889
			math.min(travel, targetDepth - previousDepth) -- 2889
		) -- 2889
		self:slideDepth(a, distance) -- 2890
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2891
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround and blocker == nil then -- 2892
			a.vy = CHILD_JUMP -- 2893
			a.onGround = false -- 2894
		end -- 2894
	end -- 2894
	a.vx = dir * CHILD_SPEED -- 2897
	if dir ~= 0 then -- 2898
		a.facing = dir -- 2899
		local before = a.x -- 2900
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2901
		if blocker == nil and a.onGround and math.abs(a.x - before) < 0.4 then -- 2903
			a.vy = CHILD_JUMP -- 2904
			a.onGround = false -- 2905
		end -- 2905
	end -- 2905
	self:fallY(a, dt) -- 2908
end -- 2828
function Play.prototype.escortOn(self) -- 2912
	if self.room.key == "tutorial" then -- 2913
		return not self.childMode -- 2914
	end -- 2914
	if self.room.key == "checkpoint" then -- 2916
		return true -- 2917
	end -- 2917
	if self.room.key == "gatepath" then -- 2919
		return true -- 2920
	end -- 2920
	if self.room.key == "prologue" then -- 2922
		return self.phase == "prologue-follow" -- 2923
	end -- 2923
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2925
		return true -- 2927
	end -- 2927
	return self.room.key == "street" -- 2929
end -- 2912
function Play.prototype.storyLocked(self) -- 2933
	if self.caughtT > 0 then -- 2934
		return true -- 2935
	end -- 2935
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2937
		return true -- 2939
	end -- 2939
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2941
		return true -- 2942
	end -- 2942
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2944
		return true -- 2945
	end -- 2945
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2947
		return true -- 2948
	end -- 2948
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2950
		return true -- 2951
	end -- 2951
	if self.craftBench.active then -- 2954
		return true -- 2955
	end -- 2955
	return false -- 2957
end -- 2933
function Play.prototype.swapToChild(self, x) -- 2961
	local tmp = self.player -- 2962
	self.player = self.partner -- 2963
	self.partner = tmp -- 2964
	self.childMode = true -- 2965
	self.player.alive = true -- 2966
	self.player.x = self.ox + x -- 2967
	self.player.y = 0 -- 2968
	self.player.depth = 0 -- 2969
	self.player.depthSpeed = 0 -- 2970
	self.player.vy = 0 -- 2971
	self.player.vx = 0 -- 2972
	self.player.onGround = true -- 2973
	self.player.crouch = false -- 2974
	self.player.h = CHILD_H -- 2975
	self.player.facing = 1 -- 2976
	self.player.rollT = 0 -- 2977
	self.coyoteT = 0 -- 2978
	self.jumpBufT = 0 -- 2979
	self.playerJumped = false -- 2980
	self.jumpCutActive = false -- 2981
	self.partner.alive = true -- 2982
	self.cam.x = self.player.x -- 2983
end -- 2961
function Play.prototype.swapToSoldier(self, x, childX) -- 2987
	local tmp = self.player -- 2988
	self.player = self.partner -- 2989
	self.partner = tmp -- 2990
	self.childMode = false -- 2991
	self.player.alive = true -- 2992
	self.player.x = self.ox + x -- 2993
	self.player.y = 0 -- 2994
	self.player.depth = 0 -- 2995
	self.player.depthSpeed = 0 -- 2996
	self.player.vy = 0 -- 2997
	self.player.vx = 0 -- 2998
	self.player.onGround = true -- 2999
	self.player.crouch = false -- 3000
	self.player.h = SOLDIER_H -- 3001
	self.player.facing = 1 -- 3002
	self.player.rollT = 0 -- 3003
	self.coyoteT = 0 -- 3004
	self.jumpBufT = 0 -- 3005
	self.playerJumped = false -- 3006
	self.jumpCutActive = false -- 3007
	self.partner.alive = true -- 3008
	self.partner.x = self.ox + childX -- 3009
	self.partner.y = 0 -- 3010
	self.partner.depth = 0 -- 3011
	self.partner.depthSpeed = 0 -- 3012
	self.partner.vx = 0 -- 3013
	self.partner.vy = 0 -- 3014
	self.partner.onGround = true -- 3015
	self.partner.crouch = true -- 3016
	self.partner.h = CHILD_CROUCH_H -- 3017
	self.cam.x = self.player.x -- 3018
end -- 2987
function Play.prototype.stepStory(self, dt, input) -- 3022
	if self.room.key == "prologue" then -- 3023
		self:stepPrologue(dt, input) -- 3024
	elseif self.room.key == "street" then -- 3025
		self:stepStreet(dt, input) -- 3026
	elseif self.room.key == "gate" then -- 3027
		self:stepGate(dt, input) -- 3028
	elseif self.room.key == "gatepath" then -- 3029
		self:stepGatePath() -- 3030
	elseif self.room.key == "tower" then -- 3031
		self:stepTower(dt, input) -- 3032
	elseif self.room.key == "museum" then -- 3033
		self:stepMuseum(dt, input) -- 3034
	end -- 3034
end -- 3022
function Play.prototype.canPersistProgress(self) -- 3040
	return not self.isCampaign and self.run.source == "official" -- 3041
end -- 3040
function Play.prototype.wellWindow(self) -- 3045
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3046
end -- 3045
function Play.prototype.nearWell(self) -- 3051
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 3052
end -- 3051
function Play.prototype.pickWell(self) -- 3060
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3061
		return false -- 3062
	end -- 3062
	self.phase = "prologue-well" -- 3064
	self.phaseTick = 0 -- 3065
	self.wellOpen = false -- 3066
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3067
	self:log("旧井拾取") -- 3068
	return true -- 3069
end -- 3060
function Play.prototype.stepPrologue(self, dt, input) -- 3072
	local child = self.partner -- 3073
	if self.museumReturn then -- 3074
		self.museumReturn = false -- 3076
		self.phase = "prologue-wait" -- 3077
		self.phaseTick = 0 -- 3078
		self.player.x = self.ox + 260 -- 3079
		self.player.y = 0 -- 3080
		self.player.depth = 0 -- 3081
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3082
	end -- 3082
	if self.phase == "prologue-wake" then -- 3085
		self.introTick = self.introTick + 1 -- 3086
		if self.introTick == 60 then -- 3087
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3088
		end -- 3088
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3090
			self.phase = "prologue-shadow" -- 3091
			self.introTick = 0 -- 3092
			self:flashSet("门缝里两道影子", 1.2) -- 3093
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3094
		end -- 3094
		return -- 3096
	end -- 3096
	if self.phase == "prologue-shadow" then -- 3098
		self.introTick = self.introTick + 1 -- 3099
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3100
			self.phase = "prologue-escape" -- 3102
			self.introTick = 0 -- 3103
			self.escapeRemaining = self.escapeDuration -- 3104
			self.escapeRetryCount = 0 -- 3105
			self:swapToChild(100) -- 3106
			self:flashSet( -- 3107
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3107
				1.6 -- 3107
			) -- 3107
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3108
		end -- 3108
		return -- 3112
	end -- 3112
	if self.phase == "prologue-escape" then -- 3114
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3115
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3116
			self.phase = "prologue-hide" -- 3118
			self.introTick = 0 -- 3119
			self.player.vx = 0 -- 3120
			self.player.crouch = true -- 3121
			self.player.h = CHILD_CROUCH_H -- 3122
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3123
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3124
			return -- 3128
		end -- 3128
		if self.escapeRemaining <= 0 then -- 3130
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3132
			self.player.x = self.ox + 100 -- 3133
			self.player.y = 0 -- 3134
			self.player.depth = 0 -- 3135
			self.player.vx = 0 -- 3136
			self.player.vy = 0 -- 3137
			self.escapeRemaining = self.escapeDuration -- 3138
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3139
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3140
			return -- 3141
		end -- 3141
		return -- 3143
	end -- 3143
	if self.phase == "prologue-hide" then -- 3145
		self.introTick = self.introTick + 1 -- 3146
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3147
			self.phase = "prologue-wait" -- 3149
			self.phaseTick = 0 -- 3150
			self.introTick = 0 -- 3151
			self:swapToSoldier(260, 300) -- 3152
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布袋与铜腰牌", 1.6) -- 3153
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3154
		end -- 3154
		return -- 3156
	end -- 3156
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3159
	if self.phase == "prologue-wait" then -- 3160
		child.crouch = true -- 3161
		child.h = CHILD_CROUCH_H -- 3162
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3163
			self:pickWell() -- 3164
			return -- 3165
		end -- 3165
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3168
			self.archive.museumPhase = "well_reflect" -- 3170
			self.archiveDirty = true -- 3171
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3172
			return -- 3173
		end -- 3173
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3175
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3177
		if near and input.interact.pressed then -- 3178
			self.phase = "prologue-give" -- 3179
			self.phaseTick = 0 -- 3180
			self:flashSet("递出红布袋与铜腰牌", 1) -- 3181
		end -- 3181
		return -- 3183
	end -- 3183
	if self.phase == "prologue-well" then -- 3185
		self.phaseTick = self.phaseTick + 1 -- 3187
		if self.phaseTick == 12 then -- 3188
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 3189
		elseif self.phaseTick >= 30 then -- 3190
			self.phase = "prologue-wait" -- 3191
			self.phaseTick = 0 -- 3192
			self.wellTaken = true -- 3193
			self.wellOpen = false -- 3194
			self.run.archive.artifactOwned = true -- 3195
			self.archiveDirty = true -- 3196
			self:emit("artifactFound", { -- 3197
				x = self.ox + self.wellX, -- 3198
				y = 0, -- 3198
				room = "prologue", -- 3198
				once = true, -- 3198
				source = self.run.source -- 3199
			}) -- 3199
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3201
			self:log("井底取到时间穿梭器") -- 3202
		end -- 3202
		return -- 3204
	end -- 3204
	if self.phase == "prologue-give" then -- 3206
		self.phaseTick = self.phaseTick + 1 -- 3207
		if self.phaseTick == 36 then -- 3208
			self:flashSet("红布袋与铜腰牌递过去", 0.9) -- 3209
		elseif self.phaseTick == 108 then -- 3210
			self:flashSet("托孤字条折进红布袋", 1) -- 3211
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3212
			self.phase = "prologue-follow" -- 3213
			self.phaseTick = 0 -- 3214
			child.crouch = false -- 3215
			child.h = CHILD_H -- 3216
			self:flashSet("她跟上了", 1.2) -- 3217
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3218
		end -- 3218
		return -- 3220
	end -- 3220
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3223
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3224
		self:requestRoom(next, "序章跟到门口") -- 3225
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3226
	end -- 3226
end -- 3072
function Play.prototype.stepStreet(self, dt, input) -- 3231
	local p = self.player -- 3232
	local c = self.partner -- 3233
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 3234
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 3235
		self:requestRoom(next, "两人都到街尾") -- 3236
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 3237
	end -- 3237
end -- 3231
function Play.prototype.spawnGateWave(self) -- 3241
	local ____self_116, ____gateSpawned_117 = self, "gateSpawned" -- 3242
	local ____self_gateSpawned_118 = ____self_116[____gateSpawned_117] -- 3242
	____self_116[____gateSpawned_117] = ____self_gateSpawned_118 + 1 -- 3242
	local idx = ____self_gateSpawned_118 -- 3242
	local enemy = { -- 3243
		x = self.ox + 620 + idx * 62, -- 3244
		y = 0, -- 3244
		w = 26, -- 3244
		h = 84, -- 3244
		alive = true, -- 3245
		hitT = 0, -- 3245
		warnT = 0, -- 3245
		fireCd = 90 + idx * 45 -- 3245
	} -- 3245
	local ____self_enemies_119 = self.enemies -- 3247
	____self_enemies_119[#____self_enemies_119 + 1] = enemy -- 3247
	return enemy -- 3248
end -- 3241
function Play.prototype.restoreGateSession(self, s) -- 3252
	local ____opt_120 = self.room.story -- 3253
	local g = ____opt_120 and ____opt_120.gate -- 3253
	if g == nil then -- 3254
		return -- 3254
	end -- 3254
	self.gateFailCount = s.gateFailCount or 0 -- 3255
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 3256
		return -- 3256
	end -- 3256
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 3257
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 3258
	self.gateRestartArmed = not self.gateNeedConfirm -- 3259
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 3260
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 3261
			local px = math.max( -- 3262
				self.room.minX + self.partner.w / 2, -- 3262
				math.min(g.waitX, s.partnerX) -- 3262
			) -- 3262
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 3263
		end -- 3263
		return -- 3265
	end -- 3265
	self.partner.x = g.waitX -- 3267
	if s.phase ~= "gate-hold" then -- 3268
		return -- 3268
	end -- 3268
	self.phase = "gate-hold" -- 3269
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 3270
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3271
		local ____opt_122 = s.gateEnemies -- 3272
		local saved = ____opt_122 and ____opt_122[self.gateSpawned + 1] -- 3272
		local enemy = self:spawnGateWave() -- 3273
		if saved ~= nil then -- 3275
			enemy.x = math.max( -- 3276
				self.room.minX, -- 3276
				math.min(self.room.maxX, saved.x) -- 3276
			) -- 3276
			enemy.alive = saved.alive -- 3277
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 3278
			enemy.fireCd = saved.fireCd -- 3279
		end -- 3279
	end -- 3279
end -- 3252
function Play.prototype.stepGate(self, dt, input) -- 3285
	local ____temp_124 -- 3286
	if self.room.story == nil then -- 3286
		____temp_124 = nil -- 3286
	else -- 3286
		____temp_124 = self.room.story.gate -- 3286
	end -- 3286
	local g = ____temp_124 -- 3286
	if g == nil then -- 3287
		return -- 3288
	end -- 3288
	local p = self.player -- 3290
	if self.gateBarrierFlashCd > 0 then -- 3291
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 3292
	end -- 3292
	if self.phase == "gate-idle" then -- 3294
		local a = self.partner -- 3296
		local gap = g.waitX - a.x -- 3297
		if math.abs(gap) > 3 then -- 3298
			a.facing = gap > 0 and 1 or -1 -- 3299
			a.vx = a.facing * CHILD_SPEED -- 3300
			local beforeX = a.x -- 3301
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 3302
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 3303
				a.vy = CHILD_JUMP -- 3304
				a.onGround = false -- 3305
			end -- 3305
			self:fallY(a, dt) -- 3307
		else -- 3307
			a.vx = 0 -- 3309
			a.x = g.waitX -- 3310
		end -- 3310
		local nearWinch = self:isNearGateWinchZone(p) -- 3313
		local atWinch = self:isAtGateWinch(p) -- 3314
		local atWait = self:isGatePartnerReady() -- 3315
		local function snapWinchIfNeeded() -- 3316
			if not inReachDepth(p.depth) or p.y >= 20 then -- 3317
				local snapX = p.x + p.w / 2 > self.ox + 40 and p.x - p.w / 2 < self.ox + 100 and g.winchX or p.x -- 3318
				self:placeActorSafely(p, snapX, 0, 0) -- 3319
			end -- 3319
		end -- 3316
		if self.gateNeedConfirm then -- 3322
			if not input.interact.held then -- 3325
				self.gateRestartArmed = true -- 3326
			end -- 3326
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 3328
				snapWinchIfNeeded() -- 3329
				self.gateNeedConfirm = false -- 3330
				self.gateRestartArmed = true -- 3331
				self.phase = "gate-hold" -- 3332
				self.gateTick = 0 -- 3333
				self.gateSpawned = 0 -- 3334
				self:flashSet("重新就位 · 守点开始", 1.4) -- 3335
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 3336
			end -- 3336
			return -- 3338
		end -- 3338
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 3340
			snapWinchIfNeeded() -- 3341
			self.phase = "gate-hold" -- 3342
			self.gateTick = 0 -- 3343
			self.gateSpawned = 0 -- 3344
			self:flashSet("两人就位 · 守点开始", 1.4) -- 3345
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 3346
		end -- 3346
		return -- 3348
	end -- 3348
	if self.phase == "gate-hold" then -- 3350
		self.gateTick = self.gateTick + 1 -- 3351
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 3353
			local idx = self.gateSpawned -- 3354
			self:spawnGateWave() -- 3355
			self:flashSet( -- 3356
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 3356
				0.9 -- 3356
			) -- 3356
		end -- 3356
		if self.gateTick == 900 then -- 3358
			self:flashSet("棚布落下", 1) -- 3359
		elseif self.gateTick == 2100 then -- 3360
			self:flashSet("门底透进冷光了", 1) -- 3361
		end -- 3361
		if self.gateTick >= g.holdTicks then -- 3363
			self:captureGateBlood() -- 3366
			self.phase = "gate-send" -- 3367
			self.phaseTick = 0 -- 3368
			self.enemies = {} -- 3370
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 3371
		end -- 3371
		return -- 3373
	end -- 3373
	if self.phase == "gate-send" then -- 3375
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 3376
		if near and input.interact.pressed then -- 3377
			self:commitRoute() -- 3380
			self:swapToChild(g.doorX + 30) -- 3381
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 3382
			self.phaseTick = 0 -- 3383
			self.countTick = 0 -- 3384
			self.gateCountDoneEmitted = false -- 3385
			self.countArmed = false -- 3387
			self.countPrevMove = input.moveX -- 3388
			self:flashSet("门开了 · 送她出去", 1.8) -- 3389
		end -- 3389
		return -- 3391
	end -- 3391
	if self.phase == "gate-farewell" then -- 3393
		self.phaseTick = self.phaseTick + 1 -- 3394
		self.countPrevMove = input.moveX -- 3395
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 3396
			self.phase = "gate-count" -- 3397
			self.phaseTick = 0 -- 3398
			self.countTick = 0 -- 3399
			self.gateCountDoneEmitted = false -- 3400
			self.countArmed = false -- 3401
		end -- 3401
		return -- 3403
	end -- 3403
	if self.phase == "gate-count" then -- 3405
		self.countTick = self.countTick + 1 -- 3406
		if self.countTick == 360 then -- 3407
			self:flashSet("门关上", 0.9) -- 3408
		end -- 3408
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 3410
			self.gateCountDoneEmitted = true -- 3411
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 3412
			if self.storyRoute == "soldier" then -- 3416
				self.phase = "gate-wait" -- 3418
				self.phaseTick = 0 -- 3419
				self.knocks = 1 -- 3420
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 3421
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 3423
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 3424
			else -- 3424
				self:flashSet("数到二十", 2.2) -- 3426
			end -- 3426
		end -- 3426
		local prevMove = self.countPrevMove -- 3431
		self.countPrevMove = input.moveX -- 3432
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 3433
			if prevMove <= 0 and input.moveX > 0 then -- 3434
				self.countArmed = true -- 3435
			end -- 3435
			if self.countArmed and input.moveX > 0 then -- 3437
				self.phase = "gate-walk" -- 3438
				self.phaseTick = 0 -- 3439
				self:flashSet("她迈出第一步", 1.4) -- 3440
				self:emit("storyExit", { -- 3441
					route = "child", -- 3441
					via = "walk", -- 3441
					countTick = self.countTick, -- 3441
					hp = self.hp, -- 3441
					maxHp = self.maxHp -- 3441
				}) -- 3441
			end -- 3441
		end -- 3441
		return -- 3444
	end -- 3444
	if self.phase == "gate-wait" then -- 3446
		self.phaseTick = self.phaseTick + 1 -- 3448
		if self.phaseTick == 12 then -- 3449
			self.knocks = 2 -- 3450
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 3451
			self:flashSet("第二下 · 她抬手了", 1.6) -- 3452
		end -- 3452
		local held = input.interact.held or self.intentGateReunionHold -- 3454
		if not held then -- 3455
			if self.handTicks > 0 then -- 3456
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3457
			end -- 3457
			self.handTicks = 0 -- 3459
			self.handArmed = true -- 3460
			return -- 3461
		end -- 3461
		if self.handArmed then -- 3463
			self.handTicks = self.handTicks + 1 -- 3464
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 3465
				self.intentGateReunionHold = false -- 3466
				self.phase = "gate-hand" -- 3467
				self.phaseTick = 0 -- 3468
				self.handDone = true -- 3469
				self.tied = true -- 3470
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 3471
				if not self.lineSaid then -- 3472
					self.lineSaid = true -- 3473
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 3474
				end -- 3474
				self:flashSet("我们走吧。", 3) -- 3476
			end -- 3476
		end -- 3476
		return -- 3479
	end -- 3479
	if self.phase == "gate-hand" then -- 3481
		self.phaseTick = self.phaseTick + 1 -- 3483
		if self.phaseTick == 30 then -- 3484
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3485
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3486
			self:emit("storyExit", { -- 3487
				route = "soldier", -- 3487
				via = "hand", -- 3487
				handTicks = self.handTicks, -- 3487
				hp = self.hp, -- 3487
				maxHp = self.maxHp -- 3487
			}) -- 3487
			self:requestRoom("gatepath", "牵手同行") -- 3488
		end -- 3488
		return -- 3490
	end -- 3490
	if self.phase == "gate-walk" then -- 3493
		if self.player.x >= g.exitX then -- 3494
			self:requestRoom("outside", "走出城门") -- 3495
			self:flashSet("出城门 · 城外", 1.4) -- 3496
		end -- 3496
	end -- 3496
end -- 3285
function Play.prototype.captureGateBlood(self) -- 3505
	self.hpAtGate = self.hp -- 3506
	self.maxHpAtGate = self.maxHp -- 3507
end -- 3505
function Play.prototype.commitRoute(self) -- 3514
	if self.storySettled then -- 3515
		return -- 3516
	end -- 3516
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3518
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3519
	self.hpAtGate = hp -- 3520
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3521
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3522
	self.storySettled = true -- 3523
	self.sessionDirty = true -- 3524
	self:emit("storyRouteLocked", { -- 3525
		route = self.storyRoute, -- 3526
		hp = self.hp, -- 3526
		maxHp = self.maxHp, -- 3526
		hpAtGate = self.hpAtGate, -- 3527
		maxHpAtGate = self.maxHpAtGate -- 3527
	}) -- 3527
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3529
end -- 3514
function Play.prototype.syncStory(self) -- 3533
	local s = self.run.story -- 3534
	if s == nil then -- 3535
		return -- 3536
	end -- 3536
	s.hp = self.hp -- 3538
	s.maxHp = self.maxHp -- 3539
	s.route = self.storyRoute -- 3540
	s.settled = self.storySettled -- 3541
	s.hpAtGate = self.hpAtGate -- 3542
	s.maxHpAtGate = self.maxHpAtGate -- 3543
	s.handDone = self.handDone -- 3544
	s.lineSaid = self.lineSaid -- 3545
	s.tied = self.tied -- 3546
	s.carry = self.carryOn -- 3547
	s.museumReturn = self.museumReturn -- 3548
	s.escortDone = self.escortDone -- 3549
	s.craftedWeapon = self.run.story.craftedWeapon -- 3550
	s.equippedWeapon = self.equippedWeapon -- 3551
	s.ending = self.run.story.ending -- 3552
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3553
		s.phase = self.phase -- 3554
		s.phaseTick = self.phaseTick -- 3555
	end -- 3555
	if self.room.key == "gate" then -- 3557
		s.countTick = self.countTick -- 3558
		s.handTicks = self.handTicks -- 3559
	end -- 3559
	if self.room.key == "prologue" then -- 3561
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3563
			s.phase = self.phase -- 3564
			s.phaseTick = self.phaseTick -- 3565
		end -- 3565
	end -- 3565
	if self.room.key == "tower" then -- 3568
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3570
			s.phase = self.phase -- 3571
			s.phaseTick = self.phaseTick -- 3572
		end -- 3572
	end -- 3572
end -- 3533
function Play.prototype.stepGatePath(self) -- 3578
	local ____temp_125 -- 3579
	if self.room.story == nil then -- 3579
		____temp_125 = nil -- 3579
	else -- 3579
		____temp_125 = self.room.story.gatepath -- 3579
	end -- 3579
	local gp = ____temp_125 -- 3579
	if self.phase == "gatepath-start" then -- 3580
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3581
			self.carryOn = true -- 3582
			self.phase = "gatepath-carry" -- 3583
			self.phaseTick = 0 -- 3584
			self.pathDone = true -- 3585
			self.escortDone = false -- 3586
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3587
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3588
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3589
		end -- 3589
		return -- 3591
	end -- 3591
	if self.phase == "gatepath-carry" then -- 3593
		self.phaseTick = self.phaseTick + 1 -- 3594
		if self.phaseTick == 20 then -- 3595
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3596
		end -- 3596
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3598
			self:requestRoom(gp.next, "背负进首战") -- 3599
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3600
		end -- 3600
	end -- 3600
end -- 3578
function Play.prototype.carryPose(self) -- 3609
	local p = self.player -- 3610
	local a = self.partner -- 3611
	a.alive = true -- 3612
	a.x = p.x - p.facing * 12 -- 3613
	a.y = p.y + 26 -- 3614
	a.depth = p.depth -- 3615
	a.vx = p.vx -- 3616
	a.vy = 0 -- 3617
	a.onGround = true -- 3618
	a.crouch = false -- 3619
	a.h = CHILD_CROUCH_H -- 3620
	a.facing = p.facing -- 3621
end -- 3609
function Play.prototype.stepMuseum(self, dt, input) -- 3629
	self.partner.alive = false -- 3630
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3631
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3634
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3635
	local intentTarget = self.pendingMuseumIntentTarget -- 3636
	self.pendingMuseumIntentTarget = "" -- 3637
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3638
	if self.phase == "museum-cabinet" then -- 3639
		if atCase and interactHit or intentTarget == "cabinet" then -- 3640
			self.phase = "museum-hall" -- 3641
			self.phaseTick = 0 -- 3642
			if self:canPersistProgress() then -- 3643
				self.archive.museumPhase = "hall_walk" -- 3644
				self.archiveDirty = true -- 3645
			end -- 3645
			self:emit( -- 3647
				"museumStep", -- 3647
				{ -- 3647
					step = "cabinet", -- 3647
					x = self.ox + mu.cabinetX, -- 3647
					persisted = self:canPersistProgress() -- 3647
				} -- 3647
			) -- 3647
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3648
		end -- 3648
		return -- 3650
	end -- 3650
	if self.phase == "museum-hall" then -- 3652
		if intentTarget == "lamp_direct" and nearLamp then -- 3653
			self:emit( -- 3654
				"museumStep", -- 3654
				{ -- 3654
					step = "hall", -- 3654
					x = self.ox + mu.hallX, -- 3654
					persisted = self:canPersistProgress() -- 3654
				} -- 3654
			) -- 3654
			self.phase = "museum-return" -- 3655
			self.phaseTick = 0 -- 3656
			if self:canPersistProgress() then -- 3657
				self.archive.museumPhase = "return_cabinet" -- 3658
				self.archiveDirty = true -- 3659
			end -- 3659
			self:emit( -- 3661
				"museumStep", -- 3661
				{ -- 3661
					step = "lamp", -- 3661
					x = self.ox + mu.lampX, -- 3661
					persisted = self:canPersistProgress() -- 3661
				} -- 3661
			) -- 3661
			self:flashSet("灯 · 转向西窗", 1.8) -- 3662
			return -- 3663
		end -- 3663
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3665
			self.phase = "museum-lamp" -- 3666
			self.phaseTick = 0 -- 3667
			if self:canPersistProgress() then -- 3668
				self.archive.museumPhase = "lamp_turn" -- 3669
				self.archiveDirty = true -- 3670
			end -- 3670
			self:emit( -- 3672
				"museumStep", -- 3672
				{ -- 3672
					step = "hall", -- 3672
					x = self.ox + mu.hallX, -- 3672
					persisted = self:canPersistProgress() -- 3672
				} -- 3672
			) -- 3672
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3673
		end -- 3673
		return -- 3675
	end -- 3675
	if self.phase == "museum-lamp" then -- 3677
		if nearLamp and interactHit then -- 3678
			self.phase = "museum-return" -- 3679
			self.phaseTick = 0 -- 3680
			if self:canPersistProgress() then -- 3681
				self.archive.museumPhase = "return_cabinet" -- 3682
				self.archiveDirty = true -- 3683
			end -- 3683
			self:emit( -- 3685
				"museumStep", -- 3685
				{ -- 3685
					step = "lamp", -- 3685
					x = self.ox + mu.lampX, -- 3685
					persisted = self:canPersistProgress() -- 3685
				} -- 3685
			) -- 3685
			self:flashSet("灯 · 转向西窗", 1.8) -- 3686
		end -- 3686
		return -- 3688
	end -- 3688
	if self.phase == "museum-return" then -- 3690
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3691
			self.phase = "museum-knock" -- 3692
			self.phaseTick = 0 -- 3693
			self:emit( -- 3694
				"museumStep", -- 3694
				{ -- 3694
					step = "knock", -- 3694
					count = 1, -- 3694
					x = self.ox + mu.cabinetX, -- 3694
					persisted = self:canPersistProgress() -- 3694
				} -- 3694
			) -- 3694
			self:flashSet("回柜边 · 第一下", 0.8) -- 3695
		end -- 3695
		return -- 3697
	end -- 3697
	if self.phase == "museum-knock" then -- 3699
		self.phaseTick = self.phaseTick + 1 -- 3700
		if self.phaseTick == 8 then -- 3701
			self:emit( -- 3702
				"museumStep", -- 3702
				{ -- 3702
					step = "knock", -- 3702
					count = 2, -- 3702
					x = self.ox + mu.cabinetX, -- 3702
					persisted = self:canPersistProgress() -- 3702
				} -- 3702
			) -- 3702
			self:flashSet("回柜边 · 第二下", 0.8) -- 3703
		elseif self.phaseTick >= 36 then -- 3704
			self.phase = "museum-done" -- 3705
			self.phaseTick = 0 -- 3706
			if self:canPersistProgress() then -- 3707
				self.archive.museumSeen = true -- 3708
				self.archive.museumPhase = "done" -- 3709
				self.archiveDirty = true -- 3710
			end -- 3710
			self:emit( -- 3712
				"museumDone", -- 3712
				{ -- 3712
					steps = 4, -- 3712
					museumSeen = self.archive.museumSeen, -- 3712
					persisted = self:canPersistProgress() -- 3712
				} -- 3712
			) -- 3712
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3713
			self:log("博物馆 · 回柜边") -- 3714
		end -- 3714
		return -- 3716
	end -- 3716
	if interactHit then -- 3718
		self.museumReturn = true -- 3719
		self:requestRoom("prologue", "回柜边") -- 3720
	end -- 3720
end -- 3629
function Play.prototype.openTowerDoor(self) -- 3724
	self.towerDoorOpen = true -- 3725
	do -- 3725
		local i = 0 -- 3726
		while i < #self.boxes do -- 3726
			if self.boxes[i + 1].id == "tower_door" then -- 3727
				self.boxes[i + 1].hidden = true -- 3728
			end -- 3728
			i = i + 1 -- 3726
		end -- 3726
	end -- 3726
	self.run.story.segments.tower_door = true -- 3731
end -- 3724
function Play.prototype.writeTowerNames(self) -- 3734
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3735
end -- 3734
function Play.prototype.stepTower(self, dt, input) -- 3738
	local ____temp_126 -- 3739
	if self.room.story == nil then -- 3739
		____temp_126 = nil -- 3739
	else -- 3739
		____temp_126 = self.room.story.tower -- 3739
	end -- 3739
	local t = ____temp_126 -- 3739
	if t == nil then -- 3740
		return -- 3741
	end -- 3741
	if self.storyRoute == "soldier" and self.partner.alive then -- 3744
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3745
		local gap = targetX - self.partner.x -- 3746
		if math.abs(gap) > 2 then -- 3747
			local dir = gap > 0 and 1 or -1 -- 3748
			local stepDist = math.min( -- 3749
				math.abs(gap), -- 3749
				SOLDIER_SPEED * dt -- 3749
			) -- 3749
			self.partner.facing = dir -- 3750
			self.partner.vx = dir * SOLDIER_SPEED -- 3751
			local ____self_partner_127, ____x_128 = self.partner, "x" -- 3752
			____self_partner_127[____x_128] = ____self_partner_127[____x_128] + dir * stepDist -- 3752
		else -- 3752
			self.partner.vx = 0 -- 3754
			self.partner.facing = 1 -- 3755
		end -- 3755
		local depthGap = self.player.depth - self.partner.depth -- 3757
		if math.abs(depthGap) > 2 then -- 3758
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 3759
			self:slideDepth( -- 3760
				self.partner, -- 3760
				math.max( -- 3760
					-maxD, -- 3760
					math.min(maxD, depthGap) -- 3760
				) -- 3760
			) -- 3760
		end -- 3760
	end -- 3760
	if self.phase == "tower-wait" then -- 3763
		local near = math.abs(self.player.x - t.doorX) <= 50 and math.abs(self.player.depth) <= 68 -- 3764
		if near and input.interact.pressed then -- 3765
			self.phase = "tower-knock" -- 3766
			self.phaseTick = 0 -- 3767
			self.knocks = 1 -- 3768
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3769
			self:flashSet("叩两下 · 第一声", 0.6) -- 3770
		end -- 3770
		return -- 3772
	end -- 3772
	if self.phase == "tower-knock" then -- 3774
		self.phaseTick = self.phaseTick + 1 -- 3775
		local replyFlashTick = math.max( -- 3776
			TOWER_REPLY_TICK + 16, -- 3776
			math.floor(t.knockTicks * 0.48 + 0.5) -- 3776
		) -- 3776
		if self.phaseTick == TOWER_REPLY_TICK then -- 3777
			self.knocks = 2 -- 3778
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3779
			self:flashSet("叩两下 · 第二声", 0.6) -- 3780
		elseif self.phaseTick == replyFlashTick then -- 3781
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 3782
		elseif self.phaseTick >= t.knockTicks then -- 3783
			self:openTowerDoor() -- 3784
			self.phase = "tower-enter" -- 3785
			self.phaseTick = 0 -- 3786
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3787
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3788
		end -- 3788
		return -- 3790
	end -- 3790
	if self.phase == "tower-enter" then -- 3792
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3793
			self.phase = "tower-desk" -- 3794
			self.phaseTick = 0 -- 3795
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3796
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3797
		end -- 3797
		return -- 3799
	end -- 3799
	if self.phase == "tower-desk" then -- 3801
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3802
		local near = math.abs(self.player.x - deskX) <= 80 and math.abs(self.player.depth) <= 72 and self.player.y < 20 -- 3803
		if not near or not input.interact.held then -- 3804
			self.deskHold = 0 -- 3805
			return -- 3806
		end -- 3806
		self.deskHold = self.deskHold + 1 -- 3808
		if self.deskHold == 12 then -- 3809
			self:flashSet("红布袋 · 放在桌上", 1) -- 3810
		elseif self.deskHold == 24 then -- 3811
			self:flashSet("铜腰牌 · 压住纸条", 1) -- 3812
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3813
			self.towerHanded = true -- 3814
			self.deskHold = 0 -- 3815
			self.run.story.segments.tower_handover = true -- 3816
			self.phase = "tower-given" -- 3817
			self.phaseTick = 0 -- 3818
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "红布袋、铜腰牌、纸条"}) -- 3819
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3824
		end -- 3824
		return -- 3826
	end -- 3826
	if self.phase == "tower-given" then -- 3828
		local soldier = self.storyRoute == "soldier" -- 3831
		self.phaseTick = self.phaseTick + 1 -- 3832
		if self.phaseTick == TOWER_NAME_TICK then -- 3833
			self:writeTowerNames() -- 3834
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3835
		elseif self.phaseTick == 120 then -- 3836
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3837
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3838
			self.phase = "tower-end" -- 3839
			self.phaseTick = 0 -- 3840
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3841
			if not self.run.finished then -- 3842
				self.run.finished = true -- 3843
				local ending = soldier and "reunion" or "lamp" -- 3844
				self.run.story.ending = ending -- 3845
				local ____soldier_129 -- 3848
				if soldier then -- 3848
					____soldier_129 = self.run.story.segments.escort5 == true -- 3849
				else -- 3849
					____soldier_129 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3850
				end -- 3850
				local played = ____soldier_129 -- 3848
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3851
				if official then -- 3853
					if soldier then -- 3854
						self.run.archive.soldierCleared = true -- 3855
					else -- 3855
						self.run.archive.childCleared = true -- 3857
					end -- 3857
					self.archiveDirty = true -- 3859
				end -- 3859
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3861
				self:emit("endingReached", { -- 3862
					route = soldier and "soldier" or "child", -- 3863
					ending = ending, -- 3864
					official = official, -- 3865
					source = self.run.source, -- 3866
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3867
					childCleared = self.run.archive.childCleared, -- 3868
					soldierCleared = self.run.archive.soldierCleared, -- 3869
					artifactOwned = self.run.archive.artifactOwned, -- 3870
					equipped = self.equippedWeapon -- 3871
				}) -- 3871
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3873
			end -- 3873
		end -- 3873
		return -- 3876
	end -- 3876
	self.phaseTick = self.phaseTick + 1 -- 3878
	local held = input.interact.held or input.retry.held -- 3879
	if self.towerEndMustRelease then -- 3880
		if not held then -- 3881
			self.towerEndMustRelease = false -- 3882
		end -- 3882
		return -- 3884
	end -- 3884
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3886
	if self.phaseTick < waitTicks then -- 3887
		if input.interact.pressed or input.retry.pressed then -- 3888
			self.towerEndMustRelease = held -- 3889
		end -- 3889
		return -- 3891
	end -- 3891
	if input.interact.pressed or input.retry.pressed then -- 3893
		self.restartStory = true -- 3895
		self:requestRoom("prologue", "片尾再玩") -- 3896
		self:flashSet("回到序章", 1.4) -- 3897
	end -- 3897
end -- 3738
function Play.prototype.stepChase(self, dt, input) -- 3902
	if self.caughtT > 0 then -- 3903
		self.caughtT = self.caughtT - dt -- 3904
		if self.caughtT <= 0 then -- 3905
			self:recoverFromCaught() -- 3906
		end -- 3906
		return -- 3908
	end -- 3908
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 3910
		self:stepScavChase(dt) -- 3911
	elseif self.room.key == "forest" then -- 3912
		self:stepForestRoute() -- 3913
		self:stepDog(dt) -- 3914
		if self.player.x >= self.ox + 1450 then -- 3916
			self:requestRoom("tower", "到林缘北塔") -- 3917
			self:flashSet("林缘 · 北塔", 1.4) -- 3918
		end -- 3918
	end -- 3918
end -- 3902
function Play.prototype.isUnderVillageTable(self, p) -- 3924
	if p == nil then -- 3924
		p = self.player -- 3924
	end -- 3924
	local arch = self.room.arch -- 3925
	if self.room.key ~= "village" or arch.h <= 0 then -- 3926
		return false -- 3927
	end -- 3927
	local archDepth = arch.depth or self.room.depth -- 3929
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 3930
end -- 3924
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height) -- 3936
	local dx = targetX - x -- 3947
	local dz = targetDepth - depth -- 3948
	local dist = math.sqrt(dx * dx + dz * dz) -- 3949
	local maxStep = speed * dt -- 3950
	if dist <= 0.001 then -- 3951
		return {x = x, depth = depth, arrived = true} -- 3952
	end -- 3952
	local step = math.min(dist, maxStep) -- 3954
	local vx = dx / dist * step -- 3955
	local vz = dz / dist * step -- 3956
	local road = self.room.depth -- 3958
	local minD = road ~= nil and road.min + halfD or depth -- 3959
	local maxD = road ~= nil and road.max - halfD or depth -- 3960
	local nx = math.max( -- 3963
		self.room.minX + halfW, -- 3963
		math.min(self.room.maxX - halfW, x + vx) -- 3963
	) -- 3963
	local blocker -- 3964
	do -- 3964
		local i = 0 -- 3965
		while i < #self.boxes do -- 3965
			do -- 3965
				local b = self.boxes[i + 1] -- 3966
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 3967
					goto __continue615 -- 3968
				end -- 3968
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 3970
					goto __continue615 -- 3971
				end -- 3971
				if not overlapsDepth(depth, b.depth, halfD) then -- 3973
					goto __continue615 -- 3974
				end -- 3974
				if nx + halfW > b.x0 and nx - halfW < b.x1 then -- 3976
					if x <= b.x0 then -- 3977
						nx = b.x0 - halfW -- 3978
					elseif x >= b.x1 then -- 3979
						nx = b.x1 + halfW -- 3980
					else -- 3980
						nx = x -- 3982
					end -- 3982
					blocker = b -- 3984
				end -- 3984
			end -- 3984
			::__continue615:: -- 3984
			i = i + 1 -- 3965
		end -- 3965
	end -- 3965
	if blocker ~= nil and blocker.depth ~= nil and road ~= nil then -- 3988
		local frontLane = blocker.depth.min - halfD - 4 -- 3989
		local backLane = blocker.depth.max + halfD + 4 -- 3990
		local canFront = frontLane >= minD -- 3991
		local canBack = backLane <= maxD -- 3992
		if canFront or canBack then -- 3993
			local steerDepth = depth -- 3994
			if canFront and canBack then -- 3995
				local frontCost = math.abs(frontLane - depth) + math.abs(targetDepth - frontLane) * 0.5 -- 3996
				local backCost = math.abs(backLane - depth) + math.abs(targetDepth - backLane) * 0.5 -- 3997
				steerDepth = frontCost <= backCost and frontLane or backLane -- 3998
			else -- 3998
				steerDepth = canFront and frontLane or backLane -- 4000
			end -- 4000
			local sdz = steerDepth - depth -- 4002
			if math.abs(sdz) > 0.5 then -- 4003
				vz = (sdz > 0 and 1 or -1) * math.min( -- 4004
					math.abs(sdz), -- 4004
					maxStep -- 4004
				) -- 4004
			end -- 4004
		end -- 4004
	end -- 4004
	local nd = math.max( -- 4009
		minD, -- 4009
		math.min(maxD, depth + vz) -- 4009
	) -- 4009
	do -- 4009
		local i = 0 -- 4010
		while i < #self.boxes do -- 4010
			do -- 4010
				local b = self.boxes[i + 1] -- 4011
				local fp = b.depth -- 4012
				if fp == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 4013
					goto __continue629 -- 4014
				end -- 4014
				if height <= b.y0 + 0.001 or b.y1 <= 0.001 then -- 4016
					goto __continue629 -- 4017
				end -- 4017
				if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 4019
					goto __continue629 -- 4020
				end -- 4020
				local front = fp.min - halfD -- 4022
				local back = fp.max + halfD -- 4023
				if depth <= front and nd > front then -- 4024
					nd = front -- 4025
				elseif depth >= back and nd < back then -- 4026
					nd = back -- 4027
				end -- 4027
			end -- 4027
			::__continue629:: -- 4027
			i = i + 1 -- 4010
		end -- 4010
	end -- 4010
	local rem = math.sqrt((targetX - nx) * (targetX - nx) + (targetDepth - nd) * (targetDepth - nd)) -- 4031
	return {x = nx, depth = nd, arrived = rem < 4} -- 4032
end -- 3936
function Play.prototype.stepScavChase(self, dt) -- 4036
	local s = self.room.scavenger -- 4037
	if s == nil then -- 4038
		return -- 4039
	end -- 4039
	local p = self.player -- 4041
	if self.passed and p.x > self.ox + 440 then -- 4043
		if self.scavChase then -- 4044
			self.scavChase = false -- 4045
			self.scavState = "back" -- 4046
			self.scavT = 0 -- 4047
		end -- 4047
		return -- 4049
	end -- 4049
	local dx = p.x - self.scavX -- 4051
	local dz = p.depth - self.scavDepth -- 4052
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4053
	local arch = self.room.arch -- 4054
	local archDepth = arch.depth or self.room.depth -- 4055
	local underTable = self:isUnderVillageTable(p) -- 4056
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4058
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4063
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4064
	local ____distracted_131 = distracted -- 4065
	if ____distracted_131 then -- 4065
		local ____temp_130 -- 4065
		if lookDir > 0 then -- 4065
			____temp_130 = p.x < self.scavX - 8 -- 4065
		else -- 4065
			____temp_130 = p.x > self.scavX + 8 -- 4065
		end -- 4065
		____distracted_131 = ____temp_130 -- 4065
	end -- 4065
	local behindBack = ____distracted_131 and dist2D > 28 -- 4065
	local hidden = underTable or behindTableOrShelf or behindBack -- 4066
	local sightRange = p.crouch and 175 or 260 -- 4067
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4068
	if not self.scavChase then -- 4069
		if visible then -- 4070
			self.scavSee = self.scavSee + 1 -- 4071
			if self.scavSee >= 24 then -- 4072
				self.scavChase = true -- 4073
				self.scavState = "chase" -- 4074
				self.scavTargetX = p.x -- 4075
				self.scavTargetDepth = p.depth -- 4076
				self:flashSet("他看见你了", 1.2) -- 4077
			end -- 4077
		else -- 4077
			self.scavSee = 0 -- 4080
		end -- 4080
		return -- 4082
	end -- 4082
	if underTable or behindTableOrShelf then -- 4085
		self.scavSee = 0 -- 4086
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4087
		self.scavT = self.scavT - 1 -- 4088
		if self.scavT <= 0 then -- 4089
			self.scavChase = false -- 4090
			self.scavState = "back" -- 4091
			self:flashSet("他失去了目标", 1) -- 4092
		end -- 4092
		return -- 4094
	end -- 4094
	self.scavTargetX = p.x -- 4097
	self.scavTargetDepth = p.depth -- 4098
	local moved = self:moveNpcOnPlane( -- 4099
		self.scavX, -- 4099
		self.scavDepth, -- 4099
		p.x, -- 4099
		p.depth, -- 4099
		96, -- 4099
		dt, -- 4099
		14, -- 4099
		9, -- 4099
		s.h -- 4099
	) -- 4099
	self.scavX = moved.x -- 4100
	self.scavDepth = moved.depth -- 4101
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4102
		self:caught() -- 4103
		return -- 4104
	end -- 4104
end -- 4036
function Play.prototype.insideBurrow(self) -- 4108
	local p = self.player -- 4109
	local roof = FOREST_BURROW -- 4110
	local x = p.x - self.ox -- 4111
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4112
end -- 4108
function Play.prototype.stepDog(self, dt) -- 4118
	local ____temp_132 -- 4119
	if self.room.story == nil then -- 4119
		____temp_132 = nil -- 4119
	else -- 4119
		____temp_132 = self.room.story.dog -- 4119
	end -- 4119
	local dog = ____temp_132 -- 4119
	if dog == nil then -- 4120
		return -- 4121
	end -- 4121
	local p = self.player -- 4123
	local ox = self.ox -- 4124
	local ddx = p.x - self.dogX -- 4125
	local ddz = p.depth - self.dogDepth -- 4126
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 4127
	local inBurrowCover = self:insideBurrow() -- 4128
	local inBrushDepth = p.depth >= -56 and p.depth <= 66 -- 4130
	local inBrushCover = p.crouch and inBrushDepth and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 4131
	local sheltered = inBurrowCover or inBrushCover -- 4135
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 4136
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 4137
	local earNeedTicks = inDitchSprint and 12 or 18 -- 4138
	if self.dogState == "patrol" then -- 4139
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 4140
		if self.dogX < dog.x0 then -- 4141
			self.dogX = dog.x0 -- 4142
			self.dogDir = 1 -- 4143
		elseif self.dogX > dog.x1 then -- 4144
			self.dogX = dog.x1 -- 4145
			self.dogDir = -1 -- 4146
		end -- 4146
		local depthReturn = DOG_DEPTH - self.dogDepth -- 4148
		if math.abs(depthReturn) > 0.5 then -- 4149
			local maxD = dog.speed * 0.6 * dt -- 4150
			self.dogDepth = self.dogDepth + math.max( -- 4151
				-maxD, -- 4151
				math.min(maxD, depthReturn) -- 4151
			) -- 4151
		end -- 4151
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 4153
		local twigOffsets = {235, 455, 865, 1115} -- 4154
		local nearTwig = false -- 4155
		local ti = 0 -- 4156
		do -- 4156
			ti = 0 -- 4157
			while ti < #twigOffsets do -- 4157
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 4158
					nearTwig = true -- 4159
					break -- 4160
				end -- 4160
				ti = ti + 1 -- 4157
			end -- 4157
		end -- 4157
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 4163
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 4164
			self.dogState = "ear" -- 4165
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 4166
			self.dogTargetX = p.x -- 4167
			self.dogTargetDepth = p.depth -- 4168
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 4169
		end -- 4169
		return -- 4171
	end -- 4171
	if self.dogState == "ear" then -- 4173
		if sheltered then -- 4174
			self.dogState = "sniff" -- 4175
			self.dogT = 45 -- 4176
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 4177
			return -- 4178
		end -- 4178
		self.dogT = self.dogT - 1 -- 4180
		if self.dogT <= 0 then -- 4181
			self.dogState = "chase" -- 4182
			self.dogTargetX = p.x -- 4183
			self.dogTargetDepth = p.depth -- 4184
			self:flashSet("狗追来了", 1.4) -- 4185
		end -- 4185
		return -- 4187
	end -- 4187
	if self.dogState == "chase" then -- 4189
		self.dogTargetX = p.x -- 4190
		self.dogTargetDepth = p.depth -- 4191
		local moved = self:moveNpcOnPlane( -- 4192
			self.dogX, -- 4192
			self.dogDepth, -- 4192
			p.x, -- 4192
			p.depth, -- 4192
			dog.speed * 1.4, -- 4192
			dt, -- 4192
			16, -- 4192
			9, -- 4192
			38 -- 4192
		) -- 4192
		self.dogX = moved.x -- 4193
		self.dogDepth = moved.depth -- 4194
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 4195
			self:caught() -- 4196
			self.dogState = "sniff" -- 4197
			self.dogT = 60 -- 4198
		elseif dist > effectiveRange * 1.5 or sheltered then -- 4199
			self.dogState = "sniff" -- 4200
			self.dogT = 60 -- 4201
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 4202
		end -- 4202
		return -- 4204
	end -- 4204
	if self.dogState == "sniff" then -- 4206
		self.dogT = self.dogT - 1 -- 4207
		if self.dogT <= 0 then -- 4208
			self.dogState = "back" -- 4209
		end -- 4209
		return -- 4211
	end -- 4211
	local moved = self:moveNpcOnPlane( -- 4214
		self.dogX, -- 4214
		self.dogDepth, -- 4214
		dog.x0, -- 4214
		DOG_DEPTH, -- 4214
		dog.speed, -- 4214
		dt, -- 4214
		16, -- 4214
		9, -- 4214
		38 -- 4214
	) -- 4214
	self.dogX = moved.x -- 4215
	self.dogDepth = moved.depth -- 4216
	if moved.arrived then -- 4217
		self.dogX = dog.x0 -- 4218
		self.dogDepth = DOG_DEPTH -- 4219
		self.dogState = "patrol" -- 4220
	end -- 4220
end -- 4118
function Play.prototype.stepForestRoute(self) -- 4225
	local p = self.player -- 4226
	local ox = self.ox -- 4227
	if self.forestPath == "" then -- 4228
		if self:insideBurrow() then -- 4229
			self.forestPath = "burrow" -- 4230
			self.run.story.segments.forest_burrow = true -- 4231
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 4232
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 4233
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 4234
			self.forestPath = "ditch" -- 4235
			self.run.story.segments.forest_ditch = true -- 4236
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 4237
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 4238
		end -- 4238
	end -- 4238
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 4241
		self.waterSeen = true -- 4242
		self.run.story.segments.water_lantern = true -- 4243
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 4244
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 4245
	end -- 4245
end -- 4225
function Play.prototype.caught(self) -- 4249
	self.caughtT = 1 -- 4250
	self:flashSet("被抓 · 回到安全点", 1.6) -- 4251
end -- 4249
function Play.prototype.recoverFromCaught(self) -- 4255
	local p = self.player -- 4256
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 4258
	p.y = 0 -- 4259
	p.depth = 0 -- 4260
	p.depthSpeed = 0 -- 4261
	p.vy = 0 -- 4262
	p.vx = 0 -- 4263
	p.onGround = true -- 4264
	self.bottleFly = nil -- 4265
	self.bottleLandT = 0 -- 4266
	self.bottleTargetX = -1 -- 4267
	self.bottleTargetY = 0 -- 4268
	self.bottleSurfaceY = -1 -- 4269
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 4270
		self.scavX = self.room.scavenger.x0 -- 4271
		self.scavDepth = SCAVENGER_DEPTH -- 4272
		self.scavTargetDepth = SCAVENGER_DEPTH -- 4273
		self.scavState = "patrol" -- 4274
		self.scavSee = 0 -- 4275
		self.scavChase = false -- 4276
		self.scavT = 0 -- 4277
	end -- 4277
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 4279
		self.dogX = self.room.story.dog.x0 -- 4280
		self.dogDepth = DOG_DEPTH -- 4281
		self.dogTargetDepth = DOG_DEPTH -- 4282
		self.dogState = "patrol" -- 4283
		self.dogT = 0 -- 4284
	end -- 4284
	self.cam.x = p.x -- 4286
	self.cam.y = p.y + CAM_LOOK_UP -- 4287
	self:flashSet("回到安全点", 1.2) -- 4288
end -- 4255
function Play.prototype.updateGate(self) -- 4292
	if self.room.key ~= "checkpoint" then -- 4293
		self.gateOpen = false -- 4294
		return -- 4295
	end -- 4295
	local function inZone(x) -- 4297
		return x >= self.ox + 792 -- 4297
	end -- 4297
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 4298
end -- 4292
function Play.prototype.addItem(self, kind) -- 4304
	local inv = self.run.inventory -- 4305
	if kind == "shield" then -- 4306
		if inv.shield >= TOOL_CAP then -- 4307
			return false -- 4308
		end -- 4308
		inv.shield = inv.shield + 1 -- 4310
		return true -- 4311
	end -- 4311
	if kind == "wedge" then -- 4313
		if inv.wedge >= CONSUMABLE_CAP then -- 4314
			return false -- 4315
		end -- 4315
		inv.wedge = inv.wedge + 1 -- 4317
		return true -- 4318
	end -- 4318
	if kind == "ammo" then -- 4320
		if inv.ammo >= CONSUMABLE_CAP then -- 4321
			return false -- 4322
		end -- 4322
		inv.ammo = inv.ammo + 1 -- 4324
		return true -- 4325
	end -- 4325
	if kind == "scrap" then -- 4327
		inv.scrap = inv.scrap + 1 -- 4329
		return true -- 4330
	end -- 4330
	if kind == "wood" then -- 4332
		inv.wood = inv.wood + 1 -- 4333
		return true -- 4334
	end -- 4334
	if kind == "bell" then -- 4336
		inv.bell = inv.bell + 1 -- 4337
		return true -- 4338
	end -- 4338
	if kind == "pass" then -- 4340
		inv.pass = inv.pass + 1 -- 4341
		return true -- 4342
	end -- 4342
	if kind == "quickbelt" then -- 4344
		inv.quickbelt = inv.quickbelt + 1 -- 4345
		return true -- 4346
	end -- 4346
	return false -- 4348
end -- 4304
function Play.prototype.findBox(self, id) -- 4351
	local i = 0 -- 4352
	do -- 4352
		i = 0 -- 4353
		while i < #self.boxes do -- 4353
			if self.boxes[i + 1].id == id then -- 4354
				return self.boxes[i + 1] -- 4355
			end -- 4355
			i = i + 1 -- 4353
		end -- 4353
	end -- 4353
	return nil -- 4358
end -- 4351
function Play.prototype.getScrapCraftRequiredTicks(self) -- 4362
	return math.max( -- 4363
		6, -- 4363
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4363
	) -- 4363
end -- 4362
function Play.prototype.canCraftWedgeFromScrap(self) -- 4367
	local inv = self.run.inventory -- 4368
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 4369
end -- 4367
function Play.prototype.getTacticalItemAction(self) -- 4375
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 4380
		return nil -- 4381
	end -- 4381
	local inv = self.run.inventory -- 4383
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 4384
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 4385
	end -- 4385
	if self.reloadOpen then -- 4387
		return nil -- 4388
	end -- 4388
	if inv.wedge > 0 then -- 4390
		if self:findWedgeTarget() ~= nil then -- 4391
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 4392
		end -- 4392
		if self:isEscortRoom() then -- 4394
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 4395
		end -- 4395
	end -- 4395
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 4398
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 4401
		return {kind = "shield", label = "架盾", count = inv.shield} -- 4402
	end -- 4402
	if inv.pass > 0 and self.run.joined == false then -- 4404
		return {kind = "pass", label = "号牌", count = inv.pass} -- 4405
	end -- 4405
	return nil -- 4407
end -- 4375
function Play.prototype.useTacticalItem(self) -- 4411
	local action = self:getTacticalItemAction() -- 4412
	if action == nil then -- 4413
		return false -- 4414
	end -- 4414
	local inv = self.run.inventory -- 4416
	if action.kind == "ammo" then -- 4417
		return self:useAmmoPack() -- 4418
	end -- 4418
	if action.kind == "wedge_reinforce" then -- 4420
		local w = self:findWedgeTarget() -- 4421
		if w == nil then -- 4422
			return false -- 4422
		end -- 4422
		local ____opt_133 = w.breakable -- 4423
		local extraHp = (____opt_133 and ____opt_133.wedgeHp or 1) + self:talentRank("salvage") -- 4423
		if w.breakable ~= nil then -- 4424
			local ____w_breakable_135, ____hp_136 = w.breakable, "hp" -- 4425
			____w_breakable_135[____hp_136] = ____w_breakable_135[____hp_136] + extraHp -- 4425
		end -- 4425
		inv.wedge = inv.wedge - 1 -- 4427
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 4428
		self:flashSet( -- 4430
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 4430
			1.2 -- 4430
		) -- 4430
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 4431
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 4432
		return true -- 4433
	end -- 4433
	if action.kind == "wedge_place" then -- 4435
		local p = self.player -- 4436
		local wx = math.max( -- 4437
			self.room.minX + 64, -- 4437
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 4437
		) -- 4437
		local hp = 1 + self:talentRank("salvage") -- 4438
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 4439
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 4440
		local ____self_boxes_137 = self.boxes -- 4441
		____self_boxes_137[#____self_boxes_137 + 1] = { -- 4441
			x0 = wx - 12, -- 4442
			x1 = wx + 12, -- 4443
			y0 = p.y, -- 4444
			y1 = p.y + 48, -- 4445
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 4446
			label = "立起的木楔掩体", -- 4447
			id = wid, -- 4448
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 4449
		} -- 4449
		inv.wedge = inv.wedge - 1 -- 4451
		self:flashSet( -- 4452
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 4452
			1.2 -- 4452
		) -- 4452
		self:log("立木楔掩体") -- 4453
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 4454
		return true -- 4455
	end -- 4455
	if action.kind == "shield" then -- 4457
		local p = self.player -- 4458
		local shHp = 1 + self:talentRank("salvage") -- 4459
		self.bracedShield = { -- 4460
			x = p.x + p.facing * 26, -- 4460
			y = p.y, -- 4460
			w = 30, -- 4460
			h = 64, -- 4460
			hp = shHp -- 4460
		} -- 4460
		local ____self_boxes_138 = self.boxes -- 4461
		____self_boxes_138[#____self_boxes_138 + 1] = { -- 4461
			x0 = self.bracedShield.x - 15, -- 4462
			x1 = self.bracedShield.x + 15, -- 4462
			y0 = p.y, -- 4463
			y1 = p.y + 64, -- 4463
			depth = {min = -46, max = 46}, -- 4463
			label = "架起的残盾", -- 4463
			id = "braced_shield", -- 4463
			soft = true -- 4464
		} -- 4464
		inv.shield = inv.shield - 1 -- 4466
		self:flashSet( -- 4467
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 4467
			1.2 -- 4467
		) -- 4467
		self:log("架残盾") -- 4468
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 4469
		return true -- 4470
	end -- 4470
	if action.kind == "pass" then -- 4472
		inv.pass = inv.pass - 1 -- 4473
		self.run.joined = true -- 4474
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 4475
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 4476
		return true -- 4477
	end -- 4477
	return false -- 4479
end -- 4411
function Play.prototype.findWedgeTarget(self) -- 4483
	local best = nil -- 4484
	local bestD = 0 -- 4485
	local i = 0 -- 4486
	do -- 4486
		i = 0 -- 4487
		while i < #self.boxes do -- 4487
			do -- 4487
				local b = self.boxes[i + 1] -- 4488
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 4489
					goto __continue716 -- 4490
				end -- 4490
				local ____temp_141 = b.id ~= nil -- 4492
				if ____temp_141 then -- 4492
					local ____opt_139 = self.run.props[b.id] -- 4492
					____temp_141 = (____opt_139 and ____opt_139.wedge) == true -- 4492
				end -- 4492
				if ____temp_141 then -- 4492
					goto __continue716 -- 4493
				end -- 4493
				if not self:nearBox(b, 26) then -- 4495
					goto __continue716 -- 4496
				end -- 4496
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 4498
				if best == nil or d < bestD then -- 4499
					best = b -- 4500
					bestD = d -- 4501
				end -- 4501
			end -- 4501
			::__continue716:: -- 4501
			i = i + 1 -- 4487
		end -- 4487
	end -- 4487
	return best -- 4504
end -- 4483
function Play.prototype.stepCraft(self, input) -- 4512
	local inv = self.run.inventory -- 4513
	local required = math.max( -- 4514
		6, -- 4514
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 4514
	) -- 4514
	if self.craftT > 0 then -- 4515
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 4516
			self.craftT = 0 -- 4518
			self:flashSet("制作中断", 0.8) -- 4519
			return true -- 4520
		end -- 4520
		self.craftT = self.craftT + 1 -- 4522
		if self.craftT >= required then -- 4523
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 4524
				inv.scrap = inv.scrap - 1 -- 4525
				inv.wedge = inv.wedge + 1 -- 4526
				self:flashSet("制得木楔", 1.2) -- 4527
				self:log("制木楔") -- 4528
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 4529
			end -- 4529
			self.craftT = 0 -- 4531
		end -- 4531
		return true -- 4533
	end -- 4533
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 4535
		self.craftT = 1 -- 4536
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 4537
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 4538
		return true -- 4539
	end -- 4539
	return false -- 4541
end -- 4512
function Play.prototype.nearBox(self, b, reach) -- 4544
	local p = self.player -- 4545
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 4546
end -- 4544
function Play.prototype.nearbyCampaignMechanism(self) -- 4552
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 4553
		return nil -- 4553
	end -- 4553
	local p = self.player -- 4554
	local best = nil -- 4555
	local bestD = 1000000000 -- 4556
	local i = 0 -- 4557
	do -- 4557
		i = 0 -- 4558
		while i < #self.boxes do -- 4558
			do -- 4558
				local b = self.boxes[i + 1] -- 4559
				if b.interact == nil or b.broken == true or b.hidden == true then -- 4560
					goto __continue731 -- 4561
				end -- 4561
				if not self:nearBox(b, b.interact.reach or 27) then -- 4563
					goto __continue731 -- 4564
				end -- 4564
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 4566
				if d < bestD then -- 4567
					bestD = d -- 4568
					best = b -- 4569
				end -- 4569
			end -- 4569
			::__continue731:: -- 4569
			i = i + 1 -- 4558
		end -- 4558
	end -- 4558
	return best -- 4572
end -- 4552
function Play.prototype.stepCampaign(self, dt, input) -- 4576
	local wr = self.room -- 4577
	local p = self.player -- 4578
	if self.reloadT > 0 then -- 4579
		self.reloadT = self.reloadT - 1 -- 4580
	end -- 4580
	if self.bracedShield ~= nil then -- 4583
		self.bracedShield.x = p.x + p.facing * 26 -- 4584
		self.bracedShield.y = p.y -- 4585
		local shBox = __TS__ArrayFind( -- 4586
			self.boxes, -- 4586
			function(____, b) return b.id == "braced_shield" end -- 4586
		) -- 4586
		if shBox ~= nil then -- 4587
			shBox.x0 = self.bracedShield.x - 15 -- 4588
			shBox.x1 = self.bracedShield.x + 15 -- 4589
			shBox.y0 = self.bracedShield.y -- 4590
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 4591
		end -- 4591
	end -- 4591
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 4595
		self.run.route = "drygoods" -- 4597
		local ____self_run_144 = self.run -- 4598
		local ____opt_142 = self.run.props.s2_board -- 4598
		____self_run_144.joined = (____opt_142 and ____opt_142.broken) == true -- 4598
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 4599
		self:log("转布行线") -- 4600
	end -- 4600
	if wr.key == "escort3" then -- 4604
		if input.interact.pressed and self:inCraftBenchReach() then -- 4605
			self:openCraftBench() -- 4606
			return -- 4607
		end -- 4607
		local ____temp_147 = self.storyRoute == "soldier" -- 4609
		if ____temp_147 then -- 4609
			local ____opt_145 = self.run.story.talents -- 4609
			____temp_147 = (____opt_145 and ____opt_145.deferred) == true -- 4609
		end -- 4609
		if ____temp_147 and p.x >= wr.minX + 940 then -- 4609
			self:triggerDeferredEscort3Draft() -- 4610
		end -- 4610
	end -- 4610
	local i = 0 -- 4614
	do -- 4614
		i = 0 -- 4615
		while i < #self.pickups do -- 4615
			do -- 4615
				local pk = self.pickups[i + 1] -- 4616
				if self.run.taken[pk.id] == true then -- 4617
					goto __continue745 -- 4618
				end -- 4618
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 4620
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 4621
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 4622
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4623
					goto __continue745 -- 4624
				end -- 4624
				if not self:addItem(pk.kind) then -- 4626
					if not self.rejectedPickupsInReach[pk.id] then -- 4628
						self.rejectedPickupsInReach[pk.id] = true -- 4629
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 4630
						self:log("满包拒绝 " .. pk.kind) -- 4631
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 4632
					end -- 4632
					goto __continue745 -- 4634
				end -- 4634
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 4636
				self.run.taken[pk.id] = true -- 4637
				self:flashSet("拾取 " .. pk.label, 1) -- 4638
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 4639
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 4640
			end -- 4640
			::__continue745:: -- 4640
			i = i + 1 -- 4615
		end -- 4615
	end -- 4615
	self.calmConsumed = false -- 4643
	local ____temp_153 = self.partner.alive and self.run.joined -- 4644
	if ____temp_153 then -- 4644
		local ____opt_148 = self.room.campaign -- 4645
		local ____temp_152 = (____opt_148 and ____opt_148.chapter) == "S" -- 4645
		if not ____temp_152 then -- 4645
			local ____opt_150 = self.room.campaign -- 4645
			____temp_152 = (____opt_150 and ____opt_150.chapter) == "C" -- 4645
		end -- 4645
		____temp_153 = ____temp_152 -- 4644
	end -- 4644
	if ____temp_153 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 4644
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4647
		local hadK1 = self.escort.knock1 -- 4648
		local hadK2 = self.escort.knock2 -- 4649
		self.calmConsumed = self.escort:update( -- 4650
			input, -- 4650
			p.x, -- 4650
			p.facing, -- 4650
			self.partner.x, -- 4650
			dist -- 4650
		) -- 4650
		if not hadK1 and self.escort.knock1 then -- 4651
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4652
		end -- 4652
		if not hadK2 and self.escort.knock2 then -- 4654
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4655
		end -- 4655
		self.partner.crouch = self.escort.crouchPose -- 4657
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4658
	end -- 4658
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4660
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4661
		self:campaignInteract() -- 4662
	end -- 4662
	self:stepCampaignCart(dt, input) -- 4664
	self:stepCampaignGoal() -- 4665
	self:campaignCheckpoint() -- 4666
end -- 4576
function Play.prototype.campaignCheckpoint(self) -- 4670
	local i = 0 -- 4671
	do -- 4671
		i = 0 -- 4672
		while i < #self.room.marks do -- 4672
			do -- 4672
				local m = self.room.marks[i + 1] -- 4673
				if m.kind ~= 0 then -- 4674
					goto __continue756 -- 4675
				end -- 4675
				local dx = self.player.x - m.x -- 4677
				local dy = self.player.y - m.y -- 4678
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4679
					self.checkpoint = m.x -- 4680
					self:captureCheckpoint(m.x) -- 4681
					self:flashSet("检查点", 1) -- 4682
				end -- 4682
			end -- 4682
			::__continue756:: -- 4682
			i = i + 1 -- 4672
		end -- 4672
	end -- 4672
end -- 4670
function Play.prototype.campaignInteract(self) -- 4688
	local b = self:nearbyCampaignMechanism() -- 4689
	if b ~= nil then -- 4690
		self:useInteract(b) -- 4691
		return -- 4692
	end -- 4692
	if self:useTacticalItem() then -- 4694
		return -- 4695
	end -- 4695
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4697
end -- 4688
function Play.prototype.useInteract(self, b) -- 4700
	local kind = b.interact == nil and "" or b.interact.kind -- 4701
	local wr = self.room -- 4702
	if kind == "open_board" then -- 4703
		b.broken = true -- 4704
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4705
		for ____, cover in ipairs(self.boxes) do -- 4706
			if cover.id == "s2_board_cover" then -- 4707
				cover.broken = false -- 4708
				cover.hidden = false -- 4709
			end -- 4709
		end -- 4709
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4712
		self.run.joined = true -- 4713
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4714
		self:log("放下窗板") -- 4715
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4716
		return -- 4717
	end -- 4717
	if kind == "lower_curtain" then -- 4719
		for ____, curtain in ipairs(self.boxes) do -- 4720
			if curtain.id == "c2_curtain" then -- 4721
				curtain.broken = false -- 4722
				curtain.hidden = false -- 4723
			end -- 4723
		end -- 4723
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4726
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4727
		self:log("放下木帘") -- 4728
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4729
		return -- 4730
	end -- 4730
	if kind == "raise_latch" then -- 4732
		if wr.key == "c2-granary" and not self.cartDocked then -- 4733
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4734
			return -- 4735
		end -- 4735
		b.broken = true -- 4737
		self.objectiveDone = true -- 4738
		if wr.key == "c1-yard" then -- 4740
			self.run.c1Latch = true -- 4741
			self.run.joined = true -- 4742
			for ____, door in ipairs(self.boxes) do -- 4743
				if door.id == "c1_door" then -- 4744
					door.broken = true -- 4745
				end -- 4745
			end -- 4745
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4748
		else -- 4748
			self.run.c2Latch = true -- 4750
			self.run.joined = true -- 4751
		end -- 4751
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4753
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4754
		self:log("抬闩") -- 4755
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4756
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4757
	end -- 4757
end -- 4700
function Play.prototype.stepCampaignCart(self, dt, input) -- 4762
	local wr = self.room -- 4763
	local c = wr.cart -- 4764
	if c.bodyW <= 0 then -- 4765
		return -- 4766
	end -- 4766
	local p = self.player -- 4768
	local handleX = self.cartAxle + c.handleOffset -- 4769
	if not self.gripping then -- 4770
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4771
			self.gripping = true -- 4773
			self:flashSet("握住车柄 · 往右推车", 1) -- 4774
		end -- 4774
		return -- 4776
	end -- 4776
	if input.interact.pressed then -- 4778
		self.gripping = false -- 4779
		self:flashSet("松手", 0.5) -- 4780
		return -- 4781
	end -- 4781
	if not self.cartDocked then -- 4783
		if input.moveX ~= 0 and not self:stuckCart() then -- 4784
			self.cartAxle = math.max( -- 4785
				c.startX, -- 4785
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4785
			) -- 4785
		end -- 4785
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4789
			self.cartExposed = true -- 4790
			local gun = nil -- 4791
			local gi = 0 -- 4792
			do -- 4792
				gi = 0 -- 4793
				while gi < #self.enemies do -- 4793
					local e = self.enemies[gi + 1] -- 4794
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4795
						gun = e -- 4796
						break -- 4797
					end -- 4797
					gi = gi + 1 -- 4793
				end -- 4793
			end -- 4793
			if gun ~= nil then -- 4800
				self:campaignEnemyFire(gun) -- 4801
			end -- 4801
		end -- 4801
		p.x = self.cartAxle + c.handleOffset -- 4804
		p.y = c.baseY -- 4805
		p.depth = c.depth or 0 -- 4806
		p.vx = 0 -- 4807
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4808
			self.cartAxle = c.endX -- 4809
			self.cartDocked = true -- 4810
			self.gripping = false -- 4811
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4812
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4813
			self:flashSet("车轮入窝", 1.2) -- 4814
			self:log("车轮入窝") -- 4815
		end -- 4815
	end -- 4815
end -- 4762
function Play.prototype.stuckCart(self) -- 4821
	local i = 0 -- 4822
	do -- 4822
		i = 0 -- 4823
		while i < #self.boxes do -- 4823
			do -- 4823
				local b = self.boxes[i + 1] -- 4824
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4825
					goto __continue793 -- 4826
				end -- 4826
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4828
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4829
					return true -- 4830
				end -- 4830
			end -- 4830
			::__continue793:: -- 4830
			i = i + 1 -- 4823
		end -- 4823
	end -- 4823
	return false -- 4833
end -- 4821
function Play.prototype.stepCampaignGoal(self) -- 4837
	local wr = self.room -- 4838
	local c = wr.campaign -- 4839
	if c == nil then -- 4840
		return -- 4841
	end -- 4841
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4843
		self.objectiveDone = true -- 4844
	end -- 4844
	if c.goal == "reach_exit" then -- 4846
		self.objectiveDone = true -- 4847
	end -- 4847
	if not self.objectiveDone then -- 4849
		return -- 4850
	end -- 4850
	local p = self.player -- 4852
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4853
	if p.x < c.exitX then -- 4854
		return -- 4855
	end -- 4855
	if not partnerOk then -- 4857
		if self.flash == "" then -- 4858
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 4859
		end -- 4859
		return -- 4861
	end -- 4861
	if self.run.story.segments[wr.key] ~= true then -- 4864
		self.run.story.segments[wr.key] = true -- 4865
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4866
	end -- 4866
	if wr.key == "escort5" then -- 4869
		self.escortDone = true -- 4870
		self.run.story.escortDone = true -- 4871
	end -- 4871
	if c.next ~= nil and c.next ~= "" then -- 4873
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4874
		self:flashSet("过关 · " .. c.next, 1.2) -- 4875
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4876
		self:requestRoom("gate", "军粮棚出口") -- 4878
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4879
	elseif not self.run.finished then -- 4880
		self.run.finished = true -- 4881
		self:flashSet( -- 4882
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4882
			2 -- 4882
		) -- 4882
		self:log("军粮棚清完 · 回城门") -- 4883
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4884
	end -- 4884
end -- 4837
function Play.prototype.stepCampaignPartner(self, dt) -- 4889
	local a = self.partner -- 4890
	local wr = self.room -- 4891
	local cp = wr.companion -- 4892
	if not a.alive then -- 4893
		return -- 4894
	end -- 4894
	local p = self.player -- 4896
	if self.craftBench.active then -- 4898
		a.vx = 0 -- 4899
		a.depthSpeed = 0 -- 4900
		return -- 4901
	end -- 4901
	if self.escort.stopped then -- 4904
		a.vx = 0 -- 4905
		a.depthSpeed = 0 -- 4906
		a.crouch = true -- 4907
		a.h = CHILD_CROUCH_H -- 4908
		self:fallY(a, dt) -- 4909
		return -- 4910
	end -- 4910
	local wait = false -- 4912
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4913
	local targetDepth = p.depth -- 4914
	if self.run.joined == false then -- 4915
		wait = true -- 4916
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4917
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4918
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4919
		wait = true -- 4920
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4921
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4922
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4923
		wait = true -- 4924
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4925
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4926
	end -- 4926
	local bypass = cp and cp.groundBypass -- 4928
	if bypass ~= nil then -- 4929
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4931
			targetX = math.min( -- 4932
				targetX, -- 4932
				math.max(a.x, p.x - 52) -- 4932
			) -- 4932
		end -- 4932
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4934
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4937
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4938
		local lastDepth = a.depth -- 4939
		local lastX = a.x -- 4940
		a.h = CHILD_H -- 4941
		a.crouch = false -- 4942
		self:slideDepth( -- 4943
			a, -- 4943
			math.max( -- 4943
				-depthStep, -- 4943
				math.min(depthStep, walkDepth - lastDepth) -- 4943
			) -- 4943
		) -- 4943
		local dx = targetX - a.x -- 4944
		if math.abs(dx) > (wait and 18 or 74) then -- 4945
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4946
			a.facing = dx > 0 and 1 or -1 -- 4947
			self:slideX( -- 4948
				a, -- 4948
				a.facing * math.min( -- 4948
					math.abs(dx), -- 4948
					speed * dt -- 4948
				) -- 4948
			) -- 4948
		end -- 4948
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4950
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4951
		self:fallY(a, dt) -- 4952
		return -- 4953
	end -- 4953
	local dx = targetX - a.x -- 4955
	local stopTol = wait and 18 or 74 -- 4956
	local moveDir = math.abs(dx) > stopTol and (dx > 0 and 1 or -1) or 0 -- 4957
	local ____temp_158 -- 4958
	if moveDir ~= 0 then -- 4958
		____temp_158 = self:findBlockingHighBox(a, moveDir) -- 4958
	else -- 4958
		____temp_158 = nil -- 4958
	end -- 4958
	local highBlocker = ____temp_158 -- 4958
	if self.partnerStuck > 0.3 then -- 4959
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4961
		local laneDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4962
		self:slideDepth(a, laneDepth - a.depth) -- 4963
		self:slideX(a, a.facing * 12) -- 4964
		self.partnerLaneHold = 1.1 -- 4965
		self.partnerStuck = 0 -- 4966
	end -- 4966
	if self.partnerLaneHold > 0 then -- 4968
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4969
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4970
	elseif highBlocker ~= nil then -- 4971
		local bypassDepth = self:chooseBypassDepth(a, highBlocker, targetDepth) -- 4972
		if bypassDepth ~= nil then -- 4973
			targetDepth = bypassDepth -- 4974
		end -- 4974
	elseif moveDir ~= 0 and self:findBlockingHighBox(a, moveDir, targetDepth) ~= nil then -- 4976
		targetDepth = a.depth -- 4977
	end -- 4977
	local dz = targetDepth - a.depth -- 4979
	if math.abs(dz) > 2 then -- 4980
		local prevD = a.depth -- 4981
		local step = math.max( -- 4982
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4982
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4982
		) -- 4982
		self:slideDepth(a, step) -- 4983
		a.depthSpeed = dt > 0 and (a.depth - prevD) / dt or 0 -- 4984
	else -- 4984
		a.depthSpeed = 0 -- 4986
	end -- 4986
	if moveDir ~= 0 then -- 4988
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4989
		local before = a.x -- 4990
		a.vx = moveDir * speed -- 4991
		a.facing = moveDir -- 4992
		self:slideX(a, a.vx * dt) -- 4993
		if highBlocker == nil and a.onGround and math.abs(a.x - before) < 0.5 then -- 4995
			a.vy = CHILD_JUMP -- 4996
			a.onGround = false -- 4997
		end -- 4997
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4999
	else -- 4999
		a.vx = 0 -- 5001
		self.partnerStuck = 0 -- 5002
	end -- 5002
	a.h = CHILD_H -- 5004
	a.crouch = false -- 5005
	self:fallY(a, dt) -- 5006
end -- 4889
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 5010
	local p = self.player -- 5011
	local i = 0 -- 5012
	do -- 5012
		i = 0 -- 5013
		while i < #self.enemies and not self.escortFailed do -- 5013
			do -- 5013
				local e = self.enemies[i + 1] -- 5014
				if e.kind == "target" then -- 5015
					if not e.alive then -- 5017
						if e.hitT > 0 then -- 5018
							e.hitT = e.hitT - dt -- 5019
						end -- 5019
						if e.hitT <= 0 then -- 5021
							e.alive = true -- 5022
							e.hitT = 0 -- 5023
						end -- 5023
					end -- 5023
					goto __continue831 -- 5026
				end -- 5026
				if not e.alive then -- 5028
					goto __continue831 -- 5029
				end -- 5029
				if e.kind == "breaker" then -- 5031
					self:stepBreaker(e, dt) -- 5032
					goto __continue831 -- 5033
				end -- 5033
				if e.kind == "shield" then -- 5035
					self:stepShield(e, dt, input) -- 5036
					goto __continue831 -- 5037
				end -- 5037
				local dx = e.x - p.x -- 5040
				if not e.awake then -- 5041
					if math.abs(dx) > 520 then -- 5042
						goto __continue831 -- 5043
					end -- 5043
					e.awake = true -- 5045
					e.fireCd = 48 -- 5046
					goto __continue831 -- 5047
				end -- 5047
				if math.abs(dx) > ENEMY_RANGE then -- 5049
					goto __continue831 -- 5050
				end -- 5050
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 5054
					goto __continue831 -- 5055
				end -- 5055
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 5057
					goto __continue831 -- 5058
				end -- 5058
				if self:blockedShot(e, p) then -- 5060
					if e.warnT > 0 then -- 5063
						e.warnT = 0 -- 5064
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5065
					end -- 5065
					goto __continue831 -- 5067
				end -- 5067
				if e.warnT > 0 then -- 5069
					e.warnT = e.warnT - 1 -- 5070
					if e.warnT <= 0 then -- 5071
						self:campaignEnemyFire(e) -- 5072
					end -- 5072
				elseif e.fireCd > 0 then -- 5074
					e.fireCd = e.fireCd - 1 -- 5075
					if e.fireCd <= 0 then -- 5076
						e.warnT = WARN_TICKS -- 5077
					end -- 5077
				else -- 5077
					e.fireCd = 40 -- 5080
				end -- 5080
			end -- 5080
			::__continue831:: -- 5080
			i = i + 1 -- 5013
		end -- 5013
	end -- 5013
end -- 5010
function Play.prototype.blockedShot(self, e, p) -- 5086
	local eDepth = e.depth or 0 -- 5087
	local ex = e.x -- 5088
	local ey = e.y + e.h * 0.62 -- 5090
	local px = p.x -- 5091
	local py = p.y + p.h * 0.55 -- 5092
	local dx = px - ex -- 5093
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 5094
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 5095
	if len < 0.01 then -- 5096
		return false -- 5097
	end -- 5097
	local ray = { -- 5101
		x = ex, -- 5102
		y = ey, -- 5102
		dx = dx / len, -- 5103
		dy = (py - ey) / len, -- 5103
		depth = eDepth, -- 5104
		dDepth = (p.depth - eDepth) / len -- 5104
	} -- 5104
	local best = -1 -- 5106
	local j = 0 -- 5107
	do -- 5107
		j = 0 -- 5108
		while j < #self.boxes do -- 5108
			do -- 5108
				local b = self.boxes[j + 1] -- 5109
				if b.broken == true or b.passable == true or b.hidden == true then -- 5110
					goto __continue854 -- 5111
				end -- 5111
				if b.id == "braced_shield" then -- 5115
					goto __continue854 -- 5116
				end -- 5116
				local t = hitBox(ray, b) -- 5118
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 5121
					best = t -- 5122
				end -- 5122
			end -- 5122
			::__continue854:: -- 5122
			j = j + 1 -- 5108
		end -- 5108
	end -- 5108
	return best >= 0 -- 5125
end -- 5086
function Play.prototype.campaignEnemyFire(self, e) -- 5128
	local p = self.player -- 5129
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 5130
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 5131
		local ____self_bracedShield_159, ____hp_160 = self.bracedShield, "hp" -- 5132
		____self_bracedShield_159[____hp_160] = ____self_bracedShield_159[____hp_160] - 1 -- 5132
		if self.bracedShield.hp <= 0 then -- 5133
			self.boxes = __TS__ArrayFilter( -- 5134
				self.boxes, -- 5134
				function(____, b) return b.id ~= "braced_shield" end -- 5134
			) -- 5134
			self.bracedShield = nil -- 5135
			self:flashSet("残盾碎 · 挡下一发", 1) -- 5136
		else -- 5136
			self:flashSet( -- 5138
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 5138
				1 -- 5138
			) -- 5138
		end -- 5138
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 5140
		return -- 5141
	end -- 5141
	if self:blockedShot(e, p) then -- 5143
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5144
		return -- 5145
	end -- 5145
	local cover = self:blockedByCover(e, p) -- 5147
	if cover ~= nil and self.coverHug then -- 5148
		self.coveredFlash = 0.5 -- 5149
		self:flashSet("掩体挡下", 0.6) -- 5150
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5151
		return -- 5156
	end -- 5156
	if self.invulnT > 0 then -- 5158
		return -- 5159
	end -- 5159
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5161
	self.craftT = 0 -- 5162
	self.hp = self.hp - 1 -- 5163
	self:emit("actorHit", { -- 5164
		target = "player", -- 5164
		amount = 1, -- 5164
		hp = self.hp, -- 5164
		maxHp = self.maxHp, -- 5164
		enemyX = e.x -- 5164
	}) -- 5164
	self:flashSet( -- 5165
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5165
		0.8 -- 5165
	) -- 5165
	if self.hp <= 0 then -- 5166
		self:campaignFailed() -- 5167
	end -- 5167
end -- 5128
function Play.prototype.stepShield(self, e, dt, input) -- 5172
	local p = self.player -- 5173
	local dx = p.x - e.x -- 5174
	local adx = math.abs(dx) -- 5175
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 5178
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 5179
	if adx > 44 then -- 5180
		local before = e.x -- 5181
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 5182
		local nextX = math.max( -- 5183
			self.room.minX + 16, -- 5183
			math.min(self.room.maxX - 16, e.x + stepX) -- 5183
		) -- 5183
		if not self:enemyBlockedAtX(e, nextX) then -- 5184
			e.x = nextX -- 5185
		end -- 5185
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 5187
			e.depth = math.max( -- 5189
				-32, -- 5189
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5189
			) -- 5189
		end -- 5189
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 5191
		local fromFront = (e.x - p.x) * p.facing > 0 -- 5194
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 5195
		if not rollDodges and self.invulnT <= 0 then -- 5196
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5197
			self.craftT = 0 -- 5198
			self.hp = self.hp - 1 -- 5199
			self:emit("actorHit", { -- 5200
				target = "player", -- 5200
				amount = 1, -- 5200
				hp = self.hp, -- 5200
				maxHp = self.maxHp, -- 5200
				enemyX = e.x -- 5200
			}) -- 5200
			self:flashSet( -- 5201
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5201
				0.8 -- 5201
			) -- 5201
			if self.hp <= 0 then -- 5202
				self:campaignFailed() -- 5203
				return -- 5204
			end -- 5204
		end -- 5204
		e.swingT = 70 -- 5207
	end -- 5207
	if (e.swingT or 0) > 0 then -- 5209
		e.swingT = (e.swingT or 0) - 1 -- 5210
	end -- 5210
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 5212
		local dd = p.depth - (e.depth or 0) -- 5213
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 5214
	end -- 5214
end -- 5172
function Play.prototype.stepBreaker(self, e, dt) -- 5219
	local p = self.player -- 5220
	if e.awake ~= true then -- 5221
		if math.abs(p.x - e.x) < 560 then -- 5222
			e.awake = true -- 5223
		else -- 5223
			return -- 5225
		end -- 5225
	end -- 5225
	local target = nil -- 5228
	local bestD = 1000000000 -- 5229
	local i = 0 -- 5230
	do -- 5230
		i = 0 -- 5231
		while i < #self.boxes do -- 5231
			do -- 5231
				local b = self.boxes[i + 1] -- 5232
				if b.breakable == nil or b.broken == true then -- 5233
					goto __continue881 -- 5234
				end -- 5234
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 5236
				if d < bestD then -- 5237
					bestD = d -- 5238
					target = b -- 5239
				end -- 5239
			end -- 5239
			::__continue881:: -- 5239
			i = i + 1 -- 5231
		end -- 5231
	end -- 5231
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 5242
	local dx = tx - e.x -- 5243
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 5244
	if math.abs(dx) > reach then -- 5245
		local before = e.x -- 5246
		local nextX = math.max( -- 5247
			self.room.minX + 16, -- 5247
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 5247
		) -- 5247
		if not self:enemyBlockedAtX(e, nextX) then -- 5248
			e.x = nextX -- 5249
		end -- 5249
		if math.abs(e.x - before) < 0.3 then -- 5251
			e.depth = math.max( -- 5252
				-32, -- 5252
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 5252
			) -- 5252
		end -- 5252
	elseif (e.swingT or 0) <= 0 then -- 5254
		e.swingT = 64 -- 5255
		if target ~= nil then -- 5256
			self:damageProp(target, 2) -- 5257
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 5258
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 5260
			self.craftT = 0 -- 5261
			self.hp = self.hp - 1 -- 5262
			self:emit("actorHit", { -- 5263
				target = "player", -- 5263
				amount = 1, -- 5263
				hp = self.hp, -- 5263
				maxHp = self.maxHp, -- 5263
				enemyX = e.x -- 5263
			}) -- 5263
			self:flashSet("破障手近身", 0.8) -- 5264
			if self.hp <= 0 then -- 5265
				self:campaignFailed() -- 5266
				return -- 5267
			end -- 5267
		end -- 5267
	end -- 5267
	if (e.swingT or 0) > 0 then -- 5271
		e.swingT = (e.swingT or 0) - 1 -- 5272
	end -- 5272
end -- 5219
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 5277
	local half = e.w * 0.5 -- 5278
	local d = e.depth or 0 -- 5279
	local i = 0 -- 5280
	do -- 5280
		i = 0 -- 5281
		while i < #self.boxes do -- 5281
			do -- 5281
				local b = self.boxes[i + 1] -- 5282
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 5283
					goto __continue894 -- 5284
				end -- 5284
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 5286
					goto __continue894 -- 5287
				end -- 5287
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 5289
					return true -- 5290
				end -- 5290
			end -- 5290
			::__continue894:: -- 5290
			i = i + 1 -- 5281
		end -- 5281
	end -- 5281
	return false -- 5293
end -- 5277
function Play.prototype.campaignFailed(self) -- 5296
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 5300
		if self.escortFailed then -- 5301
			return -- 5301
		end -- 5301
		if self.useEscortDeathSummary then -- 5302
			local story = self.run.story -- 5303
			local st = story.talents -- 5304
			local ranksCopy = { -- 5305
				vitality = st and st.ranks.vitality or 0, -- 5306
				guard = st and st.ranks.guard or 0, -- 5307
				stride = st and st.ranks.stride or 0, -- 5308
				focus = st and st.ranks.focus or 0, -- 5309
				push_force = st and st.ranks.push_force or 0, -- 5310
				echo_wide = st and st.ranks.echo_wide or 0, -- 5311
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 5312
				salvage = st and st.ranks.salvage or 0 -- 5313
			} -- 5313
			local cleared = 0 -- 5315
			local segKeys = { -- 5316
				"escort1", -- 5316
				"escort2", -- 5316
				"escort3", -- 5316
				"escort4", -- 5316
				"escort5" -- 5316
			} -- 5316
			local si = 0 -- 5317
			do -- 5317
				si = 0 -- 5318
				while si < #segKeys do -- 5318
					if story.segments[segKeys[si + 1]] == true then -- 5319
						cleared = cleared + 1 -- 5320
					end -- 5320
					si = si + 1 -- 5318
				end -- 5318
			end -- 5318
			self.escortFailed = true -- 5323
			self.escortFailedTicks = 0 -- 5324
			self.talentModalActive = false -- 5325
			self.craftBench.active = false -- 5326
			self.reloadT = 0 -- 5327
			self:closeReloadPuzzle() -- 5328
			self.gripping = false -- 5329
			self.escortSummary = { -- 5330
				roomKey = self.room.key, -- 5331
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 5332
				seed = st ~= nil and st.randomState or self.run.seed, -- 5333
				equippedWeapon = self.equippedWeapon, -- 5334
				segmentsCleared = cleared, -- 5335
				ranks = ranksCopy -- 5336
			} -- 5336
			self:resetEscortAttempt() -- 5338
			self:flashSet("折返山道 · 重整再赴", 2) -- 5339
			self:log("男主线折返 · 展示小结") -- 5340
			self:emit("campaignFailed", { -- 5341
				room = self.room.key, -- 5342
				hp = 0, -- 5342
				maxHp = self.maxHp, -- 5342
				reset = true, -- 5343
				to = "escort1", -- 5343
				route = self.storyRoute, -- 5343
				summary = true -- 5343
			}) -- 5343
			return -- 5345
		end -- 5345
		self:restartEscortRun() -- 5347
		return -- 5348
	end -- 5348
	local p = self.player -- 5350
	self.hp = self.maxHp -- 5351
	self.invulnT = INVULN_RESPAWN_TICKS -- 5352
	self.reloadT = 0 -- 5353
	self:closeReloadPuzzle() -- 5354
	self.gripping = false -- 5355
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 5356
	self:log("被击倒") -- 5357
	p.x = self.room.minX + 90 -- 5358
	p.y = 0 -- 5359
	p.depth = 0 -- 5360
	p.vx = 0 -- 5361
	p.vy = 0 -- 5362
	p.onGround = true -- 5363
	p.rollT = 0 -- 5364
	self.partner.x = p.x - 50 -- 5365
	self.partner.y = 0 -- 5366
	self.partner.depth = 0 -- 5367
	self.cam.x = p.x -- 5368
	local i = 0 -- 5369
	do -- 5369
		i = 0 -- 5370
		while i < #self.enemies do -- 5370
			do -- 5370
				local e = self.enemies[i + 1] -- 5371
				if not e.alive then -- 5372
					goto __continue906 -- 5373
				end -- 5373
				e.x = e.homeX == nil and e.x or e.homeX -- 5375
				e.warnT = 0 -- 5376
				e.fireCd = 40 -- 5377
				e.swingT = 0 -- 5378
				e.awake = false -- 5379
			end -- 5379
			::__continue906:: -- 5379
			i = i + 1 -- 5370
		end -- 5370
	end -- 5370
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 5381
end -- 5296
function Play.prototype.isEscortRoom(self) -- 5385
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 5386
end -- 5385
function Play.prototype.confirmEscortRestart(self) -- 5390
	if not self.escortFailed then -- 5391
		return false -- 5392
	end -- 5392
	self:requestRoom("escort1", "男主线失败重开") -- 5394
	return true -- 5395
end -- 5390
function Play.prototype.restartEscortRun(self) -- 5399
	self:resetEscortAttempt() -- 5400
	self:requestRoom("escort1", "男主线失败重开") -- 5401
end -- 5399
function Play.prototype.resetEscortAttempt(self) -- 5409
	local story = self.run.story -- 5410
	local inv = self.run.inventory -- 5411
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 5412
	local nextAttempt = prevAttempt + 1 -- 5413
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 5414
	if vitBonus > 0 then -- 5415
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 5416
		story.maxHp = self.maxHp -- 5417
	end -- 5417
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 5419
	self.hp = self.maxHp -- 5420
	story.hp = self.maxHp -- 5421
	story.cp = nil -- 5422
	self.checkpointSnap = nil -- 5423
	story.carry = false -- 5424
	self.carryOn = false -- 5425
	story.craftedWeapon = "" -- 5426
	self.equippedWeapon = "standard_gun" -- 5427
	story.equippedWeapon = "standard_gun" -- 5428
	story.escortDone = false -- 5429
	self.escortDone = false -- 5430
	story.segments = {} -- 5431
	inv.wood = 0 -- 5432
	inv.bell = 0 -- 5433
	inv.scrap = 0 -- 5434
	inv.wedge = 0 -- 5435
	inv.ammo = 0 -- 5436
	inv.quickbelt = 0 -- 5437
	inv.shield = 0 -- 5438
	inv.pass = 0 -- 5439
	local taken = self.run.taken -- 5440
	local keys = __TS__ObjectKeys(taken) -- 5441
	local i = 0 -- 5442
	do -- 5442
		i = 0 -- 5443
		while i < #keys do -- 5443
			local k = keys[i + 1] -- 5444
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 5445
				__TS__Delete(taken, k) -- 5446
			end -- 5446
			i = i + 1 -- 5443
		end -- 5443
	end -- 5443
	local propKeys = __TS__ObjectKeys(self.run.props) -- 5449
	do -- 5449
		i = 0 -- 5450
		while i < #propKeys do -- 5450
			local pk = propKeys[i + 1] -- 5451
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 5452
				__TS__Delete(self.run.props, pk) -- 5454
			end -- 5454
			i = i + 1 -- 5450
		end -- 5450
	end -- 5450
	self.bracedShield = nil -- 5457
	self.talentModalActive = false -- 5458
	self.run.joined = true -- 5459
	self.reloadT = 0 -- 5460
	self:closeReloadPuzzle() -- 5461
	self.gripping = false -- 5462
	self.sessionDirty = true -- 5463
	self:flashSet( -- 5464
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 5464
		2 -- 5464
	) -- 5464
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 5465
	if not self.useEscortDeathSummary then -- 5466
		self:emit("campaignFailed", { -- 5467
			room = self.room.key, -- 5468
			hp = 0, -- 5468
			maxHp = self.maxHp, -- 5468
			reset = true, -- 5469
			to = "escort1", -- 5469
			route = self.storyRoute, -- 5469
			attempt = nextAttempt -- 5469
		}) -- 5469
	end -- 5469
end -- 5409
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 5475
	local i = 0 -- 5476
	do -- 5476
		i = 0 -- 5477
		while i < #self.enemies do -- 5477
			do -- 5477
				if i == skipIndex then -- 5478
					goto __continue923 -- 5479
				end -- 5479
				local e = self.enemies[i + 1] -- 5481
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5482
					goto __continue923 -- 5483
				end -- 5483
				e.awake = true -- 5485
				e.fireCd = math.max(e.fireCd or 0, 150) -- 5486
				e.warnT = 0 -- 5487
			end -- 5487
			::__continue923:: -- 5487
			i = i + 1 -- 5477
		end -- 5477
	end -- 5477
end -- 5475
function Play.prototype.stepEnemies(self, dt, input) -- 5491
	local i = 0 -- 5492
	do -- 5492
		i = 0 -- 5493
		while i < #self.enemies do -- 5493
			local e = self.enemies[i + 1] -- 5494
			if e.hitT > 0 then -- 5495
				e.hitT = e.hitT - dt -- 5496
			end -- 5496
			i = i + 1 -- 5493
		end -- 5493
	end -- 5493
	if self.coveredFlash > 0 then -- 5499
		self.coveredFlash = self.coveredFlash - dt -- 5500
	end -- 5500
	if self.isCampaign then -- 5502
		self:stepCampaignEnemies(dt, input) -- 5503
		return -- 5504
	end -- 5504
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 5507
	if (self.room.key ~= "gate" or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 5508
		return -- 5509
	end -- 5509
	do -- 5509
		i = 0 -- 5511
		while i < #self.enemies do -- 5511
			do -- 5511
				local e = self.enemies[i + 1] -- 5512
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 5513
					goto __continue934 -- 5514
				end -- 5514
				if e.warnT > 0 then -- 5516
					e.warnT = e.warnT - 1 -- 5517
					if e.warnT <= 0 then -- 5518
						self:enemyFire(e, input) -- 5519
					end -- 5519
					goto __continue934 -- 5521
				end -- 5521
				if e.fireCd > 0 then -- 5523
					e.fireCd = e.fireCd - 1 -- 5524
					if e.fireCd <= 0 then -- 5525
						e.warnT = WARN_TICKS -- 5526
					end -- 5526
				else -- 5526
					e.warnT = WARN_TICKS -- 5530
				end -- 5530
			end -- 5530
			::__continue934:: -- 5530
			i = i + 1 -- 5511
		end -- 5511
	end -- 5511
end -- 5491
function Play.prototype.enemyFire(self, e, input) -- 5536
	local p = self.player -- 5537
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 5538
		self:flashSet("枪声响在远处", 0.4) -- 5539
		e.fireCd = FIRE_COOLDOWN -- 5540
		return -- 5541
	end -- 5541
	if self:blockedShot(e, p) then -- 5543
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 5544
		e.fireCd = FIRE_COOLDOWN -- 5545
		return -- 5546
	end -- 5546
	local cover = self:blockedByCover(e, p) -- 5549
	local hugging = cover ~= nil -- 5550
	self.coverBlocking = hugging -- 5551
	local covered = hugging and input.cover.held -- 5552
	if covered then -- 5553
		self.coveredFlash = 0.5 -- 5554
		self:flashSet("掩体挡下", 0.5) -- 5555
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 5556
		e.fireCd = FIRE_COOLDOWN -- 5561
		return -- 5562
	end -- 5562
	if self.invulnT > 0 then -- 5564
		e.fireCd = FIRE_COOLDOWN -- 5565
		return -- 5566
	end -- 5566
	self.invulnT = INVULN_HIT_TICKS -- 5568
	self.hp = self.hp - 1 -- 5569
	self:emit("actorHit", { -- 5570
		target = "player", -- 5570
		amount = 1, -- 5570
		hp = self.hp, -- 5570
		maxHp = self.maxHp, -- 5570
		enemyX = e.x -- 5570
	}) -- 5570
	self:flashSet( -- 5571
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 5571
		0.7 -- 5571
	) -- 5571
	e.fireCd = FIRE_COOLDOWN -- 5572
	if self.hp <= 0 then -- 5573
		if self.room.key == "tutorial" then -- 5574
			self.hp = 1 -- 5575
			self:flashSet("演练保底未倒地 —— 贴石垒左侧按住 [SHIFT] 即可挡弹", 1.5) -- 5576
		else -- 5576
			self:gateFailed() -- 5578
		end -- 5578
	end -- 5578
end -- 5536
function Play.prototype.blockedByCover(self, enemy, p) -- 5584
	local b = self:coverAt(p) -- 5585
	if b == nil then -- 5586
		return nil -- 5587
	end -- 5587
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 5589
end -- 5584
function Play.prototype.gateFailed(self) -- 5593
	local ____temp_177 -- 5594
	if self.room.story == nil then -- 5594
		____temp_177 = nil -- 5594
	else -- 5594
		____temp_177 = self.room.story.gate -- 5594
	end -- 5594
	local g = ____temp_177 -- 5594
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 5595
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 5596
	self.gateTick = 0 -- 5597
	self.gateSpawned = 0 -- 5598
	self.enemies = {} -- 5599
	self.gateFailCount = self.gateFailCount + 1 -- 5600
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 5602
	self.player.y = 0 -- 5603
	self.player.vy = 0 -- 5604
	self.player.depth = 0 -- 5605
	self.player.depthSpeed = 0 -- 5606
	self.player.onGround = true -- 5607
	self.player.crouch = false -- 5608
	self.player.h = SOLDIER_H -- 5609
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 5610
	self.partner.y = 0 -- 5611
	self.partner.vy = 0 -- 5612
	self.partner.depth = 0 -- 5613
	self.partner.depthSpeed = 0 -- 5614
	self.partner.onGround = true -- 5615
	self.cam.x = self.player.x -- 5616
	self.phase = "gate-idle" -- 5617
	self.phaseTick = 0 -- 5618
	self.coverHug = false -- 5619
	self.coverBlocking = false -- 5620
	self.coverEntity = "" -- 5621
	self.gateNeedConfirm = true -- 5622
	self.gateRestartArmed = false -- 5623
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 5624
end -- 5593
function Play.prototype.finishOutsideCart(self) -- 5628
	self.redCartMemoryT = 30 -- 5629
	if self.run.story ~= nil then -- 5630
		self.run.story.segments.outside_cart = true -- 5631
		self.run.story.segments.outside_memory = true -- 5632
	end -- 5632
	self.sessionDirty = true -- 5634
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 5635
end -- 5628
function Play.prototype.stepInteract(self, dt, input) -- 5638
	local p = self.player -- 5639
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 5640
	local calmUsed = self.calmConsumed -- 5641
	self.calmConsumed = false -- 5642
	local calming = self.escort.state == "calming" -- 5644
	self.focusCart = false -- 5645
	if self.room.key == "outside" then -- 5646
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 5647
	end -- 5647
	if not calmUsed and not calming then -- 5650
		self:stepCart(dt, input) -- 5651
	end -- 5651
	if calmUsed then -- 5655
		self:flashSet("安抚 · 敲两下", 0.8) -- 5656
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 5657
		if self.knockT > 0 then -- 5660
			self.knocks = self.knocks + 1 -- 5661
		else -- 5661
			self.knocks = 1 -- 5663
		end -- 5663
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 5665
		self.knockT = 1.2 -- 5666
		if self.knocks >= 2 then -- 5667
			self:flashSet("敲两下", 0.8) -- 5668
			self.knocks = 0 -- 5669
		else -- 5669
			self:flashSet("敲一下", 0.5) -- 5671
		end -- 5671
	elseif self.knockT > 0 then -- 5673
		self.knockT = self.knockT - dt -- 5674
		if self.knockT <= 0 then -- 5675
			self.knocks = 0 -- 5676
		end -- 5676
	end -- 5676
	local i = 0 -- 5681
	do -- 5681
		i = 0 -- 5682
		while i < #self.room.marks do -- 5682
			do -- 5682
				local m = self.room.marks[i + 1] -- 5683
				if m.kind ~= 0 then -- 5684
					goto __continue966 -- 5685
				end -- 5685
				local subjects = {self.partner, self.player} -- 5687
				local k = 0 -- 5688
				do -- 5688
					k = 0 -- 5689
					while k < #subjects do -- 5689
						do -- 5689
							local s = subjects[k + 1] -- 5690
							if not s.alive then -- 5691
								goto __continue969 -- 5692
							end -- 5692
							local dx = s.x - m.x -- 5694
							local dy = s.y - m.y -- 5695
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5696
								self.checkpoint = m.x -- 5697
								self.checkpointCartAxle = self.cartAxle -- 5698
								if self.isCampaign then -- 5700
									self:captureCheckpoint(m.x) -- 5701
								end -- 5701
								if self.room.cart.bodyW > 0 then -- 5703
									if self.cartDocked then -- 5704
										self:flashSet("检查点 · 车已落窝", 1) -- 5705
									else -- 5705
										self:flashSet("检查点 · 车还没到位", 1) -- 5707
									end -- 5707
								else -- 5707
									self:flashSet("检查点", 1) -- 5710
								end -- 5710
							end -- 5710
						end -- 5710
						::__continue969:: -- 5710
						k = k + 1 -- 5689
					end -- 5689
				end -- 5689
			end -- 5689
			::__continue966:: -- 5689
			i = i + 1 -- 5682
		end -- 5682
	end -- 5682
	self:checkCarryGate() -- 5716
end -- 5638
function Play.prototype.bottleAimHeld(self, input) -- 5719
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5720
end -- 5719
function Play.prototype.cancelBottleAim(self, input) -- 5724
	self.aimHold = 0 -- 5725
	self.bottleAimX = -1 -- 5726
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5727
end -- 5724
function Play.prototype.bottleOnShelf(self) -- 5730
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5731
end -- 5730
function Play.prototype.canPickUpBottle(self) -- 5734
	local bottle = self.room.bottle -- 5735
	if bottle == nil or not self:bottleOnShelf() then -- 5736
		return false -- 5736
	end -- 5736
	local dx = self.player.x - bottle.x -- 5737
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5738
	local dz = self.player.depth -- 5739
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 5740
end -- 5734
function Play.prototype.stepVillage(self, dt, input) -- 5744
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 5745
		return -- 5746
	end -- 5746
	local p = self.player -- 5748
	local scav = self.room.scavenger -- 5749
	if input.interact.pressed and self:canPickUpBottle() then -- 5752
		self.hasBottle = true -- 5753
		self:flashSet("拾起瓶子", 0.8) -- 5754
	end -- 5754
	if self.hasBottle then -- 5758
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5759
		local rawAimHeld = self:bottleAimHeld(input) -- 5760
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5761
		if input.bottleCanceled then -- 5762
			self:cancelBottleAim(input) -- 5763
		elseif self.bottleAimCancelLatch then -- 5764
			self.bottleAimCancelLatch = rawAimHeld -- 5765
		elseif rawAimHeld then -- 5766
			self.aimHold = self.aimHold + dt -- 5767
			if self.aimHold > 1.2 then -- 5768
				self.aimHold = 1.2 -- 5769
			end -- 5769
			local cached = self:bottleEnd() -- 5773
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5774
				local bx = self.room.basinX -- 5776
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5777
				if dBasin <= 38 then -- 5778
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5779
				end -- 5779
			end -- 5779
			self.bottleAimX = cached.x -- 5782
			self.bottleAimY = cached.y -- 5783
			self.bottleAimDepth = cached.depth -- 5784
			self.bottleAimHitBasin = cached.hitBasin -- 5785
		else -- 5785
			if rawAimReleased then -- 5787
				if self.aimHold < 0.12 then -- 5788
					self:flashSet( -- 5789
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5790
						0.9 -- 5793
					) -- 5793
				else -- 5793
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5796
					self:throwBottle(____end) -- 5799
				end -- 5799
			end -- 5799
			self:cancelBottleAim() -- 5802
		end -- 5802
	else -- 5802
		self.aimHold = 0 -- 5805
		self.bottleAimX = -1 -- 5806
		self.bottleAimCancelLatch = false -- 5807
	end -- 5807
	local fly = self.bottleFly -- 5812
	if fly ~= nil then -- 5813
		fly.t = fly.t + dt -- 5814
		fly.x = fly.x0 + fly.vx * fly.t -- 5815
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5816
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5817
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5818
			self:landBottle(fly) -- 5819
		end -- 5819
	end -- 5819
	if self.bottleLandT > 0 then -- 5822
		self.bottleLandT = self.bottleLandT - dt -- 5823
	end -- 5823
	if scav ~= nil then -- 5826
		self:stepScav(dt, scav) -- 5827
	end -- 5827
	local line = self.room.passLine -- 5830
	if line ~= nil and not self.passed and p.x >= line then -- 5831
		self.passed = true -- 5832
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5833
	end -- 5833
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 5836
	if underTable then -- 5837
		self.footHintT = self.footHintT - 1 -- 5838
		if self.footHintT <= 0 then -- 5839
			self.footHintT = 90 -- 5840
			local sdx = self.scavX - p.x -- 5841
			local sdz = self.scavDepth - p.depth -- 5842
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 5843
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5844
			local heard = self.scavState == "chase" or near and not walkingAway -- 5845
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5846
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5847
		end -- 5847
	else -- 5847
		self.footHintT = 0 -- 5850
	end -- 5850
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5853
		self.ditchHinted = true -- 5854
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5855
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5856
	end -- 5856
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5859
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5861
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5862
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5863
	end -- 5863
end -- 5744
function Play.prototype.bottleEnd(self) -- 5868
	if self.bottleMapper ~= nil then -- 5869
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5870
		hit.x = math.max( -- 5871
			self.room.minX + 12, -- 5871
			math.min(self.room.maxX - 12, hit.x) -- 5871
		) -- 5871
		return hit -- 5872
	end -- 5872
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5874
	local clampedX = math.max( -- 5877
		self.room.minX + 12, -- 5877
		math.min(self.room.maxX - 12, aim.x) -- 5877
	) -- 5877
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5878
	return {x = clampedX, y = g, depth = 0} -- 5879
end -- 5868
function Play.prototype.throwBottle(self, ____end) -- 5883
	local tx = ____end.x -- 5884
	local ty = ____end.y -- 5885
	local p = self.player -- 5886
	local dir = tx >= p.x and 1 or -1 -- 5888
	p.facing = dir -- 5889
	local x0 = p.x + dir * 10 -- 5890
	local y0 = p.y + p.h * 0.7 -- 5891
	self.bottleTargetX = tx -- 5892
	self.bottleTargetY = ty -- 5893
	self.bottleSurfaceY = ty -- 5894
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5895
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5896
	self.bottleFly = { -- 5897
		x = x0, -- 5897
		y = y0, -- 5897
		x0 = x0, -- 5897
		y0 = y0, -- 5897
		vx = vx, -- 5897
		vy = vy, -- 5897
		t = 0, -- 5897
		startDepth = p.depth, -- 5897
		target = ____end -- 5897
	} -- 5897
	self.hasBottle = false -- 5898
	self:flashSet("投出", 0.4) -- 5899
	self:emit( -- 5900
		"bottleThrown", -- 5900
		{ -- 5900
			fromX = x0, -- 5901
			fromY = y0, -- 5902
			targetX = tx, -- 5903
			targetY = ty, -- 5904
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5905
		} -- 5905
	) -- 5905
end -- 5883
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5910
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5911
		return "soft" -- 5912
	end -- 5912
	local ____hitBasin_178 = hitBasin -- 5914
	if ____hitBasin_178 == nil then -- 5914
		____hitBasin_178 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5914
	end -- 5914
	if ____hitBasin_178 then -- 5914
		return "iron" -- 5915
	end -- 5915
	return "brick" -- 5917
end -- 5910
function Play.prototype.landBottle(self, fly) -- 5921
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5922
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5923
	local s = self.room.scavenger -- 5924
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5925
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5926
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5927
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5928
	self.bottleFly = nil -- 5929
	self.bottleTargetX = -1 -- 5930
	self.bottleTargetY = 0 -- 5931
	self.bottleSurfaceY = -1 -- 5932
	self.bottleLandX = x -- 5933
	self.bottleLandY = y -- 5934
	self.bottleLandDepth = fly.target.depth -- 5935
	self.bottleLandSurface = surface -- 5936
	self.bottleLandT = 0.9 -- 5937
	self:emit("bottleLanded", { -- 5938
		x = x, -- 5939
		y = y, -- 5940
		surface = surface, -- 5941
		heard = heard, -- 5942
		resonance = surface == "iron", -- 5943
		stallTicks = heard and stallTicks or 0, -- 5944
		scavState = self.scavState -- 5945
	}) -- 5945
	self:hearBottle(x, surface, fly.target.depth) -- 5947
end -- 5921
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 5951
	if surface == nil then -- 5951
		surface = "brick" -- 5951
	end -- 5951
	if landDepth == nil then -- 5951
		landDepth = SCAVENGER_DEPTH -- 5951
	end -- 5951
	local s = self.room.scavenger -- 5952
	if s == nil then -- 5953
		return -- 5954
	end -- 5954
	if surface == "soft" then -- 5956
		self:flashSet("落在软土 · 没出声", 0.8) -- 5957
		return -- 5958
	end -- 5958
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5960
	if math.abs(x - self.scavX) > effRange then -- 5961
		self:flashSet("落地 · 他没听见", 0.6) -- 5962
		return -- 5963
	end -- 5963
	self.scavChase = false -- 5966
	self.scavSee = 0 -- 5967
	self.scavState = "turn" -- 5968
	self.scavT = s.hearTicks -- 5969
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5970
	local road = self.room.depth -- 5972
	local minD = road ~= nil and road.min + 12 or -40 -- 5973
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 5974
	self.scavTargetDepth = surface == "iron" and math.max( -- 5975
		minD, -- 5976
		math.min(maxD, 14) -- 5976
	) or math.max( -- 5977
		minD, -- 5977
		math.min(maxD, landDepth) -- 5977
	) -- 5977
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5978
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5979
end -- 5951
function Play.prototype.stepScav(self, dt, s) -- 5983
	if self.scavState == "chase" then -- 5985
		return -- 5986
	end -- 5986
	if self.scavState == "turn" then -- 5988
		self.scavT = self.scavT - 1 -- 5989
		if self.scavT <= 0 then -- 5990
			self.scavState = "walk" -- 5991
		end -- 5991
		return -- 5993
	end -- 5993
	if self.scavState == "walk" then -- 5995
		local moved = self:moveNpcOnPlane( -- 5996
			self.scavX, -- 5996
			self.scavDepth, -- 5996
			self.scavTargetX, -- 5996
			self.scavTargetDepth, -- 5996
			s.approachSpeed, -- 5996
			dt, -- 5996
			14, -- 5996
			9, -- 5996
			s.h -- 5996
		) -- 5996
		self.scavX = moved.x -- 5997
		self.scavDepth = moved.depth -- 5998
		if moved.arrived then -- 5999
			self.scavState = "stall" -- 6000
			self.scavT = s.stallTicks + self.scavStallBonus -- 6001
			self.scavStallBonus = 0 -- 6002
			return -- 6003
		end -- 6003
		return -- 6005
	end -- 6005
	if self.scavState == "stall" then -- 6007
		self.scavT = self.scavT - 1 -- 6008
		if self.scavT <= 0 then -- 6009
			self.scavState = "back" -- 6010
		end -- 6010
		return -- 6012
	end -- 6012
	if self.scavState == "back" then -- 6014
		local homeX = math.max( -- 6015
			s.x0, -- 6015
			math.min(s.x1, self.scavX) -- 6015
		) -- 6015
		local moved = self:moveNpcOnPlane( -- 6016
			self.scavX, -- 6016
			self.scavDepth, -- 6016
			homeX, -- 6016
			SCAVENGER_DEPTH, -- 6016
			s.approachSpeed, -- 6016
			dt, -- 6016
			14, -- 6016
			9, -- 6016
			s.h -- 6016
		) -- 6016
		self.scavX = moved.x -- 6017
		self.scavDepth = moved.depth -- 6018
		if moved.arrived then -- 6019
			self.scavDepth = SCAVENGER_DEPTH -- 6020
			self.scavState = "patrol" -- 6021
			return -- 6022
		end -- 6022
		return -- 6024
	end -- 6024
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 6026
	if self.scavX >= s.x1 then -- 6027
		self.scavX = s.x1 -- 6028
		self.scavDir = -1 -- 6029
	elseif self.scavX <= s.x0 then -- 6030
		self.scavX = s.x0 -- 6031
		self.scavDir = 1 -- 6032
	end -- 6032
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 6034
	if math.abs(depthBack) > 0.5 then -- 6035
		local maxD = s.patrolSpeed * 0.6 * dt -- 6036
		self.scavDepth = self.scavDepth + math.max( -- 6037
			-maxD, -- 6037
			math.min(maxD, depthBack) -- 6037
		) -- 6037
	end -- 6037
end -- 5983
function Play.prototype.stepCart(self, dt, input) -- 6045
	local p = self.player -- 6046
	local c = self.room.cart -- 6047
	if self.gripping then -- 6049
		if not input.interact.held then -- 6050
			self.gripping = false -- 6051
			self:flashSet("松开车把", 0.4) -- 6052
			return -- 6053
		end -- 6053
	else -- 6053
		if not input.interact.pressed then -- 6056
			return -- 6057
		end -- 6057
		if not self:cartHandleInReach(p) then -- 6059
			return -- 6060
		end -- 6060
		local track = c.depth or 0 -- 6062
		if self:limitDepth(p, track) ~= track then -- 6063
			return -- 6064
		end -- 6064
		p.depth = track -- 6066
		p.depthSpeed = 0 -- 6067
		self.gripping = true -- 6068
		self:flashSet("握住车把", 0.4) -- 6069
		return -- 6070
	end -- 6070
	if self.cartDocked then -- 6073
		return -- 6074
	end -- 6074
	local dir = input.moveX -- 6076
	if dir == 0 then -- 6077
		return -- 6078
	end -- 6078
	local lo = math.min(c.startX, c.endX) -- 6080
	local hi = math.max(c.startX, c.endX) -- 6081
	local next = self.cartAxle + dir * CART_SPEED * dt -- 6082
	if next < lo then -- 6083
		next = lo -- 6084
	end -- 6084
	if next > hi then -- 6086
		next = hi -- 6087
	end -- 6087
	local delta = next - self.cartAxle -- 6089
	if delta == 0 then -- 6090
		return -- 6091
	end -- 6091
	self.cartAxle = next -- 6093
	p.x = p.x + delta -- 6094
	p.facing = dir > 0 and 1 or -1 -- 6095
	self:slideX(p, 0) -- 6096
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 6097
		self.gripping = false -- 6098
		self:flashSet("跟不上了，脱手", 0.6) -- 6099
		return -- 6100
	end -- 6100
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 6102
		self.cartDocked = true -- 6103
		self.gripping = false -- 6104
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 6105
		self:flashSet("车轮落窝", 1.2) -- 6106
		if self.room.key == "outside" then -- 6107
			self:finishOutsideCart() -- 6108
		end -- 6108
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 6110
		self:flashSet("车轮回到起点", 0.5) -- 6111
	end -- 6111
end -- 6045
function Play.prototype.requestRoom(self, key, reason) -- 6119
	if self.wantRoom ~= "" then -- 6122
		return -- 6123
	end -- 6123
	self.wantRoom = key -- 6125
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 6126
end -- 6119
function Play.prototype.checkCarryGate(self) -- 6133
	if self.room.key == "checkpoint" then -- 6134
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 6135
			self.carryCartAxle = self.cartAxle -- 6136
			self.carryCartDocked = self.cartDocked -- 6137
			self:requestRoom("gate", "检查站出口") -- 6138
			self:flashSet("出检查站 · 城门", 1.2) -- 6139
		end -- 6139
		return -- 6141
	end -- 6141
	if self.room.key == "outside" then -- 6143
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 6145
			self.checkpoint = 380 -- 6146
			self.checkpointCartAxle = self.cartAxle -- 6147
			self:flashSet("检查点 · 车已落窝", 1) -- 6148
		end -- 6148
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 6152
			self.carryCartAxle = self.cartAxle -- 6153
			self.carryCartDocked = self.cartDocked -- 6154
			self:requestRoom("village", "墙根走完") -- 6155
			self:flashSet("墙根走完 · 进村口", 1.2) -- 6156
		end -- 6156
	end -- 6156
end -- 6133
function Play.prototype.aimAt(self, wx, wy) -- 6163
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 6164
	self.aimX = s.x -- 6165
	self.aimY = s.y -- 6166
end -- 6163
function Play.prototype.shoot(self, a) -- 6169
	if self.isCampaign and self.reloadT > 0 then -- 6170
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 6171
		return -- 6172
	end -- 6172
	local ox = a.x + a.facing * 8 -- 6174
	local muzzleY = a.y + a.h * 0.72 -- 6175
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 6176
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 6178
	local dx = aim.x - ox -- 6181
	local dy = aim.y - oy -- 6182
	local len = math.sqrt(dx * dx + dy * dy) -- 6183
	if len < 0.001 then -- 6184
		dx = a.facing -- 6185
		dy = 0 -- 6186
	else -- 6186
		dx = dx / len -- 6188
		dy = dy / len -- 6189
	end -- 6189
	if dx ~= 0 then -- 6191
		a.facing = dx > 0 and 1 or -1 -- 6192
	end -- 6192
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 6195
	local hitEnemy = self:raycastEnemies(ray) -- 6196
	local tEnemy = hitEnemy.t -- 6197
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 6198
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 6199
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 6200
	local tWall = solid.t -- 6201
	local rawEffect = self:consumeReloadEffect() -- 6203
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 6204
	local reloadEffect = rawEffect -- 6205
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 6207
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 6208
	self.trace = { -- 6210
		x0 = ox, -- 6210
		y0 = oy, -- 6210
		x1 = ox + dx * t, -- 6210
		y1 = oy + dy * t, -- 6210
		hit = hit -- 6210
	} -- 6210
	self.traceT = 0.12 -- 6211
	self:applyFireDanger(ox) -- 6212
	local killed = false -- 6213
	if hit then -- 6214
		local i = hitEnemy.index -- 6215
		local e = self.enemies[i + 1] -- 6216
		local impactY = oy + dy * tEnemy -- 6217
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 6218
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 6219
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 6220
			local pushRank = self:talentRank("push_force") -- 6221
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 6222
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 6223
			e.hitT = 0.3 -- 6224
			if reloadEffect == "push" then -- 6225
				local kb = 46 + 24 * pushRank -- 6226
				e.x = math.max( -- 6227
					self.room.minX + 20, -- 6227
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 6227
				) -- 6227
				if pushRank > 0 then -- 6228
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6229
				end -- 6229
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6231
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 6232
			else -- 6232
				self:flashSet( -- 6234
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 6234
					0.8 -- 6234
				) -- 6234
			end -- 6234
			self:emit("shotResolved", { -- 6236
				hit = true, -- 6237
				enemyIndex = i, -- 6237
				enemyX = e.x, -- 6237
				aimX = aim.x, -- 6237
				aimY = aim.y, -- 6237
				impactX = ox + dx * t, -- 6238
				impactY = oy + dy * t, -- 6238
				shield = true -- 6238
			}) -- 6238
			self:beginReload() -- 6240
			return -- 6241
		end -- 6241
		e.alive = false -- 6243
		e.hitT = 0.4 -- 6244
		killed = true -- 6245
		self:flashSet("命中", 0.6) -- 6246
		self:dropFor(e) -- 6247
		local lpRank = self:talentRank("lantern_pierce") -- 6248
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 6249
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 6250
			self:blindNearby(e, blindRadius, i) -- 6251
		end -- 6251
		if reloadEffect == "push" then -- 6253
			local pushRank = self:talentRank("push_force") -- 6254
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 6255
			if pushRank > 0 then -- 6256
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 6257
			end -- 6257
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 6259
		elseif reloadEffect == "echo" then -- 6260
			local echoRank = self:talentRank("echo_wide") -- 6261
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 6262
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 6263
		elseif reloadEffect == "light" then -- 6264
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 6265
		end -- 6265
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 6267
		self:damageProp(solid.box, 1) -- 6268
	else -- 6268
		self:flashSet("打空", 0.35) -- 6270
	end -- 6270
	if self.isCampaign then -- 6272
		self:beginReload() -- 6273
	end -- 6273
	self:emit("shotResolved", { -- 6275
		hit = hit, -- 6276
		enemyIndex = hit and hitEnemy.index or -1, -- 6277
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 6278
		aimX = aim.x, -- 6279
		aimY = aim.y, -- 6280
		impactX = ox + dx * t, -- 6281
		impactY = oy + dy * t -- 6282
	}) -- 6282
end -- 6169
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 6287
	local i = 0 -- 6288
	do -- 6288
		i = 0 -- 6289
		while i < #self.enemies do -- 6289
			do -- 6289
				if i == skipIndex then -- 6290
					goto __continue1076 -- 6291
				end -- 6291
				local e = self.enemies[i + 1] -- 6293
				if not e.alive or math.abs(e.x - center.x) > radius then -- 6294
					goto __continue1076 -- 6295
				end -- 6295
				e.warnT = 0 -- 6297
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 6298
				local pushDir = e.x >= center.x and 1 or -1 -- 6299
				e.x = math.max( -- 6300
					self.room.minX + 20, -- 6300
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 6300
				) -- 6300
			end -- 6300
			::__continue1076:: -- 6300
			i = i + 1 -- 6289
		end -- 6289
	end -- 6289
end -- 6287
function Play.prototype.applyFireDanger(self, shotX) -- 6305
	local ____temp_184 = self.isCampaign and self.run.joined -- 6306
	if ____temp_184 then -- 6306
		local ____opt_179 = self.room.campaign -- 6307
		local ____temp_183 = (____opt_179 and ____opt_179.chapter) == "S" -- 6307
		if not ____temp_183 then -- 6307
			local ____opt_181 = self.room.campaign -- 6307
			____temp_183 = (____opt_181 and ____opt_181.chapter) == "C" -- 6307
		end -- 6307
		____temp_184 = ____temp_183 -- 6306
	end -- 6306
	local isStorySc = ____temp_184 -- 6306
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 6308
		return -- 6309
	end -- 6309
	local dangerX = shotX -- 6311
	local best = -1 -- 6312
	local bestD = 1000000000 -- 6313
	local i = 0 -- 6314
	do -- 6314
		i = 0 -- 6315
		while i < #self.enemies do -- 6315
			do -- 6315
				local e = self.enemies[i + 1] -- 6316
				if not e.alive then -- 6317
					goto __continue1082 -- 6318
				end -- 6318
				local d = math.abs(e.x - self.partner.x) -- 6320
				if d < bestD then -- 6321
					bestD = d -- 6322
					best = i -- 6323
				end -- 6323
			end -- 6323
			::__continue1082:: -- 6323
			i = i + 1 -- 6315
		end -- 6315
	end -- 6315
	if best >= 0 then -- 6326
		dangerX = self.enemies[best + 1].x -- 6327
	end -- 6327
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 6330
		return -- 6331
	end -- 6331
	local exposed = self:childExposed(dangerX) -- 6333
	local before = self.escort.fear -- 6334
	local dangerId = self.nextDangerId -- 6335
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 6336
	self.nextDangerId = self.nextDangerId + 1 -- 6337
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 6338
	if after > before then -- 6339
		self:flashSet( -- 6340
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 6340
			1 -- 6340
		) -- 6340
	elseif not exposed then -- 6341
		self:flashSet("枪声没够到她", 0.5) -- 6342
	end -- 6342
end -- 6305
function Play.prototype.childExposed(self, dangerX) -- 6347
	local c = self.partner -- 6348
	if not c.alive then -- 6349
		return false -- 6350
	end -- 6350
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 6352
		self.boxes, -- 6353
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 6353
	) then -- 6353
		return false -- 6354
	end -- 6354
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 6356
		return false -- 6357
	end -- 6357
	local toDanger = dangerX - c.x -- 6359
	local toPlayer = self.player.x - c.x -- 6360
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 6361
		return false -- 6363
	end -- 6363
	return true -- 6365
end -- 6347
function Play.prototype.raycastEnemies(self, ray) -- 6369
	local best = -1 -- 6370
	local bestI = -1 -- 6371
	do -- 6371
		local i = 0 -- 6372
		while i < #self.enemies do -- 6372
			do -- 6372
				local e = self.enemies[i + 1] -- 6373
				if not e.alive then -- 6374
					goto __continue1097 -- 6375
				end -- 6375
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6377
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 6378
				if t >= 0 and (best < 0 or t < best) then -- 6379
					best = t -- 6380
					bestI = i -- 6381
				end -- 6381
			end -- 6381
			::__continue1097:: -- 6381
			i = i + 1 -- 6372
		end -- 6372
	end -- 6372
	return {t = best, index = bestI} -- 6384
end -- 6369
function Play.prototype.raycastWorld(self, ray) -- 6387
	return self:raycastSolid(ray).t -- 6388
end -- 6387
function Play.prototype.raycastSolid(self, ray) -- 6392
	local best = -1 -- 6393
	local bestBox = nil -- 6394
	for ____, box in ipairs(self.boxes) do -- 6395
		do -- 6395
			if box.broken == true or box.hidden == true then -- 6396
				goto __continue1102 -- 6397
			end -- 6397
			local t = hitBox(ray, box) -- 6402
			if t > 2 and (best < 0 or t < best) then -- 6404
				best = t -- 6405
				bestBox = box -- 6406
			end -- 6406
		end -- 6406
		::__continue1102:: -- 6406
	end -- 6406
	if ray.dy < 0 then -- 6409
		local t = -ray.y / ray.dy -- 6410
		if t >= 0 and (best < 0 or t < best) then -- 6411
			best = t -- 6412
			bestBox = nil -- 6413
		end -- 6413
	end -- 6413
	return {t = best, box = bestBox} -- 6416
end -- 6392
function Play.prototype.dropFor(self, e) -- 6420
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 6421
		return -- 6422
	end -- 6422
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 6424
		return -- 6425
	end -- 6425
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 6427
	local ____self_pickups_185 = self.pickups -- 6428
	____self_pickups_185[#____self_pickups_185 + 1] = { -- 6428
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 6429
		kind = e.drop, -- 6429
		x = e.x, -- 6429
		y = e.y, -- 6429
		depth = e.depth, -- 6430
		label = label .. " ×1" -- 6430
	} -- 6430
	self:log("掉落 " .. label) -- 6432
end -- 6420
function Play.prototype.damageProp(self, b, amount) -- 6436
	if b.breakable == nil or b.broken == true then -- 6437
		return -- 6438
	end -- 6438
	local ____b_breakable_186, ____hp_187 = b.breakable, "hp" -- 6440
	____b_breakable_186[____hp_187] = ____b_breakable_186[____hp_187] - amount -- 6440
	if b.breakable.hp > 0 then -- 6441
		if b.id ~= nil then -- 6442
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 6443
			state.hp = b.breakable.hp -- 6444
			self.run.props[b.id] = state -- 6445
		end -- 6445
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 6447
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 6448
		return -- 6449
	end -- 6449
	b.broken = true -- 6451
	for ____, other in ipairs(self.boxes) do -- 6452
		if other.id ~= nil and other.id == b.id then -- 6453
			other.broken = true -- 6454
		end -- 6454
	end -- 6454
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 6457
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 6458
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 6459
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 6460
end -- 6436
function Play.prototype.slideDepth(self, a, distance) -- 6464
	a.depth = self:limitDepth(a, a.depth + distance) -- 6465
end -- 6464
function Play.prototype.limitDepth(self, a, target) -- 6468
	local road = self.room.depth -- 6469
	if road == nil or target == a.depth then -- 6470
		return a.depth -- 6471
	end -- 6471
	local next = math.max( -- 6473
		road.min, -- 6473
		math.min(road.max, target) -- 6473
	) -- 6473
	local half = a.w / 2 -- 6474
	for ____, b in ipairs(self.boxes) do -- 6475
		do -- 6475
			local footprint = b.depth -- 6476
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6477
				goto __continue1121 -- 6481
			end -- 6481
			local front = footprint.min - ACTOR_DEPTH_HALF -- 6483
			local back = footprint.max + ACTOR_DEPTH_HALF -- 6484
			if a.depth <= front and next > front then -- 6485
				next = front -- 6486
			elseif a.depth >= back and next < back then -- 6487
				next = back -- 6488
			end -- 6488
		end -- 6488
		::__continue1121:: -- 6488
	end -- 6488
	return next -- 6491
end -- 6468
function Play.prototype.cartLatchBounds(self) -- 6495
	if self.room.key ~= "outside" or self.cartDocked then -- 6496
		return nil -- 6496
	end -- 6496
	local arch = self.room.arch -- 6497
	local halfWidth = self.room.cart.bodyW / 2 -- 6498
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 6499
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 6500
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 6501
end -- 6495
function Play.prototype.slideX(self, a, dx) -- 6505
	local nx = a.x + dx -- 6506
	local half = a.w / 2 -- 6507
	local room = self.room -- 6508
	nx = math.max( -- 6509
		room.minX + half, -- 6509
		math.min(room.maxX - half, nx) -- 6509
	) -- 6509
	local i = 0 -- 6510
	do -- 6510
		i = 0 -- 6511
		while i < #self.boxes do -- 6511
			do -- 6511
				local b = self.boxes[i + 1] -- 6512
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6513
					goto __continue1130 -- 6514
				end -- 6514
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6516
					goto __continue1130 -- 6517
				end -- 6517
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 6519
					goto __continue1130 -- 6520
				end -- 6520
				if nx + half > b.x0 and nx - half < b.x1 then -- 6522
					if a.x <= b.x0 then -- 6523
						nx = b.x0 - half -- 6524
					elseif a.x >= b.x1 then -- 6525
						nx = b.x1 + half -- 6526
					else -- 6526
						local canEscapeLeft = b.x0 - half >= room.minX -- 6528
						local canEscapeRight = b.x1 + half <= room.maxX -- 6529
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 6530
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6531
						if not movingOut then -- 6532
							nx = a.x -- 6533
						end -- 6533
					end -- 6533
				end -- 6533
			end -- 6533
			::__continue1130:: -- 6533
			i = i + 1 -- 6511
		end -- 6511
	end -- 6511
	local latch = self:cartLatchBounds() -- 6538
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 6539
		if a.x <= latch.x then -- 6542
			nx = latch.x - half -- 6543
		elseif a.x >= latch.x + latch.width then -- 6544
			nx = latch.x + latch.width + half -- 6545
		else -- 6545
			local canEscapeLeft = latch.x - half >= room.minX -- 6547
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 6548
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 6549
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 6550
			if not movingOut then -- 6551
				nx = a.x -- 6552
			end -- 6552
		end -- 6552
	end -- 6552
	a.x = nx -- 6556
end -- 6505
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 6560
	local gMul = 1 -- 6561
	if usePlayerFeel == true then -- 6562
		if self.jumpCutActive and a.vy > 80 then -- 6563
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 6565
		end -- 6565
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 6567
			gMul = 0.8 -- 6568
		elseif not a.onGround and a.vy < -55 then -- 6569
			gMul = 1.24 -- 6570
		end -- 6570
	end -- 6570
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 6573
	if a.vy < -900 then -- 6574
		a.vy = -900 -- 6575
	end -- 6575
	local ny = a.y + a.vy * dt -- 6577
	local half = a.w / 2 -- 6578
	if a.vy <= 0 then -- 6579
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 6581
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 6582
		local ground = self:groundAt( -- 6583
			a.x, -- 6583
			a.y + 0.5 + reach, -- 6583
			half, -- 6583
			a.depth, -- 6583
			crouchRise -- 6583
		) -- 6583
		if ny <= ground then -- 6584
			ny = ground -- 6585
			a.vy = 0 -- 6586
			a.onGround = true -- 6587
		else -- 6587
			a.onGround = false -- 6589
		end -- 6589
	else -- 6589
		a.onGround = false -- 6592
		local i = 0 -- 6593
		do -- 6593
			i = 0 -- 6594
			while i < #self.boxes do -- 6594
				do -- 6594
					local b = self.boxes[i + 1] -- 6595
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 6596
						goto __continue1155 -- 6597
					end -- 6597
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 6599
						goto __continue1155 -- 6600
					end -- 6600
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 6602
						goto __continue1155 -- 6603
					end -- 6603
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 6605
						ny = b.y0 - a.h -- 6606
						a.vy = 0 -- 6607
					end -- 6607
				end -- 6607
				::__continue1155:: -- 6607
				i = i + 1 -- 6594
			end -- 6594
		end -- 6594
	end -- 6594
	a.y = ny -- 6611
end -- 6560
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 6615
	if depth == nil then -- 6615
		depth = 0 -- 6615
	end -- 6615
	if crouchRise == nil then -- 6615
		crouchRise = 0 -- 6615
	end -- 6615
	local g = -9999 -- 6616
	local i = 0 -- 6617
	do -- 6617
		i = 0 -- 6618
		while i < #self.floors do -- 6618
			local f = self.floors[i + 1] -- 6619
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 6620
				g = f.y1 -- 6622
			end -- 6622
			i = i + 1 -- 6618
		end -- 6618
	end -- 6618
	do -- 6618
		i = 0 -- 6625
		while i < #self.boxes do -- 6625
			do -- 6625
				local b = self.boxes[i + 1] -- 6626
				if b.broken == true or b.hidden == true or b.soft == true then -- 6627
					goto __continue1165 -- 6628
				end -- 6628
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 6630
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 6631
					g = b.y1 -- 6633
				end -- 6633
			end -- 6633
			::__continue1165:: -- 6633
			i = i + 1 -- 6625
		end -- 6625
	end -- 6625
	return g -- 6636
end -- 6615
function Play.prototype.updateCamera(self, dt) -- 6639
	local p = self.player -- 6640
	local tx = p.x + p.facing * 30 -- 6641
	local ty = p.y + CAM_LOOK_UP -- 6642
	local k = math.min(1, CAM_FOLLOW * dt) -- 6643
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 6644
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 6645
end -- 6639
function Play.prototype.clampCamera(self, w, h) -- 6649
	local room = self.room -- 6650
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 6651
	local spanX = room.maxX - room.minX -- 6652
	if spanX <= halfW * 2 then -- 6653
		self.cam.x = (room.minX + room.maxX) / 2 -- 6654
	else -- 6654
		self.cam.x = math.max( -- 6656
			room.minX + halfW, -- 6656
			math.min(room.maxX - halfW, self.cam.x) -- 6656
		) -- 6656
	end -- 6656
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 6659
	local spanY = room.height -- 6660
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 6661
	if spanY <= halfH * 2 then -- 6662
		self.cam.y = camY -- 6663
	else -- 6663
		self.cam.y = math.max( -- 6665
			camY, -- 6665
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 6665
		) -- 6665
	end -- 6665
end -- 6649
function Play.prototype.flashSet(self, text, t) -- 6669
	self.flash = text -- 6670
	self.flashT = t -- 6671
end -- 6669
function Play.prototype.statusText(self) -- 6675
	local p = self.player -- 6676
	local parts = {} -- 6677
	local who = self.childMode and "小满" or "周戍" -- 6678
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 6679
	if self.room.key == "prologue" then -- 6681
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6682
		if self.phase == "prologue-wake" then -- 6683
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 6684
		elseif self.phase == "prologue-shadow" then -- 6685
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 6686
		elseif self.phase == "prologue-escape" then -- 6687
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 6688
		elseif self.phase == "prologue-hide" then -- 6689
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 6690
		elseif self.phase == "prologue-wait" then -- 6691
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 6692
		elseif self.phase == "prologue-give" then -- 6693
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 6694
		else -- 6694
			parts[#parts + 1] = "跟随" -- 6696
		end -- 6696
		if self.paused then -- 6698
			parts[#parts + 1] = "已暂停" -- 6699
		end -- 6699
		return table.concat(parts, " · ") -- 6701
	end -- 6701
	if self.room.key == "street" then -- 6703
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6704
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6705
		if self.paused then -- 6706
			parts[#parts + 1] = "已暂停" -- 6707
		end -- 6707
		return table.concat(parts, " · ") -- 6709
	end -- 6709
	if self.room.key == "gate" then -- 6711
		local ____temp_188 -- 6712
		if self.room.story == nil then -- 6712
			____temp_188 = nil -- 6712
		else -- 6712
			____temp_188 = self.room.story.gate -- 6712
		end -- 6712
		local g = ____temp_188 -- 6712
		if g ~= nil then -- 6713
			parts[#parts + 1] = self:gateLabel() -- 6714
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 6715
				0, -- 6716
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 6716
			))) .. " 秒" -- 6716
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 6717
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6718
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 6719
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 6720
			if self.gateFailCount > 0 then -- 6721
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 6722
			end -- 6722
			if self.flash ~= "" then -- 6724
				parts[#parts + 1] = self.flash -- 6725
			end -- 6725
		end -- 6725
		if self.paused then -- 6728
			parts[#parts + 1] = "已暂停" -- 6729
		end -- 6729
		return table.concat(parts, " · ") -- 6731
	end -- 6731
	if self.room.key == "forest" then -- 6733
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6734
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6735
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6736
		if self.caughtT > 0 then -- 6737
			parts[#parts + 1] = "复位中" -- 6738
		end -- 6738
		if self.paused then -- 6740
			parts[#parts + 1] = "已暂停" -- 6741
		end -- 6741
		return table.concat(parts, " · ") -- 6743
	end -- 6743
	if self.room.key == "tower" then -- 6745
		if self.phase == "tower-wait" then -- 6746
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6747
		elseif self.phase == "tower-knock" then -- 6748
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6749
		elseif self.phase == "tower-enter" then -- 6750
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6751
		elseif self.phase == "tower-desk" then -- 6752
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6753
		elseif self.phase == "tower-given" then -- 6754
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6755
		else -- 6755
			parts[#parts + 1] = "片尾" -- 6757
		end -- 6757
		if self.paused then -- 6759
			parts[#parts + 1] = "已暂停" -- 6760
		end -- 6760
		return table.concat(parts, " · ") -- 6762
	end -- 6762
	if self.room.key == "village" then -- 6764
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6765
		if self.hasBottle then -- 6766
			parts[#parts + 1] = "有瓶" -- 6767
		elseif self.bottleFly ~= nil then -- 6768
			parts[#parts + 1] = "瓶在飞" -- 6769
		else -- 6769
			parts[#parts + 1] = "空手" -- 6771
		end -- 6771
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6773
		if self.scavChase then -- 6774
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6775
		end -- 6775
		if self.passed then -- 6777
			parts[#parts + 1] = "已过通行线" -- 6778
		end -- 6778
		if self.paused then -- 6780
			parts[#parts + 1] = "已暂停" -- 6781
		end -- 6781
		return table.concat(parts, " · ") -- 6783
	end -- 6783
	local isChild = self.childMode -- 6786
	if isChild then -- 6787
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6788
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6789
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6790
	else -- 6790
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6792
		if p.rollT > 0 then -- 6793
			parts[#parts + 1] = "翻滚中" -- 6794
		end -- 6794
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6796
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6797
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6798
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6799
	end -- 6799
	if self.checkpoint >= 0 then -- 6801
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6802
	end -- 6802
	if self.paused then -- 6804
		parts[#parts + 1] = "已暂停" -- 6805
	end -- 6805
	return table.concat(parts, " · ") -- 6807
end -- 6675
function Play.prototype.aliveEnemies(self) -- 6811
	local n = 0 -- 6812
	local i = 0 -- 6813
	do -- 6813
		i = 0 -- 6814
		while i < #self.enemies do -- 6814
			if self.enemies[i + 1].alive then -- 6815
				n = n + 1 -- 6816
			end -- 6816
			i = i + 1 -- 6814
		end -- 6814
	end -- 6814
	return n -- 6819
end -- 6811
function Play.prototype.threatened(self) -- 6824
	do -- 6824
		local i = 0 -- 6825
		while i < #self.enemies do -- 6825
			local e = self.enemies[i + 1] -- 6826
			if e.alive and e.warnT > 0 then -- 6827
				return true -- 6828
			end -- 6828
			i = i + 1 -- 6825
		end -- 6825
	end -- 6825
	return false -- 6831
end -- 6824
function Play.prototype.gateSecondsLeft(self) -- 6834
	local ____temp_189 -- 6835
	if self.room.story == nil then -- 6835
		____temp_189 = nil -- 6835
	else -- 6835
		____temp_189 = self.room.story.gate -- 6835
	end -- 6835
	local g = ____temp_189 -- 6835
	if g == nil then -- 6836
		return 0 -- 6837
	end -- 6837
	return math.max( -- 6839
		0, -- 6839
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6839
	) -- 6839
end -- 6834
function Play.prototype.gateLabel(self) -- 6842
	if self.phase == "gate-idle" then -- 6843
		return "待就位" -- 6844
	end -- 6844
	if self.phase == "gate-hold" then -- 6846
		return "守点中" -- 6847
	end -- 6847
	if self.phase == "gate-send" then -- 6849
		return "送别" -- 6850
	end -- 6850
	if self.phase == "gate-farewell" then -- 6852
		return "嘱咐 " .. tostring(self.phaseTick) -- 6853
	end -- 6853
	if self.phase == "gate-count" then -- 6855
		return "数数 " .. tostring(self.countTick) -- 6856
	end -- 6856
	return "她走" -- 6858
end -- 6842
function Play.prototype.dogLabel(self) -- 6862
	if self.dogState == "ear" then -- 6863
		return "转耳" -- 6864
	end -- 6864
	if self.dogState == "chase" then -- 6866
		return "追" -- 6867
	end -- 6867
	if self.dogState == "sniff" then -- 6869
		return "停" -- 6870
	end -- 6870
	if self.dogState == "back" then -- 6872
		return "回线" -- 6873
	end -- 6873
	return "巡逻" -- 6875
end -- 6862
function Play.prototype.doorXOf(self) -- 6878
	local ____temp_190 -- 6879
	if self.room.story == nil then -- 6879
		____temp_190 = nil -- 6879
	else -- 6879
		____temp_190 = self.room.story.tower -- 6879
	end -- 6879
	local t = ____temp_190 -- 6879
	return t == nil and 0 or t.doorX -- 6880
end -- 6878
function Play.prototype.scavLabel(self) -- 6884
	if self.scavState == "chase" then -- 6885
		return "追" -- 6886
	end -- 6886
	if self.scavState == "turn" then -- 6888
		return "转头" -- 6889
	end -- 6889
	if self.scavState == "walk" then -- 6891
		return "赶来" -- 6892
	end -- 6892
	if self.scavState == "stall" then -- 6894
		return "停住" -- 6895
	end -- 6895
	if self.scavState == "back" then -- 6897
		return "回位" -- 6898
	end -- 6898
	return "巡逻" -- 6900
end -- 6884
function Play.prototype.hintText(self) -- 6904
	if self.paused then -- 6905
		return "Esc 继续 · R 重置" -- 6906
	end -- 6906
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6910
		if self:threatened() then -- 6911
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6912
		end -- 6912
		if self.coverHug then -- 6914
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6915
		end -- 6915
		if self.coverNear then -- 6917
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6918
		end -- 6918
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6920
	end -- 6920
	if self.flash ~= "" then -- 6922
		return self.flash -- 6923
	end -- 6923
	if self.room.key == "prologue" then -- 6925
		if self.phase == "prologue-wake" then -- 6926
			return "父亲在门外唤 · 小满睁眼" -- 6927
		end -- 6927
		if self.phase == "prologue-shadow" then -- 6929
			return "墙上两道人影 · 碗滚到脚边" -- 6930
		end -- 6930
		if self.phase == "prologue-escape" then -- 6932
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6933
		end -- 6933
		if self.phase == "prologue-hide" then -- 6935
			return "柜门合上 · 屏住呼吸" -- 6936
		end -- 6936
		if self.phase == "prologue-wait" then -- 6938
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6939
			return near and "点 E 递出红布袋与铜腰牌 · 纸条折在里头" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6940
		end -- 6940
		if self.phase == "prologue-give" then -- 6942
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6943
		end -- 6943
		return "她跟着你了 · 两人一起走到门口 680" -- 6945
	end -- 6945
	if self.room.key == "street" then -- 6947
		if self:aliveEnemies() > 0 then -- 6948
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6949
		end -- 6949
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6951
	end -- 6951
	if self.room.key == "gate" then -- 6953
		local ____temp_191 -- 6954
		if self.room.story == nil then -- 6954
			____temp_191 = nil -- 6954
		else -- 6954
			____temp_191 = self.room.story.gate -- 6954
		end -- 6954
		local g = ____temp_191 -- 6954
		if g ~= nil then -- 6955
			if self.phase == "gate-idle" then -- 6956
				if self.gateNeedConfirm then -- 6957
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 6958
				end -- 6958
				if self:isGatePartnerReady() then -- 6962
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 6963
				end -- 6963
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 6967
			end -- 6967
			if self.phase == "gate-hold" then -- 6969
				if self.coveredFlash > 0 then -- 6970
					return "掩体挡下了这一枪 · 别露头" -- 6971
				end -- 6971
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6973
			end -- 6973
			if self.phase == "gate-send" then -- 6975
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6976
			end -- 6976
			if self.phase == "gate-farewell" then -- 6978
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6979
			end -- 6979
			if self.phase == "gate-count" then -- 6981
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6982
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6983
				end -- 6983
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6985
			end -- 6985
			return "她自己走 · 向右走出城门" -- 6987
		end -- 6987
	end -- 6987
	if self.room.key == "forest" then -- 6990
		if self.dogState == "chase" then -- 6991
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6992
		end -- 6992
		if self.dogState == "ear" then -- 6994
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6995
		end -- 6995
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6997
	end -- 6997
	if self.room.key == "tower" then -- 6999
		if self.phase == "tower-wait" then -- 7000
			return "走到门前 445 点一次 E 敲两下" -- 7001
		end -- 7001
		if self.phase == "tower-knock" then -- 7003
			return "敲两下 · 等门开" -- 7004
		end -- 7004
		if self.phase == "tower-given" then -- 7006
			return "递交红布袋、铜腰牌与纸条 · 看登记簿最后一行" -- 7007
		end -- 7007
		return "片尾 · 点 E 再玩一次，回到序章" -- 7009
	end -- 7009
	if self.room.key == "village" then -- 7011
		if self.bottleFly ~= nil then -- 7012
			return "等瓶子落地 · 触地才发声" -- 7013
		end -- 7013
		if self.hasBottle then -- 7015
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 7016
		end -- 7016
		if self.passed then -- 7018
			return "右侧暗渠口 · 蹲下向后墙走" -- 7019
		end -- 7019
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 7021
	end -- 7021
	if self.room.key == "outside" then -- 7023
		if self.focusCart then -- 7024
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 7025
		end -- 7025
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 7027
	end -- 7027
	if self.escort.state == "frozen" then -- 7029
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 7030
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 7031
		end -- 7031
		return "小满吓住了 · 走过去，靠近再点 E" -- 7033
	end -- 7033
	if self.escort.state == "calming" then -- 7035
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 7036
	end -- 7036
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 7038
end -- 6904
__TS__SetDescriptor( -- 6904
	Play.prototype, -- 6904
	"paused", -- 6904
	{ -- 6904
		get = function(self) -- 6904
			return self.isPaused -- 734
		end, -- 734
		set = function(self, value) -- 735
			self.isPaused = value -- 736
			if value then -- 737
				self.jumpBufT = 0 -- 737
			end -- 737
		end -- 737
	}, -- 737
	true -- 737
) -- 737
return ____exports -- 737
