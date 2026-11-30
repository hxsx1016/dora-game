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
function makeActor(room, index) -- 6100
	local sp = room.spawns -- 6101
	if index < 0 or index >= #sp then -- 6101
		return { -- 6103
			x = 0, -- 6103
			y = 0, -- 6103
			depth = 0, -- 6103
			depthSpeed = 0, -- 6103
			vx = 0, -- 6103
			vy = 0, -- 6103
			w = CHILD_W, -- 6103
			h = CHILD_H, -- 6103
			onGround = true, -- 6103
			facing = 1, -- 6103
			crouch = false, -- 6103
			rollT = 0, -- 6103
			covered = false, -- 6103
			alive = false -- 6103
		} -- 6103
	end -- 6103
	local s = sp[index + 1] -- 6105
	local child = s.h < SOLDIER_H -- 6106
	local ground = room.depth -- 6107
	local depth = ground == nil and 0 or math.max( -- 6108
		ground.min, -- 6108
		math.min(ground.max, s.depth or 0) -- 6108
	) -- 6108
	return { -- 6109
		x = s.x, -- 6110
		y = s.y, -- 6110
		depth = depth, -- 6110
		depthSpeed = 0, -- 6110
		vx = 0, -- 6110
		vy = 0, -- 6110
		w = child and CHILD_W or SOLDIER_W, -- 6111
		h = child and CHILD_H or SOLDIER_H, -- 6112
		onGround = true, -- 6113
		facing = 1, -- 6113
		crouch = false, -- 6113
		rollT = 0, -- 6113
		covered = false, -- 6113
		alive = true -- 6113
	} -- 6113
end -- 6113
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6118
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6119
end -- 6118
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6126
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6127
end -- 6126
function rayInterval(origin, direction, min, max) -- 6134
	if direction == 0 then -- 6134
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6136
	end -- 6136
	local a = (min - origin) / direction -- 6138
	local b = (max - origin) / direction -- 6139
	return { -- 6140
		min = math.min(a, b), -- 6140
		max = math.max(a, b) -- 6140
	} -- 6140
end -- 6140
function hitBox(ray, box) -- 6144
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6145
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6146
	local enter = math.max(0, x.min, y.min) -- 6147
	local leave = math.min(99999, x.max, y.max) -- 6148
	if box.depth ~= nil then -- 6148
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6150
		enter = math.max(enter, depth.min) -- 6151
		leave = math.min(leave, depth.max) -- 6152
	end -- 6152
	return leave >= enter and enter or -1 -- 6154
end -- 6154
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
function Play.prototype.openCraftBench(self) -- 813
	if self.room.key ~= "escort3" or self.craftBench.active then -- 813
		return -- 815
	end -- 815
	self.jumpBufT = 0 -- 817
	self.craftBench.active = true -- 818
	self.carryOn = false -- 819
	self.run.story.carry = false -- 820
	self.player.vx = 0 -- 821
	self.player.vy = 0 -- 822
	self.craftBench.justCraftedTimer = 0 -- 823
	self:syncCraftBench() -- 824
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 825
	self:log("开工台") -- 826
	self:emit( -- 827
		"benchOpen", -- 827
		{ -- 827
			recipes = __TS__ArrayMap( -- 828
				self.craftBench.recipes, -- 828
				function(____, r) return r.id end -- 828
			), -- 828
			inventory = self.craftBench.inventory, -- 829
			carry = self.carryOn -- 830
		} -- 830
	) -- 830
end -- 813
function Play.prototype.closeCraftBench(self) -- 835
	if not self.craftBench.active then -- 835
		return -- 837
	end -- 837
	self.craftBench.active = false -- 839
	self.craftBench.justCraftedTimer = 0 -- 840
	self.carryOn = true -- 841
	self.run.story.carry = true -- 842
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 843
	self:log("离站背起") -- 844
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 845
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 845
		self:triggerDeferredEscort3Draft() -- 847
	end -- 847
end -- 835
function Play.prototype.triggerDeferredEscort3Draft(self) -- 852
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 852
		return false -- 854
	end -- 854
	if self.run.story.talents == nil then -- 854
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 857
	end -- 857
	local st = self.run.story.talents -- 859
	if not st.deferred and st.room == "escort3" then -- 859
		return false -- 861
	end -- 861
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 863
	if self.useEscortDeathSummary and #st.offers > 0 then -- 863
		self.jumpBufT = 0 -- 865
		self.talentModalActive = true -- 866
	end -- 866
	self.sessionDirty = true -- 868
	return #st.offers > 0 -- 869
end -- 852
function Play.prototype.openTalentDraft(self) -- 873
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 873
		self.jumpBufT = 0 -- 875
		self.talentModalActive = true -- 876
	end -- 876
end -- 873
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 884
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 884
		return false -- 886
	end -- 886
	local recipe = findRecipe(recipeId) -- 888
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 888
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 890
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 891
		return false -- 892
	end -- 892
	local missing = missingMaterials(self.run.inventory, recipe) -- 894
	if #missing > 0 then -- 894
		self:flashSet( -- 896
			"缺料 · " .. table.concat(missing, " / "), -- 896
			1.6 -- 896
		) -- 896
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 897
		return false -- 898
	end -- 898
	payMaterials(self.run.inventory, recipe) -- 900
	self.handledCraftRequests[requestId] = true -- 901
	self.run.story.craftedWeapon = recipe.id -- 902
	self.run.story.equippedWeapon = recipe.id -- 903
	self.equippedWeapon = recipe.id -- 904
	self.sessionDirty = true -- 905
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 906
	self.craftBench.firstCraftDone = true -- 907
	self:syncCraftBench() -- 908
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 909
	self:log("改制 " .. recipe.id) -- 910
	self:emit("benchCraft", { -- 911
		recipeId = recipe.id, -- 912
		weapon = recipe.id, -- 913
		effect = recipe.enhancedEffect, -- 914
		wood = self.run.inventory.wood, -- 915
		bell = self.run.inventory.bell -- 916
	}) -- 916
	return true -- 918
end -- 884
function Play.prototype.equipWeapon(self, weaponId) -- 922
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 923
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 923
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 925
		return false -- 926
	end -- 926
	self.equippedWeapon = weaponId -- 928
	self.run.story.equippedWeapon = weaponId -- 929
	self.sessionDirty = true -- 930
	self:syncCraftBench() -- 931
	self:flashSet( -- 932
		"已装备 " .. weaponNameOf(weaponId), -- 932
		1 -- 932
	) -- 932
	self:emit("benchEquip", {weapon = weaponId}) -- 933
	return true -- 934
end -- 922
function Play.prototype.toggleArtifactWeapon(self) -- 938
	if not self.archive.artifactOwned or self.childMode then -- 938
		return false -- 940
	end -- 940
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 940
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 943
		return self:equipWeapon(fallback) -- 944
	end -- 944
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 946
end -- 938
function Play.prototype.exportSession(self) -- 950
	self:syncStory() -- 951
	local story = self.run.story -- 952
	local inv = self.run.inventory -- 953
	local taken = {} -- 954
	for k in pairs(self.run.taken) do -- 955
		if self.run.taken[k] == true then -- 955
			taken[#taken + 1] = k -- 957
		end -- 957
	end -- 957
	local segments = {} -- 960
	for k in pairs(story.segments) do -- 961
		if story.segments[k] == true then -- 961
			segments[#segments + 1] = k -- 963
		end -- 963
	end -- 963
	local props = {} -- 966
	for k in pairs(self.run.props) do -- 967
		local st = self.run.props[k] -- 968
		if st ~= nil then -- 968
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 970
		end -- 970
	end -- 970
	local talentRanks = {} -- 979
	if story.talents ~= nil then -- 979
		local ti = 0 -- 981
		do -- 981
			ti = 0 -- 982
			while ti < #ALL_TALENTS do -- 982
				local tid = ALL_TALENTS[ti + 1] -- 983
				local rk = story.talents.ranks[tid] or 0 -- 984
				if rk > 0 then -- 984
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 986
				end -- 986
				ti = ti + 1 -- 982
			end -- 982
		end -- 982
	end -- 982
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 992
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 993
	local ____self_run_seed_6 = self.run.seed -- 994
	local ____story_route_7 = story.route -- 995
	local ____story_hp_8 = story.hp -- 996
	local ____story_maxHp_9 = story.maxHp -- 997
	local ____story_hpAtGate_10 = story.hpAtGate -- 998
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 999
	local ____story_settled_12 = story.settled -- 1000
	local ____self_phase_13 = self.phase -- 1001
	local ____story_countTick_14 = story.countTick -- 1002
	local ____story_phaseTick_15 = story.phaseTick -- 1003
	local ____story_handTicks_16 = story.handTicks -- 1004
	local ____story_handDone_17 = story.handDone -- 1005
	local ____story_lineSaid_18 = story.lineSaid -- 1006
	local ____story_tied_19 = story.tied -- 1007
	local ____story_carry_20 = story.carry -- 1008
	local ____story_escortDone_21 = story.escortDone -- 1009
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1010
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1011
	local ____inv_wood_24 = inv.wood -- 1012
	local ____inv_bell_25 = inv.bell -- 1013
	local ____inv_scrap_26 = inv.scrap -- 1014
	local ____inv_wedge_27 = inv.wedge -- 1015
	local ____inv_ammo_28 = inv.ammo -- 1016
	local ____inv_shield_29 = inv.shield -- 1017
	local ____inv_pass_30 = inv.pass -- 1018
	local ____inv_quickbelt_31 = inv.quickbelt -- 1019
	local ____taken_32 = taken -- 1020
	local ____segments_33 = segments -- 1021
	local ____self_cartAxle_34 = self.cartAxle -- 1022
	local ____self_cartDocked_35 = self.cartDocked -- 1023
	local ____self_run_route_36 = self.run.route -- 1024
	local ____self_run_joined_37 = self.run.joined -- 1025
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1026
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1027
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1028
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1029
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1030
	local ____talentRanks_43 = talentRanks -- 1031
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1032
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1033
	local ____temp_0 -- 1034
	if story.talents ~= nil then -- 1034
		____temp_0 = story.talents.deferred -- 1034
	else -- 1034
		____temp_0 = false -- 1034
	end -- 1034
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1035
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1036
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1037
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1038
	local ____props_50 = props -- 1039
	local ____table_escortFailed_1 -- 1040
	if self.escortFailed then -- 1040
		____table_escortFailed_1 = nil -- 1040
	else -- 1040
		____table_escortFailed_1 = self.player.x -- 1040
	end -- 1040
	local ____table_escortFailed_2 -- 1041
	if self.escortFailed then -- 1041
		____table_escortFailed_2 = nil -- 1041
	else -- 1041
		____table_escortFailed_2 = self.player.y -- 1041
	end -- 1041
	local ____table_escortFailed_3 -- 1042
	if self.escortFailed then -- 1042
		____table_escortFailed_3 = nil -- 1042
	else -- 1042
		____table_escortFailed_3 = self.player.depth -- 1042
	end -- 1042
	return { -- 990
		roomKey = ____temp_4, -- 992
		checkpoint = ____temp_5, -- 993
		seed = ____self_run_seed_6, -- 994
		route = ____story_route_7, -- 995
		hp = ____story_hp_8, -- 996
		maxHp = ____story_maxHp_9, -- 997
		hpAtGate = ____story_hpAtGate_10, -- 998
		maxHpAtGate = ____story_maxHpAtGate_11, -- 999
		settled = ____story_settled_12, -- 1000
		phase = ____self_phase_13, -- 1001
		countTick = ____story_countTick_14, -- 1002
		phaseTick = ____story_phaseTick_15, -- 1003
		handTicks = ____story_handTicks_16, -- 1004
		handDone = ____story_handDone_17, -- 1005
		lineSaid = ____story_lineSaid_18, -- 1006
		tied = ____story_tied_19, -- 1007
		carry = ____story_carry_20, -- 1008
		escortDone = ____story_escortDone_21, -- 1009
		craftedWeapon = ____story_craftedWeapon_22, -- 1010
		equippedWeapon = ____self_equippedWeapon_23, -- 1011
		wood = ____inv_wood_24, -- 1012
		bell = ____inv_bell_25, -- 1013
		scrap = ____inv_scrap_26, -- 1014
		wedge = ____inv_wedge_27, -- 1015
		ammo = ____inv_ammo_28, -- 1016
		shield = ____inv_shield_29, -- 1017
		pass = ____inv_pass_30, -- 1018
		quickbelt = ____inv_quickbelt_31, -- 1019
		taken = ____taken_32, -- 1020
		segments = ____segments_33, -- 1021
		cartAxle = ____self_cartAxle_34, -- 1022
		cartDocked = ____self_cartDocked_35, -- 1023
		campaignRoute = ____self_run_route_36, -- 1024
		joined = ____self_run_joined_37, -- 1025
		c1Latch = ____self_run_c1Latch_38, -- 1026
		c2Latch = ____self_run_c2Latch_39, -- 1027
		talentSeed = ____temp_40, -- 1028
		talentRoom = ____temp_41, -- 1029
		talentOffers = ____temp_42, -- 1030
		talentRanks = ____talentRanks_43, -- 1031
		escortAttempt = ____temp_44, -- 1032
		escortVariant = ____temp_45, -- 1033
		talentDeferred = ____temp_0, -- 1034
		talentVitality = ____temp_46, -- 1035
		talentReload = ____temp_47, -- 1036
		talentGuard = ____temp_48, -- 1037
		talentCraft = ____temp_49, -- 1038
		props = ____props_50, -- 1039
		playerX = ____table_escortFailed_1, -- 1040
		playerY = ____table_escortFailed_2, -- 1041
		playerDepth = ____table_escortFailed_3, -- 1042
		gateTick = self.gateTick, -- 1043
		hasBottle = self.hasBottle, -- 1044
		villagePassed = self.passed -- 1045
	} -- 1045
end -- 950
function Play.prototype.submitFeIntent(self, intent) -- 1053
	local kind = intent == nil and "" or intent.kind -- 1054
	if kind == "gateReunionHold" then -- 1054
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1054
			return false -- 1057
		end -- 1057
		local holding = intent.holding == true -- 1059
		self.intentGateReunionHold = holding -- 1060
		if not holding and self.phase == "gate-wait" then -- 1060
			if self.handTicks > 0 then -- 1060
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1063
			end -- 1063
			self.handTicks = 0 -- 1065
			self.handArmed = true -- 1066
		end -- 1066
		return true -- 1068
	end -- 1068
	if kind == "reloadOpen" then -- 1068
		local camp = self.room.campaign -- 1071
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1071
			return false -- 1073
		end -- 1073
		self:beginReload() -- 1075
		return self.reloadOpen -- 1076
	end -- 1076
	if kind == "reloadPathPreview" then -- 1076
		local path = intent.path -- 1079
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1080
	end -- 1080
	if kind == "reloadTapNode" then -- 1080
		local node = intent.node -- 1083
		if type(node) == "number" then -- 1083
			self:reloadTapNode(node) -- 1085
			return true -- 1086
		end -- 1086
		return false -- 1088
	end -- 1088
	if kind == "reloadPathCommit" then -- 1088
		local path = intent.path -- 1091
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1091
			local list = path -- 1093
			local i = 0 -- 1094
			do -- 1094
				i = 0 -- 1095
				while i < #list do -- 1095
					do -- 1095
						if i == 0 and list[i + 1] == RELOAD_START then -- 1095
							goto __continue85 -- 1097
						end -- 1097
						self:reloadTapNode(list[i + 1]) -- 1099
					end -- 1099
					::__continue85:: -- 1099
					i = i + 1 -- 1095
				end -- 1095
			end -- 1095
			return true -- 1101
		end -- 1101
		return false -- 1103
	end -- 1103
	if kind == "reloadCancel" then -- 1103
		self:closeReloadPuzzle() -- 1106
		return true -- 1107
	end -- 1107
	if kind == "craftSubmit" then -- 1107
		local recipeId = intent.recipeId -- 1110
		local requestId = intent.requestId -- 1111
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1111
			return self:craftAtBench(recipeId, requestId) -- 1113
		end -- 1113
		return false -- 1115
	end -- 1115
	if kind == "craftEquip" then -- 1115
		local weaponId = intent.weaponId -- 1118
		if type(weaponId) == "string" then -- 1118
			return self:equipWeapon(weaponId) -- 1120
		end -- 1120
		return false -- 1122
	end -- 1122
	if kind == "craftClose" then -- 1122
		self:closeCraftBench() -- 1125
		return true -- 1126
	end -- 1126
	if kind == "chooseTalent" then -- 1126
		local slot = intent.slot -- 1129
		if type(slot) == "number" then -- 1129
			return self:chooseTalent(slot) -- 1131
		end -- 1131
		return false -- 1133
	end -- 1133
	if kind == "wellPick" then -- 1133
		return self:pickWell() -- 1136
	end -- 1136
	if kind == "museumInteract" then -- 1136
		local target = type(intent.target) == "string" and intent.target or "" -- 1139
		if target == "well_pickup" or target == "well" then -- 1139
			return self:pickWell() -- 1141
		end -- 1141
		if self.room.key ~= "museum" then -- 1141
			return false -- 1144
		end -- 1144
		return self:triggerMuseumIntent(target) -- 1146
	end -- 1146
	return false -- 1148
end -- 1053
function Play.prototype.triggerMuseumIntent(self, target) -- 1152
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1153
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1156
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1157
	if self.phase == "museum-cabinet" then -- 1157
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1157
			self.pendingMuseumIntentTarget = "cabinet" -- 1160
			return true -- 1161
		end -- 1161
	end -- 1161
	if self.phase == "museum-hall" then -- 1161
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1161
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1166
			return true -- 1167
		end -- 1167
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1167
			self.pendingMuseumIntentTarget = "hall" -- 1170
			return true -- 1171
		end -- 1171
	end -- 1171
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1171
		self.pendingMuseumIntentTarget = "lamp" -- 1177
		return true -- 1178
	end -- 1178
	if self.phase == "museum-return" then -- 1178
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1178
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1183
			return true -- 1184
		end -- 1184
	end -- 1184
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1184
		self.pendingMuseumIntentTarget = "done" -- 1188
		return true -- 1189
	end -- 1189
	return false -- 1191
end -- 1152
function Play.prototype.captureCheckpoint(self, id) -- 1195
	local inv = self.run.inventory -- 1196
	self.checkpointSnap = { -- 1197
		id = id, -- 1198
		wood = inv.wood, -- 1199
		bell = inv.bell, -- 1200
		scrap = inv.scrap, -- 1201
		wedge = inv.wedge, -- 1202
		ammo = inv.ammo, -- 1203
		shield = inv.shield, -- 1204
		pass = inv.pass, -- 1205
		quickbelt = inv.quickbelt, -- 1206
		crafted = self.run.story.craftedWeapon, -- 1207
		equipped = self.equippedWeapon, -- 1208
		carry = self.carryOn -- 1209
	} -- 1209
	self.run.story.cp = self.checkpointSnap -- 1211
end -- 1195
function Play.prototype.applyCheckpointSnap(self, id) -- 1215
	local snap = self.run.story.cp -- 1216
	if snap == nil or snap.id ~= id then -- 1216
		return false -- 1218
	end -- 1218
	self.checkpointSnap = snap -- 1220
	local inv = self.run.inventory -- 1221
	inv.wood = snap.wood -- 1222
	inv.bell = snap.bell -- 1223
	inv.scrap = snap.scrap -- 1224
	inv.wedge = snap.wedge -- 1225
	inv.ammo = snap.ammo -- 1226
	inv.shield = snap.shield -- 1227
	inv.pass = snap.pass -- 1228
	inv.quickbelt = snap.quickbelt -- 1229
	self.run.story.craftedWeapon = snap.crafted -- 1230
	self.equippedWeapon = snap.equipped -- 1231
	self.run.story.equippedWeapon = snap.equipped -- 1232
	self.carryOn = snap.carry -- 1233
	self.run.story.carry = snap.carry -- 1234
	self.craftBench.active = false -- 1235
	self:syncCraftBench() -- 1236
	return true -- 1237
end -- 1215
function Play.prototype.restoreStory(self) -- 1240
	local story = self.run.story -- 1241
	if story == nil then -- 1241
		return -- 1243
	end -- 1243
	if story.maxHp > 0 then -- 1243
		self.maxHp = story.maxHp -- 1246
		self.hp = math.max( -- 1247
			1, -- 1247
			math.min(story.hp, story.maxHp) -- 1247
		) -- 1247
	end -- 1247
	self.storyRoute = story.route -- 1249
	self.storySettled = story.settled -- 1250
	self.hpAtGate = story.hpAtGate -- 1251
	self.maxHpAtGate = story.maxHpAtGate -- 1252
	self.handDone = story.handDone -- 1253
	self.lineSaid = story.lineSaid -- 1254
	self.tied = story.handDone -- 1255
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1256
	self.museumReturn = story.museumReturn -- 1257
	story.museumReturn = false -- 1258
	self.escortDone = story.escortDone -- 1259
	self:syncCraftBench() -- 1260
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1260
		self.cartAxle = self.room.cart.endX -- 1262
		self.cartDocked = true -- 1263
	end -- 1263
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1265
	self.waterSeen = story.segments.water_lantern == true -- 1267
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1267
		self:applyCheckpointSnap(self.checkpoint) -- 1270
	end -- 1270
	if self.room.key == "tower" and story.route == "soldier" then -- 1270
		self.carryOn = false -- 1274
		self.run.story.carry = false -- 1275
		self.player.w = SOLDIER_W -- 1276
		self.player.h = SOLDIER_H -- 1277
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1278
		self.partner = { -- 1279
			x = math.max(self.ox + 408, self.player.x - 24), -- 1280
			y = 0, -- 1281
			depth = 0, -- 1282
			depthSpeed = 0, -- 1283
			vx = 0, -- 1284
			vy = 0, -- 1285
			w = CHILD_W, -- 1286
			h = CHILD_H, -- 1287
			onGround = true, -- 1288
			facing = 1, -- 1289
			crouch = false, -- 1290
			rollT = 0, -- 1291
			covered = false, -- 1292
			alive = true -- 1293
		} -- 1293
	end -- 1293
	if self.room.key == "tower" then -- 1293
		if story.segments.tower_door == true then -- 1293
			self:openTowerDoor() -- 1299
		end -- 1299
		self.towerHanded = story.segments.tower_handover == true -- 1301
		self.deskHold = 0 -- 1302
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1302
			self.phase = story.phase -- 1304
			self.phaseTick = story.phaseTick -- 1305
			if story.phase == "tower-knock" then -- 1305
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1307
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1307
				self:writeTowerNames() -- 1309
			end -- 1309
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1309
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1312
				self.player.y = 0 -- 1313
				if story.route == "soldier" and self.partner.alive then -- 1313
					self.partner.x = self.player.x - 28 -- 1315
					self.partner.y = 0 -- 1316
					self.partner.facing = 1 -- 1317
				end -- 1317
			end -- 1317
		end -- 1317
	end -- 1317
	if self.room.key == "prologue" then -- 1317
		local ph = story.phase -- 1324
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1324
			self.phase = ph -- 1326
			self.phaseTick = story.phaseTick -- 1327
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1328
			self.player.y = 0 -- 1329
			self.player.depth = 0 -- 1330
			self.player.vx = 0 -- 1331
			self.partner.x = self.ox + 300 -- 1332
			self.partner.y = 0 -- 1333
			self.partner.depth = 0 -- 1334
			self.partner.vx = 0 -- 1335
			self.partner.alive = true -- 1336
			if ph == "prologue-follow" then -- 1336
				self.partner.crouch = false -- 1338
				self.partner.h = CHILD_H -- 1339
			else -- 1339
				self.partner.crouch = true -- 1341
				self.partner.h = CHILD_CROUCH_H -- 1342
			end -- 1342
			self.cam.x = self.player.x -- 1344
		end -- 1344
		return -- 1346
	end -- 1346
	if self.room.key ~= "gate" then -- 1346
		return -- 1349
	end -- 1349
	local ____temp_51 -- 1351
	if self.room.story == nil then -- 1351
		____temp_51 = nil -- 1351
	else -- 1351
		____temp_51 = self.room.story.gate -- 1351
	end -- 1351
	local g = ____temp_51 -- 1351
	if g == nil then -- 1351
		return -- 1353
	end -- 1353
	if story.phase == "gate-send" then -- 1353
		self.phase = "gate-send" -- 1357
		self.gateTick = g.holdTicks -- 1358
		self.gateSpawned = 4 -- 1359
		self.enemies = {} -- 1360
		self.player.x = self.ox + g.doorX - 40 -- 1361
		self.player.y = 0 -- 1362
		self.player.depth = 0 -- 1363
		self.player.vx = 0 -- 1364
		self.player.vy = 0 -- 1365
		self.player.onGround = true -- 1366
		self.partner.x = self.ox + g.waitX -- 1367
		self.partner.y = 0 -- 1368
		self.partner.depth = 0 -- 1369
		self.partner.alive = true -- 1370
		self.cam.x = self.player.x -- 1371
		self.handTicks = 0 -- 1372
		self.handArmed = false -- 1373
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1374
		return -- 1375
	end -- 1375
	if not story.settled then -- 1375
		return -- 1378
	end -- 1378
	self.gateTick = g.holdTicks -- 1381
	self.gateSpawned = 4 -- 1382
	self.enemies = {} -- 1383
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1383
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1385
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1386
		self:swapToChild(g.doorX + 30) -- 1387
		self.countPrevMove = 0 -- 1388
		self.countArmed = false -- 1389
		return -- 1390
	end -- 1390
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1390
		self.phase = story.phase -- 1393
		self.countTick = ____exports.GATE_COUNT_END -- 1394
		self.phaseTick = story.phaseTick -- 1395
		self:swapToChild(g.doorX + 30) -- 1396
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1397
			0, -- 1397
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1397
		) -- 1397
		self.handArmed = false -- 1398
	end -- 1398
end -- 1240
function Play.prototype.buildWorld(self) -- 1403
	local room = self.room -- 1404
	self.boxes = {} -- 1405
	self.floors = {} -- 1406
	local i = 0 -- 1407
	do -- 1407
		i = 0 -- 1408
		while i < #room.floors do -- 1408
			local f = room.floors[i + 1] -- 1409
			local ____self_floors_52 = self.floors -- 1409
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1410
			i = i + 1 -- 1408
		end -- 1408
	end -- 1408
	do -- 1408
		i = 0 -- 1412
		while i < #room.solids do -- 1412
			local s = room.solids[i + 1] -- 1413
			if not s.decorative then -- 1413
				local ____self_boxes_64 = self.boxes -- 1419
				local ____s_x_55 = s.x -- 1420
				local ____temp_56 = s.x + s.w -- 1420
				local ____s_y_57 = s.y -- 1420
				local ____temp_58 = s.y + s.h -- 1420
				local ____temp_53 -- 1421
				if room.depth == nil then -- 1421
					____temp_53 = nil -- 1421
				else -- 1421
					____temp_53 = s.depth -- 1421
				end -- 1421
				local ____temp_59 = s.passable == true -- 1422
				local ____s_label_60 = s.label -- 1422
				local ____s_id_61 = s.id -- 1423
				local ____temp_62 = s.soft == true -- 1423
				local ____temp_63 = s.hidden == true -- 1423
				local ____temp_54 -- 1424
				if s.breakable == nil then -- 1424
					____temp_54 = nil -- 1424
				else -- 1424
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1424
				end -- 1424
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1419
					x0 = ____s_x_55, -- 1420
					x1 = ____temp_56, -- 1420
					y0 = ____s_y_57, -- 1420
					y1 = ____temp_58, -- 1420
					depth = ____temp_53, -- 1421
					passable = ____temp_59, -- 1422
					label = ____s_label_60, -- 1422
					id = ____s_id_61, -- 1423
					soft = ____temp_62, -- 1423
					hidden = ____temp_63, -- 1423
					breakable = ____temp_54, -- 1424
					interact = s.interact -- 1425
				} -- 1425
			end -- 1425
			i = i + 1 -- 1412
		end -- 1412
	end -- 1412
	local arch = room.arch -- 1429
	if arch.h > 0 then -- 1429
		local bottom = arch.y + arch.h -- 1431
		local ____self_boxes_65 = self.boxes -- 1431
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1432
			x0 = arch.x0, -- 1432
			x1 = arch.x1, -- 1432
			y0 = bottom, -- 1432
			y1 = bottom + (arch.thickness or 1), -- 1432
			depth = room.depth, -- 1433
			label = arch.label -- 1433
		} -- 1433
	end -- 1433
	do -- 1433
		i = 0 -- 1435
		while i < #room.stairs do -- 1435
			local st = room.stairs[i + 1] -- 1436
			local n = st.steps + 1 -- 1437
			local stepW = (st.x1 - st.x0) / n -- 1438
			local k = 0 -- 1439
			do -- 1439
				k = 0 -- 1440
				while k < n do -- 1440
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1441
					local x0 = st.x0 + stepW * k -- 1442
					local ____self_boxes_69 = self.boxes -- 1445
					local ____temp_67 = x0 + stepW -- 1446
					local ____temp_68 = -8 -- 1446
					local ____temp_66 -- 1447
					if room.depth == nil then -- 1447
						____temp_66 = nil -- 1447
					else -- 1447
						____temp_66 = st.depth -- 1447
					end -- 1447
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1445
						x0 = x0, -- 1446
						x1 = ____temp_67, -- 1446
						y0 = ____temp_68, -- 1446
						y1 = y, -- 1446
						depth = ____temp_66, -- 1447
						passable = true, -- 1448
						crouchStep = st.crouchStep -- 1448
					} -- 1448
					k = k + 1 -- 1440
				end -- 1440
			end -- 1440
			i = i + 1 -- 1435
		end -- 1435
	end -- 1435
