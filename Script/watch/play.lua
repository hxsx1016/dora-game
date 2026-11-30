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
function makeActor(room, index) -- 6111
	local sp = room.spawns -- 6112
	if index < 0 or index >= #sp then -- 6112
		return { -- 6114
			x = 0, -- 6114
			y = 0, -- 6114
			depth = 0, -- 6114
			depthSpeed = 0, -- 6114
			vx = 0, -- 6114
			vy = 0, -- 6114
			w = CHILD_W, -- 6114
			h = CHILD_H, -- 6114
			onGround = true, -- 6114
			facing = 1, -- 6114
			crouch = false, -- 6114
			rollT = 0, -- 6114
			covered = false, -- 6114
			alive = false -- 6114
		} -- 6114
	end -- 6114
	local s = sp[index + 1] -- 6116
	local child = s.h < SOLDIER_H -- 6117
	local ground = room.depth -- 6118
	local depth = ground == nil and 0 or math.max( -- 6119
		ground.min, -- 6119
		math.min(ground.max, s.depth or 0) -- 6119
	) -- 6119
	return { -- 6120
		x = s.x, -- 6121
		y = s.y, -- 6121
		depth = depth, -- 6121
		depthSpeed = 0, -- 6121
		vx = 0, -- 6121
		vy = 0, -- 6121
		w = child and CHILD_W or SOLDIER_W, -- 6122
		h = child and CHILD_H or SOLDIER_H, -- 6123
		onGround = true, -- 6124
		facing = 1, -- 6124
		crouch = false, -- 6124
		rollT = 0, -- 6124
		covered = false, -- 6124
		alive = true -- 6124
	} -- 6124
end -- 6124
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6129
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6130
end -- 6129
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6137
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6138
end -- 6137
function rayInterval(origin, direction, min, max) -- 6145
	if direction == 0 then -- 6145
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6147
	end -- 6147
	local a = (min - origin) / direction -- 6149
	local b = (max - origin) / direction -- 6150
	return { -- 6151
		min = math.min(a, b), -- 6151
		max = math.max(a, b) -- 6151
	} -- 6151
end -- 6151
function hitBox(ray, box) -- 6155
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6156
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6157
	local enter = math.max(0, x.min, y.min) -- 6158
	local leave = math.min(99999, x.max, y.max) -- 6159
	if box.depth ~= nil then -- 6159
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6161
		enter = math.max(enter, depth.min) -- 6162
		leave = math.min(leave, depth.max) -- 6163
	end -- 6163
	return leave >= enter and enter or -1 -- 6165
end -- 6165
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
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1470
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1470
		self.run.joined = true -- 1474
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1474
		local ____self_run_74 = self.run -- 1477
		local ____temp_73 -- 1477
		if wr.key == "s2-drygoods" then -- 1477
			local ____temp_72 = self.run.route ~= "drygoods" -- 1478
			if not ____temp_72 then -- 1478
				local ____opt_70 = self.run.props.s2_board -- 1478
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1478
			end -- 1478
			____temp_73 = ____temp_72 -- 1478
		else -- 1478
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1479
		end -- 1479
		____self_run_74.joined = ____temp_73 -- 1477
	end -- 1477
	local x = wr.minX + 60 -- 1481
	local y = 0 -- 1482
	local depth = 0 -- 1483
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1483
		x = wr.minX + 210 -- 1485
		depth = -32 -- 1486
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1486
		x = wr.minX + 40 -- 1488
		y = 32 -- 1489
		depth = 32 -- 1490
	end -- 1490
	self.player = { -- 1492
		x = x, -- 1493
		y = y, -- 1493
		depth = depth, -- 1493
		depthSpeed = 0, -- 1493
		vx = 0, -- 1493
		vy = 0, -- 1493
		w = SOLDIER_W, -- 1494
		h = SOLDIER_H, -- 1494
		onGround = y <= 0, -- 1494
		facing = 1, -- 1494
		crouch = false, -- 1494
		rollT = 0, -- 1494
		covered = false, -- 1494
		alive = true -- 1494
	} -- 1494
	self.coyoteT = 0 -- 1496
	self.jumpBufT = 0 -- 1497
	self.playerJumped = false -- 1498
	self.jumpCutActive = false -- 1499
	self.partner = { -- 1500
		x = x + 60, -- 1501
		y = y, -- 1501
		depth = depth, -- 1501
		depthSpeed = 0, -- 1501
		vx = 0, -- 1501
		vy = 0, -- 1501
		w = CHILD_W, -- 1502
		h = CHILD_H, -- 1502
		onGround = y <= 0, -- 1502
		facing = 1, -- 1502
		crouch = false, -- 1502
		rollT = 0, -- 1502
		covered = false, -- 1502
		alive = true -- 1502
	} -- 1502
	self.cam.x = x -- 1504
	self.cam.y = y + CAM_LOOK_UP -- 1505
	self.phase = "run" -- 1506
	self.hp = self.maxHp -- 1507
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1507
		if self.run.story.talents == nil then -- 1507
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1510
		end -- 1510
		local st = self.run.story.talents -- 1512
		local variants = ESCORT_VARIANTS[wr.key] -- 1513
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1513
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1515
		else -- 1515
			st.variant = 0 -- 1517
		end -- 1517
		if wr.key == "escort3" then -- 1517
			if st.room ~= "escort3" then -- 1517
				st.room = "escort3" -- 1523
				st.deferred = true -- 1524
				st.offers = {} -- 1525
			end -- 1525
		else -- 1525
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1528
		end -- 1528
	end -- 1528
	self:buildEnemies() -- 1531
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1532
	local i = 0 -- 1533
	do -- 1533
		i = 0 -- 1534
		while i < #self.boxes do -- 1534
			do -- 1534
				local b = self.boxes[i + 1] -- 1535
				if b.id == nil then -- 1535
					goto __continue161 -- 1537
				end -- 1537
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1537
					b.broken = true -- 1541
					goto __continue161 -- 1542
				end -- 1542
				local st = self.run.props[b.id] -- 1544
				if st ~= nil then -- 1544
					b.broken = st.broken -- 1546
					local ____temp_75 -- 1547
					if b.breakable == nil then -- 1547
						____temp_75 = nil -- 1547
					else -- 1547
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1547
					end -- 1547
					b.breakable = ____temp_75 -- 1547
					b.hidden = b.hidden == true and st.revealed ~= true -- 1548
					if b.hidden then -- 1548
						b.broken = true -- 1550
					end -- 1550
				elseif b.hidden == true then -- 1550
					b.broken = true -- 1554
				end -- 1554
			end -- 1554
			::__continue161:: -- 1554
			i = i + 1 -- 1534
		end -- 1534
	end -- 1534
	if wr.cart.bodyW > 0 then -- 1534
		self.cartAxle = wr.cart.startX -- 1558
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1558
			self.cartAxle = wr.cart.endX -- 1560
			self.cartDocked = true -- 1561
		end -- 1561
	end -- 1561
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1564
end -- 1463
function Play.prototype.log(self, line) -- 1567
	local ____self_run_log_76 = self.run.log -- 1567
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1568
	if #self.run.log > 120 then -- 1568
		table.remove(self.run.log, 1) -- 1570
	end -- 1570
end -- 1567
function Play.prototype.buildEnemies(self) -- 1574
	self.enemies = {} -- 1575
	if self.isCampaign then -- 1575
		local variants = ESCORT_VARIANTS[self.room.key] -- 1577
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1578
		local ____useVariant_80 -- 1583
		if useVariant then -- 1583
			local ____temp_79 = #variants - 1 -- 1584
			local ____opt_77 = self.run.story.talents -- 1584
			____useVariant_80 = math.max( -- 1584
				0, -- 1584
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1584
			) -- 1584
		else -- 1584
			____useVariant_80 = 0 -- 1585
		end -- 1585
		local vIdx = ____useVariant_80 -- 1583
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1586
		local i = 0 -- 1587
		do -- 1587
			i = 0 -- 1588
			while i < #spawnList do -- 1588
				local sp = spawnList[i + 1] -- 1589
				local kind = sp.kind or "gunner" -- 1590
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1591
				local sx = useVariant and self.ox + sp.x or sp.x -- 1592
				local ____self_enemies_81 = self.enemies -- 1592
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1593
					x = sx, -- 1594
					y = sp.y, -- 1594
					depth = sp.depth, -- 1594
					w = 26, -- 1594
					h = sp.h, -- 1594
					alive = true, -- 1594
					hitT = 0, -- 1594
					warnT = 0, -- 1594
					fireCd = 40, -- 1594
					kind = kind, -- 1595
					shieldHp = hp, -- 1595
					shieldHpMax = hp, -- 1595
					drop = sp.drop or "none", -- 1595
					homeX = sx, -- 1596
					swingT = 0, -- 1596
					awake = false, -- 1596
					squad = i -- 1596
				} -- 1596
				i = i + 1 -- 1588
			end -- 1588
		end -- 1588
		return -- 1599
	end -- 1599
	if self.room.key == "checkpoint" then -- 1599
		local ____self_enemies_82 = self.enemies -- 1599
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1602
			x = self.ox + 430, -- 1602
			y = 0, -- 1602
			w = 26, -- 1602
			h = 84, -- 1602
			alive = true, -- 1602
			hitT = 0, -- 1602
			warnT = 0, -- 1602
			fireCd = 0 -- 1602
		} -- 1602
		local ____self_enemies_83 = self.enemies -- 1602
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1603
			x = self.ox + 505, -- 1603
			y = 0, -- 1603
			w = 26, -- 1603
			h = 84, -- 1603
			alive = true, -- 1603
			hitT = 0, -- 1603
			warnT = 0, -- 1603
			fireCd = 0 -- 1603
		} -- 1603
		return -- 1604
	end -- 1604
	if self.room.key == "street" then -- 1604
		local ____self_enemies_84 = self.enemies -- 1604
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1608
			x = self.ox + 340, -- 1608
			y = 0, -- 1608
			w = 26, -- 1608
			h = 84, -- 1608
			alive = true, -- 1608
			hitT = 0, -- 1608
			warnT = 0, -- 1608
			fireCd = 0 -- 1608
		} -- 1608
		local ____self_enemies_85 = self.enemies -- 1608
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1609
			x = self.ox + 560, -- 1609
			y = 0, -- 1609
			w = 26, -- 1609
			h = 84, -- 1609
			alive = true, -- 1609
			hitT = 0, -- 1609
			warnT = 0, -- 1609
			fireCd = 0 -- 1609
		} -- 1609
	end -- 1609
end -- 1574
function Play.prototype.emit(self, name, data) -- 1615
	local ____self_events_86 = self.events -- 1615
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1616
	self.eventSeq = self.eventSeq + 1 -- 1617
	if #self.events > 256 then -- 1617
		table.remove(self.events, 1) -- 1619
	end -- 1619
end -- 1615
function Play.prototype.drainEvents(self) -- 1627
	local out = self.events -- 1628
	self.events = {} -- 1629
	return out -- 1630
