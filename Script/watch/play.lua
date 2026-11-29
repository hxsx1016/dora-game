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
function makeActor(room, index) -- 6089
	local sp = room.spawns -- 6090
	if index < 0 or index >= #sp then -- 6090
		return { -- 6092
			x = 0, -- 6092
			y = 0, -- 6092
			depth = 0, -- 6092
			depthSpeed = 0, -- 6092
			vx = 0, -- 6092
			vy = 0, -- 6092
			w = CHILD_W, -- 6092
			h = CHILD_H, -- 6092
			onGround = true, -- 6092
			facing = 1, -- 6092
			crouch = false, -- 6092
			rollT = 0, -- 6092
			covered = false, -- 6092
			alive = false -- 6092
		} -- 6092
	end -- 6092
	local s = sp[index + 1] -- 6094
	local child = s.h < SOLDIER_H -- 6095
	local ground = room.depth -- 6096
	local depth = ground == nil and 0 or math.max( -- 6097
		ground.min, -- 6097
		math.min(ground.max, s.depth or 0) -- 6097
	) -- 6097
	return { -- 6098
		x = s.x, -- 6099
		y = s.y, -- 6099
		depth = depth, -- 6099
		depthSpeed = 0, -- 6099
		vx = 0, -- 6099
		vy = 0, -- 6099
		w = child and CHILD_W or SOLDIER_W, -- 6100
		h = child and CHILD_H or SOLDIER_H, -- 6101
		onGround = true, -- 6102
		facing = 1, -- 6102
		crouch = false, -- 6102
		rollT = 0, -- 6102
		covered = false, -- 6102
		alive = true -- 6102
	} -- 6102
end -- 6102
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6107
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6108
end -- 6107
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6115
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6116
end -- 6115
function rayInterval(origin, direction, min, max) -- 6123
	if direction == 0 then -- 6123
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6125
	end -- 6125
	local a = (min - origin) / direction -- 6127
	local b = (max - origin) / direction -- 6128
	return { -- 6129
		min = math.min(a, b), -- 6129
		max = math.max(a, b) -- 6129
	} -- 6129
end -- 6129
function hitBox(ray, box) -- 6133
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6134
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6135
	local enter = math.max(0, x.min, y.min) -- 6136
	local leave = math.min(99999, x.max, y.max) -- 6137
	if box.depth ~= nil then -- 6137
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6139
		enter = math.max(enter, depth.min) -- 6140
		leave = math.min(leave, depth.max) -- 6141
	end -- 6141
	return leave >= enter and enter or -1 -- 6143
end -- 6143
____exports.STEP = STEP -- 35
____exports.GRAVITY = 1000 -- 36
____exports.GATE_COUNT_END = 1440 -- 37
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 39
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线。
____exports.GATE_ROUTE_PERCENT = 80 -- 41
____exports.TOWER_CONFIRM_TICKS = 480 -- 42
local TOWER_REGISTER_TICKS = 180 -- 43
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 45
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 47
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 51
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 53
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 55
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 57
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 59
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 61
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 63
function ____exports.gateCountAtTick(tick) -- 65
	if tick >= ____exports.GATE_COUNT_END then -- 65
		return 20 -- 66
	end -- 66
	if tick >= 1260 then -- 66
		return 19 -- 67
	end -- 67
	if tick >= 1080 then -- 67
		return 18 -- 68
	end -- 68
	if tick >= 480 then -- 68
		return 11 + math.floor((tick - 480) * 7 / 600) -- 69
	end -- 69
	return 1 + math.floor(math.max(0, tick) / 48) -- 70
end -- 65
____exports.BOTTLE_FLY_TIME = 0.62 -- 80
CHILD_W = 28 -- 155
CHILD_H = 56 -- 156
local CHILD_CROUCH_H = 34 -- 157
local CHILD_SPEED = 160 -- 158
local CHILD_SLOW = 80 -- 159
local CHILD_JUMP = 320 -- 160
SOLDIER_W = 30 -- 163
SOLDIER_H = 88 -- 164
local SOLDIER_SPEED = 264 -- 165
local ROLL_TIME = 0.35 -- 166
local ROLL_SPEED = 280 -- 167
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 169
local LEDGE_RISE = 60 -- 170
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 173
____exports.LOGIC_H = 180 -- 174
____exports.UNITS_PER_PX = 2 -- 175
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 177
local CAM_FOLLOW = 9 -- 178
local CAM_LOOK_UP = 46 -- 179
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 182
--- 握把触发半径。
____exports.CART_REACH = 70 -- 184
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local WARN_TICKS = 36 -- 187
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 189
local CONSUMABLE_CAP = 1 -- 190
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 192
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 194
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 196
local FIRE_COOLDOWN = 150 -- 197
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 199
local ENEMY_RANGE = 760 -- 200
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 202
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 204
local DEPTH_SPEED_RATIO = 0.55 -- 205
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 206
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 294
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 295
	if zoom < 1 then -- 295
		zoom = 1 -- 297
	end -- 297
	return { -- 299
		zoom = zoom, -- 300
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 301
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 302
	} -- 302
end -- 294
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 325
	if key == "prologue" then -- 325
		return "prologue-wait" -- 329
	end -- 329
	if key == "street" then -- 329
		return "street-run" -- 332
	end -- 332
	if key == "gate" then -- 332
		return "gate-idle" -- 335
	end -- 335
	if key == "gatepath" then -- 335
		return "gatepath-start" -- 338
	end -- 338
	if key == "forest" then -- 338
		return "forest-run" -- 341
	end -- 341
	if key == "tower" then -- 341
		return "tower-wait" -- 344
	end -- 344
	if key == "museum" then -- 344
		return "museum-cabinet" -- 347
	end -- 347
	return "run" -- 349
end -- 325
____exports.Play = __TS__Class() -- 352
local Play = ____exports.Play -- 352
Play.name = "Play" -- 352
function Play.prototype.____constructor(self, room, resume, run) -- 679
	self.enemies = {} -- 357
	self.boxes = {} -- 358
	self.floors = {} -- 359
	self.checkpoint = -1 -- 361
	self.flash = "" -- 363
	self.flashT = 0 -- 364
	self.traceT = 0 -- 367
	self.focusCart = false -- 369
	self.knocks = 0 -- 371
	self.knockT = 0 -- 372
	self.cartAxle = 0 -- 376
	self.cartDocked = false -- 378
	self.gripping = false -- 380
	self.gateOpen = false -- 382
	self.calmConsumed = false -- 384
	self.craftT = 0 -- 386
	self.nextDangerId = 1 -- 388
	self.wantRoom = "" -- 390
	self.carryCartAxle = -1 -- 392
	self.carryCartDocked = false -- 393
	self.checkpointCartAxle = -1 -- 395
	self.hasBottle = false -- 399
	self.bottleLandX = -1 -- 403
	self.bottleLandDepth = 0 -- 404
	self.bottleLandSurface = "brick" -- 405
	self.bottleTargetX = -1 -- 406
	self.bottleTargetY = 0 -- 407
	self.bottleLandT = 0 -- 408
	self.aimHold = 0 -- 410
	self.bottleAimCancelLatch = false -- 412
	self.redCartMemoryT = 0 -- 414
	self.footHintT = 0 -- 416
	self.ditchHinted = false -- 418
	self.forestPath = "" -- 420
	self.waterSeen = false -- 422
	self.scavStallBonus = 0 -- 424
	self.intentGateReunionHold = false -- 426
	self.pendingMuseumIntentTarget = "" -- 428
	self.scavX = 0 -- 430
	self.scavDir = 1 -- 431
	self.scavState = "patrol" -- 432
	self.scavT = 0 -- 433
	self.scavTargetX = 0 -- 434
	self.passed = false -- 436
	self.childMode = false -- 440
	self.phase = "" -- 442
	self.phaseTick = 0 -- 444
	self.gateTick = 0 -- 446
	self.countTick = 0 -- 448
	self.countArmed = false -- 450
	self.countPrevMove = 0 -- 452
	self.caughtT = 0 -- 454
	self.hp = 3 -- 456
	self.maxHp = 3 -- 457
	self.invulnT = 0 -- 463
	self.partnerStuck = 0 -- 465
	self.partnerLaneIdx = 0 -- 467
	self.partnerLaneHold = 0 -- 468
	self.coveredFlash = 0 -- 470
	self.coverHug = false -- 472
	self.coverNear = false -- 474
	self.coverEntity = "" -- 476
	self.coverBlocking = false -- 478
	self.gateNeedConfirm = false -- 480
	self.gateRestartArmed = true -- 482
	self.bottleAimX = -1 -- 484
	self.bottleAimY = 0 -- 485
	self.bottleAimDepth = 0 -- 486
	self.bottleSurfaceY = -1 -- 490
	self.bottleLandY = 0 -- 492
	self.events = {} -- 494
	self.eventSeq = 0 -- 496
	self.dogX = 0 -- 498
	self.dogDir = 1 -- 499
	self.dogState = "patrol" -- 500
	self.dogT = 0 -- 501
	self.dogTargetX = 0 -- 502
	self.scavSee = 0 -- 504
	self.scavChase = false -- 505
	self.gateSpawned = 0 -- 507
	self.gateFailCount = 0 -- 509
	self.isCampaign = false -- 513
	self.archiveDirty = false -- 521
	self.sessionDirty = false -- 523
	self.restartStory = false -- 525
	self.wellOpen = false -- 527
	self.wellX = 430 -- 529
	self.wellTaken = false -- 531
	self.museumReturn = false -- 533
	self.endingLines = {"", ""} -- 535
	self.towerDoorOpen = false -- 537
	self.towerHanded = false -- 538
	self.deskHold = 0 -- 539
	self.towerEndMustRelease = false -- 541
	self.equippedWeapon = "standard_gun" -- 554
	self.craftBench = { -- 556
		active = false, -- 557
		firstCraftDone = false, -- 558
		justCraftedTimer = 0, -- 559
		inventory = {}, -- 560
		recipes = {}, -- 561
		equippedWeapon = "standard_gun" -- 562
	} -- 562
	self.handledCraftRequests = {} -- 565
	self.benchReach = 48 -- 567
	self.pickups = {} -- 571
	self.reloadT = 0 -- 573
	self.objectiveDone = false -- 577
	self.hint = "" -- 579
	self.roomStartTick = 0 -- 581
	self.cartHitT = 0 -- 583
	self.cartExposed = false -- 584
	self.storyRoute = "" -- 588
	self.storySettled = false -- 590
	self.hpAtGate = -1 -- 592
	self.maxHpAtGate = -1 -- 593
	self.handTicks = 0 -- 595
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 597
	self.handArmed = false -- 599
	self.handDone = false -- 601
	self.lineSaid = false -- 602
	self.tied = false -- 604
	self.pathDone = false -- 606
	self.carryOn = false -- 608
	self.escortDone = false -- 610
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 614
	self.escapeRemaining = 0 -- 616
	self.escapeRetryCount = 0 -- 618
	self.introTick = 0 -- 620
	self.reloadOpen = false -- 624
	self.reloadAnswerTicks = 0 -- 626
	self.reloadWorldTicks = 0 -- 628
	self.reloadPath = {RELOAD_START} -- 630
	self.reloadPendingEffect = "" -- 632
	self.reloadTryCount = 0 -- 634
	self.talentModalActive = false -- 637
	self.useEscortDeathSummary = false -- 638
	self.escortFailed = false -- 639
	self.escortFailedTicks = 0 -- 640
	self.escortSummary = nil -- 641
	self.fieldWedgeSeq = 0 -- 649
	self.coyoteT = 0 -- 652
	self.jumpBufT = 0 -- 653
	self.bufferedJumpReleased = false -- 654
	self.playerJumped = false -- 655
	self.jumpCutActive = false -- 656
	self.isPaused = false -- 658
	self.ticks = 0 -- 665
	self.view = {zoom = 1, ox = 0, oy = 0} -- 667
	self.ox = 0 -- 669
	self.aimX = 0 -- 671
	self.aimY = 0 -- 672
	self.viewW = 0 -- 674
	self.viewH = 0 -- 675
	self.ox = room.originX -- 681
	self.room = withOrigin(room) -- 682
	local wr = self.room -- 683
	self.run = run or createRun() -- 684
	self.inventory = self.run.inventory -- 685
	self.archive = self.run.archive -- 686
	local story = self.run.story -- 687
	local savedEq = story.equippedWeapon -- 688
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 688
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 690
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 690
		self.equippedWeapon = savedEq -- 692
	else -- 692
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 694
	end -- 694
	self.isCampaign = wr.campaign ~= nil -- 696
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 697
	self:buildWorld() -- 698
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 701
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 703
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 704
	local soloRoom = wr.key == "museum" -- 706
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 707
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 708
	self.player = makeActor(wr, playerIdx) -- 709
	self.partner = makeActor(wr, partnerIdx) -- 710
	self.phase = phaseOf(wr.key) -- 711
	if soloRoom then -- 711
		local mp = self.archive.museumPhase -- 714
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 715
	end -- 715
	if wr.story ~= nil then -- 715
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 721
	end -- 721
	self.cam.x = self.player.x -- 723
	self.cam.y = self.player.y + CAM_LOOK_UP -- 724
	self.cartAxle = wr.cart.startX -- 725
	self.escort = __TS__New( -- 726
		Escort, -- 726
		safeAnchorX(wr.marks) -- 726
	) -- 726
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 727
	if self.isCampaign then -- 727
		self:setupCampaign() -- 729
	else -- 729
		self:buildEnemies() -- 731
	end -- 731
	if resume ~= nil and resume.checkpoint > 0 then -- 731
		self.checkpoint = resume.checkpoint -- 735
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 735
			self.cartAxle = self.room.cart.endX -- 737
			self.cartDocked = true -- 738
			self.player.x = self.ox + 380 -- 741
			self.player.y = 0 -- 742
			self.player.vy = 0 -- 743
			self.player.onGround = true -- 744
			self.cam.x = self.player.x -- 745
			self.cam.y = self.player.y + CAM_LOOK_UP -- 746
		end -- 746
	end -- 746
	self:restoreStory() -- 749
end -- 679
function Play.prototype.towerEndReady(self) -- 544
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 545
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 546
end -- 544
function Play.prototype.recipeViews(self) -- 762
	local out = {} -- 763
	local i = 0 -- 764
	do -- 764
		i = 0 -- 765
		while i < #CRAFT_RECIPES do -- 765
			local r = CRAFT_RECIPES[i + 1] -- 766
			local cost = {} -- 767
			if r.cost.wood ~= nil then -- 767
				cost.wood = r.cost.wood -- 769
			end -- 769
			if r.cost.bell ~= nil then -- 769
				cost.bell = r.cost.bell -- 772
			end -- 772
			out[#out + 1] = { -- 774
				id = r.id, -- 775
				name = r.name, -- 776
				desc = r.desc, -- 777
				enhancedEffect = r.enhancedEffect, -- 778
				cost = cost, -- 779
				crafted = self.run.story.craftedWeapon == r.id -- 780
			} -- 780
			i = i + 1 -- 765
		end -- 765
	end -- 765
	if self.archive.artifactOwned then -- 765
		out[#out + 1] = { -- 785
			id = ARTIFACT_WEAPON_ID, -- 786
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 787
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 788
			enhancedEffect = "light", -- 789
			cost = {}, -- 790
			crafted = true -- 791
		} -- 791
	end -- 791
	return out -- 794
end -- 762
function Play.prototype.syncCraftBench(self) -- 798
	local view = self.craftBench -- 799
	local inv = self.run.inventory -- 800
	view.inventory = { -- 801
		wood = inv.wood, -- 801
		bell = inv.bell, -- 801
		scrap = inv.scrap, -- 801
		wedge = inv.wedge, -- 801
		ammo = inv.ammo -- 801
	} -- 801
	view.recipes = self:recipeViews() -- 802
	view.equippedWeapon = self.equippedWeapon -- 803
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 804
	if view.justCraftedTimer > 0 then -- 804
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 806
	end -- 806
end -- 798
function Play.prototype.openCraftBench(self) -- 811
	if self.room.key ~= "escort3" or self.craftBench.active then -- 811
		return -- 813
	end -- 813
	self.jumpBufT = 0 -- 815
	self.craftBench.active = true -- 816
	self.carryOn = false -- 817
	self.run.story.carry = false -- 818
	self.player.vx = 0 -- 819
	self.player.vy = 0 -- 820
	self.craftBench.justCraftedTimer = 0 -- 821
	self:syncCraftBench() -- 822
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 823
	self:log("开工台") -- 824
	self:emit( -- 825
		"benchOpen", -- 825
		{ -- 825
			recipes = __TS__ArrayMap( -- 826
				self.craftBench.recipes, -- 826
				function(____, r) return r.id end -- 826
			), -- 826
			inventory = self.craftBench.inventory, -- 827
			carry = self.carryOn -- 828
		} -- 828
	) -- 828
end -- 811
function Play.prototype.closeCraftBench(self) -- 833
	if not self.craftBench.active then -- 833
		return -- 835
	end -- 835
	self.craftBench.active = false -- 837
	self.craftBench.justCraftedTimer = 0 -- 838
	self.carryOn = true -- 839
	self.run.story.carry = true -- 840
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 841
	self:log("离站背起") -- 842
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 843
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 843
		self:triggerDeferredEscort3Draft() -- 845
	end -- 845
end -- 833
function Play.prototype.triggerDeferredEscort3Draft(self) -- 850
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 850
		return false -- 852
	end -- 852
	if self.run.story.talents == nil then -- 852
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 855
	end -- 855
	local st = self.run.story.talents -- 857
	if not st.deferred and st.room == "escort3" then -- 857
		return false -- 859
	end -- 859
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 861
	if self.useEscortDeathSummary and #st.offers > 0 then -- 861
		self.jumpBufT = 0 -- 863
		self.talentModalActive = true -- 864
	end -- 864
	self.sessionDirty = true -- 866
	return #st.offers > 0 -- 867
end -- 850
function Play.prototype.openTalentDraft(self) -- 871
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 871
		self.jumpBufT = 0 -- 873
		self.talentModalActive = true -- 874
	end -- 874
end -- 871
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 882
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 882
		return false -- 884
	end -- 884
	local recipe = findRecipe(recipeId) -- 886
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 886
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 888
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 889
		return false -- 890
	end -- 890
	local missing = missingMaterials(self.run.inventory, recipe) -- 892
	if #missing > 0 then -- 892
		self:flashSet( -- 894
			"缺料 · " .. table.concat(missing, " / "), -- 894
			1.6 -- 894
		) -- 894
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 895
		return false -- 896
	end -- 896
	payMaterials(self.run.inventory, recipe) -- 898
	self.handledCraftRequests[requestId] = true -- 899
	self.run.story.craftedWeapon = recipe.id -- 900
	self.run.story.equippedWeapon = recipe.id -- 901
	self.equippedWeapon = recipe.id -- 902
	self.sessionDirty = true -- 903
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 904
	self.craftBench.firstCraftDone = true -- 905
	self:syncCraftBench() -- 906
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 907
	self:log("改制 " .. recipe.id) -- 908
	self:emit("benchCraft", { -- 909
		recipeId = recipe.id, -- 910
		weapon = recipe.id, -- 911
		effect = recipe.enhancedEffect, -- 912
		wood = self.run.inventory.wood, -- 913
		bell = self.run.inventory.bell -- 914
	}) -- 914
	return true -- 916
end -- 882
function Play.prototype.equipWeapon(self, weaponId) -- 920
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 921
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 921
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 923
		return false -- 924
	end -- 924
	self.equippedWeapon = weaponId -- 926
	self.run.story.equippedWeapon = weaponId -- 927
	self.sessionDirty = true -- 928
	self:syncCraftBench() -- 929
	self:flashSet( -- 930
		"已装备 " .. weaponNameOf(weaponId), -- 930
		1 -- 930
	) -- 930
	self:emit("benchEquip", {weapon = weaponId}) -- 931
	return true -- 932
