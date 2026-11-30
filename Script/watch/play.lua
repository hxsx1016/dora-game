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
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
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
local ____run = require("Script.watch.run") -- 17
local ALL_TALENTS = ____run.ALL_TALENTS -- 18
local createRun = ____run.createRun -- 18
local createStoryTalents = ____run.createStoryTalents -- 18
local draftTalentOffers = ____run.draftTalentOffers -- 18
local mmss = ____run.mmss -- 19
local pickEscortVariant = ____run.pickEscortVariant -- 19
local talentNames = ____run.talentNames -- 19
local ____clock = require("Script.watch.clock") -- 22
local STEP = ____clock.STEP -- 22
local ____escort = require("Script.watch.escort") -- 23
local CALM_REACH = ____escort.CALM_REACH -- 23
local Escort = ____escort.Escort -- 23
local FEAR_MAX = ____escort.FEAR_MAX -- 23
local safeAnchorX = ____escort.safeAnchorX -- 23
local ____depth = require("Script.watch.depth") -- 24
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 24
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 24
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 24
local LANE_DEPTH = ____depth.LANE_DEPTH -- 24
local inReachDepth = ____depth.inReachDepth -- 24
local overlapsDepth = ____depth.overlapsDepth -- 24
local ____reload = require("Script.watch.reload") -- 25
local RELOAD_ANSWER_PER_WORLD = ____reload.RELOAD_ANSWER_PER_WORLD -- 26
local RELOAD_ANSWER_TICKS = ____reload.RELOAD_ANSWER_TICKS -- 26
local RELOAD_START = ____reload.RELOAD_START -- 26
local RELOAD_TARGET = ____reload.RELOAD_TARGET -- 26
local reloadAdjacent = ____reload.reloadAdjacent -- 27
local reloadEffectName = ____reload.reloadEffectName -- 27
local reloadEffectOf = ____reload.reloadEffectOf -- 27
local reloadPathValid = ____reload.reloadPathValid -- 27
local ____craft = require("Script.watch.craft") -- 29
local ARTIFACT_WEAPON_ID = ____craft.ARTIFACT_WEAPON_ID -- 30
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 30
local findRecipe = ____craft.findRecipe -- 30
local missingMaterials = ____craft.missingMaterials -- 30
local payMaterials = ____craft.payMaterials -- 30
local weaponEffectOf = ____craft.weaponEffectOf -- 30
local weaponNameOf = ____craft.weaponNameOf -- 30
function makeActor(room, index) -- 6105
	local sp = room.spawns -- 6106
	if index < 0 or index >= #sp then -- 6106
		return { -- 6108
			x = 0, -- 6108
			y = 0, -- 6108
			depth = 0, -- 6108
			depthSpeed = 0, -- 6108
			vx = 0, -- 6108
			vy = 0, -- 6108
			w = CHILD_W, -- 6108
			h = CHILD_H, -- 6108
			onGround = true, -- 6108
			facing = 1, -- 6108
			crouch = false, -- 6108
			rollT = 0, -- 6108
			covered = false, -- 6108
			alive = false -- 6108
		} -- 6108
	end -- 6108
	local s = sp[index + 1] -- 6110
	local child = s.h < SOLDIER_H -- 6111
	local ground = room.depth -- 6112
	local depth = ground == nil and 0 or math.max( -- 6113
		ground.min, -- 6113
		math.min(ground.max, s.depth or 0) -- 6113
	) -- 6113
	return { -- 6114
		x = s.x, -- 6115
		y = s.y, -- 6115
		depth = depth, -- 6115
		depthSpeed = 0, -- 6115
		vx = 0, -- 6115
		vy = 0, -- 6115
		w = child and CHILD_W or SOLDIER_W, -- 6116
		h = child and CHILD_H or SOLDIER_H, -- 6117
		onGround = true, -- 6118
		facing = 1, -- 6118
		crouch = false, -- 6118
		rollT = 0, -- 6118
		covered = false, -- 6118
		alive = true -- 6118
	} -- 6118
end -- 6118
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6123
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6124
end -- 6123
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6131
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6132
end -- 6131
function rayInterval(origin, direction, min, max) -- 6139
	if direction == 0 then -- 6139
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6141
	end -- 6141
	local a = (min - origin) / direction -- 6143
	local b = (max - origin) / direction -- 6144
	return { -- 6145
		min = math.min(a, b), -- 6145
		max = math.max(a, b) -- 6145
	} -- 6145
end -- 6145
function hitBox(ray, box) -- 6149
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6150
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6151
	local enter = math.max(0, x.min, y.min) -- 6152
	local leave = math.min(99999, x.max, y.max) -- 6153
	if box.depth ~= nil then -- 6153
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6155
		enter = math.max(enter, depth.min) -- 6156
		leave = math.min(leave, depth.max) -- 6157
	end -- 6157
	return leave >= enter and enter or -1 -- 6159
end -- 6159
____exports.STEP = STEP -- 35
____exports.GRAVITY = 1000 -- 36
____exports.GATE_COUNT_END = 1440 -- 37
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 39
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 41
____exports.TOWER_CONFIRM_TICKS = 480 -- 42
local TOWER_REPLY_TICK = 12 -- 43
local TOWER_NAME_TICK = 60 -- 44
local TOWER_REGISTER_TICKS = 180 -- 45
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 47
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 49
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 53
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 55
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 57
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 59
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 61
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 63
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 65
function ____exports.gateCountAtTick(tick) -- 67
	if tick >= ____exports.GATE_COUNT_END then -- 67
		return 20 -- 68
	end -- 68
	if tick >= 1260 then -- 68
		return 19 -- 69
	end -- 69
	if tick >= 1080 then -- 69
		return 18 -- 70
	end -- 70
	if tick >= 480 then -- 70
		return 11 + math.floor((tick - 480) * 7 / 600) -- 71
	end -- 71
	return 1 + math.floor(math.max(0, tick) / 48) -- 72
end -- 67
____exports.BOTTLE_FLY_TIME = 0.62 -- 82
CHILD_W = 28 -- 157
CHILD_H = 56 -- 158
local CHILD_CROUCH_H = 34 -- 159
local CHILD_SPEED = 160 -- 160
local CHILD_SLOW = 80 -- 161
local CHILD_JUMP = 320 -- 162
SOLDIER_W = 30 -- 165
SOLDIER_H = 88 -- 166
local SOLDIER_SPEED = 264 -- 167
local ROLL_TIME = 0.35 -- 168
local ROLL_SPEED = 280 -- 169
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 171
local LEDGE_RISE = 60 -- 172
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 175
____exports.LOGIC_H = 180 -- 176
____exports.UNITS_PER_PX = 2 -- 177
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 179
local CAM_FOLLOW = 9 -- 180
local CAM_LOOK_UP = 46 -- 181
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 184
--- 握把触发半径。
____exports.CART_REACH = 70 -- 186
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local WARN_TICKS = 36 -- 189
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 191
local CONSUMABLE_CAP = 1 -- 192
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 194
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 196
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 198
local FIRE_COOLDOWN = 150 -- 199
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 201
local ENEMY_RANGE = 760 -- 202
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 204
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 206
local DEPTH_SPEED_RATIO = 0.55 -- 207
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 208
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 296
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 297
	if zoom < 1 then -- 297
		zoom = 1 -- 299
	end -- 299
	return { -- 301
		zoom = zoom, -- 302
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 303
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 304
	} -- 304
end -- 296
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 327
	if key == "prologue" then -- 327
		return "prologue-wait" -- 331
	end -- 331
	if key == "street" then -- 331
		return "street-run" -- 334
	end -- 334
	if key == "gate" then -- 334
		return "gate-idle" -- 337
	end -- 337
	if key == "gatepath" then -- 337
		return "gatepath-start" -- 340
	end -- 340
	if key == "forest" then -- 340
		return "forest-run" -- 343
	end -- 343
	if key == "tower" then -- 343
		return "tower-wait" -- 346
	end -- 346
	if key == "museum" then -- 346
		return "museum-cabinet" -- 349
	end -- 349
	return "run" -- 351
end -- 327
____exports.Play = __TS__Class() -- 354
local Play = ____exports.Play -- 354
Play.name = "Play" -- 354
function Play.prototype.____constructor(self, room, resume, run) -- 681
	self.enemies = {} -- 359
	self.boxes = {} -- 360
	self.floors = {} -- 361
	self.checkpoint = -1 -- 363
	self.flash = "" -- 365
	self.flashT = 0 -- 366
	self.traceT = 0 -- 369
	self.focusCart = false -- 371
	self.knocks = 0 -- 373
	self.knockT = 0 -- 374
	self.cartAxle = 0 -- 378
	self.cartDocked = false -- 380
	self.gripping = false -- 382
	self.gateOpen = false -- 384
	self.calmConsumed = false -- 386
	self.craftT = 0 -- 388
	self.nextDangerId = 1 -- 390
	self.wantRoom = "" -- 392
	self.carryCartAxle = -1 -- 394
	self.carryCartDocked = false -- 395
	self.checkpointCartAxle = -1 -- 397
	self.hasBottle = false -- 401
	self.bottleLandX = -1 -- 405
	self.bottleLandDepth = 0 -- 406
	self.bottleLandSurface = "brick" -- 407
	self.bottleTargetX = -1 -- 408
	self.bottleTargetY = 0 -- 409
	self.bottleLandT = 0 -- 410
	self.aimHold = 0 -- 412
	self.bottleAimCancelLatch = false -- 414
	self.redCartMemoryT = 0 -- 416
	self.footHintT = 0 -- 418
	self.ditchHinted = false -- 420
	self.forestPath = "" -- 422
	self.waterSeen = false -- 424
	self.scavStallBonus = 0 -- 426
	self.intentGateReunionHold = false -- 428
	self.pendingMuseumIntentTarget = "" -- 430
	self.scavX = 0 -- 432
	self.scavDir = 1 -- 433
	self.scavState = "patrol" -- 434
	self.scavT = 0 -- 435
	self.scavTargetX = 0 -- 436
	self.passed = false -- 438
	self.childMode = false -- 442
	self.phase = "" -- 444
	self.phaseTick = 0 -- 446
	self.gateTick = 0 -- 448
	self.countTick = 0 -- 450
	self.countArmed = false -- 452
	self.countPrevMove = 0 -- 454
	self.caughtT = 0 -- 456
	self.hp = 3 -- 458
	self.maxHp = 3 -- 459
	self.invulnT = 0 -- 465
	self.partnerStuck = 0 -- 467
	self.partnerLaneIdx = 0 -- 469
	self.partnerLaneHold = 0 -- 470
	self.coveredFlash = 0 -- 472
	self.coverHug = false -- 474
	self.coverNear = false -- 476
	self.coverEntity = "" -- 478
	self.coverBlocking = false -- 480
	self.gateNeedConfirm = false -- 482
	self.gateRestartArmed = true -- 484
	self.bottleAimX = -1 -- 486
	self.bottleAimY = 0 -- 487
	self.bottleAimDepth = 0 -- 488
	self.bottleSurfaceY = -1 -- 492
	self.bottleLandY = 0 -- 494
	self.events = {} -- 496
	self.eventSeq = 0 -- 498
	self.dogX = 0 -- 500
	self.dogDir = 1 -- 501
	self.dogState = "patrol" -- 502
	self.dogT = 0 -- 503
	self.dogTargetX = 0 -- 504
	self.scavSee = 0 -- 506
	self.scavChase = false -- 507
	self.gateSpawned = 0 -- 509
	self.gateFailCount = 0 -- 511
	self.isCampaign = false -- 515
	self.archiveDirty = false -- 523
	self.sessionDirty = false -- 525
	self.restartStory = false -- 527
	self.wellOpen = false -- 529
	self.wellX = 430 -- 531
	self.wellTaken = false -- 533
	self.museumReturn = false -- 535
	self.endingLines = {"", ""} -- 537
	self.towerDoorOpen = false -- 539
	self.towerHanded = false -- 540
	self.deskHold = 0 -- 541
	self.towerEndMustRelease = false -- 543
	self.equippedWeapon = "standard_gun" -- 556
	self.craftBench = { -- 558
		active = false, -- 559
		firstCraftDone = false, -- 560
		justCraftedTimer = 0, -- 561
		inventory = {}, -- 562
		recipes = {}, -- 563
		equippedWeapon = "standard_gun" -- 564
	} -- 564
	self.handledCraftRequests = {} -- 567
	self.benchReach = 48 -- 569
	self.pickups = {} -- 573
	self.reloadT = 0 -- 575
	self.objectiveDone = false -- 579
	self.hint = "" -- 581
	self.roomStartTick = 0 -- 583
	self.cartHitT = 0 -- 585
	self.cartExposed = false -- 586
	self.storyRoute = "" -- 590
	self.storySettled = false -- 592
	self.hpAtGate = -1 -- 594
	self.maxHpAtGate = -1 -- 595
	self.handTicks = 0 -- 597
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 599
	self.handArmed = false -- 601
	self.handDone = false -- 603
	self.lineSaid = false -- 604
	self.tied = false -- 606
	self.pathDone = false -- 608
	self.carryOn = false -- 610
	self.escortDone = false -- 612
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 616
	self.escapeRemaining = 0 -- 618
	self.escapeRetryCount = 0 -- 620
	self.introTick = 0 -- 622
	self.reloadOpen = false -- 626
	self.reloadAnswerTicks = 0 -- 628
	self.reloadWorldTicks = 0 -- 630
	self.reloadPath = {RELOAD_START} -- 632
	self.reloadPendingEffect = "" -- 634
	self.reloadTryCount = 0 -- 636
	self.talentModalActive = false -- 639
	self.useEscortDeathSummary = false -- 640
	self.escortFailed = false -- 641
	self.escortFailedTicks = 0 -- 642
	self.escortSummary = nil -- 643
	self.fieldWedgeSeq = 0 -- 651
	self.coyoteT = 0 -- 654
	self.jumpBufT = 0 -- 655
	self.bufferedJumpReleased = false -- 656
	self.playerJumped = false -- 657
	self.jumpCutActive = false -- 658
	self.isPaused = false -- 660
	self.ticks = 0 -- 667
	self.view = {zoom = 1, ox = 0, oy = 0} -- 669
	self.ox = 0 -- 671
	self.aimX = 0 -- 673
	self.aimY = 0 -- 674
	self.viewW = 0 -- 676
	self.viewH = 0 -- 677
	self.ox = room.originX -- 683
	self.room = withOrigin(room) -- 684
	local wr = self.room -- 685
	self.run = run or createRun() -- 686
	self.inventory = self.run.inventory -- 687
	self.archive = self.run.archive -- 688
	local story = self.run.story -- 689
	local savedEq = story.equippedWeapon -- 690
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 690
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 692
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 692
		self.equippedWeapon = savedEq -- 694
	else -- 694
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 696
	end -- 696
	self.isCampaign = wr.campaign ~= nil -- 698
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 699
	self:buildWorld() -- 700
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 703
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 705
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 706
	local soloRoom = wr.key == "museum" -- 708
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 709
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 710
	self.player = makeActor(wr, playerIdx) -- 711
	self.partner = makeActor(wr, partnerIdx) -- 712
	self.phase = phaseOf(wr.key) -- 713
	if soloRoom then -- 713
		local mp = self.archive.museumPhase -- 716
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 717
	end -- 717
	if wr.story ~= nil then -- 717
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 723
	end -- 723
	self.cam.x = self.player.x -- 725
	self.cam.y = self.player.y + CAM_LOOK_UP -- 726
	self.cartAxle = wr.cart.startX -- 727
	self.escort = __TS__New( -- 728
		Escort, -- 728
		safeAnchorX(wr.marks) -- 728
	) -- 728
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 729
	if self.isCampaign then -- 729
		self:setupCampaign() -- 731
	else -- 731
		self:buildEnemies() -- 733
	end -- 733
	if resume ~= nil and resume.checkpoint > 0 then -- 733
		self.checkpoint = resume.checkpoint -- 737
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 737
			self.cartAxle = self.room.cart.endX -- 739
			self.cartDocked = true -- 740
			self.player.x = self.ox + 380 -- 743
			self.player.y = 0 -- 744
			self.player.vy = 0 -- 745
			self.player.onGround = true -- 746
			self.cam.x = self.player.x -- 747
			self.cam.y = self.player.y + CAM_LOOK_UP -- 748
		end -- 748
	end -- 748
	self:restoreStory() -- 751
end -- 681
function Play.prototype.towerEndReady(self) -- 546
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 547
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 548
end -- 546
function Play.prototype.recipeViews(self) -- 764
	local out = {} -- 765
	local i = 0 -- 766
	do -- 766
		i = 0 -- 767
		while i < #CRAFT_RECIPES do -- 767
			local r = CRAFT_RECIPES[i + 1] -- 768
			local cost = {} -- 769
			if r.cost.wood ~= nil then -- 769
				cost.wood = r.cost.wood -- 771
			end -- 771
			if r.cost.bell ~= nil then -- 771
				cost.bell = r.cost.bell -- 774
			end -- 774
			out[#out + 1] = { -- 776
				id = r.id, -- 777
				name = r.name, -- 778
				desc = r.desc, -- 779
				enhancedEffect = r.enhancedEffect, -- 780
				cost = cost, -- 781
				crafted = self.run.story.craftedWeapon == r.id -- 782
			} -- 782
			i = i + 1 -- 767
		end -- 767
	end -- 767
	if self.archive.artifactOwned then -- 767
		out[#out + 1] = { -- 787
			id = ARTIFACT_WEAPON_ID, -- 788
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 789
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 790
			enhancedEffect = "light", -- 791
			cost = {}, -- 792
			crafted = true -- 793
		} -- 793
	end -- 793
	return out -- 796
end -- 764
function Play.prototype.syncCraftBench(self) -- 800
	local view = self.craftBench -- 801
	local inv = self.run.inventory -- 802
	view.inventory = { -- 803
		wood = inv.wood, -- 803
		bell = inv.bell, -- 803
		scrap = inv.scrap, -- 803
		wedge = inv.wedge, -- 803
		ammo = inv.ammo -- 803
	} -- 803
	view.recipes = self:recipeViews() -- 804
	view.equippedWeapon = self.equippedWeapon -- 805
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 806
	if view.justCraftedTimer > 0 then -- 806
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 808
	end -- 808
end -- 800
function Play.prototype.inCraftBenchReach(self) -- 812
	local x = self.player.x - self.room.minX -- 813
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 814
end -- 812
function Play.prototype.openCraftBench(self) -- 818
	if self.room.key ~= "escort3" or self.craftBench.active then -- 818
		return -- 820
	end -- 820
	self.jumpBufT = 0 -- 822
	self.craftBench.active = true -- 823
	self.carryOn = false -- 824
	self.run.story.carry = false -- 825
	self.player.vx = 0 -- 826
	self.player.vy = 0 -- 827
	self.craftBench.justCraftedTimer = 0 -- 828
	self:syncCraftBench() -- 829
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 830
	self:log("开工台") -- 831
	self:emit( -- 832
		"benchOpen", -- 832
		{ -- 832
			recipes = __TS__ArrayMap( -- 833
				self.craftBench.recipes, -- 833
				function(____, r) return r.id end -- 833
			), -- 833
			inventory = self.craftBench.inventory, -- 834
			carry = self.carryOn -- 835
		} -- 835
	) -- 835
end -- 818
function Play.prototype.closeCraftBench(self) -- 840
	if not self.craftBench.active then -- 840
		return -- 842
	end -- 842
	self.craftBench.active = false -- 844
	self.craftBench.justCraftedTimer = 0 -- 845
	self.carryOn = true -- 846
	self.run.story.carry = true -- 847
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 848
	self:log("离站背起") -- 849
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 850
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 850
		self:triggerDeferredEscort3Draft() -- 852
	end -- 852
end -- 840
function Play.prototype.triggerDeferredEscort3Draft(self) -- 857
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 857
		return false -- 859
	end -- 859
	if self.run.story.talents == nil then -- 859
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 862
	end -- 862
	local st = self.run.story.talents -- 864
	if not st.deferred and st.room == "escort3" then -- 864
		return false -- 866
	end -- 866
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 868
	if self.useEscortDeathSummary and #st.offers > 0 then -- 868
		self.jumpBufT = 0 -- 870
		self.talentModalActive = true -- 871
	end -- 871
	self.sessionDirty = true -- 873
	return #st.offers > 0 -- 874
end -- 857
function Play.prototype.openTalentDraft(self) -- 878
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 878
		self.jumpBufT = 0 -- 880
		self.talentModalActive = true -- 881
	end -- 881
end -- 878
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 889
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 889
		return false -- 891
	end -- 891
	local recipe = findRecipe(recipeId) -- 893
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 893
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 895
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 896
		return false -- 897
	end -- 897
	local missing = missingMaterials(self.run.inventory, recipe) -- 899
	if #missing > 0 then -- 899
		self:flashSet( -- 901
			"缺料 · " .. table.concat(missing, " / "), -- 901
			1.6 -- 901
		) -- 901
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 902
		return false -- 903
	end -- 903
	payMaterials(self.run.inventory, recipe) -- 905
	self.handledCraftRequests[requestId] = true -- 906
	self.run.story.craftedWeapon = recipe.id -- 907
	self.run.story.equippedWeapon = recipe.id -- 908
	self.equippedWeapon = recipe.id -- 909
	self.sessionDirty = true -- 910
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 911
	self.craftBench.firstCraftDone = true -- 912
	self:syncCraftBench() -- 913
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 914
	self:log("改制 " .. recipe.id) -- 915
	self:emit("benchCraft", { -- 916
		recipeId = recipe.id, -- 917
		weapon = recipe.id, -- 918
		effect = recipe.enhancedEffect, -- 919
		wood = self.run.inventory.wood, -- 920
		bell = self.run.inventory.bell -- 921
	}) -- 921
	return true -- 923
end -- 889
function Play.prototype.equipWeapon(self, weaponId) -- 927
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 928
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 928
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 930
		return false -- 931
	end -- 931
	self.equippedWeapon = weaponId -- 933
	self.run.story.equippedWeapon = weaponId -- 934
	self.sessionDirty = true -- 935
	self:syncCraftBench() -- 936
	self:flashSet( -- 937
		"已装备 " .. weaponNameOf(weaponId), -- 937
		1 -- 937
	) -- 937
	self:emit("benchEquip", {weapon = weaponId}) -- 938
	return true -- 939