end -- 1627
function Play.prototype.adoptEvents(self, events) -- 1639
	if #events == 0 then -- 1639
		return -- 1641
	end -- 1641
	local keep = {} -- 1643
	local i = 0 -- 1644
	do -- 1644
		i = 0 -- 1645
		while i < #events do -- 1645
			do -- 1645
				local e = events[i + 1] -- 1646
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1646
					goto __continue183 -- 1648
				end -- 1648
				keep[#keep + 1] = e -- 1650
			end -- 1650
			::__continue183:: -- 1650
			i = i + 1 -- 1645
		end -- 1645
	end -- 1645
	if #keep == 0 then -- 1645
		return -- 1653
	end -- 1653
	self.events = __TS__ArrayConcat(keep, self.events) -- 1655
	do -- 1655
		i = 0 -- 1656
		while i < #self.events do -- 1656
			self.events[i + 1].seq = i -- 1657
			i = i + 1 -- 1656
		end -- 1656
	end -- 1656
	self.eventSeq = #self.events -- 1659
end -- 1639
function Play.prototype.talentRank(self, talent) -- 1662
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1662
		return self.run.story.talents.ranks[talent] or 0 -- 1664
	end -- 1664
	return 0 -- 1666
end -- 1662
function Play.prototype.reloadNeedTicks(self) -- 1670
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1671
end -- 1670
function Play.prototype.getStoryTalentOffers(self) -- 1675
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1675
		return {} -- 1677
	end -- 1677
	local st = self.run.story.talents -- 1679
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1680
end -- 1675
function Play.prototype.getStoryTalentRanks(self) -- 1684
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1684
		return nil -- 1686
	end -- 1686
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1688
end -- 1684
function Play.prototype.getEscortAttempt(self) -- 1692
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1693
end -- 1692
function Play.prototype.chooseTalent(self, slot) -- 1696
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1696
		return false -- 1698
	end -- 1698
	local st = self.run.story.talents -- 1700
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1701
	if st == nil or talent == nil then -- 1701
		return false -- 1703
	end -- 1703
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1705
	st.offers = {} -- 1706
	self.talentModalActive = false -- 1707
	local extraMsg = "" -- 1708
	if talent == "vitality" then -- 1708
		self.maxHp = self.maxHp + 1 -- 1710
		self.hp = self.hp + 1 -- 1711
		self.run.story.maxHp = self.maxHp -- 1712
		self.run.story.hp = self.hp -- 1713
	elseif talent == "salvage" then -- 1713
		local inv = self.run.inventory -- 1715
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1715
			inv.wood = inv.wood + 1 -- 1717
			extraMsg = " · 得木纹筹×1" -- 1718
		else -- 1718
			inv.bell = inv.bell + 1 -- 1720
			extraMsg = " · 得铃纹筹×1" -- 1721
		end -- 1721
		self:syncCraftBench() -- 1723
	end -- 1723
	self.sessionDirty = true -- 1725
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1726
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1727
	return true -- 1728
end -- 1696
function Play.prototype.beginReload(self) -- 1735
	self.reloadT = self:reloadTicks() -- 1736
	local camp = self.room.campaign -- 1737
	if camp ~= nil and camp.reloadPuzzle == true then -- 1737
		self:openReloadPuzzle() -- 1739
	end -- 1739
end -- 1735
function Play.prototype.openReloadPuzzle(self) -- 1744
	self.jumpBufT = 0 -- 1745
	self.reloadOpen = true -- 1746
	self.reloadAnswerTicks = 0 -- 1747
	self.reloadWorldTicks = 0 -- 1748
	self.reloadPath = {RELOAD_START} -- 1749
	self.reloadPendingEffect = "" -- 1750
	self.reloadTryCount = self.reloadTryCount + 1 -- 1751
	self:emit( -- 1752
		"reloadOpen", -- 1752
		{ -- 1752
			tryCount = self.reloadTryCount, -- 1752
			needTicks = self:reloadNeedTicks() -- 1752
		} -- 1752
	) -- 1752
end -- 1744
function Play.prototype.closeReloadPuzzle(self) -- 1756
	self.reloadOpen = false -- 1757
	self.reloadAnswerTicks = 0 -- 1758
	self.reloadWorldTicks = 0 -- 1759
	self.reloadPath = {RELOAD_START} -- 1760
	self.reloadPendingEffect = "" -- 1761
end -- 1756
function Play.prototype.reloadTapNode(self, node) -- 1768
	if not self.reloadOpen then -- 1768
		return -- 1770
	end -- 1770
	local path = self.reloadPath -- 1772
	local last = path[#path] -- 1773
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1773
		self.reloadPath = {RELOAD_START} -- 1775
		self:emit("reloadInvalid", {node = node, at = last}) -- 1776
		return -- 1777
	end -- 1777
	path[#path + 1] = node -- 1779
	if node ~= RELOAD_TARGET then -- 1779
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1781
		return -- 1782
	end -- 1782
	if not reloadPathValid(path) then -- 1782
		self.reloadPath = {RELOAD_START} -- 1785
		self:emit("reloadInvalid", {node = node, at = last}) -- 1786
		return -- 1787
	end -- 1787
	self.reloadPendingEffect = reloadEffectOf(path) -- 1789
	self.reloadOpen = false -- 1790
	self.reloadT = 0 -- 1791
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1792
	self:flashSet( -- 1795
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1795
		1.4 -- 1795
	) -- 1795
end -- 1768
function Play.prototype.consumeReloadEffect(self) -- 1799
	local e = self.reloadPendingEffect -- 1800
	if e ~= "" then -- 1800
		self.reloadPendingEffect = "" -- 1802
	end -- 1802
	return e -- 1804
end -- 1799
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1811
	if count == nil then -- 1811
		count = 1 -- 1811
	end -- 1811
	if delayTicks == nil then -- 1811
		delayTicks = 60 -- 1811
	end -- 1811
	local best = -1 -- 1812
	local bestD = 1000000000 -- 1813
	local i = 0 -- 1814
	local woken = {} -- 1815
	local n = 0 -- 1816
	while n < count do -- 1816
		best = -1 -- 1818
		bestD = 1000000000 -- 1819
		do -- 1819
			i = 0 -- 1820
			while i < #self.enemies do -- 1820
				do -- 1820
					if woken[i] == true then -- 1820
						goto __continue217 -- 1822
					end -- 1822
					local e = self.enemies[i + 1] -- 1824
					if not e.alive then -- 1824
						goto __continue217 -- 1826
					end -- 1826
					local d = math.abs(e.x - from.x) -- 1828
					if d < bestD then -- 1828
						bestD = d -- 1830
						best = i -- 1831
					end -- 1831
				end -- 1831
				::__continue217:: -- 1831
				i = i + 1 -- 1820
			end -- 1820
		end -- 1820
		if best < 0 then -- 1820
			break -- 1835
		end -- 1835
		woken[best] = true -- 1837
		local e = self.enemies[best + 1] -- 1838
		e.awake = true -- 1839
		e.warnT = 0 -- 1840
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1841
		n = n + 1 -- 1842
	end -- 1842
	if n == 0 then -- 1842
		return -- 1845
	end -- 1845
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1847
end -- 1811
function Play.prototype.reloadTicks(self) -- 1850
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1851
end -- 1850
function Play.prototype.update(self, dt, input) -- 1854
	self:syncCraftBench() -- 1855
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1855
		self:closeCraftBench() -- 1857
		return -- 1858
	end -- 1858
	if input.pause.pressed then -- 1858
		self.paused = not self.paused -- 1861
	end -- 1861
	if self.flashT > 0 then -- 1861
		self.flashT = self.flashT - dt -- 1864
		if self.flashT <= 0 then -- 1864
			self.flash = "" -- 1866
		end -- 1866
	end -- 1866
	if self.traceT > 0 then -- 1866
		self.traceT = self.traceT - dt -- 1870
		if self.traceT <= 0 then -- 1870
			self.trace = nil -- 1872
		end -- 1872
	end -- 1872
	if self.paused then -- 1872
		self:updateCamera(dt) -- 1876
		return -- 1877
	end -- 1877
	if self.escortFailed then -- 1877
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1881
		self:updateCamera(dt) -- 1882
		return -- 1883
	end -- 1883
	if self.craftBench.active then -- 1883
		self:updateCamera(dt) -- 1888
		return -- 1889
	end -- 1889
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1889
		self:updateCamera(dt) -- 1893
		return -- 1894
	end -- 1894
	if self.reloadOpen then -- 1894
		local needTicks = self:reloadNeedTicks() -- 1900
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1901
		if self.reloadAnswerTicks > needTicks then -- 1901
			self.reloadOpen = false -- 1903
			self.reloadPendingEffect = "" -- 1904
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1905
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1906
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1906
			self:updateCamera(dt) -- 1908
			return -- 1909
		else -- 1909
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1911
		end -- 1911
	end -- 1911
	self.ticks = self.ticks + 1 -- 1915
	if self.invulnT > 0 then -- 1915
		self.invulnT = self.invulnT - 1 -- 1919
	end -- 1919
	if self.isCampaign then -- 1919
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1919
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1922
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1923
	end -- 1923
	local p = self.player -- 1925
	self:stepPlayer(p, dt, input) -- 1926
	self:refreshCover(p, input) -- 1928
	if self.carryOn then -- 1928
		self:carryPose() -- 1930
	end -- 1930
	if self.isCampaign then -- 1930
		self:stepCampaign(dt, input) -- 1933
		if not self.carryOn then -- 1933
			self:stepCampaignPartner(dt) -- 1935
		end -- 1935
	end -- 1935
	self:stepEnemies(dt, input) -- 1940
	if not self.isCampaign then -- 1940
		self:stepStory(dt, input) -- 1942
		self:stepEscort(dt, input) -- 1943
		self:stepVillage(dt, input) -- 1944
		self:stepChase(dt, input) -- 1945
		self:stepInteract(dt, input) -- 1946
	end -- 1946
	self:updateGate() -- 1948
	self:updateCamera(dt) -- 1949
	self:syncStory() -- 1951
end -- 1854
function Play.prototype.needsCrouch(self, a) -- 1955
	for ____, box in ipairs(self.boxes) do -- 1956
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1956
			return true -- 1961
		end -- 1961
	end -- 1961
	return false -- 1964
end -- 1955
function Play.prototype.coverAt(self, a) -- 1971
	local best = nil -- 1972
	local bestGap = 24 -- 1973
	local half = a.w / 2 -- 1974
	local i = 0 -- 1975
	do -- 1975
		i = 0 -- 1976
		while i < #self.boxes do -- 1976
			do -- 1976
				local b = self.boxes[i + 1] -- 1977
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1977
					goto __continue251 -- 1979
				end -- 1979
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1979
					goto __continue251 -- 1982
				end -- 1982
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1984
				if gap < bestGap then -- 1984
					bestGap = gap -- 1986
					best = b -- 1987
				end -- 1987
			end -- 1987
			::__continue251:: -- 1987
			i = i + 1 -- 1976
		end -- 1976
	end -- 1976
	return best -- 1990
end -- 1971
function Play.prototype.nearCover(self, a) -- 1993
	return self:coverAt(a) ~= nil -- 1994
end -- 1993
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1998
	if enemy == nil then -- 1998
		return false -- 2000
	end -- 2000
	local fromRight = enemy.x >= a.x -- 2002
	local edge = fromRight and b.x0 or b.x1 -- 2003
	local ____fromRight_89 -- 2004
	if fromRight then -- 2004
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2004
	else -- 2004
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2005
	end -- 2005
	local between = ____fromRight_89 -- 2004
	local separation = enemy.x - a.x -- 2006
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2007
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2008
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2009
end -- 1998
function Play.prototype.nearestEnemy(self, a) -- 2012
	local best -- 2013
	local bestD = 1000000000 -- 2014
	local i = 0 -- 2015
	do -- 2015
		i = 0 -- 2016
		while i < #self.enemies do -- 2016
			do -- 2016
				local e = self.enemies[i + 1] -- 2017
				if not e.alive then -- 2017
					goto __continue260 -- 2019
				end -- 2019
				local d = math.abs(e.x - a.x) -- 2021
				if d < bestD then -- 2021
					bestD = d -- 2023
					best = e -- 2024
				end -- 2024
			end -- 2024
			::__continue260:: -- 2024
			i = i + 1 -- 2016
		end -- 2016
	end -- 2016
	return best -- 2027
end -- 2012
function Play.prototype.refreshCover(self, a, input) -- 2031
	if self.childMode then -- 2031
		self.coverNear = false -- 2033
		self.coverHug = false -- 2034
		self.coverEntity = "" -- 2035
		self.coverBlocking = false -- 2036
		a.covered = false -- 2037
		return -- 2038
	end -- 2038
	local b = self:coverAt(a) -- 2040
	self.coverNear = b ~= nil -- 2041
	a.covered = self.coverNear and input.cover.held -- 2042
	self.coverHug = a.covered -- 2043
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2044
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2045
		b, -- 2045
		a, -- 2045
		self:nearestEnemy(a) -- 2045
	) -- 2045
end -- 2031
function Play.prototype.cartHandleInReach(self, a) -- 2049
	if a == nil then -- 2049
		a = self.player -- 2049
	end -- 2049
	local c = self.room.cart -- 2050
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2050
		return false -- 2052
	end -- 2052
	local handleX = self.cartAxle + c.handleOffset -- 2054
	local ____table_childMode_90 -- 2055
	if self.childMode then -- 2055
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2056
	else -- 2056
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2057
	end -- 2057
	local depthOk = ____table_childMode_90 -- 2055
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2058
end -- 2049
function Play.prototype.nearLowLedge(self, a, facing) -- 2063
	if facing == nil then -- 2063
		facing = a.facing -- 2063
	end -- 2063
	local reach = 26 -- 2064
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2065
	local x1 = x0 + reach -- 2066
	local i = 0 -- 2067
	do -- 2067
		i = 0 -- 2068
		while i < #self.boxes do -- 2068
			do -- 2068
				local b = self.boxes[i + 1] -- 2069
				if b.passable or b.broken or b.hidden or b.soft then -- 2069
					goto __continue269 -- 2070
				end -- 2070
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2070
					goto __continue269 -- 2072
				end -- 2072
				local rise = b.y1 - a.y -- 2074
				if rise > 0 and rise <= LEDGE_RISE then -- 2074
					return true -- 2076
				end -- 2076
			end -- 2076
			::__continue269:: -- 2076
			i = i + 1 -- 2068
		end -- 2068
	end -- 2068
	return false -- 2079
end -- 2063
function Play.prototype.stepPlayer(self, a, dt, input) -- 2082
	a.depthSpeed = 0 -- 2083
	if not a.alive then -- 2083
		return -- 2085
	end -- 2085
	local isChild = self.childMode -- 2087
	local lowArch = isChild and self:needsCrouch(a) -- 2089
	if self:storyLocked() then -- 2089
		a.vx = 0 -- 2092
		a.crouch = isChild and lowArch -- 2093
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2094
		self.coyoteT = 0 -- 2095
		self.jumpBufT = 0 -- 2096
		self.playerJumped = false -- 2097
		self.jumpCutActive = false -- 2098
		self:fallY(a, dt) -- 2099
		return -- 2100
	end -- 2100
	if not isChild and self.escort.state == "calming" then -- 2100
		a.crouch = false -- 2104
		a.h = SOLDIER_H -- 2105
		a.vx = 0 -- 2106
		self.coyoteT = 0 -- 2107
		self.jumpBufT = 0 -- 2108
		self.playerJumped = false -- 2109
		self.jumpCutActive = false -- 2110
		self:fallY(a, dt) -- 2111
		return -- 2112
	end -- 2112
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2114
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2115
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2116
	local nearCover = not isChild and self:nearCover(a) -- 2117
	a.covered = nearCover and input.cover.held -- 2118
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2120
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2121
	if a.onGround then -- 2121
		self.coyoteT = 0.09 -- 2125
		self.playerJumped = false -- 2126
		self.jumpCutActive = false -- 2127
	else -- 2127
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2129
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2129
			self.jumpCutActive = true -- 2131
		end -- 2131
	end -- 2131
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2131
		self.jumpBufT = 0 -- 2135
	elseif input.jump.pressed then -- 2135
		self.jumpBufT = 0.1 -- 2137
		self.bufferedJumpReleased = input.jump.released -- 2138
	else -- 2138
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2140
		if self.jumpBufT > 0 and input.jump.released then -- 2140
			self.bufferedJumpReleased = true -- 2141
		end -- 2141
	end -- 2141
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2141
		a.rollT = 0 -- 2146
	end -- 2146
	if a.rollT > 0 then -- 2146
		if a.rollT <= 0.075 then -- 2146
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2146
				a.rollT = 0 -- 2150
				self.jumpBufT = 0 -- 2151
				self:shoot(a) -- 2152
				return -- 2153
			end -- 2153
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2153
				a.rollT = 0 -- 2156
				a.vy = SOLDIER_JUMP -- 2157
				a.onGround = false -- 2158
				self.coyoteT = 0 -- 2159
				self.jumpBufT = 0 -- 2160
				self.playerJumped = true -- 2161
				self.jumpCutActive = self.bufferedJumpReleased -- 2162
				self:flashSet("翻上去", 0.3) -- 2163
				return -- 2164
			end -- 2164
		end -- 2164
		local rollStep = math.min(dt, a.rollT) -- 2167
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2168
		local curveMul = 1.28 - 0.56 * progress -- 2169
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2170
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2171
		a.vx = a.facing * rollSpd * curveMul -- 2172
		self:slideX(a, a.vx * rollStep) -- 2173
		self:fallY(a, dt, true) -- 2174
		if a.rollT <= 0 then -- 2174
			self:flashSet("翻滚结束", 0.5) -- 2176
		end -- 2176
		return -- 2178
	end -- 2178
	if not isChild and self.jumpBufT > 0 then -- 2178
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2182
		local vault = self:nearLowLedge(a, facing) -- 2183
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2184
		if canVault then -- 2184
			a.facing = facing -- 2186
			self.jumpBufT = 0 -- 2187
			a.vy = SOLDIER_JUMP -- 2188
			a.onGround = false -- 2189
			self.coyoteT = 0 -- 2190
			self.playerJumped = true -- 2191
			self.jumpCutActive = self.bufferedJumpReleased -- 2192
			self:flashSet("翻上去", 0.3) -- 2193
			return -- 2194
		end -- 2194
		if a.onGround then -- 2194
			a.facing = facing -- 2197
			self.jumpBufT = 0 -- 2198
			a.rollT = ROLL_TIME -- 2199
			self:flashSet("翻滚", 0.3) -- 2200
			return -- 2201
		end -- 2201
	end -- 2201
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2205
	if isChild then -- 2205
		if input.cover.held then -- 2205
			speed = CHILD_SLOW -- 2208
		end -- 2208
		if a.crouch then -- 2208
			speed = CHILD_SLOW -- 2211
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2211
			speed = CHILD_SPEED * 1.22 -- 2215
		end -- 2215
	else -- 2215
		if self:isEscortRoom() then -- 2215
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2219
		end -- 2219
		if a.covered then -- 2219
			speed = speed * 0.45 -- 2222
		end -- 2222
	end -- 2222
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2227
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2228
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2230
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2231
	if dir ~= 0 then -- 2231
		a.facing = dir > 0 and 1 or -1 -- 2233
	end -- 2233
	local targetVx = dir * speed * diagonal -- 2236
	if handsBusy then -- 2236
		a.vx = 0 -- 2238
	elseif dir ~= 0 then -- 2238
		local reversing = a.vx * targetVx < -1 -- 2240
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2241
		local maxStep = speed / rampTime * dt -- 2242
		local diffVx = targetVx - a.vx -- 2243
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2244
	else -- 2244
		local stopTime = a.onGround and 0.04 or 0.08 -- 2246
		local maxDecel = speed / stopTime * dt -- 2247
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2248
	end -- 2248
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2252
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2252
		a.vy = CHILD_JUMP -- 2254
		a.onGround = false -- 2255
		self.coyoteT = 0 -- 2256
		self.jumpBufT = 0 -- 2257
		self.playerJumped = true -- 2258
		self.jumpCutActive = self.bufferedJumpReleased -- 2259
		self:flashSet("跳", 0.25) -- 2260
	end -- 2260
	local previousDepth = a.depth -- 2264
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2265
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2266
	self:slideX(a, a.vx * dt) -- 2267
	self:fallY(a, dt, true) -- 2268
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2268
		self:shoot(a) -- 2272
	end -- 2272
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2275
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2276
	if ____temp_93 then -- 2276
		local ____opt_91 = self.room.campaign -- 2276
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2276
	end -- 2276
	if ____temp_93 and wantManualReload then -- 2276
		input.uiRightPressed = false -- 2278
		self:beginReload() -- 2279
	end -- 2279
end -- 2082
function Play.prototype.stepPartner(self, p, dt) -- 2284
	local a = self.partner -- 2285
	if not a.alive then -- 2285
		return -- 2287
	end -- 2287
	a.crouch = false -- 2289
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2290
	a.vx = 0 -- 2291
	a.depthSpeed = 0 -- 2292
	self:fallY(a, dt) -- 2293
end -- 2284
function Play.prototype.stepEscort(self, dt, input) -- 2300
	local a = self.partner -- 2301
	a.depthSpeed = 0 -- 2302
	if not a.alive then -- 2302
		return -- 2304
	end -- 2304
	if self.room.key == "gatepath" then -- 2304
		if self.carryOn then -- 2304
			return -- 2309
		end -- 2309
		local p = self.player -- 2312
		a.depth = p.depth -- 2313
		a.facing = p.facing -- 2314
		a.crouch = false -- 2315
		a.h = CHILD_H -- 2316
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2317
		a.y = p.y -- 2318
		a.vy = 0 -- 2319
		a.vx = p.vx -- 2320
		a.onGround = p.onGround -- 2321
		return -- 2322
	end -- 2322
	if not self:escortOn() then -- 2322
		a.vx = 0 -- 2325
		self:fallY(a, dt) -- 2326
		return -- 2327
	end -- 2327
	local p = self.player -- 2329
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2330
	local hadKnock1 = self.escort.knock1 -- 2331
	local hadKnock2 = self.escort.knock2 -- 2332
	self.calmConsumed = self.escort:update( -- 2333
		input, -- 2333
		p.x, -- 2333
		p.facing, -- 2333
		a.x, -- 2333
		dist -- 2333
	) -- 2333
	if not hadKnock1 and self.escort.knock1 then -- 2333
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2336
	end -- 2336
	if not hadKnock2 and self.escort.knock2 then -- 2336
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2339
	end -- 2339
	a.crouch = self.escort.crouchPose -- 2341
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2342
	if not self.escort.stopped then -- 2342
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2344
		local previousDepth = a.depth -- 2345
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2346
		local distance = math.max( -- 2347
			-travel, -- 2347
			math.min(travel, targetDepth - previousDepth) -- 2347
		) -- 2347
		self:slideDepth(a, distance) -- 2348
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2349
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2349
			a.vy = CHILD_JUMP -- 2351
			a.onGround = false -- 2352
		end -- 2352
	end -- 2352
	local dir = self.escort:moveDir(a.x) -- 2355
	a.vx = dir * CHILD_SPEED -- 2356
	if dir ~= 0 then -- 2356
		a.facing = dir -- 2358
		local before = a.x -- 2359
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2360
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2360
			a.vy = CHILD_JUMP -- 2363
			a.onGround = false -- 2364
		end -- 2364
	end -- 2364
	self:fallY(a, dt) -- 2367
end -- 2300
function Play.prototype.escortOn(self) -- 2371
	if self.room.key == "checkpoint" then -- 2371
		return true -- 2373
	end -- 2373
	if self.room.key == "gatepath" then -- 2373
		return true -- 2376
	end -- 2376
	if self.room.key == "prologue" then -- 2376
		return self.phase == "prologue-follow" -- 2379
	end -- 2379
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2379
		return true -- 2383
	end -- 2383
	return self.room.key == "street" -- 2385
end -- 2371
function Play.prototype.storyLocked(self) -- 2389
	if self.caughtT > 0 then -- 2389
		return true -- 2391
	end -- 2391
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2391
		return true -- 2395
	end -- 2395
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2395
		return true -- 2398
	end -- 2398
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2398
		return true -- 2401
	end -- 2401
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2401
		return true -- 2404
	end -- 2404
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2404
		return true -- 2407
	end -- 2407
	if self.craftBench.active then -- 2407
		return true -- 2411
	end -- 2411
	return false -- 2413
end -- 2389
function Play.prototype.swapToChild(self, x) -- 2417
	local tmp = self.player -- 2418
	self.player = self.partner -- 2419
	self.partner = tmp -- 2420
	self.childMode = true -- 2421
	self.player.alive = true -- 2422
	self.player.x = self.ox + x -- 2423
	self.player.y = 0 -- 2424
	self.player.depth = 0 -- 2425
	self.player.depthSpeed = 0 -- 2426
	self.player.vy = 0 -- 2427
	self.player.vx = 0 -- 2428
	self.player.onGround = true -- 2429
	self.player.crouch = false -- 2430
	self.player.h = CHILD_H -- 2431
	self.player.facing = 1 -- 2432
	self.player.rollT = 0 -- 2433
	self.coyoteT = 0 -- 2434
	self.jumpBufT = 0 -- 2435
	self.playerJumped = false -- 2436
	self.jumpCutActive = false -- 2437
	self.partner.alive = true -- 2438
	self.cam.x = self.player.x -- 2439
end -- 2417
function Play.prototype.swapToSoldier(self, x, childX) -- 2443
	local tmp = self.player -- 2444
	self.player = self.partner -- 2445
	self.partner = tmp -- 2446
	self.childMode = false -- 2447
	self.player.alive = true -- 2448
	self.player.x = self.ox + x -- 2449
	self.player.y = 0 -- 2450
	self.player.depth = 0 -- 2451
	self.player.depthSpeed = 0 -- 2452
	self.player.vy = 0 -- 2453
	self.player.vx = 0 -- 2454
	self.player.onGround = true -- 2455
	self.player.crouch = false -- 2456
	self.player.h = SOLDIER_H -- 2457
	self.player.facing = 1 -- 2458
	self.player.rollT = 0 -- 2459
	self.coyoteT = 0 -- 2460
	self.jumpBufT = 0 -- 2461
	self.playerJumped = false -- 2462
	self.jumpCutActive = false -- 2463
	self.partner.alive = true -- 2464
	self.partner.x = self.ox + childX -- 2465
	self.partner.y = 0 -- 2466
	self.partner.depth = 0 -- 2467
	self.partner.depthSpeed = 0 -- 2468
	self.partner.vx = 0 -- 2469
	self.partner.vy = 0 -- 2470
	self.partner.onGround = true -- 2471
	self.partner.crouch = true -- 2472
	self.partner.h = CHILD_CROUCH_H -- 2473
	self.cam.x = self.player.x -- 2474
end -- 2443
function Play.prototype.stepStory(self, dt, input) -- 2478
	if self.room.key == "prologue" then -- 2478
		self:stepPrologue(dt, input) -- 2480
	elseif self.room.key == "street" then -- 2480
		self:stepStreet(dt, input) -- 2482
	elseif self.room.key == "gate" then -- 2482
		self:stepGate(dt, input) -- 2484
	elseif self.room.key == "gatepath" then -- 2484
		self:stepGatePath() -- 2486
	elseif self.room.key == "tower" then -- 2486
		self:stepTower(dt, input) -- 2488
	elseif self.room.key == "museum" then -- 2488
		self:stepMuseum(dt, input) -- 2490
	end -- 2490
end -- 2478
function Play.prototype.canPersistProgress(self) -- 2496
	return not self.isCampaign and self.run.source == "official" -- 2497
end -- 2496
function Play.prototype.wellWindow(self) -- 2501
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2502
end -- 2501
function Play.prototype.nearWell(self) -- 2507
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2508
end -- 2507
function Play.prototype.pickWell(self) -- 2516
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2516
		return false -- 2518
	end -- 2518
	self.phase = "prologue-well" -- 2520
	self.phaseTick = 0 -- 2521
	self.wellOpen = false -- 2522
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2523
	self:log("旧井拾取") -- 2524
	return true -- 2525
end -- 2516
function Play.prototype.stepPrologue(self, dt, input) -- 2528
	local child = self.partner -- 2529
	if self.museumReturn then -- 2529
		self.museumReturn = false -- 2532
		self.phase = "prologue-wait" -- 2533
		self.phaseTick = 0 -- 2534
		self.player.x = self.ox + 260 -- 2535
		self.player.y = 0 -- 2536
		self.player.depth = 0 -- 2537
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2538
	end -- 2538
	if self.phase == "prologue-wake" then -- 2538
		self.introTick = self.introTick + 1 -- 2542
		if self.introTick == 60 then -- 2542
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2544
		end -- 2544
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2544
			self.phase = "prologue-shadow" -- 2547
			self.introTick = 0 -- 2548
			self:flashSet("门缝里两道影子", 1.2) -- 2549
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2550
		end -- 2550
		return -- 2552
	end -- 2552
	if self.phase == "prologue-shadow" then -- 2552
		self.introTick = self.introTick + 1 -- 2555
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2555
			self.phase = "prologue-escape" -- 2558
			self.introTick = 0 -- 2559
			self.escapeRemaining = self.escapeDuration -- 2560
			self.escapeRetryCount = 0 -- 2561
			self:swapToChild(100) -- 2562
			self:flashSet( -- 2563
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2563
				1.6 -- 2563
			) -- 2563
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2564
		end -- 2564
		return -- 2568
	end -- 2568
	if self.phase == "prologue-escape" then -- 2568
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2571
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2571
			self.phase = "prologue-hide" -- 2574
			self.introTick = 0 -- 2575
			self.player.vx = 0 -- 2576
			self.player.crouch = true -- 2577
			self.player.h = CHILD_CROUCH_H -- 2578
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2579
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2580
			return -- 2584
		end -- 2584
		if self.escapeRemaining <= 0 then -- 2584
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2588
			self.player.x = self.ox + 100 -- 2589
			self.player.y = 0 -- 2590
			self.player.depth = 0 -- 2591
			self.player.vx = 0 -- 2592
			self.player.vy = 0 -- 2593
			self.escapeRemaining = self.escapeDuration -- 2594
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2595
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2596
			return -- 2597
		end -- 2597
		return -- 2599
	end -- 2599
	if self.phase == "prologue-hide" then -- 2599
		self.introTick = self.introTick + 1 -- 2602
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2602
			self.phase = "prologue-wait" -- 2605
			self.phaseTick = 0 -- 2606
			self.introTick = 0 -- 2607
			self:swapToSoldier(260, 300) -- 2608
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2609
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2610
		end -- 2610
		return -- 2612
	end -- 2612
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2615
	if self.phase == "prologue-wait" then -- 2615
		child.crouch = true -- 2617
		child.h = CHILD_CROUCH_H -- 2618
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2618
			self:pickWell() -- 2620
			return -- 2621
		end -- 2621
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2621
			self.archive.museumPhase = "well_reflect" -- 2626
			self.archiveDirty = true -- 2627
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2628
			return -- 2629
		end -- 2629
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2631
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2633
		if near and input.interact.pressed then -- 2633
			self.phase = "prologue-give" -- 2635
			self.phaseTick = 0 -- 2636
			self:flashSet("递出针套", 1) -- 2637
		end -- 2637
		return -- 2639
	end -- 2639
	if self.phase == "prologue-well" then -- 2639
		self.phaseTick = self.phaseTick + 1 -- 2643
		if self.phaseTick == 12 then -- 2643
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2645
		elseif self.phaseTick >= 30 then -- 2645
			self.phase = "prologue-wait" -- 2647
			self.phaseTick = 0 -- 2648
			self.wellTaken = true -- 2649
			self.wellOpen = false -- 2650
			self.run.archive.artifactOwned = true -- 2651
			self.archiveDirty = true -- 2652
			self:emit("artifactFound", { -- 2653
				x = self.ox + self.wellX, -- 2654
				y = 0, -- 2654
				room = "prologue", -- 2654
				once = true, -- 2654
				source = self.run.source -- 2655
			}) -- 2655
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2657
			self:log("井底取到时间穿梭器") -- 2658
		end -- 2658
		return -- 2660
	end -- 2660
	if self.phase == "prologue-give" then -- 2660
		self.phaseTick = self.phaseTick + 1 -- 2663
		if self.phaseTick == 36 then -- 2663
			self:flashSet("针套递过去", 0.9) -- 2665
		elseif self.phaseTick == 108 then -- 2665
			self:flashSet("纸条塞进针套", 1) -- 2667
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2667
			self.phase = "prologue-follow" -- 2669
			self.phaseTick = 0 -- 2670
			child.crouch = false -- 2671
			child.h = CHILD_H -- 2672
			self:flashSet("她跟上了", 1.2) -- 2673
		end -- 2673
		return -- 2675
	end -- 2675
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2675
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2679
		self:requestRoom(next, "序章跟到门口") -- 2680
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2681
	end -- 2681
end -- 2528
function Play.prototype.stepStreet(self, dt, input) -- 2686
	local p = self.player -- 2687
	local c = self.partner -- 2688
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2688
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2690
		self:requestRoom(next, "两人都到街尾") -- 2691
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2692
	end -- 2692
end -- 2686
function Play.prototype.stepGate(self, dt, input) -- 2697
	local ____temp_94 -- 2698
	if self.room.story == nil then -- 2698
		____temp_94 = nil -- 2698
	else -- 2698
		____temp_94 = self.room.story.gate -- 2698
	end -- 2698
	local g = ____temp_94 -- 2698
	if g == nil then -- 2698
		return -- 2700
	end -- 2700
	local p = self.player -- 2702
	if self.phase == "gate-idle" then -- 2702
		local a = self.partner -- 2705
		local gap = g.waitX - a.x -- 2706
		if math.abs(gap) > 3 then -- 2706
			a.facing = gap > 0 and 1 or -1 -- 2708
			a.vx = a.facing * CHILD_SPEED -- 2709
			local beforeX = a.x -- 2710
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2711
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2711
				a.vy = CHILD_JUMP -- 2713
				a.onGround = false -- 2714
			end -- 2714
			self:fallY(a, dt) -- 2716
		else -- 2716
			a.vx = 0 -- 2718
			a.x = g.waitX -- 2719
		end -- 2719
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2722
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2723
		if self.gateNeedConfirm then -- 2723
			if not input.interact.held then -- 2723
				self.gateRestartArmed = true -- 2728
			end -- 2728
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2728
				self.gateNeedConfirm = false -- 2731
				self.gateRestartArmed = true -- 2732
				self.phase = "gate-hold" -- 2733
				self.gateTick = 0 -- 2734
				self.gateSpawned = 0 -- 2735
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2736
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2737
			end -- 2737
			return -- 2739
		end -- 2739
		if atWinch and atWait then -- 2739
			self.phase = "gate-hold" -- 2742
			self.gateTick = 0 -- 2743
			self.gateSpawned = 0 -- 2744
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2745
		end -- 2745
		return -- 2747
	end -- 2747
	if self.phase == "gate-hold" then -- 2747
		self.gateTick = self.gateTick + 1 -- 2750
		local marks = {0, 540, 900, 1500} -- 2752
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2752
			local idx = self.gateSpawned -- 2754
			local ____self_enemies_95 = self.enemies -- 2754
			____self_enemies_95[#____self_enemies_95 + 1] = { -- 2755
				x = self.ox + 620 + idx * 62, -- 2756
				y = 0, -- 2756
				w = 26, -- 2756
				h = 84, -- 2756
				alive = true, -- 2757
				hitT = 0, -- 2757
				warnT = 0, -- 2757
				fireCd = 90 + idx * 45 -- 2757
			} -- 2757
			self.gateSpawned = self.gateSpawned + 1 -- 2759
			self:flashSet( -- 2760
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2760
				0.9 -- 2760
			) -- 2760
		end -- 2760
		if self.gateTick == 900 then -- 2760
			self:flashSet("棚布落下", 1) -- 2763
		elseif self.gateTick == 2100 then -- 2763
			self:flashSet("门底透进冷光了", 1) -- 2765
		end -- 2765
		if self.gateTick >= g.holdTicks then -- 2765
			self:captureGateBlood() -- 2770
			self.phase = "gate-send" -- 2771
			self.phaseTick = 0 -- 2772
			self.enemies = {} -- 2774
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2775
		end -- 2775
		return -- 2777
	end -- 2777
	if self.phase == "gate-send" then -- 2777
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2780
		if near and input.interact.pressed then -- 2780
			self:commitRoute() -- 2784
			self:swapToChild(g.doorX + 30) -- 2785
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2786
			self.phaseTick = 0 -- 2787
			self.countTick = 0 -- 2788
			self.countArmed = false -- 2790
			self.countPrevMove = input.moveX -- 2791
			self:flashSet("门开了 · 送她出去", 1.8) -- 2792
		end -- 2792
		return -- 2794
	end -- 2794
	if self.phase == "gate-farewell" then -- 2794
		self.phaseTick = self.phaseTick + 1 -- 2797
		self.countPrevMove = input.moveX -- 2798
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2798
			self.phase = "gate-count" -- 2800
			self.phaseTick = 0 -- 2801
			self.countTick = 0 -- 2802
			self.countArmed = false -- 2803
		end -- 2803
		return -- 2805
	end -- 2805
	if self.phase == "gate-count" then -- 2805
		self.countTick = self.countTick + 1 -- 2808
		if self.countTick == 360 then -- 2808
			self:flashSet("门关上", 0.9) -- 2810
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2810
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2812
			if self.storyRoute == "soldier" then -- 2812
				self.phase = "gate-wait" -- 2818
				self.phaseTick = 0 -- 2819
				self.knocks = 1 -- 2820
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2821
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2823
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2824
			else -- 2824
				self:flashSet("数到二十", 2.2) -- 2826
			end -- 2826
		end -- 2826
		local prevMove = self.countPrevMove -- 2831
		self.countPrevMove = input.moveX -- 2832
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2832
			if prevMove <= 0 and input.moveX > 0 then -- 2832
				self.countArmed = true -- 2835
			end -- 2835
			if self.countArmed and input.moveX > 0 then -- 2835
				self.phase = "gate-walk" -- 2838
				self.phaseTick = 0 -- 2839
				self:flashSet("她迈出第一步", 1.4) -- 2840
				self:emit("storyExit", { -- 2841
					route = "child", -- 2841
					via = "walk", -- 2841
					countTick = self.countTick, -- 2841
					hp = self.hp, -- 2841
					maxHp = self.maxHp -- 2841
				}) -- 2841
			end -- 2841
		end -- 2841
		return -- 2844
	end -- 2844
	if self.phase == "gate-wait" then -- 2844
		self.phaseTick = self.phaseTick + 1 -- 2848
		if self.phaseTick == 12 then -- 2848
			self.knocks = 2 -- 2850
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2851
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2852
		end -- 2852
		local held = input.interact.held or self.intentGateReunionHold -- 2854
		if not held then -- 2854
			if self.handTicks > 0 then -- 2854
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2857
			end -- 2857
			self.handTicks = 0 -- 2859
			self.handArmed = true -- 2860
			return -- 2861
		end -- 2861
		if self.handArmed then -- 2861
			self.handTicks = self.handTicks + 1 -- 2864
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2864
				self.intentGateReunionHold = false -- 2866
				self.phase = "gate-hand" -- 2867
				self.phaseTick = 0 -- 2868
				self.handDone = true -- 2869
				self.tied = true -- 2870
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2871
				if not self.lineSaid then -- 2871
					self.lineSaid = true -- 2873
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2874
				end -- 2874
				self:flashSet("我们走吧。", 3) -- 2876
			end -- 2876
		end -- 2876
		return -- 2879
	end -- 2879
	if self.phase == "gate-hand" then -- 2879
		self.phaseTick = self.phaseTick + 1 -- 2883
		if self.phaseTick == 30 then -- 2883
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2885
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2885
			self:emit("storyExit", { -- 2887
				route = "soldier", -- 2887
				via = "hand", -- 2887
				handTicks = self.handTicks, -- 2887
				hp = self.hp, -- 2887
				maxHp = self.maxHp -- 2887
			}) -- 2887
			self:requestRoom("gatepath", "牵手同行") -- 2888
		end -- 2888
		return -- 2890
	end -- 2890
	if self.phase == "gate-walk" then -- 2890
		if self.player.x >= g.exitX then -- 2890
			self:requestRoom("outside", "走出城门") -- 2895
			self:flashSet("出城门 · 城外", 1.4) -- 2896
		end -- 2896
	end -- 2896
end -- 2697
function Play.prototype.captureGateBlood(self) -- 2905
	self.hpAtGate = self.hp -- 2906
	self.maxHpAtGate = self.maxHp -- 2907
end -- 2905
function Play.prototype.commitRoute(self) -- 2914
	if self.storySettled then -- 2914
		return -- 2916
	end -- 2916
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2918
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2919
	self.hpAtGate = hp -- 2920
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2921
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2922
	self.storySettled = true -- 2923
	self.sessionDirty = true -- 2924
	self:emit("storyRouteLocked", { -- 2925
		route = self.storyRoute, -- 2926
		hp = self.hp, -- 2926
		maxHp = self.maxHp, -- 2926
		hpAtGate = self.hpAtGate, -- 2927
		maxHpAtGate = self.maxHpAtGate -- 2927
	}) -- 2927
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2929
end -- 2914
function Play.prototype.syncStory(self) -- 2933
	local s = self.run.story -- 2934
	if s == nil then -- 2934
		return -- 2936
	end -- 2936
	s.hp = self.hp -- 2938
	s.maxHp = self.maxHp -- 2939
	s.route = self.storyRoute -- 2940
	s.settled = self.storySettled -- 2941
	s.hpAtGate = self.hpAtGate -- 2942
	s.maxHpAtGate = self.maxHpAtGate -- 2943
	s.handDone = self.handDone -- 2944
	s.lineSaid = self.lineSaid -- 2945
	s.tied = self.tied -- 2946
	s.carry = self.carryOn -- 2947
	s.museumReturn = self.museumReturn -- 2948
	s.escortDone = self.escortDone -- 2949
	s.craftedWeapon = self.run.story.craftedWeapon -- 2950
	s.equippedWeapon = self.equippedWeapon -- 2951
	s.ending = self.run.story.ending -- 2952
	if self.room.key == "gate" then -- 2952
		s.phase = self.phase -- 2954
		s.countTick = self.countTick -- 2955
		s.phaseTick = self.phaseTick -- 2956
		s.handTicks = self.handTicks -- 2957
	end -- 2957
	if self.room.key == "prologue" then -- 2957
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2957
			s.phase = self.phase -- 2962
			s.phaseTick = self.phaseTick -- 2963
		end -- 2963
	end -- 2963
	if self.room.key == "tower" then -- 2963
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2963
			s.phase = self.phase -- 2969
			s.phaseTick = self.phaseTick -- 2970
		end -- 2970
	end -- 2970
end -- 2933
function Play.prototype.stepGatePath(self) -- 2976
	local ____temp_96 -- 2977
	if self.room.story == nil then -- 2977
		____temp_96 = nil -- 2977
	else -- 2977
		____temp_96 = self.room.story.gatepath -- 2977
	end -- 2977
	local gp = ____temp_96 -- 2977
	if self.phase == "gatepath-start" then -- 2977
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2977
			self.carryOn = true -- 2980
			self.phase = "gatepath-carry" -- 2981
			self.phaseTick = 0 -- 2982
			self.pathDone = true -- 2983
			self.escortDone = false -- 2984
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2985
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2986
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2987
		end -- 2987
		return -- 2989
	end -- 2989
	if self.phase == "gatepath-carry" then -- 2989
		self.phaseTick = self.phaseTick + 1 -- 2992
		if self.phaseTick == 20 then -- 2992
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2994
		end -- 2994
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2994
			self:requestRoom(gp.next, "背负进首战") -- 2997
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2998
		end -- 2998
	end -- 2998
end -- 2976
function Play.prototype.carryPose(self) -- 3007
	local p = self.player -- 3008
	local a = self.partner -- 3009
	a.alive = true -- 3010
	a.x = p.x - p.facing * 12 -- 3011
	a.y = p.y + 26 -- 3012
	a.depth = p.depth -- 3013
	a.vx = p.vx -- 3014
	a.vy = 0 -- 3015
	a.onGround = true -- 3016
	a.crouch = false -- 3017
	a.h = CHILD_CROUCH_H -- 3018
	a.facing = p.facing -- 3019
end -- 3007
function Play.prototype.stepMuseum(self, dt, input) -- 3027
	self.partner.alive = false -- 3028
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3029
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3032
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3033
	local intentTarget = self.pendingMuseumIntentTarget -- 3034
	self.pendingMuseumIntentTarget = "" -- 3035
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3036
	if self.phase == "museum-cabinet" then -- 3036
		if atCase and interactHit or intentTarget == "cabinet" then -- 3036
			self.phase = "museum-hall" -- 3039
			self.phaseTick = 0 -- 3040
			if self:canPersistProgress() then -- 3040
				self.archive.museumPhase = "hall_walk" -- 3042
				self.archiveDirty = true -- 3043
			end -- 3043
			self:emit( -- 3045
				"museumStep", -- 3045
				{ -- 3045
					step = "cabinet", -- 3045
					x = self.ox + mu.cabinetX, -- 3045
					persisted = self:canPersistProgress() -- 3045
				} -- 3045
			) -- 3045
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3046
		end -- 3046
		return -- 3048
	end -- 3048
	if self.phase == "museum-hall" then -- 3048
		if intentTarget == "lamp_direct" and nearLamp then -- 3048
			self:emit( -- 3052
				"museumStep", -- 3052
				{ -- 3052
					step = "hall", -- 3052
					x = self.ox + mu.hallX, -- 3052
					persisted = self:canPersistProgress() -- 3052
				} -- 3052
			) -- 3052
			self.phase = "museum-return" -- 3053
			self.phaseTick = 0 -- 3054
			if self:canPersistProgress() then -- 3054
				self.archive.museumPhase = "return_cabinet" -- 3056
				self.archiveDirty = true -- 3057
			end -- 3057
			self:emit( -- 3059
				"museumStep", -- 3059
				{ -- 3059
					step = "lamp", -- 3059
					x = self.ox + mu.lampX, -- 3059
					persisted = self:canPersistProgress() -- 3059
				} -- 3059
			) -- 3059
			self:flashSet("灯 · 转向西窗", 1.8) -- 3060
			return -- 3061
		end -- 3061
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3061
			self.phase = "museum-lamp" -- 3064
			self.phaseTick = 0 -- 3065
			if self:canPersistProgress() then -- 3065
				self.archive.museumPhase = "lamp_turn" -- 3067
				self.archiveDirty = true -- 3068
			end -- 3068
			self:emit( -- 3070
				"museumStep", -- 3070
				{ -- 3070
					step = "hall", -- 3070
					x = self.ox + mu.hallX, -- 3070
					persisted = self:canPersistProgress() -- 3070
				} -- 3070
			) -- 3070
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3071
		end -- 3071
		return -- 3073
	end -- 3073
	if self.phase == "museum-lamp" then -- 3073
		if nearLamp and interactHit then -- 3073
			self.phase = "museum-return" -- 3077
			self.phaseTick = 0 -- 3078
			if self:canPersistProgress() then -- 3078
				self.archive.museumPhase = "return_cabinet" -- 3080
				self.archiveDirty = true -- 3081
			end -- 3081
			self:emit( -- 3083
				"museumStep", -- 3083
				{ -- 3083
					step = "lamp", -- 3083
					x = self.ox + mu.lampX, -- 3083
					persisted = self:canPersistProgress() -- 3083
				} -- 3083
			) -- 3083
			self:flashSet("灯 · 转向西窗", 1.8) -- 3084
		end -- 3084
		return -- 3086
	end -- 3086
	if self.phase == "museum-return" then -- 3086
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3086
			self.phase = "museum-knock" -- 3090
			self.phaseTick = 0 -- 3091
			self:emit( -- 3092
				"museumStep", -- 3092
				{ -- 3092
					step = "knock", -- 3092
					count = 1, -- 3092
					x = self.ox + mu.cabinetX, -- 3092
					persisted = self:canPersistProgress() -- 3092
				} -- 3092
			) -- 3092
			self:flashSet("回柜边 · 第一下", 0.8) -- 3093
		end -- 3093
		return -- 3095
	end -- 3095
	if self.phase == "museum-knock" then -- 3095
		self.phaseTick = self.phaseTick + 1 -- 3098
		if self.phaseTick == 8 then -- 3098
			self:emit( -- 3100
				"museumStep", -- 3100
				{ -- 3100
					step = "knock", -- 3100
					count = 2, -- 3100
					x = self.ox + mu.cabinetX, -- 3100
					persisted = self:canPersistProgress() -- 3100
				} -- 3100
			) -- 3100
			self:flashSet("回柜边 · 第二下", 0.8) -- 3101
		elseif self.phaseTick >= 36 then -- 3101
			self.phase = "museum-done" -- 3103
			self.phaseTick = 0 -- 3104
			if self:canPersistProgress() then -- 3104
				self.archive.museumSeen = true -- 3106
				self.archive.museumPhase = "done" -- 3107
				self.archiveDirty = true -- 3108
			end -- 3108
			self:emit( -- 3110
				"museumDone", -- 3110
				{ -- 3110
					steps = 4, -- 3110
					museumSeen = self.archive.museumSeen, -- 3110
					persisted = self:canPersistProgress() -- 3110
				} -- 3110
			) -- 3110
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3111
			self:log("博物馆 · 回柜边") -- 3112
		end -- 3112
		return -- 3114
	end -- 3114
	if interactHit then -- 3114
		self.museumReturn = true -- 3117
		self:requestRoom("prologue", "回柜边") -- 3118
	end -- 3118
end -- 3027
function Play.prototype.openTowerDoor(self) -- 3122
	self.towerDoorOpen = true -- 3123
	do -- 3123
		local i = 0 -- 3124
		while i < #self.boxes do -- 3124
			if self.boxes[i + 1].id == "tower_door" then -- 3124
				self.boxes[i + 1].hidden = true -- 3126
			end -- 3126
			i = i + 1 -- 3124
		end -- 3124
	end -- 3124
	self.run.story.segments.tower_door = true -- 3129
end -- 3122
function Play.prototype.writeTowerNames(self) -- 3132
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3133
end -- 3132
function Play.prototype.stepTower(self, dt, input) -- 3136
	local ____temp_97 -- 3137
	if self.room.story == nil then -- 3137
		____temp_97 = nil -- 3137
	else -- 3137
		____temp_97 = self.room.story.tower -- 3137
	end -- 3137
	local t = ____temp_97 -- 3137
	if t == nil then -- 3137
		return -- 3139
	end -- 3139
	if self.storyRoute == "soldier" and self.partner.alive then -- 3139
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3143
		local gap = targetX - self.partner.x -- 3144
		if math.abs(gap) > 2 then -- 3144
			local dir = gap > 0 and 1 or -1 -- 3146
			local stepDist = math.min( -- 3147
				math.abs(gap), -- 3147
				SOLDIER_SPEED * dt -- 3147
			) -- 3147
			self.partner.facing = dir -- 3148
			self.partner.vx = dir * SOLDIER_SPEED -- 3149
			local ____self_partner_98, ____x_99 = self.partner, "x" -- 3149
			____self_partner_98[____x_99] = ____self_partner_98[____x_99] + dir * stepDist -- 3150
		else -- 3150
			self.partner.vx = 0 -- 3152
			self.partner.facing = 1 -- 3153
		end -- 3153
	end -- 3153
	if self.phase == "tower-wait" then -- 3153
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3157
		if near and input.interact.pressed then -- 3157
			self.phase = "tower-knock" -- 3159
			self.phaseTick = 0 -- 3160
			self.knocks = 1 -- 3161
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3162
			self:flashSet("叩两下 · 第一声", 0.6) -- 3163
		end -- 3163
		return -- 3165
	end -- 3165
	if self.phase == "tower-knock" then -- 3165
		self.phaseTick = self.phaseTick + 1 -- 3168
		if self.phaseTick == TOWER_REPLY_TICK then -- 3168
			self.knocks = 2 -- 3170
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3171
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3172
		elseif self.phaseTick >= t.knockTicks then -- 3172
			self:openTowerDoor() -- 3174
			self.phase = "tower-enter" -- 3175
			self.phaseTick = 0 -- 3176
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3177
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3178
		end -- 3178
		return -- 3180
	end -- 3180
	if self.phase == "tower-enter" then -- 3180
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3180
			self.phase = "tower-desk" -- 3184
			self.phaseTick = 0 -- 3185
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3186
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3187
		end -- 3187
		return -- 3189
	end -- 3189
	if self.phase == "tower-desk" then -- 3189
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3192
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3193
		if not near or not input.interact.held then -- 3193
			self.deskHold = 0 -- 3195
			return -- 3196
		end -- 3196
		self.deskHold = self.deskHold + 1 -- 3198
		if self.deskHold == 12 then -- 3198
			self:flashSet("针套 · 放在桌上", 1) -- 3200
		elseif self.deskHold == 24 then -- 3200
			self:flashSet("指南针 · 压住纸条", 1) -- 3202
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3202
			self.towerHanded = true -- 3204
			self.deskHold = 0 -- 3205
			self.run.story.segments.tower_handover = true -- 3206
			self.phase = "tower-given" -- 3207
			self.phaseTick = 0 -- 3208
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3209
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3214
		end -- 3214
		return -- 3216
	end -- 3216
	if self.phase == "tower-given" then -- 3216
		local soldier = self.storyRoute == "soldier" -- 3221
		self.phaseTick = self.phaseTick + 1 -- 3222
		if self.phaseTick == TOWER_NAME_TICK then -- 3222
			self:writeTowerNames() -- 3224
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3225
		elseif self.phaseTick == 120 then -- 3225
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3227
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3227
			self.phase = "tower-end" -- 3229
			self.phaseTick = 0 -- 3230
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3231
			if not self.run.finished then -- 3231
				self.run.finished = true -- 3233
				local ending = soldier and "reunion" or "lamp" -- 3234
				self.run.story.ending = ending -- 3235
				local ____soldier_100 -- 3238
				if soldier then -- 3238
					____soldier_100 = self.run.story.segments.escort5 == true -- 3239
				else -- 3239
					____soldier_100 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3240
				end -- 3240
				local played = ____soldier_100 -- 3238
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3241
				if official then -- 3241
					if soldier then -- 3241
						self.run.archive.soldierCleared = true -- 3245
					else -- 3245
						self.run.archive.childCleared = true -- 3247
					end -- 3247
					self.archiveDirty = true -- 3249
				end -- 3249
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3251
				self:emit("endingReached", { -- 3252
					route = soldier and "soldier" or "child", -- 3253
					ending = ending, -- 3254
					official = official, -- 3255
					source = self.run.source, -- 3256
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3257
					childCleared = self.run.archive.childCleared, -- 3258
					soldierCleared = self.run.archive.soldierCleared, -- 3259
					artifactOwned = self.run.archive.artifactOwned, -- 3260
					equipped = self.equippedWeapon -- 3261
				}) -- 3261
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3263
			end -- 3263
		end -- 3263
		return -- 3266
	end -- 3266
	self.phaseTick = self.phaseTick + 1 -- 3268
	local held = input.interact.held or input.retry.held -- 3269
	if self.towerEndMustRelease then -- 3269
		if not held then -- 3269
			self.towerEndMustRelease = false -- 3272
		end -- 3272
		return -- 3274
	end -- 3274
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3276
	if self.phaseTick < waitTicks then -- 3276
		if input.interact.pressed or input.retry.pressed then -- 3276
			self.towerEndMustRelease = held -- 3279
		end -- 3279
		return -- 3281
	end -- 3281
	if input.interact.pressed or input.retry.pressed then -- 3281
		self.restartStory = true -- 3285
		self:requestRoom("prologue", "片尾再玩") -- 3286
		self:flashSet("回到序章", 1.4) -- 3287
	end -- 3287
end -- 3136
function Play.prototype.stepChase(self, dt, input) -- 3292
	if self.caughtT > 0 then -- 3292
		self.caughtT = self.caughtT - dt -- 3294
		if self.caughtT <= 0 then -- 3294
			self:recoverFromCaught() -- 3296
		end -- 3296
		return -- 3298
	end -- 3298
	if self.room.key == "village" then -- 3298
		self:stepScavChase() -- 3301
	elseif self.room.key == "forest" then -- 3301
		self:stepForestRoute() -- 3303
		self:stepDog(dt) -- 3304
		if self.player.x >= self.ox + 1450 then -- 3304
			self:requestRoom("tower", "到林缘北塔") -- 3307
			self:flashSet("林缘 · 北塔", 1.4) -- 3308
		end -- 3308
	end -- 3308
end -- 3292
function Play.prototype.stepScavChase(self) -- 3314
	local s = self.room.scavenger -- 3315
	if s == nil then -- 3315
		return -- 3317
	end -- 3317
	local p = self.player -- 3319
	if self.passed and p.x > self.ox + 440 then -- 3319
		if self.scavChase then -- 3319
			self.scavChase = false -- 3323
			self.scavState = "back" -- 3324
			self.scavT = 0 -- 3325
		end -- 3325
		return -- 3327
	end -- 3327
	local dx = p.x - self.scavX -- 3329
	local dist = math.abs(dx) -- 3330
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3331
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3332
	if not self.scavChase then -- 3332
		if visible then -- 3332
			self.scavSee = self.scavSee + 1 -- 3335
			if self.scavSee >= 24 then -- 3335
				self.scavChase = true -- 3337
				self.scavState = "chase" -- 3338
				self.scavTargetX = p.x -- 3339
				self:flashSet("他看见你了", 1.2) -- 3340
			end -- 3340
		else -- 3340
			self.scavSee = 0 -- 3343
		end -- 3343
		return -- 3345
	end -- 3345
	if hidden then -- 3345
		self.scavSee = 0 -- 3349
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3350
		self.scavT = self.scavT - 1 -- 3351
		if self.scavT <= 0 then -- 3351
			self.scavChase = false -- 3353
			self.scavState = "patrol" -- 3354
			self:flashSet("他失去了目标", 1) -- 3355
		end -- 3355
		return -- 3357
	end -- 3357
	local dir = p.x > self.scavX and 1 or -1 -- 3360
	self.scavX = self.scavX + dir * 96 / 60 -- 3361
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3361
		self:caught() -- 3363
		return -- 3364
	end -- 3364
end -- 3314
function Play.prototype.insideBurrow(self) -- 3368
	local p = self.player -- 3369
	local roof = FOREST_BURROW -- 3370
	local x = p.x - self.ox -- 3371
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3372
end -- 3368
function Play.prototype.stepDog(self, dt) -- 3378
	local ____temp_101 -- 3379
	if self.room.story == nil then -- 3379
		____temp_101 = nil -- 3379
	else -- 3379
		____temp_101 = self.room.story.dog -- 3379
	end -- 3379
	local dog = ____temp_101 -- 3379
	if dog == nil then -- 3379
		return -- 3381
	end -- 3381
	local p = self.player -- 3383
	local ox = self.ox -- 3384
	local dist = math.abs(p.x - self.dogX) -- 3385
	local inBurrowCover = self:insideBurrow() -- 3386
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3387
	local sheltered = inBurrowCover or inBrushCover -- 3391
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3392
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3393
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3394
	if self.dogState == "patrol" then -- 3394
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3396
		if self.dogX < dog.x0 then -- 3396
			self.dogX = dog.x0 -- 3398
			self.dogDir = 1 -- 3399
		elseif self.dogX > dog.x1 then -- 3399
			self.dogX = dog.x1 -- 3401
			self.dogDir = -1 -- 3402
		end -- 3402
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3404
		local twigOffsets = {235, 455, 865, 1115} -- 3405
		local nearTwig = false -- 3406
		local ti = 0 -- 3407
		do -- 3407
			ti = 0 -- 3408
			while ti < #twigOffsets do -- 3408
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3408
					nearTwig = true -- 3410
					break -- 3411
				end -- 3411
				ti = ti + 1 -- 3408
			end -- 3408
		end -- 3408
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3414
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3414
			self.dogState = "ear" -- 3416
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3417
			self.dogTargetX = p.x -- 3418
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3419
		end -- 3419
		return -- 3421
	end -- 3421
	if self.dogState == "ear" then -- 3421
		if sheltered then -- 3421
			self.dogState = "sniff" -- 3425
			self.dogT = 45 -- 3426
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3427
			return -- 3428
		end -- 3428
		self.dogT = self.dogT - 1 -- 3430
		if self.dogT <= 0 then -- 3430
			self.dogState = "chase" -- 3432
			self.dogTargetX = p.x -- 3433
			self:flashSet("狗追来了", 1.4) -- 3434
		end -- 3434
		return -- 3436
	end -- 3436
	if self.dogState == "chase" then -- 3436
		local dir = p.x > self.dogX and 1 or -1 -- 3439
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3440
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3440
			self:caught() -- 3442
			self.dogState = "sniff" -- 3443
			self.dogT = 60 -- 3444
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3444
			self.dogState = "sniff" -- 3446
			self.dogT = 60 -- 3447
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3448
		end -- 3448
		return -- 3450
	end -- 3450
	if self.dogState == "sniff" then -- 3450
		self.dogT = self.dogT - 1 -- 3453
		if self.dogT <= 0 then -- 3453
			self.dogState = "back" -- 3455
		end -- 3455
		return -- 3457
	end -- 3457
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3460
	self.dogX = self.dogX + dir * dog.speed * dt -- 3461
	if math.abs(self.dogX - dog.x0) < 2 then -- 3461
		self.dogX = dog.x0 -- 3463
		self.dogState = "patrol" -- 3464
	end -- 3464
end -- 3378
function Play.prototype.stepForestRoute(self) -- 3469
	local p = self.player -- 3470
	local ox = self.ox -- 3471
	if self.forestPath == "" then -- 3471
		if self:insideBurrow() then -- 3471
			self.forestPath = "burrow" -- 3474
			self.run.story.segments.forest_burrow = true -- 3475
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3476
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3477
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3477
			self.forestPath = "ditch" -- 3479
			self.run.story.segments.forest_ditch = true -- 3480
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3481
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3482
		end -- 3482
	end -- 3482
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3482
		self.waterSeen = true -- 3486
		self.run.story.segments.water_lantern = true -- 3487
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3488
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3489
	end -- 3489
end -- 3469
function Play.prototype.caught(self) -- 3493
	self.caughtT = 1 -- 3494
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3495
end -- 3493
function Play.prototype.recoverFromCaught(self) -- 3499
	local p = self.player -- 3500
	p.x = self.ox + 140 -- 3501
	p.y = 0 -- 3502
	p.vy = 0 -- 3503
	p.vx = 0 -- 3504
	p.onGround = true -- 3505
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3505
		self.scavX = self.room.scavenger.x0 -- 3507
		self.scavState = "patrol" -- 3508
		self.scavSee = 0 -- 3509
		self.scavChase = false -- 3510
		self.scavT = 0 -- 3511
	end -- 3511
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3511
		self.dogX = self.room.story.dog.x0 -- 3514
		self.dogState = "patrol" -- 3515
		self.dogT = 0 -- 3516
	end -- 3516
	self.cam.x = p.x -- 3518
	self.cam.y = p.y + CAM_LOOK_UP -- 3519
	self:flashSet("回到安全点", 1.2) -- 3520
end -- 3499
function Play.prototype.updateGate(self) -- 3524
	if self.room.key ~= "checkpoint" then -- 3524
		self.gateOpen = false -- 3526
		return -- 3527
	end -- 3527
	local function inZone(x) -- 3529
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3529
	end -- 3529
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3530
end -- 3524
function Play.prototype.addItem(self, kind) -- 3536
	local inv = self.run.inventory -- 3537
	if kind == "shield" then -- 3537
		if inv.shield >= TOOL_CAP then -- 3537
			return false -- 3540
		end -- 3540
		inv.shield = inv.shield + 1 -- 3542
		return true -- 3543
	end -- 3543
	if kind == "wedge" then -- 3543
		if inv.wedge >= CONSUMABLE_CAP then -- 3543
			return false -- 3547
		end -- 3547
		inv.wedge = inv.wedge + 1 -- 3549
		return true -- 3550
	end -- 3550
	if kind == "ammo" then -- 3550
		if inv.ammo >= CONSUMABLE_CAP then -- 3550
			return false -- 3554
		end -- 3554
		inv.ammo = inv.ammo + 1 -- 3556
		return true -- 3557
	end -- 3557
	if kind == "scrap" then -- 3557
		inv.scrap = inv.scrap + 1 -- 3561
		return true -- 3562
	end -- 3562
	if kind == "wood" then -- 3562
		inv.wood = inv.wood + 1 -- 3565
		return true -- 3566
	end -- 3566
	if kind == "bell" then -- 3566
		inv.bell = inv.bell + 1 -- 3569
		return true -- 3570
	end -- 3570
	if kind == "pass" then -- 3570
		inv.pass = inv.pass + 1 -- 3573
		return true -- 3574
	end -- 3574
	if kind == "quickbelt" then -- 3574
		inv.quickbelt = inv.quickbelt + 1 -- 3577
		return true -- 3578
	end -- 3578
	return false -- 3580
end -- 3536
function Play.prototype.findBox(self, id) -- 3583
	local i = 0 -- 3584
	do -- 3584
		i = 0 -- 3585
		while i < #self.boxes do -- 3585
			if self.boxes[i + 1].id == id then -- 3585
				return self.boxes[i + 1] -- 3587
			end -- 3587
			i = i + 1 -- 3585
		end -- 3585
	end -- 3585
	return nil -- 3590
end -- 3583
function Play.prototype.findWedgeTarget(self) -- 3594
	local best = nil -- 3595
	local bestD = 0 -- 3596
	local i = 0 -- 3597
	do -- 3597
		i = 0 -- 3598
		while i < #self.boxes do -- 3598
			do -- 3598
				local b = self.boxes[i + 1] -- 3599
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3599
					goto __continue549 -- 3601
				end -- 3601
				if not self:nearBox(b, 26) then -- 3601
					goto __continue549 -- 3604
				end -- 3604
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3606
				if best == nil or d < bestD then -- 3606
					best = b -- 3608
					bestD = d -- 3609
				end -- 3609
			end -- 3609
			::__continue549:: -- 3609
			i = i + 1 -- 3598
		end -- 3598
	end -- 3598
	return best -- 3612
end -- 3594
function Play.prototype.stepCraft(self, input) -- 3620
	local inv = self.run.inventory -- 3621
	local required = math.max( -- 3622
		6, -- 3622
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3622
	) -- 3622
	if self.craftT > 0 then -- 3622
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3622
			self.craftT = 0 -- 3626
			self:flashSet("制作中断", 0.8) -- 3627
			return true -- 3628
		end -- 3628
		self.craftT = self.craftT + 1 -- 3630
		if self.craftT >= required then -- 3630
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3630
				inv.scrap = inv.scrap - 1 -- 3633
				inv.wedge = inv.wedge + 1 -- 3634
				self:flashSet("制得木楔", 1.2) -- 3635
				self:log("制木楔") -- 3636
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3637
			end -- 3637
			self.craftT = 0 -- 3639
		end -- 3639
		return true -- 3641
	end -- 3641
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3641
		self.craftT = 1 -- 3644
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3645
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3646
		return true -- 3647
	end -- 3647
	return false -- 3649
end -- 3620
function Play.prototype.nearBox(self, b, reach) -- 3652
	local p = self.player -- 3653
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3654
end -- 3652
function Play.prototype.nearbyCampaignMechanism(self) -- 3660
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3660
		return nil -- 3661
	end -- 3661
	local p = self.player -- 3662
	local best = nil -- 3663
	local bestD = 1000000000 -- 3664
	local i = 0 -- 3665
	do -- 3665
		i = 0 -- 3666
		while i < #self.boxes do -- 3666
			do -- 3666
				local b = self.boxes[i + 1] -- 3667
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3667
					goto __continue563 -- 3669
				end -- 3669
				if not self:nearBox(b, b.interact.reach or 27) then -- 3669
					goto __continue563 -- 3672
				end -- 3672
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3674
				if d < bestD then -- 3674
					bestD = d -- 3676
					best = b -- 3677
				end -- 3677
			end -- 3677
			::__continue563:: -- 3677
			i = i + 1 -- 3666
		end -- 3666
	end -- 3666
	return best -- 3680
end -- 3660
function Play.prototype.stepCampaign(self, dt, input) -- 3684
	local wr = self.room -- 3685
	local p = self.player -- 3686
	if self.reloadT > 0 then -- 3686
		self.reloadT = self.reloadT - 1 -- 3688
	end -- 3688
	if self.bracedShield ~= nil then -- 3688
		self.bracedShield.x = p.x + p.facing * 26 -- 3692
		self.bracedShield.y = p.y -- 3693
		local shBox = __TS__ArrayFind( -- 3694
			self.boxes, -- 3694
			function(____, b) return b.id == "braced_shield" end -- 3694
		) -- 3694
		if shBox ~= nil then -- 3694
			shBox.x0 = self.bracedShield.x - 15 -- 3696
			shBox.x1 = self.bracedShield.x + 15 -- 3697
			shBox.y0 = self.bracedShield.y -- 3698
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3699
		end -- 3699
	end -- 3699
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3699
		self.run.route = "drygoods" -- 3705
		local ____self_run_104 = self.run -- 3706
		local ____opt_102 = self.run.props.s2_board -- 3706
		____self_run_104.joined = (____opt_102 and ____opt_102.broken) == true -- 3706
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3707
		self:log("转布行线") -- 3708
	end -- 3708
	if wr.key == "escort3" then -- 3708
		if input.interact.pressed and self:inCraftBenchReach() then -- 3708
			self:openCraftBench() -- 3714
			return -- 3715
		end -- 3715
		local ____temp_107 = self.storyRoute == "soldier" -- 3717
		if ____temp_107 then -- 3717
			local ____opt_105 = self.run.story.talents -- 3717
			____temp_107 = (____opt_105 and ____opt_105.deferred) == true -- 3717
		end -- 3717
		if ____temp_107 and p.x >= wr.minX + 940 then -- 3717
			self:triggerDeferredEscort3Draft() -- 3718
		end -- 3718
	end -- 3718
	local i = 0 -- 3722
	do -- 3722
		i = 0 -- 3723
		while i < #self.pickups do -- 3723
			do -- 3723
				local pk = self.pickups[i + 1] -- 3724
				if self.run.taken[pk.id] == true then -- 3724
					goto __continue577 -- 3726
				end -- 3726
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3728
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3729
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3729
					if not self:addItem(pk.kind) then -- 3729
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3733
						self:log("满包拒绝 " .. pk.kind) -- 3734
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3735
						goto __continue577 -- 3736
					end -- 3736
					self.run.taken[pk.id] = true -- 3738
					self:flashSet("拾取 " .. pk.label, 1) -- 3739
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3740
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3741
				end -- 3741
			end -- 3741
			::__continue577:: -- 3741
			i = i + 1 -- 3723
		end -- 3723
	end -- 3723
	self.calmConsumed = false -- 3745
	local ____temp_113 = self.partner.alive and self.run.joined -- 3746
	if ____temp_113 then -- 3746
		local ____opt_108 = self.room.campaign -- 3746
		local ____temp_112 = (____opt_108 and ____opt_108.chapter) == "S" -- 3747
		if not ____temp_112 then -- 3747
			local ____opt_110 = self.room.campaign -- 3747
			____temp_112 = (____opt_110 and ____opt_110.chapter) == "C" -- 3747
		end -- 3747
		____temp_113 = ____temp_112 -- 3746
	end -- 3746
	if ____temp_113 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3746
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3749
		local hadK1 = self.escort.knock1 -- 3750
		local hadK2 = self.escort.knock2 -- 3751
		self.calmConsumed = self.escort:update( -- 3752
			input, -- 3752
			p.x, -- 3752
			p.facing, -- 3752
			self.partner.x, -- 3752
			dist -- 3752
		) -- 3752
		if not hadK1 and self.escort.knock1 then -- 3752
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3754
		end -- 3754
		if not hadK2 and self.escort.knock2 then -- 3754
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3757
		end -- 3757
		self.partner.crouch = self.escort.crouchPose -- 3759
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3760
	end -- 3760
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3760
		self:campaignInteract() -- 3763
	end -- 3763
	self:stepCampaignCart(dt, input) -- 3765
	self:stepCampaignGoal() -- 3766
	self:campaignCheckpoint() -- 3767
end -- 3684
function Play.prototype.campaignCheckpoint(self) -- 3771
	local i = 0 -- 3772
	do -- 3772
		i = 0 -- 3773
		while i < #self.room.marks do -- 3773
			do -- 3773
				local m = self.room.marks[i + 1] -- 3774
				if m.kind ~= 0 then -- 3774
					goto __continue587 -- 3776
				end -- 3776
				local dx = self.player.x - m.x -- 3778
				local dy = self.player.y - m.y -- 3779
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3779
					self.checkpoint = m.x -- 3781
					self:captureCheckpoint(m.x) -- 3782
					self:flashSet("检查点", 1) -- 3783
				end -- 3783
			end -- 3783
			::__continue587:: -- 3783
			i = i + 1 -- 3773
		end -- 3773
	end -- 3773
end -- 3771
function Play.prototype.campaignInteract(self) -- 3789
	local b = self:nearbyCampaignMechanism() -- 3790
	if b ~= nil then -- 3790
		self:useInteract(b) -- 3792
		return -- 3793
	end -- 3793
	local inv = self.run.inventory -- 3795
	if inv.wedge > 0 then -- 3795
		local w = self:findWedgeTarget() -- 3797
		if w ~= nil then -- 3797
			local ____opt_114 = w.breakable -- 3797
			local extraHp = (____opt_114 and ____opt_114.wedgeHp or 1) + self:talentRank("salvage") -- 3799
			if w.breakable ~= nil then -- 3799
				local ____w_breakable_116, ____hp_117 = w.breakable, "hp" -- 3799
				____w_breakable_116[____hp_117] = ____w_breakable_116[____hp_117] + extraHp -- 3801
			end -- 3801
			inv.wedge = inv.wedge - 1 -- 3803
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3804
			self:flashSet( -- 3806
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3806
				1.2 -- 3806
			) -- 3806
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3807
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3808
			return -- 3809
		end -- 3809
		if self:isEscortRoom() then -- 3809
			local p = self.player -- 3812
			local wx = math.max( -- 3813
				self.room.minX + 64, -- 3813
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3813
			) -- 3813
			local hp = 1 + self:talentRank("salvage") -- 3814
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3815
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3816
			local ____self_boxes_118 = self.boxes -- 3816
			____self_boxes_118[#____self_boxes_118 + 1] = { -- 3817
				x0 = wx - 12, -- 3818
				x1 = wx + 12, -- 3819
				y0 = p.y, -- 3820
				y1 = p.y + 48, -- 3821
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3822
				label = "立起的木楔掩体", -- 3823
				id = wid, -- 3824
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3825
			} -- 3825
			inv.wedge = inv.wedge - 1 -- 3827
			self:flashSet( -- 3828
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3828
				1.2 -- 3828
			) -- 3828
			self:log("立木楔掩体") -- 3829
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3830
			return -- 3831
		end -- 3831
	end -- 3831
	if inv.ammo > 0 and self.reloadT > 0 then -- 3831
		self.reloadT = 0 -- 3836
		self:closeReloadPuzzle() -- 3837
		inv.ammo = inv.ammo - 1 -- 3838
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3839
		self:log("用备用弹包") -- 3840
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3841
		return -- 3842
	end -- 3842
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3844
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3844
		local p = self.player -- 3848
		local shHp = 1 + self:talentRank("salvage") -- 3849
		self.bracedShield = { -- 3850
			x = p.x + p.facing * 26, -- 3850
			y = p.y, -- 3850
			w = 30, -- 3850
			h = 64, -- 3850
			hp = shHp -- 3850
		} -- 3850
		local ____self_boxes_119 = self.boxes -- 3850
		____self_boxes_119[#____self_boxes_119 + 1] = { -- 3851
			x0 = self.bracedShield.x - 15, -- 3852
			x1 = self.bracedShield.x + 15, -- 3852
			y0 = p.y, -- 3853
			y1 = p.y + 64, -- 3853
			depth = {min = -46, max = 46}, -- 3853
			label = "架起的残盾", -- 3853
			id = "braced_shield", -- 3853
			soft = true -- 3854
		} -- 3854
		inv.shield = inv.shield - 1 -- 3856
		self:flashSet( -- 3857
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3857
			1.2 -- 3857
		) -- 3857
		self:log("架残盾") -- 3858
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3859
		return -- 3860
	end -- 3860
	if inv.pass > 0 and self.run.joined == false then -- 3860
		inv.pass = inv.pass - 1 -- 3863
		self.run.joined = true -- 3864
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3865
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3866
		return -- 3867
	end -- 3867
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3869
end -- 3789
function Play.prototype.useInteract(self, b) -- 3872
	local kind = b.interact == nil and "" or b.interact.kind -- 3873
	local wr = self.room -- 3874
	if kind == "open_board" then -- 3874
		b.broken = true -- 3876
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3877
		for ____, cover in ipairs(self.boxes) do -- 3878
			if cover.id == "s2_board_cover" then -- 3878
				cover.broken = false -- 3880
				cover.hidden = false -- 3881
			end -- 3881
		end -- 3881
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3884
		self.run.joined = true -- 3885
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3886
		self:log("放下窗板") -- 3887
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3888
		return -- 3889
	end -- 3889
	if kind == "lower_curtain" then -- 3889
		for ____, curtain in ipairs(self.boxes) do -- 3892
			if curtain.id == "c2_curtain" then -- 3892
				curtain.broken = false -- 3894
				curtain.hidden = false -- 3895
			end -- 3895
		end -- 3895
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3898
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3899
		self:log("放下木帘") -- 3900
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3901
		return -- 3902
	end -- 3902
	if kind == "raise_latch" then -- 3902
		if wr.key == "c2-granary" and not self.cartDocked then -- 3902
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3906
			return -- 3907
		end -- 3907
		b.broken = true -- 3909
		self.objectiveDone = true -- 3910
		if wr.key == "c1-yard" then -- 3910
			self.run.c1Latch = true -- 3913
			self.run.joined = true -- 3914
			for ____, door in ipairs(self.boxes) do -- 3915
				if door.id == "c1_door" then -- 3915
					door.broken = true -- 3917
				end -- 3917
			end -- 3917
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3920
		else -- 3920
			self.run.c2Latch = true -- 3922
			self.run.joined = true -- 3923
		end -- 3923
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3925
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3926
		self:log("抬闩") -- 3927
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3928
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3929
	end -- 3929
end -- 3872
function Play.prototype.stepCampaignCart(self, dt, input) -- 3934
	local wr = self.room -- 3935
	local c = wr.cart -- 3936
	if c.bodyW <= 0 then -- 3936
		return -- 3938
	end -- 3938
	local p = self.player -- 3940
	local handleX = self.cartAxle + c.handleOffset -- 3941
	if not self.gripping then -- 3941
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3941
			self.gripping = true -- 3945
			self:flashSet("握住车柄 · 往右推车", 1) -- 3946
		end -- 3946
		return -- 3948
	end -- 3948
	if input.interact.pressed then -- 3948
		self.gripping = false -- 3951
		self:flashSet("松手", 0.5) -- 3952
		return -- 3953
	end -- 3953
	if not self.cartDocked then -- 3953
		if input.moveX ~= 0 and not self:stuckCart() then -- 3953
			self.cartAxle = math.max( -- 3957
				c.startX, -- 3957
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3957
			) -- 3957
		end -- 3957
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3957
			self.cartExposed = true -- 3962
			local gun = nil -- 3963
			local gi = 0 -- 3964
			do -- 3964
				gi = 0 -- 3965
				while gi < #self.enemies do -- 3965
					local e = self.enemies[gi + 1] -- 3966
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3966
						gun = e -- 3968
						break -- 3969
					end -- 3969
					gi = gi + 1 -- 3965
				end -- 3965
			end -- 3965
			if gun ~= nil then -- 3965
				self:campaignEnemyFire(gun) -- 3973
			end -- 3973
		end -- 3973
		p.x = self.cartAxle + c.handleOffset -- 3976
		p.y = c.baseY -- 3977
		p.depth = c.depth or 0 -- 3978
		p.vx = 0 -- 3979
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3979
			self.cartAxle = c.endX -- 3981
			self.cartDocked = true -- 3982
			self.gripping = false -- 3983
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3984
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3985
			self:flashSet("车轮入窝", 1.2) -- 3986
			self:log("车轮入窝") -- 3987
		end -- 3987
	end -- 3987
end -- 3934
function Play.prototype.stuckCart(self) -- 3993
	local i = 0 -- 3994
	do -- 3994
		i = 0 -- 3995
		while i < #self.boxes do -- 3995
			do -- 3995
				local b = self.boxes[i + 1] -- 3996
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3996
					goto __continue630 -- 3998
				end -- 3998
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4000
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4000
					return true -- 4002
				end -- 4002
			end -- 4002
			::__continue630:: -- 4002
			i = i + 1 -- 3995
		end -- 3995
	end -- 3995
	return false -- 4005
end -- 3993
function Play.prototype.stepCampaignGoal(self) -- 4009
	local wr = self.room -- 4010
	local c = wr.campaign -- 4011
	if c == nil then -- 4011
		return -- 4013
	end -- 4013
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4013
		self.objectiveDone = true -- 4016
	end -- 4016
	if c.goal == "reach_exit" then -- 4016
		self.objectiveDone = true -- 4019
	end -- 4019
	if not self.objectiveDone then -- 4019
		return -- 4022
	end -- 4022
	local p = self.player -- 4024
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4025
	if p.x < c.exitX or not partnerOk then -- 4025
		return -- 4027
	end -- 4027
	if self.run.story.segments[wr.key] ~= true then -- 4027
		self.run.story.segments[wr.key] = true -- 4031
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4032
	end -- 4032
	if wr.key == "escort5" then -- 4032
		self.escortDone = true -- 4036
		self.run.story.escortDone = true -- 4037
	end -- 4037
	if c.next ~= nil and c.next ~= "" then -- 4037
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4040
		self:flashSet("过关 · " .. c.next, 1.2) -- 4041
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4041
		self:requestRoom("gate", "军粮棚出口") -- 4044
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4045
	elseif not self.run.finished then -- 4045
		self.run.finished = true -- 4047
		self:flashSet( -- 4048
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4048
			2 -- 4048
		) -- 4048
		self:log("军粮棚清完 · 回城门") -- 4049
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4050
	end -- 4050
end -- 4009
function Play.prototype.stepCampaignPartner(self, dt) -- 4055
	local a = self.partner -- 4056
	local wr = self.room -- 4057
	local cp = wr.companion -- 4058
	if not a.alive then -- 4058
		return -- 4060
	end -- 4060
	local p = self.player -- 4062
	if self.craftBench.active then -- 4062
		a.vx = 0 -- 4065
		return -- 4066
	end -- 4066
	local wait = false -- 4068
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4069
	local targetDepth = p.depth -- 4070
	if self.run.joined == false then -- 4070
		wait = true -- 4072
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4073
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4074
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4074
		wait = true -- 4076
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4077
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4078
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4078
		wait = true -- 4080
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4081
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4082
	end -- 4082
	local bypass = cp and cp.groundBypass -- 4084
	if bypass ~= nil then -- 4084
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4084
			targetX = math.min( -- 4088
				targetX, -- 4088
				math.max(a.x, p.x - 52) -- 4088
			) -- 4088
		end -- 4088
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4090
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4093
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4094
		local lastDepth = a.depth -- 4095
		local lastX = a.x -- 4096
		a.h = CHILD_H -- 4097
		a.crouch = false -- 4098
		self:slideDepth( -- 4099
			a, -- 4099
			math.max( -- 4099
				-depthStep, -- 4099
				math.min(depthStep, walkDepth - lastDepth) -- 4099
			) -- 4099
		) -- 4099
		local dx = targetX - a.x -- 4100
		if math.abs(dx) > (wait and 18 or 74) then -- 4100
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4102
			a.facing = dx > 0 and 1 or -1 -- 4103
			self:slideX( -- 4104
				a, -- 4104
				a.facing * math.min( -- 4104
					math.abs(dx), -- 4104
					speed * dt -- 4104
				) -- 4104
			) -- 4104
		end -- 4104
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4106
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4107
		self:fallY(a, dt) -- 4108
		return -- 4109
	end -- 4109
	if self.partnerStuck > 0.3 then -- 4109
		a.x = a.x + a.facing * 44 -- 4113
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4114
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4115
		self.partnerLaneHold = 1.1 -- 4116
		self.partnerStuck = 0 -- 4117
	end -- 4117
	if self.partnerLaneHold > 0 then -- 4117
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4120
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4121
	end -- 4121
	local dx = targetX - a.x -- 4123
	local stopTol = wait and 18 or 74 -- 4124
	if math.abs(dx) > stopTol then -- 4124
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4126
		local before = a.x -- 4127
		a.vx = dx > 0 and speed or -speed -- 4128
		a.facing = dx > 0 and 1 or -1 -- 4129
		self:slideX(a, a.vx * dt) -- 4130
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4130
			a.vy = CHILD_JUMP -- 4133
			a.onGround = false -- 4134
		end -- 4134
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4136
	else -- 4136
		a.vx = 0 -- 4138
		self.partnerStuck = 0 -- 4139
	end -- 4139
	local dz = targetDepth - a.depth -- 4141
	if math.abs(dz) > 6 then -- 4141
		local step = math.max( -- 4143
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4143
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4143
		) -- 4143
		a.depth = a.depth + step -- 4144
	end -- 4144
	a.depthSpeed = 0 -- 4146
	a.h = CHILD_H -- 4147
	a.crouch = false -- 4148
	self:fallY(a, dt) -- 4149
end -- 4055
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4153
	local p = self.player -- 4154
	local i = 0 -- 4155
	do -- 4155
		i = 0 -- 4156
		while i < #self.enemies and not self.escortFailed do -- 4156
			do -- 4156
				local e = self.enemies[i + 1] -- 4157
				if e.kind == "target" then -- 4157
					if not e.alive then -- 4157
						if e.hitT > 0 then -- 4157
							e.hitT = e.hitT - dt -- 4162
						end -- 4162
						if e.hitT <= 0 then -- 4162
							e.alive = true -- 4165
							e.hitT = 0 -- 4166
						end -- 4166
					end -- 4166
					goto __continue661 -- 4169
				end -- 4169
				if not e.alive then -- 4169
					goto __continue661 -- 4172
				end -- 4172
				if e.kind == "breaker" then -- 4172
					self:stepBreaker(e, dt) -- 4175
					goto __continue661 -- 4176
				end -- 4176
				if e.kind == "shield" then -- 4176
					self:stepShield(e, dt, input) -- 4179
					goto __continue661 -- 4180
				end -- 4180
				local dx = e.x - p.x -- 4183
				if not e.awake then -- 4183
					if math.abs(dx) > 520 then -- 4183
						goto __continue661 -- 4186
					end -- 4186
					e.awake = true -- 4188
					e.fireCd = 48 -- 4189
					goto __continue661 -- 4190
				end -- 4190
				if math.abs(dx) > ENEMY_RANGE then -- 4190
					goto __continue661 -- 4193
				end -- 4193
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4193
					goto __continue661 -- 4198
				end -- 4198
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4198
					goto __continue661 -- 4201
				end -- 4201
				if self:blockedShot(e, p) then -- 4201
					if e.warnT > 0 then -- 4201
						e.warnT = 0 -- 4207
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4208
					end -- 4208
					goto __continue661 -- 4210
				end -- 4210
				if e.warnT > 0 then -- 4210
					e.warnT = e.warnT - 1 -- 4213
					if e.warnT <= 0 then -- 4213
						self:campaignEnemyFire(e) -- 4215
					end -- 4215
				elseif e.fireCd > 0 then -- 4215
					e.fireCd = e.fireCd - 1 -- 4218
					if e.fireCd <= 0 then -- 4218
						e.warnT = WARN_TICKS -- 4220
					end -- 4220
				else -- 4220
					e.fireCd = 40 -- 4223
				end -- 4223
			end -- 4223
			::__continue661:: -- 4223
			i = i + 1 -- 4156
		end -- 4156
	end -- 4156
end -- 4153
function Play.prototype.blockedShot(self, e, p) -- 4229
	local eDepth = e.depth or 0 -- 4230
	local ex = e.x -- 4231
	local ey = e.y + e.h * 0.62 -- 4233
	local px = p.x -- 4234
	local py = p.y + p.h * 0.55 -- 4235
	local dx = px - ex -- 4236
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4237
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4238
	if len < 0.01 then -- 4238
		return false -- 4240
	end -- 4240
	local ray = { -- 4244
		x = ex, -- 4245
		y = ey, -- 4245
		dx = dx / len, -- 4246
		dy = (py - ey) / len, -- 4246
		depth = eDepth, -- 4247
		dDepth = (p.depth - eDepth) / len -- 4247
	} -- 4247
	local best = -1 -- 4249
	local j = 0 -- 4250
	do -- 4250
		j = 0 -- 4251
		while j < #self.boxes do -- 4251
			do -- 4251
				local b = self.boxes[j + 1] -- 4252
				if b.broken == true or b.passable == true or b.hidden == true then -- 4252
					goto __continue684 -- 4254
				end -- 4254
				if b.id == "braced_shield" then -- 4254
					goto __continue684 -- 4259
				end -- 4259
				local t = hitBox(ray, b) -- 4261
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4261
					best = t -- 4265
				end -- 4265
			end -- 4265
			::__continue684:: -- 4265
			j = j + 1 -- 4251
		end -- 4251
	end -- 4251
	return best >= 0 -- 4268
end -- 4229
function Play.prototype.campaignEnemyFire(self, e) -- 4271
	local p = self.player -- 4272
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4273
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4273
		local ____self_bracedShield_124, ____hp_125 = self.bracedShield, "hp" -- 4273
		____self_bracedShield_124[____hp_125] = ____self_bracedShield_124[____hp_125] - 1 -- 4275
		if self.bracedShield.hp <= 0 then -- 4275
			self.boxes = __TS__ArrayFilter( -- 4277
				self.boxes, -- 4277
				function(____, b) return b.id ~= "braced_shield" end -- 4277
			) -- 4277
			self.bracedShield = nil -- 4278
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4279
		else -- 4279
			self:flashSet( -- 4281
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4281
				1 -- 4281
			) -- 4281
		end -- 4281
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4283
		return -- 4284
	end -- 4284
	if self:blockedShot(e, p) then -- 4284
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4287
		return -- 4288
	end -- 4288
	local cover = self:blockedByCover(e, p) -- 4290
	if cover ~= nil and self.coverHug then -- 4290
		self.coveredFlash = 0.5 -- 4292
		self:flashSet("掩体挡下", 0.6) -- 4293
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4294
		return -- 4299
	end -- 4299
	if self.invulnT > 0 then -- 4299
		return -- 4302
	end -- 4302
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4304
	self.craftT = 0 -- 4305
	self.hp = self.hp - 1 -- 4306
	self:emit("actorHit", { -- 4307
		target = "player", -- 4307
		amount = 1, -- 4307
		hp = self.hp, -- 4307
		maxHp = self.maxHp, -- 4307
		enemyX = e.x -- 4307
	}) -- 4307
	self:flashSet( -- 4308
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4308
		0.8 -- 4308
	) -- 4308
	if self.hp <= 0 then -- 4308
		self:campaignFailed() -- 4310
	end -- 4310
end -- 4271
function Play.prototype.stepShield(self, e, dt, input) -- 4315
	local p = self.player -- 4316
	local dx = p.x - e.x -- 4317
	local adx = math.abs(dx) -- 4318
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4321
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4322
	if adx > 44 then -- 4322
		local before = e.x -- 4324
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4325
		local nextX = math.max( -- 4326
			self.room.minX + 16, -- 4326
			math.min(self.room.maxX - 16, e.x + stepX) -- 4326
		) -- 4326
		if not self:enemyBlockedAtX(e, nextX) then -- 4326
			e.x = nextX -- 4328
		end -- 4328
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4328
			e.depth = math.max( -- 4332
				-32, -- 4332
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4332
			) -- 4332
		end -- 4332
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4332
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4337
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4338
		if not rollDodges and self.invulnT <= 0 then -- 4338
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4340
			self.craftT = 0 -- 4341
			self.hp = self.hp - 1 -- 4342
			self:emit("actorHit", { -- 4343
				target = "player", -- 4343
				amount = 1, -- 4343
				hp = self.hp, -- 4343
				maxHp = self.maxHp, -- 4343
				enemyX = e.x -- 4343
			}) -- 4343
			self:flashSet( -- 4344
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4344
				0.8 -- 4344
			) -- 4344
			if self.hp <= 0 then -- 4344
				self:campaignFailed() -- 4346
				return -- 4347
			end -- 4347
		end -- 4347
		e.swingT = 70 -- 4350
	end -- 4350
	if (e.swingT or 0) > 0 then -- 4350
		e.swingT = (e.swingT or 0) - 1 -- 4353
	end -- 4353
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4353
		local dd = p.depth - (e.depth or 0) -- 4356
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4357
	end -- 4357
end -- 4315
function Play.prototype.stepBreaker(self, e, dt) -- 4362
	local p = self.player -- 4363
	if e.awake ~= true then -- 4363
		if math.abs(p.x - e.x) < 560 then -- 4363
			e.awake = true -- 4366
		else -- 4366
			return -- 4368
		end -- 4368
	end -- 4368
	local target = nil -- 4371
	local bestD = 1000000000 -- 4372
	local i = 0 -- 4373
	do -- 4373
		i = 0 -- 4374
		while i < #self.boxes do -- 4374
			do -- 4374
				local b = self.boxes[i + 1] -- 4375
				if b.breakable == nil or b.broken == true then -- 4375
					goto __continue711 -- 4377
				end -- 4377
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4379
				if d < bestD then -- 4379
					bestD = d -- 4381
					target = b -- 4382
				end -- 4382
			end -- 4382
			::__continue711:: -- 4382
			i = i + 1 -- 4374
		end -- 4374
	end -- 4374
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4385
	local dx = tx - e.x -- 4386
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4387
	if math.abs(dx) > reach then -- 4387
		local before = e.x -- 4389
		local nextX = math.max( -- 4390
			self.room.minX + 16, -- 4390
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4390
		) -- 4390
		if not self:enemyBlockedAtX(e, nextX) then -- 4390
			e.x = nextX -- 4392
		end -- 4392
		if math.abs(e.x - before) < 0.3 then -- 4392
			e.depth = math.max( -- 4395
				-32, -- 4395
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4395
			) -- 4395
		end -- 4395
	elseif (e.swingT or 0) <= 0 then -- 4395
		e.swingT = 64 -- 4398
		if target ~= nil then -- 4398
			self:damageProp(target, 2) -- 4400
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4400
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4403
			self.craftT = 0 -- 4404
			self.hp = self.hp - 1 -- 4405
			self:emit("actorHit", { -- 4406
				target = "player", -- 4406
				amount = 1, -- 4406
				hp = self.hp, -- 4406
				maxHp = self.maxHp, -- 4406
				enemyX = e.x -- 4406
			}) -- 4406
			self:flashSet("破障手近身", 0.8) -- 4407
			if self.hp <= 0 then -- 4407
				self:campaignFailed() -- 4409
				return -- 4410
			end -- 4410
		end -- 4410
	end -- 4410
	if (e.swingT or 0) > 0 then -- 4410
		e.swingT = (e.swingT or 0) - 1 -- 4415
	end -- 4415
end -- 4362
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4420
	local half = e.w * 0.5 -- 4421
	local d = e.depth or 0 -- 4422
	local i = 0 -- 4423
	do -- 4423
		i = 0 -- 4424
		while i < #self.boxes do -- 4424
			do -- 4424
				local b = self.boxes[i + 1] -- 4425
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4425
					goto __continue724 -- 4427
				end -- 4427
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4427
					goto __continue724 -- 4430
				end -- 4430
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4430
					return true -- 4433
				end -- 4433
			end -- 4433
			::__continue724:: -- 4433
			i = i + 1 -- 4424
		end -- 4424
	end -- 4424
	return false -- 4436
end -- 4420
function Play.prototype.campaignFailed(self) -- 4439
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4439
		if self.escortFailed then -- 4439
			return -- 4444
		end -- 4444
		if self.useEscortDeathSummary then -- 4444
			local story = self.run.story -- 4446
			local st = story.talents -- 4447
			local ranksCopy = { -- 4448
				vitality = st and st.ranks.vitality or 0, -- 4449
				guard = st and st.ranks.guard or 0, -- 4450
				stride = st and st.ranks.stride or 0, -- 4451
				focus = st and st.ranks.focus or 0, -- 4452
				push_force = st and st.ranks.push_force or 0, -- 4453
				echo_wide = st and st.ranks.echo_wide or 0, -- 4454
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4455
				salvage = st and st.ranks.salvage or 0 -- 4456
			} -- 4456
			local cleared = 0 -- 4458
			local segKeys = { -- 4459
				"escort1", -- 4459
				"escort2", -- 4459
				"escort3", -- 4459
				"escort4", -- 4459
				"escort5" -- 4459
			} -- 4459
			local si = 0 -- 4460
			do -- 4460
				si = 0 -- 4461
				while si < #segKeys do -- 4461
					if story.segments[segKeys[si + 1]] == true then -- 4461
						cleared = cleared + 1 -- 4463
					end -- 4463
					si = si + 1 -- 4461
				end -- 4461
			end -- 4461
			self.escortFailed = true -- 4466
			self.escortFailedTicks = 0 -- 4467
			self.talentModalActive = false -- 4468
			self.craftBench.active = false -- 4469
			self.reloadT = 0 -- 4470
			self:closeReloadPuzzle() -- 4471
			self.gripping = false -- 4472
			self.escortSummary = { -- 4473
				roomKey = self.room.key, -- 4474
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4475
				seed = st ~= nil and st.randomState or self.run.seed, -- 4476
				equippedWeapon = self.equippedWeapon, -- 4477
				segmentsCleared = cleared, -- 4478
				ranks = ranksCopy -- 4479
			} -- 4479
			self:resetEscortAttempt() -- 4481
			self:flashSet("折返山道 · 重整再赴", 2) -- 4482
			self:log("男主线折返 · 展示小结") -- 4483
			self:emit("campaignFailed", { -- 4484
				room = self.room.key, -- 4485
				hp = 0, -- 4485
				maxHp = self.maxHp, -- 4485
				reset = true, -- 4486
				to = "escort1", -- 4486
				route = self.storyRoute, -- 4486
				summary = true -- 4486
			}) -- 4486
			return -- 4488
		end -- 4488
		self:restartEscortRun() -- 4490
		return -- 4491
	end -- 4491
	local p = self.player -- 4493
	self.hp = self.maxHp -- 4494
	self.invulnT = INVULN_RESPAWN_TICKS -- 4495
	self.reloadT = 0 -- 4496
	self:closeReloadPuzzle() -- 4497
	self.gripping = false -- 4498
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4499
	self:log("被击倒") -- 4500
	p.x = self.room.minX + 90 -- 4501
	p.y = 0 -- 4502
	p.depth = 0 -- 4503
	p.vx = 0 -- 4504
	p.vy = 0 -- 4505
	p.onGround = true -- 4506
	p.rollT = 0 -- 4507
	self.partner.x = p.x - 50 -- 4508
	self.partner.y = 0 -- 4509
	self.partner.depth = 0 -- 4510
	self.cam.x = p.x -- 4511
	local i = 0 -- 4512
	do -- 4512
		i = 0 -- 4513
		while i < #self.enemies do -- 4513
			do -- 4513
				local e = self.enemies[i + 1] -- 4514
				if not e.alive then -- 4514
					goto __continue736 -- 4516
				end -- 4516
				e.x = e.homeX == nil and e.x or e.homeX -- 4518
				e.warnT = 0 -- 4519
				e.fireCd = 40 -- 4520
				e.swingT = 0 -- 4521
				e.awake = false -- 4522
			end -- 4522
			::__continue736:: -- 4522
			i = i + 1 -- 4513
		end -- 4513
	end -- 4513
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4524
end -- 4439
function Play.prototype.isEscortRoom(self) -- 4528
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4529
end -- 4528
function Play.prototype.confirmEscortRestart(self) -- 4533
	if not self.escortFailed then -- 4533
		return false -- 4535
	end -- 4535
	self:requestRoom("escort1", "男主线失败重开") -- 4537
	return true -- 4538
end -- 4533
function Play.prototype.restartEscortRun(self) -- 4542
	self:resetEscortAttempt() -- 4543
	self:requestRoom("escort1", "男主线失败重开") -- 4544
end -- 4542
function Play.prototype.resetEscortAttempt(self) -- 4552
	local story = self.run.story -- 4553
	local inv = self.run.inventory -- 4554
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4555
	local nextAttempt = prevAttempt + 1 -- 4556
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4557
	if vitBonus > 0 then -- 4557
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4559
		story.maxHp = self.maxHp -- 4560
	end -- 4560
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4562
	self.hp = self.maxHp -- 4563
	story.hp = self.maxHp -- 4564
	story.cp = nil -- 4565
	self.checkpointSnap = nil -- 4566
	story.carry = false -- 4567
	self.carryOn = false -- 4568
	story.craftedWeapon = "" -- 4569
	self.equippedWeapon = "standard_gun" -- 4570
	story.equippedWeapon = "standard_gun" -- 4571
	story.escortDone = false -- 4572
	self.escortDone = false -- 4573
	story.segments = {} -- 4574
	inv.wood = 0 -- 4575
	inv.bell = 0 -- 4576
	inv.scrap = 0 -- 4577
	inv.wedge = 0 -- 4578
	inv.ammo = 0 -- 4579
	inv.quickbelt = 0 -- 4580
	inv.shield = 0 -- 4581
	inv.pass = 0 -- 4582
	local taken = self.run.taken -- 4583
	local keys = __TS__ObjectKeys(taken) -- 4584
	local i = 0 -- 4585
	do -- 4585
		i = 0 -- 4586
		while i < #keys do -- 4586
			local k = keys[i + 1] -- 4587
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4587
				__TS__Delete(taken, k) -- 4589
			end -- 4589
			i = i + 1 -- 4586
		end -- 4586
	end -- 4586
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4592
	do -- 4592
		i = 0 -- 4593
		while i < #propKeys do -- 4593
			local pk = propKeys[i + 1] -- 4594
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4594
				__TS__Delete(self.run.props, pk) -- 4597
			end -- 4597
			i = i + 1 -- 4593
		end -- 4593
	end -- 4593
	self.bracedShield = nil -- 4600
	self.talentModalActive = false -- 4601
	self.run.joined = true -- 4602
	self.reloadT = 0 -- 4603
	self:closeReloadPuzzle() -- 4604
	self.gripping = false -- 4605
	self.sessionDirty = true -- 4606
	self:flashSet( -- 4607
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4607
		2 -- 4607
	) -- 4607
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4608
	if not self.useEscortDeathSummary then -- 4608
		self:emit("campaignFailed", { -- 4610
			room = self.room.key, -- 4611
			hp = 0, -- 4611
			maxHp = self.maxHp, -- 4611
			reset = true, -- 4612
			to = "escort1", -- 4612
			route = self.storyRoute, -- 4612
			attempt = nextAttempt -- 4612
		}) -- 4612
	end -- 4612
end -- 4552
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4618
	local i = 0 -- 4619
	do -- 4619
		i = 0 -- 4620
		while i < #self.enemies do -- 4620
			do -- 4620
				if i == skipIndex then -- 4620
					goto __continue753 -- 4622
				end -- 4622
				local e = self.enemies[i + 1] -- 4624
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4624
					goto __continue753 -- 4626
				end -- 4626
				e.awake = true -- 4628
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4629
				e.warnT = 0 -- 4630
			end -- 4630
			::__continue753:: -- 4630
			i = i + 1 -- 4620
		end -- 4620
	end -- 4620
end -- 4618
function Play.prototype.stepEnemies(self, dt, input) -- 4634
	local i = 0 -- 4635
	do -- 4635
		i = 0 -- 4636
		while i < #self.enemies do -- 4636
			local e = self.enemies[i + 1] -- 4637
			if e.hitT > 0 then -- 4637
				e.hitT = e.hitT - dt -- 4639
			end -- 4639
			i = i + 1 -- 4636
		end -- 4636
	end -- 4636
	if self.coveredFlash > 0 then -- 4636
		self.coveredFlash = self.coveredFlash - dt -- 4643
	end -- 4643
	if self.isCampaign then -- 4643
		self:stepCampaignEnemies(dt, input) -- 4646
		return -- 4647
	end -- 4647
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4647
		return -- 4651
	end -- 4651
	do -- 4651
		i = 0 -- 4653
		while i < #self.enemies do -- 4653
			do -- 4653
				local e = self.enemies[i + 1] -- 4654
				if not e.alive then -- 4654
					goto __continue764 -- 4656
				end -- 4656
				if e.warnT > 0 then -- 4656
					e.warnT = e.warnT - 1 -- 4659
					if e.warnT <= 0 then -- 4659
						self:enemyFire(e, input) -- 4661
					end -- 4661
					goto __continue764 -- 4663
				end -- 4663
				if e.fireCd > 0 then -- 4663
					e.fireCd = e.fireCd - 1 -- 4666
					if e.fireCd <= 0 then -- 4666
						e.warnT = WARN_TICKS -- 4668
					end -- 4668
				else -- 4668
					e.warnT = WARN_TICKS -- 4672
				end -- 4672
			end -- 4672
			::__continue764:: -- 4672
			i = i + 1 -- 4653
		end -- 4653
	end -- 4653
end -- 4634
function Play.prototype.enemyFire(self, e, input) -- 4678
	local p = self.player -- 4679
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4679
		self:flashSet("枪声响在远处", 0.4) -- 4681
		e.fireCd = FIRE_COOLDOWN -- 4682
		return -- 4683
	end -- 4683
	if self:blockedShot(e, p) then -- 4683
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4686
		e.fireCd = FIRE_COOLDOWN -- 4687
		return -- 4688
	end -- 4688
	local cover = self:blockedByCover(e, p) -- 4691
	local hugging = cover ~= nil -- 4692
	self.coverBlocking = hugging -- 4693
	local covered = hugging and input.cover.held -- 4694
	if covered then -- 4694
		self.coveredFlash = 0.5 -- 4696
		self:flashSet("掩体挡下", 0.5) -- 4697
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4698
		e.fireCd = FIRE_COOLDOWN -- 4703
		return -- 4704
	end -- 4704
	if self.invulnT > 0 then -- 4704
		e.fireCd = FIRE_COOLDOWN -- 4707
		return -- 4708
	end -- 4708
	self.invulnT = INVULN_HIT_TICKS -- 4710
	self.hp = self.hp - 1 -- 4711
	self:emit("actorHit", { -- 4712
		target = "player", -- 4712
		amount = 1, -- 4712
		hp = self.hp, -- 4712
		maxHp = self.maxHp, -- 4712
		enemyX = e.x -- 4712
	}) -- 4712
	self:flashSet( -- 4713
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4713
		0.7 -- 4713
	) -- 4713
	e.fireCd = FIRE_COOLDOWN -- 4714
	if self.hp <= 0 then -- 4714
		self:gateFailed() -- 4716
	end -- 4716
end -- 4678
function Play.prototype.blockedByCover(self, enemy, p) -- 4721
	local b = self:coverAt(p) -- 4722
	if b == nil then -- 4722
		return nil -- 4724
	end -- 4724
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4726
end -- 4721
function Play.prototype.gateFailed(self) -- 4730
	local ____temp_142 -- 4731
	if self.room.story == nil then -- 4731
		____temp_142 = nil -- 4731
	else -- 4731
		____temp_142 = self.room.story.gate -- 4731
	end -- 4731
	local g = ____temp_142 -- 4731
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4732
	self.hp = self.maxHp -- 4733
	self.gateTick = 0 -- 4734
	self.gateSpawned = 0 -- 4735
	self.enemies = {} -- 4736
	self.gateFailCount = self.gateFailCount + 1 -- 4737
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4739
	self.player.y = 0 -- 4740
	self.player.vy = 0 -- 4741
	self.player.depth = 0 -- 4742
	self.player.depthSpeed = 0 -- 4743
	self.player.onGround = true -- 4744
	self.player.crouch = false -- 4745
	self.player.h = SOLDIER_H -- 4746
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4747
	self.partner.y = 0 -- 4748
	self.partner.vy = 0 -- 4749
	self.partner.depth = 0 -- 4750
	self.partner.depthSpeed = 0 -- 4751
	self.partner.onGround = true -- 4752
	self.cam.x = self.player.x -- 4753
	self.phase = "gate-idle" -- 4754
	self.phaseTick = 0 -- 4755
	self.coverHug = false -- 4756
	self.coverBlocking = false -- 4757
	self.coverEntity = "" -- 4758
	self.gateNeedConfirm = true -- 4759
	self.gateRestartArmed = false -- 4760
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4761
end -- 4730
function Play.prototype.finishOutsideCart(self) -- 4765
	self.redCartMemoryT = 30 -- 4766
	if self.run.story ~= nil then -- 4766
		self.run.story.segments.outside_cart = true -- 4768
		self.run.story.segments.outside_memory = true -- 4769
	end -- 4769
	self.sessionDirty = true -- 4771
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4772
end -- 4765
function Play.prototype.stepInteract(self, dt, input) -- 4775
	local p = self.player -- 4776
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4777
	local calmUsed = self.calmConsumed -- 4778
	self.calmConsumed = false -- 4779
	local calming = self.escort.state == "calming" -- 4781
	self.focusCart = false -- 4782
	if self.room.key == "outside" then -- 4782
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4784
	end -- 4784
	if not calmUsed and not calming then -- 4784
		self:stepCart(dt, input) -- 4788
	end -- 4788
	if calmUsed then -- 4788
		self:flashSet("安抚 · 敲两下", 0.8) -- 4793
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4793
		if self.knockT > 0 then -- 4793
			self.knocks = self.knocks + 1 -- 4797
		else -- 4797
			self.knocks = 1 -- 4799
		end -- 4799
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4801
		self.knockT = 1.2 -- 4802
		if self.knocks >= 2 then -- 4802
			self:flashSet("敲两下", 0.8) -- 4804
			self.knocks = 0 -- 4805
		else -- 4805
			self:flashSet("敲一下", 0.5) -- 4807
		end -- 4807
	elseif self.knockT > 0 then -- 4807
		self.knockT = self.knockT - dt -- 4810
		if self.knockT <= 0 then -- 4810
			self.knocks = 0 -- 4812
		end -- 4812
	end -- 4812
	local i = 0 -- 4817
	do -- 4817
		i = 0 -- 4818
		while i < #self.room.marks do -- 4818
			do -- 4818
				local m = self.room.marks[i + 1] -- 4819
				if m.kind ~= 0 then -- 4819
					goto __continue794 -- 4821
				end -- 4821
				local subjects = {self.partner, self.player} -- 4823
				local k = 0 -- 4824
				do -- 4824
					k = 0 -- 4825
					while k < #subjects do -- 4825
						do -- 4825
							local s = subjects[k + 1] -- 4826
							if not s.alive then -- 4826
								goto __continue797 -- 4828
							end -- 4828
							local dx = s.x - m.x -- 4830
							local dy = s.y - m.y -- 4831
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4831
								self.checkpoint = m.x -- 4833
								self.checkpointCartAxle = self.cartAxle -- 4834
								if self.isCampaign then -- 4834
									self:captureCheckpoint(m.x) -- 4837
								end -- 4837
								if self.room.cart.bodyW > 0 then -- 4837
									if self.cartDocked then -- 4837
										self:flashSet("检查点 · 车已落窝", 1) -- 4841
									else -- 4841
										self:flashSet("检查点 · 车还没到位", 1) -- 4843
									end -- 4843
								else -- 4843
									self:flashSet("检查点", 1) -- 4846
								end -- 4846
							end -- 4846
						end -- 4846
						::__continue797:: -- 4846
						k = k + 1 -- 4825
					end -- 4825
				end -- 4825
			end -- 4825
			::__continue794:: -- 4825
			i = i + 1 -- 4818
		end -- 4818
	end -- 4818
	self:checkCarryGate() -- 4852
end -- 4775
function Play.prototype.bottleAimHeld(self, input) -- 4855
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4856
end -- 4855
function Play.prototype.cancelBottleAim(self, input) -- 4860
	self.aimHold = 0 -- 4861
	self.bottleAimX = -1 -- 4862
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4863
end -- 4860
function Play.prototype.bottleOnShelf(self) -- 4866
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4867
end -- 4866
function Play.prototype.canPickUpBottle(self) -- 4870
	local bottle = self.room.bottle -- 4871
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4871
		return false -- 4872
	end -- 4872
	local dx = self.player.x - bottle.x -- 4873
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4874
	return dx * dx + dy * dy < 56 * 56 -- 4875
end -- 4870
function Play.prototype.stepVillage(self, dt, input) -- 4879
	if self.room.key ~= "village" then -- 4879
		return -- 4881
	end -- 4881
	local p = self.player -- 4883
	local scav = self.room.scavenger -- 4884
	if input.interact.pressed and self:canPickUpBottle() then -- 4884
		self.hasBottle = true -- 4888
		self:flashSet("拾起瓶子", 0.8) -- 4889
	end -- 4889
	if self.hasBottle then -- 4889
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4894
		local rawAimHeld = self:bottleAimHeld(input) -- 4895
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4896
		if input.bottleCanceled then -- 4896
			self:cancelBottleAim(input) -- 4898
		elseif self.bottleAimCancelLatch then -- 4898
			self.bottleAimCancelLatch = rawAimHeld -- 4900
		elseif rawAimHeld then -- 4900
			self.aimHold = self.aimHold + dt -- 4902
			if self.aimHold > 1.2 then -- 4902
				self.aimHold = 1.2 -- 4904
			end -- 4904
			local cached = self:bottleEnd() -- 4907
			self.bottleAimX = cached.x -- 4908
			self.bottleAimY = cached.y -- 4909
			self.bottleAimDepth = cached.depth -- 4910
			self.bottleAimHitBasin = cached.hitBasin -- 4911
		else -- 4911
			if rawAimReleased then -- 4911
				if self.aimHold < 0.12 then -- 4911
					self:flashSet( -- 4915
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4915
						0.9 -- 4915
					) -- 4915
				else -- 4915
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4917
					self:throwBottle(____end) -- 4920
				end -- 4920
			end -- 4920
			self:cancelBottleAim() -- 4923
		end -- 4923
	else -- 4923
		self.aimHold = 0 -- 4926
		self.bottleAimX = -1 -- 4927
		self.bottleAimCancelLatch = false -- 4928
	end -- 4928
	local fly = self.bottleFly -- 4933
	if fly ~= nil then -- 4933
		fly.t = fly.t + dt -- 4935
		fly.x = fly.x0 + fly.vx * fly.t -- 4936
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4937
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4938
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4938
			self:landBottle(fly) -- 4940
		end -- 4940
	end -- 4940
	if self.bottleLandT > 0 then -- 4940
		self.bottleLandT = self.bottleLandT - dt -- 4944
	end -- 4944
	if scav ~= nil then -- 4944
		self:stepScav(dt, scav) -- 4948
	end -- 4948
	local line = self.room.passLine -- 4951
	if line ~= nil and not self.passed and p.x >= line then -- 4951
		self.passed = true -- 4953
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4954
	end -- 4954
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4957
	if underTable then -- 4957
		self.footHintT = self.footHintT - 1 -- 4959
		if self.footHintT <= 0 then -- 4959
			self.footHintT = 90 -- 4961
			local scavX = self.scavX -- 4962
			local near = math.abs(scavX - p.x) < 120 -- 4963
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4964
			local heard = self.scavState == "chase" or near and not walkingAway -- 4965
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4966
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4967
		end -- 4967
	else -- 4967
		self.footHintT = 0 -- 4970
	end -- 4970
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4970
		self.ditchHinted = true -- 4974
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 4975
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4976
	end -- 4976
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 4979
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4979
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4982
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4983
	end -- 4983
end -- 4879
function Play.prototype.bottleEnd(self) -- 4988
	if self.bottleMapper ~= nil then -- 4988
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 4990
		hit.x = math.max( -- 4991
			self.room.minX + 12, -- 4991
			math.min(self.room.maxX - 12, hit.x) -- 4991
		) -- 4991
		return hit -- 4992
	end -- 4992
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4994
	local clampedX = math.max( -- 4997
		self.room.minX + 12, -- 4997
		math.min(self.room.maxX - 12, aim.x) -- 4997
	) -- 4997
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4998
	return {x = clampedX, y = g, depth = 0} -- 4999
end -- 4988
function Play.prototype.throwBottle(self, ____end) -- 5003
	local tx = ____end.x -- 5004
	local ty = ____end.y -- 5005
	local p = self.player -- 5006
	local dir = tx >= p.x and 1 or -1 -- 5008
	p.facing = dir -- 5009
	local x0 = p.x + dir * 10 -- 5010
	local y0 = p.y + p.h * 0.7 -- 5011
	self.bottleTargetX = tx -- 5012
	self.bottleTargetY = ty -- 5013
	self.bottleSurfaceY = ty -- 5014
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5015
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5016
	self.bottleFly = { -- 5017
		x = x0, -- 5017
		y = y0, -- 5017
		x0 = x0, -- 5017
		y0 = y0, -- 5017
		vx = vx, -- 5017
		vy = vy, -- 5017
		t = 0, -- 5017
		startDepth = p.depth, -- 5017
		target = ____end -- 5017
	} -- 5017
	self.hasBottle = false -- 5018
	self:flashSet("投出", 0.4) -- 5019
	self:emit( -- 5020
		"bottleThrown", -- 5020
		{ -- 5020
			fromX = x0, -- 5021
			fromY = y0, -- 5022
			targetX = tx, -- 5023
			targetY = ty, -- 5024
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5025
		} -- 5025
	) -- 5025
end -- 5003
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5030
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5030
		return "soft" -- 5032
	end -- 5032
	local ____hitBasin_143 = hitBasin -- 5034
	if ____hitBasin_143 == nil then -- 5034
		____hitBasin_143 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5034
	end -- 5034
	if ____hitBasin_143 then -- 5034
		return "iron" -- 5035
	end -- 5035
	return "brick" -- 5037
end -- 5030
function Play.prototype.landBottle(self, fly) -- 5041
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5042
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5043
	local s = self.room.scavenger -- 5044
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5045
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5046
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5047
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5048
	self.bottleFly = nil -- 5049
	self.bottleTargetX = -1 -- 5050
	self.bottleTargetY = 0 -- 5051
	self.bottleSurfaceY = -1 -- 5052
	self.bottleLandX = x -- 5053
	self.bottleLandY = y -- 5054
	self.bottleLandDepth = fly.target.depth -- 5055
	self.bottleLandSurface = surface -- 5056
	self.bottleLandT = 0.9 -- 5057
	self:emit("bottleLanded", { -- 5058
		x = x, -- 5059
		y = y, -- 5060
		surface = surface, -- 5061
		heard = heard, -- 5062
		resonance = surface == "iron", -- 5063
		stallTicks = heard and stallTicks or 0, -- 5064
		scavState = self.scavState -- 5065
	}) -- 5065
	self:hearBottle(x, surface) -- 5067
end -- 5041
function Play.prototype.hearBottle(self, x, surface) -- 5071
	if surface == nil then -- 5071
		surface = "brick" -- 5071
	end -- 5071
	local s = self.room.scavenger -- 5072
	if s == nil then -- 5072
		return -- 5074
	end -- 5074
	if surface == "soft" then -- 5074
		self:flashSet("落在软土 · 没出声", 0.8) -- 5077
		return -- 5078
	end -- 5078
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5080
	if math.abs(x - self.scavX) > effRange then -- 5080
		self:flashSet("落地 · 他没听见", 0.6) -- 5082
		return -- 5083
	end -- 5083
	self.scavState = "turn" -- 5085
	self.scavT = s.hearTicks -- 5086
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5087
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5088
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5089
end -- 5071
function Play.prototype.stepScav(self, dt, s) -- 5093
	if self.scavState == "chase" then -- 5093
		return -- 5096
	end -- 5096
	if self.scavState == "turn" then -- 5096
		self.scavT = self.scavT - 1 -- 5099
		if self.scavT <= 0 then -- 5099
			self.scavState = "walk" -- 5101
		end -- 5101
		return -- 5103
	end -- 5103
	if self.scavState == "walk" then -- 5103
		local d = self.scavTargetX - self.scavX -- 5106
		if math.abs(d) < 4 then -- 5106
			self.scavState = "stall" -- 5108
			self.scavT = s.stallTicks + self.scavStallBonus -- 5109
			self.scavStallBonus = 0 -- 5110
			return -- 5111
		end -- 5111
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5113
		return -- 5114
	end -- 5114
	if self.scavState == "stall" then -- 5114
		self.scavT = self.scavT - 1 -- 5117
		if self.scavT <= 0 then -- 5117
			self.scavState = "back" -- 5119
		end -- 5119
		return -- 5121
	end -- 5121
	if self.scavState == "back" then -- 5121
		local home = math.max( -- 5124
			s.x0, -- 5124
			math.min(s.x1, self.scavX) -- 5124
		) -- 5124
		if math.abs(home - self.scavX) < 2 then -- 5124
			self.scavState = "patrol" -- 5126
			return -- 5127
		end -- 5127
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5129
		return -- 5130
	end -- 5130
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5132
	if self.scavX >= s.x1 then -- 5132
		self.scavX = s.x1 -- 5134
		self.scavDir = -1 -- 5135
	elseif self.scavX <= s.x0 then -- 5135
		self.scavX = s.x0 -- 5137
		self.scavDir = 1 -- 5138
	end -- 5138
end -- 5093
function Play.prototype.stepCart(self, dt, input) -- 5146
	local p = self.player -- 5147
	local c = self.room.cart -- 5148
	if self.gripping then -- 5148
		if not input.interact.held then -- 5148
			self.gripping = false -- 5152
			self:flashSet("松开车把", 0.4) -- 5153
			return -- 5154
		end -- 5154
	else -- 5154
		if not input.interact.pressed then -- 5154
			return -- 5158
		end -- 5158
		if not self:cartHandleInReach(p) then -- 5158
			return -- 5161
		end -- 5161
		local track = c.depth or 0 -- 5163
		if self:limitDepth(p, track) ~= track then -- 5163
			return -- 5165
		end -- 5165
		p.depth = track -- 5167
		p.depthSpeed = 0 -- 5168
		self.gripping = true -- 5169
		self:flashSet("握住车把", 0.4) -- 5170
		return -- 5171
	end -- 5171
	if self.cartDocked then -- 5171
		return -- 5175
	end -- 5175
	local dir = input.moveX -- 5177
	if dir == 0 then -- 5177
		return -- 5179
	end -- 5179
	local lo = math.min(c.startX, c.endX) -- 5181
	local hi = math.max(c.startX, c.endX) -- 5182
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5183
	if next < lo then -- 5183
		next = lo -- 5185
	end -- 5185
	if next > hi then -- 5185
		next = hi -- 5188
	end -- 5188
	local delta = next - self.cartAxle -- 5190
	if delta == 0 then -- 5190
		return -- 5192
	end -- 5192
	self.cartAxle = next -- 5194
	p.x = p.x + delta -- 5195
	p.facing = dir > 0 and 1 or -1 -- 5196
	self:slideX(p, 0) -- 5197
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5197
		self.gripping = false -- 5199
		self:flashSet("跟不上了，脱手", 0.6) -- 5200
		return -- 5201
	end -- 5201
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5201
		self.cartDocked = true -- 5204
		self.gripping = false -- 5205
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5206
		self:flashSet("车轮落窝", 1.2) -- 5207
		if self.room.key == "outside" then -- 5207
			self:finishOutsideCart() -- 5209
		end -- 5209
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5209
		self:flashSet("车轮回到起点", 0.5) -- 5212
	end -- 5212
end -- 5146
function Play.prototype.requestRoom(self, key, reason) -- 5220
	if self.wantRoom ~= "" then -- 5220
		return -- 5224
	end -- 5224
	self.wantRoom = key -- 5226
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5227
end -- 5220
function Play.prototype.checkCarryGate(self) -- 5234
	if self.room.key == "checkpoint" then -- 5234
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5234
			self.carryCartAxle = self.cartAxle -- 5237
			self.carryCartDocked = self.cartDocked -- 5238
			self:requestRoom("gate", "检查站出口") -- 5239
			self:flashSet("出检查站 · 城门", 1.2) -- 5240
		end -- 5240
		return -- 5242
	end -- 5242
	if self.room.key == "outside" then -- 5242
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5242
			self.carryCartAxle = self.cartAxle -- 5248
			self.carryCartDocked = self.cartDocked -- 5249
			self:requestRoom("village", "墙根走完") -- 5250
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5251
		end -- 5251
	end -- 5251
end -- 5234
function Play.prototype.aimAt(self, wx, wy) -- 5258
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5259
	self.aimX = s.x -- 5260
	self.aimY = s.y -- 5261
end -- 5258
function Play.prototype.shoot(self, a) -- 5264
	if self.isCampaign and self.reloadT > 0 then -- 5264
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5266
		return -- 5267
	end -- 5267
	local ox = a.x + a.facing * 8 -- 5269
	local muzzleY = a.y + a.h * 0.72 -- 5270
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5271
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5273
	local dx = aim.x - ox -- 5276
	local dy = aim.y - oy -- 5277
	local len = math.sqrt(dx * dx + dy * dy) -- 5278
	if len < 0.001 then -- 5278
		dx = a.facing -- 5280
		dy = 0 -- 5281
	else -- 5281
		dx = dx / len -- 5283
		dy = dy / len -- 5284
	end -- 5284
	if dx ~= 0 then -- 5284
		a.facing = dx > 0 and 1 or -1 -- 5287
	end -- 5287
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5290
	local hitEnemy = self:raycastEnemies(ray) -- 5291
	local tEnemy = hitEnemy.t -- 5292
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5293
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5294
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5295
	local tWall = solid.t -- 5296
	local rawEffect = self:consumeReloadEffect() -- 5298
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5299
	local reloadEffect = rawEffect -- 5300
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5302
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5303
	self.trace = { -- 5305
		x0 = ox, -- 5305
		y0 = oy, -- 5305
		x1 = ox + dx * t, -- 5305
		y1 = oy + dy * t, -- 5305
		hit = hit -- 5305
	} -- 5305
	self.traceT = 0.12 -- 5306
	self:applyFireDanger(ox) -- 5307
	local killed = false -- 5308
	if hit then -- 5308
		local i = hitEnemy.index -- 5310
		local e = self.enemies[i + 1] -- 5311
		local impactY = oy + dy * tEnemy -- 5312
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5313
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5314
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5314
			local pushRank = self:talentRank("push_force") -- 5316
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5317
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5318
			e.hitT = 0.3 -- 5319
			if reloadEffect == "push" then -- 5319
				local kb = 46 + 24 * pushRank -- 5321
				e.x = math.max( -- 5322
					self.room.minX + 20, -- 5322
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5322
				) -- 5322
				if pushRank > 0 then -- 5322
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5324
				end -- 5324
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5326
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5327
			else -- 5327
				self:flashSet( -- 5329
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5329
					0.8 -- 5329
				) -- 5329
			end -- 5329
			self:emit("shotResolved", { -- 5331
				hit = true, -- 5332
				enemyIndex = i, -- 5332
				enemyX = e.x, -- 5332
				aimX = aim.x, -- 5332
				aimY = aim.y, -- 5332
				impactX = ox + dx * t, -- 5333
				impactY = oy + dy * t, -- 5333
				shield = true -- 5333
			}) -- 5333
			self:beginReload() -- 5335
			return -- 5336
		end -- 5336
		e.alive = false -- 5338
		e.hitT = 0.4 -- 5339
		killed = true -- 5340
		self:flashSet("命中", 0.6) -- 5341
		self:dropFor(e) -- 5342
		local lpRank = self:talentRank("lantern_pierce") -- 5343
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5343
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5345
			self:blindNearby(e, blindRadius, i) -- 5346
		end -- 5346
		if reloadEffect == "push" then -- 5346
			local pushRank = self:talentRank("push_force") -- 5349
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5350
			if pushRank > 0 then -- 5350
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5352
			end -- 5352
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5354
		elseif reloadEffect == "echo" then -- 5354
			local echoRank = self:talentRank("echo_wide") -- 5356
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5357
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5358
		elseif reloadEffect == "light" then -- 5358
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5360
		end -- 5360
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5360
		self:damageProp(solid.box, 1) -- 5363
	else -- 5363
		self:flashSet("打空", 0.35) -- 5365
	end -- 5365
	if self.isCampaign then -- 5365
		self:beginReload() -- 5368
	end -- 5368
	self:emit("shotResolved", { -- 5370
		hit = hit, -- 5371
		enemyIndex = hit and hitEnemy.index or -1, -- 5372
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5373
		aimX = aim.x, -- 5374
		aimY = aim.y, -- 5375
		impactX = ox + dx * t, -- 5376
		impactY = oy + dy * t -- 5377
	}) -- 5377
end -- 5264
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5382
	local i = 0 -- 5383
	do -- 5383
		i = 0 -- 5384
		while i < #self.enemies do -- 5384
			do -- 5384
				if i == skipIndex then -- 5384
					goto __continue900 -- 5386
				end -- 5386
				local e = self.enemies[i + 1] -- 5388
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5388
					goto __continue900 -- 5390
				end -- 5390
				e.warnT = 0 -- 5392
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5393
				local pushDir = e.x >= center.x and 1 or -1 -- 5394
				e.x = math.max( -- 5395
					self.room.minX + 20, -- 5395
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5395
				) -- 5395
			end -- 5395
			::__continue900:: -- 5395
			i = i + 1 -- 5384
		end -- 5384
	end -- 5384
end -- 5382
function Play.prototype.applyFireDanger(self, shotX) -- 5400
	local ____temp_149 = self.isCampaign and self.run.joined -- 5401
	if ____temp_149 then -- 5401
		local ____opt_144 = self.room.campaign -- 5401
		local ____temp_148 = (____opt_144 and ____opt_144.chapter) == "S" -- 5402
		if not ____temp_148 then -- 5402
			local ____opt_146 = self.room.campaign -- 5402
			____temp_148 = (____opt_146 and ____opt_146.chapter) == "C" -- 5402
		end -- 5402
		____temp_149 = ____temp_148 -- 5401
	end -- 5401
	local isStorySc = ____temp_149 -- 5401
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5401
		return -- 5404
	end -- 5404
	local dangerX = shotX -- 5406
	local best = -1 -- 5407
	local bestD = 1000000000 -- 5408
	local i = 0 -- 5409
	do -- 5409
		i = 0 -- 5410
		while i < #self.enemies do -- 5410
			do -- 5410
				local e = self.enemies[i + 1] -- 5411
				if not e.alive then -- 5411
					goto __continue906 -- 5413
				end -- 5413
				local d = math.abs(e.x - self.partner.x) -- 5415
				if d < bestD then -- 5415
					bestD = d -- 5417
					best = i -- 5418
				end -- 5418
			end -- 5418
			::__continue906:: -- 5418
			i = i + 1 -- 5410
		end -- 5410
	end -- 5410
	if best >= 0 then -- 5410
		dangerX = self.enemies[best + 1].x -- 5422
	end -- 5422
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5422
		return -- 5426
	end -- 5426
	local exposed = self:childExposed(dangerX) -- 5428
	local before = self.escort.fear -- 5429
	local dangerId = self.nextDangerId -- 5430
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5431
	self.nextDangerId = self.nextDangerId + 1 -- 5432
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5433
	if after > before then -- 5433
		self:flashSet( -- 5435
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5435
			1 -- 5435
		) -- 5435
	elseif not exposed then -- 5435
		self:flashSet("枪声没够到她", 0.5) -- 5437
	end -- 5437
end -- 5400
function Play.prototype.childExposed(self, dangerX) -- 5442
	local c = self.partner -- 5443
	if not c.alive then -- 5443
		return false -- 5445
	end -- 5445
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5445
		self.boxes, -- 5448
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5448
	) then -- 5448
		return false -- 5449
	end -- 5449
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5449
		return false -- 5452
	end -- 5452
	local toDanger = dangerX - c.x -- 5454
	local toPlayer = self.player.x - c.x -- 5455
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5455
		return false -- 5458
	end -- 5458
	return true -- 5460
end -- 5442
function Play.prototype.raycastEnemies(self, ray) -- 5464
	local best = -1 -- 5465
	local bestI = -1 -- 5466
	do -- 5466
		local i = 0 -- 5467
		while i < #self.enemies do -- 5467
			do -- 5467
				local e = self.enemies[i + 1] -- 5468
				if not e.alive then -- 5468
					goto __continue921 -- 5470
				end -- 5470
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5472
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5473
				if t >= 0 and (best < 0 or t < best) then -- 5473
					best = t -- 5475
					bestI = i -- 5476
				end -- 5476
			end -- 5476
			::__continue921:: -- 5476
			i = i + 1 -- 5467
		end -- 5467
	end -- 5467
	return {t = best, index = bestI} -- 5479
end -- 5464
function Play.prototype.raycastWorld(self, ray) -- 5482
	return self:raycastSolid(ray).t -- 5483
end -- 5482
function Play.prototype.raycastSolid(self, ray) -- 5487
	local best = -1 -- 5488
	local bestBox = nil -- 5489
	for ____, box in ipairs(self.boxes) do -- 5490
		do -- 5490
			if box.broken == true or box.hidden == true then -- 5490
				goto __continue926 -- 5492
			end -- 5492
			local t = hitBox(ray, box) -- 5497
			if t > 2 and (best < 0 or t < best) then -- 5497
				best = t -- 5500
				bestBox = box -- 5501
			end -- 5501
		end -- 5501
		::__continue926:: -- 5501
	end -- 5501
	if ray.dy < 0 then -- 5501
		local t = -ray.y / ray.dy -- 5505
		if t >= 0 and (best < 0 or t < best) then -- 5505
			best = t -- 5507
			bestBox = nil -- 5508
		end -- 5508
	end -- 5508
	return {t = best, box = bestBox} -- 5511
end -- 5487
function Play.prototype.dropFor(self, e) -- 5515
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5515
		return -- 5517
	end -- 5517
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5517
		return -- 5520
	end -- 5520
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5522
	local ____self_pickups_150 = self.pickups -- 5522
	____self_pickups_150[#____self_pickups_150 + 1] = { -- 5523
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5524
		kind = e.drop, -- 5524
		x = e.x, -- 5524
		y = e.y, -- 5524
		depth = e.depth, -- 5525
		label = label .. " ×1" -- 5525
	} -- 5525
	self:log("掉落 " .. label) -- 5527
end -- 5515
function Play.prototype.damageProp(self, b, amount) -- 5531
	if b.breakable == nil or b.broken == true then -- 5531
		return -- 5533
	end -- 5533
	local ____b_breakable_151, ____hp_152 = b.breakable, "hp" -- 5533
	____b_breakable_151[____hp_152] = ____b_breakable_151[____hp_152] - amount -- 5535
	if b.breakable.hp > 0 then -- 5535
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5537
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5538
		return -- 5539
	end -- 5539
	b.broken = true -- 5541
	for ____, other in ipairs(self.boxes) do -- 5542
		if other.id ~= nil and other.id == b.id then -- 5542
			other.broken = true -- 5544
		end -- 5544
	end -- 5544
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5547
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5548
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5549
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5550
end -- 5531
function Play.prototype.slideDepth(self, a, distance) -- 5554
	a.depth = self:limitDepth(a, a.depth + distance) -- 5555
end -- 5554
function Play.prototype.limitDepth(self, a, target) -- 5558
	local road = self.room.depth -- 5559
	if road == nil or target == a.depth then -- 5559
		return a.depth -- 5561
	end -- 5561
	local next = math.max( -- 5563
		road.min, -- 5563
		math.min(road.max, target) -- 5563
	) -- 5563
	local half = a.w / 2 -- 5564
	for ____, b in ipairs(self.boxes) do -- 5565
		do -- 5565
			local footprint = b.depth -- 5566
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5566
				goto __continue944 -- 5571
			end -- 5571
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5573
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5574
			if a.depth <= front and next > front then -- 5574
				next = front -- 5576
			elseif a.depth >= back and next < back then -- 5576
				next = back -- 5578
			end -- 5578
		end -- 5578
		::__continue944:: -- 5578
	end -- 5578
	return next -- 5581
end -- 5558
function Play.prototype.cartLatchBounds(self) -- 5585
	if self.room.key ~= "outside" or self.cartDocked then -- 5585
		return nil -- 5586
	end -- 5586
	local arch = self.room.arch -- 5587
	local halfWidth = self.room.cart.bodyW / 2 -- 5588
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5589
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5590
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5591
end -- 5585
function Play.prototype.slideX(self, a, dx) -- 5595
	local nx = a.x + dx -- 5596
	local half = a.w / 2 -- 5597
	local room = self.room -- 5598
	nx = math.max( -- 5599
		room.minX + half, -- 5599
		math.min(room.maxX - half, nx) -- 5599
	) -- 5599
	local i = 0 -- 5600
	do -- 5600
		i = 0 -- 5601
		while i < #self.boxes do -- 5601
			do -- 5601
				local b = self.boxes[i + 1] -- 5602
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5602
					goto __continue953 -- 5604
				end -- 5604
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5604
					goto __continue953 -- 5607
				end -- 5607
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5607
					goto __continue953 -- 5610
				end -- 5610
				if nx + half > b.x0 and nx - half < b.x1 then -- 5610
					if a.x <= b.x0 then -- 5610
						nx = b.x0 - half -- 5614
					elseif a.x >= b.x1 then -- 5614
						nx = b.x1 + half -- 5616
					else -- 5616
						nx = a.x -- 5618
					end -- 5618
				end -- 5618
			end -- 5618
			::__continue953:: -- 5618
			i = i + 1 -- 5601
		end -- 5601
	end -- 5601
	local latch = self:cartLatchBounds() -- 5622
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5622
		if a.x <= latch.x then -- 5622
			nx = latch.x - half -- 5626
		elseif a.x >= latch.x + latch.width then -- 5626
			nx = latch.x + latch.width + half -- 5628
		else -- 5628
			nx = a.x -- 5630
		end -- 5630
	end -- 5630
	a.x = nx -- 5633
end -- 5595
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5637
	local gMul = 1 -- 5638
	if usePlayerFeel == true then -- 5638
		if self.jumpCutActive and a.vy > 80 then -- 5638
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5642
		end -- 5642
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5642
			gMul = 0.8 -- 5645
		elseif not a.onGround and a.vy < -55 then -- 5645
			gMul = 1.24 -- 5647
		end -- 5647
	end -- 5647
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5650
	if a.vy < -900 then -- 5650
		a.vy = -900 -- 5652
	end -- 5652
	local ny = a.y + a.vy * dt -- 5654
	local half = a.w / 2 -- 5655
	if a.vy <= 0 then -- 5655
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5658
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5659
		local ground = self:groundAt( -- 5660
			a.x, -- 5660
			a.y + 0.5 + reach, -- 5660
			half, -- 5660
			a.depth, -- 5660
			crouchRise -- 5660
		) -- 5660
		if ny <= ground then -- 5660
			ny = ground -- 5662
			a.vy = 0 -- 5663
			a.onGround = true -- 5664
		else -- 5664
			a.onGround = false -- 5666
		end -- 5666
	else -- 5666
		a.onGround = false -- 5669
		local i = 0 -- 5670
		do -- 5670
			i = 0 -- 5671
			while i < #self.boxes do -- 5671
				do -- 5671
					local b = self.boxes[i + 1] -- 5672
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5672
						goto __continue976 -- 5674
					end -- 5674
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5674
						goto __continue976 -- 5677
					end -- 5677
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5677
						goto __continue976 -- 5680
					end -- 5680
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5680
						ny = b.y0 - a.h -- 5683
						a.vy = 0 -- 5684
					end -- 5684
				end -- 5684
				::__continue976:: -- 5684
				i = i + 1 -- 5671
			end -- 5671
		end -- 5671
	end -- 5671
	a.y = ny -- 5688
end -- 5637
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5692
	if depth == nil then -- 5692
		depth = 0 -- 5692
	end -- 5692
	if crouchRise == nil then -- 5692
		crouchRise = 0 -- 5692
	end -- 5692
	local g = -9999 -- 5693
	local i = 0 -- 5694
	do -- 5694
		i = 0 -- 5695
		while i < #self.floors do -- 5695
			local f = self.floors[i + 1] -- 5696
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5696
				g = f.y1 -- 5698
			end -- 5698
			i = i + 1 -- 5695
		end -- 5695
	end -- 5695
	do -- 5695
		i = 0 -- 5701
		while i < #self.boxes do -- 5701
			do -- 5701
				local b = self.boxes[i + 1] -- 5702
				if b.broken == true or b.hidden == true or b.soft == true then -- 5702
					goto __continue986 -- 5704
				end -- 5704
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5706
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5706
					g = b.y1 -- 5709
				end -- 5709
			end -- 5709
			::__continue986:: -- 5709
			i = i + 1 -- 5701
		end -- 5701
	end -- 5701
	return g -- 5712
end -- 5692
function Play.prototype.updateCamera(self, dt) -- 5715
	local p = self.player -- 5716
	local tx = p.x + p.facing * 30 -- 5717
	local ty = p.y + CAM_LOOK_UP -- 5718
	local k = math.min(1, CAM_FOLLOW * dt) -- 5719
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5720
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5721
end -- 5715
function Play.prototype.clampCamera(self, w, h) -- 5725
	local room = self.room -- 5726
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5727
	local spanX = room.maxX - room.minX -- 5728
	if spanX <= halfW * 2 then -- 5728
		self.cam.x = (room.minX + room.maxX) / 2 -- 5730
	else -- 5730
		self.cam.x = math.max( -- 5732
			room.minX + halfW, -- 5732
			math.min(room.maxX - halfW, self.cam.x) -- 5732
		) -- 5732
	end -- 5732
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5735
	local spanY = room.height -- 5736
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5737
	if spanY <= halfH * 2 then -- 5737
		self.cam.y = camY -- 5739
	else -- 5739
		self.cam.y = math.max( -- 5741
			camY, -- 5741
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5741
		) -- 5741
	end -- 5741
end -- 5725
function Play.prototype.flashSet(self, text, t) -- 5745
	self.flash = text -- 5746
	self.flashT = t -- 5747
end -- 5745
function Play.prototype.statusText(self) -- 5751
	local p = self.player -- 5752
	local parts = {} -- 5753
	local who = self.childMode and "小满" or "周戍" -- 5754
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5755
	if self.room.key == "prologue" then -- 5755
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5758
		if self.phase == "prologue-wake" then -- 5758
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5760
		elseif self.phase == "prologue-shadow" then -- 5760
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5762
		elseif self.phase == "prologue-escape" then -- 5762
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5764
		elseif self.phase == "prologue-hide" then -- 5764
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5766
		elseif self.phase == "prologue-wait" then -- 5766
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5768
		elseif self.phase == "prologue-give" then -- 5768
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5770
		else -- 5770
			parts[#parts + 1] = "跟随" -- 5772
		end -- 5772
		if self.paused then -- 5772
			parts[#parts + 1] = "已暂停" -- 5775
		end -- 5775
		return table.concat(parts, " · ") -- 5777
	end -- 5777
	if self.room.key == "street" then -- 5777
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5780
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5781
		if self.paused then -- 5781
			parts[#parts + 1] = "已暂停" -- 5783
		end -- 5783
		return table.concat(parts, " · ") -- 5785
	end -- 5785
	if self.room.key == "gate" then -- 5785
		local ____temp_153 -- 5788
		if self.room.story == nil then -- 5788
			____temp_153 = nil -- 5788
		else -- 5788
			____temp_153 = self.room.story.gate -- 5788
		end -- 5788
		local g = ____temp_153 -- 5788
		if g ~= nil then -- 5788
			parts[#parts + 1] = self:gateLabel() -- 5790
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5791
				0, -- 5792
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5792
			))) .. " 秒" -- 5792
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5793
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5794
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5795
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5796
			if self.gateFailCount > 0 then -- 5796
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5798
			end -- 5798
			if self.flash ~= "" then -- 5798
				parts[#parts + 1] = self.flash -- 5801
			end -- 5801
		end -- 5801
		if self.paused then -- 5801
			parts[#parts + 1] = "已暂停" -- 5805
		end -- 5805
		return table.concat(parts, " · ") -- 5807
	end -- 5807
	if self.room.key == "forest" then -- 5807
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5810
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5811
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5812
		if self.caughtT > 0 then -- 5812
			parts[#parts + 1] = "复位中" -- 5814
		end -- 5814
		if self.paused then -- 5814
			parts[#parts + 1] = "已暂停" -- 5817
		end -- 5817
		return table.concat(parts, " · ") -- 5819
	end -- 5819
	if self.room.key == "tower" then -- 5819
		if self.phase == "tower-wait" then -- 5819
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5823
		elseif self.phase == "tower-knock" then -- 5823
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5825
		elseif self.phase == "tower-enter" then -- 5825
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5827
		elseif self.phase == "tower-desk" then -- 5827
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5829
		elseif self.phase == "tower-given" then -- 5829
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5831
		else -- 5831
			parts[#parts + 1] = "片尾" -- 5833
		end -- 5833
		if self.paused then -- 5833
			parts[#parts + 1] = "已暂停" -- 5836
		end -- 5836
		return table.concat(parts, " · ") -- 5838
	end -- 5838
	if self.room.key == "village" then -- 5838
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5841
		if self.hasBottle then -- 5841
			parts[#parts + 1] = "有瓶" -- 5843
		elseif self.bottleFly ~= nil then -- 5843
			parts[#parts + 1] = "瓶在飞" -- 5845
		else -- 5845
			parts[#parts + 1] = "空手" -- 5847
		end -- 5847
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5849
		if self.scavChase then -- 5849
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5851
		end -- 5851
		if self.passed then -- 5851
			parts[#parts + 1] = "已过通行线" -- 5854
		end -- 5854
		if self.paused then -- 5854
			parts[#parts + 1] = "已暂停" -- 5857
		end -- 5857
		return table.concat(parts, " · ") -- 5859
	end -- 5859
	local isChild = self.childMode -- 5862
	if isChild then -- 5862
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5864
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5865
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5866
	else -- 5866
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5868
		if p.rollT > 0 then -- 5868
			parts[#parts + 1] = "翻滚中" -- 5870
		end -- 5870
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5872
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5873
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5874
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5875
	end -- 5875
	if self.checkpoint >= 0 then -- 5875
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5878
	end -- 5878
	if self.paused then -- 5878
		parts[#parts + 1] = "已暂停" -- 5881
	end -- 5881
	return table.concat(parts, " · ") -- 5883
end -- 5751
function Play.prototype.aliveEnemies(self) -- 5887
	local n = 0 -- 5888
	local i = 0 -- 5889
	do -- 5889
		i = 0 -- 5890
		while i < #self.enemies do -- 5890
			if self.enemies[i + 1].alive then -- 5890
				n = n + 1 -- 5892
			end -- 5892
			i = i + 1 -- 5890
		end -- 5890
	end -- 5890
	return n -- 5895
end -- 5887
function Play.prototype.threatened(self) -- 5900
	do -- 5900
		local i = 0 -- 5901
		while i < #self.enemies do -- 5901
			local e = self.enemies[i + 1] -- 5902
			if e.alive and e.warnT > 0 then -- 5902
				return true -- 5904
			end -- 5904
			i = i + 1 -- 5901
		end -- 5901
	end -- 5901
	return false -- 5907
end -- 5900
function Play.prototype.gateSecondsLeft(self) -- 5910
	local ____temp_154 -- 5911
	if self.room.story == nil then -- 5911
		____temp_154 = nil -- 5911
	else -- 5911
		____temp_154 = self.room.story.gate -- 5911
	end -- 5911
	local g = ____temp_154 -- 5911
	if g == nil then -- 5911
		return 0 -- 5913
	end -- 5913
	return math.max( -- 5915
		0, -- 5915
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5915
	) -- 5915
end -- 5910
function Play.prototype.gateLabel(self) -- 5918
	if self.phase == "gate-idle" then -- 5918
		return "待就位" -- 5920
	end -- 5920
	if self.phase == "gate-hold" then -- 5920
		return "守点中" -- 5923
	end -- 5923
	if self.phase == "gate-send" then -- 5923
		return "送别" -- 5926
	end -- 5926
	if self.phase == "gate-farewell" then -- 5926
		return "嘱咐 " .. tostring(self.phaseTick) -- 5929
	end -- 5929
	if self.phase == "gate-count" then -- 5929
		return "数数 " .. tostring(self.countTick) -- 5932
	end -- 5932
	return "她走" -- 5934
end -- 5918
function Play.prototype.dogLabel(self) -- 5938
	if self.dogState == "ear" then -- 5938
		return "转耳" -- 5940
	end -- 5940
	if self.dogState == "chase" then -- 5940
		return "追" -- 5943
	end -- 5943
	if self.dogState == "sniff" then -- 5943
		return "停" -- 5946
	end -- 5946
	if self.dogState == "back" then -- 5946
		return "回线" -- 5949
	end -- 5949
	return "巡逻" -- 5951
end -- 5938
function Play.prototype.doorXOf(self) -- 5954
	local ____temp_155 -- 5955
	if self.room.story == nil then -- 5955
		____temp_155 = nil -- 5955
	else -- 5955
		____temp_155 = self.room.story.tower -- 5955
	end -- 5955
	local t = ____temp_155 -- 5955
	return t == nil and 0 or t.doorX -- 5956
end -- 5954
function Play.prototype.scavLabel(self) -- 5960
	if self.scavState == "chase" then -- 5960
		return "追" -- 5962
	end -- 5962
	if self.scavState == "turn" then -- 5962
		return "转头" -- 5965
	end -- 5965
	if self.scavState == "walk" then -- 5965
		return "赶来" -- 5968
	end -- 5968
	if self.scavState == "stall" then -- 5968
		return "停住" -- 5971
	end -- 5971
	if self.scavState == "back" then -- 5971
		return "回位" -- 5974
	end -- 5974
	return "巡逻" -- 5976
end -- 5960
function Play.prototype.hintText(self) -- 5980
	if self.paused then -- 5980
		return "Esc 继续 · R 重置" -- 5982
	end -- 5982
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5982
		if self:threatened() then -- 5982
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5988
		end -- 5988
		if self.coverHug then -- 5988
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5991
		end -- 5991
		if self.coverNear then -- 5991
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5994
		end -- 5994
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5996
	end -- 5996
	if self.flash ~= "" then -- 5996
		return self.flash -- 5999
	end -- 5999
	if self.room.key == "prologue" then -- 5999
		if self.phase == "prologue-wake" then -- 5999
			return "父亲在门外唤 · 小满睁眼" -- 6003
		end -- 6003
		if self.phase == "prologue-shadow" then -- 6003
			return "墙上两道人影 · 碗滚到脚边" -- 6006
		end -- 6006
		if self.phase == "prologue-escape" then -- 6006
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6009
		end -- 6009
		if self.phase == "prologue-hide" then -- 6009
			return "柜门合上 · 屏住呼吸" -- 6012
		end -- 6012
		if self.phase == "prologue-wait" then -- 6012
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6015
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6016
		end -- 6016
		if self.phase == "prologue-give" then -- 6016
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6019
		end -- 6019
		return "她跟着你了 · 两人一起走到门口 680" -- 6021
	end -- 6021
	if self.room.key == "street" then -- 6021
		if self:aliveEnemies() > 0 then -- 6021
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6025
		end -- 6025
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6027
	end -- 6027
	if self.room.key == "gate" then -- 6027
		local ____temp_156 -- 6030
		if self.room.story == nil then -- 6030
			____temp_156 = nil -- 6030
		else -- 6030
			____temp_156 = self.room.story.gate -- 6030
		end -- 6030
		local g = ____temp_156 -- 6030
		if g ~= nil then -- 6030
			if self.phase == "gate-idle" then -- 6030
				if self.gateNeedConfirm then -- 6030
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6034
				end -- 6034
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6036
			end -- 6036
			if self.phase == "gate-hold" then -- 6036
				if self.coveredFlash > 0 then -- 6036
					return "掩体挡下了这一枪 · 别露头" -- 6040
				end -- 6040
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6042
			end -- 6042
			if self.phase == "gate-send" then -- 6042
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6045
			end -- 6045
			if self.phase == "gate-farewell" then -- 6045
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6048
			end -- 6048
			if self.phase == "gate-count" then -- 6048
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6048
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6052
				end -- 6052
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6054
			end -- 6054
			return "她自己走 · 跟着出城门 1120" -- 6056
		end -- 6056
	end -- 6056
	if self.room.key == "forest" then -- 6056
		if self.dogState == "chase" then -- 6056
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6061
		end -- 6061
		if self.dogState == "ear" then -- 6061
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6064
		end -- 6064
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6066
	end -- 6066
	if self.room.key == "tower" then -- 6066
		if self.phase == "tower-wait" then -- 6066
			return "走到门前 445 点一次 E 敲两下" -- 6070
		end -- 6070
		if self.phase == "tower-knock" then -- 6070
			return "敲两下 · 等门开" -- 6073
		end -- 6073
		if self.phase == "tower-given" then -- 6073
			return "递交针套和纸条 · 看登记簿最后一行" -- 6076
		end -- 6076
		return "片尾 · 点 E 再玩一次，回到序章" -- 6078
	end -- 6078
	if self.room.key == "village" then -- 6078
		if self.bottleFly ~= nil then -- 6078
			return "等瓶子落地 · 触地才发声" -- 6082
		end -- 6082
		if self.hasBottle then -- 6082
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6085
		end -- 6085
		if self.passed then -- 6085
			return "右侧暗渠口 · 蹲下向后墙走" -- 6088
		end -- 6088
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6090
	end -- 6090
	if self.room.key == "outside" then -- 6090
		if self.focusCart then -- 6090
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6094
		end -- 6094
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6096
	end -- 6096
	if self.escort.state == "frozen" then -- 6096
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6096
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6100
		end -- 6100
		return "小满吓住了 · 走过去，靠近再点 E" -- 6102
	end -- 6102
	if self.escort.state == "calming" then -- 6102
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6105
	end -- 6105
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6107
end -- 5980
__TS__SetDescriptor( -- 5980
	Play.prototype, -- 5980
	"paused", -- 5980
	{ -- 5980
		get = function(self) -- 5980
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