end -- 1403
function Play.prototype.setupCampaign(self) -- 1458
	local wr = self.room -- 1459
	local c = wr.campaign -- 1460
	if c == nil then -- 1460
		return -- 1462
	end -- 1462
	self.roomStartTick = self.run.ticks -- 1464
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1464
		self.run.joined = true -- 1468
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1468
		local ____self_run_74 = self.run -- 1471
		local ____temp_73 -- 1471
		if wr.key == "s2-drygoods" then -- 1471
			local ____temp_72 = self.run.route ~= "drygoods" -- 1472
			if not ____temp_72 then -- 1472
				local ____opt_70 = self.run.props.s2_board -- 1472
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1472
			end -- 1472
			____temp_73 = ____temp_72 -- 1472
		else -- 1472
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1473
		end -- 1473
		____self_run_74.joined = ____temp_73 -- 1471
	end -- 1471
	local x = wr.minX + 60 -- 1475
	local y = 0 -- 1476
	local depth = 0 -- 1477
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1477
		x = wr.minX + 210 -- 1479
		depth = -32 -- 1480
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1480
		x = wr.minX + 40 -- 1482
		y = 32 -- 1483
		depth = 32 -- 1484
	end -- 1484
	self.player = { -- 1486
		x = x, -- 1487
		y = y, -- 1487
		depth = depth, -- 1487
		depthSpeed = 0, -- 1487
		vx = 0, -- 1487
		vy = 0, -- 1487
		w = SOLDIER_W, -- 1488
		h = SOLDIER_H, -- 1488
		onGround = y <= 0, -- 1488
		facing = 1, -- 1488
		crouch = false, -- 1488
		rollT = 0, -- 1488
		covered = false, -- 1488
		alive = true -- 1488
	} -- 1488
	self.coyoteT = 0 -- 1490
	self.jumpBufT = 0 -- 1491
	self.playerJumped = false -- 1492
	self.jumpCutActive = false -- 1493
	self.partner = { -- 1494
		x = x + 60, -- 1495
		y = y, -- 1495
		depth = depth, -- 1495
		depthSpeed = 0, -- 1495
		vx = 0, -- 1495
		vy = 0, -- 1495
		w = CHILD_W, -- 1496
		h = CHILD_H, -- 1496
		onGround = y <= 0, -- 1496
		facing = 1, -- 1496
		crouch = false, -- 1496
		rollT = 0, -- 1496
		covered = false, -- 1496
		alive = true -- 1496
	} -- 1496
	self.cam.x = x -- 1498
	self.cam.y = y + CAM_LOOK_UP -- 1499
	self.phase = "run" -- 1500
	self.hp = self.maxHp -- 1501
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1501
		if self.run.story.talents == nil then -- 1501
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1504
		end -- 1504
		local st = self.run.story.talents -- 1506
		local variants = ESCORT_VARIANTS[wr.key] -- 1507
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1507
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1509
		else -- 1509
			st.variant = 0 -- 1511
		end -- 1511
		if wr.key == "escort3" then -- 1511
			if st.room ~= "escort3" then -- 1511
				st.room = "escort3" -- 1517
				st.deferred = true -- 1518
				st.offers = {} -- 1519
			end -- 1519
		else -- 1519
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1522
		end -- 1522
	end -- 1522
	self:buildEnemies() -- 1525
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1526
	local i = 0 -- 1527
	do -- 1527
		i = 0 -- 1528
		while i < #self.boxes do -- 1528
			do -- 1528
				local b = self.boxes[i + 1] -- 1529
				if b.id == nil then -- 1529
					goto __continue160 -- 1531
				end -- 1531
				local st = self.run.props[b.id] -- 1533
				if st ~= nil then -- 1533
					b.broken = st.broken -- 1535
					local ____temp_75 -- 1536
					if b.breakable == nil then -- 1536
						____temp_75 = nil -- 1536
					else -- 1536
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1536
					end -- 1536
					b.breakable = ____temp_75 -- 1536
					b.hidden = b.hidden == true and st.revealed ~= true -- 1537
					if b.hidden then -- 1537
						b.broken = true -- 1539
					end -- 1539
				elseif b.hidden == true then -- 1539
					b.broken = true -- 1543
				end -- 1543
			end -- 1543
			::__continue160:: -- 1543
			i = i + 1 -- 1528
		end -- 1528
	end -- 1528
	if wr.cart.bodyW > 0 then -- 1528
		self.cartAxle = wr.cart.startX -- 1547
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1547
			self.cartAxle = wr.cart.endX -- 1549
			self.cartDocked = true -- 1550
		end -- 1550
	end -- 1550
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1553
end -- 1458
function Play.prototype.log(self, line) -- 1556
	local ____self_run_log_76 = self.run.log -- 1556
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1557
	if #self.run.log > 120 then -- 1557
		table.remove(self.run.log, 1) -- 1559
	end -- 1559
end -- 1556
function Play.prototype.buildEnemies(self) -- 1563
	self.enemies = {} -- 1564
	if self.isCampaign then -- 1564
		local variants = ESCORT_VARIANTS[self.room.key] -- 1566
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1567
		local ____useVariant_80 -- 1572
		if useVariant then -- 1572
			local ____temp_79 = #variants - 1 -- 1573
			local ____opt_77 = self.run.story.talents -- 1573
			____useVariant_80 = math.max( -- 1573
				0, -- 1573
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1573
			) -- 1573
		else -- 1573
			____useVariant_80 = 0 -- 1574
		end -- 1574
		local vIdx = ____useVariant_80 -- 1572
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1575
		local i = 0 -- 1576
		do -- 1576
			i = 0 -- 1577
			while i < #spawnList do -- 1577
				local sp = spawnList[i + 1] -- 1578
				local kind = sp.kind or "gunner" -- 1579
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1580
				local sx = useVariant and self.ox + sp.x or sp.x -- 1581
				local ____self_enemies_81 = self.enemies -- 1581
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1582
					x = sx, -- 1583
					y = sp.y, -- 1583
					depth = sp.depth, -- 1583
					w = 26, -- 1583
					h = sp.h, -- 1583
					alive = true, -- 1583
					hitT = 0, -- 1583
					warnT = 0, -- 1583
					fireCd = 40, -- 1583
					kind = kind, -- 1584
					shieldHp = hp, -- 1584
					shieldHpMax = hp, -- 1584
					drop = sp.drop or "none", -- 1584
					homeX = sx, -- 1585
					swingT = 0, -- 1585
					awake = false, -- 1585
					squad = i -- 1585
				} -- 1585
				i = i + 1 -- 1577
			end -- 1577
		end -- 1577
		return -- 1588
	end -- 1588
	if self.room.key == "checkpoint" then -- 1588
		local ____self_enemies_82 = self.enemies -- 1588
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1591
			x = self.ox + 430, -- 1591
			y = 0, -- 1591
			w = 26, -- 1591
			h = 84, -- 1591
			alive = true, -- 1591
			hitT = 0, -- 1591
			warnT = 0, -- 1591
			fireCd = 0 -- 1591
		} -- 1591
		local ____self_enemies_83 = self.enemies -- 1591
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1592
			x = self.ox + 505, -- 1592
			y = 0, -- 1592
			w = 26, -- 1592
			h = 84, -- 1592
			alive = true, -- 1592
			hitT = 0, -- 1592
			warnT = 0, -- 1592
			fireCd = 0 -- 1592
		} -- 1592
		return -- 1593
	end -- 1593
	if self.room.key == "street" then -- 1593
		local ____self_enemies_84 = self.enemies -- 1593
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1597
			x = self.ox + 340, -- 1597
			y = 0, -- 1597
			w = 26, -- 1597
			h = 84, -- 1597
			alive = true, -- 1597
			hitT = 0, -- 1597
			warnT = 0, -- 1597
			fireCd = 0 -- 1597
		} -- 1597
		local ____self_enemies_85 = self.enemies -- 1597
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1598
			x = self.ox + 560, -- 1598
			y = 0, -- 1598
			w = 26, -- 1598
			h = 84, -- 1598
			alive = true, -- 1598
			hitT = 0, -- 1598
			warnT = 0, -- 1598
			fireCd = 0 -- 1598
		} -- 1598
	end -- 1598
end -- 1563
function Play.prototype.emit(self, name, data) -- 1604
	local ____self_events_86 = self.events -- 1604
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1605
	self.eventSeq = self.eventSeq + 1 -- 1606
	if #self.events > 256 then -- 1606
		table.remove(self.events, 1) -- 1608
	end -- 1608
end -- 1604
function Play.prototype.drainEvents(self) -- 1616
	local out = self.events -- 1617
	self.events = {} -- 1618
	return out -- 1619