end -- 927
function Play.prototype.toggleArtifactWeapon(self) -- 943
	if not self.archive.artifactOwned or self.childMode then -- 943
		return false -- 945
	end -- 945
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 945
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 948
		return self:equipWeapon(fallback) -- 949
	end -- 949
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 951
end -- 943
function Play.prototype.exportSession(self) -- 955
	self:syncStory() -- 956
	local story = self.run.story -- 957
	local inv = self.run.inventory -- 958
	local taken = {} -- 959
	for k in pairs(self.run.taken) do -- 960
		if self.run.taken[k] == true then -- 960
			taken[#taken + 1] = k -- 962
		end -- 962
	end -- 962
	local segments = {} -- 965
	for k in pairs(story.segments) do -- 966
		if story.segments[k] == true then -- 966
			segments[#segments + 1] = k -- 968
		end -- 968
	end -- 968
	local props = {} -- 971
	for k in pairs(self.run.props) do -- 972
		local st = self.run.props[k] -- 973
		if st ~= nil then -- 973
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 975
		end -- 975
	end -- 975
	local talentRanks = {} -- 984
	if story.talents ~= nil then -- 984
		local ti = 0 -- 986
		do -- 986
			ti = 0 -- 987
			while ti < #ALL_TALENTS do -- 987
				local tid = ALL_TALENTS[ti + 1] -- 988
				local rk = story.talents.ranks[tid] or 0 -- 989
				if rk > 0 then -- 989
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 991
				end -- 991
				ti = ti + 1 -- 987
			end -- 987
		end -- 987
	end -- 987
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 997
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 998
	local ____self_run_seed_6 = self.run.seed -- 999
	local ____story_route_7 = story.route -- 1000
	local ____story_hp_8 = story.hp -- 1001
	local ____story_maxHp_9 = story.maxHp -- 1002
	local ____story_hpAtGate_10 = story.hpAtGate -- 1003
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1004
	local ____story_settled_12 = story.settled -- 1005
	local ____self_phase_13 = self.phase -- 1006
	local ____story_countTick_14 = story.countTick -- 1007
	local ____story_phaseTick_15 = story.phaseTick -- 1008
	local ____story_handTicks_16 = story.handTicks -- 1009
	local ____story_handDone_17 = story.handDone -- 1010
	local ____story_lineSaid_18 = story.lineSaid -- 1011
	local ____story_tied_19 = story.tied -- 1012
	local ____story_carry_20 = story.carry -- 1013
	local ____story_escortDone_21 = story.escortDone -- 1014
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1015
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1016
	local ____inv_wood_24 = inv.wood -- 1017
	local ____inv_bell_25 = inv.bell -- 1018
	local ____inv_scrap_26 = inv.scrap -- 1019
	local ____inv_wedge_27 = inv.wedge -- 1020
	local ____inv_ammo_28 = inv.ammo -- 1021
	local ____inv_shield_29 = inv.shield -- 1022
	local ____inv_pass_30 = inv.pass -- 1023
	local ____inv_quickbelt_31 = inv.quickbelt -- 1024
	local ____taken_32 = taken -- 1025
	local ____segments_33 = segments -- 1026
	local ____self_cartAxle_34 = self.cartAxle -- 1027
	local ____self_cartDocked_35 = self.cartDocked -- 1028
	local ____self_run_route_36 = self.run.route -- 1029
	local ____self_run_joined_37 = self.run.joined -- 1030
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1031
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1032
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1033
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1034
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1035
	local ____talentRanks_43 = talentRanks -- 1036
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1037
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1038
	local ____temp_0 -- 1039
	if story.talents ~= nil then -- 1039
		____temp_0 = story.talents.deferred -- 1039
	else -- 1039
		____temp_0 = false -- 1039
	end -- 1039
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1040
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1041
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1042
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1043
	local ____props_50 = props -- 1044
	local ____table_escortFailed_1 -- 1045
	if self.escortFailed then -- 1045
		____table_escortFailed_1 = nil -- 1045
	else -- 1045
		____table_escortFailed_1 = self.player.x -- 1045
	end -- 1045
	local ____table_escortFailed_2 -- 1046
	if self.escortFailed then -- 1046
		____table_escortFailed_2 = nil -- 1046
	else -- 1046
		____table_escortFailed_2 = self.player.y -- 1046
	end -- 1046
	local ____table_escortFailed_3 -- 1047
	if self.escortFailed then -- 1047
		____table_escortFailed_3 = nil -- 1047
	else -- 1047
		____table_escortFailed_3 = self.player.depth -- 1047
	end -- 1047
	return { -- 995
		roomKey = ____temp_4, -- 997
		checkpoint = ____temp_5, -- 998
		seed = ____self_run_seed_6, -- 999
		route = ____story_route_7, -- 1000
		hp = ____story_hp_8, -- 1001
		maxHp = ____story_maxHp_9, -- 1002
		hpAtGate = ____story_hpAtGate_10, -- 1003
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1004
		settled = ____story_settled_12, -- 1005
		phase = ____self_phase_13, -- 1006
		countTick = ____story_countTick_14, -- 1007
		phaseTick = ____story_phaseTick_15, -- 1008
		handTicks = ____story_handTicks_16, -- 1009
		handDone = ____story_handDone_17, -- 1010
		lineSaid = ____story_lineSaid_18, -- 1011
		tied = ____story_tied_19, -- 1012
		carry = ____story_carry_20, -- 1013
		escortDone = ____story_escortDone_21, -- 1014
		craftedWeapon = ____story_craftedWeapon_22, -- 1015
		equippedWeapon = ____self_equippedWeapon_23, -- 1016
		wood = ____inv_wood_24, -- 1017
		bell = ____inv_bell_25, -- 1018
		scrap = ____inv_scrap_26, -- 1019
		wedge = ____inv_wedge_27, -- 1020
		ammo = ____inv_ammo_28, -- 1021
		shield = ____inv_shield_29, -- 1022
		pass = ____inv_pass_30, -- 1023
		quickbelt = ____inv_quickbelt_31, -- 1024
		taken = ____taken_32, -- 1025
		segments = ____segments_33, -- 1026
		cartAxle = ____self_cartAxle_34, -- 1027
		cartDocked = ____self_cartDocked_35, -- 1028
		campaignRoute = ____self_run_route_36, -- 1029
		joined = ____self_run_joined_37, -- 1030
		c1Latch = ____self_run_c1Latch_38, -- 1031
		c2Latch = ____self_run_c2Latch_39, -- 1032
		talentSeed = ____temp_40, -- 1033
		talentRoom = ____temp_41, -- 1034
		talentOffers = ____temp_42, -- 1035
		talentRanks = ____talentRanks_43, -- 1036
		escortAttempt = ____temp_44, -- 1037
		escortVariant = ____temp_45, -- 1038
		talentDeferred = ____temp_0, -- 1039
		talentVitality = ____temp_46, -- 1040
		talentReload = ____temp_47, -- 1041
		talentGuard = ____temp_48, -- 1042
		talentCraft = ____temp_49, -- 1043
		props = ____props_50, -- 1044
		playerX = ____table_escortFailed_1, -- 1045
		playerY = ____table_escortFailed_2, -- 1046
		playerDepth = ____table_escortFailed_3, -- 1047
		gateTick = self.gateTick, -- 1048
		hasBottle = self.hasBottle, -- 1049
		villagePassed = self.passed -- 1050
	} -- 1050
end -- 955
function Play.prototype.submitFeIntent(self, intent) -- 1058
	local kind = intent == nil and "" or intent.kind -- 1059
	if kind == "gateReunionHold" then -- 1059
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1059
			return false -- 1062
		end -- 1062
		local holding = intent.holding == true -- 1064
		self.intentGateReunionHold = holding -- 1065
		if not holding and self.phase == "gate-wait" then -- 1065
			if self.handTicks > 0 then -- 1065
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1068
			end -- 1068
			self.handTicks = 0 -- 1070
			self.handArmed = true -- 1071
		end -- 1071
		return true -- 1073
	end -- 1073
	if kind == "reloadOpen" then -- 1073
		local camp = self.room.campaign -- 1076
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1076
			return false -- 1078
		end -- 1078
		self:beginReload() -- 1080
		return self.reloadOpen -- 1081
	end -- 1081
	if kind == "reloadPathPreview" then -- 1081
		local path = intent.path -- 1084
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1085
	end -- 1085
	if kind == "reloadTapNode" then -- 1085
		local node = intent.node -- 1088
		if type(node) == "number" then -- 1088
			self:reloadTapNode(node) -- 1090
			return true -- 1091
		end -- 1091
		return false -- 1093
	end -- 1093
	if kind == "reloadPathCommit" then -- 1093
		local path = intent.path -- 1096
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1096
			local list = path -- 1098
			local i = 0 -- 1099
			do -- 1099
				i = 0 -- 1100
				while i < #list do -- 1100
					do -- 1100
						if i == 0 and list[i + 1] == RELOAD_START then -- 1100
							goto __continue86 -- 1102
						end -- 1102
						self:reloadTapNode(list[i + 1]) -- 1104
					end -- 1104
					::__continue86:: -- 1104
					i = i + 1 -- 1100
				end -- 1100
			end -- 1100
			return true -- 1106
		end -- 1106
		return false -- 1108
	end -- 1108
	if kind == "reloadCancel" then -- 1108
		self:closeReloadPuzzle() -- 1111
		return true -- 1112
	end -- 1112
	if kind == "craftSubmit" then -- 1112
		local recipeId = intent.recipeId -- 1115
		local requestId = intent.requestId -- 1116
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1116
			return self:craftAtBench(recipeId, requestId) -- 1118
		end -- 1118
		return false -- 1120
	end -- 1120
	if kind == "craftEquip" then -- 1120
		local weaponId = intent.weaponId -- 1123
		if type(weaponId) == "string" then -- 1123
			return self:equipWeapon(weaponId) -- 1125
		end -- 1125
		return false -- 1127
	end -- 1127
	if kind == "craftClose" then -- 1127
		self:closeCraftBench() -- 1130
		return true -- 1131
	end -- 1131
	if kind == "chooseTalent" then -- 1131
		local slot = intent.slot -- 1134
		if type(slot) == "number" then -- 1134
			return self:chooseTalent(slot) -- 1136
		end -- 1136
		return false -- 1138
	end -- 1138
	if kind == "wellPick" then -- 1138
		return self:pickWell() -- 1141
	end -- 1141
	if kind == "museumInteract" then -- 1141
		local target = type(intent.target) == "string" and intent.target or "" -- 1144
		if target == "well_pickup" or target == "well" then -- 1144
			return self:pickWell() -- 1146
		end -- 1146
		if self.room.key ~= "museum" then -- 1146
			return false -- 1149
		end -- 1149
		return self:triggerMuseumIntent(target) -- 1151
	end -- 1151
	return false -- 1153
end -- 1058
function Play.prototype.triggerMuseumIntent(self, target) -- 1157
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1158
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1161
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1162
	if self.phase == "museum-cabinet" then -- 1162
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1162
			self.pendingMuseumIntentTarget = "cabinet" -- 1165
			return true -- 1166
		end -- 1166
	end -- 1166
	if self.phase == "museum-hall" then -- 1166
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1166
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1171
			return true -- 1172
		end -- 1172
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1172
			self.pendingMuseumIntentTarget = "hall" -- 1175
			return true -- 1176
		end -- 1176
	end -- 1176
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1176
		self.pendingMuseumIntentTarget = "lamp" -- 1182
		return true -- 1183
	end -- 1183
	if self.phase == "museum-return" then -- 1183
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1183
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1188
			return true -- 1189
		end -- 1189
	end -- 1189
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1189
		self.pendingMuseumIntentTarget = "done" -- 1193
		return true -- 1194
	end -- 1194
	return false -- 1196
end -- 1157
function Play.prototype.captureCheckpoint(self, id) -- 1200
	local inv = self.run.inventory -- 1201
	self.checkpointSnap = { -- 1202
		id = id, -- 1203
		wood = inv.wood, -- 1204
		bell = inv.bell, -- 1205
		scrap = inv.scrap, -- 1206
		wedge = inv.wedge, -- 1207
		ammo = inv.ammo, -- 1208
		shield = inv.shield, -- 1209
		pass = inv.pass, -- 1210
		quickbelt = inv.quickbelt, -- 1211
		crafted = self.run.story.craftedWeapon, -- 1212
		equipped = self.equippedWeapon, -- 1213
		carry = self.carryOn -- 1214
	} -- 1214
	self.run.story.cp = self.checkpointSnap -- 1216
end -- 1200
function Play.prototype.applyCheckpointSnap(self, id) -- 1220
	local snap = self.run.story.cp -- 1221
	if snap == nil or snap.id ~= id then -- 1221
		return false -- 1223
	end -- 1223
	self.checkpointSnap = snap -- 1225
	local inv = self.run.inventory -- 1226
	inv.wood = snap.wood -- 1227
	inv.bell = snap.bell -- 1228
	inv.scrap = snap.scrap -- 1229
	inv.wedge = snap.wedge -- 1230
	inv.ammo = snap.ammo -- 1231
	inv.shield = snap.shield -- 1232
	inv.pass = snap.pass -- 1233
	inv.quickbelt = snap.quickbelt -- 1234
	self.run.story.craftedWeapon = snap.crafted -- 1235
	self.equippedWeapon = snap.equipped -- 1236
	self.run.story.equippedWeapon = snap.equipped -- 1237
	self.carryOn = snap.carry -- 1238
	self.run.story.carry = snap.carry -- 1239
	self.craftBench.active = false -- 1240
	self:syncCraftBench() -- 1241
	return true -- 1242
end -- 1220
function Play.prototype.restoreStory(self) -- 1245
	local story = self.run.story -- 1246
	if story == nil then -- 1246
		return -- 1248
	end -- 1248
	if story.maxHp > 0 then -- 1248
		self.maxHp = story.maxHp -- 1251
		self.hp = math.max( -- 1252
			1, -- 1252
			math.min(story.hp, story.maxHp) -- 1252
		) -- 1252
	end -- 1252
	self.storyRoute = story.route -- 1254
	self.storySettled = story.settled -- 1255
	self.hpAtGate = story.hpAtGate -- 1256
	self.maxHpAtGate = story.maxHpAtGate -- 1257
	self.handDone = story.handDone -- 1258
	self.lineSaid = story.lineSaid -- 1259
	self.tied = story.handDone -- 1260
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1261
	self.museumReturn = story.museumReturn -- 1262
	story.museumReturn = false -- 1263
	self.escortDone = story.escortDone -- 1264
	self:syncCraftBench() -- 1265
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1265
		self.cartAxle = self.room.cart.endX -- 1267
		self.cartDocked = true -- 1268
	end -- 1268
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1270
	self.waterSeen = story.segments.water_lantern == true -- 1272
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1272
		self:applyCheckpointSnap(self.checkpoint) -- 1275
	end -- 1275
	if self.room.key == "tower" and story.route == "soldier" then -- 1275
		self.carryOn = false -- 1279
		self.run.story.carry = false -- 1280
		self.player.w = SOLDIER_W -- 1281
		self.player.h = SOLDIER_H -- 1282
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1283
		self.partner = { -- 1284
			x = math.max(self.ox + 408, self.player.x - 24), -- 1285
			y = 0, -- 1286
			depth = 0, -- 1287
			depthSpeed = 0, -- 1288
			vx = 0, -- 1289
			vy = 0, -- 1290
			w = CHILD_W, -- 1291
			h = CHILD_H, -- 1292
			onGround = true, -- 1293
			facing = 1, -- 1294
			crouch = false, -- 1295
			rollT = 0, -- 1296
			covered = false, -- 1297
			alive = true -- 1298
		} -- 1298
	end -- 1298
	if self.room.key == "tower" then -- 1298
		if story.segments.tower_door == true then -- 1298
			self:openTowerDoor() -- 1304
		end -- 1304
		self.towerHanded = story.segments.tower_handover == true -- 1306
		self.deskHold = 0 -- 1307
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1307
			self.phase = story.phase -- 1309
			self.phaseTick = story.phaseTick -- 1310
			if story.phase == "tower-knock" then -- 1310
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1312
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1312
				self:writeTowerNames() -- 1314
			end -- 1314
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1314
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1317
				self.player.y = 0 -- 1318
				if story.route == "soldier" and self.partner.alive then -- 1318
					self.partner.x = self.player.x - 28 -- 1320
					self.partner.y = 0 -- 1321
					self.partner.facing = 1 -- 1322
				end -- 1322
			end -- 1322
		end -- 1322
	end -- 1322
	if self.room.key == "prologue" then -- 1322
		local ph = story.phase -- 1329
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1329
			self.phase = ph -- 1331
			self.phaseTick = story.phaseTick -- 1332
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1333
			self.player.y = 0 -- 1334
			self.player.depth = 0 -- 1335
			self.player.vx = 0 -- 1336
			self.partner.x = self.ox + 300 -- 1337
			self.partner.y = 0 -- 1338
			self.partner.depth = 0 -- 1339
			self.partner.vx = 0 -- 1340
			self.partner.alive = true -- 1341
			if ph == "prologue-follow" then -- 1341
				self.partner.crouch = false -- 1343
				self.partner.h = CHILD_H -- 1344
			else -- 1344
				self.partner.crouch = true -- 1346
				self.partner.h = CHILD_CROUCH_H -- 1347
			end -- 1347
			self.cam.x = self.player.x -- 1349
		end -- 1349
		return -- 1351
	end -- 1351
	if self.room.key ~= "gate" then -- 1351
		return -- 1354
	end -- 1354
	local ____temp_51 -- 1356
	if self.room.story == nil then -- 1356
		____temp_51 = nil -- 1356
	else -- 1356
		____temp_51 = self.room.story.gate -- 1356
	end -- 1356
	local g = ____temp_51 -- 1356
	if g == nil then -- 1356
		return -- 1358
	end -- 1358
	if story.phase == "gate-send" then -- 1358
		self.phase = "gate-send" -- 1362
		self.gateTick = g.holdTicks -- 1363
		self.gateSpawned = 4 -- 1364
		self.enemies = {} -- 1365
		self.player.x = self.ox + g.doorX - 40 -- 1366
		self.player.y = 0 -- 1367
		self.player.depth = 0 -- 1368
		self.player.vx = 0 -- 1369
		self.player.vy = 0 -- 1370
		self.player.onGround = true -- 1371
		self.partner.x = self.ox + g.waitX -- 1372
		self.partner.y = 0 -- 1373
		self.partner.depth = 0 -- 1374
		self.partner.alive = true -- 1375
		self.cam.x = self.player.x -- 1376
		self.handTicks = 0 -- 1377
		self.handArmed = false -- 1378
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1379
		return -- 1380
	end -- 1380
	if not story.settled then -- 1380
		return -- 1383
	end -- 1383
	self.gateTick = g.holdTicks -- 1386
	self.gateSpawned = 4 -- 1387
	self.enemies = {} -- 1388
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1388
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1390
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1391
		self:swapToChild(g.doorX + 30) -- 1392
		self.countPrevMove = 0 -- 1393
		self.countArmed = false -- 1394
		return -- 1395
	end -- 1395
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1395
		self.phase = story.phase -- 1398
		self.countTick = ____exports.GATE_COUNT_END -- 1399
		self.phaseTick = story.phaseTick -- 1400
		self:swapToChild(g.doorX + 30) -- 1401
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1402
			0, -- 1402
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1402
		) -- 1402
		self.handArmed = false -- 1403
	end -- 1403
end -- 1245
function Play.prototype.buildWorld(self) -- 1408
	local room = self.room -- 1409
	self.boxes = {} -- 1410
	self.floors = {} -- 1411
	local i = 0 -- 1412
	do -- 1412
		i = 0 -- 1413
		while i < #room.floors do -- 1413
			local f = room.floors[i + 1] -- 1414
			local ____self_floors_52 = self.floors -- 1414
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1415
			i = i + 1 -- 1413
		end -- 1413
	end -- 1413
	do -- 1413
		i = 0 -- 1417
		while i < #room.solids do -- 1417
			local s = room.solids[i + 1] -- 1418
			if not s.decorative then -- 1418
				local ____self_boxes_64 = self.boxes -- 1424
				local ____s_x_55 = s.x -- 1425
				local ____temp_56 = s.x + s.w -- 1425
				local ____s_y_57 = s.y -- 1425
				local ____temp_58 = s.y + s.h -- 1425
				local ____temp_53 -- 1426
				if room.depth == nil then -- 1426
					____temp_53 = nil -- 1426
				else -- 1426
					____temp_53 = s.depth -- 1426
				end -- 1426
				local ____temp_59 = s.passable == true -- 1427
				local ____s_label_60 = s.label -- 1427
				local ____s_id_61 = s.id -- 1428
				local ____temp_62 = s.soft == true -- 1428
				local ____temp_63 = s.hidden == true -- 1428
				local ____temp_54 -- 1429
				if s.breakable == nil then -- 1429
					____temp_54 = nil -- 1429
				else -- 1429
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1429
				end -- 1429
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1424
					x0 = ____s_x_55, -- 1425
					x1 = ____temp_56, -- 1425
					y0 = ____s_y_57, -- 1425
					y1 = ____temp_58, -- 1425
					depth = ____temp_53, -- 1426
					passable = ____temp_59, -- 1427
					label = ____s_label_60, -- 1427
					id = ____s_id_61, -- 1428
					soft = ____temp_62, -- 1428
					hidden = ____temp_63, -- 1428
					breakable = ____temp_54, -- 1429
					interact = s.interact -- 1430
				} -- 1430
			end -- 1430
			i = i + 1 -- 1417
		end -- 1417
	end -- 1417
	local arch = room.arch -- 1434
	if arch.h > 0 then -- 1434
		local bottom = arch.y + arch.h -- 1436
		local ____self_boxes_65 = self.boxes -- 1436
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1437
			x0 = arch.x0, -- 1437
			x1 = arch.x1, -- 1437
			y0 = bottom, -- 1437
			y1 = bottom + (arch.thickness or 1), -- 1437
			depth = room.depth, -- 1438
			label = arch.label -- 1438
		} -- 1438
	end -- 1438
	do -- 1438
		i = 0 -- 1440
		while i < #room.stairs do -- 1440
			local st = room.stairs[i + 1] -- 1441
			local n = st.steps + 1 -- 1442
			local stepW = (st.x1 - st.x0) / n -- 1443
			local k = 0 -- 1444
			do -- 1444
				k = 0 -- 1445
				while k < n do -- 1445
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1446
					local x0 = st.x0 + stepW * k -- 1447
					local ____self_boxes_69 = self.boxes -- 1450
					local ____temp_67 = x0 + stepW -- 1451
					local ____temp_68 = -8 -- 1451
					local ____temp_66 -- 1452
					if room.depth == nil then -- 1452
						____temp_66 = nil -- 1452
					else -- 1452
						____temp_66 = st.depth -- 1452
					end -- 1452
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1450
						x0 = x0, -- 1451
						x1 = ____temp_67, -- 1451
						y0 = ____temp_68, -- 1451
						y1 = y, -- 1451
						depth = ____temp_66, -- 1452
						passable = true, -- 1453
						crouchStep = st.crouchStep -- 1453
					} -- 1453
					k = k + 1 -- 1445
				end -- 1445
			end -- 1445
			i = i + 1 -- 1440
		end -- 1440
	end -- 1440
end -- 1408
function Play.prototype.setupCampaign(self) -- 1463
	local wr = self.room -- 1464
	local c = wr.campaign -- 1465
	if c == nil then -- 1465
		return -- 1467
	end -- 1467
	self.roomStartTick = self.run.ticks -- 1469
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1469
		self.run.joined = true -- 1473
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1473
		local ____self_run_74 = self.run -- 1476
		local ____temp_73 -- 1476
		if wr.key == "s2-drygoods" then -- 1476
			local ____temp_72 = self.run.route ~= "drygoods" -- 1477
			if not ____temp_72 then -- 1477
				local ____opt_70 = self.run.props.s2_board -- 1477
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1477
			end -- 1477
			____temp_73 = ____temp_72 -- 1477
		else -- 1477
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1478
		end -- 1478
		____self_run_74.joined = ____temp_73 -- 1476
	end -- 1476
	local x = wr.minX + 60 -- 1480
	local y = 0 -- 1481
	local depth = 0 -- 1482
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1482
		x = wr.minX + 210 -- 1484
		depth = -32 -- 1485
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1485
		x = wr.minX + 40 -- 1487
		y = 32 -- 1488
		depth = 32 -- 1489
	end -- 1489
	self.player = { -- 1491
		x = x, -- 1492
		y = y, -- 1492
		depth = depth, -- 1492
		depthSpeed = 0, -- 1492
		vx = 0, -- 1492
		vy = 0, -- 1492
		w = SOLDIER_W, -- 1493
		h = SOLDIER_H, -- 1493
		onGround = y <= 0, -- 1493
		facing = 1, -- 1493
		crouch = false, -- 1493
		rollT = 0, -- 1493
		covered = false, -- 1493
		alive = true -- 1493
	} -- 1493
	self.coyoteT = 0 -- 1495
	self.jumpBufT = 0 -- 1496
	self.playerJumped = false -- 1497
	self.jumpCutActive = false -- 1498
	self.partner = { -- 1499
		x = x + 60, -- 1500
		y = y, -- 1500
		depth = depth, -- 1500
		depthSpeed = 0, -- 1500
		vx = 0, -- 1500
		vy = 0, -- 1500
		w = CHILD_W, -- 1501
		h = CHILD_H, -- 1501
		onGround = y <= 0, -- 1501
		facing = 1, -- 1501
		crouch = false, -- 1501
		rollT = 0, -- 1501
		covered = false, -- 1501
		alive = true -- 1501
	} -- 1501
	self.cam.x = x -- 1503
	self.cam.y = y + CAM_LOOK_UP -- 1504
	self.phase = "run" -- 1505
	self.hp = self.maxHp -- 1506
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1506
		if self.run.story.talents == nil then -- 1506
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1509
		end -- 1509
		local st = self.run.story.talents -- 1511
		local variants = ESCORT_VARIANTS[wr.key] -- 1512
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1512
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1514
		else -- 1514
			st.variant = 0 -- 1516
		end -- 1516
		if wr.key == "escort3" then -- 1516
			if st.room ~= "escort3" then -- 1516
				st.room = "escort3" -- 1522
				st.deferred = true -- 1523
				st.offers = {} -- 1524
			end -- 1524
		else -- 1524
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1527
		end -- 1527
	end -- 1527
	self:buildEnemies() -- 1530
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1531
	local i = 0 -- 1532
	do -- 1532
		i = 0 -- 1533
		while i < #self.boxes do -- 1533
			do -- 1533
				local b = self.boxes[i + 1] -- 1534
				if b.id == nil then -- 1534
					goto __continue161 -- 1536
				end -- 1536
				local st = self.run.props[b.id] -- 1538
				if st ~= nil then -- 1538
					b.broken = st.broken -- 1540
					local ____temp_75 -- 1541
					if b.breakable == nil then -- 1541
						____temp_75 = nil -- 1541
					else -- 1541
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1541
					end -- 1541
					b.breakable = ____temp_75 -- 1541
					b.hidden = b.hidden == true and st.revealed ~= true -- 1542
					if b.hidden then -- 1542
						b.broken = true -- 1544
					end -- 1544
				elseif b.hidden == true then -- 1544
					b.broken = true -- 1548
				end -- 1548
			end -- 1548
			::__continue161:: -- 1548
			i = i + 1 -- 1533
		end -- 1533
	end -- 1533
	if wr.cart.bodyW > 0 then -- 1533
		self.cartAxle = wr.cart.startX -- 1552
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1552
			self.cartAxle = wr.cart.endX -- 1554
			self.cartDocked = true -- 1555
		end -- 1555
	end -- 1555
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1558
end -- 1463
function Play.prototype.log(self, line) -- 1561
	local ____self_run_log_76 = self.run.log -- 1561
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1562
	if #self.run.log > 120 then -- 1562
		table.remove(self.run.log, 1) -- 1564
	end -- 1564
end -- 1561
function Play.prototype.buildEnemies(self) -- 1568
	self.enemies = {} -- 1569
	if self.isCampaign then -- 1569
		local variants = ESCORT_VARIANTS[self.room.key] -- 1571
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1572
		local ____useVariant_80 -- 1577
		if useVariant then -- 1577
			local ____temp_79 = #variants - 1 -- 1578
			local ____opt_77 = self.run.story.talents -- 1578
			____useVariant_80 = math.max( -- 1578
				0, -- 1578
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1578
			) -- 1578
		else -- 1578
			____useVariant_80 = 0 -- 1579
		end -- 1579
		local vIdx = ____useVariant_80 -- 1577
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1580
		local i = 0 -- 1581
		do -- 1581
			i = 0 -- 1582
			while i < #spawnList do -- 1582
				local sp = spawnList[i + 1] -- 1583
				local kind = sp.kind or "gunner" -- 1584
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1585
				local sx = useVariant and self.ox + sp.x or sp.x -- 1586
				local ____self_enemies_81 = self.enemies -- 1586
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1587
					x = sx, -- 1588
					y = sp.y, -- 1588
					depth = sp.depth, -- 1588
					w = 26, -- 1588
					h = sp.h, -- 1588
					alive = true, -- 1588
					hitT = 0, -- 1588
					warnT = 0, -- 1588
					fireCd = 40, -- 1588
					kind = kind, -- 1589
					shieldHp = hp, -- 1589
					shieldHpMax = hp, -- 1589
					drop = sp.drop or "none", -- 1589
					homeX = sx, -- 1590
					swingT = 0, -- 1590
					awake = false, -- 1590
					squad = i -- 1590
				} -- 1590
				i = i + 1 -- 1582
			end -- 1582
		end -- 1582
		return -- 1593
	end -- 1593
	if self.room.key == "checkpoint" then -- 1593
		local ____self_enemies_82 = self.enemies -- 1593
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1596
			x = self.ox + 430, -- 1596
			y = 0, -- 1596
			w = 26, -- 1596
			h = 84, -- 1596
			alive = true, -- 1596
			hitT = 0, -- 1596
			warnT = 0, -- 1596
			fireCd = 0 -- 1596
		} -- 1596
		local ____self_enemies_83 = self.enemies -- 1596
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1597
			x = self.ox + 505, -- 1597
			y = 0, -- 1597
			w = 26, -- 1597
			h = 84, -- 1597
			alive = true, -- 1597
			hitT = 0, -- 1597
			warnT = 0, -- 1597
			fireCd = 0 -- 1597
		} -- 1597
		return -- 1598
	end -- 1598
	if self.room.key == "street" then -- 1598
		local ____self_enemies_84 = self.enemies -- 1598
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1602
			x = self.ox + 340, -- 1602
			y = 0, -- 1602
			w = 26, -- 1602
			h = 84, -- 1602
			alive = true, -- 1602
			hitT = 0, -- 1602
			warnT = 0, -- 1602
			fireCd = 0 -- 1602
		} -- 1602
		local ____self_enemies_85 = self.enemies -- 1602
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1603
			x = self.ox + 560, -- 1603
			y = 0, -- 1603
			w = 26, -- 1603
			h = 84, -- 1603
			alive = true, -- 1603
			hitT = 0, -- 1603
			warnT = 0, -- 1603
			fireCd = 0 -- 1603
		} -- 1603
	end -- 1603