end -- 920
function Play.prototype.toggleArtifactWeapon(self) -- 936
	if not self.archive.artifactOwned or self.childMode then -- 936
		return false -- 938
	end -- 938
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 938
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 941
		return self:equipWeapon(fallback) -- 942
	end -- 942
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 944
end -- 936
function Play.prototype.exportSession(self) -- 948
	self:syncStory() -- 949
	local story = self.run.story -- 950
	local inv = self.run.inventory -- 951
	local taken = {} -- 952
	for k in pairs(self.run.taken) do -- 953
		if self.run.taken[k] == true then -- 953
			taken[#taken + 1] = k -- 955
		end -- 955
	end -- 955
	local segments = {} -- 958
	for k in pairs(story.segments) do -- 959
		if story.segments[k] == true then -- 959
			segments[#segments + 1] = k -- 961
		end -- 961
	end -- 961
	local props = {} -- 964
	for k in pairs(self.run.props) do -- 965
		local st = self.run.props[k] -- 966
		if st ~= nil then -- 966
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 968
		end -- 968
	end -- 968
	local talentRanks = {} -- 977
	if story.talents ~= nil then -- 977
		local ti = 0 -- 979
		do -- 979
			ti = 0 -- 980
			while ti < #ALL_TALENTS do -- 980
				local tid = ALL_TALENTS[ti + 1] -- 981
				local rk = story.talents.ranks[tid] or 0 -- 982
				if rk > 0 then -- 982
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 984
				end -- 984
				ti = ti + 1 -- 980
			end -- 980
		end -- 980
	end -- 980
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 990
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 991
	local ____self_run_seed_6 = self.run.seed -- 992
	local ____story_route_7 = story.route -- 993
	local ____story_hp_8 = story.hp -- 994
	local ____story_maxHp_9 = story.maxHp -- 995
	local ____story_hpAtGate_10 = story.hpAtGate -- 996
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 997
	local ____story_settled_12 = story.settled -- 998
	local ____self_phase_13 = self.phase -- 999
	local ____story_countTick_14 = story.countTick -- 1000
	local ____story_phaseTick_15 = story.phaseTick -- 1001
	local ____story_handTicks_16 = story.handTicks -- 1002
	local ____story_handDone_17 = story.handDone -- 1003
	local ____story_lineSaid_18 = story.lineSaid -- 1004
	local ____story_tied_19 = story.tied -- 1005
	local ____story_carry_20 = story.carry -- 1006
	local ____story_escortDone_21 = story.escortDone -- 1007
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1008
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1009
	local ____inv_wood_24 = inv.wood -- 1010
	local ____inv_bell_25 = inv.bell -- 1011
	local ____inv_scrap_26 = inv.scrap -- 1012
	local ____inv_wedge_27 = inv.wedge -- 1013
	local ____inv_ammo_28 = inv.ammo -- 1014
	local ____inv_shield_29 = inv.shield -- 1015
	local ____inv_pass_30 = inv.pass -- 1016
	local ____inv_quickbelt_31 = inv.quickbelt -- 1017
	local ____taken_32 = taken -- 1018
	local ____segments_33 = segments -- 1019
	local ____self_cartAxle_34 = self.cartAxle -- 1020
	local ____self_cartDocked_35 = self.cartDocked -- 1021
	local ____self_run_route_36 = self.run.route -- 1022
	local ____self_run_joined_37 = self.run.joined -- 1023
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1024
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1025
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1026
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1027
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1028
	local ____talentRanks_43 = talentRanks -- 1029
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1030
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1031
	local ____temp_0 -- 1032
	if story.talents ~= nil then -- 1032
		____temp_0 = story.talents.deferred -- 1032
	else -- 1032
		____temp_0 = false -- 1032
	end -- 1032
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1033
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1034
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1035
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1036
	local ____props_50 = props -- 1037
	local ____table_escortFailed_1 -- 1038
	if self.escortFailed then -- 1038
		____table_escortFailed_1 = nil -- 1038
	else -- 1038
		____table_escortFailed_1 = self.player.x -- 1038
	end -- 1038
	local ____table_escortFailed_2 -- 1039
	if self.escortFailed then -- 1039
		____table_escortFailed_2 = nil -- 1039
	else -- 1039
		____table_escortFailed_2 = self.player.y -- 1039
	end -- 1039
	local ____table_escortFailed_3 -- 1040
	if self.escortFailed then -- 1040
		____table_escortFailed_3 = nil -- 1040
	else -- 1040
		____table_escortFailed_3 = self.player.depth -- 1040
	end -- 1040
	return { -- 988
		roomKey = ____temp_4, -- 990
		checkpoint = ____temp_5, -- 991
		seed = ____self_run_seed_6, -- 992
		route = ____story_route_7, -- 993
		hp = ____story_hp_8, -- 994
		maxHp = ____story_maxHp_9, -- 995
		hpAtGate = ____story_hpAtGate_10, -- 996
		maxHpAtGate = ____story_maxHpAtGate_11, -- 997
		settled = ____story_settled_12, -- 998
		phase = ____self_phase_13, -- 999
		countTick = ____story_countTick_14, -- 1000
		phaseTick = ____story_phaseTick_15, -- 1001
		handTicks = ____story_handTicks_16, -- 1002
		handDone = ____story_handDone_17, -- 1003
		lineSaid = ____story_lineSaid_18, -- 1004
		tied = ____story_tied_19, -- 1005
		carry = ____story_carry_20, -- 1006
		escortDone = ____story_escortDone_21, -- 1007
		craftedWeapon = ____story_craftedWeapon_22, -- 1008
		equippedWeapon = ____self_equippedWeapon_23, -- 1009
		wood = ____inv_wood_24, -- 1010
		bell = ____inv_bell_25, -- 1011
		scrap = ____inv_scrap_26, -- 1012
		wedge = ____inv_wedge_27, -- 1013
		ammo = ____inv_ammo_28, -- 1014
		shield = ____inv_shield_29, -- 1015
		pass = ____inv_pass_30, -- 1016
		quickbelt = ____inv_quickbelt_31, -- 1017
		taken = ____taken_32, -- 1018
		segments = ____segments_33, -- 1019
		cartAxle = ____self_cartAxle_34, -- 1020
		cartDocked = ____self_cartDocked_35, -- 1021
		campaignRoute = ____self_run_route_36, -- 1022
		joined = ____self_run_joined_37, -- 1023
		c1Latch = ____self_run_c1Latch_38, -- 1024
		c2Latch = ____self_run_c2Latch_39, -- 1025
		talentSeed = ____temp_40, -- 1026
		talentRoom = ____temp_41, -- 1027
		talentOffers = ____temp_42, -- 1028
		talentRanks = ____talentRanks_43, -- 1029
		escortAttempt = ____temp_44, -- 1030
		escortVariant = ____temp_45, -- 1031
		talentDeferred = ____temp_0, -- 1032
		talentVitality = ____temp_46, -- 1033
		talentReload = ____temp_47, -- 1034
		talentGuard = ____temp_48, -- 1035
		talentCraft = ____temp_49, -- 1036
		props = ____props_50, -- 1037
		playerX = ____table_escortFailed_1, -- 1038
		playerY = ____table_escortFailed_2, -- 1039
		playerDepth = ____table_escortFailed_3, -- 1040
		gateTick = self.gateTick, -- 1041
		hasBottle = self.hasBottle, -- 1042
		villagePassed = self.passed -- 1043
	} -- 1043
end -- 948
function Play.prototype.submitFeIntent(self, intent) -- 1051
	local kind = intent == nil and "" or intent.kind -- 1052
	if kind == "gateReunionHold" then -- 1052
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1052
			return false -- 1055
		end -- 1055
		local holding = intent.holding == true -- 1057
		self.intentGateReunionHold = holding -- 1058
		if not holding and self.phase == "gate-wait" then -- 1058
			if self.handTicks > 0 then -- 1058
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1061
			end -- 1061
			self.handTicks = 0 -- 1063
			self.handArmed = true -- 1064
		end -- 1064
		return true -- 1066
	end -- 1066
	if kind == "reloadOpen" then -- 1066
		local camp = self.room.campaign -- 1069
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1069
			return false -- 1071
		end -- 1071
		self:beginReload() -- 1073
		return self.reloadOpen -- 1074
	end -- 1074
	if kind == "reloadPathPreview" then -- 1074
		local path = intent.path -- 1077
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1078
	end -- 1078
	if kind == "reloadTapNode" then -- 1078
		local node = intent.node -- 1081
		if type(node) == "number" then -- 1081
			self:reloadTapNode(node) -- 1083
			return true -- 1084
		end -- 1084
		return false -- 1086
	end -- 1086
	if kind == "reloadPathCommit" then -- 1086
		local path = intent.path -- 1089
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1089
			local list = path -- 1091
			local i = 0 -- 1092
			do -- 1092
				i = 0 -- 1093
				while i < #list do -- 1093
					do -- 1093
						if i == 0 and list[i + 1] == RELOAD_START then -- 1093
							goto __continue85 -- 1095
						end -- 1095
						self:reloadTapNode(list[i + 1]) -- 1097
					end -- 1097
					::__continue85:: -- 1097
					i = i + 1 -- 1093
				end -- 1093
			end -- 1093
			return true -- 1099
		end -- 1099
		return false -- 1101
	end -- 1101
	if kind == "reloadCancel" then -- 1101
		self:closeReloadPuzzle() -- 1104
		return true -- 1105
	end -- 1105
	if kind == "craftSubmit" then -- 1105
		local recipeId = intent.recipeId -- 1108
		local requestId = intent.requestId -- 1109
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1109
			return self:craftAtBench(recipeId, requestId) -- 1111
		end -- 1111
		return false -- 1113
	end -- 1113
	if kind == "craftEquip" then -- 1113
		local weaponId = intent.weaponId -- 1116
		if type(weaponId) == "string" then -- 1116
			return self:equipWeapon(weaponId) -- 1118
		end -- 1118
		return false -- 1120
	end -- 1120
	if kind == "craftClose" then -- 1120
		self:closeCraftBench() -- 1123
		return true -- 1124
	end -- 1124
	if kind == "chooseTalent" then -- 1124
		local slot = intent.slot -- 1127
		if type(slot) == "number" then -- 1127
			return self:chooseTalent(slot) -- 1129
		end -- 1129
		return false -- 1131
	end -- 1131
	if kind == "wellPick" then -- 1131
		return self:pickWell() -- 1134
	end -- 1134
	if kind == "museumInteract" then -- 1134
		local target = type(intent.target) == "string" and intent.target or "" -- 1137
		if target == "well_pickup" or target == "well" then -- 1137
			return self:pickWell() -- 1139
		end -- 1139
		if self.room.key ~= "museum" then -- 1139
			return false -- 1142
		end -- 1142
		return self:triggerMuseumIntent(target) -- 1144
	end -- 1144
	return false -- 1146
end -- 1051
function Play.prototype.triggerMuseumIntent(self, target) -- 1150
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1151
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1154
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1155
	if self.phase == "museum-cabinet" then -- 1155
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1155
			self.pendingMuseumIntentTarget = "cabinet" -- 1158
			return true -- 1159
		end -- 1159
	end -- 1159
	if self.phase == "museum-hall" then -- 1159
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1159
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1164
			return true -- 1165
		end -- 1165
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1165
			self.pendingMuseumIntentTarget = "hall" -- 1168
			return true -- 1169
		end -- 1169
	end -- 1169
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1169
		self.pendingMuseumIntentTarget = "lamp" -- 1175
		return true -- 1176
	end -- 1176
	if self.phase == "museum-return" then -- 1176
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1176
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1181
			return true -- 1182
		end -- 1182
	end -- 1182
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1182
		self.pendingMuseumIntentTarget = "done" -- 1186
		return true -- 1187
	end -- 1187
	return false -- 1189
end -- 1150
function Play.prototype.captureCheckpoint(self, id) -- 1193
	local inv = self.run.inventory -- 1194
	self.checkpointSnap = { -- 1195
		id = id, -- 1196
		wood = inv.wood, -- 1197
		bell = inv.bell, -- 1198
		scrap = inv.scrap, -- 1199
		wedge = inv.wedge, -- 1200
		ammo = inv.ammo, -- 1201
		shield = inv.shield, -- 1202
		pass = inv.pass, -- 1203
		quickbelt = inv.quickbelt, -- 1204
		crafted = self.run.story.craftedWeapon, -- 1205
		equipped = self.equippedWeapon, -- 1206
		carry = self.carryOn -- 1207
	} -- 1207
	self.run.story.cp = self.checkpointSnap -- 1209
end -- 1193
function Play.prototype.applyCheckpointSnap(self, id) -- 1213
	local snap = self.run.story.cp -- 1214
	if snap == nil or snap.id ~= id then -- 1214
		return false -- 1216
	end -- 1216
	self.checkpointSnap = snap -- 1218
	local inv = self.run.inventory -- 1219
	inv.wood = snap.wood -- 1220
	inv.bell = snap.bell -- 1221
	inv.scrap = snap.scrap -- 1222
	inv.wedge = snap.wedge -- 1223
	inv.ammo = snap.ammo -- 1224
	inv.shield = snap.shield -- 1225
	inv.pass = snap.pass -- 1226
	inv.quickbelt = snap.quickbelt -- 1227
	self.run.story.craftedWeapon = snap.crafted -- 1228
	self.equippedWeapon = snap.equipped -- 1229
	self.run.story.equippedWeapon = snap.equipped -- 1230
	self.carryOn = snap.carry -- 1231
	self.run.story.carry = snap.carry -- 1232
	self.craftBench.active = false -- 1233
	self:syncCraftBench() -- 1234
	return true -- 1235
end -- 1213
function Play.prototype.restoreStory(self) -- 1238
	local story = self.run.story -- 1239
	if story == nil then -- 1239
		return -- 1241
	end -- 1241
	if story.maxHp > 0 then -- 1241
		self.maxHp = story.maxHp -- 1244
		self.hp = math.max( -- 1245
			1, -- 1245
			math.min(story.hp, story.maxHp) -- 1245
		) -- 1245
	end -- 1245
	self.storyRoute = story.route -- 1247
	self.storySettled = story.settled -- 1248
	self.hpAtGate = story.hpAtGate -- 1249
	self.maxHpAtGate = story.maxHpAtGate -- 1250
	self.handDone = story.handDone -- 1251
	self.lineSaid = story.lineSaid -- 1252
	self.tied = story.handDone -- 1253
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1254
	self.museumReturn = story.museumReturn -- 1255
	story.museumReturn = false -- 1256
	self.escortDone = story.escortDone -- 1257
	self:syncCraftBench() -- 1258
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1258
		self.cartAxle = self.room.cart.endX -- 1260
		self.cartDocked = true -- 1261
	end -- 1261
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1263
	self.waterSeen = story.segments.water_lantern == true -- 1265
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1265
		self:applyCheckpointSnap(self.checkpoint) -- 1268
	end -- 1268
	if self.room.key == "tower" and story.route == "soldier" then -- 1268
		self.carryOn = false -- 1272
		self.run.story.carry = false -- 1273
		self.player.w = SOLDIER_W -- 1274
		self.player.h = SOLDIER_H -- 1275
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1276
		self.partner = { -- 1277
			x = math.max(self.ox + 408, self.player.x - 24), -- 1278
			y = 0, -- 1279
			depth = 0, -- 1280
			depthSpeed = 0, -- 1281
			vx = 0, -- 1282
			vy = 0, -- 1283
			w = CHILD_W, -- 1284
			h = CHILD_H, -- 1285
			onGround = true, -- 1286
			facing = 1, -- 1287
			crouch = false, -- 1288
			rollT = 0, -- 1289
			covered = false, -- 1290
			alive = true -- 1291
		} -- 1291
	end -- 1291
	if self.room.key == "tower" then -- 1291
		if story.segments.tower_door == true then -- 1291
			self:openTowerDoor() -- 1297
		end -- 1297
		self.towerHanded = story.segments.tower_handover == true -- 1299
		self.deskHold = 0 -- 1300
		if story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1300
			self.phase = story.phase -- 1302
			self.phaseTick = 0 -- 1303
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1303
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1305
				self.player.y = 0 -- 1306
				if story.route == "soldier" and self.partner.alive then -- 1306
					self.partner.x = self.player.x - 28 -- 1308
					self.partner.y = 0 -- 1309
					self.partner.facing = 1 -- 1310
				end -- 1310
			end -- 1310
		end -- 1310
	end -- 1310
	if self.room.key == "prologue" then -- 1310
		local ph = story.phase -- 1317
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1317
			self.phase = ph -- 1319
			self.phaseTick = story.phaseTick -- 1320
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1321
			self.player.y = 0 -- 1322
			self.player.depth = 0 -- 1323
			self.player.vx = 0 -- 1324
			self.partner.x = self.ox + 300 -- 1325
			self.partner.y = 0 -- 1326
			self.partner.depth = 0 -- 1327
			self.partner.vx = 0 -- 1328
			self.partner.alive = true -- 1329
			if ph == "prologue-follow" then -- 1329
				self.partner.crouch = false -- 1331
				self.partner.h = CHILD_H -- 1332
			else -- 1332
				self.partner.crouch = true -- 1334
				self.partner.h = CHILD_CROUCH_H -- 1335
			end -- 1335
			self.cam.x = self.player.x -- 1337
		end -- 1337
		return -- 1339
	end -- 1339
	if self.room.key ~= "gate" then -- 1339
		return -- 1342
	end -- 1342
	local ____temp_51 -- 1344
	if self.room.story == nil then -- 1344
		____temp_51 = nil -- 1344
	else -- 1344
		____temp_51 = self.room.story.gate -- 1344
	end -- 1344
	local g = ____temp_51 -- 1344
	if g == nil then -- 1344
		return -- 1346
	end -- 1346
	if story.phase == "gate-send" then -- 1346
		self.phase = "gate-send" -- 1350
		self.gateTick = g.holdTicks -- 1351
		self.gateSpawned = 4 -- 1352
		self.enemies = {} -- 1353
		self.player.x = self.ox + g.doorX - 40 -- 1354
		self.player.y = 0 -- 1355
		self.player.depth = 0 -- 1356
		self.player.vx = 0 -- 1357
		self.player.vy = 0 -- 1358
		self.player.onGround = true -- 1359
		self.partner.x = self.ox + g.waitX -- 1360
		self.partner.y = 0 -- 1361
		self.partner.depth = 0 -- 1362
		self.partner.alive = true -- 1363
		self.cam.x = self.player.x -- 1364
		self.handTicks = 0 -- 1365
		self.handArmed = false -- 1366
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1367
		return -- 1368
	end -- 1368
	if not story.settled then -- 1368
		return -- 1371
	end -- 1371
	self.gateTick = g.holdTicks -- 1374
	self.gateSpawned = 4 -- 1375
	self.enemies = {} -- 1376
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1376
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1378
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1379
		self:swapToChild(g.doorX + 30) -- 1380
		self.countPrevMove = 0 -- 1381
		self.countArmed = false -- 1382
		return -- 1383
	end -- 1383
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1383
		self.phase = story.phase -- 1386
		self.countTick = ____exports.GATE_COUNT_END -- 1387
		self.phaseTick = story.phaseTick -- 1388
		self:swapToChild(g.doorX + 30) -- 1389
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1390
			0, -- 1390
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1390
		) -- 1390
		self.handArmed = false -- 1391
	end -- 1391
end -- 1238
function Play.prototype.buildWorld(self) -- 1396
	local room = self.room -- 1397
	self.boxes = {} -- 1398
	self.floors = {} -- 1399
	local i = 0 -- 1400
	do -- 1400
		i = 0 -- 1401
		while i < #room.floors do -- 1401
			local f = room.floors[i + 1] -- 1402
			local ____self_floors_52 = self.floors -- 1402
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1403
			i = i + 1 -- 1401
		end -- 1401
	end -- 1401
	do -- 1401
		i = 0 -- 1405
		while i < #room.solids do -- 1405
			local s = room.solids[i + 1] -- 1406
			if not s.decorative then -- 1406
				local ____self_boxes_64 = self.boxes -- 1412
				local ____s_x_55 = s.x -- 1413
				local ____temp_56 = s.x + s.w -- 1413
				local ____s_y_57 = s.y -- 1413
				local ____temp_58 = s.y + s.h -- 1413
				local ____temp_53 -- 1414
				if room.depth == nil then -- 1414
					____temp_53 = nil -- 1414
				else -- 1414
					____temp_53 = s.depth -- 1414
				end -- 1414
				local ____temp_59 = s.passable == true -- 1415
				local ____s_label_60 = s.label -- 1415
				local ____s_id_61 = s.id -- 1416
				local ____temp_62 = s.soft == true -- 1416
				local ____temp_63 = s.hidden == true -- 1416
				local ____temp_54 -- 1417
				if s.breakable == nil then -- 1417
					____temp_54 = nil -- 1417
				else -- 1417
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1417
				end -- 1417
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1412
					x0 = ____s_x_55, -- 1413
					x1 = ____temp_56, -- 1413
					y0 = ____s_y_57, -- 1413
					y1 = ____temp_58, -- 1413
					depth = ____temp_53, -- 1414
					passable = ____temp_59, -- 1415
					label = ____s_label_60, -- 1415
					id = ____s_id_61, -- 1416
					soft = ____temp_62, -- 1416
					hidden = ____temp_63, -- 1416
					breakable = ____temp_54, -- 1417
					interact = s.interact -- 1418
				} -- 1418
			end -- 1418
			i = i + 1 -- 1405
		end -- 1405
	end -- 1405
	local arch = room.arch -- 1422
	if arch.h > 0 then -- 1422
		local bottom = arch.y + arch.h -- 1424
		local ____self_boxes_65 = self.boxes -- 1424
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1425
			x0 = arch.x0, -- 1425
			x1 = arch.x1, -- 1425
			y0 = bottom, -- 1425
			y1 = bottom + (arch.thickness or 1), -- 1425
			depth = room.depth, -- 1426
			label = arch.label -- 1426
		} -- 1426
	end -- 1426
	do -- 1426
		i = 0 -- 1428
		while i < #room.stairs do -- 1428
			local st = room.stairs[i + 1] -- 1429
			local n = st.steps + 1 -- 1430
			local stepW = (st.x1 - st.x0) / n -- 1431
			local k = 0 -- 1432
			do -- 1432
				k = 0 -- 1433
				while k < n do -- 1433
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1434
					local x0 = st.x0 + stepW * k -- 1435
					local ____self_boxes_69 = self.boxes -- 1438
					local ____temp_67 = x0 + stepW -- 1439
					local ____temp_68 = -8 -- 1439
					local ____temp_66 -- 1440
					if room.depth == nil then -- 1440
						____temp_66 = nil -- 1440
					else -- 1440
						____temp_66 = st.depth -- 1440
					end -- 1440
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1438
						x0 = x0, -- 1439
						x1 = ____temp_67, -- 1439
						y0 = ____temp_68, -- 1439
						y1 = y, -- 1439
						depth = ____temp_66, -- 1440
						passable = true, -- 1441
						crouchStep = st.crouchStep -- 1441
					} -- 1441
					k = k + 1 -- 1433
				end -- 1433
			end -- 1433
			i = i + 1 -- 1428
		end -- 1428
	end -- 1428
end -- 1396
function Play.prototype.setupCampaign(self) -- 1451
	local wr = self.room -- 1452
	local c = wr.campaign -- 1453
	if c == nil then -- 1453
		return -- 1455
	end -- 1455
	self.roomStartTick = self.run.ticks -- 1457
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1457
		self.run.joined = true -- 1461
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1461
		local ____self_run_74 = self.run -- 1464
		local ____temp_73 -- 1464
		if wr.key == "s2-drygoods" then -- 1464
			local ____temp_72 = self.run.route ~= "drygoods" -- 1465
			if not ____temp_72 then -- 1465
				local ____opt_70 = self.run.props.s2_board -- 1465
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1465
			end -- 1465
			____temp_73 = ____temp_72 -- 1465
		else -- 1465
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1466
		end -- 1466
		____self_run_74.joined = ____temp_73 -- 1464
	end -- 1464
	local x = wr.minX + 60 -- 1468
	local y = 0 -- 1469
	local depth = 0 -- 1470
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1470
		x = wr.minX + 210 -- 1472
		depth = -32 -- 1473
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1473
		x = wr.minX + 40 -- 1475
		y = 32 -- 1476
		depth = 32 -- 1477
	end -- 1477
	self.player = { -- 1479
		x = x, -- 1480
		y = y, -- 1480
		depth = depth, -- 1480
		depthSpeed = 0, -- 1480
		vx = 0, -- 1480
		vy = 0, -- 1480
		w = SOLDIER_W, -- 1481
		h = SOLDIER_H, -- 1481
		onGround = y <= 0, -- 1481
		facing = 1, -- 1481
		crouch = false, -- 1481
		rollT = 0, -- 1481
		covered = false, -- 1481
		alive = true -- 1481
	} -- 1481
	self.coyoteT = 0 -- 1483
	self.jumpBufT = 0 -- 1484
	self.playerJumped = false -- 1485
	self.jumpCutActive = false -- 1486
	self.partner = { -- 1487
		x = x + 60, -- 1488
		y = y, -- 1488
		depth = depth, -- 1488
		depthSpeed = 0, -- 1488
		vx = 0, -- 1488
		vy = 0, -- 1488
		w = CHILD_W, -- 1489
		h = CHILD_H, -- 1489
		onGround = y <= 0, -- 1489
		facing = 1, -- 1489
		crouch = false, -- 1489
		rollT = 0, -- 1489
		covered = false, -- 1489
		alive = true -- 1489
	} -- 1489
	self.cam.x = x -- 1491
	self.cam.y = y + CAM_LOOK_UP -- 1492
	self.phase = "run" -- 1493
	self.hp = self.maxHp -- 1494
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1494
		if self.run.story.talents == nil then -- 1494
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1497
		end -- 1497
		local st = self.run.story.talents -- 1499
		local variants = ESCORT_VARIANTS[wr.key] -- 1500
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1500
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1502
		else -- 1502
			st.variant = 0 -- 1504
		end -- 1504
		if wr.key == "escort3" then -- 1504
			if st.room ~= "escort3" then -- 1504
				st.room = "escort3" -- 1510
				st.deferred = true -- 1511
				st.offers = {} -- 1512
			end -- 1512
		else -- 1512
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1515
		end -- 1515
	end -- 1515
	self:buildEnemies() -- 1518
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1519
	local i = 0 -- 1520
	do -- 1520
		i = 0 -- 1521
		while i < #self.boxes do -- 1521
			do -- 1521
				local b = self.boxes[i + 1] -- 1522
				if b.id == nil then -- 1522
					goto __continue158 -- 1524
				end -- 1524
				local st = self.run.props[b.id] -- 1526
				if st ~= nil then -- 1526
					b.broken = st.broken -- 1528
					local ____temp_75 -- 1529
					if b.breakable == nil then -- 1529
						____temp_75 = nil -- 1529
					else -- 1529
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1529
					end -- 1529
					b.breakable = ____temp_75 -- 1529
					b.hidden = b.hidden == true and st.revealed ~= true -- 1530
					if b.hidden then -- 1530
						b.broken = true -- 1532
					end -- 1532
				elseif b.hidden == true then -- 1532
					b.broken = true -- 1536
				end -- 1536
			end -- 1536
			::__continue158:: -- 1536
			i = i + 1 -- 1521
		end -- 1521
	end -- 1521
	if wr.cart.bodyW > 0 then -- 1521
		self.cartAxle = wr.cart.startX -- 1540
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1540
			self.cartAxle = wr.cart.endX -- 1542
			self.cartDocked = true -- 1543
		end -- 1543
	end -- 1543
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1546
end -- 1451
function Play.prototype.log(self, line) -- 1549
	local ____self_run_log_76 = self.run.log -- 1549
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1550
	if #self.run.log > 120 then -- 1550
		table.remove(self.run.log, 1) -- 1552
	end -- 1552
end -- 1549
function Play.prototype.buildEnemies(self) -- 1556
	self.enemies = {} -- 1557
	if self.isCampaign then -- 1557
		local variants = ESCORT_VARIANTS[self.room.key] -- 1559
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1560
		local ____useVariant_80 -- 1565
		if useVariant then -- 1565
			local ____temp_79 = #variants - 1 -- 1566
			local ____opt_77 = self.run.story.talents -- 1566
			____useVariant_80 = math.max( -- 1566
				0, -- 1566
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1566
			) -- 1566
		else -- 1566
			____useVariant_80 = 0 -- 1567
		end -- 1567
		local vIdx = ____useVariant_80 -- 1565
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1568
		local i = 0 -- 1569
		do -- 1569
			i = 0 -- 1570
			while i < #spawnList do -- 1570
				local sp = spawnList[i + 1] -- 1571
				local kind = sp.kind or "gunner" -- 1572
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1573
				local sx = useVariant and self.ox + sp.x or sp.x -- 1574
				local ____self_enemies_81 = self.enemies -- 1574
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1575
					x = sx, -- 1576
					y = sp.y, -- 1576
					depth = sp.depth, -- 1576
					w = 26, -- 1576
					h = sp.h, -- 1576
					alive = true, -- 1576
					hitT = 0, -- 1576
					warnT = 0, -- 1576
					fireCd = 40, -- 1576
					kind = kind, -- 1577
					shieldHp = hp, -- 1577
					shieldHpMax = hp, -- 1577
					drop = sp.drop or "none", -- 1577
					homeX = sx, -- 1578
					swingT = 0, -- 1578
					awake = false, -- 1578
					squad = i -- 1578
				} -- 1578
				i = i + 1 -- 1570
			end -- 1570
		end -- 1570
		return -- 1581
	end -- 1581
	if self.room.key == "checkpoint" then -- 1581
		local ____self_enemies_82 = self.enemies -- 1581
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1584
			x = self.ox + 430, -- 1584
			y = 0, -- 1584
			w = 26, -- 1584
			h = 84, -- 1584
			alive = true, -- 1584
			hitT = 0, -- 1584
			warnT = 0, -- 1584
			fireCd = 0 -- 1584
		} -- 1584
		local ____self_enemies_83 = self.enemies -- 1584
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1585
			x = self.ox + 505, -- 1585
			y = 0, -- 1585
			w = 26, -- 1585
			h = 84, -- 1585
			alive = true, -- 1585
			hitT = 0, -- 1585
			warnT = 0, -- 1585
			fireCd = 0 -- 1585
		} -- 1585
		return -- 1586
	end -- 1586
	if self.room.key == "street" then -- 1586
		local ____self_enemies_84 = self.enemies -- 1586
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1590
			x = self.ox + 340, -- 1590
			y = 0, -- 1590
			w = 26, -- 1590
			h = 84, -- 1590
			alive = true, -- 1590
			hitT = 0, -- 1590
			warnT = 0, -- 1590
			fireCd = 0 -- 1590
		} -- 1590
		local ____self_enemies_85 = self.enemies -- 1590
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1591
			x = self.ox + 560, -- 1591
			y = 0, -- 1591
			w = 26, -- 1591
			h = 84, -- 1591
			alive = true, -- 1591
			hitT = 0, -- 1591
			warnT = 0, -- 1591
			fireCd = 0 -- 1591
		} -- 1591
	end -- 1591
end -- 1556
function Play.prototype.emit(self, name, data) -- 1597
	local ____self_events_86 = self.events -- 1597
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1598
	self.eventSeq = self.eventSeq + 1 -- 1599
	if #self.events > 256 then -- 1599
		table.remove(self.events, 1) -- 1601
	end -- 1601
end -- 1597
function Play.prototype.drainEvents(self) -- 1609
	local out = self.events -- 1610
	self.events = {} -- 1611
	return out -- 1612