end -- 1616
function Play.prototype.adoptEvents(self, events) -- 1628
	if #events == 0 then -- 1628
		return -- 1630
	end -- 1630
	local keep = {} -- 1632
	local i = 0 -- 1633
	do -- 1633
		i = 0 -- 1634
		while i < #events do -- 1634
			do -- 1634
				local e = events[i + 1] -- 1635
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1635
					goto __continue181 -- 1637
				end -- 1637
				keep[#keep + 1] = e -- 1639
			end -- 1639
			::__continue181:: -- 1639
			i = i + 1 -- 1634
		end -- 1634
	end -- 1634
	if #keep == 0 then -- 1634
		return -- 1642
	end -- 1642
	self.events = __TS__ArrayConcat(keep, self.events) -- 1644
	do -- 1644
		i = 0 -- 1645
		while i < #self.events do -- 1645
			self.events[i + 1].seq = i -- 1646
			i = i + 1 -- 1645
		end -- 1645
	end -- 1645
	self.eventSeq = #self.events -- 1648
end -- 1628
function Play.prototype.talentRank(self, talent) -- 1651
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1651
		return self.run.story.talents.ranks[talent] or 0 -- 1653
	end -- 1653
	return 0 -- 1655
end -- 1651
function Play.prototype.reloadNeedTicks(self) -- 1659
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1660
end -- 1659
function Play.prototype.getStoryTalentOffers(self) -- 1664
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1664
		return {} -- 1666
	end -- 1666
	local st = self.run.story.talents -- 1668
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1669
end -- 1664
function Play.prototype.getStoryTalentRanks(self) -- 1673
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1673
		return nil -- 1675
	end -- 1675
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1677
end -- 1673
function Play.prototype.getEscortAttempt(self) -- 1681
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1682
end -- 1681
function Play.prototype.chooseTalent(self, slot) -- 1685
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1685
		return false -- 1687
	end -- 1687
	local st = self.run.story.talents -- 1689
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1690
	if st == nil or talent == nil then -- 1690
		return false -- 1692
	end -- 1692
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1694
	st.offers = {} -- 1695
	self.talentModalActive = false -- 1696
	local extraMsg = "" -- 1697
	if talent == "vitality" then -- 1697
		self.maxHp = self.maxHp + 1 -- 1699
		self.hp = self.hp + 1 -- 1700
		self.run.story.maxHp = self.maxHp -- 1701
		self.run.story.hp = self.hp -- 1702
	elseif talent == "salvage" then -- 1702
		local inv = self.run.inventory -- 1704
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1704
			inv.wood = inv.wood + 1 -- 1706
			extraMsg = " · 得木纹筹×1" -- 1707
		else -- 1707
			inv.bell = inv.bell + 1 -- 1709
			extraMsg = " · 得铃纹筹×1" -- 1710
		end -- 1710
		self:syncCraftBench() -- 1712
	end -- 1712
	self.sessionDirty = true -- 1714
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1715
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1716
	return true -- 1717
end -- 1685
function Play.prototype.beginReload(self) -- 1724
	self.reloadT = self:reloadTicks() -- 1725
	local camp = self.room.campaign -- 1726
	if camp ~= nil and camp.reloadPuzzle == true then -- 1726
		self:openReloadPuzzle() -- 1728
	end -- 1728
end -- 1724
function Play.prototype.openReloadPuzzle(self) -- 1733
	self.jumpBufT = 0 -- 1734
	self.reloadOpen = true -- 1735
	self.reloadAnswerTicks = 0 -- 1736
	self.reloadWorldTicks = 0 -- 1737
	self.reloadPath = {RELOAD_START} -- 1738
	self.reloadPendingEffect = "" -- 1739
	self.reloadTryCount = self.reloadTryCount + 1 -- 1740
	self:emit( -- 1741
		"reloadOpen", -- 1741
		{ -- 1741
			tryCount = self.reloadTryCount, -- 1741
			needTicks = self:reloadNeedTicks() -- 1741
		} -- 1741
	) -- 1741
end -- 1733
function Play.prototype.closeReloadPuzzle(self) -- 1745
	self.reloadOpen = false -- 1746
	self.reloadAnswerTicks = 0 -- 1747
	self.reloadWorldTicks = 0 -- 1748
	self.reloadPath = {RELOAD_START} -- 1749
	self.reloadPendingEffect = "" -- 1750
end -- 1745
function Play.prototype.reloadTapNode(self, node) -- 1757
	if not self.reloadOpen then -- 1757
		return -- 1759
	end -- 1759
	local path = self.reloadPath -- 1761
	local last = path[#path] -- 1762
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1762
		self.reloadPath = {RELOAD_START} -- 1764
		self:emit("reloadInvalid", {node = node, at = last}) -- 1765
		return -- 1766
	end -- 1766
	path[#path + 1] = node -- 1768
	if node ~= RELOAD_TARGET then -- 1768
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1770
		return -- 1771
	end -- 1771
	if not reloadPathValid(path) then -- 1771
		self.reloadPath = {RELOAD_START} -- 1774
		self:emit("reloadInvalid", {node = node, at = last}) -- 1775
		return -- 1776
	end -- 1776
	self.reloadPendingEffect = reloadEffectOf(path) -- 1778
	self.reloadOpen = false -- 1779
	self.reloadT = 0 -- 1780
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1781
	self:flashSet( -- 1784
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1784
		1.4 -- 1784
	) -- 1784
end -- 1757
function Play.prototype.consumeReloadEffect(self) -- 1788
	local e = self.reloadPendingEffect -- 1789
	if e ~= "" then -- 1789
		self.reloadPendingEffect = "" -- 1791
	end -- 1791
	return e -- 1793
end -- 1788
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1800
	if count == nil then -- 1800
		count = 1 -- 1800
	end -- 1800
	if delayTicks == nil then -- 1800
		delayTicks = 60 -- 1800
	end -- 1800
	local best = -1 -- 1801
	local bestD = 1000000000 -- 1802
	local i = 0 -- 1803
	local woken = {} -- 1804
	local n = 0 -- 1805
	while n < count do -- 1805
		best = -1 -- 1807
		bestD = 1000000000 -- 1808
		do -- 1808
			i = 0 -- 1809
			while i < #self.enemies do -- 1809
				do -- 1809
					if woken[i] == true then -- 1809
						goto __continue215 -- 1811
					end -- 1811
					local e = self.enemies[i + 1] -- 1813
					if not e.alive then -- 1813
						goto __continue215 -- 1815
					end -- 1815
					local d = math.abs(e.x - from.x) -- 1817
					if d < bestD then -- 1817
						bestD = d -- 1819
						best = i -- 1820
					end -- 1820
				end -- 1820
				::__continue215:: -- 1820
				i = i + 1 -- 1809
			end -- 1809
		end -- 1809
		if best < 0 then -- 1809
			break -- 1824
		end -- 1824
		woken[best] = true -- 1826
		local e = self.enemies[best + 1] -- 1827
		e.awake = true -- 1828
		e.warnT = 0 -- 1829
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1830
		n = n + 1 -- 1831
	end -- 1831
	if n == 0 then -- 1831
		return -- 1834
	end -- 1834
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1836
end -- 1800
function Play.prototype.reloadTicks(self) -- 1839
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1840
end -- 1839
function Play.prototype.update(self, dt, input) -- 1843
	self:syncCraftBench() -- 1844
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1844
		self:closeCraftBench() -- 1846
		return -- 1847
	end -- 1847
	if input.pause.pressed then -- 1847
		self.paused = not self.paused -- 1850
	end -- 1850
	if self.flashT > 0 then -- 1850
		self.flashT = self.flashT - dt -- 1853
		if self.flashT <= 0 then -- 1853
			self.flash = "" -- 1855
		end -- 1855
	end -- 1855
	if self.traceT > 0 then -- 1855
		self.traceT = self.traceT - dt -- 1859
		if self.traceT <= 0 then -- 1859
			self.trace = nil -- 1861
		end -- 1861
	end -- 1861
	if self.paused then -- 1861
		self:updateCamera(dt) -- 1865
		return -- 1866
	end -- 1866
	if self.escortFailed then -- 1866
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1870
		self:updateCamera(dt) -- 1871
		return -- 1872
	end -- 1872
	if self.craftBench.active then -- 1872
		self:updateCamera(dt) -- 1877
		return -- 1878
	end -- 1878
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1878
		self:updateCamera(dt) -- 1882
		return -- 1883
	end -- 1883
	if self.reloadOpen then -- 1883
		local needTicks = self:reloadNeedTicks() -- 1889
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1890
		if self.reloadAnswerTicks > needTicks then -- 1890
			self.reloadOpen = false -- 1892
			self.reloadPendingEffect = "" -- 1893
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1894
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1895
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1895
			self:updateCamera(dt) -- 1897
			return -- 1898
		else -- 1898
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1900
		end -- 1900
	end -- 1900
	self.ticks = self.ticks + 1 -- 1904
	if self.invulnT > 0 then -- 1904
		self.invulnT = self.invulnT - 1 -- 1908
	end -- 1908
	if self.isCampaign then -- 1908
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1908
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1911
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1912
	end -- 1912
	local p = self.player -- 1914
	self:stepPlayer(p, dt, input) -- 1915
	self:refreshCover(p, input) -- 1917
	if self.carryOn then -- 1917
		self:carryPose() -- 1919
	end -- 1919
	if self.isCampaign then -- 1919
		self:stepCampaign(dt, input) -- 1922
		if not self.carryOn then -- 1922
			self:stepCampaignPartner(dt) -- 1924
		end -- 1924
	end -- 1924
	self:stepEnemies(dt, input) -- 1929
	if not self.isCampaign then -- 1929
		self:stepStory(dt, input) -- 1931
		self:stepEscort(dt, input) -- 1932
		self:stepVillage(dt, input) -- 1933
		self:stepChase(dt, input) -- 1934
		self:stepInteract(dt, input) -- 1935
	end -- 1935
	self:updateGate() -- 1937
	self:updateCamera(dt) -- 1938
	self:syncStory() -- 1940
end -- 1843
function Play.prototype.needsCrouch(self, a) -- 1944
	for ____, box in ipairs(self.boxes) do -- 1945
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1945
			return true -- 1950
		end -- 1950
	end -- 1950
	return false -- 1953
end -- 1944
function Play.prototype.coverAt(self, a) -- 1960
	local best = nil -- 1961
	local bestGap = 24 -- 1962
	local half = a.w / 2 -- 1963
	local i = 0 -- 1964
	do -- 1964
		i = 0 -- 1965
		while i < #self.boxes do -- 1965
			do -- 1965
				local b = self.boxes[i + 1] -- 1966
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1966
					goto __continue249 -- 1968
				end -- 1968
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1968
					goto __continue249 -- 1971
				end -- 1971
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1973
				if gap < bestGap then -- 1973
					bestGap = gap -- 1975
					best = b -- 1976
				end -- 1976
			end -- 1976
			::__continue249:: -- 1976
			i = i + 1 -- 1965
		end -- 1965
	end -- 1965
	return best -- 1979
end -- 1960
function Play.prototype.nearCover(self, a) -- 1982
	return self:coverAt(a) ~= nil -- 1983
end -- 1982
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1987
	if enemy == nil then -- 1987
		return false -- 1989
	end -- 1989
	local fromRight = enemy.x >= a.x -- 1991
	local edge = fromRight and b.x0 or b.x1 -- 1992
	local ____fromRight_89 -- 1993
	if fromRight then -- 1993
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 1993
	else -- 1993
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 1994
	end -- 1994
	local between = ____fromRight_89 -- 1993
	local separation = enemy.x - a.x -- 1995
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 1996
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 1997
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 1998
end -- 1987
function Play.prototype.nearestEnemy(self, a) -- 2001
	local best -- 2002
	local bestD = 1000000000 -- 2003
	local i = 0 -- 2004
	do -- 2004
		i = 0 -- 2005
		while i < #self.enemies do -- 2005
			do -- 2005
				local e = self.enemies[i + 1] -- 2006
				if not e.alive then -- 2006
					goto __continue258 -- 2008
				end -- 2008
				local d = math.abs(e.x - a.x) -- 2010
				if d < bestD then -- 2010
					bestD = d -- 2012
					best = e -- 2013
				end -- 2013
			end -- 2013
			::__continue258:: -- 2013
			i = i + 1 -- 2005
		end -- 2005
	end -- 2005
	return best -- 2016
end -- 2001
function Play.prototype.refreshCover(self, a, input) -- 2020
	if self.childMode then -- 2020
		self.coverNear = false -- 2022
		self.coverHug = false -- 2023
		self.coverEntity = "" -- 2024
		self.coverBlocking = false -- 2025
		a.covered = false -- 2026
		return -- 2027
	end -- 2027
	local b = self:coverAt(a) -- 2029
	self.coverNear = b ~= nil -- 2030
	a.covered = self.coverNear and input.cover.held -- 2031
	self.coverHug = a.covered -- 2032
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2033
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2034
		b, -- 2034
		a, -- 2034
		self:nearestEnemy(a) -- 2034
	) -- 2034
end -- 2020
function Play.prototype.cartHandleInReach(self, a) -- 2038
	if a == nil then -- 2038
		a = self.player -- 2038
	end -- 2038
	local c = self.room.cart -- 2039
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2039
		return false -- 2041
	end -- 2041
	local handleX = self.cartAxle + c.handleOffset -- 2043
	local ____table_childMode_90 -- 2044
	if self.childMode then -- 2044
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2045
	else -- 2045
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2046
	end -- 2046
	local depthOk = ____table_childMode_90 -- 2044
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2047
end -- 2038
function Play.prototype.nearLowLedge(self, a, facing) -- 2052
	if facing == nil then -- 2052
		facing = a.facing -- 2052
	end -- 2052
	local reach = 26 -- 2053
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2054
	local x1 = x0 + reach -- 2055
	local i = 0 -- 2056
	do -- 2056
		i = 0 -- 2057
		while i < #self.boxes do -- 2057
			do -- 2057
				local b = self.boxes[i + 1] -- 2058
				if b.passable or b.broken or b.hidden or b.soft then -- 2058
					goto __continue267 -- 2059
				end -- 2059
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2059
					goto __continue267 -- 2061
				end -- 2061
				local rise = b.y1 - a.y -- 2063
				if rise > 0 and rise <= LEDGE_RISE then -- 2063
					return true -- 2065
				end -- 2065
			end -- 2065
			::__continue267:: -- 2065
			i = i + 1 -- 2057
		end -- 2057
	end -- 2057
	return false -- 2068
end -- 2052
function Play.prototype.stepPlayer(self, a, dt, input) -- 2071
	a.depthSpeed = 0 -- 2072
	if not a.alive then -- 2072
		return -- 2074
	end -- 2074
	local isChild = self.childMode -- 2076
	local lowArch = isChild and self:needsCrouch(a) -- 2078
	if self:storyLocked() then -- 2078
		a.vx = 0 -- 2081
		a.crouch = isChild and lowArch -- 2082
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2083
		self.coyoteT = 0 -- 2084
		self.jumpBufT = 0 -- 2085
		self.playerJumped = false -- 2086
		self.jumpCutActive = false -- 2087
		self:fallY(a, dt) -- 2088
		return -- 2089
	end -- 2089
	if not isChild and self.escort.state == "calming" then -- 2089
		a.crouch = false -- 2093
		a.h = SOLDIER_H -- 2094
		a.vx = 0 -- 2095
		self.coyoteT = 0 -- 2096
		self.jumpBufT = 0 -- 2097
		self.playerJumped = false -- 2098
		self.jumpCutActive = false -- 2099
		self:fallY(a, dt) -- 2100
		return -- 2101
	end -- 2101
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2103
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2104
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2105
	local nearCover = not isChild and self:nearCover(a) -- 2106
	a.covered = nearCover and input.cover.held -- 2107
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2109
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2110
	if a.onGround then -- 2110
		self.coyoteT = 0.09 -- 2114
		self.playerJumped = false -- 2115
		self.jumpCutActive = false -- 2116
	else -- 2116
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2118
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2118
			self.jumpCutActive = true -- 2120
		end -- 2120
	end -- 2120
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2120
		self.jumpBufT = 0 -- 2124
	elseif input.jump.pressed then -- 2124
		self.jumpBufT = 0.1 -- 2126
		self.bufferedJumpReleased = input.jump.released -- 2127
	else -- 2127
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2129
		if self.jumpBufT > 0 and input.jump.released then -- 2129
			self.bufferedJumpReleased = true -- 2130
		end -- 2130
	end -- 2130
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2130
		a.rollT = 0 -- 2135
	end -- 2135
	if a.rollT > 0 then -- 2135
		if a.rollT <= 0.075 then -- 2135
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2135
				a.rollT = 0 -- 2139
				self.jumpBufT = 0 -- 2140
				self:shoot(a) -- 2141
				return -- 2142
			end -- 2142
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2142
				a.rollT = 0 -- 2145
				a.vy = SOLDIER_JUMP -- 2146
				a.onGround = false -- 2147
				self.coyoteT = 0 -- 2148
				self.jumpBufT = 0 -- 2149
				self.playerJumped = true -- 2150
				self.jumpCutActive = self.bufferedJumpReleased -- 2151
				self:flashSet("翻上去", 0.3) -- 2152
				return -- 2153
			end -- 2153
		end -- 2153
		local rollStep = math.min(dt, a.rollT) -- 2156
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2157
		local curveMul = 1.28 - 0.56 * progress -- 2158
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2159
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2160
		a.vx = a.facing * rollSpd * curveMul -- 2161
		self:slideX(a, a.vx * rollStep) -- 2162
		self:fallY(a, dt, true) -- 2163
		if a.rollT <= 0 then -- 2163
			self:flashSet("翻滚结束", 0.5) -- 2165
		end -- 2165
		return -- 2167
	end -- 2167
	if not isChild and self.jumpBufT > 0 then -- 2167
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2171
		local vault = self:nearLowLedge(a, facing) -- 2172
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2173
		if canVault then -- 2173
			a.facing = facing -- 2175
			self.jumpBufT = 0 -- 2176
			a.vy = SOLDIER_JUMP -- 2177
			a.onGround = false -- 2178
			self.coyoteT = 0 -- 2179
			self.playerJumped = true -- 2180
			self.jumpCutActive = self.bufferedJumpReleased -- 2181
			self:flashSet("翻上去", 0.3) -- 2182
			return -- 2183
		end -- 2183
		if a.onGround then -- 2183
			a.facing = facing -- 2186
			self.jumpBufT = 0 -- 2187
			a.rollT = ROLL_TIME -- 2188
			self:flashSet("翻滚", 0.3) -- 2189
			return -- 2190
		end -- 2190
	end -- 2190
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2194
	if isChild then -- 2194
		if input.cover.held then -- 2194
			speed = CHILD_SLOW -- 2197
		end -- 2197
		if a.crouch then -- 2197
			speed = CHILD_SLOW -- 2200
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2200
			speed = CHILD_SPEED * 1.22 -- 2204
		end -- 2204
	else -- 2204
		if self:isEscortRoom() then -- 2204
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2208
		end -- 2208
		if a.covered then -- 2208
			speed = speed * 0.45 -- 2211
		end -- 2211
	end -- 2211
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2216
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2217
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2219
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2220
	if dir ~= 0 then -- 2220
		a.facing = dir > 0 and 1 or -1 -- 2222
	end -- 2222
	local targetVx = dir * speed * diagonal -- 2225
	if handsBusy then -- 2225
		a.vx = 0 -- 2227
	elseif dir ~= 0 then -- 2227
		local reversing = a.vx * targetVx < -1 -- 2229
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2230
		local maxStep = speed / rampTime * dt -- 2231
		local diffVx = targetVx - a.vx -- 2232
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2233
	else -- 2233
		local stopTime = a.onGround and 0.04 or 0.08 -- 2235
		local maxDecel = speed / stopTime * dt -- 2236
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2237
	end -- 2237
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2241
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2241
		a.vy = CHILD_JUMP -- 2243
		a.onGround = false -- 2244
		self.coyoteT = 0 -- 2245
		self.jumpBufT = 0 -- 2246
		self.playerJumped = true -- 2247
		self.jumpCutActive = self.bufferedJumpReleased -- 2248
		self:flashSet("跳", 0.25) -- 2249
	end -- 2249
	local previousDepth = a.depth -- 2253
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2254
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2255
	self:slideX(a, a.vx * dt) -- 2256
	self:fallY(a, dt, true) -- 2257
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2257
		self:shoot(a) -- 2261
	end -- 2261
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2264
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2265
	if ____temp_93 then -- 2265
		local ____opt_91 = self.room.campaign -- 2265
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2265
	end -- 2265
	if ____temp_93 and wantManualReload then -- 2265
		input.uiRightPressed = false -- 2267
		self:beginReload() -- 2268
	end -- 2268
end -- 2071
function Play.prototype.stepPartner(self, p, dt) -- 2273
	local a = self.partner -- 2274
	if not a.alive then -- 2274
		return -- 2276
	end -- 2276
	a.crouch = false -- 2278
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2279
	a.vx = 0 -- 2280
	a.depthSpeed = 0 -- 2281
	self:fallY(a, dt) -- 2282
end -- 2273
function Play.prototype.stepEscort(self, dt, input) -- 2289
	local a = self.partner -- 2290
	a.depthSpeed = 0 -- 2291
	if not a.alive then -- 2291
		return -- 2293
	end -- 2293
	if self.room.key == "gatepath" then -- 2293
		if self.carryOn then -- 2293
			return -- 2298
		end -- 2298
		local p = self.player -- 2301
		a.depth = p.depth -- 2302
		a.facing = p.facing -- 2303
		a.crouch = false -- 2304
		a.h = CHILD_H -- 2305
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2306
		a.y = p.y -- 2307
		a.vy = 0 -- 2308
		a.vx = p.vx -- 2309
		a.onGround = p.onGround -- 2310
		return -- 2311
	end -- 2311
	if not self:escortOn() then -- 2311
		a.vx = 0 -- 2314
		self:fallY(a, dt) -- 2315
		return -- 2316
	end -- 2316
	local p = self.player -- 2318
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2319
	local hadKnock1 = self.escort.knock1 -- 2320
	local hadKnock2 = self.escort.knock2 -- 2321
	self.calmConsumed = self.escort:update( -- 2322
		input, -- 2322
		p.x, -- 2322
		p.facing, -- 2322
		a.x, -- 2322
		dist -- 2322
	) -- 2322
	if not hadKnock1 and self.escort.knock1 then -- 2322
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2325
	end -- 2325
	if not hadKnock2 and self.escort.knock2 then -- 2325
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2328
	end -- 2328
	a.crouch = self.escort.crouchPose -- 2330
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2331
	if not self.escort.stopped then -- 2331
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2333
		local previousDepth = a.depth -- 2334
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2335
		local distance = math.max( -- 2336
			-travel, -- 2336
			math.min(travel, targetDepth - previousDepth) -- 2336
		) -- 2336
		self:slideDepth(a, distance) -- 2337
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2338
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2338
			a.vy = CHILD_JUMP -- 2340
			a.onGround = false -- 2341
		end -- 2341
	end -- 2341
	local dir = self.escort:moveDir(a.x) -- 2344
	a.vx = dir * CHILD_SPEED -- 2345
	if dir ~= 0 then -- 2345
		a.facing = dir -- 2347
		local before = a.x -- 2348
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2349
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2349
			a.vy = CHILD_JUMP -- 2352
			a.onGround = false -- 2353
		end -- 2353
	end -- 2353
	self:fallY(a, dt) -- 2356
end -- 2289
function Play.prototype.escortOn(self) -- 2360
	if self.room.key == "checkpoint" then -- 2360
		return true -- 2362
	end -- 2362
	if self.room.key == "gatepath" then -- 2362
		return true -- 2365
	end -- 2365
	if self.room.key == "prologue" then -- 2365
		return self.phase == "prologue-follow" -- 2368
	end -- 2368
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2368
		return true -- 2372
	end -- 2372
	return self.room.key == "street" -- 2374
end -- 2360
function Play.prototype.storyLocked(self) -- 2378
	if self.caughtT > 0 then -- 2378
		return true -- 2380
	end -- 2380
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2380
		return true -- 2384
	end -- 2384
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2384
		return true -- 2387
	end -- 2387
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2387
		return true -- 2390
	end -- 2390
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2390
		return true -- 2393
	end -- 2393
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2393
		return true -- 2396
	end -- 2396
	if self.craftBench.active then -- 2396
		return true -- 2400
	end -- 2400
	return false -- 2402
end -- 2378
function Play.prototype.swapToChild(self, x) -- 2406
	local tmp = self.player -- 2407
	self.player = self.partner -- 2408
	self.partner = tmp -- 2409
	self.childMode = true -- 2410
	self.player.alive = true -- 2411
	self.player.x = self.ox + x -- 2412
	self.player.y = 0 -- 2413
	self.player.depth = 0 -- 2414
	self.player.depthSpeed = 0 -- 2415
	self.player.vy = 0 -- 2416
	self.player.vx = 0 -- 2417
	self.player.onGround = true -- 2418
	self.player.crouch = false -- 2419
	self.player.h = CHILD_H -- 2420
	self.player.facing = 1 -- 2421
	self.player.rollT = 0 -- 2422
	self.coyoteT = 0 -- 2423
	self.jumpBufT = 0 -- 2424
	self.playerJumped = false -- 2425
	self.jumpCutActive = false -- 2426
	self.partner.alive = true -- 2427
	self.cam.x = self.player.x -- 2428
end -- 2406
function Play.prototype.swapToSoldier(self, x, childX) -- 2432
	local tmp = self.player -- 2433
	self.player = self.partner -- 2434
	self.partner = tmp -- 2435
	self.childMode = false -- 2436
	self.player.alive = true -- 2437
	self.player.x = self.ox + x -- 2438
	self.player.y = 0 -- 2439
	self.player.depth = 0 -- 2440
	self.player.depthSpeed = 0 -- 2441
	self.player.vy = 0 -- 2442
	self.player.vx = 0 -- 2443
	self.player.onGround = true -- 2444
	self.player.crouch = false -- 2445
	self.player.h = SOLDIER_H -- 2446
	self.player.facing = 1 -- 2447
	self.player.rollT = 0 -- 2448
	self.coyoteT = 0 -- 2449
	self.jumpBufT = 0 -- 2450
	self.playerJumped = false -- 2451
	self.jumpCutActive = false -- 2452
	self.partner.alive = true -- 2453
	self.partner.x = self.ox + childX -- 2454
	self.partner.y = 0 -- 2455
	self.partner.depth = 0 -- 2456
	self.partner.depthSpeed = 0 -- 2457
	self.partner.vx = 0 -- 2458
	self.partner.vy = 0 -- 2459
	self.partner.onGround = true -- 2460
	self.partner.crouch = true -- 2461
	self.partner.h = CHILD_CROUCH_H -- 2462
	self.cam.x = self.player.x -- 2463
end -- 2432
function Play.prototype.stepStory(self, dt, input) -- 2467
	if self.room.key == "prologue" then -- 2467
		self:stepPrologue(dt, input) -- 2469
	elseif self.room.key == "street" then -- 2469
		self:stepStreet(dt, input) -- 2471
	elseif self.room.key == "gate" then -- 2471
		self:stepGate(dt, input) -- 2473
	elseif self.room.key == "gatepath" then -- 2473
		self:stepGatePath() -- 2475
	elseif self.room.key == "tower" then -- 2475
		self:stepTower(dt, input) -- 2477
	elseif self.room.key == "museum" then -- 2477
		self:stepMuseum(dt, input) -- 2479
	end -- 2479
end -- 2467
function Play.prototype.canPersistProgress(self) -- 2485
	return not self.isCampaign and self.run.source == "official" -- 2486
end -- 2485
function Play.prototype.wellWindow(self) -- 2490
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2491
end -- 2490
function Play.prototype.nearWell(self) -- 2496
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2497
end -- 2496
function Play.prototype.pickWell(self) -- 2505
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2505
		return false -- 2507
	end -- 2507
	self.phase = "prologue-well" -- 2509
	self.phaseTick = 0 -- 2510
	self.wellOpen = false -- 2511
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2512
	self:log("旧井拾取") -- 2513
	return true -- 2514
end -- 2505
function Play.prototype.stepPrologue(self, dt, input) -- 2517
	local child = self.partner -- 2518
	if self.museumReturn then -- 2518
		self.museumReturn = false -- 2521
		self.phase = "prologue-wait" -- 2522
		self.phaseTick = 0 -- 2523
		self.player.x = self.ox + 260 -- 2524
		self.player.y = 0 -- 2525
		self.player.depth = 0 -- 2526
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2527
	end -- 2527
	if self.phase == "prologue-wake" then -- 2527
		self.introTick = self.introTick + 1 -- 2531
		if self.introTick == 60 then -- 2531
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2533
		end -- 2533
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2533
			self.phase = "prologue-shadow" -- 2536
			self.introTick = 0 -- 2537
			self:flashSet("门缝里两道影子", 1.2) -- 2538
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2539
		end -- 2539
		return -- 2541
	end -- 2541
	if self.phase == "prologue-shadow" then -- 2541
		self.introTick = self.introTick + 1 -- 2544
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2544
			self.phase = "prologue-escape" -- 2547
			self.introTick = 0 -- 2548
			self.escapeRemaining = self.escapeDuration -- 2549
			self.escapeRetryCount = 0 -- 2550
			self:swapToChild(100) -- 2551
			self:flashSet( -- 2552
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2552
				1.6 -- 2552
			) -- 2552
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2553
		end -- 2553
		return -- 2557
	end -- 2557
	if self.phase == "prologue-escape" then -- 2557
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2560
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2560
			self.phase = "prologue-hide" -- 2563
			self.introTick = 0 -- 2564
			self.player.vx = 0 -- 2565
			self.player.crouch = true -- 2566
			self.player.h = CHILD_CROUCH_H -- 2567
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2568
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2569
			return -- 2573
		end -- 2573
		if self.escapeRemaining <= 0 then -- 2573
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2577
			self.player.x = self.ox + 100 -- 2578
			self.player.y = 0 -- 2579
			self.player.depth = 0 -- 2580
			self.player.vx = 0 -- 2581
			self.player.vy = 0 -- 2582
			self.escapeRemaining = self.escapeDuration -- 2583
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2584
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2585
			return -- 2586
		end -- 2586
		return -- 2588
	end -- 2588
	if self.phase == "prologue-hide" then -- 2588
		self.introTick = self.introTick + 1 -- 2591
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2591
			self.phase = "prologue-wait" -- 2594
			self.phaseTick = 0 -- 2595
			self.introTick = 0 -- 2596
			self:swapToSoldier(260, 300) -- 2597
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2598
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2599
		end -- 2599
		return -- 2601
	end -- 2601
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2604
	if self.phase == "prologue-wait" then -- 2604
		child.crouch = true -- 2606
		child.h = CHILD_CROUCH_H -- 2607
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2607
			self:pickWell() -- 2609
			return -- 2610
		end -- 2610
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2610
			self.archive.museumPhase = "well_reflect" -- 2615
			self.archiveDirty = true -- 2616
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2617
			return -- 2618
		end -- 2618
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2620
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2622
		if near and input.interact.pressed then -- 2622
			self.phase = "prologue-give" -- 2624
			self.phaseTick = 0 -- 2625
			self:flashSet("递出针套", 1) -- 2626
		end -- 2626
		return -- 2628
	end -- 2628
	if self.phase == "prologue-well" then -- 2628
		self.phaseTick = self.phaseTick + 1 -- 2632
		if self.phaseTick == 12 then -- 2632
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2634
		elseif self.phaseTick >= 30 then -- 2634
			self.phase = "prologue-wait" -- 2636
			self.phaseTick = 0 -- 2637
			self.wellTaken = true -- 2638
			self.wellOpen = false -- 2639
			self.run.archive.artifactOwned = true -- 2640
			self.archiveDirty = true -- 2641
			self:emit("artifactFound", { -- 2642
				x = self.ox + self.wellX, -- 2643
				y = 0, -- 2643
				room = "prologue", -- 2643
				once = true, -- 2643
				source = self.run.source -- 2644
			}) -- 2644
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2646
			self:log("井底取到时间穿梭器") -- 2647
		end -- 2647
		return -- 2649
	end -- 2649
	if self.phase == "prologue-give" then -- 2649
		self.phaseTick = self.phaseTick + 1 -- 2652
		if self.phaseTick == 36 then -- 2652
			self:flashSet("针套递过去", 0.9) -- 2654
		elseif self.phaseTick == 108 then -- 2654
			self:flashSet("纸条塞进针套", 1) -- 2656
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2656
			self.phase = "prologue-follow" -- 2658
			self.phaseTick = 0 -- 2659
			child.crouch = false -- 2660
			child.h = CHILD_H -- 2661
			self:flashSet("她跟上了", 1.2) -- 2662
		end -- 2662
		return -- 2664
	end -- 2664
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2664
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2668
		self:requestRoom(next, "序章跟到门口") -- 2669
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2670
	end -- 2670
end -- 2517
function Play.prototype.stepStreet(self, dt, input) -- 2675
	local p = self.player -- 2676
	local c = self.partner -- 2677
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2677
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2679
		self:requestRoom(next, "两人都到街尾") -- 2680
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2681
	end -- 2681
end -- 2675
function Play.prototype.stepGate(self, dt, input) -- 2686
	local ____temp_94 -- 2687
	if self.room.story == nil then -- 2687
		____temp_94 = nil -- 2687
	else -- 2687
		____temp_94 = self.room.story.gate -- 2687
	end -- 2687
	local g = ____temp_94 -- 2687
	if g == nil then -- 2687
		return -- 2689
	end -- 2689
	local p = self.player -- 2691
	if self.phase == "gate-idle" then -- 2691
		local a = self.partner -- 2694
		local gap = g.waitX - a.x -- 2695
		if math.abs(gap) > 3 then -- 2695
			a.facing = gap > 0 and 1 or -1 -- 2697
			a.vx = a.facing * CHILD_SPEED -- 2698
			local beforeX = a.x -- 2699
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2700
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2700
				a.vy = CHILD_JUMP -- 2702
				a.onGround = false -- 2703
			end -- 2703
			self:fallY(a, dt) -- 2705
		else -- 2705
			a.vx = 0 -- 2707
			a.x = g.waitX -- 2708
		end -- 2708
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2711
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2712
		if self.gateNeedConfirm then -- 2712
			if not input.interact.held then -- 2712
				self.gateRestartArmed = true -- 2717
			end -- 2717
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2717
				self.gateNeedConfirm = false -- 2720
				self.gateRestartArmed = true -- 2721
				self.phase = "gate-hold" -- 2722
				self.gateTick = 0 -- 2723
				self.gateSpawned = 0 -- 2724
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2725
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2726
			end -- 2726
			return -- 2728
		end -- 2728
		if atWinch and atWait then -- 2728
			self.phase = "gate-hold" -- 2731
			self.gateTick = 0 -- 2732
			self.gateSpawned = 0 -- 2733
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2734
		end -- 2734
		return -- 2736
	end -- 2736
	if self.phase == "gate-hold" then -- 2736
		self.gateTick = self.gateTick + 1 -- 2739
		local marks = {0, 540, 900, 1500} -- 2741
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2741
			local idx = self.gateSpawned -- 2743
			local ____self_enemies_95 = self.enemies -- 2743
			____self_enemies_95[#____self_enemies_95 + 1] = { -- 2744
				x = self.ox + 620 + idx * 62, -- 2745
				y = 0, -- 2745
				w = 26, -- 2745
				h = 84, -- 2745
				alive = true, -- 2746
				hitT = 0, -- 2746
				warnT = 0, -- 2746
				fireCd = 90 + idx * 45 -- 2746
			} -- 2746
			self.gateSpawned = self.gateSpawned + 1 -- 2748
			self:flashSet( -- 2749
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2749
				0.9 -- 2749
			) -- 2749
		end -- 2749
		if self.gateTick == 900 then -- 2749
			self:flashSet("棚布落下", 1) -- 2752
		elseif self.gateTick == 2100 then -- 2752
			self:flashSet("门底透进冷光了", 1) -- 2754
		end -- 2754
		if self.gateTick >= g.holdTicks then -- 2754
			self:captureGateBlood() -- 2759
			self.phase = "gate-send" -- 2760
			self.phaseTick = 0 -- 2761
			self.enemies = {} -- 2763
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2764
		end -- 2764
		return -- 2766
	end -- 2766
	if self.phase == "gate-send" then -- 2766
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2769
		if near and input.interact.pressed then -- 2769
			self:commitRoute() -- 2773
			self:swapToChild(g.doorX + 30) -- 2774
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2775
			self.phaseTick = 0 -- 2776
			self.countTick = 0 -- 2777
			self.countArmed = false -- 2779
			self.countPrevMove = input.moveX -- 2780
			self:flashSet("门开了 · 送她出去", 1.8) -- 2781
		end -- 2781
		return -- 2783
	end -- 2783
	if self.phase == "gate-farewell" then -- 2783
		self.phaseTick = self.phaseTick + 1 -- 2786
		self.countPrevMove = input.moveX -- 2787
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2787
			self.phase = "gate-count" -- 2789
			self.phaseTick = 0 -- 2790
			self.countTick = 0 -- 2791
			self.countArmed = false -- 2792
		end -- 2792
		return -- 2794
	end -- 2794
	if self.phase == "gate-count" then -- 2794
		self.countTick = self.countTick + 1 -- 2797
		if self.countTick == 360 then -- 2797
			self:flashSet("门关上", 0.9) -- 2799
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2799
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2801
			if self.storyRoute == "soldier" then -- 2801
				self.phase = "gate-wait" -- 2807
				self.phaseTick = 0 -- 2808
				self.knocks = 1 -- 2809
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2810
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2812
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2813
			else -- 2813
				self:flashSet("数到二十", 2.2) -- 2815
			end -- 2815
		end -- 2815
		local prevMove = self.countPrevMove -- 2820
		self.countPrevMove = input.moveX -- 2821
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2821
			if prevMove <= 0 and input.moveX > 0 then -- 2821
				self.countArmed = true -- 2824
			end -- 2824
			if self.countArmed and input.moveX > 0 then -- 2824
				self.phase = "gate-walk" -- 2827
				self.phaseTick = 0 -- 2828
				self:flashSet("她迈出第一步", 1.4) -- 2829
				self:emit("storyExit", { -- 2830
					route = "child", -- 2830
					via = "walk", -- 2830
					countTick = self.countTick, -- 2830
					hp = self.hp, -- 2830
					maxHp = self.maxHp -- 2830
				}) -- 2830
			end -- 2830
		end -- 2830
		return -- 2833
	end -- 2833
	if self.phase == "gate-wait" then -- 2833
		self.phaseTick = self.phaseTick + 1 -- 2837
		if self.phaseTick == 12 then -- 2837
			self.knocks = 2 -- 2839
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2840
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2841
		end -- 2841
		local held = input.interact.held or self.intentGateReunionHold -- 2843
		if not held then -- 2843
			if self.handTicks > 0 then -- 2843
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2846
			end -- 2846
			self.handTicks = 0 -- 2848
			self.handArmed = true -- 2849
			return -- 2850
		end -- 2850
		if self.handArmed then -- 2850
			self.handTicks = self.handTicks + 1 -- 2853
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2853
				self.intentGateReunionHold = false -- 2855
				self.phase = "gate-hand" -- 2856
				self.phaseTick = 0 -- 2857
				self.handDone = true -- 2858
				self.tied = true -- 2859
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2860
				if not self.lineSaid then -- 2860
					self.lineSaid = true -- 2862
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2863
				end -- 2863
				self:flashSet("我们走吧。", 3) -- 2865
			end -- 2865
		end -- 2865
		return -- 2868
	end -- 2868
	if self.phase == "gate-hand" then -- 2868
		self.phaseTick = self.phaseTick + 1 -- 2872
		if self.phaseTick == 30 then -- 2872
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2874
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2874
			self:emit("storyExit", { -- 2876
				route = "soldier", -- 2876
				via = "hand", -- 2876
				handTicks = self.handTicks, -- 2876
				hp = self.hp, -- 2876
				maxHp = self.maxHp -- 2876
			}) -- 2876
			self:requestRoom("gatepath", "牵手同行") -- 2877
		end -- 2877
		return -- 2879
	end -- 2879
	if self.phase == "gate-walk" then -- 2879
		if self.player.x >= g.exitX then -- 2879
			self:requestRoom("outside", "走出城门") -- 2884
			self:flashSet("出城门 · 城外", 1.4) -- 2885
		end -- 2885
	end -- 2885
end -- 2686
function Play.prototype.captureGateBlood(self) -- 2894
	self.hpAtGate = self.hp -- 2895
	self.maxHpAtGate = self.maxHp -- 2896
end -- 2894
function Play.prototype.commitRoute(self) -- 2903
	if self.storySettled then -- 2903
		return -- 2905
	end -- 2905
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2907
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2908
	self.hpAtGate = hp -- 2909
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2910
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2911
	self.storySettled = true -- 2912
	self.sessionDirty = true -- 2913
	self:emit("storyRouteLocked", { -- 2914
		route = self.storyRoute, -- 2915
		hp = self.hp, -- 2915
		maxHp = self.maxHp, -- 2915
		hpAtGate = self.hpAtGate, -- 2916
		maxHpAtGate = self.maxHpAtGate -- 2916
	}) -- 2916
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2918
end -- 2903
function Play.prototype.syncStory(self) -- 2922
	local s = self.run.story -- 2923
	if s == nil then -- 2923
		return -- 2925
	end -- 2925
	s.hp = self.hp -- 2927
	s.maxHp = self.maxHp -- 2928
	s.route = self.storyRoute -- 2929
	s.settled = self.storySettled -- 2930
	s.hpAtGate = self.hpAtGate -- 2931
	s.maxHpAtGate = self.maxHpAtGate -- 2932
	s.handDone = self.handDone -- 2933
	s.lineSaid = self.lineSaid -- 2934
	s.tied = self.tied -- 2935
	s.carry = self.carryOn -- 2936
	s.museumReturn = self.museumReturn -- 2937
	s.escortDone = self.escortDone -- 2938
	s.craftedWeapon = self.run.story.craftedWeapon -- 2939
	s.equippedWeapon = self.equippedWeapon -- 2940
	s.ending = self.run.story.ending -- 2941
	if self.room.key == "gate" then -- 2941
		s.phase = self.phase -- 2943
		s.countTick = self.countTick -- 2944
		s.phaseTick = self.phaseTick -- 2945
		s.handTicks = self.handTicks -- 2946
	end -- 2946
	if self.room.key == "prologue" then -- 2946
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2946
			s.phase = self.phase -- 2951
			s.phaseTick = self.phaseTick -- 2952
		end -- 2952
	end -- 2952
	if self.room.key == "tower" then -- 2952
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2952
			s.phase = self.phase -- 2958
			s.phaseTick = self.phaseTick -- 2959
		end -- 2959
	end -- 2959
end -- 2922
function Play.prototype.stepGatePath(self) -- 2965
	local ____temp_96 -- 2966
	if self.room.story == nil then -- 2966
		____temp_96 = nil -- 2966
	else -- 2966
		____temp_96 = self.room.story.gatepath -- 2966
	end -- 2966
	local gp = ____temp_96 -- 2966
	if self.phase == "gatepath-start" then -- 2966
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2966
			self.carryOn = true -- 2969
			self.phase = "gatepath-carry" -- 2970
			self.phaseTick = 0 -- 2971
			self.pathDone = true -- 2972
			self.escortDone = false -- 2973
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2974
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2975
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2976
		end -- 2976
		return -- 2978
	end -- 2978
	if self.phase == "gatepath-carry" then -- 2978
		self.phaseTick = self.phaseTick + 1 -- 2981
		if self.phaseTick == 20 then -- 2981
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2983
		end -- 2983
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2983
			self:requestRoom(gp.next, "背负进首战") -- 2986
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2987
		end -- 2987
	end -- 2987
end -- 2965
function Play.prototype.carryPose(self) -- 2996
	local p = self.player -- 2997
	local a = self.partner -- 2998
	a.alive = true -- 2999
	a.x = p.x - p.facing * 12 -- 3000
	a.y = p.y + 26 -- 3001
	a.depth = p.depth -- 3002
	a.vx = p.vx -- 3003
	a.vy = 0 -- 3004
	a.onGround = true -- 3005
	a.crouch = false -- 3006
	a.h = CHILD_CROUCH_H -- 3007
	a.facing = p.facing -- 3008
end -- 2996
function Play.prototype.stepMuseum(self, dt, input) -- 3016
	self.partner.alive = false -- 3017
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3018
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3021
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3022
	local intentTarget = self.pendingMuseumIntentTarget -- 3023
	self.pendingMuseumIntentTarget = "" -- 3024
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3025
	if self.phase == "museum-cabinet" then -- 3025
		if atCase and interactHit or intentTarget == "cabinet" then -- 3025
			self.phase = "museum-hall" -- 3028
			self.phaseTick = 0 -- 3029
			if self:canPersistProgress() then -- 3029
				self.archive.museumPhase = "hall_walk" -- 3031
				self.archiveDirty = true -- 3032
			end -- 3032
			self:emit( -- 3034
				"museumStep", -- 3034
				{ -- 3034
					step = "cabinet", -- 3034
					x = self.ox + mu.cabinetX, -- 3034
					persisted = self:canPersistProgress() -- 3034
				} -- 3034
			) -- 3034
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3035
		end -- 3035
		return -- 3037
	end -- 3037
	if self.phase == "museum-hall" then -- 3037
		if intentTarget == "lamp_direct" and nearLamp then -- 3037
			self:emit( -- 3041
				"museumStep", -- 3041
				{ -- 3041
					step = "hall", -- 3041
					x = self.ox + mu.hallX, -- 3041
					persisted = self:canPersistProgress() -- 3041
				} -- 3041
			) -- 3041
			self.phase = "museum-return" -- 3042
			self.phaseTick = 0 -- 3043
			if self:canPersistProgress() then -- 3043
				self.archive.museumPhase = "return_cabinet" -- 3045
				self.archiveDirty = true -- 3046
			end -- 3046
			self:emit( -- 3048
				"museumStep", -- 3048
				{ -- 3048
					step = "lamp", -- 3048
					x = self.ox + mu.lampX, -- 3048
					persisted = self:canPersistProgress() -- 3048
				} -- 3048
			) -- 3048
			self:flashSet("灯 · 转向西窗", 1.8) -- 3049
			return -- 3050
		end -- 3050
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3050
			self.phase = "museum-lamp" -- 3053
			self.phaseTick = 0 -- 3054
			if self:canPersistProgress() then -- 3054
				self.archive.museumPhase = "lamp_turn" -- 3056
				self.archiveDirty = true -- 3057
			end -- 3057
			self:emit( -- 3059
				"museumStep", -- 3059
				{ -- 3059
					step = "hall", -- 3059
					x = self.ox + mu.hallX, -- 3059
					persisted = self:canPersistProgress() -- 3059
				} -- 3059
			) -- 3059
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3060
		end -- 3060
		return -- 3062
	end -- 3062
	if self.phase == "museum-lamp" then -- 3062
		if nearLamp and interactHit then -- 3062
			self.phase = "museum-return" -- 3066
			self.phaseTick = 0 -- 3067
			if self:canPersistProgress() then -- 3067
				self.archive.museumPhase = "return_cabinet" -- 3069
				self.archiveDirty = true -- 3070
			end -- 3070
			self:emit( -- 3072
				"museumStep", -- 3072
				{ -- 3072
					step = "lamp", -- 3072
					x = self.ox + mu.lampX, -- 3072
					persisted = self:canPersistProgress() -- 3072
				} -- 3072
			) -- 3072
			self:flashSet("灯 · 转向西窗", 1.8) -- 3073
		end -- 3073
		return -- 3075
	end -- 3075
	if self.phase == "museum-return" then -- 3075
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3075
			self.phase = "museum-knock" -- 3079
			self.phaseTick = 0 -- 3080
			self:emit( -- 3081
				"museumStep", -- 3081
				{ -- 3081
					step = "knock", -- 3081
					count = 1, -- 3081
					x = self.ox + mu.cabinetX, -- 3081
					persisted = self:canPersistProgress() -- 3081
				} -- 3081
			) -- 3081
			self:flashSet("回柜边 · 第一下", 0.8) -- 3082
		end -- 3082
		return -- 3084
	end -- 3084
	if self.phase == "museum-knock" then -- 3084
		self.phaseTick = self.phaseTick + 1 -- 3087
		if self.phaseTick == 8 then -- 3087
			self:emit( -- 3089
				"museumStep", -- 3089
				{ -- 3089
					step = "knock", -- 3089
					count = 2, -- 3089
					x = self.ox + mu.cabinetX, -- 3089
					persisted = self:canPersistProgress() -- 3089
				} -- 3089
			) -- 3089
			self:flashSet("回柜边 · 第二下", 0.8) -- 3090
		elseif self.phaseTick >= 36 then -- 3090
			self.phase = "museum-done" -- 3092
			self.phaseTick = 0 -- 3093
			if self:canPersistProgress() then -- 3093
				self.archive.museumSeen = true -- 3095
				self.archive.museumPhase = "done" -- 3096
				self.archiveDirty = true -- 3097
			end -- 3097
			self:emit( -- 3099
				"museumDone", -- 3099
				{ -- 3099
					steps = 4, -- 3099
					museumSeen = self.archive.museumSeen, -- 3099
					persisted = self:canPersistProgress() -- 3099
				} -- 3099
			) -- 3099
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3100
			self:log("博物馆 · 回柜边") -- 3101
		end -- 3101
		return -- 3103
	end -- 3103
	if interactHit then -- 3103
		self.museumReturn = true -- 3106
		self:requestRoom("prologue", "回柜边") -- 3107
	end -- 3107
end -- 3016
function Play.prototype.openTowerDoor(self) -- 3111
	self.towerDoorOpen = true -- 3112
	do -- 3112
		local i = 0 -- 3113
		while i < #self.boxes do -- 3113
			if self.boxes[i + 1].id == "tower_door" then -- 3113
				self.boxes[i + 1].hidden = true -- 3115
			end -- 3115
			i = i + 1 -- 3113
		end -- 3113
	end -- 3113
	self.run.story.segments.tower_door = true -- 3118
end -- 3111
function Play.prototype.writeTowerNames(self) -- 3121
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3122
end -- 3121
function Play.prototype.stepTower(self, dt, input) -- 3125
	local ____temp_97 -- 3126
	if self.room.story == nil then -- 3126
		____temp_97 = nil -- 3126
	else -- 3126
		____temp_97 = self.room.story.tower -- 3126
	end -- 3126
	local t = ____temp_97 -- 3126
	if t == nil then -- 3126
		return -- 3128
	end -- 3128
	if self.storyRoute == "soldier" and self.partner.alive then -- 3128
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3132
		local gap = targetX - self.partner.x -- 3133
		if math.abs(gap) > 2 then -- 3133
			local dir = gap > 0 and 1 or -1 -- 3135
			local stepDist = math.min( -- 3136
				math.abs(gap), -- 3136
				SOLDIER_SPEED * dt -- 3136
			) -- 3136
			self.partner.facing = dir -- 3137
			self.partner.vx = dir * SOLDIER_SPEED -- 3138
			local ____self_partner_98, ____x_99 = self.partner, "x" -- 3138
			____self_partner_98[____x_99] = ____self_partner_98[____x_99] + dir * stepDist -- 3139
		else -- 3139
			self.partner.vx = 0 -- 3141
			self.partner.facing = 1 -- 3142
		end -- 3142
	end -- 3142
	if self.phase == "tower-wait" then -- 3142
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3146
		if near and input.interact.pressed then -- 3146
			self.phase = "tower-knock" -- 3148
			self.phaseTick = 0 -- 3149
			self.knocks = 1 -- 3150
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3151
			self:flashSet("叩两下 · 第一声", 0.6) -- 3152
		end -- 3152
		return -- 3154
	end -- 3154
	if self.phase == "tower-knock" then -- 3154
		self.phaseTick = self.phaseTick + 1 -- 3157
		if self.phaseTick == TOWER_REPLY_TICK then -- 3157
			self.knocks = 2 -- 3159
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3160
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3161
		elseif self.phaseTick >= t.knockTicks then -- 3161
			self:openTowerDoor() -- 3163
			self.phase = "tower-enter" -- 3164
			self.phaseTick = 0 -- 3165
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3166
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3167
		end -- 3167
		return -- 3169
	end -- 3169
	if self.phase == "tower-enter" then -- 3169
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3169
			self.phase = "tower-desk" -- 3173
			self.phaseTick = 0 -- 3174
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3175
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3176
		end -- 3176
		return -- 3178
	end -- 3178
	if self.phase == "tower-desk" then -- 3178
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3181
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3182
		if not near or not input.interact.held then -- 3182
			self.deskHold = 0 -- 3184
			return -- 3185
		end -- 3185
		self.deskHold = self.deskHold + 1 -- 3187
		if self.deskHold == 12 then -- 3187
			self:flashSet("针套 · 放在桌上", 1) -- 3189
		elseif self.deskHold == 24 then -- 3189
			self:flashSet("指南针 · 压住纸条", 1) -- 3191
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3191
			self.towerHanded = true -- 3193
			self.deskHold = 0 -- 3194
			self.run.story.segments.tower_handover = true -- 3195
			self.phase = "tower-given" -- 3196
			self.phaseTick = 0 -- 3197
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3198
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3203
		end -- 3203
		return -- 3205
	end -- 3205
	if self.phase == "tower-given" then -- 3205
		local soldier = self.storyRoute == "soldier" -- 3210
		self.phaseTick = self.phaseTick + 1 -- 3211
		if self.phaseTick == TOWER_NAME_TICK then -- 3211
			self:writeTowerNames() -- 3213
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3214
		elseif self.phaseTick == 120 then -- 3214
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3216
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3216
			self.phase = "tower-end" -- 3218
			self.phaseTick = 0 -- 3219
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3220
			if not self.run.finished then -- 3220
				self.run.finished = true -- 3222
				local ending = soldier and "reunion" or "lamp" -- 3223
				self.run.story.ending = ending -- 3224
				local ____soldier_100 -- 3227
				if soldier then -- 3227
					____soldier_100 = self.run.story.segments.escort5 == true -- 3228
				else -- 3228
					____soldier_100 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3229
				end -- 3229
				local played = ____soldier_100 -- 3227
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3230
				if official then -- 3230
					if soldier then -- 3230
						self.run.archive.soldierCleared = true -- 3234
					else -- 3234
						self.run.archive.childCleared = true -- 3236
					end -- 3236
					self.archiveDirty = true -- 3238
				end -- 3238
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3240
				self:emit("endingReached", { -- 3241
					route = soldier and "soldier" or "child", -- 3242
					ending = ending, -- 3243
					official = official, -- 3244
					source = self.run.source, -- 3245
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3246
					childCleared = self.run.archive.childCleared, -- 3247
					soldierCleared = self.run.archive.soldierCleared, -- 3248
					artifactOwned = self.run.archive.artifactOwned, -- 3249
					equipped = self.equippedWeapon -- 3250
				}) -- 3250
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3252
			end -- 3252
		end -- 3252
		return -- 3255
	end -- 3255
	self.phaseTick = self.phaseTick + 1 -- 3257
	local held = input.interact.held or input.retry.held -- 3258
	if self.towerEndMustRelease then -- 3258
		if not held then -- 3258
			self.towerEndMustRelease = false -- 3261
		end -- 3261
		return -- 3263
	end -- 3263
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3265
	if self.phaseTick < waitTicks then -- 3265
		if input.interact.pressed or input.retry.pressed then -- 3265
			self.towerEndMustRelease = held -- 3268
		end -- 3268
		return -- 3270
	end -- 3270
	if input.interact.pressed or input.retry.pressed then -- 3270
		self.restartStory = true -- 3274
		self:requestRoom("prologue", "片尾再玩") -- 3275
		self:flashSet("回到序章", 1.4) -- 3276
	end -- 3276
end -- 3125
function Play.prototype.stepChase(self, dt, input) -- 3281
	if self.caughtT > 0 then -- 3281
		self.caughtT = self.caughtT - dt -- 3283
		if self.caughtT <= 0 then -- 3283
			self:recoverFromCaught() -- 3285
		end -- 3285
		return -- 3287
	end -- 3287
	if self.room.key == "village" then -- 3287
		self:stepScavChase() -- 3290
	elseif self.room.key == "forest" then -- 3290
		self:stepForestRoute() -- 3292
		self:stepDog(dt) -- 3293
		if self.player.x >= self.ox + 1450 then -- 3293
			self:requestRoom("tower", "到林缘北塔") -- 3296
			self:flashSet("林缘 · 北塔", 1.4) -- 3297
		end -- 3297
	end -- 3297
end -- 3281
function Play.prototype.stepScavChase(self) -- 3303
	local s = self.room.scavenger -- 3304
	if s == nil then -- 3304
		return -- 3306
	end -- 3306
	local p = self.player -- 3308
	if self.passed and p.x > self.ox + 440 then -- 3308
		if self.scavChase then -- 3308
			self.scavChase = false -- 3312
			self.scavState = "back" -- 3313
			self.scavT = 0 -- 3314
		end -- 3314
		return -- 3316
	end -- 3316
	local dx = p.x - self.scavX -- 3318
	local dist = math.abs(dx) -- 3319
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3320
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3321
	if not self.scavChase then -- 3321
		if visible then -- 3321
			self.scavSee = self.scavSee + 1 -- 3324
			if self.scavSee >= 24 then -- 3324
				self.scavChase = true -- 3326
				self.scavState = "chase" -- 3327
				self.scavTargetX = p.x -- 3328
				self:flashSet("他看见你了", 1.2) -- 3329
			end -- 3329
		else -- 3329
			self.scavSee = 0 -- 3332
		end -- 3332
		return -- 3334
	end -- 3334
	if hidden then -- 3334
		self.scavSee = 0 -- 3338
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3339
		self.scavT = self.scavT - 1 -- 3340
		if self.scavT <= 0 then -- 3340
			self.scavChase = false -- 3342
			self.scavState = "patrol" -- 3343
			self:flashSet("他失去了目标", 1) -- 3344
		end -- 3344
		return -- 3346
	end -- 3346
	local dir = p.x > self.scavX and 1 or -1 -- 3349
	self.scavX = self.scavX + dir * 96 / 60 -- 3350
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3350
		self:caught() -- 3352
		return -- 3353
	end -- 3353
end -- 3303
function Play.prototype.insideBurrow(self) -- 3357
	local p = self.player -- 3358
	local roof = FOREST_BURROW -- 3359
	local x = p.x - self.ox -- 3360
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3361
end -- 3357
function Play.prototype.stepDog(self, dt) -- 3367
	local ____temp_101 -- 3368
	if self.room.story == nil then -- 3368
		____temp_101 = nil -- 3368
	else -- 3368
		____temp_101 = self.room.story.dog -- 3368
	end -- 3368
	local dog = ____temp_101 -- 3368
	if dog == nil then -- 3368
		return -- 3370
	end -- 3370
	local p = self.player -- 3372
	local ox = self.ox -- 3373
	local dist = math.abs(p.x - self.dogX) -- 3374
	local inBurrowCover = self:insideBurrow() -- 3375
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3376
	local sheltered = inBurrowCover or inBrushCover -- 3380
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3381
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3382
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3383
	if self.dogState == "patrol" then -- 3383
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3385
		if self.dogX < dog.x0 then -- 3385
			self.dogX = dog.x0 -- 3387
			self.dogDir = 1 -- 3388
		elseif self.dogX > dog.x1 then -- 3388
			self.dogX = dog.x1 -- 3390
			self.dogDir = -1 -- 3391
		end -- 3391
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3393
		local twigOffsets = {235, 455, 865, 1115} -- 3394
		local nearTwig = false -- 3395
		local ti = 0 -- 3396
		do -- 3396
			ti = 0 -- 3397
			while ti < #twigOffsets do -- 3397
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3397
					nearTwig = true -- 3399
					break -- 3400
				end -- 3400
				ti = ti + 1 -- 3397
			end -- 3397
		end -- 3397
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3403
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3403
			self.dogState = "ear" -- 3405
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3406
			self.dogTargetX = p.x -- 3407
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3408
		end -- 3408
		return -- 3410
	end -- 3410
	if self.dogState == "ear" then -- 3410
		if sheltered then -- 3410
			self.dogState = "sniff" -- 3414
			self.dogT = 45 -- 3415
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3416
			return -- 3417
		end -- 3417
		self.dogT = self.dogT - 1 -- 3419
		if self.dogT <= 0 then -- 3419
			self.dogState = "chase" -- 3421
			self.dogTargetX = p.x -- 3422
			self:flashSet("狗追来了", 1.4) -- 3423
		end -- 3423
		return -- 3425
	end -- 3425
	if self.dogState == "chase" then -- 3425
		local dir = p.x > self.dogX and 1 or -1 -- 3428
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3429
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3429
			self:caught() -- 3431
			self.dogState = "sniff" -- 3432
			self.dogT = 60 -- 3433
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3433
			self.dogState = "sniff" -- 3435
			self.dogT = 60 -- 3436
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3437
		end -- 3437
		return -- 3439
	end -- 3439
	if self.dogState == "sniff" then -- 3439
		self.dogT = self.dogT - 1 -- 3442
		if self.dogT <= 0 then -- 3442
			self.dogState = "back" -- 3444
		end -- 3444
		return -- 3446
	end -- 3446
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3449
	self.dogX = self.dogX + dir * dog.speed * dt -- 3450
	if math.abs(self.dogX - dog.x0) < 2 then -- 3450
		self.dogX = dog.x0 -- 3452
		self.dogState = "patrol" -- 3453
	end -- 3453
end -- 3367
function Play.prototype.stepForestRoute(self) -- 3458
	local p = self.player -- 3459
	local ox = self.ox -- 3460
	if self.forestPath == "" then -- 3460
		if self:insideBurrow() then -- 3460
			self.forestPath = "burrow" -- 3463
			self.run.story.segments.forest_burrow = true -- 3464
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3465
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3466
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3466
			self.forestPath = "ditch" -- 3468
			self.run.story.segments.forest_ditch = true -- 3469
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3470
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3471
		end -- 3471
	end -- 3471
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3471
		self.waterSeen = true -- 3475
		self.run.story.segments.water_lantern = true -- 3476
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3477
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3478
	end -- 3478
end -- 3458
function Play.prototype.caught(self) -- 3482
	self.caughtT = 1 -- 3483
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3484
end -- 3482
function Play.prototype.recoverFromCaught(self) -- 3488
	local p = self.player -- 3489
	p.x = self.ox + 140 -- 3490
	p.y = 0 -- 3491
	p.vy = 0 -- 3492
	p.vx = 0 -- 3493
	p.onGround = true -- 3494
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3494
		self.scavX = self.room.scavenger.x0 -- 3496
		self.scavState = "patrol" -- 3497
		self.scavSee = 0 -- 3498
		self.scavChase = false -- 3499
		self.scavT = 0 -- 3500
	end -- 3500
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3500
		self.dogX = self.room.story.dog.x0 -- 3503
		self.dogState = "patrol" -- 3504
		self.dogT = 0 -- 3505
	end -- 3505
	self.cam.x = p.x -- 3507
	self.cam.y = p.y + CAM_LOOK_UP -- 3508
	self:flashSet("回到安全点", 1.2) -- 3509
end -- 3488
function Play.prototype.updateGate(self) -- 3513
	if self.room.key ~= "checkpoint" then -- 3513
		self.gateOpen = false -- 3515
		return -- 3516
	end -- 3516
	local function inZone(x) -- 3518
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3518
	end -- 3518
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3519
end -- 3513
function Play.prototype.addItem(self, kind) -- 3525
	local inv = self.run.inventory -- 3526
	if kind == "shield" then -- 3526
		if inv.shield >= TOOL_CAP then -- 3526
			return false -- 3529
		end -- 3529
		inv.shield = inv.shield + 1 -- 3531
		return true -- 3532
	end -- 3532
	if kind == "wedge" then -- 3532
		if inv.wedge >= CONSUMABLE_CAP then -- 3532
			return false -- 3536
		end -- 3536
		inv.wedge = inv.wedge + 1 -- 3538
		return true -- 3539
	end -- 3539
	if kind == "ammo" then -- 3539
		if inv.ammo >= CONSUMABLE_CAP then -- 3539
			return false -- 3543
		end -- 3543
		inv.ammo = inv.ammo + 1 -- 3545
		return true -- 3546
	end -- 3546
	if kind == "scrap" then -- 3546
		inv.scrap = inv.scrap + 1 -- 3550
		return true -- 3551
	end -- 3551
	if kind == "wood" then -- 3551
		inv.wood = inv.wood + 1 -- 3554
		return true -- 3555
	end -- 3555
	if kind == "bell" then -- 3555
		inv.bell = inv.bell + 1 -- 3558
		return true -- 3559
	end -- 3559
	if kind == "pass" then -- 3559
		inv.pass = inv.pass + 1 -- 3562
		return true -- 3563
	end -- 3563
	if kind == "quickbelt" then -- 3563
		inv.quickbelt = inv.quickbelt + 1 -- 3566
		return true -- 3567
	end -- 3567
	return false -- 3569
end -- 3525
function Play.prototype.findBox(self, id) -- 3572
	local i = 0 -- 3573
	do -- 3573
		i = 0 -- 3574
		while i < #self.boxes do -- 3574
			if self.boxes[i + 1].id == id then -- 3574
				return self.boxes[i + 1] -- 3576
			end -- 3576
			i = i + 1 -- 3574
		end -- 3574
	end -- 3574
	return nil -- 3579
end -- 3572
function Play.prototype.findWedgeTarget(self) -- 3583
	local best = nil -- 3584
	local bestD = 0 -- 3585
	local i = 0 -- 3586
	do -- 3586
		i = 0 -- 3587
		while i < #self.boxes do -- 3587
			do -- 3587
				local b = self.boxes[i + 1] -- 3588
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3588
					goto __continue547 -- 3590
				end -- 3590
				if not self:nearBox(b, 26) then -- 3590
					goto __continue547 -- 3593
				end -- 3593
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3595
				if best == nil or d < bestD then -- 3595
					best = b -- 3597
					bestD = d -- 3598
				end -- 3598
			end -- 3598
			::__continue547:: -- 3598
			i = i + 1 -- 3587
		end -- 3587
	end -- 3587
	return best -- 3601
end -- 3583
function Play.prototype.stepCraft(self, input) -- 3609
	local inv = self.run.inventory -- 3610
	local required = math.max( -- 3611
		6, -- 3611
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3611
	) -- 3611
	if self.craftT > 0 then -- 3611
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3611
			self.craftT = 0 -- 3615
			self:flashSet("制作中断", 0.8) -- 3616
			return true -- 3617
		end -- 3617
		self.craftT = self.craftT + 1 -- 3619
		if self.craftT >= required then -- 3619
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3619
				inv.scrap = inv.scrap - 1 -- 3622
				inv.wedge = inv.wedge + 1 -- 3623
				self:flashSet("制得木楔", 1.2) -- 3624
				self:log("制木楔") -- 3625
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3626
			end -- 3626
			self.craftT = 0 -- 3628
		end -- 3628
		return true -- 3630
	end -- 3630
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3630
		self.craftT = 1 -- 3633
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3634
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3635
		return true -- 3636
	end -- 3636
	return false -- 3638
end -- 3609
function Play.prototype.nearBox(self, b, reach) -- 3641
	local p = self.player -- 3642
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3643
end -- 3641
function Play.prototype.findInteract(self) -- 3649
	local p = self.player -- 3650
	local best = nil -- 3651
	local bestD = 1000000000 -- 3652
	local i = 0 -- 3653
	do -- 3653
		i = 0 -- 3654
		while i < #self.boxes do -- 3654
			do -- 3654
				local b = self.boxes[i + 1] -- 3655
				if b.interact == nil or b.broken == true then -- 3655
					goto __continue560 -- 3657
				end -- 3657
				if not self:nearBox(b, b.interact.reach or 27) then -- 3657
					goto __continue560 -- 3660
				end -- 3660
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3662
				if d < bestD then -- 3662
					bestD = d -- 3664
					best = b -- 3665
				end -- 3665
			end -- 3665
			::__continue560:: -- 3665
			i = i + 1 -- 3654
		end -- 3654
	end -- 3654
	return best -- 3668
end -- 3649
function Play.prototype.stepCampaign(self, dt, input) -- 3672
	local wr = self.room -- 3673
	local p = self.player -- 3674
	if self.reloadT > 0 then -- 3674
		self.reloadT = self.reloadT - 1 -- 3676
	end -- 3676
	if self.bracedShield ~= nil then -- 3676
		self.bracedShield.x = p.x + p.facing * 26 -- 3680
		self.bracedShield.y = p.y -- 3681
		local shBox = __TS__ArrayFind( -- 3682
			self.boxes, -- 3682
			function(____, b) return b.id == "braced_shield" end -- 3682
		) -- 3682
		if shBox ~= nil then -- 3682
			shBox.x0 = self.bracedShield.x - 15 -- 3684
			shBox.x1 = self.bracedShield.x + 15 -- 3685
			shBox.y0 = self.bracedShield.y -- 3686
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3687
		end -- 3687
	end -- 3687
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3687
		self.run.route = "drygoods" -- 3693
		self.run.joined = false -- 3694
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3695
		self:log("转布行线") -- 3696
	end -- 3696
	if wr.key == "escort3" then -- 3696
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3701
		if nearBench and input.interact.pressed then -- 3701
			self:openCraftBench() -- 3703
			return -- 3704
		end -- 3704
		local ____temp_104 = self.storyRoute == "soldier" -- 3706
		if ____temp_104 then -- 3706
			local ____opt_102 = self.run.story.talents -- 3706
			____temp_104 = (____opt_102 and ____opt_102.deferred) == true -- 3706
		end -- 3706
		if ____temp_104 and p.x >= wr.minX + 940 then -- 3706
			self:triggerDeferredEscort3Draft() -- 3707
		end -- 3707
	end -- 3707
	local i = 0 -- 3711
	do -- 3711
		i = 0 -- 3712
		while i < #self.pickups do -- 3712
			do -- 3712
				local pk = self.pickups[i + 1] -- 3713
				if self.run.taken[pk.id] == true then -- 3713
					goto __continue574 -- 3715
				end -- 3715
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3717
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3718
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3718
					if not self:addItem(pk.kind) then -- 3718
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3722
						self:log("满包拒绝 " .. pk.kind) -- 3723
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3724
						goto __continue574 -- 3725
					end -- 3725
					self.run.taken[pk.id] = true -- 3727
					self:flashSet("拾取 " .. pk.label, 1) -- 3728
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3729
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3730
				end -- 3730
			end -- 3730
			::__continue574:: -- 3730
			i = i + 1 -- 3712
		end -- 3712
	end -- 3712
	self.calmConsumed = false -- 3734
	local ____temp_110 = self.partner.alive and self.run.joined -- 3735
	if ____temp_110 then -- 3735
		local ____opt_105 = self.room.campaign -- 3735
		local ____temp_109 = (____opt_105 and ____opt_105.chapter) == "S" -- 3736
		if not ____temp_109 then -- 3736
			local ____opt_107 = self.room.campaign -- 3736
			____temp_109 = (____opt_107 and ____opt_107.chapter) == "C" -- 3736
		end -- 3736
		____temp_110 = ____temp_109 -- 3735
	end -- 3735
	if ____temp_110 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3735
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3738
		local hadK1 = self.escort.knock1 -- 3739
		local hadK2 = self.escort.knock2 -- 3740
		self.calmConsumed = self.escort:update( -- 3741
			input, -- 3741
			p.x, -- 3741
			p.facing, -- 3741
			self.partner.x, -- 3741
			dist -- 3741
		) -- 3741
		if not hadK1 and self.escort.knock1 then -- 3741
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3743
		end -- 3743
		if not hadK2 and self.escort.knock2 then -- 3743
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3746
		end -- 3746
		self.partner.crouch = self.escort.crouchPose -- 3748
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3749
	end -- 3749
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3749
		self:campaignInteract() -- 3752
	end -- 3752
	self:stepCampaignCart(dt, input) -- 3754
	self:stepCampaignGoal() -- 3755
	self:campaignCheckpoint() -- 3756
end -- 3672
function Play.prototype.campaignCheckpoint(self) -- 3760
	local i = 0 -- 3761
	do -- 3761
		i = 0 -- 3762
		while i < #self.room.marks do -- 3762
			do -- 3762
				local m = self.room.marks[i + 1] -- 3763
				if m.kind ~= 0 then -- 3763
					goto __continue584 -- 3765
				end -- 3765
				local dx = self.player.x - m.x -- 3767
				local dy = self.player.y - m.y -- 3768
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3768
					self.checkpoint = m.x -- 3770
					self:captureCheckpoint(m.x) -- 3771
					self:flashSet("检查点", 1) -- 3772
				end -- 3772
			end -- 3772
			::__continue584:: -- 3772
			i = i + 1 -- 3762
		end -- 3762
	end -- 3762
end -- 3760
function Play.prototype.campaignInteract(self) -- 3778
	local b = self:findInteract() -- 3779
	if b ~= nil then -- 3779
		self:useInteract(b) -- 3781
		return -- 3782
	end -- 3782
	local inv = self.run.inventory -- 3784
	if inv.wedge > 0 then -- 3784
		local w = self:findWedgeTarget() -- 3786
		if w ~= nil then -- 3786
			local ____opt_111 = w.breakable -- 3786
			local extraHp = (____opt_111 and ____opt_111.wedgeHp or 1) + self:talentRank("salvage") -- 3788
			if w.breakable ~= nil then -- 3788
				local ____w_breakable_113, ____hp_114 = w.breakable, "hp" -- 3788
				____w_breakable_113[____hp_114] = ____w_breakable_113[____hp_114] + extraHp -- 3790
			end -- 3790
			inv.wedge = inv.wedge - 1 -- 3792
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3793
			self:flashSet( -- 3795
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3795
				1.2 -- 3795
			) -- 3795
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3796
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3797
			return -- 3798
		end -- 3798
		if self:isEscortRoom() then -- 3798
			local p = self.player -- 3801
			local wx = math.max( -- 3802
				self.room.minX + 64, -- 3802
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3802
			) -- 3802
			local hp = 1 + self:talentRank("salvage") -- 3803
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3804
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3805
			local ____self_boxes_115 = self.boxes -- 3805
			____self_boxes_115[#____self_boxes_115 + 1] = { -- 3806
				x0 = wx - 12, -- 3807
				x1 = wx + 12, -- 3808
				y0 = p.y, -- 3809
				y1 = p.y + 48, -- 3810
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3811
				label = "立起的木楔掩体", -- 3812
				id = wid, -- 3813
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3814
			} -- 3814
			inv.wedge = inv.wedge - 1 -- 3816
			self:flashSet( -- 3817
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3817
				1.2 -- 3817
			) -- 3817
			self:log("立木楔掩体") -- 3818
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3819
			return -- 3820
		end -- 3820
	end -- 3820
	if inv.ammo > 0 and self.reloadT > 0 then -- 3820
		self.reloadT = 0 -- 3825
		self:closeReloadPuzzle() -- 3826
		inv.ammo = inv.ammo - 1 -- 3827
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3828
		self:log("用备用弹包") -- 3829
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3830
		return -- 3831
	end -- 3831
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3833
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3833
		local p = self.player -- 3837
		local shHp = 1 + self:talentRank("salvage") -- 3838
		self.bracedShield = { -- 3839
			x = p.x + p.facing * 26, -- 3839
			y = p.y, -- 3839
			w = 30, -- 3839
			h = 64, -- 3839
			hp = shHp -- 3839
		} -- 3839
		local ____self_boxes_116 = self.boxes -- 3839
		____self_boxes_116[#____self_boxes_116 + 1] = { -- 3840
			x0 = self.bracedShield.x - 15, -- 3841
			x1 = self.bracedShield.x + 15, -- 3841
			y0 = p.y, -- 3842
			y1 = p.y + 64, -- 3842
			depth = {min = -46, max = 46}, -- 3842
			label = "架起的残盾", -- 3842
			id = "braced_shield", -- 3842
			soft = true -- 3843
		} -- 3843
		inv.shield = inv.shield - 1 -- 3845
		self:flashSet( -- 3846
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3846
			1.2 -- 3846
		) -- 3846
		self:log("架残盾") -- 3847
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3848
		return -- 3849
	end -- 3849
	if inv.pass > 0 and self.run.joined == false then -- 3849
		inv.pass = inv.pass - 1 -- 3852
		self.run.joined = true -- 3853
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3854
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3855
		return -- 3856
	end -- 3856
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3858
end -- 3778
function Play.prototype.useInteract(self, b) -- 3861
	local kind = b.interact == nil and "" or b.interact.kind -- 3862
	local wr = self.room -- 3863
	if kind == "open_board" then -- 3863
		b.broken = true -- 3865
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3866
		for ____, cover in ipairs(self.boxes) do -- 3867
			if cover.id == "s2_board_cover" then -- 3867
				cover.broken = false -- 3869
				cover.hidden = false -- 3870
			end -- 3870
		end -- 3870
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3873
		self.run.joined = true -- 3874
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3875
		self:log("放下窗板") -- 3876
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3877
		return -- 3878
	end -- 3878
	if kind == "lower_curtain" then -- 3878
		for ____, curtain in ipairs(self.boxes) do -- 3881
			if curtain.id == "c2_curtain" then -- 3881
				curtain.broken = false -- 3883
				curtain.hidden = false -- 3884
			end -- 3884
		end -- 3884
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3887
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3888
		self:log("放下木帘") -- 3889
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3890
		return -- 3891
	end -- 3891
	if kind == "raise_latch" then -- 3891
		if wr.key == "c2-granary" and not self.cartDocked then -- 3891
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3895
			return -- 3896
		end -- 3896
		b.broken = true -- 3898
		self.objectiveDone = true -- 3899
		if wr.key == "c1-yard" then -- 3899
			self.run.c1Latch = true -- 3902
			self.run.joined = true -- 3903
			for ____, door in ipairs(self.boxes) do -- 3904
				if door.id == "c1_door" then -- 3904
					door.broken = true -- 3906
				end -- 3906
			end -- 3906
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3909
		else -- 3909
			self.run.c2Latch = true -- 3911
			self.run.joined = true -- 3912
		end -- 3912
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3914
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3915
		self:log("抬闩") -- 3916
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3917
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3918
	end -- 3918
end -- 3861
function Play.prototype.stepCampaignCart(self, dt, input) -- 3923
	local wr = self.room -- 3924
	local c = wr.cart -- 3925
	if c.bodyW <= 0 then -- 3925
		return -- 3927
	end -- 3927
	local p = self.player -- 3929
	local handleX = self.cartAxle + c.handleOffset -- 3930
	if not self.gripping then -- 3930
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3930
			self.gripping = true -- 3934
			self:flashSet("握住车柄 · 往右推车", 1) -- 3935
		end -- 3935
		return -- 3937
	end -- 3937
	if input.interact.pressed then -- 3937
		self.gripping = false -- 3940
		self:flashSet("松手", 0.5) -- 3941
		return -- 3942
	end -- 3942
	if not self.cartDocked then -- 3942
		if input.moveX ~= 0 and not self:stuckCart() then -- 3942
			self.cartAxle = math.max( -- 3946
				c.startX, -- 3946
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3946
			) -- 3946
		end -- 3946
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3946
			self.cartExposed = true -- 3951
			local gun = nil -- 3952
			local gi = 0 -- 3953
			do -- 3953
				gi = 0 -- 3954
				while gi < #self.enemies do -- 3954
					local e = self.enemies[gi + 1] -- 3955
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3955
						gun = e -- 3957
						break -- 3958
					end -- 3958
					gi = gi + 1 -- 3954
				end -- 3954
			end -- 3954
			if gun ~= nil then -- 3954
				self:campaignEnemyFire(gun) -- 3962
			end -- 3962
		end -- 3962
		p.x = self.cartAxle + c.handleOffset -- 3965
		p.y = c.baseY -- 3966
		p.depth = c.depth or 0 -- 3967
		p.vx = 0 -- 3968
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3968
			self.cartAxle = c.endX -- 3970
			self.cartDocked = true -- 3971
			self.gripping = false -- 3972
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3973
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3974
			self:flashSet("车轮入窝", 1.2) -- 3975
			self:log("车轮入窝") -- 3976
		end -- 3976
	end -- 3976
end -- 3923
function Play.prototype.stuckCart(self) -- 3982
	local i = 0 -- 3983
	do -- 3983
		i = 0 -- 3984
		while i < #self.boxes do -- 3984
			do -- 3984
				local b = self.boxes[i + 1] -- 3985
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3985
					goto __continue627 -- 3987
				end -- 3987
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3989
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3989
					return true -- 3991
				end -- 3991
			end -- 3991
			::__continue627:: -- 3991
			i = i + 1 -- 3984
		end -- 3984
	end -- 3984
	return false -- 3994
end -- 3982
function Play.prototype.stepCampaignGoal(self) -- 3998
	local wr = self.room -- 3999
	local c = wr.campaign -- 4000
	if c == nil then -- 4000
		return -- 4002
	end -- 4002
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4002
		self.objectiveDone = true -- 4005
	end -- 4005
	if c.goal == "reach_exit" then -- 4005
		self.objectiveDone = true -- 4008
	end -- 4008
	if not self.objectiveDone then -- 4008
		return -- 4011
	end -- 4011
	local p = self.player -- 4013
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4014
	if p.x < c.exitX or not partnerOk then -- 4014
		return -- 4016
	end -- 4016
	if self.run.story.segments[wr.key] ~= true then -- 4016
		self.run.story.segments[wr.key] = true -- 4020
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4021
	end -- 4021
	if wr.key == "escort5" then -- 4021
		self.escortDone = true -- 4025
		self.run.story.escortDone = true -- 4026
	end -- 4026
	if c.next ~= nil and c.next ~= "" then -- 4026
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4029
		self:flashSet("过关 · " .. c.next, 1.2) -- 4030
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4030
		self:requestRoom("gate", "军粮棚出口") -- 4033
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4034
	elseif not self.run.finished then -- 4034
		self.run.finished = true -- 4036
		self:flashSet( -- 4037
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4037
			2 -- 4037
		) -- 4037
		self:log("军粮棚清完 · 回城门") -- 4038
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4039
	end -- 4039
end -- 3998
function Play.prototype.stepCampaignPartner(self, dt) -- 4044
	local a = self.partner -- 4045
	local wr = self.room -- 4046
	local cp = wr.companion -- 4047
	if not a.alive then -- 4047
		return -- 4049
	end -- 4049
	local p = self.player -- 4051
	if self.craftBench.active then -- 4051
		a.vx = 0 -- 4054
		return -- 4055
	end -- 4055
	local wait = false -- 4057
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4058
	local targetDepth = p.depth -- 4059
	if self.run.joined == false then -- 4059
		wait = true -- 4061
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4062
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4063
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4063
		wait = true -- 4065
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4066
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4067
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4067
		wait = true -- 4069
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4070
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4071
	end -- 4071
	local bypass = cp and cp.groundBypass -- 4073
	if bypass ~= nil then -- 4073
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4073
			targetX = math.min( -- 4077
				targetX, -- 4077
				math.max(a.x, p.x - 52) -- 4077
			) -- 4077
		end -- 4077
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4079
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4082
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4083
		local lastDepth = a.depth -- 4084
		local lastX = a.x -- 4085
		a.h = CHILD_H -- 4086
		a.crouch = false -- 4087
		self:slideDepth( -- 4088
			a, -- 4088
			math.max( -- 4088
				-depthStep, -- 4088
				math.min(depthStep, walkDepth - lastDepth) -- 4088
			) -- 4088
		) -- 4088
		local dx = targetX - a.x -- 4089
		if math.abs(dx) > (wait and 18 or 74) then -- 4089
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4091
			a.facing = dx > 0 and 1 or -1 -- 4092
			self:slideX( -- 4093
				a, -- 4093
				a.facing * math.min( -- 4093
					math.abs(dx), -- 4093
					speed * dt -- 4093
				) -- 4093
			) -- 4093
		end -- 4093
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4095
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4096
		self:fallY(a, dt) -- 4097
		return -- 4098
	end -- 4098
	if self.partnerStuck > 0.3 then -- 4098
		a.x = a.x + a.facing * 44 -- 4102
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4103
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4104
		self.partnerLaneHold = 1.1 -- 4105
		self.partnerStuck = 0 -- 4106
	end -- 4106
	if self.partnerLaneHold > 0 then -- 4106
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4109
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4110
	end -- 4110
	local dx = targetX - a.x -- 4112
	local stopTol = wait and 18 or 74 -- 4113
	if math.abs(dx) > stopTol then -- 4113
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4115
		local before = a.x -- 4116
		a.vx = dx > 0 and speed or -speed -- 4117
		a.facing = dx > 0 and 1 or -1 -- 4118
		self:slideX(a, a.vx * dt) -- 4119
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4119
			a.vy = CHILD_JUMP -- 4122
			a.onGround = false -- 4123
		end -- 4123
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4125
	else -- 4125
		a.vx = 0 -- 4127
		self.partnerStuck = 0 -- 4128
	end -- 4128
	local dz = targetDepth - a.depth -- 4130
	if math.abs(dz) > 6 then -- 4130
		local step = math.max( -- 4132
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4132
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4132
		) -- 4132
		a.depth = a.depth + step -- 4133
	end -- 4133
	a.depthSpeed = 0 -- 4135
	a.h = CHILD_H -- 4136
	a.crouch = false -- 4137
	self:fallY(a, dt) -- 4138
end -- 4044
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4142
	local p = self.player -- 4143
	local i = 0 -- 4144
	do -- 4144
		i = 0 -- 4145
		while i < #self.enemies and not self.escortFailed do -- 4145
			do -- 4145
				local e = self.enemies[i + 1] -- 4146
				if e.kind == "target" then -- 4146
					if not e.alive then -- 4146
						if e.hitT > 0 then -- 4146
							e.hitT = e.hitT - dt -- 4151
						end -- 4151
						if e.hitT <= 0 then -- 4151
							e.alive = true -- 4154
							e.hitT = 0 -- 4155
						end -- 4155
					end -- 4155
					goto __continue658 -- 4158
				end -- 4158
				if not e.alive then -- 4158
					goto __continue658 -- 4161
				end -- 4161
				if e.kind == "breaker" then -- 4161
					self:stepBreaker(e, dt) -- 4164
					goto __continue658 -- 4165
				end -- 4165
				if e.kind == "shield" then -- 4165
					self:stepShield(e, dt, input) -- 4168
					goto __continue658 -- 4169
				end -- 4169
				local dx = e.x - p.x -- 4172
				if not e.awake then -- 4172
					if math.abs(dx) > 520 then -- 4172
						goto __continue658 -- 4175
					end -- 4175
					e.awake = true -- 4177
					e.fireCd = 48 -- 4178
					goto __continue658 -- 4179
				end -- 4179
				if math.abs(dx) > ENEMY_RANGE then -- 4179
					goto __continue658 -- 4182
				end -- 4182
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4182
					goto __continue658 -- 4187
				end -- 4187
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4187
					goto __continue658 -- 4190
				end -- 4190
				if self:blockedShot(e, p) then -- 4190
					if e.warnT > 0 then -- 4190
						e.warnT = 0 -- 4196
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4197
					end -- 4197
					goto __continue658 -- 4199
				end -- 4199
				if e.warnT > 0 then -- 4199
					e.warnT = e.warnT - 1 -- 4202
					if e.warnT <= 0 then -- 4202
						self:campaignEnemyFire(e) -- 4204
					end -- 4204
				elseif e.fireCd > 0 then -- 4204
					e.fireCd = e.fireCd - 1 -- 4207
					if e.fireCd <= 0 then -- 4207
						e.warnT = WARN_TICKS -- 4209
					end -- 4209
				else -- 4209
					e.fireCd = 40 -- 4212
				end -- 4212
			end -- 4212
			::__continue658:: -- 4212
			i = i + 1 -- 4145
		end -- 4145
	end -- 4145
end -- 4142
function Play.prototype.blockedShot(self, e, p) -- 4218
	local eDepth = e.depth or 0 -- 4219
	local ex = e.x -- 4220
	local ey = e.y + e.h * 0.62 -- 4222
	local px = p.x -- 4223
	local py = p.y + p.h * 0.55 -- 4224
	local dx = px - ex -- 4225
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4226
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4227
	if len < 0.01 then -- 4227
		return false -- 4229
	end -- 4229
	local ray = { -- 4233
		x = ex, -- 4234
		y = ey, -- 4234
		dx = dx / len, -- 4235
		dy = (py - ey) / len, -- 4235
		depth = eDepth, -- 4236
		dDepth = (p.depth - eDepth) / len -- 4236
	} -- 4236
	local best = -1 -- 4238
	local j = 0 -- 4239
	do -- 4239
		j = 0 -- 4240
		while j < #self.boxes do -- 4240
			do -- 4240
				local b = self.boxes[j + 1] -- 4241
				if b.broken == true or b.passable == true or b.hidden == true then -- 4241
					goto __continue681 -- 4243
				end -- 4243
				if b.id == "braced_shield" then -- 4243
					goto __continue681 -- 4248
				end -- 4248
				local t = hitBox(ray, b) -- 4250
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4250
					best = t -- 4254
				end -- 4254
			end -- 4254
			::__continue681:: -- 4254
			j = j + 1 -- 4240
		end -- 4240
	end -- 4240
	return best >= 0 -- 4257
end -- 4218
function Play.prototype.campaignEnemyFire(self, e) -- 4260
	local p = self.player -- 4261
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4262
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4262
		local ____self_bracedShield_121, ____hp_122 = self.bracedShield, "hp" -- 4262
		____self_bracedShield_121[____hp_122] = ____self_bracedShield_121[____hp_122] - 1 -- 4264
		if self.bracedShield.hp <= 0 then -- 4264
			self.boxes = __TS__ArrayFilter( -- 4266
				self.boxes, -- 4266
				function(____, b) return b.id ~= "braced_shield" end -- 4266
			) -- 4266
			self.bracedShield = nil -- 4267
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4268
		else -- 4268
			self:flashSet( -- 4270
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4270
				1 -- 4270
			) -- 4270
		end -- 4270
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4272
		return -- 4273
	end -- 4273
	if self:blockedShot(e, p) then -- 4273
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4276
		return -- 4277
	end -- 4277
	local cover = self:blockedByCover(e, p) -- 4279
	if cover ~= nil and self.coverHug then -- 4279
		self.coveredFlash = 0.5 -- 4281
		self:flashSet("掩体挡下", 0.6) -- 4282
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4283
		return -- 4288
	end -- 4288
	if self.invulnT > 0 then -- 4288
		return -- 4291
	end -- 4291
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4293
	self.craftT = 0 -- 4294
	self.hp = self.hp - 1 -- 4295
	self:emit("actorHit", { -- 4296
		target = "player", -- 4296
		amount = 1, -- 4296
		hp = self.hp, -- 4296
		maxHp = self.maxHp, -- 4296
		enemyX = e.x -- 4296
	}) -- 4296
	self:flashSet( -- 4297
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4297
		0.8 -- 4297
	) -- 4297
	if self.hp <= 0 then -- 4297
		self:campaignFailed() -- 4299
	end -- 4299
end -- 4260
function Play.prototype.stepShield(self, e, dt, input) -- 4304
	local p = self.player -- 4305
	local dx = p.x - e.x -- 4306
	local adx = math.abs(dx) -- 4307
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4310
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4311
	if adx > 44 then -- 4311
		local before = e.x -- 4313
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4314
		local nextX = math.max( -- 4315
			self.room.minX + 16, -- 4315
			math.min(self.room.maxX - 16, e.x + stepX) -- 4315
		) -- 4315
		if not self:enemyBlockedAtX(e, nextX) then -- 4315
			e.x = nextX -- 4317
		end -- 4317
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4317
			e.depth = math.max( -- 4321
				-32, -- 4321
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4321
			) -- 4321
		end -- 4321
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4321
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4326
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4327
		if not rollDodges and self.invulnT <= 0 then -- 4327
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4329
			self.craftT = 0 -- 4330
			self.hp = self.hp - 1 -- 4331
			self:emit("actorHit", { -- 4332
				target = "player", -- 4332
				amount = 1, -- 4332
				hp = self.hp, -- 4332
				maxHp = self.maxHp, -- 4332
				enemyX = e.x -- 4332
			}) -- 4332
			self:flashSet( -- 4333
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4333
				0.8 -- 4333
			) -- 4333
			if self.hp <= 0 then -- 4333
				self:campaignFailed() -- 4335
				return -- 4336
			end -- 4336
		end -- 4336
		e.swingT = 70 -- 4339
	end -- 4339
	if (e.swingT or 0) > 0 then -- 4339
		e.swingT = (e.swingT or 0) - 1 -- 4342
	end -- 4342
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4342
		local dd = p.depth - (e.depth or 0) -- 4345
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4346
	end -- 4346
end -- 4304
function Play.prototype.stepBreaker(self, e, dt) -- 4351
	local p = self.player -- 4352
	if e.awake ~= true then -- 4352
		if math.abs(p.x - e.x) < 560 then -- 4352
			e.awake = true -- 4355
		else -- 4355
			return -- 4357
		end -- 4357
	end -- 4357
	local target = nil -- 4360
	local bestD = 1000000000 -- 4361
	local i = 0 -- 4362
	do -- 4362
		i = 0 -- 4363
		while i < #self.boxes do -- 4363
			do -- 4363
				local b = self.boxes[i + 1] -- 4364
				if b.breakable == nil or b.broken == true then -- 4364
					goto __continue708 -- 4366
				end -- 4366
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4368
				if d < bestD then -- 4368
					bestD = d -- 4370
					target = b -- 4371
				end -- 4371
			end -- 4371
			::__continue708:: -- 4371
			i = i + 1 -- 4363
		end -- 4363
	end -- 4363
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4374
	local dx = tx - e.x -- 4375
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4376
	if math.abs(dx) > reach then -- 4376
		local before = e.x -- 4378
		local nextX = math.max( -- 4379
			self.room.minX + 16, -- 4379
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4379
		) -- 4379
		if not self:enemyBlockedAtX(e, nextX) then -- 4379
			e.x = nextX -- 4381
		end -- 4381
		if math.abs(e.x - before) < 0.3 then -- 4381
			e.depth = math.max( -- 4384
				-32, -- 4384
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4384
			) -- 4384
		end -- 4384
	elseif (e.swingT or 0) <= 0 then -- 4384
		e.swingT = 64 -- 4387
		if target ~= nil then -- 4387
			self:damageProp(target, 2) -- 4389
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4389
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4392
			self.craftT = 0 -- 4393
			self.hp = self.hp - 1 -- 4394
			self:emit("actorHit", { -- 4395
				target = "player", -- 4395
				amount = 1, -- 4395
				hp = self.hp, -- 4395
				maxHp = self.maxHp, -- 4395
				enemyX = e.x -- 4395
			}) -- 4395
			self:flashSet("破障手近身", 0.8) -- 4396
			if self.hp <= 0 then -- 4396
				self:campaignFailed() -- 4398
				return -- 4399
			end -- 4399
		end -- 4399
	end -- 4399
	if (e.swingT or 0) > 0 then -- 4399
		e.swingT = (e.swingT or 0) - 1 -- 4404
	end -- 4404
end -- 4351
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4409
	local half = e.w * 0.5 -- 4410
	local d = e.depth or 0 -- 4411
	local i = 0 -- 4412
	do -- 4412
		i = 0 -- 4413
		while i < #self.boxes do -- 4413
			do -- 4413
				local b = self.boxes[i + 1] -- 4414
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4414
					goto __continue721 -- 4416
				end -- 4416
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4416
					goto __continue721 -- 4419
				end -- 4419
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4419
					return true -- 4422
				end -- 4422
			end -- 4422
			::__continue721:: -- 4422
			i = i + 1 -- 4413
		end -- 4413
	end -- 4413
	return false -- 4425
end -- 4409
function Play.prototype.campaignFailed(self) -- 4428
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4428
		if self.escortFailed then -- 4428
			return -- 4433
		end -- 4433
		if self.useEscortDeathSummary then -- 4433
			local story = self.run.story -- 4435
			local st = story.talents -- 4436
			local ranksCopy = { -- 4437
				vitality = st and st.ranks.vitality or 0, -- 4438
				guard = st and st.ranks.guard or 0, -- 4439
				stride = st and st.ranks.stride or 0, -- 4440
				focus = st and st.ranks.focus or 0, -- 4441
				push_force = st and st.ranks.push_force or 0, -- 4442
				echo_wide = st and st.ranks.echo_wide or 0, -- 4443
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4444
				salvage = st and st.ranks.salvage or 0 -- 4445
			} -- 4445
			local cleared = 0 -- 4447
			local segKeys = { -- 4448
				"escort1", -- 4448
				"escort2", -- 4448
				"escort3", -- 4448
				"escort4", -- 4448
				"escort5" -- 4448
			} -- 4448
			local si = 0 -- 4449
			do -- 4449
				si = 0 -- 4450
				while si < #segKeys do -- 4450
					if story.segments[segKeys[si + 1]] == true then -- 4450
						cleared = cleared + 1 -- 4452
					end -- 4452
					si = si + 1 -- 4450
				end -- 4450
			end -- 4450
			self.escortFailed = true -- 4455
			self.escortFailedTicks = 0 -- 4456
			self.talentModalActive = false -- 4457
			self.craftBench.active = false -- 4458
			self.reloadT = 0 -- 4459
			self:closeReloadPuzzle() -- 4460
			self.gripping = false -- 4461
			self.escortSummary = { -- 4462
				roomKey = self.room.key, -- 4463
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4464
				seed = st ~= nil and st.randomState or self.run.seed, -- 4465
				equippedWeapon = self.equippedWeapon, -- 4466
				segmentsCleared = cleared, -- 4467
				ranks = ranksCopy -- 4468
			} -- 4468
			self:resetEscortAttempt() -- 4470
			self:flashSet("折返山道 · 重整再赴", 2) -- 4471
			self:log("男主线折返 · 展示小结") -- 4472
			self:emit("campaignFailed", { -- 4473
				room = self.room.key, -- 4474
				hp = 0, -- 4474
				maxHp = self.maxHp, -- 4474
				reset = true, -- 4475
				to = "escort1", -- 4475
				route = self.storyRoute, -- 4475
				summary = true -- 4475
			}) -- 4475
			return -- 4477
		end -- 4477
		self:restartEscortRun() -- 4479
		return -- 4480
	end -- 4480
	local p = self.player -- 4482
	self.hp = self.maxHp -- 4483
	self.invulnT = INVULN_RESPAWN_TICKS -- 4484
	self.reloadT = 0 -- 4485
	self:closeReloadPuzzle() -- 4486
	self.gripping = false -- 4487
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4488
	self:log("被击倒") -- 4489
	p.x = self.room.minX + 90 -- 4490
	p.y = 0 -- 4491
	p.depth = 0 -- 4492
	p.vx = 0 -- 4493
	p.vy = 0 -- 4494
	p.onGround = true -- 4495
	p.rollT = 0 -- 4496
	self.partner.x = p.x - 50 -- 4497
	self.partner.y = 0 -- 4498
	self.partner.depth = 0 -- 4499
	self.cam.x = p.x -- 4500
	local i = 0 -- 4501
	do -- 4501
		i = 0 -- 4502
		while i < #self.enemies do -- 4502
			do -- 4502
				local e = self.enemies[i + 1] -- 4503
				if not e.alive then -- 4503
					goto __continue733 -- 4505
				end -- 4505
				e.x = e.homeX == nil and e.x or e.homeX -- 4507
				e.warnT = 0 -- 4508
				e.fireCd = 40 -- 4509
				e.swingT = 0 -- 4510
				e.awake = false -- 4511
			end -- 4511
			::__continue733:: -- 4511
			i = i + 1 -- 4502
		end -- 4502
	end -- 4502
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4513
end -- 4428
function Play.prototype.isEscortRoom(self) -- 4517
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4518
end -- 4517
function Play.prototype.confirmEscortRestart(self) -- 4522
	if not self.escortFailed then -- 4522
		return false -- 4524
	end -- 4524
	self:requestRoom("escort1", "男主线失败重开") -- 4526
	return true -- 4527
end -- 4522
function Play.prototype.restartEscortRun(self) -- 4531
	self:resetEscortAttempt() -- 4532
	self:requestRoom("escort1", "男主线失败重开") -- 4533
end -- 4531
function Play.prototype.resetEscortAttempt(self) -- 4541
	local story = self.run.story -- 4542
	local inv = self.run.inventory -- 4543
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4544
	local nextAttempt = prevAttempt + 1 -- 4545
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4546
	if vitBonus > 0 then -- 4546
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4548
		story.maxHp = self.maxHp -- 4549
	end -- 4549
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4551
	self.hp = self.maxHp -- 4552
	story.hp = self.maxHp -- 4553
	story.cp = nil -- 4554
	self.checkpointSnap = nil -- 4555
	story.carry = false -- 4556
	self.carryOn = false -- 4557
	story.craftedWeapon = "" -- 4558
	self.equippedWeapon = "standard_gun" -- 4559
	story.equippedWeapon = "standard_gun" -- 4560
	story.escortDone = false -- 4561
	self.escortDone = false -- 4562
	story.segments = {} -- 4563
	inv.wood = 0 -- 4564
	inv.bell = 0 -- 4565
	inv.scrap = 0 -- 4566
	inv.wedge = 0 -- 4567
	inv.ammo = 0 -- 4568
	inv.quickbelt = 0 -- 4569
	inv.shield = 0 -- 4570
	inv.pass = 0 -- 4571
	local taken = self.run.taken -- 4572
	local keys = __TS__ObjectKeys(taken) -- 4573
	local i = 0 -- 4574
	do -- 4574
		i = 0 -- 4575
		while i < #keys do -- 4575
			local k = keys[i + 1] -- 4576
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4576
				__TS__Delete(taken, k) -- 4578
			end -- 4578
			i = i + 1 -- 4575
		end -- 4575
	end -- 4575
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4581
	do -- 4581
		i = 0 -- 4582
		while i < #propKeys do -- 4582
			local pk = propKeys[i + 1] -- 4583
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4583
				__TS__Delete(self.run.props, pk) -- 4586
			end -- 4586
			i = i + 1 -- 4582
		end -- 4582
	end -- 4582
	self.bracedShield = nil -- 4589
	self.talentModalActive = false -- 4590
	self.run.joined = true -- 4591
	self.reloadT = 0 -- 4592
	self:closeReloadPuzzle() -- 4593
	self.gripping = false -- 4594
	self.sessionDirty = true -- 4595
	self:flashSet( -- 4596
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4596
		2 -- 4596
	) -- 4596
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4597
	if not self.useEscortDeathSummary then -- 4597
		self:emit("campaignFailed", { -- 4599
			room = self.room.key, -- 4600
			hp = 0, -- 4600
			maxHp = self.maxHp, -- 4600
			reset = true, -- 4601
			to = "escort1", -- 4601
			route = self.storyRoute, -- 4601
			attempt = nextAttempt -- 4601
		}) -- 4601
	end -- 4601
end -- 4541
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4607
	local i = 0 -- 4608
	do -- 4608
		i = 0 -- 4609
		while i < #self.enemies do -- 4609
			do -- 4609
				if i == skipIndex then -- 4609
					goto __continue750 -- 4611
				end -- 4611
				local e = self.enemies[i + 1] -- 4613
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4613
					goto __continue750 -- 4615
				end -- 4615
				e.awake = true -- 4617
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4618
				e.warnT = 0 -- 4619
			end -- 4619
			::__continue750:: -- 4619
			i = i + 1 -- 4609
		end -- 4609
	end -- 4609
end -- 4607
function Play.prototype.stepEnemies(self, dt, input) -- 4623
	local i = 0 -- 4624
	do -- 4624
		i = 0 -- 4625
		while i < #self.enemies do -- 4625
			local e = self.enemies[i + 1] -- 4626
			if e.hitT > 0 then -- 4626
				e.hitT = e.hitT - dt -- 4628
			end -- 4628
			i = i + 1 -- 4625
		end -- 4625
	end -- 4625
	if self.coveredFlash > 0 then -- 4625
		self.coveredFlash = self.coveredFlash - dt -- 4632
	end -- 4632
	if self.isCampaign then -- 4632
		self:stepCampaignEnemies(dt, input) -- 4635
		return -- 4636
	end -- 4636
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4636
		return -- 4640
	end -- 4640
	do -- 4640
		i = 0 -- 4642
		while i < #self.enemies do -- 4642
			do -- 4642
				local e = self.enemies[i + 1] -- 4643
				if not e.alive then -- 4643
					goto __continue761 -- 4645
				end -- 4645
				if e.warnT > 0 then -- 4645
					e.warnT = e.warnT - 1 -- 4648
					if e.warnT <= 0 then -- 4648
						self:enemyFire(e, input) -- 4650
					end -- 4650
					goto __continue761 -- 4652
				end -- 4652
				if e.fireCd > 0 then -- 4652
					e.fireCd = e.fireCd - 1 -- 4655
					if e.fireCd <= 0 then -- 4655
						e.warnT = WARN_TICKS -- 4657
					end -- 4657
				else -- 4657
					e.warnT = WARN_TICKS -- 4661
				end -- 4661
			end -- 4661
			::__continue761:: -- 4661
			i = i + 1 -- 4642
		end -- 4642
	end -- 4642
end -- 4623
function Play.prototype.enemyFire(self, e, input) -- 4667
	local p = self.player -- 4668
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4668
		self:flashSet("枪声响在远处", 0.4) -- 4670
		e.fireCd = FIRE_COOLDOWN -- 4671
		return -- 4672
	end -- 4672
	if self:blockedShot(e, p) then -- 4672
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4675
		e.fireCd = FIRE_COOLDOWN -- 4676
		return -- 4677
	end -- 4677
	local cover = self:blockedByCover(e, p) -- 4680
	local hugging = cover ~= nil -- 4681
	self.coverBlocking = hugging -- 4682
	local covered = hugging and input.cover.held -- 4683
	if covered then -- 4683
		self.coveredFlash = 0.5 -- 4685
		self:flashSet("掩体挡下", 0.5) -- 4686
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4687
		e.fireCd = FIRE_COOLDOWN -- 4692
		return -- 4693
	end -- 4693
	if self.invulnT > 0 then -- 4693
		e.fireCd = FIRE_COOLDOWN -- 4696
		return -- 4697
	end -- 4697
	self.invulnT = INVULN_HIT_TICKS -- 4699
	self.hp = self.hp - 1 -- 4700
	self:emit("actorHit", { -- 4701
		target = "player", -- 4701
		amount = 1, -- 4701
		hp = self.hp, -- 4701
		maxHp = self.maxHp, -- 4701
		enemyX = e.x -- 4701
	}) -- 4701
	self:flashSet( -- 4702
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4702
		0.7 -- 4702
	) -- 4702
	e.fireCd = FIRE_COOLDOWN -- 4703
	if self.hp <= 0 then -- 4703
		self:gateFailed() -- 4705
	end -- 4705
end -- 4667
function Play.prototype.blockedByCover(self, enemy, p) -- 4710
	local b = self:coverAt(p) -- 4711
	if b == nil then -- 4711
		return nil -- 4713
	end -- 4713
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4715
end -- 4710
function Play.prototype.gateFailed(self) -- 4719
	local ____temp_139 -- 4720
	if self.room.story == nil then -- 4720
		____temp_139 = nil -- 4720
	else -- 4720
		____temp_139 = self.room.story.gate -- 4720
	end -- 4720
	local g = ____temp_139 -- 4720
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4721
	self.hp = self.maxHp -- 4722
	self.gateTick = 0 -- 4723
	self.gateSpawned = 0 -- 4724
	self.enemies = {} -- 4725
	self.gateFailCount = self.gateFailCount + 1 -- 4726
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4728
	self.player.y = 0 -- 4729
	self.player.vy = 0 -- 4730
	self.player.depth = 0 -- 4731
	self.player.depthSpeed = 0 -- 4732
	self.player.onGround = true -- 4733
	self.player.crouch = false -- 4734
	self.player.h = SOLDIER_H -- 4735
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4736
	self.partner.y = 0 -- 4737
	self.partner.vy = 0 -- 4738
	self.partner.depth = 0 -- 4739
	self.partner.depthSpeed = 0 -- 4740
	self.partner.onGround = true -- 4741
	self.cam.x = self.player.x -- 4742
	self.phase = "gate-idle" -- 4743
	self.phaseTick = 0 -- 4744
	self.coverHug = false -- 4745
	self.coverBlocking = false -- 4746
	self.coverEntity = "" -- 4747
	self.gateNeedConfirm = true -- 4748
	self.gateRestartArmed = false -- 4749
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4750
end -- 4719
function Play.prototype.finishOutsideCart(self) -- 4754
	self.redCartMemoryT = 30 -- 4755
	if self.run.story ~= nil then -- 4755
		self.run.story.segments.outside_cart = true -- 4757
		self.run.story.segments.outside_memory = true -- 4758
	end -- 4758
	self.sessionDirty = true -- 4760
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4761
end -- 4754
function Play.prototype.stepInteract(self, dt, input) -- 4764
	local p = self.player -- 4765
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4766
	local calmUsed = self.calmConsumed -- 4767
	self.calmConsumed = false -- 4768
	local calming = self.escort.state == "calming" -- 4770
	self.focusCart = false -- 4771
	if self.room.key == "outside" then -- 4771
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4773
	end -- 4773
	if not calmUsed and not calming then -- 4773
		self:stepCart(dt, input) -- 4777
	end -- 4777
	if calmUsed then -- 4777
		self:flashSet("安抚 · 敲两下", 0.8) -- 4782
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4782
		if self.knockT > 0 then -- 4782
			self.knocks = self.knocks + 1 -- 4786
		else -- 4786
			self.knocks = 1 -- 4788
		end -- 4788
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4790
		self.knockT = 1.2 -- 4791
		if self.knocks >= 2 then -- 4791
			self:flashSet("敲两下", 0.8) -- 4793
			self.knocks = 0 -- 4794
		else -- 4794
			self:flashSet("敲一下", 0.5) -- 4796
		end -- 4796
	elseif self.knockT > 0 then -- 4796
		self.knockT = self.knockT - dt -- 4799
		if self.knockT <= 0 then -- 4799
			self.knocks = 0 -- 4801
		end -- 4801
	end -- 4801
	local i = 0 -- 4806
	do -- 4806
		i = 0 -- 4807
		while i < #self.room.marks do -- 4807
			do -- 4807
				local m = self.room.marks[i + 1] -- 4808
				if m.kind ~= 0 then -- 4808
					goto __continue791 -- 4810
				end -- 4810
				local subjects = {self.partner, self.player} -- 4812
				local k = 0 -- 4813
				do -- 4813
					k = 0 -- 4814
					while k < #subjects do -- 4814
						do -- 4814
							local s = subjects[k + 1] -- 4815
							if not s.alive then -- 4815
								goto __continue794 -- 4817
							end -- 4817
							local dx = s.x - m.x -- 4819
							local dy = s.y - m.y -- 4820
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4820
								self.checkpoint = m.x -- 4822
								self.checkpointCartAxle = self.cartAxle -- 4823
								if self.isCampaign then -- 4823
									self:captureCheckpoint(m.x) -- 4826
								end -- 4826
								if self.room.cart.bodyW > 0 then -- 4826
									if self.cartDocked then -- 4826
										self:flashSet("检查点 · 车已落窝", 1) -- 4830
									else -- 4830
										self:flashSet("检查点 · 车还没到位", 1) -- 4832
									end -- 4832
								else -- 4832
									self:flashSet("检查点", 1) -- 4835
								end -- 4835
							end -- 4835
						end -- 4835
						::__continue794:: -- 4835
						k = k + 1 -- 4814
					end -- 4814
				end -- 4814
			end -- 4814
			::__continue791:: -- 4814
			i = i + 1 -- 4807
		end -- 4807
	end -- 4807
	self:checkCarryGate() -- 4841
end -- 4764
function Play.prototype.bottleAimHeld(self, input) -- 4844
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4845
end -- 4844
function Play.prototype.cancelBottleAim(self, input) -- 4849
	self.aimHold = 0 -- 4850
	self.bottleAimX = -1 -- 4851
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4852
end -- 4849
function Play.prototype.bottleOnShelf(self) -- 4855
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4856
end -- 4855
function Play.prototype.canPickUpBottle(self) -- 4859
	local bottle = self.room.bottle -- 4860
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4860
		return false -- 4861
	end -- 4861
	local dx = self.player.x - bottle.x -- 4862
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4863
	return dx * dx + dy * dy < 56 * 56 -- 4864
end -- 4859
function Play.prototype.stepVillage(self, dt, input) -- 4868
	if self.room.key ~= "village" then -- 4868
		return -- 4870
	end -- 4870
	local p = self.player -- 4872
	local scav = self.room.scavenger -- 4873
	if input.interact.pressed and self:canPickUpBottle() then -- 4873
		self.hasBottle = true -- 4877
		self:flashSet("拾起瓶子", 0.8) -- 4878
	end -- 4878
	if self.hasBottle then -- 4878
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4883
		local rawAimHeld = self:bottleAimHeld(input) -- 4884
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4885
		if input.bottleCanceled then -- 4885
			self:cancelBottleAim(input) -- 4887
		elseif self.bottleAimCancelLatch then -- 4887
			self.bottleAimCancelLatch = rawAimHeld -- 4889
		elseif rawAimHeld then -- 4889
			self.aimHold = self.aimHold + dt -- 4891
			if self.aimHold > 1.2 then -- 4891
				self.aimHold = 1.2 -- 4893
			end -- 4893
			local cached = self:bottleEnd() -- 4896
			self.bottleAimX = cached.x -- 4897
			self.bottleAimY = cached.y -- 4898
			self.bottleAimDepth = cached.depth -- 4899
			self.bottleAimHitBasin = cached.hitBasin -- 4900
		else -- 4900
			if rawAimReleased then -- 4900
				if self.aimHold < 0.12 then -- 4900
					self:flashSet( -- 4904
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4904
						0.9 -- 4904
					) -- 4904
				else -- 4904
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4906
					self:throwBottle(____end) -- 4909
				end -- 4909
			end -- 4909
			self:cancelBottleAim() -- 4912
		end -- 4912
	else -- 4912
		self.aimHold = 0 -- 4915
		self.bottleAimX = -1 -- 4916
		self.bottleAimCancelLatch = false -- 4917
	end -- 4917
	local fly = self.bottleFly -- 4922
	if fly ~= nil then -- 4922
		fly.t = fly.t + dt -- 4924
		fly.x = fly.x0 + fly.vx * fly.t -- 4925
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4926
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4927
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4927
			self:landBottle(fly) -- 4929
		end -- 4929
	end -- 4929
	if self.bottleLandT > 0 then -- 4929
		self.bottleLandT = self.bottleLandT - dt -- 4933
	end -- 4933
	if scav ~= nil then -- 4933
		self:stepScav(dt, scav) -- 4937
	end -- 4937
	local line = self.room.passLine -- 4940
	if line ~= nil and not self.passed and p.x >= line then -- 4940
		self.passed = true -- 4942
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4943
	end -- 4943
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4946
	if underTable then -- 4946
		self.footHintT = self.footHintT - 1 -- 4948
		if self.footHintT <= 0 then -- 4948
			self.footHintT = 90 -- 4950
			local scavX = self.scavX -- 4951
			local near = math.abs(scavX - p.x) < 120 -- 4952
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4953
			local heard = self.scavState == "chase" or near and not walkingAway -- 4954
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4955
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4956
		end -- 4956
	else -- 4956
		self.footHintT = 0 -- 4959
	end -- 4959
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4959
		self.ditchHinted = true -- 4963
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 4964
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4965
	end -- 4965
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 4968
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4968
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4971
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4972
	end -- 4972
end -- 4868
function Play.prototype.bottleEnd(self) -- 4977
	if self.bottleMapper ~= nil then -- 4977
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 4979
		hit.x = math.max( -- 4980
			self.room.minX + 12, -- 4980
			math.min(self.room.maxX - 12, hit.x) -- 4980
		) -- 4980
		return hit -- 4981
	end -- 4981
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4983
	local clampedX = math.max( -- 4986
		self.room.minX + 12, -- 4986
		math.min(self.room.maxX - 12, aim.x) -- 4986
	) -- 4986
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4987
	return {x = clampedX, y = g, depth = 0} -- 4988
end -- 4977
function Play.prototype.throwBottle(self, ____end) -- 4992
	local tx = ____end.x -- 4993
	local ty = ____end.y -- 4994
	local p = self.player -- 4995
	local dir = tx >= p.x and 1 or -1 -- 4997
	p.facing = dir -- 4998
	local x0 = p.x + dir * 10 -- 4999
	local y0 = p.y + p.h * 0.7 -- 5000
	self.bottleTargetX = tx -- 5001
	self.bottleTargetY = ty -- 5002
	self.bottleSurfaceY = ty -- 5003
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5004
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5005
	self.bottleFly = { -- 5006
		x = x0, -- 5006
		y = y0, -- 5006
		x0 = x0, -- 5006
		y0 = y0, -- 5006
		vx = vx, -- 5006
		vy = vy, -- 5006
		t = 0, -- 5006
		startDepth = p.depth, -- 5006
		target = ____end -- 5006
	} -- 5006
	self.hasBottle = false -- 5007
	self:flashSet("投出", 0.4) -- 5008
	self:emit( -- 5009
		"bottleThrown", -- 5009
		{ -- 5009
			fromX = x0, -- 5010
			fromY = y0, -- 5011
			targetX = tx, -- 5012
			targetY = ty, -- 5013
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5014
		} -- 5014
	) -- 5014
end -- 4992
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5019
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5019
		return "soft" -- 5021
	end -- 5021
	local ____hitBasin_140 = hitBasin -- 5023
	if ____hitBasin_140 == nil then -- 5023
		____hitBasin_140 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5023
	end -- 5023
	if ____hitBasin_140 then -- 5023
		return "iron" -- 5024
	end -- 5024
	return "brick" -- 5026
end -- 5019
function Play.prototype.landBottle(self, fly) -- 5030
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5031
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5032
	local s = self.room.scavenger -- 5033
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5034
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5035
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5036
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5037
	self.bottleFly = nil -- 5038
	self.bottleTargetX = -1 -- 5039
	self.bottleTargetY = 0 -- 5040
	self.bottleSurfaceY = -1 -- 5041
	self.bottleLandX = x -- 5042
	self.bottleLandY = y -- 5043
	self.bottleLandDepth = fly.target.depth -- 5044
	self.bottleLandSurface = surface -- 5045
	self.bottleLandT = 0.9 -- 5046
	self:emit("bottleLanded", { -- 5047
		x = x, -- 5048
		y = y, -- 5049
		surface = surface, -- 5050
		heard = heard, -- 5051
		resonance = surface == "iron", -- 5052
		stallTicks = heard and stallTicks or 0, -- 5053
		scavState = self.scavState -- 5054
	}) -- 5054
	self:hearBottle(x, surface) -- 5056
end -- 5030
function Play.prototype.hearBottle(self, x, surface) -- 5060
	if surface == nil then -- 5060
		surface = "brick" -- 5060
	end -- 5060
	local s = self.room.scavenger -- 5061
	if s == nil then -- 5061
		return -- 5063
	end -- 5063
	if surface == "soft" then -- 5063
		self:flashSet("落在软土 · 没出声", 0.8) -- 5066
		return -- 5067
	end -- 5067
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5069
	if math.abs(x - self.scavX) > effRange then -- 5069
		self:flashSet("落地 · 他没听见", 0.6) -- 5071
		return -- 5072
	end -- 5072
	self.scavState = "turn" -- 5074
	self.scavT = s.hearTicks -- 5075
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5076
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5077
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5078
end -- 5060
function Play.prototype.stepScav(self, dt, s) -- 5082
	if self.scavState == "chase" then -- 5082
		return -- 5085
	end -- 5085
	if self.scavState == "turn" then -- 5085
		self.scavT = self.scavT - 1 -- 5088
		if self.scavT <= 0 then -- 5088
			self.scavState = "walk" -- 5090
		end -- 5090
		return -- 5092
	end -- 5092
	if self.scavState == "walk" then -- 5092
		local d = self.scavTargetX - self.scavX -- 5095
		if math.abs(d) < 4 then -- 5095
			self.scavState = "stall" -- 5097
			self.scavT = s.stallTicks + self.scavStallBonus -- 5098
			self.scavStallBonus = 0 -- 5099
			return -- 5100
		end -- 5100
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5102
		return -- 5103
	end -- 5103
	if self.scavState == "stall" then -- 5103
		self.scavT = self.scavT - 1 -- 5106
		if self.scavT <= 0 then -- 5106
			self.scavState = "back" -- 5108
		end -- 5108
		return -- 5110
	end -- 5110
	if self.scavState == "back" then -- 5110
		local home = math.max( -- 5113
			s.x0, -- 5113
			math.min(s.x1, self.scavX) -- 5113
		) -- 5113
		if math.abs(home - self.scavX) < 2 then -- 5113
			self.scavState = "patrol" -- 5115
			return -- 5116
		end -- 5116
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5118
		return -- 5119
	end -- 5119
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5121
	if self.scavX >= s.x1 then -- 5121
		self.scavX = s.x1 -- 5123
		self.scavDir = -1 -- 5124
	elseif self.scavX <= s.x0 then -- 5124
		self.scavX = s.x0 -- 5126
		self.scavDir = 1 -- 5127
	end -- 5127
end -- 5082
function Play.prototype.stepCart(self, dt, input) -- 5135
	local p = self.player -- 5136
	local c = self.room.cart -- 5137
	if self.gripping then -- 5137
		if not input.interact.held then -- 5137
			self.gripping = false -- 5141
			self:flashSet("松开车把", 0.4) -- 5142
			return -- 5143
		end -- 5143
	else -- 5143
		if not input.interact.pressed then -- 5143
			return -- 5147
		end -- 5147
		if not self:cartHandleInReach(p) then -- 5147
			return -- 5150
		end -- 5150
		local track = c.depth or 0 -- 5152
		if self:limitDepth(p, track) ~= track then -- 5152
			return -- 5154
		end -- 5154
		p.depth = track -- 5156
		p.depthSpeed = 0 -- 5157
		self.gripping = true -- 5158
		self:flashSet("握住车把", 0.4) -- 5159
		return -- 5160
	end -- 5160
	if self.cartDocked then -- 5160
		return -- 5164
	end -- 5164
	local dir = input.moveX -- 5166
	if dir == 0 then -- 5166
		return -- 5168
	end -- 5168
	local lo = math.min(c.startX, c.endX) -- 5170
	local hi = math.max(c.startX, c.endX) -- 5171
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5172
	if next < lo then -- 5172
		next = lo -- 5174
	end -- 5174
	if next > hi then -- 5174
		next = hi -- 5177
	end -- 5177
	local delta = next - self.cartAxle -- 5179
	if delta == 0 then -- 5179
		return -- 5181
	end -- 5181
	self.cartAxle = next -- 5183
	p.x = p.x + delta -- 5184
	p.facing = dir > 0 and 1 or -1 -- 5185
	self:slideX(p, 0) -- 5186
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5186
		self.gripping = false -- 5188
		self:flashSet("跟不上了，脱手", 0.6) -- 5189
		return -- 5190
	end -- 5190
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5190
		self.cartDocked = true -- 5193
		self.gripping = false -- 5194
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5195
		self:flashSet("车轮落窝", 1.2) -- 5196
		if self.room.key == "outside" then -- 5196
			self:finishOutsideCart() -- 5198
		end -- 5198
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5198
		self:flashSet("车轮回到起点", 0.5) -- 5201
	end -- 5201
end -- 5135
function Play.prototype.requestRoom(self, key, reason) -- 5209
	if self.wantRoom ~= "" then -- 5209
		return -- 5213
	end -- 5213
	self.wantRoom = key -- 5215
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5216
end -- 5209
function Play.prototype.checkCarryGate(self) -- 5223
	if self.room.key == "checkpoint" then -- 5223
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5223
			self.carryCartAxle = self.cartAxle -- 5226
			self.carryCartDocked = self.cartDocked -- 5227
			self:requestRoom("gate", "检查站出口") -- 5228
			self:flashSet("出检查站 · 城门", 1.2) -- 5229
		end -- 5229
		return -- 5231
	end -- 5231
	if self.room.key == "outside" then -- 5231
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5231
			self.carryCartAxle = self.cartAxle -- 5237
			self.carryCartDocked = self.cartDocked -- 5238
			self:requestRoom("village", "墙根走完") -- 5239
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5240
		end -- 5240
	end -- 5240
end -- 5223
function Play.prototype.aimAt(self, wx, wy) -- 5247
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5248
	self.aimX = s.x -- 5249
	self.aimY = s.y -- 5250
end -- 5247
function Play.prototype.shoot(self, a) -- 5253
	if self.isCampaign and self.reloadT > 0 then -- 5253
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5255
		return -- 5256
	end -- 5256
	local ox = a.x + a.facing * 8 -- 5258
	local muzzleY = a.y + a.h * 0.72 -- 5259
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5260
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5262
	local dx = aim.x - ox -- 5265
	local dy = aim.y - oy -- 5266
	local len = math.sqrt(dx * dx + dy * dy) -- 5267
	if len < 0.001 then -- 5267
		dx = a.facing -- 5269
		dy = 0 -- 5270
	else -- 5270
		dx = dx / len -- 5272
		dy = dy / len -- 5273
	end -- 5273
	if dx ~= 0 then -- 5273
		a.facing = dx > 0 and 1 or -1 -- 5276
	end -- 5276
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5279
	local hitEnemy = self:raycastEnemies(ray) -- 5280
	local tEnemy = hitEnemy.t -- 5281
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5282
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5283
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5284
	local tWall = solid.t -- 5285
	local rawEffect = self:consumeReloadEffect() -- 5287
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5288
	local reloadEffect = rawEffect -- 5289
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5291
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5292
	self.trace = { -- 5294
		x0 = ox, -- 5294
		y0 = oy, -- 5294
		x1 = ox + dx * t, -- 5294
		y1 = oy + dy * t, -- 5294
		hit = hit -- 5294
	} -- 5294
	self.traceT = 0.12 -- 5295
	self:applyFireDanger(ox) -- 5296
	local killed = false -- 5297
	if hit then -- 5297
		local i = hitEnemy.index -- 5299
		local e = self.enemies[i + 1] -- 5300
		local impactY = oy + dy * tEnemy -- 5301
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5302
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5303
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5303
			local pushRank = self:talentRank("push_force") -- 5305
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5306
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5307
			e.hitT = 0.3 -- 5308
			if reloadEffect == "push" then -- 5308
				local kb = 46 + 24 * pushRank -- 5310
				e.x = math.max( -- 5311
					self.room.minX + 20, -- 5311
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5311
				) -- 5311
				if pushRank > 0 then -- 5311
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5313
				end -- 5313
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5315
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5316
			else -- 5316
				self:flashSet( -- 5318
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5318
					0.8 -- 5318
				) -- 5318
			end -- 5318
			self:emit("shotResolved", { -- 5320
				hit = true, -- 5321
				enemyIndex = i, -- 5321
				enemyX = e.x, -- 5321
				aimX = aim.x, -- 5321
				aimY = aim.y, -- 5321
				impactX = ox + dx * t, -- 5322
				impactY = oy + dy * t, -- 5322
				shield = true -- 5322
			}) -- 5322
			self:beginReload() -- 5324
			return -- 5325
		end -- 5325
		e.alive = false -- 5327
		e.hitT = 0.4 -- 5328
		killed = true -- 5329
		self:flashSet("命中", 0.6) -- 5330
		self:dropFor(e) -- 5331
		local lpRank = self:talentRank("lantern_pierce") -- 5332
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5332
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5334
			self:blindNearby(e, blindRadius, i) -- 5335
		end -- 5335
		if reloadEffect == "push" then -- 5335
			local pushRank = self:talentRank("push_force") -- 5338
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5339
			if pushRank > 0 then -- 5339
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5341
			end -- 5341
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5343
		elseif reloadEffect == "echo" then -- 5343
			local echoRank = self:talentRank("echo_wide") -- 5345
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5346
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5347
		elseif reloadEffect == "light" then -- 5347
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5349
		end -- 5349
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5349
		self:damageProp(solid.box, 1) -- 5352
	else -- 5352
		self:flashSet("打空", 0.35) -- 5354
	end -- 5354
	if self.isCampaign then -- 5354
		self:beginReload() -- 5357
	end -- 5357
	self:emit("shotResolved", { -- 5359
		hit = hit, -- 5360
		enemyIndex = hit and hitEnemy.index or -1, -- 5361
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5362
		aimX = aim.x, -- 5363
		aimY = aim.y, -- 5364
		impactX = ox + dx * t, -- 5365
		impactY = oy + dy * t -- 5366
	}) -- 5366
end -- 5253
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5371
	local i = 0 -- 5372
	do -- 5372
		i = 0 -- 5373
		while i < #self.enemies do -- 5373
			do -- 5373
				if i == skipIndex then -- 5373
					goto __continue897 -- 5375
				end -- 5375
				local e = self.enemies[i + 1] -- 5377
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5377
					goto __continue897 -- 5379
				end -- 5379
				e.warnT = 0 -- 5381
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5382
				local pushDir = e.x >= center.x and 1 or -1 -- 5383
				e.x = math.max( -- 5384
					self.room.minX + 20, -- 5384
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5384
				) -- 5384
			end -- 5384
			::__continue897:: -- 5384
			i = i + 1 -- 5373
		end -- 5373
	end -- 5373
end -- 5371
function Play.prototype.applyFireDanger(self, shotX) -- 5389
	local ____temp_146 = self.isCampaign and self.run.joined -- 5390
	if ____temp_146 then -- 5390
		local ____opt_141 = self.room.campaign -- 5390
		local ____temp_145 = (____opt_141 and ____opt_141.chapter) == "S" -- 5391
		if not ____temp_145 then -- 5391
			local ____opt_143 = self.room.campaign -- 5391
			____temp_145 = (____opt_143 and ____opt_143.chapter) == "C" -- 5391
		end -- 5391
		____temp_146 = ____temp_145 -- 5390
	end -- 5390
	local isStorySc = ____temp_146 -- 5390
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5390
		return -- 5393
	end -- 5393
	local dangerX = shotX -- 5395
	local best = -1 -- 5396
	local bestD = 1000000000 -- 5397
	local i = 0 -- 5398
	do -- 5398
		i = 0 -- 5399
		while i < #self.enemies do -- 5399
			do -- 5399
				local e = self.enemies[i + 1] -- 5400
				if not e.alive then -- 5400
					goto __continue903 -- 5402
				end -- 5402
				local d = math.abs(e.x - self.partner.x) -- 5404
				if d < bestD then -- 5404
					bestD = d -- 5406
					best = i -- 5407
				end -- 5407
			end -- 5407
			::__continue903:: -- 5407
			i = i + 1 -- 5399
		end -- 5399
	end -- 5399
	if best >= 0 then -- 5399
		dangerX = self.enemies[best + 1].x -- 5411
	end -- 5411
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5411
		return -- 5415
	end -- 5415
	local exposed = self:childExposed(dangerX) -- 5417
	local before = self.escort.fear -- 5418
	local dangerId = self.nextDangerId -- 5419
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5420
	self.nextDangerId = self.nextDangerId + 1 -- 5421
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5422
	if after > before then -- 5422
		self:flashSet( -- 5424
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5424
			1 -- 5424
		) -- 5424
	elseif not exposed then -- 5424
		self:flashSet("枪声没够到她", 0.5) -- 5426
	end -- 5426
end -- 5389
function Play.prototype.childExposed(self, dangerX) -- 5431
	local c = self.partner -- 5432
	if not c.alive then -- 5432
		return false -- 5434
	end -- 5434
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5434
		self.boxes, -- 5437
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5437
	) then -- 5437
		return false -- 5438
	end -- 5438
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5438
		return false -- 5441
	end -- 5441
	local toDanger = dangerX - c.x -- 5443
	local toPlayer = self.player.x - c.x -- 5444
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5444
		return false -- 5447
	end -- 5447
	return true -- 5449
end -- 5431
function Play.prototype.raycastEnemies(self, ray) -- 5453
	local best = -1 -- 5454
	local bestI = -1 -- 5455
	do -- 5455
		local i = 0 -- 5456
		while i < #self.enemies do -- 5456
			do -- 5456
				local e = self.enemies[i + 1] -- 5457
				if not e.alive then -- 5457
					goto __continue918 -- 5459
				end -- 5459
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5461
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5462
				if t >= 0 and (best < 0 or t < best) then -- 5462
					best = t -- 5464
					bestI = i -- 5465
				end -- 5465
			end -- 5465
			::__continue918:: -- 5465
			i = i + 1 -- 5456
		end -- 5456
	end -- 5456
	return {t = best, index = bestI} -- 5468
end -- 5453
function Play.prototype.raycastWorld(self, ray) -- 5471
	return self:raycastSolid(ray).t -- 5472
end -- 5471
function Play.prototype.raycastSolid(self, ray) -- 5476
	local best = -1 -- 5477
	local bestBox = nil -- 5478
	for ____, box in ipairs(self.boxes) do -- 5479
		do -- 5479
			if box.broken == true or box.hidden == true then -- 5479
				goto __continue923 -- 5481
			end -- 5481
			local t = hitBox(ray, box) -- 5486
			if t > 2 and (best < 0 or t < best) then -- 5486
				best = t -- 5489
				bestBox = box -- 5490
			end -- 5490
		end -- 5490
		::__continue923:: -- 5490
	end -- 5490
	if ray.dy < 0 then -- 5490
		local t = -ray.y / ray.dy -- 5494
		if t >= 0 and (best < 0 or t < best) then -- 5494
			best = t -- 5496
			bestBox = nil -- 5497
		end -- 5497
	end -- 5497
	return {t = best, box = bestBox} -- 5500
end -- 5476
function Play.prototype.dropFor(self, e) -- 5504
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5504
		return -- 5506
	end -- 5506
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5506
		return -- 5509
	end -- 5509
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5511
	local ____self_pickups_147 = self.pickups -- 5511
	____self_pickups_147[#____self_pickups_147 + 1] = { -- 5512
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5513
		kind = e.drop, -- 5513
		x = e.x, -- 5513
		y = e.y, -- 5513
		depth = e.depth, -- 5514
		label = label .. " ×1" -- 5514
	} -- 5514
	self:log("掉落 " .. label) -- 5516
end -- 5504
function Play.prototype.damageProp(self, b, amount) -- 5520
	if b.breakable == nil or b.broken == true then -- 5520
		return -- 5522
	end -- 5522
	local ____b_breakable_148, ____hp_149 = b.breakable, "hp" -- 5522
	____b_breakable_148[____hp_149] = ____b_breakable_148[____hp_149] - amount -- 5524
	if b.breakable.hp > 0 then -- 5524
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5526
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5527
		return -- 5528
	end -- 5528
	b.broken = true -- 5530
	for ____, other in ipairs(self.boxes) do -- 5531
		if other.id ~= nil and other.id == b.id then -- 5531
			other.broken = true -- 5533
		end -- 5533
	end -- 5533
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5536
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5537
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5538
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5539
end -- 5520
function Play.prototype.slideDepth(self, a, distance) -- 5543
	a.depth = self:limitDepth(a, a.depth + distance) -- 5544
end -- 5543
function Play.prototype.limitDepth(self, a, target) -- 5547
	local road = self.room.depth -- 5548
	if road == nil or target == a.depth then -- 5548
		return a.depth -- 5550
	end -- 5550
	local next = math.max( -- 5552
		road.min, -- 5552
		math.min(road.max, target) -- 5552
	) -- 5552
	local half = a.w / 2 -- 5553
	for ____, b in ipairs(self.boxes) do -- 5554
		do -- 5554
			local footprint = b.depth -- 5555
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5555
				goto __continue941 -- 5560
			end -- 5560
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5562
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5563
			if a.depth <= front and next > front then -- 5563
				next = front -- 5565
			elseif a.depth >= back and next < back then -- 5565
				next = back -- 5567
			end -- 5567
		end -- 5567
		::__continue941:: -- 5567
	end -- 5567
	return next -- 5570
end -- 5547
function Play.prototype.cartLatchBounds(self) -- 5574
	if self.room.key ~= "outside" or self.cartDocked then -- 5574
		return nil -- 5575
	end -- 5575
	local arch = self.room.arch -- 5576
	local halfWidth = self.room.cart.bodyW / 2 -- 5577
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5578
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5579
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5580
end -- 5574
function Play.prototype.slideX(self, a, dx) -- 5584
	local nx = a.x + dx -- 5585
	local half = a.w / 2 -- 5586
	local room = self.room -- 5587
	nx = math.max( -- 5588
		room.minX + half, -- 5588
		math.min(room.maxX - half, nx) -- 5588
	) -- 5588
	local i = 0 -- 5589
	do -- 5589
		i = 0 -- 5590
		while i < #self.boxes do -- 5590
			do -- 5590
				local b = self.boxes[i + 1] -- 5591
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5591
					goto __continue950 -- 5593
				end -- 5593
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5593
					goto __continue950 -- 5596
				end -- 5596
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5596
					goto __continue950 -- 5599
				end -- 5599
				if nx + half > b.x0 and nx - half < b.x1 then -- 5599
					if a.x <= b.x0 then -- 5599
						nx = b.x0 - half -- 5603
					elseif a.x >= b.x1 then -- 5603
						nx = b.x1 + half -- 5605
					else -- 5605
						nx = a.x -- 5607
					end -- 5607
				end -- 5607
			end -- 5607
			::__continue950:: -- 5607
			i = i + 1 -- 5590
		end -- 5590
	end -- 5590
	local latch = self:cartLatchBounds() -- 5611
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5611
		if a.x <= latch.x then -- 5611
			nx = latch.x - half -- 5615
		elseif a.x >= latch.x + latch.width then -- 5615
			nx = latch.x + latch.width + half -- 5617
		else -- 5617
			nx = a.x -- 5619
		end -- 5619
	end -- 5619
	a.x = nx -- 5622
end -- 5584
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5626
	local gMul = 1 -- 5627
	if usePlayerFeel == true then -- 5627
		if self.jumpCutActive and a.vy > 80 then -- 5627
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5631
		end -- 5631
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5631
			gMul = 0.8 -- 5634
		elseif not a.onGround and a.vy < -55 then -- 5634
			gMul = 1.24 -- 5636
		end -- 5636
	end -- 5636
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5639
	if a.vy < -900 then -- 5639
		a.vy = -900 -- 5641
	end -- 5641
	local ny = a.y + a.vy * dt -- 5643
	local half = a.w / 2 -- 5644
	if a.vy <= 0 then -- 5644
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5647
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5648
		local ground = self:groundAt( -- 5649
			a.x, -- 5649
			a.y + 0.5 + reach, -- 5649
			half, -- 5649
			a.depth, -- 5649
			crouchRise -- 5649
		) -- 5649
		if ny <= ground then -- 5649
			ny = ground -- 5651
			a.vy = 0 -- 5652
			a.onGround = true -- 5653
		else -- 5653
			a.onGround = false -- 5655
		end -- 5655
	else -- 5655
		a.onGround = false -- 5658
		local i = 0 -- 5659
		do -- 5659
			i = 0 -- 5660
			while i < #self.boxes do -- 5660
				do -- 5660
					local b = self.boxes[i + 1] -- 5661
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5661
						goto __continue973 -- 5663
					end -- 5663
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5663
						goto __continue973 -- 5666
					end -- 5666
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5666
						goto __continue973 -- 5669
					end -- 5669
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5669
						ny = b.y0 - a.h -- 5672
						a.vy = 0 -- 5673
					end -- 5673
				end -- 5673
				::__continue973:: -- 5673
				i = i + 1 -- 5660
			end -- 5660
		end -- 5660
	end -- 5660
	a.y = ny -- 5677
end -- 5626
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5681
	if depth == nil then -- 5681
		depth = 0 -- 5681
	end -- 5681
	if crouchRise == nil then -- 5681
		crouchRise = 0 -- 5681
	end -- 5681
	local g = -9999 -- 5682
	local i = 0 -- 5683
	do -- 5683
		i = 0 -- 5684
		while i < #self.floors do -- 5684
			local f = self.floors[i + 1] -- 5685
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5685
				g = f.y1 -- 5687
			end -- 5687
			i = i + 1 -- 5684
		end -- 5684
	end -- 5684
	do -- 5684
		i = 0 -- 5690
		while i < #self.boxes do -- 5690
			do -- 5690
				local b = self.boxes[i + 1] -- 5691
				if b.broken == true or b.hidden == true or b.soft == true then -- 5691
					goto __continue983 -- 5693
				end -- 5693
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5695
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5695
					g = b.y1 -- 5698
				end -- 5698
			end -- 5698
			::__continue983:: -- 5698
			i = i + 1 -- 5690
		end -- 5690
	end -- 5690
	return g -- 5701
end -- 5681
function Play.prototype.updateCamera(self, dt) -- 5704
	local p = self.player -- 5705
	local tx = p.x + p.facing * 30 -- 5706
	local ty = p.y + CAM_LOOK_UP -- 5707
	local k = math.min(1, CAM_FOLLOW * dt) -- 5708
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5709
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5710
end -- 5704
function Play.prototype.clampCamera(self, w, h) -- 5714
	local room = self.room -- 5715
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5716
	local spanX = room.maxX - room.minX -- 5717
	if spanX <= halfW * 2 then -- 5717
		self.cam.x = (room.minX + room.maxX) / 2 -- 5719
	else -- 5719
		self.cam.x = math.max( -- 5721
			room.minX + halfW, -- 5721
			math.min(room.maxX - halfW, self.cam.x) -- 5721
		) -- 5721
	end -- 5721
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5724
	local spanY = room.height -- 5725
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5726
	if spanY <= halfH * 2 then -- 5726
		self.cam.y = camY -- 5728
	else -- 5728
		self.cam.y = math.max( -- 5730
			camY, -- 5730
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5730
		) -- 5730
	end -- 5730
end -- 5714
function Play.prototype.flashSet(self, text, t) -- 5734
	self.flash = text -- 5735
	self.flashT = t -- 5736
end -- 5734
function Play.prototype.statusText(self) -- 5740
	local p = self.player -- 5741
	local parts = {} -- 5742
	local who = self.childMode and "小满" or "周戍" -- 5743
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5744
	if self.room.key == "prologue" then -- 5744
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5747
		if self.phase == "prologue-wake" then -- 5747
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5749
		elseif self.phase == "prologue-shadow" then -- 5749
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5751
		elseif self.phase == "prologue-escape" then -- 5751
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5753
		elseif self.phase == "prologue-hide" then -- 5753
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5755
		elseif self.phase == "prologue-wait" then -- 5755
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5757
		elseif self.phase == "prologue-give" then -- 5757
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5759
		else -- 5759
			parts[#parts + 1] = "跟随" -- 5761
		end -- 5761
		if self.paused then -- 5761
			parts[#parts + 1] = "已暂停" -- 5764
		end -- 5764
		return table.concat(parts, " · ") -- 5766
	end -- 5766
	if self.room.key == "street" then -- 5766
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5769
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5770
		if self.paused then -- 5770
			parts[#parts + 1] = "已暂停" -- 5772
		end -- 5772
		return table.concat(parts, " · ") -- 5774
	end -- 5774
	if self.room.key == "gate" then -- 5774
		local ____temp_150 -- 5777
		if self.room.story == nil then -- 5777
			____temp_150 = nil -- 5777
		else -- 5777
			____temp_150 = self.room.story.gate -- 5777
		end -- 5777
		local g = ____temp_150 -- 5777
		if g ~= nil then -- 5777
			parts[#parts + 1] = self:gateLabel() -- 5779
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5780
				0, -- 5781
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5781
			))) .. " 秒" -- 5781
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5782
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5783
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5784
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5785
			if self.gateFailCount > 0 then -- 5785
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5787
			end -- 5787
			if self.flash ~= "" then -- 5787
				parts[#parts + 1] = self.flash -- 5790
			end -- 5790
		end -- 5790
		if self.paused then -- 5790
			parts[#parts + 1] = "已暂停" -- 5794
		end -- 5794
		return table.concat(parts, " · ") -- 5796
	end -- 5796
	if self.room.key == "forest" then -- 5796
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5799
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5800
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5801
		if self.caughtT > 0 then -- 5801
			parts[#parts + 1] = "复位中" -- 5803
		end -- 5803
		if self.paused then -- 5803
			parts[#parts + 1] = "已暂停" -- 5806
		end -- 5806
		return table.concat(parts, " · ") -- 5808
	end -- 5808
	if self.room.key == "tower" then -- 5808
		if self.phase == "tower-wait" then -- 5808
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5812
		elseif self.phase == "tower-knock" then -- 5812
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5814
		elseif self.phase == "tower-enter" then -- 5814
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5816
		elseif self.phase == "tower-desk" then -- 5816
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5818
		elseif self.phase == "tower-given" then -- 5818
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5820
		else -- 5820
			parts[#parts + 1] = "片尾" -- 5822
		end -- 5822
		if self.paused then -- 5822
			parts[#parts + 1] = "已暂停" -- 5825
		end -- 5825
		return table.concat(parts, " · ") -- 5827
	end -- 5827
	if self.room.key == "village" then -- 5827
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5830
		if self.hasBottle then -- 5830
			parts[#parts + 1] = "有瓶" -- 5832
		elseif self.bottleFly ~= nil then -- 5832
			parts[#parts + 1] = "瓶在飞" -- 5834
		else -- 5834
			parts[#parts + 1] = "空手" -- 5836
		end -- 5836
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5838
		if self.scavChase then -- 5838
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5840
		end -- 5840
		if self.passed then -- 5840
			parts[#parts + 1] = "已过通行线" -- 5843
		end -- 5843
		if self.paused then -- 5843
			parts[#parts + 1] = "已暂停" -- 5846
		end -- 5846
		return table.concat(parts, " · ") -- 5848
	end -- 5848
	local isChild = self.childMode -- 5851
	if isChild then -- 5851
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5853
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5854
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5855
	else -- 5855
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5857
		if p.rollT > 0 then -- 5857
			parts[#parts + 1] = "翻滚中" -- 5859
		end -- 5859
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5861
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5862
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5863
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5864
	end -- 5864
	if self.checkpoint >= 0 then -- 5864
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5867
	end -- 5867
	if self.paused then -- 5867
		parts[#parts + 1] = "已暂停" -- 5870
	end -- 5870
	return table.concat(parts, " · ") -- 5872
end -- 5740
function Play.prototype.aliveEnemies(self) -- 5876
	local n = 0 -- 5877
	local i = 0 -- 5878
	do -- 5878
		i = 0 -- 5879
		while i < #self.enemies do -- 5879
			if self.enemies[i + 1].alive then -- 5879
				n = n + 1 -- 5881
			end -- 5881
			i = i + 1 -- 5879
		end -- 5879
	end -- 5879
	return n -- 5884
end -- 5876
function Play.prototype.threatened(self) -- 5889
	do -- 5889
		local i = 0 -- 5890
		while i < #self.enemies do -- 5890
			local e = self.enemies[i + 1] -- 5891
			if e.alive and e.warnT > 0 then -- 5891
				return true -- 5893
			end -- 5893
			i = i + 1 -- 5890
		end -- 5890
	end -- 5890
	return false -- 5896
end -- 5889
function Play.prototype.gateSecondsLeft(self) -- 5899
	local ____temp_151 -- 5900
	if self.room.story == nil then -- 5900
		____temp_151 = nil -- 5900
	else -- 5900
		____temp_151 = self.room.story.gate -- 5900
	end -- 5900
	local g = ____temp_151 -- 5900
	if g == nil then -- 5900
		return 0 -- 5902
	end -- 5902
	return math.max( -- 5904
		0, -- 5904
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5904
	) -- 5904
end -- 5899
function Play.prototype.gateLabel(self) -- 5907
	if self.phase == "gate-idle" then -- 5907
		return "待就位" -- 5909
	end -- 5909
	if self.phase == "gate-hold" then -- 5909
		return "守点中" -- 5912
	end -- 5912
	if self.phase == "gate-send" then -- 5912
		return "送别" -- 5915
	end -- 5915
	if self.phase == "gate-farewell" then -- 5915
		return "嘱咐 " .. tostring(self.phaseTick) -- 5918
	end -- 5918
	if self.phase == "gate-count" then -- 5918
		return "数数 " .. tostring(self.countTick) -- 5921
	end -- 5921
	return "她走" -- 5923
end -- 5907
function Play.prototype.dogLabel(self) -- 5927
	if self.dogState == "ear" then -- 5927
		return "转耳" -- 5929
	end -- 5929
	if self.dogState == "chase" then -- 5929
		return "追" -- 5932
	end -- 5932
	if self.dogState == "sniff" then -- 5932
		return "停" -- 5935
	end -- 5935
	if self.dogState == "back" then -- 5935
		return "回线" -- 5938
	end -- 5938
	return "巡逻" -- 5940
end -- 5927
function Play.prototype.doorXOf(self) -- 5943
	local ____temp_152 -- 5944
	if self.room.story == nil then -- 5944
		____temp_152 = nil -- 5944
	else -- 5944
		____temp_152 = self.room.story.tower -- 5944
	end -- 5944
	local t = ____temp_152 -- 5944
	return t == nil and 0 or t.doorX -- 5945
end -- 5943
function Play.prototype.scavLabel(self) -- 5949
	if self.scavState == "chase" then -- 5949
		return "追" -- 5951
	end -- 5951
	if self.scavState == "turn" then -- 5951
		return "转头" -- 5954
	end -- 5954
	if self.scavState == "walk" then -- 5954
		return "赶来" -- 5957
	end -- 5957
	if self.scavState == "stall" then -- 5957
		return "停住" -- 5960
	end -- 5960
	if self.scavState == "back" then -- 5960
		return "回位" -- 5963
	end -- 5963
	return "巡逻" -- 5965
end -- 5949
function Play.prototype.hintText(self) -- 5969
	if self.paused then -- 5969
		return "Esc 继续 · R 重置" -- 5971
	end -- 5971
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5971
		if self:threatened() then -- 5971
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5977
		end -- 5977
		if self.coverHug then -- 5977
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5980
		end -- 5980
		if self.coverNear then -- 5980
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5983
		end -- 5983
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5985
	end -- 5985
	if self.flash ~= "" then -- 5985
		return self.flash -- 5988
	end -- 5988
	if self.room.key == "prologue" then -- 5988
		if self.phase == "prologue-wake" then -- 5988
			return "父亲在门外唤 · 小满睁眼" -- 5992
		end -- 5992
		if self.phase == "prologue-shadow" then -- 5992
			return "墙上两道人影 · 碗滚到脚边" -- 5995
		end -- 5995
		if self.phase == "prologue-escape" then -- 5995
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 5998
		end -- 5998
		if self.phase == "prologue-hide" then -- 5998
			return "柜门合上 · 屏住呼吸" -- 6001
		end -- 6001
		if self.phase == "prologue-wait" then -- 6001
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6004
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6005
		end -- 6005
		if self.phase == "prologue-give" then -- 6005
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6008
		end -- 6008
		return "她跟着你了 · 两人一起走到门口 680" -- 6010
	end -- 6010
	if self.room.key == "street" then -- 6010
		if self:aliveEnemies() > 0 then -- 6010
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6014
		end -- 6014
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6016
	end -- 6016
	if self.room.key == "gate" then -- 6016
		local ____temp_153 -- 6019
		if self.room.story == nil then -- 6019
			____temp_153 = nil -- 6019
		else -- 6019
			____temp_153 = self.room.story.gate -- 6019
		end -- 6019
		local g = ____temp_153 -- 6019
		if g ~= nil then -- 6019
			if self.phase == "gate-idle" then -- 6019
				if self.gateNeedConfirm then -- 6019
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6023
				end -- 6023
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6025
			end -- 6025
			if self.phase == "gate-hold" then -- 6025
				if self.coveredFlash > 0 then -- 6025
					return "掩体挡下了这一枪 · 别露头" -- 6029
				end -- 6029
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6031
			end -- 6031
			if self.phase == "gate-send" then -- 6031
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6034
			end -- 6034
			if self.phase == "gate-farewell" then -- 6034
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6037
			end -- 6037
			if self.phase == "gate-count" then -- 6037
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6037
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6041
				end -- 6041
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6043
			end -- 6043
			return "她自己走 · 跟着出城门 1120" -- 6045
		end -- 6045
	end -- 6045
	if self.room.key == "forest" then -- 6045
		if self.dogState == "chase" then -- 6045
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6050
		end -- 6050
		if self.dogState == "ear" then -- 6050
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6053
		end -- 6053
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6055
	end -- 6055
	if self.room.key == "tower" then -- 6055
		if self.phase == "tower-wait" then -- 6055
			return "走到门前 445 点一次 E 敲两下" -- 6059
		end -- 6059
		if self.phase == "tower-knock" then -- 6059
			return "敲两下 · 等门开" -- 6062
		end -- 6062
		if self.phase == "tower-given" then -- 6062
			return "递交针套和纸条 · 看登记簿最后一行" -- 6065
		end -- 6065
		return "片尾 · 点 E 再玩一次，回到序章" -- 6067
	end -- 6067
	if self.room.key == "village" then -- 6067
		if self.bottleFly ~= nil then -- 6067
			return "等瓶子落地 · 触地才发声" -- 6071
		end -- 6071
		if self.hasBottle then -- 6071
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6074
		end -- 6074
		if self.passed then -- 6074
			return "右侧暗渠口 · 蹲下向后墙走" -- 6077
		end -- 6077
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6079
	end -- 6079
	if self.room.key == "outside" then -- 6079
		if self.focusCart then -- 6079
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6083
		end -- 6083
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6085
	end -- 6085
	if self.escort.state == "frozen" then -- 6085
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6085
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6089
		end -- 6089
		return "小满吓住了 · 走过去，靠近再点 E" -- 6091
	end -- 6091
	if self.escort.state == "calming" then -- 6091
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6094
	end -- 6094
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6096
end -- 5969
__TS__SetDescriptor( -- 5969
	Play.prototype, -- 5969
	"paused", -- 5969
	{ -- 5969
		get = function(self) -- 5969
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