end -- 1568
function Play.prototype.emit(self, name, data) -- 1609
	local ____self_events_86 = self.events -- 1609
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1610
	self.eventSeq = self.eventSeq + 1 -- 1611
	if #self.events > 256 then -- 1611
		table.remove(self.events, 1) -- 1613
	end -- 1613
end -- 1609
function Play.prototype.drainEvents(self) -- 1621
	local out = self.events -- 1622
	self.events = {} -- 1623
	return out -- 1624
end -- 1621
function Play.prototype.adoptEvents(self, events) -- 1633
	if #events == 0 then -- 1633
		return -- 1635
	end -- 1635
	local keep = {} -- 1637
	local i = 0 -- 1638
	do -- 1638
		i = 0 -- 1639
		while i < #events do -- 1639
			do -- 1639
				local e = events[i + 1] -- 1640
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1640
					goto __continue182 -- 1642
				end -- 1642
				keep[#keep + 1] = e -- 1644
			end -- 1644
			::__continue182:: -- 1644
			i = i + 1 -- 1639
		end -- 1639
	end -- 1639
	if #keep == 0 then -- 1639
		return -- 1647
	end -- 1647
	self.events = __TS__ArrayConcat(keep, self.events) -- 1649
	do -- 1649
		i = 0 -- 1650
		while i < #self.events do -- 1650
			self.events[i + 1].seq = i -- 1651
			i = i + 1 -- 1650
		end -- 1650
	end -- 1650
	self.eventSeq = #self.events -- 1653
end -- 1633
function Play.prototype.talentRank(self, talent) -- 1656
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1656
		return self.run.story.talents.ranks[talent] or 0 -- 1658
	end -- 1658
	return 0 -- 1660
end -- 1656
function Play.prototype.reloadNeedTicks(self) -- 1664
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1665
end -- 1664
function Play.prototype.getStoryTalentOffers(self) -- 1669
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1669
		return {} -- 1671
	end -- 1671
	local st = self.run.story.talents -- 1673
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1674
end -- 1669
function Play.prototype.getStoryTalentRanks(self) -- 1678
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1678
		return nil -- 1680
	end -- 1680
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1682
end -- 1678
function Play.prototype.getEscortAttempt(self) -- 1686
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1687
end -- 1686
function Play.prototype.chooseTalent(self, slot) -- 1690
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1690
		return false -- 1692
	end -- 1692
	local st = self.run.story.talents -- 1694
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1695
	if st == nil or talent == nil then -- 1695
		return false -- 1697
	end -- 1697
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1699
	st.offers = {} -- 1700
	self.talentModalActive = false -- 1701
	local extraMsg = "" -- 1702
	if talent == "vitality" then -- 1702
		self.maxHp = self.maxHp + 1 -- 1704
		self.hp = self.hp + 1 -- 1705
		self.run.story.maxHp = self.maxHp -- 1706
		self.run.story.hp = self.hp -- 1707
	elseif talent == "salvage" then -- 1707
		local inv = self.run.inventory -- 1709
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1709
			inv.wood = inv.wood + 1 -- 1711
			extraMsg = " · 得木纹筹×1" -- 1712
		else -- 1712
			inv.bell = inv.bell + 1 -- 1714
			extraMsg = " · 得铃纹筹×1" -- 1715
		end -- 1715
		self:syncCraftBench() -- 1717
	end -- 1717
	self.sessionDirty = true -- 1719
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1720
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1721
	return true -- 1722
end -- 1690
function Play.prototype.beginReload(self) -- 1729
	self.reloadT = self:reloadTicks() -- 1730
	local camp = self.room.campaign -- 1731
	if camp ~= nil and camp.reloadPuzzle == true then -- 1731
		self:openReloadPuzzle() -- 1733
	end -- 1733
end -- 1729
function Play.prototype.openReloadPuzzle(self) -- 1738
	self.jumpBufT = 0 -- 1739
	self.reloadOpen = true -- 1740
	self.reloadAnswerTicks = 0 -- 1741
	self.reloadWorldTicks = 0 -- 1742
	self.reloadPath = {RELOAD_START} -- 1743
	self.reloadPendingEffect = "" -- 1744
	self.reloadTryCount = self.reloadTryCount + 1 -- 1745
	self:emit( -- 1746
		"reloadOpen", -- 1746
		{ -- 1746
			tryCount = self.reloadTryCount, -- 1746
			needTicks = self:reloadNeedTicks() -- 1746
		} -- 1746
	) -- 1746
end -- 1738
function Play.prototype.closeReloadPuzzle(self) -- 1750
	self.reloadOpen = false -- 1751
	self.reloadAnswerTicks = 0 -- 1752
	self.reloadWorldTicks = 0 -- 1753
	self.reloadPath = {RELOAD_START} -- 1754
	self.reloadPendingEffect = "" -- 1755
end -- 1750
function Play.prototype.reloadTapNode(self, node) -- 1762
	if not self.reloadOpen then -- 1762
		return -- 1764
	end -- 1764
	local path = self.reloadPath -- 1766
	local last = path[#path] -- 1767
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1767
		self.reloadPath = {RELOAD_START} -- 1769
		self:emit("reloadInvalid", {node = node, at = last}) -- 1770
		return -- 1771
	end -- 1771
	path[#path + 1] = node -- 1773
	if node ~= RELOAD_TARGET then -- 1773
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1775
		return -- 1776
	end -- 1776
	if not reloadPathValid(path) then -- 1776
		self.reloadPath = {RELOAD_START} -- 1779
		self:emit("reloadInvalid", {node = node, at = last}) -- 1780
		return -- 1781
	end -- 1781
	self.reloadPendingEffect = reloadEffectOf(path) -- 1783
	self.reloadOpen = false -- 1784
	self.reloadT = 0 -- 1785
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1786
	self:flashSet( -- 1789
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1789
		1.4 -- 1789
	) -- 1789
end -- 1762
function Play.prototype.consumeReloadEffect(self) -- 1793
	local e = self.reloadPendingEffect -- 1794
	if e ~= "" then -- 1794
		self.reloadPendingEffect = "" -- 1796
	end -- 1796
	return e -- 1798
end -- 1793
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1805
	if count == nil then -- 1805
		count = 1 -- 1805
	end -- 1805
	if delayTicks == nil then -- 1805
		delayTicks = 60 -- 1805
	end -- 1805
	local best = -1 -- 1806
	local bestD = 1000000000 -- 1807
	local i = 0 -- 1808
	local woken = {} -- 1809
	local n = 0 -- 1810
	while n < count do -- 1810
		best = -1 -- 1812
		bestD = 1000000000 -- 1813
		do -- 1813
			i = 0 -- 1814
			while i < #self.enemies do -- 1814
				do -- 1814
					if woken[i] == true then -- 1814
						goto __continue216 -- 1816
					end -- 1816
					local e = self.enemies[i + 1] -- 1818
					if not e.alive then -- 1818
						goto __continue216 -- 1820
					end -- 1820
					local d = math.abs(e.x - from.x) -- 1822
					if d < bestD then -- 1822
						bestD = d -- 1824
						best = i -- 1825
					end -- 1825
				end -- 1825
				::__continue216:: -- 1825
				i = i + 1 -- 1814
			end -- 1814
		end -- 1814
		if best < 0 then -- 1814
			break -- 1829
		end -- 1829
		woken[best] = true -- 1831
		local e = self.enemies[best + 1] -- 1832
		e.awake = true -- 1833
		e.warnT = 0 -- 1834
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1835
		n = n + 1 -- 1836
	end -- 1836
	if n == 0 then -- 1836
		return -- 1839
	end -- 1839
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1841
end -- 1805
function Play.prototype.reloadTicks(self) -- 1844
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1845
end -- 1844
function Play.prototype.update(self, dt, input) -- 1848
	self:syncCraftBench() -- 1849
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1849
		self:closeCraftBench() -- 1851
		return -- 1852
	end -- 1852
	if input.pause.pressed then -- 1852
		self.paused = not self.paused -- 1855
	end -- 1855
	if self.flashT > 0 then -- 1855
		self.flashT = self.flashT - dt -- 1858
		if self.flashT <= 0 then -- 1858
			self.flash = "" -- 1860
		end -- 1860
	end -- 1860
	if self.traceT > 0 then -- 1860
		self.traceT = self.traceT - dt -- 1864
		if self.traceT <= 0 then -- 1864
			self.trace = nil -- 1866
		end -- 1866
	end -- 1866
	if self.paused then -- 1866
		self:updateCamera(dt) -- 1870
		return -- 1871
	end -- 1871
	if self.escortFailed then -- 1871
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1875
		self:updateCamera(dt) -- 1876
		return -- 1877
	end -- 1877
	if self.craftBench.active then -- 1877
		self:updateCamera(dt) -- 1882
		return -- 1883
	end -- 1883
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1883
		self:updateCamera(dt) -- 1887
		return -- 1888
	end -- 1888
	if self.reloadOpen then -- 1888
		local needTicks = self:reloadNeedTicks() -- 1894
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1895
		if self.reloadAnswerTicks > needTicks then -- 1895
			self.reloadOpen = false -- 1897
			self.reloadPendingEffect = "" -- 1898
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1899
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1900
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1900
			self:updateCamera(dt) -- 1902
			return -- 1903
		else -- 1903
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1905
		end -- 1905
	end -- 1905
	self.ticks = self.ticks + 1 -- 1909
	if self.invulnT > 0 then -- 1909
		self.invulnT = self.invulnT - 1 -- 1913
	end -- 1913
	if self.isCampaign then -- 1913
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1913
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1916
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1917
	end -- 1917
	local p = self.player -- 1919
	self:stepPlayer(p, dt, input) -- 1920
	self:refreshCover(p, input) -- 1922
	if self.carryOn then -- 1922
		self:carryPose() -- 1924
	end -- 1924
	if self.isCampaign then -- 1924
		self:stepCampaign(dt, input) -- 1927
		if not self.carryOn then -- 1927
			self:stepCampaignPartner(dt) -- 1929
		end -- 1929
	end -- 1929
	self:stepEnemies(dt, input) -- 1934
	if not self.isCampaign then -- 1934
		self:stepStory(dt, input) -- 1936
		self:stepEscort(dt, input) -- 1937
		self:stepVillage(dt, input) -- 1938
		self:stepChase(dt, input) -- 1939
		self:stepInteract(dt, input) -- 1940
	end -- 1940
	self:updateGate() -- 1942
	self:updateCamera(dt) -- 1943
	self:syncStory() -- 1945
end -- 1848
function Play.prototype.needsCrouch(self, a) -- 1949
	for ____, box in ipairs(self.boxes) do -- 1950
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1950
			return true -- 1955
		end -- 1955
	end -- 1955
	return false -- 1958
end -- 1949
function Play.prototype.coverAt(self, a) -- 1965
	local best = nil -- 1966
	local bestGap = 24 -- 1967
	local half = a.w / 2 -- 1968
	local i = 0 -- 1969
	do -- 1969
		i = 0 -- 1970
		while i < #self.boxes do -- 1970
			do -- 1970
				local b = self.boxes[i + 1] -- 1971
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1971
					goto __continue250 -- 1973
				end -- 1973
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1973
					goto __continue250 -- 1976
				end -- 1976
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1978
				if gap < bestGap then -- 1978
					bestGap = gap -- 1980
					best = b -- 1981
				end -- 1981
			end -- 1981
			::__continue250:: -- 1981
			i = i + 1 -- 1970
		end -- 1970
	end -- 1970
	return best -- 1984
end -- 1965
function Play.prototype.nearCover(self, a) -- 1987
	return self:coverAt(a) ~= nil -- 1988
end -- 1987
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1992
	if enemy == nil then -- 1992
		return false -- 1994
	end -- 1994
	local fromRight = enemy.x >= a.x -- 1996
	local edge = fromRight and b.x0 or b.x1 -- 1997
	local ____fromRight_89 -- 1998
	if fromRight then -- 1998
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 1998
	else -- 1998
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 1999
	end -- 1999
	local between = ____fromRight_89 -- 1998
	local separation = enemy.x - a.x -- 2000
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2001
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2002
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2003
end -- 1992
function Play.prototype.nearestEnemy(self, a) -- 2006
	local best -- 2007
	local bestD = 1000000000 -- 2008
	local i = 0 -- 2009
	do -- 2009
		i = 0 -- 2010
		while i < #self.enemies do -- 2010
			do -- 2010
				local e = self.enemies[i + 1] -- 2011
				if not e.alive then -- 2011
					goto __continue259 -- 2013
				end -- 2013
				local d = math.abs(e.x - a.x) -- 2015
				if d < bestD then -- 2015
					bestD = d -- 2017
					best = e -- 2018
				end -- 2018
			end -- 2018
			::__continue259:: -- 2018
			i = i + 1 -- 2010
		end -- 2010
	end -- 2010
	return best -- 2021
end -- 2006
function Play.prototype.refreshCover(self, a, input) -- 2025
	if self.childMode then -- 2025
		self.coverNear = false -- 2027
		self.coverHug = false -- 2028
		self.coverEntity = "" -- 2029
		self.coverBlocking = false -- 2030
		a.covered = false -- 2031
		return -- 2032
	end -- 2032
	local b = self:coverAt(a) -- 2034
	self.coverNear = b ~= nil -- 2035
	a.covered = self.coverNear and input.cover.held -- 2036
	self.coverHug = a.covered -- 2037
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2038
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2039
		b, -- 2039
		a, -- 2039
		self:nearestEnemy(a) -- 2039
	) -- 2039
end -- 2025
function Play.prototype.cartHandleInReach(self, a) -- 2043
	if a == nil then -- 2043
		a = self.player -- 2043
	end -- 2043
	local c = self.room.cart -- 2044
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2044
		return false -- 2046
	end -- 2046
	local handleX = self.cartAxle + c.handleOffset -- 2048
	local ____table_childMode_90 -- 2049
	if self.childMode then -- 2049
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2050
	else -- 2050
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2051
	end -- 2051
	local depthOk = ____table_childMode_90 -- 2049
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2052
end -- 2043
function Play.prototype.nearLowLedge(self, a, facing) -- 2057
	if facing == nil then -- 2057
		facing = a.facing -- 2057
	end -- 2057
	local reach = 26 -- 2058
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2059
	local x1 = x0 + reach -- 2060
	local i = 0 -- 2061
	do -- 2061
		i = 0 -- 2062
		while i < #self.boxes do -- 2062
			do -- 2062
				local b = self.boxes[i + 1] -- 2063
				if b.passable or b.broken or b.hidden or b.soft then -- 2063
					goto __continue268 -- 2064
				end -- 2064
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2064
					goto __continue268 -- 2066
				end -- 2066
				local rise = b.y1 - a.y -- 2068
				if rise > 0 and rise <= LEDGE_RISE then -- 2068
					return true -- 2070
				end -- 2070
			end -- 2070
			::__continue268:: -- 2070
			i = i + 1 -- 2062
		end -- 2062
	end -- 2062
	return false -- 2073
end -- 2057
function Play.prototype.stepPlayer(self, a, dt, input) -- 2076
	a.depthSpeed = 0 -- 2077
	if not a.alive then -- 2077
		return -- 2079
	end -- 2079
	local isChild = self.childMode -- 2081
	local lowArch = isChild and self:needsCrouch(a) -- 2083
	if self:storyLocked() then -- 2083
		a.vx = 0 -- 2086
		a.crouch = isChild and lowArch -- 2087
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2088
		self.coyoteT = 0 -- 2089
		self.jumpBufT = 0 -- 2090
		self.playerJumped = false -- 2091
		self.jumpCutActive = false -- 2092
		self:fallY(a, dt) -- 2093
		return -- 2094
	end -- 2094
	if not isChild and self.escort.state == "calming" then -- 2094
		a.crouch = false -- 2098
		a.h = SOLDIER_H -- 2099
		a.vx = 0 -- 2100
		self.coyoteT = 0 -- 2101
		self.jumpBufT = 0 -- 2102
		self.playerJumped = false -- 2103
		self.jumpCutActive = false -- 2104
		self:fallY(a, dt) -- 2105
		return -- 2106
	end -- 2106
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2108
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2109
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2110
	local nearCover = not isChild and self:nearCover(a) -- 2111
	a.covered = nearCover and input.cover.held -- 2112
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2114
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2115
	if a.onGround then -- 2115
		self.coyoteT = 0.09 -- 2119
		self.playerJumped = false -- 2120
		self.jumpCutActive = false -- 2121
	else -- 2121
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2123
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2123
			self.jumpCutActive = true -- 2125
		end -- 2125
	end -- 2125
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2125
		self.jumpBufT = 0 -- 2129
	elseif input.jump.pressed then -- 2129
		self.jumpBufT = 0.1 -- 2131
		self.bufferedJumpReleased = input.jump.released -- 2132
	else -- 2132
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2134
		if self.jumpBufT > 0 and input.jump.released then -- 2134
			self.bufferedJumpReleased = true -- 2135
		end -- 2135
	end -- 2135
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2135
		a.rollT = 0 -- 2140
	end -- 2140
	if a.rollT > 0 then -- 2140
		if a.rollT <= 0.075 then -- 2140
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2140
				a.rollT = 0 -- 2144
				self.jumpBufT = 0 -- 2145
				self:shoot(a) -- 2146
				return -- 2147
			end -- 2147
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2147
				a.rollT = 0 -- 2150
				a.vy = SOLDIER_JUMP -- 2151
				a.onGround = false -- 2152
				self.coyoteT = 0 -- 2153
				self.jumpBufT = 0 -- 2154
				self.playerJumped = true -- 2155
				self.jumpCutActive = self.bufferedJumpReleased -- 2156
				self:flashSet("翻上去", 0.3) -- 2157
				return -- 2158
			end -- 2158
		end -- 2158
		local rollStep = math.min(dt, a.rollT) -- 2161
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2162
		local curveMul = 1.28 - 0.56 * progress -- 2163
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2164
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2165
		a.vx = a.facing * rollSpd * curveMul -- 2166
		self:slideX(a, a.vx * rollStep) -- 2167
		self:fallY(a, dt, true) -- 2168
		if a.rollT <= 0 then -- 2168
			self:flashSet("翻滚结束", 0.5) -- 2170
		end -- 2170
		return -- 2172
	end -- 2172
	if not isChild and self.jumpBufT > 0 then -- 2172
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2176
		local vault = self:nearLowLedge(a, facing) -- 2177
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2178
		if canVault then -- 2178
			a.facing = facing -- 2180
			self.jumpBufT = 0 -- 2181
			a.vy = SOLDIER_JUMP -- 2182
			a.onGround = false -- 2183
			self.coyoteT = 0 -- 2184
			self.playerJumped = true -- 2185
			self.jumpCutActive = self.bufferedJumpReleased -- 2186
			self:flashSet("翻上去", 0.3) -- 2187
			return -- 2188
		end -- 2188
		if a.onGround then -- 2188
			a.facing = facing -- 2191
			self.jumpBufT = 0 -- 2192
			a.rollT = ROLL_TIME -- 2193
			self:flashSet("翻滚", 0.3) -- 2194
			return -- 2195
		end -- 2195
	end -- 2195
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2199
	if isChild then -- 2199
		if input.cover.held then -- 2199
			speed = CHILD_SLOW -- 2202
		end -- 2202
		if a.crouch then -- 2202
			speed = CHILD_SLOW -- 2205
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2205
			speed = CHILD_SPEED * 1.22 -- 2209
		end -- 2209
	else -- 2209
		if self:isEscortRoom() then -- 2209
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2213
		end -- 2213
		if a.covered then -- 2213
			speed = speed * 0.45 -- 2216
		end -- 2216
	end -- 2216
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2221
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2222
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2224
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2225
	if dir ~= 0 then -- 2225
		a.facing = dir > 0 and 1 or -1 -- 2227
	end -- 2227
	local targetVx = dir * speed * diagonal -- 2230
	if handsBusy then -- 2230
		a.vx = 0 -- 2232
	elseif dir ~= 0 then -- 2232
		local reversing = a.vx * targetVx < -1 -- 2234
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2235
		local maxStep = speed / rampTime * dt -- 2236
		local diffVx = targetVx - a.vx -- 2237
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2238
	else -- 2238
		local stopTime = a.onGround and 0.04 or 0.08 -- 2240
		local maxDecel = speed / stopTime * dt -- 2241
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2242
	end -- 2242
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2246
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2246
		a.vy = CHILD_JUMP -- 2248
		a.onGround = false -- 2249
		self.coyoteT = 0 -- 2250
		self.jumpBufT = 0 -- 2251
		self.playerJumped = true -- 2252
		self.jumpCutActive = self.bufferedJumpReleased -- 2253
		self:flashSet("跳", 0.25) -- 2254
	end -- 2254
	local previousDepth = a.depth -- 2258
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2259
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2260
	self:slideX(a, a.vx * dt) -- 2261
	self:fallY(a, dt, true) -- 2262
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2262
		self:shoot(a) -- 2266
	end -- 2266
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2269
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2270
	if ____temp_93 then -- 2270
		local ____opt_91 = self.room.campaign -- 2270
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2270
	end -- 2270
	if ____temp_93 and wantManualReload then -- 2270
		input.uiRightPressed = false -- 2272
		self:beginReload() -- 2273
	end -- 2273
end -- 2076
function Play.prototype.stepPartner(self, p, dt) -- 2278
	local a = self.partner -- 2279
	if not a.alive then -- 2279
		return -- 2281
	end -- 2281
	a.crouch = false -- 2283
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2284
	a.vx = 0 -- 2285
	a.depthSpeed = 0 -- 2286
	self:fallY(a, dt) -- 2287
end -- 2278
function Play.prototype.stepEscort(self, dt, input) -- 2294
	local a = self.partner -- 2295
	a.depthSpeed = 0 -- 2296
	if not a.alive then -- 2296
		return -- 2298
	end -- 2298
	if self.room.key == "gatepath" then -- 2298
		if self.carryOn then -- 2298
			return -- 2303
		end -- 2303
		local p = self.player -- 2306
		a.depth = p.depth -- 2307
		a.facing = p.facing -- 2308
		a.crouch = false -- 2309
		a.h = CHILD_H -- 2310
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2311
		a.y = p.y -- 2312
		a.vy = 0 -- 2313
		a.vx = p.vx -- 2314
		a.onGround = p.onGround -- 2315
		return -- 2316
	end -- 2316
	if not self:escortOn() then -- 2316
		a.vx = 0 -- 2319
		self:fallY(a, dt) -- 2320
		return -- 2321
	end -- 2321
	local p = self.player -- 2323
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2324
	local hadKnock1 = self.escort.knock1 -- 2325
	local hadKnock2 = self.escort.knock2 -- 2326
	self.calmConsumed = self.escort:update( -- 2327
		input, -- 2327
		p.x, -- 2327
		p.facing, -- 2327
		a.x, -- 2327
		dist -- 2327
	) -- 2327
	if not hadKnock1 and self.escort.knock1 then -- 2327
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2330
	end -- 2330
	if not hadKnock2 and self.escort.knock2 then -- 2330
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2333
	end -- 2333
	a.crouch = self.escort.crouchPose -- 2335
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2336
	if not self.escort.stopped then -- 2336
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2338
		local previousDepth = a.depth -- 2339
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2340
		local distance = math.max( -- 2341
			-travel, -- 2341
			math.min(travel, targetDepth - previousDepth) -- 2341
		) -- 2341
		self:slideDepth(a, distance) -- 2342
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2343
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2343
			a.vy = CHILD_JUMP -- 2345
			a.onGround = false -- 2346
		end -- 2346
	end -- 2346
	local dir = self.escort:moveDir(a.x) -- 2349
	a.vx = dir * CHILD_SPEED -- 2350
	if dir ~= 0 then -- 2350
		a.facing = dir -- 2352
		local before = a.x -- 2353
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2354
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2354
			a.vy = CHILD_JUMP -- 2357
			a.onGround = false -- 2358
		end -- 2358
	end -- 2358
	self:fallY(a, dt) -- 2361
end -- 2294
function Play.prototype.escortOn(self) -- 2365
	if self.room.key == "checkpoint" then -- 2365
		return true -- 2367
	end -- 2367
	if self.room.key == "gatepath" then -- 2367
		return true -- 2370
	end -- 2370
	if self.room.key == "prologue" then -- 2370
		return self.phase == "prologue-follow" -- 2373
	end -- 2373
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2373
		return true -- 2377
	end -- 2377
	return self.room.key == "street" -- 2379
end -- 2365
function Play.prototype.storyLocked(self) -- 2383
	if self.caughtT > 0 then -- 2383
		return true -- 2385
	end -- 2385
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2385
		return true -- 2389
	end -- 2389
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2389
		return true -- 2392
	end -- 2392
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2392
		return true -- 2395
	end -- 2395
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2395
		return true -- 2398
	end -- 2398
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2398
		return true -- 2401
	end -- 2401
	if self.craftBench.active then -- 2401
		return true -- 2405
	end -- 2405
	return false -- 2407
end -- 2383
function Play.prototype.swapToChild(self, x) -- 2411
	local tmp = self.player -- 2412
	self.player = self.partner -- 2413
	self.partner = tmp -- 2414
	self.childMode = true -- 2415
	self.player.alive = true -- 2416
	self.player.x = self.ox + x -- 2417
	self.player.y = 0 -- 2418
	self.player.depth = 0 -- 2419
	self.player.depthSpeed = 0 -- 2420
	self.player.vy = 0 -- 2421
	self.player.vx = 0 -- 2422
	self.player.onGround = true -- 2423
	self.player.crouch = false -- 2424
	self.player.h = CHILD_H -- 2425
	self.player.facing = 1 -- 2426
	self.player.rollT = 0 -- 2427
	self.coyoteT = 0 -- 2428
	self.jumpBufT = 0 -- 2429
	self.playerJumped = false -- 2430
	self.jumpCutActive = false -- 2431
	self.partner.alive = true -- 2432
	self.cam.x = self.player.x -- 2433
end -- 2411
function Play.prototype.swapToSoldier(self, x, childX) -- 2437
	local tmp = self.player -- 2438
	self.player = self.partner -- 2439
	self.partner = tmp -- 2440
	self.childMode = false -- 2441
	self.player.alive = true -- 2442
	self.player.x = self.ox + x -- 2443
	self.player.y = 0 -- 2444
	self.player.depth = 0 -- 2445
	self.player.depthSpeed = 0 -- 2446
	self.player.vy = 0 -- 2447
	self.player.vx = 0 -- 2448
	self.player.onGround = true -- 2449
	self.player.crouch = false -- 2450
	self.player.h = SOLDIER_H -- 2451
	self.player.facing = 1 -- 2452
	self.player.rollT = 0 -- 2453
	self.coyoteT = 0 -- 2454
	self.jumpBufT = 0 -- 2455
	self.playerJumped = false -- 2456
	self.jumpCutActive = false -- 2457
	self.partner.alive = true -- 2458
	self.partner.x = self.ox + childX -- 2459
	self.partner.y = 0 -- 2460
	self.partner.depth = 0 -- 2461
	self.partner.depthSpeed = 0 -- 2462
	self.partner.vx = 0 -- 2463
	self.partner.vy = 0 -- 2464
	self.partner.onGround = true -- 2465
	self.partner.crouch = true -- 2466
	self.partner.h = CHILD_CROUCH_H -- 2467
	self.cam.x = self.player.x -- 2468
end -- 2437
function Play.prototype.stepStory(self, dt, input) -- 2472
	if self.room.key == "prologue" then -- 2472
		self:stepPrologue(dt, input) -- 2474
	elseif self.room.key == "street" then -- 2474
		self:stepStreet(dt, input) -- 2476
	elseif self.room.key == "gate" then -- 2476
		self:stepGate(dt, input) -- 2478
	elseif self.room.key == "gatepath" then -- 2478
		self:stepGatePath() -- 2480
	elseif self.room.key == "tower" then -- 2480
		self:stepTower(dt, input) -- 2482
	elseif self.room.key == "museum" then -- 2482
		self:stepMuseum(dt, input) -- 2484
	end -- 2484
end -- 2472
function Play.prototype.canPersistProgress(self) -- 2490
	return not self.isCampaign and self.run.source == "official" -- 2491
end -- 2490
function Play.prototype.wellWindow(self) -- 2495
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2496
end -- 2495
function Play.prototype.nearWell(self) -- 2501
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2502
end -- 2501
function Play.prototype.pickWell(self) -- 2510
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2510
		return false -- 2512
	end -- 2512
	self.phase = "prologue-well" -- 2514
	self.phaseTick = 0 -- 2515
	self.wellOpen = false -- 2516
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2517
	self:log("旧井拾取") -- 2518
	return true -- 2519
end -- 2510
function Play.prototype.stepPrologue(self, dt, input) -- 2522
	local child = self.partner -- 2523
	if self.museumReturn then -- 2523
		self.museumReturn = false -- 2526
		self.phase = "prologue-wait" -- 2527
		self.phaseTick = 0 -- 2528
		self.player.x = self.ox + 260 -- 2529
		self.player.y = 0 -- 2530
		self.player.depth = 0 -- 2531
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2532
	end -- 2532
	if self.phase == "prologue-wake" then -- 2532
		self.introTick = self.introTick + 1 -- 2536
		if self.introTick == 60 then -- 2536
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2538
		end -- 2538
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2538
			self.phase = "prologue-shadow" -- 2541
			self.introTick = 0 -- 2542
			self:flashSet("门缝里两道影子", 1.2) -- 2543
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2544
		end -- 2544
		return -- 2546
	end -- 2546
	if self.phase == "prologue-shadow" then -- 2546
		self.introTick = self.introTick + 1 -- 2549
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2549
			self.phase = "prologue-escape" -- 2552
			self.introTick = 0 -- 2553
			self.escapeRemaining = self.escapeDuration -- 2554
			self.escapeRetryCount = 0 -- 2555
			self:swapToChild(100) -- 2556
			self:flashSet( -- 2557
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2557
				1.6 -- 2557
			) -- 2557
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2558
		end -- 2558
		return -- 2562
	end -- 2562
	if self.phase == "prologue-escape" then -- 2562
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2565
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2565
			self.phase = "prologue-hide" -- 2568
			self.introTick = 0 -- 2569
			self.player.vx = 0 -- 2570
			self.player.crouch = true -- 2571
			self.player.h = CHILD_CROUCH_H -- 2572
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2573
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2574
			return -- 2578
		end -- 2578
		if self.escapeRemaining <= 0 then -- 2578
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2582
			self.player.x = self.ox + 100 -- 2583
			self.player.y = 0 -- 2584
			self.player.depth = 0 -- 2585
			self.player.vx = 0 -- 2586
			self.player.vy = 0 -- 2587
			self.escapeRemaining = self.escapeDuration -- 2588
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2589
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2590
			return -- 2591
		end -- 2591
		return -- 2593
	end -- 2593
	if self.phase == "prologue-hide" then -- 2593
		self.introTick = self.introTick + 1 -- 2596
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2596
			self.phase = "prologue-wait" -- 2599
			self.phaseTick = 0 -- 2600
			self.introTick = 0 -- 2601
			self:swapToSoldier(260, 300) -- 2602
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2603
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2604
		end -- 2604
		return -- 2606
	end -- 2606
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2609
	if self.phase == "prologue-wait" then -- 2609
		child.crouch = true -- 2611
		child.h = CHILD_CROUCH_H -- 2612
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2612
			self:pickWell() -- 2614
			return -- 2615
		end -- 2615
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2615
			self.archive.museumPhase = "well_reflect" -- 2620
			self.archiveDirty = true -- 2621
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2622
			return -- 2623
		end -- 2623
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2625
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2627
		if near and input.interact.pressed then -- 2627
			self.phase = "prologue-give" -- 2629
			self.phaseTick = 0 -- 2630
			self:flashSet("递出针套", 1) -- 2631
		end -- 2631
		return -- 2633
	end -- 2633
	if self.phase == "prologue-well" then -- 2633
		self.phaseTick = self.phaseTick + 1 -- 2637
		if self.phaseTick == 12 then -- 2637
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2639
		elseif self.phaseTick >= 30 then -- 2639
			self.phase = "prologue-wait" -- 2641
			self.phaseTick = 0 -- 2642
			self.wellTaken = true -- 2643
			self.wellOpen = false -- 2644
			self.run.archive.artifactOwned = true -- 2645
			self.archiveDirty = true -- 2646
			self:emit("artifactFound", { -- 2647
				x = self.ox + self.wellX, -- 2648
				y = 0, -- 2648
				room = "prologue", -- 2648
				once = true, -- 2648
				source = self.run.source -- 2649
			}) -- 2649
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2651
			self:log("井底取到时间穿梭器") -- 2652
		end -- 2652
		return -- 2654
	end -- 2654
	if self.phase == "prologue-give" then -- 2654
		self.phaseTick = self.phaseTick + 1 -- 2657
		if self.phaseTick == 36 then -- 2657
			self:flashSet("针套递过去", 0.9) -- 2659
		elseif self.phaseTick == 108 then -- 2659
			self:flashSet("纸条塞进针套", 1) -- 2661
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2661
			self.phase = "prologue-follow" -- 2663
			self.phaseTick = 0 -- 2664
			child.crouch = false -- 2665
			child.h = CHILD_H -- 2666
			self:flashSet("她跟上了", 1.2) -- 2667
		end -- 2667
		return -- 2669
	end -- 2669
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2669
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2673
		self:requestRoom(next, "序章跟到门口") -- 2674
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2675
	end -- 2675
end -- 2522
function Play.prototype.stepStreet(self, dt, input) -- 2680
	local p = self.player -- 2681
	local c = self.partner -- 2682
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2682
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2684
		self:requestRoom(next, "两人都到街尾") -- 2685
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2686
	end -- 2686
end -- 2680
function Play.prototype.stepGate(self, dt, input) -- 2691
	local ____temp_94 -- 2692
	if self.room.story == nil then -- 2692
		____temp_94 = nil -- 2692
	else -- 2692
		____temp_94 = self.room.story.gate -- 2692
	end -- 2692
	local g = ____temp_94 -- 2692
	if g == nil then -- 2692
		return -- 2694
	end -- 2694
	local p = self.player -- 2696
	if self.phase == "gate-idle" then -- 2696
		local a = self.partner -- 2699
		local gap = g.waitX - a.x -- 2700
		if math.abs(gap) > 3 then -- 2700
			a.facing = gap > 0 and 1 or -1 -- 2702
			a.vx = a.facing * CHILD_SPEED -- 2703
			local beforeX = a.x -- 2704
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2705
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2705
				a.vy = CHILD_JUMP -- 2707
				a.onGround = false -- 2708
			end -- 2708
			self:fallY(a, dt) -- 2710
		else -- 2710
			a.vx = 0 -- 2712
			a.x = g.waitX -- 2713
		end -- 2713
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2716
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2717
		if self.gateNeedConfirm then -- 2717
			if not input.interact.held then -- 2717
				self.gateRestartArmed = true -- 2722
			end -- 2722
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2722
				self.gateNeedConfirm = false -- 2725
				self.gateRestartArmed = true -- 2726
				self.phase = "gate-hold" -- 2727
				self.gateTick = 0 -- 2728
				self.gateSpawned = 0 -- 2729
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2730
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2731
			end -- 2731
			return -- 2733
		end -- 2733
		if atWinch and atWait then -- 2733
			self.phase = "gate-hold" -- 2736
			self.gateTick = 0 -- 2737
			self.gateSpawned = 0 -- 2738
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2739
		end -- 2739
		return -- 2741
	end -- 2741
	if self.phase == "gate-hold" then -- 2741
		self.gateTick = self.gateTick + 1 -- 2744
		local marks = {0, 540, 900, 1500} -- 2746
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2746
			local idx = self.gateSpawned -- 2748
			local ____self_enemies_95 = self.enemies -- 2748
			____self_enemies_95[#____self_enemies_95 + 1] = { -- 2749
				x = self.ox + 620 + idx * 62, -- 2750
				y = 0, -- 2750
				w = 26, -- 2750
				h = 84, -- 2750
				alive = true, -- 2751
				hitT = 0, -- 2751
				warnT = 0, -- 2751
				fireCd = 90 + idx * 45 -- 2751
			} -- 2751
			self.gateSpawned = self.gateSpawned + 1 -- 2753
			self:flashSet( -- 2754
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2754
				0.9 -- 2754
			) -- 2754
		end -- 2754
		if self.gateTick == 900 then -- 2754
			self:flashSet("棚布落下", 1) -- 2757
		elseif self.gateTick == 2100 then -- 2757
			self:flashSet("门底透进冷光了", 1) -- 2759
		end -- 2759
		if self.gateTick >= g.holdTicks then -- 2759
			self:captureGateBlood() -- 2764
			self.phase = "gate-send" -- 2765
			self.phaseTick = 0 -- 2766
			self.enemies = {} -- 2768
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2769
		end -- 2769
		return -- 2771
	end -- 2771
	if self.phase == "gate-send" then -- 2771
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2774
		if near and input.interact.pressed then -- 2774
			self:commitRoute() -- 2778
			self:swapToChild(g.doorX + 30) -- 2779
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2780
			self.phaseTick = 0 -- 2781
			self.countTick = 0 -- 2782
			self.countArmed = false -- 2784
			self.countPrevMove = input.moveX -- 2785
			self:flashSet("门开了 · 送她出去", 1.8) -- 2786
		end -- 2786
		return -- 2788
	end -- 2788
	if self.phase == "gate-farewell" then -- 2788
		self.phaseTick = self.phaseTick + 1 -- 2791
		self.countPrevMove = input.moveX -- 2792
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2792
			self.phase = "gate-count" -- 2794
			self.phaseTick = 0 -- 2795
			self.countTick = 0 -- 2796
			self.countArmed = false -- 2797
		end -- 2797
		return -- 2799
	end -- 2799
	if self.phase == "gate-count" then -- 2799
		self.countTick = self.countTick + 1 -- 2802
		if self.countTick == 360 then -- 2802
			self:flashSet("门关上", 0.9) -- 2804
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2804
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2806
			if self.storyRoute == "soldier" then -- 2806
				self.phase = "gate-wait" -- 2812
				self.phaseTick = 0 -- 2813
				self.knocks = 1 -- 2814
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2815
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2817
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2818
			else -- 2818
				self:flashSet("数到二十", 2.2) -- 2820
			end -- 2820
		end -- 2820
		local prevMove = self.countPrevMove -- 2825
		self.countPrevMove = input.moveX -- 2826
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2826
			if prevMove <= 0 and input.moveX > 0 then -- 2826
				self.countArmed = true -- 2829
			end -- 2829
			if self.countArmed and input.moveX > 0 then -- 2829
				self.phase = "gate-walk" -- 2832
				self.phaseTick = 0 -- 2833
				self:flashSet("她迈出第一步", 1.4) -- 2834
				self:emit("storyExit", { -- 2835
					route = "child", -- 2835
					via = "walk", -- 2835
					countTick = self.countTick, -- 2835
					hp = self.hp, -- 2835
					maxHp = self.maxHp -- 2835
				}) -- 2835
			end -- 2835
		end -- 2835
		return -- 2838
	end -- 2838
	if self.phase == "gate-wait" then -- 2838
		self.phaseTick = self.phaseTick + 1 -- 2842
		if self.phaseTick == 12 then -- 2842
			self.knocks = 2 -- 2844
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2845
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2846
		end -- 2846
		local held = input.interact.held or self.intentGateReunionHold -- 2848
		if not held then -- 2848
			if self.handTicks > 0 then -- 2848
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2851
			end -- 2851
			self.handTicks = 0 -- 2853
			self.handArmed = true -- 2854
			return -- 2855
		end -- 2855
		if self.handArmed then -- 2855
			self.handTicks = self.handTicks + 1 -- 2858
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2858
				self.intentGateReunionHold = false -- 2860
				self.phase = "gate-hand" -- 2861
				self.phaseTick = 0 -- 2862
				self.handDone = true -- 2863
				self.tied = true -- 2864
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2865
				if not self.lineSaid then -- 2865
					self.lineSaid = true -- 2867
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2868
				end -- 2868
				self:flashSet("我们走吧。", 3) -- 2870
			end -- 2870
		end -- 2870
		return -- 2873
	end -- 2873
	if self.phase == "gate-hand" then -- 2873
		self.phaseTick = self.phaseTick + 1 -- 2877
		if self.phaseTick == 30 then -- 2877
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2879
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2879
			self:emit("storyExit", { -- 2881
				route = "soldier", -- 2881
				via = "hand", -- 2881
				handTicks = self.handTicks, -- 2881
				hp = self.hp, -- 2881
				maxHp = self.maxHp -- 2881
			}) -- 2881
			self:requestRoom("gatepath", "牵手同行") -- 2882
		end -- 2882
		return -- 2884
	end -- 2884
	if self.phase == "gate-walk" then -- 2884
		if self.player.x >= g.exitX then -- 2884
			self:requestRoom("outside", "走出城门") -- 2889
			self:flashSet("出城门 · 城外", 1.4) -- 2890
		end -- 2890
	end -- 2890
end -- 2691
function Play.prototype.captureGateBlood(self) -- 2899
	self.hpAtGate = self.hp -- 2900
	self.maxHpAtGate = self.maxHp -- 2901
end -- 2899
function Play.prototype.commitRoute(self) -- 2908
	if self.storySettled then -- 2908
		return -- 2910
	end -- 2910
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2912
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2913
	self.hpAtGate = hp -- 2914
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2915
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2916
	self.storySettled = true -- 2917
	self.sessionDirty = true -- 2918
	self:emit("storyRouteLocked", { -- 2919
		route = self.storyRoute, -- 2920
		hp = self.hp, -- 2920
		maxHp = self.maxHp, -- 2920
		hpAtGate = self.hpAtGate, -- 2921
		maxHpAtGate = self.maxHpAtGate -- 2921
	}) -- 2921
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2923
end -- 2908
function Play.prototype.syncStory(self) -- 2927
	local s = self.run.story -- 2928
	if s == nil then -- 2928
		return -- 2930
	end -- 2930
	s.hp = self.hp -- 2932
	s.maxHp = self.maxHp -- 2933
	s.route = self.storyRoute -- 2934
	s.settled = self.storySettled -- 2935
	s.hpAtGate = self.hpAtGate -- 2936
	s.maxHpAtGate = self.maxHpAtGate -- 2937
	s.handDone = self.handDone -- 2938
	s.lineSaid = self.lineSaid -- 2939
	s.tied = self.tied -- 2940
	s.carry = self.carryOn -- 2941
	s.museumReturn = self.museumReturn -- 2942
	s.escortDone = self.escortDone -- 2943
	s.craftedWeapon = self.run.story.craftedWeapon -- 2944
	s.equippedWeapon = self.equippedWeapon -- 2945
	s.ending = self.run.story.ending -- 2946
	if self.room.key == "gate" then -- 2946
		s.phase = self.phase -- 2948
		s.countTick = self.countTick -- 2949
		s.phaseTick = self.phaseTick -- 2950
		s.handTicks = self.handTicks -- 2951
	end -- 2951
	if self.room.key == "prologue" then -- 2951
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2951
			s.phase = self.phase -- 2956
			s.phaseTick = self.phaseTick -- 2957
		end -- 2957
	end -- 2957
	if self.room.key == "tower" then -- 2957
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2957
			s.phase = self.phase -- 2963
			s.phaseTick = self.phaseTick -- 2964
		end -- 2964
	end -- 2964
end -- 2927
function Play.prototype.stepGatePath(self) -- 2970
	local ____temp_96 -- 2971
	if self.room.story == nil then -- 2971
		____temp_96 = nil -- 2971
	else -- 2971
		____temp_96 = self.room.story.gatepath -- 2971
	end -- 2971
	local gp = ____temp_96 -- 2971
	if self.phase == "gatepath-start" then -- 2971
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2971
			self.carryOn = true -- 2974
			self.phase = "gatepath-carry" -- 2975
			self.phaseTick = 0 -- 2976
			self.pathDone = true -- 2977
			self.escortDone = false -- 2978
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2979
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2980
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2981
		end -- 2981
		return -- 2983
	end -- 2983
	if self.phase == "gatepath-carry" then -- 2983
		self.phaseTick = self.phaseTick + 1 -- 2986
		if self.phaseTick == 20 then -- 2986
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2988
		end -- 2988
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2988
			self:requestRoom(gp.next, "背负进首战") -- 2991
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2992
		end -- 2992
	end -- 2992
end -- 2970
function Play.prototype.carryPose(self) -- 3001
	local p = self.player -- 3002
	local a = self.partner -- 3003
	a.alive = true -- 3004
	a.x = p.x - p.facing * 12 -- 3005
	a.y = p.y + 26 -- 3006
	a.depth = p.depth -- 3007
	a.vx = p.vx -- 3008
	a.vy = 0 -- 3009
	a.onGround = true -- 3010
	a.crouch = false -- 3011
	a.h = CHILD_CROUCH_H -- 3012
	a.facing = p.facing -- 3013
end -- 3001
function Play.prototype.stepMuseum(self, dt, input) -- 3021
	self.partner.alive = false -- 3022
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3023
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3026
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3027
	local intentTarget = self.pendingMuseumIntentTarget -- 3028
	self.pendingMuseumIntentTarget = "" -- 3029
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3030
	if self.phase == "museum-cabinet" then -- 3030
		if atCase and interactHit or intentTarget == "cabinet" then -- 3030
			self.phase = "museum-hall" -- 3033
			self.phaseTick = 0 -- 3034
			if self:canPersistProgress() then -- 3034
				self.archive.museumPhase = "hall_walk" -- 3036
				self.archiveDirty = true -- 3037
			end -- 3037
			self:emit( -- 3039
				"museumStep", -- 3039
				{ -- 3039
					step = "cabinet", -- 3039
					x = self.ox + mu.cabinetX, -- 3039
					persisted = self:canPersistProgress() -- 3039
				} -- 3039
			) -- 3039
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3040
		end -- 3040
		return -- 3042
	end -- 3042
	if self.phase == "museum-hall" then -- 3042
		if intentTarget == "lamp_direct" and nearLamp then -- 3042
			self:emit( -- 3046
				"museumStep", -- 3046
				{ -- 3046
					step = "hall", -- 3046
					x = self.ox + mu.hallX, -- 3046
					persisted = self:canPersistProgress() -- 3046
				} -- 3046
			) -- 3046
			self.phase = "museum-return" -- 3047
			self.phaseTick = 0 -- 3048
			if self:canPersistProgress() then -- 3048
				self.archive.museumPhase = "return_cabinet" -- 3050
				self.archiveDirty = true -- 3051
			end -- 3051
			self:emit( -- 3053
				"museumStep", -- 3053
				{ -- 3053
					step = "lamp", -- 3053
					x = self.ox + mu.lampX, -- 3053
					persisted = self:canPersistProgress() -- 3053
				} -- 3053
			) -- 3053
			self:flashSet("灯 · 转向西窗", 1.8) -- 3054
			return -- 3055
		end -- 3055
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3055
			self.phase = "museum-lamp" -- 3058
			self.phaseTick = 0 -- 3059
			if self:canPersistProgress() then -- 3059
				self.archive.museumPhase = "lamp_turn" -- 3061
				self.archiveDirty = true -- 3062
			end -- 3062
			self:emit( -- 3064
				"museumStep", -- 3064
				{ -- 3064
					step = "hall", -- 3064
					x = self.ox + mu.hallX, -- 3064
					persisted = self:canPersistProgress() -- 3064
				} -- 3064
			) -- 3064
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3065
		end -- 3065
		return -- 3067
	end -- 3067
	if self.phase == "museum-lamp" then -- 3067
		if nearLamp and interactHit then -- 3067
			self.phase = "museum-return" -- 3071
			self.phaseTick = 0 -- 3072
			if self:canPersistProgress() then -- 3072
				self.archive.museumPhase = "return_cabinet" -- 3074
				self.archiveDirty = true -- 3075
			end -- 3075
			self:emit( -- 3077
				"museumStep", -- 3077
				{ -- 3077
					step = "lamp", -- 3077
					x = self.ox + mu.lampX, -- 3077
					persisted = self:canPersistProgress() -- 3077
				} -- 3077
			) -- 3077
			self:flashSet("灯 · 转向西窗", 1.8) -- 3078
		end -- 3078
		return -- 3080
	end -- 3080
	if self.phase == "museum-return" then -- 3080
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3080
			self.phase = "museum-knock" -- 3084
			self.phaseTick = 0 -- 3085
			self:emit( -- 3086
				"museumStep", -- 3086
				{ -- 3086
					step = "knock", -- 3086
					count = 1, -- 3086
					x = self.ox + mu.cabinetX, -- 3086
					persisted = self:canPersistProgress() -- 3086
				} -- 3086
			) -- 3086
			self:flashSet("回柜边 · 第一下", 0.8) -- 3087
		end -- 3087
		return -- 3089
	end -- 3089
	if self.phase == "museum-knock" then -- 3089
		self.phaseTick = self.phaseTick + 1 -- 3092
		if self.phaseTick == 8 then -- 3092
			self:emit( -- 3094
				"museumStep", -- 3094
				{ -- 3094
					step = "knock", -- 3094
					count = 2, -- 3094
					x = self.ox + mu.cabinetX, -- 3094
					persisted = self:canPersistProgress() -- 3094
				} -- 3094
			) -- 3094
			self:flashSet("回柜边 · 第二下", 0.8) -- 3095
		elseif self.phaseTick >= 36 then -- 3095
			self.phase = "museum-done" -- 3097
			self.phaseTick = 0 -- 3098
			if self:canPersistProgress() then -- 3098
				self.archive.museumSeen = true -- 3100
				self.archive.museumPhase = "done" -- 3101
				self.archiveDirty = true -- 3102
			end -- 3102
			self:emit( -- 3104
				"museumDone", -- 3104
				{ -- 3104
					steps = 4, -- 3104
					museumSeen = self.archive.museumSeen, -- 3104
					persisted = self:canPersistProgress() -- 3104
				} -- 3104
			) -- 3104
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3105
			self:log("博物馆 · 回柜边") -- 3106
		end -- 3106
		return -- 3108
	end -- 3108
	if interactHit then -- 3108
		self.museumReturn = true -- 3111
		self:requestRoom("prologue", "回柜边") -- 3112
	end -- 3112
end -- 3021
function Play.prototype.openTowerDoor(self) -- 3116
	self.towerDoorOpen = true -- 3117
	do -- 3117
		local i = 0 -- 3118
		while i < #self.boxes do -- 3118
			if self.boxes[i + 1].id == "tower_door" then -- 3118
				self.boxes[i + 1].hidden = true -- 3120
			end -- 3120
			i = i + 1 -- 3118
		end -- 3118
	end -- 3118
	self.run.story.segments.tower_door = true -- 3123
end -- 3116
function Play.prototype.writeTowerNames(self) -- 3126
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3127
end -- 3126
function Play.prototype.stepTower(self, dt, input) -- 3130
	local ____temp_97 -- 3131
	if self.room.story == nil then -- 3131
		____temp_97 = nil -- 3131
	else -- 3131
		____temp_97 = self.room.story.tower -- 3131
	end -- 3131
	local t = ____temp_97 -- 3131
	if t == nil then -- 3131
		return -- 3133
	end -- 3133
	if self.storyRoute == "soldier" and self.partner.alive then -- 3133
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3137
		local gap = targetX - self.partner.x -- 3138
		if math.abs(gap) > 2 then -- 3138
			local dir = gap > 0 and 1 or -1 -- 3140
			local stepDist = math.min( -- 3141
				math.abs(gap), -- 3141
				SOLDIER_SPEED * dt -- 3141
			) -- 3141
			self.partner.facing = dir -- 3142
			self.partner.vx = dir * SOLDIER_SPEED -- 3143
			local ____self_partner_98, ____x_99 = self.partner, "x" -- 3143
			____self_partner_98[____x_99] = ____self_partner_98[____x_99] + dir * stepDist -- 3144
		else -- 3144
			self.partner.vx = 0 -- 3146
			self.partner.facing = 1 -- 3147
		end -- 3147
	end -- 3147
	if self.phase == "tower-wait" then -- 3147
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3151
		if near and input.interact.pressed then -- 3151
			self.phase = "tower-knock" -- 3153
			self.phaseTick = 0 -- 3154
			self.knocks = 1 -- 3155
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3156
			self:flashSet("叩两下 · 第一声", 0.6) -- 3157
		end -- 3157
		return -- 3159
	end -- 3159
	if self.phase == "tower-knock" then -- 3159
		self.phaseTick = self.phaseTick + 1 -- 3162
		if self.phaseTick == TOWER_REPLY_TICK then -- 3162
			self.knocks = 2 -- 3164
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3165
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3166
		elseif self.phaseTick >= t.knockTicks then -- 3166
			self:openTowerDoor() -- 3168
			self.phase = "tower-enter" -- 3169
			self.phaseTick = 0 -- 3170
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3171
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3172
		end -- 3172
		return -- 3174
	end -- 3174
	if self.phase == "tower-enter" then -- 3174
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3174
			self.phase = "tower-desk" -- 3178
			self.phaseTick = 0 -- 3179
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3180
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3181
		end -- 3181
		return -- 3183
	end -- 3183
	if self.phase == "tower-desk" then -- 3183
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3186
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3187
		if not near or not input.interact.held then -- 3187
			self.deskHold = 0 -- 3189
			return -- 3190
		end -- 3190
		self.deskHold = self.deskHold + 1 -- 3192
		if self.deskHold == 12 then -- 3192
			self:flashSet("针套 · 放在桌上", 1) -- 3194
		elseif self.deskHold == 24 then -- 3194
			self:flashSet("指南针 · 压住纸条", 1) -- 3196
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3196
			self.towerHanded = true -- 3198
			self.deskHold = 0 -- 3199
			self.run.story.segments.tower_handover = true -- 3200
			self.phase = "tower-given" -- 3201
			self.phaseTick = 0 -- 3202
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3203
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3208
		end -- 3208
		return -- 3210
	end -- 3210
	if self.phase == "tower-given" then -- 3210
		local soldier = self.storyRoute == "soldier" -- 3215
		self.phaseTick = self.phaseTick + 1 -- 3216
		if self.phaseTick == TOWER_NAME_TICK then -- 3216
			self:writeTowerNames() -- 3218
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3219
		elseif self.phaseTick == 120 then -- 3219
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3221
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3221
			self.phase = "tower-end" -- 3223
			self.phaseTick = 0 -- 3224
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3225
			if not self.run.finished then -- 3225
				self.run.finished = true -- 3227
				local ending = soldier and "reunion" or "lamp" -- 3228
				self.run.story.ending = ending -- 3229
				local ____soldier_100 -- 3232
				if soldier then -- 3232
					____soldier_100 = self.run.story.segments.escort5 == true -- 3233
				else -- 3233
					____soldier_100 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3234
				end -- 3234
				local played = ____soldier_100 -- 3232
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3235
				if official then -- 3235
					if soldier then -- 3235
						self.run.archive.soldierCleared = true -- 3239
					else -- 3239
						self.run.archive.childCleared = true -- 3241
					end -- 3241
					self.archiveDirty = true -- 3243
				end -- 3243
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3245
				self:emit("endingReached", { -- 3246
					route = soldier and "soldier" or "child", -- 3247
					ending = ending, -- 3248
					official = official, -- 3249
					source = self.run.source, -- 3250
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3251
					childCleared = self.run.archive.childCleared, -- 3252
					soldierCleared = self.run.archive.soldierCleared, -- 3253
					artifactOwned = self.run.archive.artifactOwned, -- 3254
					equipped = self.equippedWeapon -- 3255
				}) -- 3255
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3257
			end -- 3257
		end -- 3257
		return -- 3260
	end -- 3260
	self.phaseTick = self.phaseTick + 1 -- 3262
	local held = input.interact.held or input.retry.held -- 3263
	if self.towerEndMustRelease then -- 3263
		if not held then -- 3263
			self.towerEndMustRelease = false -- 3266
		end -- 3266
		return -- 3268
	end -- 3268
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3270
	if self.phaseTick < waitTicks then -- 3270
		if input.interact.pressed or input.retry.pressed then -- 3270
			self.towerEndMustRelease = held -- 3273
		end -- 3273
		return -- 3275
	end -- 3275
	if input.interact.pressed or input.retry.pressed then -- 3275
		self.restartStory = true -- 3279
		self:requestRoom("prologue", "片尾再玩") -- 3280
		self:flashSet("回到序章", 1.4) -- 3281
	end -- 3281
end -- 3130
function Play.prototype.stepChase(self, dt, input) -- 3286
	if self.caughtT > 0 then -- 3286
		self.caughtT = self.caughtT - dt -- 3288
		if self.caughtT <= 0 then -- 3288
			self:recoverFromCaught() -- 3290
		end -- 3290
		return -- 3292
	end -- 3292
	if self.room.key == "village" then -- 3292
		self:stepScavChase() -- 3295
	elseif self.room.key == "forest" then -- 3295
		self:stepForestRoute() -- 3297
		self:stepDog(dt) -- 3298
		if self.player.x >= self.ox + 1450 then -- 3298
			self:requestRoom("tower", "到林缘北塔") -- 3301
			self:flashSet("林缘 · 北塔", 1.4) -- 3302
		end -- 3302
	end -- 3302
end -- 3286
function Play.prototype.stepScavChase(self) -- 3308
	local s = self.room.scavenger -- 3309
	if s == nil then -- 3309
		return -- 3311
	end -- 3311
	local p = self.player -- 3313
	if self.passed and p.x > self.ox + 440 then -- 3313
		if self.scavChase then -- 3313
			self.scavChase = false -- 3317
			self.scavState = "back" -- 3318
			self.scavT = 0 -- 3319
		end -- 3319
		return -- 3321
	end -- 3321
	local dx = p.x - self.scavX -- 3323
	local dist = math.abs(dx) -- 3324
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3325
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3326
	if not self.scavChase then -- 3326
		if visible then -- 3326
			self.scavSee = self.scavSee + 1 -- 3329
			if self.scavSee >= 24 then -- 3329
				self.scavChase = true -- 3331
				self.scavState = "chase" -- 3332
				self.scavTargetX = p.x -- 3333
				self:flashSet("他看见你了", 1.2) -- 3334
			end -- 3334
		else -- 3334
			self.scavSee = 0 -- 3337
		end -- 3337
		return -- 3339
	end -- 3339
	if hidden then -- 3339
		self.scavSee = 0 -- 3343
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3344
		self.scavT = self.scavT - 1 -- 3345
		if self.scavT <= 0 then -- 3345
			self.scavChase = false -- 3347
			self.scavState = "patrol" -- 3348
			self:flashSet("他失去了目标", 1) -- 3349
		end -- 3349
		return -- 3351
	end -- 3351
	local dir = p.x > self.scavX and 1 or -1 -- 3354
	self.scavX = self.scavX + dir * 96 / 60 -- 3355
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3355
		self:caught() -- 3357
		return -- 3358
	end -- 3358
end -- 3308
function Play.prototype.insideBurrow(self) -- 3362
	local p = self.player -- 3363
	local roof = FOREST_BURROW -- 3364
	local x = p.x - self.ox -- 3365
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3366
end -- 3362
function Play.prototype.stepDog(self, dt) -- 3372
	local ____temp_101 -- 3373
	if self.room.story == nil then -- 3373
		____temp_101 = nil -- 3373
	else -- 3373
		____temp_101 = self.room.story.dog -- 3373
	end -- 3373
	local dog = ____temp_101 -- 3373
	if dog == nil then -- 3373
		return -- 3375
	end -- 3375
	local p = self.player -- 3377
	local ox = self.ox -- 3378
	local dist = math.abs(p.x - self.dogX) -- 3379
	local inBurrowCover = self:insideBurrow() -- 3380
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3381
	local sheltered = inBurrowCover or inBrushCover -- 3385
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3386
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3387
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3388
	if self.dogState == "patrol" then -- 3388
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3390
		if self.dogX < dog.x0 then -- 3390
			self.dogX = dog.x0 -- 3392
			self.dogDir = 1 -- 3393
		elseif self.dogX > dog.x1 then -- 3393
			self.dogX = dog.x1 -- 3395
			self.dogDir = -1 -- 3396
		end -- 3396
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3398
		local twigOffsets = {235, 455, 865, 1115} -- 3399
		local nearTwig = false -- 3400
		local ti = 0 -- 3401
		do -- 3401
			ti = 0 -- 3402
			while ti < #twigOffsets do -- 3402
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3402
					nearTwig = true -- 3404
					break -- 3405
				end -- 3405
				ti = ti + 1 -- 3402
			end -- 3402
		end -- 3402
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3408
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3408
			self.dogState = "ear" -- 3410
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3411
			self.dogTargetX = p.x -- 3412
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3413
		end -- 3413
		return -- 3415
	end -- 3415
	if self.dogState == "ear" then -- 3415
		if sheltered then -- 3415
			self.dogState = "sniff" -- 3419
			self.dogT = 45 -- 3420
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3421
			return -- 3422
		end -- 3422
		self.dogT = self.dogT - 1 -- 3424
		if self.dogT <= 0 then -- 3424
			self.dogState = "chase" -- 3426
			self.dogTargetX = p.x -- 3427
			self:flashSet("狗追来了", 1.4) -- 3428
		end -- 3428
		return -- 3430
	end -- 3430
	if self.dogState == "chase" then -- 3430
		local dir = p.x > self.dogX and 1 or -1 -- 3433
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3434
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3434
			self:caught() -- 3436
			self.dogState = "sniff" -- 3437
			self.dogT = 60 -- 3438
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3438
			self.dogState = "sniff" -- 3440
			self.dogT = 60 -- 3441
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3442
		end -- 3442
		return -- 3444
	end -- 3444
	if self.dogState == "sniff" then -- 3444
		self.dogT = self.dogT - 1 -- 3447
		if self.dogT <= 0 then -- 3447
			self.dogState = "back" -- 3449
		end -- 3449
		return -- 3451
	end -- 3451
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3454
	self.dogX = self.dogX + dir * dog.speed * dt -- 3455
	if math.abs(self.dogX - dog.x0) < 2 then -- 3455
		self.dogX = dog.x0 -- 3457
		self.dogState = "patrol" -- 3458
	end -- 3458
end -- 3372
function Play.prototype.stepForestRoute(self) -- 3463
	local p = self.player -- 3464
	local ox = self.ox -- 3465
	if self.forestPath == "" then -- 3465
		if self:insideBurrow() then -- 3465
			self.forestPath = "burrow" -- 3468
			self.run.story.segments.forest_burrow = true -- 3469
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3470
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3471
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3471
			self.forestPath = "ditch" -- 3473
			self.run.story.segments.forest_ditch = true -- 3474
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3475
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3476
		end -- 3476
	end -- 3476
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3476
		self.waterSeen = true -- 3480
		self.run.story.segments.water_lantern = true -- 3481
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3482
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3483
	end -- 3483
end -- 3463
function Play.prototype.caught(self) -- 3487
	self.caughtT = 1 -- 3488
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3489
end -- 3487
function Play.prototype.recoverFromCaught(self) -- 3493
	local p = self.player -- 3494
	p.x = self.ox + 140 -- 3495
	p.y = 0 -- 3496
	p.vy = 0 -- 3497
	p.vx = 0 -- 3498
	p.onGround = true -- 3499
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3499
		self.scavX = self.room.scavenger.x0 -- 3501
		self.scavState = "patrol" -- 3502
		self.scavSee = 0 -- 3503
		self.scavChase = false -- 3504
		self.scavT = 0 -- 3505
	end -- 3505
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3505
		self.dogX = self.room.story.dog.x0 -- 3508
		self.dogState = "patrol" -- 3509
		self.dogT = 0 -- 3510
	end -- 3510
	self.cam.x = p.x -- 3512
	self.cam.y = p.y + CAM_LOOK_UP -- 3513
	self:flashSet("回到安全点", 1.2) -- 3514
end -- 3493
function Play.prototype.updateGate(self) -- 3518
	if self.room.key ~= "checkpoint" then -- 3518
		self.gateOpen = false -- 3520
		return -- 3521
	end -- 3521
	local function inZone(x) -- 3523
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3523
	end -- 3523
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3524
end -- 3518
function Play.prototype.addItem(self, kind) -- 3530
	local inv = self.run.inventory -- 3531
	if kind == "shield" then -- 3531
		if inv.shield >= TOOL_CAP then -- 3531
			return false -- 3534
		end -- 3534
		inv.shield = inv.shield + 1 -- 3536
		return true -- 3537
	end -- 3537
	if kind == "wedge" then -- 3537
		if inv.wedge >= CONSUMABLE_CAP then -- 3537
			return false -- 3541
		end -- 3541
		inv.wedge = inv.wedge + 1 -- 3543
		return true -- 3544
	end -- 3544
	if kind == "ammo" then -- 3544
		if inv.ammo >= CONSUMABLE_CAP then -- 3544
			return false -- 3548
		end -- 3548
		inv.ammo = inv.ammo + 1 -- 3550
		return true -- 3551
	end -- 3551
	if kind == "scrap" then -- 3551
		inv.scrap = inv.scrap + 1 -- 3555
		return true -- 3556
	end -- 3556
	if kind == "wood" then -- 3556
		inv.wood = inv.wood + 1 -- 3559
		return true -- 3560
	end -- 3560
	if kind == "bell" then -- 3560
		inv.bell = inv.bell + 1 -- 3563
		return true -- 3564
	end -- 3564
	if kind == "pass" then -- 3564
		inv.pass = inv.pass + 1 -- 3567
		return true -- 3568
	end -- 3568
	if kind == "quickbelt" then -- 3568
		inv.quickbelt = inv.quickbelt + 1 -- 3571
		return true -- 3572
	end -- 3572
	return false -- 3574
end -- 3530
function Play.prototype.findBox(self, id) -- 3577
	local i = 0 -- 3578
	do -- 3578
		i = 0 -- 3579
		while i < #self.boxes do -- 3579
			if self.boxes[i + 1].id == id then -- 3579
				return self.boxes[i + 1] -- 3581
			end -- 3581
			i = i + 1 -- 3579
		end -- 3579
	end -- 3579
	return nil -- 3584
end -- 3577
function Play.prototype.findWedgeTarget(self) -- 3588
	local best = nil -- 3589
	local bestD = 0 -- 3590
	local i = 0 -- 3591
	do -- 3591
		i = 0 -- 3592
		while i < #self.boxes do -- 3592
			do -- 3592
				local b = self.boxes[i + 1] -- 3593
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3593
					goto __continue548 -- 3595
				end -- 3595
				if not self:nearBox(b, 26) then -- 3595
					goto __continue548 -- 3598
				end -- 3598
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3600
				if best == nil or d < bestD then -- 3600
					best = b -- 3602
					bestD = d -- 3603
				end -- 3603
			end -- 3603
			::__continue548:: -- 3603
			i = i + 1 -- 3592
		end -- 3592
	end -- 3592
	return best -- 3606
end -- 3588
function Play.prototype.stepCraft(self, input) -- 3614
	local inv = self.run.inventory -- 3615
	local required = math.max( -- 3616
		6, -- 3616
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3616
	) -- 3616
	if self.craftT > 0 then -- 3616
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3616
			self.craftT = 0 -- 3620
			self:flashSet("制作中断", 0.8) -- 3621
			return true -- 3622
		end -- 3622
		self.craftT = self.craftT + 1 -- 3624
		if self.craftT >= required then -- 3624
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3624
				inv.scrap = inv.scrap - 1 -- 3627
				inv.wedge = inv.wedge + 1 -- 3628
				self:flashSet("制得木楔", 1.2) -- 3629
				self:log("制木楔") -- 3630
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3631
			end -- 3631
			self.craftT = 0 -- 3633
		end -- 3633
		return true -- 3635
	end -- 3635
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3635
		self.craftT = 1 -- 3638
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3639
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3640
		return true -- 3641
	end -- 3641
	return false -- 3643
end -- 3614
function Play.prototype.nearBox(self, b, reach) -- 3646
	local p = self.player -- 3647
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3648
end -- 3646
function Play.prototype.nearbyCampaignMechanism(self) -- 3654
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3654
		return nil -- 3655
	end -- 3655
	local p = self.player -- 3656
	local best = nil -- 3657
	local bestD = 1000000000 -- 3658
	local i = 0 -- 3659
	do -- 3659
		i = 0 -- 3660
		while i < #self.boxes do -- 3660
			do -- 3660
				local b = self.boxes[i + 1] -- 3661
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3661
					goto __continue562 -- 3663
				end -- 3663
				if not self:nearBox(b, b.interact.reach or 27) then -- 3663
					goto __continue562 -- 3666
				end -- 3666
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3668
				if d < bestD then -- 3668
					bestD = d -- 3670
					best = b -- 3671
				end -- 3671
			end -- 3671
			::__continue562:: -- 3671
			i = i + 1 -- 3660
		end -- 3660
	end -- 3660
	return best -- 3674
end -- 3654
function Play.prototype.stepCampaign(self, dt, input) -- 3678
	local wr = self.room -- 3679
	local p = self.player -- 3680
	if self.reloadT > 0 then -- 3680
		self.reloadT = self.reloadT - 1 -- 3682
	end -- 3682
	if self.bracedShield ~= nil then -- 3682
		self.bracedShield.x = p.x + p.facing * 26 -- 3686
		self.bracedShield.y = p.y -- 3687
		local shBox = __TS__ArrayFind( -- 3688
			self.boxes, -- 3688
			function(____, b) return b.id == "braced_shield" end -- 3688
		) -- 3688
		if shBox ~= nil then -- 3688
			shBox.x0 = self.bracedShield.x - 15 -- 3690
			shBox.x1 = self.bracedShield.x + 15 -- 3691
			shBox.y0 = self.bracedShield.y -- 3692
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3693
		end -- 3693
	end -- 3693
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3693
		self.run.route = "drygoods" -- 3699
		local ____self_run_104 = self.run -- 3700
		local ____opt_102 = self.run.props.s2_board -- 3700
		____self_run_104.joined = (____opt_102 and ____opt_102.broken) == true -- 3700
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3701
		self:log("转布行线") -- 3702
	end -- 3702
	if wr.key == "escort3" then -- 3702
		if input.interact.pressed and self:inCraftBenchReach() then -- 3702
			self:openCraftBench() -- 3708
			return -- 3709
		end -- 3709
		local ____temp_107 = self.storyRoute == "soldier" -- 3711
		if ____temp_107 then -- 3711
			local ____opt_105 = self.run.story.talents -- 3711
			____temp_107 = (____opt_105 and ____opt_105.deferred) == true -- 3711
		end -- 3711
		if ____temp_107 and p.x >= wr.minX + 940 then -- 3711
			self:triggerDeferredEscort3Draft() -- 3712
		end -- 3712
	end -- 3712
	local i = 0 -- 3716
	do -- 3716
		i = 0 -- 3717
		while i < #self.pickups do -- 3717
			do -- 3717
				local pk = self.pickups[i + 1] -- 3718
				if self.run.taken[pk.id] == true then -- 3718
					goto __continue576 -- 3720
				end -- 3720
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3722
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3723
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3723
					if not self:addItem(pk.kind) then -- 3723
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3727
						self:log("满包拒绝 " .. pk.kind) -- 3728
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3729
						goto __continue576 -- 3730
					end -- 3730
					self.run.taken[pk.id] = true -- 3732
					self:flashSet("拾取 " .. pk.label, 1) -- 3733
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3734
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3735
				end -- 3735
			end -- 3735
			::__continue576:: -- 3735
			i = i + 1 -- 3717
		end -- 3717
	end -- 3717
	self.calmConsumed = false -- 3739
	local ____temp_113 = self.partner.alive and self.run.joined -- 3740
	if ____temp_113 then -- 3740
		local ____opt_108 = self.room.campaign -- 3740
		local ____temp_112 = (____opt_108 and ____opt_108.chapter) == "S" -- 3741
		if not ____temp_112 then -- 3741
			local ____opt_110 = self.room.campaign -- 3741
			____temp_112 = (____opt_110 and ____opt_110.chapter) == "C" -- 3741
		end -- 3741
		____temp_113 = ____temp_112 -- 3740
	end -- 3740
	if ____temp_113 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3740
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3743
		local hadK1 = self.escort.knock1 -- 3744
		local hadK2 = self.escort.knock2 -- 3745
		self.calmConsumed = self.escort:update( -- 3746
			input, -- 3746
			p.x, -- 3746
			p.facing, -- 3746
			self.partner.x, -- 3746
			dist -- 3746
		) -- 3746
		if not hadK1 and self.escort.knock1 then -- 3746
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3748
		end -- 3748
		if not hadK2 and self.escort.knock2 then -- 3748
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3751
		end -- 3751
		self.partner.crouch = self.escort.crouchPose -- 3753
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3754
	end -- 3754
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3754
		self:campaignInteract() -- 3757
	end -- 3757
	self:stepCampaignCart(dt, input) -- 3759
	self:stepCampaignGoal() -- 3760
	self:campaignCheckpoint() -- 3761
end -- 3678
function Play.prototype.campaignCheckpoint(self) -- 3765
	local i = 0 -- 3766
	do -- 3766
		i = 0 -- 3767
		while i < #self.room.marks do -- 3767
			do -- 3767
				local m = self.room.marks[i + 1] -- 3768
				if m.kind ~= 0 then -- 3768
					goto __continue586 -- 3770
				end -- 3770
				local dx = self.player.x - m.x -- 3772
				local dy = self.player.y - m.y -- 3773
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3773
					self.checkpoint = m.x -- 3775
					self:captureCheckpoint(m.x) -- 3776
					self:flashSet("检查点", 1) -- 3777
				end -- 3777
			end -- 3777
			::__continue586:: -- 3777
			i = i + 1 -- 3767
		end -- 3767
	end -- 3767
end -- 3765
function Play.prototype.campaignInteract(self) -- 3783
	local b = self:nearbyCampaignMechanism() -- 3784
	if b ~= nil then -- 3784
		self:useInteract(b) -- 3786
		return -- 3787
	end -- 3787
	local inv = self.run.inventory -- 3789
	if inv.wedge > 0 then -- 3789
		local w = self:findWedgeTarget() -- 3791
		if w ~= nil then -- 3791
			local ____opt_114 = w.breakable -- 3791
			local extraHp = (____opt_114 and ____opt_114.wedgeHp or 1) + self:talentRank("salvage") -- 3793
			if w.breakable ~= nil then -- 3793
				local ____w_breakable_116, ____hp_117 = w.breakable, "hp" -- 3793
				____w_breakable_116[____hp_117] = ____w_breakable_116[____hp_117] + extraHp -- 3795
			end -- 3795
			inv.wedge = inv.wedge - 1 -- 3797
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3798
			self:flashSet( -- 3800
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3800
				1.2 -- 3800
			) -- 3800
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3801
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3802
			return -- 3803
		end -- 3803
		if self:isEscortRoom() then -- 3803
			local p = self.player -- 3806
			local wx = math.max( -- 3807
				self.room.minX + 64, -- 3807
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3807
			) -- 3807
			local hp = 1 + self:talentRank("salvage") -- 3808
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3809
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3810
			local ____self_boxes_118 = self.boxes -- 3810
			____self_boxes_118[#____self_boxes_118 + 1] = { -- 3811
				x0 = wx - 12, -- 3812
				x1 = wx + 12, -- 3813
				y0 = p.y, -- 3814
				y1 = p.y + 48, -- 3815
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3816
				label = "立起的木楔掩体", -- 3817
				id = wid, -- 3818
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3819
			} -- 3819
			inv.wedge = inv.wedge - 1 -- 3821
			self:flashSet( -- 3822
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3822
				1.2 -- 3822
			) -- 3822
			self:log("立木楔掩体") -- 3823
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3824
			return -- 3825
		end -- 3825
	end -- 3825
	if inv.ammo > 0 and self.reloadT > 0 then -- 3825
		self.reloadT = 0 -- 3830
		self:closeReloadPuzzle() -- 3831
		inv.ammo = inv.ammo - 1 -- 3832
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3833
		self:log("用备用弹包") -- 3834
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3835
		return -- 3836
	end -- 3836
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3838
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3838
		local p = self.player -- 3842
		local shHp = 1 + self:talentRank("salvage") -- 3843
		self.bracedShield = { -- 3844
			x = p.x + p.facing * 26, -- 3844
			y = p.y, -- 3844
			w = 30, -- 3844
			h = 64, -- 3844
			hp = shHp -- 3844
		} -- 3844
		local ____self_boxes_119 = self.boxes -- 3844
		____self_boxes_119[#____self_boxes_119 + 1] = { -- 3845
			x0 = self.bracedShield.x - 15, -- 3846
			x1 = self.bracedShield.x + 15, -- 3846
			y0 = p.y, -- 3847
			y1 = p.y + 64, -- 3847
			depth = {min = -46, max = 46}, -- 3847
			label = "架起的残盾", -- 3847
			id = "braced_shield", -- 3847
			soft = true -- 3848
		} -- 3848
		inv.shield = inv.shield - 1 -- 3850
		self:flashSet( -- 3851
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3851
			1.2 -- 3851
		) -- 3851
		self:log("架残盾") -- 3852
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3853
		return -- 3854
	end -- 3854
	if inv.pass > 0 and self.run.joined == false then -- 3854
		inv.pass = inv.pass - 1 -- 3857
		self.run.joined = true -- 3858
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3859
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3860
		return -- 3861
	end -- 3861
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3863
end -- 3783
function Play.prototype.useInteract(self, b) -- 3866
	local kind = b.interact == nil and "" or b.interact.kind -- 3867
	local wr = self.room -- 3868
	if kind == "open_board" then -- 3868
		b.broken = true -- 3870
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3871
		for ____, cover in ipairs(self.boxes) do -- 3872
			if cover.id == "s2_board_cover" then -- 3872
				cover.broken = false -- 3874
				cover.hidden = false -- 3875
			end -- 3875
		end -- 3875
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3878
		self.run.joined = true -- 3879
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3880
		self:log("放下窗板") -- 3881
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3882
		return -- 3883
	end -- 3883
	if kind == "lower_curtain" then -- 3883
		for ____, curtain in ipairs(self.boxes) do -- 3886
			if curtain.id == "c2_curtain" then -- 3886
				curtain.broken = false -- 3888
				curtain.hidden = false -- 3889
			end -- 3889
		end -- 3889
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3892
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3893
		self:log("放下木帘") -- 3894
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3895
		return -- 3896
	end -- 3896
	if kind == "raise_latch" then -- 3896
		if wr.key == "c2-granary" and not self.cartDocked then -- 3896
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3900
			return -- 3901
		end -- 3901
		b.broken = true -- 3903
		self.objectiveDone = true -- 3904
		if wr.key == "c1-yard" then -- 3904
			self.run.c1Latch = true -- 3907
			self.run.joined = true -- 3908
			for ____, door in ipairs(self.boxes) do -- 3909
				if door.id == "c1_door" then -- 3909
					door.broken = true -- 3911
				end -- 3911
			end -- 3911
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3914
		else -- 3914
			self.run.c2Latch = true -- 3916
			self.run.joined = true -- 3917
		end -- 3917
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3919
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3920
		self:log("抬闩") -- 3921
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3922
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3923
	end -- 3923
end -- 3866
function Play.prototype.stepCampaignCart(self, dt, input) -- 3928
	local wr = self.room -- 3929
	local c = wr.cart -- 3930
	if c.bodyW <= 0 then -- 3930
		return -- 3932
	end -- 3932
	local p = self.player -- 3934
	local handleX = self.cartAxle + c.handleOffset -- 3935
	if not self.gripping then -- 3935
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3935
			self.gripping = true -- 3939
			self:flashSet("握住车柄 · 往右推车", 1) -- 3940
		end -- 3940
		return -- 3942
	end -- 3942
	if input.interact.pressed then -- 3942
		self.gripping = false -- 3945
		self:flashSet("松手", 0.5) -- 3946
		return -- 3947
	end -- 3947
	if not self.cartDocked then -- 3947
		if input.moveX ~= 0 and not self:stuckCart() then -- 3947
			self.cartAxle = math.max( -- 3951
				c.startX, -- 3951
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3951
			) -- 3951
		end -- 3951
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3951
			self.cartExposed = true -- 3956
			local gun = nil -- 3957
			local gi = 0 -- 3958
			do -- 3958
				gi = 0 -- 3959
				while gi < #self.enemies do -- 3959
					local e = self.enemies[gi + 1] -- 3960
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3960
						gun = e -- 3962
						break -- 3963
					end -- 3963
					gi = gi + 1 -- 3959
				end -- 3959
			end -- 3959
			if gun ~= nil then -- 3959
				self:campaignEnemyFire(gun) -- 3967
			end -- 3967
		end -- 3967
		p.x = self.cartAxle + c.handleOffset -- 3970
		p.y = c.baseY -- 3971
		p.depth = c.depth or 0 -- 3972
		p.vx = 0 -- 3973
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3973
			self.cartAxle = c.endX -- 3975
			self.cartDocked = true -- 3976
			self.gripping = false -- 3977
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3978
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3979
			self:flashSet("车轮入窝", 1.2) -- 3980
			self:log("车轮入窝") -- 3981
		end -- 3981
	end -- 3981
end -- 3928
function Play.prototype.stuckCart(self) -- 3987
	local i = 0 -- 3988
	do -- 3988
		i = 0 -- 3989
		while i < #self.boxes do -- 3989
			do -- 3989
				local b = self.boxes[i + 1] -- 3990
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3990
					goto __continue629 -- 3992
				end -- 3992
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3994
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3994
					return true -- 3996
				end -- 3996
			end -- 3996
			::__continue629:: -- 3996
			i = i + 1 -- 3989
		end -- 3989
	end -- 3989
	return false -- 3999
end -- 3987
function Play.prototype.stepCampaignGoal(self) -- 4003
	local wr = self.room -- 4004
	local c = wr.campaign -- 4005
	if c == nil then -- 4005
		return -- 4007
	end -- 4007
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4007
		self.objectiveDone = true -- 4010
	end -- 4010
	if c.goal == "reach_exit" then -- 4010
		self.objectiveDone = true -- 4013
	end -- 4013
	if not self.objectiveDone then -- 4013
		return -- 4016
	end -- 4016
	local p = self.player -- 4018
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4019
	if p.x < c.exitX or not partnerOk then -- 4019
		return -- 4021
	end -- 4021
	if self.run.story.segments[wr.key] ~= true then -- 4021
		self.run.story.segments[wr.key] = true -- 4025
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4026
	end -- 4026
	if wr.key == "escort5" then -- 4026
		self.escortDone = true -- 4030
		self.run.story.escortDone = true -- 4031
	end -- 4031
	if c.next ~= nil and c.next ~= "" then -- 4031
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4034
		self:flashSet("过关 · " .. c.next, 1.2) -- 4035
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4035
		self:requestRoom("gate", "军粮棚出口") -- 4038
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4039
	elseif not self.run.finished then -- 4039
		self.run.finished = true -- 4041
		self:flashSet( -- 4042
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4042
			2 -- 4042
		) -- 4042
		self:log("军粮棚清完 · 回城门") -- 4043
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4044
	end -- 4044
end -- 4003
function Play.prototype.stepCampaignPartner(self, dt) -- 4049
	local a = self.partner -- 4050
	local wr = self.room -- 4051
	local cp = wr.companion -- 4052
	if not a.alive then -- 4052
		return -- 4054
	end -- 4054
	local p = self.player -- 4056
	if self.craftBench.active then -- 4056
		a.vx = 0 -- 4059
		return -- 4060
	end -- 4060
	local wait = false -- 4062
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4063
	local targetDepth = p.depth -- 4064
	if self.run.joined == false then -- 4064
		wait = true -- 4066
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4067
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4068
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4068
		wait = true -- 4070
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4071
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4072
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4072
		wait = true -- 4074
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4075
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4076
	end -- 4076
	local bypass = cp and cp.groundBypass -- 4078
	if bypass ~= nil then -- 4078
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4078
			targetX = math.min( -- 4082
				targetX, -- 4082
				math.max(a.x, p.x - 52) -- 4082
			) -- 4082
		end -- 4082
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4084
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4087
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4088
		local lastDepth = a.depth -- 4089
		local lastX = a.x -- 4090
		a.h = CHILD_H -- 4091
		a.crouch = false -- 4092
		self:slideDepth( -- 4093
			a, -- 4093
			math.max( -- 4093
				-depthStep, -- 4093
				math.min(depthStep, walkDepth - lastDepth) -- 4093
			) -- 4093
		) -- 4093
		local dx = targetX - a.x -- 4094
		if math.abs(dx) > (wait and 18 or 74) then -- 4094
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4096
			a.facing = dx > 0 and 1 or -1 -- 4097
			self:slideX( -- 4098
				a, -- 4098
				a.facing * math.min( -- 4098
					math.abs(dx), -- 4098
					speed * dt -- 4098
				) -- 4098
			) -- 4098
		end -- 4098
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4100
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4101
		self:fallY(a, dt) -- 4102
		return -- 4103
	end -- 4103
	if self.partnerStuck > 0.3 then -- 4103
		a.x = a.x + a.facing * 44 -- 4107
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4108
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4109
		self.partnerLaneHold = 1.1 -- 4110
		self.partnerStuck = 0 -- 4111
	end -- 4111
	if self.partnerLaneHold > 0 then -- 4111
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4114
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4115
	end -- 4115
	local dx = targetX - a.x -- 4117
	local stopTol = wait and 18 or 74 -- 4118
	if math.abs(dx) > stopTol then -- 4118
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4120
		local before = a.x -- 4121
		a.vx = dx > 0 and speed or -speed -- 4122
		a.facing = dx > 0 and 1 or -1 -- 4123
		self:slideX(a, a.vx * dt) -- 4124
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4124
			a.vy = CHILD_JUMP -- 4127
			a.onGround = false -- 4128
		end -- 4128
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4130
	else -- 4130
		a.vx = 0 -- 4132
		self.partnerStuck = 0 -- 4133
	end -- 4133
	local dz = targetDepth - a.depth -- 4135
	if math.abs(dz) > 6 then -- 4135
		local step = math.max( -- 4137
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4137
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4137
		) -- 4137
		a.depth = a.depth + step -- 4138
	end -- 4138
	a.depthSpeed = 0 -- 4140
	a.h = CHILD_H -- 4141
	a.crouch = false -- 4142
	self:fallY(a, dt) -- 4143
end -- 4049
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4147
	local p = self.player -- 4148
	local i = 0 -- 4149
	do -- 4149
		i = 0 -- 4150
		while i < #self.enemies and not self.escortFailed do -- 4150
			do -- 4150
				local e = self.enemies[i + 1] -- 4151
				if e.kind == "target" then -- 4151
					if not e.alive then -- 4151
						if e.hitT > 0 then -- 4151
							e.hitT = e.hitT - dt -- 4156
						end -- 4156
						if e.hitT <= 0 then -- 4156
							e.alive = true -- 4159
							e.hitT = 0 -- 4160
						end -- 4160
					end -- 4160
					goto __continue660 -- 4163
				end -- 4163
				if not e.alive then -- 4163
					goto __continue660 -- 4166
				end -- 4166
				if e.kind == "breaker" then -- 4166
					self:stepBreaker(e, dt) -- 4169
					goto __continue660 -- 4170
				end -- 4170
				if e.kind == "shield" then -- 4170
					self:stepShield(e, dt, input) -- 4173
					goto __continue660 -- 4174
				end -- 4174
				local dx = e.x - p.x -- 4177
				if not e.awake then -- 4177
					if math.abs(dx) > 520 then -- 4177
						goto __continue660 -- 4180
					end -- 4180
					e.awake = true -- 4182
					e.fireCd = 48 -- 4183
					goto __continue660 -- 4184
				end -- 4184
				if math.abs(dx) > ENEMY_RANGE then -- 4184
					goto __continue660 -- 4187
				end -- 4187
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4187
					goto __continue660 -- 4192
				end -- 4192
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4192
					goto __continue660 -- 4195
				end -- 4195
				if self:blockedShot(e, p) then -- 4195
					if e.warnT > 0 then -- 4195
						e.warnT = 0 -- 4201
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4202
					end -- 4202
					goto __continue660 -- 4204
				end -- 4204
				if e.warnT > 0 then -- 4204
					e.warnT = e.warnT - 1 -- 4207
					if e.warnT <= 0 then -- 4207
						self:campaignEnemyFire(e) -- 4209
					end -- 4209
				elseif e.fireCd > 0 then -- 4209
					e.fireCd = e.fireCd - 1 -- 4212
					if e.fireCd <= 0 then -- 4212
						e.warnT = WARN_TICKS -- 4214
					end -- 4214
				else -- 4214
					e.fireCd = 40 -- 4217
				end -- 4217
			end -- 4217
			::__continue660:: -- 4217
			i = i + 1 -- 4150
		end -- 4150
	end -- 4150
end -- 4147
function Play.prototype.blockedShot(self, e, p) -- 4223
	local eDepth = e.depth or 0 -- 4224
	local ex = e.x -- 4225
	local ey = e.y + e.h * 0.62 -- 4227
	local px = p.x -- 4228
	local py = p.y + p.h * 0.55 -- 4229
	local dx = px - ex -- 4230
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4231
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4232
	if len < 0.01 then -- 4232
		return false -- 4234
	end -- 4234
	local ray = { -- 4238
		x = ex, -- 4239
		y = ey, -- 4239
		dx = dx / len, -- 4240
		dy = (py - ey) / len, -- 4240
		depth = eDepth, -- 4241
		dDepth = (p.depth - eDepth) / len -- 4241
	} -- 4241
	local best = -1 -- 4243
	local j = 0 -- 4244
	do -- 4244
		j = 0 -- 4245
		while j < #self.boxes do -- 4245
			do -- 4245
				local b = self.boxes[j + 1] -- 4246
				if b.broken == true or b.passable == true or b.hidden == true then -- 4246
					goto __continue683 -- 4248
				end -- 4248
				if b.id == "braced_shield" then -- 4248
					goto __continue683 -- 4253
				end -- 4253
				local t = hitBox(ray, b) -- 4255
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4255
					best = t -- 4259
				end -- 4259
			end -- 4259
			::__continue683:: -- 4259
			j = j + 1 -- 4245
		end -- 4245
	end -- 4245
	return best >= 0 -- 4262
end -- 4223
function Play.prototype.campaignEnemyFire(self, e) -- 4265
	local p = self.player -- 4266
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4267
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4267
		local ____self_bracedShield_124, ____hp_125 = self.bracedShield, "hp" -- 4267
		____self_bracedShield_124[____hp_125] = ____self_bracedShield_124[____hp_125] - 1 -- 4269
		if self.bracedShield.hp <= 0 then -- 4269
			self.boxes = __TS__ArrayFilter( -- 4271
				self.boxes, -- 4271
				function(____, b) return b.id ~= "braced_shield" end -- 4271
			) -- 4271
			self.bracedShield = nil -- 4272
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4273
		else -- 4273
			self:flashSet( -- 4275
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4275
				1 -- 4275
			) -- 4275
		end -- 4275
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4277
		return -- 4278
	end -- 4278
	if self:blockedShot(e, p) then -- 4278
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4281
		return -- 4282
	end -- 4282
	local cover = self:blockedByCover(e, p) -- 4284
	if cover ~= nil and self.coverHug then -- 4284
		self.coveredFlash = 0.5 -- 4286
		self:flashSet("掩体挡下", 0.6) -- 4287
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4288
		return -- 4293
	end -- 4293
	if self.invulnT > 0 then -- 4293
		return -- 4296
	end -- 4296
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4298
	self.craftT = 0 -- 4299
	self.hp = self.hp - 1 -- 4300
	self:emit("actorHit", { -- 4301
		target = "player", -- 4301
		amount = 1, -- 4301
		hp = self.hp, -- 4301
		maxHp = self.maxHp, -- 4301
		enemyX = e.x -- 4301
	}) -- 4301
	self:flashSet( -- 4302
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4302
		0.8 -- 4302
	) -- 4302
	if self.hp <= 0 then -- 4302
		self:campaignFailed() -- 4304
	end -- 4304
end -- 4265
function Play.prototype.stepShield(self, e, dt, input) -- 4309
	local p = self.player -- 4310
	local dx = p.x - e.x -- 4311
	local adx = math.abs(dx) -- 4312
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4315
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4316
	if adx > 44 then -- 4316
		local before = e.x -- 4318
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4319
		local nextX = math.max( -- 4320
			self.room.minX + 16, -- 4320
			math.min(self.room.maxX - 16, e.x + stepX) -- 4320
		) -- 4320
		if not self:enemyBlockedAtX(e, nextX) then -- 4320
			e.x = nextX -- 4322
		end -- 4322
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4322
			e.depth = math.max( -- 4326
				-32, -- 4326
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4326
			) -- 4326
		end -- 4326
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4326
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4331
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4332
		if not rollDodges and self.invulnT <= 0 then -- 4332
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4334
			self.craftT = 0 -- 4335
			self.hp = self.hp - 1 -- 4336
			self:emit("actorHit", { -- 4337
				target = "player", -- 4337
				amount = 1, -- 4337
				hp = self.hp, -- 4337
				maxHp = self.maxHp, -- 4337
				enemyX = e.x -- 4337
			}) -- 4337
			self:flashSet( -- 4338
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4338
				0.8 -- 4338
			) -- 4338
			if self.hp <= 0 then -- 4338
				self:campaignFailed() -- 4340
				return -- 4341
			end -- 4341
		end -- 4341
		e.swingT = 70 -- 4344
	end -- 4344
	if (e.swingT or 0) > 0 then -- 4344
		e.swingT = (e.swingT or 0) - 1 -- 4347
	end -- 4347
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4347
		local dd = p.depth - (e.depth or 0) -- 4350
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4351
	end -- 4351
end -- 4309
function Play.prototype.stepBreaker(self, e, dt) -- 4356
	local p = self.player -- 4357
	if e.awake ~= true then -- 4357
		if math.abs(p.x - e.x) < 560 then -- 4357
			e.awake = true -- 4360
		else -- 4360
			return -- 4362
		end -- 4362
	end -- 4362
	local target = nil -- 4365
	local bestD = 1000000000 -- 4366
	local i = 0 -- 4367
	do -- 4367
		i = 0 -- 4368
		while i < #self.boxes do -- 4368
			do -- 4368
				local b = self.boxes[i + 1] -- 4369
				if b.breakable == nil or b.broken == true then -- 4369
					goto __continue710 -- 4371
				end -- 4371
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4373
				if d < bestD then -- 4373
					bestD = d -- 4375
					target = b -- 4376
				end -- 4376
			end -- 4376
			::__continue710:: -- 4376
			i = i + 1 -- 4368
		end -- 4368
	end -- 4368
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4379
	local dx = tx - e.x -- 4380
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4381
	if math.abs(dx) > reach then -- 4381
		local before = e.x -- 4383
		local nextX = math.max( -- 4384
			self.room.minX + 16, -- 4384
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4384
		) -- 4384
		if not self:enemyBlockedAtX(e, nextX) then -- 4384
			e.x = nextX -- 4386
		end -- 4386
		if math.abs(e.x - before) < 0.3 then -- 4386
			e.depth = math.max( -- 4389
				-32, -- 4389
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4389
			) -- 4389
		end -- 4389
	elseif (e.swingT or 0) <= 0 then -- 4389
		e.swingT = 64 -- 4392
		if target ~= nil then -- 4392
			self:damageProp(target, 2) -- 4394
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4394
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4397
			self.craftT = 0 -- 4398
			self.hp = self.hp - 1 -- 4399
			self:emit("actorHit", { -- 4400
				target = "player", -- 4400
				amount = 1, -- 4400
				hp = self.hp, -- 4400
				maxHp = self.maxHp, -- 4400
				enemyX = e.x -- 4400
			}) -- 4400
			self:flashSet("破障手近身", 0.8) -- 4401
			if self.hp <= 0 then -- 4401
				self:campaignFailed() -- 4403
				return -- 4404
			end -- 4404
		end -- 4404
	end -- 4404
	if (e.swingT or 0) > 0 then -- 4404
		e.swingT = (e.swingT or 0) - 1 -- 4409
	end -- 4409
end -- 4356
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4414
	local half = e.w * 0.5 -- 4415
	local d = e.depth or 0 -- 4416
	local i = 0 -- 4417
	do -- 4417
		i = 0 -- 4418
		while i < #self.boxes do -- 4418
			do -- 4418
				local b = self.boxes[i + 1] -- 4419
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4419
					goto __continue723 -- 4421
				end -- 4421
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4421
					goto __continue723 -- 4424
				end -- 4424
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4424
					return true -- 4427
				end -- 4427
			end -- 4427
			::__continue723:: -- 4427
			i = i + 1 -- 4418
		end -- 4418
	end -- 4418
	return false -- 4430
end -- 4414
function Play.prototype.campaignFailed(self) -- 4433
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4433
		if self.escortFailed then -- 4433
			return -- 4438
		end -- 4438
		if self.useEscortDeathSummary then -- 4438
			local story = self.run.story -- 4440
			local st = story.talents -- 4441
			local ranksCopy = { -- 4442
				vitality = st and st.ranks.vitality or 0, -- 4443
				guard = st and st.ranks.guard or 0, -- 4444
				stride = st and st.ranks.stride or 0, -- 4445
				focus = st and st.ranks.focus or 0, -- 4446
				push_force = st and st.ranks.push_force or 0, -- 4447
				echo_wide = st and st.ranks.echo_wide or 0, -- 4448
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4449
				salvage = st and st.ranks.salvage or 0 -- 4450
			} -- 4450
			local cleared = 0 -- 4452
			local segKeys = { -- 4453
				"escort1", -- 4453
				"escort2", -- 4453
				"escort3", -- 4453
				"escort4", -- 4453
				"escort5" -- 4453
			} -- 4453
			local si = 0 -- 4454
			do -- 4454
				si = 0 -- 4455
				while si < #segKeys do -- 4455
					if story.segments[segKeys[si + 1]] == true then -- 4455
						cleared = cleared + 1 -- 4457
					end -- 4457
					si = si + 1 -- 4455
				end -- 4455
			end -- 4455
			self.escortFailed = true -- 4460
			self.escortFailedTicks = 0 -- 4461
			self.talentModalActive = false -- 4462
			self.craftBench.active = false -- 4463
			self.reloadT = 0 -- 4464
			self:closeReloadPuzzle() -- 4465
			self.gripping = false -- 4466
			self.escortSummary = { -- 4467
				roomKey = self.room.key, -- 4468
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4469
				seed = st ~= nil and st.randomState or self.run.seed, -- 4470
				equippedWeapon = self.equippedWeapon, -- 4471
				segmentsCleared = cleared, -- 4472
				ranks = ranksCopy -- 4473
			} -- 4473
			self:resetEscortAttempt() -- 4475
			self:flashSet("折返山道 · 重整再赴", 2) -- 4476
			self:log("男主线折返 · 展示小结") -- 4477
			self:emit("campaignFailed", { -- 4478
				room = self.room.key, -- 4479
				hp = 0, -- 4479
				maxHp = self.maxHp, -- 4479
				reset = true, -- 4480
				to = "escort1", -- 4480
				route = self.storyRoute, -- 4480
				summary = true -- 4480
			}) -- 4480
			return -- 4482
		end -- 4482
		self:restartEscortRun() -- 4484
		return -- 4485
	end -- 4485
	local p = self.player -- 4487
	self.hp = self.maxHp -- 4488
	self.invulnT = INVULN_RESPAWN_TICKS -- 4489
	self.reloadT = 0 -- 4490
	self:closeReloadPuzzle() -- 4491
	self.gripping = false -- 4492
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4493
	self:log("被击倒") -- 4494
	p.x = self.room.minX + 90 -- 4495
	p.y = 0 -- 4496
	p.depth = 0 -- 4497
	p.vx = 0 -- 4498
	p.vy = 0 -- 4499
	p.onGround = true -- 4500
	p.rollT = 0 -- 4501
	self.partner.x = p.x - 50 -- 4502
	self.partner.y = 0 -- 4503
	self.partner.depth = 0 -- 4504
	self.cam.x = p.x -- 4505
	local i = 0 -- 4506
	do -- 4506
		i = 0 -- 4507
		while i < #self.enemies do -- 4507
			do -- 4507
				local e = self.enemies[i + 1] -- 4508
				if not e.alive then -- 4508
					goto __continue735 -- 4510
				end -- 4510
				e.x = e.homeX == nil and e.x or e.homeX -- 4512
				e.warnT = 0 -- 4513
				e.fireCd = 40 -- 4514
				e.swingT = 0 -- 4515
				e.awake = false -- 4516
			end -- 4516
			::__continue735:: -- 4516
			i = i + 1 -- 4507
		end -- 4507
	end -- 4507
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4518
end -- 4433
function Play.prototype.isEscortRoom(self) -- 4522
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4523
end -- 4522
function Play.prototype.confirmEscortRestart(self) -- 4527
	if not self.escortFailed then -- 4527
		return false -- 4529
	end -- 4529
	self:requestRoom("escort1", "男主线失败重开") -- 4531
	return true -- 4532
end -- 4527
function Play.prototype.restartEscortRun(self) -- 4536
	self:resetEscortAttempt() -- 4537
	self:requestRoom("escort1", "男主线失败重开") -- 4538
end -- 4536
function Play.prototype.resetEscortAttempt(self) -- 4546
	local story = self.run.story -- 4547
	local inv = self.run.inventory -- 4548
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4549
	local nextAttempt = prevAttempt + 1 -- 4550
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4551
	if vitBonus > 0 then -- 4551
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4553
		story.maxHp = self.maxHp -- 4554
	end -- 4554
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4556
	self.hp = self.maxHp -- 4557
	story.hp = self.maxHp -- 4558
	story.cp = nil -- 4559
	self.checkpointSnap = nil -- 4560
	story.carry = false -- 4561
	self.carryOn = false -- 4562
	story.craftedWeapon = "" -- 4563
	self.equippedWeapon = "standard_gun" -- 4564
	story.equippedWeapon = "standard_gun" -- 4565
	story.escortDone = false -- 4566
	self.escortDone = false -- 4567
	story.segments = {} -- 4568
	inv.wood = 0 -- 4569
	inv.bell = 0 -- 4570
	inv.scrap = 0 -- 4571
	inv.wedge = 0 -- 4572
	inv.ammo = 0 -- 4573
	inv.quickbelt = 0 -- 4574
	inv.shield = 0 -- 4575
	inv.pass = 0 -- 4576
	local taken = self.run.taken -- 4577
	local keys = __TS__ObjectKeys(taken) -- 4578
	local i = 0 -- 4579
	do -- 4579
		i = 0 -- 4580
		while i < #keys do -- 4580
			local k = keys[i + 1] -- 4581
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4581
				__TS__Delete(taken, k) -- 4583
			end -- 4583
			i = i + 1 -- 4580
		end -- 4580
	end -- 4580
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4586
	do -- 4586
		i = 0 -- 4587
		while i < #propKeys do -- 4587
			local pk = propKeys[i + 1] -- 4588
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4588
				__TS__Delete(self.run.props, pk) -- 4591
			end -- 4591
			i = i + 1 -- 4587
		end -- 4587
	end -- 4587
	self.bracedShield = nil -- 4594
	self.talentModalActive = false -- 4595
	self.run.joined = true -- 4596
	self.reloadT = 0 -- 4597
	self:closeReloadPuzzle() -- 4598
	self.gripping = false -- 4599
	self.sessionDirty = true -- 4600
	self:flashSet( -- 4601
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4601
		2 -- 4601
	) -- 4601
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4602
	if not self.useEscortDeathSummary then -- 4602
		self:emit("campaignFailed", { -- 4604
			room = self.room.key, -- 4605
			hp = 0, -- 4605
			maxHp = self.maxHp, -- 4605
			reset = true, -- 4606
			to = "escort1", -- 4606
			route = self.storyRoute, -- 4606
			attempt = nextAttempt -- 4606
		}) -- 4606
	end -- 4606
end -- 4546
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4612
	local i = 0 -- 4613
	do -- 4613
		i = 0 -- 4614
		while i < #self.enemies do -- 4614
			do -- 4614
				if i == skipIndex then -- 4614
					goto __continue752 -- 4616
				end -- 4616
				local e = self.enemies[i + 1] -- 4618
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4618
					goto __continue752 -- 4620
				end -- 4620
				e.awake = true -- 4622
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4623
				e.warnT = 0 -- 4624
			end -- 4624
			::__continue752:: -- 4624
			i = i + 1 -- 4614
		end -- 4614
	end -- 4614
end -- 4612
function Play.prototype.stepEnemies(self, dt, input) -- 4628
	local i = 0 -- 4629
	do -- 4629
		i = 0 -- 4630
		while i < #self.enemies do -- 4630
			local e = self.enemies[i + 1] -- 4631
			if e.hitT > 0 then -- 4631
				e.hitT = e.hitT - dt -- 4633
			end -- 4633
			i = i + 1 -- 4630
		end -- 4630
	end -- 4630
	if self.coveredFlash > 0 then -- 4630
		self.coveredFlash = self.coveredFlash - dt -- 4637
	end -- 4637
	if self.isCampaign then -- 4637
		self:stepCampaignEnemies(dt, input) -- 4640
		return -- 4641
	end -- 4641
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4641
		return -- 4645
	end -- 4645
	do -- 4645
		i = 0 -- 4647
		while i < #self.enemies do -- 4647
			do -- 4647
				local e = self.enemies[i + 1] -- 4648
				if not e.alive then -- 4648
					goto __continue763 -- 4650
				end -- 4650
				if e.warnT > 0 then -- 4650
					e.warnT = e.warnT - 1 -- 4653
					if e.warnT <= 0 then -- 4653
						self:enemyFire(e, input) -- 4655
					end -- 4655
					goto __continue763 -- 4657
				end -- 4657
				if e.fireCd > 0 then -- 4657
					e.fireCd = e.fireCd - 1 -- 4660
					if e.fireCd <= 0 then -- 4660
						e.warnT = WARN_TICKS -- 4662
					end -- 4662
				else -- 4662
					e.warnT = WARN_TICKS -- 4666
				end -- 4666
			end -- 4666
			::__continue763:: -- 4666
			i = i + 1 -- 4647
		end -- 4647
	end -- 4647
end -- 4628
function Play.prototype.enemyFire(self, e, input) -- 4672
	local p = self.player -- 4673
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4673
		self:flashSet("枪声响在远处", 0.4) -- 4675
		e.fireCd = FIRE_COOLDOWN -- 4676
		return -- 4677
	end -- 4677
	if self:blockedShot(e, p) then -- 4677
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4680
		e.fireCd = FIRE_COOLDOWN -- 4681
		return -- 4682
	end -- 4682
	local cover = self:blockedByCover(e, p) -- 4685
	local hugging = cover ~= nil -- 4686
	self.coverBlocking = hugging -- 4687
	local covered = hugging and input.cover.held -- 4688
	if covered then -- 4688
		self.coveredFlash = 0.5 -- 4690
		self:flashSet("掩体挡下", 0.5) -- 4691
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4692
		e.fireCd = FIRE_COOLDOWN -- 4697
		return -- 4698
	end -- 4698
	if self.invulnT > 0 then -- 4698
		e.fireCd = FIRE_COOLDOWN -- 4701
		return -- 4702
	end -- 4702
	self.invulnT = INVULN_HIT_TICKS -- 4704
	self.hp = self.hp - 1 -- 4705
	self:emit("actorHit", { -- 4706
		target = "player", -- 4706
		amount = 1, -- 4706
		hp = self.hp, -- 4706
		maxHp = self.maxHp, -- 4706
		enemyX = e.x -- 4706
	}) -- 4706
	self:flashSet( -- 4707
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4707
		0.7 -- 4707
	) -- 4707
	e.fireCd = FIRE_COOLDOWN -- 4708
	if self.hp <= 0 then -- 4708
		self:gateFailed() -- 4710
	end -- 4710
end -- 4672
function Play.prototype.blockedByCover(self, enemy, p) -- 4715
	local b = self:coverAt(p) -- 4716
	if b == nil then -- 4716
		return nil -- 4718
	end -- 4718
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4720
end -- 4715
function Play.prototype.gateFailed(self) -- 4724
	local ____temp_142 -- 4725
	if self.room.story == nil then -- 4725
		____temp_142 = nil -- 4725
	else -- 4725
		____temp_142 = self.room.story.gate -- 4725
	end -- 4725
	local g = ____temp_142 -- 4725
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4726
	self.hp = self.maxHp -- 4727
	self.gateTick = 0 -- 4728
	self.gateSpawned = 0 -- 4729
	self.enemies = {} -- 4730
	self.gateFailCount = self.gateFailCount + 1 -- 4731
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4733
	self.player.y = 0 -- 4734
	self.player.vy = 0 -- 4735
	self.player.depth = 0 -- 4736
	self.player.depthSpeed = 0 -- 4737
	self.player.onGround = true -- 4738
	self.player.crouch = false -- 4739
	self.player.h = SOLDIER_H -- 4740
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4741
	self.partner.y = 0 -- 4742
	self.partner.vy = 0 -- 4743
	self.partner.depth = 0 -- 4744
	self.partner.depthSpeed = 0 -- 4745
	self.partner.onGround = true -- 4746
	self.cam.x = self.player.x -- 4747
	self.phase = "gate-idle" -- 4748
	self.phaseTick = 0 -- 4749
	self.coverHug = false -- 4750
	self.coverBlocking = false -- 4751
	self.coverEntity = "" -- 4752
	self.gateNeedConfirm = true -- 4753
	self.gateRestartArmed = false -- 4754
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4755
end -- 4724
function Play.prototype.finishOutsideCart(self) -- 4759
	self.redCartMemoryT = 30 -- 4760
	if self.run.story ~= nil then -- 4760
		self.run.story.segments.outside_cart = true -- 4762
		self.run.story.segments.outside_memory = true -- 4763
	end -- 4763
	self.sessionDirty = true -- 4765
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4766
end -- 4759
function Play.prototype.stepInteract(self, dt, input) -- 4769
	local p = self.player -- 4770
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4771
	local calmUsed = self.calmConsumed -- 4772
	self.calmConsumed = false -- 4773
	local calming = self.escort.state == "calming" -- 4775
	self.focusCart = false -- 4776
	if self.room.key == "outside" then -- 4776
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4778
	end -- 4778
	if not calmUsed and not calming then -- 4778
		self:stepCart(dt, input) -- 4782
	end -- 4782
	if calmUsed then -- 4782
		self:flashSet("安抚 · 敲两下", 0.8) -- 4787
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4787
		if self.knockT > 0 then -- 4787
			self.knocks = self.knocks + 1 -- 4791
		else -- 4791
			self.knocks = 1 -- 4793
		end -- 4793
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4795
		self.knockT = 1.2 -- 4796
		if self.knocks >= 2 then -- 4796
			self:flashSet("敲两下", 0.8) -- 4798
			self.knocks = 0 -- 4799
		else -- 4799
			self:flashSet("敲一下", 0.5) -- 4801
		end -- 4801
	elseif self.knockT > 0 then -- 4801
		self.knockT = self.knockT - dt -- 4804
		if self.knockT <= 0 then -- 4804
			self.knocks = 0 -- 4806
		end -- 4806
	end -- 4806
	local i = 0 -- 4811
	do -- 4811
		i = 0 -- 4812
		while i < #self.room.marks do -- 4812
			do -- 4812
				local m = self.room.marks[i + 1] -- 4813
				if m.kind ~= 0 then -- 4813
					goto __continue793 -- 4815
				end -- 4815
				local subjects = {self.partner, self.player} -- 4817
				local k = 0 -- 4818
				do -- 4818
					k = 0 -- 4819
					while k < #subjects do -- 4819
						do -- 4819
							local s = subjects[k + 1] -- 4820
							if not s.alive then -- 4820
								goto __continue796 -- 4822
							end -- 4822
							local dx = s.x - m.x -- 4824
							local dy = s.y - m.y -- 4825
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4825
								self.checkpoint = m.x -- 4827
								self.checkpointCartAxle = self.cartAxle -- 4828
								if self.isCampaign then -- 4828
									self:captureCheckpoint(m.x) -- 4831
								end -- 4831
								if self.room.cart.bodyW > 0 then -- 4831
									if self.cartDocked then -- 4831
										self:flashSet("检查点 · 车已落窝", 1) -- 4835
									else -- 4835
										self:flashSet("检查点 · 车还没到位", 1) -- 4837
									end -- 4837
								else -- 4837
									self:flashSet("检查点", 1) -- 4840
								end -- 4840
							end -- 4840
						end -- 4840
						::__continue796:: -- 4840
						k = k + 1 -- 4819
					end -- 4819
				end -- 4819
			end -- 4819
			::__continue793:: -- 4819
			i = i + 1 -- 4812
		end -- 4812
	end -- 4812
	self:checkCarryGate() -- 4846
end -- 4769
function Play.prototype.bottleAimHeld(self, input) -- 4849
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4850
end -- 4849
function Play.prototype.cancelBottleAim(self, input) -- 4854
	self.aimHold = 0 -- 4855
	self.bottleAimX = -1 -- 4856
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4857
end -- 4854
function Play.prototype.bottleOnShelf(self) -- 4860
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4861
end -- 4860
function Play.prototype.canPickUpBottle(self) -- 4864
	local bottle = self.room.bottle -- 4865
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4865
		return false -- 4866
	end -- 4866
	local dx = self.player.x - bottle.x -- 4867
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4868
	return dx * dx + dy * dy < 56 * 56 -- 4869
end -- 4864
function Play.prototype.stepVillage(self, dt, input) -- 4873
	if self.room.key ~= "village" then -- 4873
		return -- 4875
	end -- 4875
	local p = self.player -- 4877
	local scav = self.room.scavenger -- 4878
	if input.interact.pressed and self:canPickUpBottle() then -- 4878
		self.hasBottle = true -- 4882
		self:flashSet("拾起瓶子", 0.8) -- 4883
	end -- 4883
	if self.hasBottle then -- 4883
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4888
		local rawAimHeld = self:bottleAimHeld(input) -- 4889
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4890
		if input.bottleCanceled then -- 4890
			self:cancelBottleAim(input) -- 4892
		elseif self.bottleAimCancelLatch then -- 4892
			self.bottleAimCancelLatch = rawAimHeld -- 4894
		elseif rawAimHeld then -- 4894
			self.aimHold = self.aimHold + dt -- 4896
			if self.aimHold > 1.2 then -- 4896
				self.aimHold = 1.2 -- 4898
			end -- 4898
			local cached = self:bottleEnd() -- 4901
			self.bottleAimX = cached.x -- 4902
			self.bottleAimY = cached.y -- 4903
			self.bottleAimDepth = cached.depth -- 4904
			self.bottleAimHitBasin = cached.hitBasin -- 4905
		else -- 4905
			if rawAimReleased then -- 4905
				if self.aimHold < 0.12 then -- 4905
					self:flashSet( -- 4909
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4909
						0.9 -- 4909
					) -- 4909
				else -- 4909
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4911
					self:throwBottle(____end) -- 4914
				end -- 4914
			end -- 4914
			self:cancelBottleAim() -- 4917
		end -- 4917
	else -- 4917
		self.aimHold = 0 -- 4920
		self.bottleAimX = -1 -- 4921
		self.bottleAimCancelLatch = false -- 4922
	end -- 4922
	local fly = self.bottleFly -- 4927
	if fly ~= nil then -- 4927
		fly.t = fly.t + dt -- 4929
		fly.x = fly.x0 + fly.vx * fly.t -- 4930
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4931
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4932
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4932
			self:landBottle(fly) -- 4934
		end -- 4934
	end -- 4934
	if self.bottleLandT > 0 then -- 4934
		self.bottleLandT = self.bottleLandT - dt -- 4938
	end -- 4938
	if scav ~= nil then -- 4938
		self:stepScav(dt, scav) -- 4942
	end -- 4942
	local line = self.room.passLine -- 4945
	if line ~= nil and not self.passed and p.x >= line then -- 4945
		self.passed = true -- 4947
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4948
	end -- 4948
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4951
	if underTable then -- 4951
		self.footHintT = self.footHintT - 1 -- 4953
		if self.footHintT <= 0 then -- 4953
			self.footHintT = 90 -- 4955
			local scavX = self.scavX -- 4956
			local near = math.abs(scavX - p.x) < 120 -- 4957
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4958
			local heard = self.scavState == "chase" or near and not walkingAway -- 4959
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4960
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4961
		end -- 4961
	else -- 4961
		self.footHintT = 0 -- 4964
	end -- 4964
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4964
		self.ditchHinted = true -- 4968
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 4969
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4970
	end -- 4970
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 4973
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4973
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4976
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4977
	end -- 4977
end -- 4873
function Play.prototype.bottleEnd(self) -- 4982
	if self.bottleMapper ~= nil then -- 4982
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 4984
		hit.x = math.max( -- 4985
			self.room.minX + 12, -- 4985
			math.min(self.room.maxX - 12, hit.x) -- 4985
		) -- 4985
		return hit -- 4986
	end -- 4986
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4988
	local clampedX = math.max( -- 4991
		self.room.minX + 12, -- 4991
		math.min(self.room.maxX - 12, aim.x) -- 4991
	) -- 4991
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4992
	return {x = clampedX, y = g, depth = 0} -- 4993
end -- 4982
function Play.prototype.throwBottle(self, ____end) -- 4997
	local tx = ____end.x -- 4998
	local ty = ____end.y -- 4999
	local p = self.player -- 5000
	local dir = tx >= p.x and 1 or -1 -- 5002
	p.facing = dir -- 5003
	local x0 = p.x + dir * 10 -- 5004
	local y0 = p.y + p.h * 0.7 -- 5005
	self.bottleTargetX = tx -- 5006
	self.bottleTargetY = ty -- 5007
	self.bottleSurfaceY = ty -- 5008
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5009
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5010
	self.bottleFly = { -- 5011
		x = x0, -- 5011
		y = y0, -- 5011
		x0 = x0, -- 5011
		y0 = y0, -- 5011
		vx = vx, -- 5011
		vy = vy, -- 5011
		t = 0, -- 5011
		startDepth = p.depth, -- 5011
		target = ____end -- 5011
	} -- 5011
	self.hasBottle = false -- 5012
	self:flashSet("投出", 0.4) -- 5013
	self:emit( -- 5014
		"bottleThrown", -- 5014
		{ -- 5014
			fromX = x0, -- 5015
			fromY = y0, -- 5016
			targetX = tx, -- 5017
			targetY = ty, -- 5018
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5019
		} -- 5019
	) -- 5019
end -- 4997
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5024
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5024
		return "soft" -- 5026
	end -- 5026
	local ____hitBasin_143 = hitBasin -- 5028
	if ____hitBasin_143 == nil then -- 5028
		____hitBasin_143 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5028
	end -- 5028
	if ____hitBasin_143 then -- 5028
		return "iron" -- 5029
	end -- 5029
	return "brick" -- 5031
end -- 5024
function Play.prototype.landBottle(self, fly) -- 5035
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5036
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5037
	local s = self.room.scavenger -- 5038
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5039
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5040
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5041
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5042
	self.bottleFly = nil -- 5043
	self.bottleTargetX = -1 -- 5044
	self.bottleTargetY = 0 -- 5045
	self.bottleSurfaceY = -1 -- 5046
	self.bottleLandX = x -- 5047
	self.bottleLandY = y -- 5048
	self.bottleLandDepth = fly.target.depth -- 5049
	self.bottleLandSurface = surface -- 5050
	self.bottleLandT = 0.9 -- 5051
	self:emit("bottleLanded", { -- 5052
		x = x, -- 5053
		y = y, -- 5054
		surface = surface, -- 5055
		heard = heard, -- 5056
		resonance = surface == "iron", -- 5057
		stallTicks = heard and stallTicks or 0, -- 5058
		scavState = self.scavState -- 5059
	}) -- 5059
	self:hearBottle(x, surface) -- 5061
end -- 5035
function Play.prototype.hearBottle(self, x, surface) -- 5065
	if surface == nil then -- 5065
		surface = "brick" -- 5065
	end -- 5065
	local s = self.room.scavenger -- 5066
	if s == nil then -- 5066
		return -- 5068
	end -- 5068
	if surface == "soft" then -- 5068
		self:flashSet("落在软土 · 没出声", 0.8) -- 5071
		return -- 5072
	end -- 5072
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5074
	if math.abs(x - self.scavX) > effRange then -- 5074
		self:flashSet("落地 · 他没听见", 0.6) -- 5076
		return -- 5077
	end -- 5077
	self.scavState = "turn" -- 5079
	self.scavT = s.hearTicks -- 5080
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5081
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5082
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5083
end -- 5065
function Play.prototype.stepScav(self, dt, s) -- 5087
	if self.scavState == "chase" then -- 5087
		return -- 5090
	end -- 5090
	if self.scavState == "turn" then -- 5090
		self.scavT = self.scavT - 1 -- 5093
		if self.scavT <= 0 then -- 5093
			self.scavState = "walk" -- 5095
		end -- 5095
		return -- 5097
	end -- 5097
	if self.scavState == "walk" then -- 5097
		local d = self.scavTargetX - self.scavX -- 5100
		if math.abs(d) < 4 then -- 5100
			self.scavState = "stall" -- 5102
			self.scavT = s.stallTicks + self.scavStallBonus -- 5103
			self.scavStallBonus = 0 -- 5104
			return -- 5105
		end -- 5105
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5107
		return -- 5108
	end -- 5108
	if self.scavState == "stall" then -- 5108
		self.scavT = self.scavT - 1 -- 5111
		if self.scavT <= 0 then -- 5111
			self.scavState = "back" -- 5113
		end -- 5113
		return -- 5115
	end -- 5115
	if self.scavState == "back" then -- 5115
		local home = math.max( -- 5118
			s.x0, -- 5118
			math.min(s.x1, self.scavX) -- 5118
		) -- 5118
		if math.abs(home - self.scavX) < 2 then -- 5118
			self.scavState = "patrol" -- 5120
			return -- 5121
		end -- 5121
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5123
		return -- 5124
	end -- 5124
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5126
	if self.scavX >= s.x1 then -- 5126
		self.scavX = s.x1 -- 5128
		self.scavDir = -1 -- 5129
	elseif self.scavX <= s.x0 then -- 5129
		self.scavX = s.x0 -- 5131
		self.scavDir = 1 -- 5132
	end -- 5132
end -- 5087
function Play.prototype.stepCart(self, dt, input) -- 5140
	local p = self.player -- 5141
	local c = self.room.cart -- 5142
	if self.gripping then -- 5142
		if not input.interact.held then -- 5142
			self.gripping = false -- 5146
			self:flashSet("松开车把", 0.4) -- 5147
			return -- 5148
		end -- 5148
	else -- 5148
		if not input.interact.pressed then -- 5148
			return -- 5152
		end -- 5152
		if not self:cartHandleInReach(p) then -- 5152
			return -- 5155
		end -- 5155
		local track = c.depth or 0 -- 5157
		if self:limitDepth(p, track) ~= track then -- 5157
			return -- 5159
		end -- 5159
		p.depth = track -- 5161
		p.depthSpeed = 0 -- 5162
		self.gripping = true -- 5163
		self:flashSet("握住车把", 0.4) -- 5164
		return -- 5165
	end -- 5165
	if self.cartDocked then -- 5165
		return -- 5169
	end -- 5169
	local dir = input.moveX -- 5171
	if dir == 0 then -- 5171
		return -- 5173
	end -- 5173
	local lo = math.min(c.startX, c.endX) -- 5175
	local hi = math.max(c.startX, c.endX) -- 5176
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5177
	if next < lo then -- 5177
		next = lo -- 5179
	end -- 5179
	if next > hi then -- 5179
		next = hi -- 5182
	end -- 5182
	local delta = next - self.cartAxle -- 5184
	if delta == 0 then -- 5184
		return -- 5186
	end -- 5186
	self.cartAxle = next -- 5188
	p.x = p.x + delta -- 5189
	p.facing = dir > 0 and 1 or -1 -- 5190
	self:slideX(p, 0) -- 5191
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5191
		self.gripping = false -- 5193
		self:flashSet("跟不上了，脱手", 0.6) -- 5194
		return -- 5195
	end -- 5195
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5195
		self.cartDocked = true -- 5198
		self.gripping = false -- 5199
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5200
		self:flashSet("车轮落窝", 1.2) -- 5201
		if self.room.key == "outside" then -- 5201
			self:finishOutsideCart() -- 5203
		end -- 5203
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5203
		self:flashSet("车轮回到起点", 0.5) -- 5206
	end -- 5206
end -- 5140
function Play.prototype.requestRoom(self, key, reason) -- 5214
	if self.wantRoom ~= "" then -- 5214
		return -- 5218
	end -- 5218
	self.wantRoom = key -- 5220
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5221
end -- 5214
function Play.prototype.checkCarryGate(self) -- 5228
	if self.room.key == "checkpoint" then -- 5228
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5228
			self.carryCartAxle = self.cartAxle -- 5231
			self.carryCartDocked = self.cartDocked -- 5232
			self:requestRoom("gate", "检查站出口") -- 5233
			self:flashSet("出检查站 · 城门", 1.2) -- 5234
		end -- 5234
		return -- 5236
	end -- 5236
	if self.room.key == "outside" then -- 5236
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5236
			self.carryCartAxle = self.cartAxle -- 5242
			self.carryCartDocked = self.cartDocked -- 5243
			self:requestRoom("village", "墙根走完") -- 5244
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5245
		end -- 5245
	end -- 5245
end -- 5228
function Play.prototype.aimAt(self, wx, wy) -- 5252
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5253
	self.aimX = s.x -- 5254
	self.aimY = s.y -- 5255
end -- 5252
function Play.prototype.shoot(self, a) -- 5258
	if self.isCampaign and self.reloadT > 0 then -- 5258
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5260
		return -- 5261
	end -- 5261
	local ox = a.x + a.facing * 8 -- 5263
	local muzzleY = a.y + a.h * 0.72 -- 5264
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5265
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5267
	local dx = aim.x - ox -- 5270
	local dy = aim.y - oy -- 5271
	local len = math.sqrt(dx * dx + dy * dy) -- 5272
	if len < 0.001 then -- 5272
		dx = a.facing -- 5274
		dy = 0 -- 5275
	else -- 5275
		dx = dx / len -- 5277
		dy = dy / len -- 5278
	end -- 5278
	if dx ~= 0 then -- 5278
		a.facing = dx > 0 and 1 or -1 -- 5281
	end -- 5281
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5284
	local hitEnemy = self:raycastEnemies(ray) -- 5285
	local tEnemy = hitEnemy.t -- 5286
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5287
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5288
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5289
	local tWall = solid.t -- 5290
	local rawEffect = self:consumeReloadEffect() -- 5292
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5293
	local reloadEffect = rawEffect -- 5294
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5296
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5297
	self.trace = { -- 5299
		x0 = ox, -- 5299
		y0 = oy, -- 5299
		x1 = ox + dx * t, -- 5299
		y1 = oy + dy * t, -- 5299
		hit = hit -- 5299
	} -- 5299
	self.traceT = 0.12 -- 5300
	self:applyFireDanger(ox) -- 5301
	local killed = false -- 5302
	if hit then -- 5302
		local i = hitEnemy.index -- 5304
		local e = self.enemies[i + 1] -- 5305
		local impactY = oy + dy * tEnemy -- 5306
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5307
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5308
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5308
			local pushRank = self:talentRank("push_force") -- 5310
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5311
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5312
			e.hitT = 0.3 -- 5313
			if reloadEffect == "push" then -- 5313
				local kb = 46 + 24 * pushRank -- 5315
				e.x = math.max( -- 5316
					self.room.minX + 20, -- 5316
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5316
				) -- 5316
				if pushRank > 0 then -- 5316
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5318
				end -- 5318
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5320
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5321
			else -- 5321
				self:flashSet( -- 5323
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5323
					0.8 -- 5323
				) -- 5323
			end -- 5323
			self:emit("shotResolved", { -- 5325
				hit = true, -- 5326
				enemyIndex = i, -- 5326
				enemyX = e.x, -- 5326
				aimX = aim.x, -- 5326
				aimY = aim.y, -- 5326
				impactX = ox + dx * t, -- 5327
				impactY = oy + dy * t, -- 5327
				shield = true -- 5327
			}) -- 5327
			self:beginReload() -- 5329
			return -- 5330
		end -- 5330
		e.alive = false -- 5332
		e.hitT = 0.4 -- 5333
		killed = true -- 5334
		self:flashSet("命中", 0.6) -- 5335
		self:dropFor(e) -- 5336
		local lpRank = self:talentRank("lantern_pierce") -- 5337
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5337
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5339
			self:blindNearby(e, blindRadius, i) -- 5340
		end -- 5340
		if reloadEffect == "push" then -- 5340
			local pushRank = self:talentRank("push_force") -- 5343
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5344
			if pushRank > 0 then -- 5344
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5346
			end -- 5346
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5348
		elseif reloadEffect == "echo" then -- 5348
			local echoRank = self:talentRank("echo_wide") -- 5350
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5351
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5352
		elseif reloadEffect == "light" then -- 5352
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5354
		end -- 5354
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5354
		self:damageProp(solid.box, 1) -- 5357
	else -- 5357
		self:flashSet("打空", 0.35) -- 5359
	end -- 5359
	if self.isCampaign then -- 5359
		self:beginReload() -- 5362
	end -- 5362
	self:emit("shotResolved", { -- 5364
		hit = hit, -- 5365
		enemyIndex = hit and hitEnemy.index or -1, -- 5366
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5367
		aimX = aim.x, -- 5368
		aimY = aim.y, -- 5369
		impactX = ox + dx * t, -- 5370
		impactY = oy + dy * t -- 5371
	}) -- 5371
end -- 5258
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5376
	local i = 0 -- 5377
	do -- 5377
		i = 0 -- 5378
		while i < #self.enemies do -- 5378
			do -- 5378
				if i == skipIndex then -- 5378
					goto __continue899 -- 5380
				end -- 5380
				local e = self.enemies[i + 1] -- 5382
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5382
					goto __continue899 -- 5384
				end -- 5384
				e.warnT = 0 -- 5386
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5387
				local pushDir = e.x >= center.x and 1 or -1 -- 5388
				e.x = math.max( -- 5389
					self.room.minX + 20, -- 5389
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5389
				) -- 5389
			end -- 5389
			::__continue899:: -- 5389
			i = i + 1 -- 5378
		end -- 5378
	end -- 5378
end -- 5376
function Play.prototype.applyFireDanger(self, shotX) -- 5394
	local ____temp_149 = self.isCampaign and self.run.joined -- 5395
	if ____temp_149 then -- 5395
		local ____opt_144 = self.room.campaign -- 5395
		local ____temp_148 = (____opt_144 and ____opt_144.chapter) == "S" -- 5396
		if not ____temp_148 then -- 5396
			local ____opt_146 = self.room.campaign -- 5396
			____temp_148 = (____opt_146 and ____opt_146.chapter) == "C" -- 5396
		end -- 5396
		____temp_149 = ____temp_148 -- 5395
	end -- 5395
	local isStorySc = ____temp_149 -- 5395
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5395
		return -- 5398
	end -- 5398
	local dangerX = shotX -- 5400
	local best = -1 -- 5401
	local bestD = 1000000000 -- 5402
	local i = 0 -- 5403
	do -- 5403
		i = 0 -- 5404
		while i < #self.enemies do -- 5404
			do -- 5404
				local e = self.enemies[i + 1] -- 5405
				if not e.alive then -- 5405
					goto __continue905 -- 5407
				end -- 5407
				local d = math.abs(e.x - self.partner.x) -- 5409
				if d < bestD then -- 5409
					bestD = d -- 5411
					best = i -- 5412
				end -- 5412
			end -- 5412
			::__continue905:: -- 5412
			i = i + 1 -- 5404
		end -- 5404
	end -- 5404
	if best >= 0 then -- 5404
		dangerX = self.enemies[best + 1].x -- 5416
	end -- 5416
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5416
		return -- 5420
	end -- 5420
	local exposed = self:childExposed(dangerX) -- 5422
	local before = self.escort.fear -- 5423
	local dangerId = self.nextDangerId -- 5424
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5425
	self.nextDangerId = self.nextDangerId + 1 -- 5426
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5427
	if after > before then -- 5427
		self:flashSet( -- 5429
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5429
			1 -- 5429
		) -- 5429
	elseif not exposed then -- 5429
		self:flashSet("枪声没够到她", 0.5) -- 5431
	end -- 5431
end -- 5394
function Play.prototype.childExposed(self, dangerX) -- 5436
	local c = self.partner -- 5437
	if not c.alive then -- 5437
		return false -- 5439
	end -- 5439
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5439
		self.boxes, -- 5442
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5442
	) then -- 5442
		return false -- 5443
	end -- 5443
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5443
		return false -- 5446
	end -- 5446
	local toDanger = dangerX - c.x -- 5448
	local toPlayer = self.player.x - c.x -- 5449
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5449
		return false -- 5452
	end -- 5452
	return true -- 5454
end -- 5436
function Play.prototype.raycastEnemies(self, ray) -- 5458
	local best = -1 -- 5459
	local bestI = -1 -- 5460
	do -- 5460
		local i = 0 -- 5461
		while i < #self.enemies do -- 5461
			do -- 5461
				local e = self.enemies[i + 1] -- 5462
				if not e.alive then -- 5462
					goto __continue920 -- 5464
				end -- 5464
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5466
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5467
				if t >= 0 and (best < 0 or t < best) then -- 5467
					best = t -- 5469
					bestI = i -- 5470
				end -- 5470
			end -- 5470
			::__continue920:: -- 5470
			i = i + 1 -- 5461
		end -- 5461
	end -- 5461
	return {t = best, index = bestI} -- 5473
end -- 5458
function Play.prototype.raycastWorld(self, ray) -- 5476
	return self:raycastSolid(ray).t -- 5477
end -- 5476
function Play.prototype.raycastSolid(self, ray) -- 5481
	local best = -1 -- 5482
	local bestBox = nil -- 5483
	for ____, box in ipairs(self.boxes) do -- 5484
		do -- 5484
			if box.broken == true or box.hidden == true then -- 5484
				goto __continue925 -- 5486
			end -- 5486
			local t = hitBox(ray, box) -- 5491
			if t > 2 and (best < 0 or t < best) then -- 5491
				best = t -- 5494
				bestBox = box -- 5495
			end -- 5495
		end -- 5495
		::__continue925:: -- 5495
	end -- 5495
	if ray.dy < 0 then -- 5495
		local t = -ray.y / ray.dy -- 5499
		if t >= 0 and (best < 0 or t < best) then -- 5499
			best = t -- 5501
			bestBox = nil -- 5502
		end -- 5502
	end -- 5502
	return {t = best, box = bestBox} -- 5505
end -- 5481
function Play.prototype.dropFor(self, e) -- 5509
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5509
		return -- 5511
	end -- 5511
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5511
		return -- 5514
	end -- 5514
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5516
	local ____self_pickups_150 = self.pickups -- 5516
	____self_pickups_150[#____self_pickups_150 + 1] = { -- 5517
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5518
		kind = e.drop, -- 5518
		x = e.x, -- 5518
		y = e.y, -- 5518
		depth = e.depth, -- 5519
		label = label .. " ×1" -- 5519
	} -- 5519
	self:log("掉落 " .. label) -- 5521
end -- 5509
function Play.prototype.damageProp(self, b, amount) -- 5525
	if b.breakable == nil or b.broken == true then -- 5525
		return -- 5527
	end -- 5527
	local ____b_breakable_151, ____hp_152 = b.breakable, "hp" -- 5527
	____b_breakable_151[____hp_152] = ____b_breakable_151[____hp_152] - amount -- 5529
	if b.breakable.hp > 0 then -- 5529
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5531
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5532
		return -- 5533
	end -- 5533
	b.broken = true -- 5535
	for ____, other in ipairs(self.boxes) do -- 5536
		if other.id ~= nil and other.id == b.id then -- 5536
			other.broken = true -- 5538
		end -- 5538
	end -- 5538
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5541
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5542
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5543
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5544
end -- 5525
function Play.prototype.slideDepth(self, a, distance) -- 5548
	a.depth = self:limitDepth(a, a.depth + distance) -- 5549
end -- 5548
function Play.prototype.limitDepth(self, a, target) -- 5552
	local road = self.room.depth -- 5553
	if road == nil or target == a.depth then -- 5553
		return a.depth -- 5555
	end -- 5555
	local next = math.max( -- 5557
		road.min, -- 5557
		math.min(road.max, target) -- 5557
	) -- 5557
	local half = a.w / 2 -- 5558
	for ____, b in ipairs(self.boxes) do -- 5559
		do -- 5559
			local footprint = b.depth -- 5560
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5560
				goto __continue943 -- 5565
			end -- 5565
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5567
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5568
			if a.depth <= front and next > front then -- 5568
				next = front -- 5570
			elseif a.depth >= back and next < back then -- 5570
				next = back -- 5572
			end -- 5572
		end -- 5572
		::__continue943:: -- 5572
	end -- 5572
	return next -- 5575
end -- 5552
function Play.prototype.cartLatchBounds(self) -- 5579
	if self.room.key ~= "outside" or self.cartDocked then -- 5579
		return nil -- 5580
	end -- 5580
	local arch = self.room.arch -- 5581
	local halfWidth = self.room.cart.bodyW / 2 -- 5582
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5583
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5584
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5585
end -- 5579
function Play.prototype.slideX(self, a, dx) -- 5589
	local nx = a.x + dx -- 5590
	local half = a.w / 2 -- 5591
	local room = self.room -- 5592
	nx = math.max( -- 5593
		room.minX + half, -- 5593
		math.min(room.maxX - half, nx) -- 5593
	) -- 5593
	local i = 0 -- 5594
	do -- 5594
		i = 0 -- 5595
		while i < #self.boxes do -- 5595
			do -- 5595
				local b = self.boxes[i + 1] -- 5596
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5596
					goto __continue952 -- 5598
				end -- 5598
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5598
					goto __continue952 -- 5601
				end -- 5601
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5601
					goto __continue952 -- 5604
				end -- 5604
				if nx + half > b.x0 and nx - half < b.x1 then -- 5604
					if a.x <= b.x0 then -- 5604
						nx = b.x0 - half -- 5608
					elseif a.x >= b.x1 then -- 5608
						nx = b.x1 + half -- 5610
					else -- 5610
						nx = a.x -- 5612
					end -- 5612
				end -- 5612
			end -- 5612
			::__continue952:: -- 5612
			i = i + 1 -- 5595
		end -- 5595
	end -- 5595
	local latch = self:cartLatchBounds() -- 5616
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5616
		if a.x <= latch.x then -- 5616
			nx = latch.x - half -- 5620
		elseif a.x >= latch.x + latch.width then -- 5620
			nx = latch.x + latch.width + half -- 5622
		else -- 5622
			nx = a.x -- 5624
		end -- 5624
	end -- 5624
	a.x = nx -- 5627
end -- 5589
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5631
	local gMul = 1 -- 5632
	if usePlayerFeel == true then -- 5632
		if self.jumpCutActive and a.vy > 80 then -- 5632
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5636
		end -- 5636
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5636
			gMul = 0.8 -- 5639
		elseif not a.onGround and a.vy < -55 then -- 5639
			gMul = 1.24 -- 5641
		end -- 5641
	end -- 5641
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5644
	if a.vy < -900 then -- 5644
		a.vy = -900 -- 5646
	end -- 5646
	local ny = a.y + a.vy * dt -- 5648
	local half = a.w / 2 -- 5649
	if a.vy <= 0 then -- 5649
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5652
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5653
		local ground = self:groundAt( -- 5654
			a.x, -- 5654
			a.y + 0.5 + reach, -- 5654
			half, -- 5654
			a.depth, -- 5654
			crouchRise -- 5654
		) -- 5654
		if ny <= ground then -- 5654
			ny = ground -- 5656
			a.vy = 0 -- 5657
			a.onGround = true -- 5658
		else -- 5658
			a.onGround = false -- 5660
		end -- 5660
	else -- 5660
		a.onGround = false -- 5663
		local i = 0 -- 5664
		do -- 5664
			i = 0 -- 5665
			while i < #self.boxes do -- 5665
				do -- 5665
					local b = self.boxes[i + 1] -- 5666
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5666
						goto __continue975 -- 5668
					end -- 5668
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5668
						goto __continue975 -- 5671
					end -- 5671
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5671
						goto __continue975 -- 5674
					end -- 5674
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5674
						ny = b.y0 - a.h -- 5677
						a.vy = 0 -- 5678
					end -- 5678
				end -- 5678
				::__continue975:: -- 5678
				i = i + 1 -- 5665
			end -- 5665
		end -- 5665
	end -- 5665
	a.y = ny -- 5682
end -- 5631
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5686
	if depth == nil then -- 5686
		depth = 0 -- 5686
	end -- 5686
	if crouchRise == nil then -- 5686
		crouchRise = 0 -- 5686
	end -- 5686
	local g = -9999 -- 5687
	local i = 0 -- 5688
	do -- 5688
		i = 0 -- 5689
		while i < #self.floors do -- 5689
			local f = self.floors[i + 1] -- 5690
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5690
				g = f.y1 -- 5692
			end -- 5692
			i = i + 1 -- 5689
		end -- 5689
	end -- 5689
	do -- 5689
		i = 0 -- 5695
		while i < #self.boxes do -- 5695
			do -- 5695
				local b = self.boxes[i + 1] -- 5696
				if b.broken == true or b.hidden == true or b.soft == true then -- 5696
					goto __continue985 -- 5698
				end -- 5698
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5700
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5700
					g = b.y1 -- 5703
				end -- 5703
			end -- 5703
			::__continue985:: -- 5703
			i = i + 1 -- 5695
		end -- 5695
	end -- 5695
	return g -- 5706
end -- 5686
function Play.prototype.updateCamera(self, dt) -- 5709
	local p = self.player -- 5710
	local tx = p.x + p.facing * 30 -- 5711
	local ty = p.y + CAM_LOOK_UP -- 5712
	local k = math.min(1, CAM_FOLLOW * dt) -- 5713
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5714
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5715
end -- 5709
function Play.prototype.clampCamera(self, w, h) -- 5719
	local room = self.room -- 5720
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5721
	local spanX = room.maxX - room.minX -- 5722
	if spanX <= halfW * 2 then -- 5722
		self.cam.x = (room.minX + room.maxX) / 2 -- 5724
	else -- 5724
		self.cam.x = math.max( -- 5726
			room.minX + halfW, -- 5726
			math.min(room.maxX - halfW, self.cam.x) -- 5726
		) -- 5726
	end -- 5726
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5729
	local spanY = room.height -- 5730
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5731
	if spanY <= halfH * 2 then -- 5731
		self.cam.y = camY -- 5733
	else -- 5733
		self.cam.y = math.max( -- 5735
			camY, -- 5735
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5735
		) -- 5735
	end -- 5735
end -- 5719
function Play.prototype.flashSet(self, text, t) -- 5739
	self.flash = text -- 5740
	self.flashT = t -- 5741
end -- 5739
function Play.prototype.statusText(self) -- 5745
	local p = self.player -- 5746
	local parts = {} -- 5747
	local who = self.childMode and "小满" or "周戍" -- 5748
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5749
	if self.room.key == "prologue" then -- 5749
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5752
		if self.phase == "prologue-wake" then -- 5752
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5754
		elseif self.phase == "prologue-shadow" then -- 5754
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5756
		elseif self.phase == "prologue-escape" then -- 5756
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5758
		elseif self.phase == "prologue-hide" then -- 5758
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5760
		elseif self.phase == "prologue-wait" then -- 5760
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5762
		elseif self.phase == "prologue-give" then -- 5762
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5764
		else -- 5764
			parts[#parts + 1] = "跟随" -- 5766
		end -- 5766
		if self.paused then -- 5766
			parts[#parts + 1] = "已暂停" -- 5769
		end -- 5769
		return table.concat(parts, " · ") -- 5771
	end -- 5771
	if self.room.key == "street" then -- 5771
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5774
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5775
		if self.paused then -- 5775
			parts[#parts + 1] = "已暂停" -- 5777
		end -- 5777
		return table.concat(parts, " · ") -- 5779
	end -- 5779
	if self.room.key == "gate" then -- 5779
		local ____temp_153 -- 5782
		if self.room.story == nil then -- 5782
			____temp_153 = nil -- 5782
		else -- 5782
			____temp_153 = self.room.story.gate -- 5782
		end -- 5782
		local g = ____temp_153 -- 5782
		if g ~= nil then -- 5782
			parts[#parts + 1] = self:gateLabel() -- 5784
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5785
				0, -- 5786
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5786
			))) .. " 秒" -- 5786
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5787
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5788
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5789
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5790
			if self.gateFailCount > 0 then -- 5790
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5792
			end -- 5792
			if self.flash ~= "" then -- 5792
				parts[#parts + 1] = self.flash -- 5795
			end -- 5795
		end -- 5795
		if self.paused then -- 5795
			parts[#parts + 1] = "已暂停" -- 5799
		end -- 5799
		return table.concat(parts, " · ") -- 5801
	end -- 5801
	if self.room.key == "forest" then -- 5801
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5804
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5805
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5806
		if self.caughtT > 0 then -- 5806
			parts[#parts + 1] = "复位中" -- 5808
		end -- 5808
		if self.paused then -- 5808
			parts[#parts + 1] = "已暂停" -- 5811
		end -- 5811
		return table.concat(parts, " · ") -- 5813
	end -- 5813
	if self.room.key == "tower" then -- 5813
		if self.phase == "tower-wait" then -- 5813
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5817
		elseif self.phase == "tower-knock" then -- 5817
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5819
		elseif self.phase == "tower-enter" then -- 5819
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5821
		elseif self.phase == "tower-desk" then -- 5821
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5823
		elseif self.phase == "tower-given" then -- 5823
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5825
		else -- 5825
			parts[#parts + 1] = "片尾" -- 5827
		end -- 5827
		if self.paused then -- 5827
			parts[#parts + 1] = "已暂停" -- 5830
		end -- 5830
		return table.concat(parts, " · ") -- 5832
	end -- 5832
	if self.room.key == "village" then -- 5832
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5835
		if self.hasBottle then -- 5835
			parts[#parts + 1] = "有瓶" -- 5837
		elseif self.bottleFly ~= nil then -- 5837
			parts[#parts + 1] = "瓶在飞" -- 5839
		else -- 5839
			parts[#parts + 1] = "空手" -- 5841
		end -- 5841
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5843
		if self.scavChase then -- 5843
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5845
		end -- 5845
		if self.passed then -- 5845
			parts[#parts + 1] = "已过通行线" -- 5848
		end -- 5848
		if self.paused then -- 5848
			parts[#parts + 1] = "已暂停" -- 5851
		end -- 5851
		return table.concat(parts, " · ") -- 5853
	end -- 5853
	local isChild = self.childMode -- 5856
	if isChild then -- 5856
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5858
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5859
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5860
	else -- 5860
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5862
		if p.rollT > 0 then -- 5862
			parts[#parts + 1] = "翻滚中" -- 5864
		end -- 5864
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5866
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5867
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5868
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5869
	end -- 5869
	if self.checkpoint >= 0 then -- 5869
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5872
	end -- 5872
	if self.paused then -- 5872
		parts[#parts + 1] = "已暂停" -- 5875
	end -- 5875
	return table.concat(parts, " · ") -- 5877
end -- 5745
function Play.prototype.aliveEnemies(self) -- 5881
	local n = 0 -- 5882
	local i = 0 -- 5883
	do -- 5883
		i = 0 -- 5884
		while i < #self.enemies do -- 5884
			if self.enemies[i + 1].alive then -- 5884
				n = n + 1 -- 5886
			end -- 5886
			i = i + 1 -- 5884
		end -- 5884
	end -- 5884
	return n -- 5889
end -- 5881
function Play.prototype.threatened(self) -- 5894
	do -- 5894
		local i = 0 -- 5895
		while i < #self.enemies do -- 5895
			local e = self.enemies[i + 1] -- 5896
			if e.alive and e.warnT > 0 then -- 5896
				return true -- 5898
			end -- 5898
			i = i + 1 -- 5895
		end -- 5895
	end -- 5895
	return false -- 5901
end -- 5894
function Play.prototype.gateSecondsLeft(self) -- 5904
	local ____temp_154 -- 5905
	if self.room.story == nil then -- 5905
		____temp_154 = nil -- 5905
	else -- 5905
		____temp_154 = self.room.story.gate -- 5905
	end -- 5905
	local g = ____temp_154 -- 5905
	if g == nil then -- 5905
		return 0 -- 5907
	end -- 5907
	return math.max( -- 5909
		0, -- 5909
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5909
	) -- 5909
end -- 5904
function Play.prototype.gateLabel(self) -- 5912
	if self.phase == "gate-idle" then -- 5912
		return "待就位" -- 5914
	end -- 5914
	if self.phase == "gate-hold" then -- 5914
		return "守点中" -- 5917
	end -- 5917
	if self.phase == "gate-send" then -- 5917
		return "送别" -- 5920
	end -- 5920
	if self.phase == "gate-farewell" then -- 5920
		return "嘱咐 " .. tostring(self.phaseTick) -- 5923
	end -- 5923
	if self.phase == "gate-count" then -- 5923
		return "数数 " .. tostring(self.countTick) -- 5926
	end -- 5926
	return "她走" -- 5928
end -- 5912
function Play.prototype.dogLabel(self) -- 5932
	if self.dogState == "ear" then -- 5932
		return "转耳" -- 5934
	end -- 5934
	if self.dogState == "chase" then -- 5934
		return "追" -- 5937
	end -- 5937
	if self.dogState == "sniff" then -- 5937
		return "停" -- 5940
	end -- 5940
	if self.dogState == "back" then -- 5940
		return "回线" -- 5943
	end -- 5943
	return "巡逻" -- 5945
end -- 5932
function Play.prototype.doorXOf(self) -- 5948
	local ____temp_155 -- 5949
	if self.room.story == nil then -- 5949
		____temp_155 = nil -- 5949
	else -- 5949
		____temp_155 = self.room.story.tower -- 5949
	end -- 5949
	local t = ____temp_155 -- 5949
	return t == nil and 0 or t.doorX -- 5950
end -- 5948
function Play.prototype.scavLabel(self) -- 5954
	if self.scavState == "chase" then -- 5954
		return "追" -- 5956
	end -- 5956
	if self.scavState == "turn" then -- 5956
		return "转头" -- 5959
	end -- 5959
	if self.scavState == "walk" then -- 5959
		return "赶来" -- 5962
	end -- 5962
	if self.scavState == "stall" then -- 5962
		return "停住" -- 5965
	end -- 5965
	if self.scavState == "back" then -- 5965
		return "回位" -- 5968
	end -- 5968
	return "巡逻" -- 5970
end -- 5954
function Play.prototype.hintText(self) -- 5974
	if self.paused then -- 5974
		return "Esc 继续 · R 重置" -- 5976
	end -- 5976
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5976
		if self:threatened() then -- 5976
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5982
		end -- 5982
		if self.coverHug then -- 5982
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5985
		end -- 5985
		if self.coverNear then -- 5985
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5988
		end -- 5988
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5990
	end -- 5990
	if self.flash ~= "" then -- 5990
		return self.flash -- 5993
	end -- 5993
	if self.room.key == "prologue" then -- 5993
		if self.phase == "prologue-wake" then -- 5993
			return "父亲在门外唤 · 小满睁眼" -- 5997
		end -- 5997
		if self.phase == "prologue-shadow" then -- 5997
			return "墙上两道人影 · 碗滚到脚边" -- 6000
		end -- 6000
		if self.phase == "prologue-escape" then -- 6000
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6003
		end -- 6003
		if self.phase == "prologue-hide" then -- 6003
			return "柜门合上 · 屏住呼吸" -- 6006
		end -- 6006
		if self.phase == "prologue-wait" then -- 6006
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6009
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6010
		end -- 6010
		if self.phase == "prologue-give" then -- 6010
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6013
		end -- 6013
		return "她跟着你了 · 两人一起走到门口 680" -- 6015
	end -- 6015
	if self.room.key == "street" then -- 6015
		if self:aliveEnemies() > 0 then -- 6015
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6019
		end -- 6019
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6021
	end -- 6021
	if self.room.key == "gate" then -- 6021
		local ____temp_156 -- 6024
		if self.room.story == nil then -- 6024
			____temp_156 = nil -- 6024
		else -- 6024
			____temp_156 = self.room.story.gate -- 6024
		end -- 6024
		local g = ____temp_156 -- 6024
		if g ~= nil then -- 6024
			if self.phase == "gate-idle" then -- 6024
				if self.gateNeedConfirm then -- 6024
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6028
				end -- 6028
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6030
			end -- 6030
			if self.phase == "gate-hold" then -- 6030
				if self.coveredFlash > 0 then -- 6030
					return "掩体挡下了这一枪 · 别露头" -- 6034
				end -- 6034
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6036
			end -- 6036
			if self.phase == "gate-send" then -- 6036
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6039
			end -- 6039
			if self.phase == "gate-farewell" then -- 6039
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6042
			end -- 6042
			if self.phase == "gate-count" then -- 6042
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6042
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6046
				end -- 6046
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6048
			end -- 6048
			return "她自己走 · 跟着出城门 1120" -- 6050
		end -- 6050
	end -- 6050
	if self.room.key == "forest" then -- 6050
		if self.dogState == "chase" then -- 6050
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6055
		end -- 6055
		if self.dogState == "ear" then -- 6055
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6058
		end -- 6058
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6060
	end -- 6060
	if self.room.key == "tower" then -- 6060
		if self.phase == "tower-wait" then -- 6060
			return "走到门前 445 点一次 E 敲两下" -- 6064
		end -- 6064
		if self.phase == "tower-knock" then -- 6064
			return "敲两下 · 等门开" -- 6067
		end -- 6067
		if self.phase == "tower-given" then -- 6067
			return "递交针套和纸条 · 看登记簿最后一行" -- 6070
		end -- 6070
		return "片尾 · 点 E 再玩一次，回到序章" -- 6072
	end -- 6072
	if self.room.key == "village" then -- 6072
		if self.bottleFly ~= nil then -- 6072
			return "等瓶子落地 · 触地才发声" -- 6076
		end -- 6076
		if self.hasBottle then -- 6076
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6079
		end -- 6079
		if self.passed then -- 6079
			return "右侧暗渠口 · 蹲下向后墙走" -- 6082
		end -- 6082
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6084
	end -- 6084
	if self.room.key == "outside" then -- 6084
		if self.focusCart then -- 6084
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6088
		end -- 6088
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6090
	end -- 6090
	if self.escort.state == "frozen" then -- 6090
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6090
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6094
		end -- 6094
		return "小满吓住了 · 走过去，靠近再点 E" -- 6096
	end -- 6096
	if self.escort.state == "calming" then -- 6096
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6099
	end -- 6099
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6101
end -- 5974
__TS__SetDescriptor( -- 5974
	Play.prototype, -- 5974
	"paused", -- 5974
	{ -- 5974
		get = function(self) -- 5974
			return self.isPaused -- 661
		end, -- 661
		set = function(self, value) -- 661
			self.isPaused = value -- 663
			if value then -- 663
				self.jumpBufT = 0 -- 664
			end -- 664
		end -- 664
	}, -- 664
	true -- 664
) -- 664
return ____exports -- 664