end -- 1609
function Play.prototype.adoptEvents(self, events) -- 1621
	if #events == 0 then -- 1621
		return -- 1623
	end -- 1623
	local keep = {} -- 1625
	local i = 0 -- 1626
	do -- 1626
		i = 0 -- 1627
		while i < #events do -- 1627
			do -- 1627
				local e = events[i + 1] -- 1628
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1628
					goto __continue179 -- 1630
				end -- 1630
				keep[#keep + 1] = e -- 1632
			end -- 1632
			::__continue179:: -- 1632
			i = i + 1 -- 1627
		end -- 1627
	end -- 1627
	if #keep == 0 then -- 1627
		return -- 1635
	end -- 1635
	self.events = __TS__ArrayConcat(keep, self.events) -- 1637
	do -- 1637
		i = 0 -- 1638
		while i < #self.events do -- 1638
			self.events[i + 1].seq = i -- 1639
			i = i + 1 -- 1638
		end -- 1638
	end -- 1638
	self.eventSeq = #self.events -- 1641
end -- 1621
function Play.prototype.talentRank(self, talent) -- 1644
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1644
		return self.run.story.talents.ranks[talent] or 0 -- 1646
	end -- 1646
	return 0 -- 1648
end -- 1644
function Play.prototype.reloadNeedTicks(self) -- 1652
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1653
end -- 1652
function Play.prototype.getStoryTalentOffers(self) -- 1657
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1657
		return {} -- 1659
	end -- 1659
	local st = self.run.story.talents -- 1661
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1662
end -- 1657
function Play.prototype.getStoryTalentRanks(self) -- 1666
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1666
		return nil -- 1668
	end -- 1668
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1670
end -- 1666
function Play.prototype.getEscortAttempt(self) -- 1674
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1675
end -- 1674
function Play.prototype.chooseTalent(self, slot) -- 1678
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1678
		return false -- 1680
	end -- 1680
	local st = self.run.story.talents -- 1682
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1683
	if st == nil or talent == nil then -- 1683
		return false -- 1685
	end -- 1685
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1687
	st.offers = {} -- 1688
	self.talentModalActive = false -- 1689
	local extraMsg = "" -- 1690
	if talent == "vitality" then -- 1690
		self.maxHp = self.maxHp + 1 -- 1692
		self.hp = self.hp + 1 -- 1693
		self.run.story.maxHp = self.maxHp -- 1694
		self.run.story.hp = self.hp -- 1695
	elseif talent == "salvage" then -- 1695
		local inv = self.run.inventory -- 1697
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1697
			inv.wood = inv.wood + 1 -- 1699
			extraMsg = " · 得木纹筹×1" -- 1700
		else -- 1700
			inv.bell = inv.bell + 1 -- 1702
			extraMsg = " · 得铃纹筹×1" -- 1703
		end -- 1703
		self:syncCraftBench() -- 1705
	end -- 1705
	self.sessionDirty = true -- 1707
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1708
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1709
	return true -- 1710
end -- 1678
function Play.prototype.beginReload(self) -- 1717
	self.reloadT = self:reloadTicks() -- 1718
	local camp = self.room.campaign -- 1719
	if camp ~= nil and camp.reloadPuzzle == true then -- 1719
		self:openReloadPuzzle() -- 1721
	end -- 1721
end -- 1717
function Play.prototype.openReloadPuzzle(self) -- 1726
	self.jumpBufT = 0 -- 1727
	self.reloadOpen = true -- 1728
	self.reloadAnswerTicks = 0 -- 1729
	self.reloadWorldTicks = 0 -- 1730
	self.reloadPath = {RELOAD_START} -- 1731
	self.reloadPendingEffect = "" -- 1732
	self.reloadTryCount = self.reloadTryCount + 1 -- 1733
	self:emit( -- 1734
		"reloadOpen", -- 1734
		{ -- 1734
			tryCount = self.reloadTryCount, -- 1734
			needTicks = self:reloadNeedTicks() -- 1734
		} -- 1734
	) -- 1734
end -- 1726
function Play.prototype.closeReloadPuzzle(self) -- 1738
	self.reloadOpen = false -- 1739
	self.reloadAnswerTicks = 0 -- 1740
	self.reloadWorldTicks = 0 -- 1741
	self.reloadPath = {RELOAD_START} -- 1742
	self.reloadPendingEffect = "" -- 1743
end -- 1738
function Play.prototype.reloadTapNode(self, node) -- 1750
	if not self.reloadOpen then -- 1750
		return -- 1752
	end -- 1752
	local path = self.reloadPath -- 1754
	local last = path[#path] -- 1755
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1755
		self.reloadPath = {RELOAD_START} -- 1757
		self:emit("reloadInvalid", {node = node, at = last}) -- 1758
		return -- 1759
	end -- 1759
	path[#path + 1] = node -- 1761
	if node ~= RELOAD_TARGET then -- 1761
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1763
		return -- 1764
	end -- 1764
	if not reloadPathValid(path) then -- 1764
		self.reloadPath = {RELOAD_START} -- 1767
		self:emit("reloadInvalid", {node = node, at = last}) -- 1768
		return -- 1769
	end -- 1769
	self.reloadPendingEffect = reloadEffectOf(path) -- 1771
	self.reloadOpen = false -- 1772
	self.reloadT = 0 -- 1773
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1774
	self:flashSet( -- 1777
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1777
		1.4 -- 1777
	) -- 1777
end -- 1750
function Play.prototype.consumeReloadEffect(self) -- 1781
	local e = self.reloadPendingEffect -- 1782
	if e ~= "" then -- 1782
		self.reloadPendingEffect = "" -- 1784
	end -- 1784
	return e -- 1786
end -- 1781
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1793
	if count == nil then -- 1793
		count = 1 -- 1793
	end -- 1793
	if delayTicks == nil then -- 1793
		delayTicks = 60 -- 1793
	end -- 1793
	local best = -1 -- 1794
	local bestD = 1000000000 -- 1795
	local i = 0 -- 1796
	local woken = {} -- 1797
	local n = 0 -- 1798
	while n < count do -- 1798
		best = -1 -- 1800
		bestD = 1000000000 -- 1801
		do -- 1801
			i = 0 -- 1802
			while i < #self.enemies do -- 1802
				do -- 1802
					if woken[i] == true then -- 1802
						goto __continue213 -- 1804
					end -- 1804
					local e = self.enemies[i + 1] -- 1806
					if not e.alive then -- 1806
						goto __continue213 -- 1808
					end -- 1808
					local d = math.abs(e.x - from.x) -- 1810
					if d < bestD then -- 1810
						bestD = d -- 1812
						best = i -- 1813
					end -- 1813
				end -- 1813
				::__continue213:: -- 1813
				i = i + 1 -- 1802
			end -- 1802
		end -- 1802
		if best < 0 then -- 1802
			break -- 1817
		end -- 1817
		woken[best] = true -- 1819
		local e = self.enemies[best + 1] -- 1820
		e.awake = true -- 1821
		e.warnT = 0 -- 1822
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1823
		n = n + 1 -- 1824
	end -- 1824
	if n == 0 then -- 1824
		return -- 1827
	end -- 1827
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1829
end -- 1793
function Play.prototype.reloadTicks(self) -- 1832
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1833
end -- 1832
function Play.prototype.update(self, dt, input) -- 1836
	self:syncCraftBench() -- 1837
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1837
		self:closeCraftBench() -- 1839
		return -- 1840
	end -- 1840
	if input.pause.pressed then -- 1840
		self.paused = not self.paused -- 1843
	end -- 1843
	if self.flashT > 0 then -- 1843
		self.flashT = self.flashT - dt -- 1846
		if self.flashT <= 0 then -- 1846
			self.flash = "" -- 1848
		end -- 1848
	end -- 1848
	if self.traceT > 0 then -- 1848
		self.traceT = self.traceT - dt -- 1852
		if self.traceT <= 0 then -- 1852
			self.trace = nil -- 1854
		end -- 1854
	end -- 1854
	if self.paused then -- 1854
		self:updateCamera(dt) -- 1858
		return -- 1859
	end -- 1859
	if self.escortFailed then -- 1859
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1863
		self:updateCamera(dt) -- 1864
		return -- 1865
	end -- 1865
	if self.craftBench.active then -- 1865
		self:updateCamera(dt) -- 1870
		return -- 1871
	end -- 1871
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1871
		self:updateCamera(dt) -- 1875
		return -- 1876
	end -- 1876
	if self.reloadOpen then -- 1876
		local needTicks = self:reloadNeedTicks() -- 1882
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1883
		if self.reloadAnswerTicks > needTicks then -- 1883
			self.reloadOpen = false -- 1885
			self.reloadPendingEffect = "" -- 1886
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1887
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1888
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1888
			self:updateCamera(dt) -- 1890
			return -- 1891
		else -- 1891
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1893
		end -- 1893
	end -- 1893
	self.ticks = self.ticks + 1 -- 1897
	if self.invulnT > 0 then -- 1897
		self.invulnT = self.invulnT - 1 -- 1901
	end -- 1901
	if self.isCampaign then -- 1901
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1901
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1904
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1905
	end -- 1905
	local p = self.player -- 1907
	self:stepPlayer(p, dt, input) -- 1908
	self:refreshCover(p, input) -- 1910
	if self.carryOn then -- 1910
		self:carryPose() -- 1912
	end -- 1912
	if self.isCampaign then -- 1912
		self:stepCampaign(dt, input) -- 1915
		if not self.carryOn then -- 1915
			self:stepCampaignPartner(dt) -- 1917
		end -- 1917
	end -- 1917
	self:stepEnemies(dt, input) -- 1922
	if not self.isCampaign then -- 1922
		self:stepStory(dt, input) -- 1924
		self:stepEscort(dt, input) -- 1925
		self:stepVillage(dt, input) -- 1926
		self:stepChase(dt, input) -- 1927
		self:stepInteract(dt, input) -- 1928
	end -- 1928
	self:updateGate() -- 1930
	self:updateCamera(dt) -- 1931
	self:syncStory() -- 1933
end -- 1836
function Play.prototype.needsCrouch(self, a) -- 1937
	for ____, box in ipairs(self.boxes) do -- 1938
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1938
			return true -- 1943
		end -- 1943
	end -- 1943
	return false -- 1946
end -- 1937
function Play.prototype.coverAt(self, a) -- 1953
	local best = nil -- 1954
	local bestGap = 24 -- 1955
	local half = a.w / 2 -- 1956
	local i = 0 -- 1957
	do -- 1957
		i = 0 -- 1958
		while i < #self.boxes do -- 1958
			do -- 1958
				local b = self.boxes[i + 1] -- 1959
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1959
					goto __continue247 -- 1961
				end -- 1961
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1961
					goto __continue247 -- 1964
				end -- 1964
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1966
				if gap < bestGap then -- 1966
					bestGap = gap -- 1968
					best = b -- 1969
				end -- 1969
			end -- 1969
			::__continue247:: -- 1969
			i = i + 1 -- 1958
		end -- 1958
	end -- 1958
	return best -- 1972
end -- 1953
function Play.prototype.nearCover(self, a) -- 1975
	return self:coverAt(a) ~= nil -- 1976
end -- 1975
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1980
	if enemy == nil then -- 1980
		return false -- 1982
	end -- 1982
	local fromRight = enemy.x >= a.x -- 1984
	local edge = fromRight and b.x0 or b.x1 -- 1985
	local ____fromRight_89 -- 1986
	if fromRight then -- 1986
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 1986
	else -- 1986
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 1987
	end -- 1987
	local between = ____fromRight_89 -- 1986
	local separation = enemy.x - a.x -- 1988
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 1989
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 1990
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 1991
end -- 1980
function Play.prototype.nearestEnemy(self, a) -- 1994
	local best -- 1995
	local bestD = 1000000000 -- 1996
	local i = 0 -- 1997
	do -- 1997
		i = 0 -- 1998
		while i < #self.enemies do -- 1998
			do -- 1998
				local e = self.enemies[i + 1] -- 1999
				if not e.alive then -- 1999
					goto __continue256 -- 2001
				end -- 2001
				local d = math.abs(e.x - a.x) -- 2003
				if d < bestD then -- 2003
					bestD = d -- 2005
					best = e -- 2006
				end -- 2006
			end -- 2006
			::__continue256:: -- 2006
			i = i + 1 -- 1998
		end -- 1998
	end -- 1998
	return best -- 2009
end -- 1994
function Play.prototype.refreshCover(self, a, input) -- 2013
	if self.childMode then -- 2013
		self.coverNear = false -- 2015
		self.coverHug = false -- 2016
		self.coverEntity = "" -- 2017
		self.coverBlocking = false -- 2018
		a.covered = false -- 2019
		return -- 2020
	end -- 2020
	local b = self:coverAt(a) -- 2022
	self.coverNear = b ~= nil -- 2023
	a.covered = self.coverNear and input.cover.held -- 2024
	self.coverHug = a.covered -- 2025
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2026
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2027
		b, -- 2027
		a, -- 2027
		self:nearestEnemy(a) -- 2027
	) -- 2027
end -- 2013
function Play.prototype.cartHandleInReach(self, a) -- 2031
	if a == nil then -- 2031
		a = self.player -- 2031
	end -- 2031
	local c = self.room.cart -- 2032
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2032
		return false -- 2034
	end -- 2034
	local handleX = self.cartAxle + c.handleOffset -- 2036
	local ____table_childMode_90 -- 2037
	if self.childMode then -- 2037
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2038
	else -- 2038
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2039
	end -- 2039
	local depthOk = ____table_childMode_90 -- 2037
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2040
end -- 2031
function Play.prototype.nearLowLedge(self, a, facing) -- 2045
	if facing == nil then -- 2045
		facing = a.facing -- 2045
	end -- 2045
	local reach = 26 -- 2046
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2047
	local x1 = x0 + reach -- 2048
	local i = 0 -- 2049
	do -- 2049
		i = 0 -- 2050
		while i < #self.boxes do -- 2050
			do -- 2050
				local b = self.boxes[i + 1] -- 2051
				if b.passable or b.broken or b.hidden or b.soft then -- 2051
					goto __continue265 -- 2052
				end -- 2052
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2052
					goto __continue265 -- 2054
				end -- 2054
				local rise = b.y1 - a.y -- 2056
				if rise > 0 and rise <= LEDGE_RISE then -- 2056
					return true -- 2058
				end -- 2058
			end -- 2058
			::__continue265:: -- 2058
			i = i + 1 -- 2050
		end -- 2050
	end -- 2050
	return false -- 2061
end -- 2045
function Play.prototype.stepPlayer(self, a, dt, input) -- 2064
	a.depthSpeed = 0 -- 2065
	if not a.alive then -- 2065
		return -- 2067
	end -- 2067
	local isChild = self.childMode -- 2069
	local lowArch = isChild and self:needsCrouch(a) -- 2071
	if self:storyLocked() then -- 2071
		a.vx = 0 -- 2074
		a.crouch = isChild and lowArch -- 2075
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2076
		self.coyoteT = 0 -- 2077
		self.jumpBufT = 0 -- 2078
		self.playerJumped = false -- 2079
		self.jumpCutActive = false -- 2080
		self:fallY(a, dt) -- 2081
		return -- 2082
	end -- 2082
	if not isChild and self.escort.state == "calming" then -- 2082
		a.crouch = false -- 2086
		a.h = SOLDIER_H -- 2087
		a.vx = 0 -- 2088
		self.coyoteT = 0 -- 2089
		self.jumpBufT = 0 -- 2090
		self.playerJumped = false -- 2091
		self.jumpCutActive = false -- 2092
		self:fallY(a, dt) -- 2093
		return -- 2094
	end -- 2094
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2096
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2097
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2098
	local nearCover = not isChild and self:nearCover(a) -- 2099
	a.covered = nearCover and input.cover.held -- 2100
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2102
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2103
	if a.onGround then -- 2103
		self.coyoteT = 0.09 -- 2107
		self.playerJumped = false -- 2108
		self.jumpCutActive = false -- 2109
	else -- 2109
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2111
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2111
			self.jumpCutActive = true -- 2113
		end -- 2113
	end -- 2113
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2113
		self.jumpBufT = 0 -- 2117
	elseif input.jump.pressed then -- 2117
		self.jumpBufT = 0.1 -- 2119
		self.bufferedJumpReleased = input.jump.released -- 2120
	else -- 2120
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2122
		if self.jumpBufT > 0 and input.jump.released then -- 2122
			self.bufferedJumpReleased = true -- 2123
		end -- 2123
	end -- 2123
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2123
		a.rollT = 0 -- 2128
	end -- 2128
	if a.rollT > 0 then -- 2128
		if a.rollT <= 0.075 then -- 2128
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2128
				a.rollT = 0 -- 2132
				self.jumpBufT = 0 -- 2133
				self:shoot(a) -- 2134
				return -- 2135
			end -- 2135
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2135
				a.rollT = 0 -- 2138
				a.vy = SOLDIER_JUMP -- 2139
				a.onGround = false -- 2140
				self.coyoteT = 0 -- 2141
				self.jumpBufT = 0 -- 2142
				self.playerJumped = true -- 2143
				self.jumpCutActive = self.bufferedJumpReleased -- 2144
				self:flashSet("翻上去", 0.3) -- 2145
				return -- 2146
			end -- 2146
		end -- 2146
		local rollStep = math.min(dt, a.rollT) -- 2149
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2150
		local curveMul = 1.28 - 0.56 * progress -- 2151
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2152
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2153
		a.vx = a.facing * rollSpd * curveMul -- 2154
		self:slideX(a, a.vx * rollStep) -- 2155
		self:fallY(a, dt, true) -- 2156
		if a.rollT <= 0 then -- 2156
			self:flashSet("翻滚结束", 0.5) -- 2158
		end -- 2158
		return -- 2160
	end -- 2160
	if not isChild and self.jumpBufT > 0 then -- 2160
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2164
		local vault = self:nearLowLedge(a, facing) -- 2165
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2166
		if canVault then -- 2166
			a.facing = facing -- 2168
			self.jumpBufT = 0 -- 2169
			a.vy = SOLDIER_JUMP -- 2170
			a.onGround = false -- 2171
			self.coyoteT = 0 -- 2172
			self.playerJumped = true -- 2173
			self.jumpCutActive = self.bufferedJumpReleased -- 2174
			self:flashSet("翻上去", 0.3) -- 2175
			return -- 2176
		end -- 2176
		if a.onGround then -- 2176
			a.facing = facing -- 2179
			self.jumpBufT = 0 -- 2180
			a.rollT = ROLL_TIME -- 2181
			self:flashSet("翻滚", 0.3) -- 2182
			return -- 2183
		end -- 2183
	end -- 2183
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2187
	if isChild then -- 2187
		if input.cover.held then -- 2187
			speed = CHILD_SLOW -- 2190
		end -- 2190
		if a.crouch then -- 2190
			speed = CHILD_SLOW -- 2193
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2193
			speed = CHILD_SPEED * 1.22 -- 2197
		end -- 2197
	else -- 2197
		if self:isEscortRoom() then -- 2197
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2201
		end -- 2201
		if a.covered then -- 2201
			speed = speed * 0.45 -- 2204
		end -- 2204
	end -- 2204
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2209
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2210
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2212
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2213
	if dir ~= 0 then -- 2213
		a.facing = dir > 0 and 1 or -1 -- 2215
	end -- 2215
	local targetVx = dir * speed * diagonal -- 2218
	if handsBusy then -- 2218
		a.vx = 0 -- 2220
	elseif dir ~= 0 then -- 2220
		local reversing = a.vx * targetVx < -1 -- 2222
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2223
		local maxStep = speed / rampTime * dt -- 2224
		local diffVx = targetVx - a.vx -- 2225
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2226
	else -- 2226
		local stopTime = a.onGround and 0.04 or 0.08 -- 2228
		local maxDecel = speed / stopTime * dt -- 2229
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2230
	end -- 2230
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2234
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2234
		a.vy = CHILD_JUMP -- 2236
		a.onGround = false -- 2237
		self.coyoteT = 0 -- 2238
		self.jumpBufT = 0 -- 2239
		self.playerJumped = true -- 2240
		self.jumpCutActive = self.bufferedJumpReleased -- 2241
		self:flashSet("跳", 0.25) -- 2242
	end -- 2242
	local previousDepth = a.depth -- 2246
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2247
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2248
	self:slideX(a, a.vx * dt) -- 2249
	self:fallY(a, dt, true) -- 2250
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2250
		self:shoot(a) -- 2254
	end -- 2254
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2257
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2258
	if ____temp_93 then -- 2258
		local ____opt_91 = self.room.campaign -- 2258
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2258
	end -- 2258
	if ____temp_93 and wantManualReload then -- 2258
		input.uiRightPressed = false -- 2260
		self:beginReload() -- 2261
	end -- 2261
end -- 2064
function Play.prototype.stepPartner(self, p, dt) -- 2266
	local a = self.partner -- 2267
	if not a.alive then -- 2267
		return -- 2269
	end -- 2269
	a.crouch = false -- 2271
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2272
	a.vx = 0 -- 2273
	a.depthSpeed = 0 -- 2274
	self:fallY(a, dt) -- 2275
end -- 2266
function Play.prototype.stepEscort(self, dt, input) -- 2282
	local a = self.partner -- 2283
	a.depthSpeed = 0 -- 2284
	if not a.alive then -- 2284
		return -- 2286
	end -- 2286
	if self.room.key == "gatepath" then -- 2286
		if self.carryOn then -- 2286
			return -- 2291
		end -- 2291
		local p = self.player -- 2294
		a.depth = p.depth -- 2295
		a.facing = p.facing -- 2296
		a.crouch = false -- 2297
		a.h = CHILD_H -- 2298
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2299
		a.y = p.y -- 2300
		a.vy = 0 -- 2301
		a.vx = p.vx -- 2302
		a.onGround = p.onGround -- 2303
		return -- 2304
	end -- 2304
	if not self:escortOn() then -- 2304
		a.vx = 0 -- 2307
		self:fallY(a, dt) -- 2308
		return -- 2309
	end -- 2309
	local p = self.player -- 2311
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2312
	local hadKnock1 = self.escort.knock1 -- 2313
	local hadKnock2 = self.escort.knock2 -- 2314
	self.calmConsumed = self.escort:update( -- 2315
		input, -- 2315
		p.x, -- 2315
		p.facing, -- 2315
		a.x, -- 2315
		dist -- 2315
	) -- 2315
	if not hadKnock1 and self.escort.knock1 then -- 2315
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2318
	end -- 2318
	if not hadKnock2 and self.escort.knock2 then -- 2318
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2321
	end -- 2321
	a.crouch = self.escort.crouchPose -- 2323
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2324
	if not self.escort.stopped then -- 2324
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2326
		local previousDepth = a.depth -- 2327
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2328
		local distance = math.max( -- 2329
			-travel, -- 2329
			math.min(travel, targetDepth - previousDepth) -- 2329
		) -- 2329
		self:slideDepth(a, distance) -- 2330
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2331
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2331
			a.vy = CHILD_JUMP -- 2333
			a.onGround = false -- 2334
		end -- 2334
	end -- 2334
	local dir = self.escort:moveDir(a.x) -- 2337
	a.vx = dir * CHILD_SPEED -- 2338
	if dir ~= 0 then -- 2338
		a.facing = dir -- 2340
		local before = a.x -- 2341
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2342
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2342
			a.vy = CHILD_JUMP -- 2345
			a.onGround = false -- 2346
		end -- 2346
	end -- 2346
	self:fallY(a, dt) -- 2349
end -- 2282
function Play.prototype.escortOn(self) -- 2353
	if self.room.key == "checkpoint" then -- 2353
		return true -- 2355
	end -- 2355
	if self.room.key == "gatepath" then -- 2355
		return true -- 2358
	end -- 2358
	if self.room.key == "prologue" then -- 2358
		return self.phase == "prologue-follow" -- 2361
	end -- 2361
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2361
		return true -- 2365
	end -- 2365
	return self.room.key == "street" -- 2367
end -- 2353
function Play.prototype.storyLocked(self) -- 2371
	if self.caughtT > 0 then -- 2371
		return true -- 2373
	end -- 2373
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2373
		return true -- 2377
	end -- 2377
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2377
		return true -- 2380
	end -- 2380
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2380
		return true -- 2383
	end -- 2383
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2383
		return true -- 2386
	end -- 2386
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2386
		return true -- 2389
	end -- 2389
	if self.craftBench.active then -- 2389
		return true -- 2393
	end -- 2393
	return false -- 2395
end -- 2371
function Play.prototype.swapToChild(self, x) -- 2399
	local tmp = self.player -- 2400
	self.player = self.partner -- 2401
	self.partner = tmp -- 2402
	self.childMode = true -- 2403
	self.player.alive = true -- 2404
	self.player.x = self.ox + x -- 2405
	self.player.y = 0 -- 2406
	self.player.depth = 0 -- 2407
	self.player.depthSpeed = 0 -- 2408
	self.player.vy = 0 -- 2409
	self.player.vx = 0 -- 2410
	self.player.onGround = true -- 2411
	self.player.crouch = false -- 2412
	self.player.h = CHILD_H -- 2413
	self.player.facing = 1 -- 2414
	self.player.rollT = 0 -- 2415
	self.coyoteT = 0 -- 2416
	self.jumpBufT = 0 -- 2417
	self.playerJumped = false -- 2418
	self.jumpCutActive = false -- 2419
	self.partner.alive = true -- 2420
	self.cam.x = self.player.x -- 2421
end -- 2399
function Play.prototype.swapToSoldier(self, x, childX) -- 2425
	local tmp = self.player -- 2426
	self.player = self.partner -- 2427
	self.partner = tmp -- 2428
	self.childMode = false -- 2429
	self.player.alive = true -- 2430
	self.player.x = self.ox + x -- 2431
	self.player.y = 0 -- 2432
	self.player.depth = 0 -- 2433
	self.player.depthSpeed = 0 -- 2434
	self.player.vy = 0 -- 2435
	self.player.vx = 0 -- 2436
	self.player.onGround = true -- 2437
	self.player.crouch = false -- 2438
	self.player.h = SOLDIER_H -- 2439
	self.player.facing = 1 -- 2440
	self.player.rollT = 0 -- 2441
	self.coyoteT = 0 -- 2442
	self.jumpBufT = 0 -- 2443
	self.playerJumped = false -- 2444
	self.jumpCutActive = false -- 2445
	self.partner.alive = true -- 2446
	self.partner.x = self.ox + childX -- 2447
	self.partner.y = 0 -- 2448
	self.partner.depth = 0 -- 2449
	self.partner.depthSpeed = 0 -- 2450
	self.partner.vx = 0 -- 2451
	self.partner.vy = 0 -- 2452
	self.partner.onGround = true -- 2453
	self.partner.crouch = true -- 2454
	self.partner.h = CHILD_CROUCH_H -- 2455
	self.cam.x = self.player.x -- 2456
end -- 2425
function Play.prototype.stepStory(self, dt, input) -- 2460
	if self.room.key == "prologue" then -- 2460
		self:stepPrologue(dt, input) -- 2462
	elseif self.room.key == "street" then -- 2462
		self:stepStreet(dt, input) -- 2464
	elseif self.room.key == "gate" then -- 2464
		self:stepGate(dt, input) -- 2466
	elseif self.room.key == "gatepath" then -- 2466
		self:stepGatePath() -- 2468
	elseif self.room.key == "tower" then -- 2468
		self:stepTower(dt, input) -- 2470
	elseif self.room.key == "museum" then -- 2470
		self:stepMuseum(dt, input) -- 2472
	end -- 2472
end -- 2460
function Play.prototype.canPersistProgress(self) -- 2478
	return not self.isCampaign and self.run.source == "official" -- 2479
end -- 2478
function Play.prototype.wellWindow(self) -- 2483
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2484
end -- 2483
function Play.prototype.nearWell(self) -- 2489
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2490
end -- 2489
function Play.prototype.pickWell(self) -- 2498
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2498
		return false -- 2500
	end -- 2500
	self.phase = "prologue-well" -- 2502
	self.phaseTick = 0 -- 2503
	self.wellOpen = false -- 2504
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2505
	self:log("旧井拾取") -- 2506
	return true -- 2507
end -- 2498
function Play.prototype.stepPrologue(self, dt, input) -- 2510
	local child = self.partner -- 2511
	if self.museumReturn then -- 2511
		self.museumReturn = false -- 2514
		self.phase = "prologue-wait" -- 2515
		self.phaseTick = 0 -- 2516
		self.player.x = self.ox + 260 -- 2517
		self.player.y = 0 -- 2518
		self.player.depth = 0 -- 2519
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2520
	end -- 2520
	if self.phase == "prologue-wake" then -- 2520
		self.introTick = self.introTick + 1 -- 2524
		if self.introTick == 60 then -- 2524
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2526
		end -- 2526
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2526
			self.phase = "prologue-shadow" -- 2529
			self.introTick = 0 -- 2530
			self:flashSet("门缝里两道影子", 1.2) -- 2531
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2532
		end -- 2532
		return -- 2534
	end -- 2534
	if self.phase == "prologue-shadow" then -- 2534
		self.introTick = self.introTick + 1 -- 2537
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2537
			self.phase = "prologue-escape" -- 2540
			self.introTick = 0 -- 2541
			self.escapeRemaining = self.escapeDuration -- 2542
			self.escapeRetryCount = 0 -- 2543
			self:swapToChild(100) -- 2544
			self:flashSet( -- 2545
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2545
				1.6 -- 2545
			) -- 2545
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2546
		end -- 2546
		return -- 2550
	end -- 2550
	if self.phase == "prologue-escape" then -- 2550
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2553
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2553
			self.phase = "prologue-hide" -- 2556
			self.introTick = 0 -- 2557
			self.player.vx = 0 -- 2558
			self.player.crouch = true -- 2559
			self.player.h = CHILD_CROUCH_H -- 2560
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2561
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2562
			return -- 2566
		end -- 2566
		if self.escapeRemaining <= 0 then -- 2566
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2570
			self.player.x = self.ox + 100 -- 2571
			self.player.y = 0 -- 2572
			self.player.depth = 0 -- 2573
			self.player.vx = 0 -- 2574
			self.player.vy = 0 -- 2575
			self.escapeRemaining = self.escapeDuration -- 2576
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2577
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2578
			return -- 2579
		end -- 2579
		return -- 2581
	end -- 2581
	if self.phase == "prologue-hide" then -- 2581
		self.introTick = self.introTick + 1 -- 2584
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2584
			self.phase = "prologue-wait" -- 2587
			self.phaseTick = 0 -- 2588
			self.introTick = 0 -- 2589
			self:swapToSoldier(260, 300) -- 2590
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2591
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2592
		end -- 2592
		return -- 2594
	end -- 2594
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2597
	if self.phase == "prologue-wait" then -- 2597
		child.crouch = true -- 2599
		child.h = CHILD_CROUCH_H -- 2600
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2600
			self:pickWell() -- 2602
			return -- 2603
		end -- 2603
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2603
			self.archive.museumPhase = "well_reflect" -- 2608
			self.archiveDirty = true -- 2609
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2610
			return -- 2611
		end -- 2611
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2613
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2615
		if near and input.interact.pressed then -- 2615
			self.phase = "prologue-give" -- 2617
			self.phaseTick = 0 -- 2618
			self:flashSet("递出针套", 1) -- 2619
		end -- 2619
		return -- 2621
	end -- 2621
	if self.phase == "prologue-well" then -- 2621
		self.phaseTick = self.phaseTick + 1 -- 2625
		if self.phaseTick == 12 then -- 2625
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2627
		elseif self.phaseTick >= 30 then -- 2627
			self.phase = "prologue-wait" -- 2629
			self.phaseTick = 0 -- 2630
			self.wellTaken = true -- 2631
			self.wellOpen = false -- 2632
			self.run.archive.artifactOwned = true -- 2633
			self.archiveDirty = true -- 2634
			self:emit("artifactFound", { -- 2635
				x = self.ox + self.wellX, -- 2636
				y = 0, -- 2636
				room = "prologue", -- 2636
				once = true, -- 2636
				source = self.run.source -- 2637
			}) -- 2637
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2639
			self:log("井底取到时间穿梭器") -- 2640
		end -- 2640
		return -- 2642
	end -- 2642
	if self.phase == "prologue-give" then -- 2642
		self.phaseTick = self.phaseTick + 1 -- 2645
		if self.phaseTick == 36 then -- 2645
			self:flashSet("针套递过去", 0.9) -- 2647
		elseif self.phaseTick == 108 then -- 2647
			self:flashSet("纸条塞进针套", 1) -- 2649
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2649
			self.phase = "prologue-follow" -- 2651
			self.phaseTick = 0 -- 2652
			child.crouch = false -- 2653
			child.h = CHILD_H -- 2654
			self:flashSet("她跟上了", 1.2) -- 2655
		end -- 2655
		return -- 2657
	end -- 2657
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2657
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2661
		self:requestRoom(next, "序章跟到门口") -- 2662
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2663
	end -- 2663
end -- 2510
function Play.prototype.stepStreet(self, dt, input) -- 2668
	local p = self.player -- 2669
	local c = self.partner -- 2670
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2670
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2672
		self:requestRoom(next, "两人都到街尾") -- 2673
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2674
	end -- 2674
end -- 2668
function Play.prototype.stepGate(self, dt, input) -- 2679
	local ____temp_94 -- 2680
	if self.room.story == nil then -- 2680
		____temp_94 = nil -- 2680
	else -- 2680
		____temp_94 = self.room.story.gate -- 2680
	end -- 2680
	local g = ____temp_94 -- 2680
	if g == nil then -- 2680
		return -- 2682
	end -- 2682
	local p = self.player -- 2684
	if self.phase == "gate-idle" then -- 2684
		local a = self.partner -- 2687
		local gap = g.waitX - a.x -- 2688
		if math.abs(gap) > 3 then -- 2688
			a.facing = gap > 0 and 1 or -1 -- 2690
			a.vx = a.facing * CHILD_SPEED -- 2691
			local beforeX = a.x -- 2692
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2693
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2693
				a.vy = CHILD_JUMP -- 2695
				a.onGround = false -- 2696
			end -- 2696
			self:fallY(a, dt) -- 2698
		else -- 2698
			a.vx = 0 -- 2700
			a.x = g.waitX -- 2701
		end -- 2701
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2704
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2705
		if self.gateNeedConfirm then -- 2705
			if not input.interact.held then -- 2705
				self.gateRestartArmed = true -- 2710
			end -- 2710
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2710
				self.gateNeedConfirm = false -- 2713
				self.gateRestartArmed = true -- 2714
				self.phase = "gate-hold" -- 2715
				self.gateTick = 0 -- 2716
				self.gateSpawned = 0 -- 2717
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2718
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2719
			end -- 2719
			return -- 2721
		end -- 2721
		if atWinch and atWait then -- 2721
			self.phase = "gate-hold" -- 2724
			self.gateTick = 0 -- 2725
			self.gateSpawned = 0 -- 2726
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2727
		end -- 2727
		return -- 2729
	end -- 2729
	if self.phase == "gate-hold" then -- 2729
		self.gateTick = self.gateTick + 1 -- 2732
		local marks = {0, 540, 900, 1500} -- 2734
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2734
			local idx = self.gateSpawned -- 2736
			local ____self_enemies_95 = self.enemies -- 2736
			____self_enemies_95[#____self_enemies_95 + 1] = { -- 2737
				x = self.ox + 620 + idx * 62, -- 2738
				y = 0, -- 2738
				w = 26, -- 2738
				h = 84, -- 2738
				alive = true, -- 2739
				hitT = 0, -- 2739
				warnT = 0, -- 2739
				fireCd = 90 + idx * 45 -- 2739
			} -- 2739
			self.gateSpawned = self.gateSpawned + 1 -- 2741
			self:flashSet( -- 2742
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2742
				0.9 -- 2742
			) -- 2742
		end -- 2742
		if self.gateTick == 900 then -- 2742
			self:flashSet("棚布落下", 1) -- 2745
		elseif self.gateTick == 2100 then -- 2745
			self:flashSet("门底透进冷光了", 1) -- 2747
		end -- 2747
		if self.gateTick >= g.holdTicks then -- 2747
			self:captureGateBlood() -- 2752
			self.phase = "gate-send" -- 2753
			self.phaseTick = 0 -- 2754
			self.enemies = {} -- 2756
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2757
		end -- 2757
		return -- 2759
	end -- 2759
	if self.phase == "gate-send" then -- 2759
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2762
		if near and input.interact.pressed then -- 2762
			self:commitRoute() -- 2766
			self:swapToChild(g.doorX + 30) -- 2767
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2768
			self.phaseTick = 0 -- 2769
			self.countTick = 0 -- 2770
			self.countArmed = false -- 2772
			self.countPrevMove = input.moveX -- 2773
			self:flashSet("门开了 · 送她出去", 1.8) -- 2774
		end -- 2774
		return -- 2776
	end -- 2776
	if self.phase == "gate-farewell" then -- 2776
		self.phaseTick = self.phaseTick + 1 -- 2779
		self.countPrevMove = input.moveX -- 2780
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2780
			self.phase = "gate-count" -- 2782
			self.phaseTick = 0 -- 2783
			self.countTick = 0 -- 2784
			self.countArmed = false -- 2785
		end -- 2785
		return -- 2787
	end -- 2787
	if self.phase == "gate-count" then -- 2787
		self.countTick = self.countTick + 1 -- 2790
		if self.countTick == 360 then -- 2790
			self:flashSet("门关上", 0.9) -- 2792
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2792
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2794
			if self.storyRoute == "soldier" then -- 2794
				self.phase = "gate-wait" -- 2800
				self.phaseTick = 0 -- 2801
				self.knocks = 1 -- 2802
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2803
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2805
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2806
			else -- 2806
				self:flashSet("数到二十", 2.2) -- 2808
			end -- 2808
		end -- 2808
		local prevMove = self.countPrevMove -- 2813
		self.countPrevMove = input.moveX -- 2814
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2814
			if prevMove <= 0 and input.moveX > 0 then -- 2814
				self.countArmed = true -- 2817
			end -- 2817
			if self.countArmed and input.moveX > 0 then -- 2817
				self.phase = "gate-walk" -- 2820
				self.phaseTick = 0 -- 2821
				self:flashSet("她迈出第一步", 1.4) -- 2822
				self:emit("storyExit", { -- 2823
					route = "child", -- 2823
					via = "walk", -- 2823
					countTick = self.countTick, -- 2823
					hp = self.hp, -- 2823
					maxHp = self.maxHp -- 2823
				}) -- 2823
			end -- 2823
		end -- 2823
		return -- 2826
	end -- 2826
	if self.phase == "gate-wait" then -- 2826
		self.phaseTick = self.phaseTick + 1 -- 2830
		if self.phaseTick == 12 then -- 2830
			self.knocks = 2 -- 2832
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2833
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2834
		end -- 2834
		local held = input.interact.held or self.intentGateReunionHold -- 2836
		if not held then -- 2836
			if self.handTicks > 0 then -- 2836
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2839
			end -- 2839
			self.handTicks = 0 -- 2841
			self.handArmed = true -- 2842
			return -- 2843
		end -- 2843
		if self.handArmed then -- 2843
			self.handTicks = self.handTicks + 1 -- 2846
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2846
				self.intentGateReunionHold = false -- 2848
				self.phase = "gate-hand" -- 2849
				self.phaseTick = 0 -- 2850
				self.handDone = true -- 2851
				self.tied = true -- 2852
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2853
				if not self.lineSaid then -- 2853
					self.lineSaid = true -- 2855
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2856
				end -- 2856
				self:flashSet("我们走吧。", 3) -- 2858
			end -- 2858
		end -- 2858
		return -- 2861
	end -- 2861
	if self.phase == "gate-hand" then -- 2861
		self.phaseTick = self.phaseTick + 1 -- 2865
		if self.phaseTick == 30 then -- 2865
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2867
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2867
			self:emit("storyExit", { -- 2869
				route = "soldier", -- 2869
				via = "hand", -- 2869
				handTicks = self.handTicks, -- 2869
				hp = self.hp, -- 2869
				maxHp = self.maxHp -- 2869
			}) -- 2869
			self:requestRoom("gatepath", "牵手同行") -- 2870
		end -- 2870
		return -- 2872
	end -- 2872
	if self.phase == "gate-walk" then -- 2872
		if self.player.x >= g.exitX then -- 2872
			self:requestRoom("outside", "走出城门") -- 2877
			self:flashSet("出城门 · 城外", 1.4) -- 2878
		end -- 2878
	end -- 2878
end -- 2679
function Play.prototype.captureGateBlood(self) -- 2887
	self.hpAtGate = self.hp -- 2888
	self.maxHpAtGate = self.maxHp -- 2889
end -- 2887
function Play.prototype.commitRoute(self) -- 2896
	if self.storySettled then -- 2896
		return -- 2898
	end -- 2898
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2900
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2901
	self.hpAtGate = hp -- 2902
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2903
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2904
	self.storySettled = true -- 2905
	self.sessionDirty = true -- 2906
	self:emit("storyRouteLocked", { -- 2907
		route = self.storyRoute, -- 2908
		hp = self.hp, -- 2908
		maxHp = self.maxHp, -- 2908
		hpAtGate = self.hpAtGate, -- 2909
		maxHpAtGate = self.maxHpAtGate -- 2909
	}) -- 2909
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2911
end -- 2896
function Play.prototype.syncStory(self) -- 2915
	local s = self.run.story -- 2916
	if s == nil then -- 2916
		return -- 2918
	end -- 2918
	s.hp = self.hp -- 2920
	s.maxHp = self.maxHp -- 2921
	s.route = self.storyRoute -- 2922
	s.settled = self.storySettled -- 2923
	s.hpAtGate = self.hpAtGate -- 2924
	s.maxHpAtGate = self.maxHpAtGate -- 2925
	s.handDone = self.handDone -- 2926
	s.lineSaid = self.lineSaid -- 2927
	s.tied = self.tied -- 2928
	s.carry = self.carryOn -- 2929
	s.museumReturn = self.museumReturn -- 2930
	s.escortDone = self.escortDone -- 2931
	s.craftedWeapon = self.run.story.craftedWeapon -- 2932
	s.equippedWeapon = self.equippedWeapon -- 2933
	s.ending = self.run.story.ending -- 2934
	if self.room.key == "gate" then -- 2934
		s.phase = self.phase -- 2936
		s.countTick = self.countTick -- 2937
		s.phaseTick = self.phaseTick -- 2938
		s.handTicks = self.handTicks -- 2939
	end -- 2939
	if self.room.key == "prologue" then -- 2939
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2939
			s.phase = self.phase -- 2944
			s.phaseTick = self.phaseTick -- 2945
		end -- 2945
	end -- 2945
	if self.room.key == "tower" then -- 2945
		if self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2945
			s.phase = self.phase -- 2951
			s.phaseTick = self.phaseTick -- 2952
		end -- 2952
	end -- 2952
end -- 2915
function Play.prototype.stepGatePath(self) -- 2958
	local ____temp_96 -- 2959
	if self.room.story == nil then -- 2959
		____temp_96 = nil -- 2959
	else -- 2959
		____temp_96 = self.room.story.gatepath -- 2959
	end -- 2959
	local gp = ____temp_96 -- 2959
	if self.phase == "gatepath-start" then -- 2959
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2959
			self.carryOn = true -- 2962
			self.phase = "gatepath-carry" -- 2963
			self.phaseTick = 0 -- 2964
			self.pathDone = true -- 2965
			self.escortDone = false -- 2966
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2967
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2968
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2969
		end -- 2969
		return -- 2971
	end -- 2971
	if self.phase == "gatepath-carry" then -- 2971
		self.phaseTick = self.phaseTick + 1 -- 2974
		if self.phaseTick == 20 then -- 2974
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2976
		end -- 2976
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2976
			self:requestRoom(gp.next, "背负进首战") -- 2979
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2980
		end -- 2980
	end -- 2980
end -- 2958
function Play.prototype.carryPose(self) -- 2989
	local p = self.player -- 2990
	local a = self.partner -- 2991
	a.alive = true -- 2992
	a.x = p.x - p.facing * 12 -- 2993
	a.y = p.y + 26 -- 2994
	a.depth = p.depth -- 2995
	a.vx = p.vx -- 2996
	a.vy = 0 -- 2997
	a.onGround = true -- 2998
	a.crouch = false -- 2999
	a.h = CHILD_CROUCH_H -- 3000
	a.facing = p.facing -- 3001
end -- 2989
function Play.prototype.stepMuseum(self, dt, input) -- 3009
	self.partner.alive = false -- 3010
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3011
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3014
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3015
	local intentTarget = self.pendingMuseumIntentTarget -- 3016
	self.pendingMuseumIntentTarget = "" -- 3017
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3018
	if self.phase == "museum-cabinet" then -- 3018
		if atCase and interactHit or intentTarget == "cabinet" then -- 3018
			self.phase = "museum-hall" -- 3021
			self.phaseTick = 0 -- 3022
			if self:canPersistProgress() then -- 3022
				self.archive.museumPhase = "hall_walk" -- 3024
				self.archiveDirty = true -- 3025
			end -- 3025
			self:emit( -- 3027
				"museumStep", -- 3027
				{ -- 3027
					step = "cabinet", -- 3027
					x = self.ox + mu.cabinetX, -- 3027
					persisted = self:canPersistProgress() -- 3027
				} -- 3027
			) -- 3027
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3028
		end -- 3028
		return -- 3030
	end -- 3030
	if self.phase == "museum-hall" then -- 3030
		if intentTarget == "lamp_direct" and nearLamp then -- 3030
			self:emit( -- 3034
				"museumStep", -- 3034
				{ -- 3034
					step = "hall", -- 3034
					x = self.ox + mu.hallX, -- 3034
					persisted = self:canPersistProgress() -- 3034
				} -- 3034
			) -- 3034
			self.phase = "museum-return" -- 3035
			self.phaseTick = 0 -- 3036
			if self:canPersistProgress() then -- 3036
				self.archive.museumPhase = "return_cabinet" -- 3038
				self.archiveDirty = true -- 3039
			end -- 3039
			self:emit( -- 3041
				"museumStep", -- 3041
				{ -- 3041
					step = "lamp", -- 3041
					x = self.ox + mu.lampX, -- 3041
					persisted = self:canPersistProgress() -- 3041
				} -- 3041
			) -- 3041
			self:flashSet("灯 · 转向西窗", 1.8) -- 3042
			return -- 3043
		end -- 3043
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3043
			self.phase = "museum-lamp" -- 3046
			self.phaseTick = 0 -- 3047
			if self:canPersistProgress() then -- 3047
				self.archive.museumPhase = "lamp_turn" -- 3049
				self.archiveDirty = true -- 3050
			end -- 3050
			self:emit( -- 3052
				"museumStep", -- 3052
				{ -- 3052
					step = "hall", -- 3052
					x = self.ox + mu.hallX, -- 3052
					persisted = self:canPersistProgress() -- 3052
				} -- 3052
			) -- 3052
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3053
		end -- 3053
		return -- 3055
	end -- 3055
	if self.phase == "museum-lamp" then -- 3055
		if nearLamp and interactHit then -- 3055
			self.phase = "museum-return" -- 3059
			self.phaseTick = 0 -- 3060
			if self:canPersistProgress() then -- 3060
				self.archive.museumPhase = "return_cabinet" -- 3062
				self.archiveDirty = true -- 3063
			end -- 3063
			self:emit( -- 3065
				"museumStep", -- 3065
				{ -- 3065
					step = "lamp", -- 3065
					x = self.ox + mu.lampX, -- 3065
					persisted = self:canPersistProgress() -- 3065
				} -- 3065
			) -- 3065
			self:flashSet("灯 · 转向西窗", 1.8) -- 3066
		end -- 3066
		return -- 3068
	end -- 3068
	if self.phase == "museum-return" then -- 3068
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3068
			self.phase = "museum-knock" -- 3072
			self.phaseTick = 0 -- 3073
			self:emit( -- 3074
				"museumStep", -- 3074
				{ -- 3074
					step = "knock", -- 3074
					count = 1, -- 3074
					x = self.ox + mu.cabinetX, -- 3074
					persisted = self:canPersistProgress() -- 3074
				} -- 3074
			) -- 3074
			self:flashSet("回柜边 · 第一下", 0.8) -- 3075
		end -- 3075
		return -- 3077
	end -- 3077
	if self.phase == "museum-knock" then -- 3077
		self.phaseTick = self.phaseTick + 1 -- 3080
		if self.phaseTick == 8 then -- 3080
			self:emit( -- 3082
				"museumStep", -- 3082
				{ -- 3082
					step = "knock", -- 3082
					count = 2, -- 3082
					x = self.ox + mu.cabinetX, -- 3082
					persisted = self:canPersistProgress() -- 3082
				} -- 3082
			) -- 3082
			self:flashSet("回柜边 · 第二下", 0.8) -- 3083
		elseif self.phaseTick >= 36 then -- 3083
			self.phase = "museum-done" -- 3085
			self.phaseTick = 0 -- 3086
			if self:canPersistProgress() then -- 3086
				self.archive.museumSeen = true -- 3088
				self.archive.museumPhase = "done" -- 3089
				self.archiveDirty = true -- 3090
			end -- 3090
			self:emit( -- 3092
				"museumDone", -- 3092
				{ -- 3092
					steps = 4, -- 3092
					museumSeen = self.archive.museumSeen, -- 3092
					persisted = self:canPersistProgress() -- 3092
				} -- 3092
			) -- 3092
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3093
			self:log("博物馆 · 回柜边") -- 3094
		end -- 3094
		return -- 3096
	end -- 3096
	if interactHit then -- 3096
		self.museumReturn = true -- 3099
		self:requestRoom("prologue", "回柜边") -- 3100
	end -- 3100
end -- 3009
function Play.prototype.openTowerDoor(self) -- 3104
	self.towerDoorOpen = true -- 3105
	do -- 3105
		local i = 0 -- 3106
		while i < #self.boxes do -- 3106
			if self.boxes[i + 1].id == "tower_door" then -- 3106
				self.boxes[i + 1].hidden = true -- 3108
			end -- 3108
			i = i + 1 -- 3106
		end -- 3106
	end -- 3106
	self.run.story.segments.tower_door = true -- 3111
end -- 3104
function Play.prototype.stepTower(self, dt, input) -- 3114
	local ____temp_97 -- 3115
	if self.room.story == nil then -- 3115
		____temp_97 = nil -- 3115
	else -- 3115
		____temp_97 = self.room.story.tower -- 3115
	end -- 3115
	local t = ____temp_97 -- 3115
	if t == nil then -- 3115
		return -- 3117
	end -- 3117
	if self.storyRoute == "soldier" and self.partner.alive then -- 3117
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3121
		local gap = targetX - self.partner.x -- 3122
		if math.abs(gap) > 2 then -- 3122
			local dir = gap > 0 and 1 or -1 -- 3124
			local stepDist = math.min( -- 3125
				math.abs(gap), -- 3125
				SOLDIER_SPEED * dt -- 3125
			) -- 3125
			self.partner.facing = dir -- 3126
			self.partner.vx = dir * SOLDIER_SPEED -- 3127
			local ____self_partner_98, ____x_99 = self.partner, "x" -- 3127
			____self_partner_98[____x_99] = ____self_partner_98[____x_99] + dir * stepDist -- 3128
		else -- 3128
			self.partner.vx = 0 -- 3130
			self.partner.facing = 1 -- 3131
		end -- 3131
	end -- 3131
	if self.phase == "tower-wait" then -- 3131
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3135
		if near and input.interact.pressed then -- 3135
			self.phase = "tower-knock" -- 3137
			self.phaseTick = 0 -- 3138
			self.knocks = 1 -- 3139
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3140
			self:flashSet("叩两下 · 第一声", 0.6) -- 3141
		end -- 3141
		return -- 3143
	end -- 3143
	if self.phase == "tower-knock" then -- 3143
		self.phaseTick = self.phaseTick + 1 -- 3146
		if self.phaseTick == 12 then -- 3146
			self.knocks = 2 -- 3148
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3149
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3150
		elseif self.phaseTick >= t.knockTicks then -- 3150
			self:openTowerDoor() -- 3152
			self.phase = "tower-enter" -- 3153
			self.phaseTick = 0 -- 3154
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3155
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3156
		end -- 3156
		return -- 3158
	end -- 3158
	if self.phase == "tower-enter" then -- 3158
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3158
			self.phase = "tower-desk" -- 3162
			self.phaseTick = 0 -- 3163
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3164
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3165
		end -- 3165
		return -- 3167
	end -- 3167
	if self.phase == "tower-desk" then -- 3167
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3170
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3171
		if not near or not input.interact.held then -- 3171
			self.deskHold = 0 -- 3173
			return -- 3174
		end -- 3174
		self.deskHold = self.deskHold + 1 -- 3176
		if self.deskHold == 12 then -- 3176
			self:flashSet("针套 · 放在桌上", 1) -- 3178
		elseif self.deskHold == 24 then -- 3178
			self:flashSet("指南针 · 压住纸条", 1) -- 3180
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3180
			self.towerHanded = true -- 3182
			self.deskHold = 0 -- 3183
			self.run.story.segments.tower_handover = true -- 3184
			self.phase = "tower-given" -- 3185
			self.phaseTick = 0 -- 3186
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3187
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3192
		end -- 3192
		return -- 3194
	end -- 3194
	if self.phase == "tower-given" then -- 3194
		local soldier = self.storyRoute == "soldier" -- 3199
		self.phaseTick = self.phaseTick + 1 -- 3200
		if self.phaseTick == 60 then -- 3200
			self.endingLines = soldier and ({"小满", "周戍"}) or ({"小满", ""}) -- 3202
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3203
		elseif self.phaseTick == 120 then -- 3203
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3205
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3205
			self.phase = "tower-end" -- 3207
			self.phaseTick = 0 -- 3208
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3209
			if not self.run.finished then -- 3209
				self.run.finished = true -- 3211
				local ending = soldier and "reunion" or "lamp" -- 3212
				self.run.story.ending = ending -- 3213
				local ____soldier_100 -- 3216
				if soldier then -- 3216
					____soldier_100 = self.run.story.segments.escort5 == true -- 3217
				else -- 3217
					____soldier_100 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3218
				end -- 3218
				local played = ____soldier_100 -- 3216
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3219
				if official then -- 3219
					if soldier then -- 3219
						self.run.archive.soldierCleared = true -- 3223
					else -- 3223
						self.run.archive.childCleared = true -- 3225
					end -- 3225
					self.archiveDirty = true -- 3227
				end -- 3227
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3229
				self:emit("endingReached", { -- 3230
					route = soldier and "soldier" or "child", -- 3231
					ending = ending, -- 3232
					official = official, -- 3233
					source = self.run.source, -- 3234
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3235
					childCleared = self.run.archive.childCleared, -- 3236
					soldierCleared = self.run.archive.soldierCleared, -- 3237
					artifactOwned = self.run.archive.artifactOwned, -- 3238
					equipped = self.equippedWeapon -- 3239
				}) -- 3239
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3241
			end -- 3241
		end -- 3241
		return -- 3244
	end -- 3244
	self.phaseTick = self.phaseTick + 1 -- 3246
	local held = input.interact.held or input.retry.held -- 3247
	if self.towerEndMustRelease then -- 3247
		if not held then -- 3247
			self.towerEndMustRelease = false -- 3250
		end -- 3250
		return -- 3252
	end -- 3252
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3254
	if self.phaseTick < waitTicks then -- 3254
		if input.interact.pressed or input.retry.pressed then -- 3254
			self.towerEndMustRelease = held -- 3257
		end -- 3257
		return -- 3259
	end -- 3259
	if input.interact.pressed or input.retry.pressed then -- 3259
		self.restartStory = true -- 3263
		self:requestRoom("prologue", "片尾再玩") -- 3264
		self:flashSet("回到序章", 1.4) -- 3265
	end -- 3265
end -- 3114
function Play.prototype.stepChase(self, dt, input) -- 3270
	if self.caughtT > 0 then -- 3270
		self.caughtT = self.caughtT - dt -- 3272
		if self.caughtT <= 0 then -- 3272
			self:recoverFromCaught() -- 3274
		end -- 3274
		return -- 3276
	end -- 3276
	if self.room.key == "village" then -- 3276
		self:stepScavChase() -- 3279
	elseif self.room.key == "forest" then -- 3279
		self:stepForestRoute() -- 3281
		self:stepDog(dt) -- 3282
		if self.player.x >= self.ox + 1450 then -- 3282
			self:requestRoom("tower", "到林缘北塔") -- 3285
			self:flashSet("林缘 · 北塔", 1.4) -- 3286
		end -- 3286
	end -- 3286
end -- 3270
function Play.prototype.stepScavChase(self) -- 3292
	local s = self.room.scavenger -- 3293
	if s == nil then -- 3293
		return -- 3295
	end -- 3295
	local p = self.player -- 3297
	if self.passed and p.x > self.ox + 440 then -- 3297
		if self.scavChase then -- 3297
			self.scavChase = false -- 3301
			self.scavState = "back" -- 3302
			self.scavT = 0 -- 3303
		end -- 3303
		return -- 3305
	end -- 3305
	local dx = p.x - self.scavX -- 3307
	local dist = math.abs(dx) -- 3308
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3309
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3310
	if not self.scavChase then -- 3310
		if visible then -- 3310
			self.scavSee = self.scavSee + 1 -- 3313
			if self.scavSee >= 24 then -- 3313
				self.scavChase = true -- 3315
				self.scavState = "chase" -- 3316
				self.scavTargetX = p.x -- 3317
				self:flashSet("他看见你了", 1.2) -- 3318
			end -- 3318
		else -- 3318
			self.scavSee = 0 -- 3321
		end -- 3321
		return -- 3323
	end -- 3323
	if hidden then -- 3323
		self.scavSee = 0 -- 3327
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3328
		self.scavT = self.scavT - 1 -- 3329
		if self.scavT <= 0 then -- 3329
			self.scavChase = false -- 3331
			self.scavState = "patrol" -- 3332
			self:flashSet("他失去了目标", 1) -- 3333
		end -- 3333
		return -- 3335
	end -- 3335
	local dir = p.x > self.scavX and 1 or -1 -- 3338
	self.scavX = self.scavX + dir * 96 / 60 -- 3339
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3339
		self:caught() -- 3341
		return -- 3342
	end -- 3342
end -- 3292
function Play.prototype.insideBurrow(self) -- 3346
	local p = self.player -- 3347
	local roof = FOREST_BURROW -- 3348
	local x = p.x - self.ox -- 3349
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3350
end -- 3346
function Play.prototype.stepDog(self, dt) -- 3356
	local ____temp_101 -- 3357
	if self.room.story == nil then -- 3357
		____temp_101 = nil -- 3357
	else -- 3357
		____temp_101 = self.room.story.dog -- 3357
	end -- 3357
	local dog = ____temp_101 -- 3357
	if dog == nil then -- 3357
		return -- 3359
	end -- 3359
	local p = self.player -- 3361
	local ox = self.ox -- 3362
	local dist = math.abs(p.x - self.dogX) -- 3363
	local inBurrowCover = self:insideBurrow() -- 3364
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3365
	local sheltered = inBurrowCover or inBrushCover -- 3369
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3370
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3371
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3372
	if self.dogState == "patrol" then -- 3372
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3374
		if self.dogX < dog.x0 then -- 3374
			self.dogX = dog.x0 -- 3376
			self.dogDir = 1 -- 3377
		elseif self.dogX > dog.x1 then -- 3377
			self.dogX = dog.x1 -- 3379
			self.dogDir = -1 -- 3380
		end -- 3380
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3382
		local twigOffsets = {235, 455, 865, 1115} -- 3383
		local nearTwig = false -- 3384
		local ti = 0 -- 3385
		do -- 3385
			ti = 0 -- 3386
			while ti < #twigOffsets do -- 3386
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3386
					nearTwig = true -- 3388
					break -- 3389
				end -- 3389
				ti = ti + 1 -- 3386
			end -- 3386
		end -- 3386
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3392
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3392
			self.dogState = "ear" -- 3394
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3395
			self.dogTargetX = p.x -- 3396
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3397
		end -- 3397
		return -- 3399
	end -- 3399
	if self.dogState == "ear" then -- 3399
		if sheltered then -- 3399
			self.dogState = "sniff" -- 3403
			self.dogT = 45 -- 3404
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3405
			return -- 3406
		end -- 3406
		self.dogT = self.dogT - 1 -- 3408
		if self.dogT <= 0 then -- 3408
			self.dogState = "chase" -- 3410
			self.dogTargetX = p.x -- 3411
			self:flashSet("狗追来了", 1.4) -- 3412
		end -- 3412
		return -- 3414
	end -- 3414
	if self.dogState == "chase" then -- 3414
		local dir = p.x > self.dogX and 1 or -1 -- 3417
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3418
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3418
			self:caught() -- 3420
			self.dogState = "sniff" -- 3421
			self.dogT = 60 -- 3422
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3422
			self.dogState = "sniff" -- 3424
			self.dogT = 60 -- 3425
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3426
		end -- 3426
		return -- 3428
	end -- 3428
	if self.dogState == "sniff" then -- 3428
		self.dogT = self.dogT - 1 -- 3431
		if self.dogT <= 0 then -- 3431
			self.dogState = "back" -- 3433
		end -- 3433
		return -- 3435
	end -- 3435
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3438
	self.dogX = self.dogX + dir * dog.speed * dt -- 3439
	if math.abs(self.dogX - dog.x0) < 2 then -- 3439
		self.dogX = dog.x0 -- 3441
		self.dogState = "patrol" -- 3442
	end -- 3442
end -- 3356
function Play.prototype.stepForestRoute(self) -- 3447
	local p = self.player -- 3448
	local ox = self.ox -- 3449
	if self.forestPath == "" then -- 3449
		if self:insideBurrow() then -- 3449
			self.forestPath = "burrow" -- 3452
			self.run.story.segments.forest_burrow = true -- 3453
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3454
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3455
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3455
			self.forestPath = "ditch" -- 3457
			self.run.story.segments.forest_ditch = true -- 3458
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3459
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3460
		end -- 3460
	end -- 3460
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3460
		self.waterSeen = true -- 3464
		self.run.story.segments.water_lantern = true -- 3465
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3466
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3467
	end -- 3467
end -- 3447
function Play.prototype.caught(self) -- 3471
	self.caughtT = 1 -- 3472
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3473
end -- 3471
function Play.prototype.recoverFromCaught(self) -- 3477
	local p = self.player -- 3478
	p.x = self.ox + 140 -- 3479
	p.y = 0 -- 3480
	p.vy = 0 -- 3481
	p.vx = 0 -- 3482
	p.onGround = true -- 3483
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3483
		self.scavX = self.room.scavenger.x0 -- 3485
		self.scavState = "patrol" -- 3486
		self.scavSee = 0 -- 3487
		self.scavChase = false -- 3488
		self.scavT = 0 -- 3489
	end -- 3489
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3489
		self.dogX = self.room.story.dog.x0 -- 3492
		self.dogState = "patrol" -- 3493
		self.dogT = 0 -- 3494
	end -- 3494
	self.cam.x = p.x -- 3496
	self.cam.y = p.y + CAM_LOOK_UP -- 3497
	self:flashSet("回到安全点", 1.2) -- 3498
end -- 3477
function Play.prototype.updateGate(self) -- 3502
	if self.room.key ~= "checkpoint" then -- 3502
		self.gateOpen = false -- 3504
		return -- 3505
	end -- 3505
	local function inZone(x) -- 3507
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3507
	end -- 3507
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3508
end -- 3502
function Play.prototype.addItem(self, kind) -- 3514
	local inv = self.run.inventory -- 3515
	if kind == "shield" then -- 3515
		if inv.shield >= TOOL_CAP then -- 3515
			return false -- 3518
		end -- 3518
		inv.shield = inv.shield + 1 -- 3520
		return true -- 3521
	end -- 3521
	if kind == "wedge" then -- 3521
		if inv.wedge >= CONSUMABLE_CAP then -- 3521
			return false -- 3525
		end -- 3525
		inv.wedge = inv.wedge + 1 -- 3527
		return true -- 3528
	end -- 3528
	if kind == "ammo" then -- 3528
		if inv.ammo >= CONSUMABLE_CAP then -- 3528
			return false -- 3532
		end -- 3532
		inv.ammo = inv.ammo + 1 -- 3534
		return true -- 3535
	end -- 3535
	if kind == "scrap" then -- 3535
		inv.scrap = inv.scrap + 1 -- 3539
		return true -- 3540
	end -- 3540
	if kind == "wood" then -- 3540
		inv.wood = inv.wood + 1 -- 3543
		return true -- 3544
	end -- 3544
	if kind == "bell" then -- 3544
		inv.bell = inv.bell + 1 -- 3547
		return true -- 3548
	end -- 3548
	if kind == "pass" then -- 3548
		inv.pass = inv.pass + 1 -- 3551
		return true -- 3552
	end -- 3552
	if kind == "quickbelt" then -- 3552
		inv.quickbelt = inv.quickbelt + 1 -- 3555
		return true -- 3556
	end -- 3556
	return false -- 3558
end -- 3514
function Play.prototype.findBox(self, id) -- 3561
	local i = 0 -- 3562
	do -- 3562
		i = 0 -- 3563
		while i < #self.boxes do -- 3563
			if self.boxes[i + 1].id == id then -- 3563
				return self.boxes[i + 1] -- 3565
			end -- 3565
			i = i + 1 -- 3563
		end -- 3563
	end -- 3563
	return nil -- 3568
end -- 3561
function Play.prototype.findWedgeTarget(self) -- 3572
	local best = nil -- 3573
	local bestD = 0 -- 3574
	local i = 0 -- 3575
	do -- 3575
		i = 0 -- 3576
		while i < #self.boxes do -- 3576
			do -- 3576
				local b = self.boxes[i + 1] -- 3577
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3577
					goto __continue544 -- 3579
				end -- 3579
				if not self:nearBox(b, 26) then -- 3579
					goto __continue544 -- 3582
				end -- 3582
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3584
				if best == nil or d < bestD then -- 3584
					best = b -- 3586
					bestD = d -- 3587
				end -- 3587
			end -- 3587
			::__continue544:: -- 3587
			i = i + 1 -- 3576
		end -- 3576
	end -- 3576
	return best -- 3590
end -- 3572
function Play.prototype.stepCraft(self, input) -- 3598
	local inv = self.run.inventory -- 3599
	local required = math.max( -- 3600
		6, -- 3600
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3600
	) -- 3600
	if self.craftT > 0 then -- 3600
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3600
			self.craftT = 0 -- 3604
			self:flashSet("制作中断", 0.8) -- 3605
			return true -- 3606
		end -- 3606
		self.craftT = self.craftT + 1 -- 3608
		if self.craftT >= required then -- 3608
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3608
				inv.scrap = inv.scrap - 1 -- 3611
				inv.wedge = inv.wedge + 1 -- 3612
				self:flashSet("制得木楔", 1.2) -- 3613
				self:log("制木楔") -- 3614
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3615
			end -- 3615
			self.craftT = 0 -- 3617
		end -- 3617
		return true -- 3619
	end -- 3619
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3619
		self.craftT = 1 -- 3622
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3623
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3624
		return true -- 3625
	end -- 3625
	return false -- 3627
end -- 3598
function Play.prototype.nearBox(self, b, reach) -- 3630
	local p = self.player -- 3631
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3632
end -- 3630
function Play.prototype.findInteract(self) -- 3638
	local p = self.player -- 3639
	local best = nil -- 3640
	local bestD = 1000000000 -- 3641
	local i = 0 -- 3642
	do -- 3642
		i = 0 -- 3643
		while i < #self.boxes do -- 3643
			do -- 3643
				local b = self.boxes[i + 1] -- 3644
				if b.interact == nil or b.broken == true then -- 3644
					goto __continue557 -- 3646
				end -- 3646
				if not self:nearBox(b, b.interact.reach or 27) then -- 3646
					goto __continue557 -- 3649
				end -- 3649
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3651
				if d < bestD then -- 3651
					bestD = d -- 3653
					best = b -- 3654
				end -- 3654
			end -- 3654
			::__continue557:: -- 3654
			i = i + 1 -- 3643
		end -- 3643
	end -- 3643
	return best -- 3657
end -- 3638
function Play.prototype.stepCampaign(self, dt, input) -- 3661
	local wr = self.room -- 3662
	local p = self.player -- 3663
	if self.reloadT > 0 then -- 3663
		self.reloadT = self.reloadT - 1 -- 3665
	end -- 3665
	if self.bracedShield ~= nil then -- 3665
		self.bracedShield.x = p.x + p.facing * 26 -- 3669
		self.bracedShield.y = p.y -- 3670
		local shBox = __TS__ArrayFind( -- 3671
			self.boxes, -- 3671
			function(____, b) return b.id == "braced_shield" end -- 3671
		) -- 3671
		if shBox ~= nil then -- 3671
			shBox.x0 = self.bracedShield.x - 15 -- 3673
			shBox.x1 = self.bracedShield.x + 15 -- 3674
			shBox.y0 = self.bracedShield.y -- 3675
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3676
		end -- 3676
	end -- 3676
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3676
		self.run.route = "drygoods" -- 3682
		self.run.joined = false -- 3683
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3684
		self:log("转布行线") -- 3685
	end -- 3685
	if wr.key == "escort3" then -- 3685
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3690
		if nearBench and input.interact.pressed then -- 3690
			self:openCraftBench() -- 3692
			return -- 3693
		end -- 3693
		local ____temp_104 = self.storyRoute == "soldier" -- 3695
		if ____temp_104 then -- 3695
			local ____opt_102 = self.run.story.talents -- 3695
			____temp_104 = (____opt_102 and ____opt_102.deferred) == true -- 3695
		end -- 3695
		if ____temp_104 and p.x >= wr.minX + 940 then -- 3695
			self:triggerDeferredEscort3Draft() -- 3696
		end -- 3696
	end -- 3696
	local i = 0 -- 3700
	do -- 3700
		i = 0 -- 3701
		while i < #self.pickups do -- 3701
			do -- 3701
				local pk = self.pickups[i + 1] -- 3702
				if self.run.taken[pk.id] == true then -- 3702
					goto __continue571 -- 3704
				end -- 3704
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3706
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3707
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3707
					if not self:addItem(pk.kind) then -- 3707
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3711
						self:log("满包拒绝 " .. pk.kind) -- 3712
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3713
						goto __continue571 -- 3714
					end -- 3714
					self.run.taken[pk.id] = true -- 3716
					self:flashSet("拾取 " .. pk.label, 1) -- 3717
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3718
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3719
				end -- 3719
			end -- 3719
			::__continue571:: -- 3719
			i = i + 1 -- 3701
		end -- 3701
	end -- 3701
	self.calmConsumed = false -- 3723
	local ____temp_110 = self.partner.alive and self.run.joined -- 3724
	if ____temp_110 then -- 3724
		local ____opt_105 = self.room.campaign -- 3724
		local ____temp_109 = (____opt_105 and ____opt_105.chapter) == "S" -- 3725
		if not ____temp_109 then -- 3725
			local ____opt_107 = self.room.campaign -- 3725
			____temp_109 = (____opt_107 and ____opt_107.chapter) == "C" -- 3725
		end -- 3725
		____temp_110 = ____temp_109 -- 3724
	end -- 3724
	if ____temp_110 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3724
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3727
		local hadK1 = self.escort.knock1 -- 3728
		local hadK2 = self.escort.knock2 -- 3729
		self.calmConsumed = self.escort:update( -- 3730
			input, -- 3730
			p.x, -- 3730
			p.facing, -- 3730
			self.partner.x, -- 3730
			dist -- 3730
		) -- 3730
		if not hadK1 and self.escort.knock1 then -- 3730
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3732
		end -- 3732
		if not hadK2 and self.escort.knock2 then -- 3732
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3735
		end -- 3735
		self.partner.crouch = self.escort.crouchPose -- 3737
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3738
	end -- 3738
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3738
		self:campaignInteract() -- 3741
	end -- 3741
	self:stepCampaignCart(dt, input) -- 3743
	self:stepCampaignGoal() -- 3744
	self:campaignCheckpoint() -- 3745
end -- 3661
function Play.prototype.campaignCheckpoint(self) -- 3749
	local i = 0 -- 3750
	do -- 3750
		i = 0 -- 3751
		while i < #self.room.marks do -- 3751
			do -- 3751
				local m = self.room.marks[i + 1] -- 3752
				if m.kind ~= 0 then -- 3752
					goto __continue581 -- 3754
				end -- 3754
				local dx = self.player.x - m.x -- 3756
				local dy = self.player.y - m.y -- 3757
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3757
					self.checkpoint = m.x -- 3759
					self:captureCheckpoint(m.x) -- 3760
					self:flashSet("检查点", 1) -- 3761
				end -- 3761
			end -- 3761
			::__continue581:: -- 3761
			i = i + 1 -- 3751
		end -- 3751
	end -- 3751
end -- 3749
function Play.prototype.campaignInteract(self) -- 3767
	local b = self:findInteract() -- 3768
	if b ~= nil then -- 3768
		self:useInteract(b) -- 3770
		return -- 3771
	end -- 3771
	local inv = self.run.inventory -- 3773
	if inv.wedge > 0 then -- 3773
		local w = self:findWedgeTarget() -- 3775
		if w ~= nil then -- 3775
			local ____opt_111 = w.breakable -- 3775
			local extraHp = (____opt_111 and ____opt_111.wedgeHp or 1) + self:talentRank("salvage") -- 3777
			if w.breakable ~= nil then -- 3777
				local ____w_breakable_113, ____hp_114 = w.breakable, "hp" -- 3777
				____w_breakable_113[____hp_114] = ____w_breakable_113[____hp_114] + extraHp -- 3779
			end -- 3779
			inv.wedge = inv.wedge - 1 -- 3781
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3782
			self:flashSet( -- 3784
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3784
				1.2 -- 3784
			) -- 3784
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3785
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3786
			return -- 3787
		end -- 3787
		if self:isEscortRoom() then -- 3787
			local p = self.player -- 3790
			local wx = math.max( -- 3791
				self.room.minX + 64, -- 3791
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3791
			) -- 3791
			local hp = 1 + self:talentRank("salvage") -- 3792
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3793
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3794
			local ____self_boxes_115 = self.boxes -- 3794
			____self_boxes_115[#____self_boxes_115 + 1] = { -- 3795
				x0 = wx - 12, -- 3796
				x1 = wx + 12, -- 3797
				y0 = p.y, -- 3798
				y1 = p.y + 48, -- 3799
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3800
				label = "立起的木楔掩体", -- 3801
				id = wid, -- 3802
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3803
			} -- 3803
			inv.wedge = inv.wedge - 1 -- 3805
			self:flashSet( -- 3806
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3806
				1.2 -- 3806
			) -- 3806
			self:log("立木楔掩体") -- 3807
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3808
			return -- 3809
		end -- 3809
	end -- 3809
	if inv.ammo > 0 and self.reloadT > 0 then -- 3809
		self.reloadT = 0 -- 3814
		self:closeReloadPuzzle() -- 3815
		inv.ammo = inv.ammo - 1 -- 3816
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3817
		self:log("用备用弹包") -- 3818
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3819
		return -- 3820
	end -- 3820
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3822
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3822
		local p = self.player -- 3826
		local shHp = 1 + self:talentRank("salvage") -- 3827
		self.bracedShield = { -- 3828
			x = p.x + p.facing * 26, -- 3828
			y = p.y, -- 3828
			w = 30, -- 3828
			h = 64, -- 3828
			hp = shHp -- 3828
		} -- 3828
		local ____self_boxes_116 = self.boxes -- 3828
		____self_boxes_116[#____self_boxes_116 + 1] = { -- 3829
			x0 = self.bracedShield.x - 15, -- 3830
			x1 = self.bracedShield.x + 15, -- 3830
			y0 = p.y, -- 3831
			y1 = p.y + 64, -- 3831
			depth = {min = -46, max = 46}, -- 3831
			label = "架起的残盾", -- 3831
			id = "braced_shield", -- 3831
			soft = true -- 3832
		} -- 3832
		inv.shield = inv.shield - 1 -- 3834
		self:flashSet( -- 3835
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3835
			1.2 -- 3835
		) -- 3835
		self:log("架残盾") -- 3836
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3837
		return -- 3838
	end -- 3838
	if inv.pass > 0 and self.run.joined == false then -- 3838
		inv.pass = inv.pass - 1 -- 3841
		self.run.joined = true -- 3842
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3843
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3844
		return -- 3845
	end -- 3845
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3847
end -- 3767
function Play.prototype.useInteract(self, b) -- 3850
	local kind = b.interact == nil and "" or b.interact.kind -- 3851
	local wr = self.room -- 3852
	if kind == "open_board" then -- 3852
		b.broken = true -- 3854
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3855
		for ____, cover in ipairs(self.boxes) do -- 3856
			if cover.id == "s2_board_cover" then -- 3856
				cover.broken = false -- 3858
				cover.hidden = false -- 3859
			end -- 3859
		end -- 3859
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3862
		self.run.joined = true -- 3863
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3864
		self:log("放下窗板") -- 3865
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3866
		return -- 3867
	end -- 3867
	if kind == "lower_curtain" then -- 3867
		for ____, curtain in ipairs(self.boxes) do -- 3870
			if curtain.id == "c2_curtain" then -- 3870
				curtain.broken = false -- 3872
				curtain.hidden = false -- 3873
			end -- 3873
		end -- 3873
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3876
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3877
		self:log("放下木帘") -- 3878
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3879
		return -- 3880
	end -- 3880
	if kind == "raise_latch" then -- 3880
		if wr.key == "c2-granary" and not self.cartDocked then -- 3880
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3884
			return -- 3885
		end -- 3885
		b.broken = true -- 3887
		self.objectiveDone = true -- 3888
		if wr.key == "c1-yard" then -- 3888
			self.run.c1Latch = true -- 3891
			self.run.joined = true -- 3892
			for ____, door in ipairs(self.boxes) do -- 3893
				if door.id == "c1_door" then -- 3893
					door.broken = true -- 3895
				end -- 3895
			end -- 3895
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3898
		else -- 3898
			self.run.c2Latch = true -- 3900
			self.run.joined = true -- 3901
		end -- 3901
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3903
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3904
		self:log("抬闩") -- 3905
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3906
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3907
	end -- 3907
end -- 3850
function Play.prototype.stepCampaignCart(self, dt, input) -- 3912
	local wr = self.room -- 3913
	local c = wr.cart -- 3914
	if c.bodyW <= 0 then -- 3914
		return -- 3916
	end -- 3916
	local p = self.player -- 3918
	local handleX = self.cartAxle + c.handleOffset -- 3919
	if not self.gripping then -- 3919
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3919
			self.gripping = true -- 3923
			self:flashSet("握住车柄 · 往右推车", 1) -- 3924
		end -- 3924
		return -- 3926
	end -- 3926
	if input.interact.pressed then -- 3926
		self.gripping = false -- 3929
		self:flashSet("松手", 0.5) -- 3930
		return -- 3931
	end -- 3931
	if not self.cartDocked then -- 3931
		if input.moveX ~= 0 and not self:stuckCart() then -- 3931
			self.cartAxle = math.max( -- 3935
				c.startX, -- 3935
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3935
			) -- 3935
		end -- 3935
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3935
			self.cartExposed = true -- 3940
			local gun = nil -- 3941
			local gi = 0 -- 3942
			do -- 3942
				gi = 0 -- 3943
				while gi < #self.enemies do -- 3943
					local e = self.enemies[gi + 1] -- 3944
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3944
						gun = e -- 3946
						break -- 3947
					end -- 3947
					gi = gi + 1 -- 3943
				end -- 3943
			end -- 3943
			if gun ~= nil then -- 3943
				self:campaignEnemyFire(gun) -- 3951
			end -- 3951
		end -- 3951
		p.x = self.cartAxle + c.handleOffset -- 3954
		p.y = c.baseY -- 3955
		p.depth = c.depth or 0 -- 3956
		p.vx = 0 -- 3957
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3957
			self.cartAxle = c.endX -- 3959
			self.cartDocked = true -- 3960
			self.gripping = false -- 3961
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3962
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3963
			self:flashSet("车轮入窝", 1.2) -- 3964
			self:log("车轮入窝") -- 3965
		end -- 3965
	end -- 3965
end -- 3912
function Play.prototype.stuckCart(self) -- 3971
	local i = 0 -- 3972
	do -- 3972
		i = 0 -- 3973
		while i < #self.boxes do -- 3973
			do -- 3973
				local b = self.boxes[i + 1] -- 3974
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3974
					goto __continue624 -- 3976
				end -- 3976
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3978
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3978
					return true -- 3980
				end -- 3980
			end -- 3980
			::__continue624:: -- 3980
			i = i + 1 -- 3973
		end -- 3973
	end -- 3973
	return false -- 3983
end -- 3971
function Play.prototype.stepCampaignGoal(self) -- 3987
	local wr = self.room -- 3988
	local c = wr.campaign -- 3989
	if c == nil then -- 3989
		return -- 3991
	end -- 3991
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 3991
		self.objectiveDone = true -- 3994
	end -- 3994
	if c.goal == "reach_exit" then -- 3994
		self.objectiveDone = true -- 3997
	end -- 3997
	if not self.objectiveDone then -- 3997
		return -- 4000
	end -- 4000
	local p = self.player -- 4002
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4003
	if p.x < c.exitX or not partnerOk then -- 4003
		return -- 4005
	end -- 4005
	if self.run.story.segments[wr.key] ~= true then -- 4005
		self.run.story.segments[wr.key] = true -- 4009
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4010
	end -- 4010
	if wr.key == "escort5" then -- 4010
		self.escortDone = true -- 4014
		self.run.story.escortDone = true -- 4015
	end -- 4015
	if c.next ~= nil and c.next ~= "" then -- 4015
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4018
		self:flashSet("过关 · " .. c.next, 1.2) -- 4019
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4019
		self:requestRoom("gate", "军粮棚出口") -- 4022
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4023
	elseif not self.run.finished then -- 4023
		self.run.finished = true -- 4025
		self:flashSet( -- 4026
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4026
			2 -- 4026
		) -- 4026
		self:log("军粮棚清完 · 回城门") -- 4027
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4028
	end -- 4028
end -- 3987
function Play.prototype.stepCampaignPartner(self, dt) -- 4033
	local a = self.partner -- 4034
	local wr = self.room -- 4035
	local cp = wr.companion -- 4036
	if not a.alive then -- 4036
		return -- 4038
	end -- 4038
	local p = self.player -- 4040
	if self.craftBench.active then -- 4040
		a.vx = 0 -- 4043
		return -- 4044
	end -- 4044
	local wait = false -- 4046
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4047
	local targetDepth = p.depth -- 4048
	if self.run.joined == false then -- 4048
		wait = true -- 4050
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4051
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4052
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4052
		wait = true -- 4054
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4055
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4056
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4056
		wait = true -- 4058
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4059
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4060
	end -- 4060
	local bypass = cp and cp.groundBypass -- 4062
	if bypass ~= nil then -- 4062
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4062
			targetX = math.min( -- 4066
				targetX, -- 4066
				math.max(a.x, p.x - 52) -- 4066
			) -- 4066
		end -- 4066
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4068
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4071
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4072
		local lastDepth = a.depth -- 4073
		local lastX = a.x -- 4074
		a.h = CHILD_H -- 4075
		a.crouch = false -- 4076
		self:slideDepth( -- 4077
			a, -- 4077
			math.max( -- 4077
				-depthStep, -- 4077
				math.min(depthStep, walkDepth - lastDepth) -- 4077
			) -- 4077
		) -- 4077
		local dx = targetX - a.x -- 4078
		if math.abs(dx) > (wait and 18 or 74) then -- 4078
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4080
			a.facing = dx > 0 and 1 or -1 -- 4081
			self:slideX( -- 4082
				a, -- 4082
				a.facing * math.min( -- 4082
					math.abs(dx), -- 4082
					speed * dt -- 4082
				) -- 4082
			) -- 4082
		end -- 4082
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4084
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4085
		self:fallY(a, dt) -- 4086
		return -- 4087
	end -- 4087
	if self.partnerStuck > 0.3 then -- 4087
		a.x = a.x + a.facing * 44 -- 4091
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4092
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4093
		self.partnerLaneHold = 1.1 -- 4094
		self.partnerStuck = 0 -- 4095
	end -- 4095
	if self.partnerLaneHold > 0 then -- 4095
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4098
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4099
	end -- 4099
	local dx = targetX - a.x -- 4101
	local stopTol = wait and 18 or 74 -- 4102
	if math.abs(dx) > stopTol then -- 4102
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4104
		local before = a.x -- 4105
		a.vx = dx > 0 and speed or -speed -- 4106
		a.facing = dx > 0 and 1 or -1 -- 4107
		self:slideX(a, a.vx * dt) -- 4108
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4108
			a.vy = CHILD_JUMP -- 4111
			a.onGround = false -- 4112
		end -- 4112
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4114
	else -- 4114
		a.vx = 0 -- 4116
		self.partnerStuck = 0 -- 4117
	end -- 4117
	local dz = targetDepth - a.depth -- 4119
	if math.abs(dz) > 6 then -- 4119
		local step = math.max( -- 4121
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4121
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4121
		) -- 4121
		a.depth = a.depth + step -- 4122
	end -- 4122
	a.depthSpeed = 0 -- 4124
	a.h = CHILD_H -- 4125
	a.crouch = false -- 4126
	self:fallY(a, dt) -- 4127
end -- 4033
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4131
	local p = self.player -- 4132
	local i = 0 -- 4133
	do -- 4133
		i = 0 -- 4134
		while i < #self.enemies and not self.escortFailed do -- 4134
			do -- 4134
				local e = self.enemies[i + 1] -- 4135
				if e.kind == "target" then -- 4135
					if not e.alive then -- 4135
						if e.hitT > 0 then -- 4135
							e.hitT = e.hitT - dt -- 4140
						end -- 4140
						if e.hitT <= 0 then -- 4140
							e.alive = true -- 4143
							e.hitT = 0 -- 4144
						end -- 4144
					end -- 4144
					goto __continue655 -- 4147
				end -- 4147
				if not e.alive then -- 4147
					goto __continue655 -- 4150
				end -- 4150
				if e.kind == "breaker" then -- 4150
					self:stepBreaker(e, dt) -- 4153
					goto __continue655 -- 4154
				end -- 4154
				if e.kind == "shield" then -- 4154
					self:stepShield(e, dt, input) -- 4157
					goto __continue655 -- 4158
				end -- 4158
				local dx = e.x - p.x -- 4161
				if not e.awake then -- 4161
					if math.abs(dx) > 520 then -- 4161
						goto __continue655 -- 4164
					end -- 4164
					e.awake = true -- 4166
					e.fireCd = 48 -- 4167
					goto __continue655 -- 4168
				end -- 4168
				if math.abs(dx) > ENEMY_RANGE then -- 4168
					goto __continue655 -- 4171
				end -- 4171
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4171
					goto __continue655 -- 4176
				end -- 4176
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4176
					goto __continue655 -- 4179
				end -- 4179
				if self:blockedShot(e, p) then -- 4179
					if e.warnT > 0 then -- 4179
						e.warnT = 0 -- 4185
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4186
					end -- 4186
					goto __continue655 -- 4188
				end -- 4188
				if e.warnT > 0 then -- 4188
					e.warnT = e.warnT - 1 -- 4191
					if e.warnT <= 0 then -- 4191
						self:campaignEnemyFire(e) -- 4193
					end -- 4193
				elseif e.fireCd > 0 then -- 4193
					e.fireCd = e.fireCd - 1 -- 4196
					if e.fireCd <= 0 then -- 4196
						e.warnT = WARN_TICKS -- 4198
					end -- 4198
				else -- 4198
					e.fireCd = 40 -- 4201
				end -- 4201
			end -- 4201
			::__continue655:: -- 4201
			i = i + 1 -- 4134
		end -- 4134
	end -- 4134
end -- 4131
function Play.prototype.blockedShot(self, e, p) -- 4207
	local eDepth = e.depth or 0 -- 4208
	local ex = e.x -- 4209
	local ey = e.y + e.h * 0.62 -- 4211
	local px = p.x -- 4212
	local py = p.y + p.h * 0.55 -- 4213
	local dx = px - ex -- 4214
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4215
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4216
	if len < 0.01 then -- 4216
		return false -- 4218
	end -- 4218
	local ray = { -- 4222
		x = ex, -- 4223
		y = ey, -- 4223
		dx = dx / len, -- 4224
		dy = (py - ey) / len, -- 4224
		depth = eDepth, -- 4225
		dDepth = (p.depth - eDepth) / len -- 4225
	} -- 4225
	local best = -1 -- 4227
	local j = 0 -- 4228
	do -- 4228
		j = 0 -- 4229
		while j < #self.boxes do -- 4229
			do -- 4229
				local b = self.boxes[j + 1] -- 4230
				if b.broken == true or b.passable == true or b.hidden == true then -- 4230
					goto __continue678 -- 4232
				end -- 4232
				if b.id == "braced_shield" then -- 4232
					goto __continue678 -- 4237
				end -- 4237
				local t = hitBox(ray, b) -- 4239
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4239
					best = t -- 4243
				end -- 4243
			end -- 4243
			::__continue678:: -- 4243
			j = j + 1 -- 4229
		end -- 4229
	end -- 4229
	return best >= 0 -- 4246
end -- 4207
function Play.prototype.campaignEnemyFire(self, e) -- 4249
	local p = self.player -- 4250
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4251
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4251
		local ____self_bracedShield_121, ____hp_122 = self.bracedShield, "hp" -- 4251
		____self_bracedShield_121[____hp_122] = ____self_bracedShield_121[____hp_122] - 1 -- 4253
		if self.bracedShield.hp <= 0 then -- 4253
			self.boxes = __TS__ArrayFilter( -- 4255
				self.boxes, -- 4255
				function(____, b) return b.id ~= "braced_shield" end -- 4255
			) -- 4255
			self.bracedShield = nil -- 4256
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4257
		else -- 4257
			self:flashSet( -- 4259
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4259
				1 -- 4259
			) -- 4259
		end -- 4259
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4261
		return -- 4262
	end -- 4262
	if self:blockedShot(e, p) then -- 4262
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4265
		return -- 4266
	end -- 4266
	local cover = self:blockedByCover(e, p) -- 4268
	if cover ~= nil and self.coverHug then -- 4268
		self.coveredFlash = 0.5 -- 4270
		self:flashSet("掩体挡下", 0.6) -- 4271
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4272
		return -- 4277
	end -- 4277
	if self.invulnT > 0 then -- 4277
		return -- 4280
	end -- 4280
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4282
	self.craftT = 0 -- 4283
	self.hp = self.hp - 1 -- 4284
	self:emit("actorHit", { -- 4285
		target = "player", -- 4285
		amount = 1, -- 4285
		hp = self.hp, -- 4285
		maxHp = self.maxHp, -- 4285
		enemyX = e.x -- 4285
	}) -- 4285
	self:flashSet( -- 4286
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4286
		0.8 -- 4286
	) -- 4286
	if self.hp <= 0 then -- 4286
		self:campaignFailed() -- 4288
	end -- 4288
end -- 4249
function Play.prototype.stepShield(self, e, dt, input) -- 4293
	local p = self.player -- 4294
	local dx = p.x - e.x -- 4295
	local adx = math.abs(dx) -- 4296
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4299
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4300
	if adx > 44 then -- 4300
		local before = e.x -- 4302
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4303
		local nextX = math.max( -- 4304
			self.room.minX + 16, -- 4304
			math.min(self.room.maxX - 16, e.x + stepX) -- 4304
		) -- 4304
		if not self:enemyBlockedAtX(e, nextX) then -- 4304
			e.x = nextX -- 4306
		end -- 4306
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4306
			e.depth = math.max( -- 4310
				-32, -- 4310
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4310
			) -- 4310
		end -- 4310
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4310
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4315
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4316
		if not rollDodges and self.invulnT <= 0 then -- 4316
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4318
			self.craftT = 0 -- 4319
			self.hp = self.hp - 1 -- 4320
			self:emit("actorHit", { -- 4321
				target = "player", -- 4321
				amount = 1, -- 4321
				hp = self.hp, -- 4321
				maxHp = self.maxHp, -- 4321
				enemyX = e.x -- 4321
			}) -- 4321
			self:flashSet( -- 4322
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4322
				0.8 -- 4322
			) -- 4322
			if self.hp <= 0 then -- 4322
				self:campaignFailed() -- 4324
				return -- 4325
			end -- 4325
		end -- 4325
		e.swingT = 70 -- 4328
	end -- 4328
	if (e.swingT or 0) > 0 then -- 4328
		e.swingT = (e.swingT or 0) - 1 -- 4331
	end -- 4331
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4331
		local dd = p.depth - (e.depth or 0) -- 4334
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4335
	end -- 4335
end -- 4293
function Play.prototype.stepBreaker(self, e, dt) -- 4340
	local p = self.player -- 4341
	if e.awake ~= true then -- 4341
		if math.abs(p.x - e.x) < 560 then -- 4341
			e.awake = true -- 4344
		else -- 4344
			return -- 4346
		end -- 4346
	end -- 4346
	local target = nil -- 4349
	local bestD = 1000000000 -- 4350
	local i = 0 -- 4351
	do -- 4351
		i = 0 -- 4352
		while i < #self.boxes do -- 4352
			do -- 4352
				local b = self.boxes[i + 1] -- 4353
				if b.breakable == nil or b.broken == true then -- 4353
					goto __continue705 -- 4355
				end -- 4355
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4357
				if d < bestD then -- 4357
					bestD = d -- 4359
					target = b -- 4360
				end -- 4360
			end -- 4360
			::__continue705:: -- 4360
			i = i + 1 -- 4352
		end -- 4352
	end -- 4352
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4363
	local dx = tx - e.x -- 4364
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4365
	if math.abs(dx) > reach then -- 4365
		local before = e.x -- 4367
		local nextX = math.max( -- 4368
			self.room.minX + 16, -- 4368
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4368
		) -- 4368
		if not self:enemyBlockedAtX(e, nextX) then -- 4368
			e.x = nextX -- 4370
		end -- 4370
		if math.abs(e.x - before) < 0.3 then -- 4370
			e.depth = math.max( -- 4373
				-32, -- 4373
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4373
			) -- 4373
		end -- 4373
	elseif (e.swingT or 0) <= 0 then -- 4373
		e.swingT = 64 -- 4376
		if target ~= nil then -- 4376
			self:damageProp(target, 2) -- 4378
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4378
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4381
			self.craftT = 0 -- 4382
			self.hp = self.hp - 1 -- 4383
			self:emit("actorHit", { -- 4384
				target = "player", -- 4384
				amount = 1, -- 4384
				hp = self.hp, -- 4384
				maxHp = self.maxHp, -- 4384
				enemyX = e.x -- 4384
			}) -- 4384
			self:flashSet("破障手近身", 0.8) -- 4385
			if self.hp <= 0 then -- 4385
				self:campaignFailed() -- 4387
				return -- 4388
			end -- 4388
		end -- 4388
	end -- 4388
	if (e.swingT or 0) > 0 then -- 4388
		e.swingT = (e.swingT or 0) - 1 -- 4393
	end -- 4393
end -- 4340
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4398
	local half = e.w * 0.5 -- 4399
	local d = e.depth or 0 -- 4400
	local i = 0 -- 4401
	do -- 4401
		i = 0 -- 4402
		while i < #self.boxes do -- 4402
			do -- 4402
				local b = self.boxes[i + 1] -- 4403
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4403
					goto __continue718 -- 4405
				end -- 4405
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4405
					goto __continue718 -- 4408
				end -- 4408
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4408
					return true -- 4411
				end -- 4411
			end -- 4411
			::__continue718:: -- 4411
			i = i + 1 -- 4402
		end -- 4402
	end -- 4402
	return false -- 4414
end -- 4398
function Play.prototype.campaignFailed(self) -- 4417
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4417
		if self.escortFailed then -- 4417
			return -- 4422
		end -- 4422
		if self.useEscortDeathSummary then -- 4422
			local story = self.run.story -- 4424
			local st = story.talents -- 4425
			local ranksCopy = { -- 4426
				vitality = st and st.ranks.vitality or 0, -- 4427
				guard = st and st.ranks.guard or 0, -- 4428
				stride = st and st.ranks.stride or 0, -- 4429
				focus = st and st.ranks.focus or 0, -- 4430
				push_force = st and st.ranks.push_force or 0, -- 4431
				echo_wide = st and st.ranks.echo_wide or 0, -- 4432
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4433
				salvage = st and st.ranks.salvage or 0 -- 4434
			} -- 4434
			local cleared = 0 -- 4436
			local segKeys = { -- 4437
				"escort1", -- 4437
				"escort2", -- 4437
				"escort3", -- 4437
				"escort4", -- 4437
				"escort5" -- 4437
			} -- 4437
			local si = 0 -- 4438
			do -- 4438
				si = 0 -- 4439
				while si < #segKeys do -- 4439
					if story.segments[segKeys[si + 1]] == true then -- 4439
						cleared = cleared + 1 -- 4441
					end -- 4441
					si = si + 1 -- 4439
				end -- 4439
			end -- 4439
			self.escortFailed = true -- 4444
			self.escortFailedTicks = 0 -- 4445
			self.talentModalActive = false -- 4446
			self.craftBench.active = false -- 4447
			self.reloadT = 0 -- 4448
			self:closeReloadPuzzle() -- 4449
			self.gripping = false -- 4450
			self.escortSummary = { -- 4451
				roomKey = self.room.key, -- 4452
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4453
				seed = st ~= nil and st.randomState or self.run.seed, -- 4454
				equippedWeapon = self.equippedWeapon, -- 4455
				segmentsCleared = cleared, -- 4456
				ranks = ranksCopy -- 4457
			} -- 4457
			self:resetEscortAttempt() -- 4459
			self:flashSet("折返山道 · 重整再赴", 2) -- 4460
			self:log("男主线折返 · 展示小结") -- 4461
			self:emit("campaignFailed", { -- 4462
				room = self.room.key, -- 4463
				hp = 0, -- 4463
				maxHp = self.maxHp, -- 4463
				reset = true, -- 4464
				to = "escort1", -- 4464
				route = self.storyRoute, -- 4464
				summary = true -- 4464
			}) -- 4464
			return -- 4466
		end -- 4466
		self:restartEscortRun() -- 4468
		return -- 4469
	end -- 4469
	local p = self.player -- 4471
	self.hp = self.maxHp -- 4472
	self.invulnT = INVULN_RESPAWN_TICKS -- 4473
	self.reloadT = 0 -- 4474
	self:closeReloadPuzzle() -- 4475
	self.gripping = false -- 4476
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4477
	self:log("被击倒") -- 4478
	p.x = self.room.minX + 90 -- 4479
	p.y = 0 -- 4480
	p.depth = 0 -- 4481
	p.vx = 0 -- 4482
	p.vy = 0 -- 4483
	p.onGround = true -- 4484
	p.rollT = 0 -- 4485
	self.partner.x = p.x - 50 -- 4486
	self.partner.y = 0 -- 4487
	self.partner.depth = 0 -- 4488
	self.cam.x = p.x -- 4489
	local i = 0 -- 4490
	do -- 4490
		i = 0 -- 4491
		while i < #self.enemies do -- 4491
			do -- 4491
				local e = self.enemies[i + 1] -- 4492
				if not e.alive then -- 4492
					goto __continue730 -- 4494
				end -- 4494
				e.x = e.homeX == nil and e.x or e.homeX -- 4496
				e.warnT = 0 -- 4497
				e.fireCd = 40 -- 4498
				e.swingT = 0 -- 4499
				e.awake = false -- 4500
			end -- 4500
			::__continue730:: -- 4500
			i = i + 1 -- 4491
		end -- 4491
	end -- 4491
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4502
end -- 4417
function Play.prototype.isEscortRoom(self) -- 4506
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4507
end -- 4506
function Play.prototype.confirmEscortRestart(self) -- 4511
	if not self.escortFailed then -- 4511
		return false -- 4513
	end -- 4513
	self:requestRoom("escort1", "男主线失败重开") -- 4515
	return true -- 4516
end -- 4511
function Play.prototype.restartEscortRun(self) -- 4520
	self:resetEscortAttempt() -- 4521
	self:requestRoom("escort1", "男主线失败重开") -- 4522
end -- 4520
function Play.prototype.resetEscortAttempt(self) -- 4530
	local story = self.run.story -- 4531
	local inv = self.run.inventory -- 4532
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4533
	local nextAttempt = prevAttempt + 1 -- 4534
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4535
	if vitBonus > 0 then -- 4535
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4537
		story.maxHp = self.maxHp -- 4538
	end -- 4538
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4540
	self.hp = self.maxHp -- 4541
	story.hp = self.maxHp -- 4542
	story.cp = nil -- 4543
	self.checkpointSnap = nil -- 4544
	story.carry = false -- 4545
	self.carryOn = false -- 4546
	story.craftedWeapon = "" -- 4547
	self.equippedWeapon = "standard_gun" -- 4548
	story.equippedWeapon = "standard_gun" -- 4549
	story.escortDone = false -- 4550
	self.escortDone = false -- 4551
	story.segments = {} -- 4552
	inv.wood = 0 -- 4553
	inv.bell = 0 -- 4554
	inv.scrap = 0 -- 4555
	inv.wedge = 0 -- 4556
	inv.ammo = 0 -- 4557
	inv.quickbelt = 0 -- 4558
	inv.shield = 0 -- 4559
	inv.pass = 0 -- 4560
	local taken = self.run.taken -- 4561
	local keys = __TS__ObjectKeys(taken) -- 4562
	local i = 0 -- 4563
	do -- 4563
		i = 0 -- 4564
		while i < #keys do -- 4564
			local k = keys[i + 1] -- 4565
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4565
				__TS__Delete(taken, k) -- 4567
			end -- 4567
			i = i + 1 -- 4564
		end -- 4564
	end -- 4564
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4570
	do -- 4570
		i = 0 -- 4571
		while i < #propKeys do -- 4571
			local pk = propKeys[i + 1] -- 4572
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4572
				__TS__Delete(self.run.props, pk) -- 4575
			end -- 4575
			i = i + 1 -- 4571
		end -- 4571
	end -- 4571
	self.bracedShield = nil -- 4578
	self.talentModalActive = false -- 4579
	self.run.joined = true -- 4580
	self.reloadT = 0 -- 4581
	self:closeReloadPuzzle() -- 4582
	self.gripping = false -- 4583
	self.sessionDirty = true -- 4584
	self:flashSet( -- 4585
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4585
		2 -- 4585
	) -- 4585
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4586
	if not self.useEscortDeathSummary then -- 4586
		self:emit("campaignFailed", { -- 4588
			room = self.room.key, -- 4589
			hp = 0, -- 4589
			maxHp = self.maxHp, -- 4589
			reset = true, -- 4590
			to = "escort1", -- 4590
			route = self.storyRoute, -- 4590
			attempt = nextAttempt -- 4590
		}) -- 4590
	end -- 4590
end -- 4530
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4596
	local i = 0 -- 4597
	do -- 4597
		i = 0 -- 4598
		while i < #self.enemies do -- 4598
			do -- 4598
				if i == skipIndex then -- 4598
					goto __continue747 -- 4600
				end -- 4600
				local e = self.enemies[i + 1] -- 4602
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4602
					goto __continue747 -- 4604
				end -- 4604
				e.awake = true -- 4606
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4607
				e.warnT = 0 -- 4608
			end -- 4608
			::__continue747:: -- 4608
			i = i + 1 -- 4598
		end -- 4598
	end -- 4598
end -- 4596
function Play.prototype.stepEnemies(self, dt, input) -- 4612
	local i = 0 -- 4613
	do -- 4613
		i = 0 -- 4614
		while i < #self.enemies do -- 4614
			local e = self.enemies[i + 1] -- 4615
			if e.hitT > 0 then -- 4615
				e.hitT = e.hitT - dt -- 4617
			end -- 4617
			i = i + 1 -- 4614
		end -- 4614
	end -- 4614
	if self.coveredFlash > 0 then -- 4614
		self.coveredFlash = self.coveredFlash - dt -- 4621
	end -- 4621
	if self.isCampaign then -- 4621
		self:stepCampaignEnemies(dt, input) -- 4624
		return -- 4625
	end -- 4625
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4625
		return -- 4629
	end -- 4629
	do -- 4629
		i = 0 -- 4631
		while i < #self.enemies do -- 4631
			do -- 4631
				local e = self.enemies[i + 1] -- 4632
				if not e.alive then -- 4632
					goto __continue758 -- 4634
				end -- 4634
				if e.warnT > 0 then -- 4634
					e.warnT = e.warnT - 1 -- 4637
					if e.warnT <= 0 then -- 4637
						self:enemyFire(e, input) -- 4639
					end -- 4639
					goto __continue758 -- 4641
				end -- 4641
				if e.fireCd > 0 then -- 4641
					e.fireCd = e.fireCd - 1 -- 4644
					if e.fireCd <= 0 then -- 4644
						e.warnT = WARN_TICKS -- 4646
					end -- 4646
				else -- 4646
					e.warnT = WARN_TICKS -- 4650
				end -- 4650
			end -- 4650
			::__continue758:: -- 4650
			i = i + 1 -- 4631
		end -- 4631
	end -- 4631
end -- 4612
function Play.prototype.enemyFire(self, e, input) -- 4656
	local p = self.player -- 4657
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4657
		self:flashSet("枪声响在远处", 0.4) -- 4659
		e.fireCd = FIRE_COOLDOWN -- 4660
		return -- 4661
	end -- 4661
	if self:blockedShot(e, p) then -- 4661
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4664
		e.fireCd = FIRE_COOLDOWN -- 4665
		return -- 4666
	end -- 4666
	local cover = self:blockedByCover(e, p) -- 4669
	local hugging = cover ~= nil -- 4670
	self.coverBlocking = hugging -- 4671
	local covered = hugging and input.cover.held -- 4672
	if covered then -- 4672
		self.coveredFlash = 0.5 -- 4674
		self:flashSet("掩体挡下", 0.5) -- 4675
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4676
		e.fireCd = FIRE_COOLDOWN -- 4681
		return -- 4682
	end -- 4682
	if self.invulnT > 0 then -- 4682
		e.fireCd = FIRE_COOLDOWN -- 4685
		return -- 4686
	end -- 4686
	self.invulnT = INVULN_HIT_TICKS -- 4688
	self.hp = self.hp - 1 -- 4689
	self:emit("actorHit", { -- 4690
		target = "player", -- 4690
		amount = 1, -- 4690
		hp = self.hp, -- 4690
		maxHp = self.maxHp, -- 4690
		enemyX = e.x -- 4690
	}) -- 4690
	self:flashSet( -- 4691
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4691
		0.7 -- 4691
	) -- 4691
	e.fireCd = FIRE_COOLDOWN -- 4692
	if self.hp <= 0 then -- 4692
		self:gateFailed() -- 4694
	end -- 4694
end -- 4656
function Play.prototype.blockedByCover(self, enemy, p) -- 4699
	local b = self:coverAt(p) -- 4700
	if b == nil then -- 4700
		return nil -- 4702
	end -- 4702
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4704
end -- 4699
function Play.prototype.gateFailed(self) -- 4708
	local ____temp_139 -- 4709
	if self.room.story == nil then -- 4709
		____temp_139 = nil -- 4709
	else -- 4709
		____temp_139 = self.room.story.gate -- 4709
	end -- 4709
	local g = ____temp_139 -- 4709
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4710
	self.hp = self.maxHp -- 4711
	self.gateTick = 0 -- 4712
	self.gateSpawned = 0 -- 4713
	self.enemies = {} -- 4714
	self.gateFailCount = self.gateFailCount + 1 -- 4715
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4717
	self.player.y = 0 -- 4718
	self.player.vy = 0 -- 4719
	self.player.depth = 0 -- 4720
	self.player.depthSpeed = 0 -- 4721
	self.player.onGround = true -- 4722
	self.player.crouch = false -- 4723
	self.player.h = SOLDIER_H -- 4724
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4725
	self.partner.y = 0 -- 4726
	self.partner.vy = 0 -- 4727
	self.partner.depth = 0 -- 4728
	self.partner.depthSpeed = 0 -- 4729
	self.partner.onGround = true -- 4730
	self.cam.x = self.player.x -- 4731
	self.phase = "gate-idle" -- 4732
	self.phaseTick = 0 -- 4733
	self.coverHug = false -- 4734
	self.coverBlocking = false -- 4735
	self.coverEntity = "" -- 4736
	self.gateNeedConfirm = true -- 4737
	self.gateRestartArmed = false -- 4738
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4739
end -- 4708
function Play.prototype.finishOutsideCart(self) -- 4743
	self.redCartMemoryT = 30 -- 4744
	if self.run.story ~= nil then -- 4744
		self.run.story.segments.outside_cart = true -- 4746
		self.run.story.segments.outside_memory = true -- 4747
	end -- 4747
	self.sessionDirty = true -- 4749
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4750
end -- 4743
function Play.prototype.stepInteract(self, dt, input) -- 4753
	local p = self.player -- 4754
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4755
	local calmUsed = self.calmConsumed -- 4756
	self.calmConsumed = false -- 4757
	local calming = self.escort.state == "calming" -- 4759
	self.focusCart = false -- 4760
	if self.room.key == "outside" then -- 4760
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4762
	end -- 4762
	if not calmUsed and not calming then -- 4762
		self:stepCart(dt, input) -- 4766
	end -- 4766
	if calmUsed then -- 4766
		self:flashSet("安抚 · 敲两下", 0.8) -- 4771
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4771
		if self.knockT > 0 then -- 4771
			self.knocks = self.knocks + 1 -- 4775
		else -- 4775
			self.knocks = 1 -- 4777
		end -- 4777
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4779
		self.knockT = 1.2 -- 4780
		if self.knocks >= 2 then -- 4780
			self:flashSet("敲两下", 0.8) -- 4782
			self.knocks = 0 -- 4783
		else -- 4783
			self:flashSet("敲一下", 0.5) -- 4785
		end -- 4785
	elseif self.knockT > 0 then -- 4785
		self.knockT = self.knockT - dt -- 4788
		if self.knockT <= 0 then -- 4788
			self.knocks = 0 -- 4790
		end -- 4790
	end -- 4790
	local i = 0 -- 4795
	do -- 4795
		i = 0 -- 4796
		while i < #self.room.marks do -- 4796
			do -- 4796
				local m = self.room.marks[i + 1] -- 4797
				if m.kind ~= 0 then -- 4797
					goto __continue788 -- 4799
				end -- 4799
				local subjects = {self.partner, self.player} -- 4801
				local k = 0 -- 4802
				do -- 4802
					k = 0 -- 4803
					while k < #subjects do -- 4803
						do -- 4803
							local s = subjects[k + 1] -- 4804
							if not s.alive then -- 4804
								goto __continue791 -- 4806
							end -- 4806
							local dx = s.x - m.x -- 4808
							local dy = s.y - m.y -- 4809
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4809
								self.checkpoint = m.x -- 4811
								self.checkpointCartAxle = self.cartAxle -- 4812
								if self.isCampaign then -- 4812
									self:captureCheckpoint(m.x) -- 4815
								end -- 4815
								if self.room.cart.bodyW > 0 then -- 4815
									if self.cartDocked then -- 4815
										self:flashSet("检查点 · 车已落窝", 1) -- 4819
									else -- 4819
										self:flashSet("检查点 · 车还没到位", 1) -- 4821
									end -- 4821
								else -- 4821
									self:flashSet("检查点", 1) -- 4824
								end -- 4824
							end -- 4824
						end -- 4824
						::__continue791:: -- 4824
						k = k + 1 -- 4803
					end -- 4803
				end -- 4803
			end -- 4803
			::__continue788:: -- 4803
			i = i + 1 -- 4796
		end -- 4796
	end -- 4796
	self:checkCarryGate() -- 4830
end -- 4753
function Play.prototype.bottleAimHeld(self, input) -- 4833
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4834
end -- 4833
function Play.prototype.cancelBottleAim(self, input) -- 4838
	self.aimHold = 0 -- 4839
	self.bottleAimX = -1 -- 4840
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4841
end -- 4838
function Play.prototype.bottleOnShelf(self) -- 4844
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4845
end -- 4844
function Play.prototype.canPickUpBottle(self) -- 4848
	local bottle = self.room.bottle -- 4849
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4849
		return false -- 4850
	end -- 4850
	local dx = self.player.x - bottle.x -- 4851
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4852
	return dx * dx + dy * dy < 56 * 56 -- 4853
end -- 4848
function Play.prototype.stepVillage(self, dt, input) -- 4857
	if self.room.key ~= "village" then -- 4857
		return -- 4859
	end -- 4859
	local p = self.player -- 4861
	local scav = self.room.scavenger -- 4862
	if input.interact.pressed and self:canPickUpBottle() then -- 4862
		self.hasBottle = true -- 4866
		self:flashSet("拾起瓶子", 0.8) -- 4867
	end -- 4867
	if self.hasBottle then -- 4867
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4872
		local rawAimHeld = self:bottleAimHeld(input) -- 4873
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4874
		if input.bottleCanceled then -- 4874
			self:cancelBottleAim(input) -- 4876
		elseif self.bottleAimCancelLatch then -- 4876
			self.bottleAimCancelLatch = rawAimHeld -- 4878
		elseif rawAimHeld then -- 4878
			self.aimHold = self.aimHold + dt -- 4880
			if self.aimHold > 1.2 then -- 4880
				self.aimHold = 1.2 -- 4882
			end -- 4882
			local cached = self:bottleEnd() -- 4885
			self.bottleAimX = cached.x -- 4886
			self.bottleAimY = cached.y -- 4887
			self.bottleAimDepth = cached.depth -- 4888
			self.bottleAimHitBasin = cached.hitBasin -- 4889
		else -- 4889
			if rawAimReleased then -- 4889
				if self.aimHold < 0.12 then -- 4889
					self:flashSet( -- 4893
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4893
						0.9 -- 4893
					) -- 4893
				else -- 4893
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4895
					self:throwBottle(____end) -- 4898
				end -- 4898
			end -- 4898
			self:cancelBottleAim() -- 4901
		end -- 4901
	else -- 4901
		self.aimHold = 0 -- 4904
		self.bottleAimX = -1 -- 4905
		self.bottleAimCancelLatch = false -- 4906
	end -- 4906
	local fly = self.bottleFly -- 4911
	if fly ~= nil then -- 4911
		fly.t = fly.t + dt -- 4913
		fly.x = fly.x0 + fly.vx * fly.t -- 4914
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4915
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4916
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4916
			self:landBottle(fly) -- 4918
		end -- 4918
	end -- 4918
	if self.bottleLandT > 0 then -- 4918
		self.bottleLandT = self.bottleLandT - dt -- 4922
	end -- 4922
	if scav ~= nil then -- 4922
		self:stepScav(dt, scav) -- 4926
	end -- 4926
	local line = self.room.passLine -- 4929
	if line ~= nil and not self.passed and p.x >= line then -- 4929
		self.passed = true -- 4931
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4932
	end -- 4932
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4935
	if underTable then -- 4935
		self.footHintT = self.footHintT - 1 -- 4937
		if self.footHintT <= 0 then -- 4937
			self.footHintT = 90 -- 4939
			local scavX = self.scavX -- 4940
			local near = math.abs(scavX - p.x) < 120 -- 4941
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4942
			local heard = self.scavState == "chase" or near and not walkingAway -- 4943
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4944
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4945
		end -- 4945
	else -- 4945
		self.footHintT = 0 -- 4948
	end -- 4948
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4948
		self.ditchHinted = true -- 4952
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 4953
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4954
	end -- 4954
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 4957
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4957
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4960
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4961
	end -- 4961
end -- 4857
function Play.prototype.bottleEnd(self) -- 4966
	if self.bottleMapper ~= nil then -- 4966
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 4968
		hit.x = math.max( -- 4969
			self.room.minX + 12, -- 4969
			math.min(self.room.maxX - 12, hit.x) -- 4969
		) -- 4969
		return hit -- 4970
	end -- 4970
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4972
	local clampedX = math.max( -- 4975
		self.room.minX + 12, -- 4975
		math.min(self.room.maxX - 12, aim.x) -- 4975
	) -- 4975
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4976
	return {x = clampedX, y = g, depth = 0} -- 4977
end -- 4966
function Play.prototype.throwBottle(self, ____end) -- 4981
	local tx = ____end.x -- 4982
	local ty = ____end.y -- 4983
	local p = self.player -- 4984
	local dir = tx >= p.x and 1 or -1 -- 4986
	p.facing = dir -- 4987
	local x0 = p.x + dir * 10 -- 4988
	local y0 = p.y + p.h * 0.7 -- 4989
	self.bottleTargetX = tx -- 4990
	self.bottleTargetY = ty -- 4991
	self.bottleSurfaceY = ty -- 4992
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 4993
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 4994
	self.bottleFly = { -- 4995
		x = x0, -- 4995
		y = y0, -- 4995
		x0 = x0, -- 4995
		y0 = y0, -- 4995
		vx = vx, -- 4995
		vy = vy, -- 4995
		t = 0, -- 4995
		startDepth = p.depth, -- 4995
		target = ____end -- 4995
	} -- 4995
	self.hasBottle = false -- 4996
	self:flashSet("投出", 0.4) -- 4997
	self:emit( -- 4998
		"bottleThrown", -- 4998
		{ -- 4998
			fromX = x0, -- 4999
			fromY = y0, -- 5000
			targetX = tx, -- 5001
			targetY = ty, -- 5002
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5003
		} -- 5003
	) -- 5003
end -- 4981
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5008
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5008
		return "soft" -- 5010
	end -- 5010
	local ____hitBasin_140 = hitBasin -- 5012
	if ____hitBasin_140 == nil then -- 5012
		____hitBasin_140 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5012
	end -- 5012
	if ____hitBasin_140 then -- 5012
		return "iron" -- 5013
	end -- 5013
	return "brick" -- 5015
end -- 5008
function Play.prototype.landBottle(self, fly) -- 5019
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5020
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5021
	local s = self.room.scavenger -- 5022
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5023
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5024
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5025
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5026
	self.bottleFly = nil -- 5027
	self.bottleTargetX = -1 -- 5028
	self.bottleTargetY = 0 -- 5029
	self.bottleSurfaceY = -1 -- 5030
	self.bottleLandX = x -- 5031
	self.bottleLandY = y -- 5032
	self.bottleLandDepth = fly.target.depth -- 5033
	self.bottleLandSurface = surface -- 5034
	self.bottleLandT = 0.9 -- 5035
	self:emit("bottleLanded", { -- 5036
		x = x, -- 5037
		y = y, -- 5038
		surface = surface, -- 5039
		heard = heard, -- 5040
		resonance = surface == "iron", -- 5041
		stallTicks = heard and stallTicks or 0, -- 5042
		scavState = self.scavState -- 5043
	}) -- 5043
	self:hearBottle(x, surface) -- 5045
end -- 5019
function Play.prototype.hearBottle(self, x, surface) -- 5049
	if surface == nil then -- 5049
		surface = "brick" -- 5049
	end -- 5049
	local s = self.room.scavenger -- 5050
	if s == nil then -- 5050
		return -- 5052
	end -- 5052
	if surface == "soft" then -- 5052
		self:flashSet("落在软土 · 没出声", 0.8) -- 5055
		return -- 5056
	end -- 5056
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5058
	if math.abs(x - self.scavX) > effRange then -- 5058
		self:flashSet("落地 · 他没听见", 0.6) -- 5060
		return -- 5061
	end -- 5061
	self.scavState = "turn" -- 5063
	self.scavT = s.hearTicks -- 5064
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5065
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5066
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5067
end -- 5049
function Play.prototype.stepScav(self, dt, s) -- 5071
	if self.scavState == "chase" then -- 5071
		return -- 5074
	end -- 5074
	if self.scavState == "turn" then -- 5074
		self.scavT = self.scavT - 1 -- 5077
		if self.scavT <= 0 then -- 5077
			self.scavState = "walk" -- 5079
		end -- 5079
		return -- 5081
	end -- 5081
	if self.scavState == "walk" then -- 5081
		local d = self.scavTargetX - self.scavX -- 5084
		if math.abs(d) < 4 then -- 5084
			self.scavState = "stall" -- 5086
			self.scavT = s.stallTicks + self.scavStallBonus -- 5087
			self.scavStallBonus = 0 -- 5088
			return -- 5089
		end -- 5089
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5091
		return -- 5092
	end -- 5092
	if self.scavState == "stall" then -- 5092
		self.scavT = self.scavT - 1 -- 5095
		if self.scavT <= 0 then -- 5095
			self.scavState = "back" -- 5097
		end -- 5097
		return -- 5099
	end -- 5099
	if self.scavState == "back" then -- 5099
		local home = math.max( -- 5102
			s.x0, -- 5102
			math.min(s.x1, self.scavX) -- 5102
		) -- 5102
		if math.abs(home - self.scavX) < 2 then -- 5102
			self.scavState = "patrol" -- 5104
			return -- 5105
		end -- 5105
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5107
		return -- 5108
	end -- 5108
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5110
	if self.scavX >= s.x1 then -- 5110
		self.scavX = s.x1 -- 5112
		self.scavDir = -1 -- 5113
	elseif self.scavX <= s.x0 then -- 5113
		self.scavX = s.x0 -- 5115
		self.scavDir = 1 -- 5116
	end -- 5116
end -- 5071
function Play.prototype.stepCart(self, dt, input) -- 5124
	local p = self.player -- 5125
	local c = self.room.cart -- 5126
	if self.gripping then -- 5126
		if not input.interact.held then -- 5126
			self.gripping = false -- 5130
			self:flashSet("松开车把", 0.4) -- 5131
			return -- 5132
		end -- 5132
	else -- 5132
		if not input.interact.pressed then -- 5132
			return -- 5136
		end -- 5136
		if not self:cartHandleInReach(p) then -- 5136
			return -- 5139
		end -- 5139
		local track = c.depth or 0 -- 5141
		if self:limitDepth(p, track) ~= track then -- 5141
			return -- 5143
		end -- 5143
		p.depth = track -- 5145
		p.depthSpeed = 0 -- 5146
		self.gripping = true -- 5147
		self:flashSet("握住车把", 0.4) -- 5148
		return -- 5149
	end -- 5149
	if self.cartDocked then -- 5149
		return -- 5153
	end -- 5153
	local dir = input.moveX -- 5155
	if dir == 0 then -- 5155
		return -- 5157
	end -- 5157
	local lo = math.min(c.startX, c.endX) -- 5159
	local hi = math.max(c.startX, c.endX) -- 5160
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5161
	if next < lo then -- 5161
		next = lo -- 5163
	end -- 5163
	if next > hi then -- 5163
		next = hi -- 5166
	end -- 5166
	local delta = next - self.cartAxle -- 5168
	if delta == 0 then -- 5168
		return -- 5170
	end -- 5170
	self.cartAxle = next -- 5172
	p.x = p.x + delta -- 5173
	p.facing = dir > 0 and 1 or -1 -- 5174
	self:slideX(p, 0) -- 5175
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5175
		self.gripping = false -- 5177
		self:flashSet("跟不上了，脱手", 0.6) -- 5178
		return -- 5179
	end -- 5179
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5179
		self.cartDocked = true -- 5182
		self.gripping = false -- 5183
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5184
		self:flashSet("车轮落窝", 1.2) -- 5185
		if self.room.key == "outside" then -- 5185
			self:finishOutsideCart() -- 5187
		end -- 5187
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5187
		self:flashSet("车轮回到起点", 0.5) -- 5190
	end -- 5190
end -- 5124
function Play.prototype.requestRoom(self, key, reason) -- 5198
	if self.wantRoom ~= "" then -- 5198
		return -- 5202
	end -- 5202
	self.wantRoom = key -- 5204
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5205
end -- 5198
function Play.prototype.checkCarryGate(self) -- 5212
	if self.room.key == "checkpoint" then -- 5212
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5212
			self.carryCartAxle = self.cartAxle -- 5215
			self.carryCartDocked = self.cartDocked -- 5216
			self:requestRoom("gate", "检查站出口") -- 5217
			self:flashSet("出检查站 · 城门", 1.2) -- 5218
		end -- 5218
		return -- 5220
	end -- 5220
	if self.room.key == "outside" then -- 5220
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5220
			self.carryCartAxle = self.cartAxle -- 5226
			self.carryCartDocked = self.cartDocked -- 5227
			self:requestRoom("village", "墙根走完") -- 5228
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5229
		end -- 5229
	end -- 5229
end -- 5212
function Play.prototype.aimAt(self, wx, wy) -- 5236
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5237
	self.aimX = s.x -- 5238
	self.aimY = s.y -- 5239
end -- 5236
function Play.prototype.shoot(self, a) -- 5242
	if self.isCampaign and self.reloadT > 0 then -- 5242
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5244
		return -- 5245
	end -- 5245
	local ox = a.x + a.facing * 8 -- 5247
	local muzzleY = a.y + a.h * 0.72 -- 5248
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5249
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5251
	local dx = aim.x - ox -- 5254
	local dy = aim.y - oy -- 5255
	local len = math.sqrt(dx * dx + dy * dy) -- 5256
	if len < 0.001 then -- 5256
		dx = a.facing -- 5258
		dy = 0 -- 5259
	else -- 5259
		dx = dx / len -- 5261
		dy = dy / len -- 5262
	end -- 5262
	if dx ~= 0 then -- 5262
		a.facing = dx > 0 and 1 or -1 -- 5265
	end -- 5265
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5268
	local hitEnemy = self:raycastEnemies(ray) -- 5269
	local tEnemy = hitEnemy.t -- 5270
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5271
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5272
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5273
	local tWall = solid.t -- 5274
	local rawEffect = self:consumeReloadEffect() -- 5276
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5277
	local reloadEffect = rawEffect -- 5278
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5280
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5281
	self.trace = { -- 5283
		x0 = ox, -- 5283
		y0 = oy, -- 5283
		x1 = ox + dx * t, -- 5283
		y1 = oy + dy * t, -- 5283
		hit = hit -- 5283
	} -- 5283
	self.traceT = 0.12 -- 5284
	self:applyFireDanger(ox) -- 5285
	local killed = false -- 5286
	if hit then -- 5286
		local i = hitEnemy.index -- 5288
		local e = self.enemies[i + 1] -- 5289
		local impactY = oy + dy * tEnemy -- 5290
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5291
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5292
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5292
			local pushRank = self:talentRank("push_force") -- 5294
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5295
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5296
			e.hitT = 0.3 -- 5297
			if reloadEffect == "push" then -- 5297
				local kb = 46 + 24 * pushRank -- 5299
				e.x = math.max( -- 5300
					self.room.minX + 20, -- 5300
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5300
				) -- 5300
				if pushRank > 0 then -- 5300
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5302
				end -- 5302
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5304
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5305
			else -- 5305
				self:flashSet( -- 5307
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5307
					0.8 -- 5307
				) -- 5307
			end -- 5307
			self:emit("shotResolved", { -- 5309
				hit = true, -- 5310
				enemyIndex = i, -- 5310
				enemyX = e.x, -- 5310
				aimX = aim.x, -- 5310
				aimY = aim.y, -- 5310
				impactX = ox + dx * t, -- 5311
				impactY = oy + dy * t, -- 5311
				shield = true -- 5311
			}) -- 5311
			self:beginReload() -- 5313
			return -- 5314
		end -- 5314
		e.alive = false -- 5316
		e.hitT = 0.4 -- 5317
		killed = true -- 5318
		self:flashSet("命中", 0.6) -- 5319
		self:dropFor(e) -- 5320
		local lpRank = self:talentRank("lantern_pierce") -- 5321
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5321
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5323
			self:blindNearby(e, blindRadius, i) -- 5324
		end -- 5324
		if reloadEffect == "push" then -- 5324
			local pushRank = self:talentRank("push_force") -- 5327
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5328
			if pushRank > 0 then -- 5328
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5330
			end -- 5330
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5332
		elseif reloadEffect == "echo" then -- 5332
			local echoRank = self:talentRank("echo_wide") -- 5334
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5335
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5336
		elseif reloadEffect == "light" then -- 5336
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5338
		end -- 5338
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5338
		self:damageProp(solid.box, 1) -- 5341
	else -- 5341
		self:flashSet("打空", 0.35) -- 5343
	end -- 5343
	if self.isCampaign then -- 5343
		self:beginReload() -- 5346
	end -- 5346
	self:emit("shotResolved", { -- 5348
		hit = hit, -- 5349
		enemyIndex = hit and hitEnemy.index or -1, -- 5350
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5351
		aimX = aim.x, -- 5352
		aimY = aim.y, -- 5353
		impactX = ox + dx * t, -- 5354
		impactY = oy + dy * t -- 5355
	}) -- 5355
end -- 5242
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5360
	local i = 0 -- 5361
	do -- 5361
		i = 0 -- 5362
		while i < #self.enemies do -- 5362
			do -- 5362
				if i == skipIndex then -- 5362
					goto __continue894 -- 5364
				end -- 5364
				local e = self.enemies[i + 1] -- 5366
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5366
					goto __continue894 -- 5368
				end -- 5368
				e.warnT = 0 -- 5370
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5371
				local pushDir = e.x >= center.x and 1 or -1 -- 5372
				e.x = math.max( -- 5373
					self.room.minX + 20, -- 5373
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5373
				) -- 5373
			end -- 5373
			::__continue894:: -- 5373
			i = i + 1 -- 5362
		end -- 5362
	end -- 5362
end -- 5360
function Play.prototype.applyFireDanger(self, shotX) -- 5378
	local ____temp_146 = self.isCampaign and self.run.joined -- 5379
	if ____temp_146 then -- 5379
		local ____opt_141 = self.room.campaign -- 5379
		local ____temp_145 = (____opt_141 and ____opt_141.chapter) == "S" -- 5380
		if not ____temp_145 then -- 5380
			local ____opt_143 = self.room.campaign -- 5380
			____temp_145 = (____opt_143 and ____opt_143.chapter) == "C" -- 5380
		end -- 5380
		____temp_146 = ____temp_145 -- 5379
	end -- 5379
	local isStorySc = ____temp_146 -- 5379
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5379
		return -- 5382
	end -- 5382
	local dangerX = shotX -- 5384
	local best = -1 -- 5385
	local bestD = 1000000000 -- 5386
	local i = 0 -- 5387
	do -- 5387
		i = 0 -- 5388
		while i < #self.enemies do -- 5388
			do -- 5388
				local e = self.enemies[i + 1] -- 5389
				if not e.alive then -- 5389
					goto __continue900 -- 5391
				end -- 5391
				local d = math.abs(e.x - self.partner.x) -- 5393
				if d < bestD then -- 5393
					bestD = d -- 5395
					best = i -- 5396
				end -- 5396
			end -- 5396
			::__continue900:: -- 5396
			i = i + 1 -- 5388
		end -- 5388
	end -- 5388
	if best >= 0 then -- 5388
		dangerX = self.enemies[best + 1].x -- 5400
	end -- 5400
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5400
		return -- 5404
	end -- 5404
	local exposed = self:childExposed(dangerX) -- 5406
	local before = self.escort.fear -- 5407
	local dangerId = self.nextDangerId -- 5408
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5409
	self.nextDangerId = self.nextDangerId + 1 -- 5410
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5411
	if after > before then -- 5411
		self:flashSet( -- 5413
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5413
			1 -- 5413
		) -- 5413
	elseif not exposed then -- 5413
		self:flashSet("枪声没够到她", 0.5) -- 5415
	end -- 5415
end -- 5378
function Play.prototype.childExposed(self, dangerX) -- 5420
	local c = self.partner -- 5421
	if not c.alive then -- 5421
		return false -- 5423
	end -- 5423
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5423
		self.boxes, -- 5426
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5426
	) then -- 5426
		return false -- 5427
	end -- 5427
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5427
		return false -- 5430
	end -- 5430
	local toDanger = dangerX - c.x -- 5432
	local toPlayer = self.player.x - c.x -- 5433
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5433
		return false -- 5436
	end -- 5436
	return true -- 5438
end -- 5420
function Play.prototype.raycastEnemies(self, ray) -- 5442
	local best = -1 -- 5443
	local bestI = -1 -- 5444
	do -- 5444
		local i = 0 -- 5445
		while i < #self.enemies do -- 5445
			do -- 5445
				local e = self.enemies[i + 1] -- 5446
				if not e.alive then -- 5446
					goto __continue915 -- 5448
				end -- 5448
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5450
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5451
				if t >= 0 and (best < 0 or t < best) then -- 5451
					best = t -- 5453
					bestI = i -- 5454
				end -- 5454
			end -- 5454
			::__continue915:: -- 5454
			i = i + 1 -- 5445
		end -- 5445
	end -- 5445
	return {t = best, index = bestI} -- 5457
end -- 5442
function Play.prototype.raycastWorld(self, ray) -- 5460
	return self:raycastSolid(ray).t -- 5461
end -- 5460
function Play.prototype.raycastSolid(self, ray) -- 5465
	local best = -1 -- 5466
	local bestBox = nil -- 5467
	for ____, box in ipairs(self.boxes) do -- 5468
		do -- 5468
			if box.broken == true or box.hidden == true then -- 5468
				goto __continue920 -- 5470
			end -- 5470
			local t = hitBox(ray, box) -- 5475
			if t > 2 and (best < 0 or t < best) then -- 5475
				best = t -- 5478
				bestBox = box -- 5479
			end -- 5479
		end -- 5479
		::__continue920:: -- 5479
	end -- 5479
	if ray.dy < 0 then -- 5479
		local t = -ray.y / ray.dy -- 5483
		if t >= 0 and (best < 0 or t < best) then -- 5483
			best = t -- 5485
			bestBox = nil -- 5486
		end -- 5486
	end -- 5486
	return {t = best, box = bestBox} -- 5489
end -- 5465
function Play.prototype.dropFor(self, e) -- 5493
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5493
		return -- 5495
	end -- 5495
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5495
		return -- 5498
	end -- 5498
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5500
	local ____self_pickups_147 = self.pickups -- 5500
	____self_pickups_147[#____self_pickups_147 + 1] = { -- 5501
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5502
		kind = e.drop, -- 5502
		x = e.x, -- 5502
		y = e.y, -- 5502
		depth = e.depth, -- 5503
		label = label .. " ×1" -- 5503
	} -- 5503
	self:log("掉落 " .. label) -- 5505
end -- 5493
function Play.prototype.damageProp(self, b, amount) -- 5509
	if b.breakable == nil or b.broken == true then -- 5509
		return -- 5511
	end -- 5511
	local ____b_breakable_148, ____hp_149 = b.breakable, "hp" -- 5511
	____b_breakable_148[____hp_149] = ____b_breakable_148[____hp_149] - amount -- 5513
	if b.breakable.hp > 0 then -- 5513
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5515
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5516
		return -- 5517
	end -- 5517
	b.broken = true -- 5519
	for ____, other in ipairs(self.boxes) do -- 5520
		if other.id ~= nil and other.id == b.id then -- 5520
			other.broken = true -- 5522
		end -- 5522
	end -- 5522
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5525
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5526
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5527
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5528
end -- 5509
function Play.prototype.slideDepth(self, a, distance) -- 5532
	a.depth = self:limitDepth(a, a.depth + distance) -- 5533
end -- 5532
function Play.prototype.limitDepth(self, a, target) -- 5536
	local road = self.room.depth -- 5537
	if road == nil or target == a.depth then -- 5537
		return a.depth -- 5539
	end -- 5539
	local next = math.max( -- 5541
		road.min, -- 5541
		math.min(road.max, target) -- 5541
	) -- 5541
	local half = a.w / 2 -- 5542
	for ____, b in ipairs(self.boxes) do -- 5543
		do -- 5543
			local footprint = b.depth -- 5544
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5544
				goto __continue938 -- 5549
			end -- 5549
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5551
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5552
			if a.depth <= front and next > front then -- 5552
				next = front -- 5554
			elseif a.depth >= back and next < back then -- 5554
				next = back -- 5556
			end -- 5556
		end -- 5556
		::__continue938:: -- 5556
	end -- 5556
	return next -- 5559
end -- 5536
function Play.prototype.cartLatchBounds(self) -- 5563
	if self.room.key ~= "outside" or self.cartDocked then -- 5563
		return nil -- 5564
	end -- 5564
	local arch = self.room.arch -- 5565
	local halfWidth = self.room.cart.bodyW / 2 -- 5566
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5567
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5568
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5569
end -- 5563
function Play.prototype.slideX(self, a, dx) -- 5573
	local nx = a.x + dx -- 5574
	local half = a.w / 2 -- 5575
	local room = self.room -- 5576
	nx = math.max( -- 5577
		room.minX + half, -- 5577
		math.min(room.maxX - half, nx) -- 5577
	) -- 5577
	local i = 0 -- 5578
	do -- 5578
		i = 0 -- 5579
		while i < #self.boxes do -- 5579
			do -- 5579
				local b = self.boxes[i + 1] -- 5580
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5580
					goto __continue947 -- 5582
				end -- 5582
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5582
					goto __continue947 -- 5585
				end -- 5585
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5585
					goto __continue947 -- 5588
				end -- 5588
				if nx + half > b.x0 and nx - half < b.x1 then -- 5588
					if a.x <= b.x0 then -- 5588
						nx = b.x0 - half -- 5592
					elseif a.x >= b.x1 then -- 5592
						nx = b.x1 + half -- 5594
					else -- 5594
						nx = a.x -- 5596
					end -- 5596
				end -- 5596
			end -- 5596
			::__continue947:: -- 5596
			i = i + 1 -- 5579
		end -- 5579
	end -- 5579
	local latch = self:cartLatchBounds() -- 5600
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5600
		if a.x <= latch.x then -- 5600
			nx = latch.x - half -- 5604
		elseif a.x >= latch.x + latch.width then -- 5604
			nx = latch.x + latch.width + half -- 5606
		else -- 5606
			nx = a.x -- 5608
		end -- 5608
	end -- 5608
	a.x = nx -- 5611
end -- 5573
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5615
	local gMul = 1 -- 5616
	if usePlayerFeel == true then -- 5616
		if self.jumpCutActive and a.vy > 80 then -- 5616
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5620
		end -- 5620
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5620
			gMul = 0.8 -- 5623
		elseif not a.onGround and a.vy < -55 then -- 5623
			gMul = 1.24 -- 5625
		end -- 5625
	end -- 5625
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5628
	if a.vy < -900 then -- 5628
		a.vy = -900 -- 5630
	end -- 5630
	local ny = a.y + a.vy * dt -- 5632
	local half = a.w / 2 -- 5633
	if a.vy <= 0 then -- 5633
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5636
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5637
		local ground = self:groundAt( -- 5638
			a.x, -- 5638
			a.y + 0.5 + reach, -- 5638
			half, -- 5638
			a.depth, -- 5638
			crouchRise -- 5638
		) -- 5638
		if ny <= ground then -- 5638
			ny = ground -- 5640
			a.vy = 0 -- 5641
			a.onGround = true -- 5642
		else -- 5642
			a.onGround = false -- 5644
		end -- 5644
	else -- 5644
		a.onGround = false -- 5647
		local i = 0 -- 5648
		do -- 5648
			i = 0 -- 5649
			while i < #self.boxes do -- 5649
				do -- 5649
					local b = self.boxes[i + 1] -- 5650
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5650
						goto __continue970 -- 5652
					end -- 5652
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5652
						goto __continue970 -- 5655
					end -- 5655
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5655
						goto __continue970 -- 5658
					end -- 5658
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5658
						ny = b.y0 - a.h -- 5661
						a.vy = 0 -- 5662
					end -- 5662
				end -- 5662
				::__continue970:: -- 5662
				i = i + 1 -- 5649
			end -- 5649
		end -- 5649
	end -- 5649
	a.y = ny -- 5666
end -- 5615
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5670
	if depth == nil then -- 5670
		depth = 0 -- 5670
	end -- 5670
	if crouchRise == nil then -- 5670
		crouchRise = 0 -- 5670
	end -- 5670
	local g = -9999 -- 5671
	local i = 0 -- 5672
	do -- 5672
		i = 0 -- 5673
		while i < #self.floors do -- 5673
			local f = self.floors[i + 1] -- 5674
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5674
				g = f.y1 -- 5676
			end -- 5676
			i = i + 1 -- 5673
		end -- 5673
	end -- 5673
	do -- 5673
		i = 0 -- 5679
		while i < #self.boxes do -- 5679
			do -- 5679
				local b = self.boxes[i + 1] -- 5680
				if b.broken == true or b.hidden == true or b.soft == true then -- 5680
					goto __continue980 -- 5682
				end -- 5682
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5684
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5684
					g = b.y1 -- 5687
				end -- 5687
			end -- 5687
			::__continue980:: -- 5687
			i = i + 1 -- 5679
		end -- 5679
	end -- 5679
	return g -- 5690
end -- 5670
function Play.prototype.updateCamera(self, dt) -- 5693
	local p = self.player -- 5694
	local tx = p.x + p.facing * 30 -- 5695
	local ty = p.y + CAM_LOOK_UP -- 5696
	local k = math.min(1, CAM_FOLLOW * dt) -- 5697
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5698
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5699
end -- 5693
function Play.prototype.clampCamera(self, w, h) -- 5703
	local room = self.room -- 5704
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5705
	local spanX = room.maxX - room.minX -- 5706
	if spanX <= halfW * 2 then -- 5706
		self.cam.x = (room.minX + room.maxX) / 2 -- 5708
	else -- 5708
		self.cam.x = math.max( -- 5710
			room.minX + halfW, -- 5710
			math.min(room.maxX - halfW, self.cam.x) -- 5710
		) -- 5710
	end -- 5710
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5713
	local spanY = room.height -- 5714
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5715
	if spanY <= halfH * 2 then -- 5715
		self.cam.y = camY -- 5717
	else -- 5717
		self.cam.y = math.max( -- 5719
			camY, -- 5719
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5719
		) -- 5719
	end -- 5719
end -- 5703
function Play.prototype.flashSet(self, text, t) -- 5723
	self.flash = text -- 5724
	self.flashT = t -- 5725
end -- 5723
function Play.prototype.statusText(self) -- 5729
	local p = self.player -- 5730
	local parts = {} -- 5731
	local who = self.childMode and "小满" or "周戍" -- 5732
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5733
	if self.room.key == "prologue" then -- 5733
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5736
		if self.phase == "prologue-wake" then -- 5736
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5738
		elseif self.phase == "prologue-shadow" then -- 5738
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5740
		elseif self.phase == "prologue-escape" then -- 5740
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5742
		elseif self.phase == "prologue-hide" then -- 5742
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5744
		elseif self.phase == "prologue-wait" then -- 5744
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5746
		elseif self.phase == "prologue-give" then -- 5746
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5748
		else -- 5748
			parts[#parts + 1] = "跟随" -- 5750
		end -- 5750
		if self.paused then -- 5750
			parts[#parts + 1] = "已暂停" -- 5753
		end -- 5753
		return table.concat(parts, " · ") -- 5755
	end -- 5755
	if self.room.key == "street" then -- 5755
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5758
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5759
		if self.paused then -- 5759
			parts[#parts + 1] = "已暂停" -- 5761
		end -- 5761
		return table.concat(parts, " · ") -- 5763
	end -- 5763
	if self.room.key == "gate" then -- 5763
		local ____temp_150 -- 5766
		if self.room.story == nil then -- 5766
			____temp_150 = nil -- 5766
		else -- 5766
			____temp_150 = self.room.story.gate -- 5766
		end -- 5766
		local g = ____temp_150 -- 5766
		if g ~= nil then -- 5766
			parts[#parts + 1] = self:gateLabel() -- 5768
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5769
				0, -- 5770
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5770
			))) .. " 秒" -- 5770
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5771
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5772
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5773
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5774
			if self.gateFailCount > 0 then -- 5774
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5776
			end -- 5776
			if self.flash ~= "" then -- 5776
				parts[#parts + 1] = self.flash -- 5779
			end -- 5779
		end -- 5779
		if self.paused then -- 5779
			parts[#parts + 1] = "已暂停" -- 5783
		end -- 5783
		return table.concat(parts, " · ") -- 5785
	end -- 5785
	if self.room.key == "forest" then -- 5785
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5788
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5789
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5790
		if self.caughtT > 0 then -- 5790
			parts[#parts + 1] = "复位中" -- 5792
		end -- 5792
		if self.paused then -- 5792
			parts[#parts + 1] = "已暂停" -- 5795
		end -- 5795
		return table.concat(parts, " · ") -- 5797
	end -- 5797
	if self.room.key == "tower" then -- 5797
		if self.phase == "tower-wait" then -- 5797
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5801
		elseif self.phase == "tower-knock" then -- 5801
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5803
		elseif self.phase == "tower-enter" then -- 5803
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5805
		elseif self.phase == "tower-desk" then -- 5805
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5807
		elseif self.phase == "tower-given" then -- 5807
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5809
		else -- 5809
			parts[#parts + 1] = "片尾" -- 5811
		end -- 5811
		if self.paused then -- 5811
			parts[#parts + 1] = "已暂停" -- 5814
		end -- 5814
		return table.concat(parts, " · ") -- 5816
	end -- 5816
	if self.room.key == "village" then -- 5816
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5819
		if self.hasBottle then -- 5819
			parts[#parts + 1] = "有瓶" -- 5821
		elseif self.bottleFly ~= nil then -- 5821
			parts[#parts + 1] = "瓶在飞" -- 5823
		else -- 5823
			parts[#parts + 1] = "空手" -- 5825
		end -- 5825
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5827
		if self.scavChase then -- 5827
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5829
		end -- 5829
		if self.passed then -- 5829
			parts[#parts + 1] = "已过通行线" -- 5832
		end -- 5832
		if self.paused then -- 5832
			parts[#parts + 1] = "已暂停" -- 5835
		end -- 5835
		return table.concat(parts, " · ") -- 5837
	end -- 5837
	local isChild = self.childMode -- 5840
	if isChild then -- 5840
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5842
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5843
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5844
	else -- 5844
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5846
		if p.rollT > 0 then -- 5846
			parts[#parts + 1] = "翻滚中" -- 5848
		end -- 5848
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5850
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5851
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5852
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5853
	end -- 5853
	if self.checkpoint >= 0 then -- 5853
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5856
	end -- 5856
	if self.paused then -- 5856
		parts[#parts + 1] = "已暂停" -- 5859
	end -- 5859
	return table.concat(parts, " · ") -- 5861
end -- 5729
function Play.prototype.aliveEnemies(self) -- 5865
	local n = 0 -- 5866
	local i = 0 -- 5867
	do -- 5867
		i = 0 -- 5868
		while i < #self.enemies do -- 5868
			if self.enemies[i + 1].alive then -- 5868
				n = n + 1 -- 5870
			end -- 5870
			i = i + 1 -- 5868
		end -- 5868
	end -- 5868
	return n -- 5873
end -- 5865
function Play.prototype.threatened(self) -- 5878
	do -- 5878
		local i = 0 -- 5879
		while i < #self.enemies do -- 5879
			local e = self.enemies[i + 1] -- 5880
			if e.alive and e.warnT > 0 then -- 5880
				return true -- 5882
			end -- 5882
			i = i + 1 -- 5879
		end -- 5879
	end -- 5879
	return false -- 5885
end -- 5878
function Play.prototype.gateSecondsLeft(self) -- 5888
	local ____temp_151 -- 5889
	if self.room.story == nil then -- 5889
		____temp_151 = nil -- 5889
	else -- 5889
		____temp_151 = self.room.story.gate -- 5889
	end -- 5889
	local g = ____temp_151 -- 5889
	if g == nil then -- 5889
		return 0 -- 5891
	end -- 5891
	return math.max( -- 5893
		0, -- 5893
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5893
	) -- 5893
end -- 5888
function Play.prototype.gateLabel(self) -- 5896
	if self.phase == "gate-idle" then -- 5896
		return "待就位" -- 5898
	end -- 5898
	if self.phase == "gate-hold" then -- 5898
		return "守点中" -- 5901
	end -- 5901
	if self.phase == "gate-send" then -- 5901
		return "送别" -- 5904
	end -- 5904
	if self.phase == "gate-farewell" then -- 5904
		return "嘱咐 " .. tostring(self.phaseTick) -- 5907
	end -- 5907
	if self.phase == "gate-count" then -- 5907
		return "数数 " .. tostring(self.countTick) -- 5910
	end -- 5910
	return "她走" -- 5912
end -- 5896
function Play.prototype.dogLabel(self) -- 5916
	if self.dogState == "ear" then -- 5916
		return "转耳" -- 5918
	end -- 5918
	if self.dogState == "chase" then -- 5918
		return "追" -- 5921
	end -- 5921
	if self.dogState == "sniff" then -- 5921
		return "停" -- 5924
	end -- 5924
	if self.dogState == "back" then -- 5924
		return "回线" -- 5927
	end -- 5927
	return "巡逻" -- 5929
end -- 5916
function Play.prototype.doorXOf(self) -- 5932
	local ____temp_152 -- 5933
	if self.room.story == nil then -- 5933
		____temp_152 = nil -- 5933
	else -- 5933
		____temp_152 = self.room.story.tower -- 5933
	end -- 5933
	local t = ____temp_152 -- 5933
	return t == nil and 0 or t.doorX -- 5934
end -- 5932
function Play.prototype.scavLabel(self) -- 5938
	if self.scavState == "chase" then -- 5938
		return "追" -- 5940
	end -- 5940
	if self.scavState == "turn" then -- 5940
		return "转头" -- 5943
	end -- 5943
	if self.scavState == "walk" then -- 5943
		return "赶来" -- 5946
	end -- 5946
	if self.scavState == "stall" then -- 5946
		return "停住" -- 5949
	end -- 5949
	if self.scavState == "back" then -- 5949
		return "回位" -- 5952
	end -- 5952
	return "巡逻" -- 5954
end -- 5938
function Play.prototype.hintText(self) -- 5958
	if self.paused then -- 5958
		return "Esc 继续 · R 重置" -- 5960
	end -- 5960
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5960
		if self:threatened() then -- 5960
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5966
		end -- 5966
		if self.coverHug then -- 5966
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5969
		end -- 5969
		if self.coverNear then -- 5969
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5972
		end -- 5972
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5974
	end -- 5974
	if self.flash ~= "" then -- 5974
		return self.flash -- 5977
	end -- 5977
	if self.room.key == "prologue" then -- 5977
		if self.phase == "prologue-wake" then -- 5977
			return "父亲在门外唤 · 小满睁眼" -- 5981
		end -- 5981
		if self.phase == "prologue-shadow" then -- 5981
			return "墙上两道人影 · 碗滚到脚边" -- 5984
		end -- 5984
		if self.phase == "prologue-escape" then -- 5984
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 5987
		end -- 5987
		if self.phase == "prologue-hide" then -- 5987
			return "柜门合上 · 屏住呼吸" -- 5990
		end -- 5990
		if self.phase == "prologue-wait" then -- 5990
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 5993
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 5994
		end -- 5994
		if self.phase == "prologue-give" then -- 5994
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 5997
		end -- 5997
		return "她跟着你了 · 两人一起走到门口 680" -- 5999
	end -- 5999
	if self.room.key == "street" then -- 5999
		if self:aliveEnemies() > 0 then -- 5999
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6003
		end -- 6003
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6005
	end -- 6005
	if self.room.key == "gate" then -- 6005
		local ____temp_153 -- 6008
		if self.room.story == nil then -- 6008
			____temp_153 = nil -- 6008
		else -- 6008
			____temp_153 = self.room.story.gate -- 6008
		end -- 6008
		local g = ____temp_153 -- 6008
		if g ~= nil then -- 6008
			if self.phase == "gate-idle" then -- 6008
				if self.gateNeedConfirm then -- 6008
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6012
				end -- 6012
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6014
			end -- 6014
			if self.phase == "gate-hold" then -- 6014
				if self.coveredFlash > 0 then -- 6014
					return "掩体挡下了这一枪 · 别露头" -- 6018
				end -- 6018
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6020
			end -- 6020
			if self.phase == "gate-send" then -- 6020
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6023
			end -- 6023
			if self.phase == "gate-farewell" then -- 6023
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6026
			end -- 6026
			if self.phase == "gate-count" then -- 6026
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6026
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6030
				end -- 6030
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6032
			end -- 6032
			return "她自己走 · 跟着出城门 1120" -- 6034
		end -- 6034
	end -- 6034
	if self.room.key == "forest" then -- 6034
		if self.dogState == "chase" then -- 6034
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6039
		end -- 6039
		if self.dogState == "ear" then -- 6039
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6042
		end -- 6042
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6044
	end -- 6044
	if self.room.key == "tower" then -- 6044
		if self.phase == "tower-wait" then -- 6044
			return "走到门前 445 点一次 E 敲两下" -- 6048
		end -- 6048
		if self.phase == "tower-knock" then -- 6048
			return "敲两下 · 等门开" -- 6051
		end -- 6051
		if self.phase == "tower-given" then -- 6051
			return "递交针套和纸条 · 看登记簿最后一行" -- 6054
		end -- 6054
		return "片尾 · 点 E 再玩一次，回到序章" -- 6056
	end -- 6056
	if self.room.key == "village" then -- 6056
		if self.bottleFly ~= nil then -- 6056
			return "等瓶子落地 · 触地才发声" -- 6060
		end -- 6060
		if self.hasBottle then -- 6060
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6063
		end -- 6063
		if self.passed then -- 6063
			return "右侧暗渠口 · 蹲下向后墙走" -- 6066
		end -- 6066
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6068
	end -- 6068
	if self.room.key == "outside" then -- 6068
		if self.focusCart then -- 6068
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6072
		end -- 6072
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6074
	end -- 6074
	if self.escort.state == "frozen" then -- 6074
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6074
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6078
		end -- 6078
		return "小满吓住了 · 走过去，靠近再点 E" -- 6080
	end -- 6080
	if self.escort.state == "calming" then -- 6080
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6083
	end -- 6083
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6085
end -- 5958
__TS__SetDescriptor( -- 5958
	Play.prototype, -- 5958
	"paused", -- 5958
	{ -- 5958
		get = function(self) -- 5958
			return self.isPaused -- 659
		end, -- 659
		set = function(self, value) -- 659
			self.isPaused = value -- 661
			if value then -- 661
				self.jumpBufT = 0 -- 662
			end -- 662
		end -- 662
	}, -- 662
	true -- 662
) -- 662
return ____exports -- 662